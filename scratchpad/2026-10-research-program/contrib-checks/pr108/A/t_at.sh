#!/bin/bash
fail=0; n=0
for mx in "15120152 7560078" "15120152 1234566" "1599999928 799999966" "1599999928 123456788" "1599999928 1599999926" "1599999928 800000002" "808 406"; do
  set -- $mx
  js="1 2 3 7 100 999 1000 1500 2000"
  [ $1 -gt 100000 ] && js="$js 12345 3000"
  a=$(./o8a at $1 $2 $js); b=$(python3 -I ref.py at $1 $2 $js); n=$((n+1))
  [ "$a" != "$b" ] && { echo "MISMATCH $1 $2"; echo "$a"; echo "$b"; fail=$((fail+1)); }
done
# high digits only at very large positions (pow-based reference)
for mx in "1599999928 799999966" "1599999928 123456788" "15120152 1234566"; do set -- $mx
  for j in 119999990 59999999 33333333; do
   a=$(./o8a at $1 $2 $j | cut -d" " -f1-3); b=$(python3 -I -c "
import sys; sys.argv=[\"\",\"x\"]
m,x,j=$1,$2,$j; b=m+1
print(j, *[b*((A*pow(b,j-1,Q))%Q)//Q for A,Q in ((x*x,m*m),(x**3,m**3))])"); n=$((n+1))
   [ "$a" != "$b" ] && { echo "MISMATCH high $1 $2 $j: $a / $b"; fail=$((fail+1)); }
  done; done
echo "at-tests $n failures $fail"
