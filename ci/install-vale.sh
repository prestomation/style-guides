#!/usr/bin/env bash
# Install a pinned Vale release and check its SHA-256 sum.
set -euo pipefail
version="3.9.6"
sum="dd8519d9bdf381a3b1a30f1df7f6e589b69ec1e38a495e4bd9af8e450703dde0"
name="vale_${version}_Linux_64-bit.tar.gz"
dir="${RUNNER_TEMP:?}/vale-bin"
mkdir -p "$dir"
curl -sSfL -o "$dir/$name" "https://github.com/vale-cli/vale/releases/download/v${version}/${name}"
echo "$sum  $dir/$name" | sha256sum --check --strict
tar -xzf "$dir/$name" -C "$dir" vale
echo "$dir" >> "$GITHUB_PATH"
"$dir/vale" --version
