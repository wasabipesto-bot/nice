# Referee report on `EX/Q-DEGREE-LOWERING.md` (route 3, the twisted box)

Written 2026-12-23 (last `date -u` before writing: 15:47 UTC) by an independent referee of this program. Folder
`EX/q6-ref/` (scripts `ident.py`, `enemy.py`, `lemma5.py`, `rbox.c`; outputs `*.out`). Labels: **[P]** proved here,
**[C]** verified by computation, **[R]** read, **[J]** my judgement. Nothing in the report or in `EX/q6/` was changed.

## Verdict per item

| # | Item | Verdict |
|---|---|---|
| 1 | Identities I1–I3, bookkeeping | **Proved as stated**, with two small repairs (step-1 display; square digits in F) |
| 2 | Lemma 3 (sandwich, box norm) | **Proved as stated**. "Reformulation" is **one direction only**: proved that the remaining statement implies Lemma Q's estimate; the converse is not proved. Two gaps closed here (A_b vs I; edge term needs room) |
| 3 | Lemma 4 | (a), (b), (c) **proved**. Proportion bound **wrong** for v ≥ 1 (counterexample); repaired. "One-parameter curve ⇒ no equidistribution to use" is **a judgement**, and a doubtful one |
| 4 | Lemma 5 | **Proved with a repair**: the quote drops a clause of the Q-LIT lemma, and the Fourier bound needs λ ≥ 2L + ρ. Realised at b = 5 |
| 5 | Numerical test | Cube values **reproduced exactly** by my own code. The "excess up to .010" is **a real deterministic effect (about 28 control standard deviations)**, not noise. Its cause is untested |
| 6 | Wording | Seven over-reaching statements (list below). The two papers are marked "recalled, not read" |
| 7 | Dead-ends paragraph | Rewritten below |

## 1. Identities and bookkeeping

[P] I re-derived I3, I1 and I2. The report's proof is correct: (n+s′)³ − n³ = 3n²s′ + 3ns′² + s′³ is divisible by b^µ,
so ⌊·/b^µ⌋ of the difference is exact. This gives I1 as an integer identity and I2 mod b^µ. [C] `ident.py` (my own code):
12 960 random cases over b ∈ {2,3,4,5,7,10,13,16,31}, L ∈ {3,5,8,12}, every µ < L, r < b³, s < b². It found 0 failures of
I1, I2 (both), I3 (both), Lemma 4(a) and Lemma 4(c) (`ident.out`). The quadratic-phase expansion in §2 is correct [P].
The carry term between δ_j and the digit j of the box defect lies in {−2,…,1} [P: the four remainders sum to a number
in (−2b^j, 2b^j)]. It is observed ≤ 2 [C]. So the report's "≤ 3" is true but not sharp.

Repairs (minor):
- The step-1 display "|E_I T|² ≤ E_r E_n T(n+r)·conj T(n) + O(R/|I|)" with uniform r ≥ 0 is not the van der Corput
  inequality. Correct form: |E_I T|² ≤ E_(r,r′<R) E_n T(n+r)·conj T(n+r′) + O(R/|I|). Nothing below uses the
  displayed form, because Lemma 3 does both steps at once.
- F also carries the square digits [µ, 2L) (as §2 and §6 say), so "F = g∘c" should be
  F(m) = g(c(m) mod b^w, ⌊m²/b^µ⌋ mod b^(w₂)). Nothing changes in substance.

[P] "The window is longer than n": with λ ≥ 2L and µ ≤ L − σ − 1, w = λ − µ ≥ L + σ + 1. Correct.

## 2. Lemma 3

[P] Every step checks out.
- **Cut norm** as defined: sup over |χ|, |ψ| ≤ 1, not over unimodular twists.
- **Lower bound.** |E Fχψ|² ≤ E_r|E_s Fψ|². Cauchy–Schwarz in (s, s′) then gives ≤ ‖F‖_□².
- **Upper bound.** For fixed (r′, s′), the inner average is ⟨F, χ⊗ψ⟩ with χ = conj F(·,s′) and ψ = conj F(r′,·).
- **Hölder step.** It uses cut with χ = ψ = 1.
- **Weights.** w(n) = RS on the core and ≤ RS elsewhere. The set {p < u} lies inside the non-core, which has fewer than
  2(R + Sb^µ) points. So Σ|p − u| ≤ 4(R + Sb^µ)/|I|.
- **Diagonal formula.** 1/R + 1/S − 1/(RS), and ‖F‖⁴ ≥ max(1/R, 1/S). Note that the diagonal floor is not a lower bound:
  batch C has a value below it.

