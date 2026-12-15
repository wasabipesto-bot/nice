# list test digits for base 4P+1 (P = argv[1])
import sys
sys.path.insert(0, '.')
P = int(sys.argv[1]); m = 4*P
from ends import is_prime
assert is_prime(P) and P % 3 == 1
g = 2
while pow(g, (P-1)//3, P) == 1: g += 1
w = pow(g, (P-1)//3, P)
roots1 = [1, w, w*w % P]
cls5 = []
for r in roots1:
    for eps in (1, -1):
        rr = r if eps == 1 else P - r
        h = rr if rr % 2 == 0 else rr + P
        assert pow(h, 3, P) == eps % P and h % 2 == 0 and 0 < h < 2*P
        cls5.append(2*h)
def crt4(xP, x4):  # x = xP mod P, x4 mod 4
    for t in range(4):
        x = xP + t*P
        if x % 4 == x4: return x
odd = []
for r in roots1[1:]:           # class II, tau = +-1, x != +-1
    odd.append(crt4(r, 1)); odd.append(crt4(P - r, 3))
for r in roots1:               # class I, q = 1: x^3 = 2PA + tau, A odd, tau = +-1: x = tau+2 mod 4
    odd.append(crt4(r, 3)); odd.append(crt4(P - r, 1))
odd += [1, m-1, 3, m-3]
print('cls5', ','.join(map(str, cls5)))
print('even_other', ','.join(map(str, [m-2, 2])))
print('odd', ','.join(map(str, sorted(set(odd)))))
