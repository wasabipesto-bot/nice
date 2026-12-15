# F6W: recompute roots and check the pinned predicate literally (Lean N semantics).
import sys, json
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/C6M')
import c6m_lib

def digits(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out

def check(k, n):
    b = 2**k
    bound = b ** ((b - 2)//5 + 1)
    s, c = digits(n*n, b), digits(n**3, b)
    D = len(set(s + c))
    ok = 0 <= n < bound and len(s) + len(c) == b and 3*b <= 4*D
    return dict(k=k, b=b, inI=(n < bound and len(s)+len(c) == b), ls=len(s), lc=len(c), D=D, thr=3*b/4, ok=ok)

res = {}
# k=3: smallest root by search
for n in range(64):
    r = check(3, n)
    if r['ok']:
        res[3] = (n, r); break
res[5] = (2162580180, check(5, 2162580180))
for k, P, t in [(6, 13, 19), (7, 7, -100)]:
    b = 2**k; L = (b+3)//5; R = (b**L - 1)//(b-1)
    n = P*R + t
    res[k] = (n, check(k, n))
p = c6m_lib.params(13)
n13 = c6m_lib.root(p)
res[13] = (n13, check(13, n13))
for k in sorted(res):
    n, r = res[k]
    print(k, r, 'n.bits=', n.bit_length())
    if k != 13: print('  n =', n)
p13 = {key: p[key] for key in ('H', 'tau', 'E', 'p', 'J', 'T', 'U', 'h', 'd')}
print('13 params', p13)
with open('/home/claude/projects/nice/scratchpad/2026-10-research-program/F6W/work/n13.txt', 'w') as f:
    f.write(str(n13))
