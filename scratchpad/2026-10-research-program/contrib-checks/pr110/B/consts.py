from decimal import Decimal as D, getcontext
getcontext().prec=40
l=lambda x: x.ln()
J=D(4)/5*l(D(4)/5)-D(2)/5*l(D(2)/5)-D(2)/5
tot=J+D(1)/5*l(D(1)/5)+D(2)/5*l(D(4)/5)
print("J=",J); print("exponent (12)=",tot)
x1=D(2)/5+D(2)/5*(1-(-D(1)/2).exp()); x2=x1+D(1)/5*(1-(-D(1)).exp())
print("occupancy ext",x1,"overall",x2)
# independent-model check of my FIRST.md split: middle, exterior outside M, 2s distinct inside U
c=D(1)/2; dist=D(4)/5*(-(1-c)*l(1-c)-c)
print("my split",D(1)/5*l(D(1)/5), D(4)/5*l(D(4)/5), dist, "sum", D(1)/5*l(D(1)/5)+D(4)/5*l(D(4)/5)+dist)
