#!/bin/bash
# One worker of the prime-m bridge run.   worker.sh RUNDIR ID      (started by start.sh; do not start by hand)
#
# Takes the blocks of RUNDIR/blocks.txt in ascending order. A block is skipped if done/blk_NNNN.out.gz exists or if
# it is claimed (claims/NNNN, created by an atomic mkdir). For each base b of the block it runs
#     bridge run b b+1        (the unmodified XII-6 program, ../bridge next to this script)
# appending the complete output to out/blk_NNNN.out.tmp, and requires rc = 0 and last line "DONE b b+1".
# When every base is there the file is gzipped to done/blk_NNNN.out.gz.tmp and renamed to done/blk_NNNN.out.gz.
# A failure leaves the claim and the partial file (renamed .failed), logs FAIL and goes on with the next block;
# start.sh clears such claims, so a restart retries the block. SIGTERM stops the running bridge too.
# Logs: logs/worker.ID.log (blocks), logs/times.ID.txt ("b wall_seconds" per base).
HERE=$(cd "$(dirname "$0")" && pwd)
BR=$HERE/bridge
cd "$1" || exit 1
w=$2
mkdir -p claims done out logs
log=logs/worker.$w.log
child=
trap '[ -n "$child" ] && kill "$child" 2>/dev/null; echo "$(date -u +%FT%TZ) worker $w pid=$$ stopped by signal" >> "$log"; exit 143' TERM INT HUP
echo "$(date -u +%FT%TZ) worker $w pid=$$ start" >> "$log"
while read -r idx n first last sumb <&3; do
  id=$(printf %04d "$idx")
  [ -f "done/blk_$id.out.gz" ] && continue
  mkdir "claims/$id" 2>/dev/null || continue
  echo "worker=$w pid=$$ $(date -u +%FT%TZ)" > "claims/$id/owner"
  t0=$(date +%s); tmp=out/blk_$id.out.tmp; : > "$tmp"; fail=0
  while read -r b <&4; do
    s=$EPOCHREALTIME
    "$BR" run "$b" "$((b + 1))" >> "$tmp" </dev/null &
    child=$!; wait "$child"; rc=$?; child=
    if [ "$rc" -ne 0 ] || [ "$(tail -n 1 "$tmp")" != "DONE $b $((b + 1))" ]; then
      fail=1; echo "$(date -u +%FT%TZ) FAIL block $id base $b rc=$rc" >> "$log"; break
    fi
    echo "$b $(awk -v a="$s" -v z="$EPOCHREALTIME" 'BEGIN{printf "%.3f", z - a}')" >> "logs/times.$w.txt"
  done 4< "blocks/$id.txt"
  if [ "$fail" -eq 0 ] && [ "$(grep -c '^DONE ' "$tmp")" -eq "$n" ] \
     && gzip -n -c "$tmp" > "done/blk_$id.out.gz.tmp" && mv "done/blk_$id.out.gz.tmp" "done/blk_$id.out.gz"; then
    rm -f "$tmp"
    echo "$(date -u +%FT%TZ) block $id done bases=$n first=$first last=$last secs=$(( $(date +%s) - t0 ))" >> "$log"
  else
    mv "$tmp" "out/blk_$id.out.failed"; rm -f "done/blk_$id.out.gz.tmp"
    echo "$(date -u +%FT%TZ) block $id FAILED (claim kept until restart)" >> "$log"
  fi
  python3 -I "$HERE/progress.py" . > /dev/null 2>&1 </dev/null
done 3< blocks.txt
echo "$(date -u +%FT%TZ) worker $w pid=$$ no block left" >> "$log"
python3 -I "$HERE/progress.py" . > /dev/null 2>&1 </dev/null
exit 0
