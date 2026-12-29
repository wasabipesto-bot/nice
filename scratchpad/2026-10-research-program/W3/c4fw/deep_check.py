# C4FW toy checks of the "deep suffix" family (own code; pinned-style digits written out here).
# Window = digits 2s .. 3s-1 of n^3 (the pinned joinWindow when rootLen b = 2s, i.e. 10 | b);
# low words = digits 0 .. s-1 of n^2 and n^3. n = x*B + y, B = b^s, b = p*Q.
# Family: y = Q^k * eta, k = s - dl, 0 <= eta < p^s * Q^dl, p not dividing eta;
#         x = h + p^(2s) Q^(2dl) t (h shared).  zeta = eta + p^s Q^dl x.
# Claims checked (random instances, not exhaustive; counts printed):
#  T1 window independent of t and equal to floor(Q^(s-3dl) zeta^3 / p^(2s)) mod B
#  T2 zone L (i < s-3dl): replacing the base-p digit of eta at depth 2s+i by z = 0..p-1 leaves
#     window digits < i and both low words unchanged, and moves window digit i over one whole bin
#     (p distinct values, all congruent mod Q)
#  T3 zone T (i = s-3dl+j): replacing the digit at depth 2s-3dl+j of the p-coordinate of h
#     (h mod p^(2s)), keeping h mod Q^(2dl), leaves window digits < i unchanged and moves digit i
#     over one whole bin
#  T4 low words of Q^k eta equal those of Q^s eta', eta' = Q^(-dl) eta mod p^s
#  T5 end to end: zone L chosen digit by digit inside a random allowed set Tz (>= 1 letter per bin)
#     never dead-ends and always passes; zone T pass rate under uniform h digits is reported
#  M1 mutant of T2 (depth 2s+i+1 instead of 2s+i): must fail
#  NOTE: the row p = 3 is a negative control: p divides the slope 3*zeta^2, so T2, T3, T5 must fail there.
#  C0 the k = s family (dl = 0, the translate of C4.41): how often window digit 0 is NOT a function
#     of eta mod p^(s-1) (it should usually not be)
import random, sys

