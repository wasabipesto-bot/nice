"""r7_lemmaQ.py -- Lemma Q of S2L-A2 (the model's l1 mass) at toy sizes, by a direct DFT.
One word of L digits in base b: low guard positions [0, g), core [g, g+W), high guard [g+W, L).
Psi(X) = prod_(guard i) f_i(digit_i X) * (P_Theta M)(core X), (P_Theta M)(y) = sum_(theta in Theta) M~(theta) e(theta y),
M~(x) = b^-W sum_(z < b^W) M(z) e(-x z), Theta = {u/q : 0 <= u < q <= H, gcd(u,q) = 1, gcd(q,b) = 1}.
Checks: (1) Psi = sum_theta M~(theta) Pi_theta pointwise, Pi_theta the digit product with phased core masks
z -> e(theta b^i z); (2) ||Psi^||_1 <= sum_theta |M~(theta)| ||Pi_theta^||_1 <= |Theta| prod_(guard) sigma (4+ln b)^W,
with sigma = 4 + ln b for phased guard masks and sigma = b for a guard mask in T; all transforms by direct DFT.
Also a non-phased mask's sigma against 4 + ln b at b = 202 (the mutant of Lemma Q's core masks).
"""
import cmath, math, random
from math import gcd
random.seed(5)
def e(x): return cmath.exp(2j * math.pi * x)
fails = 0
def rep(name, ok, info=""):
    global fails
    if not ok: fails += 1
    print(("PASS " if ok else "FAIL ") + name + ("  " + info if info else ""))
def dft_l1(vals, D):
    tot = 0.0
    tw = [e(-j / D) for j in range(D)]
    for k in range(D):
        s = 0
        for X in range(D):
            s += vals[X] * tw[(k * X) % D]
        tot += abs(s) / D
    return tot
for (b, L, g, W, H, Tguard) in [(6, 4, 1, 2, 7, False), (6, 4, 1, 2, 7, True), (10, 3, 1, 1, 9, True), (6, 4, 2, 1, 11, True)]:
    D = b ** L
    Theta = [(u, q) for q in range(1, H + 1) if gcd(q, b) == 1 for u in range(q) if gcd(u, q) == 1]
    guards = [i for i in range(L) if i < g or i >= g + W]
    masks = {}
    for i in guards:
        beta = random.random(); xi = e(random.random())
        masks[i] = [xi * e(beta * z) for z in range(b)]
    if Tguard:  # one guard position in T with an arbitrary bounded mask
        i0 = guards[-1]; masks[i0] = [random.random() * e(random.random()) for z in range(b)]
    M = [random.random() * e(random.random()) for z in range(b ** W)]
    Mt = {th: sum(M[z] * e(-th[0] * z / th[1]) for z in range(b ** W)) / b ** W for th in Theta}
    def digits(X): return [(X // b ** i) % b for i in range(L)]
    def core(X): return (X // b ** g) % b ** W
    Psi = []; Pis = {th: [] for th in Theta}
    maxdev = 0
    for X in range(D):
        dg = digits(X); gp = 1
        for i in guards: gp *= masks[i][dg[i]]
        y = core(X)
        P = sum(Mt[th] * e(th[0] * y / th[1]) for th in Theta)
        Psi.append(gp * P)
        acc = 0
        for th in Theta:
            pc = 1
            for i in range(W): pc *= e(th[0] * b ** i * dg[g + i] / th[1])
            Pis[th].append(gp * pc); acc += Mt[th] * gp * pc
        maxdev = max(maxdev, abs(acc - gp * P))
    rep(f"b={b} L={L} W={W} H={H}: Psi = sum_theta M~(theta) Pi_theta pointwise", maxdev < 1e-12, f"max dev {maxdev:.1e}")
    l1 = dft_l1(Psi, D)
    dec = sum(abs(Mt[th]) * dft_l1(Pis[th], D) for th in Theta)
    sig = 1.0
    for i in guards: sig *= (b if (Tguard and i == guards[-1]) else 4 + math.log(b))
    bound = len(Theta) * sig * (4 + math.log(b)) ** W
    rep(f"b={b} L={L}: ||Psi^||_1 <= sum |M~| ||Pi^||_1 <= |Theta| prod sigma (4+ln b)^W", l1 <= dec + 1e-9 and dec <= bound,
        f"||Psi^||_1 = {l1:.3f}, decomposition {dec:.3f}, bound {bound:.1f}, |Theta| = {len(Theta)} <= H^2 = {H*H}")
b = 202; K = 20
chirp = [e(z * z / (2 * b)) for z in range(b)]
def phi(x): return abs(sum(chirp[z] * e(-x * z) for z in range(b)) / b)
sig = sum(max(phi((c + s / K) / b) for s in range(K + 1)) for c in range(b))
print(f"INFO mutant: a non-phased core mask (chirp e(z^2/2b), b = {b}) has sigma >= {sig:.2f} > 4 + ln b = {4 + math.log(b):.2f};"
      f" for such masks the per-position factor is of order sqrt(b), and (4 + ln b)^W would become b^(W/2), far above tau.")
print(f"TOTAL FAILS: {fails}")
