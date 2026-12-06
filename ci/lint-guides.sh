#!/usr/bin/env bash
# Lint each Markdown file with STE and ai-tells. First prove that both styles
# load for a file in a subfolder, so a broken setup cannot pass in silence.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
vale sync
probe="oss/zz-probe.md"
trap 'rm -f "$probe"' EXIT
printf 'The app knows the user.\n\nThis detail matters.\n' > "$probe"
vale --output=line "$probe" > "$RUNNER_TEMP/probe.out" || true
cat "$RUNNER_TEMP/probe.out"
grep -q "STE.Personification" "$RUNNER_TEMP/probe.out"
grep -q "ai-tells\." "$RUNNER_TEMP/probe.out"
rm -f "$probe"
echo "PASS: STE and ai-tells load for files in subfolders."
git ls-files -z '*.md' | xargs -0 vale
