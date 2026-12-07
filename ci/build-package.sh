#!/usr/bin/env bash
# Build the Vale package. The zip holds one folder, STE/, with the rule files.
# Usage: OUT=/abs/path/STE.zip bash ci/build-package.sh
set -euo pipefail
out="${OUT:?Set OUT to the absolute path of the zip}"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
rm -f "$out"
cd "$root/vale"
zip -q -r -X "$out" STE
unzip -l "$out"
