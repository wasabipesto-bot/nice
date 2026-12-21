#!/bin/bash
# Test of compare_sample.py on the 200 timed bases (run in ~/claude/c12-sample on the M4, after timing/ finished).
# 1. the real outputs: must say RUNS AGREE;  2. a copy with injected differences: must report each and RUNS DIFFER.
set -u
cd ~/claude/c12-sample
nice -n 19 python3 -I sample_bases.py sample 2 > ctest_list.txt
echo "== 1. timing/ as run (full mode over the 200 listed bases)"
nice -n 19 python3 -I compare_sample.py run1_lines.txt.gz timing ctest_list.txt; echo "exit $?"
rm -rf ctest && mkdir -p ctest/out && cp timing/out/w0.txt ctest/out/w0.txt
# injection A: the first J line's value + 1        (expect LOW END ONLY IN RUN 1 and LOW END ONLY IN RUN 2)
# injection B: an invented word before the S line of the 100th base, verdict "not"   (expect WORD ONLY IN RUN 2)
# injection C: the S line of the 150th base gets nice=1                              (expect NICE IN RUN 2)
awk 'BEGIN{j=0; s=0}
     /^J / && !j { $4 = $4 + 1; j = 1 }
     /^S / { s++; if (s == 100) print "W " $2 " 5 7 3 4 not"; if (s == 150) sub(/ nice=0 /, " nice=1 ") }
     { print }' timing/out/w0.txt > ctest/out/w0.txt
echo "== 2. injected copy (lines changed: $(diff timing/out/w0.txt ctest/out/w0.txt | grep -c '^>'))"
diff timing/out/w0.txt ctest/out/w0.txt
nice -n 19 python3 -I compare_sample.py run1_lines.txt.gz ctest ctest_list.txt; echo "exit $?"
echo "== 3. partial mode on the injected copy against the whole sample list (other bases not yet run)"
nice -n 19 python3 -I compare_sample.py run1_lines.txt.gz ctest sample_bases.txt extra_bases.txt --partial | tail -8; echo "exit ${PIPESTATUS[0]}"
