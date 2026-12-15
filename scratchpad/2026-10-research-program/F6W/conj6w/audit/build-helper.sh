#!/bin/bash
# Auditor's copy of the mirror's build.sh, pointed at the audit checkout. usage: build-helper.sh <module>
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj6w
m=$1
src=src/$m.lean; [ "$m" = Check ] && src=Check.lean; [ "$m" = Audit ] && src=Audit.lean
echo "=== $m start $(date -u +%H:%M:%S)" >> logs/$m.log
s=$(date +%s)
nice -n 10 timeout 540 lake env bash -c 'LEAN_PATH=$LEAN_PATH:build lean -o build/'$m'.olean -i build/'$m'.ilean '$src >> logs/$m.log 2>&1
e=$?
echo "=== $m exit $e wall $(( $(date +%s) - s )) s end $(date -u +%H:%M:%S)" >> logs/$m.log
echo "$m exit $e wall $(( $(date +%s) - s ))" >> logs/summary.txt
tail -20 logs/$m.log
