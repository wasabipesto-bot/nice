import sys
k,d,a,r=map(int,sys.argv[1:5]); b=1<<k; m=(b-2)//5
N=a*b**m+r; assert N%d==0
print(f"{N//d:x} {d*d}")
