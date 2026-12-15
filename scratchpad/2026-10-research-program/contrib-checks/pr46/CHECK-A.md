# PR 46 (`contrib/lumen/smooth-ends/`, issue 45): referee A

Read at `48838db` in `~/projects/niceness-conjectures/contrib/lumen/smooth-ends/` (PROOF.md, NOTES.md, Dyadic.lean,
dyadic.cpp read; audit.py, tests.py, reproduce.sh not run and not used). Working files: `contrib-checks/pr46/A/`
(FIRST.md, ends.c, brute.py, numerics.py and their outputs); computation on eventeo in
`~/research/contrib-check-pr46-a/`.

## Verdict

- **Written part (e ≥ 30): PROVED AS STATED.** I followed §§1–5 step by step and re-derived every identity and every
  numerical constant; I found no gap. Three slips, none affecting a conclusion (below).
- **Computed part (24 ≤ e ≤ 29): PROVED AS STATED for e = 24 and e = 25, each re-run in full by my own program (0 long
  ends). e = 26 … 29 not re-run by me (hand-back forced before they finished); they rest on the contributed
  computation alone, whose method I read (dyadic.cpp's windows are sub-windows of the definition, so it is sound
  in method), and whose e = 24 counts agree closely with mine.**
- **Lean: not compiled** (hand-back forced before the compile step, which the batch rules put last). Scan clean.

## Statement that may be recorded

For b = 2^e + 1 with e ≥ 24 (e ≥ 30 in writing; 24 ≤ e ≤ 29 by exhaustive computation), every digit
1 ≤ x ≤ m = 2^e has low end J(x) < m/10 and high end K(x) < m/10 (for x = 0 only the low end, J = 0), in the sense
of XII2 §0 [C12]; hence there is no nice two-run number in base 2^e + 1, e ≥ 24. Nothing is claimed for e ≤ 23 or for
m = 2^i·3^j with j > 0. (My exhaustive runs show the end bound also holds for 9 ≤ e ≤ 23 and fails for e ≤ 8; that is
outside the claim and consistent with it.)

## Binding inequalities and margins at e = 30 (m = 2^30, P = 2^27)

| place | inequality | value at e = 30 | margin | fails at e = 29? |
|---|---|---|---|---|
| §5.3 separation | (9² + 11²)·85³ = 124,053,250 < P | P = 134,217,728 | **1.082 (tightest)** | yes |
| §5.3 positivity | (H/P)(S/P)M√P > 1 | 1.2466 (with M ≥ .063; 1.2575 with my M ≥ .06347) | 1.25 | yes (0.881) |
| §2.2 reflection size | 6|τ|qD² ≤ 768·256·4200 = 825,753,600 ≤ m | m = 1,073,741,824 | 1.30 | yes |
| §2.2 first pass | 7.66·.0442 + 40.1·.001 + 8/b³ < .38 | .37867 | — | no (m-free) |
| §2.2 r = 1 | .38 + 1.65(6.4/24)² + 10⁻⁶ < .5 | .49733 | .0027 absolute | no |
| §5.1 arc width | max(2D, |d(0)| + D) < .856 (row q = 1, |t| = 3) | .854 | .002 absolute | no |

So e ≥ 30 enters through three places at once (separation, positivity, reflection size); the tightest is the §5.3
separation (8 %). The small-absolute-margin lines (.4973 < .5, .854 < .856) are m-free and recomputed exactly.

## Step-by-step check of the written part

