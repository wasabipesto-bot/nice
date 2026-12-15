import sys
sys.path.insert(0, '.')
from cls import isprime, klass
G = 3; M = 121024; got = 0; mind = None; npairs = 0
while got < 40:
    M += 1
    if M % 3 != 1 or not isprime(M): continue
    got += 1; m = 3*M; K = sorted(klass(3, M))
    for a in K:
        for c in K:
            if a == c or a + c == m: continue
            npairs += 1
            for X in (3*a*c*c-2*c**3, 3*a*a*c-2*a**3):
                for j in range(1, 6):
                    r = (j*X) % (9*M); d = min(r, 9*M-r); mind = d if mind is None else min(mind, d)
print("Lemma A G=3: 40 primes = 1 mod 3 above 121024, %d generic pairs, least d_j = %s (h_3 = 360)" % (npairs, mind))
