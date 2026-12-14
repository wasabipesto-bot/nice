: > bridge_ck.out
n=0
while read -r b; do ./bridge run "$b" "$((b + 1))" >> bridge_ck.out || { echo "FAIL $b" >> bridge_ck.out; exit 1; }; n=$((n+1)); done < bsample.txt
echo "ALLDONE $n" >> bridge_ck.out
