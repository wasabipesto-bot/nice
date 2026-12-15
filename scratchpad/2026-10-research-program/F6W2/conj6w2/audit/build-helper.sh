#!/bin/bash
# Auditor's copy of the mirror's build.sh, pointed at the audit checkout (same caps: systemd user scope
# MemoryMax=12G MemorySwapMax=0, nice 10, timeout 540; peak RSS = ru_maxrss of children). usage: build-helper.sh <module>
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj6w2
mkdir -p build logs
m=$1
src=src/$m.lean; [ "$m" = Check ] && src=Check.lean; [ "$m" = Audit ] && src=Audit.lean
echo "=== $m start $(date -u +%H:%M:%S)" >> logs/$m.log
s=$(date +%s)
systemd-run --user --scope --quiet -p MemoryMax=12G -p MemorySwapMax=0 \
nice -n 10 timeout 540 python3 -I -c '
import resource, subprocess, sys
r = subprocess.run(sys.argv[1:])
print("=== peak RSS (max over children) %d MiB" % (resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024))
sys.exit(r.returncode)' lake env bash -c 'LEAN_PATH=$LEAN_PATH:build lean -o build/'$m'.olean -i build/'$m'.ilean '$src >> logs/$m.log 2>&1
e=$?
echo "=== $m exit $e wall $(( $(date +%s) - s )) s end $(date -u +%H:%M:%S)" >> logs/$m.log
echo "$m exit $e wall $(( $(date +%s) - s )) $(grep 'peak RSS' logs/$m.log | tail -1)" >> logs/summary.txt
tail -20 logs/$m.log | cut -c1-300
