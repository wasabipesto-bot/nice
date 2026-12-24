"""Referee check of Propositions S and G of W3/TL-2Q-JC.md, written from the statements only (onestep.py, gamcheck.py
not read). Full tree of b = 2q to depth K; at every node w of depth i (1 <= i <= K-1):
 S(a): digits i of N^2, N^3 (N = R + t b^i) equal x(t) = (A + 2 r0 t) mod b, y(t) = (B + 3 r0^2 t) mod b; y = alpha x + gamma mod q;
 S(b): parities; bijection t -> (x mod q, t mod 2) (unit) / x depends on t mod q bijectively (even); c(w) formula with D_w;
       counts of the case alpha = 1;
 S(c): mean of r over gamma;
 S(d) (i >= 2): parity of digit i+1 of N^2 and N^3 from the formulas, and the k-form; twins (t, t+q) of a unit node have
       opposite next square parity;
 G   (node w' of depth i-1 >= 2, every t' in [0, b)): gamma of w = R' + t' b^(i-1) against 3 r0 rho1 t' + k3 - alpha k2 mod q.
Mutations (must fail): MUT1 = the even-node count of TL-2Q-JC §0 (D_w subtracted without [pi3 = pi2]);
 MUT2 = Proposition G applied at i = 2.
Usage: python3 sg.py b K"""
import sys
from collections import Counter
b, K = int(sys.argv[1]), int(sys.argv[2]); q = b // 2
inv2 = pow(2, -1, q)
fail = Counter(); cnt = Counter()
def dig(x, i): return (x // b ** i) % b
def letters(R, i): return [dig(R * R, k) for k in range(i)] + [dig(R ** 3, k) for k in range(i)]
level = [r for r in range(b) if (r * r) % b != (r ** 3) % b]
for i in range(1, K):
    nxt = []
    for R in level:
        L = letters(R, i); Uset = set(L); assert len(Uset) == 2 * i
        r0 = R % b; A = R * R // b ** i; B = R ** 3 // b ** i
        if r0 % q == 0: fail['r0=0 mod q'] += 1
        alpha = 3 * r0 * inv2 % q; gamma = (B - alpha * A) % q
        Upi = {p: {l // 2 if False else (l - p) // 2 % q for l in Uset if l % 2 == p} for p in (0, 1)}
        # residue mod q of a letter l = p + 2k is (p + 2k) mod q; the report uses residues mod q of the letters
        Upi = {p: {l % q for l in Uset if l % 2 == p} for p in (0, 1)}
        u = {p: len(Upi[p]) for p in (0, 1)}
        Fpi = {p: set(range(q)) - Upi[p] for p in (0, 1)}
        children = []
        xs = []
        for t in range(b):
            N = R + t * b ** i
            x, y = dig(N * N, i), dig(N ** 3, i)
            cnt['S(a)'] += 1
            if x != (A + 2 * r0 * t) % b or y != (B + 3 * r0 * r0 * t) % b: fail['S(a) digits'] += 1
            if y % q != (alpha * x + gamma) % q: fail['S(a) y=ax+g'] += 1
            xs.append(x)
            if x != y and x not in Uset and y not in Uset: children.append((t, x, y))
        pi2 = A % 2
        unit = r0 % 2 == 1
        cnt['S(b)'] += 1
        def rr(p, pp): return sum(1 for xi in Upi[p] if (alpha * xi + gamma) % q in Upi[pp])
        Dw = sum(1 for xi in Fpi[pi2] if ((alpha - 1) * xi + gamma) % q == 0)
        if alpha % q == 1: cnt['alpha=1 nodes'] += 1
        if unit:
            if any(x % 2 != pi2 for x in xs): fail['S(b) unit x parity'] += 1
            if any(dig((R + t * b ** i) ** 3, i) % 2 != (B + t) % 2 for t in range(b)): fail['S(b) unit y parity'] += 1
            if len({(xs[t] % q, t % 2) for t in range(b)}) != b: fail['S(b) bijection'] += 1
            formula = sum(q - u[pi2] - u[pp] + rr(pi2, pp) for pp in (0, 1)) - Dw
            mut1 = formula
        else:
            pi3 = B % 2
            if any(x % 2 != pi2 for x in xs): fail['S(b) even x parity'] += 1
            if any(dig((R + t * b ** i) ** 3, i) % 2 != pi3 for t in range(b)): fail['S(b) even y parity'] += 1
            if any(xs[t] != xs[t + q] for t in range(q)) or len({xs[t] % q for t in range(q)}) != q: fail['S(b) even t mod q'] += 1
            formula = 2 * (q - u[pi2] - u[pi3] + rr(pi2, pi3) - (pi3 == pi2) * Dw)
            mut1 = 2 * (q - u[pi2] - u[pi3] + rr(pi2, pi3) - Dw)
            if pi3 != pi2 and Dw: cnt['even nodes with pi3!=pi2 and D_w>0'] += 1
        if formula != len(children): fail['S(b) c(w) formula (' + ('unit' if unit else 'even') + ')'] += 1
        if mut1 != len(children): fail['MUT1 (report §0 even-node count)'] += 1
        cnt['c(w) unit' if unit else 'c(w) even'] += 1
        if alpha % q == 1 and Dw != len(Fpi[pi2]) * (gamma == 0): fail['D_w at alpha=1'] += 1
        if alpha % q != 1 and Dw > 1: fail['D_w > 1 with alpha != 1'] += 1
        # S(c)
        for p in (0, 1):
            for pp in (0, 1):
                s = 0
                for g in range(q):
                    s += sum(1 for xi in Upi[p] if (alpha * xi + g) % q in Upi[pp])
                if s != u[p] * u[pp]: fail['S(c)'] += 1
        # S(d)
        if i >= 2:
            for t in range(b):
                N = R + t * b ** i
                x, y = (A + 2 * r0 * t) % b, (B + 3 * r0 * r0 * t) % b
                p2 = ((A + 2 * r0 * t - x) // 2) % 2; p3 = ((B + 3 * r0 * r0 * t - y) // 2) % 2
                cnt['S(d)'] += 1
                if dig(N * N, i + 1) % 2 != p2: fail['S(d) square'] += 1
                if dig(N ** 3, i + 1) % 2 != p3: fail['S(d) cube'] += 1
                kx = (x - pi2) // 2
                if ((A - pi2) // 2 + r0 * t - kx) % 2 != p2: fail['S(d) k-form'] += 1
                if unit:
                    pprime = (B + t) % 2; cw = ((A - pi2) // 2) % 2
                    if (cw ^ (kx % 2) ^ (t % 2)) != p2: fail['S(d) unit c_w form'] += 1
                if unit and t < q:
                    t2 = t + q
                    N2 = R + t2 * b ** i
                    cnt['twins'] += 1
                    if dig(N2 * N2, i) != x: fail['twins same square letter'] += 1
                    if dig(N2 * N2, i + 1) % 2 == dig(N * N, i + 1) % 2: fail['twins opposite next parity'] += 1
        # G: w' = R (depth i >= 2), child w = R + t' b^i of depth i + 1 >= 3
        if i >= 1:
            rho1 = (R // b) % q
            for tp in range(b):
                Rw = R + tp * b ** i
                Aw = Rw * Rw // b ** (i + 1); Bw = Rw ** 3 // b ** (i + 1)
                g_true = (Bw - alpha * Aw) % q
                k2 = (A + 2 * r0 * tp) // b; k3 = (B + 3 * r0 * r0 * tp) // b
                g_formula = (3 * r0 * rho1 * tp + k3 - alpha * k2) % q
                key = 'G (i>=3)' if i >= 2 else 'MUT2 (G at i = 2)'
                cnt[key] += 1
                if g_true != g_formula: fail[key] += 1
        nxt += [R + t * b ** i for (t, x, y) in children]
    level = nxt
print(f"b={b} K={K}: counts {dict(cnt)}")
print(f"   failures {dict(fail) if fail else 0}", flush=True)
