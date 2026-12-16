import sys, random; sys.path.insert(0,'.')
from rbz import is_prime
random.seed(1616)
def np_(n):
    while not is_prime(n): n+=1
    return n
out=[]
for G in (3,4,8,9,7,12,16,18,24,27,36,21,28,48,54,72):
    for P0 in (2003, 20011, 60013, 150001):
        P=np_(P0 + random.randint(0,500))
        if G*P<=2_000_000: out.append((G*P,f'{G}P'))
# heavy cut-offs: 2^e*H, H odd just above 2177 / 21510; 3^f*W, W just above 2688 / 10560 / 15973; 2^e 3^f H
def odd_above(t,k):
    r=[]; h=t+1
    while len(r)<k:
        if h%2: r.append(h)
        h+=1
    return r
for H in odd_above(2177,4)+odd_above(21510,2)+[2177,2175]:
    for e in (4,5,6,8,9):
        if 2**e*H<=2_000_000: out.append((2**e*H,f'2^{e}*{H}'))
for W in [w for w in range(2685,2700) if w%3][:6]+[w for w in range(10558,10575) if w%3][:6]+[15975,15977,31888]:
    for f in (2,3,4,5):
        if 3**f*W<=2_000_000: out.append((3**f*W,f'3^{f}*{W}'))
for H in [h for h in range(2689,2720) if h%6 in (1,5)][:5]+[h for h in range(16047,16070) if h%6 in (1,5)][:2]:
    for e,f in ((2,2),(3,2),(2,3),(4,2),(0,3),(2,4)):
        if 2**e*3**f*H<=2_000_000: out.append((2**e*3**f*H,f'2^{e}3^{f}*{H}'))
# semiprime cofactors
for G in (3,4,8,9,1,12):
    for _ in range(3):
        a=np_(random.randint(100,900)); c=np_(random.randint(100,1500))
        if G*a*c<=2_000_000: out.append((G*a*c,f'{G}*{a}*{c}'))
# pure smooth
for e in range(12,21): out.append((2**e,f'2^{e}'))
for e in range(9,14): out.append((3**e,f'3^{e}'))
for e,f in ((10,4),(12,5),(8,7),(14,3)):
    if 2**e*3**f<=2_000_000: out.append((2**e*3**f,f'2^{e}3^{f}'))
out=[o for o in out if o[0]%5 and o[0]%4!=2]
for m,t in out: print(m,t)
