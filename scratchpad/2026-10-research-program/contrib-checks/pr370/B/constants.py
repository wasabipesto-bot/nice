"""Referee B, pull request 370: every constant and threshold, exact (Fractions and integers)."""
from fractions import Fraction as Fr

# survivors / matched: 60000 <= T, (32 T^4)^5 <= b
T = 60000
thr = (32 * T ** 4) ** 5
s = str(thr)
print(f"(32*60000^4)^5 = {s[0]}.{s[1:7]}e{len(s) - 1} ({len(s)} digits)")

# local_count: 0.006b - (K + 2#H) >= 0.005b  iff  1000(K + 2#H) <= b
assert Fr(6, 1000) - Fr(1, 1000) == Fr(5, 1000)
print("6/1000 - 1/1000 = 5/1000 exactly")

# smallest K allowed by K(a + 16/B) <= K - 1 with a >= 2/3 (Block): K = 3 never, K = 4 iff B >= 192
for K in (3, 4):
    # K(2/3 + 16/B) <= K - 1  <=>  16K/B <= K/3 - 1
    need = Fr(K, 3) - 1
    print(f"K={K}: needs 16K/B <= {need}" + ("  -> impossible" if need <= 0 else f"  -> B >= {Fr(16 * K) / need}"))
print("so local_count/survivors have content only from b >= 1000*4 = 4000 (H empty, slope <= 3/4 on the cut)")


# where Away can hold with the anchor condition: a <= 1 - 1/K - 16/B
def strip(K, B):
    e = Fr(1, K) + Fr(16, B)
    left = Fr(2, 3) * (1 - e)          # square piece: a = (3/2)t
    right = Fr(2, 3) / (1 - e)         # cube piece:   a = 2/(3t)
    return left, right


for b in (4000, 10 ** 6, 10 ** 12):
    K = b // 1000
    l, r = strip(K, b)
    print(f"b=B={b}, K=b/1000={K}: Away possible for t <= {float(l):.9f} or t >= {float(r):.9f}; "
          f"strip width {float(r - l):.3e} (~(4/3)(1000/b + 16/B) = {float(Fr(4, 3) * (Fr(1000, b) + Fr(16, b))):.3e})")

# straight lines: own bound #repeats < K(2 - 2*delta), delta = a*depth(a) = 31a/100 + 3/10
for K in (8, 64, 128):
    a = 1 - Fr(1, K)
    delta = a * (Fr(3, 10) * (1 + 1 / a) + Fr(1, 100))
    assert delta == Fr(31, 100) * a + Fr(3, 10)
    print(f"K={K}: delta={float(delta):.5f}, K(2-2delta)={float(K * (2 - 2 * delta)):.3f}")

# the chord step of `distance`: K(d - 1/2) < (K - 1)(d + 1/2)  <=>  d < K - 1/2
for K in range(1, 50):
    for d in range(0, 60):
        assert (K * (d - Fr(1, 2)) < (K - 1) * (d + Fr(1, 2))) == (d < K - Fr(1, 2))
print("chord step: K(d-1/2) < (K-1)(d+1/2) <=> d < K - 1/2 (checked 1<=K<50, 0<=d<60); integers: d <= K-1")
# general half widths wf (fast), ws (slow): d < K(wf + ws) - wf
print("with half widths replaced by wf, ws: d < K(wf+ws) - wf; wf=ws=1/2 gives K - 1/2; ws=1 gives 3K/2 - 1/2")
