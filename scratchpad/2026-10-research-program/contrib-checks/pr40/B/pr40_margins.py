# Referee B, PR 40: every inequality of the new text, recomputed; least P for each; Fourier-mass constants.
import math, cmath
def ceil_frac(n, d): return -((-n)//d)
def T_even(P): return (ceil_frac(P + 280, 2) - 5)//2
def T_odd(P):  return (ceil_frac(3*P - 1500, 10) - 5)//2
def W(t):
    t = abs(t); return (2 - t + math.sin(math.pi*t)/math.pi)/4 if t <= 2 else 0.0
def c_sin2(u):
    if abs(u) < 1e-12: return 0.5
    if abs(abs(u) - 1) < 1e-12: return 0.25
    return abs(math.sin(math.pi*u))/(2*math.pi*abs(u*(1-u*u)))
def c_sin(u):
    if abs(abs(u) - 0.5) < 1e-12: return 0.5
    return 2*abs(math.cos(math.pi*u))/(math.pi*abs(1-4*u*u))
def c_num(f, u, n=4000):  # midpoint rule check of the closed forms
    s = 0j
    for k in range(n):
        t = (k + .5)/n; s += f(t)*cmath.exp(-2j*math.pi*u*t)
    return abs(s/n)
print('closed forms vs quadrature (max abs diff over u in {0.3,1.7,-2.2,5.5,0.5,1}):',
      max(max(abs(c_sin2(u) - c_num(lambda t: math.sin(math.pi*t)**2, u)), abs(c_sin(u) - c_num(lambda t: math.sin(math.pi*t), u)))
          for u in (0.3, 1.7, -2.2, 5.5, 0.5, 1.0)))
def mass(c, lam, t, N=20000):
    s = sum(c(lam*(i - t)) for i in range(-N, N+1))
    return s + 2*0.16/(N)  # tail beyond N bounded by .16/n^2 summed
def sup_mass(c, lam):
    return max(mass(c, lam, k/400.0, 4000) for k in range(0, 201))
for name, c, claim in (('sin^2', c_sin2, 1.17), ('sin', c_sin, 1.282)):
    unsc = sup_mass(c, 1.0); sc = sup_mass(c, 16000148/16000149)
    print('%s: sup_t sum|c(i-t)| = %.5f; dilated (lambda=m/b at P=4000037) %.5f; text L = %s' % (name, unsc, sc, claim))
print('closed form sin^2 sum at t=0.5: %.5f; max of closed form on grid: %.5f' % (
    math.sin(math.pi*.5)*(4-.5+.25)/(2*math.pi*.5*(1-.25)*1.5),
    max(math.sin(math.pi*t)*(4-t+t*t)/(2*math.pi*t*(1-t*t)*(2-t)) for t in [k/1000 for k in range(1, 501)])))
# parity identity: sum over k of one parity of W(a+k) = 1/2
print('parity identity max deviation:', max(abs(sum(W(a + k) for k in range(-6, 7) if k % 2 == par) - .5)
      for a in [x/97 for x in range(-200, 200)] for par in (0, 1)))
def odd_ineqs(P):
    m = 4*P; b = m + 1; T = T_odd(P); tail = 8/b**3; rt = math.sqrt(m)
    med = 2*b*rt/T**2 + tail
    Lsq = 1.17; Ls = 1.282
    gam = (1 + 1/math.sqrt(2))/2
    sm_sq = gam*Lsq*m**1.5/T**2 + tail; sm_s = gam*Ls*m**1.5/T**2 + tail
    W2 = [2*W(j*P/b) for j in range(1, 8)]
    sW = sum(W2)
    delta = (.5 - med)/sW           # least |U| some j must reach
    tau = (m/T)*4**.75/(3.14*math.sqrt(delta)) if delta > 0 else float('inf')
    DT = lambda B: (m/(math.pi*T*B))**2  # D_T at distance >= B/m (sin(pi y) >= pi y (1 - ...) ; use 3.14 as text)
    DT = lambda B: (m/(3.14*T*B))**2
    out = {}
    out['median: some |U(jP)| >= .04 (needs med + sW*.04 < .5)'] = .5 - (med + sW*.04)
    out['tau bound <= 121'] = 121 - (m/T)*4**.75/(3.14*.2)
    out['I sep q=1: 100^3+5^3*121^2 < P'] = P - (100**3 + 125*121**2)
    out['I sep q>=3: 49*35^3+5^3*121^2 < P'] = P - (49*35**3 + 125*121**2)
    out['I median |s|<100: T*100/m < 4'] = 4 - T*100/m
    out['I median: med + 3.51*.001 < .5'] = .5 - (med + sW*.001 + 1e-6)
    V1 = Lsq*DT(100) + .016; V3 = Lsq*DT(35) + .016
    w3 = 2*W(3*P/b) + 2*W(6*P/b); w1 = sW - 2*W(4*P/b)
    V0 = (1 - DT(100))/2
    out['I smooth: sm_sq + .708*max(w1*V1, w3*V3) < V0/2'] = V0/2 - (sm_sq + .708*max(w1*V1, w3*V3) + 1e-6)
    out['II |tau|>=17: med + 2W(m/b) D_T(17/m) < .5'] = .5 - (med + 2*W(m/b)*DT(17) + 1e-6)
    out['II sep: 180^3+35^3*15^2 < m'] = m - (180**3 + 35**3*225)
    V0s = 2/math.pi - Ls*DT(180) - .32*(35**-2 + 1/35)
    Vm = 2/(3*math.pi) + Ls*DT(180) + .32*(35**-2 + 1/35) + 2*math.pi/b
    out['II sine: sm_s + 2W(m/b)|V(m)| < V0/2 (text constants)'] = V0s/2 - (sm_s + 2*W(m/b)*Vm + 1e-6)
    out['x=m-1: ceil(2sqrt m)+4 < .01m and .051m < .3P-160'] = min(.01*m - math.ceil(2*rt) - 4, .3*P - 160 - .051*m)
    ev = {}
    Te = T_even(P); emed = 2*b*math.sqrt(P)/Te**2 + tail
    ev['even median+.35<.5'] = .5 - (emed + .35)
    ev['even 2.2 |t|>=4'] = .5 - (emed + (2.55/4)**2*(.92 + .51/4 + .11/9) + 1e-6)
    ev['even 2.2 |t|=2'] = .5 - (emed + .51*.84 + 1e-6)
    H = P*25//1000; S1 = P*249//1000; S2 = P*5//100
    ev['even 2.4 (H/P)min((S/P)M)sqrtP > 1+8/sqrtP'] = (H/P)*min(S1/P*.13, S2/P)*math.sqrt(P) - 1 - 8/math.sqrt(P)
    ev['even 2.1 gap 8*12*70/P < 1/2'] = .5 - 6720/P
    out.update(ev)
    out['_'] = dict(med=med, sm_sq=sm_sq, sm_s=sm_s, sW=sW, delta=delta, tau=tau, V1=V1, V3=V3, w1=w1, w3=w3, V0=V0,
                    V0s=V0s, Vm=Vm, emed=emed, W2m=2*W(m/b))
    return out
for P in (4000037,):
    d = odd_ineqs(P); print('P =', P); print('  values:', {k: round(v, 6) for k, v in d['_'].items()})
    for k, v in d.items():
        if k != '_': print('   %-58s margin %+.6g' % (k, v))
def least(key, lo=10**5, hi=10**8):
    while hi - lo > 1:
        mid = (lo + hi)//2
        if odd_ineqs(mid)[key] > 0: hi = mid
        else: lo = mid
    return hi
print('least P for each inequality (text constants):')
for k in odd_ineqs(4000037):
    if k != '_': print('   %-58s %d' % (k, least(k)))
