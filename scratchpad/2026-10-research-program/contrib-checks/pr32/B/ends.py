# Referee B, PR 32: exact ends J(x), K(x) from the definitions of [C12] (XII-2 §0), by b-adic recurrence (low end)
# and long division (high end). My own code; nothing taken from the contribution.
# Usage: python3 -I ends.py validate | python3 -I ends.py run P budget_seconds seed
import sys, time, random

def J_end(x, b, cap):
    """largest v <= L-1 with the low v digits of x^2/m^2 and -x^3/m^3 (b-adic) 2v distinct; stops at cap."""
    m = b - 1; L = -(-b // 5)
    m2, m3 = m*m, m*m*m
    A2, A3 = x*x, -x*x*x          # m^2 = 1 mod b, m^3 = -1 mod b
    seen = set(); v = 0
    lim = min(L - 1, cap)
    while v < lim:
        d2 = A2 % b; A2 = (A2 - d2*m2) // b
        d3 = (-A3) % b; A3 = (A3 - d3*m3) // b
        if d2 == d3 or d2 in seen or d3 in seen: break
        seen.add(d2); seen.add(d3); v += 1
    return v

def K_end(x, b, cap):
    """largest u <= L-1 with forced digits z2+1..u-3 of (x/m)^2 and z3+1..u-4 of (x/m)^3 distinct; K >= 7."""
    m = b - 1; L = -(-b // 5)
    m2, m3 = m*m, m*m*m
    def digits(r, M):             # digits 1, 2, ... after the point of r/M
        while True:
            r *= b; d = r // M; r -= d*M; yield d
    g2, g3 = digits(x*x, m2), digits(x*x*x, m3)
    z2 = 0
    d2 = next(g2)
    while d2 == 0: z2 += 1; d2 = next(g2)
    z3 = 0
    d3 = next(g3)
    while d3 == 0: z3 += 1; d3 = next(g3)
    assert z3 <= 2
    pend2, pend3 = [d2], [d3]     # digit z2+1 and z3+1, not yet inserted
    hs, hc = z2, z3               # highest index inserted
    seen = set(); ok_u = 6; u = 6
    lim = min(L - 1, cap)
    while u < lim:
        u += 1
        new = []
        while hs < u - 3:
            hs += 1; new.append(pend2.pop() if pend2 else next(g2))
        while hc < u - 4:
            hc += 1; new.append(pend3.pop() if pend3 else next(g3))
        bad = False
        for d in new:
            if d in seen: bad = True; break
            seen.add(d)
        if bad: break
        ok_u = u
    return max(7, ok_u)

def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def validate():
    for b, x, which, val in ((120114, 86233, 'J', 5627), (240080, 14315, 'J', 10318), (9175608, 2769445, 'K', 560667)):
        t = time.time()
        got = J_end(x, b, 10**9) if which == 'J' else K_end(x, b, 10**9)
        print("validate", b, x, which, "expected", val, "got", got, "OK" if got == val else "MISMATCH", f"{time.time()-t:.1f}s", flush=True)
    # tiny bases: brute-force definition by full digit strings
    print("validate done", flush=True)

def classes(P):
    """digits x of m = 7P in classes q x^3 = tau (mod m), q <= 13, |tau| <= 400 (7 not | x), or the 7 | x classes
    q Y = t (mod P), Y = x^3/49, |t| <= 5."""
    m = 7*P
    targ = {}   # cube residue mod P -> list of (kind, q, tau)
    for q in range(1, 14):
        qi = pow(q, -1, P)
        for tau in range(-400, 401):
            if tau == 0: continue
            targ.setdefault(tau*qi % P, []).append(('u', q, tau))
        for t in range(-5, 6):
            if t == 0: continue
            # x = 7x', Y = 7 x'^3, q*7*x'^3 = t mod P
            targ.setdefault(t*pow(7*q, -1, P) % P, []).append(('s', q, t))
    hits = []
    for xp in range(1, P):
        c = xp*xp*xp % P
        if c in targ:
            for kind, q, tau in targ[c]:
                if kind == 's':
                    x = 7*xp
                    Y = x**3 // 49
                    if (q*Y - tau) % P == 0:
                        hits.append((x, 's', q, tau))
                else:
                    # combine with residues mod 7, 7 not | x, and need q x^3 = tau mod 7
                    for r7 in range(1, 7):
                        if (q*r7**3 - tau) % 7 == 0:
                            # CRT: x = xp mod P, x = r7 mod 7
                            x = (xp + P*((r7 - xp) * pow(P, -1, 7) % 7)) % m
                            if 0 < x < m and (q*x**3 - tau) % m == 0:
                                hits.append((x, 'u', q, tau))
    return hits

def reduce_class(x, m, P, kind, q, tau):
    """reduce to gcd(q, zeta) = 1 as PROOF §2 does; return (q', tau') and parity type."""
    from math import gcd
    if kind == 'u':
        X = x**3; zeta = (q*X - tau) // m
        g = gcd(q, zeta); return q//g, tau//g
    Y = x**3 // 49; a = (q*Y - tau) // P
    g = gcd(q, a); return q//g, tau//g

def run(P, budget, seed):
    assert is_prime(P)
    m = 7*P; b = m + 1; E = -(-m // 10)
    t0 = time.time()
    hits = classes(P)
    print(f"P={P} P mod 3={P%3} m={m} E={E} class digits found={len(hits)} ({time.time()-t0:.0f}s)", flush=True)
    seen = {}
    for x, kind, q, tau in hits:
        q2, t2 = reduce_class(x, m, P, kind, q, tau)
        key = x
        if key not in seen or q2 < seen[key][1]:
            seen[key] = (kind, q2, t2)
    # priority: 7|x with even q and |t|=1 (section 4); then 7|x others; then units with even q<=4, |tau|<=63;
    # then units even q >= 6; then odd q; then random digits
    def pri(item):
        x, (kind, q, t) = item
        if kind == 's' and q % 2 == 0 and abs(t) == 1: return 0
        if kind == 's' and q % 2 == 0: return 1
        if kind == 'u' and q % 2 == 0 and q <= 4 and abs(t) <= 63: return 2
        if kind == 'u' and q % 2 == 0: return 3
        return 4
    items = sorted(seen.items(), key=lambda it: (pri(it), it[1][1], abs(it[1][2])))
    counts = {}
    for it in items: counts[pri(it)] = counts.get(pri(it), 0) + 1
    print("digits by priority group:", counts, flush=True)
    rng = random.Random(seed)
    # within groups 2..4 keep a random sample so the budget reaches every group
    chosen = [it for it in items if pri(it) <= 1]
    for g, k in ((2, 60), (3, 30), (4, 30)):
        grp = [it for it in items if pri(it) == g]
        rng.shuffle(grp); chosen += sorted(grp[:k], key=lambda it: (it[1][1], abs(it[1][2])))
    best = (0, None)
    for x, (kind, q, t) in chosen:
        if time.time() - t0 > budget: print("budget reached", flush=True); break
        J = J_end(x, b, E); K = K_end(x, b, E)
        flag = " >= E  COUNTEREXAMPLE" if max(J, K) >= E else ""
        print(f"x={x} 7|x={x%7==0} q={q} tau/t={t} J={J} K={K} max/m={max(J,K)/m:.5f}{flag}", flush=True)
        if max(J, K) > best[0]: best = (max(J, K), (x, kind, q, t))
    n_rand = 0
    while time.time() - t0 < budget and n_rand < 300:
        x = rng.randrange(1, m)
        J = J_end(x, b, E); K = K_end(x, b, E); n_rand += 1
        if max(J, K) >= E: print(f"random x={x} J={J} K={K} COUNTEREXAMPLE", flush=True)
        if max(J, K) > best[0]: best = (max(J, K), (x, 'random'))
    print(f"random digits: {n_rand}", flush=True)
    print(f"largest end {best[0]} = {best[0]/m:.5f} m at {best[1]}; bar m/10 = {m/10:.0f}", flush=True)
    print(f"elapsed {time.time()-t0:.0f}s", flush=True)

if __name__ == "__main__":
    if sys.argv[1] == "validate": validate()
    else: run(int(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4]))
