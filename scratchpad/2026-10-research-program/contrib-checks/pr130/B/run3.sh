#!/bin/bash
while read m x d scan cat t0; do
  echo "# $cat"; ./fs $m $x $d $scan
done < pairs3.txt
echo ALLDONE
