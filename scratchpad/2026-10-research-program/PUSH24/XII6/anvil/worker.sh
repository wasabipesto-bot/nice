#!/bin/bash
# One worker of the Anvil run.   worker.sh RUNDIR BRIDGE TIER_HI JOB W      (started by runjob.sh; not by hand)
#
# Walks RUNDIR/blocks.txt in order ("idx lo hi nbases sumb", block = bases lo < b <= hi, b % 5 != 1) up to the tier's
# last block. A block is skipped if done/blk_NNNNN.out.gz exists or failed/NNNNN exists. It is taken by an atomic
# mkdir of claims/NNNNN (owner file: "JOB W host time"). A claim whose job has no heartbeat (alive/JOB touched every
# minute by runjob.sh) for STALE_MIN minutes is stale (time limit, dead node): it is renamed away atomically and the
# block is taken again. For a taken block the worker runs, once,
#     BRIDGE run lo+1 hi+1                (the unmodified XII-6 program: every base of the block, all digits)
# into out/blk_NNNNN.JOB.W.tmp and accepts it only with exit 0, last line "DONE lo+1 hi+1" and nbases S lines;
# then gzips it to done/blk_NNNNN.out.gz.JOB.W.tmp and renames that to done/blk_NNNNN.out.gz (atomic).
# A program error (exit 1..127 or a wrong ending) keeps the output as failed/blk_NNNNN.JOB.W.out, writes
# failed/NNNNN, and goes on; a signal (time limit, SIGTERM) releases the claim and stops the worker.
# After a pass that took at least one block the worker makes another pass (to pick up stale claims); it stops after
# a pass that took none. Log: logs/JOB/worker.W.log.
RUN=$1; BR=$2; TIERHI=$3; JOB=$4; W=$5
PKGVER=2
STALE_MIN=${STALE_MIN:-10}
cd "$RUN" || exit 1
log=logs/$JOB/worker.$W.log
id=; tmp=; child=
now() { date -u +%FT%TZ; }
release() {   # drop our own claim on block $id
  if [ -n "$id" ] && [ "$(cut -d' ' -f1,2 "claims/$id/owner" 2>/dev/null)" = "$JOB $W" ]; then rm -rf "claims/$id"; fi
}
trap '[ -n "$child" ] && kill "$child" 2>/dev/null; rm -f "$tmp" "$tmp.err"; release; echo "$(now) worker $W stopped by signal (block $id released)" >> "$log"; exit 143' TERM INT HUP
echo "$(now) worker $W pid=$$ host=$(hostname) start tier_hi=$TIERHI package version $PKGVER" >> "$log"
pass=0
while :; do
  pass=$((pass + 1)); took=0
  while read -r idx lo hi n sumb <&3; do
    [ "$hi" -le "$TIERHI" ] || break
    id=$(printf %05d "$idx")
    [ -e "done/blk_$id.out.gz" ] && continue
    [ -e "failed/$id" ] && continue
    if ! mkdir "claims/$id" 2>/dev/null; then
      owner=$(cat "claims/$id/owner" 2>/dev/null); oj=${owner%% *}
      [ -n "$oj" ] && [ "$oj" != "$JOB" ] || { id=; continue; }
      [ -n "$(find "alive/$oj" -mmin "-$STALE_MIN" 2>/dev/null)" ] && { id=; continue; }   # owner job alive
      mv "claims/$id" "claims/.stale.$id.$JOB.$W.$$" 2>/dev/null || { id=; continue; }
      mkdir "claims/$id" 2>/dev/null || { id=; continue; }
      echo "$(now) block $id: reclaimed from stale claim of job $oj" >> "$log"
    fi
    echo "$JOB $W $(hostname) $(now)" > "claims/$id/owner"
    if [ -e "done/blk_$id.out.gz" ]; then release; id=; continue; fi
    took=$((took + 1))
    tmp=out/blk_$id.$JOB.$W.tmp; t0=$(date +%s)
    "$BR" run "$((lo + 1))" "$((hi + 1))" > "$tmp" 2> "$tmp.err" </dev/null &
    child=$!; wait "$child"; rc=$?; child=
    if [ "$rc" -ge 128 ]; then   # killed by a signal (time limit, OOM): not a program failure
      rm -f "$tmp" "$tmp.err"; release
      echo "$(now) block $id interrupted (rc=$rc), claim released; worker stops" >> "$log"; exit 1
    fi
    ns=$(grep -c '^S ' "$tmp")
    if [ "$rc" -eq 0 ] && [ "$ns" -eq "$n" ] && [ "$(tail -n 1 "$tmp")" = "DONE $((lo + 1)) $((hi + 1))" ] \
       && gzip -n -c "$tmp" > "done/blk_$id.out.gz.$JOB.$W.tmp" && mv "done/blk_$id.out.gz.$JOB.$W.tmp" "done/blk_$id.out.gz"; then
      rm -f "$tmp" "$tmp.err"; release
      echo "$(now) block $id done lo=$lo hi=$hi bases=$n secs=$(( $(date +%s) - t0 ))" >> "$log"
    else
      rm -f "done/blk_$id.out.gz.$JOB.$W.tmp"
      mv "$tmp" "failed/blk_$id.$JOB.$W.out"; mv "$tmp.err" "failed/blk_$id.$JOB.$W.err"
      echo "$(now) rc=$rc S-lines=$ns of $n job=$JOB worker=$W" > "failed/$id"; release
      echo "$(now) FAIL block $id rc=$rc S-lines=$ns of $n" >> "$log"
    fi
    id=; tmp=
  done 3< blocks.txt
  [ "$took" -eq 0 ] && break
done
echo "$(now) worker $W: no block left in the tier after $pass passes" >> "$log"
exit 0
