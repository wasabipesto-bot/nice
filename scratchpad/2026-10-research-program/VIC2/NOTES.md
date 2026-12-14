# VIC2 notes — conjecture 6 constructive half at b = 2ᵏ

Started 2026-12-14 05:50 UTC by the second researcher (the first run, 2026-12-13 16:15–17:19 UTC, left outputs and
`SKETCH.md` but no notes). Kill criterion: `SKETCH.md` (unchanged). All numbers below are exact big-integer counts
D(n) = number of distinct base-b digit values of n² and n³, with n ∈ I_b checked.

## 1. What the interrupted run already shows (read from its outputs, 2026-12-14 05:50 UTC)

| family | what it is | k = 9 | 10 | 11 | 13 | 17 |
|---|---|---|---|---|---|---|
| G0 hill-climb (no rule) | random start in I_b, accept non-worsening single-digit changes | 0.7031 | 0.6816 | – | – | – |
| G2 r=1 (one repdigit run) | n = H·b^{L−1} + (run of one digit d) ; random H, d | 0.7109 | 0.7061 | 0.6943 | – | – |
| G2 r=2,3,5 (more runs) | 2–5 constant runs, random cuts and digits | 0.7129 | 0.6992 | 0.6875 | – | – |
| G3 small cube coefficient | n = H·b^{L−1} + d·rep(L−1) + t, d³ mod p small, t ∈ [−T, T] | 0.7188 | 0.6846 | 0.6855 | – | – |
| G4 parab, e = 0 | see below, head of 1 digit (12 solutions at k = 13) | – | – | – | 0.7284 | – |
| G4b/G4c parab, e = 1 | head of 2 digits, interval prefilter | – | – | – | **0.7510** (G4b), 0.7509 (G4c) | **0.7488** (G4b), 0.7460 (G4c) |

Means over the G4b/G4c survivors: 0.716–0.719 at both k = 13 and 17 (best ≈ mean + 0.03).

Not reached: G1 (long-period prime denominators) was never run; the breakdown script (`breakdown.py`) was written
at 17:17 but its output was not saved.

**The "parab" family (aligned parabolas, G4/G4b/G4c).** Only for Mersenne-prime p = b − 1 (k = 13, 17, 19 among the
measurable k). Root n = H·b^E + rep(E) + t = (α·b^E + β)/p with E = L − 1 − e, α = H·p + 1 ≡ 1, β = p·t − 1 ≡ −1
(mod p). Then (PUSH24/V2 calculus, b ≡ 1 mod p):
- the two square gap strings have ξ ≡ +1 and −1 (mod p): **two intervals** of consecutive values (one rising, one
  falling), each of length ≈ E ≈ b/5;
- the three cube gap strings have leading coefficient ξ₀ ≡ 1 (top, c2), −2 (middle, c1), 1 (bottom, c0):
  **parabolas** y = κ + X²/2 (c2, c0) and y = κ′ − Y² (c1), with X, Y running over intervals of length ≈ E.
- t (mod p²) is solved so that κ(c1) = κ(c2) (one t per choice of ξ₁(c1)); survivors with κ(c0) = κ(c2) too are
  kept. With κ common and p ≡ 7 (mod 8), 2 is a residue and −1 is not, so c0 ∪ c2 ⊂ κ + QR and c1 ⊂ κ + NR:
  **the cube strings cannot collide with each other** (provided I0, ±I2 are disjoint and each X-interval avoids
  X ↔ −X, which the G4b prefilter enforces).

**At k = 13 the best found is 0.7510·b, above 3/4** (H = 129146, t = 60727321, e = 1); at k = 17 the best is 0.7488.
What the run was doing at k = 13 and 17: sampling heads H (12,000 at k = 13, 150–1,000 at k = 17), solving for t,
prefiltering by the cube-interval conditions, and recording ξ₁ of the three cube strings (G4c) to see which placements
win. It had not yet filtered on the square strings.

## 2. First diagnosis on reading (before new runs)

Model for the parab family: square set S = two intervals of total length 0.4b; cube set C = three pairwise disjoint,
internally injective strings of total 0.6b. If the square intervals are disjoint from each other and S is
"independent" of C (quadratic residues equidistribute in intervals: Pólya–Vinogradov, error O(√p log² p)), then
D ≈ 0.4 + 0.6 − 0.4·0.6 = **0.76·b** minus window losses (≈ 5 windows of ~10 digits). The survivors' mean 0.716
is below this, so either the square intervals overlap in most survivors (not filtered: overlap costs up to 0.2b), or
the cube strings lose more than the prefilter predicts. Round 1 tests this.

Caveat already visible: Mersenne primes p = 2ᵏ − 1 exist only for k = 2, 3, 5, 7, 13, 17, 19, 31, 61, …; the
statement needs every k ≥ 3 with 4 ∤ k. For composite p two parts of the design break: (i) X ↦ X² is 2^ω-to-one,
so a cube string over an interval of length p/5 has many internal collisions; (ii) the QR/NR separation of c1 from
c0, c2 needs a prime. Round 2 measures this.
