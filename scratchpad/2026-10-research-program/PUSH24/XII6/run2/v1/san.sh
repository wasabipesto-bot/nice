#!/bin/bash
# run2 v1: sanitizer runs.  Argument: compiler flags tag (asan_ubsan or ubsan) and compiler (cc/gcc).
# Every base 101..3000: run (production mode) and stest at cut m/10; three bases above 10^6 in run mode.
TAG=$1; CC=${2:-cc}
case $TAG in asan_ubsan) F="-fsanitize=address,undefined";; ubsan) F="-fsanitize=undefined";; esac
date -u > san_$TAG.log
$CC -O1 -g $F -fno-sanitize-recover=all -fno-omit-frame-pointer -o c12x_$TAG c12x.c >> san_$TAG.log 2>&1 || { echo "build failed" >> san_$TAG.log; exit 1; }
./c12x_$TAG run 101 3000 > san_${TAG}_run_101_3000.out 2>> san_$TAG.log; echo "run 101 3000 exit $? lines $(wc -l < san_${TAG}_run_101_3000.out) S $(grep -c '^S' san_${TAG}_run_101_3000.out)" >> san_$TAG.log
./c12x_$TAG stest 101 3000 1 10 >> san_$TAG.log 2>&1; echo "stest 101 3000 exit $?" >> san_$TAG.log
for b in 1000109 1000125 2359297; do ./c12x_$TAG run $b $b > san_${TAG}_run_$b.out 2>> san_$TAG.log; echo "run $b exit $? $(grep -o 'chk=[0-9a-f]*' san_${TAG}_run_$b.out)" >> san_$TAG.log; done
./c12x_$TAG selftest > /dev/null 2>> san_$TAG.log; echo "selftest exit $?" >> san_$TAG.log
date -u >> san_$TAG.log; echo "all done" >> san_$TAG.log
