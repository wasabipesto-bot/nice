#!/bin/bash
ulimit -v 8000000
for s in blk21 blk22 blk23 c6m17 c6m19 blk25 blk26; do timeout 1500 ./c6mid specs/$s.spec > out_$s.txt 2>&1; done
timeout 2400 ./c6mid specs/c6a27.spec specs/c6a27_w96.formula specs/c6a27_w128.formula > out_c6a27.txt 2>&1
echo all done
