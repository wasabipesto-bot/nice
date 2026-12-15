# Referee A, PR 32: exact ends J(x), K(x) of digits of base b = 7P + 1 (own code, stdlib only).
# Digits: square digits by XII-5 Lemma 1 (a),(b); cube digits D(k) = floor(b*{F(k)/m}) (XII-2 Lemma N).
# Both validated here against exact b-adic / long-division digits on small bases before use.
import sys, random, time

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

class Base:
    def __init__(s, m):
        s.m = m; s.b = m+1; s.m3 = m**3; s.L = -(-s.b//5)
    def cube(s, x, k):  # D(k)
        m = s.m; X = x**3
        G = (X*(k*(k-1)//2)*m*m + X*k*m + X) % s.m3
        return (s.b*G)//s.m3
    def sq_low(s, x, k):  # digit k >= 0 of b-adic x^2/m^2
        m, b = s.m, s.b
        q2, sq = divmod(x*x, m)
        if k == 0: return (x*x) % b
        N = ((k+1)*sq - q2 - 1) % m
        y = N + (1 if N >= sq else 0)
        if k == 1 and (x*x) % b == 0: y = (y+1) % b
        return y
    def sq_high(s, x, j):  # digit j >= 1 of (x/m)^2
        m = s.m
        q2, sq = divmod(x*x, m)
        N = (q2 + (j-1)*sq) % m
        return N + (1 if N + sq >= m else 0)
    def J(s, x, cap=None):
        L1 = s.L - 1 if cap is None else min(cap, s.L-1)
        seen = set(); v = 0
        while v < L1:
            a = s.sq_low(x, v); c = s.cube(x, -v-1)
            if a == c or a in seen or c in seen: break
            seen.add(a); seen.add(c); v += 1
        return v
    def K(s, x, cap=None):
        L1 = s.L - 1 if cap is None else min(cap, s.L-1)
        z2 = 0
        while s.sq_high(x, z2+1) == 0: z2 += 1
        z3 = 0
        while s.cube(x, z3) == 0: z3 += 1   # cube digit j is D(j-1)
        # u valid iff square digits z2+1..u-3 and cube digits z3+1..u-4 all distinct
        seen = set(); u = 6; sq_hi = z2; cu_hi = z3   # digits included so far: square up to sq_hi, cube up to cu_hi
        ok_u = 6
        while u < L1:
            u += 1
            new = []
            while sq_hi < u-3: sq_hi += 1; new.append(s.sq_high(x, sq_hi))
            while cu_hi < u-4: cu_hi += 1; new.append(s.cube(x, cu_hi-1))
            bad = False
            for d in new:
                if d in seen: bad = True; break
                seen.add(d)
            if bad: break
            ok_u = u
        return max(ok_u, 7)

def validate(m, xs, n=40):
    B = Base(m); b = B.b; bad = 0
    for x in xs:
        mod = b**(n+2)
        lowsq = x*x*pow(m*m, -1, mod) % mod
        lowcu = (-x**3)*pow(m**3, -1, mod) % mod
        for k in range(n):
            if lowsq % b != B.sq_low(x, k): bad += 1
            if lowcu % b != B.cube(x, -k-1): bad += 1
            lowsq //= b; lowcu //= b
        num2, den2 = x*x, m*m; num3, den3 = x**3, m**3
        for j in range(1, n):
            num2 *= b; d2, num2 = divmod(num2, den2)
            num3 *= b; d3, num3 = divmod(num3, den3)
            if d2 != B.sq_high(x, j): bad += 1
            if d3 != B.cube(x, j-1): bad += 1
    return bad

def cuberoots_modp(c, P):
    c %= P
    if c == 0: return [0]
    assert P % 3 == 2
    return [pow(c, (2*P-1)//3, P)]

def crt(r7, rP, P):
    # x = r7 mod 7, x = rP mod P
    return (r7*P*pow(P, -1, 7) + rP*7*pow(7, -1, P)) % (7*P)

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "validate":
        tot = 0; cnt = 0
        for P in (11, 13, 101, 103, 1009):
            m = 7*P
            xs = list(range(1, m)) if m < 800 else random.Random(P).sample(range(1, m), 300)
            bd = validate(m, xs); tot += bd; cnt += len(xs)
            print(f"validate m={m}: digits {len(xs)}, mismatches {bd}", flush=True)
        # brute-force ends vs definition on a small base: recompute J,K by brute definitions
        P = 101; m = 7*P; B = Base(m); b = B.b; L = B.L; mism = 0
        for x in range(1, m):
            # J brute: low digits by b-adic expansion
            mod = b**(L+2)
            ls = x*x*pow(m*m, -1, mod) % mod; lc = (-x**3)*pow(m**3, -1, mod) % mod
            sd = []; cd = []
            for k in range(L): sd.append(ls % b); cd.append(lc % b); ls //= b; lc //= b
            Jb = 0
            for v in range(1, L):
                vals = sd[:v] + cd[:v]
                if len(set(vals)) == 2*v: Jb = v
                else: break
            # K brute
            hs = []; hc = []; n2, n3 = x*x, x**3
            for j in range(1, L+2):
                n2 *= b; d, n2 = divmod(n2, m*m); hs.append(d)
                n3 *= b; d, n3 = divmod(n3, m**3); hc.append(d)
            z2 = 0
            while hs[z2] == 0: z2 += 1
            z3 = 0
            while hc[z3] == 0: z3 += 1
            Kb = 7
            for u in range(7, L):
                vals = hs[z2:u-3] + hc[z3:u-4]   # digits z2+1..u-3 (1-indexed) -> indices z2..u-4
                if len(set(vals)) == len(vals): Kb = u
                else: break
            if Jb != B.J(x) or Kb != B.K(x): mism += 1
        print(f"brute ends vs incremental, m={m}, all {m-1} digits: mismatches {mism}", flush=True)
    elif mode == "classes":
        P = int(sys.argv[2]); assert isprime(P) and P % 3 == 2
        m = 7*P; B = Base(m); bar = m/10
        t0 = time.time(); worst = (0, None)
        def report(tag, x):
            global worst
            j = B.J(x); k = B.K(x)
            e = max(j, k)
            if e > worst[0]: worst = (e, (tag, x, j, k))
            flag = "  <-- END >= m/10" if e >= bar else ""
            print(f"{tag} x={x} J={j} K={k} J/m={j/m:.5f} K/m={k/m:.5f}{flag}", flush=True)
        # (A) 7 | x: x = 7x', Y = 7x'^3, q*Y = t mod P  ->  x'^3 = t*(7q)^-1 mod P
        for q in range(1, 14):
            for t in range(-5, 6):
                if t == 0: continue
                for r in cuberoots_modp(t*pow(7*q, -1, P), P):
                    if r == 0: continue
                    report(f"A q={q} t={t}", 7*r)
        # (B) 7 not | x, q even <= 12, tau odd |tau| <= 63 (the sine-squared class)  ; and q odd|even generally small sample
        r7s = {c: [y for y in range(1, 7) if y**3 % 7 == c] for c in range(7)}
        for q in range(2, 13, 2):
            for tau in range(-63, 64, 2):
                c = tau*pow(q, -1, m) % m
                for r7 in r7s[c % 7]:
                    for rP in cuberoots_modp(c, P):
                        x = crt(r7, rP, P)
                        if x == 0: continue
                        report(f"B q={q} tau={tau}", x)
        # (C) random digits
        rng = random.Random(20261215)
        for _ in range(int(sys.argv[3])):
            report("C", rng.randrange(1, m))
        print(f"P={P} m={m} bar m/10={bar:.1f} worst={worst} elapsed={time.time()-t0:.0f}s", flush=True)
