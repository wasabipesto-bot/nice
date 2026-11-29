#!/bin/bash
# build.sh REV: AUD2 test binaries at REV (fork aud/mo-soundness-2), CUDA and SPIR-V, tree aud2 (target $R/t/aud2,
# seeded from hkt), tags aud2-t-cuda, aud2-t-spv. Writes $R/aud2/build.done.
. "$HOME/research/scripts/env.sh"
REV=$1
[ -d $R/t/aud2 ] || cp -a $R/t/hkt $R/t/aud2
bash $R/b65/scripts/build_t.sh aud2 $REV cubecl-cuda,midout-box-tests aud2-t-cuda
bash $R/b65/scripts/build_t.sh aud2 $REV cubecl-spirv,midout-box-tests aud2-t-spv
tail -2 $R/logs/reads/rc.txt > $R/aud2/build.done
