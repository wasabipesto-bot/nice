# batch 2: shapes where residual digits exist (prime factors = 2 mod 3, so cubing is bijective mod them)
def isp(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def np2(n):  # next prime >= n with p = 2 mod 3
    while not (isp(n) and n % 3 == 2): n += 1
    return n
T = 16_000_000
L = []
def add(m, G, Q, t, tag, nr=4):
    assert m > T and m % 5 and m % 4 != 2 and m % 3 != 0 or G in (3, 9), (m, tag)
    assert m > T and m % 5 and m % 4 != 2, (m, tag)
    L.append(f"R {m} {G} {Q} {t} {nr} {100+len(L)} {tag}")
def bal(G, k=1):  # U = P*P' balanced, both = 2 mod 3, G*U > T, smallest such with P' the next
    P = np2(int((T / G) ** 0.5) - 60 * k)
    Pp = np2(P + 1)
    while G * P * Pp <= T: Pp = np2(Pp + 1)
    return P, Pp
for G, Q, t, row in ((3, 1, 6, "316"), (9, 4, 3, "943")):
    P, Pp = bal(G); add(G * P * Pp, G, Q, t, f"{row}_PxP'={P}x{Pp}")
    P, Pp = bal(G, 3); add(G * P * Pp, G, Q, t, f"{row}_PxP'={P}x{Pp}")
    P = np2(int((T / G) ** 0.5) + 1); add(G * P * P, G, Q, t, f"{row}_P^2={P}^2")
    P = np2(T // (11 * G) + 1); add(11 * G * P, G, Q, t, f"{row}_11P={P}")
    P = np2(T // (11 * 17 * G) + 1); add(11 * 17 * G * P, G, Q, t, f"{row}_11*17*P={P}")
    P = np2(T // (11 * 11 * G) + 1); add(121 * G * P, G, Q, t, f"{row}_11^2*P={P}")
    P = np2(int((T / G) ** (1 / 3)) + 1); add(G * P ** 3, G, Q, t, f"{row}_P^3={P}^3")
    P = np2(4001); Pp = np2(int(100_000_000 / G / P)); add(G * P * Pp, G, Q, t, f"{row}_1e8={P}x{Pp}")
    P = np2(T // G + 1); add(G * P, G, Q, t, f"{row}_EXC_{G}P={P}", 2)
# (4,1,6)
for j in (0, 1):
    c = 4 * 2 ** j
    P, Pp = bal(c); add(c * P * Pp, 4, 1, 6, f"416_j{j}_PxP'={P}x{Pp}")
    P = np2(int((T / c) ** 0.5) + 1); add(c * P * P, 4, 1, 6, f"416_j{j}_P^2={P}^2")
    P = np2(T // (11 * c) + 1); add(11 * c * P, 4, 1, 6, f"416_j{j}_11P={P}")
    P = np2(T // (11 * 17 * c) + 1); add(11 * 17 * c * P, 4, 1, 6, f"416_j{j}_11*17*P={P}")
    P = np2(T // c + 1); add(c * P, 4, 1, 6, f"416_EXC_{c}P={P}", 2)
for j in (2, 5, 10):
    c = 4 * 2 ** j
    P = np2(T // c + 1); add(c * P, 4, 1, 6, f"416_j{j}_U=P={P}")
    P = np2(T // (11 * c) + 1); add(11 * c * P, 4, 1, 6, f"416_j{j}_U=11P={P}")
for U in (449, 443, 451, 437, 461, 467, 419, 101, 89, 71, 61, 59, 53, 47, 41, 29, 23, 17, 11, 7):
    j = 0
    while 4 * 2 ** j * U <= T: j += 1
    add(4 * 2 ** j * U, 4, 1, 6, f"416_j{j}_H={U}")
    add(4 * 2 ** (j + 3) * U, 4, 1, 6, f"416_j{j+3}_H={U}", 2)
add(2 ** 24, 4, 1, 6, "416_EXC_2^24", 2)
add(2 ** 25, 4, 1, 6, "416_EXC_2^25", 2)
print("\n".join(L))
