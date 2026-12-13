#!/usr/bin/env bash
# Mengundang siswa ke organization lewat tim "siswa-pkl", dengan akses Write ke repo.
#
# Pemakaian : bash scripts/undang-siswa.sh <organization> <repo> <username1> [username2 ...]
# Contoh    : bash scripts/undang-siswa.sh kopisanasini-pkl mini-erp andi-rpl budi-rpl citra-rpl dewi-rpl
# Syarat    : GitHub CLI sudah login sebagai owner organization.
set -euo pipefail

ORG="${1:?Isi nama organization}"
REPO="${2:?Isi nama repo}"
shift 2
if [ "$#" -lt 1 ]; then
  echo "Isi minimal satu username GitHub siswa." >&2
  exit 1
fi

TEAM="siswa-pkl"

if ! gh api "orgs/$ORG/teams/$TEAM" >/dev/null 2>&1; then
  gh api "orgs/$ORG/teams" -f name="$TEAM" -f privacy=closed -f description="Siswa PKL RPL" >/dev/null
  echo "==> Tim $TEAM dibuat"
fi

gh api -X PUT "orgs/$ORG/teams/$TEAM/repos/$ORG/$REPO" -f permission=push >/dev/null
echo "==> Tim $TEAM punya akses Write ke $ORG/$REPO"

for user in "$@"; do
  gh api -X PUT "orgs/$ORG/teams/$TEAM/memberships/$user" -f role=member >/dev/null
  echo "    undangan terkirim: $user"
done

echo
echo "Minta siswa menerima undangan lewat email atau di https://github.com/$ORG"
