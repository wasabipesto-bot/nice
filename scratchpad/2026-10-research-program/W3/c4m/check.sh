# compare cm's best carry product with rectw's runD (non-(C*) pair, W*) at the listed parameters
while read b s e p nx ny; do
  got=$(./cm $b $s $e 1 | sed -n 2p | awk '{print $2}')
  [ -z "$got" ] && got=0
  echo "$b $s $e ref=$p cm=$got $( [ "$got" = "$p" ] && echo OK || echo MISMATCH)"
done
