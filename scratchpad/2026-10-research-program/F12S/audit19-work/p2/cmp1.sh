#!/bin/bash
# second kernel on ONE run module (Mathlib-free): export its closure, then nanoda; detached; marker cmp/ONE_DONE
cd ~/research/f12s-r13-audit
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export LEAN_PATH=$PWD/runs
export PATH=$TC/bin:$PATH
M=$1; N=$2
echo "start $(date -u +%FT%TZ) avail_MB $(free -m | awk "/Mem:/{print \$7}")" > cmp/one.log
nice -n 19 python3 -I ~/research/cmp/measure.py timeout 900 $HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export $M -- $N > cmp/one.ndjson 2>> cmp/one.log
echo "export exit $? lines $(wc -l < cmp/one.ndjson) $(date -u +%FT%TZ)" >> cmp/one.log
cat > cmp/one.nanoda.json <<J
{"export_file_path": "$PWD/cmp/one.ndjson", "use_stdin": false, "num_threads": 1, "stack_size_bytes": 1073741824,
 "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true,
 "nat_extension": true, "string_extension": true, "pp_declars": ["$N"],
 "pp_to_stdout": true, "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"}, "print_success_message": true}
J
bash -c "ulimit -v 3000000; nice -n 19 python3 -I ~/research/cmp/measure.py timeout 3600 $HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin cmp/one.nanoda.json" > cmp/one.nanoda.log 2>&1
echo "nanoda exit $? $(date -u +%FT%TZ)" >> cmp/one.log
touch cmp/ONE_DONE
