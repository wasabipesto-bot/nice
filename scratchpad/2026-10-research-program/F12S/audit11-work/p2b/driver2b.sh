#!/bin/bash
# round-6 audit, phase 2b (pattern of the round-8 auditor's driver2.sh, read not edited): Mathlib-dependent
# modules in batches of at most 8 per acquisition of the shared lock, no new module after 150 s of holding;
# Mathlib-free ones outside the lock in a 4 GB systemd scope. Lines "name rel kind sha [AI]"; AI = elaboration
# with autoImplicit off, no olean, a failure is recorded (AI-FAIL) and does not stop the run.
cd ~/research/f12s-r6-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat ~/research/f12s-r6/leanpath.txt):$PWD/build:$HOME/research/f12s-audit10/build
export PYTHONWARNINGS=ignore
LOCK=~/research/pr-lean.lock
AIF="-D autoImplicit=false -D relaxedAutoImplicit=false --no-olean"
done_already() { grep -q "^$1 exit " driver2b.log 2>/dev/null; }
echo "START2B $(date -u +%FT%TZ) pid $$ lean $(lean --version | head -1)"
status=0
mapfile -t LINES < order2b.txt
n=${#LINES[@]}; i=0
while [ $i -lt $n ] && [ $status -eq 0 ]; do
  read m rel k h ai <<< "${LINES[$i]}"
  if done_already $m; then i=$((i+1)); continue; fi
  if [ "$h" != "-" ]; then got=$(sha256sum src/$rel | cut -c1-64); [ "$got" = "$h" ] || { echo "SHA MISMATCH $m"; status=9; break; }; fi
  if [ "$k" = F ]; then
    fl=""; [ "$ai" = AI ] && fl="$AIF"
    systemd-run --user --scope -q -p MemoryMax=4G nice -n 19 python3 -I wrap.py $m $rel $fl
    e=$?; if [ $e -ne 0 ]; then if [ "$ai" = AI ]; then echo "AI-FAIL $m"; else status=$e; echo "FAILED $m status $e"; fi; fi
    i=$((i+1)); continue
  fi
  batch=(); j=$i
  while [ $j -lt $n ] && [ ${#batch[@]} -lt 8 ]; do
    read bm brel bk bh bai <<< "${LINES[$j]}"
    [ "$bk" = M ] || break
    if ! done_already $bm; then
      if [ "$bh" != "-" ]; then got=$(sha256sum src/$brel | cut -c1-64); [ "$got" = "$bh" ] || { echo "SHA MISMATCH $bm"; status=9; break; }; fi
      batch+=("$bm $brel ${bai:-X}")
    fi
    j=$((j+1))
  done
  [ $status -eq 0 ] || break
  printf '%s\n' "${batch[@]}" > batch2b.txt
  echo "BATCH $(date -u +%T) ${#batch[@]} modules (waiting for lock)"
  flock $LOCK bash -c 's=$SECONDS; while read bm brel bai; do [ $((SECONDS-s)) -ge 150 ] && break;
    if [ "$bai" = AI ]; then nice -n 10 python3 -I wrap.py $bm $brel '"$AIF"' || echo "AI-FAIL $bm";
    else nice -n 10 python3 -I wrap.py $bm $brel || { echo "FAILED $bm status $?"; exit 1; }; fi; done < batch2b.txt' || status=1
done
echo "END $(date -u +%FT%TZ) status $status"
echo "status $status" > DONE2B
