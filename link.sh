#!/bin/bash
# Links every skill and agent here to where Claude Code looks for it. Safe to run again.
set -euo pipefail
here=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
status=0

# link <file or folder here> <folder Claude Code reads>
link() {
  local target="$2/$(basename "$1")"
  if [[ -L $target ]]; then
    [[ $(readlink "$target") == "$1" ]] && return
    # Only a link into this folder is ours to change.
    [[ $(readlink "$target") == "$here"/* ]] || { echo "skipped, links elsewhere: $target" >&2; status=1; return; }
  elif [[ -e $target ]]; then
    echo "skipped, a real file is there: $target" >&2; status=1; return
  fi
  mkdir -p "$2"
  ln -sfn "$1" "$target"
  echo "linked $target"
}

drop_dead() {
  local l
  for l in "$1"/*; do
    [[ -L $l && ! -e $l && $(readlink "$l") == "$here"/* ]] && rm "$l" && echo "removed dead link $l"
  done
  return 0
}

shopt -s nullglob
for dir in "$HOME/.claude/skills" "$HOME/.claude/agents"; do drop_dead "$dir"; done
for s in "$here"/skills/*/; do
  link "${s%/}" "$HOME/.claude/skills"
done
for a in "$here"/agents/*.md; do link "$a" "$HOME/.claude/agents"; done
exit $status
