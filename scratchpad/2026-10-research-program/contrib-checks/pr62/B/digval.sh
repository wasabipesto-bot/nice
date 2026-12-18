#!/bin/bash
# compare cert's limb arithmetic with Python big integers at random (m, x, k), m across the family range
python3 -I -c "
import random
R=random.Random(62)
ms=[2**i*3**j for i in range(3,54) for j in range(3,35) if 16_000_000<2**i*3**j<10**16]
ms=[min(ms),max(ms)]+R.sample(ms,40)+[216,1728,46656]
for m in ms:
  E=-((-888*m)//10000)
  for t in range(4):
    x=R.randrange(1,m); k=R.choice([R.randrange(-E,0),R.randrange(2,E-4),-1,-E,2,E-5])
    print(m,x,k)
" | while read m x k; do
  out=$(./cert_ivory dig $m $x $k); python3 -I verify_w.py --dig $m $x $k $out
done | sort | uniq -c
