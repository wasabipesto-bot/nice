# Exact helpers: base b = 2^k digit counts of n^2, n^3; membership in I_b.
def L_of(b): return (b+3)//5
def nlen(x,k): return (x.bit_length()+k-1)//k
def in_Ib(n,k): return nlen(n*n,k)+nlen(n**3,k)==(1<<k)
def digits(x,k):
    s=bin(x)[2:]; r=(-len(s))%k; s='0'*r+s
    return [int(s[i:i+k],2) for i in range(0,len(s),k)][::-1]  # low digit first
def D(n,k):
    return len(set(digits(n*n,k))|set(digits(n**3,k)))
if __name__=="__main__":
    for k,H,t in ((13,124230,5545483),(17,1532487,4263062540)):
        b=1<<k; E=L_of(b)-2; n=H*b**E+(b**E-1)//(b-1)+t
        print(k,in_Ib(n,k),D(n,k))
