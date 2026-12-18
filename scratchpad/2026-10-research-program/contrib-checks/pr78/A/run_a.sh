#!/bin/bash
# sequential, one process at a time; nice 15, 3 GB cap
cd ~/research/contrib-check-pr78-a
run() { nice -n 15 bash -c "ulimit -v 3000000; timeout 3000 python3 -I controls_a.py $*"; echo "exit $? ($*)"; }
{ run sample; run all 16515072 1 27 1; run all 16000227 2 54 -1; run all 16670889 1 54 1; echo ALLDONE; } > run_a.out 2>&1