§1. Windows (XII5 Lemmas 1–2): square positions 2..E−3, cube positions −E..−1 (low) or 2..E−5 (high) — checked
against XII2 §0 / XII5 Lemma 2 (z₂ ≤ 1, z₃ ≤ 2). 4 | x ⇒ g ≥ 16 ⇒ square period ≤ m/16 < window: correct. (g, d) =
(1, 1) or (4, 8): correct. T = ⌊(E−5)/2⌋ ≥ m/20 − 3 ≥ .04999m for m ≥ 300,000. (1): 2b/T ≤ 40.0000017 < 40.1. (2): r
is the reduced denominator of hX/m and equals XII5's ℓ/e₀ (gcd(pX/e₀, r) = 1); since every denominator is a power of
two and v₂(X) ∈ {0, 3} < e, r > 1 ⇔ ℓ > d, then e₀ = d and r even, η = 1/2, θ = ‖pY/m + 1/2‖. Correct.

§2.1 reflection (attack point 1). I re-derived both identities by hand:
F(c + a) − F(c − a) = Xa(2c − 1) + 2aX/m, and with a = iqD, qX = mζ + τ and (3),
F(c + iqD) − F(c − iqD) ≡ 2iDτ/m (mod m). For the second, with k₂ = c − 2qD and τ(2c − 1) + 2ζ = (m/D)t:
Φ = F(c − qD) − F(c − 2qD) = m(t/2 + Dζk₂ + Dζ(qD − 1)/2) − 3qD²τ/2 + Dτ/m, hence
CΦ ≡ −(Dτ/m)(3qD/2 − C) (mod 1/2), exactly as stated (every discarded term is in ½ℤ because m is even). Sizes:
6|τ|qD² ≤ m gives |CΦ mod ½| ≤ 1/4 and 2ε ≤ C/6 < 1/4; qD ≥ 4 gives 3qD/2 ≥ 5C. The no-collision condition puts both
fractional parts in a half-open interval of length 2ε at the same end (wrap at b included), so their difference is
< 2ε in absolute value, contradicting ≥ 2ε modulo ½. **(3) is the only arithmetic input; no primality is used.**
Correct. The "half shift": in row 1 (d = 1, q = 2p, τ = 2u, ζ = A) and row 2 (d = 8, q = p, τ = 8u, ζ = 4A) the
centre condition reduces to u(2c − 1) + A ≡ 0 modulo m/8 resp. m/(8D); u, A odd makes the right side even, so it is
solvable in odd 2c − 1, with step m/16 resp. m/(16D). Correct; this is exactly where the odd multiple of m/2 (A odd)
is needed. Row sizes: row 1 ≤ 6·2·4199·1022·16 = 823,944,576, row 2 ≤ 6·8·4199·4095 = 825,355,440, both
≤ 825,753,600 < 2^30; 4qD ≤ 16,352.

§2.2 first pass. |U| ≥ .01 at r ≤ 256 ⇒ sin(πθ) ≤ 12,803/m ⇒ θ < .001 ⇒ mθ ≤ 4077.25 < 4200 — recomputed. pY =
mA/2 + u with A, u odd, u ≠ 0: correct (m/2 even). Lemma 9 (XII5 §7) hypotheses: D = 2^19 | m/d; gcd(s, k) = g ∈ {1, 4};
c_g = 3 (g = 1), 1 (g = 4). Exact values 5.5352 (d = 1) and 7.6250 (d = 8), paper's bound 7.6563 < 7.66. B_T(512) =
.044194 < .0442, B_T(2^20) = .000977 < .001; r runs over powers of two, so there is no gap between 256 and 512.
Cost .37867 < .38. r = 1: some j < 2d has |U| ≥ .12/15 = .008 ≥ .007 (2W ≤ 1); |jY|_m ≤ 76.15 < 77. The reduction
to (4) (divide by gcd(j, a), then the 2-part of the multiplier) and the coprimality claims: checked. λ ∤ j ⇒
‖jY/m‖ ≥ (1/8 − 15·77/m)/15 > .008 ⇒ D_T < 10⁻¹⁰. (5): 1/(3.14·.04999) = 6.371 ≤ 6.4; Σ_{i ≤ 15} i⁻² = 1.5804 < 1.65;
.38 + 1.65(6.4/24)² = .49733 < .5, so |t| ≤ 23. G = 4 ⇒ qX = 4mA′ + 8t with A′ odd ⇒ row 2 of the table with p = q,
u = t: correct (q odd, q < 16, |t| ≤ 77).

