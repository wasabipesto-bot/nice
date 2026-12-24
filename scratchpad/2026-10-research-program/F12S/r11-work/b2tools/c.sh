#!/bin/bash
# builder 2: copy src/<Name>.lean to eventeo and compile it there through the shared compile.sh; filter output
cd /home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/r11-work/src || exit 1
for F in "$@"; do
  scp -q "$F.lean" claude@eventeo:research/f12s-r6/src/ || exit 1
  echo "== $F (ivory $(date -u +%T))"
  ssh claude@eventeo "~/research/f12s-r6/compile.sh $F 2>&1 | grep -v -i deprecat | grep -E '^(START|EXIT|END|peak)|error|axioms|sorry|^src/.*:[0-9]+:[0-9]+: error' ; grep -A12 ': error' ~/research/f12s-r6/logs/$F.log | head -${LINES_ERR:-80}"
done
