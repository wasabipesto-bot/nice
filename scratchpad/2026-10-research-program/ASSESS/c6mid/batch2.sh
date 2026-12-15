#!/bin/bash
ulimit -v 8000000
for s in blk23 blk25 blk26; do timeout 1500 ./c6mid specs/$s.spec > out2_$s.txt 2>&1; done
timeout 1500 ./c6mid specs/c6a27.spec > out2_c6a27.txt 2>&1
echo all done
