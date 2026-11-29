#!/bin/bash
# bt.sh REV TAGP [FEATS-SUFFIX...]: fetch dev/mo-aud2-fixes, build the test binaries at REV in tree aud2
# (target t/aud2) into bin/TAGP-t-cuda and bin/TAGP-t-spv. Writes fix/TAGP.build.done with the rc lines.
. "$HOME/research/scripts/env.sh"
REV=$1; P=$2; WHICH=${3:-cuda,spv}
cd $SRC && git fetch -q fork dev/mo-aud2-fixes || exit 1
for w in ${WHICH//,/ }; do
  if [ $w = cuda ]; then bash $R/b65/scripts/build_t.sh aud2 $REV cubecl-cuda,midout-box-tests $P-t-cuda
  else bash $R/b65/scripts/build_t.sh aud2 $REV cubecl-spirv,midout-box-tests $P-t-spv; fi
done
tail -2 $R/logs/reads/rc.txt > $R/fix/$P.build.done
