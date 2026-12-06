#!/usr/bin/env bash
# Fail if a line in a Markdown file is longer than 100 characters.
set -euo pipefail
export LC_ALL=C.UTF-8
cd "$(dirname "${BASH_SOURCE[0]}")/.."
fail=0
while IFS= read -r -d '' file; do
  if ! awk -v f="$file" 'length() > 100 {
      printf "%s:%d: %d characters\n", f, NR, length(); bad = 1 }
      END { exit bad }' "$file"; then
    fail=1
  fi
done < <(git ls-files -z '*.md')
if [ "$fail" -ne 0 ]; then
  echo "FAIL: write lines of 100 characters or fewer."; exit 1
fi
echo "PASS: all Markdown lines are 100 characters or fewer."
