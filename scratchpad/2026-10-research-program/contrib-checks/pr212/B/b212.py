# Referee B, PR 212: own transcription of the pinned definitions; standard library only.
# dig(b,x,i) = x // b^i % b ; rootLen b = (b+3)//5 ; s = rootLen//2 ; window = dig(n^3, rootLen+i), i<s.
# Usage: python3 b212.py MODE p Q [args]
import sys, random, resource, math
from fractions import Fraction

def memguard(limit_gb=2.0):
    try:
        resource.setrlimit(resource.RLIMIT_AS, (int(limit_gb * 2**30),) * 2)
    except Exception:
        pass
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    r = r if sys.platform == "darwin" else r * 1024
    if r > limit_gb * 2**30:
        print("ABORT rss", r); sys.exit(3)

def dig(b, x, i): return x // b**i % b
def root_len(b): return (b + 3) // 5

def setup(p, Q):
    b = p * Q; L = root_len(b); s = L // 2
    assert b % 10 == 0 and s == b // 10 and L == 2 * s and Q % p != 0
    return b, s

def low_words(b, s, y):
    out = []
    for k in (2, 3):
        v = y**k % b**s
        for i in range(s):
            v, d = divmod(v, b)
            out.append(d)
    return out  # E(y): s low digits of y^2 (low first), then of y^3

def window(b, s, y, start=None):
    L = 2 * s if start is None else start
    v = y**3 // b**L
    out = []
    for i in range(s):
        out.append(v % b); v //= b
    return out  # low first: out[j] = dig(y^3, L + j)

def interval(b, w):
    w = Fraction(w)
    return frozenset(d for d in range(b) if abs(Fraction(d, b) - Fraction(1, 2)) <= w / 2)

