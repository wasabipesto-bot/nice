# Check B of pull request 324 (`uniform-transfer`, claim 323; namespace `Lumen.UniformTransfer`)

Referee B, method B (own derivation first, own exact programs). Report written from 12:08 UTC on 2027-01-01
(`date -u`). Lean not compiled by me. Files: `pr324/B/FIRST.md` (written before reading the contributed
argument), `B/exact_b.py` with outputs `B/out_part_1.txt`, `B/out_parts_5_2_4_3.txt`, `B/controls_b.py` with
`B/out_controls.txt`. Nothing of `pr324/A/`, `CHECK-A.md` or the other pull requests' folders was read.

## Verdict

**PROVED AS STATED, given the recorded statements it uses** (list below), for all 23 theorems. No error, no gap,
no counterexample, no hypothesis that nothing satisfies. 12 theorems stand on definitions and Mathlib alone, 2 more
on generic recorded lemmas (`used_full` of C4.96, `mem_window` of C4.76); 9 rest on recorded end statements of
C4.96, C4.83, C4.92, C4.93. Every statement
holds on every case I computed, and each step matches my own derivation written first (`FIRST.md` §§4-6). The
compile log `compile-2027-01-01b/logs/Check324.log` (exit 0, 23 theorems on the three standard axioms, 9
definitions) prints the same statements I read from the sources; `REPORT.md` of that batch did not exist when
these verdicts were written.

