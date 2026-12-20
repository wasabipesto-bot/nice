#!/bin/bash
# One worker of the second C12 run:   worker2.sh RUNDIR PROGRAM JOB W     (started by runjob2.sh, not by hand)
#
# Walks RUNDIR/blocks2.txt ("idx first last nbases weight") in order.  A block is skipped if done/NNNNN.gz or
# failed/NNNNN exists.  Claim: a private directory holding an owner file ("JOB W HOST PID TIME") is renamed with
# "mv -T" (one rename(2): atomic, fails if the target exists and is not empty) to claims/NNNNN/g.G, where G is one
# more than the highest generation present.  Of two workers trying the same G only one succeeds, so a block is
# never held by two workers.  A claim is stale when its job has no heartbeat (alive/JOB, touched every minute by
# runjob2.sh) for STALE_MIN minutes, or when its owner ran on this host and that PID is gone; a stale claim is
# superseded by generation G+1 (the stale one is left in place, so the numbers only grow).
# For a block the worker runs, once,   PROGRAM run first last   into out/NNNNN.JOB.W.tmp and accepts the output
# only if: exit code 0; last line "DONE first last"; every other line is a J, A, W or S line; the S lines name
# exactly the block's bases, in order (b % 5 != 1).  Then gzip -> done/NNNNN.gz.JOB.W.tmp -> rename to
# done/NNNNN.gz (atomic).  Exit code 1..127 (c12x v2: 3 closed-form self-check, 4 write error, 5 allocation,
# 6 word-check self-check, 7 impossible expansion) or a wrong output: kept in failed/, marker failed/NNNNN, not
# retried, and run/HALT is written: no worker of any job takes another block, the jobs end and say so loudly.
# A signal (time limit) kills the program, deletes the partial output and releases the claim: the block is redone
# by a later job.  After a pass that took a block, another pass (to pick up stale claims); stop after a pass that
# took none.  Log: logs/JOB/w.W.log.
RUN=$1; PROG=$2; JOB=$3; W=$4
PKGVER=2
STALE_MIN=${STALE_MIN:-10}
cd "$RUN" || exit 1
HOST=$(hostname)
log=logs/$JOB/w.$W.log
id=; gen=; tmp=; child=
now() { date -u +%FT%TZ; }
release() {   # give up our own claim (rename away first: the claim name never points at an empty directory)
  if [ -n "$gen" ]; then
    local r="claims/.rel.$id.$JOB.$W.$$"
    mv -T "claims/$id/g.$gen" "$r" 2>/dev/null && rm -rf "$r"
  fi
  gen=
}
on_signal() {
  [ -n "$child" ] && kill "$child" 2>/dev/null
  [ -n "$tmp" ] && rm -f "$tmp" "$tmp.err" "done/$id.gz.$JOB.$W.tmp"
  release
  echo "$(now) worker $W stopped by a signal; block ${id:--} released, partial output deleted" >> "$log"
  exit 143
}
trap on_signal TERM INT HUP
stale() {     # stale OWNERFILE: exit 0 if the claim's owner is gone
  local oj ow oh op ot
  read -r oj ow oh op ot 2>/dev/null < "$1" || return 1      # unreadable: treat as live (it is being written)
  if [ "$oh" = "$HOST" ] && [ -n "$op" ] && ! kill -0 "$op" 2>/dev/null; then return 0; fi
  [ -n "$(find "alive/$oj" -mmin "-$STALE_MIN" 2>/dev/null)" ] && return 1
  return 0
}
claim() {     # claim block $id; sets gen on success
  local g=0 x n
  mkdir -p "claims/$id" 2>/dev/null
  for x in "claims/$id"/g.*; do
    [ -e "$x" ] || continue
    n=${x##*/g.}; [ "$n" -gt "$g" ] && g=$n
  done
  if [ "$g" -gt 0 ] && ! stale "claims/$id/g.$g/owner"; then return 1; fi
  local c="claims/.new.$JOB.$W.$$"
  rm -rf "$c"; mkdir "$c" || return 1
  echo "$JOB $W $HOST $$ $(now)" > "$c/owner"
  if mv -T "$c" "claims/$id/g.$((g + 1))" 2>/dev/null; then
    gen=$((g + 1))
    [ "$g" -gt 0 ] && echo "$(now) block $id: claim g.$g ($(cut -d' ' -f1-4 "claims/$id/g.$g/owner" 2>/dev/null)) was stale; taken as g.$gen" >> "$log"
    return 0
  fi
  rm -rf "$c"; return 1
}
check_out() { # check_out FILE FIRST LAST N: the output is complete and names exactly the block's bases
  awk -v f="$2" -v l="$3" -v n="$4" '
    BEGIN { b = f; while (b % 5 == 1) b++; ns = 0; bad = 0 }
    /^S / { if ($2 != b) bad = 1; ns++; b++; while (b % 5 == 1) b++; last = $0; next }
    /^[JAW] / { last = $0; next }
    { if ($0 != "DONE " f " " l) bad = 1; last = $0; nd++ }
    END { if (bad || nd != 1 || last != "DONE " f " " l || ns != n || b <= l) exit 1; exit 0 }' "$1"
}
echo "$(now) worker $W pid $$ host $HOST start; package version $PKGVER; program $PROG" >> "$log"
pass=0; total=0
while :; do
  pass=$((pass + 1)); took=0
  while read -r idx first last n wt <&3; do
    id=$(printf %05d "$idx")
    if [ -e HALT ]; then
      echo "$(now) worker $W: run/HALT exists (a failed block): stops without taking more blocks" >> "$log"; exit 3
    fi
    [ -e "done/$id.gz" ] && continue
    [ -e "failed/$id" ] && continue
    claim || { id=; continue; }
    if [ -e "done/$id.gz" ]; then release; id=; continue; fi    # finished by someone between our test and our claim
    took=$((took + 1))
    tmp=out/$id.$JOB.$W.tmp; t0=$(date +%s)
    "$PROG" run "$first" "$last" > "$tmp" 2> "$tmp.err" < /dev/null &
    child=$!; wait "$child"; rc=$?; child=
    if [ "$rc" -ge 128 ]; then                                   # killed by a signal: not a program failure
      rm -f "$tmp" "$tmp.err"; release
      echo "$(now) block $id interrupted (rc=$rc): partial output deleted, claim released; worker stops" >> "$log"
      exit 1
    fi
    if [ "$rc" -eq 0 ] && check_out "$tmp" "$first" "$last" "$n" \
       && gzip -n -c "$tmp" > "done/$id.gz.$JOB.$W.tmp" && mv -f "done/$id.gz.$JOB.$W.tmp" "done/$id.gz"; then
      rm -f "$tmp" "$tmp.err"; release; total=$((total + 1))
      echo "$(now) block $id done: bases $first..$last ($n) in $(( $(date +%s) - t0 )) s" >> "$log"
    else
      rm -f "done/$id.gz.$JOB.$W.tmp"
      mv -f "$tmp" "failed/$id.$JOB.$W.out"; mv -f "$tmp.err" "failed/$id.$JOB.$W.err"
      case $rc in
        0) why="the output check failed (or gzip/rename failed: disk full?)" ;;
        2) why="range refused or usage error" ;;
        3) why="closed-form digit or inverse SELF-CHECK failed" ;;
        4) why="write error on the output (disk full?)" ;;
        5) why="memory allocation failed" ;;
        6) why="word-check SELF-CHECK failed" ;;
        7) why="impossible expansion (no repeat within the cap)" ;;
        *) why="unexpected exit code" ;;
      esac
      msg="block $id (bases $first..$last) FAILED: exit code $rc: $why; job $JOB worker $W host $HOST; output in failed/$id.$JOB.$W.out/.err"
      echo "$(now) $msg" > "failed/$id"
      echo "$(now) $msg" > "HALT.$JOB.$W.$$"; mv -n "HALT.$JOB.$W.$$" HALT; rm -f "HALT.$JOB.$W.$$"
      release
      echo "$(now) FAILED $msg; run/HALT written: every worker of every job stops after its current block" >> "$log"
      exit 3
    fi
    id=; tmp=
  done 3< blocks2.txt
  [ "$took" -eq 0 ] && break
done
echo "$(now) worker $W: no block left after $pass passes ($total done by this worker)" >> "$log"
exit 0
