"""Referee B, PR 220: independent checks from the pinned definitions (own code, standard library only).
Prints PASS/FAIL lines; mutants must FAIL (reported as 'mutant rejected')."""
import sys, resource, random
from fractions import Fraction
from itertools import permutations, combinations
from math import factorial, perm, gcd, isqrt

import os, threading, time
_bound = None
for lim in ("RLIMIT_AS", "RLIMIT_DATA", "RLIMIT_RSS"):
    try:
        hard = resource.getrlimit(getattr(resource, lim))[1]
        resource.setrlimit(getattr(resource, lim), (2 * 2**30, hard)); _bound = lim; break
    except Exception as e:
        print("memory bound", lim, "refused:", type(e).__name__)
def _watch():  # fallback bound: exit when the peak resident size passes 2 GiB (ru_maxrss in bytes on macOS)
    while True:
        r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
        if r > 2 * 2**30 * (1 if sys.platform == "darwin" else 1 / 1024):
            print("memory watchdog: over 2 GiB, exiting"); sys.stdout.flush(); os._exit(3)
        time.sleep(0.2)
threading.Thread(target=_watch, daemon=True).start()
print("memory bound:", _bound or "none by setrlimit", "+ resident-size watchdog 2 GiB")

# ---- pinned transcription (Basic.lean / Statements.lean §4) ----
def dig(b, x, i): return x // b**i % b
def low_digits(b, x, k): return [dig(b, x, i) for i in range(k)]
def root_len(b): return (b + 3) // 5
def join_window(b, x, y):
    s = root_len(b) // 2; n = x * b**s + y
    return [dig(b, n**3, root_len(b) + i) for i in range(s)]
def E_list(b, y):
    s = root_len(b) // 2
    return low_digits(b, y**2, s) + low_digits(b, y**3, s)

fails = 0
def check(name, ok):
    global fails
    print(("PASS " if ok else "FAIL ") + name); fails += (not ok)
def mutant(name, ok_for_mutant):
    global fails
    print(("mutant rejected: " if not ok_for_mutant else "MUTANT SURVIVED: ") + name); fails += ok_for_mutant

# ---- 1. (7) and (8) on seven symbols: b=7, m=4 slots, d=2 markers, l=4 in T, z=1 ----
def matching(Eslots, ordered=False, dec=True, pi_mut=False):
    b, m, d, l = 7, 4, 2, 4; z = b - d - l
    res = {}
    for a in range(d + 1):
        req = None
        for sched in combinations(range(m), a):
            cnt = 0; prods_ok = True
            for perm_ in permutations(range(b)):
                M = perm_[:d]; Z = set(perm_[d:d + z]); T = set(perm_[d + z:])
                V = list(M[:a])
                ok = True; k = 0
                for j in range(m):
                    e = Eslots[j]
                    if j in sched:
                        if ordered: ok &= (e == V[k]); k += 1
                        else: ok &= (e in V)
                    else: ok &= (e in T)
                if not ok: continue
                cnt += 1
                left = {"mk": a, "bg": l}; prod = Fraction(1)
                for j in range(m):
                    t = "mk" if j in sched else "bg"
                    prod *= Fraction(left[t], b)
                    if dec: left[t] -= 1
                prods_ok &= (prod == Fraction(factorial(a) * perm(l, m - a), b**m))
            pi = Fraction(factorial(a) * perm(l, m - a), (b**m if pi_mut else perm(b, m)))
            res[(a, sched)] = (cnt, Fraction(cnt, factorial(b)) == pi, prods_ok)
    return res

E7 = (3, 0, 5, 1)
r = matching(E7)
check("(7) 144 matches per schedule, a=0,1,2: " + str(sorted({v[0] for v in r.values()})), all(v[0] == 144 for v in r.values()))
check("(7) pi = a!(l)_{m-a}/(b)_m for every schedule (%d schedules)" % len(r), all(v[1] for v in r.values()))
check("(8) prod f_j = a!(l)_{m-a}/b^m on every match", all(v[2] for v in r.values()))
rm = matching(E7, ordered=True)
mutant("ordered marker match (counts %s)" % sorted({v[0] for v in rm.values()}), all(v[0] == 144 for v in rm.values()))
rm = matching(E7, pi_mut=True); mutant("pi with b^m in place of (b)_m", all(v[1] for v in rm.values()))
rm = matching(E7, dec=False); mutant("(8) without decrementing f_j", all(v[2] for v in rm.values()))

