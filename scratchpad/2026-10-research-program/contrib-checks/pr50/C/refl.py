# Referee C, PR 50: exact tests of section 2 (translated reflection centres) on the digit function
#   D(k) = floor(b {F(k)/m}),  F(k) = X C(k,2) + d W k + eta X k/m + K0/m^2,  X = d Z, 3 does not divide Z,
# m = 4*3^j.  Short displacement: at every centre z of (2), D(z-qD)=D(z+qD) or D(z-2qD)=D(z+2qD).
# Large displacement: if the i = 1 pair fails at z and at z+J then |Z|_m <= 2 B D^2 d |t| (d = 1, 4) or
# |2Z|_m <= 2 B D d |t| (d = 27); then the short displacement with (q_new, t_new) gives a collision.
# Adversarial constants K0 put D(z-qD) (or D(z-2qD)) against a digit boundary.  Standard library only.
import random, sys
from fractions import Fraction as Fr
random.seed(int(sys.argv[1]))
Dof = {1: 36, 4: 9, 27: 4}

def C2(k): return k*(k-1)//2

class Phase:
    def __init__(s, j, d, Z, W, eta, K0):
        s.m = 4*3**j; s.b = s.m+1; s.d = d; s.Z = Z; s.X = d*Z; s.W = W; s.eta = eta; s.K0 = K0
        s.m3 = s.m**3
    def num(s, k):  # m^2 F(k)
        m = s.m
        return m*m*(s.X*C2(k) + s.d*s.W*k) + s.eta*m*s.X*k + s.K0
    def D(s, k):
        return (s.b*(s.num(k) % s.m3)) // s.m3

def centred(x, m):
    x %= m
    return x - m if x > m//2 else x

def centres(ph, q, t, H, count):
    m = ph.m; M = m // (ph.d*Dof[ph.d])
    rhs = (-2*(ph.eta*H + q*ph.W) + t) % M      # t(2z-1) + 2(eta H + qW) = 0 mod M  <=> 2tz = t - 2(...)
    z0 = (rhs * pow(2*t, -1, M)) % M
    base = random.randrange(-3*m, 3*m)
    base = base - ((base - z0) % M)
    return [base + i*M for i in range(count)], M

def adversarial_K0(ph, k, s_off):
    # choose K0 so that b*frac(F(k)/m) has fractional part (m^3 - s_off)/m^3 near 1 (s_off>0) or s/m^3 near 0
    m3 = ph.m3; ph.K0 = 0
    N = ph.num(k)
    target = (m3 - s_off) % m3 if s_off > 0 else (-s_off) % m3
    R = (target * pow(ph.b, -1, m3)) % m3
    return (R - N) % m3

stats = {'short_centres': 0, 'short_fail': 0, 'only_second': 0, 'large_cases': 0, 'large_bothfail': 0,
         'large_bound_viol': 0, 'chain_tested': 0, 'chain_fail': 0, 'checkF': 0, 'checkF_bad': 0}

def short_test(ph, q, t, H, n_c=6):
    D = Dof[ph.d]; m = ph.m
    zs, M = centres(ph, q, t, H, n_c)
    for z in zs:
        # identity check: F(z+iqD) - F(z-iqD) = 2 eta i D tau/m (mod m), tau = d t
        for i in (1, 2):
            diff = ph.num(z+i*q*D) - ph.num(z-i*q*D)   # = m^2 (F(+)-F(-))
            stats['checkF'] += 1
            if (diff - 2*ph.eta*i*D*ph.d*t*m) % (m**3) != 0:
                stats['checkF_bad'] += 1
        stats['short_centres'] += 1
        p1 = ph.D(z-q*D) == ph.D(z+q*D); p2 = ph.D(z-2*q*D) == ph.D(z+2*q*D)
        if not (p1 or p2):
            stats['short_fail'] += 1
            print('SHORT FAIL', ph.d, ph.m, q, t, H, z, ph.Z, ph.W, ph.eta, ph.K0)
        elif p2 and not p1:
            stats['only_second'] += 1
    return zs

