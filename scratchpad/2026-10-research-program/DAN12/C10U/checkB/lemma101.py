import itertools
bad = 0; checked = 0
for d in (2, 3, 4):
    Hmax = {2: 6, 3: 3, 4: 2}[d]
    rng = range(-Hmax, Hmax + 1)
    for low in itertools.product(rng, repeat=d):
        for l in (1, 2, 3):
            H = max(1, max(abs(c) for c in low))
            coeffs = list(low) + [l]  # gamma_0..gamma_{d-1}, l
            P = lambda n: sum(c * n**i for i, c in enumerate(coeffs))
            m0 = (d * H) ** 2
            vals = [P(n) for n in range(m0 + 40)]
            pref = []
            mx = None
            for n, v in enumerate(vals):
                mx = v if mx is None else max(mx, v)
                pref.append(mx)
            for m in range(m0, m0 + 40):
                checked += 1
                Pm = vals[m]
                if pref[m] > Pm or not (2 * Pm >= l * m**d and Pm < 2 * l * m**d):
                    bad += 1
                    if bad < 5:
                        print("fail", d, coeffs, m)
print("checked", checked, "failures", bad)
# sharpness: is (dH)^2 needed? report the least m* such that (a),(b) hold for all m>=m*, worst ratio m*/(dH)^2
