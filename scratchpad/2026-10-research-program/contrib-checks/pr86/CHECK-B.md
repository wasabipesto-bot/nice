# PR 86 (`short-direction`, issue 85): referee B (written 2026-12-18, 18:01 UTC)

Working files: `contrib-checks/pr86/B/` (FIRST.md, `ledger.py`, `lemmas.py`, all `*.out`). Computation on the M4
(`~/claude/contrib-check-pr86-b/`, one process at a time, nice 19). Nothing was run on ivory beyond reading; no Lean
compile; no contributed program was run or copied (I read `check.py` for the parameter list and the order of
tests only).

## Verdicts

**(i) Classification from 4·10¹⁰: PROVED, with one dependency.** The new step is sound (derived below). I
recomputed the first pass for all six rows and the whole second-pass grid (14,560 triples) with my own code: it
leaves exactly the eleven triples, and every g = 1 pair is closed except the five diagonals Q = t ∈ {1,…,5}. Those
five go to #84, and #84 is not proved here. So the unit half is conditional on #84. The non-unit half does not use
#84 at all.

**(ii) Consequence with C12.59 and C12.55: the logic holds, conditional on #84.** The hypothesis of C12.59 is
exactly what (i) states, for every base with 4·10¹⁰ ≤ m < 9·10¹², 5 ∤ m, m ≢ 2 (mod 4). The classes are the same
(g; Q; |τ|) with |τ| = g·t, under the same primitive-relation definition as C12.54(b).

