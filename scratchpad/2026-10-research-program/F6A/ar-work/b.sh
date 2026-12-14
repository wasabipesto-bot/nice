#!/bin/bash
# usage: b.sh Module  (runs on eventeo, in the clone c6a-ar)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/c6a-ar
mkdir -p logs
nice -n 10 timeout 1500 lake build F6A.$1 > logs/ar-$1.log 2>&1
echo "exit $?"
grep -v "^⚠\|^✔\|declaration uses .sorry\|module system\|^trace" logs/ar-$1.log | head -${2:-150}
