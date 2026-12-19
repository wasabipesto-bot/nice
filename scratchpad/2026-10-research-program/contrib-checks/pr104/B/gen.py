# generate base list for b104 R mode: "R m G Q t nrand seed tag"
def isp(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def np_(n):  # next prime >= n, prime to 30 automatically if > 5
    while not isp(n): n += 1
    return n
def pp(n):   # previous prime <= n
    while not isp(n): n -= 1
    return n
def ok30(u): return u % 2 and u % 3 and u % 5
T = 16_000_000
L = []
def add(m, G, Q, t, tag, nr=4):
    assert m > T and m % 5 and m % 4 != 2, (m, tag)
    L.append(f"R {m} {G} {Q} {t} {nr} {len(L)+1} {tag}")
# (3,1,6): m = 3U
P = np_(2309); Pp = np_(P + 1)
while P * Pp * 3 <= T: Pp = np_(Pp + 1)
add(3 * P * Pp, 3, 1, 6, f"316_PxP'={P}x{Pp}")
P = np_(int((T / 3) ** 0.5) + 1); add(3 * P * P, 3, 1, 6, f"316_P^2={P}^2")
P = np_(T // 21 + 1); add(21 * P, 3, 1, 6, f"316_7P={P}")
P = np_(T // (3 * 77) + 1); add(3 * 77 * P, 3, 1, 6, f"316_7*11*P={P}")
P = np_(5477); Pp = np_(5477 * 1 + 1000); add(3 * P * Pp, 3, 1, 6, f"316_larger={P}x{Pp}")
P = np_(T // 3 + 1); add(3 * P, 3, 1, 6, f"316_EXC_3P={P}", 1)
# (9,4,3): m = 9U
P = np_(1327); Pp = np_(P + 1)
while P * Pp * 9 <= T: Pp = np_(Pp + 1)
add(9 * P * Pp, 9, 4, 3, f"943_PxP'={P}x{Pp}")
P = np_(int((T / 9) ** 0.5) + 1); add(9 * P * P, 9, 4, 3, f"943_P^2={P}^2")
P = np_(T // 63 + 1); add(63 * P, 9, 4, 3, f"943_7P={P}")
P = np_(T // 9 + 1); add(9 * P, 9, 4, 3, f"943_EXC_9P={P}", 1)
# (4,1,6): m = 4*2^j*U
P = np_(int((T / 4) ** 0.5) + 1); add(4 * P * P, 4, 1, 6, f"416_j0_P^2={P}^2")
P = np_(T // 28 + 1); add(28 * P, 4, 1, 6, f"416_j0_7P={P}")
P = np_(int((T / 8) ** 0.5) + 1); add(8 * P * P, 4, 1, 6, f"416_j1_P^2={P}^2")
P = np_(T // 56 + 1); add(56 * P, 4, 1, 6, f"416_j1_7P={P}")
P = np_(T // 16 + 1); add(16 * P, 4, 1, 6, f"416_j2_U=P={P}")
P = np_(T // 112 + 1); add(112 * P, 4, 1, 6, f"416_j2_U=7P={P}")
U = T // 128 + 1
while not ok30(U): U += 1
add(128 * U, 4, 1, 6, f"416_j5_U={U}")
U = T // 4096 + 1
while not ok30(U): U += 1
add(4096 * U, 4, 1, 6, f"416_j10_U={U}")
for U in (457, 451, 449, 443, 437, 61, 59, 49, 13, 11, 7):
    j = 0
    while 4 * 2 ** j * U <= T: j += 1
    add(4 * 2 ** j * U, 4, 1, 6, f"416_j{j}_H={U}")
P = np_(T // 4 + 1); add(4 * P, 4, 1, 6, f"416_EXC_4P={P}", 1)
P = np_(T // 8 + 1); add(8 * P, 4, 1, 6, f"416_EXC_8P={P}", 1)
add(2 ** 24, 4, 1, 6, "416_EXC_2^24", 1)
print("\n".join(L))
