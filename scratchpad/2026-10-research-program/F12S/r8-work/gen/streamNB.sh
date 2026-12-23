#!/bin/bash
# streamNB.sh ORDER LOG (builder H, round 8, leg N5): compile Mathlib-free NB files OUTSIDE the shared lock, one at a
# time, each `lean` inside a systemd user scope with MemoryMax=2G, nice 19, timeout 900; one line per file
# (name, exit, end, wall, peak MB) appended to LOG; a failed file is logged and the stream goes on; last line
# "STREAM DONE <utc>". Started detached with nohup by builder H.
ORDER=$1
LOGFILE=$2
cd ~/research/f12s-r6 || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):build
echo "STREAM START $(date -u +%FT%TZ) pid $$ order $ORDER" >> "$LOGFILE"
while read F; do
  [ -z "$F" ] && continue
  OUT=$(python3 -I -c "
import subprocess, resource, time, datetime
t=time.time()
r=subprocess.run(['systemd-run','--user','--scope','--quiet','-p','MemoryMax=2G','nice','-n','19','timeout','900','lean','-o','build/$F.olean','src/$F.lean'],stdout=open('logs/$F.log','w'),stderr=subprocess.STDOUT)
print(r.returncode, datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ'), '%.1f'%(time.time()-t), resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024)
")
  set -- $OUT
  echo "$F exit=$1 end=$2 wall=$3 peakMB=$4" >> "$LOGFILE"
done < "$ORDER"
echo "STREAM DONE $(date -u +%FT%TZ)" >> "$LOGFILE"
