import sys
sys.path.insert(0, '.')
from digits import isprime, admissible, factor
def nextp(n, cond=lambda p: True):
    while not (isprime(n) and cond(n)): n += 1
    return n
L = []
def add(tag, m): L.append((tag, m))
# 2P (m=18P) just above 16e6 and near 1e9, P = 1 and 2 mod 3
add("2P_lo_p2", 18*nextp(888_890, lambda p: p%3==2))
add("2P_lo_p1", 18*nextp(888_890, lambda p: p%3==1))
add("2P_hi", 18*nextp(55_000_000, lambda p: p%3==1))
# 3P (m=27P)
add("3P_lo", 27*nextp(592_593, lambda p: p%3==1))
add("3P_hi", 27*nextp(37_000_000))
# 4P, 8P, 6P, 12P, 16P as 2^i3^jP
add("4P", 36*nextp(444_445, lambda p: p%3==1))
add("6P", 54*nextp(296_297))
add("8P", 72*nextp(222_223, lambda p: p%3==1))
add("12P", 108*nextp(148_149))
add("9P_D9", 81*nextp(197_531, lambda p: p%3==1))   # m/9 = 9P
# P*P' balanced odd (D=1 branch, H just >= 1334)
p1 = nextp(1334, lambda p: p%3==1); p2 = nextp(p1+1, lambda p: p%3==1)
add("PPp_bal", 9*p1*p2)
add("PPp_bal_hi", 9*nextp(10_000, lambda p: p%3==1)*nextp(10_100, lambda p: p%3==1))
# large prime times small (odd): 9*7*P, 9*11*P
add("7P", 63*nextp(253_969, lambda p: p%3==1))
add("13P_hi", 117*nextp(8_000_000, lambda p: p%3==1))
# prime squares (w = 0 branch)
add("P2_lo", 9*nextp(1334, lambda p: p%3==1)**2)
add("P2_lo2", 9*nextp(1334, lambda p: p%3==2)**2)
add("P2_hi", 9*nextp(10_300, lambda p: p%3==1)**2)
add("P2x2", 18*nextp(943, lambda p: p%3==1)**2)  # even, P^2 with D=2 (main branch, H=P^2)
add("P3", 9*nextp(122, lambda p: p%3==1)**3)
# small-H branch: m = 9 * 2^i 3^j * H, H <= 1333
add("H7_2pow", 9*7*2**18)
add("H7_3pow", 9*7*3**12)
add("H7_mixed", 9*7*2**9*3**6)
add("H11_2pow", 9*11*2**18)
add("H13_6pow", 9*13*6**7)
add("H1331_2pow", 9*1331*2**11)
add("H1333_3pow", 9*1333*3**7)
add("H1327_2pow", 9*1327*2**11)
add("H49_2pow_hi", 9*49*2**21)
add("H61_2", 9*61*2**15)
add("H67_3", 9*67*3**10)
add("H7_2pow_hi", 9*7*2**24)
# H just above 1333: main branch with large D
add("H1361_2pow", 9*nextp(1334)*2**11)
# many small primes
add("many_odd", 9*7*11*13*17*19*23)
add("many_even", 9*8*7*11*13*17*19)
add("many_big", 9*2*7*7*11*13*17*19*23)
add("many_3", 9*3*7*11*13*17*19*23)

q1 = nextp(1334, lambda p: p%3==2); q2 = nextp(q1+1, lambda p: p%3==2)
add("PPp_bal_2", 9*q1*q2)
add("PPp_hi_2", 9*nextp(10_000, lambda p: p%3==2)*nextp(10_200, lambda p: p%3==2))
add("11P", 99*nextp(161_617, lambda p: p%3==2))
add("11P_hi", 99*nextp(10_000_000, lambda p: p%3==2))
add("many_odd2", 9*11*17*23*29*41)
add("P2_hi_2", 9*nextp(10_300, lambda p: p%3==2)**2)
add("bigP_smallp", 9*17*nextp(104_576, lambda p: p%3==2))
for tag, m in L:
    assert admissible(m), (tag, m)
    print(tag, m, "#", factor(m))
