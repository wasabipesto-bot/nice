# t2_lift.py -- second referee of S2L-A1: Lemma 11 (two-lift inequality, lift sum), Lemma 12 (sigma for phased
# masks), the Dirichlet average of Step 5, with mutants. Own program, pure Python.
import cmath, math, random
from fractions import Fraction as Fr

TAU = 2 * math.pi
random.seed(20270101)

def phi(f, x):
    b = len(f)
    return sum(f[z] * cmath.exp(-1j * TAU * x * z) for z in range(b)) / b

def phased(b, beta, xi=1.0):
    return [xi * cmath.exp(1j * TAU * beta * z) for z in range(b)]

def phased_abs(b, y):
    # |phi(x)| for a phased mask, y = beta - x
    s = math.sin(math.pi * y)
    if abs(s) < 1e-15:
        return 1.0
    return abs(math.sin(math.pi * b * y) / (b * s))

out = []

# (1) general masks: max_f |phi(x)| + |phi(x+1/2)| = sqrt 2 exactly (optimal f computed), random f below
worst_rand = 0.0; att = 0.0
for b in range(2, 42, 2):
    for xi in range(50):
        x = random.random()
        for _ in range(20):
            f = [cmath.exp(1j * TAU * random.random()) * random.random() ** 0.2 for _ in range(b)]
            worst_rand = max(worst_rand, abs(phi(f, x)) + abs(phi(f, x + 0.5)))
        # optimum: max over psi of sum_z |u_z + e^{i psi} v_z|, attained by f_z = conj phase
        for psi in (math.pi / 2,):
            f = []
            for z in range(b):
                u = cmath.exp(-1j * TAU * x * z); v = cmath.exp(-1j * TAU * (x + 0.5) * z) * cmath.exp(1j * psi)
                w_ = u + v
                f.append((w_.conjugate() / abs(w_)) if abs(w_) > 1e-12 else 1.0)
            att = max(att, abs(phi(f, x)) + abs(phi(f, x + 0.5)))
out.append(f"L11 general masks, b even <= 40: random f max {worst_rand:.6f}; constructed f attains {att:.12f} (sqrt2 = {math.sqrt(2):.12f})")

# (2) phased: |phi(x)| + |phi(x+1/2)| <= 1 + sqrt2/b, over a fine grid of y = beta - x
worst = 0.0; warg = None
for b in list(range(2, 102, 2)) + [1000, 4000]:
    N = 20000
    for i in range(N + 1):
        y = i / N * 0.5
        s = phased_abs(b, y) + phased_abs(b, y - 0.5)
        r = s / (1 + math.sqrt(2) / b)
        if r > worst:
            worst = r; warg = (b, y)
out.append(f"L11 phased: max (|phi(x)|+|phi(x+1/2)|)/(1+sqrt2/b) over b even <= 100, 1000, 4000, 20001 points of [0,1/2]: {worst:.6f} at (b,y)={warg}")

# (3) lift sum, exhaustive over X_0 at small depth, mixed masks; and the mutant c = 1 + sqrt2/b for non-phased masks
def lift_check(b, d, theta, w, masks, cs):
    u = (b ** w * theta) % 1
    X0 = [(u + Fr(a, 2 ** d)) % 1 for a in range(2 ** d)]
    worst = 0.0
    for j in range(0, d + 3):
        groups = {}
        for x in X0:
            y = (b ** j * x) % 1
            val = 1.0
            for i in range(j):
                val *= abs(phi(masks[i], float((b ** i * x) % 1)))
            groups[y] = groups.get(y, 0.0) + val
        bound = 1.0
        for i in range(min(j, d)):
            bound *= cs[i]
        worst = max(worst, max(groups.values()) / bound)
    return worst

