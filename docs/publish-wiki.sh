#!/usr/bin/env bash
# Run from an authenticated checkout after creating the first GitHub Wiki page.
# Default is a preview. Existing wiki pages are never replaced.
set -euo pipefail
case "${1:-}" in
  ""|--publish) ;;
  *) echo 'Usage: bash docs/publish-wiki.sh [--publish]' >&2; exit 2 ;;
esac
src="$(cd "$(dirname "$0")/wiki" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
git clone --quiet https://github.com/jaf1887/nexus-kernel-m14x.wiki.git "$tmp/wiki"
cd "$tmp/wiki"
git rev-parse --verify HEAD >/dev/null || { echo 'Create the first Wiki page on GitHub first.' >&2; exit 1; }
for page in "$src"/*.md; do
  name="Nexus-$(basename "$page")"
  if git ls-files | grep -ixF "${name}" >/dev/null; then
    echo "Page exists: $name. Stopping without pushing." >&2
    exit 1
  fi
  sed -E 's/\]\(([A-Za-z]+)\.md\)/](Nexus-\1)/g' "$page" > "$name"
  git add -- "$name"
done
git diff --cached --stat
if [[ "${1:-}" != --publish ]]; then
  echo 'Preview only. Run again with --publish to add these pages.'
  exit 0
fi
git commit -m 'Add Nexus Kernel reference and troubleshooting guides'
git push origin HEAD
echo 'https://github.com/jaf1887/nexus-kernel-m14x/wiki/Nexus-Home'
