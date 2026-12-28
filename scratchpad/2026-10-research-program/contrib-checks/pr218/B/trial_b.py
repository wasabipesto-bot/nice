#!/usr/bin/env python3
"""Referee B, PR 218: own transcription of the pinned lists and own exact trial.

Written from the pinned Lean text (Basic.lean, Statements.lean section 4) and from the
notes' description of the trial (section 2), not from the contributed check.py.
Standard library only. Usage: python3 trial_b.py <mode>
"""
import sys, resource
from fractions import Fraction
from collections import defaultdict

# memory bound inside the script (2.5 GB); if the platform refuses, a manual guard is used
MEMCAP = 2_500_000_000
try:
    resource.setrlimit(resource.RLIMIT_AS, (MEMCAP, MEMCAP))
    CAP = "RLIMIT_AS set"
except Exception as exc:  # refused on some systems
    CAP = "RLIMIT_AS refused (" + type(exc).__name__ + "); manual guard on maxrss"

def guard():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    # ru_maxrss is bytes on macOS, kilobytes on Linux
    if sys.platform == "darwin":
        r_bytes = r
    else:
        r_bytes = r * 1024
    if r_bytes > MEMCAP:
        print("MEMORY GUARD: stop at", r_bytes)
        sys.exit(3)

# ---------- pinned definitions, own transcription ----------
def digits_le(b, n):           # Nat.digits: least significant first, [] for 0
    out = []
    while n > 0:
        out.append(n % b); n //= b
    return out

def length(b, n):
    return len(digits_le(b, n))

def common_top(b, u, v, k):    # commonTop b u v k
    if length(b, u) != length(b, v):
        return []
    du, dv = digits_le(b, u)[::-1], digits_le(b, v)[::-1]
    out = []
    for p, q in zip(du, dv):
        if p != q:
            break
        out.append(p)
    return out[:k]

def root_len(b):
    return (b + 3) // 5

def svals(b):
    s = root_len(b) // 2
    return s, b ** s

def D_list(b, x):              # the two capped common lists, square then cube
    s, B = svals(b)
    lo, hi = x * B, x * B + B - 1
    return common_top(b, lo ** 2, hi ** 2, s) + common_top(b, lo ** 3, hi ** 3, s)

def H_pairs(b, x):             # top s digits of (xB)^2 and of (xB)^3, as level pairs
    s, B = svals(b)
    sq = digits_le(b, (x * B) ** 2)[::-1][:s]
    cu = digits_le(b, (x * B) ** 3)[::-1][:s]
    return sq, cu

def in_band(b, x):             # every n in [xB, xB+B) has len(n^2)+len(n^3) = b (monotone: ends suffice)
    s, B = svals(b)
    lo, hi = x * B, x * B + B - 1
    return all(length(b, n ** 2) + length(b, n ** 3) == b for n in (lo, hi))

