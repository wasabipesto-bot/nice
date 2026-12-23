#!/bin/bash
# round-8 audit rebuild, restart 2 (batched lock): skips modules that driver.log/driver2.log already record as
# "exit 0" (compiled in this directory from the empty build/ of 21:22 UTC); Mathlib-dependent modules in batches of
# at most 8 per lock acquisition; Mathlib-free modules outside the lock in a 4 GB systemd scope.
cd ~/research/f12s-r8-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):$PWD/build
export PYTHONWARNINGS=ignore
LOCK=~/research/pr-lean.lock
done_already() { grep -q "^$1 exit 0 " driver.log driver2.log 2>/dev/null; }
echo "START2 $(date -u +%FT%TZ) lean $(lean --version | head -1)"
status=0
mapfile -t LINES < order.txt
LINES+=("AuditM3 AuditM3.lean M -")
n=${#LINES[@]}; i=0
while [ $i -lt $n ] && [ $status -eq 0 ]; do
  read m rel k h <<< "${LINES[$i]}"
  if done_already $m; then i=$((i+1)); continue; fi
  if [ "$h" != "-" ]; then got=$(sha256sum src/$rel | cut -c1-64); [ "$got" = "$h" ] || { echo "SHA MISMATCH $m"; status=9; break; }; fi
  if [ "$k" = F ]; then
    systemd-run --user --scope -q -p MemoryMax=4G nice -n 10 python3 -I wrap.py $m $rel || { status=$?; echo "FAILED $m status $status"; }
    i=$((i+1)); continue
  fi
  # a batch of up to 8 consecutive Mathlib-dependent modules not yet done
  batch=()
  j=$i
  while [ $j -lt $n ] && [ ${#batch[@]} -lt 8 ]; do
    read bm brel bk bh <<< "${LINES[$j]}"
    [ "$bk" = M ] || break
    if ! done_already $bm; then
      if [ "$bh" != "-" ]; then got=$(sha256sum src/$brel | cut -c1-64); [ "$got" = "$bh" ] || { echo "SHA MISMATCH $bm"; status=9; break; }; fi
      batch+=("$bm $brel")
    fi
    j=$((j+1))
  done
  [ $status -eq 0 ] || break
  printf '%s\n' "${batch[@]}" > batch.txt
  echo "BATCH $(date -u +%T) ${#batch[@]} modules (waiting for lock)"
  # hold the lock at most ~150 s: no new module starts after that; the rest are queued again (skipped once done)
  flock $LOCK bash -c 's=$SECONDS; while read bm brel; do [ $((SECONDS-s)) -ge 150 ] && break; nice -n 10 python3 -I wrap.py $bm $brel || { echo "FAILED $bm status $?"; exit 1; }; done < batch.txt' || status=1
done
if [ $status -eq 0 ]; then
  echo "--- autoImplicit off (elaboration only, no olean)"
  printf '%s\n' R8SDefs R8SDefs2 R8SVanish R8STest R8SRanks R8SExtractCore R8SExtract R8SFcut > ai1.txt
  printf '%s\n' R8SPass R8SFinal R8SCheckSoundA R8SCheckSoundB R8SCheckSoundC R8SLedgerRows R8SM3H R8SMiddle > ai2.txt
  printf '%s\n' R8SPair R8SCross R8SCrossStage R8SM3 R8SLink > ai3.txt
  for f in ai1.txt ai2.txt ai3.txt; do
    flock $LOCK bash -c "while read m; do nice -n 10 python3 -I wrap.py ai_\$m \$m.lean -D autoImplicit=false -D relaxedAutoImplicit=false --no-olean || echo AI-FAIL \$m; done < $f"
  done
  systemd-run --user --scope -q -p MemoryMax=4G nice -n 10 python3 -I wrap.py ai_R8SCheck R8SCheck.lean -D autoImplicit=false -D relaxedAutoImplicit=false --no-olean || echo "AI-FAIL R8SCheck"
fi
echo "END $(date -u +%FT%TZ) status $status"
echo "status $status" > DONE
