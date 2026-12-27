#!/bin/bash
# FAM audit stage 3 (ours): one look at the increment build; if ended without failure, compile IncFam.lean once and launch the second kernel detached.
R=$HOME/research/nice1-fam-audit
date -u +%FT%TZ
if [ ! -e $R/END-inc ]; then echo "END-inc absent"; tail -2 $R/build-inc.log | cut -c1-160; exit 1; fi
cat $R/END-inc; cut -c1-170 $R/build-inc.log
grep -rl "declaration uses .sorry" $R/logs-inc | wc -l
grep -rh "depends on axioms" $R/logs-inc | sort | uniq -c
grep -rh "warning:" $R/logs-inc | wc -l
grep -q "failures 0" $R/END-inc || exit 1
cd $R/checks && ./lean-check.sh $PWD/IncFam.lean $R/build $PWD/IncFam.log
cd $HOME/research/nice1-fam-audit-cmp && (setsid nohup ./run-cmp-inc.sh > driver-inc.out 2>&1 < /dev/null &)
echo "cmp-inc launched $(date -u +%FT%TZ)"