def grid(b, P, r, use_residue=True):
    s, B = svals(b)
    M = P ** (2 * s)
    xs = []
    if use_residue:
        # x = M*k with M*k = r mod (b-1): k = r*M^(-1) mod (b-1); then step M*(b-1)
        k0 = r * pow(M, -1, b - 1) % (b - 1)
        step = M * (b - 1)
        x = M * k0
        lo_needed = (B + 1) // 2
        if x < lo_needed:
            x += (lo_needed - x + step - 1) // step * step
        while 200 * x < 199 * B:
            assert x % M == 0 and x % (b - 1) == r and 2 * x >= B
            xs.append(x)
            x += step
        return xs
    x = ((B + 1) // 2 + M - 1) // M * M          # least multiple of M with 2x >= B
    while 200 * x < 199 * B:
        xs.append(x)
        x += M
    return xs

# ---------- the schedule and cleanliness ----------
def clean_through(sq, cu, k, Z, A, marker_levels, cube_marker=False):
    """levels 1..k: square slot of a marker level in A, every other slot in Z, all 2k letters distinct"""
    used = set()
    for j in range(1, k + 1):
        a_sq = A if j in marker_levels else Z
        a_cu = Z
        if cube_marker and j in marker_levels:      # mutant: marker in the cube slot
            a_sq, a_cu = Z, A
        for letter, alph in ((sq[j - 1], a_sq), (cu[j - 1], a_cu)):
            if letter not in alph or letter in used:
                return False
            used.add(letter)
    return True

def run(b, P, r, Z, A, marker_levels, h, R, mut=None):
    """Exact forward law of the trial; returns counts, total success mass, and the
    point-by-point comparison with the product identity (15)."""
    s, B = svals(b)
    use_res = mut != "no_residue"
    xs = grid(b, P, r, use_res)
    n = len(xs)
    data = {}
    for x in xs:
        sq, cu = H_pairs(b, x)
        if mut == "low_cube":
            cu = [ (x * B) ** 3 // b ** i % b for i in range(s) ]
        data[x] = (sq, cu)
    cm = mut == "cube_marker"
    def cl(x, k):
        sq, cu = data[x]
        return clean_through(sq, cu, k, Z, A, marker_levels, cm)
    def cell(x, i):              # first i level pairs
        sq, cu = data[x]
        k = i if mut != "cell_off" else max(i - 1, 0)
        return (tuple(sq[:k]), tuple(cu[:k]))
    # cells are intervals of grid indices (check, every level used)
    interval_fail = 0
    for i in range(h, R + 1, 2):
        pos = defaultdict(list)
        for idx, x in enumerate(xs):
            pos[cell(x, i)].append(idx)
        for key, lst in pos.items():
            if lst[-1] - lst[0] + 1 != len(lst):
                interval_fail += 1
    # forward law, exact
    mass = {x: Fraction(1, n) for x in xs if cl(x, h)}
    for i in range(h, R, 2):
        cells = defaultdict(list)
        for x in xs:
            cells[cell(x, i)].append(x)
        new = defaultdict(Fraction)
        for c, members in cells.items():
            m = sum((mass.get(x, Fraction(0)) for x in members), Fraction(0))
            if m == 0:
                continue
            pool = [y for y in members if cl(y, i + 2)]
            if not pool:
                continue        # FAIL: mass lost
            share = m / len(pool)
            for y in pool:
                new[y] += share
        mass = dict(new)
        guard()
    live_R = len(mass)
    # (15): product over the schedule, computed independently from the cells
    NUM, DEN = {}, {}
    for i in range(h, R, 2):
        nu, de = defaultdict(int), defaultdict(int)
        for y in xs:
            k = cell(y, i)
            nu[k] += 1
            if (cl(y, i + 1) if mut == "q_numerator" else cl(y, i + 2)):
                de[k] += 1
        NUM[i], DEN[i] = nu, de
    mism = 0
    for x, m in mass.items():
        prod = Fraction(1, n)
        for i in range(h, R, 2):
            k = cell(x, i)
            prod *= Fraction(NUM[i][k], DEN[i][k])
        if prod != m:
            mism += 1
    # final checks
    if mut == "stop_at_R":
        final_clean = list(mass)
    else:
        final_clean = [x for x in mass if cl(x, s)]
    passing = []
    Aset = set(A)
    for x in final_clean:
        Dl = D_list(b, x) if mut != "D_is_H" else (data[x][0] + data[x][1])
        if mut == "D_end_B":
            lo, hi = x * B, x * B + B
            Dl = common_top(b, lo ** 2, hi ** 2, s) + common_top(b, lo ** 3, hi ** 3, s)
        ok = (len(Dl) == len(set(Dl)) and Aset <= set(Dl) and set(Dl) <= (set(Z) | Aset)
              and in_band(b, x) and x % (P ** (2 * s)) == 0 and x % (b - 1) == r)
        if ok:
            passing.append(x)
    total = sum((mass[x] for x in passing), Fraction(0))
    return dict(grid=n, live_R=live_R, clean_s=len(final_clean), passing=len(passing),
                mass=total, mism15=mism, interval_fail=interval_fail,
                D_shorter=sum(1 for x in final_clean if len(D_list(b, x)) < 2 * s))

def fmt(res):
    return ("grid %d live_R %d clean_s %d pass %d mass %s | (15) mismatches %d | non-interval cells %d"
            % (res["grid"], res["live_R"], res["clean_s"], res["passing"], res["mass"],
               res["mism15"], res["interval_fail"]))

def control60(mut=None):
    b, P, r = 60, 3, 0
    Z = [d for d in range(b) if d % 4 != 3]
    out = []
    for A in ([], [59], [7]):
        res = run(b, P, r, Z, A, {2} if A else set(), 0, 4, mut)
        out.append(("markers %s " % A) + fmt(res))
    return out

if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "control"
    print("memory:", CAP)
    if mode == "control":
        for line in control60():
            print(line)
    elif mode == "mutants":
        for mut in ("low_cube", "cube_marker", "cell_off", "q_numerator", "stop_at_R",
                    "D_is_H", "D_end_B", "no_residue"):
            for line in control60(mut):
                print(mut, "|", line)
    elif mode == "residues60":
        b, P = 60, 3
        Z = [d for d in range(b) if d % 4 != 3]
        tot = defaultdict(int)
        for r in range(b - 1):
            for A in ([], [59], [7]):
                res = run(b, P, r, Z, A, {2} if A else set(), 0, 4)
                tot["runs"] += 1
                tot["mism15"] += res["mism15"]
                tot["interval_fail"] += res["interval_fail"]
                tot["grid_min"] = min(tot.get("grid_min", 10**9), res["grid"])
                tot["grid_max"] = max(tot["grid_max"], res["grid"])
                tot["pass"] += res["passing"]
        print("b=60 all 59 residues x 3 marker sets:", dict(tot))
    elif mode == "second":
        # second small bases: forward law against (15) point by point, exact fractions
        cases = [
            (90, 5, [d for d in range(90) if d % 4 != 1], [[], [3], [3, 7]], {2: [2], 4: [2, 4]}),
            (110, 5, [d for d in range(110) if d % 4 != 2], [[], [6], [6, 10]], None),
        ]
        for b, P, Z, Alist, _ in cases:
            for r in (0, 1, 17):
                for A in Alist:
                    levels = set(range(2, 2 * len(A) + 1, 2))
                    for (h, R) in ((0, 4), (2, 6)):
                        res = run(b, P, r, Z, A, levels, h, R)
                        print("b=%d P=%d r=%d A=%s h=%d R=%d | %s | D shorter than 2s on %d clean points"
                              % (b, P, r, A, h, R, fmt(res), res["D_shorter"]))
                        sys.stdout.flush()
