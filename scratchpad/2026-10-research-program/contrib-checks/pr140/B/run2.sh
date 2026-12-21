#!/bin/bash
# sequential: one computing process at a time
P=/opt/homebrew/bin/python3
cd ~/claude/contrib-check-pr140-b
date -u > run2.log
$P -I ref.py ra 108 972 > ra.out 2>&1
$P -I sym.py id > sym_id.out 2>&1
$P -I cert.py example 14 15 16 17 18 19 20 21 22 23 24 30 45 72 137 300 > example.out 2>&1
date -u >> run2.log
bash listed.sh 14 15 16 17 18 19 > listed.out 2>&1
date -u >> run2.log
$P -I cert.py gap 14 15 16 17 18 19 20 21 22 23 24 30 45 72 137 300 > gap.out 2>&1
date -u >> run2.log
$P -I sym.py run > sym_run.out 2>&1
date -u >> run2.log
echo ALLDONE >> run2.log
