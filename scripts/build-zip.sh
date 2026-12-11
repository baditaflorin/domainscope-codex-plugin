#!/usr/bin/env bash
# Builds the ChatGPT plugin directory upload: only the package files, no git, no marketplace, no scripts.
set -euo pipefail
cd "$(dirname "$0")/.."
v=$(python3 -c 'import json;print(json.load(open(".codex-plugin/plugin.json"))["version"])')
grep -q 'TODO-owner' .codex-plugin/plugin.json && echo "WARNING: demo_recording_url still a placeholder" >&2
out="dist/domainscope-$v.zip"; mkdir -p dist; rm -f "$out"
zip -qr "$out" .codex-plugin .mcp.json skills assets LICENSE README.md -x '*.DS_Store'
unzip -l "$out" | tail -n +1
echo "$out"
