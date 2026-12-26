# N7 referee: exact check of Prop N7.0 and of the single-wave counterexample size, small cases.
# N_p/B for p = (l^(k+1) w1, l^(k+1) w), w odd, B = b^(k+1), b = 2l; expected 2^-ceil((k+1)/2) when w1 = 0.
from fractions import Fraction
for b, l, ks in [(6, 3, [1, 2, 3]), (10, 5, [1, 2]), (14, 7, [1, 2])]:
    for k in ks:
        B, K = b**(k+1), b**k
        worst = Fraction(0)
        for w in range(1, 2**(k+1), 2):
            p1, p2 = 0, l**(k+1)*w
            assert not ((p1*K) % B == 0 and (p2*K) % B == 0)
            N = sum(1 for s in range(B) if (2*p1*s + 3*p2*s*s) % B == 0)
            worst = max(worst, Fraction(N, B))
        print(f"b={b} k={k}: max_w N_p/B = {worst}  expected 2^-{(k+2)//2} = {Fraction(1, 2**((k+2)//2))}")
