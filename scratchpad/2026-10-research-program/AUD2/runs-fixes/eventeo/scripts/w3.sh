#!/bin/bash
# skip the Vulkan brute-force run of t3.sh (the final set runs it on the GTX 1060): stop file after vk b40.
. "$HOME/research/scripts/env.sh"; O=$R/runs/fix/f3
until grep -q vk_f3-t-spv_b40 $O/rc.txt 2>/dev/null; do sleep 5; done
touch $R/fix/stop; until grep -q "stopped before brute" $O/rc.txt; do sleep 5; done
rm -f $R/fix/stop; echo "done f3-t-spv vk (brute skipped)" >> $O/done
