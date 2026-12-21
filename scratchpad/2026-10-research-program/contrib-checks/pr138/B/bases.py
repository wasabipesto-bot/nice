L=[(i,j,2**i*3**j) for i in range(3,60) for j in range(3,40) if 16000000<2**i*3**j<10**16]
L.sort(key=lambda t:t[2])
R=[t for t in L if t[0]<=10 or t[2]<10**9]
print(len(L),len(R),sum(36 if i==3 else 24 for i,j,m in L),sum(36 if i==3 else 24 for i,j,m in R))
print("smallest",L[:4]); print("largest",L[-2:])
print("i range",min(t[0] for t in L),max(t[0] for t in L))
