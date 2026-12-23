#!/bin/bash
# batch69.sh ORDERFILE LOG  (builder D): compile the listed files one by one through compile.sh (the shared lock),
# letting other builders interleave: before each file wait (max 2 min) until no other log changed in the last 60 s.
# Logs exit code, wall and peak memory of each file; stops at the first failure.
cd ~/research/f12s-r6 || exit 1
ORDER=$1; LOG=$2
echo "BATCH START $(date -u +%FT%TZ) pid $$ order $ORDER" >> $LOG
while read F; do
  [ -z "$F" ] && continue
  for i in $(seq 1 12); do
    other=$(find logs -name '*.log' -newermt '-60 seconds' ! -name 'R6Rows69*' ! -name 'R6Tab69OK*' ! -name 'R6Check69.log' ! -name 'R6Check69Sound[A-M].log' ! -name 'R6CheckD69*' | head -1)
    [ -z "$other" ] && break
    sleep 10
  done
  OUT=$(./compile.sh $F 2>/dev/null)
  EX=$(echo "$OUT" | grep '^EXIT' | awk '{print $2}')
  WALL=$(echo "$OUT" | grep '^END' | awk '{print $2, $4}')
  PK=$(echo "$OUT" | grep '^peak' | awk '{print $2}')
  echo "$F exit=$EX end/wall=$WALL peakMB=$PK" >> $LOG
  if [ "$EX" != "0" ]; then echo "BATCH STOPPED at $F $(date -u +%FT%TZ)" >> $LOG; exit 1; fi
done < $ORDER
echo "BATCH DONE $(date -u +%FT%TZ)" >> $LOG
