"""C4Q: single-entry rates on the separated families at larger bases, and the predicted size of the largest
all-pass rectangle inside a family (a [J] extrapolation from measured rates; see W3/C4-Q.md section 5).

For each base b: the family (Mx, My) with the largest min(|Fx|, |Fy|) among those passing the necessary liveness
conditions of family.py; Lemma S re-checked on 200 random family pairs (n^3 = y^3 mod b^(L+s) and the pinned
joinWindow equal to that of (0, y)); then N random x in Fx and N random y in Fy:
  ax = share of x with D(x) without repeat ("alive"), and the mean |D(x)| of alive x;
  ay = share of y with E(y) without repeat and window(0, y) disjoint from E(y) ("good"), and the mean |S(y)|,
       S(y) = E(y) + window digits;
  the same shares in the random model (digits of D, E, window independent uniform) for comparison.
Prediction (J): with a zone Z of z digits, |X| = |Fx|/(b-1) * fi * ax * C(z, dx)/C(b, dx) and
|Y| = |Fy|/(b-1) * ay * C(b-z, sy)/C(b, sy), fi the share of Fx inside the length interval; report
max over z of min(log2 |X|, log2 |Y|).

Usage: python3 -I famrate.py N b1 b2 ...
"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from family import choices, params, factor
from check_q import root_len


def digs(b, v, k):
    out = []
    for _ in range(k):
        out.append(v % b)
        v //= b
    return out


def common_top(b, u, v, k):
    du, dv = [], []
    while u:
        du.append(u % b); u //= b
    while v:
        dv.append(v % b); v //= b
    if len(du) != len(dv):
        return []
    out = []
    for p, q in zip(reversed(du), reversed(dv)):
        if p != q or len(out) == k:
            break
        out.append(p)
    return out


def D(b, s, B, x):
    u, v = x * B, x * B + B - 1
    return common_top(b, u * u, v * v, s) + common_top(b, u ** 3, v ** 3, s)


def E(b, s, B, y):
    return digs(b, y * y % B, s) + digs(b, y ** 3 % B, s)


def win(b, L, s, B, n):
    return digs(b, n ** 3 // b ** L % B, s)


def lensum(b, n):
    def ln(v):
        k = 0
        while v:
            v //= b; k += 1
        return k
    return ln(n * n) + ln(n ** 3)


def first_ge(b, L, t):
    lo, hi = 0, b ** L
    while lo < hi:
        mid = (lo + hi) // 2
        if lensum(b, mid) >= t:
            hi = mid
        else:
            lo = mid + 1
    return lo


def lgC(n, k):
    if k < 0 or k > n:
        return float('-inf')
    return (math.lgamma(n + 1) - math.lgamma(k + 1) - math.lgamma(n - k + 1)) / math.log(2)


def main():
    N = int(sys.argv[1])
    for b in map(int, sys.argv[2:]):
        L, s, e, B, U = params(b)
        ch = choices(b)
        if not ch:
            print(f"b={b}: no family passes the liveness conditions", flush=True)
            continue
        mn, nx, ny, Mx, My = ch[0]
        rnd = random.Random(b)
        jlo, jhi = -(-(U // b) // Mx), (U - 1) // Mx
        # Lemma S
        badS = 0
        for _ in range(200):
            x = Mx * rnd.randint(jlo, jhi); y = My * rnd.randrange(0, -(-B // My))
            n = x * B + y
            if (n ** 3 - y ** 3) % b ** (L + s) or win(b, L, s, B, n) != win(b, L, s, B, y):
                badS += 1
        nlo, nhi = first_ge(b, L, b), first_ge(b, L, b + 1)
        xin_lo, xin_hi = max(U // b, -(-nlo // B)), min(U, (nhi - B) // B + 1)  # x with [xB, xB+B) inside [nlo, nhi)
        fi = max(0, xin_hi - xin_lo) / (U - U // b)
        ax = 0; dsum = 0
        for _ in range(N):
            x = Mx * rnd.randint(jlo, jhi)
            d = D(b, s, B, x)
            if len(set(d)) == len(d):
                ax += 1; dsum += len(d)
        ay = 0; ssum = 0
        for _ in range(N):
            y = My * rnd.randrange(0, -(-B // My))
            E_ = E(b, s, B, y)
            if len(set(E_)) != len(E_):
                continue
            w = win(b, L, s, B, y)
            if set(w) & set(E_):
                continue
            ay += 1; ssum += len(set(E_) | set(w))
        # random model shares
        mx = my = 0
        for _ in range(N):
            d = [rnd.randrange(b) for _ in range(2 * s)]
            mx += len(set(d)) == len(d)
            E_ = [rnd.randrange(b) for _ in range(2 * s)]
            if len(set(E_)) == len(E_):
                w = [rnd.randrange(b) for _ in range(s)]
                my += not (set(w) & set(E_))
        dx = round(dsum / ax) if ax else 2 * s
        sy = round(ssum / ay) if ay else 3 * s
        lx0 = math.log2(nx) - math.log2(b - 1) + (math.log2(fi) if fi > 0 else float('-inf')) + (math.log2(ax / N) if ax else float('-inf'))
        ly0 = math.log2(ny) - math.log2(b - 1) + (math.log2(ay / N) if ay else float('-inf'))
        best = (float('-inf'), 0)
        for z in range(dx, b - sy + 1):
            lx = lx0 + lgC(z, dx) - lgC(b, dx)
            ly = ly0 + lgC(b - z, sy) - lgC(b, sy)
            best = max(best, (min(lx, ly), z))
        print(f"b={b} {factor(b)} s={s} e={e} Mx={Mx} My={My} |Fx|={nx} |Fy|={ny} LemmaS_bad={badS}/200 "
              f"fi={fi:.3f} ax={ax}/{N} (model {mx}/{N}) mean|D|={dsum / ax if ax else 0:.1f} "
              f"ay={ay}/{N} (model {my}/{N}) mean|S|={ssum / ay if ay else 0:.1f} "
              f"predicted log2 side={best[0]:.1f} at z={best[1]}", flush=True)


if __name__ == '__main__':
    main()
