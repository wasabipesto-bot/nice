#!/bin/sh
cd ~/claude/contrib-check-pr98-b
echo "=== diag start $(date -u +%H:%M:%S)"
./attack attack 16744728 1000000000000 400 | grep -v '^row' 
./attack attack 43046721 1000000000000 50 | grep -v '^row'
./attack attack 20593188 1000000000000 400 | grep -v '^row'
echo "=== ctrl (branch (i) digits on lines; hypothesis (2) fails)"
./attack ctrl 19891872 1000000000000 1 | grep -v TWO-LARGE
echo ALLDONE $(date -u +%H:%M:%S)
