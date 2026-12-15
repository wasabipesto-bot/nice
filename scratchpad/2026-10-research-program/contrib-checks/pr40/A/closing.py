# PR 40 referee A: least P (integer, not nec. prime) at which each link of the written chain closes, all other
# constants as written; true values (exact m, b, T) for the P-dependent quantities. Usage: python3 -I closing.py
import math
from fractions import Fraction as Fr
def W2(t):
    t = abs(t); return 0.0 if t > 2 else (2 - t + math.sin(math.pi * t) / math.pi) / 2
def DT(T, z):
    return (math.sin(math.pi * T * z) / (T * math.sin(math.pi * z))) ** 2
def q(P):
    m = 4 * P; b = m + 1
    Ee = -(-(Fr(P, 2) + 140) // 1); Te = (Ee - 5) // 2
    Eo = -(-(Fr(3 * P, 10) - 150) // 1); To = (Eo - 5) // 2
    mT = m / To
    med_e = 2 * b * math.sqrt(P) / Te ** 2 + 8 / b ** 3
    med_o = 2 * b * math.sqrt(m) / To ** 2 + 8 / b ** 3
    s2w = sum(W2(j * P / b) for j in range(1, 8))
    g = (1 + 1 / math.sqrt(2)) / 2
    dil = math.pi * 121 * 60.5 / b; tail = .32 * (60 ** -2 + 1 / 60)
    L1 = 1.16 + dil + tail; L2 = 4 / math.pi + dil + tail
    cst = math.sqrt(m) * m / To ** 2
    c1 = g * L1 * cst + 8 / b ** 3; c2 = g * L2 * cst + 8 / b ** 3
    D100 = (mT / (3.14 * 100)) ** 2; D35 = (mT / (3.14 * 35)) ** 2; D180 = (mT / (3.14 * 180)) ** 2
    tI = .34 * (4 ** -3 + 1 / 32)
    Vq1 = L1 * D100 + tI; Vq3 = L1 * D35 + tI
    a1 = s2w - W2(4 * P / b); a3 = W2(3 * P / b) + W2(6 * P / b)
    V0I = (1 - D100) / 2
    t35 = .32 * (35 ** -2 + 1 / 35)
    V0 = 2 / math.pi - L2 * D180 - t35; Vm = 2 / (3 * math.pi) + L2 * D180 + t35 + 2 * math.pi / b
    H = P * 25 // 1000; S = P * 249 // 1000; R = P * 14 // 100
    M = Fr(R, P) - Fr(P, 120 * S) ** 2 - Fr(P * P, 6400 * R * S)
    k = 2 * P / (3.14 * Te)
    tau = mT * 4 ** .75 / (3.14 * .2)
    return {
        'odd median link: med_o + s2w*.04 < .5': med_o + s2w * .04 - .5,
        'odd tau<=121 (as written)': tau - 121,
        'Case I sep q>=3: 49*35^3+125*121^2 < P': 49 * 35 ** 3 + 125 * 121 ** 2 - P + .5,
        'Case I sep q=1: 100^3+125*121^2 < P': 100 ** 3 + 125 * 121 ** 2 - P + .5,
        'Case I median: med_o + s2w*.001 < .5': med_o + s2w * .001 + 1e-6 - .5,
        'Case I smooth final': c1 + .708 * max(a1 * Vq1, a3 * Vq3) + 1e-6 - V0I / 2,
        'Case II |tau|>=17 step': med_o + W2(m / b) * (mT / (3.14 * 17)) ** 2 + 1e-6 - .5,
        'Case II sep: 180^3+35^3*225 < m': 180 ** 3 + 35 ** 3 * 225 - m + .5,
        'Case II sine final': c2 + W2(m / b) * Vm + 1e-6 - V0 / 2,
        'even (3): med_e + 7*.05 < .5': med_e + .35 - .5,
        'even 2.2a (true)': med_e + (k / 4) ** 2 * (W2(2*P/b) + W2(4*P/b) / 4 + W2(6*P/b) / 9) + 1e-6 - .5,
        'even 2.2b (true)': med_e + W2(4 * P / b) * DT(Te, 1 / P) + 1e-6 - .5,
        'even 2.4 general': (1 + 8 / math.sqrt(P)) - float(Fr(H, P) * Fr(S, P) * M) * math.sqrt(P),
        'even 2.1 gap/cover': max(8 * 12 * 70 / P - .5, P - (2 * (Ee - 7) - 252)),
    }
keys = list(q(4000037).keys())
for key in keys:
    lo, hi = 20000, 4000037
    if q(hi)[key] >= 0:
        print(f'{key}: FAILS at 4,000,037'); continue
    if q(lo)[key] < 0:
        print(f'{key}: holds already at {lo}'); continue
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if q(mid)[key] < 0: hi = mid
        else: lo = mid
    # verify monotone neighbourhood crudely
    print(f'{key}: least P = {hi}  (margin at 4,000,037: {-q(4000037)[key]:.6g})')