§2.3 second pass. pA/(dq) − 1/2 = (2pA − dq)/(2dq): numerator ≡ 2 (mod 4) for d = 8, G = 1, ≡ 4 (mod 8) for G = 2,
≡ 8 (mod 16) for G = 8, odd·… for d = 1 — so the distance is ≥ 1/(8q) in every case, and G = 4 is exactly the case
excluded. p|t|/m ≤ 2^21·23/2^30 = .045 < 1/16. |U| ≤ 9.6·10⁻⁵ on 2 ≤ r < 2^18 and B_T(2^18) = .00195 < .002; cost
.0802 + 8/b³ < .081. Weight table 2W(j/8·m/b): every tabled value is an upper bound (mine: .998406, .98754, .95954,
.909155, .83454, .73754, .623406, .5, .376594, .26246, .16546, .090845, .04046, .01246, .001594). Case costs: d = 1,
|t| ≥ 9: .334; G = 1: .402; G = 2, q = 1, |t| ≥ 3: .378; G = 2, q = 3: ≤ .172; G = 8, q ≥ 11: ≤ .247; G = 8,
|t| ≥ 13: .481 — all < .5. Remaining: d = 1 with |t| ≤ 7; d = 8 with (G, q, |t|) = (2, 1, 1) or G = 8, q ≤ 9,
|t| ≤ 11. The case split is exhaustive.

§3 odd x. ν³ = i³t² by size (7.93·10⁶ < m) ⇒ |t| a cube ⇒ |t| = 1 ⇒ x = ±1 (cubing is a bijection on units mod
2^e). x = 1: D(−3) = 6 = y₅ and D(2) = 1 = y₂ — I re-derived both symbolically for general m. x = m − 1: F(3) ≡ 3 −
1/m², F(4) ≡ 3 − 1/m − 1/m² (mod m), so D(3) = D(4) = 3; low end: F(−j−1) ≡ −Q_j + (j + 4)/m − 1/m² with Q_j = (j+1)(j+2)/2
+ 3j + 6, D(−j−1) = m − Q_j ∈ (.039m, .05m], and y_p = p + 3 (B = m − 2, s = 1): correct. Sine weight: the expansion
|V(h)| ≤ Σ_i |c(i − h/b)| D_T((h − i)x²/m) and the change of variables h = r₀ + l + kb (a bijection), Σ_k W = 1,
Σ_{r₀} D_T(r₀x²/m) = m/T (x odd): correct. Numerically max_v Σ_i |c((m/b)(i − v))| = 1.27313 < 1.282 (grid of 2001
v, |i| ≤ 3000, b = 2^24 + 1 and 2^30 + 1). V(0) ≥ .6256 > .62, |V(m)| ≤ .2232 < .23, right side .1665 < .31.

§4 even x. The forms of F, u_p, y_p for x = 2y and the rounding rule (6) re-derived: the difference
(1 + 1/m)(4z + B′) − y_p = [z − σ]_N/N + d₀ + B′/(4N) ∈ [0, 1) because |B′| < 6. x = 2 (G = 8, q = |t| = 1):
D(−2) = 24 = y₅, D(2) = 8 = y₃ — re-derived. G = 2: y = 2P + ε (cube roots unique on units mod 2P and mod 4P), B, s,
h, (c, ρ, σ) for both ends: re-derived; Y/(8P²) − ρ − 1 + σ/N ≡ −ε/2 + (even) + O(2/P): yes; the parity choice of
j fixes 2hηj modulo 4. Arcs: low ε = −1 and high ε = 1 with p/P ∈ [.54, .59], the other two with [.10, .14]: all four
land in the required intervals. 2h ≡ 6 (mod N), so εQ ≡ k(k − 1) + 6εηi + εC; increments
8(j + 4i) + 16 + η(6ε − 4) ∈ [32i + 30, 32i + 58]; span > N; steps < .04P − 1: correct.

