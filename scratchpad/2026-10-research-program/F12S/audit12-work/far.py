from fractions import Fraction as F
D=2**64; piLo=F(314159265358979323846,10**20)
rows=[(44997,1000000,1,8,139891752725299428),(34999,250000,7,125,32774080932086489),(14999,250000,3,100,71259097735222414),(314991,1000000,1,25,106383327194282359),(134991,1000000,1,25,896288744603573508)]
for hn,hd,cn,cd,mu in rows:
    m=min(F(hn,hd),F(cn,cd)); b=F(10)/(3*piLo**3*m*33*33); muq=F(mu,D)
    print(float(muq), float(b), float(muq-b), float((muq-b)/muq), b<muq)
