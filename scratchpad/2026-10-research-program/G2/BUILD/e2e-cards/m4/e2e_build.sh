#!/bin/bash
# e2e_build.sh: nice_client (features cubecl: Metal through wgpu) at src/e2e (fork dev/mo-server ad3dbac6, from a bundle) into bin/e2e.
. "$HOME/claude/scripts/env.sh"
O=$R/runs/e2e; cd $R/src/e2e || exit 1
export CARGO_TARGET_DIR=$R/t/e2e
s=$(date +%s); cargo build --release -p nice_client --features cubecl > $O/build.log 2>&1; rc=$?
echo "$(date -u +%T) build rc=$rc $(( $(date +%s) - s )) s $(git log --oneline -1)" >> $O/rc.txt
cp $CARGO_TARGET_DIR/release/nice_client $R/bin/e2e/ && shasum -a 256 $R/bin/e2e/nice_client >> $O/rc.txt
echo done > $O/build.done
