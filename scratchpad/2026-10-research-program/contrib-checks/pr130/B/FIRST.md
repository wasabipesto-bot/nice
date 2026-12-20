# PR 130, referee B: before reading the proof (2026-12-20 14:17 UTC)

**Statement (own words).** For all integers m ≥ 16,000,000 and x with 1 ≤ x < m, gcd(x, m) = 1: if there is an
integer d with 1 ≤ |d| ≤ 10 and m | x² − d, and t₀ := min(x³ mod m, m − (x³ mod m)) ≥ 20, then with b = m + 1,
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (J, K as `F12S.JGe`, `F12S.KGe`: low end = first 2v b-adic digits of x²/m² and
−x³/m³ distinct; high end = forced digits of (x/m)², (x/m)³ distinct; both capped at ⌈b/5⌉ − 1, K ≥ 7).

**What refutes it.** One pair (m, x) satisfying the hypotheses with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉.

**Exact tests.** The ends are cheap to compute exactly from the definitions: low digits by carrying the b-adic
series x²·Σ(k+1)b^k and x³·Σ C(k+2,2) b^k (since m = −(1 − b)); high digits by long division of x², x³ by m², m³;
stop at the first repeated value. Pairs: factor x² − d for x near and above √(16·10⁶)… i.e. take m a divisor of
x² − d in [1.6·10⁷, 10⁹], every d with 1 ≤ |d| ≤ 10, select t₀ = 20 and near it.

**Expected weak point.** x² ≡ d makes the square labels an arithmetic progression of step d (mod b) over the
window; the cube labels are a slow quadratic (leading coefficient ≈ t₀/m). Danger is structural avoidance: a
progression of step d with |d| ≥ 2 (every d-th residue) avoided by a quadratic sequence that is nearly constant
modulo d, or the slow start of the quadratic (small k, where consecutive cube labels move by about t₀·k)
staying in the gaps. A Fourier proof that compares a main term at frequencies ≡ 0 (mod m) with an error term at
the others, both against the same constant, is weakest at the constants: the main-term lower bound must be
uniform in d, the sign, the end, and the error must be uniform in m (no hidden log m).
