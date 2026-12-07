#!/usr/bin/env bash
# Build STE.zip, install it with "vale sync" as a project does, and lint sample files.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
OUT="$work/STE.zip" bash "$root/ci/build-package.sh"

proj="$work/project"
mkdir -p "$proj/styles"
cd "$proj"
cat > .vale.ini <<INI
StylesPath = styles
MinAlertLevel = suggestion
Packages = $work/STE.zip

[*.md]
BasedOnStyles = STE

[off.md]
BasedOnStyles = STE
STE.Personification = NO
INI

vale sync
test -f styles/STE/Motivation.yml
test -f styles/STE/Personification.yml

echo "The app knows the due date of each book." > bad.md
echo "The app stores the due date of each book." > good.md
cp bad.md off.md

if vale --output=line bad.md > bad.out; then
  echo "FAIL: vale passed bad.md"; exit 1
fi
cat bad.out
grep -q "STE.Personification" bad.out
vale good.md
vale off.md
echo "PASS: the STE package installs and lints."
