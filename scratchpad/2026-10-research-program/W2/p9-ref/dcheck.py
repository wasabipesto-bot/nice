import sys
sys.path.insert(0, '.')
from my_member import setup, build_n, digit_list
P = setup(14, 2, 17, 180, 181)
b = P['b']
def dm(N):
    out = []
    while N:
        N, r = divmod(N, b); out.append(r)
    return out
for cst in (P['cst'] - 1, P['cst'], P['cst'] + 1):
    P['cst'] = cst
    n = build_n(P); n2 = n*n; n3 = n2*n
    a2, a3 = dm(n2), dm(n3)
    assert a2 == digit_list(n2, 14) and a3 == digit_list(n3, 14)
    print(cst, len(a2)+len(a3), len(set(a2)|set(a3)), len(set(a2)|set(a3[:P['L']])|set(a3[2*P['L']:])),
          'D without top digits', len(set(a2[:-1])|set(a3[:-1])))
