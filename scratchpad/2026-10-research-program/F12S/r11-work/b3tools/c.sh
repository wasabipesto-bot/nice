#!/bin/bash
# builder 3: copy src/<Name>.lean to eventeo and compile it there through the shared compile.sh; filtered output
cd /home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/r11-work/src || exit 1
for F in "$@"; do
  scp -q "$F.lean" claude@eventeo:research/f12s-r6/src/ || exit 1
  echo "== $F (ivory $(date -u +%T)) lines $(wc -l < $F.lean)"
  ssh claude@eventeo "~/research/f12s-r6/compile.sh $F 2>&1 | grep -E '^(START|EXIT|END|peak)'; cd ~/research/f12s-r6; grep -E 'axioms|sorry' logs/$F.log; grep -A${ERRN:-14} ': error' logs/$F.log | head -${LINES_ERR:-120}; ls -la --time-style=+%T build/$F.olean"
done
