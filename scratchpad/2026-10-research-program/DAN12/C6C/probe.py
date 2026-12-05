#!/usr/bin/env python3
"""C6C probe: distinct-digit coverage of explicit root families in bases b = 2^k.

Usage (run from this directory, python3 -I):
  probe.py run K FAM        FAM in A B C D R E F; writes out/k{K}_{FAM}.json
  probe.py checks           cov / root-filter checks, b=8 and b=32 witnesses
"""
import ctypes, json, math, os, random, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "out")
LIB = os.path.join(HERE, "libdigits.so")
if not os.path.exists(LIB) or os.path.getmtime(LIB) < os.path.getmtime(os.path.join(HERE, "digits.c")):
    subprocess.check_call(["gcc", "-O2", "-shared", "-fPIC", "-o", LIB, os.path.join(HERE, "digits.c")])
_lib = ctypes.CDLL(LIB)
_lib.analyze.argtypes = [ctypes.c_char_p, ctypes.c_long, ctypes.c_char_p, ctypes.c_long,
                         ctypes.c_int, ctypes.c_long, ctypes.POINTER(ctypes.c_int)]
_lib.analyze.restype = ctypes.c_int
PAIRS = [(i, j) for i in range(5) for j in range(i + 1, 5)]


class Base:
    def __init__(self, k):
        self.k = k
        self.b = 1 << k
        self.m = self.b - 1
        self.L = (self.b + 3) // 5
        self.B = 1 << (k * self.L)  # b^L
        self.nlo, self.nhi = self._root_interval()
        self._buf = (ctypes.c_int * 18)()

    def ell(self, x):
        return (x.bit_length() + self.k - 1) // self.k

    def f(self, n):
        s = n * n
        return self.ell(s) + self.ell(s * n)

    def _root_interval(self):
        b = self.b
        # f is nondecreasing in n; roots form an interval
        lo, hi = 1, 1 << (self.k * (self.L + 1))
        while lo < hi:  # min n with f(n) >= b
            mid = (lo + hi) // 2
            if self.f(mid) >= b: hi = mid
            else: lo = mid + 1
        nlo = lo
        lo, hi = nlo, 1 << (self.k * (self.L + 1))
        while lo < hi:  # min n with f(n) > b
            mid = (lo + hi) // 2
            if self.f(mid) > b: hi = mid
            else: lo = mid + 1
        nhi = lo - 1
        assert self.f(nlo) == b and self.f(nhi) == b and nhi >= nlo
        return nlo, nhi

    def is_root(self, n):
        return self.nlo <= n <= self.nhi

    def stats_sc(self, sq, cu):
        nsq, ncu = self.ell(sq), self.ell(cu)
        assert nsq + ncu == self.b
        bs = sq.to_bytes((sq.bit_length() + 7) // 8 + 8, "little")
        bc = cu.to_bytes((cu.bit_length() + 7) // 8 + 8, "little")
        r = _lib.analyze(bs, nsq, bc, ncu, self.k, self.L, self._buf)
        assert r == 0
        return list(self._buf), nsq, ncu

    def stats(self, n):
        sq = n * n
        return self.stats_sc(sq, sq * n)

    def prange(self, Q):
        """P with nlo <= floor(P*b^L/Q) <= nhi."""
        Plo = -(-self.nlo * Q // self.B)
        Phi = ((self.nhi + 1) * Q - 1) // self.B
        return Plo, Phi


def digits_plain(x, b):
    d = []
    while x:
        x, r = divmod(x, b)
        d.append(r)
    return d


def windows_plain(n, bs):
    """Pure big-integer reference: returns same 18-vector as the C helper."""
    b, L = bs.b, bs.L
    ds, dc = digits_plain(n * n, b), digits_plain(n ** 3, b)
    W = [set(ds[:L]), set(ds[L:]), set(dc[:L]), set(dc[L:2 * L]), set(dc[2 * L:])]
    S, C = W[0] | W[1], W[2] | W[3] | W[4]
    return [len(S | C), len(S), len(C)] + [len(w) for w in W] + [len(W[i] & W[j]) for i, j in PAIRS]


class Acc:
    def __init__(self, b, keep_all=False, ntop=30):
        self.n = 0; self.s = 0; self.ss = 0
        self.hist = [0] * (b + 1)
        self.top = []  # (cov, params, vec)
        self.ntop = ntop
        self.all = [] if keep_all else None

    def add(self, params, vec, nsq, ncu):
        c = vec[0]
        self.n += 1; self.s += c; self.ss += c * c; self.hist[c] += 1
        if self.all is not None:
            self.all.append([params, vec, nsq, ncu])
        if len(self.top) < self.ntop or c > self.top[-1][0]:
            self.top.append((c, params, vec))
            self.top.sort(key=lambda t: -t[0])
            del self.top[self.ntop:]

    def dump(self, extra):
        mean = self.s / self.n if self.n else 0
        var = self.ss / self.n - mean * mean if self.n else 0
        d = dict(size=self.n, mean=mean, sd=math.sqrt(max(var, 0)),
                 hist={i: h for i, h in enumerate(self.hist) if h},
                 top=[[c, p, v] for c, p, v in self.top])
        if self.all is not None:
            d["all"] = self.all
        d.update(extra)
        return d


def fam_A(bs, acc):
    m, B = bs.m, bs.B
    Plo, Phi = bs.prange(m)
    for P in range(max(1, Plo - 1), min(m - 1, Phi + 1) + 1):
        base = P * B // m
        for e in range(-2, 3):
            n = base + e
            if bs.is_root(n):
                v, a, c = bs.stats(n)
                acc.add([P, e], v, a, c)


def fam_B(bs, acc, digit_list=None):
    b, m, L, k = bs.b, bs.m, bs.L, bs.k
    if digit_list is None:
        As, Cs = range(1, b), range(0, b)
    else:
        As = Cs = digit_list
    one = 1 << (k * (L - 1))
    checks = 0
    for a in As:
        if (a + 1) * one <= bs.nlo or a * one > bs.nhi:
            continue
        for c in Cs:
            if c == a:
                continue
            # u = 1: a followed by L-1 copies of c
            n = a * one + c * ((one - 1) // m)
            sq = n * n; cu = sq * n
            delta = a - c
            for u in range(1, L):
                if u > 1:
                    s = k * (L - u)  # position of the digit that flips c -> a
                    # (n + d)^j with d = delta*b^(L-u); shift after multiplying by the small delta
                    cu = cu + ((3 * delta * sq) << s) + ((3 * delta * delta * n) << (2 * s)) + (delta ** 3 << (3 * s))
                    sq = sq + ((2 * delta * n) << s) + ((delta * delta) << (2 * s))
                    n = n + (delta << s)
                if (u * 7919 + a * 31 + c) % 4099 == 0:
                    ref = a * ((b ** u - 1) // m) * b ** (L - u) + c * ((b ** (L - u) - 1) // m)
                    assert ref == n and ref * ref == sq and ref ** 3 == cu, (a, c, u)
                    checks += 1
                if bs.is_root(n):
                    v, x, y = bs.stats_sc(sq, cu)
                    acc.add([a, c, u], v, x, y)
    return checks


def fam_E(bs, acc, T=None, part=(0, 1)):
    """Own family E: repdigit plus a small tail, n = P*(b^L-1)/m + t, |t| <= T (default b).
    Reason: n^2 = P^2 R^2 + 2tP R + t^2 keeps the square an arithmetic progression of digits while
    n^3 = P^3 R^3 + 3tP^2 R^2 + ... shifts the linear term of the cube's quadratic progression by 3tP^2;
    t is a knob on the cube windows that leaves the square intact. B's best members at k = 9, 11 are of this shape."""
    m, b = bs.m, bs.b
    T = b if T is None else T
    R = (bs.B - 1) // m
    Plo, Phi = bs.prange(m)
    checks = 0
    for P in range(max(1, Plo - 1), min(m - 1, Phi + 1) + 1):
        if P % part[1] != part[0]:
            continue
        n = P * R - T
        sq = n * n; cu = sq * n
        for t in range(-T, T + 1):
            if t > -T:
                cu += 3 * sq + 3 * n + 1
                sq += 2 * n + 1
                n += 1
            if t % 997 == 0:
                assert n == P * R + t and sq == n * n and cu == sq * n
                checks += 1
            if bs.is_root(n):
                v, x, y = bs.stats_sc(sq, cu)
                acc.add([P, t], v, x, y)
    return checks


def fam_Q(bs, acc, Q, seed, sample=200000, every_limit=300000, extraP=()):
    Plo, Phi = bs.prange(Q)
    Plo = max(Plo, 1); Phi = min(Phi, Q - 1)
    if Phi < Plo:
        return dict(mode="empty")
    if Q < every_limit or Phi - Plo + 1 <= sample:
        Ps = range(Plo, Phi + 1); mode = "all"
    else:
        rng = random.Random(seed)
        Ps = sorted(set(rng.randrange(Plo, Phi + 1) for _ in range(sample)))
        while len(Ps) < sample:
            Ps = sorted(set(Ps) | {rng.randrange(Plo, Phi + 1)})
        mode = "sample"
    Ps = sorted(set(Ps) | {P for P in extraP if Plo <= P <= Phi})
    for P in Ps:
        n = P * bs.B // Q
        if bs.is_root(n):
            v, a, c = bs.stats(n)
            acc.add([Q, P], v, a, c)
    return dict(mode=mode, Prange=[Plo, Phi])


def fam_R(bs, acc, seed, count=20000):
    rng = random.Random(seed)
    for i in range(count):
        n = rng.randint(bs.nlo, bs.nhi)
        v, a, c = bs.stats(n)
        acc.add([hex(n)] if v[0] >= 0 else [i], v, a, c)
    # keep only top few hex strings to keep file small
    acc.top = acc.top[:10]


def run(k, fam):
    os.makedirs(OUT, exist_ok=True)
    bs = Base(k)
    t0 = time.time()
    extra = dict(k=k, b=bs.b, L=bs.L, family=fam, nlo_bits=bs.nlo.bit_length(), nhi_bits=bs.nhi.bit_length())
    if fam == "A":
        acc = Acc(bs.b, keep_all=True)
        fam_A(bs, acc)
    elif fam == "B":
        acc = Acc(bs.b)
        if k <= 7:
            extra["checks"] = fam_B(bs, acc)
            extra["mode"] = "all pairs"
        else:
            A = json.load(open(os.path.join(OUT, f"k{k}_A.json")))
            best = {}
            for p, v, _, _ in A["all"]:
                best[p[0]] = max(best.get(p[0], -1), v[0])
            digs = sorted(best, key=lambda P: -best[P])[:60]
            extra["digits"] = digs
            extra["checks"] = fam_B(bs, acc, digs)
            extra["mode"] = "pairs from 60 best P of A"
    elif fam == "C":
        acc = Acc(bs.b)
        m = bs.m; Q = m * m
        if k <= 7:
            extra.update(fam_Q(bs, acc, Q, 0, sample=10 ** 9, every_limit=10 ** 12))
        else:
            near = [j * m + t for j in range(1, m + 1) for t in range(-3, 4)]
            extra.update(fam_Q(bs, acc, Q, 3000 + k, every_limit=0, extraP=near))
    elif fam.startswith("D"):
        i = int(fam[1:])
        b, m = bs.b, bs.m
        Q = [b + 1, b * b + 1, b * b + b + 1, b * b - b + 1, m * (b + 1)][i]
        acc = Acc(bs.b)
        extra["Q"] = Q
        extra.update(fam_Q(bs, acc, Q, 4000 + 10 * k + i))
    elif fam == "E":
        acc = Acc(bs.b)
        part = (int(sys.argv[4]), int(sys.argv[5])) if len(sys.argv) > 5 else (0, 1)
        extra["checks"] = fam_E(bs, acc, part=part)
        extra["part"] = part
        if part[1] > 1:
            fam = f"E.{part[0]}of{part[1]}"
    elif fam == "R":
        acc = Acc(bs.b)
        fam_R(bs, acc, 5000 + k)
    else:
        raise SystemExit("unknown family " + fam)
    extra["seconds"] = round(time.time() - t0, 1)
    with open(os.path.join(OUT, f"k{k}_{fam}.json"), "w") as fh:
        json.dump(acc.dump(extra), fh)
    print(fam, k, acc.n, extra["seconds"], "s", "best", acc.top[0][0] if acc.top else None, flush=True)


def checks():
    rng = random.Random(77)
    lines = []
    for k in [3, 5, 6, 7, 9, 10, 11, 13, 14]:
        bs = Base(k)
        b = bs.b
        bad = 0
        for i in range(200):
            # half roots, half arbitrary n of similar size (window code only meaningful for roots)
            n = rng.randint(bs.nlo, bs.nhi)
            v, _, _ = bs.stats(n)
            if v != windows_plain(n, bs):
                bad += 1
        badr = 0; nroots = 0
        for i in range(50):
            mode = i % 3
            if mode == 0:
                n = rng.randint(bs.nlo, bs.nhi)
            elif mode == 1:
                n = rng.choice([bs.nlo, bs.nhi, bs.nlo - 1, bs.nhi + 1]) + rng.randint(-2, 2)
            else:
                n = rng.randint(max(1, bs.nlo // b), bs.nhi * b)
            direct = len(digits_plain(n * n, b)) + len(digits_plain(n ** 3, b))
            mine = bs.ell(n * n) + bs.ell(n ** 3)
            if (direct == b) != bs.is_root(n) or direct != mine:
                badr += 1
            nroots += direct == b
        lines.append(f"k={k} b={b} L={bs.L} cov-vs-plain mismatches {bad}/200; root-filter mismatches {badr}/50 ({nroots} of the 50 were roots); root interval bits [{bs.nlo.bit_length()},{bs.nhi.bit_length()}]")
        print(lines[-1], flush=True)
    # witnesses
    bs = Base(3)
    best = max(range(bs.nlo, bs.nhi + 1), key=lambda n: windows_plain(n, bs)[0])
    ws = [n for n in range(bs.nlo, bs.nhi + 1) if windows_plain(n, bs)[0] >= 6]
    lines.append(f"b=8: roots n in [{bs.nlo},{bs.nhi}] ({bs.nhi - bs.nlo + 1}); with cov>=6: {len(ws)}; first {ws[:5]}; "
                 f"e.g. n={ws[0]} sq={digits_plain(ws[0]**2, 8)[::-1]} cu={digits_plain(ws[0]**3, 8)[::-1]}" if ws else "b=8: none")
    print(lines[-1], flush=True)
    bs = Base(5)
    rng = random.Random(32)
    found = None; tried = 0
    while found is None and tried < 2000000:
        n = rng.randint(bs.nlo, bs.nhi); tried += 1
        v, _, _ = bs.stats(n)
        if v[0] >= 24:
            assert windows_plain(n, bs)[0] == v[0]
            found = (n, v[0])
    if found:
        n = found[0]
        lines.append(f"b=32: witness after {tried} random roots: n={n} cov={found[1]} "
                     f"sq={digits_plain(n*n, 32)[::-1]} cu={digits_plain(n**3, 32)[::-1]} (re-verified by plain loop)")
    else:
        lines.append(f"b=32: no witness in {tried} random roots")
    print(lines[-1], flush=True)
    os.makedirs(OUT, exist_ok=True)
    open(os.path.join(OUT, "checks.txt"), "w").write("\n".join(lines) + "\n")


if __name__ == "__main__":
    if sys.argv[1] == "run":
        run(int(sys.argv[2]), sys.argv[3])
    elif sys.argv[1] == "checks":
        checks()
