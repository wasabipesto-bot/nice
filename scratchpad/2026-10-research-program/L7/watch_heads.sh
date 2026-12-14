#!/bin/bash
# Daily change check of the repositories on the watch list (L7/WATCH.md). Prints one line per repository:
#   same     <repo> <head>
#   CHANGED  <repo> <recorded> -> <new>
#   ERROR    <repo> (could not be read)
# Usage: L7/watch_heads.sh            (compare only; changes nothing)
#        L7/watch_heads.sh --accept   (after the changes were read and recorded: store the new heads)
# The recorded heads are in L7/watch_heads.txt (repo, head, date the head was recorded).
cd "$(dirname "$0")" || exit 1
f=watch_heads.txt
tmp=$(mktemp -p . .watch.XXXXXX)
while read -r repo old rest; do
  [ -z "$repo" ] && continue
  case "$repo" in \#*) echo "$repo $old $rest" >> "$tmp"; continue;; esac
  new=$(timeout 30 git ls-remote "https://github.com/$repo" HEAD 2>/dev/null | cut -f1)
  if [ -z "$new" ]; then echo "ERROR    $repo (could not be read)"; echo "$repo $old $rest" >> "$tmp"; continue; fi
  if [ "$new" = "$old" ]; then echo "same     $repo ${new:0:7}"; echo "$repo $old $rest" >> "$tmp"
  else echo "CHANGED  $repo ${old:0:7} -> ${new:0:7}"
    if [ "$1" = "--accept" ]; then echo "$repo $new $(date -u +%Y-%m-%d)" >> "$tmp"; else echo "$repo $old $rest" >> "$tmp"; fi
  fi
done < "$f"
if [ "$1" = "--accept" ]; then mv "$tmp" "$f"; else rm -f "$tmp"; fi