"Exactly a box norm" is literally true. The weights are uniform on r, r′ < R, s, s′ < S and n₀ ∈ I₀; the edge loss is
accounted for; and a unimodular factor a(r) from the digits below µ cancels in the box product. Two gaps, both closed here:
- **(G1) A_b, not I.** Lemma Q averages over A_b = {n ∈ I : n²(n+1) ≡ const (mod b−1)}, while the report averages over I.
  [P] Since b^µ ≡ 1 (mod b−1), on a box n ≡ n₀ + r + s. Each character e(kn/(b−1)) is therefore rank-one on the box
  and leaves ‖·‖_□ unchanged. Expanding 1_(A_b) in these characters (ℓ¹ mass ≤ the number of admissible residues)
  costs a factor ≤ (b − 1)(1 + o(1)), which is e^(o(b)).
- **(G2) The edge term needs room.** 4(R + Sb^µ)/|I| ≈ 4b^(µ+σ−L+1)/(b−1). This is not small when µ + σ = L − 1, the
  report's extreme case. For a saving e^(−Kb) one needs L − 1 − µ − σ ≥ Kb/ln b + O(1). Combined with σ ≥ 4Kb/ln b and
  µ ≥ .995L, this is still o(L) as b → ∞, so the conclusion of §4 survives. The constraint "µ ≤ L − σ − 1" in §2 and §4
  should read µ ≤ L − σ − 1 − ⌈Kb/ln b⌉.

**"Reformulation, not a reduction."** Call the remaining statement A: E_(n₀) cut(F_(n₀)) is small.
- Proved [P]: Λ small ⇔ E cut⁴ small, up to fourth powers (E cut⁴ ≤ Λ ≤ E cut). A implies Lemma Q's estimate for the
  same T (take χ = conj a, ψ = 1, then average over n₀).
- Not proved: Lemma Q ⇒ A. Rank-one twists χ(r)ψ(s) are not digit products of n. So "reformulation" (equivalence) and
  "(mild) strengthening" are **[J]**.

What is proved is: "the step that remains is a statement that implies Lemma Q's estimate." Whether it is any easier is a
judgement.

## 3. Lemma 4

[P] (a), (b) and (c) are correct; (a) and (c) are also [C] in `ident.out`. The match with `CONFIGURATION.md`:
3v(2x + v) = 6xv + 3v² with x = n₀ + r, v = r′ − r [R, `CONFIGURATION.md` line 126 names the relation].

**The proportion bound is wrong for v ≥ 1.** [C] `enemy.py` counts the residues m mod b^µ with α(m)² ≡ α(m+p)².

| b | µ | p | v | true proportion | report's per-pair bound 4b^(−(µ−v)) |
|---|---|---|---|---|---|
| 5 | 6 | 5 | 1 | .024 | .00128 |
| 7 | 5 | 7 | 1 | .0204 | .00167 |
| 5 | 4 | 5 | 1 | .2 | .032 |

All cases with v = 0 satisfy the report's bound (`enemy.out`). The error is the claim that the factors (m+m′)(m²+m′²)
carry the full b^(µ−v). When b | m, the valuations add.

**Repair [P].** Take b prime ≥ 5, p = r′ − r ≠ 0 with b^v ∥ p, m = n₀ + r, m′ = n₀ + r′, k = v_b(m). Then
m⁴ ≡ m′⁴ (mod b^µ) is the same as α² ≡ α′², because 9 is invertible. The cases:
- k < v: v_b(m⁴ − m′⁴) = 3k + v. This is < µ when 4v ≤ µ.
- k > v: the valuation is 4v. This is ≥ µ only when 4v = µ, which affects a proportion b^(−v−1).
- k = v: write m = b^v x and m′ = b^v y with x, y units and x − y a unit. Then b^(µ−4v) | (x+y)(x²+y²), and only one
  factor can be divisible by b. That gives x ≡ p′/2 or x ≡ ±i·y: at most 3 classes of x mod b^(µ−4v), i.e. of m mod
  b^(µ−3v).

Hence, for 4v ≤ µ, the proportion of n₀ is ≤ 3b^(−(µ−3v)). Uniformly over pairs, when 4(ρ − 1) ≤ µ, it is
≤ 3b^(−(µ−3ρ+3)). This is consistent with every row of `enemy.out` where 4v ≤ µ. In the regime ρ = o(L), µ ≈ L the
conclusion "not a positive proportion" survives. Also note:
- The statement proved concerns only one thing: whether the window-integer phase x ↦ x² makes the box form vanish
  identically in (s, s′) (needs S ≥ 3).
- Whether that is "route 2's named enemy", whose phases are digit-wise, is [J].

**"One-parameter curve ⇒ no equidistribution to use."** This is **a judgement, not a theorem**. What Lemma 4(c) proves:
the joint law of (start, slope) is carried by the b^µ points (⌊m₁³/b^µ⌋, 3m₁²). Shifting m₂ moves the start along the
row's own line. So in total variation (or counting discrepancy) this law is at distance ≥ 1 − b^(−µ) from uniform on
(ℤ/b^µ)².

