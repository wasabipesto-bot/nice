# Referee B, N12.3 step (d'): for a prime r >= 5 and beta >= 1, over pairs (u,v) mod r^beta not both divisible by r,
# max over (u,v) of #{a mod r^beta : r^beta | a(2u+3va)} / r^beta, against 2 r^(-ceil(beta/2)).
import math
out = []
for r in (5, 7, 11, 13):
    for beta in (1, 2, 3):
        M = r**beta
        if M * M * M > 6_000_000: continue
        best = 0
        for u in range(M):
            for v in range(M):
                if u % r == 0 and v % r == 0: continue
                c = sum(1 for a in range(M) if (a * (2*u + 3*v*a)) % M == 0)
                if c > best: best = c
        bound = 2 * r**(-math.ceil(beta/2))
        out.append(f"r={r} beta={beta} max_ratio={best/M:.6f} bound={bound:.6f} {'ok' if best/M <= bound + 1e-12 else 'VIOLATED'}")
print("\n".join(out))
