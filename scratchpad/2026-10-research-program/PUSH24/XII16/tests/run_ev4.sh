#!/bin/bash
cd ~/research/xii16
ulimit -v 2000000
echo "start $(date -u)" > run4.log
timeout 2400 python3 -I t9_runs.py 5 3 2000000 > t9.out 2>> run4.log
echo "t9 exit $? $(date -u)" >> run4.log
echo "all done $(date -u)" >> run4.log
