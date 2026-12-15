# referee C: choose the sample of primes M (seeded), and regenerate some exceptional primes from q^2 nu^3 - r^3 tau^2
import random
def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d = n-1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True
def nextp(n):
    while not isprime(n): n += 1
    return n
def prevp(n):
    while not isprime(n): n -= 1
    return n
rng = random.Random(20261215)
A = [nextp(3700000), prevp(10819335)] + [prevp(t-1) for t in (7875024, 7209225, 5461959, 7093566, 4920412)] + [nextp(t) for t in (7875024,)]
A += sorted(nextp(rng.randrange(3700000, 10819336)) for _ in range(44))
thr = [13462067, 15909335, 23376453, 28974204, 37509678, 40438505, 44184955, 40292185, 27908346, 23825265, 18214206, 16286252, 13562574, 12610727, 11272682]
Bp = [nextp(10819336), prevp(44184954)] + [prevp(t-1) for t in thr]
Bp += sorted(nextp(rng.randrange(10819336, 44184955)) for _ in range(20))
C = [nextp(44184955), nextp(50000000), nextp(70000000), nextp(100000000)]
P = {1:2085,2:1619,3:1405,4:994,5:510,6:290,7:230,8:174,9:143,10:121,11:102,12:91,13:79,14:72,15:64,16:59,17:54,18:50,19:46,20:43,21:40,22:38,23:36,24:34}
X = set()
tries = 0
while len(X) < 14 and tries < 200000:
    tries += 1
    q = rng.choice((1, 2)); tau = rng.choice([t for t in range(1, 51) if t % 3]); r = rng.randrange(1, 61)
    nu = rng.randrange(1, max(P.get(r, 100), 100)) * rng.choice((1, -1))
    N = abs(q*q*nu**3 - r**3*tau**2)
    if N == 0: continue
    for p in range(2, N//10819336 + 2):
        while N % p == 0: N //= p
        if N < 10819336: break
    if 10819336 <= N <= 120000000 and isprime(N): X.add(N)
print(' '.join(map(str, A)))
print(' '.join(map(str, Bp)))
print(' '.join(map(str, C)))
print(' '.join(map(str, sorted(X))))
