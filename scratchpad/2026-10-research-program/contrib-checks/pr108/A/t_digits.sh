#!/bin/bash
# compare o8a digits with ref.py digits on assorted (m, x)
fail=0; n=0
for mx in "10 3" "10 7" "12 5" "40 6" "808 2" "808 806" "808 404" "808 406" "856 30" "15120152 7560078" "15120152 2" "15120152 15120150" "1599999928 799999966" "1599999928 123456788" "1599999928 1599999926" "1599999928 4" ; do
  set -- $mx
  for x in $2 $(( ($2 * 7 + 3) % $1 )); do
    [ $x -eq 0 ] && continue
    a=$(./o8a digits $1 $x 40); b=$(python3 -I ref.py digits $1 $x 40)
    n=$((n+1)); if [ "$a" != "$b" ]; then echo "MISMATCH m=$1 x=$x"; fail=$((fail+1)); fi
  done
done
for i in $(seq 1 60); do m=$(( (RANDOM*32768+RANDOM) % 2000000 + 3 )); x=$(( (RANDOM*32768+RANDOM) % (m-1) + 1 ));
  a=$(./o8a digits $m $x 25); b=$(python3 -I ref.py digits $m $x 25); n=$((n+1)); [ "$a" != "$b" ] && { echo "MISMATCH m=$m x=$x"; fail=$((fail+1)); }
done
echo "digits tests $n failures $fail"
