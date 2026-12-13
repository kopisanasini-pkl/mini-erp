#!/usr/bin/env bash
# Mengatur repo GitHub untuk PKL: setelan merge, label, milestone, proteksi branch main,
# dan papan Projects (opsional).
#
# Pemakaian : bash scripts/setup-github.sh <organization> [repo]
# Contoh    : bash scripts/setup-github.sh kopisanasini-pkl mini-erp
# Syarat    : GitHub CLI sudah login sebagai owner organization (gh auth login),
#             branch main sudah di-push, dan CODEOWNERS sudah berisi username asli.
# Aman dijalankan ulang: label ditimpa, milestone yang sudah ada dilewati.
set -euo pipefail

ORG="${1:?Isi nama organization, contoh: bash scripts/setup-github.sh kopisanasini-pkl mini-erp}"
REPO="${2:-mini-erp}"
FULL="$ORG/$REPO"

if grep -q "GANTI_" .github/CODEOWNERS 2>/dev/null; then
  echo "Berhenti: masih ada GANTI_ di .github/CODEOWNERS. Isi username GitHub asli dulu." >&2
  exit 1
fi

echo "==> Setelan merge di $FULL: hanya squash merge, branch terhapus otomatis setelah merge"
gh api -X PATCH "repos/$FULL" \
  -F allow_squash_merge=true \
  -F allow_merge_commit=false \
  -F allow_rebase_merge=false \
  -F delete_branch_on_merge=true \
  -F allow_update_branch=true \
  -f squash_merge_commit_title=PR_TITLE \
  -f squash_merge_commit_message=PR_BODY >/dev/null

echo "==> Label"
label() {
  gh label create "$1" --repo "$FULL" --color "$2" --description "$3" --force >/dev/null
  echo "    $1"
}
label "modul:sales"      "1f77b4" "Modul penjualan dan piutang"
label "modul:purchasing" "ff7f0e" "Modul pembelian dan hutang"
label "modul:inventory"  "2ca02c" "Modul stok dan HPP"
label "modul:finance"    "9467bd" "Modul jurnal dan laporan"
label "modul:shared"     "7f7f7f" "Kontrak bersama: StockLedger, JournalPoster"
label "user-story"       "0e8a16" "Fitur dari sudut pandang pengguna"
label "aturan-bisnis"    "b60205" "Aturan bisnis BR-xx yang wajib punya test"
label "bug"              "d73a4a" "Ada yang tidak berjalan semestinya"
label "dokumentasi"      "0075ca" "Blueprint, dokumen modul, ADR"
label "butuh-diskusi"    "fbca04" "Perlu dibahas saat standup atau dengan mentor"

echo "==> Milestone"
milestone() {
  if gh api "repos/$FULL/milestones" -f title="$1" -f due_on="$2" >/dev/null 2>&1; then
    echo "    $1"
  else
    echo "    $1 (sudah ada, dilewati)"
  fi
}
# Tenggat 23:59 WIB = 16:59 UTC
milestone "Minggu 1-4: Pahami bisnis"                       "2027-01-08T16:59:59Z"
milestone "Minggu 5-7: Desain"                              "2027-01-29T16:59:59Z"
milestone "Sprint 1 (minggu 8-9): Irisan tipis"             "2027-02-12T16:59:59Z"
milestone "Sprint 2 (minggu 10-11): Alur lengkap"           "2027-02-26T16:59:59Z"
milestone "Minggu 12: Laporan dan stabilisasi"              "2027-03-05T16:59:59Z"
milestone "Minggu 14-16: Mental produksi"                   "2027-04-02T16:59:59Z"
milestone "Minggu 17-18: Demo day dan penutupan"            "2027-04-13T16:59:59Z"

echo "==> Proteksi branch main"
gh api -X PUT "repos/$FULL/branches/main/protection" --input - >/dev/null <<'JSON'
{
  "required_status_checks": { "strict": true, "contexts": ["tests"] },
  "enforce_admins": false,
  "required_pull_request_reviews": {
    "required_approving_review_count": 1,
    "require_code_owner_reviews": true,
    "dismiss_stale_reviews": false
  },
  "restrictions": null,
  "required_conversation_resolution": true,
  "allow_force_pushes": false,
  "allow_deletions": false
}
JSON
echo "    main: wajib PR, 1 approve dari code owner, CI 'tests' hijau, branch harus up to date,"
echo "          semua komentar review harus di-resolve"

echo "==> Papan Projects (opsional)"
if NUM=$(gh project create --owner "$ORG" --title "Mini ERP PKL" --format json --jq .number 2>/dev/null); then
  echo "    Project #$NUM dibuat. Hubungkan ke repo lewat halaman Project > ... > Settings > Manage access,"
  echo "    atau dari repo: tab Projects > Link a project."
else
  echo "    Dilewati. Buat manual di https://github.com/orgs/$ORG/projects, atau jalankan dulu:"
  echo "    gh auth refresh -s project"
fi

echo
echo "Selesai. Langkah berikutnya: undang siswa dengan scripts/undang-siswa.sh"
