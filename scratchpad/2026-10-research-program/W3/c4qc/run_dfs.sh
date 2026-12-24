#!/bin/bash
# C4QC: DFS existence tests (budget 300,000 nodes each), b = 100 and 200, zones of 40 % and 45 % of the alphabet per list.
cd ~/claude/w3-c4qc
timeout 250 nice -n 19 python3 -I dfs_test.py 100 40 40 50 0 71 79 300000 3 1
timeout 250 nice -n 19 python3 -I dfs_test.py 100 45 45 50 0 71 79 300000 3 1
timeout 250 nice -n 19 python3 -I dfs_test.py 100 40 40 60 10 78 89 300000 3 1
timeout 250 nice -n 19 python3 -I dfs_test.py 200 80 80 100 0 142 158 300000 3 1
timeout 250 nice -n 19 python3 -I dfs_test.py 200 90 90 100 0 142 158 300000 3 1
timeout 250 nice -n 19 python3 -I dfs_test.py 200 100 100 100 0 142 158 300000 3 1
