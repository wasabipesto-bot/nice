#!/bin/bash
# INT13 integration audit driver (eventeo ~/research/f12s-int13-audit). Not resumable: after a reset, restart from empty.
# 1. from-empty build of the 1,510-module tree by the package's build-all.sh / build11.py (B11_LANESB=2, B11_BMEM=3000M; no other B11_* set);
# 2. inside ONE lock hold: my check file audit/Audit13.lean, and F12S/Remaining19.lean, Remaining20.lean elaborated
#    with autoImplicit off;  3. inside the lock: lean4export of the closure of F12S.conj12_of_remaining20;
# then the line END <UTC> status <build status> checks <n> export <n> sources-after OK|CHANGED;
# 4. nanoda on that export (1 thread, ulimit -v 12000000, systemd scope MemoryMax=9G, nice 19, limit 8 h, OUTSIDE the
#    lock: it compiles nothing), then NANODA-END <UTC> exit <n>.
cd "$HOME/research/f12s-int13-audit" || exit 1
unset B11_INCREMENTAL B11_LEAN B11_LOCK B11_AXONLY B11_LANESB B11_BMEM
echo "run-audit start $(date -u +%Y-%m-%dT%H:%M:%SZ) pid $$"
B11_LANESB=2 B11_BMEM=3000M INTDIR="$PWD" ./build-all.sh > nohup-build-all.out 2>&1
st=$?
ck=skipped; ex=skipped
if [ $st -eq 0 ]; then
  export PATH=$HOME/.elan/bin:$PATH
  export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
  flock ~/research/pr-lean.lock bash -c '
    echo "checks lock $(date -u +%T)"
    cd audit && timeout 300 nice -n 10 lean Audit13.lean > Audit13.out 2>&1; r=$?; cd ..
    for f in F12S/Remaining19.lean F12S/Remaining20.lean; do
      timeout 300 nice -n 10 lean -D autoImplicit=false -D relaxedAutoImplicit=false $f > audit/ai-$(basename $f .lean).out 2>&1 || r=$((r+100))
    done
    echo "checks unlock $(date -u +%T) rc $r"; exit $r'
  ck=$?
  TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
  mkdir -p audit/cmp
  LEAN_PATH="$(cat leanpath.txt):$PWD/build:$TC/lib/lean" PATH="$TC/bin:$PATH" flock ~/research/pr-lean.lock \
    nice -n 10 python3 -I $HOME/research/cmp/measure.py timeout 1800 \
    $HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export F12S.Remaining20 -- F12S.conj12_of_remaining20 Niceness.conj12 \
    > audit/cmp/int13.ndjson 2> audit/cmp/int13.export.log
  ex=$?
fi
if sha256sum -c --quiet ivory-src.sha256; then src=OK; else src=CHANGED; fi
echo "END $(date -u +%Y-%m-%dT%H:%M:%SZ) status $st checks $ck export $ex sources-after $src" > END
if [ "$ex" = 0 ]; then
  cd audit/cmp
  cat > int13.nanoda.json <<JSON
{
  "export_file_path": "$PWD/int13.ndjson",
  "use_stdin": false,
  "num_threads": 1,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": ["F12S.conj12_of_remaining20", "Niceness.conj12", "F12S.Remaining20"],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
JSON
  echo "nanoda start $(date -u +%Y-%m-%dT%H:%M:%SZ)" > int13.nanoda.start
  systemd-run --user --scope --quiet -p MemoryMax=9G -p MemorySwapMax=0 bash -c \
    "ulimit -v 12000000; nice -n 19 python3 -I $HOME/research/cmp/measure.py timeout 28800 $HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin int13.nanoda.json > int13.nanoda.log 2>&1"
  echo "NANODA-END $(date -u +%Y-%m-%dT%H:%M:%SZ) exit $? ($(tail -1 int13.nanoda.log))" > NANODA-END
fi