That excludes exactly one class: arguments that replace the law of (start, slope) by the uniform law with a
total-variation error. It does not exclude Fourier arguments. Expanding E_(m₁)|E_s G(start + slope·s)|² in characters
of G, the off-diagonal terms are E_(m₁) e(k⌊m₁³/b^µ⌋/b^µ)·Φ(m₁²) with k = h − h′. These are Weyl-type sums along the
curve. Here m₁ has µ digits and the window has µ digits, so the thinness of §5 does not apply. Cubic Weyl bounds give
cancellation for k of small b-adic valuation [J; not proved here]. My judgement: the curve may well be usable; the
report has not shown otherwise.

## 4. Lemma 5

**The lemma refuted**, quoted exactly from `Q-LITERATURE.md` §6, route 3 [R]:

> "*First lemma:* for g₁…g₄ on ℤ/b^w and the map n ↦ (u, A, B, D)(n) from the cube restricted to a short progression
> (to fix the window-length problem, P5b), |E_n g₁(u) g₂(u+A) g₃(u+B) g₄(u+A+B+D)| ≤ C·min_i ‖ĝ_i‖_∞^(c) + error."

The report's quote omits "restricted to a short progression (to fix the window-length problem, P5b)" and does not
treat that clause. The lemma is also imprecise: "error", C and c are unspecified.

**Repair [P].** Restricting n to any subset (a progression included) keeps every visited point of the form c(m′) mod b^w
with m′ ∈ [b^(L−1), b^L). So the visited set still has ≤ b^L elements, and the same g works. Lemma 5 therefore refutes
every reading in which (i) the window keeps length w > L, which the two-step window forces (§2), and (ii) "error" is
o(1) uniformly in g. It does not refute a reading in which the short progression is meant to shorten the window to
w < L. The report itself says that in that case the construction does not exist.

[P] The Hoeffding step is correct with its constants:
- each of Re X_h and Im X_h is a sum of ≤ N mean-zero terms in [−1, 1], so P(|·| ≥ a) ≤ 2e^(−a²/(2N));
- |X_h| ≥ √2·a forces one of them ≥ a, so P ≤ 4e^(−a²/(2N));
- with a = √(2N ln 8N) the union over N frequencies is ≤ 1/2;
- hence |ĝ(h)| ≤ |V|/b^w + 2√(ln(8N)/N), and ln 8N ≤ w ln b + 3.

Repair: |V|/b^w ≤ b^(L−w) ≤ b^(−(σ+1)) from w ≥ L + σ + 1. The report's b^(−(ρ+σ)) needs w ≥ L + ρ + σ, which holds only
when λ ≥ 2L + ρ (the top cut after step 1), and §2 does not establish it.

[C] Realised at small base. `lemma5.py 5 4 2 7 5 5 3`: b = 5, L = 4, µ = 2, w = 7, R = S = 5.
- |V| = 496, |V|/5⁷ = .0064.
- Best of 3 sign choices: sup_h |ĝ(h)| = **.0112**, computed exactly by full DFT. The report's bound is .0325.
- Exact box average Λ(g) = **1.000000** over all 370 starts × 625 shift tuples.

For comparison, a single quadratic digit phase has ‖φ̂‖_∞ = b^(−1/2) = .447. Note [P]: this g meets Q-LIT's own kill
criterion (a) for route 3 as worded: "flat window words with twisted-box average ≥ b^(−o(1))". The computation of §6
tests only the narrower digit-product version.

## 5. Numerical test

[C] I wrote my own exact evaluator before reading `tbox.c`: `rbox.c`, flat-only words, no free-factor optimisation.
Every CUBE flat-only value at b = 5 matches the report to 5 digits (`box-b5.out`):

| flat positions | R = S | Λ |
|---|---|---|
| {8} | 19 | .14828 |
| {8,9} | 19 | .10572 |
| {8,9,10} | 19 | .10279 |
| {8,9,10,11} | 19 | .10254 |
| {9} | 19 | .14836 |
| {10} | 19 | .14082 |
| {11} | 19 | .14173 |
| {8..13} | 19 | .10249 |
| {8} | 9 | .24693 |
| {8} | 5 | .38316 |

"All 3902 boxes" in batch A is wrong wording: `runs.sh` uses stride 4, and all starts number 15 606. Stride 1 gives the
same .14828.

**The control's spread** [C]: ten independent-digit seeds.

| flat positions | control range | control sd | cube | cube excess |
|---|---|---|---|---|
| {8} | .13804–.13935 | about .00035 | .14828 | ≈ .0098 ≈ 28 sd |
| {8,9} (5 seeds) | .10377–.10402 | about .0001 | .10572 | ≈ .0018 ≈ 18 sd |