# ---- 2. p=7, Q=10, b=70, s=7: roots, clean count, per-level bins and slope 3 ----
p, Q = 7, 10; b = p * Q; s = b // 10; B = b**s; P_s = p**s
inv = pow(Q**s, -1, P_s)
def y_of(u): return Q**s * (inv * u % P_s)
roots = list(range(2, P_s, p)); clean = []
ok_res = True
for u in roots:
    y = y_of(u); ok_res &= (y < B and (y - u) % P_s == 0)
    E = E_list(b, y)
    if 0 not in E and len(set(E)) == 2 * s: clean.append(u)
check("roots u = 2 mod 7 below 7^7: %d (7^6 = %d)" % (len(roots), p**6), len(roots) == p**6)
check("y = Q^s eta < B and y = u mod p^s for every root", ok_res)
check("clean roots (14 distinct nonzero letters): %d, claimed 27346" % len(clean), len(clean) == 27346)
def level_letters(v, i):
    y = y_of(v); return dig(b, y**2, i), dig(b, y**3, i)
ok_bin = ok_slope = True; mut2 = True
for i in range(1, s):
    for pre in range(2, p**i, p):
        ch = [level_letters(pre + p**i * t, i) for t in range(p)]
        for k in (0, 1):
            col = [c[k] for c in ch]
            ok_bin &= len(set(col)) == p and len({c % Q for c in col}) == 1
        qs = [((c[0] - ch[0][0]) // Q) % p for c in ch]; qc = [((c[1] - ch[0][1]) // Q) % p for c in ch]
        ok_slope &= all(qc[t] == 3 * qs[t] % p for t in range(p))
        mut2 &= all(qc[t] == 2 * qs[t] % p for t in range(p))
check("each new letter runs bijectively over one bin (residue mod Q), all levels and prefixes", ok_bin)
check("cube quotient = 3 x square quotient (affine slope 3) at every level", ok_slope)
mutant("slope 2 between the two quotients", mut2)

# ---- 3. witness, toy partition, shift counts (pinned window on the x-progression) ----
def balanced(S):
    from collections import Counter
    return all(5 * v <= 2 * p for v in Counter(e % Q for e in S).values())
def dfs_key(u): return [u // p**j % p for j in range(1, s)]
wit = None
for u in sorted(clean, key=dfs_key):
    y = y_of(u); E = E_list(b, y); word = [x for pair in zip(E[:s], E[s:]) for x in pair]
    if balanced(word[1:]): wit = (u, y, word); break
u0, y0, word0 = wit
check("first clean root in lift order with balanced word[1:] gives y = %d (claimed 1216070000000)" % y0, y0 == 1216070000000)
V0 = {word0[0]}; T0 = set(word0[1:])
for dgt in range(b):
    if len(T0) == b - 3 * b // 4 - 1: break
    if dgt not in V0 and balanced(T0 | {dgt}): T0.add(dgt)
ext = T0 - set(word0)
print("toy T =", sorted(T0), " exterior T\\E =", sorted(ext))
eta0 = y0 // Q**s
start = y0**3 // B**2
def win_formula(H, eta=eta0, y=y0, st=None, pp=p, QQ=Q, ss=s):
    bb = pp * QQ; v = (y**3 // bb**(2 * ss) if st is None else st) + 3 * QQ**ss * eta**2 * H
    return low_digits(bb, v, ss)
invp = pow(p**(2 * s), -1, b - 1)
sets = [(), (0, 3), (1, 5), tuple(range(s))]
counts = [0] * 4; ok_w = True; mutA = mutB = True
for H in range(P_s):
    t = (-y0 - p**s * H) * invp % (b - 1)
    x = p**s * H + p**(2 * s) * t
    w = join_window(b, x, y0)
    if H < 20000:
        ok_w &= (w == win_formula(H))
        mutA &= (w == low_digits(b, 3 * Q**s * eta0**2 * H, s))
        mutB &= (w == win_formula(p * H % P_s))
    for j, I in enumerate(sets):
        counts[j] += all(w[i] in ext for i in I)
check("pinned window = low word of floor(y^3/B^2) + 3 Q^s eta^2 H (first 20000 H, x on the progression)", ok_w)
mutant("window without the carry floor(y^3/B^2)", mutA)
mutant("window with H replaced by pH", mutB)
check("shift counts for (), (0,3), (1,5), all: %s, claimed [823543, 0, 2898, 0]" % counts, counts == [823543, 0, 2898, 0])
# bounds of `shifts`: lo = min bin count, hi = max bin count of ext
binc = [len([e for e in ext if e % Q == c]) for c in range(Q)]
lo, hi = min(binc), max(binc)
okb = all(lo**len(I) * p**(s - len(I)) <= counts[j] <= hi**len(I) * p**(s - len(I)) for j, I in enumerate(sets))
check("product bounds lo^|I| p^(s-|I|) <= count <= hi^|I| p^(s-|I|) (lo=%d, hi=%d)" % (lo, hi), okb)

# ---- 4. window under the shift at other splits ----
# 4a. exhaustive general identity: digits 2s..3s-1 of n^3, n = xB + y, x = P^s H + P^(2s) t, y = Q^s eta
ok4 = True; n4 = 0
for (PP, QQ) in [(3, 2), (3, 4), (5, 2), (7, 10), (5, 6)]:
    for ss in (1, 2):
        bb = PP * QQ; BB = bb**ss
        for H in range(PP**ss):
            for eta in range(PP**ss):
                y = QQ**ss * eta
                for t in range(12):
                    x = PP**ss * H + PP**(2 * ss) * t
                    n = x * BB + y
                    lhs = [dig(bb, n**3, 2 * ss + i) for i in range(ss)]
                    ok4 &= lhs == win_formula(H, eta, y, None, PP, QQ, ss); n4 += 1
check("identity exhaustive at small splits (%d cases)" % n4, ok4)
# 4b. pinned joinWindow at second splits b = 110, 130, 140: bottom 4 positions exhaustive over H mod p^4,
#     each window digit one bin per position; full window on random (eta, H, t)
rng = random.Random(22028)
for (pp, QQ) in [(11, 10), (13, 10), (7, 20)]:
    bb = pp * QQ; ss = bb // 10; BB = bb**ss
    okf = okbin = True; nr = 0
    for trial in range(3):
        eta = rng.randrange(1, pp**ss)
        while eta % pp == 0: eta = rng.randrange(1, pp**ss)
        y = QQ**ss * eta; st = y**3 // BB**2
        k = 4
        for H in range(pp**k):
            tt = rng.randrange(0, 50)
            x = pp**ss * H + pp**(2 * ss) * tt
            w = join_window(bb, x, y)
            okf &= w == win_formula(H, eta, y, st, pp, QQ, ss); nr += 1
        for i in range(k):
            for Hl in range(pp**i):
                col = [win_formula(Hl + pp**i * tp, eta, y, st, pp, QQ, ss)[i] for tp in range(pp)]
                okbin &= len(set(col)) == pp and len({c % QQ for c in col}) == 1
    check("b=%d: pinned window = formula on %d (eta,H<p^4,t); one bin per position 0..3 exhaustive" % (bb, nr), okf and okbin)

# ---- 5. §9 step 1: the base for dimension d ----
def is_prime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def iroot(n, k):
    r = int(round(n ** (1.0 / k)))
    while r**k > n: r -= 1
    while (r + 1)**k <= n: r += 1
    return r
ok5 = True
for d in [10**3, 10**6, 10**9, 10**12, 3 * 10**15]:
    lg = d.bit_length() - 1; lglg = lg.bit_length() - 1
    L = max(8, iroot(lglg, 10)); A = 2 * L
    c = iroot(d, L); c = c if c**L >= d else c + 1          # ceil(d^(1/L))
    pp = next(q for q in range(c, 2 * c + 1) if is_prime(q))
    QQ = -(-100 * d // pp); QQ = -(-QQ // 10) * 10
    while QQ % pp == 0: QQ += 10
    bb = pp * QQ
    cond = (bb % 10 == 0 and gcd(pp, QQ) == 1 and d <= bb // 100 and 100 * d <= bb < 100 * d + 20 * pp
            and pp > 5 and pp**6 <= QQ <= pp**A)
    print("d=%d L=%d p=%d Q=%d b=%d p^6<=Q:%s Q<=p^A:%s log_b p=%.3f" % (d, L, pp, QQ, bb, pp**6 <= QQ, QQ <= pp**A,
          __import__('math').log(pp) / __import__('math').log(bb)))
    ok5 &= cond or d < 10**9
check("base of §9 step 1 satisfies 10|b, (p,Q)=1, d<=b/100, b<100d+20p, p^6<=Q<=p^(2L) (d >= 10^9)", ok5)

print("TOTAL FAILS:", fails)
