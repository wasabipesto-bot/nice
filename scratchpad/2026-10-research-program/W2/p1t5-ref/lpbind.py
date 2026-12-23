# lpbind.py: the binding class (plain, w = 0, y = 0) at i = 3, 5 with the four-cap LP family bound: pair value at q0(i)-type points
import sys; sys.path.insert(0, '.')
from pairs import F, F_lp
for i in (3, 5):
    for q in (31, 61, 101, 151, 199, 251):
        print(i, q, 'one-cap', F(i,'inf',0,0,0,q)+F(i,'inf',0,1,0,q), 'LP', F_lp(i,'inf',0,0,0,q)+F_lp(i,'inf',0,1,0,q), flush=True)
