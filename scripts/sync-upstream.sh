#!/usr/bin/env bash
# Refresh the vendored skills from bkbatchelor/skills (the canonical copies).
#   scripts/sync-upstream.sh            sync from upstream main
#   scripts/sync-upstream.sh <ref>      sync from a branch, tag or commit
# Overwrites skills/docs-curator and skills/heavy-file-ingestion, then prints the commit to record in the README.
set -euo pipefail
ref="${1:-main}"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
url="${SKILLS_REPO_URL:-https://github.com/bkbatchelor/skills.git}"
git clone -q "$url" "$tmp/skills"
git -C "$tmp/skills" checkout -q "$ref"
sync_one() { # <upstream path> <name>
  rm -rf "$root/skills/$2"; mkdir -p "$root/skills"
  cp -R "$tmp/skills/$1" "$root/skills/$2"; rm -rf "$root/skills/$2/.git"
}
sync_one docs/docs-curator docs-curator
sync_one research/heavy-file-ingestion heavy-file-ingestion
echo "Synced from $url at $(git -C "$tmp/skills" rev-parse HEAD)"
echo "Record that commit in README.md (Upstream section) and re-apply any local patch listed there."
