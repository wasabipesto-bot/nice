#!/bin/bash
# referee B, PR 178: full twist search and free-factor test, one base after another
cd "$(dirname "$0")"
echo $$ > run.pid
date -u > run.start
for b in 8 9 10 12 13 14 17 18 20 22 24 25 28 29; do ./tw $b 1 7 ; done > full.out 2>&1
date -u > run.done
