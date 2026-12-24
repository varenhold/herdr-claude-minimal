#!/usr/bin/env bash
# Installs the claude-minimal layout for the Herdr desktop app. See README.md.
set -euo pipefail

usage() {
  cat <<'U'
Usage: ./install.sh [--keys] [--claude-dir DIR]

  --keys            also set the four new-tab shortcuts in keys.json
                    (replaces what those keys do now; keys.json is backed up)
  --claude-dir DIR  folder the Claude Code shortcuts start in (default: ~)
U
}

keys=0 claude_dir="$HOME"
while [ $# -gt 0 ]; do
  case "$1" in
    --keys) keys=1 ;;
    --claude-dir) [ $# -ge 2 ] || { usage >&2; exit 2; }; claude_dir="$2"; shift ;;
    -h|--help) usage; exit ;;
    *) usage >&2; exit 2 ;;
  esac
  shift
done

for cmd in herdr-app claude git jq; do
  command -v "$cmd" >/dev/null || { echo "Missing program: $cmd" >&2; exit 1; }
done
claude_dir="$(cd "$claude_dir" && pwd)"

repo="$(cd "$(dirname "$0")" && pwd)"
app="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
[ -d "$app/mods" ] || { echo "$app has no mods folder: start Herdr once first." >&2; exit 1; }
if [ "$keys" = 1 ] && [ ! -f "$app/keys.json" ]; then
  echo "$app/keys.json not found: start Herdr once first." >&2; exit 1
fi

# Henri Beck's mods, at the commit this layout was tested with.
upstream="https://github.com/HenriBeck/herdr-plugins"
commit="69f0858c9a0ddbc7c2a6533c15f62ef7c99f8bb9"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
git clone --quiet "$upstream.git" "$tmp/upstream"
git -C "$tmp/upstream" checkout --quiet "$commit"

# Never overwrites a mod or layout you already have.
add_mod() {
  local name="$1" src="$2" dest="$app/mods/$1"
  if [ -e "$dest" ]; then
    echo "kept     mods/$name (already there)"
  else
    mkdir "$dest"
    cp "$src"/*.js* "$dest/"
    find "$src" -name '*.svg' -exec cp {} "$dest/" \;
    echo "added    mods/$name"
  fi
  herdr-app check "$dest"
}
add_mod claude-usage "$tmp/upstream/claude-usage/mod"
add_mod claude-context "$tmp/upstream/claude-context/mod"
add_mod tabs-usage "$repo/mods/tabs-usage"

layout="$app/layouts/claude-minimal.json"
if [ -e "$layout" ]; then
  echo "kept     layouts/claude-minimal.json (already there)"
else
  mkdir -p "$app/layouts"
  cp "$repo/layouts/claude-minimal.json" "$layout"
  echo "added    layouts/claude-minimal.json"
fi

if [ "$keys" = 1 ]; then
  backup="$app/keys.json.backup-$(date +%Y%m%d-%H%M%S)"
  jq --arg home "$HOME" --arg dir "$claude_dir" --slurpfile new "$repo/keys.json" '
    . * ($new[0] | walk(if . == "@HOME@" then $home elif . == "@CLAUDE_DIR@" then $dir else . end))
  ' "$app/keys.json" > "$tmp/keys.json"
  cp "$app/keys.json" "$backup"
  cat "$tmp/keys.json" > "$app/keys.json"
  echo "updated  keys.json (backup: $backup)"
fi

claude plugin marketplace add HenriBeck/herdr-plugins
claude plugin install herdr-claude-usage@herdr-plugins
claude plugin install herdr-claude-context@herdr-plugins

cat <<'U'

Done. Restart open Claude Code sessions (or run /reload-plugins in them), then
switch to the layout with ctrl-shift-l or:

  herdr-app do layout.switch '{"name":"claude-minimal"}'
U
