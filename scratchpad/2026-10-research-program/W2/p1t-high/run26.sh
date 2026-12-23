#!/bin/bash
cd ~/claude/w2-p1t-high
for r in $(seq 0 25); do [ $r -eq 2 ] && continue; nice -n 19 ./tkfull 26 13 $r > full_26_r$r.txt; done
date -u > full26.done
