# Referee C (pr104): choose the control moduli (primes by trial division) and print their factorisations.
def isp(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def nextp(n):
    while not isp(n): n += 1
    return n
def fac(n):
    f = []; i = 2
    while i * i <= n:
        while n % i == 0: f.append(i); n //= i
        i += 1
    if n > 1: f.append(n)
    return f
M = 16_000_000
P = nextp(M // 63 + 1)
cands = {
  "A 63P (9*7*P)": 63 * P,
  "B 3*P*P' balanced": 3 * 2309 * 2311,
  "C 56P (8*7*P)": 56 * nextp(M // 56 + 1),
  "D 2^17*143": 2**17 * 143,
}
for k, m in cands.items():
    print(k, m, fac(m), m % 5, m % 4, m > M)
