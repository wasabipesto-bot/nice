#!/bin/bash
# auditor's second-kernel run on the closure of c12_39_R12 (own tree); usage: cmp.sh export | cmp.sh check
cd ~/research/f12s-r12-audit || exit 1; mkdir -p cmp
echo "load $(cut -d' ' -f1 /proc/loadavg) avail_MB $(free -m | awk '/Mem:/{print $7}') $(date -u +%T)"
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export LEAN_PATH=$(cat ~/research/f12s-r8-audit/leanpath.txt):$HOME/research/f12s-r8-audit/build:$HOME/research/f12s-r10-audit/build:$HOME/research/f12s-r11-audit/build:$PWD/build
export PATH=$TC/bin:$PATH
if [ "$1" = export ]; then
  EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
  flock -w 200 ~/research/pr-lean.lock nice -n 10 python3 -I ~/research/cmp/measure.py timeout 330 $EXP R12F7Field -- F12S.R12.c12_39_R12 > cmp/r12.ndjson 2> cmp/export.log
  echo "export exit $? end $(date -u +%T)"; tail -3 cmp/export.log; ls -la cmp/r12.ndjson; wc -l < cmp/r12.ndjson; sha256sum cmp/r12.ndjson
else
  cat > cmp/r12.nanoda.json <<J
{"export_file_path": "$PWD/cmp/r12.ndjson", "use_stdin": false, "num_threads": 2, "stack_size_bytes": 1073741824,
 "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true,
 "nat_extension": true, "string_extension": true, "pp_declars": ["F12S.R12.c12_39_R12", "F12S.R12.Field39"],
 "pp_to_stdout": true, "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"}, "print_success_message": true}
J
  nice -n 19 python3 -I ~/research/cmp/measure.py timeout 500 $HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin cmp/r12.nanoda.json > cmp/nanoda.log 2>&1
  echo "nanoda exit $? end $(date -u +%T)"; tail -25 cmp/nanoda.log
fi
