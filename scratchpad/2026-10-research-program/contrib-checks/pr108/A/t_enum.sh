#!/bin/bash
fail=0; n=0
plist=$(python3 -I -c "
def ip(n): return n>1 and all(n%d for d in range(2,int(n**.5)+1))
ps=[p for p in range(5,700) if ip(p)]
big=[p for p in range(1890000,1890200) if ip(p)][:4]
print(*(ps+big))")
for P in $plist; do
  a=$(./o8a enum $P | sort); b=$(python3 -I ref.py enum $P | sort); n=$((n+1))
  if [ "$a" != "$b" ]; then echo "MISMATCH P=$P"; fail=$((fail+1)); fi
  [ $P -gt 1000000 ] && echo "P=$P mod3=$((P%3)) instances $(echo "$a" | wc -l)"
done
echo "enum tests $n failures $fail"
