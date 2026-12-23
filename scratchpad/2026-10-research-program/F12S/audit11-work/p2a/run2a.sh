#!/bin/bash
# auditor phase 2a (memory cap: systemd user scope MemoryMax=4G; ulimit -v 4G stops lean creating threads): Mathlib-free part of the round-6 manifest, from an empty build/, one file at a time
cd ~/research/f12s-r6-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$PWD/build
mkdir -p build logs
echo "start $(date -u +%FT%TZ) pid $$ lean $(lean --version | head -1)" > run2a.log
for F in $(cat order.txt); do
  nice -n 19 python3 -I -c "
import subprocess, resource, time, sys
t=time.time()
r=subprocess.run(['systemd-run','--user','--scope','--quiet','-p','MemoryMax=4G','timeout','900','lean','-o','build/$F.olean','src/$F.lean'],stdout=open('logs/$F.log','w'),stderr=subprocess.STDOUT)
print('$F exit %d wall_s %.1f peak_MB %d' % (r.returncode, time.time()-t, resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024))
sys.exit(r.returncode)" >> run2a.log
  e=$?
  if [ $e -ne 0 ]; then echo "STOP at $F exit $e" >> run2a.log; head -c 3000 logs/$F.log >> run2a.log; break; fi
  if grep -qi "sorry\|error" logs/$F.log; then echo "STOP at $F: sorry/error in log" >> run2a.log; break; fi
done
echo "end $(date -u +%FT%TZ)" >> run2a.log
