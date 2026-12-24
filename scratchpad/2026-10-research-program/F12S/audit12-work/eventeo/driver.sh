#!/bin/bash
# round-7 audit, phase 2 (pattern: round-8 auditor's driver2.sh and the round-6 auditor's driver2b.sh, read not
# edited). Lines "name rel kind sha AI|X". Mathlib-dependent (M) modules in batches of at most 8 per acquisition of
# the shared lock, no new module after 150 s of holding; Mathlib-free (F) ones outside the lock, one at a time, in a
# 5 GB systemd scope. AI = elaboration with autoImplicit off, no olean (a failure is recorded, does not stop).
cd ~/research/f12s-r7-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):$PWD/build:$HOME/research/f12s-audit10/build
export PYTHONWARNINGS=ignore
LOCK=~/research/pr-lean.lock
AIF="-D autoImplicit=false -D relaxedAutoImplicit=false --no-olean"
done_already() { grep -qE "^$1 (exit 0 |AIDONE)" driver.log 2>/dev/null; }
echo "START $(date -u +%FT%TZ) pid $$ lean $(lean --version | head -1)"
status=0
mapfile -t LINES < order.txt
n=${#LINES[@]}; i=0
while [ $i -lt $n ] && [ $status -eq 0 ]; do
  read m rel k h ai <<< "${LINES[$i]}"
  if done_already $m; then i=$((i+1)); continue; fi
  got=$(sha256sum src/$rel | cut -c1-64); [ "$got" = "$h" ] || { echo "SHA MISMATCH $m"; status=9; break; }
  if [ "$k" = F ]; then
    fl=""; [ "$ai" = AI ] && fl="$AIF"
    systemd-run --user --scope -q -p MemoryMax=5G nice -n 19 python3 -I wrap.py $m $rel $fl
    e=$?; if [ $e -ne 0 ]; then if [ "$ai" = AI ]; then echo "AI-FAIL $m"; else status=$e; echo "FAILED $m status $e"; fi; fi
    i=$((i+1)); continue
  fi
  batch=(); j=$i
  while [ $j -lt $n ] && [ ${#batch[@]} -lt 8 ]; do
    read bm brel bk bh bai <<< "${LINES[$j]}"
    [ "$bk" = M ] || break
    if ! done_already $bm; then
      got=$(sha256sum src/$brel | cut -c1-64); [ "$got" = "$bh" ] || { echo "SHA MISMATCH $bm"; status=9; break; }
      batch+=("$bm $brel $bai")
    fi
    j=$((j+1))
  done
  [ $status -eq 0 ] || break
  printf '%s\n' "${batch[@]}" > batch.txt
  echo "BATCH $(date -u +%T) ${#batch[@]} modules (waiting for lock)"
  flock $LOCK bash -c 's=$SECONDS; while read bm brel bai; do [ $((SECONDS-s)) -ge 150 ] && break;
    if [ "$bai" = AI ]; then nice -n 10 python3 -I wrap.py $bm $brel '"$AIF"' || echo "AI-FAIL $bm";
    else nice -n 10 python3 -I wrap.py $bm $brel || { echo "FAILED $bm status $?"; exit 1; }; fi; done < batch.txt' || status=1
  # an AI line that ran and failed is recorded (AI-FAIL) and not re-queued
  while read bm brel bai; do [ "$bai" = AI ] && grep -q "^$bm exit " driver.log && ! grep -q "^$bm exit 0 " driver.log && echo "$bm AIDONE"; done < batch.txt
done
echo "--- forbidden-construct grep over src/ (round 7 + drafts + Audit12) and ref6/ (round-6 sources of the taken-over oleans)"
grep -nE 'sorry|admit|^\s*axiom |native_decide|ofReduceBool|trustCompiler|unsafe|implemented_by|extern|csimp' src/*.lean ref6/*.lean > grep.txt; echo "grep hits: $(wc -l < grep.txt) (grep.txt)"
grep -h "depends on axioms\|does not depend on any axioms" logs/*.log > axioms.txt; echo "axiom lines: $(wc -l < axioms.txt) (axioms.txt)"
echo "END $(date -u +%FT%TZ) status $status"
echo "status $status" > DONE2
