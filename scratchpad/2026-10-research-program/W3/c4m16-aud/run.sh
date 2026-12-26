#!/bin/sh
# Runs on the M4 inside its audit folder, at nice 19, one program at a time.
cd "$(dirname "$0")" || exit 1
./thraud > thr.out 2>&1
./s2aud G > G.out 2>&1
for ps in "2 4" "2 5" "2 6" "2 8" "2 9" "3 3" "3 4" "3 5" "5 2" "5 3" "7 2" "7 3" "11 2" "13 2" "17 2"; do
  ./s2aud B $ps >> B.out 2>&1
done
for ps in "2 4" "2 5" "2 6" "3 3" "3 4" "5 2" "7 2"; do
  ./s2aud A $ps >> A.out 2>&1
done
date -u > done.marker
