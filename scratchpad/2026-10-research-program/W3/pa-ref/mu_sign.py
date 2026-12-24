#!/usr/bin/env python3
# Referee: two questions left open by chain.py part C.
#  (1) Is Theorem U4 of W3/P4-TBA.md, read literally ("Under (S4)"), true where (S4) holds and mu* <= 0?
#      Find b, delta and an INTEGER q with (S4)(i)-(vii) true and -eps/6 <= mu* < 0; then calK < 0 and the right
#      side of the theorem is negative.  (q is a 90-digit mantissa times a power of ten, an exact integer;
#      b = 2^B with B = 10^14 + 1, so b = 2 mod 5; every quantity is computed to about 85 significant digits.)
#  (2) How does the threshold b_5(delta) behave for small delta?  (S4) alone is met from log2 b = 24.07/delta on;
#      is the bound 1 + 7 eps met there too?
import importlib.util, os, sys
from decimal import Decimal as D
here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("chain", os.path.join(here, "chain.py"))
ch = importlib.util.module_from_spec(spec); spec.loader.exec_module(ch)
LN2 = ch.LN2

def qmax(delta, B):
    return ch.floor_((((D(1) / 3) - delta) * B * LN2).exp())

def part1():
    print("== (1) a parameter set with (S4) true and -eps/6 <= mu* < 0")
    B = D(10) ** 14 + 1
    t = D("12.3")
    delta = 2 * t / B
    qhi = qmax(delta, B)
    P = ch.params(delta, B, qhi)
    print("B = log2 b = 10^14 + 1, delta = %s, eps = 2^-%s = %s" % (ch.f(delta, 6), ch.f(delta * B / 2, 6), ch.f(P["eps"], 6)))
    print("at q = floor(b^(1/3-delta)): S4 = %s, mu* = %s" % ("".join("1" if v else "0" for v in ch.S4(P).values()), ch.f(P["mus"], 6)))
    # bisection in ln q for mu* = -eps/8
    target = -P["eps"] / 8
    lo = qhi.ln() - 1        # mu* > target there?
    hi = qhi.ln()
    Plo = ch.params(delta, B, ch.floor_(lo.exp()))
    print("at q = that / e: mu* = %s" % ch.f(Plo["mus"], 6))
    if not (Plo["mus"] > target > P["mus"]):
        print("bracket failed"); return
    for _ in range(300):
        mid = (lo + hi) / 2
        Pm = ch.params(delta, B, ch.floor_(mid.exp()))
        if Pm["mus"] > target:
            lo = mid
        else:
            hi = mid
        if abs(Pm["mus"] - target) < P["eps"] / 100:
            break
    q = ch.floor_(mid.exp())
    Pm = ch.params(delta, B, q)
    c = ch.S4(Pm)
    eps, mus = Pm["eps"], Pm["mus"]
    k1 = 1 + eps / (3 * mus)
    print("found q with log2 q = %s (q/qmax = %s), q is an integer: %s" % (ch.f(q.ln() / LN2, 12), ch.f(q / qhi, 8), q == q.to_integral_value()))
    print("  (S4)(i)-(vii) = %s" % "".join("1" if v else "0" for v in c.values()))
    print("  mu* = %s ; mu*/eps = %s ; 1 + eps/(3 mu*) = %s ; 2 q beta*/b = %s" % (ch.f(mus, 8), ch.f(mus / eps, 8), ch.f(k1, 8), ch.f(2 * q * Pm["betas"] / Pm["b"], 8)))
    y = ch.expm1_(Pm["gam"] * ch.log1p_(Pm["x"]))
    print("  y = (1+x)^gamma - 1 = %s (< 1: %s) ; q/R_b = %s ; 2 q^2/b = %s" % (ch.f(y, 6), y < 1, ch.f(q / Pm["Rb"], 6), ch.f(2 * q * q / Pm["b"], 6)))
    print("  so calK = (1 + eps/(3 mu*)) e^(2 q beta*/b) = %s < 0, the bracket after it is >= 1, and" % ch.f(k1 * (2 * q * Pm["betas"] / Pm["b"]).exp(), 8))
    print("  P_b(1_J) calK (...) <= -P_b(1_J) * %s, against + b^-4 e^-q <= 2 b^-4 P_b(1_J): the right side is negative." % ch.f(-k1 * (2 * q * Pm["betas"] / Pm["b"]).exp(), 6))

def part2():
    print("\n== (2) small delta: at log2 b = T/delta, top q = floor(b^(1/3-delta)): (S4), mu*, (ratio-1)/eps (prime b)")
    for delta in ("1e-2", "1e-4", "1e-6", "1e-7", "1e-8", "1e-9", "1e-10", "1e-12"):
        delta = D(delta)
        row = []
        for T in ("24.2", "26", "30", "40", "60"):
            B = D(T) / delta
            q = qmax(delta, B)
            P = ch.params(delta, B, q)
            c = ch.S4(P)
            v, parts = ch.bound_U4(P, False)
            s4 = all(c.values())
            if v is None:
                row.append("T=%s: S4 %s, mu*=%s" % (T, "ok" if s4 else "NO", ch.f(P["mus"], 3)))
            else:
                row.append("T=%s: S4 %s, %s%s" % (T, "ok" if s4 else "NO", ch.f(v, 4), "" if parts["KFP"] <= 2 else " (KFP>2)"))
        print("delta=%-6s " % delta + " | ".join(row))
    # least T with bound <= 7 at the top q, by scan
    print("least T = delta*log2 b (scan step 0.5 from 24.5) with (S4) and (ratio-1)/eps <= 7 at the top q (prime b):")
    for delta in ("1e-2", "1e-6", "1e-8", "1e-9", "1e-10", "1e-11", "1e-12", "1e-14"):   # 1e-20 is beyond the exponent range set in chain.py
        delta = D(delta)
        T = D("24.5")
        while T < 400:
            B = T / delta
            P = ch.params(delta, B, qmax(delta, B))
            v, parts = ch.bound_U4(P, False)
            if all(ch.S4(P).values()) and v is not None and v <= 7 and parts["KFP"] <= 2:
                break
            T += D("0.5")
        print("   delta=%-6s T = %s   (log2(1/delta)/2 = %.1f)" % (delta, T, float((1 / delta).ln() / LN2 / 2)))

part1()
part2()
