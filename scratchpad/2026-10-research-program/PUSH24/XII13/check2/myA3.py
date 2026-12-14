from math import sin, pi, sqrt
def eps(ell, c2, M0, R, N):
    t3 = ell / 2; kap = 1 / (1 - (pi * (R + 1) / M0) ** 2 / 6) ** 2; tot = 0
    for r in range(1, R + 1):
        fej = min(1, ((sin(pi * r * t3) / (pi * r * t3)) ** 2 + 4 * pi * r / M0) * kap)
        f = min(1, 1 / (pi * N * (c2 - 2 / M0) * (1 - (pi * N / M0) ** 2 / 6)) ** 2)
        tot += 2 * fej * f
    return tot + (1 - c2 + 2 / M0) / ((c2 - 2 / M0) * (t3 - 4 / M0) ** 2 * pi ** 2 * (R + 1) ** 2) * kap
def holds(q, t, beta, R, N, M):
    Dinf = 9 * beta * t / q; ginf = 3 / q - Dinf; eg = 3 * t * (6 + 2 * q) / (q * M)
    ell = min(0.5, (1 - (ginf + eg) / 2) / 2, Dinf - eg)
    if ell <= 0: return False
    e = eps(ell, 1.5 * beta, M, R, N)
    return (ell / (6 * t) - 1 / M) * (1.5 * beta - 2 / M) * (ell / 2 - 4 / M) * (1 - e) > (1 + 8 / sqrt(M)) / sqrt(M)
cls = [((2,1),.07,100,100,7875024),((2,3),.07,60,60,7209225),((2,5),.07,30,80,5461959),((3,1),.07,80,80,7093566),
       ((3,2),.07,40,60,3511365),((3,4),.07,40,60,4920412),((1,2),.13,40,60,1251367),((1,3),.13,20,60,576831),
       ((1,4),.13,20,80,1018154),((1,5),.13,20,100,1584431),((1,6),.13,20,100,2276752)]
for (q,t),beta,R,N,claim in cls:
    MI = q*q*(N-1)**3 + 3*R**3*t*t + 1
    lo, hi = MI, 10**10
    if holds(q,t,beta,R,N,lo): least = lo
    else:
        while hi-lo>1:
            mid=(lo+hi)//2
            if holds(q,t,beta,R,N,mid): hi=mid
            else: lo=mid
        least=hi
    print((q,t),beta,'M_I',MI,'own M_A',least,'claimed',claim, 'OK' if least==claim else 'DIFF')
