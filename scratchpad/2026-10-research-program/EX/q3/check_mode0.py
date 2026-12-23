import cmath,sys
b,L,pos=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3])
lo,hi=b**(L-1),b**L
s=sum(cmath.exp(2j*cmath.pi*(((n*n//b**pos)%b)**2 % b)/b) for n in range(lo,hi))
print(abs(s)/(hi-lo))
