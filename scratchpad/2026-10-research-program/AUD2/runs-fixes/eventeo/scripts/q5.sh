#!/bin/bash
# B3 timing after the f3 tests and every build (quiet host)
. "$HOME/research/scripts/env.sh"
until grep -q fin $R/fix/bench.build.done 2>/dev/null && grep -q "f3-t-spv vk" $R/runs/fix/f3/done 2>/dev/null; do sleep 15; done
bash $R/fix/scripts/ab.sh fix/t5 fx-b2 fx-b3 cu64n vk64n
