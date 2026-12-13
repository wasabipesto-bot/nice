# VIC2 — conjecture 6, constructive half: can the sparse-rational digit calculus reach 3b/4 at b = 2ᵏ?

Sketch written 2026-12-13 ~16:20 UTC, before any computation. Researcher alone, ivory, Python stdlib.

## Statement as pinned

`conj6constructive` (Statements.lean l.152): ∃ RAM program p, ∃ C k, ∀ b ∈ ℬ = {2ᵏ : k ≥ 3, 4 ∤ k}, p on input
[b] halts within C·b^k cost with output n ∈ I_b and 3·b ≤ 4·distinctLetters b n. So: "polynomial time" is precise
(a fixed RAM program, cost ≤ C·b^k for one fixed k); "explicit" has no separate meaning; the constant is exactly
3/4 (non-strict); the quantifier is **every** b ∈ ℬ (no "sufficiently large", but finitely many small bases can
be hard-coded). **k = 12 (b = 4096) and k = 8 are not in ℬ**; I measure them anyway where the brief asks, flagged.
A program may take the best of a polynomial-size explicit family, so "family of poly(b) members of which the best
reaches 3b/4 for every k" is the right target, and a *proof* needs a lower bound on that best.

## The mechanism (from PUSH24/V2 §1–2, specialised to p = b − 1)

b = 1 + p, so b^ρ ≡ 1 + ρp + C(ρ,2)p² (mod p³). For a gap fraction ξ/p^j the digits are the top base-p
"digit" of ξ·b^ρ mod p^j, i.e. (up to a carry of ±1)
- j = 2 (square of a root with denominator p): an **arithmetic progression** c + ρa (mod p), a = ξ mod p;
  all distinct over < p/gcd(a,p) steps; a = ±1 gives an **interval** of values.
- j = 3 (cube): a **quadratic progression** c + ρ·a₁ + C(ρ,2)·a₂ (mod p), a₂ = ξ mod p. If a₂ ≡ 0 (mod p) the
  string is again an AP (denominator drops to p²).
For a root n = (1/p)·Σ c_i b^{e_i} the AP difference / quadratic coefficient of each gap is the **partial sum of
the coefficients of the power above the gap, reduced mod p** (b ≡ 1); the finer offsets depend on positions e_i
mod p and on c_i mod p², p³. Other denominators: q with b of large order mod q³ gives pseudo-random strings (no
better than random); q = b + 1 gives interleaved progressions.

## Accounting

b output digits; 3b/4 distinct needs ≤ b/4 "wasted" positions. Gap strings of total length ≈ b minus windows
(O(w) digits per site, w ≈ log_b of coefficient·p³, a few digits). If a fraction x of positions are made distinct by
design and the rest are random: 1 − (1 − x)e^{−(1−x)} ≥ 3/4 needs x ≥ 0.643 (DEAD-ENDS §2).
- One block (n = α·(bᴸ−1)/p + t; the December families A/E): square = two APs with differences +α², −α²
  (disjoint achievable: 0.4b); cube = three quadratics with a₂ ≡ α³, −2α³, α³, never AP. Best possible if the cube
  strings have no internal collision but are placed independently: 0.4 + 0.6(1 − 0.8³) = 0.693. **Cannot reach 3/4
  by itself.**
- Two or three blocks (sites 0 < M < L, or more): square has 4+ gaps, cube 6–9+ gaps of length ~L/2, ~L/3. With
  coefficients chosen so that cube partial sums vanish mod p, those cube gaps become APs; with differences ±1 they are
  intervals whose start points are (affine in the parameters) controllable. If all gap strings are intervals and the
  starts can be chosen so that the intervals tile Z/p, coverage → 1 − O(#sites·w/b). If only s of G starts are
  controlled and G − s land at random, coverage drops toward the random-interval value. 3/4 then needs the
  controlled fraction ≥ 0.643 of the positions.
- Degrees of freedom: s sites give s coefficients mod p (one constraint Σc ≡ 0) and s positions; the number of
  cube gaps grows like s³/6. So a priori the design can force O(s) conditions for O(s³) strings: the question is
  whether the *structure* (all strings from one polynomial) aligns them for free.

## Families (with the reason each might beat 0.683)

- **G0 calibration (not explicit):** hill-climb / greedy over the L digits of n in I_b. Poly-time; tells whether 3/4
  is reachable at all by cheap search at k = 10–14. If not even this reaches 3/4, explicit families are hopeless at
  those k.
- **G1 long-period rational:** n = ⌊b^{L'}·r/q⌋ + t, q prime > b with ord_{q³}(b) large. Reason: brief's
  hypothesis (distinct digits over long periods). Expectation: random-like, ≤ 0.69.
- **G2 multi-block denominator-p roots:** n = (Σ_{i} c_i b^{e_i})/p, 2–4 sites, coefficients chosen (i) at random,
  (ii) so that cube partial sums vanish mod p (cube gaps → APs), (iii) so that the AP differences are ±1. Search
  positions and the free coefficient residues. Reason: turns cube strings into intervals that can be placed.
- **G3 complementary placement:** within G2(iii), choose the free parameters to make the interval starts tile
  [0, p). Reason: the only route to ≫ 0.69 by structure.
- **G4 rational part + greedy tail:** best G2/G3 root with its lowest T digits re-optimised greedily (T ≤ L/4).
  Reason: low digits of n control the low ends of n² and n³ (the windows near site 0).

## Kill criterion (fixed now)

If after these searches no family exceeds 0.70·b at k = 10, 11, 12 and the trend with k is flat or falling:
**fails**, with the reason. **Works** needs a family with a stated rule (polynomial-size, not a per-base search
over exponentially many candidates) giving ≥ 0.75·b at every k in 9…14 (in ℬ: 9, 10, 11, 13, 14) and a reason to
expect continuation. Anything in between: **open**, with the deciding sub-question. G0 cannot make "works" (it is a
search with no rule to prove), but it can decide plausibility.

## Method

Digits of n², n³ in base 2ᵏ by slicing the binary string (exact). D(n) = |set of k-bit chunks|. I_b checked
directly (ℓ(n²) + ℓ(n³) = b). The mod-p calculus is used only to *design* candidates; every reported number is a
big-integer count.
