#!/bin/bash
ulimit -v 2000000
cd ~/research/xii15/rev1216
{ date -u; python3 -I verify.py > verify.out 2>&1; date -u; python3 -I tests/ledger.py > ledger.out 2>&1; date -u; python3 -I tests/ledger6.py > ledger6.out 2>&1; date -u; python3 -I tests/ledger6.py 200000 > ledger6_N200k.out 2>&1; date -u; echo ALLDONE; } > progress.txt 2>&1
