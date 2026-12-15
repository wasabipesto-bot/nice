# PR 32 (`cofactor-seven`, issue 31): referee B (2026-12-15, finished 09:40 UTC)

**Verdict: PROVED AS STATED** (minor slips only, listed below; none affects a margin).

**Recordable statement.** Let P ≥ 3,603,600 be prime, m = 7P, b = 7P + 1. Every digit 1 ≤ x ≤ m − 1 has J(x) < m/10
and K(x) < m/10; hence (with [C12] and J(0) = 0, J(m) ≤ 1, K(m) = 2, the argument of XII-14 Theorem U) base 7P + 1 has
no nice two-run number. It rests on XII-5 Lemmas 1–8 (not on Theorem C), XII-9 Theorem W (odd q only), XII-7 Lemma R
and [C12].

**Against XII-14 §6.** It settles **(O7)** for every prime P ≥ 3,603,600, and more: it does not need Corollary 7 at
all (it re-derives the reduction from the thirteen frequencies h = jP, 1 ≤ j ≤ 13, plus negatives, which is the
complete list: for P ∤ h the denominator r of hX/m is ≥ P > T and |U| ≤ √m/T < .004). "No nice two-run number in base
7P + 1 for every prime P ≥ 3,603,600" follows directly (as Theorem U's last paragraph), and equally via Corollary 7 +
(O7) (Corollary 7's hypotheses, P ≥ 3,603,600 prime, are the same). **Open for d = 7:** primes P < 3,603,600, i.e.
bases 142,858·7 < b < 25,225,201 not covered by the exact computation (≤ 10⁶ done; the run to 1.6·10⁷ would leave
2,285,715 ≤ P < 3,603,600). No class is left out above the threshold.

## Foundations first (written before the proof: `B/FIRST.md`)

What (O7) needs (my account): even-q classes keep the period-P wall (> m/10) and admit no odd-step reflection, so
square–cube collisions (a coset law) are needed; at h = jP the square AP is equidistributed mod 7 when 7 ∤ x (V(jP)
small up to the slowly varying factor e(jy/(7b))), but constant mod 7 when 7 | x. The contribution does exactly this:
§3 a sin²(πℓ/m) square weight kills the wrap factor (V(jP) < .037); §4 an exact quadratic hit on an arc (Lemma R).

## Step-by-step (each re-derived)

- (1): Lemma 3 + averaging of Lemma 6 with arbitrary nonnegative square weights supported in the window; the four
  terms 2m ≤ |h| < 2b bounded with |V| ≤ V(0) ≤ 1. Correct.
- §2 reduction: some |U(jP)| ≥ .026 (.161 + 13·.026 < .5; my value of the first term .1580). 7 ∤ x: r = 7 (j ≠ 7) or
  1 (j = 7), θ = ‖jX/m‖ resp. ‖X/m‖, |τ| ≤ 170.05 ≤ 180. 7 | x: r = 1, θ = ‖jY/P‖ with Y = X/49, |t| ≤ 5.643 → ≤ 5;
  the lifted equation qY = Pa + t comes from θ directly, **no inverse of 7 modulo m is used**. Division by gcd(q, ζ)
  (resp. gcd(q, a)) is exact over ℤ (it divides the residue). Odd q: [X9.W] with G = 7, M = P, q ≤ 13 odd, |res| ≤ 245
  (paper says ≤ 396: harmless), P ∤ res, P ≥ 100·7·13·396; bound P/2 + 553 + √(182P) < .7P (value .00726·P + P/2).
  Even q after reduction ⇒ ζ (resp. a) odd ⇒ τ (resp. t) odd. **The odd wall is never applied to an even q.**
- §3 (7 ∤ x, q even): off-multiples |U| < 2·10⁻¹⁰; q ≥ 6: 2W(6P/b) + 2W(12P/b) = .6597 < .68, .161 + .68·.379 < .5;
  |τ| ≥ 64: .442 < .5. q ∈ {2, 4}, |τ| ≤ 63: separation q²ν³ ≡ r³τ² (mod P), 16·45³ + 8³·64² = 3,555,152 < P, the
  2-adic-order-mod-3 argument is right (v₂(q) ∈ {1, 2}). c(u) formula re-derived; Σ_p|c(λ(p − t))| < 1.5 re-proved
  (my numeric sup 1.062); the (h, r) ↔ (l, k, p) re-indexing and Σ_k W = 1 checked; Σ_l D_T(ls/m) = m/T needs
  gcd(s, m) = 1 (true). |V(jP)| ≤ .0352 < .037; .121 + 6·.379·.037 = .2051 < .245 < V(0)/2.
- §4 (7 | x): |t| ≥ 2 excluded (.472 < .5). Square coordinates y_p = 7u_p + ρ + [u_p ≥ σ] re-derived for both ends
  from XII-5 Lemma 1 (7 | s makes ρ constant). Identity (5) verified algebraically. Choice of k₀, C: lattice argument
  correct; the bound is (7/q)(1/2 − (T−1)/P) + 7H/P + 7/P ≤ .6388 < .639 (q = 2, the binding case; my exact value at
  P = 3,603,619 is .6370). Rounding test (6): lift and margins 4/P correct, both signs of t, both ends. Mass M:
  7-adic argument for |ν| ≥ 27 correct (144·26³ + 7·40³ = 2,978,944 < P); M > .1155. Lemma R (XII-7 §6) hypotheses
  met (α = 7Yq² ≢ 0, P ∤ s′, H, S, R ≤ P); margin HSM/P vs √P + 8: ratio 1.219 at the threshold. Excluded residues:
  ≤ 2 pairs each (quadratic, windows < P). Correct.
- §5: [C12] closing argument, as Theorem U. Correct.

**Threshold.** 3,603,600 is borrowed from Corollary 7, but this proof needs about as much on its own: the binding
constraints are √(7P)/T < .004 (needs P ≳ 3.571·10⁶) and the §3 separation (P > 3,555,152). All margins recomputed
exactly at P = 3,603,619 (first prime ≥ 3,603,600), 3,603,623, 4,000,037, 10,000,019, 10⁹ + 7, 10¹² + 39: all hold
(`B/margins.py`, `B/margins.out`); every quantity is monotone in P or tends to a limit inside its bar.

## Slips (none changes a conclusion)

1. §2 "residue between 1 and 396": the proof's own bounds give ≤ 180 (7 ∤ x) and ≤ 245 (7 | x).
2. §3 "If |τ| ≥ 64, … .379(45/64)²·1.5": the 294/T² part of (3) is not multiplied by (45/64)²; it is < 10⁻⁹, inside the
   .000001 slack.
3. §4 "7·.301/4 + .112 + 7/P < .639": correct, but the margin is 2.5·10⁻⁴; any coarsening of T/P below .3495 breaks it.
4. The assignment names P = 3,603,623; the first prime ≥ 3,603,600 is 3,603,619 (P ≡ 1 mod 3, where the classes
   q = 2, 6 with t = ±1 are empty); I tested both.

## Exact tests (eventeo, one niced process each, 8–72 s; my own code)

- `B/ends.py` (J, K from the [C12] definitions by b-adic recurrence and long division; validated on three ends of the
  XII-14 data incl. K = 560,667 at b = 9,175,608): every digit of the classes q x³ ≡ τ (q ≤ 13, |τ| ≤ 400) and
  7 | x, qY ≡ t (|t| ≤ 5) enumerated by CRT; all 36 resp. 30 digits with 7 | x, q even; a sample of 60 + 30 + 30 of
  the other class groups; 300 random digits; at P = 3,603,619, 3,603,623, 10,000,019. **No end ≥ m/10.** Largest:
  .0176·m, .0171·m, .0439·m (all 7 | x, q = 1 or 2, t = ±1). (`run_*.out`)
- `B/rect.py`: §4 end to end at P = 3,603,623: 12 class digits (q = 2 … 12, t = ±1), both ends, 3 random window
  centres each = 72 rectangles: k₀, C found with |d₀| ≤ .639 every time; ≥ 19,405 predicted pairs per rectangle;
  3,729 predicted equalities D(k₀ + qn) = y_p = 7z + ρ + [z ≥ σ] checked by direct digit computation: 0 mismatches;
  square-coordinate formula: 0 mismatches. §4 separation on real digits: min |ν| = 34,592 ≥ 27.
- `B/sep3.py`: §3 separation on all 108 / 126 real digits (q ∈ {2, 4}, |τ| ≤ 63, gcd(q, ζ) = 1): min |ν| = 10,726 /
  6,482 ≥ 46.
- `B/small.py` (ivory, light): c(u) formula (error 2·10⁻¹⁴), Σ W(t + n) = 1, inequality (4) and the mass bound
  Σ W|V| ≤ 1.5m/T on real windows of bases 7P + 1, P ∈ {13, 31, 53} (ratio ≤ .68).

**Not checked:** every digit of a base in range (25·10⁶ digits per base; not affordable in Python within the limits);
the long-run behaviour of ends between the threshold and 10⁷ beyond the three bases; XII-5 Lemmas 1–8, XII-9 Theorem W
and XII-7 Lemma R were not re-proved (each has its own referee reports; I checked that the statements used are the
ones proved, with hypotheses met).

## Lean (`Seven.lean`, not compiled by B)

`Lumen.Seven.matched`: for integers with q·Y = P·a + t, 0 ≤ ρ < 7, 1 ≤ σ < P, 2 ≤ z ≤ P − 3, stepQ ≡ z (mod P),
|drift| < P² and the two lifted margins (scaled by P²), the cube digit ⌊(7P+1)·(N mod 7P³)/(7P³)⌋ with
N = P²·F(k₀ + qn) equals 7z + ρ + [z ≥ σ]: exactly (5) + (6) of §4, with no primality or sign hypothesis. It proves
none of the analytic steps. Scan: the only hit is `#print axioms matched` (benign); no `sorry`, `admit`, `axiom`
declarations, `native_decide`, `IO`, `extern`, macros or elaborators.

**Rule breaches:** none. Nothing under /tmp; no contributed script run; referee A's files not read; nothing of mine
left running on ivory or eventeo (checked 09:40 UTC).
