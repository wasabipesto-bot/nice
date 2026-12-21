#!/bin/bash
# Exporter cross-check on the second build of package a (~/research/f12s-audit9/build, the INT9 audit's own
# rebuild; ~/research/f12s-int/build was being rebuilt by another job from 06:05 UTC on 2026-12-21).
# Exports F12S.conj12_of_remaining10 there with (1) our lean4export (cd26dd8) and (2) the toolchain's bundled
# `leanexport` (v4.36.0), and compares both byte for byte with each other and with out/f12s.ndjson (lean4export on
# ~/research/f12s-int/build, 05:28 UTC, before that rebuild). lean4export's commit cd26dd8 says its output is
# byte-identical to the bundled exporter on v4.35-v4.37.
cd ~/research/cmp
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
LP="$(cat ~/research/f12s-audit9/leanpath.txt):$HOME/research/f12s-audit9/build"
echo "xcheck start $(date -u +%FT%TZ)"
./export.sh f12s-a9 "$LP" F12S.Remaining10 F12S.conj12_of_remaining10; tail -2 out/f12s-a9.export.log
export PATH=$TC/bin:$PATH
export LEAN_PATH="$LP:$TC/lib/lean"
flock $HOME/research/pr-lean.lock nice -n 10 python3 -I measure.py timeout 3000 leanexport F12S.Remaining10 -- F12S.conj12_of_remaining10 > out/f12s-a9-core.ndjson 2> out/f12s-a9-core.err
echo "leanexport exit $? $(date -u +%FT%TZ) size $(stat -c %s out/f12s-a9-core.ndjson)"; tail -2 out/f12s-a9-core.err
for p in "f12s-a9 f12s-a9-core" "f12s f12s-a9"; do set -- $p
  if cmp -s out/$1.ndjson out/$2.ndjson; then echo "$1 vs $2: IDENTICAL byte for byte"; else echo "$1 vs $2: DIFFER"; cmp out/$1.ndjson out/$2.ndjson | head -2; fi
done
echo "xcheck end $(date -u +%FT%TZ)"
