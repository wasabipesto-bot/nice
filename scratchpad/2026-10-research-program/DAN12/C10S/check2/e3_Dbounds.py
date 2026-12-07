# Experiment 3: bounds on D(theta) = sin(pi b th)/(b sin(pi th)) used in Lemma U.
# (U1) log D <= -z2 (b^2-1) th^2 on 0<x<1 ; (U2) log D >= -z2 (b^2-1) th^2 - c4 x^4 on 0<x<=1/2
# (U3) D <= e^-0.4111 on [1/(2b), 1/b) ; (U4) |D| <= 1/2 on [1/b, 1/2].  Falsified by any violation.
import math, random
z2 = math.pi ** 2 / 6; z4 = math.pi ** 4 / 90; c4 = 2 * z4 / 3
random.seed(7)

def D(b, th):
    return math.sin(math.pi * b * th) / (b * math.sin(math.pi * th))

for b in (64, 65, 100, 128, 1000, 1024, 2 ** 14, 2 ** 17, 2 ** 20):
    xs = [10 ** (-3 + 3 * j / 4000) for j in range(4001)]  # 1e-3 .. 1
    xs = [x for x in xs if x < 1] + [1 - 10 ** -e for e in range(2, 9)]
    mU1 = -1e9; mU2 = 1e9; mU3 = 0; mU4 = 0
    for x in xs:
        th = x / b
        d = D(b, th)
        q = -z2 * (b * b - 1) * th * th
        mU1 = max(mU1, (math.log(d) - q) / (x ** 4))  # must be <= 0 (scaled by x^4)
        if x <= 0.5:
            mU2 = min(mU2, (math.log(d) - q + c4 * x ** 4) / x ** 4)  # must be >= 0
        if x >= 0.5:
            mU3 = max(mU3, d)
    # U4 on [1/b, 1/2]: dense near x in [1,4], random elsewhere, plus x=b/2
    ys = [1 + 3 * j / 30000 for j in range(30001)] + [random.uniform(1, b / 2) for _ in range(30000)] + [b / 2]
    for y in ys:
        mU4 = max(mU4, abs(D(b, y / b)))
    print(f"b={b}: max (logD-q)/x^4 = {mU1:+.5f} (<=0?)  min (logD-q+c4x^4)/x^4 = {mU2:+.5f} (>=0?)  "
          f"max D on [th0,1/b) = {mU3:.6f} vs e^-0.4111={math.exp(-0.4111):.6f}  max|D| on [1/b,1/2] = {mU4:.6f}")

print("constants: c4 =", c4, " pi^2(1-1/4096)/24 =", math.pi ** 2 * (1 - 1 / 4096) / 24,
      " sqrt(pi/6) =", math.sqrt(math.pi / 6), " 0.2*(4096/4095)^2 =", 0.2 * (4096 / 4095) ** 2,
      " 1/(1-2^-2/3)*64 =", 64 / (1 - 2 ** (-2 / 3)), " sqrt(pi)*sqrt(1.6444) =", math.sqrt(math.pi * 1.6444))
# last claim of Lemma U: N(2+1.4474 N^1.5) e^-0.4111N at N=64 and monotone after
vals = [N * (2 + 1.4474 * N ** 1.5) * math.exp(-0.4111 * N) for N in range(64, 400)]
print("N(2+1.4474N^1.5)e^-0.4111N at 64:", vals[0], " decreasing on 64..399:", all(vals[i + 1] < vals[i] for i in range(len(vals) - 1)))
