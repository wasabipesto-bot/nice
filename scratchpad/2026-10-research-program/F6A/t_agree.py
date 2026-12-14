# agreement of the Lean-style parameters (f6a_lib) with the author's c6a_lib on the canonical member
import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/F6A')
sys.path.insert(1, '/home/claude/projects/nice/scratchpad/2026-10-research-program/C6A')
import f6a_lib as F
import c6a_lib as C
bad = 0; cnt = 0; nocanon = []
for k in range(13, 400):
    if k % 4 == 0: continue
    b = 1 << k
    js = C.valid_js(k)
    mu = 5 if k % 2 else 15
    can = [j for j in js if b <= 216 * (mu << j) ** 3 and 27 * (mu << j) ** 3 < 512 * b]
    P = F.Par(k)
    if len(can) != 1:
        nocanon.append((k, can, P.j)); continue
    if can[0] != P.j:
        print("j differs", k, can, P.j); bad += 1; continue
    try:
        Q = C.setup(k, can[0], a_num=16, c_num=28, den=360)
    except AssertionError as e:
        print("setup failed", k); bad += 1; continue
    cnt += 1
    for key, val in [('m', P.m), ('F', P.F), ('s', P.s), ('E', P.E), ('V', P.V), ('J', P.J), ('Ds', P.D), ('v0', P.v0),
                     ('v2', P.v2), ('h', P.h), ('z', P.z), ('kap0', P.kap0), ('kap2', P.kap2), ('beta', P.bet),
                     ('a', P.a), ('c', P.c), ('T0', P.T0), ('Ts', P.Ts), ('cstar', P.cstar), ('o', P.o)]:
        if Q[key] != val:
            print("differs", k, key, Q[key], val); bad += 1
    for i in [1, 2, 3, P.s // 2, P.s - 1]:
        if 0 < i < P.s and Q['Tfun'](i) != P.T(i):
            print("T differs", k, i); bad += 1
    if (Q['d'] - P.d) % P.p != 0:
        print("d differs", k); bad += 1
    if k <= 19:
        if C.make_n(Q) != P.root(): print("root differs", k); bad += 1
print("agree: members", cnt, "bad", bad, "no unique canonical:", nocanon)
