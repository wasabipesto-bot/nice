#!/bin/sh
# step4.sh: window 4, step 4: one whole base-65 field (77777) through the wide device path, sampled CPU check on,
# the bench's default group; field 13731 first as the warm-up (dropped). RTX 3060 counts for 77777:
# survivors 69,601,522,205 / checked 2,222,575,676.
W=$HOME/claude-exp-2026-12-03-w4; S=$W/scripts
echo "STEP4 START $(date -u +%T)"
sh $S/run_b.sh s4_w65 mo_wide_bench -- --base 65 --fields 13731,77777 --cpu-check
grep -h 'WIDE b65 t 77777' $W/out/s4_w65.log | cut -c1-260
echo "STEP4 DONE $(date -u +%T)"