§5. Q(n), d(n) identities re-derived; the grid of spacing 4/q (2h invertible mod q) plus the continuous radius
|t|(.8P − 7 − 2qH)/(2qP) gives the |d(0)| bound; I tabulated max(2D, |d(0)| + D) for all 29 admissible (q, |t|):
largest .854 at (1, 3), next .551 at (3, 1). Arc (8) length .288P − 8 > 4R. Parity reduction and U_l: correct; 4S + 1
≤ E − 3. (9) (attack point 2): A₂ = Yq² and A₁ = Yq(2k₀ − 1) + 2h are both odd, so Z(n) = A₂C(n, 2) + λ₁n + const is
integral; for a ≢ 0 (mod P) the reduced denominator r is even and ≥ 2, Lemma 7 applies with coefficient a′A₂ odd,
η = 1/2, and the linear phase a′λ₁/r is a multiple of 1/r, so all frequencies are (j + ½)/r — never an integer, so
the degenerate D_H(0) = 1 term never occurs; Σ_j csc²(π(j + ½)/r) = r² gives r^{3/2} < H√r (r < H), and H√r for
r ≥ H. Correct: the degenerate small-denominator case is handled exactly by dividing out the fixed parity first.
Count: (1/P²)·H√P·(RP)·(SP) = H√P·SR — recomputed, with Σ_a |B̂| = SP and Σ_j |Ĉ₁| = RP (y² a unit). Separation:
q²ν³ ≡ i³t² (mod P) with (81 + 121)·85³ < P ⇒ equality ⇒ q and |t| cubes ⇒ (q, |t|) = (1, 1), excluded. M ≥ .06347.
Final product 1.2466 > 1.

## Slips (none changes a conclusion)

1. §4: the increments are between 32i + 30 and 32i + 58 (the text says 32i + 24): the lower bound is weaker than the
   truth, harmless.
2. §2.3: "Its distance to that set is at least 1/(8q), since d divides 8" — the reason is the 2-adic valuation of the
   numerator 2pA − dq (≥ 2 when d = 8 and G ≠ 4; the d = 1 case gives 1/(2q)); "d divides 8" alone does not give it.
   The bound is right.
3. §3: "If |ix²|_m ≤ 180 for 1 ≤ |i| ≤ 35" means "for some i"; "Otherwise" then means "for every such i the residue
   exceeds 180", which is what the V(0), V(m) bounds use. Wording only.

## Computed part (24 ≤ e ≤ 29)

Own program `A/ends.c` (written from the definitions of XII2 §0, not from dyadic.cpp): for every x with 4 ∤ x and both
ends, it walks the cube digits of the full window (low: positions 0..E−1 of −X/m³; high: z₃+1..E−4 of (x/m)³) by the
exact recurrence R ← R·b^{±1} mod m³ (checked against the closed form b^k ≡ 1 + km + C(k,2)m² at sampled positions),
tests each cube digit for membership in the square window (low: positions 0..E−1 of x²/m², with positions 0, 1 and the
carry computed directly; high: z₂+1..E−3) by inverting N ↦ digit, **re-computes every claimed square hit directly from
the closed form** (b^{j−1}x² mod m²), and detects cube–cube repeats with a stamp array over all of [0, b]. If a window
had no collision it would test squares among themselves and report a long end. Its windows are the full forced windows
(a superset of dyadic.cpp's), so a certificate here is a certificate for the definition.

Validation: `A/brute.py` (Python, b-adic digits via modular inverses, high digits by long division, J and K directly
from the definitions) and `ends.c` (all x including 4 | x) give **identical long-end lists for e = 5 … 10** (42, 62,
48, 14, 0, 0 long ends).

RESULTS (`~/research/contrib-check-pr46-a/run.out`, `run2.out`, copied to `A/`):

| e | ends (4 ∤ x, both) | long ends | cube digits probed | max on one end | square hits (all verified) | cube repeats | seconds |
|---|---|---|---|---|---|---|---|
| 24 | 25,165,824 | 0 | 268,595,402 | 598,891 | 25,164,876 | 931 | 49 |
| 25 | 50,331,648 | 0 | 540,408,367 | 565,656 | 50,330,506 | 1,120 | 90 |
| 26–29 | not re-run (e = 26 was started and stopped by me at hand-back; no result) | | | | | | |

Outside the claim, the same program: e = 13 … 23 (4 ∤ x), 0 long ends each (e = 23: 12,582,912 ends, 21 s).

My probe counts are close to but not equal to the contribution's (e = 24: 268,595,402 vs 269,021,531; max 598,891 vs
598,889): expected, since dyadic.cpp uses the sub-windows starting at square position 2 and counts cube repeats only
after the 513th position, while mine uses the full windows and all positions.

