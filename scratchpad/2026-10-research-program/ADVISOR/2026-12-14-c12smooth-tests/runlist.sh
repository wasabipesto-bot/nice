#!/bin/bash
# runlist.sh BIN LIST NUM DEN OUT : one process, bases one at a time (bridge run b b+1 NUM DEN), appends to OUT
BIN=$1; LIST=$2; NUM=$3; DEN=$4; OUT=$5
while read b; do ./$BIN run $b $((b+1)) $NUM $DEN | grep -v '^DONE' >> $OUT; done < $LIST
echo "ALLDONE $LIST $NUM/$DEN" >> $OUT
