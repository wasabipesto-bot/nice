"""Turn-3 test: the four-window quadratic resonance (9). b = 97, I = [0, 19), two-digit windows x, x+h, x+2h, x+3h
mod 97^2 with all digits in I: count the pairs (x, y = x+h) whose four windows have every digit in I, check that the
digits form integer progressions and that the phases with coefficients (1, -3, 3, -1) cancel. Prediction: 121^2.
Also the per-digit Fourier supremum F(f_c) = sup_t |E_{d<97} 1_I(d) e(c d^2/97 + t d)| for c = 1, 3 (grid over t)."""
import cmath, math
b = 97; I = range(b // 5); W = [x + b*y for x in I for y in I]; A = set(W); N = b*b
count = 0; bad = 0
for x in W:
    for y in W:
        z = (2*y - x) % N; w = (3*y - 2*x) % N
        if z not in A or w not in A: continue
        for sc in (1, b):
            a, c, d, f = [(v // sc) % b for v in (x, y, z, w)]
            if not (a - 2*c + d == 0 and c - 2*d + f == 0 and a*a - 3*c*c + 3*d*d - f*f == 0): bad += 1
        count += 1
print("pairs with all four windows in I:", count, "predicted", 121**2, "progression/phase failures:", bad)
aps = sum(1 for a0 in I for h in range(-18, 19) if all(0 <= a0 + j*h < 19 for j in range(4)))
print("digit quadruples in I forming progressions:", aps)
for cc in (1, 3):
    mx = max(abs(sum(cmath.exp(2j*math.pi*(cc*d*d/b + k/(b*16)*d)) for d in I))/b for k in range(b*16))
    print(f"F(1_I e({cc} d^2/97)) on t-grid step 1/1552: {mx:.4f}; b^(-1/2) log b = {math.log(b)/math.sqrt(b):.4f}; mean of 1_I = {19/97:.4f}")
