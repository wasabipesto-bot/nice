# PR 34 referee A: recompute the numerical constants of PROOF.md (my own code).
import math
pi = math.pi
def c_abs(u):
    if abs(u) < 1e-12: return 0.5
    if abs(abs(u) - 1) < 1e-9: return 0.25
    return abs(math.sin(pi*u)) / (2*pi*abs(u*(1-u*u)))
def DT(T, z):
    z = z - round(z)
    if abs(z) < 1e-15: return 1.0
    return (math.sin(pi*T*z) / (T*math.sin(pi*z)))**2
def W(t):
    t = abs(t); return (2 - t + math.sin(pi*t)/pi)/4 if t <= 2 else 0.0

out = []
# (a) sum_i |c(lam(i-t))| < 1.5, lam in [.999, 1], t real (period 1 in t)
worst = 0
for lam in [0.999 + k*0.0001 for k in range(11)]:
    for k in range(2001):
        t = k/2000
        s = sum(c_abs(lam*(i - t)) for i in range(-400, 401))
        s += 2 * sum(1/(2*pi*(lam*(n-1))**3) for n in range(400, 401)) * 0  # tail below
        tail = 2 * (1/(pi*(lam*399)**2))     # sum_{|i|>400} <= 2*int_{399}^inf 1/(2 pi lam^3 u^3)·... generous
        worst = max(worst, s + tail)
out.append(f'(a) max_t,lam sum|c(lam(i-t))| = {worst:.6f}  (claim < 1.5)')
# (b) sum_{|i|>=9} |c(i-t)| < .006 for t in [0,2]
worst = 0
for k in range(4001):
    t = 2*k/4000
    s = sum(c_abs(i - t) for i in list(range(-3000, -8)) + list(range(9, 3001))) + 2/(pi*2990**2)
    worst = max(worst, s)
out.append(f'(b) max_t sum_{{|i|>=9}}|c(i-t)| = {worst:.6f}  (claim < .006)')
# (c) |c(u)| <= 1/(2|u|(1+|u|)) on a grid; |c(-m/b)| < .251
mx = max(c_abs(u) * 2*abs(u)*(1+abs(u)) for u in [k/1000 for k in range(1, 20000)])
out.append(f'(c) max |c(u)|*2|u|(1+|u|) on grid = {mx:.6f} (claim <= 1)')

for P in (36000000, 36000007, 10**9):
    m = 4*P; b = m+1
    Ee = math.ceil(P/2 + 140); Te = (Ee - 5)//2
    Eo = math.ceil(3*P/10 - 150); To = (Eo - 5)//2
    out.append(f'--- P={P}: T_even={Te} (T/P={Te/P:.6f}), T_odd={To} (T/P={To/P:.6f}), b/T_odd={b/To:.4f}')
    out.append(f' even median cost 2b sqrtP/T^2 + 8/b^3 = {2*b*math.sqrt(P)/Te**2 + 8/b**3:.5f} (claim < .022)')
    out.append(f' odd  median cost 2b sqrt(m)/T^2 + 8/b^3 = {2*b*math.sqrt(m)/To**2 + 8/b**3:.5f} (claim < .12)')
    out.append(f' odd  smooth cost 1.5 m^1.5/T^2 + 8/b^3 = {1.5*m**1.5/To**2 + 8/b**3:.5f} (claim < .09)')
    out.append(f' even: |t| bound 2P/(pi T sqrt .05) = {2*P/(math.pi*Te*math.sqrt(.05)):.3f} (claim < 12); with 3.14: {2*P/(3.14*Te*math.sqrt(.05)):.3f}')
    out.append(f' odd: tau bound m*4^.75/(3.14 T sqrt .05) = {m*4**.75/(3.14*To*math.sqrt(.05)):.3f} (claim <= 110)')
    out.append(f' even D_T(1/P) = {DT(Te, 1/P):.5f} (claim < .84)')
    out.append(f' 2W(jP/b) j=2,4,6: {[round(2*W(j*P/b),5) for j in (2,4,6)]} (claims .92,.51,.11); 2W(m/b)={2*W(m/b):.5f}')
    s4 = .022 + (2.55/4)**2*(.92 + .51/4 + .11/9) + 1e-6
    out.append(f' even |t|>=4 total {s4:.5f}; |t|=2,q>=4: {.022 + .51*.84 + 1e-6:.5f} (need < .5)')
    out.append(f' D_T bound at 70/m: (m/(3.14*70*T))^2 = {(m/(3.14*70*To))**2:.5f}; exact D_T(70/m) = {DT(To, 70/m):.5f} (claim < .015)')
    H = math.floor(.025*P); S = math.floor(.249*P); R = math.floor(.14*P); S1 = math.floor(.05*P)
    sm = (P/(2*60*S))**2; lg = P*P/(4*R*1600*S)
    M = R/P - sm - lg
    out.append(f' arc: small-freq cost {sm:.5f} (<.002), large {lg:.5f} (<.005), M >= {M:.5f} (>.13)')
    out.append(f' (H/P)(S/P)M sqrtP = {H/P*S/P*M*math.sqrt(P):.3f}; special (H/P)(S1/P) sqrtP = {H/P*S1/P*math.sqrt(P):.3f}; need > 1+8/sqrtP = {1+8/math.sqrt(P):.5f}')
    out.append(f' odd case I: .245 vs {.09 + 6*.708*.029 + 1e-6:.5f}; case II small: .245 vs {.09 + .51*.280 + 1e-6:.5f}; case II |tau|>=11: .5 vs {.12 + .51*(26.7/(3.14*11))**2 + 1e-6:.5f}')
    out.append(f' V(m) bound .251+1.5*.015+.006 = {.251+1.5*.015+.006:.4f}; V(jP) bound 1.5*.015+.006 = {1.5*.015+.006:.4f}')
    out.append(f' size: 49*70^3+8^3*110^2 = {49*70**3+8**3*110**2} < P: {49*70**3+8**3*110**2 < P}; 60^3+40^3 = {60**3+40**3}; 70^3+512*100 = {70**3+512*100}')
    # theta for inactive harmonics and their |U|
    out.append(f' inactive |U| <= 1/(T^2 sin^2(pi*.07)) = {1/(To**2*math.sin(pi*.07)**2):.2e}; even q∤j: 1/(T^2 sin^2(.14pi)) = {1/(Te**2*math.sin(pi*.14)**2):.2e}')
    out.append(f' B_T(2) = {(1+4/(4*To**2))/math.sqrt(2):.6f} (claim < .708)')
    # coverage in 2.1: N = E-6, need 2(N-1)-252 >= P
    out.append(f' 2.1 coverage: 2(E-7)-252 - P = {2*(Ee-7)-252-P} (>= 0 needed)')
print('\n'.join(out))
