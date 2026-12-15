# check the explicit collisions of PROOF.md §3.3 for x = 1 and x = m-1 (my code)
import sys
sys.path.insert(0, sys.argv[1])
from ends import is_prime
def D(x, m, k):
    b = m+1; M3 = m**3; N = (x**3*((k*(k-1)//2)*m*m + k*m + 1)) % M3; return b*N // M3
def ylow(x, m, p):
    s = x*x % m; q2 = x*x//m; N = ((p+1)*s - q2 - 1) % m; return N + (N >= s)
def yhigh(x, m, p):
    s = x*x % m; q2 = x*x//m; N = (q2 + (p-1)*s) % m; return N + (N + s >= m)
for P in (36000007, 36000059, 40000003, 1000000007):
    assert is_prime(P); m = 4*P
    r1 = (D(1, m, -3), ylow(1, m, 5), D(1, m, 2), yhigh(1, m, 2))
    x = m-1; r2 = (D(x, m, 3), D(x, m, 4))
    j = 1
    g = lambda j: (-j-1)*(-j-2)//2 + 3*j + 6
    while g(j) < .95*m: j += 1
    v = D(x, m, -j-1); p = v - 3
    print(P, 'x=1 (D(-3),y5,D(2),y2) =', r1, '| x=m-1 D(3),D(4) =', r2, '| low j =', j, 'D/m =', round(v/m, 4), 'y_p == D:', ylow(x, m, p) == v, 'j <= ceil(2 sqrt m):', j <= int((4*m)**.5) + 1)
