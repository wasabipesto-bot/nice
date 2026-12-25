#!/bin/bash
# round-14 phase-2 audit, phase C and the second kernel (detached, after p2run.sh's ALLDONE):
# R15F9Half (stub), R15F9Field (the top), my AuditR14 under the lock in my tree; AuditR14c in the integrated
# tree (int12 audit, read only, output into my build/); then the export of the closure of c12_41a_R14 and nanoda.
# End marker: cmp/FULL_DONE; last line of marker.log "CDONE <time> C <status> c <exit> export <exit> nanoda <exit>".
cd ~/research/f12s-r14-audit || exit 1
A=$HOME/research
echo "PID p2c $$ $(date -u +%FT%TZ)" >> pids.log
./mbatch14.sh listC C
echo "C $(tail -1 C.driver.log)" >> marker.log
h=$(sha256sum src/AuditR14c.lean | cut -c1-64); grep -q "^$h  AuditR14c.lean" extra-src.sha256 || echo "SHA MISMATCH AuditR14c" >> marker.log
LEAN_PATH=$(cat $A/f12s-int12-audit/leanpath.txt):$A/f12s-int12-audit/build PATH=$HOME/.elan/bin:$PATH \
  flock -w 5000 $A/pr-lean.lock nice -n 10 timeout 900 lean -o build/AuditR14c.olean src/AuditR14c.lean > logs/AuditR14c.log 2>&1
CX=$?
echo "AuditR14c exit $CX $(date -u +%FT%TZ)" >> marker.log
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export LEAN_PATH=$(cat $A/f12s-r8-audit/leanpath.txt):$A/f12s-r8-audit/build:$A/f12s-r10-audit/build:$A/f12s-r11-audit/build:$A/f12s-r12-audit/build:$A/f12s-r13-audit/runs:$A/f12s-r13-audit/build:$PWD/runs:$PWD/build
export PATH=$TC/bin:$PATH
echo "start $(date -u +%FT%TZ) avail_MB $(free -m | awk '/Mem:/{print $7}')" > cmp/full.log
flock -w 5000 $A/pr-lean.lock nice -n 10 python3 -I $A/cmp/measure.py timeout 1200 $A/cmp/src/lean4export/.lake/build/bin/lean4export R14F1Field -- F12S.R14.c12_41a_R14 > cmp/full.ndjson 2>> cmp/full.log
EX=$?
echo "export exit $EX lines $(wc -l < cmp/full.ndjson) bytes $(stat -c %s cmp/full.ndjson) sha $(sha256sum cmp/full.ndjson | cut -c1-64) $(date -u +%FT%TZ)" >> cmp/full.log
cat > cmp/full.nanoda.json <<J
{"export_file_path": "$PWD/cmp/full.ndjson", "use_stdin": false, "num_threads": 3, "stack_size_bytes": 1073741824,
 "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true,
 "nat_extension": true, "string_extension": true, "pp_declars": ["F12S.R14.c12_41a_R14", "F12S.R14.Half41a"],
 "pp_to_stdout": true, "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"}, "print_success_message": true}
J
bash -c "ulimit -v 9000000; nice -n 19 python3 -I $A/cmp/measure.py timeout 7200 $A/cmp/src/nanoda_lib/target/release/nanoda_bin cmp/full.nanoda.json" > cmp/full.nanoda.log 2>&1 &
NP=$!
echo "PID nanoda-wrapper $NP" >> pids.log
wait $NP
NX=$?
echo "GONE nanoda-wrapper $NP" >> pids.log
echo "nanoda exit $NX $(date -u +%FT%TZ)" >> cmp/full.log
echo "CDONE $(date -u +%FT%TZ) C $(tail -1 C.driver.log | awk '{print $4}') c $CX export $EX nanoda $NX" >> marker.log
touch cmp/FULL_DONE
echo "GONE p2c $$ $(date -u +%FT%TZ)" >> pids.log
