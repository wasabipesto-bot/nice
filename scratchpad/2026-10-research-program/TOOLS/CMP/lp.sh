#!/bin/bash
# lp.sh PKGDIR: print the LEAN_PATH of an existing lake build (its own .lake/build/lib/lean and that of every
# package under .lake/packages, symlinks followed), without running lake. Nothing is built or changed.
d=$1
p="$d/.lake/build/lib/lean"
for k in "$d"/.lake/packages/*; do
  r=$(readlink -f "$k")
  if [ -d "$r/.lake/build/lib/lean" ]; then p="$p:$r/.lake/build/lib/lean"; fi
  # Dan's package keeps its Lean project in a subdirectory
  if [ -d "$r/conjectures/lean/.lake/build/lib/lean" ]; then p="$p:$r/conjectures/lean/.lake/build/lib/lean"; fi
done
echo "$p"
