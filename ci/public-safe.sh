#!/usr/bin/env bash
# Fail if a tracked file holds a pattern from ci/banned.txt, or a name from the
# repository secret PUBLIC_SAFE_EXTRA (one name on each line, plain text).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
mapfile -t files < <(git ls-files | grep -v -x -e ci/banned.txt -e ci/allowed.txt)
allow="$(grep -v -e '^#' -e '^$' ci/allowed.txt || true)"
hits=""

report() {
  if [ -n "$allow" ]; then
    grep -v -i -E -e "$allow" || true
  else
    cat
  fi
}

while IFS= read -r pattern; do
  case "$pattern" in ''|'#'*) continue ;; esac
  found="$(grep -n -H -i -E -e "$pattern" -- "${files[@]}" | report || true)"
  if [ -n "$found" ]; then
    hits+="Pattern: $pattern"$'\n'"$found"$'\n'
  fi
done < ci/banned.txt

if [ -n "${PUBLIC_SAFE_EXTRA:-}" ]; then
  while IFS= read -r name; do
    name="${name%$'\r'}"
    [ -z "$name" ] && continue
    found="$(grep -n -H -i -F -e "$name" -- "${files[@]}" | report || true)"
    if [ -n "$found" ]; then
      # Do not print the private name. Print only where it is.
      hits+="A private name from PUBLIC_SAFE_EXTRA:"$'\n'"$(cut -d: -f1,2 <<<"$found")"$'\n'
    fi
  done <<<"$PUBLIC_SAFE_EXTRA"
else
  echo "NOTE: PUBLIC_SAFE_EXTRA is not set. The scan uses only ci/banned.txt."
fi

if [ -n "$hits" ]; then
  printf '%s' "$hits"
  echo "FAIL: remove the private or internal text above."
  exit 1
fi
echo "PASS: no banned pattern found in ${#files[@]} files."
