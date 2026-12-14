# Advisor section 6: k=15 support counts |R|,|W|,|V| (predicted 4864, 9727, 16579) and the interval bound (~0.71).
p=(1<<15)-1; b=p+1; E=(b+3)//5-3
R={x*x%p for x in range(p)}; W=R|{(-x)%p for x in R}; V=W|{(x+1)%p for x in W}
print(len(R),len(W),len(V))
mask=[int(x in V) for x in range(p)]; m2=mask+mask
cur=sum(m2[:E]); mn=cur
for j in range(1,p):
    cur+=m2[j+E-1]-m2[j-1]; mn=min(mn,cur)
print("min overlap",mn,"bound",(len(V)+2*(E-mn))/b)
