from math import log, lgamma
def f(x,t=80):
    s,a=0.0,1.0
    for j in range(t):
        if j: a*=x/(j*j)
        s+=a
    return s
lo,hi=0.5,4.0
h=lambda x: log(f(x))-log(x)
for _ in range(200):
    a,b=lo+(hi-lo)/3,hi-(hi-lo)/3
    if h(a)<h(b): hi=b
    else: lo=a
x=(lo+hi)/2; c=h(x)
print("c' = %.5f at x = %.4f; collision rate c'-2 = %.4f; kappa threshold c'/2 = %.4f"%(c,x,c-2,c/2))
H=-0.2*log(0.2)-0.8*log(0.8)
print("1+H+1.2ln2 = %.4f ; 1+H+0.4ln2 = %.4f ; 1+H+0.4ln2(model) ; 0.2ln5+H... ratio exponent (L/b)^L C(b,L): %.4f"%(1+H+1.2*log(2),1+H+0.4*log(2),-0.2*log(5)+H))
