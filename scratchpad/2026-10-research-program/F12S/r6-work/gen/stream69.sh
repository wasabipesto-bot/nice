#!/bin/bash
# stream69.sh ORDER LOG (builder D): compile Mathlib-free row files OUTSIDE the shared lock (peak ~1.5-2 GB each),
# nice -n 5, timeout 900, into the shared build/; one line per file (exit, wall, peak) appended to LOG; stop at the
# first failure; last line "STREAM DONE" on success.
cd ~/research/f12s-r6 || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):build
echo "STREAM START $(date -u +%FT%TZ) pid $$ order $1" >> $2
while read F; do
  [ -z "$F" ] && continue
  OUT=$(nice -n 5 python3 -I -c "
import subprocess, resource, time, datetime
t=time.time()
r=subprocess.run(['timeout','900','lean','-o','build/$F.olean','src/$F.lean'],stdout=open('logs/$F.log','w'),stderr=subprocess.STDOUT)
print(r.returncode, datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ'), '%.1f'%(time.time()-t), resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024)
")
  set -- $OUT "$2"; EX=$1
  echo "$F exit=$1 end/wall=$2 $3 peakMB=$4" >> $5
  set -- "$EX" "$5"; LOGF=$2
  if [ "$EX" != "0" ]; then echo "STREAM STOPPED at $F $(date -u +%FT%TZ)" >> $LOGF; exit 1; fi
done < $1
echo "STREAM DONE $(date -u +%FT%TZ)" >> $2
