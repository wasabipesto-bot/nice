"""T1 (advisor Lemma 1, eq. (9)): the minorant K(z) = (cos 2pi z - cos(pi/2b)) |V(z)|^2, V = sum_{j<H} sin(j pi/H) e(jz),
H = 4m. Check K0 > 0, max_h |Khat(h)| / K0 <= 3/2, and K(z) <= 0 for ||z|| >= 1/(4b) (sampled)."""
import math, sys, random
for m in [int(x) for x in sys.argv[1:]]:
    b=m+1; H=4*m; th=math.pi/H; c0=math.cos(math.pi/(2*b))
    s=[math.sin(j*th) for j in range(H)]
    C=[sum(s[j]*s[j+h] for j in range(1,H-h)) for h in range(H)]+[0.0,0.0]
    Cs=lambda h: C[abs(h)] if abs(h)<H else 0.0
    Kh=lambda h: 0.5*(Cs(h-1)+Cs(h+1))-c0*Cs(h)
    K0=Kh(0); worst=max(abs(Kh(h)) for h in range(1,H+1))/K0
    # sample K(z) for ||z|| >= 1/(4b)
    bad=0
    for _ in range(2000):
        z=random.uniform(1/(4*b),1-1/(4*b))
        re=sum(s[j]*math.cos(2*math.pi*j*z) for j in range(1,H)); im=sum(s[j]*math.sin(2*math.pi*j*z) for j in range(1,H))
        if (math.cos(2*math.pi*z)-c0)*(re*re+im*im)>1e-9: bad+=1
    print(f"m={m} K0={K0:.4g} max|Khat(h)|/K0={worst:.4f} (claim <= 1.5) closed-form K0={(math.cos(th)-c0)*H/2:.4g} positive-samples-outside={bad}")
