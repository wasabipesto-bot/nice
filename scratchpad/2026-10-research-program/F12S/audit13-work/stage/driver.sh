#!/bin/bash
# round-8 audit rebuild from empty (auditor of round 8). Sequential; Mathlib-dependent files under the shared lock,
# Mathlib-free files outside it in a systemd user scope with MemoryMax=4G.
cd ~/research/f12s-r8-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):$PWD/build
LOCK=~/research/pr-lean.lock
run() { # kind name rel [args]
  local k=$1; shift
  if [ "$k" = M ]; then flock $LOCK nice -n 10 python3 -I wrap.py "$@"
  else systemd-run --user --scope -q -p MemoryMax=4G nice -n 10 python3 -I wrap.py "$@"; fi
}
echo "START $(date -u +%FT%TZ) lean $(lean --version | head -1)"
sha256sum $(awk '{print "src/"$2}' order.txt) src/AuditM3.lean > sources.sha256
status=0
while read m rel k h; do
  got=$(sha256sum src/$rel | cut -c1-64)
  [ "$got" = "$h" ] || { echo "SHA MISMATCH $m"; status=9; break; }
  run $k $m $rel || { status=$?; echo "FAILED $m status $status"; grep -m5 -n error logs/$m.log; break; }
done < order.txt
if [ $status -eq 0 ]; then
  run M AuditM3 AuditM3.lean || { status=$?; echo "FAILED AuditM3"; }
fi
if [ $status -eq 0 ]; then
  echo "--- autoImplicit off (elaboration only, no olean)"
  for m in R8SDefs R8SDefs2 R8SVanish R8STest R8SRanks R8SExtractCore R8SExtract R8SFcut R8SPass R8SFinal R8SCheckSoundA R8SCheckSoundB R8SCheckSoundC R8SLedgerRows R8SM3H R8SMiddle R8SPair R8SCross R8SCrossStage R8SM3 R8SLink; do
    flock $LOCK nice -n 10 python3 -I wrap.py ai_$m $m.lean -D autoImplicit=false -D relaxedAutoImplicit=false --no-olean || echo "AI-FAIL $m"
  done
  for m in R8SCheck; do
    systemd-run --user --scope -q -p MemoryMax=4G nice -n 10 python3 -I wrap.py ai_$m $m.lean -D autoImplicit=false -D relaxedAutoImplicit=false --no-olean || echo "AI-FAIL $m"
  done
fi
echo "END $(date -u +%FT%TZ) status $status"
echo "status $status" > DONE
