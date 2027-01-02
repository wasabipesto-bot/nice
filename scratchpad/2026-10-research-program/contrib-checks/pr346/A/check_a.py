"""Referee A, pull request 346: own checks of `pair` (written from the statement, not from check.py).

Sum S_n = sum_{j<n} e(h m x_s(j)^q) * conj e(h m x_r(j)^q), x_r(j) = (b(A+j)+r)/m, m = bB,
bound 10B/(pi |h| (s-r)). Phases in Decimal at 60 digits (sqrt and a Newton cube root), each reduced
mod 1 before cos/sin in double. Error per term below 1e-15; running double sums: |error| <= n^2 * 2.3e-16
(<= 5e-8 for n <= 14336). Every verdict below is taken with a margin of 1e-3 or more.
Standard library only. Usage: python3 check_a.py [part ...]   parts: grid extra threshold control mutants low
"""
import math
import sys
from decimal import Decimal as D, getcontext, ROUND_FLOOR
from fractions import Fraction as F

getcontext().prec = 60
PI = math.pi


def dec(x):
    x = F(x)
    return D(x.numerator) / D(x.denominator)


def cbrt(a):
    y = D(repr(float(a) ** (1.0 / 3.0)))
    for _ in range(4):
        y = (2 * y + a / (y * y)) / 3
    return y


def power(x, q):
    if q == '3/2':
        return x * x.sqrt()
    if q == '2/3':
        return cbrt(x * x)
    if q == '1':
        return x
    if q == '2':
        return x * x
    raise ValueError(q)


def dpower(x, q):
    """q * x^(q-1)"""
    if q == '3/2':
        return D(3) / 2 * x.sqrt()
    if q == '2/3':
        return D(2) / 3 / cbrt(x)
    if q == '1':
        return D(1)
    if q == '2':
        return 2 * x
    raise ValueError(q)


def frac(x):
    return x - x.to_integral_value(rounding=ROUND_FLOOR)


def bound_of(B, h, r, s, const=10):
    return const * float(B) / (PI * abs(float(h)) * float(s - r))


def partial_sums(b, B, h, r, s, A, nmax, q):
    """yield |S_n| for n = 0..nmax."""
    b_, B_, h_, r_, s_, A_ = map(dec, (b, B, h, r, s, A))
    m = b_ * B_
    re = im = 0.0
    yield 0.0
    for j in range(nmax):
        t = A_ + j
        ps = h_ * m * power((b_ * t + s_) / m, q)
        pr = h_ * m * power((b_ * t + r_) / m, q)
        f = float(frac(ps - pr))
        re += math.cos(2 * PI * f)
        im += math.sin(2 * PI * f)
        yield math.hypot(re, im)


def run(b, B, h, r, s, A, nmax, q, const=10):
    bd = bound_of(B, h, r, s, const)
    worst = (0.0, 0, 0.0)
    first_fail = None
    vals = []
    for n, v in enumerate(partial_sums(b, B, h, r, s, A, nmax, q)):
        vals.append(v)
        if v / bd > worst[0]:
            worst = (v / bd, n, v)
        if first_fail is None and v > bd + 1e-3:
            first_fail = (n, v)
    return bd, worst, first_fail, vals


def span_ok(b, B, h, r, s, A, n, short=32, lo=8):
    b, B, h, r, s, A = map(F, (b, B, h, r, s, A))
    return (b > 0 and B > 0 and h != 0 and 0 <= r < s <= b and short * abs(h) * (s - r) <= B
            and B / lo <= A and A + n <= B)


