# referee C: Lemma E bounds against endsC exact ends
import subprocess, sys, math
def isprime(n):
    if n < 2: return False
    i = 2
    while i*i <= n:
        if n % i == 0: return False
        i += 1
    return True
Ms = [p for p in range(1000, 4000) if isprime(p)][::8] + [3700001, 10819343, 44184959]
bad = 0; n = 0
for M in Ms:
    m = 3*M; E = -(-7*m//100)
    for x in (1, 2, 3, m-1, m-2, m-3):
        out = subprocess.run(['./endsC', 'one', str(M), str(x)], capture_output=True, text=True).stdout.split()
        J, K = int(out[2]), int(out[4]); n += 1
        bJ, bK = {1: (0, 7), 2: (1, 7), 3: (2, 7), m-1: (1, 7),
                  m-2: (2*math.sqrt((m-3)/2)+2, 4*math.sqrt((m+3)/2)+4),
                  m-3: (3*math.sqrt(4*m/27)+8, 6*math.sqrt(4*m/27+2)+3)}[x]
        exact = x in (1, 2, 3, m-1)
        okK = (K == 7) if exact else (K <= bK)
        okJ = (J == bJ) if x == 1 else (J <= bJ)
        if not (okJ and okK and J <= E-1 and K <= E-1 or (m < 3*10**4 and okJ and okK)):
            bad += 1; print('BAD', M, x, J, K, bJ, bK, E)
print('lemmaE tested', n, 'digit pairs on', len(Ms), 'primes; bad', bad)
