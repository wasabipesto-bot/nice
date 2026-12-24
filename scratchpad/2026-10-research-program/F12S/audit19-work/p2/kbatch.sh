#!/bin/bash
# usage: kbatch.sh DIR LIST [timeout_s] [rss_cap_MB]
# runs krun2.sh on every module name of the file LIST, one after the other (one process), in the order given;
# stops before the next module when the file DIR/STOP exists; writes "BATCH_DONE <list> <UTC time>" (or
# "BATCH_STOPPED ...") into DIR/krun.log at the end.  Start it with nohup and record its PID:
#   nohup ./kbatch.sh DIR LIST > DIR/batch.<name>.out 2>&1 & echo $! > DIR/batch.<name>.pid
# Two batches on disjoint lists may run side by side (each lean process stays below the cap).
DIR=$1
LIST=$2
HERE=$(cd "$(dirname "$0")" && pwd)
while read -r NAME; do
  [ -z "$NAME" ] && continue
  if [ -f "$DIR/STOP" ]; then
    echo "BATCH_STOPPED $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/krun.log"
    exit 0
  fi
  "$HERE/krun2.sh" "$DIR" "$NAME" "${3:-900}" "${4:-2000}"
done < "$LIST"
echo "BATCH_DONE $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/krun.log"
