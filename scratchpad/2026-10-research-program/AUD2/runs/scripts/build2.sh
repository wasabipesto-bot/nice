#!/bin/bash
# build2.sh REV TAGP: the AUD2 test binaries at REV into bin/TAGP-t-{cuda,spv} (tree aud2; does not touch the
# binaries a running chain uses).
. "$HOME/research/scripts/env.sh"
REV=$1; P=$2
cd $SRC && git fetch -q fork aud/mo-soundness-2 || exit 1
bash $R/b65/scripts/build_t.sh aud2 $REV cubecl-cuda,midout-box-tests $P-t-cuda
bash $R/b65/scripts/build_t.sh aud2 $REV cubecl-spirv,midout-box-tests $P-t-spv
tail -2 $R/logs/reads/rc.txt > $R/aud2/$P.build.done