**Recordable statements.**
1. For every m = b − 1 ≥ 4·10¹⁰ and every digit x:
   - (a) If gcd(x, m) = 1 and x is not of the form ε + a·m/h, then J(x), K(x) < ⌈m/10⌉. Here ε = ±1,
     2 ≤ h ≤ 50, h | gcd(m, r·Q²), Q ∈ {1,…,5}, and Q·x³ = m·A + Q·ε is primitive. If such digits have both ends
     below the bar (#84 at h ≤ 50, whose size condition 2048(h²+2)² ≤ 1.29·10¹⁰ holds), then no unit digit has a
     long end.
   - (b) If 5 ∤ m and m ≢ 2 (mod 4), a long end forces Q·x³ = g·m·A + τ with gcd(Q, A) = 1 and (g; Q; |τ|) one of
     the eleven classes of C12.54(b). (b) does not depend on #84.
2. With C12.59 (16·10⁶ < m < 9·10¹²) and C12.55 (m ≥ 9·10¹²): if #84 holds for h ≤ 50, there is no nice two-run
   number for any m ≥ 4·10¹⁰.

## (a) The new step, derived

On the window, G = Λ·U(V)·(1 − P(y)) vanishes (XII15 Lemma B, Corollary A). The lifts, the vanishing conditions and
the plateau check are the same as in XII15 Proposition 1, with a₀ = (p − c)/g − 10⁻⁶.

Expand G and keep only the origin. The origin gives w(1 − p)·E_TΛ ≥ w(1 − p)λ. A mode off the line costs at most
1/√r + √r/T. The axes give r(i, 0), r(0, j) ≥ Z/|i|, Z/|j|, because R is a unit mod Z (Z | m/g). Mixed modes are
bounded by the rank option, or by the D option, which comes from (2): Z | r·r′·det. That gives
1/√r(i, j) ≤ D·√a·(√|i| + √|j|) with D² ≥ r·max(L, N).

On the line, the k-th multiple has denominator r/gcd(k, r) ≤ r/k. So 0 ≥ μ − 2Σ_k √k·x_{kN}·y_{kL}/√r, which is (5).
Positivity is never used for (5); only the zero mode is. So the direction bound and the denominator bound
r ≤ ⌊(S/μ)²⌋ are valid for the actual line. Each cap holds for that line, so the iteration in (3)/(5) is sound.

(1) holds: B = gcd(Q, t) = gcd(Q, m) by primitivity, and gcd(m, B²X) = gcd(m, Q²X). The elimination (6) is
correct: m | rB²(l + nR)X; then RX ≡ gx; then the sum-of-cubes cofactor; then cancel X/d (a unit mod m/d); then
multiply by Q² and use Q²X² ≡ τ² (mod m).

The diagonal rule follows from (6) with sign +. With sign −, m | rQ²(x² − 1), so x ≡ ε (mod m/gcd(m, rQ²)) and
h₀ | gcd(m, rQ²). Then 1 ≤ a < h₀ with gcd(a, h₀) = 1, or h₀ = 1, which gives x ∈ {1, m − 1} and Lemma T.

**What is replaced and what survives:**
- **Replaced:**
  - XII15 Proposition 1 (now Q ≤ 40, t ≤ 150) and Proposition 2.
  - Lemma D(iii)/(iv) and Corollary D (small means relative to √Z, with the bound (3)).
  - Lemma R and Proposition 3 (replaced by (6)).
  - Steps 1–2 and Propositions 4, 5, 5′, 6 (the g = 1 grid plus the diagonal rule plus #84).
  - Proposition 7 (the grid prunes directly to the eleven).
  - Ranks §2–4.
- **Used unchanged:**
  - XII15 Lemmas A, B, C, Corollary A, §5, Lemmas E, F, G, H, T.
  - The rank lemma of Ranks §1, with the same Z. Non-small gives 1/√r ≤ a^{1/4}|v|^{1/2}, since a ≥ 1/Z.

## (b) Lines in rigorous arithmetic

`ledger.py` uses 40-digit decimal, outward widening by 10⁻²⁵ and its own tails.

First pass, at M = 4·10¹⁰:

| g | first μ | D² | margin (w−p)λ | cost (upper bound) | author's cost |
|---|---:|---:|---:|---:|---:|
| 1 | .0059856 | 40 | [.00116869941, .00116869943] | ≤ .00111954756 | .001131 |
| 3 | .0067851 | 117 (author 118) | .0035060 | ≤ .0012494 | .001263 |
| 4 | .0043503 | 133 | .0046748 | ≤ .0015850 | .001597 |
| 7 | .0070667 | 206 | .0081809 | ≤ .0011978 | .001205 |
| 8 | .0068799 | 178 | .0093496 | ≤ .0010280 | .001034 |
| 9 | .0044350 | 141 | .0105183 | ≤ .0014391 | .001447 |

- The tight line is g = 1, with margin/cost ≥ 1.0439.
- With these parameters it fails below M ≈ 3.6706·10¹⁰: it passes at 36,706,226,564 and fails at 36,706,194,281
  (`thresh1.out`).

Second pass, my own run of the grid (`pass2_g*.out`):
- g = 1: 5,960 empty, 35 projection, 5 diagonal, 0 kept.
- g = 3: 1 class kept, 1,999 empty.
- g = 4: 3 classes kept, 2,996 empty, 1 projection.
- g = 7: 1 class kept, 839 empty.
- g = 8: 1 class kept, 719 empty.
- g = 9: 5 classes kept, 1,995 empty.
- Kept set: exactly the eleven.
- Diagonal caps R₀ = 16, 2, 2, 2, 2 (the author has 17, 3, 2, 2, 2), so h₀ ≤ 16, 8, 18, 32, 50.
- 2R₀Q⁴ < M in every case.

## (c) Trying to break the lemmas (`lemmas.py`, exact integers; 0 failures in every check)

- **Moduli:**
  - 30 small moduli of awkward shapes: 2^17, 3^11, 4P, 8P, 9P, 27P, 7P, 49P, 343P, smooth numbers, squares, 2P,
    6P, 10P, 25P, 999999, 10⁶, and others.
  - 19 real moduli from 4·10¹⁰ to 9·10¹²: 4P, 8P, 9P, 27P, 7P, 49P, 3·2^36, 3^24, 2^20·3^10, 7·2^40, a prime
    square, highly smooth numbers, primes.
- **Lemmas checked:**
  - Lemma G's d ≤ d_max.
  - g | τ and B = gcd(Q, m): 1.07M cases.
  - e = gcd(m, Q²X), with max(g, B) ≤ e ≤ dB² ≤ d₊B².
  - r(l, n) equals the exact reduced denominator: 12.9M cases.
  - (2): 6.4M cases.
  - (6): 12.9M cases.
  - Axes never small, and small vectors (|l|, |n| ≤ 24) always collinear and off the axes: 25k brute-force searches.
  - Diagonal: m | rQ²(x² − 1) and h₀ | gcd(m, rQ²), over all 32,216 primitive g = 1 digits with Q·x³ = mA ± Q at
    33 moduli.
- **Lean:** the scan of `Eliminate.lean` is clean (only `#print axioms`). Its statements `compress`, `determinant`
  and `eliminate` match (1), (2) and (6).

## Gaps, slips, not checked

- **Gap (dependency):** the unit conclusion rests on #84 for the units ε + a·m/h₀ with 2 ≤ h₀ ≤ 50. #84 is under
  review and is not checked here.
- **Not checked:**
  - #84.
  - The rank lemma itself (cited from Ranks §1, checked in pr76).
  - XII15's Lemmas (cited at their readings).
  - The Lean compile (referee A).
- **Not tested:** the direction bound cannot be tested on real long ends below about 3.7·10¹⁰, because μ ≤ 0 there.
  Ends at m ≥ 4·10¹⁰ cannot be computed.
- **Slips:** none found that matter. The author's numbers are conservative relative to mine everywhere.
- **Rule breaches:** none. My process on the M4 has finished, and nothing of mine is running.
