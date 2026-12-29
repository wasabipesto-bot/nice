# Referee C: transfer condition log_b N >= .7606 s at M_x = p^(2s) Q^(2 delta), exact least delta, ell = log_p Q.
import math
def gap(ell, s, lnp):
    lnQ = ell*lnp; lnb = lnp+lnQ
    delta = math.ceil((2*s*lnp + lnb)/(lnQ+3*lnp))   # least delta with Q^d p^(3d) >= b p^(2s)
    logbN = s - math.log(math.e**0 * (math.exp(lnb)-1) if lnb<700 else 0)/lnb if False else s - 1 - (2*s*lnp + 2*delta*lnQ)/lnb
    return delta, (s - logbN)/s
for ell in (7.0, 7.35, 8.0, 15.0, 21.9, 22.0, 22.06, 22.07, 23.0):
    for lnp in (50.0, 1e4):
        s = int(math.exp(min(lnp*(ell+1),600))/10) if lnp*(ell+1) < 600 else 10**12
        d, r = gap(ell, s, lnp)
        print(f"ell={ell:6.2f} lnp={lnp:7.0f} s={s:.3g} delta/s={d/s:.4f} deficit/s={r:.5f} 6/(ell+3)={6/(ell+3):.5f} ok_transfer={r<=0.2394} ok_p2s_only={2/(1+ell)<=0.2394}")
print("23^10 =", 23**10, " 24^10 =", 24**10, " 9^10 =", 9**10, " 8^10 =", 8**10)
print("bits of .03^(3 delta) per b, ell=L-1:", {L: round(0.6*math.log2(100/3)/(L-1+3),3) for L in (8,9,24,100)})