def digs(n, b, lo, cnt):
    return [(n // b**(lo + i)) % b for i in range(cnt)]

def window(x, y, b, s):
    n = x * b**s + y
    return digs(n**3, b, 2*s, s)

def lows(y, b, s):
    return digs(y**2, b, 0, s) + digs(y**3, b, 0, s)

def crt(a, m, c, n):
    return (a + m * ((c - a) * pow(m, -1, n) % n)) % (m * n)

def setdigit(v, p, depth, z):
    d = (v // p**depth) % p
    return v + (z - d) * p**depth

def run(p, Q, s, dl, rng, reps):
    b = p * Q; B = b**s; k = s - dl
    assert 3*dl < s and 2*k >= s and Q**dl >= p**(2*s - 3*dl)
    M = p**(2*s) * Q**(2*dl); top = p**s * Q**dl
    fails = {'T1': 0, 'T2': 0, 'T3': 0, 'T4': 0, 'T5L': 0, 'M1ok': 0}
    cnt = {'T1': 0, 'T2': 0, 'T3': 0, 'T4': 0, 'T5': 0, 'M1': 0}
    def rand_eta(room_depth):
        while True:
            e = rng.randrange(p**room_depth) if room_depth else rng.randrange(top)
            if e % p and e < top: return e
    for _ in range(reps):
        eta = rand_eta(None); h = rng.randrange(M); y = Q**k * eta
        t1, t2 = rng.randrange(1, 50), rng.randrange(50, 99)
        w1 = window(h + M*t1, y, b, s); w2 = window(h + M*t2, y, b, s)
        zeta = eta + p**s * Q**dl * h
        G = Q**(s - 3*dl) * zeta**3
        wf = digs((G // p**(2*s)) % B, b, 0, s)
        cnt['T1'] += 1; fails['T1'] += (w1 != w2 or w1 != wf)
        ep = Q**(s - dl) % p**s  # Q^(-dl) mod p^s computed below
        epr = (pow(Q, -dl, p**s) * eta) % p**s
        cnt['T4'] += 1; fails['T4'] += (lows(y, b, s) != lows(Q**s * epr, b, s))
        x = h + M
        for i in range(s - 3*dl):
            e0 = rand_eta(3*s - 3*dl)
            vals = []; base = None; ok = True
            for z in range(p):
                ez = setdigit(e0, p, 2*s + i, z)
                if ez % p == 0 or ez >= top: ok = False; break
                yz = Q**k * ez; w = window(x, yz, b, s)
                if base is None: base = (w[:i], lows(yz, b, s))
                elif (w[:i], lows(yz, b, s)) != base: ok = False
                vals.append(w[i])
            ok = ok and len(set(vals)) == p and len(set(v % Q for v in vals)) == 1
            cnt['T2'] += 1; fails['T2'] += (not ok)
            # mutant: digit at depth 2s+i+1 must NOT sweep digit i over a bin
            vals = []
            for z in range(p):
                ez = setdigit(e0, p, 2*s + i + 1, z)
                if ez >= top or ez % p == 0: vals = None; break
                vals.append(window(x, Q**k * ez, b, s)[i])
            if vals is not None:
                cnt['M1'] += 1; fails['M1ok'] += (len(set(vals)) == p)
        for j in range(3*dl):
            i = s - 3*dl + j
            hp, hq = h % p**(2*s), h % Q**(2*dl)
            vals = []; base = None; ok = True
            for z in range(p):
                hz = crt(setdigit(hp, p, 2*s - 3*dl + j, z) % p**(2*s), p**(2*s), hq, Q**(2*dl))
                w = window(hz + M, y, b, s)
                if base is None: base = w[:i]
                elif w[:i] != base: ok = False
                vals.append(w[i])
            ok = ok and len(set(vals)) == p and len(set(v % Q for v in vals)) == 1
            cnt['T3'] += 1; fails['T3'] += (not ok)
    # T5: end to end with a random allowed set having >= 1 letter in every bin
    Tz = set()
    for c in range(Q):
        members = [c + Q*r for r in range(p)]
        Tz |= set(rng.sample(members, max(1, p // 3)))
    zoneT_pass = 0; trials = reps
    for _ in range(trials):
        h = rng.randrange(M); x = h + M
        eta = rand_eta(2*s)  # low words and middle random
        dead = False
        for i in range(s - 3*dl):
            good = []
            for z in range(p):
                ez = setdigit(eta, p, 2*s + i, z)
                if window(x, Q**k * ez, b, s)[i] in Tz: good.append(ez)
            if not good: dead = True; break
            eta = rng.choice(good)
        if dead: fails['T5L'] += 1; continue
        w = window(x, Q**k * eta, b, s)
        fails['T5L'] += any(d not in Tz for d in w[:s - 3*dl])
        zoneT_pass += all(d in Tz for d in w[s - 3*dl:])
        cnt['T5'] += 1
    dens = len(Tz) / b
    return fails, cnt, zoneT_pass, dens

def control_k_equals_s(p, Q, s, rng, nodes):
    # family of C4.41: y = Q^s eta, eta < p^s, x = p^s H + p^(2s) t. Vary the top digit of eta.
    b = p * Q; notfn = 0; tot = 0
    for _ in range(nodes):
        H = rng.randrange(p**s); x = p**s * H + p**(2*s) * 3
        e0 = rng.randrange(p**(s-1))
        vals = set()
        for z in range(p):
            eta = e0 + p**(s-1) * z
            if eta % p == 0: continue
            vals.add(window(x, Q**s * eta, b, s)[0])
        tot += 1; notfn += (len(vals) > 1)
    return notfn, tot

if __name__ == '__main__':
    rng = random.Random(20261229)
    for (p, Q, s, dl) in [(3, 1000, 14, 4), (5, 4096, 12, 3), (7, 10**4, 16, 5), (11, 2**20, 14, 4)]:
        f, c, zt, dens = run(p, Q, s, dl, rng, 40)
        print(f"p={p} Q={Q} s={s} dl={dl} zoneL={s-3*dl} zoneT={3*dl}: counts {c} failures {f} "
              f"zoneT passes {zt}/{c['T5']} (allowed density {dens:.3f})")
    for (p, Q, s) in [(7, 10, 5), (11, 20, 5), (13, 30, 4)]:
        nf, tot = control_k_equals_s(p, Q, s, rng, 300)
        print(f"C0 p={p} Q={Q} s={s}: window digit 0 not a function of eta mod p^(s-1) at {nf}/{tot} nodes")
