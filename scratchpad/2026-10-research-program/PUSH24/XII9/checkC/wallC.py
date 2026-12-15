# Referee C: test Theorem W (walls) on exact cube-digit sequences, small M.
import sys, math, random
def isprime(n):
    if n < 2: return False
    i = 2
    while i*i <= n:
        if n % i == 0: return False
        i += 1
    return True
def longest_distinct(vals):
    last = {}; best = 0; start = 0
    for i, v in enumerate(vals):
        if v in last and last[v] >= start: start = last[v] + 1
        last[v] = i
        best = max(best, i - start + 1)
    return best
G = int(sys.argv[1]); Ms = [int(a) for a in sys.argv[2].split(',')]; span = int(sys.argv[3])
worst = 0
perq = {}
for M in Ms:
    assert isprime(M) and M % 2 and G % 2 and G >= 3
    m = G*M; b = m + 1; m3 = m**3
    cnt = 0
    for x in range(1, m):
        if x % M == 0: continue
        X = x**3
        # smallest odd q, |tau| with qX = Pm + tau, tau = qX mod m centered, M ∤ tau, hypothesis
        best = None
        for q in range(1, 30, 2):
            tau = (q*X) % m
            if tau > m//2: tau -= m
            if tau == 0 or tau % M == 0: continue
            if M >= 100*G*q*abs(tau):
                bnd = M/2 + 1 + G*q*(6 + math.sqrt(2*M/(G*q*abs(tau))))
                if best is None or bnd < best[0]: best = (bnd, q, tau)
        if best is None: continue
        vals = []
        for k in range(-span*m, span*m):
            N = (X*(k*(k-1)//2)*m*m + X*k*m + X) % m3
            vals.append((b*N)//m3)
        n = longest_distinct(vals)
        r = n/best[0]; cnt += 1
        perq[best[1]] = max(perq.get(best[1], (0,0)), (r, 1))[:1] + (perq.get(best[1], (0,0))[1] + 1,)
        if r > worst: worst = r; print("M", M, "x", x, "q,tau", best[1:], "run", n, "bound %.1f" % best[0], "ratio %.4f" % r, flush=True)
        if r >= 1: print("VIOLATION", M, x)
    print("M", M, "digits tested", cnt)
print("worst ratio %.4f" % worst)
print("per q (max ratio, count):", perq)
