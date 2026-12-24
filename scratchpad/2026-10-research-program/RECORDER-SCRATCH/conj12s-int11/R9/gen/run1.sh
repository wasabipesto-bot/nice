#!/bin/bash
# builder M, L9: compile ONE Mathlib-free kernel file outside the lock, niced; prints exit, wall, peak
cd ~/research/f12s-r6 || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat leanpath.txt):build
F=$1
nice -n 19 python3 -I -c "
import subprocess, resource, datetime, time
print('START', datetime.datetime.now(datetime.timezone.utc).isoformat())
t=time.time()
r=subprocess.run(['timeout','300','lean','-o','build/$F.olean','src/$F.lean'],stdout=open('logs/$F.log','w'),stderr=subprocess.STDOUT)
print('EXIT', r.returncode)
print('END', datetime.datetime.now(datetime.timezone.utc).isoformat(), 'wall_s %.1f'%(time.time()-t))
print('peak_rss_MB', resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024)
"
head -c 3000 logs/$F.log
