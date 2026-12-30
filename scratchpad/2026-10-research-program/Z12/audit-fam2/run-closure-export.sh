#!/bin/bash
# Second FAM audit (own): run closure_export.py on the cleaned export, detached; nice 10, 10 GiB cap, 1 h limit.
cd $HOME/research/nice1-fam-audit2/checks || exit 1
echo $$ > closure-export.pid
echo "start $(date -u +%FT%TZ) pid $$" > closure-export.log
nice -n 10 python3 -I ../wrap.py systemd-run --user --scope -q -p MemoryMax=10G -p MemorySwapMax=0   timeout 3600 python3 -I ../closure_export.py $HOME/research/nice1-fam-audit2-cmp/fam2-clean.ndjson projnames.tsv >> closure-export.log 2>&1
echo "END exit $? $(date -u +%FT%TZ)" >> closure-export.log
