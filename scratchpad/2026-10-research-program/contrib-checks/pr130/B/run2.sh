#!/bin/bash
while read m x d scan cat t0; do
  echo "# $cat"; ./fs $m $x $d $scan
done < pairs2.txt
echo ALLDONE
