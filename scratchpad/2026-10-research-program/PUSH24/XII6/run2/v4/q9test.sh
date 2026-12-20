#!/bin/bash
# v4: the reviewer's q9 (review/v3/mutate_v3.py) applied to v4; mode word at the reviewer's five words (L > 20,000).
cd "$(dirname "$0")"
cc -O2 -w -o q9 q9.c || gcc -O2 -w -o q9 q9.c
for w in "104265 21622 104262 10649" "1006425 258374 1006422 125465" "200003 200002 0 1" "200003 1 200002 39999" "15982665 15982662 7783194 1766829"; do
  set -- $w; ./q9 word $1 $2 $3 $4 > /dev/null 2> q9.err; echo "q9 word $w: exit $? $(head -c 100 q9.err)"
done
