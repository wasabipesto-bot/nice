"""T3 (advisor Lemma 2 / Sections 2.2, 4; its Tests 1-2): for every digit x and each end, N = the length of the run of
positions on which the square digits are distinct and no square digit equals a cube digit (cube-cube repeats allowed);
low end: positions k >= 1; high end: digits j >= 3 of (x/m)^2, (x/m)^3. For every (x, end) with N >= frac*m print
g = gcd(x^2, m), P = nint(x^3/m), tau = x^3 - P m, the least Q <= 6 with |Q x^3 mods m| <= 64 and its tau_Q,
R = min_{1<=j<=16} ||j t||_{m/g} (t sigma x^2 = g mod m), E_phase, T_phase (advisor eqs. 49, 50), N/m."""
import sys
from math import gcd
from fractions import Fraction as F
def dist(y, g):  # ||y||_g for Fraction y
    r = y % g; return min(r, g - r)
def low_run(b, x, cap):
    c2 = x*x; c3 = c2*x; k2 = k3 = 0; S = set(); C = set(); n = 0
    for k in range(cap):
        t = c2*(k+1)+k2; s = t % b; k2 = t//b
        t = c3*((k+1)*(k+2)//2)+k3; q = t % b; k3 = t//b
        if k == 0: continue
        if s in S or s in C or s == q or q in S: break
        S.add(s); C.add(q); n += 1
    return n
def high_run(b, x, cap):
    m = b-1; m2 = m*m; m3 = m2*m; r2 = x*x; r3 = x**3; S = set(); C = set(); n = 0
    for j in range(1, cap):
        t = r2*b; s = t//m2; r2 = t % m2
        t = r3*b; q = t//m3; r3 = t % m3
        if j < 3: continue
        if s in S or s in C or s == q or q in S: break
        S.add(s); C.add(q); n += 1
    return n
def info(b, x, end, N):
    m = b-1; A = x*x; X = A*x; g = gcd(A, m); P = (2*X + m)//(2*m); tau = X - P*m
    sig = -1 if end == 'low' else 1
    mg = m//g; t = pow((sig*A//g) % mg, -1, mg) if mg > 1 else 0
    R = min(min(j*t % mg, mg - j*t % mg) for j in range(1, 17)) if mg > 1 else 0
    Q = tq = None
    for q in range(1, 7):
        r = q*X % m; r = r - m if r > m//2 else r
        if abs(r) <= 64: Q, tq = q, r; break
    D = F(X, m*m) - sig*F(A, m); al = F(N, m)
    p0, p1 = D, D + sig*tau*al
    lo, hi = min(p0, p1), max(p0, p1)
    import math
    Ep = 0 if math.floor(hi/g) * g >= lo else min(dist(lo, g), dist(hi, g))
    # T_phase: least s >= 0 with ||D + sig*tau*s||_g < 1
    if tau == 0: Tp = None
    elif dist(D, g) < 1: Tp = F(0)
    else:
        step = sig*tau; r = D % g  # moving point r + step*s; reach distance <1 from g*Z
        tgt = (g - 1 - r) if step > 0 else (r - 1)  # distance to travel to hit the boundary of the radius-1 neighbourhood
        Tp = F(tgt) / abs(step)
    return dict(b=b, x=x, end=end, N=N, Nm=float(al), g=g, P=P, gP=(P % g == 0), tau=tau, Q=Q, tauQ=tq, R=R,
                Ep=float(Ep), Tp=None if Tp is None else float(Tp))
if __name__ == "__main__":
  lo, hi, frac = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3])
  for b in range(lo, hi+1):
      if b % 5 == 1: continue
      m = b-1; cap = m//4
      for x in range(1, m):
          for end, f in (('low', low_run), ('high', high_run)):
              N = f(b, x, cap)
              if N >= frac*m:
                  print(info(b, x, end, N), flush=True)