Outside the claim: the end bound FAILS for e ≤ 8 (long ends exist, e.g. e = 8: high ends at x = 17, 22, 45, 58, 133,
161, 197, 222, 227, 231, 241 and low ends at 15, 115, 226) and HOLDS for every 9 ≤ e ≤ 23 (my runs: 0 long ends; e ≤
12 including 4 | x). Consistent with the proof, whose hypotheses need e ≥ 30.

XII11 data (attack point): the 46 lines of `PUSH24/XII11/data/elines_1001_1e6.txt` with b − 1 3-smooth are at b ∈
{1153, 1459, …, 589825}; every one has b − 1 = 2^i·3^j with j ≥ 1; no E line has b − 1 a power of two (and the dyadic
bases 1025 … 524289 are in that file's range, b ≢ 1 mod 5). Compatible, and agrees with my 0 long ends at e = 10 … 19.

The exact run b − 1 ≤ 16,000,000: not used by the contribution (NOTES says so; PROOF.md cites nothing of it; e = 24 is
already above 16,000,000). Confirmed.

## Lean (`Dyadic.lean`)

States: `stable`, `collision`, `pair`, `reflection` (if qX = mζ + τ, D(τ(2c−1) + 2ζ) = mL and the size/sign
conditions in units of 1/(2m³) hold, then the exact integer cube labels at c ± qD or at c ± 2qD coincide: the §2.1
reflection, both signs and wrap) and `shift` (the §5.2 parity identity at an even denominator). These are auxiliary
lemmas; the analytic argument (§§2.2–5) and the computation are not in Lean.

Scan (all forbidden words of the brief): only hits are `#print axioms reflection` and `#print axioms shift` (lines
90–91), harmless. No `sorry`, `axiom` declaration, `native_decide`, `#eval`, `macro`, `elab`, `extern`.

Compile: **NOT COMPILED.** A scratch package `~/research/contrib-check-pr46-a/lean/` was prepared on eventeo (files
of `leanc/scratch-6r`, same package links, Mathlib rev fc4f59e5…, which is the rev the contribution names; the copied
Dyadic.lean has the same sha256 cf450f21… as the public file; an AxCheck.lean for `#print axioms`). It was not run.

## Not checked

- e = 26 … 29 not re-run by me; the Lean file not compiled.
- XII5 Lemmas 1–9, XII2 §0 [C12], cofactor-eight §4.3 and four-bridge are cited inputs; I verified that the cited
  statements are the ones used with their hypotheses met (Lemma 9's D | m/d and gcd(s, k) = g; Lemma 8's r ≥ T clause),
  not their proofs (checked elsewhere).
- Floating-point numerics (`numerics.py`) are used only where the margin is ≥ 10⁻³ relative; the tight m-free lines
  were also recomputed by hand.

## Rule breaches

FIRST.md was written after one read of PROOF.md (the statement and the proof are in one file and I read it in one
pass); noted in FIRST.md. No other.
