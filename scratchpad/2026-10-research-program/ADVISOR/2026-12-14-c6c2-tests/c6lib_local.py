def iroot5(x):
    lo,hi=0,1
    while hi**5<=x: hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**5<=x: lo=m
        else: hi=m
    return lo
def nlen(x,k): return (x.bit_length()+k-1)//k
def digits(x,k):
    s=bin(x)[2:]; r=(-len(s))%k; s='0'*r+s
    return [int(s[i:i+k],2) for i in range(0,len(s),k)][::-1]  # low digit first