worst_ok = 0.0; worst_mut = 0.0; cases = 0
for b in (6, 10, 14):
    for d in range(1, 7):
        for theta in (Fr(0), Fr(1, 3) if b % 3 else Fr(1, 7), Fr(2, 9) if b % 3 else Fr(3, 11)):
            for trial in range(3):
                masks = []; cs = []; csm = []
                for i in range(d + 2):
                    if random.random() < 0.5:
                        masks.append(phased(b, random.random(), cmath.exp(1j * random.random())))
                        cs.append(1 + math.sqrt(2) / b); csm.append(1 + math.sqrt(2) / b)
                    else:
                        # adversarial non-phased: f = sign pattern (+1 on even z, i on odd z) or random unimodular
                        if random.random() < 0.5:
                            masks.append([1 if z % 2 == 0 else 1j for z in range(b)])
                        else:
                            masks.append([cmath.exp(1j * TAU * random.random()) for _ in range(b)])
                        cs.append(math.sqrt(2)); csm.append(1 + math.sqrt(2) / b)
                worst_ok = max(worst_ok, lift_check(b, d, theta, 1, masks, cs))
                worst_mut = max(worst_mut, lift_check(b, d, theta, 1, masks, csm))
                cases += 1
out.append(f"L11 lift sum: {cases} cases (b in 6,10,14; d <= 6; w = 1; theta in 0 and two odd fractions; j <= d+2; all y): max fibre sum / prod c = {worst_ok:.6f}")
out.append(f"L11 MUTANT c = 1 + sqrt2/b for the non-phased masks too: max ratio = {worst_mut:.6f} (> 1 means the mutant fails)")

# (4) Lemma 12: sigma = sum over the b digit intervals of sup |phi| <= 4 + ln b for phased masks (sampled sup)
worst = 0.0; warg = None
for b in list(range(2, 66, 2)) + [100, 250]:
    for t in range(40):
        beta = random.random() if t else 0.0
        sig = 0.0
        for c in range(b):
            s = 0.0
            K = 60
            for k in range(K + 1):
                x = (c + k / K) / b
                s = max(s, phased_abs(b, beta - x))
            sig += s
        r = sig / (4 + math.log(b))
        if r > worst:
            worst = r; warg = (b, round(beta, 4), round(sig, 3))
out.append(f"L12 phased sigma/(4+ln b), b even <= 64, 100, 250, 40 betas each, sup sampled at 61 points per interval: max {worst:.4f} at (b,beta,sigma)={warg}")

# (5) Step 5: average over N = b^v equally spaced z of min(2B+1, 1/(2||y - z/N||)) <= 3 + ln(2B+2) when 2B+2 <= N
def dir_avg(y, B, N):
    s = 0.0
    for z in range(N):
        t = (y - z / N) % 1
        t = min(t, 1 - t)
        s += min(2 * B + 1, 1 / (2 * t) if t > 0 else 1e300)
    return s / N

def dir_exact_avg(y, lam0, B, N):
    # the actual modulus |sum_{lambda in (lam0 + Z) cap [-B, B]} e(lambda (y - z/N))| averaged over z
    lams = [lam0 + k for k in range(-int(B) - 2, int(B) + 3) if abs(lam0 + k) <= B]
    s = 0.0
    for z in range(N):
        t = y - z / N
        s += abs(sum(cmath.exp(1j * TAU * l * t) for l in lams))
    return s / N

worst = 0.0; warg = None; worst_ex = 0.0
for B in (1, 2, 3, 5, 8, 20, 50):
    for N in sorted(set([2 * B + 2, 2 * B + 3, 3 * B, 4 * B + 7, 200])):
        if N < 2 * B + 2:
            continue
        for i in range(60):
            y = random.random()
            a = dir_avg(y, B, N)
            r = a / (3 + math.log(2 * B + 2))
            if r > worst:
                worst = r; warg = (B, N, round(y, 4))
            if i < 6 and N <= 200:
                ex = dir_exact_avg(y, random.random() - 0.5, B, N)
                worst_ex = max(worst_ex, ex / (3 + math.log(2 * B + 2)))
out.append(f"Step 5 Dirichlet average / (3+ln(2B+2)), 2B+2 <= N: majorant max {worst:.4f} at (B,N,y)={warg}; exact kernel with a non-integer offset max {worst_ex:.4f}")
# mutant: N much smaller than 2B+2 (condition (b6) first half dropped)
mut = max(dir_avg(random.random() * 0 + 0.0, B, 2) / (3 + math.log(2 * B + 2)) for B in (50, 500, 5000))
out.append(f"Step 5 MUTANT N = 2 < 2B+2, y = 0: average / (3+ln(2B+2)) = {mut:.2f} (> 1: the condition is needed)")

print("\n".join(out))
