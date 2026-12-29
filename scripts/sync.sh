#!/usr/bin/env bash
# Copia as skills de terceiros. Só escreve em plugins/android e plugins/web.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone --quiet --depth 1 https://github.com/android/skills.git "$tmp/android"
git clone --quiet --depth 1 https://github.com/vercel-labs/agent-skills.git "$tmp/web"

# Android: cada pasta com SKILL.md passa para plugins/android/skills/<nome>
rm -rf plugins/android/skills
mkdir -p plugins/android/skills
find "$tmp/android" -name SKILL.md -not -path '*/.git/*' | while read -r f; do
  dir=$(dirname "$f")
  dest="plugins/android/skills/$(basename "$dir")"
  if [ -e "$dest" ]; then echo "Nome repetido: $dest" >&2; exit 1; fi
  cp -R "$dir" "$dest"
done
cp "$tmp/android/LICENSE.txt" plugins/android/LICENSE.txt
if [ -f "$tmp/android/NOTICE" ]; then cp "$tmp/android/NOTICE" plugins/android/NOTICE; fi

# Web: só as duas skills escolhidas
rm -rf plugins/web/skills
mkdir -p plugins/web/skills
for s in react-best-practices web-design-guidelines; do
  cp -R "$tmp/web/skills/$s" "plugins/web/skills/$s"
done
echo "Android: $(ls plugins/android/skills | wc -l) skills; Web: $(ls plugins/web/skills | wc -l) skills"
