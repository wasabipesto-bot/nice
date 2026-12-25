#!/bin/bash
# usage: kbatch14.sh DIR LIST [timeout_s] [rss_cap_MB]
# runs krun14.sh on every module name of the file LIST, one after the other (one process), in the order given;
# stops before the next module when the file DIR/STOP exists; writes "BATCH_DONE <list> <UTC time>" (or
# "BATCH_STOPPED ...") into DIR/krun.log at the end.  It writes its own PID to DIR/pids.log first
# ("PID batch <pid> <list> <time>", and "GONE batch ..." at the end); krun14.sh adds the PIDs of every process it
# starts.  Start it detached; the launcher needs no PID of its own bookkeeping, the file has them all:
#   nohup ./kbatch14.sh DIR LIST > DIR/batch.<name>.out 2>&1 &
# To stop: touch DIR/STOP (the batch ends before its next module); to stop at once, kill exactly the PIDs of
# DIR/pids.log that have a PID line and no GONE line, the batch first, then krun, watch, lean.
# Two or three batches on disjoint lists may run side by side (each lean process stays below the cap).
DIR=$1
LIST=$2
HERE=$(cd "$(dirname "$0")" && pwd)
echo "PID batch $$ $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/pids.log"
while read -r NAME; do
  [ -z "$NAME" ] && continue
  if [ -f "$DIR/STOP" ]; then
    echo "BATCH_STOPPED $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/krun.log"
    echo "GONE batch $$ $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/pids.log"
    exit 0
  fi
  "$HERE/krun14a.sh" "$DIR" "$NAME" "${3:-900}" "${4:-2000}"
done < "$LIST"
echo "BATCH_DONE $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/krun.log"
echo "GONE batch $$ $LIST $(date -u +%H:%M:%SZ)" >> "$DIR/pids.log"
