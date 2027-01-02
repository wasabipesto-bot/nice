"""Referee B, pull request 376: rows, pullback, radix, history, constants, arithmetic mutants.
Exact arithmetic only (integers and fractions). Standard library only."""
from fractions import Fraction as Fr
from itertools import product
import random

out = []
def say(s):
    out.append(s); print(s)

# ---------- 1. originRow = (B+7)//8 against ceil(B/8), the range [o, B-1], row_bounds, row_offset ----------
bad = 0; non8 = 0
for B in range(10, 5001):
    o = (B + 7) // 8
    c = -((-B) // 8)            # exact ceiling
    if o != c: bad += 1
    if B % 8: non8 += 1
    # InRange B i  <=>  B/8 <= i and i+1 <= B  (exact)
    inr = [i for i in range(0, B + 2) if Fr(B, 8) <= i and i + 1 <= B]
    if inr != list(range(o, B)): bad += 1
    if not (Fr(B, 8) <= o and o + 1 <= B): bad += 1
    n = B - o
    # row_offset: o + (i - o) = i and i - o in range n; and the branching rows P+j, j in range n, are exactly InRange
    if [o + j for j in range(n)] != inr: bad += 1
say(f"rows: B=10..5000, {non8} with 8 not dividing B; originRow=ceil(B/8), InRange=[o,B-1]=offsets range(B-o): failures {bad}")
# smallest B from which row_bounds holds (Lean assumes 10 <= B)
holds = [B for B in range(0, 30) if Fr(B, 8) <= (B + 7) // 8 and (B + 7) // 8 + 1 <= B]
say(f"row_bounds holds exactly for B in {holds[:3]}... (first {holds[0]}); fails at B=0,1; Lean's 10 <= B has room")

# mutant R1: floor(B/8) as origin: fails Row.low at every B with 8 not dividing B
inst = [B for B in range(10, 40) if not Fr(B, 8) <= B // 8]
say(f"MUTANT R1 origin floor(B/8): Row.low fails, first instances B={inst[:4]}")
# mutant R2: origin (B+8)//8: misses the label B/8 when 8 | B
inst = [B for B in range(10, 60) if B % 8 == 0 and (B + 8) // 8 > B // 8]
say(f"MUTANT R2 origin (B+8)//8: label B/8 (InRange) not reached as offset at B={inst[:4]}")

# ---------- 2. pullback: lost parents <= #E + #F when P and Q are injective ----------
rng = random.Random(376)
tests = overlaps = worst_ratio_fail = 0
exhaust = 0
for B in (10, 11, 12):  # exhaustive over all offset sets E', F' for one family per B
    o = (B + 7) // 8; n = B - o
    Ps = list(range(o, B)); Qs = Ps[:]; rng.shuffle(Qs)
    X = list(zip(Ps, Qs))[: n - 1]       # a family injective in both columns (one row left empty)
    for me, mf in product(range(1 << n), repeat=2):
        E = {o + j for j in range(n) if me >> j & 1}; F = {o + k for k in range(n) if mf >> k & 1}
        lost = sum(1 for (P, Q) in X if P in E or Q in F)
        assert lost <= len(E) + len(F)
        exhaust += 1
        overlaps += lost < len(E & {P for P, _ in X}) + len(F & {Q for _, Q in X})
for trial in range(20000):
    B = rng.randrange(10, 400); o = (B + 7) // 8; n = B - o
    m = rng.randrange(0, n + 1)
    Ps = rng.sample(range(o, B), m); Qs = rng.sample(range(o, B), m)
    X = list(zip(Ps, Qs))
    E = set(rng.sample(range(o, B), rng.randrange(0, n + 1) // 3))
    F = set(rng.sample(range(o, B), rng.randrange(0, n + 1) // 3))
    lost = sum(1 for (P, Q) in X if P in E or Q in F)
    assert lost <= len(E) + len(F)
    tests += 1
say(f"pullback: {exhaust} exhaustive (B=10,11,12, all E',F') + {tests} random families, lost <= #E+#F always; "
    f"{overlaps} exhaustive cases where one node lies in both preimages")
# mutant P1: slow column not injective: two parents with the same Q in F -> lost 2 > #F = 1
X = [(3, 5), (4, 5)]; E = set(); F = {5}
lost = sum(1 for (P, Q) in X if P in E or Q in F)
say(f"MUTANT P1 slow column not injective: X={X}, F={F}: lost {lost} > #E+#F = {len(E)+len(F)}")
# mutant P2: loss B/(4T^2) in place of B/(2T^2): abstract instance with disjoint preimages filling the budget
T = 2; B = 64; o = 8   # 2T^2 (#E+#F) = 8*(#E+#F) <= 64 -> #E+#F = 8
X = [(o + k, B - 1 - k) for k in range(20)]
E = {o + k for k in range(4)}; F = {B - 1 - k for k in range(4, 8)}
lost = sum(1 for (P, Q) in X if P in E or Q in F)
say(f"MUTANT P2 loss B/(4T^2): abstract instance T=2,B=64,#E+#F=8: lost {lost} > B/(4T^2) = {Fr(B,4*T*T)} "
    f"(fails for the abstract pullback; for the actual E,F of branching not decided)")

# ---------- 3. radix ----------
cnt = 0; coll = 0
for b in range(1, 41):
    seen = {}
    for P in range(0, 25):
        for r in range(b):
            key = b * P + r
            assert key not in seen
            seen[key] = (P, r); cnt += 1
    # mutant: digit range closed (r <= b)
    if b >= 1 and b * 3 + b == b * 4 + 0: coll += 1
say(f"radix: b=1..40, P<25, r<b: {cnt} pairs, b*P+r injective; MUTANT digit r=b allowed: collision b*3+b=b*4+0 at {coll} of 40 radices")

# ---------- 4. history and budget ----------
# child history insert i (insert s H) with i != s, both not in H: size 2j+2
fails = 0
for j in range(0, 30):
    H = set(range(100, 100 + 2 * j))
    for i, s in [(0, 1), (5, 99), (7, 7)]:
        Hn = H | {i, s}
        ok = (i != s and i not in H and s not in H)
        if ok and len(Hn) != 2 * (j + 1): fails += 1
        if not ok and len(Hn) == 2 * (j + 1): fails += 1
say(f"history: insert two fresh distinct digits gives 2(j+1) exactly; i=s gives 2j+1 (Lean excludes it by Descendant.distinct); failures {fails}")
# budget: 1000(1000+4j) = 1000(K + 2#H) at K=1000, #H=2j
assert all(1000 * (1000 + 4 * j) == 1000 * (1000 + 2 * (2 * j)) for j in range(1000))
# mutant H1: budget 1000(1000+2j): b = 1000(1000+2j) meets it but fails C4.120's 1000(K+2#H) <= b
j = 1; b = 1000 * (1000 + 2 * j)
say(f"MUTANT H1 budget 1000(1000+2j): j=1, b={b}: C4.120 needs {1000*(1000+4*j)} <= b: {1000*(1000+4*j) <= b} (fails)")
# mutant H2: history insert only the fast digit: size 2j+1
say("MUTANT H2 child history gets only the fast digit: #H = 2j+1 != 2(j+1) (fails at every j)")

# ---------- 5. constants ----------
T = 60000
g = (32 * T ** 4) ** 5
say(f"(32*60000^4)^5 = {g} ~ {g:.6e} ({len(str(g))} digits)")
thr = (700 * (10000 ** 2) ** 4) ** 2
say(f"C4.113 threshold (700*(10^4)^2^4)^2 = {thr:.4e} (exact {thr == 49 * 10**68})")
jmax = (g // 1000 - 1000) // 4
say(f"history budget 1000(1000+4j) <= b holds at b=(32T^4)^5 for j <= {jmax:.3e}: never binding at reachable depth")
# gap1000: 1000(2000/2003 + 16/B) <= 999  <=> B >= 16000/(999 - 2000000/2003)
Bmin = Fr(16000) / (999 - Fr(2000000, 2003))
say(f"gap1000 needs B >= {Bmin} = {float(Bmin):.2f}; Lean asks 100000 (room); square side 1997/2000 alone needs B >= {Fr(16000)/(999-Fr(1997*1000,2000))}")
# mutant K1: slope 999/1000 (no trim): 1000(999/1000 + 16/B) <= 999 never
say(f"MUTANT K1 slope 999/1000 at K=1000: 1000*(999/1000+16/B) <= 999 is false for every B>0 (fails)")
# content of grow: (#X - B/(2T^2))*(b/200) > 0
say(f"grow at the roots (B=b, #X>=b/200): positive iff T^2 > 100; at T=60000 the loss share 1/(2T^2) = {Fr(1,2*T*T)}")
# mutant S1: larger side >= b/199 from #seeds >= b/100: equal split b/200 + b/200 is a counter-instance
b = 20000
say(f"MUTANT S1 larger side >= b/199: seeds split {b//200}+{b//200} at b={b}: max {b//200} < b/199 = {Fr(b,199)} (abstract implication fails)")
# mutant G1: 1000(a+16/B) <= 999 needs a <= 999/1000 - 16/B: at the untrimmed side a -> 1
open("rows_pullback.out", "w").write("\n".join(out) + "\n")
