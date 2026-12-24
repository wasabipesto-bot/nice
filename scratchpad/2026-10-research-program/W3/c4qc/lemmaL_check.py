"""C4QC check of Lemma L (W3/C4-QC.md section 2): for odd b, Z = [0, l), and every kappa,
N(kappa) = #{(sig, tau) in Z x Z : 3 sig - 2 tau = kappa (mod b)} >= 2*(min(l, 3*floor(l/2) - 2 - (b - l)) - 4)/3.
Exhaustive over odd b in [7, 101] and every l in [1, b]; then b in {151, 199, 301, 401} with l a multiple of 10.
Reports failures and the smallest slack (min N minus the bound)."""
def check(b, l):
    cnt = [0] * b
    for sg in range(l):
        for ta in range(l):
            cnt[(3 * sg - 2 * ta) % b] += 1
    bound = 2 * (min(l, 3 * (l // 2) - 2 - (b - l)) - 4) / 3
    return min(cnt), bound
fails = 0; slack = None; n = 0
cases = [(b, l) for b in range(7, 102, 2) for l in range(1, b + 1)]
cases += [(b, l) for b in (151, 199, 301, 401) for l in range(10, b + 1, 10)]
for b, l in cases:
    m, bd = check(b, l)
    n += 1
    if m < bd:
        fails += 1; print("FAIL", b, l, m, bd)
    if bd > 0:
        slack = m - bd if slack is None else min(slack, m - bd)
print(f"cases {n}; failures {fails}; smallest slack where the bound is positive: {slack}")
