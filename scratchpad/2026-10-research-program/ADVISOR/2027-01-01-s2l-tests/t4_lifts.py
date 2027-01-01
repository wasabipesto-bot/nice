"""Turn 2 test of the dyadic-lift lemma (21) and its sum (22): for x = theta + a/2^j, a mod 2^j (all a give the same
b^j x mod 1), sum_a prod_{i<j} K_i(b^i x) <= (1 + sqrt2/b)^(j-r) * 2^(r/2), r = number of arbitrary masks.
Phased masks: random beta_i per position (different characters allowed), plus adversarial beta_i chosen so that one
particular a has every atom = 1; arbitrary masks: random complex |g| <= 1. Standard library, one thread."""
import cmath, math, random, sys
random.seed(7)
def atom(g, x, b):
    return abs(sum(g[z]*cmath.exp(-2j*math.pi*x*z) for z in range(b)))/b
def run(b, j, r, mode):
    theta = random.random()
    masks = []
    a0 = random.randrange(1 << j)
    for i in range(j):
        if i < r:
            masks.append([random.random()*cmath.exp(2j*math.pi*random.random()) for _ in range(b)])
        else:
            beta = random.random() if mode == "rand" else (b**i*(theta + a0/2**j)) % 1
            masks.append([cmath.exp(2j*math.pi*beta*z) for z in range(b)])
    tot = 0.0
    for a in range(1 << j):
        x = theta + a/2**j; p = 1.0
        for i in range(j):
            p *= atom(masks[i], (b**i*x) % 1, b)
        tot += p
    return tot, (1 + math.sqrt(2)/b)**(j - r)*2**(r/2)
b = int(sys.argv[1])
for j in (6, 8, 10):
    for r in (0, 1, 3):
        for mode in ("rand", "adv"):
            tot, bd = run(b, j, r, mode)
            print("b %d j %2d r %d %-4s sum %.4f bound %.4f %s" % (b, j, r, mode, tot, bd, "OK" if tot <= bd + 1e-9 else "VIOLATED"))
