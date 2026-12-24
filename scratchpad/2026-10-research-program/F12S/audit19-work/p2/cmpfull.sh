#!/bin/bash
# second kernel on the closure of c12_40_R13 (my tree): export under the lock, then nanoda; marker cmp/FULL_DONE
cd ~/research/f12s-r13-audit
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export LEAN_PATH=$(cat ~/research/f12s-r8-audit/leanpath.txt):$HOME/research/f12s-r8-audit/build:$HOME/research/f12s-r10-audit/build:$HOME/research/f12s-r11-audit/build:$HOME/research/f12s-r12-audit/build:$PWD/runs:$PWD/build
export PATH=$TC/bin:$PATH
echo "start $(date -u +%FT%TZ) avail_MB $(free -m | awk "/Mem:/{print \$7}")" > cmp/full.log
flock -w 3000 ~/research/pr-lean.lock nice -n 10 python3 -I ~/research/cmp/measure.py timeout 1200 $HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export R13F1Field -- F12S.R13.c12_40_R13 > cmp/full.ndjson 2>> cmp/full.log
echo "export exit $? lines $(wc -l < cmp/full.ndjson) sha $(sha256sum cmp/full.ndjson | cut -c1-64) $(date -u +%FT%TZ)" >> cmp/full.log
cat > cmp/full.nanoda.json <<J
{"export_file_path": "$PWD/cmp/full.ndjson", "use_stdin": false, "num_threads": 3, "stack_size_bytes": 1073741824,
 "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true,
 "nat_extension": true, "string_extension": true, "pp_declars": ["F12S.R13.c12_40_R13", "F12S.R13.Field40"],
 "pp_to_stdout": true, "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"}, "print_success_message": true}
J
bash -c "ulimit -v 9000000; nice -n 19 python3 -I ~/research/cmp/measure.py timeout 16200 $HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin cmp/full.nanoda.json" > cmp/full.nanoda.log 2>&1
echo "nanoda exit $? $(date -u +%FT%TZ)" >> cmp/full.log
touch cmp/FULL_DONE