**Recordable statement.** For integers b ≥ 2, d, reals c, γ > 0 with 100γ < min(c, 1 − 4c), T = ⌈100/γ⌉ ≤ d ≤
b/10, real N ≥ b^((1−c+6γ)d), any real ξ and any Z ⊆ {0, …, b − 1} with 4·#Z ≥ 3b: with A_i the fraction of the
grid points t = (j + ξ)/N of [1/2, 3/4) whose first i fractional base-b digits of t² and of t³ (floors, leading
zeros kept) are 2i pairwise distinct digits of Z, A_d^(s) the same with both d-digit strings unchanged for every u
in the CLOSED [t, t + b^(−s)], and p_i = (#Z)_(2i)/b^(2i): if b ≥ B₀ = ⌈16^(4/γ)⌉ then |A_d/p_d − A_T/p_T| ≤ K/b^25
and |A_d^(s)/p_d − A_T/p_T| ≤ K/b^25 for every real s ≥ 2d, K = 2C₀ + 9π² ∈ [2083.175260800748, 2083.175260800749];
for η > 0 both are < η once b ≥ max(2, B₀, ⌈(2K/η)^(1/25)⌉). Given C4.96 and C4.83 (and C4.76). Range: b > 2^8000
always (B₀ = 2^(16/γ), γ < 1/500). This is display (1) of C4.37 with an explicit T, constant and threshold; it is
not the count of heads and says nothing about conjecture 4, which is OPEN.

## 1. Each theorem (question 1)

Verdict on every line: proved as stated (by reading the statement, my own derivation, and the computations
named); "given X" names the recorded statements used.
- `UTSum`: `C_pos`; `cost_eq` (4^i·cost·4^i = C·(16/b^(γ/2))^i: exact on 48 rational cases; the coefficient of
  `Redraw.cost`, (64 + 36π²) + (32 + 40π + 36π²) + √…, is C₀ as a polynomial identity); `accumulate` (600 exact
  sequences, q ∈ {0, 1/16, 1/3, 49/100, 1/2}, T ∈ {0, 1, 2, 5, 17}, widths 0 to 20, increments all +, alternating,
  random, zero: 0 failures, 230 equalities: every d = T and every extremal all-plus sequence at q = 1/2, where
  |f(d) − f(T)| + 2Cq^(d+1) = 2Cq^(T+1) exactly, so the lemma is sharp; at q = 51/100 and 2/3 the extremal d = T + 1
  case fails, so q ≤ 1/2 is needed). All outright, any q ∈ [0, 1/2], any T ≤ d.
- `UTLetters`: `remove`, `place`, `read_eq`, and the definition `written` (position j reads `letter` (i − 1 −
  ⌊j/2⌋) of t² for even j, of t³ for odd j: square first within a pair, deepest digit first; b = 10, i = 3,
  t = 5/8 gives (0, 4, 9, 4, 3, 2), against long division t² = 0.390…, t³ = 0.244…). Outright, b > 0, x ≥ 0.
- `UTNorm`: `next_mass` outright for every b, z, i (43,019 exact cases, 22,686 with an exhausted alphabet 2i > z,
  where both sides are 0: natural subtraction and `descFactorial` agree); `lower`, `normalize` given C4.83's
  `normalizer_lower`; `relative` given that and C4.96's `step`.
- `UTRate`: `startBase`, `scale`, `ratio_bounds`, `rate`: outright, b ≥ startBase(γ), γ > 0.
- `UTEvent`: `event_iff` (uses C4.96's generic `used_full`), `prob_eq` (uses C4.76's `mem_window` for t ≥ 1/2).
- `UTGrid`: `ratio_identity` given `normalizer_lower`; `ordinary` given `step`, `normalizer_lower`, `mem_window`;
  `endpoint` given C4.83's `normalized_loss`.
- `UTBound`: `K_pos` outright; `defined` given C4.92's `record_params` (N ≥ 8), C4.93's `end_cost` (at H = 0,
  ε = 0: #W > 0) and `normalizer_lower`; `bound` given `step`, `normalizer_lower`, `normalized_loss`, `mem_window`.
- `UTRecord`: `threshold_bound` outright; `uniform` as `bound`.
(The assignment's count, 23 theorems and 9 definitions, is right: C, ratio, written, startBase, event, A, stableA,
K, baseFor.) Rule-5 scan of the eight files: no hit.

## 2. The objects against the record's (1) (question 2; points (a), (f))

Record, §1, word for word: "Let A_i be the probability that the first i fractional digits of each of t²,t³ are
jointly distinct and in Z⊆[0,b)∩ℤ. Use floors at terminating expansions. Write z_*=|Z|, p_i=(z_*)_{2i}/b^{2i}";
t = (j+ξ)/N ∈ I = [1/2,3/4); (1) |A_d/p_d − A_T/p_T| = o(1); stable form "both d-digit strings be unchanged for all
t'∈[t,t+b^{−s}], where s≥2d"; "Take for example T=⌈100/γ⌉".
Lean, as printed: `A b i Z N ξ` = `chance N ξ (event b i Z)` = #{j ∈ W : event(t_j)}/#W, W = `window ξ N (1/2)
(1/4)` = the integers in [⌈N/2 − ξ⌉, ⌈3N/4 − ξ⌉), i.e. t_j ∈ [1/2, 3/4) half-open for N > 0; `event` = `written`
injective (2i letters pairwise distinct) and every letter in Z; `letter b k x` = ⌊b^(k+1)x⌋ − b⌊b^k x⌋, the (k+1)-th
fractional digit by floors, so leading zeros are kept and a terminating expansion reads trailing zeros. `stableA`
= `chance` of `event b d Z t ∧ stable b d s t`, `stable` = for every u in `Set.Icc t (t + b^(−s))` the first d
letters of u² equal those of t² and of u³ those of t³ (closed, both strings, s real, b^(−s) an rpow).
`normalizer b z d` = `descFactorial z (2d)`/b^(2d) = p_d. All as the record says.
- Measured (my own code from the definitions, exact rationals): 67,797 (point, alphabet) cases over b ∈ {2, 3, 4,
  5, 7, 9, 10, 12, 16}, i ≤ 3, six N (integral and not), four ξ (negative, fractional), three Z (all, without 0,
  irregular): `event` = `passAt` of C4.96 = the long-division event of the record, 0 mismatches; `A` = `prob` =
  record's A on all 648·3 cells; 435 cases at which t² or t³ terminates at the depth read, 24 more constructed
  (N = 4b^k, ξ = 0): 0 mismatches; 20,619 cases whose cube word has leading zeros. These small cases are outside
  the large-scale hypotheses and test the conventions only.
- `prob_eq`: the same window, the same denominator #W, for every i (N > 0); the order square/cube is irrelevant
  to the event (a set test), and `event_iff` is exactly "injective and in Z" ⟺ "#letters = 2i and ⊆ Z".
- Stable event: 526,074 points (b ∈ {2, 3, 4, 9, 10}, d ≤ 3, s = 2d and s = 2d + 1/2 at b = 4, 9 where b^(−s) is
  rational): the definition read literally (right end and interior points) = "no integer a with b^d t^e < a ≤
  b^d (t + b^(−s))^e", 0 mismatches, 1,916 unstable points. As the record's stable form needs: for t < 3/4 and
  s ≥ 2d ≥ 2, u ≤ 1 and u², u³ < 1, so "first d letters agree" is "⌊b^d ·⌋ equal".
- Against (1) (point f): the same two ratios (A_d/p_d and A_T/p_T, the stable form replacing A_d only), the same T
  as the record's example, the same window, sample and digit event, the same normaliser. **Stronger**: explicit
  constant K, explicit rate b^(−25), explicit threshold B₀ independent of c, d, N, ξ, Z, s. **Narrower**: T is
  fixed at ⌈100/γ⌉ (the record asserts some T and offers this one). **Wider**: any real ξ (record 0 ≤ ξ < 1).
  The record's later use (`paired-heads/NOTES.md` §4, read only): "Apply both conclusions of TRANSFER.md (1) with
  d=⌊θs⌋, 2d≤s, z_*≥3b/4 and N≥b^{(1−c+6γ)d}", ξ a residue ratio in [0, 1), b = pR with p → ∞, "the two bounds
  agree to o(p_d)": an o(1) in (1) is what it uses, and `bound` gives it for b ≥ B₀ (at its example γ = 1/10000,
  B₀ = 2^160000); not checked by me beyond that sentence.

## 3. Hypotheses (question 3); satisfiability; range (point d)

`bound`, as printed: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ d, d ≤ b/10 (natural division, the
same as the record's d ≤ b/10 for integer d), b^((1−c+6γ)d) ≤ N, any ξ, Z ⊆ range b, 3b ≤ 4·#Z, startBase γ ≤ b.
`uniform`: the same with 0 < η and baseFor γ η ≤ b in place of 2 ≤ b and startBase γ ≤ b. Every one is a record
hypothesis (§1 of TRANSFER.md) except b ≥ B₀, which is the record's "b sufficiently large" made explicit; no
hypothesis comes from the chain C4.84 to C4.96: `step` asks exactly the record's hypotheses and Z ⊆ range b, and
`normalized_loss` exactly these and 2d ≤ s, 3b ≤ 4n (with n = #Z here). **None of the cited inputs is a
hypothesis of `bound` or `uniform`**: all are imported theorems.
Admissible γ: exactly 0 < γ < 1/500 (min(c, 1 − 4c) ≤ 1/5, equality at c = 1/5). **An admissible tuple in exact
arithmetic**: γ = 1/512, c = 1/5 (100γ = 25/128 < 1/5), T = 51,200, b = 2^8192 = startBase(1/512) exactly (4/γ = 2048),
d = T ≤ ⌊b/10⌋, N = b^41560 = 2^340459520 (= b^((1−c+6γ)d) exactly, (1 − 1/5 + 6/512)·51200 = 41560), ξ = 0,
Z = range b: every hypothesis holds; the sample is nonempty (N ≥ 8, `defined`). No emptiness is hidden.
**Range**: b ≥ B₀ > 2^8000 ≈ 10^2408.2 for every admissible γ (the infimum 2^8000 is not attained); T ≥ 50,001; the
record's own range b ≥ 500,010, i ≥ 50,001 is contained in it.

## 4. Constants, normaliser, summation, threshold, endpoint; mutants (question 4; points (b) to (e))

**Normaliser (b).** p_(i+1) = `factor`(b, z, i)·p_i (`next_mass`) holds for EVERY z with natural subtraction; at
2i + 2 > z both sides are 0. Division by p_i is never totalised in the proofs: `normalize` divides only under
3b ≤ 4z and i ≤ b/10, where `normalizer_lower` gives p_i ≥ 4^(−i) > 0; `defined` states positivity through d.
`ratio_identity` is the identification of C4.96's `factor` with p_(i+1)/p_i that C4.96's entry lists as "on paper":
**it is now in Lean** in the range. Where z ≥ 3b/4 and d ≤ b/10 are used: only in p_i ≥ 4^(−i) (here) and inside
`step`/`normalized_loss` (as given). My derivation: every factor (z − k)/b with k ≤ 2i − 1 is ≥ (z − 2i + 1)/b ≥
11/20 + 1/b > 1/2 from the two hypotheses, so p_i ≥ 4^(−i) with room. Measured: 0 failures on 235,234 in-range
triples (b ≤ 300), and at the edges b = 1000, 2000, 5000 with z = ⌈3b/4⌉, i = b/10 (exact integers). Where it
fails: the least z with p_i ≥ 4^(−i) for all i ≤ ⌊b/10⌋ is between 0.571b and 0.619b (b = 20 to 300); at
z = ⌈3b/4⌉ the inequality holds up to i ≈ 0.21b (the per-factor argument up to ≈ b/8). Both hypotheses have room.
**Summation (c).** From C4.96 as printed: |A_i − f_i·A_(i−1)| ≤ 4^i·C₀·b^(−γi/2); divided by p_i ≥ 4^(−i) the
increment of A_i/p_i is ≤ C₀·16^i·b^(−γi/2) = C₀·q^i, q = 16/b^(γ/2) (`cost_eq`, `normalize`: the exponent γi/2 and
C₀ as printed in `Redraw.cost`). `accumulate` with the first increment at i = T + 1 gives |r_d − r_T| ≤ 2C₀q^(T+1)
(constant 2 = 1/(1 − q) at q = 1/2; the empty range d = T is equality). The step is applied at T < i ≤ d only,
where ⌈100/γ⌉ ≤ i holds; no step at i = T is needed.
**Threshold (d).** b ≥ B₀ ⟹ b^(γ/4) ≥ 16 (`scale`: (16^(4/γ))^(γ/4) = 16 exactly) ⟹ q ≤ b^(−γ/4) ≤ 1/16 ⟹
q^i ≤ b^(−γi/4) ≤ b^(−25) for γi ≥ 100, used at i = T + 1 and at i = d. Exact integer checks: B₀ for γ = 3/2000,
7/4001, 1/512 (B₀^p ≥ 16^(4q) > (B₀ − 1)^p for γ = p/q; 10,667, 9,146, 8,193 bits); `threshold_bound`: b^25 ≥
2K/η ⟹ K/b^25 ≤ η/2 < η (strict even at an exact ceiling), checked with rational bounds on K for η = 10^(−e),
e ∈ {0, 10, 100, 1000, 10^4, 10^5}. The third term of `baseFor` exceeds B₀ only for η < 2K/B₀^25, below about 10^(−60200)
(at η = 10^(−100000) it has 4001 digits, B₀ ≥ 2409 digits). The smallest base: q ≤ 1/2 from b = 2^(10/γ); the
ordinary sum ≤ 2C₀b^(−25) through q^(T+1) from log₂ b = 8191.84 at γ = 1/512 (8015.84 at 1/501, 15999.84 at
1/1000), against log₂ B₀ = 8192, 8016, 16000: **B₀ is within 0.2 bit of the least base this route allows**; the
stable term needs only log₂ b ≥ 8/γ (4096 at 1/512).
**Endpoint (e).** C4.83's `normalized_loss` as printed: |chance(A)/p_d − chance(A ∧ stable b d s)/p_d| ≤
9π²(4/b^(γ/2))^d for any predicate A, under the record hypotheses, 2d ≤ s (real) and 3b ≤ 4n; `endpoint` applies
it with A = `event b d Z`, n = #Z, the same s, and enlarges 4 to 16 (monotone, d-th power of positives). Its
hypotheses 4n ≥ 3b and s ≥ 2d are exactly those of `bound` (n = #Z; ∀ s ≥ 2d). Then 9π²q^d ≤ 9π²b^(−25) by γd ≥ 100
and the triangle inequality gives K = 2C₀ + 9π². Bracket (Machin, 70 terms; integer square roots):
π ∈ [3.1415926535897932384626433, 3.1415926535897932384626434], C₀ ∈ [997.174410595471937, 997.174410595471938], 9π² ∈
[88.826439609804, 88.826439609805], K ∈ [2083.175260800748102, 2083.175260800748103] (the notes: 2000 < K < 2100).
**Mutants (all seven).**
1. z = ⌈3b/4⌉ − 1: p_i ≥ 4^(−i) still holds on all 4,679 (b, i) with b ≤ 300, i ≤ b/10: **cannot fail: room, not
   a pass** (it only breaks the Lean hypothesis 3b ≤ 4z of `normalizer_lower`).
2. The sum started one term late (bound 2Cq^(T+2)): **fails** on 179 of 600 sequences (32 of the notes' 48).
3. q = 4/b^(γ/2): `cost_eq` with 4 **fails** on 44 of 44 cases with i > 0; dividing by p_i ≥ 4^(−i) cannot drop a
   4^i (it would need p_i ≥ 1).
4. B₀ = ⌈16^(2/γ)⌉: **fails**: there q ≥ 1 > 1/2 (γ = 1/512, b = 2^4096: q = 1 exactly; also at 3/2000, 7/4001),
   so `accumulate` does not apply and q^(T+1) ≤ b^(−25) is false.
5. The stable interval half-open: **a different event**: it differs from the closed one on 19 natural points and on
   all 34 constructed points with t + b^(−s) an exact digit hit; Lean's `Icc` is the record's closed interval.
6. s just below 2d: **cannot fail at computable sizes** (the bound is vacuous there); C4.83 uses s ≥ 2d through
   4R·b^(−s) ≤ b^(−m−γd/2) (its `scale`), which s ≥ d + γd/2 + log_b 4 would already give: room, not a pass.
7. γi just below 100: **fails**: γ = 1/512, b = 2^8192 (q = 2^(−4)), i = 51,199: q^i = 2^(−204796) > 2^(−204800) =
   b^(−25); at i = 51,200 it holds. The ceiling in T is needed.
Also: the denominator b(b − 1) in `factor` fails 5,530 times (b ≤ 40), a dropped leading zero fails 3,467 cases,
the other expansion at terminating points 67, the closed window [1/2, 3/4] 154 cells.

## 5. The rules of claim 323 (question 5)

- Uniform ε form of (1), ordinary and stable, on the actual shifted grid: met (`uniform`, `bound`).
- T = ⌈100/γ⌉: met. Explicit threshold independent of Z, d, N, ξ, s: met (`baseFor` depends on γ, η only, not c).
- The true falling-factorial normaliser: met (`Endpoint.normalizer` = descFactorial/b^(2d)).
- The existing stable-endpoint estimate and #322: met (`normalized_loss`, `normalizer_lower`, `step`, unchanged).
- The integer-word digit convention against the floor differences: met (`read_eq`, `event_iff`, `prob_eq`).
- Kill rules: no stronger range (the record's hypotheses only, plus b ≥ B₀); no loss growing with depth (K/b^25
  for every d); no regularity of Z; stable event, grid, depth and scale hypotheses unaltered: all met.
- Controls for wrong normalisation and an omitted term, first and empty telescoping ranges, exponent and threshold
  rounding: present in `check.py` and reproduced (below). Statement and axiom audit: in `reproduce.sh` (read, not
  run; it offers `lake exe cache get` under GET_CACHE, writes under `mktemp -d`, and its last line runs `check.py`
  from the Mathlib folder, where the relative path is wrong: the same slip as in 322, no mathematical effect).
- The claim says the application beyond (1) stays separate: so do the notes.

## 6. The contributed controls (question 6), read not run, reproduced with my own code

12,128 normaliser steps, 5,530 wrong-denominator failures: reproduced (12,128; 5,530). 48 geometric sums, 32
late-start failures: reproduced (48; 32). 765 grid points, 8 exact hits, 226 stability failures at s = 2d:
reproduced (765; 8; 226) with my closed-interval test. "2000 < K < 2100": reproduced (K ≈ 2083.1753). The four
scale ceilings and five tolerance ceilings: not the same list; my own (3 γ, 6 η) agree in kind. `check.py` tests
stability only at the right endpoint by monotonicity; my test reads the definition and an independent carry form.

## 7. Differences from the recorded text (question 7)

- o(1) → K/b^25 with K = 2C₀ + 9π²: explicit constant (stronger).
- "b sufficiently large" → b ≥ ⌈16^(4/γ)⌉, not depending on c: explicit constant.
- "There is a fixed integer T" → T = ⌈100/γ⌉, the record's example: narrower (in the choice), explicit.
- 0 ≤ ξ < 1 → any real ξ: wider. s: real in both. Z ⊆ [0, b): the same. z_* ≥ 3b/4 ⟺ 3b ≤ 4·#Z: the same.
- The digit event, window, sample, normaliser, closed stability interval: the same (no error found).

## 8. What the record may state, and what it must not (question 8)

May state: "Display (1) of C4.37, ordinary and stable, is proved in Lean on the shifted grid for the digit event
with the explicit bound K/b^25, K = 2C₀ + 9π² ≈ 2083.18, T = ⌈100/γ⌉, for b ≥ ⌈16^(4/γ)⌉ (above 2^8000 for every
admissible γ), and in ε-form for b ≥ max(2, ⌈16^(4/γ)⌉, ⌈(2K/ε)^(1/25)⌉), given C4.96, C4.83 and C4.76; the
identification of C4.96's factor with p_i/p_(i−1) is in Lean in the range (`ratio_identity`)." Must not state:
a bound with content below b = 2^8000 (below B₀ the statement asserts nothing; there the one-step error of C4.96
is already above the trivial bound up to 2^2000, and the summation needs q ≤ 1/2, b ≥ 2^(10/γ) > 2^5000); the
count of heads; display (6) as an integral, the unfreezing, the identification of C4.94 (claim 333), the finite
smoother as the record's convolution (they are inside the proof route, not in the end statement, which names no
smoother); anything on conjecture 4 beyond "open".
**Size.** At b = B₀: K/b^25 = 10^(−60323.09) at γ = 1/501, 10^(−61647.62) at 1/512, 10^(−120408.68) at 1/1000; below
10^(−60202.68) at every admissible b ≥ B₀, against ratios A/p of order one: informative there; nothing below.

## 9. Anything that should stop the recording (question 9)

Nothing. Points (g) and the dependence: the end statements are display (1) on the sample for the digit event; all
inputs are discharged inside Lean (no inherited hypothesis); the chain C4.84 to C4.96 enters only through `step`.
What falls with each input: without `step` (C4.96): `relative`, `ordinary`, `bound`, `uniform` (`endpoint` stands).
Without `normalizer_lower` (C4.83): `lower`, `normalize`, `relative`, `ratio_identity`, `ordinary`, `defined`,
`bound`, `uniform`. Without `normalized_loss` (C4.83): `endpoint`, `bound`, `uniform` (the ordinary half stands as
`ordinary` + `rate`). Without `mem_window` (C4.76): `prob_eq`, `ordinary`, `bound`, `uniform`. Without
`record_params` (C4.92) or `end_cost` (C4.93): `defined` only (unused by `bound`). C4.96's generic `used_full` and
the definitions of C4.46 (`Bins.digits`), C4.88 (`address`), C4.96 (`readPair`, `full`, `letters`) carry
`read_eq`, `event_iff`. The 12 outright theorems stand in every case. A doubt about an earlier link: none beyond
what their entries record (C4.94's identification, not used by the digit event).

Rule breaches of my own: none. Nothing of mine is left running on ivory or on the M4 (my runs were foreground;
the M4 folder holds `exact_b.py` and two output files, copied here).
