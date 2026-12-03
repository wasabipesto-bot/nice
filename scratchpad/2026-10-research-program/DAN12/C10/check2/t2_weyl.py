# Propositions 4.4 / 4.5 at reachable M.
# Part 1 (4.4, main case, the proof's own intermediate constants, which are non-vacuous for gamma2 at M=20000, delta>=0.48):
#   if |S| >= delta M and M >= 1025 delta^-4, some q <= 64 delta^-2 has ||q g2|| <= 8192 delta^-6 M^-2 and
#   ||q g1|| <= 25768 delta^-7 M^-1.  Falsifier: an instance with min_q max(ratio2, ratio1) > 1.
# Part 2 (4.5 structure): stated constants are vacuous here (Q=1 branch: M < 2^35 delta^-12). We test the *structure*:
#   for cubics with |S| >= delta M, R(Q) := max(||Q g3|| M^3, ||Q g2|| M^2) minimised over Q <= Qmax.
#   Falsifier: a large sum (delta >= 0.2) with min_{Q<=Qmax} R(Q) of order M (i.e. no major-arc structure at all), or growth
#   of the needed (Q, R) far faster than a fixed power of 1/delta.
import cmath, math, random, sys
random.seed(7)
TAU = 2 * math.pi

def S2(g2, g1, M):
    s = 0j
    for m in range(M):
        s += cmath.exp(1j * TAU * ((g2 * m + g1) * m % 1.0))
    return s

def S3(g3, g2, g1, M):
    s = 0j
    for m in range(M):
        s += cmath.exp(1j * TAU * (((g3 * m + g2) * m + g1) * m % 1.0))
    return s

def nd(x):
    return abs(x - round(x))

out = []
def log(*a):
    print(*a)
    sys.stdout.flush()

# ---------- Part 1 ----------
M = 20000
worst = (0, None)
n_big = 0
for it in range(260):
    q0 = random.choice([1, 1, 2, 3, 4, 5, 7, 9, 16, 31, 64, 101, 257])
    a = random.randrange(q0)
    kind = random.random()
    if kind < 0.7:
        nu = random.uniform(-1, 1) * random.choice([0.1, 1, 3, 10, 30, 100]) / M ** 2
        g2 = a / q0 + nu
        c = random.randrange(q0)
        g1 = c / q0 + random.uniform(-1, 1) * random.choice([0, 0.3, 1, 3, 30]) / M
    else:
        g2 = random.random(); g1 = random.random()
    # for |S| it is cheaper to evaluate in pieces; direct loop is fine at M=20000
    s = abs(S2(g2, g1, M))
    delta = s / M
    if delta < 0.48:
        continue
    delta = min(delta, 1.0)
    assert M >= 1025 * delta ** -4
    n_big += 1
    best = None
    for q in range(1, int(64 / delta ** 2) + 1):
        r2 = nd(q * g2) / (8192 * delta ** -6 / M ** 2)
        r1 = nd(q * g1) / (25768 * delta ** -7 / M)
        r = max(r2, r1)
        if best is None or r < best[0]:
            best = (r, q, r2, r1)
    if best[0] > worst[0]:
        worst = (best[0], (q0, a, g2, g1, delta, best))
log('Part1 4.4: instances with delta>=0.48:', n_big, ' worst min_q max ratio =', worst)

# ---------- Part 2 ----------
def structure(g3, g2, M, Qmax):
    best = None
    for Q in range(1, Qmax + 1):
        R = max(nd(Q * g3) * M ** 3, nd(Q * g2) * M ** 2)
        if best is None or R < best[0]:
            best = (R, Q)
    return best

M3 = 3000
rows = []
cnt = 0
for it in range(500):
    typ = random.random()
    if typ < 0.6:  # planted major arc
        q0 = random.choice([1, 2, 3, 4, 5, 6, 7, 8, 9, 12, 13, 27])
        g3 = random.randrange(q0) / q0 + random.uniform(-1, 1) * random.choice([0.3, 1, 3, 10]) / M3 ** 3
        q2 = random.choice([1, q0, 2 * q0, 3])
        g2 = random.randrange(q2) / q2 + random.uniform(-1, 1) * random.choice([0.3, 1, 3, 10]) / M3 ** 2
        g1 = random.random() if random.random() < 0.3 else random.randrange(q0) / q0 + random.uniform(-1, 1) * 2 / M3
    elif typ < 0.8:  # shifted cube gamma (m - c)^3 with c real, gamma small
        t = random.uniform(-20, 20)
        c = random.uniform(-3 * M3, 3 * M3)
        gam = t / M3 ** 3
        g3, g2, g1 = gam, -3 * c * gam, 3 * c * c * gam
    else:  # random
        g3, g2, g1 = random.random(), random.random(), random.random()
    s = abs(S3(g3, g2, g1, M3)) / M3
    if s < 0.2:
        continue
    cnt += 1
    R, Q = structure(g3, g2, M3, 2000)
    rows.append((s, R, Q, typ))
rows.sort()
log('Part2 4.5 structure, M=%d: %d sums with delta>=0.2' % (M3, cnt))
worstR = max(rows, key=lambda r: r[1] * r[0] ** 8) if rows else None
log('  max R (=max(||Qg3||M^3,||Qg2||M^2) at best Q<=2000):', max(r[1] for r in rows) if rows else None)
log('  max R*delta^8:', worstR)
log('  max Q needed:', max(r[2] for r in rows) if rows else None)
# shifted-cube family: is R small (i.e. g2 ~ -3c g3 is near a rational at scale M^-2)? report its worst
sh = [r for r in rows if 0.6 <= r[3] < 0.8]
log('  shifted-cube family count', len(sh), ' max R', max((r[1] for r in sh), default=None))

# adversarial hill-climb: start at random coefficients, maximise |S| by coordinate search at scales 1/M^j, then examine
M4 = 800
hc = []
for start in range(14):
    g = [random.random(), random.random(), random.random()]  # g3, g2, g1
    cur = abs(S3(g[0], g[1], g[2], M4)) / M4
    for rnd in range(200):
        j = random.randrange(3)
        scale = [M4 ** -3, M4 ** -2, M4 ** -1][j] * random.choice([0.3, 1, 3, 10, 100])
        trial = list(g)
        trial[j] = (trial[j] + random.uniform(-1, 1) * scale) % 1.0
        v = abs(S3(trial[0], trial[1], trial[2], M4)) / M4
        if v > cur:
            g, cur = trial, v
    R, Q = structure(g[0], g[1], M4, 2000)
    hc.append((round(cur, 4), round(R, 2), Q))
log('hill-climb from random starts (M=%d): (delta reached, R, Q):' % M4, hc)
