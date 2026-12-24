"""Referee's own tests of C4-REFUTE Lemma B1/Cor. B2, Theorem B3 (adversarial T, worst-case count over all
choices along a random path), Lemma W1 (both lines, L even), the smoothness bound of section 5.3 (with and
without b^h | x for the conclusion W(x,y+1) != W(x,y)), and the alphabet/entropy arithmetic of Prop. Q'.
Uses the referee's transcription only.  Usage: python3 -I lemmas_check.py SEED"""
import sys, os, random, math
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'c4a-ref'))
import ref_pinned as R
rng = random.Random(int(sys.argv[1]))
gcd = math.gcd

# B1 / B2
bad = cases = 0
for b in range(3, 40):
    for i in (1, 2, 3):
        for _ in range(30):
            Y = rng.randrange(b ** i); y0 = Y % b
            if gcd(y0, b) != 1: continue
            c, cp = R.dig(b, Y * Y, i), R.dig(b, Y ** 3, i)
            pts = set()
            for t in range(b):
                y = Y + t * b ** i
                sg, kp = R.dig(b, y * y, i), R.dig(b, y ** 3, i)
                if (sg - c - 2 * y0 * t) % b or (kp - cp - 3 * y0 * y0 * t) % b: bad += 1
                pts.add((sg, kp))
            line = {(sg, kp) for sg in range(b) for kp in range(b) if (3 * y0 * (sg - c) - 2 * (kp - cp)) % b == 0}
            if pts != line: bad += 1
            cases += 1
print(f"B1/B2: cases={cases} violations={bad}")

# B3: T chosen to be the largest allowed, adversarially placed on the most-hit digits is not attempted; random T
bad = runs = steps = 0; minslack = 10 ** 9
for b in list(range(7, 70)) + [97, 101, 128, 131]:
    L = R.root_len(b); s = L // 2
    if s < 1: continue
    g2, g3 = gcd(2, b), gcd(3, b)
    for _ in range(10):
        units = [y for y in range(1, b) if gcd(y, b) == 1 and (y * y) % b != (y ** 3) % b]
        if not units: break
        y0 = rng.choice(units); g = gcd(3 * y0 - 2, b)
        others = [d for d in range(b) if d not in ((y0 * y0) % b, (y0 ** 3) % b)]
        # largest |T| with a_{s-1} >= 1
        tmax = (b - g - 1) // (g2 + g3) - 2 * (s - 1)
        if tmax < 0: continue
        T = set(rng.sample(others, min(tmax, len(others))))
        y = y0; used = {(y0 * y0) % b, (y0 ** 3) % b}
        ok = True
        for i in range(1, s):
            a_i = b - (g2 + g3) * (len(T) + 2 * i) - g
            q = []
            for t in range(b):
                yy = y + t * b ** i
                sg, kp = R.dig(b, yy * yy, i), R.dig(b, yy ** 3, i)
                if sg != kp and sg not in T and kp not in T and sg not in used and kp not in used:
                    q.append((t, sg, kp))
            steps += 1
            minslack = min(minslack, len(q) - a_i)
            if len(q) < a_i or not q: bad += 1; ok = False; break
            t, sg, kp = rng.choice(q); y += t * b ** i; used |= {sg, kp}
        if ok:
            E = R.low_digits(b, y * y, s) + R.low_digits(b, y ** 3, s)
            if not (R.nodup(E) and not (set(E) & T)): bad += 1
        runs += 1
print(f"B3: runs={runs} steps={steps} violations={bad} min(qualifying - a_i)={minslack}")

# W1 (L even) and smoothness bound
bad1 = bad2 = n1 = 0
for b in range(7, 130):
    L = R.root_len(b); s = L // 2
    if L % 2: continue
    B = b ** s; U = b ** (L - s)
    for _ in range(40):
        x = rng.randrange(U); y = rng.randrange(B); P = rng.randrange(U)
        W = lambda x, y: ((x * B + y) ** 3 // b ** L) % B
        if W(x, y) != (3 * x * x * y + (3 * x * y * y * B + y ** 3) // B ** 2) % B: bad1 += 1
        diff = (W(x + P, y) - W(x, y) - 3 * y * P * (2 * x + P) - (3 * P * y * y) // B) % B
        if diff not in (0, 1): bad1 += 1
        n1 += 1
smooth_bad = smooth_n = noncor = noncor_n = 0
for b in range(17, 200):
    L = R.root_len(b); s = L // 2; e = L - 2 * s; h = (s + e + 1) // 2
    B = b ** s; U = b ** (L - s); N = U * B * B
    if b > B // 6 - 2: continue
    for _ in range(30):
        y = rng.randint(b, B // 6 - 2)
        x = rng.randrange(U // b, U)
        dlt_num = 3 * x * (2 * y + 1) * B + 3 * y * y + 3 * y + 1  # psi difference * N
        if not (6 * N < B * dlt_num and B * dlt_num < (6 * y + 6) * N and (6 * y + 6) <= B - 6): smooth_bad += 1
        smooth_n += 1
        W = lambda x, y: ((x * B + y) ** 3 // b ** L) % B
        xh = rng.randrange(-(-(U // b) // b ** h), (U - 1) // b ** h + 1) * b ** h
        if xh >= U // b:
            noncor_n += 1
            if W(xh, y + 1) == W(xh, y): noncor += 1
print(f"W1: triples={n1} violations={bad1}")
print(f"smoothness bound: cases={smooth_n} violations={smooth_bad}; W(x,y+1)==W(x,y) with b^h|x: {noncor} of {noncor_n}")
# without b^h | x: does W(x,y+1) == W(x,y) ever happen? (the claim's conclusion needs b^h | x)
eq = tot = 0
for b in (17, 20, 30, 40):
    L = R.root_len(b); s = L // 2; B = b ** s; U = b ** (L - s)
    W = lambda x, y: ((x * B + y) ** 3 // b ** L) % B
    for _ in range(20000):
        x = rng.randrange(U // b, U); y = rng.randint(b, max(b, B // 6 - 2))
        tot += 1; eq += W(x, y + 1) == W(x, y)
print(f"general x (no b^h | x): W(x,y+1)==W(x,y) in {eq} of {tot} random cases at b=17,20,30,40")

# Q' arithmetic
H = lambda p: -p * math.log2(p) - (1 - p) * math.log2(1 - p)
print(f"Q': H(1/5)={H(0.2):.6f}; worst b-bound over d<=2000: min_d [(d-1.2)/0.72193 - (1.385d-2)] = "
      f"{min((d - 1.2) / 0.72193 - (1.385 * d - 2) for d in range(1, 2001)):.4f}")
for b in range(7, 400):
    m = (b + 3) // 5
    lhs = sum(math.comb(b, k) for k in range(m + 1))
    if math.log2(lhs) > 0.72193 * b + 1.2 + 1e-9: print("entropy bound fails at", b)
print("Q' entropy bound checked for b=7..399")
