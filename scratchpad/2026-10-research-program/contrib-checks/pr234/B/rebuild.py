# Referee B, PR 234: objects rebuilt from the record's definitions (O = offset-words/NOTES.md §3.4, §4, §5.1).
# Exact integers only, standard library only. Every enumeration size is asserted before it starts.
import random, sys
from fractions import Fraction as Fr
from math import gcd

LIM = 3_000_000          # cap on any single enumeration
random.seed(234)
FAIL = []

def check(cond, msg):
    if not cond:
        FAIL.append(msg)
    return cond

def digs(x, b, n):
    """letters of x, units first (O §2: read digits from the units upward, zeros included)"""
    out = []
    for _ in range(n):
        x, r = divmod(x, b)
        out.append(r)
    return out

def class_members(a, M, T):
    a %= M
    assert T // M + 1 <= LIM
    return list(range(a, T, M))

def windows(p, R, n, k, t):
    M, T = R**(n + 1), (p * R)**n
    nk, nt = max(n - k, 0), max(n - t, 0)   # Lean natural subtraction
    b = p * R
    return 2 * M <= T and M * p**nk <= T and M <= b**nt and M * p**nt <= b**nk

def some_window(p, R, n):
    for k in range(n + 1):
        for t in range(n + 1):
            if windows(p, R, n, k, t):
                return (k, t)
    return None

# ---------------------------------------------------------------- Part A: counts, offsets, fibres, mutants
A_CASES = [(3,2,3),(2,3,4),(3,4,3),(5,4,3),(5,6,3),(7,6,2),(5,9,2),(2,9,3),(4,9,3),(3,8,3),(9,2,3),
           (4,3,3),(7,4,3),(11,6,2),(5,3,4),(2,5,4),(3,10,2),(5,2,4),(7,9,2),(2,15,2),(1,4,3),(4,1,3),(1,1,2)]

