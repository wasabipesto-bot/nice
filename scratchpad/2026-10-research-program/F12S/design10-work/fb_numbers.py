# design-10 probe (ours, floating point, advisory): the scalar inequalities of four-bridge (c12_32) at the
# smallest base P = 4,000,037 (least prime >= 4e6) and at larger P; and of the even-digit constants of F.
from math import sin, pi, sqrt, ceil
def W(t):
    t=abs(t); return (2-t+sin(pi*t)/pi)/4 if t<=2 else 0.0
for P in (4000037, 10**7, 10**9):
    m=4*P; b=m+1
    E_odd=ceil(3*P/10)-150; T=(E_odd-5)//2
    print("P",P,"odd: T/P %.5f b/T %.3f" % (T/P, b/T))
    med=2*b*sqrt(m)/T**2; print("  median cost (P∤h) %.4f  <.357?" % med, med<.357)
    s2W=sum(2*W(j*P/b) for j in range(1,8)); print("  sum 2W(jP/b) j=1..7 %.4f <3.51?" % s2W, s2W<3.51)
    print("  .357+3.51*.04=%.4f <.5" % (.357+3.51*.04))
    tau=26.7*4**.75/(3.14*.2); print("  tau bound %.2f <121?" % tau, tau<121)
    c3a=.854*1.17*26.7**2/4000+8/b**3; c3b=.854*1.282*26.7**2/4000+8/b**3
    print("  (3): %.4f < .179? %s ; %.4f < .196? %s" % (c3a, c3a<.179, c3b, c3b<.196))
    ci=.179+.708*max(3.01*.025,.84*.086)+1e-6; print("  Case I: .245 < %.4f ? %s" % (ci, .245<ci))
    cii=.196+.501*.227+1e-6; print("  Case II: .3115 < %.4f ? %s (i.e. contradiction needs .623/2 >= ...)" % (cii, .623/2<cii))
    E_even=(P+1)//2+140; Te=(E_even-5)//2
    print("  even: T/P %.5f; median 2b*sqrt(P)/T^2 %.4f <.065?" % (Te/P, 2*b*sqrt(P)/Te**2), 2*b*sqrt(P)/Te**2<.065)
    print("  even (2.2): %.4f <.5, %.4f <.5" % (.065+(2.55/4)**2*(.92+.51/4+.11/9)+1e-6, .065+.51*.84+1e-6))