So the excess is a **finding**, deterministic and far outside the control: a structured correlation of one digit of the
cube along the s-progressions at small b and S. It is not noise. Its cause, "Dirichlet lag of the slope" in the report,
is untested [J]. I did not test my own guess either: residues of 3m² mod b^k with m ≡ 0 mod b give rows of slowly varying
digits. Not reproduced: the free-factor alternating maximisation and the b = 7, 13 batches.

**What the test can exclude** [J]: at b ≤ 13, L ≤ 8, R, S ≤ 19, 1–6 flat positions, a window truncated at 2L + 2, and
free factors found by local ascent, it excludes a flat word whose Λ − floor fails to decrease as flat positions are
added.

**What it cannot exclude:**
- anything at the scale the route needs (Λ ≤ e^(−4Kb), far below the diagonal floor ≈ 2/19 here);
- globally optimal free factors;
- effects that need S ≫ b or many positions;
- the free digits above 2L + 2;
- any asymptotic statement.

## 6. Wording that exceeds its proof

1. §0.2 is labelled [P] but contains "a degree-lowering argument has nothing to lower except box → mean". That clause is
   [J].
2. §0.3/§4: "Kill test (b) is met: route 3 has no content beyond route 2's two-slope configuration". Q-LIT's criterion (b)
   was "the defect becomes constant along the progressions". Lemma 4 does not show that: the defect still varies with
   n₀. What it shows is an identification with route 2's configuration on [µ, 2µ). "Met" and "no content beyond" are [J].
3. §0.5 is labelled [P]: "route 2's averaged-slope step is not available either". It is [J] (§3 above). §7 says
   "is absent".
4. §5: "any proof along route 3 must use the product structure … the configuration lemma adds nothing". Lemma 5 excludes
   only bounds through min ‖ĝ_i‖_∞ (more generally, through any norm that is small for the random-sign g) with w > L.
   The rest is [J].
5. §7: "the only steps that truncate digits" is unproved [J]. Other truncations are conceivable: residue classes of n,
   other shift shapes.
6. §3: "a reformulation … not a reduction" and "(mild) strengthening" are [J]; only one direction is proved (§2 above).
7. §0.4 and §7: the Fourier bound b^(−(ρ+σ)) needs λ ≥ 2L + ρ (§4 above). §4 and §0: "a proportion ≤ 4b^(−(µ−ρ+1))" is
   false (§3 above).

The papers cited from memory (Peluse 2019; Peluse–Prendiville 2024) are marked "recalled, not read" at line 132. They
are tagged [S] there, which should read "recalled, not read; not checked". They do not appear in §7.

## 7. Dead-ends paragraph (referee's version, ≤ 8 lines)

**Route 3 (Lemma Q for cubes via the twisted box), EX-Q6, 2026-12-23, refereed.** Proved: with shifts r < b^ρ and
s·b^µ, |E T| ≤ (E_(n₀)‖F_(n₀)‖_□⁴)^(1/4) + edge, a box norm on the linear boxes n₀ + r + sb^µ. The "twist" is the exact
second difference 6nrs + 3r²s + 3rs²b^µ. cut⁴ ≤ ‖·‖_□⁴ ≤ cut, so what remains is a box-local Lemma Q against arbitrary
rank-one twists χ(r)ψ(s), which implies Lemma Q's estimate (converse not shown). Proved: on cube positions [µ, 2µ) each
row is a digit word along ⌊m₁³/b^µ⌋ + 3m₁²t, m₁ = (n₀+r) mod b^µ (route 2's two-slope relation). Proved: Q-LIT's first
lemma (bound by min ‖ĝ_i‖_∞) is false whenever the window is longer than n (g = 1 on the image, random signs elsewhere).
Judgement, not proved: nothing is left for degree lowering, and Weyl sums along the curve m₁ ↦ (⌊m₁³/b^µ⌋, 3m₁²) were
not ruled out. No flat digit-product counterexample at b ≤ 13 (tiny parameters).

## What was not checked; rules

**Not checked:**
- the free-factor maximisation and its "validation" lines;
- batches B–D except the b = 5 rows of D;
- `CONFIGURATION.md` beyond the line naming the relation;
- reduction (P1) of Q-LIT, which the report relies on;
- the Peluse papers.

**Rules.** All followed. No subagents. Nothing under /tmp. Ivory only, with no M4 use: each run under
`nice -n 19 ionice -c3`, `ulimit -v 1500000` and `timeout`, at load ≤ 0.72, each run under 4 s; one small C file
compiled with `cc -O2`. Nothing pushed or sent. A final `ps -o pid,ni,etimes,cmd -u $USER` on ivory shows no process of
mine; the processes listed belong to other sessions.
