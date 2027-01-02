# pr358 referee A: exact constants (Fractions only). Own code.
from fractions import Fraction as Fr
def w(fu, fv, su, sv):  # 2/5 * fast increment + 19/50 * slow increment (units of b)
    return Fr(2,5)*(fv-fu) + Fr(19,50)*(sv-su)
h, t2, e = Fr(1,2), Fr(2,3), Fr(199,200)
w1 = w(h**2, t2**2, h**3, t2**3)        # left: fast t^2, slow t^3
w2 = w(t2**3, e**3, t2**2, e**2)        # right: fast t^3, slow t^2
W = w1 + w2
print("w1 =", w1, float(w1)); print("w2 =", w2, float(w2))
print("W =", W, float(W), "claimed 337879303/540000000:", W == Fr(337879303,540000000))
rec = Fr(19,50)*((e**2-h**2)+(e**3-h**3)); print("record's lower bound 19/50([t^2]+[t^3]) =", float(rec))
# endpoint slopes
print("slopes: left u", Fr(3,2)*h, "left v", Fr(3,2)*t2, "right u", 2/(3*t2), "right v", 2/(3*e), float(2/(3*e)), ">= 2/3:", 2/(3*e) >= Fr(2,3))
print("Band gaps:", t2**2-h**2, float(e**3-t2**3), " lo:", h**2, t2**3, " hi:", t2**2, float(e**3))
# per-piece constants
print("telescope cost 19/50*16 =", Fr(19,50)*16, "; 64 + that =", 64+Fr(19,50)*16, "<= 71:", 64+Fr(19,50)*16 <= 71)
print("rounding sup 2*(2/5+19/50) =", 2*(Fr(2,5)+Fr(19,50)))
print("my per-piece constant:", 64+Fr(19,50)*16+2*(Fr(2,5)+Fr(19,50)), " two pieces:", 2*(64+Fr(19,50)*16+2*(Fr(2,5)+Fr(19,50))))
thr = (700*(10000**2)**4)**2; print("threshold =", thr, "= 4.9e69:", thr == 49*10**68)
m = W - Fr(100,10000) - Fr(615,1000); print("margin at K=1e4:", m, float(m), "b needed >= 146/margin =", float(146/m))
print("0.615 - 0.6 =", Fr(615,1000)-Fr(6,10))
def K0(c):  # least integer K with W - 100/K > c
    K = 1
    while W - Fr(100,K) <= c: K += 1
    return K
for c, lab in ((0,"positive"), (Fr(6,10),"> 0.6b"), (Fr(607,1000),"> 0.607b"), (Fr(615,1000),"> 0.615b")):
    K = K0(c); b0 = (700*K**8)**2
    # smallest b (>= b0) with W b - 100 b/K - 146 > c b
    bneed = max(Fr(b0), 146/(W-Fr(100,K)-c))
    print(f"content {lab}: K >= {K}, b0 = (700 K^8)^2 = {float(b0):.4e}, needs also b > {float(146/(W-Fr(100,K)-c)):.4e}")
