#!/bin/bash
# N4 (ours): compile ONE module of Z12/n4-lean under the shared Lean lock (one Lean process on the machine).
# usage: compile.sh N4/Name      (src/N4/Name.lean -> build/N4/Name.olean; module name N4.Name)
# The outside package's compiled modules are READ from the auditor's build directory through LEAN_PATH; nothing is
# written there. Status file logs/N4/Name.status (START, EXIT code, END, wall time, peak RSS of lean); Lean's output
# logs/N4/Name.log; logs/N4/Name.queued holds this script's PID and the sha256 prefix of the source compiled.
R=$HOME/research/n4-lean
cd "$R/src" || exit 1
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$HOME/research/nice1-audit/leanpath.txt"):$HOME/research/nice1-audit/build:$R/build"
F=$1
[ -f "$F.lean" ] || { echo "no source $F.lean"; exit 1; }
mkdir -p "$R/build/$(dirname "$F")" "$R/logs/$(dirname "$F")"
rm -f "$R/logs/$F.status"
echo "QUEUED $(date -u +%Y-%m-%dT%H:%M:%SZ) pid $$ sha256 $(sha256sum "$F.lean" | cut -c1-16)" > "$R/logs/$F.queued"
flock "$HOME/research/pr-lean.lock" nice -n 19 python3 -I -c "
import subprocess, resource, datetime, time, sys, os
R, F = sys.argv[1], sys.argv[2]
out = ['START ' + datetime.datetime.utcnow().isoformat() + 'Z']
t = time.time()
r = subprocess.run(['timeout', '1500', 'lean', '-o', R + '/build/' + F + '.olean', F + '.lean'],
                   stdin=subprocess.DEVNULL, stdout=open(R + '/logs/' + F + '.log', 'w'), stderr=subprocess.STDOUT)
if r.returncode != 0 and os.path.exists(R + '/build/' + F + '.olean'):
    os.remove(R + '/build/' + F + '.olean')
out.append('EXIT %d' % r.returncode)
out.append('END ' + datetime.datetime.utcnow().isoformat() + 'Z wall_s %.1f' % (time.time() - t))
out.append('peak_rss_MB %d' % (resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024))
open(R + '/logs/' + F + '.status', 'w').write('\n'.join(out) + '\n')
print('\n'.join(out))
" "$R" "$F"
head -c 6000 "$R/logs/$F.log"
