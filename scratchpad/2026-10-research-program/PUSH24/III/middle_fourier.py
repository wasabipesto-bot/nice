"""PUSH24/III: (1) Fourier l1 mass per digit of the indicator of a letter set T (density ~ L/b), interval vs
random sets, against what a cubic Weyl saving can pay for; (2) a sampled check that the middle letters of n^3
behave like independent uniform letters for a fixed set T, down to the joint event "all L middle letters in T".

(1) For f = 1_T on Z/b: fhat(t) = (1/b) sum_{a in T} e(-a t/b).  mass = sum_t |fhat(t)| (lattice version) and the
    envelope version sum_a sup_{x in [a/b,(a+1)/b)} |fhat(x)| (sampled on a 16-point grid per cell, a lower
    estimate of the sup; the digit-product expansion of C10 Lemma 2.1 needs the envelope).  The L1-Fourier route
    needs  (envelope mass / (|T|/b)) < b^(1/4)  per middle digit (Weyl saving M^(-1/4), M ~ b^L).
(2) n uniform in A_b (seed), T = [0, |T|): histogram of #{middle letters in T} against Binomial(L, |T|/b).
Run: nice -n 19 timeout 300 python3 -I middle_fourier.py mass b1 b2 ...   |   ... sample b tsize N seed
"""
import sys, cmath, math, random


def fh(T, b, x):
    return abs(sum(cmath.exp(-2j * math.pi * a * x) for a in T)) / b


def mass(b, T, env=False):
    if not env:
        return sum(fh(T, b, t / b) for t in range(b))
    tot = 0.0
    for a in range(b):
        tot += max(fh(T, b, (a + j / 16) / b) for j in range(16))
    return tot


def do_mass(bs):
    rng = random.Random(7)
    print(" b     L   |T|/b   interval: lattice  envelope  ratio/(|T|/b)   random T: lattice  envelope ratio/(|T|/b)   b^(1/4)  sqrt(b)")
    for b in bs:
        L = (b + 3) // 5
        Ti = list(range(L))
        Tr = rng.sample(range(b), L)
        env = b <= 256
        mi = mass(b, Ti); mr = mass(b, Tr)
        ei = mass(b, Ti, True) if env else float('nan')
        er = mass(b, Tr, True) if env else float('nan')
        d = L / b
        print("%5d %4d  %.3f   %8.3f %8.3f %8.1f          %8.3f %8.3f %8.1f     %6.2f %7.2f" % (
            b, L, d, mi, ei, (ei if env else mi) / d, mr, er, (er if env else mr) / d, b ** 0.25, b ** 0.5))


def ndig(x, b):
    c = 0
    while x:
        x //= b; c += 1
    return c


def do_sample(b, tsize, N, seed):
    rng = random.Random(seed)
    L = (b + 3) // 5
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    def first(pred, a, c):
        while a < c:
            m = (a + c) // 2
            if pred(m): c = m
            else: a = m + 1
        return a
    lo, hi = b ** (L - 1), b ** L
    n0 = first(lambda n: f(n) >= b, lo, hi + 1); n1 = first(lambda n: f(n) > b, lo, hi + 1)
    target = b * (b - 1) // 2
    hist = [0] * (L + 1)
    k = 0
    BL = b ** L
    while k < N:
        n = rng.randrange(n0, n1)
        if (n * n + n ** 3 - target) % (b - 1):
            continue
        k += 1
        w = (n ** 3 // BL) % BL
        c = 0
        for _ in range(L):
            w, r = divmod(w, b)
            c += r < tsize
        hist[c] += 1
    p = tsize / b
    print("b=%d L=%d T=[0,%d) N=%d seed=%d" % (b, L, tsize, N, seed))
    for c in range(L + 1):
        e = N * math.comb(L, c) * p ** c * (1 - p) ** (L - c)
        if hist[c] or e > 0.5:
            print("  #in T = %2d: observed %8d  binomial %10.2f" % (c, hist[c], e))


if sys.argv[1] == 'mass':
    do_mass([int(x) for x in sys.argv[2:]])
else:
    do_sample(*[int(x) for x in sys.argv[2:6]])
