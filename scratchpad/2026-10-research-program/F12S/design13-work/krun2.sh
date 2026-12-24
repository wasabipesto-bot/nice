#!/bin/bash
# usage: krun2.sh DIR Name [timeout_s] [rss_cap_MB]
# Mathlib-free compile of DIR/Name.lean to DIR/Name.olean on eventeo (the module imports R13Chk only, so it is
# not a Mathlib-importing compile and does not take the shared lock).  One process, nice 19.  The wrapper watches
# its own lean child (recorded PID) ten times a second and kills it when its resident memory passes the cap
# (default 2000 MB) or the time limit (default 900 s).  One line per run in DIR/krun.log:
#   END Name exit <code> wall_s <s> peak_rss_MB <MB> <UTC time> [KILLED ...]
# A module whose .olean exists and is newer than its source is skipped (line SKIP), so a batch can be restarted.
DIR=$1
F=$2
T=${3:-900}
CAP=${4:-2000}
cd "$DIR" || exit 1
export LEAN_PATH=$PWD
L=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean
if [ -f "$F.olean" ] && [ "$F.olean" -nt "$F.lean" ]; then
  echo "SKIP $F $(date -u +%H:%M:%SZ)" >> krun.log
  exit 0
fi
nice -n 19 python3 -I -W ignore -c "
import subprocess, resource, datetime, time, os, signal
log=open('krun.log','a')
now=lambda: datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%SZ')
log.write('START $F '+now()+'\n'); log.flush()
t=time.time()
p=subprocess.Popen(['$L','-o','$F.olean.part','$F.lean'],stdout=open('$F.log','w'),stderr=subprocess.STDOUT)
killed=''
while p.poll() is None:
    time.sleep(0.1)
    try:
        rss=int(open('/proc/%d/statm'%p.pid).read().split()[1])*4096//2**20
    except Exception:
        rss=0
    if rss>$CAP or time.time()-t>$T:
        os.kill(p.pid, signal.SIGKILL); killed=' KILLED rss_MB %d'%rss
if p.returncode==0 and not killed:
    os.replace('$F.olean.part','$F.olean')
elif os.path.exists('$F.olean.part'):
    os.remove('$F.olean.part')
log.write('END $F exit %d wall_s %.1f peak_rss_MB %d %s%s\n'%(p.returncode,time.time()-t,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024,now(),killed))
"
