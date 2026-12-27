cd ~/claude/contrib-check-pr188-b
cc -O2 -o refute refute.c -lm
cc -O2 -o pair210 pair210.c -lm && ./pair210 > pair210.out
cc -O2 -o refine3 refine.c -lm && ./refine3 4 400 3 > refine3.out
for cfg in "44100 0 all" "22050 0 all" "44100 22050 all" "4410 0 all" "2100 0 all" "1470 0 all" "1050 0 all" "6300 0 all" "8820 0 all" "210 0 smallden 60" "1 0 smallden 60" "1 0 near0 200" "1 0 res 210 0" "1 0 res 441 0" "1 0 res 2100 0" "1 0 res 4410 0" "1 0 res 1470 0" "1 0 res 2100 1050" "1 0 res 441 220" "1 0 res 9261 0"; do
  ./refute $cfg > "ref_$(echo $cfg | tr " " "_").out"
done
grep -h RESULT ref_*.out > refute_summary.out
cc -O2 -DBASE=216 -o refute216 refute.c -lm
for cfg in "1296 0 all" "6 0 smallden 36" "6 0 near0 100" "6 0 res 216 0"; do
  ./refute216 $cfg > "ref216_$(echo $cfg | tr " " "_").out"
done
grep -h RESULT ref216_*.out >> refute_summary.out
date -u > run3.done
