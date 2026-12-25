#!/bin/bash
# round-15 phase-2 audit driver (ONE detached script): A = the 36 modules of the chain list from empty;
# B = AuditR15 (statements at the level of kernel terms); C = AuditR15c in the integrated tree (read only, output
# into my build/); then the export of the closure of F12S.R14.c12_41_R15 and nanoda (three axioms permitted).
# End marker: ~/research/f12s-r15-audit/p2/ALL_DONE; last line of marker.log
# "ALLDONE <time> A <status> B <status> c <exit> export <exit> nanoda <exit>".
cd ~/research/f12s-r15-audit/p2 || exit 1
A=$HOME/research
echo "PID p2run $$ $(date -u +%FT%TZ)" >> pids.log
echo "START $(date -u +%FT%TZ)" > marker.log
./mbatch15.sh listA A
AS=$(tail -1 A.driver.log | awk '{print $4}')
echo "A $(tail -1 A.driver.log)" >> marker.log
BS=skip; CX=skip; EX=skip; NX=skip
if [ "$AS" = "0" ]; then
  ./mbatch15.sh listB B
  BS=$(tail -1 B.driver.log | awk '{print $4}')
  echo "B $(tail -1 B.driver.log)" >> marker.log
  h=$(sha256sum src/AuditR15c.lean | cut -c1-64); grep -q "^$h  AuditR15c.lean" extra-src.sha256 || echo "SHA MISMATCH AuditR15c" >> marker.log
  LEAN_PATH=$(cat $A/f12s-int12-audit/leanpath.txt):$A/f12s-int12-audit/build PATH=$HOME/.elan/bin:$PATH \
    flock -w 5000 $A/pr-lean.lock nice -n 10 timeout 900 lean -o build/AuditR15c.olean src/AuditR15c.lean > logs/AuditR15c.log 2>&1
  CX=$?
  echo "AuditR15c exit $CX $(date -u +%FT%TZ)" >> marker.log
  TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
  export LEAN_PATH=$PWD/build:$(cat $A/f12s-r8-audit/leanpath.txt):$A/f12s-r8-audit/build:$A/f12s-r10-audit/build:$A/f12s-r11-audit/build:$A/f12s-r12-audit/build:$A/f12s-r13-audit/runs:$A/f12s-r13-audit/build:$A/f12s-r14-audit/runs:$A/f12s-r14-audit/build
  export PATH=$TC/bin:$PATH
  mkdir -p cmp
  echo "start $(date -u +%FT%TZ) avail_MB $(free -m | awk '/Mem:/{print $7}')" > cmp/full.log
  flock -w 5000 $A/pr-lean.lock nice -n 10 python3 -I $A/cmp/measure.py timeout 1800 $A/cmp/src/lean4export/.lake/build/bin/lean4export R15F9Field -- F12S.R14.c12_41_R15 > cmp/full.ndjson 2>> cmp/full.log
  EX=$?
  echo "export exit $EX lines $(wc -l < cmp/full.ndjson) bytes $(stat -c %s cmp/full.ndjson) sha $(sha256sum cmp/full.ndjson | cut -c1-64) $(date -u +%FT%TZ)" >> cmp/full.log
  cat > cmp/full.nanoda.json <<J
{"export_file_path": "$PWD/cmp/full.ndjson", "use_stdin": false, "num_threads": 3, "stack_size_bytes": 1073741824,
 "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true,
 "nat_extension": true, "string_extension": true, "pp_declars": ["F12S.R14.c12_41_R15", "F12S.R14.Field41", "F12S.R14.c12_41b_R15", "F12S.R14.Half41b"],
 "pp_to_stdout": true, "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"}, "print_success_message": true}
J
  if [ "$EX" = "0" ]; then
    bash -c "ulimit -v 9000000; nice -n 19 python3 -I $A/cmp/measure.py timeout 7200 $A/cmp/src/nanoda_lib/target/release/nanoda_bin cmp/full.nanoda.json" > cmp/full.nanoda.log 2>&1 &
    NP=$!
    echo "PID nanoda-wrapper $NP" >> pids.log
    wait $NP
    NX=$?
    echo "GONE nanoda-wrapper $NP" >> pids.log
    echo "nanoda exit $NX $(date -u +%FT%TZ)" >> cmp/full.log
  fi
fi
echo "ALLDONE $(date -u +%FT%TZ) A $AS B $BS c $CX export $EX nanoda $NX" >> marker.log
touch ALL_DONE
echo "GONE p2run $$ $(date -u +%FT%TZ)" >> pids.log
