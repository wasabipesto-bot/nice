# Float diagnostic only (not a proof): where does the scheme of TL/EFFECTIVE.md 2.6 stop working as ln b decreases?
# Finite part: best (m, theta) per depth as in fincheck.py; tail d > 1500: best (mu, theta) on a grid, author's tail form.
# Asymptotic limit: per-unit-depth exponent at d ~ K with prefactor d*psi(mu) (Lemma 0(b)).
import math
def flog(d, m, dl, H):
    r = d - m; s = (d - 5*m)//12
    a = -r*math.log1p(-dl) - m*math.log(dl) - H*m
    b = -r*math.log1p(-dl) - 2*m*math.log(dl) + 0.5*math.log(19) - H*s
    hi = max(a, b); return hi + math.log(math.exp(a-hi) + math.exp(b-hi)) + 0.5*math.log(2)
def finite(Lb, D1=1500):
    H = Lb/2; tot = 0.0
    for d in range(17, D1+1):
        best = None
        for m in range(1, min((d-12)//5, 3 + d//8) + 1):
            r = d - m
            for base in (m/(r+m), 2*m/(r+2*m)):
                for f in (0.5, 0.7, 0.85, 1.0, 1.2, 1.5, 2.0):
                    v = flog(d, m, min(0.9, base*f), H)
                    if best is None or v < best: best = v
        tot += math.exp(best)
    return tot
def tail(Lb, D1=1500):
    best = (float('inf'), None)
    for mu1000 in range(20, 120):
        mu = mu1000/1000
        for x in range(1, 160):
            th = 1 - 10**(-x/40)
            xb = mu + 3/(2*D1); psib = 1 + xb - xb*math.log(xb)
            k1 = mu*(Lb/2 - math.log(1/(1-th))) - psib - math.log(1/th)
            k2 = (1-5*mu)*Lb/24 - psib - math.log(1/th) - 2*mu*math.log(1/(1-th))
            if k1 <= 0 or k2 <= 0: continue
            A1 = 0.5*math.log(2); A2 = A1 + 0.5*math.log(19) + 2*math.log(1/(1-th)) + Lb*2/3
            t = sum(math.exp(A - k*(D1+1))/(1-math.exp(-k)) for A, k in ((A1, k1), (A2, k2)))
            if t < best[0]: best = (t, mu, th)
    return best
def asym():
    best = None
    for mu1000 in range(5, 190):
        mu = mu1000/1000; psi = 1 + mu - mu*math.log(mu)
        for x in range(1, 400):
            th = 1 - 10**(-x/80)
            c1 = (psi + (1-mu)*math.log(1/th) + mu*math.log(1/(1-th)))/(mu/2)
            c2 = (psi + (1-mu)*math.log(1/th) + 2*mu*math.log(1/(1-th)))/((1-5*mu)/24)
            v = max(c1, c2)
            if best is None or v < best[0]: best = (v, mu, th)
    return best
print("asymptotic limit ln b >", asym())
for Lb in (52.5, 53.0, 53.25, 53.5, 53.75, 54.0):
    f = finite(Lb); t = tail(Lb)
    print("ln b=%.2f finite=%.3e tail=%.3e (mu,theta)=%s total=%.3e %s" % (Lb, f, t[0], t[1:], f+t[0], "OK" if f+t[0] <= 5e-7 else "FAIL"))
