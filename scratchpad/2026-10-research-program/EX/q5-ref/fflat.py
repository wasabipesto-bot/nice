# F(e(c d^2/b)) = sup_beta |mean_d e(c d^2/b + beta d)| on a fine grid (step 1/(200 b)), vs max over beta = a/(b-1)
import cmath, math
def e(x): return cmath.exp(2j*math.pi*x)
for b, cs in ((29, (1, 14, 4, 10, 23, 6, 16, 20)),):
    for c in cs:
        q=[e(c*d*d/b) for d in range(b)]
        F=max(abs(sum(q[d]*e(t/(200*b)*d) for d in range(b)))/b for t in range(200*b))
        R=max(abs(sum(q[d]*e(-a*d/(b-1)) for d in range(b)))/b for a in range(b-1))
        print("b=%d c=%2d F~%.4f  max_a|m(c,a)|=%.4f  b^-1/2=%.4f  bound sqrt2(3+ln b)/sqrt b=%.3f"%(b,c,F,R,b**-0.5,math.sqrt(2)*(3+math.log(b))/math.sqrt(b)))
