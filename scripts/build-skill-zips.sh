#!/usr/bin/env bash
# Packages each skill as a standalone zip for upload to claude.ai
# (Settings > Capabilities > Skills) or for sharing one skill on its own.
# Shared templates are copied into each zip so the skill works outside the plugin.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
rm -rf "$out"
mkdir -p "$out"

for skill_dir in "$root"/skills/*/; do
  name="$(basename "$skill_dir")"
  stage="$(mktemp -d)"
  cp -R "$skill_dir" "$stage/$name"
  mkdir -p "$stage/$name/templates"
  cp "$root"/templates/*.md "$stage/$name/templates/"
  rm -f "$stage/$name/templates/README.md"
  (cd "$stage" && zip -qr "$out/$name.zip" "$name")
  rm -rf "$stage"
  echo "built dist/$name.zip"
done
