# Reading B: relations table of PROOF2 §3 as identities in Z[w], w^2 = -1 - w; plus constants.
from fractions import Fraction as Fr
import math
def mul(X, Y):
    a, b = X; c, d = Y  # (a + b w)(c + d w) = ac + (ad+bc) w + bd w^2
    return (a*c - b*d, a*d + b*c - b*d)
def add(*Xs): return (sum(x[0] for x in Xs), sum(x[1] for x in Xs))
def sc(k, X): return (k*X[0], k*X[1])
def norm(X): a, b = X; return a*a - a*b + b*b
w = (0, 1); w2 = mul(w, w)
ok = True
for eps in (1, -1):
    N = 5 + 2*eps
    C = add((2*eps, 0), sc(-1, w)); D = add((2*eps, 0), sc(-1, w2))
    assert norm(C) == N and norm(D) == N
    rel = [((w, w2), (1, 1, -1)), ((w, C), (1, N, 2*eps)), ((w2, D), (1, N, 2*eps)),
           ((w, D), (1, -N, -1 - 2*eps)), ((w2, C), (1, -N, -1 - 2*eps))]
    for (A, B), (al, be, ga) in rel:
        lhs = add(sc(al, B), sc(be, A)); rhs = sc(ga, mul(A, B))
        print('eps', eps, A, B, (al, be, ga), lhs == rhs, 'a+b-g', al + be - ga); ok &= lhs == rhs
for t in (1, -1):
    Np = 5 - 2*t
    C = (2*t, 2*t - 1); D = (2*t - 1, 2*t)
    assert norm(C) == Np and norm(D) == Np
    rel = [((w, C), (1 - 2*t, Np, 2*t)), ((w, D), (-2*t, Np, 2*t - 1))]
    rel.append(((C, D), (2, -1, 1) if t == 1 else (-14, 21, -5)))
    for (A, B), (al, be, ga) in rel:
        lhs = add(sc(al, B), sc(be, A)); rhs = sc(ga, mul(A, B))
        print('t', t, A, B, (al, be, ga), lhs == rhs, 'a+b-g', al + be - ga); ok &= lhs == rhs
    # also check the U identity: a = m-2 -> r_a = -1, r_c = t w^2: U = r_a r_c = -t w^2 = t(1+w)
    assert sc(-t, w2) == (t, t)
print('all relations', ok)
P = 12500; sP = math.sqrt(P)
print('2sqrt7/(3sqrtP)', 2*math.sqrt(7)/(3*sP), '2sqrt3/..', 2*math.sqrt(3)/(3*sP), '|CD|=3', 6/(3*sP), '|CD|=7', 14/(3*sP))
print('eroded I width', 0.288 - 2*2*math.sqrt(7)/(3*sP), 'with sqrt3', 0.288 - 2*2*math.sqrt(3)/(3*sP))
M = 25000
print('hole', 2*(6/(3*sP) + 2/M), 'CD t=-1 erosion', 14/(3*sP) + 3/M, 0.14 - 4/M - 2*(14/(3*sP) + 3/M))
print('Omega erosion', 2*math.sqrt(7)/(3*sP) + 3/M, 'w3', 0.1 - 4/M - 2*(2*math.sqrt(7)/(3*sP) + 3/M))
print('rho Omega worst (top,ntop)', 0.71 + 1/(2*P) + 1/P)
# box floors, worst over M >= 25000 (bounds monotone in 1/M; evaluate at M = 25000, m = 4M)
m = 4*M
Wmax_hi = 2 + (3 - 2*0.15*M)/M; Wmin_hi = 2 + (3 - 2*0.29*M)/M - 1/(2*M*M)
print('W\' range', Wmin_hi, Wmax_hi)
print('H1', Wmin_hi + 0.005, Wmax_hi + 0.285 + Wmax_hi/m, 'H2', Wmin_hi + 0.61, Wmax_hi + 0.90 + Wmax_hi/m)
Wl_min = 2 + (3 + 2*0.15*M)/M - 1/(2*M*M); Wl_max = 2 + (3 + 2*0.29*M)/M
print('W\'\' range', Wl_min, Wl_max, 'L', Wl_min + 0.715, Wl_max + 0.96 + Wl_max/m)
# R7
for sgn in (1, -1):
    S = 8 + sgn/M
print('R7 x >', 8 - 1/M - 3.03 - 3.75, 'x <', (8 + 1/M - 2.16)/3, 'y >', (8 - 1/M - 3.03)/2, 'sum range', 0.95+1.67+2.39, 3.75+3.03+2.31)
print('R a=m-2 x<=1.7: ', 1.2199 + 0.005, 1.70 + 0.285 + 1/M, ' x>1.7:', 1.70 + 0.61, 1.9467 + 0.90 + 1/M, ' c=m-2:', 2.4849 + 0.715, 3.03 + 0.96 + 1/M)
# (10) at P = 200000
P = 200000; s7 = math.sqrt(7)
for lH, name in ((0.28, 'H1'), (0.29, 'H2'), (0.245, 'L')):
    lhs = (0.14/2 - 1/P)*(0.288/2 - 4/(3*math.sqrt(P)))*(lH/2 - 4*s7/(3*math.sqrt(P)))
    print('(10)', name, lhs, 1/(2*math.sqrt(P)), lhs*2*math.sqrt(P))
P = 10**6
lhs = (0.07 - 1/P)*(0.144 - 4/(3*math.sqrt(P)))*(0.1225 - 4*s7/(3*math.sqrt(P))); print('ratio at 1e6', lhs*2*math.sqrt(P))
# Lemma T chain
print('T: w bound', 4.001/32, 'second diff interval 4w', 4*4.001/32)
bad = [(D, H) for D in range(23, 4001, 2) for H in range(32, 801, 2)
       if math.gcd(D, H) == 1 and D*H >= 1000 and not (
          (lambda N: (lambda n: n*n/D < 2*(4*D*H + 1)/(H*D*H))(max(0, (math.floor(N) - 1)//2)))(2*(0.29*D*H - 1 - 2*D)/H - 1))]
print('T chain failures (D<=4000, H<=800), using floor N and exact w:', bad[:10], len(bad))
# Section 0
print('sec0', [(M, 0.3*M - math.sqrt(M) - 11 - 0.2929*M) for M in (25000, 30000)])
