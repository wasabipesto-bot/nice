# Referee B, PR 223: the box bound with arbitrary starts (Boxes.lean `box`, `enlarge`) on exact small data.
import resource
from fractions import Fraction as Fr

def cap_memory(gb=2.0):
    lim = int(gb * 2**30)
    try:
        soft, hard = resource.getrlimit(resource.RLIMIT_AS)
        resource.setrlimit(resource.RLIMIT_AS, (lim, hard))
        print("memory cap set: RLIMIT_AS soft")
        return
    except Exception as e:
        print("RLIMIT_AS not settable here:", type(e).__name__, "- using an in-process watchdog on peak RSS")
    import threading, os, time, sys as _s
    def watch():
        while True:
            rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
            if _s.platform == "darwin":
                rss_b = rss
            else:
                rss_b = rss * 1024
            if rss_b > lim:
                print("MEMORY BOUND EXCEEDED, exiting", flush=True)
                os._exit(3)
            time.sleep(0.5)
    threading.Thread(target=watch, daemon=True).start()

def U_parts(p, H, K, m, B):
    M, D, S = p ** H, p ** K, p ** (K - m)
    J = M // B + D + 2
    mu = Fr(J * J, M * M)
    X = Fr(M * M, D * D) * mu / S   # U = mu + sqrt(X)
    return mu, X

def le_U(val, mu, X):
    t = val - mu
    return t <= 0 or t * t <= X

def main():
    cap_memory()
    # 1. enlarge: every label/translation lands in the band of length floor(M/B)+D+2; mutant length one less
    bad = 0; mutbad = 0; tot = 0
    for L in range(1, 5):
        for M in range(1, 21):
            for B in range(1, 31):
                for D in range(1, 6):
                    for Jdelta, counter in ((0, "ok"), (-1, "mut")):
                        J = M // B + D + 2 + Jdelta
                        for t in range(L * M):
                            d = B * (t % (L * M)) // (L * M)
                            start = d * M // B
                            band = {(start + j) % M for j in range(J)}
                            for a in range(D):
                                if Jdelta == 0:
                                    tot += 1
                                if ((t // L) % M + a) % M not in band:
                                    if Jdelta == 0:
                                        bad += 1
                                    else:
                                        mutbad += 1
    print(f"enlarge: {bad} failures of {tot} (L<=4, M<=20, B<=30, D<=5); MUTANT band one shorter: {mutbad} failures")
    # 2. box at the smallest parameters where U < 1
    p = 5
    cands = []
    for H in range(2, 9):
        for K in range(1, H + 1):
            for m in range(1, K + 1):
                for B in range(1, 2000):
                    mu, X = U_parts(p, H, K, m, B)
                    Uf = float(mu) + float(X) ** 0.5
                    size = p ** (K - m + H)
                    if Uf < 0.9 and size <= 100000:
                        cands.append((size, Uf, H, K, m, B))
    cands.sort()
    seen = set(); chosen = []
    for size, Uf, H, K, m, B in cands:
        key = (H, K, m)
        if key in seen:
            continue
        seen.add(key); chosen.append((size, Uf, H, K, m, B))
    # also the largest B < U^-1/2 style: pick, per (H,K,m), B with smallest U as well
    print("box cases (p=5):", [(H, K, m, B, round(Uf, 4)) for _, Uf, H, K, m, B in chosen[:8]])
    for size, Uf, H, K, m, B0 in chosen[:8]:
        for B in sorted({B0, max(1, B0 // 2), B0 * 2}):
            mu, X = U_parts(p, H, K, m, B)
            for r in (H, H + 1):
                for c in (1, 3):
                    for a in (2,):
                        for v in (0, 1):
                            N = p ** (r + H)
                            hist = {}
                            for i in range(p ** (K - m)):
                                x = a + p ** m * (i + p ** (K - m) * v)
                                for z in range(p ** H):
                                    y = x + p ** r * z
                                    u = (B * (c * y * y % N) // N, B * (c * y ** 3 % N) // N)
                                    hist[u] = hist.get(u, 0) + 1
                            tot = p ** (K - m + H)
                            mx = Fr(max(hist.values()), tot)
                            ok = le_U(mx, mu, X)
                            mut = mx <= mu
                            if not ok or (r == H and c == 1 and a == 2 and v == 0):
                                print(f"H={H} K={K} m={m} B={B} r={r} c={c} a={a} v={v}: max mass {float(mx):.5f} "
                                      f"U={float(mu)+float(X)**0.5:.5f} holds:{ok}  (mu alone {float(mu):.5f}: {mut})")
    print("box: done")

if __name__ == "__main__":
    main()