def ident(p, Q, a0=None):
    """identity checks and must-fail mutants (exhaustive over eta < p^s)."""
    b, s = setup(p, Q)
    bad = dict(digit=0, digit_m1=0, digit_p1=0, crt=0, crt_mut=0, topm=0, bottom=0, bottom_mut=0)
    tot = 0
    m = max(1, s // 3)
    groups = {}; groups_mut = {}
    for eta in range(p**s):
        y = Q**s * eta
        y3 = y**3
        W = window(b, s, y)
        for j in range(s):  # Lean `digit`: dig(y^3, 2s + (s-1-j)) = b^(j+1) eta^3 / p^(3s) mod b
            f = b**(j + 1) * eta**3 // p**(3 * s) % b
            if W[s - 1 - j] != f: bad["digit"] += 1
            if dig(b, y3, 2 * s - 1 + (s - 1 - j)) != f: bad["digit_m1"] += 1
            if dig(b, y3, 2 * s + 1 + (s - 1 - j)) != f: bad["digit_p1"] += 1
        E = low_words(b, s, y)
        for kk, k in enumerate((2, 3)):
            c = pow(Q, (k - 1) * s, p**s) * eta**k % p**s
            V = Q**s * c
            if V != y**k % b**s: bad["crt"] += 1
            Vm = Q**(s - 1) * (pow(Q, (k - 1) * s + 1, p**s) * eta**k % p**s)
            if Vm != y**k % b**s: bad["crt_mut"] += 1
            # top m letters: floor(b^m c / p^s) = digits s-m..s-1
            top = b**m * c // p**s
            word_top = sum(E[kk * s + s - m + i] * b**i for i in range(m))
            if top != word_top: bad["topm"] += 1
        x = eta % p**(s - m)
        key = tuple(E[0:s - m] + E[s:2 * s - m])
        if groups.setdefault(x, key) != key: bad["bottom"] += 1
        keym = tuple(E[0:s - m + 1] + E[s:2 * s - m + 1])
        if groups_mut.setdefault(x, keym) != keym: bad["bottom_mut"] += 1
        tot += 1
    print(f"IDENT p={p} Q={Q} b={b} s={s} m={m} etas={tot} mismatches:", bad)

def counts(p, Q, ws, mutate_seed=None, sample=None, seed=1):
    b, s = setup(p, Q)
    rng = random.Random(seed)
    Is = [(w, interval(b, w)) for w in ws]
    It_moved = {w: frozenset((d + b // 4) % b for d in I) for w, I in Is}  # mutant M3: centre 3b/4
    N = 0
    # per w: NL, NW[j], NLW[j], joint[Jp] (L and all W_j for j < s-Jp), indep pieces
    st = {w: dict(NL=0, NW=[0] * s, NLW=[0] * s, NWall=[0] * (s + 1), joint=[0] * (s + 1),
                  m2=[0] * (s + 1), m3viol=0, hist_all=[[0] * b for _ in range(s)],
                  hist_L=[[0] * b for _ in range(s)]) for w, _ in Is}
    nz_counts = [0] * (s + 1)  # check.py-style: distinct nonzero E, missing first k window entries
    it = range(p**s) if sample is None else (rng.randrange(p**s) for _ in range(sample))
    for eta in it:
        N += 1
        if N % 200000 == 0: memguard()
        y = Q**s * eta
        E = low_words(b, s, y); W = window(b, s, y)
        sE = set(E)
        dn = len(sE) == 2 * s and 0 not in sE
        if dn:
            for k in range(s + 1):
                nz_counts[k] += sE.isdisjoint(W[:k])
        Wr = None
        if mutate_seed is not None:
            Wr = window(b, s, Q**s * rng.randrange(p**s))
        for w, I in Is:
            t = st[w]
            Lok = dn and sE.isdisjoint(I)
            inI = [d in I for d in W]
            # prefix-all from the deep end: pre[k] = all of W[0..k-1] in I
            pre = [True] * (s + 1)
            for k in range(1, s + 1): pre[k] = pre[k - 1] and inI[k - 1]
            for j in range(s):
                if inI[j]: t["NW"][j] += 1
                t["hist_all"][j][W[j]] += 1
                if Lok:
                    t["hist_L"][j][W[j]] += 1
                    if inI[j]: t["NLW"][j] += 1
            for Jp in range(s + 1):
                if pre[s - Jp]:
                    t["NWall"][Jp] += 1
                    if Lok:
                        t["joint"][Jp] += 1
                        assert sE.isdisjoint(W[:s - Jp])  # "in particular": E misses first s-Jp entries
            if Lok:
                t["NL"] += 1
                # M3: window tested against the moved interval: implication must fail somewhere
                Im = It_moved[w]
                ok = True
                for k in range(1, s + 1):
                    ok = ok and (W[k - 1] in Im)
                    if not ok: break
                    if not sE.isdisjoint(W[:k]): t["m3viol"] += 1
                if Wr is not None:
                    prer = True
                    for Jp in range(s, -1, -1):
                        k = s - Jp
                        if k > 0: prer = prer and (Wr[k - 1] in I)
                        if prer: t["m2"][Jp] += 1
    print(f"COUNTS p={p} Q={Q} b={b} s={s} N={N} {'sample' if sample else 'exhaustive'}")
    print("  checkpy-style (distinct nonzero E, missing first k window entries, k=0..s):", nz_counts)
    for w, I in Is:
        t = st[w]
        nI = len(I)
        model_L = 1.0
        for k in range(2 * s): model_L *= (b - 1 - nI - k) / b
        NL = t["NL"]
        print(f"  w={w} |I|={nI} I={sorted(I)[:1]}..{sorted(I)[-1:]}  NL={NL} P(L)={NL/N:.4g} model={model_L:.4g}")
        line = []
        for j in range(s):
            pw = t["NW"][j] / N
            r = (t["NLW"][j] * N / (NL * t["NW"][j])) if NL and t["NW"][j] else float('nan')
            line.append(f"j{j}:P(W)={pw:.3f},r={r:.3f}")
        print("   per position (j = window index low-first, position 2s+j; r = P(W_j|L)/P(W_j)):")
        print("    ", "; ".join(line))
        tv = []
        for j in range(s):
            ha, hl = t["hist_all"][j], t["hist_L"][j]
            if NL:
                tv.append(0.5 * sum(abs(hl[d] / NL - ha[d] / N) for d in range(b)))
        print("   TV(law of W_j | L, law of W_j) by j:", " ".join(f"{x:.3f}" for x in tv),
              f" (noise scale ~ sqrt(b/NL) = {math.sqrt(b/NL) if NL else float('nan'):.3f})")
        print("   joint, Jp = untested top positions: Jp, N(L & W_tested), N_L*prod P(W_j), N_L*P(all W), M2(random eta) , ratio=joint/(N_L*P(all W))")
        for Jp in range(s, -1, -1):
            k = s - Jp
            prod = NL
            for j in range(k): prod *= t["NW"][j] / N
            pall = NL * t["NWall"][Jp] / N
            ratio = t["joint"][Jp] / pall if pall else float('nan')
            m2 = t["m2"][Jp] if mutate_seed is not None else '-'
            print(f"    Jp={Jp:2d} joint={t['joint'][Jp]} prod={prod:.2f} allW={pall:.2f} M2={m2} ratio={ratio:.3f}")
        print(f"   M3 (interval moved to 3b/4 for the window only; every prefix k with W[:k] in moved I): (eta,k) violations of E∩W[:k]=∅: {t['m3viol']}")
    memguard()

def forced(p, Q, w, seed=3):
    """(d): within short eta-intervals (length p^(s-r)), which window positions are constant
    over all eta with the low property L (>= 2 of them)?  Control: same L-etas, windows of random etas."""
    b, s = setup(p, Q)
    rng = random.Random(seed)
    I = interval(b, w)
    rows = {}
    Ls = []
    for eta in range(p**s):
        y = Q**s * eta
        E = low_words(b, s, y); sE = set(E)
        if len(sE) == 2 * s and 0 not in sE and sE.isdisjoint(I):
            Ls.append((eta, tuple(window(b, s, y))))
    print(f"FORCED p={p} Q={Q} b={b} s={s} w={w} |I|={len(I)} N_L={len(Ls)}")
    ctrl = [(e, tuple(window(b, s, Q**s * rng.randrange(p**s)))) for e, _ in Ls]
    for r in range(1, s):
        for name, data in (("real", Ls), ("ctrl", ctrl)):
            groups = {}
            for eta, W in data:
                groups.setdefault(eta // p**(s - r), []).append(W)
            g2 = [g for g in groups.values() if len(g) >= 2]
            const = [0] * s; outI = [0] * s
            for g in g2:
                for j in range(s):
                    if all(W[j] == g[0][j] for W in g):
                        const[j] += 1
                        if g[0][j] not in I: outI[j] += 1
            print(f"  r={r} {name}: intervals with >=2 L-etas: {len(g2)}; per position j (low-first) "
                  f"#intervals where W_j is constant on all their L-etas: {const}; of which value outside I: {outI}")
    memguard()

def fourier(p, Q, w):
    """single window modes U = k*b^j (j = 0 leading, as in the notes), unweighted:
    |E[1_L e(U T)]| / E[1_L] against |E[e(U T)]|, T = eta^3/p^(3s); control: L-etas with random eta for T."""
    b, s = setup(p, Q)
    rng = random.Random(5)
    I = interval(b, w)
    acc = {}; accL = {}; accC = {}; NL = 0; N = 0
    for eta in range(p**s):
        N += 1
        y = Q**s * eta
        E = low_words(b, s, y); sE = set(E)
        Lok = len(sE) == 2 * s and 0 not in sE and sE.isdisjoint(I)
        if Lok: NL += 1
        e2 = rng.randrange(p**s)
        for j in range(s):
            mod = p**(3 * s - j)
            for k in (1, 2, 3):
                ang = 2 * math.pi * ((k * Q**j * eta**3) % mod) / mod
                z = complex(math.cos(ang), math.sin(ang))
                acc[(j, k)] = acc.get((j, k), 0) + z
                if Lok:
                    accL[(j, k)] = accL.get((j, k), 0) + z
                    ang2 = 2 * math.pi * ((k * Q**j * e2**3) % mod) / mod
                    accC[(j, k)] = accC.get((j, k), 0) + complex(math.cos(ang2), math.sin(ang2))
    print(f"FOURIER p={p} Q={Q} b={b} s={s} w={w} N={N} N_L={NL} noise~1/sqrt(N_L)={1/math.sqrt(NL):.4f}")
    for j in range(s):
        print("  j=%d (window position %d): " % (j, 3 * s - 1 - j) + "  ".join(
            "k=%d all=%.4f |L=%.4f ctrl=%.4f" % (k, abs(acc[(j, k)]) / N, abs(accL.get((j, k), 0)) / NL,
                                                abs(accC.get((j, k), 0)) / NL) for k in (1, 2, 3)))
    memguard()

if __name__ == "__main__":
    mode = sys.argv[1]; p = int(sys.argv[2]); Q = int(sys.argv[3])
    if mode == "ident":
        ident(p, Q)
    elif mode == "fourier":
        fourier(p, Q, Fraction(sys.argv[4]))
    elif mode == "forced":
        forced(p, Q, Fraction(sys.argv[4]))
    elif mode == "counts":
        ws = [Fraction(x) for x in sys.argv[4].split(",")]
        sample = int(sys.argv[5]) if len(sys.argv) > 5 and sys.argv[5] != "0" else None
        counts(p, Q, ws, mutate_seed=7, sample=sample)
    print("END", mode, p, Q)
