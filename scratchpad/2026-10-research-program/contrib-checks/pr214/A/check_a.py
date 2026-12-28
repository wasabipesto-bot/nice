"""PR 214 referee A: own checks (stdlib only; own transcription of the pinned definitions).
1. window identity (4) under the translate, with mutants;
2. the digit step and (5) (count of good shifts >= (p - p//2)^s), exhaustive at two splits, sampled at others;
3. exact arithmetic of the constants of NOTES Sections 4-6;
4. the two worked examples of NOTES Section 7, pair by pair.
"""
import random, sys, resource
from fractions import Fraction as F
from collections import Counter

try:
    resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))
    print("memcap set")
except Exception as e:
    print("memcap refused", type(e).__name__)

def rss_ok():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    if r > 2_500_000_000 and r > 2_500_000:  # bytes on macOS, KiB on Linux
        sys.exit("RSS limit")

# ---- pinned transcription
def digits(b, x):
    out = []
    while x:
        out.append(x % b); x //= b
    return out            # least significant first
def ln(b, x): return len(digits(b, x))
def dig(b, x, i): return x // b**i % b
def low(b, x, k): return [dig(b, x, i) for i in range(k)]
def rootLen(b): return (b + 3) // 5
def rootBound(b, e1, e2): return (b - 2) // (e1 + e2) + 1
def inA(b, n):
    if not n < b ** rootBound(b, 2, 3): return False
    if ln(b, n*n) + ln(b, n**3) != b: return False
    return (n*n + n**3 - b*(b-1)//2) % (b-1) == 0
def commonTop(b, u, v, k):
    if ln(b, u) != ln(b, v): return []
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
    out = []
    for a, c in zip(du, dv):
        if a != c: break
        out.append(a)
    return out[:k]
def forced(b, x, y):
    s = rootLen(b) // 2; B = b**s; n = x*B + y
    return (low(b, n*n, s) + low(b, n**3, s) + commonTop(b, (x*B)**2, (x*B+B-1)**2, s)
            + commonTop(b, (x*B)**3, (x*B+B-1)**3, s))
def window(b, x, y):
    s = rootLen(b) // 2; n = x * b**s + y
    return [dig(b, n**3, rootLen(b) + i) for i in range(s)]
def passes(b, x, y):
    s = rootLen(b) // 2
    f = forced(b, x, y); w = set(window(b, x, y))
    return inA(b, x * b**s + y) and len(set(f)) == len(f) and not (set(f) & w)
def joinInput(b, X, Y):
    L = rootLen(b); s = L // 2
    return (len(set(X)) == len(X) and len(set(Y)) == len(Y)
            and all(b**(L-s-1) <= x < b**(L-s) for x in X) and all(y < b**s for y in Y))

def formula_win(p, Q, s, eta, h):
    b = p*Q; B = b**s; y = Q**s * eta
    return low(b, y**3 // B**2 + Q**s * 3*eta*eta * h, s)

random.seed(214)
# ---- 1. window identity
print("== 1. window identity (4)")
for (p, Q) in [(5, 6), (5, 8), (3, 10), (7, 10), (7, 20), (11, 10), (13, 10), (5, 14)]:
    b = p*Q
    if b % 10: continue
    s = b // 10
    assert rootLen(b) == 2*s
    P = p**s
    bad = mut1 = mut2 = 0; trials = 400
    for _ in range(trials):
        eta = random.randrange(P); h = random.randrange(P); t = random.randrange(10**6)
        y = Q**s * eta
        x = P*h + P*P*t
        W = window(b, x, y)
        if W != formula_win(p, Q, s, eta, h): bad += 1
        # mutant 1: translate by p^(s-1) h instead of p^s h
        x1 = (P//p)*h + P*P*t
        if window(b, x1, y) != formula_win(p, Q, s, eta, h): mut1 += 1
        # mutant 2: formula without the shift term (h ignored)
        if h and window(b, x, y) != formula_win(p, Q, s, eta, 0): mut2 += 1
    print(f"(p,Q)=({p},{Q}) b={b} s={s}: identity failures {bad}/{trials}; mutant p^(s-1)h differs {mut1}; "
          f"mutant 'no shift term' differs {mut2}")
    rss_ok()

# ---- 2. digit step and (5)
print("== 2. digit step, (5)")
def capped(p, Q, E):
    c = Counter(d % Q for d in E)
    return max(c.values(), default=0) <= p // 2

def count_good(p, Q, s, eta, E):
    """number of h < p^s with the window disjoint from E, by the formula (checked in 1)."""
    b = p*Q; B = b**s; A = (Q**s*eta)**3 // B**2; C = 3*eta*eta; QsC = Q**s*C
    Es = set(E); cnt = 0
    for h in range(p**s):
        v = A + QsC*h
        ok = True
        for i in range(s):
            if v // b**i % b in Es: ok = False; break
        cnt += ok
    return cnt

def step_check(p, Q, s, eta, trials=200):
    """digit i of A + Q^s C (u + p^i z), z < p: one bin mod Q, all p digits of that bin."""
    b = p*Q; B = b**s; A = (Q**s*eta)**3 // B**2; C = 3*eta*eta
    fails = 0
    for _ in range(trials):
        i = random.randrange(s); u = random.randrange(p**i)
        ds = [dig(b, A + Q**s*C*(u + p**i*z), i) for z in range(p)]
        lowfix = all(low(b, A + Q**s*C*(u + p**i*z), i) == low(b, A + Q**s*C*u, i) for z in range(p))
        if len({d % Q for d in ds}) != 1 or len(set(ds)) != p or not lowfix: fails += 1
    return fails

for (p, Q, full) in [(5, 6, True), (5, 8, True), (7, 10, False), (11, 10, False)]:
    b = p*Q; s = b // 10; P = p**s; k = p - p//2
    etas = range(P) if full else [e for e in random.sample(range(1, P), 60)]
    adm = 0; mn = None; sfail = 0; viol = 0; ncheck = 0
    for eta in etas:
        if eta % p == 0: continue
        E = low(b, (Q**s*eta)**2, s) + low(b, (Q**s*eta)**3, s)
        if len(set(E)) != 2*s or not capped(p, Q, E): continue
        adm += 1
        if full or (ncheck < 3 and P <= 10**6):
            g = count_good(p, Q, s, eta, E); ncheck += 1
            mn = g if mn is None else min(mn, g)
            if g < k**s: viol += 1
        if ncheck <= 3: sfail += step_check(p, Q, s, eta, 50)
    print(f"(p,Q)=({p},{Q}) s={s}: admissible eta {adm} of {len(list(etas))}; counted {ncheck if not full else adm}; "
          f"min good shifts {mn} vs k^s={k**s}; violations {viol}; step failures {sfail}")
    rss_ok()
# (5) with arbitrary capped sets E (not low lists), incl. a cap-tight one, at (7,10)
p, Q = 7, 10; b = 70; s = 7; k = 4
for trial in range(2):
    # cap-tight: 3 letters in each of several bins
    E = []
    for c in random.sample(range(Q), 4):
        E += random.sample([c + Q*j for j in range(p)], p//2)
    eta = random.choice([e for e in range(1, 200) if e % p])
    g = count_good(p, Q, s, eta, E)
    print(f"capped arbitrary E (|E|={len(E)}, cap-tight) at (7,10), eta={eta}: good {g} >= k^s={k**s}: {g >= k**s}")
# mutant: an uncapped set (all 7 letters of one bin) must be able to kill everything at some eta
E = [3 + 10*j for j in range(7)] + [5 + 10*j for j in range(7)]
kills = sum(count_good(7, 10, 7, eta, E) < 4**7 for eta in range(1, 6) if eta % 7)
print("mutant uncapped E (two full bins): etas below k^s among 5:", kills)

# ---- 3. constants
print("== 3. exact constants")
print("boxes: 17/100 + 1/100 - 1/2 + 1/4 =", F(17,100)+F(1,100)-F(1,2)+F(1,4),
      "; 17/100 - 1/4 =", F(17,100)-F(1,4))
print("(v,t)=(800,80): 800 - 15/2 - 80*17/2 =", 800 - F(15,2) - 80*F(17,2))
print("(v,t)=(80,8):   80 - 15/2 - 8*17/2 =", 80 - F(15,2) - 8*F(17,2))
print("next digit v=9: 9-1 - 15/2 =", 8 - F(15,2), "(p^(v-1)/Q >= p^(1/2))")
print("C4.36 interval p^i/R^m: exponent 1 - (15/2)/100 =", 1 - F(15,2)/100)
print("tests: Q^(801) <= p^", F(15,2)*801)
for d in [F(1,4), F(1,10), F(1,100)]:
    eps = F(1,8) - 1/(8+d)
    c = F(1,4) - eps/2; g = eps/51
    ok = 100*g < min(c, 1-4*c) and 1 - c + 6*g < F(3,4) + eps
    print(f"delta={d}: eps={eps} ({float(eps):.5f}); c={c}, gamma=eps/51: hyp {ok}; "
          f"N exponent 1-2/(8+delta) = {1-2/(8+d)} = 3/4+2eps: {1-2/(8+d) == F(3,4)+2*eps}; "
          f"log_b p range at Q=p^(15/2): {F(2,17)}")
# (7s)_(2s)/b^(2s) >= 4^-s
okp = True
for s_ in range(1, 400):
    b_ = 10*s_; num = 1
    for j in range(2*s_): num *= (7*s_ - j)
    if num * 4**s_ < b_**(2*s_): okp = False; print("p(7s) < 4^-s at s =", s_)
print("(7s)_(2s)/b^(2s) >= 4^(-s) for 1 <= s < 400:", okp)
okk = all(2*(p_ - p_//2) >= p_ for p_ in range(1, 10000))
print("k/p >= 1/2 for p < 10^4:", okk)
# |Y| loss: |S| k^s /(p^s b 4^b) >= p^s * [1/(2p*9^s*2^s*b*4^(10s))]: per-s factor
print("per-s loss factor of |Y|: 9*2*4^10 =", 9*2*4**10, "= e^", round(float(F(1)) * __import__('math').log(9*2*4**10), 3))

# ---- 4. examples of NOTES Section 7
print("== 4. NOTES Section 7 examples")
for (b, eta, h, x, y, Q, p) in [(30, 82, 53, 22250, 17712, 6, 5), (40, 49, 260, 1334375, 200704, 8, 5)]:
    s = b // 10; P = p**s
    print(f"b={b}: y = Q^s*eta: {y == Q**s*eta}; x = p^s h + p^2s t: {(x - P*h) % (P*P) == 0 and x >= P*h}; "
          f"E={low(b, y*y, s) + low(b, y**3, s)}; W(x,y)={window(b, x, y)}; W(0,y)={window(b, 0, y)}; "
          f"formula={formula_win(p, Q, s, eta, h)}; JoinInput {joinInput(b, [x], [y])}; passes {passes(b, x, y)}; "
          f"(0,y) passes {passes(b, P*P*((x - P*h)//(P*P)), y) if True else ''}")
print("done")
