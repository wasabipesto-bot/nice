#!/bin/bash
# audit 14 (round 9) rebuild from an EMPTY build/ in ~/research/f12s-r9-audit. order.txt: NAME REL KIND SHA TAKE.
# TAKE=T: .olean copied from ~/research/f12s-r8-audit/build (that tree's source sha256 equals ours, checked by the
# planner against its order.txt, and re-checked here against its src/). KIND=F (Mathlib-free): outside the lock in a
# 4 GB user scope, one at a time. KIND=M: batches of <= 8 per lock acquisition, no new module after 150 s of holding.
# Restartable: skips modules that driver.log records as "exit 0" or "TAKEN".
cd ~/research/f12s-r9-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):$PWD/build
export PYTHONWARNINGS=ignore
LOCK=~/research/pr-lean.lock
R8=~/research/f12s-r8-audit
done_already() { grep -qE "^$1 (exit 0 |TAKEN)" driver.log 2>/dev/null; }
echo "START $(date -u +%FT%TZ) lean $(lean --version | head -1)"
status=0
mapfile -t LINES < order.txt
n=${#LINES[@]}; i=0
while [ $i -lt $n ] && [ $status -eq 0 ]; do
  read m rel k h t <<< "${LINES[$i]}"
  if done_already $m; then i=$((i+1)); continue; fi
  got=$(sha256sum src/$rel | cut -c1-64); [ "$got" = "$h" ] || { echo "SHA MISMATCH $m"; status=9; break; }
  if [ "$t" = T ]; then
    r8h=$(sha256sum $R8/src/$rel | cut -c1-64)
    if [ "$r8h" = "$h" ] && [ -f $R8/build/${rel%.lean}.olean ]; then
      mkdir -p build/$(dirname $rel); cp $R8/build/${rel%.lean}.olean build/${rel%.lean}.olean
      [ -f $R8/build/${rel%.lean}.ilean ] && cp $R8/build/${rel%.lean}.ilean build/${rel%.lean}.ilean
      echo "$m TAKEN from f12s-r8-audit sha $h"
    else echo "TAKEOVER REFUSED $m"; status=8; fi
    i=$((i+1)); continue
  fi
  if [ "$k" = F ]; then
    systemd-run --user --scope -q -p MemoryMax=4G nice -n 10 python3 -I wrap.py $m $rel || { status=$?; echo "FAILED $m status $status"; }
    i=$((i+1)); continue
  fi
  batch=(); j=$i
  while [ $j -lt $n ] && [ ${#batch[@]} -lt 8 ]; do
    read bm brel bk bh bt <<< "${LINES[$j]}"
    [ "$bk" = M ] && [ "$bt" = - ] || break
    if ! done_already $bm; then
      got=$(sha256sum src/$brel | cut -c1-64); [ "$got" = "$bh" ] || { echo "SHA MISMATCH $bm"; status=9; break; }
      batch+=("$bm $brel")
    fi
    j=$((j+1))
  done
  [ $status -eq 0 ] || break
  printf '%s\n' "${batch[@]}" > batch.txt
  echo "BATCH $(date -u +%T) ${#batch[@]} modules (waiting for lock)"
  flock $LOCK bash -c 's=$SECONDS; while read bm brel; do [ $((SECONDS-s)) -ge 150 ] && break; nice -n 10 python3 -I wrap.py $bm $brel || { echo "FAILED $bm status $?"; exit 1; }; done < batch.txt' || status=1
  i=$((i+1)); while [ $i -lt $j ] && done_already $(echo "${LINES[$i]}" | cut -d" " -f1); do i=$((i+1)); done
done
if [ $status -eq 0 ]; then
  echo "--- autoImplicit off (elaboration only, no olean): ai.txt"
  grep " F$" ai.txt | while read m rel k; do
    systemd-run --user --scope -q -p MemoryMax=4G nice -n 10 python3 -I wrap.py ai_$m $rel -D autoImplicit=false -D relaxedAutoImplicit=false --no-olean || echo "AI-FAIL $m"
  done
  grep " M$" ai.txt > aiM.txt
  split -l 6 -d aiM.txt aiM_
  for f in aiM_*; do
    flock $LOCK bash -c "while read m rel k; do nice -n 10 python3 -I wrap.py ai_\$m \$rel -D autoImplicit=false -D relaxedAutoImplicit=false --no-olean || echo AI-FAIL \$m; done < $f"
  done
  echo "--- forbidden-construct grep over src (comments included; hits listed)"
  grep -rnE "native_decide|ofReduceBool|implemented_by|@\[extern|\bunsafe\b|csimp|^\s*axiom\b|\bsorry\b|\badmit\b|trustCompiler|\bopaque\b|debug\.skipKernelTC" src | grep -v "^src/[^:]*:[0-9]*:.*\(--\|/-\|-/\|\`\)" | head -50
  echo "--- forbidden grep end"
fi
echo "END $(date -u +%FT%TZ) status $status"
echo "status $status" > DONE2
