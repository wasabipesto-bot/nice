# Least P at which each P-dependent inequality of PR 44 closes (with the text's own lower bounds T>.29968P, T2>.3999P).
import math
def least(f, lo=10**5, hi=10**8):
    assert f(hi)
    while hi-lo>1:
        mid=(lo+hi)//2
        if f(mid): hi=mid
        else: lo=mid
    return hi
items={
 "§0 .6P-1029>.5994P": lambda P: .6*P-1029>.5994*P,
 "§1 median cost 2b*sqrt(m)/T^2+8/b^3<.357": lambda P: 2*(8*P+1)*math.sqrt(8*P)/(.29968*P)**2+8/(8*P+1)**3<.357,
 "§2 end error 2b*sqrt(P)/T^2<.127": lambda P: 2*(8*P+1)*math.sqrt(P)/(.29968*P)**2<.127,
 "§2 middle error <.095": lambda P: math.sqrt(P)/(.29968*P)*2*(8*P+1)/(.3999*P)+3*math.pi**2/(4*(8*P+1)**3)<.095,
 "§1.2 lift budget row q=1,t<=69 (1,998,675<P)": lambda P: 1998675<P,
 "§2.3 identity budget (1,898,190<P)": lambda P: 1898190<P,
 "§5 perturbed ratio .03749(.0747/2-.0001)sqrt(P)/2>849/875": lambda P: .03749*(.0747/2-.0001)*math.sqrt(P)/2>849/875,
 "§5 (3,1) row >1": lambda P: .06999*.399*.13*math.sqrt(P)/2>1,
 "§5 (2,6) row >1": lambda P: .03999*.399*.20*math.sqrt(P)/2>1,
 "§5 sweep step 32sqrt(P)+58<.023P": lambda P: 32*math.sqrt(P)+58<.023*P,
 "§5 sweep (6+4sqrtP)/P<.003": lambda P: (6+4*math.sqrt(P))/P<.003,
 "§5 10*55^3<P": lambda P: 10*55**3<P,
}
for k,f in items.items(): print(f"{k}: least P = {least(f):,}")
