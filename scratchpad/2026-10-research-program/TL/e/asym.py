# asymptotic per-unit-depth exponent at d = K (worst case), refined (psi) and crude (2) prefactor; smallest ln b
import math
def need(mu, th, crude):
    psi = 2.0 if crude else 1 + mu - mu*math.log(mu)
    sig = (1 - 5*mu)/12
    c = (psi + (1-mu)*math.log(1/th) + mu*math.log(1/(1-th))) / (mu/2)
    t = (psi + (1-mu)*math.log(1/th) + 2*mu*math.log(1/(1-th))) / (sig/2)
    return max(c, t)
for crude in (True, False):
    best = min((need(mu/1000, 1-10**(-x/40), crude), mu/1000, 1-10**(-x/40)) for mu in range(5, 190) for x in range(1, 200))
    print("crude" if crude else "refined", best)
