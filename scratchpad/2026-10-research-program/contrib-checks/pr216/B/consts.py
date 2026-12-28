# Referee B, PR 216: the constants of (4)-(7), section 5 and section 6, in floating point with margins (log form).
from math import log, exp, e
r = {}
r["(5) avg log inverse weight per letter"] = (1/.21)*(.01*log(.01) + (.21*log(.21)-.21) - (.01*log(.01)-.01))
r["log .21 - .94"] = log(.21) - .94
r["(5) base per letter .21*exp(-.94)"] = .21*exp(-.94)
sets_per_s = (.77/.21)**2*exp(1.88)/1.25
r["sets per s ((.77/.21)^2 e^1.88/1.25)"] = sets_per_s
u_per_b = .28*log(.28) + .80*log(.80) - .08*log(.08)
r["log of containment per b"] = u_per_b
r["combined per s (must exceed 2)"] = sets_per_s*exp(10*u_per_b)
r["combined per s with e^1.88 -> 6"] = (.77/.21)**2*6/1.25*exp(10*u_per_b)
r["subsets of U below k=b/100, log per b, (100e)^(b/100)"] = .01*(log(100)+1)
r["sharper (e*.28b/k)^k = (28e)^(b/100), log per b"] = .01*(log(28)+1)
r["2^s, log per b"] = .1*log(2)
r["atom case |A|<=.004b: (1-.005)^(2s) log per b"] = .2*log(1-.005)
r["atom case large A: exp(-.004 r), r=.01b, log per b"] = -.004*.01
r["H-patterns per D-pattern, 2l=3e-8 b, log per b"] = 3e-8*(1+log(1/3e-8))
r["traces lower bound log per b (b/40000)"] = 1/40000
r["subsets of M below d=b/1e7, log per b"] = 1e-7*(log(1e7)+1)
r["largest d with (e b/d)^d < exp(b/40000): solve"] = None
# solve x(1+log(1/x)) = 1/40000 for x = d/b
lo, hi = 1e-12, 1e-3
for _ in range(200):
    mid = (lo+hi)/2
    if mid*(1+log(1/mid)) < 1/40000: lo = mid
    else: hi = mid
r["largest d with (e b/d)^d < exp(b/40000): solve"] = f"d/b < {lo:.3e}"
r["N exponent: 1-2/9 (Q>=p^8 => p<=b^(1/9))"] = 1-2/9
r["TRANSFER: 100*gamma, min(c,1-4c), 1-c+6gamma (c=.245,g=1e-4)"] = (100*1e-4, min(.245, 1-4*.245), 1-.245+6e-4)
r["(7) error base 4w^2/(1e6 H) vs scale .21^2 e^-1.88 *1.25 w at w=1e-3,H=1"] = (4*1e-6/1e6, (.21*exp(-.94))**2*1.25*1e-3)
for k, v in r.items():
    print(f"{k}: {v}")
