#!/bin/bash
# Z-A Lean audit: compile the 43 unmodified modules of the outside package (commit 389b0ab) on eventeo,
# one at a time, in dependency order (a linear import chain), under the shared Lean lock, with a 12 GiB memory cap.
# Mathlib and its dependencies are taken already built (pinned fc4f59e5, same manifest revs) through leanpath.txt;
# nothing of theirs is recompiled; no lake command is run at all.
# Then the source's own Check.lean, then our audit file audit/AuditZA.lean if it exists by then.
# Log: one line per module with exit code, wall seconds and peak RSS; last line ALL DONE or FAILED <module>.
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
cd "$HOME/research/nice3-audit" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
MODS="Nice3 Parameters GuardPhases Entropy Square Intercept Cube Weyl Vertical Comparison Avoidance Reserved Spectrum Inclusion Carries Windows Middle FourCorners Spatial Shear Untwisted LinearWords Distribution WindowRemoval Iteration ShiftLaws Slopes Dense Centered Selection LegalDense Projection Sparse Height Residual Layers ExteriorResponse ExteriorSieve DenseProjection CommonCut Reassembly EndAverage Conjecture3 Check"
mkdir -p build logs
exec >> build.log 2>&1
echo "start $(date -u +%Y-%m-%dT%H:%M:%SZ) pid $$ lean $(lean --version | head -1)"
n=0
run() { # $1 module name, $2 source path
  local m=$1 src=$2 t0 t1 e
  t0=$(date +%s)
  flock "$HOME/research/pr-lean.lock" nice -n 10 python3 -I tools/wrap.py \
    systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
    timeout 14400 lean -o "build/$m.olean" "$src" > "logs/$m.log" 2>&1
  e=$?
  t1=$(date +%s)
  n=$((n+1))
  echo "$(date -u +%H:%M:%SZ) $m exit $e seconds $((t1-t0)) sha256 $(sha256sum "$src" | cut -c1-16) [$(tail -1 "logs/$m.log" | sed 's/^=== //')]"
  if [ $e -ne 0 ]; then grep -m5 -n "error" "logs/$m.log"; echo "FAILED $m"; exit 1; fi
  if grep -qi "declaration uses .sorry" "logs/$m.log"; then echo "SORRY in $m"; echo "FAILED $m"; exit 1; fi
}
for m in $MODS; do run "$m" "src/$m.lean"; done
if [ -f audit/AuditZA.lean ]; then run AuditZA audit/AuditZA.lean; fi
echo "modules compiled: $n"
echo "ALL DONE $(date -u +%Y-%m-%dT%H:%M:%SZ)"
