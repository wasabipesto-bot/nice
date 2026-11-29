#!/bin/bash
# bb.sh: the bench binaries (midout_bench, midout_wide_bench; features cubecl-cuda|cubecl-spirv,midout-bench) in
# tree fixb (target t/fixb-rel, seeded from hkb-rel) at each REV:TAG given: bin/fx-TAG-bench-{cuda,spv}.
. "$HOME/research/scripts/env.sh"
[ -d $R/t/fixb-rel ] || cp -a $R/t/hkb-rel $R/t/fixb-rel
for rt in "$@"; do REV=${rt%%:*}; TAG=${rt#*:}
  bash $R/b65/scripts/build_b65.sh fixb $REV cubecl-cuda,midout-bench midout_bench,midout_wide_bench fx-$TAG-bench-cuda
  bash $R/b65/scripts/build_b65.sh fixb $REV cubecl-spirv,midout-bench midout_bench,midout_wide_bench fx-$TAG-bench-spv
  echo "$(date -u +%T) $REV $TAG" >> $R/fix/bench.build.done
done
