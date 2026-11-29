#!/bin/bash
# all.sh bf|ref: every interval of intervals.txt in order, one side (skips one whose output exists)
cd "$(dirname "$0")"
for name in $(grep -v '^#' intervals.txt | awk '{print $1}'); do
  if [ "$1" = bf ]; then [ -s runs/$name.exa ] || ./bf.sh $name > runs/$name.bf.out 2>&1
  else [ -s runs/$name.ref ] || ./ref.sh $name 3; fi
  date -u +"%T $name $1 done"
done
