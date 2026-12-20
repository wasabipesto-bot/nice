#!/bin/bash
# run2 v2 sanitizer runs.  $1 = asan_ubsan | ubsan, $2 = compiler, $3 = source.  Every base 101..3000 in run mode,
# wtest 101..3000 (both products on every surviving word), three large bases with a word, selftest.
TAG=$1; CC=${2:-cc}; SRC=${3:-c12x_v2.c}
case $TAG in asan_ubsan) F="-fsanitize=address,undefined";; ubsan) F="-fsanitize=undefined";; esac
L=san2_$TAG.log; date -u > $L
$CC -O1 -g $F -fno-sanitize-recover=all -fno-omit-frame-pointer -o c12x2_$TAG $SRC >> $L 2>&1 || { echo "build failed" >> $L; exit 1; }
./c12x2_$TAG run 101 3000 > san2_${TAG}_run.out 2>> $L; echo "run 101 3000 exit $? sha256 $( (sha256sum san2_${TAG}_run.out 2>/dev/null || shasum -a 256 san2_${TAG}_run.out) | cut -c1-64)" >> $L
./c12x2_$TAG wtest 101 3000 > san2_${TAG}_wtest.out 2>> $L; echo "wtest 101 3000 exit $?: $(tail -1 san2_${TAG}_wtest.out)" >> $L
for b in 1006425 8000265 15982665; do ./c12x2_$TAG run $b $b > san2_${TAG}_$b.out 2>> $L; echo "run $b exit $? $(grep '^W' san2_${TAG}_$b.out) $(grep -o 'chk=[0-9a-f]*' san2_${TAG}_$b.out)" >> $L; done
./c12x2_$TAG selftest > /dev/null 2>> $L; echo "selftest exit $?" >> $L
date -u >> $L; echo "all done" >> $L
