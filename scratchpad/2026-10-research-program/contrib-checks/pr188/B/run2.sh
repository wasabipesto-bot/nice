cd ~/claude/contrib-check-pr188-b
./targets 40 > targets.out
./sec4 > sec4.out
./refine 1 20000 0 > refine.out
./refine 2 20000 1 >> refine.out
./refine 3 400 2 >> refine.out
date -u > run2.done
