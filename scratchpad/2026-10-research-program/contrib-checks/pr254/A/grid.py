# Referee A, PR 254: the grid size N = B/((b-1) p^(2s) Q^(2 delta)) against b^(0.7606 s), at the boundary.
# delta = least integer >= 0 with Q^delta p^(3 delta) >= b p^(2s). Logs with Decimal at 90 digits; every
# comparison's margin is printed (all margins are far above the 1e-80 rounding level).
from decimal import Decimal as D, getcontext
import math
getcontext().prec = 90

def ln(x): return D(x).ln()

def least_delta(p, Q, s):
    lp, lQ, lb = ln(p), ln(Q), ln(p * Q)
    rhs = lb + 2 * s * lp
    d = int((rhs / (lQ + 3 * lp)).to_integral_value(rounding='ROUND_CEILING'))
    # verify exactly by logs: d satisfies, d-1 fails
    m1 = d * (lQ + 3 * lp) - rhs
    m0 = (d - 1) * (lQ + 3 * lp) - rhs
    assert m1 >= 0 and m0 < 0, (p, Q, s, d)
    return d, min(abs(m1), abs(m0))

def ratio(p, Q, s, delta):
    b = p * Q
    lb = ln(b)
    lN = s * lb - ln(b - 1) - 2 * s * ln(p) - 2 * delta * ln(Q)
    return lN / (s * lb)

def coprime_above(x, p, mult10=False):
    q = x
    while q % p == 0 or (mult10 and q % 10 != 0):
        q += 1
    return q

print("p  Q-form  s  delta  3delta<=s  log_b(N)/s  >=.7606  >=.77  Lean-hyps(Q>=p^23,s>=700)  [delta+1: ratio >=.7606]")
rows = []
for p in (7, 11, 13, 1009):
    for e, form in ((22, 'p^22+'), (23, 'p^23+'), (23, 'p^23-')):
        if form.endswith('-'):
            Q = p**23 - 1
            while Q % p == 0: Q -= 1
        else:
            Q = coprime_above(p**e, p)
        for s in (100, 600, 695, 696, 699, 700, 10**4, 10**6, 10**9, None):
            sa = s
            if s is None:
                # application tie b = 10 s: take Q multiple of 10 (and coprime to p) near p^e
                Qa = coprime_above(p**e if not form.endswith('-') else p**23 - 30, p, True)
                if form.endswith('-') and Qa >= p**23: continue
                if not form.endswith('-') and Qa < p**e: continue
                sa = p * Qa // 10; Qs = Qa; tag = 'b=10s'
            else:
                Qs = Q; tag = str(s)
            dl, mg = least_delta(p, Qs, sa)
            r = ratio(p, Qs, sa, dl)
            r2 = ratio(p, Qs, sa, dl + 1)
            lean = (Qs >= p**23) and (sa >= 700) and (3 * dl <= sa) and dl > 0
            print(f"{p} {form} {tag} {dl} {3*dl <= sa} {float(r):.6f} {r >= D('0.7606')} {r >= D('0.77')} {lean} "
                  f"[{float(r2):.6f} {r2 >= D('0.7606')}] margin_delta={float(mg):.2e}", flush=True)
# asymptotic deficit 6/(t+3) and exact threshold
t = D('22.063')
print("6/(t+3) at t=22.063:", float(6 / (t + 3)), " at 22: ", 6/25, " at 23: ", 6/26, " need <= .2394")
