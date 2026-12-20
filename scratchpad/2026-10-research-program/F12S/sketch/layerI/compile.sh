#!/bin/bash
# usage: compile.sh Name   (compiles src/Name.lean to build/Name.olean under the shared lock)
# wall time from date -u inside the lock; peak RSS of lean from getrusage(RUSAGE_CHILDREN)
cd ~/research/f12s-layeri || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):build
F=$1
flock ~/research/pr-lean.lock nice -n 10 python3 -I -c "
import subprocess, resource, datetime, time
print('START', datetime.datetime.utcnow().isoformat()+'Z')
t=time.time()
r=subprocess.run(['timeout','900','lean','-o','build/$F.olean','src/$F.lean'],stdout=open('logs/$F.log','w'),stderr=subprocess.STDOUT)
print('EXIT', r.returncode)
print('END', datetime.datetime.utcnow().isoformat()+'Z', 'wall_s %.1f'%(time.time()-t))
print('peak_rss_MB', resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024)
"
head -c 8000 logs/$F.log
