#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
skill_name="codex-lightweight-scripts"
target_root="${HOME}/.codex/skills/${skill_name}"

rm -rf "$target_root"
mkdir -p "$target_root"

cp "$repo_root/SKILL.md" "$target_root/"
cp -R "$repo_root/agents" "$target_root/"
cp -R "$repo_root/scripts" "$target_root/"
rm -f "$target_root/scripts/install-skill/powershell/run.ps1"
rm -f "$target_root/scripts/install-skill/bash/run.sh"

echo "Installed ${skill_name} to ${target_root}"
