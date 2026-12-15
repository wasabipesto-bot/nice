# Referee B, PR 44: recompute the explicit constants of PROOF §1 and §2 (floats; margins reported).
from math import sin, pi, sqrt, comb
P = 2000003; b = 8 * P + 1; m = 8 * P
def W(t):
    t = abs(t)
    return (2 - t + sin(pi * t) / pi) / 4 if t <= 2 else 0.0
w = [.999, .988, .960, .910, .835, .738, .624, .501, .377, .263, .166, .091, .041, .013, .002]
print('w_j check (2W(jP/b) <= w_j, and 2W(j/8)):')
for j in range(1, 16):
    v = 2 * W(j * P / b); v8 = 2 * W(j / 8)
    print(j, round(v, 6), round(v8, 6), w[j - 1], 'OK' if v <= w[j - 1] and v8 <= w[j - 1] else 'FAIL')
print('sum w =', round(sum(w), 6))
E = -(-5994 * P // 10000); T = (E - 5) // 2
print('cost odd: 2b sqrt(m)/T^2 + 8/b^3 =', 2 * b * sqrt(m) / T ** 2 + 8 / b ** 3, '(<.357)')
print('.357+7.508*.019 =', .357 + 7.508 * .019)
print('8^(3/4)/(2T sqrt(.019)) =', 8 ** .75 / (2 * T * sqrt(.019)), ' m*theta bound 26.7*8^.75/(3.14 sqrt .019)=', 26.7 * 8 ** .75 / (3.14 * sqrt(.019)), ' b/T=', b / T)
# C(q,t)
cr = {2: .708, 4: .501, 8: .354}
def C(q, t):
    s = 0
    for j in range(1, 16):
        if j % q or j == 8: continue
        r = 8 // __import__('math').gcd(8, j)
        if r == 1: continue
        s += w[j - 1] * cr[r] * min(1, (68.1 * q / (j * t)) ** 2)
    return s
print('8m/(3.14T) =', 8 * m / (3.14 * T), '(<68.1)')
rows = [(1, 1, 69, 3.130, 6, 99), (1, 71, 175, .540, 4, 34), (3, 1, 107, .909, 4, 52), (3, 109, 173, .177, 4, 21),
        (5, 1, 147, .429, 4, 29), (7, 1, 157, .228, 4, 20)]
for q in range(1, 16, 2):
    # largest odd t with C(q,t) >= .142
    ts = [t for t in range(1, 401, 2) if C(q, t) >= .142]
    print('q', q, 'C(q,1)=%.4f' % C(q, 1), 'odd t with C>=.142: max', max(ts) if ts else None, 'count', len(ts))
for q, t0, t1, Cmax, J, V1 in rows:
    c = C(q, t0)
    F = 1.17 * (8.52 / V1) ** 2 + .36 * ((J - 1) ** -3 + 1 / (2 * (J - 1) ** 2))
    print('row q=%d t=%d-%d C(t0)=%.4f (stated %.3f) bound q^2V1^3+J^3t^2=%d  .179+C*F=%.5f (<.245)' % (
        q, t0, t1, c, Cmax, q * q * V1 ** 3 + J ** 3 * t1 ** 2, .179 + Cmax * F + .000002), 'C(t1+2)=%.4f' % C(q, t1 + 2))
print('case II: .357+.501(26.7/(3.14*17))^2 =', .357 + .501 * (26.7 / (3.14 * 17)) ** 2)
print('180^3+35^3*15^2 =', 180 ** 3 + 35 ** 3 * 225, '< m', m)
print('.196+.501*.227 =', .196 + .501 * .227, ' vs .623/2 =', .623 / 2)
print('1.2 square-weight cost: .854*1.17*26.7^2/4000 =', .854 * 1.17 * 26.7 ** 2 / 4000, ' with 1.282:', .854 * 1.282 * 26.7 ** 2 / 4000)
# section 2 constants
T1lo = .29968 * P
print('sec2 mid err', sqrt(P) / T1lo * 2 * b / (.3999 * P), ' end err', 2 * b * sqrt(P) / T ** 2 + 8 / b ** 3)
print('|t|<=17: .127+1.65(8.52/18)^2 =', .127 + 1.65 * (8.52 / 18) ** 2, ' sum i^-2 to 15 =', sum(1 / i ** 2 for i in range(1, 16)))
print('8/(.29968*3.14*sqrt(.049)) =', 8 / (.29968 * 3.14 * sqrt(.049)))
print('Q<=9 ends: .127+w10 =', .127 + w[9], '; .127+w9=', .127 + w[8], ' middle .095+w9 =', .095 + w[8], ' .095+w8=', .095 + w[7])
print('t=16 exclusion: sin(2 pi T/P) at T/P in (.29968,.3):', sin(2 * pi * .29968), sin(2 * pi * .3), ' (.96/(2*3.14*.29968))^2=', (.96 / (2 * 3.14 * .29968)) ** 2)
print('  .127+.988*.265+sum_{i=2..7} w_{2i}(8.52/(16i))^2 =', .127 + .988 * .265 + sum(w[2 * i - 1] * (8.52 / (16 * i)) ** 2 for i in range(2, 8)))
print('Q=8 |t|=8: (.81/(3.14*.29968))^2 =', (.81 / (3.14 * .29968)) ** 2, ' .127+.501*that =', .127 + .501 * (.81 / (3.14 * .29968)) ** 2, ' sin(.3 pi)=', sin(.3 * pi))
print('perturbed: 3/2+C(16,8)/4^8 =', 1.5 + comb(16, 8) / 4 ** 8)