def part_a(p, R, n):
    assert gcd(p, R) == 1
    b = p * R; T = b**n; T1 = b**(n + 1)
    M0, M1 = R**n, R**(n + 1)
    assert T1 <= LIM and T * R * b <= 30_000_000
    res = {}
    # counts, D = 1 and D = R, every residue (empty classes included)
    for D in (1, R):
        M = M0 * D
        cnt = [0] * M
        for w in range(T):
            cnt[w % M] += 1
        ok = all(c * D < p**n + D and p**n < (c + 1) * D for c in cnt)
        check(ok, f"counts D={D} {(p,R,n)}")
        res[f"counts D={D}"] = (min(cnt), max(cnt), sum(1 for c in cnt if c == 0), ok)
    cntN = [0] * M1
    for w in range(T):
        cntN[w % M1] += 1
    # offsets: for every target C mod R^(n+1), every w in the ordinary class C mod R^n
    empty = 0; uniq_ok = True; compl_ok = True; presc_ok = True; mass_ok = True
    mut_floor_wrong = 0; mut_pmod_fail = 0; mut_pmod_tested = 0; not_top = 0
    for C in range(M1):
        F = {s: [] for s in range(R)}
        for w in range(C % M0, T, M0):
            ss = [s for s in range(R) if (w + T * s - C) % M1 == 0]
            if len(ss) != 1:
                uniq_ok = False; continue
            s = ss[0]
            F[s].append(w)
            dd = [d for d in range(b) if (w + T * d - C) % M1 == 0]
            if dd != [s + R * i for i in range(p)]:
                compl_ok = False
            if (C // M0) % R != s:
                mut_floor_wrong += 1
        topmap = {}
        for s in range(R):
            res_lean = C + (M1 - (T * s) % M1)          # Lean `shift`: C + (M - t % M)
            res_mine = (C - T * s) % M1
            if res_lean % M1 != res_mine:
                presc_ok = False
            cls = list(range(res_mine, T, M1))
            if F[s] != cls:
                presc_ok = False
            nF = len(F[s])
            if nF == 0:
                empty += 1
            if not (nF * R < p**n + R and p**n < (nF + 1) * R):
                mass_ok = False
            # mutant: narrow class taken modulo R^n * p
            if nF > 0 and p > 1:
                mut_pmod_tested += 1
                Mp = M0 * p
                if F[s] != list(range(F[s][0] % Mp, T, Mp)):
                    mut_pmod_fail += 1
            for w in F[s]:
                topmap.setdefault(digs(w, b, n)[-1] if n else 0, set()).add(s)
        if any(len(v) > 1 for v in topmap.values()):
            not_top += 1
    check(uniq_ok, f"unique_offset {(p,R,n)}"); check(compl_ok, f"completion {(p,R,n)}")
    check(presc_ok, f"prescribed {(p,R,n)}"); check(mass_ok, f"offset_mass {(p,R,n)}")
    res["unique/completion/prescribed/mass"] = (uniq_ok, compl_ok, presc_ok, mass_ok)
    res["empty (C,s)"] = empty
    res["mutant floor(C/R^n) mod R: wrong (C,w)"] = mut_floor_wrong
    res["mutant modulus R^n p: (C,s) where event is not one class"] = (mut_pmod_fail, mut_pmod_tested)
    res["targets C where offset is not a function of the top prefix letter"] = (not_top, M1)
    # fibres: full words x < b^(n+1), x = C mod R^(n+1); predicates on the n-letter prefix
    preds = {
        "all": lambda w, C: True,
        "d0 even": lambda w, C: digs(w, b, n)[0] % 2 == 0 if n else True,
        "carry of w + C": lambda w, C: (w + C % T) >= T,
        "carry into letter n-1 of w + R^n": lambda w, C: n == 0 or digs(w + M0, b, n + 1)[n - 1] != digs(w, b, n)[n - 1],
        "hash": lambda w, C: (w * 2654435761 + 7 * C) % 97 < 41,
    }
    fib_ok = True; fib_cases = 0; msf_mis = 0; msf_cases = 0
    for C in range(M1):
        full = list(range(C, T1, M1))
        for name, P in preds.items():
            lhs = [0] * R; lhs_msf = [0] * R
            for x in full:
                d = digs(x, b, n + 1)
                w = sum(d[j] * b**j for j in range(n))        # prefix rebuilt from its letters
                if P(w, C):
                    lhs[d[n] % R] += 1
                # mutant: most-significant-first, the "next" letter is the lowest one, prefix = the top n letters
                wm = sum(d[j + 1] * b**j for j in range(n))
                if P(wm, C):
                    lhs_msf[d[0] % R] += 1
            for s in range(R):
                r = (C - T * s) % M1
                rhs = p * sum(1 for w in range(r, T, M1) if P(w, C))
                fib_cases += 1
                if lhs[s] != rhs:
                    fib_ok = False
                msf_cases += 1
                if lhs_msf[s] != rhs:
                    msf_mis += 1
    check(fib_ok, f"fibres {(p,R,n)}")
    res["fibres (all predicates, all C, s)"] = (fib_ok, fib_cases)
    res["mutant MSF digits: fibre mismatches"] = (msf_mis, msf_cases)
    return res

# ---------------------------------------------------------------- Part B: atom and collision ratios
def ratios(p, R, n, D, a):
    """max over j<n, z of #{d_j = z}·p/#W and over i<j<n of #{d_i = d_j}·p/#W, uniform on W_D(a)"""
    b = p * R; T = b**n; M = R**n * D
    W = class_members(a, M, T)
    if not W:
        return None, None, 0
    atom = {}; coll = {}
    for x in W:
        d = digs(x, b, n)
        for j in range(n):
            atom[(j, d[j])] = atom.get((j, d[j]), 0) + 1
        for j in range(n):
            for i in range(j):
                if d[i] == d[j]:
                    coll[(i, j)] = coll.get((i, j), 0) + 1
    ra = Fr(max(atom.values()) * p, len(W))
    rc = Fr(max(coll.values()) * p, len(W)) if coll else Fr(0)
    return ra, rc, len(W)

def part_b_case(p, R, n, budget=2_000_000):
    b = p * R; T = b**n
    out = {"window": some_window(p, R, n)}
    for D, name in ((1, "ordinary"), (R, "narrow")):
        M = R**n * D
        per = T // M + 1
        if per > LIM:
            out[name] = None
            continue
        if M * per <= budget:
            cls = list(range(M))
        else:
            k = max(1, budget // per)
            cls = sorted(set([0] + [random.randrange(M) for _ in range(k - 1)]))
        assert len(cls) * per <= budget + per
        mra = Fr(0); mrc = Fr(0); nonempty = 0; minsize = None
        for a in cls:
            ra, rc, sz = ratios(p, R, n, D, a)
            if sz == 0:
                continue
            nonempty += 1
            minsize = sz if minsize is None else min(minsize, sz)
            mra = max(mra, ra); mrc = max(mrc, rc)
        out[name] = (len(cls), nonempty, minsize, mra, mrc)
    return out

# ---------------------------------------------------------------- Part C: product_loss
def hits(d, F):
    return any(x in F for x in d)

def product_trial(p, R, n, X, Y, Cc, Dd, Xs, Ys, F):
    b = p * R
    dX = {x: digs(x, b, n) for x in Xs}; dY = {y: digs(y, b, n) for y in Ys}
    G = 0
    for x in Xs:
        if hits(dX[x], F):
            continue
        sx = set(dX[x])
        for y in Ys:
            if hits(dY[y], F) or sx & set(dY[y]):
                continue
            G += 1
    lost = len(Xs) * len(Ys) - G
    bound = Fr((Dd * n * n + (Cc + Dd) * n * len(F)) * len(X) * len(Y), p)
    ok = 0 <= lost and lost <= bound
    mutant_ok = (lost * p <= (Dd * n * n + (Cc + Dd) * n * len(F)) * len(Xs) * len(Ys)) if Xs and Ys else True
    return ok, Fr(lost, len(X) * len(Y)), bound / (len(X) * len(Y)), mutant_ok

def main():
    print("== Part A: counts, offsets, fibres (full enumeration) ==")
    for c in A_CASES:
        p, R, n = c
        b = p * R
        if b**(n + 1) > LIM or b**n * R * b > 30_000_000:
            print(c, "skipped: size"); continue
        r = part_a(p, R, n)
        print(c, r)
    print("== Part B: atom/collision ratios #S·p/#W ==")
    B_CASES = [(3,2,6),(5,2,4),(7,2,4),(11,2,3),(11,3,4),(17,4,4),(37,6,4),(10,9,7),(13,2,3),(7,4,3),
               (5,6,3),(2,9,3),(3,4,4),(5,4,3),(4,9,3),(5,6,1),(7,6,2),(11,6,2)]
    for c in B_CASES:
        p, R, n = c
        r = part_b_case(p, R, n)
        w = r["window"]
        o = r["ordinary"] or (0, 0, 0, Fr(0), Fr(0)); nr = r["narrow"]
        check(o[3] <= 1 and o[4] <= 1, f"ordinary ratio > 1 {c}")
        if w is not None:
            check(nr[3] <= 4 and nr[4] <= 4, f"narrow ratio > 4 under Windows {c}")
            check(nr[1] == nr[0], f"empty narrow class under Windows {c}")
        print(c, "window", w, "ordinary(classes,nonempty,min,atom,coll)", o[:3], str(o[3]), str(o[4]),
              "narrow", nr[:3], str(nr[3]), float(nr[3]), str(nr[4]), float(nr[4]))
    print("== Part B2: search for the narrow bound 4 failing (all classes, b^n <= 30000) ==")
    found = []
    for p in range(1, 14):
        for R in range(1, 13):
            if gcd(p, R) != 1:
                continue
            for n in range(1, 7):
                T = (p * R)**n
                if T > 30_000:
                    break
                mra = Fr(0); mrc = Fr(0)
                for a in range(R**(n + 1)):
                    ra, rc, sz = ratios(p, R, n, R, a)
                    if sz:
                        mra = max(mra, ra); mrc = max(mrc, rc)
                w = some_window(p, R, n)
                if mra > 4 or mrc > 4:
                    found.append((T, p, R, n, str(mra), str(mrc), w))
                if w is not None and (mra > 1 or mrc > 1):
                    print("Windows holds and narrow ratio > 1 (constant-1 mutant fails):", (p, R, n), w, str(mra), str(mrc))
    found.sort()
    print("cases with narrow ratio > 4:", len(found), "smallest five:", found[:5])
    print("any of them with Windows:", [f for f in found if f[6] is not None])
    print("== Part C: product_loss ==")
    for (p, R, n, narrowX) in [(11, 2, 3, True), (11, 2, 2, False), (5, 2, 4, True)]:
        b = p * R; T = b**n
        X = class_members(5, R**n * (R if narrowX else 1), T)
        Y = class_members(3, R**n, T)
        Cc = 4 if narrowX else 1; Dd = 1
        rx = ratios(p, R, n, R if narrowX else 1, 5); ry = ratios(p, R, n, 1, 3)
        print((p, R, n), "#X", len(X), "#Y", len(Y), "X ratios", str(rx[0]), str(rx[1]), "Y ratios", str(ry[0]), str(ry[1]))
        worst = Fr(0); allok = True; mut_fail = 0; trials = 0
        for trial in range(60):
            F = set(random.sample(range(b), random.randint(0, n)))
            if trial % 3 == 0:     # the record's use: internally distinct words inside an alphabet S
                Sset = set(random.sample(range(b), (3 * b) // 4))
                Xs = [x for x in X if len(set(digs(x, b, n))) == n and set(digs(x, b, n)) <= Sset]
                Ys = [y for y in Y if len(set(digs(y, b, n))) == n and set(digs(y, b, n)) <= Sset]
            else:
                Xs = random.sample(X, random.randint(1, min(len(X), 150)))
                Ys = random.sample(Y, random.randint(1, min(len(Y), 150)))
            assert len(Xs) * len(Ys) <= 1_000_000
            ok, lost, bnd, mok = product_trial(p, R, n, X, Y, Cc, Dd, Xs, Ys, F)
            trials += 1
            allok &= ok
            if bnd > 0:
                worst = max(worst, lost / bnd)
            mut_fail += (not mok)
        # constructed: X' = the words of X that hit F, Y' = one word
        F = {digs(X[0], b, n)[0]}
        Xs = [x for x in X if hits(digs(x, b, n), F)]; Ys = [Y[0]]
        ok, lost, bnd, mok = product_trial(p, R, n, X, Y, Cc, Dd, Xs, Ys, F)
        allok &= ok
        check(allok, f"product_loss {(p,R,n)}")
        print("  trials", trials, "all within bound", allok, "max loss/bound", str(worst), float(worst),
              "| mutant (#X'#Y' denominator) failures in trials", mut_fail,
              "| constructed X'=hitters,Y'=1: within bound", ok, "mutant holds", mok,
              "bound/p-scale", str(Fr(Dd*n*n + (Cc+Dd)*n*len(F), p)))
    print("== Part D: window arithmetic, exact ==")
    for p in (2, 3, 5):
        for R in (p**7, p**8 - 1, p**8):
            print("fixed (800,8,80)", p, "R=p^8" if R == p**8 else ("R=p^8-1" if R == p**8 - 1 else "R=p^7"),
                  windows(p, R, 800, 8, 80), "| t=79:", windows(p, R, 800, 8, 79))
        print("fixed (800,8,80) at R=p^8+1:", windows(p, p**8 + 1, 800, 8, 80))
    # exponent form with R = p^rho (rho rational): conditions hold iff rho <= ...
    for A in list(range(0, 31)) + [100, 1000]:
        k = A + 1; t = (A + 1) * k + A + 2; n = (A + 1) * t + A + 10
        # with R = p^A: enough 2 <= p^(n-A)... ; low A <= k ; top A(t+1) <= n - t ; cross A(k+1) <= t - k
        ok = (A <= k) and (A * (t + 1) <= n - t) and (A * (k + 1) <= t - k) and (n - A >= 1)
        hyp = (A <= k < n) and ((A + 1) * k + A <= t) and ((A + 1) * t + A <= n)
        r2 = n >= (A + 1)**3 + A
        if A in (0, 7, 8, 9, 30, 100, 1000) or not (ok and hyp and r2):
            print("growing A", A, (k, t, n), "Windows at R=p^A (exponents)", ok, "windows_of hyps", hyp, "n>=(A+1)^3+A", r2)
        check(ok and hyp and r2, f"growing A={A}")
    if 9 in range(31):
        print("A=9 block constants:", (10, 10*10+9+2, 10*111+9+10))
    print("FAILURES:", FAIL)

if __name__ == "__main__":
    main()
