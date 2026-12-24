import math, sys
sys.path.insert(0, '.')
import u3ref
src = open('u3ref.py').read()
# re-run the internals for a fixed (k, q, R') with component printout
def comps(k, q, Rp, k0s, eps=1/8):
    lnb = k*math.log(2); B = 2.0**k; LN3 = math.log(3)
    Kp = math.ceil(max(math.e**2*q, q+math.log(6/eps))); rho = math.ceil((2*q+math.log(4/eps))/lnb)
    Rbar = math.ceil(lnb/LN3); sig = math.ceil((q+math.log(64*Rbar/eps))/lnb)
    j = q+Kp+1; kap, W, lam = u3ref.lam_of(k, j, rho, sig); DT = sig
    D = Rbar+4+math.ceil((q+math.log(1024*q*Rbar**2/eps))/lnb); c = kap+6+DT+D
    h = lambda i: (3.0**i-1)*c/2
    th = lambda i: 3*h(i)+2*kap+9+2*DT
    cum = sum(math.log(q*th(i)/B) for i in range(1, Rp))
    print(f"q={q} R'={Rp} D={D} c={c} ln prod_(i<R') = {cum:.2f}; ln(q th(R')/B) = {math.log(q*th(Rp)/B):.2f}")
    lPb = -q
    for k0 in k0s:
        s0 = (k0+2)//2
        t1 = u3ref.lB(q, k0) + cum
        x = math.e*q*th(Rp)/B
        t2 = math.log(2) + s0*math.log(x/s0) + cum - lPb
        print(f"   k0={k0} s0={s0}: ln term(i) ~ {t1:.2f}, ln term(ii)/P_b ~ {t2:.2f}")
for q in (3130, 3158):
    for Rp in (24, 26):
        comps(100, q, Rp, [192, 204, 216, 240])
