# Referee B, PR 28: uniform random descent in the collision-free tree (Knuth/SIS).
# For a path, sum_k log(deg_k) has expectation <= log(tree size) (Jensen on E[prod deg] = #leaves),
# so its sample mean estimates a LOWER bound for log #tree. Compared with the model
# log(b^k prod_{i<2k}(1-i/b)) at depth fractions alpha = k/b. Restricted start a = b-1 (mod b^2), as GREEDY.
import sys, random
from math import log

def run(b, alpha_max, npaths, seed, restrict):
    rng = random.Random(seed)
    kmax = int(alpha_max * b)
    checkpoints = sorted({int(f * b) for f in (0.1, 0.2, 0.3, 0.4, 0.45, 0.48) if int(f * b) <= kmax and int(f * b) >= 3})
    sums = {k: [] for k in checkpoints}
    deaths = 0
    for _ in range(npaths):
        if restrict:
            a = b - 1
            k = 2
        else:
            a = rng.randrange(b)
            while (a * a) % b == (a ** 3) % b:
                a = rng.randrange(b)
            k = 1
        a2, a3 = a * a, a ** 3
        used = set()
        for i in range(k):
            used.add((a2 // b ** i) % b); used.add((a3 // b ** i) % b)
        if len(used) != 2 * k:
            deaths += 1
            continue
        a0 = a % b
        S = 0.0
        alive = True
        bk = b ** k
        while k < kmax:
            c2 = (a2 // bk) % b
            c3 = (a3 // bk) % b
            m2 = (2 * a0) % b
            m3 = (3 * a0 * a0) % b
            ok = []
            for d in range(b):
                A = (c2 + m2 * d) % b
                B = (c3 + m3 * d) % b
                if A != B and A not in used and B not in used:
                    ok.append((d, A, B))
            if not ok:
                alive = False
                break
            S += log(len(ok))
            d, A, B = ok[rng.randrange(len(ok))]
            used.add(A); used.add(B)
            a2 += 2 * a * d * bk + d * d * bk * bk
            a3 += 3 * a * a * d * bk + 3 * a * d * d * bk * bk + d ** 3 * bk ** 3
            a += d * bk
            k += 1
            bk *= b
            if k in sums:
                sums[k].append(S)
        if not alive:
            deaths += 1
    out = []
    for k in checkpoints:
        v = sums[k]
        if not v:
            out.append(f"k/b={k/b:.2f}: no survivors")
            continue
        k0 = 2 if restrict else 1
        # model for levels k0..k-1 (choices made), digits used before level j: 2j
        mod = sum(log(b) + log(1 - 2 * j / b) + log(1 - (2 * j + 1) / b) for j in range(k0, k))
        mean = sum(v) / len(v)
        mn = min(v)
        out.append(f"k/b={k/b:.2f}(k={k}): n={len(v)} (mean-model)={mean-mod:+.2f} (min-model)={mn-mod:+.2f} per b: {(mean-mod)/b:+.4f}")
    return deaths, out

if __name__ == "__main__":
    alpha_max = float(sys.argv[1]); npaths = int(sys.argv[2])
    for b in [int(x) for x in sys.argv[3:]]:
        for restrict in (True,):
            deaths, out = run(b, alpha_max, npaths, 12345 + b, restrict)
            print(f"b={b} b%6={b%6} restrict={restrict} paths={npaths} died={deaths}", flush=True)
            for line in out:
                print("   " + line, flush=True)
