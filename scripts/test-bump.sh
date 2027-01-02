#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

# Simulate a sparse checkout that omits the root marketplace manifest.
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT
mkdir -p "$stage/scripts"
cp scripts/bump.sh "$stage/scripts/"
cp -R plugins "$stage/"

if bash "$stage/scripts/bump.sh" patch; then
  echo "Expected bump to fail without the marketplace manifest" >&2
  exit 1
fi
diff -r plugins "$stage/plugins"

cp -R .claude-plugin "$stage/"
bash "$stage/scripts/bump.sh" 9.8.7
grep -q '"version": "9.8.7"' "$stage/.claude-plugin/marketplace.json"
grep -q '"version": "9.8.7"' "$stage/plugins/obsidian/plugin.json"
