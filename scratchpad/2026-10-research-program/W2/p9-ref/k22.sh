#!/bin/sh
cd ~/claude/w2-p9ref
date -u
nice -n 19 python3 -B my_member.py member 22 2 3557 1304892 1304893
date -u
nice -n 19 python3 -B trule22.py
date -u
echo ALLDONE
