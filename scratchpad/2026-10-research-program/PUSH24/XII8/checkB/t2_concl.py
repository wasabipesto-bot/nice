"""Test 2: the conclusion of Theorem 3 on fresh bases, exact digits.
  python3 t2_concl.py G stride gen|fam|any M1 M2 ...
For each prime M: build K_G(m) by brute force from the definition, choose one pair (generic if one exists, else
a + c = m; for G = 8 the a + c = m pair must have tau = +-24), and for every split u + v = L with
min(u, v) >= ceil(theta m) (theta = 0.07; 0.0885 for G = 9 with a + c = m) taken with the given stride (stride 1 = all; the two
extreme splits and the one or two balanced splits are always included):
  - search a witness: a position p of the square window P (proof section 0) and a position k of the window Q of a
    designated segment of that orientation with equal digits, both digits computed by the exact oracle of libB
    (candidates proposed by an index built from the expansions of (a/m)^2 and c^2/m^2, then verified);
  - compute Theorem 2's Phi for each designated segment with M not dividing X; record min over segments.
Prints one line per base and a summary."""
import sys, os, math, bisect, time, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from libB import Word, classes_brute, segments, Phi, tau_of

G = int(sys.argv[1]); stride = int(sys.argv[2]); want = sys.argv[3]; Ms = [int(x) for x in sys.argv[4:]]
tot_fail = 0; tot_splits = 0; worstPhi = 0.0
for M in Ms:
    t0 = time.time()
    m = G * M; b = m + 1; L = -(-b // 5)
    K = classes_brute(G, m)
    gen = [(a, c) for a in K for c in K if a != c and a + c != m]
    fam = [(a, c) for a in K for c in K if a != c and a + c == m and not (G == 8 and abs(tau_of(G, m, a)) == 8)]
    rnd = random.Random(M)
    if gen and want in ('gen', 'any'): a, c = rnd.choice(gen); kind = 'generic'
    elif fam and want in ('fam', 'any'): a, c = rnd.choice(fam); kind = 'a+c=m'
    else:
        print('M=%d m=%d: class has %d digits, no pair in scope' % (M, m, len(K))); continue
    theta = 0.0885 if (G == 9 and kind == 'a+c=m') else 0.07
    wmin = math.ceil(theta * m)
    us = list(range(wmin, L - wmin + 1))
    keep = set(us[::stride]) | {us[0], us[-1], L // 2, (L + 1) // 2}
    us = sorted(u for u in keep if wmin <= u <= L - wmin)
    # index of square digits: top run from (a/m)^2 (digit j after the point -> position 2L - j),
    # low run from the carries of c^2 (j + 1) (digit j -> position j)
    Jmax = L - wmin + 3
    top = {}; r = a * a; m2 = m * m
    for j in range(1, Jmax + 1):
        r *= b; dgt, r = divmod(r, m2); top.setdefault(dgt, []).append(j)
    low = {}; carry = 0; c2 = c * c
    for j in range(0, Jmax + 1):
        s = c2 * (j + 1) + carry; carry, dgt = divmod(s, b); low.setdefault(dgt, []).append(j)
    fails = []; maxPhi = 0.0; misses = 0; tries_tot = 0
    for u in us:
        v = L - u; w, Wl = min(u, v), max(u, v)
        T1 = (w - 3) // 2; T2 = (Wl - 3) // 2
        Wd = Word(a, c, u, v, b)
        segs = segments(a, c, u, v)
        ph = min(Phi(G, M, a, c, u, v, X) for lo, X in segs if X % M)
        maxPhi = max(maxPhi, ph)
        if u >= v: idx = top; jlo, jhi = u - 2 * T2 - 1, u - 3; topos = lambda j: 2 * L - j
        else: idx = low; jlo, jhi = 3, 2 * T2 + 1; topos = lambda j: j
        found = None; tries = 0
        for t in range(0, 2 * T1 - 1):
            for lo, X in segs:
                k = lo + 4 + t
                y = Wd.digit(3, k); tries += 1
                lst = idx.get(y)
                if not lst: continue
                i = bisect.bisect_left(lst, jlo)
                while i < len(lst) and lst[i] <= jhi:
                    pos = topos(lst[i])
                    if Wd.digit(2, pos) == y: found = (pos, k); break
                    misses += 1; i += 1
                if found: break
            if found: break
        tries_tot += tries
        if not found: fails.append(u)
    tot_fail += len(fails); tot_splits += len(us); worstPhi = max(worstPhi, maxPhi)
    print('M=%d m=%d |K|=%d pair (%d,%d) %s tau=(%d,%d) splits=%d (u=%d..%d) no-witness=%d %s max min-Phi=%.5f '
          'cube digits tried/split=%.1f index misses=%d  %.1fs' %
          (M, m, len(K), a, c, kind, tau_of(G, m, a), tau_of(G, m, c), len(us), us[0], us[-1], len(fails),
           fails[:5], maxPhi, tries_tot / len(us), misses, time.time() - t0), flush=True)
print('SUMMARY G=%d bases=%d splits=%d without witness=%d largest Phi=%.5f' % (G, len(Ms), tot_splits, tot_fail,
                                                                                 worstPhi))
