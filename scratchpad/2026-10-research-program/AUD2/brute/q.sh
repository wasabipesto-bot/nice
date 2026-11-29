#!/bin/bash
# q.sh <threads> <names...>: run the reference on each name not yet done or claimed (claim = mkdir runs/<name>.lock)
cd "$(dirname "$0")"
t=$1; shift
for name in "$@"; do
  [ -s runs/$name.ref ] && continue
  mkdir runs/$name.lock 2>/dev/null || continue
  ./ref.sh $name $t; date -u +"%T $name ref done (q.sh, $t threads)"
done
