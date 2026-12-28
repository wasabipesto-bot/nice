# Referee B, PR 216, test 4: the window on the translated progression (NOTES (2)) and the exposure of h (§4, (6)).
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *

rnd = random.Random(216)


def low_s(b, v, s):
    return [v // b ** i % b for i in range(s)]


def formula(b, p, Q, s, h, eta):
    B = b ** s
    y = Q ** s * eta
    return low_s(b, y ** 3 // B ** 2 + 3 * Q ** s * eta ** 2 * h, s)


def check_formula(b, p, Q, ntest):
    s = b // 10
    B = b ** s
    bad = badoff = badnc = 0
    for _ in range(ntest):
        h, eta = rnd.randrange(p ** s), rnd.randrange(p ** s)
        tmax = max(1, (B - p ** s * h) // p ** (2 * s))
        t = rnd.randrange(tmax)
        x = p ** s * h + p ** (2 * s) * t
        y = Q ** s * eta
        W = joinWindow(b, x, y)
        if W != formula(b, p, Q, s, h, eta):
            bad += 1
        # mutant 1: off the progression (x + 1)
        if joinWindow(b, x + 1, y) != formula(b, p, Q, s, h, eta):
            badoff += 1
        # mutant 2: no carry from the low part (drop floor(y^3/B^2), add its digits separately, digitwise mod b)
        a = low_s(b, y ** 3 // B ** 2, s); c = low_s(b, 3 * Q ** s * eta ** 2 * h, s)
        if W != [(u + v) % b for u, v in zip(a, c)]:
            badnc += 1
    print(f"b={b} p={p} Q={Q} s={s}: {ntest} random (h,t,eta): formula mismatches {bad}; "
          f"mutant x+1 mismatches {badoff}; mutant no-carry mismatches {badnc}")


def exposure(b, p, Q, neta, Ilo, Ihi):
    """For each eta: number of h < p^s with all s window digits in I=[Ilo,Ihi), by depth-first exposure of h
    from the units digit, and directly where p^s is small. Every residue class mod Q meets I in m members."""
    s = b // 10
    B = b ** s
    I = set(range(Ilo, Ihi))
    per_bin = [len([a for a in I if a % Q == c]) for c in range(Q)]
    m = per_bin[0]
    assert all(v == m for v in per_bin), per_bin
    res = {}
    etas = list(range(p ** s)) if neta is None else [rnd.randrange(p ** s) for _ in range(neta)]
    for eta in etas:
        y = Q ** s * eta
        base = y ** 3 // B ** 2
        C = 3 * Q ** s * eta ** 2
        # DFS: after fixing the low i digits of h (value u), window digits 0..i-1 are final
        cnt = 0
        stack = [(0, 0)]
        while stack:
            i, u = stack.pop()
            if i == s:
                cnt += 1
                continue
            for z in range(p):
                v = u + p ** i * z
                if (base + C * v) // b ** i % b in I:
                    stack.append((i + 1, v))
        res[eta] = cnt
    good = [e for e in etas if (3 * e * e) % p]
    bad = [e for e in etas if (3 * e * e) % p == 0]
    print(f"b={b} p={p} Q={Q} s={s} I=[{Ilo},{Ihi}) m={m} per bin; m^s={m ** s}; etas tested {len(etas)}")
    print("   p does not divide 3 eta^2: counts", sorted(set(res[e] for e in good)))
    print("   mutant p | eta (multiplier not a unit): counts", sorted(set(res[e] for e in bad))[:10])
    return res


def direct_check(b, p, Q, Ilo, Ihi, res):
    s = b // 10
    I = set(range(Ilo, Ihi))
    mism = 0
    for eta, cnt in res.items():
        c2 = sum(1 for h in range(p ** s) if all(a in I for a in formula(b, p, Q, s, h, eta)))
        mism += (c2 != cnt)
    print(f"   direct count over all h agrees with DFS for {len(res) - mism}/{len(res)} eta")


if __name__ == "__main__":
    for b, p, Q, n in [(30, 3, 10, 3000), (40, 5, 8, 3000), (60, 3, 20, 2000), (60, 5, 12, 2000), (70, 7, 10, 1000),
                       (80, 5, 16, 500)]:
        check_formula(b, p, Q, n)
    r = exposure(40, 5, 8, None, 12, 28)          # 2 per bin mod 8
    direct_check(40, 5, 8, 12, 28, {e: r[e] for e in list(r)[:60]})
    exposure(60, 5, 12, 400, 18, 42)              # 2 per bin mod 12
    exposure(70, 7, 10, 150, 25, 45)              # 2 per bin mod 10
