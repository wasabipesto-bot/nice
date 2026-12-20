# brute force over every n whose n^2,n^3 digit total is b, bases 2..B: Dan's Nice literally (digits of n^2 ++ n^3 a perm of range b)
import sys
def digits(b,n):
    d=[]
    while n: d.append(n%b); n//=b
    return d
B=int(sys.argv[1])
for b in range(2,B+1):
    nice=[]; n=1
    while True:
        w=digits(b,n*n)+digits(b,n**3)
        if len(digits(b,n*n))+ (3*len(digits(b,n))-2) > b: break  # n^3 has >= 3l-2 digits
        if len(w)==b and sorted(w)==list(range(b)): nice.append(n)
        n+=1
    m=b-1
    excl = (m%5==0) or (m%4==2)
    tworun=[]
    for n in nice:
        d=digits(b,n)  # LSB first
        # Dan: digits = replicate v c ++ replicate u a, u,v>=1, a!=c, a!=0
        for v in range(1,len(d)):
            c=d[0]; a=d[-1]
            if d[:v]==[c]*v and d[v:]==[a]*(len(d)-v) and a!=c and a!=0: tworun.append(n)
    flag = ('PROPV-VIOLATION' if excl and nice else '')
    print(b, 'excluded' if excl else '', 'nice', len(nice), 'tworun', tworun, flag)