def make_Z(m, d, q, t, tries=200):
    for _ in range(tries):
        H = random.randrange(-50*q, 50*q)
        if (m*H + t) % q == 0:
            Z = (m*H + t)//q
            if Z % 3 == 0: continue
            if d in (1, 27) and Z % 2 == 0: continue
            return Z, H
    return None

# ---- short displacement, hypotheses met, adversarial constants
for trial in range(1500):
    j = random.choice((12, 13, 14, 15))
    d = random.choice((1, 4, 27)); D = Dof[d]; m = 4*3**j; B = Fr(m+1, m)
    q = random.randrange(1, 6)
    if q*D < 4: continue
    tmax = int(m / (Fr('7.1')*d*q*D*D))
    if tmax < 1: continue
    t = random.randrange(1, tmax+1) * random.choice((1, -1))
    if t % 3 == 0: continue
    zh = make_Z(m, d, q, t)
    if zh is None: continue
    Z, H = zh
    eta = random.choice((1, -1)); W = random.randrange(-10**6, 10**6)
    ph = Phase(j, d, Z, W, eta, 0)
    zs, M = centres(ph, q, t, H, 1)
    k_adv = zs[0] - random.choice((1, 2))*q*D
    s_off = random.choice((1, 2, 3, -1, -2, -3)) * random.randrange(1, max(2, 2*D*d*abs(t)*m*m // 1))
    ph.K0 = adversarial_K0(ph, k_adv, s_off)
    # re-solve centres with the same H (K0 does not enter (2))
    short_test(ph, q, t, H, 4)

# ---- large displacement chain
for trial in range(1500):
    j = random.choice((16, 17, 18))
    d = random.choice((1, 4, 27)); D = Dof[d]; m = 4*3**j; B = Fr(m+1, m)
    z0 = random.randrange(1, 400) * random.choice((1, -1))
    if d in (1, 27) and z0 % 2 == 0: z0 += 1
    if z0 % 3 == 0: z0 += 2 if d != 4 else 1
    if z0 % 3 == 0: continue
    q = random.randrange(2, 3000)
    if q % 3 == 0: q += 1
    if trial % 2 == 0:
        Z = z0 + m*random.randrange(-1000, 1000)
    else:   # Z = t q^{-1} mod m with small t: |Z|_m typically large
        if q % 2 == 0: q += 1
        if q % 3 == 0: q += 2
        tt = random.randrange(1, 2000) * random.choice((1, -1))
        if tt % 3 == 0: tt += 1
        Z = (tt * pow(q, -1, m)) % m + m*random.randrange(-1000, 1000)
        if d in (1, 27) and Z % 2 == 0: Z += m  # m even: parity of Z unchanged, so skip instead
        if d in (1, 27) and Z % 2 == 0: continue
    t = centred(q*Z, m); H = (q*Z - t)//m
    if t % 3 == 0 or t == 0: continue
    eta = random.choice((1, -1)); W = random.randrange(-10**6, 10**6)
    ph = Phase(j, d, Z, W, eta, 0)
    J = m//(d*D) if d != 27 else 8*(m//108)
    zs, M = centres(ph, q, t, H, 1)
    z = zs[0]
    ph.K0 = adversarial_K0(ph, z - q*D, random.choice((1, -1)) * random.randrange(1, 3*m*m))
    stats['large_cases'] += 1
    f1 = ph.D(z-q*D) != ph.D(z+q*D); f2 = ph.D(z+J-q*D) != ph.D(z+J+q*D)
    if f1 and f2:
        stats['large_bothfail'] += 1
        if d != 27:
            bound = 2*B*D*D*d*abs(t); val = abs(centred(Z, m))
        else:
            bound = 216*B*abs(t); val = abs(centred(2*Z, m))
        if val > bound:
            stats['large_bound_viol'] += 1
            print('LARGE VIOLATION', d, m, q, t, Z, val, float(bound))
        qn = 2 if d == 27 else 1
        tn = centred(qn*Z, m); Hn = (qn*Z - tn)//m
        if Fr('7.1')*d*abs(tn)*qn*D*D <= m:
            stats['chain_tested'] += 1
            before = stats['short_fail']
            short_test(ph, qn, tn, Hn, 3)
            if stats['short_fail'] > before:
                stats['chain_fail'] += 1
print(stats)
