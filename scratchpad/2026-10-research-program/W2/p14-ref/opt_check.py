# Independent recomputation of the coverage optimisation in W2/P14-COVERAGE.md (referee).
# C(l,q) = 0.8 + 0.2[I(l) + (1-l) KL(q||l)],  I(t) = t + (1-t) ln(1-t)
# Z(l,q) = 1 - 0.2 (1-l) exp(-(1-q))
# High precision via the decimal module (50 digits); bisection throughout.
from decimal import Decimal as Dm, getcontext
getcontext().prec = 50
ONE = Dm(1)

def ln(x): return x.ln()
def ex(x): return x.exp()

def I(t): return t + (ONE - t) * ln(ONE - t)

def KL(q, l):
    a = Dm(0) if q == 0 else q * ln(q / l)
    return a + (ONE - q) * ln((ONE - q) / (ONE - l))

def C(l, q): return Dm("0.8") + Dm("0.2") * (I(l) + (ONE - l) * KL(q, l))
def Z(l, q): return ONE - Dm("0.2") * (ONE - l) * ex(-(ONE - q))

def qstar(l, rate):
    # smallest q in [0,l] with C(l,q) <= rate (C decreasing on [0,l], C(l,l)=0.8+0.2I(l))
    if C(l, Dm(0)) <= rate: return Dm(0)
    if C(l, l) > rate: return None
    lo, hi = Dm(0), l
    for _ in range(170):
        mid = (lo + hi) / 2
        if C(l, mid) <= rate: hi = mid
        else: lo = mid
    return hi

def best(l, rate):
    q = qstar(l, rate)
    return None if q is None else (q, Z(l, q))

print("== companion rows")
for l, q in [(Dm("0.332"), Dm("0.034")), (Dm("0.332"), Dm(0)), (Dm(83)/250, Dm(17)/500)]:
    print(f"  l={l:.6f} q={q:.6f}  C={C(l,q):.12f}  Z={Z(l,q):.12f}")
print("== report rows")
for l, q in [(Dm("0.3325"), Dm("0.0337")), (Dm("0.33333"), Dm("0.03408"))]:
    print(f"  l={l} q={q}  C={C(l,q):.12f}  Z={Z(l,q):.12f}")
for rate in (Dm("0.85"), Dm("0.867")):
    print(f"== rate {rate}: optimum Z(l, q*(l))")
    for l in [Dm("0.332"), Dm("0.3325"), Dm("0.33256"), Dm("0.3333"), ONE/3 - Dm("1e-12"), ONE/3]:
        q, z = best(l, rate)
        print(f"  l={l:.14f}  q*={q:.10f}  Z={z:.12f}")
# monotonicity of l -> Z(l,q*(l)) on (0, 1/3]
rate = Dm("0.85")
prev = None; mono = True
for i in range(1, 334):
    l = Dm(i) / 1000
    if l > ONE/3: break
    r = best(l, rate)
    if r is None: continue
    if prev is not None and r[1] <= prev: mono = False; print("  non-monotone at", l)
    prev = r[1]
print("== rate 0.85: Z(l,q*(l)) increasing on grid 0.001..0.333:", mono)
print("   Z at l=0.30:", f"{best(Dm('0.30'), rate)[1]:.8f}")

# injective cap: Z*(lbar) = sup_{l<=lbar} Z(l,q*(l)); unconstrained maximiser by golden section
def f(l): return best(l, rate)[1]
a, b = Dm("0.45"), Dm("0.65")
g = (Dm(5).sqrt() - 1) / 2
for _ in range(120):
    c = b - g * (b - a); d = a + g * (b - a)
    if f(c) > f(d): b = d
    else: a = c
lstar = (a + b) / 2
print(f"== rate 0.85 unconstrained maximiser l*={lstar:.8f}  q*={best(lstar,rate)[0]:.8f}  Z*={f(lstar):.10f}")
for lb in [Dm("0.4"), Dm("0.45"), Dm("0.5")]:
    print(f"   Z(lbar={lb}) = {f(lb):.10f}  (increasing below l*, so this is Z*_inj)")
rate = Dm("0.867")
def f2(l): return best(l, rate)[1]
a, b = Dm("0.55"), Dm("0.75")
for _ in range(120):
    c = b - g * (b - a); d = a + g * (b - a)
    if f2(c) > f2(d): b = d
    else: a = c
print(f"== rate 0.867 unconstrained maximiser l*={(a+b)/2:.8f}  Z*={f2((a+b)/2):.10f}")
for lb in [Dm("0.4"), Dm("0.5"), Dm("0.6")]:
    print(f"   Z(lbar={lb}) = {f2(lb):.10f}")