# ---------------------------------------------------------------- part: grid (the notes' counts)
def part_grid():
    sums = samples = bad = 0
    largest_cp = largest_all = 0.0
    dmin = dmax = None
    for b in (64, 128):
        for B in (b, b * b):
            A, m = B // 8, b * B
            for h in (-2, -1, 1, 2):
                gap = min(b, B // (32 * abs(h)))
                pairs = sorted({(0, 1), (b - 1, b), (0, gap), (b - gap, b)})
                for r, s in pairs:
                    z = F(abs(h) * (s - r), B)
                    assert 0 < z <= F(1, 32) and span_ok(b, B, h, r, s, A, B - A)
                    for q in ('3/2', '2/3'):
                        bd, worst, fail, vals = run(b, B, h, r, s, A, B - A, q)
                        assert fail is None, (b, B, h, r, s, q, fail)
                        for n in sorted({0, 1, (B - A) // 2, B - A}):
                            sums += 1
                            largest_cp = max(largest_cp, vals[n] / bd)
                        largest_all = max(largest_all, worst[0])
                        # derivative of the phase difference at t = A, A+1/2, ..., up to B-1
                        prev = None
                        zD = dec(z)
                        k = 0
                        while True:
                            t = F(A) + F(k, 2)
                            if t > B - 1:
                                break
                            x, y = dec((b * t + r) / F(m)), dec((b * t + s) / F(m))
                            d = abs(dec(h) * b * (dpower(y, q) - dpower(x, q)))
                            ratio = d / zD
                            dmin = ratio if dmin is None else min(dmin, ratio)
                            dmax = ratio if dmax is None else max(dmax, ratio)
                            if not (zD / 5 <= d <= 16 * zD) or (prev is not None and d > prev):
                                bad += 1
                            prev = d
                            samples += 1
                            k += 1
    print(f"grid: {sums} checkpoint sums (n in 0, 1, half, full), {samples} derivative samples, "
          f"{bad} samples outside [z/5, 16z] or not nonincreasing")
    print(f"grid: largest ratio |S_n|/bound at the checkpoints {largest_cp:.6f}; over ALL n {largest_all:.6f}")
    print(f"grid: derivative/z ranges over [{float(dmin):.6f}, {float(dmax):.6f}]")


# ---------------------------------------------------------------- part: extra configurations
EXTRA = [
    # b, B, h, r, s, A, n, label
    (128, 128, 1, 0, 4, 16, 112, "B=b=128 h=1 (0,4) A=B/8 full"),
    (128, 128, -1, 124, 128, 16, 112, "h=-1 top edge s=b"),
    (100, 100, F(1, 2), 0, 6, F(25, 2), F(175, 2), "h=1/2 B=100 A=B/8=12.5 non-integer"),
    (100, 100, F(-17, 10), F(1, 4), F(3, 2), F(1337, 100), 86, "h=-1.7 r=0.25 s=1.5 A=13.37"),
    (50, 1000, 3, 0, 10, 125, 875, "B=20b h=3 (0,10)"),
    (50, 1000, -3, 40, 50, F(12537, 100), 874, "B=20b h=-3 (40,50) A=125.37"),
    (512, 128, 1, 0, 4, 16, 112, "B=b/4 h=1 (0,4)"),
    (512, 128, 1, 508, 512, 16, 112, "B=b/4 h=1 top edge"),
    (30, 4500, 2, 0, 30, 1000, 3500, "B=150b h=2 s-r=b, A above B/8"),
    (30, 4500, F(7, 3), 0, 30, 563, 3937, "h=7/3 B/8=562.5, A=563"),
    (64, 4096, 1, 0, 64, 512, 3584, "B=b^2 h=1 (0,b)"),
    (64, 4096, 1, 0, 1, 512, 3584, "B=b^2 h=1 adjacent"),
    (64, 4096, 1, 63, 64, 512, 3584, "B=b^2 h=1 adjacent top"),
    (8, 512, 1, 0, 8, 64, 448, "B=b^3 small base"),
    (1000, 1000, 1, 0, 31, 125, 875, "B=b=1000 h=1 (0,31)"),
]


def part_extra():
    worst_all = 0.0
    for b, B, h, r, s, A, n, label in EXTRA:
        assert span_ok(b, B, h, r, s, A, n), label
        for q in ('3/2', '2/3'):
            bd, worst, fail, _ = run(b, B, h, r, s, A, int(n), q)
            worst_all = max(worst_all, worst[0])
            print(f"extra: {label:45s} q={q:3s} bound {bd:9.3f} max|S_n| {worst[2]:9.4f} at n={worst[1]:5d} "
                  f"ratio {worst[0]:.4f} {'FAIL' if fail else 'ok'}")
    print(f"extra: largest ratio {worst_all:.6f}")


# ---------------------------------------------------------------- part: threshold (nontrivial sizes)
def part_threshold():
    # smallest real B with a nontrivial n: n <= 7B/8 and n > 10/(pi z), z <= 1/32  =>  B > 2560/(7 pi)
    print(f"threshold: 2560/(7 pi) = {2560 / (7 * PI):.4f}")
    for b, B, h, r, s, A, n in ((128, 128, 1, 0, 4, 16, 112), (12, 144, 1, 0, 4, 18, 126), (117, 117, 1, 0, F(117, 32), F(117, 8), 102)):
        assert span_ok(b, B, h, r, s, A, n)
        for q in ('3/2', '2/3'):
            bd, worst, fail, vals = run(b, B, h, r, s, A, int(n), q)
            print(f"threshold: b={b} B={B} (r,s)=({r},{s}) n={n} q={q}: bound {bd:.4f} < n = {n}: {bd < n}; "
                  f"|S_n| = {vals[-1]:.4f}; max ratio {worst[0]:.4f}")


# ---------------------------------------------------------------- part: control (c), exact
def part_control():
    b = B = h = 100
    A, r, s = 16, 0, 81
    x, y = F(b * A + r, b * B), F(b * A + s, b * B)
    assert x == F(2, 5) ** 2 and y == F(41, 100) ** 2
    deriv = h * b * F(3, 2) * (F(41, 100) - F(2, 5))
    print(f"control: coordinates {x} = (2/5)^2 and {y} = (41/100)^2, derivative {deriv}")
    print(f"control: n = 1 sum has modulus 1; bound 10B/(pi h (s-r)) = 1000/(8100 pi) < 1000/24300 = "
          f"{F(1000, 24300)} < 1 (pi > 3): FAILS the statement without shortness; 32 h (s-r) = {32 * h * (s - r)} > B")
    print(f"control: Span conditions other than shortness: B/8 = {F(B, 8)} <= A = {A}; A + 1 = {A + 1} <= B; s = {s} <= b")
    # room in 32: the proof needs 16 z <= 1 - z/5, i.e. z <= 5/81
    print(f"control: the Lean constants (1/5, 16) need z <= {F(5, 81)} i.e. constant 81/5 = {float(F(81, 5))}")
    # exact extremes of g'' on [1/8, 1]: q=3/2: (3/4) x^(-1/2) in [3/4, (3/4) sqrt 8]; q=2/3: (2/9) x^(-4/3) in [2/9, 32/9]
    print(f"control: true g'' ranges: x^(3/2): [0.75, {0.75 * math.sqrt(8):.6f}]; x^(2/3): [{2 / 9:.6f}, {32 / 9:.6f}]")
    print(f"control: with delta = z/5 and the true upper 32/9: z <= 1/(32/9 + 1/5) = {F(1) / (F(32, 9) + F(1, 5))}, "
          f"constant {float(F(32, 9) + F(1, 5)):.6f}")


# ---------------------------------------------------------------- part: mutants
def part_mutants():
    # M1: 16 in place of 32 (z up to 1/16)
    for b, B, h, r, s, A, n in ((64, 64, 1, 0, 4, 8, 56), (64, 4096, 4, 0, 64, 512, 3584), (64, 4096, -4, 0, 64, 512, 3584)):
        assert span_ok(b, B, h, r, s, A, n, short=16) and not span_ok(b, B, h, r, s, A, n)
        for q in ('3/2', '2/3'):
            bd, worst, fail, _ = run(b, B, h, r, s, A, n, q)
            print(f"mutant 16 for 32: b={b} B={B} h={h} ({r},{s}) q={q}: max ratio {worst[0]:.4f} {'FAIL' if fail else 'holds'}")
    # M2: B/16 <= A
    for b, B, h, r, s, A, n in ((64, 4096, 1, 0, 64, 256, 3840), (128, 128, 1, 0, 4, 8, 120)):
        assert span_ok(b, B, h, r, s, A, n, lo=16) and not span_ok(b, B, h, r, s, A, n)
        for q in ('3/2', '2/3'):
            bd, worst, fail, _ = run(b, B, h, r, s, A, n, q)
            print(f"mutant B/16 <= A: b={b} B={B} h={h} ({r},{s}) A={A} q={q}: max ratio {worst[0]:.4f} {'FAIL' if fail else 'holds'}")
    # M3: q = 1 : every term is e(h(s-r)); |S_n| = n exactly
    b, B, h, r, s, A, n = 128, 128, 1, 0, 4, 16, 112
    bd, worst, fail, vals = run(b, B, h, r, s, A, n, '1')
    print(f"mutant q=1: b=B=128 h=1 (0,4) A=16 n=112: |S_n| = {vals[-1]:.6f} (exactly n = 112 since every term is "
          f"e(4) = 1); bound 1280/(4 pi) = {bd:.4f}; 112 > 1280/(4 pi) <=> pi > {float(F(1280, 448)):.4f}: FAILS; first n failing {fail[0] if fail else None}")
    # M4: q = 2 : phase difference linear in j with slope 2z: |S_n| <= 1/sin(2 pi z)
    worst4 = 0.0
    for b, B, h, r, s, A, n in ((128, 128, 1, 0, 4, 16, 112), (64, 4096, 1, 0, 64, 512, 3584), (64, 4096, -2, 0, 1, 512, 3584)):
        bd, worst, fail, _ = run(b, B, h, r, s, A, n, '2')
        worst4 = max(worst4, worst[0])
        print(f"mutant q=2: b={b} B={B} h={h} ({r},{s}): max ratio {worst[0]:.4f} {'FAIL' if fail else 'holds'}")
    # M5: bound 5B/(pi|h|(s-r)): ratio against the half bound = 2 x ratio against 10B
    worst5 = 0.0
    for b, B, h, r, s, A, n, label in EXTRA:
        for q in ('3/2', '2/3'):
            bd, worst, fail, _ = run(b, B, h, r, s, A, int(n), q, const=5)
            worst5 = max(worst5, worst[0])
            if fail:
                print(f"mutant 5B: FAILS at {label} q={q} n={fail[0]}")
    print(f"mutant 5B bound: largest ratio against 5B/(pi|h|(s-r)) over the extra list {worst5:.4f}")
    # M6: s <= 2b
    for b, B, h, r, s, A, n in ((64, 4096, 1, 0, 128, 512, 3584), (64, 4096, 1, 64, 128, 512, 3584), (256, 256, 1, 504, 512, 32, 224)):
        assert span_ok(b, B, h, r, s, A, n) is False
        assert 0 <= r < s <= 2 * b and 32 * abs(h) * (s - r) <= B
        for q in ('3/2', '2/3'):
            bd, worst, fail, _ = run(b, B, h, r, s, A, n, q)
            print(f"mutant s <= 2b: b={b} B={B} ({r},{s}) q={q}: max ratio {worst[0]:.4f} {'FAIL' if fail else 'holds'}")


# ---------------------------------------------------------------- part: low shortness constants
def part_low():
    # shortness constant c in place of 32, z = 1/c exactly at the edge; q = 2/3 (largest g'' at 1/8)
    for c in (3, 4, 6):
        b = B = 3000
        h, r = 1, 0
        s = F(B, c)
        A, n = F(B, 8), F(7 * B, 8)
        for q in ('2/3', '3/2'):
            bd, worst, fail, _ = run(b, B, h, r, s, A, int(n), q)
            print(f"low: constant {c} (z = 1/{c}), b=B=3000, (0,{s}), q={q}: bound {bd:.3f} max|S_n| {worst[2]:.3f} "
                  f"ratio {worst[0]:.4f} {'FAIL at n=' + str(fail[0]) if fail else 'holds'}")


if __name__ == "__main__":
    parts = sys.argv[1:] or ["control", "threshold", "extra", "mutants", "low", "grid"]
    for p in parts:
        globals()["part_" + p]()
        sys.stdout.flush()
