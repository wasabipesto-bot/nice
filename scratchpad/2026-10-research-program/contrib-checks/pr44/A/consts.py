# Referee A, PR 44: recompute constants (own code). Floats only where marked; key inequalities with Fractions.
from fractions import Fraction as Fr
import math
P0=2000003
def isprime(n):
    if n<2: return False
    i=2
    while i*i<=n:
        if n%i==0: return False
        i+=1
    return True
print("2000003 prime", isprime(2000003), "least prime >=2e6:", next(p for p in range(2000000,2000100) if isprime(p)))
# §0
print(".0006P>1029 at 2e6:", Fr(6,10000)*2000000>1029)
for P in (2000003,2000029,2000081,10**7+19,199999991):
    E=-(-5994*P//10000); T=(E-5)//2; b=8*P+1
    print(P,"T/P",T/P, T>Fr(29968,100000)*P, T<Fr(3,10)*P, Fr(b,T)<Fr(267,10))
# W weights: 2W(t), t = jP/b < j/8; W decreasing => 2W(jP/b) <= 2W(j/8)+ (j/8 - jP/b)*1 (Lipschitz const of 2W is <=1/2*... use 1)
W=lambda t:(2-abs(t)+math.sin(math.pi*abs(t))/math.pi)/4
w=[.999,.988,.960,.910,.835,.738,.624,.501,.377,.263,.166,.091,.041,.013,.002]
for j in range(1,16):
    t=j*P0/(8*P0+1); v=2*W(t)
    print(j, round(v,6), w[j-1], "ok" if v<w[j-1] else "FAIL", "margin %.5f"%(w[j-1]-v))
print("sum w", sum(Fr(str(x)) for x in w))
print(".357+7.508*.019", Fr(357,1000)+Fr(7508,1000)*Fr(19,1000))
# end/middle errors at least P
P=Fr(2000000); 
print("mid err", float((2*(8*P+1))/(Fr(29968,100000)*Fr(3999,10000)*P*P)*P**Fr(1,2) if False else 2*(8*2e6+1)*math.sqrt(2e6)/(.29968*.3999*4e12)))
print("end err", 2*(8*2e6+1)*math.sqrt(2e6)/(.29968*2e6)**2, " sec1 cost", 2*(8*2e6+1)*math.sqrt(16e6)/(.29968*2e6)**2)
print("theta", 8**.75/(2*.29968*2e6*math.sqrt(.019)), "m theta", 26.7*8**.75/(3.14*math.sqrt(.019)))
print("68.1:", 64/(3.14*.29968))
# Case I table
cr={2:.708,4:.501,8:.354}
def C(q,t):
    s=0
    for j in range(1,16):
        if j%q==0 and j!=8:
            r=8//math.gcd(8,j); s+=w[j-1]*cr[r]*min(1,(68.1*q/(j*t))**2)
    return s
print("c_r check", 1/math.sqrt(2),1/2,1/math.sqrt(8))
for q in (1,3,5,7,9,11,13,15):
    ts=[t for t in range(1,400,2) if C(q,t)>=.142]
    print("q",q,"t with C>=.142: min",min(ts) if ts else None,"max",max(ts) if ts else None, "C(q,1)=%.4f"%C(q,1))
rows=[(1,1,69,3.130,6,99),(1,71,175,.540,4,34),(3,1,107,.909,4,52),(3,109,173,.177,4,21),(5,1,147,.429,4,29),(7,1,157,.228,4,20)]
for q,t0,t1,Cm,J,V1 in rows:
    print("row",q,t0,t1,"Cmax %.4f"%C(q,t0),Cm, "C(t1)=%.4f C(t1+2)=%.4f"%(C(q,t1),C(q,t1+2)), "lift", q*q*V1**3+J**3*t1**2, q*q*V1**3+J**3*t1**2<2000000)
    F=1.17*(8.52/V1)**2+.36*((J-1)**-3+1/(2*(J-1)**2))
    print("   .179+C*F", .179+Cm*F+.000002, "<.245", .179+Cm*F+.000002<.245)
print("caseII", .357+.501*(26.7/(3.14*17))**2, 180**3+35**3*15**2, 8*2000003)
print("V0", 2/math.pi-.003-.010, "Vm", 2/(3*math.pi)+.003+.010, .196+.501*.227+1e-6, .623/2)
print("terms", 1.282*(26.7/(3.14*180))**2, .32*(35**-2+1/35))
# §1.1 closed forms vs direct sums
def c1(u):
    if abs(u)<1e-12: return .5
    if abs(abs(u)-1)<1e-12: return .25
    return abs(math.sin(math.pi*u))/(2*math.pi*abs(u*(1-u*u)))
def c2(u):
    if abs(abs(u)-.5)<1e-12: return .5
    return 2*abs(math.cos(math.pi*u))/(math.pi*abs(1-4*u*u))
mx1=mx2=0
for k in range(1,500):
    t=k/1000
    s1=sum(c1(i-t) for i in range(-20000,20001)); s2=sum(c2(i-t) for i in range(-20000,20001))
    f1=math.sin(math.pi*t)*(4-t+t*t)/(2*math.pi*t*(1-t*t)*(2-t)); f2=4*math.cos(math.pi*t)/(math.pi*(1-4*t*t))
    if k%100==1: print("t",t,"sum1",s1,"closed",f1,"sum2",s2,"closed",f2)
    mx1=max(mx1,s1); mx2=max(mx2,s2)
print("max sum1",mx1,"max sum2",mx2, 4/math.pi)
print("D:",1.16+.32*(60**-2+1/60), 4/math.pi+.32*(60**-2+1/60))
print("cost", .854*1.17*26.7**2/4000, .854*1.282*26.7**2/4000, (1+1/math.sqrt(2))/2)
# §2
print("some D>=", .373/7.508, .405/7.508, "8Pz", 8/(.29968*3.14*math.sqrt(.049)), "8.52:", 8/(3.14*.29968))
print("|t|<=17:", .127+1.65*(8.52/18)**2, sum(1/i/i for i in range(1,16)))
print("Q<=9 ends", .127+w[9], "Q<=8 mid", .095+w[8], "Q=9 end", .127+w[8])
print("sin", math.sin(2*math.pi*.3), math.sin(2*math.pi*.29968), (.96/(2*3.14*.29968))**2)
print("t16:", .127+.988*.265+sum(w[2*i-1]*(8.52/(16*i))**2 for i in range(2,8))+1e-6)
print("Q8:", .127+.501*(.81/(3.14*.29968))**2, math.sin(.3*math.pi))
# §2.3 sizes
print("budget", 345**2+9*21**2*49, 345**2*7+3*21*345*49)
# slope list: all ratios that are rational cubes
sl=[Fr(1,3),Fr(1),Fr(4,3),Fr(5,3),Fr(2),Fr(7,3),Fr(3),Fr(4),Fr(5),Fr(7)]
def iscube(fr):
    def ic(n):
        r=round(abs(n)**(1/3)); return any((r+e)**3==abs(n) for e in (-1,0,1))
    return ic(fr.numerator) and ic(fr.denominator)
bad=[(a,c) for a in sl for c in sl if a!=c and iscube(c/a)]
print("cube ratios among distinct slopes:", bad)
# table of end list
for Q in (2,4,6,8):
  for odd in (True,False):
    ts=[]
    for t in range(1,18):
      if t==16: continue
      if math.gcd(Q,t)!=math.gcd(Q,8): continue
      # exists Y (odd or 0 mod 8) with Q*Y = t mod 8 ? test exact mod 8P structure: mod 8 only, and mod 64 for stronger
      Ys=[1,3,5,7] if odd else [0]
      if any((Q*Y-t)%8==0 for Y in Ys): ts.append(t)
    ts2=[]
    for t in ts:
      Ys=range(1,512,2) if odd else range(0,512,8)
      # stronger: Q*y^3 = t mod 8 * (power of 2 dividing 8P) => only mod 8 since 8P has v2=3
      ts2.append(t)
    print("Q",Q,"odd" if odd else "even",ts)
# §3/§5
print("mean sin^16", math.comb(16,8)/4**8, 1.5+math.comb(16,8)/4**8, 1.698/2)
print("ord ratio", .0375*(.0747/2)*1414.2/2, "pert", .03749*(.0747/2-.0001)*1414/2, Fr(849,875), Fr(394930907,400000000))
for d in (.5994,.8): print("SR",d,(.79979-d/2)*(d/2-.15011))
for d in [x/10000 for x in range(5994,8001,1)]:
    if (.79979-d/2)*(d/2-.15011)<=.0747: print("SR FAIL",d)
print("rows", .06999*.399*.13*1414/2, .03999*.399*.20*1414/2)
for (J,R,S) in ((55,.28,.3998),(55,.41,.3998),(700,.1496,.3998)):
    N=2; print("M err", (N/(3.14*S*J))**2*0+ (2/(3.14*S*J*1))**2*0, "J",J,"term1",(2/(3.14*S*J))**2*1,"term2",4/(3.14**2*R*S*J**2))
print("lift55", 10*55**3, "700:", 3*700**2)
# §4 spans
for q,v,Hf in ((3,1,.07),(2,6,.04),(2,2,.0375)):
  for d in (.5994,.8):
    D=abs(v)*Hf; d0=max(0,(4-d*abs(v))/(2*q)+D+7*abs(v)/(2*q*2e6))+abs(v)/2e6
    span=max(2*D,d0+D); print("q",q,"v",v,"d",d,"|d0|<=",d0,"span",span)
print("sweep", (6+4*math.sqrt(2e6))/2e6, 32*math.sqrt(2e6)+58, .023*2e6)
print("2.1 fit", 2*(.5994*2e6-7)-324-2e6, "contradiction 4Q(e+8)-8c0 > c0(e+16) min", 4*1*9-8*(16000001/16000000), (16000001/16000000)*17)
