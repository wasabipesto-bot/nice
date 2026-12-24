from math import sqrt
def isp(n):
    if n<2: return False
    i=2
    while i*i<=n:
        if n%i==0: return False
        i+=1
    return True
P=4000000
while not isp(P): P+=1
print("least prime", P)
K=26.7**2/4000
for L,thr,extra in ((1.17,.179,.708*max(3.01*.025,.84*.086)),(1.282,.196,.501*.227)):
    print("L",L,"with parity", .854*L*K, "without", L*K, "need <", thr, "; total without parity", L*K+extra)
print("O2 needs cost < .245-%.4f=%.4f ; O3 needs < .3115-%.4f=%.4f"%(.708*.07525,.245-.708*.07525,.501*.227,.3115-.501*.227))
