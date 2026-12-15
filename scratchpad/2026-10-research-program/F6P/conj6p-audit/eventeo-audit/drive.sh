#!/bin/bash
# F6P auditor's driver: one Lean process at a time, each through the package's own run.sh (systemd user scope,
# MemoryMax = available - 3 GB, refused below 8 GB cap; nice 19; timeout 540; wall + peak RSS by tools/wrap.py).
# Before each step: free -g is logged; if run.sh refuses (SKIPPED), wait 30 s and retry, at most 40 times.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj6p
L=audit/drive.log
echo "=== drive start $(date -u +%FT%TZ)" > $L
step() {  # step <logname> <mode> <target>
  local tries=0
  while :; do
    echo "--- $1 $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) $(free -g | awk '/Mem:/{print "avail_GB "$7}')" >> $L
    ./run.sh "$@" > /dev/null 2>&1
    if grep -q SKIPPED logs/$1.log; then tries=$((tries+1)); [ $tries -gt 40 ] && { echo "!!! $1 gave up" >> $L; return; }; sleep 30; continue; fi
    grep "^=== .* exit\|=== wall" logs/$1.log >> $L
    return
  done
}
test -e .lake/build && { echo "!!! .lake/build exists, refusing" >> $L; exit 1; }
for m in F6P.Dispatch F6P.Main F6P.Small29 F6P.Probe F6P; do step build-$m build $m; done
step check lean Check.lean
step audit lean Audit.lean
for m in F6P.Dispatch F6P.Main F6P.Small29 F6P.Probe; do
  tries=0
  while :; do
    echo "--- leanchecker-$m $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) $(free -g | awk '/Mem:/{print "avail_GB "$7}')" >> $L
    avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
    if [ $cap -lt $((8*1024*1024)) ]; then tries=$((tries+1)); [ $tries -gt 40 ] && break; sleep 30; continue; fi
    systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
      nice -n 19 timeout 540 python3 -I tools/wrap.py lake env leanchecker $m > logs/leanchecker-$m.log 2>&1
    echo "=== leanchecker $m exit $?" >> $L; tail -2 logs/leanchecker-$m.log >> $L
    break
  done
done
echo "=== drive end $(date -u +%FT%TZ)" >> $L
echo "ALL DONE" >> $L
