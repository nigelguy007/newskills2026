#!/usr/bin/env bash
# Install the JulieMango remade skills into the user's global Claude Code skills directory.
#
#   ./install.sh                 install into ~/.claude/skills
#   CLAUDE_SKILLS_DIR=/some/dir ./install.sh
#
# Existing skills with the same name that were not installed by this script are moved to
# ~/.claude/newskills-backup/<timestamp>/ before being replaced. Skills installed by this script
# carry a marker file, so re-running the script updates them in place.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
backup_root="$HOME/.claude/newskills-backup"
stamp="$(date -u +%Y%m%dT%H%M%SZ)"
marker=".juliemango-newskills"

mkdir -p "$dest"
installed=0; replaced=0; backed_up=0

for src in "$here"/skills/*/; do
  slug="$(basename "$src")"
  target="$dest/$slug"
  if [ -e "$target" ] && [ ! -f "$target/$marker" ]; then
    mkdir -p "$backup_root/$stamp"
    mv "$target" "$backup_root/$stamp/$slug"
    backed_up=$((backed_up+1))
  elif [ -d "$target" ]; then
    rm -rf "$target"
    replaced=$((replaced+1))
  fi
  cp -R "$src" "$target"
  touch "$target/$marker"
  installed=$((installed+1))
done

echo "Installed $installed skills into $dest (updated $replaced previously installed; moved $backed_up existing skills to $backup_root/$stamp)."
