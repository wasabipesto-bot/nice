#!/bin/bash
# v3 under ASan+UBSan, one process at a time; plain build alongside for byte comparison (sequential)
cd ~/research/c12x-pkg/host
export ASAN_OPTIONS=detect_leaks=1:abort_on_error=0 UBSAN_OPTIONS=print_stacktrace=1
run() { local tag=$1; shift; local s=$(date +%s); nice -n 15 ./c12x3san "$@" > san3_$tag.out 2> san3_$tag.err; local rc=$?
  nice -n 15 ./c12x3 "$@" > plain3_$tag.out 2> plain3_$tag.err; local rp=$?
  echo "$(date -u +%FT%TZ) $tag: san exit $rc, plain exit $rp, $(( $(date +%s) - s )) s; stderr lines san $(wc -l < san3_$tag.err); outputs $(cmp -s san3_$tag.out plain3_$tag.out && echo identical || echo DIFFER); sha256 $(sha256sum < san3_$tag.out | cut -c1-16)"; }
run r101_3000 run 101 3000
run b1920520 run 1920520 1920520
run b1920585 run 1920585 1920585
run b15982665 run 15982665 15982665
run selftest selftest
echo "$(date -u +%FT%TZ) all done"
