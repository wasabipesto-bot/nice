# PR 216 (`contrib/lumen/markers/`), referee A: line by line, exact arithmetic

Written 2026-12-28 (started 03:25 UTC, `FIRST.md` 03:26 UTC, report from 03:36 UTC, all by `date -u`). Brief
`contrib-checks/BRIEF-CHECK.md`; assignment `ASSIGNMENTS-2026-12-28.md` with lines 9–33 of `ASSIGNMENTS-2026-12-26.md`.
Files: `contrib-checks/pr216/A/` (`FIRST.md`, written before the proofs were read; `check_a.py` → `check_a.out`, my
own code, run on ivory niced, idle I/O, `timeout 20`, 500 MB cap, under 20 s each). Nothing computed on the second
machine (no run needed one). The other referee's files and the folders `pr212/`, `pr214/` not read. **Lean not
compiled by me.** `check.py`, `reproduce.sh` read, not run.

## Verdict

**No error, no counterexample, no unsatisfiable hypothesis found. PROVED, WITH THE GAPS FILLED BELOW, as a written
argument CONDITIONAL on inputs that are not all proved** — in particular on a part of C4.37 that was checked in outline
only (gap 1), and on PR 212 §3–§5 (under check today). The point named first, (c) — one shift, then exponentially many
DISTINCT eligible low sets with the full translated window — is sound: the count is a count of sets (ratio of (6) to
(7)), the full window test is kept in the lower bound (6), and the upper bound (7) holds for every shift and every set,
with the window gain w^s paid on both sides. Every explicit inequality of §3–§7 recomputed (table under "What I
recomputed"); none fails.

## Errors, gaps, slips (in order of weight)

1. **Gap (of record, not of logic): the low-word side rests on the outline-checked extension of C4.36.** Estimate
   (4) is R§3 (PR 212) with changes, and R§3 uses O§2–§7 (C4.36) with the constants of `paired-heads/NOTES.md` §2.1
   at A = 9 (Q ≤ p⁹). Estimate (5) cites that §2.1 directly ("projection error p^(−i/4000) with block ⌊i/1000⌋,
   by #206 §2.1 with A = 9"). C4.36 was checked for R ≤ p⁷ only; PR 206 NOTES §2.1 (R ≤ p^A) was checked in outline
   only (PR 206 referee B's reservation; PR 208's reports say the same). The assignment's list "C4.36, C4.37, C4.38,
   PR 212" must read: C4.36 **as extended to Q ≤ p⁹ by PR 206 NOTES §2.1 (outline only)**. No repair here; it is the
   same open input as PR 212's.
2. **Gap (written as a sketch): the new upper estimate (5).** The bookkeeping is right and I re-derived it (weights
   G_c(k) ≤ 100^k; moment density 1 − 2Σ(100/512)^k = 0.515 > 0; one-step multiplier r/max(r, 0.01p) ≤ 1 for both
   letters of a pair; at depth s the weight is DETERMINISTIC given F, since every bin is used exactly m_c times, so
   P_F = mass/weight; the per-letter log average; separation cost 4^i·512^(2i) = 2^(20i) against p^(−i/4000), giving
   p^(−i/10000) once log₂ p ≥ 400,000/3). What is asserted, not written, is that the projection of O§3.2–§3.4 (and
   R(2)) holds for the test "all letters distinct and in F" with the G-weights, i.e. with the target alphabet F and a
   different weight family in place of S₀ and F_c. That is the same kind of change R§3 itself makes (under check
   today), and the sign/moment mechanism of O§3.3 (checked for PR 204) is used unchanged apart from 16 → 512. I see no
   reason it fails; a referee of PR 212's §3 who accepts R(2) for R's tests should be asked whether it covers this test.
3. **Gap (filled): (4)'s two changes to R§3.** (i) 1/50 → 1/1000: R takes C₁we^K < 1/100; here C₁we^K < 1/2000
   gives initial t·D ≤ p^(1/4)/2000 + o(p^(1/4)) ≤ p^(1/4)/1000, so A_s ≤ p^(O(1))exp(p^(1/4)/1000) and the mass with
   final discrepancy ≥ 0.005 is ≤ p^(O(1))exp(p^(1/4)(1/1000 − 1/200)) = p^(O(1))exp(−0.004p^(1/4)) as stated.
   (ii) The cap 0.21p: on the one-letter bin test, D_s < 0.005 gives available ≥ (λ_s − 0.005)p with λ_s = 1 − w − 0.2,
   so used ≤ (1 − w)p + O(1) − (0.795 − w)p = 0.205p + O(1) ≤ 0.21p; each weight factor p/(m_c − k) ≤ 1/0.789 =
   1.2674 ≤ 1/0.77 = 1.2987. Starting-mass ratio 2^1130 = 2^h with h = n + 1 = 1130 of R: consistent.
4. **Slip (harmless), §6 "z ≥ 0.718b"**: the stated choices give z ≥ b − ⌊0.28b⌋ − (wb + 1) + ⌊b/100⌋ ≥ 0.729b − 2.
5. **Slip (harmless), §6 exceptional set**: the displayed sum omits the factor 1/K₀ of the Fejér majorant; the bound
   as stated is larger than needed, so the conclusion stands.
6. **Threshold (statement constant)**: besides the ineffective thresholds of the inputs (C4.36: p₀ of order
   exp(e^229) or more), §6 needs b^(−ℓ/2) = o(P(z)) with ℓ = ⌈10⁻⁸b⌉, i.e. ln b > 2.63·10⁷ at least (computed). "Not
   effective" is honest; the record must say "for all sufficiently large p (ineffective)".

## Per section

**(c) §4, selecting the shift [re-derived]. Sound.**
- Window (2): n = Q^s(η + p^(2s)H), H = h + p^s·t; n³/b^(2s) = Q^sη³/p^(2s) + 3Q^sη²H + B·(integer), and
  3Q^sη²p^s·t = 3Bη²t; so the window is the low s digits of ⌊y³/B²⌋ + 3Q^sη²h, independent of t. Exhaustively
  checked against the pinned window digits (positions L + i, L = 2s) at (b, p, Q) = (20, 5, 4), (30, 3, 10),
  (30, 5, 6), (40, 5, 8): 458,541 cases, 0 failures. (3): b^sT_h = y³/B² + 3Q^sη²h exactly.
- (6): adding p^i z to h adds b^i·Q^(s−i)·3η²z; digits below i fixed, digit i moves by Q·(Q^(s−i−1)3η²z mod p) mod b,
  a bijection of the p values onto one residue class mod Q when p ∤ 3η (checked exhaustively at (40, 5, 8): 24,960
  steps, 0 failures; negative control p | Q at (50, 5, 10): 24,960 of 124,960 fail, as they must). Each class has
  ≥ ⌊wp⌋ ≥ wp − 1 members of I, so at fixed η, P_h(J_h) ≥ (w − 1/p)^s = w^s·exp(−o(s)) (s/(wp) = o(s)). Averaging
  over h gives one h with P(L ∩ J_h) ≥ P(L)·w^s·e^(−o(s)); L does not depend on h. The full window (all s positions).
- (7) at every h and every possible F: g ≥ 0 majorises 1 on radius 0.51w (1_(0.55w) * Fejér, divided by 0.95;
  integral 1.1w/0.95 = 1.158w ≤ 1.25w); a digit in I puts {b^jT_h} within w/2 + 1/b ≤ 0.51w of 1/2. Product over
  J ≤ j < s only (an upper bound; positions dropped only here). Constant term ĝ(0)^(s−J)·P_F ≤ (1.25w)^s·e^(o(s))·P_F
  since J = 4000m = O(s/log p). Nonconstant terms: U′ = Σk_j b^j with |k_j| ≤ deg g < p, so ord_p U′ = j₀ = first index
  ≥ J (Q^j a unit). Error ≤ H^s·2·4^s·p^(−m/2) ≤ 2(4w²/(10⁶H))^s against main base 0.00841·w: exponentially smaller.
- (8) = R§5 (9) with two changes, both re-derived: (i) F replaced by the unweighted F₀ (cost 4^s instead of 1024^s;
  the sign identity: lower letters +, upper −, probability 4^(−s) iff the 2s letters are distinct; distinct in F with
  |F| = 2s means set F); (ii) T replaced by T_h: the added phase 3hU′(η² − η′²)/p^s is LINEAR in x, so the t²
  coefficient of the differenced phase is 3U′p^(s−m)(z − z′)p²/p^(3s), reduced denominator p^D, D = 2s + m − j₀ − v − 2
  ≥ s (j₀ ≤ s − 1, v ≤ m − 1), and the low-word Fourier terms add t² coefficients with denominator | p^(s−2), cubic
  | p^(s−3): nothing can lower p^D. Uniform in h. Top-m word = ⌊b^m(Q^((k−1)s)η^k mod p^s)/p^s⌋: exhaustive at three
  splits, 25,162 cases, 0 failures. R§4 (7): case r < 1000m: residues mod p^r make the cubic constant (c₃p^r integral),
  q = p^(D−2r) ≥ p^(s−2000m), L = p^(s−m−1−r), L²/q = p^(j₀+v−3m) ≥ p^(3997m); case r ≥ 1000m: one differencing,
  leading coefficient 3c₃h′ of denominator p^(r−ord h′) ∈ [p^(500m), p^s] off a p^(−500m) share; both give ≤ p^(−100m).
  Point indicators b^(4m) ≤ p^(40m), Fourier mass O(s log p)⁴: off-diagonal ≤ p^(−50m); diagonal p^(−m); hence (8).
- **Count of sets**: #{F} ≥ P(L ∩ J_h)/max_F P(F, J_h) ≥ ((0.77/0.21)²e^1.88/1.25)^s e^(−o(s)) = 70.49^s e^(−o(s)).
  This is a count of distinct low SETS among columns that pass the full window test at the one shift; no averaging
  over h is used after h is fixed ((7) is for every h). Answered: yes, exponentially many distinct eligible masks.

**(b) §3 [arithmetic re-derived; the analytic steps read].** (4): see gap 3. (5): see gap 2; the integral:
(1/0.21)∫₀^0.21 log max(t, 0.01)dt = log 0.21 − 1 + 0.01/0.21 = −2.51303 < log 0.21 − 0.94 = −2.50065; averages
increase with m_c, maximal at the cap 0.21p; so P_F ≤ (0.21e^(−0.94))^(2s)e^(o(s)) uniformly in F with bin counts
≤ 0.21p. **Steps of PR 212 used, for joining with its reports**: R§3 whole (start of the recurrence with the reserved
alphabet S₀ excluding 0 and I; initial mass M_d ≥ 2^(−d), d = ⌈p^(2/5)⌉; projection (2) with k₀ = 10, t₀ = 111,
n = 1129, h = 1130, m₀ = ⌊i/1000⌋; patterns (3) D_i ≤ C₁(w + d/p); drift (4) uniform in w; the potential with the
delayed sum; the mass conclusion μ_s1 ≥ 1 − o(1)); R§4 (7) and (8) verbatim, same (6) ranges; R§5 the Cauchy–Schwarz
argument (10) and the point-indicator expansion. **Changed**: in R§3 the constant 1/100 → 1/2000 (hence 1/1000 in the
potential) and the final discard D ≥ 0.005 (cap 0.21p); in R§5 the weight F → F₀ and T → T_h; new: (5) and (7).
**Not used**: R§1's statement, R§6 (the J lost positions and the conversion to exact digits), R's count (1).

**(d) §5 [re-derived]. Sound.** Containment ratio C(⌊0.28b⌋, 2s)/C(b, 2s) = (0.28^0.28·0.8^0.8/0.08^0.08)^b e^(o(b)):
per b, −0.332887 (exact binomials at b = 10³, 10⁴, 10⁵: −0.332373, −0.332835, −0.332882). Per s: 70.4866 ×
0.0358336 = 2.5258 > 2 (2.3125 with e^1.88 replaced by 6, as `check.py` does). Residue factor b − 1 = e^(o(s)).
Σ_(i<k)C(b, i) ≤ (100e)^(b/100): exponent 0.05605 per b < ln2/10 = 0.06931. Sauer–Shelah (Pajor) as in `extract`.
**§6 [re-derived]. Sound, given (9).** Grid: gcd(p^(2s), b − 1) = 1, u = (j + ξ)/N, N = Q^s/(p^s(b − 1)) ≥
b^((7/9)s − o(s)) ≥ b^(0.76s); TRANSFER parameters c = 0.245, γ = 10⁻⁴: 100γ = 0.01 < min(0.245, 0.02), 1 − c + 6γ =
0.7556 < 0.76. (9) is PR 208's count (1) exactly (every alphabet of size ≥ 7s = 0.7b, every residue, i.e. arbitrary
ξ; P = p ≤ b^(1/9) is inside P ≤ b^(1/8−ε)); PR 208 §3 already uses an arbitrary shift ξ, and TRANSFER (1) is stated
"uniformly in all other parameters" with arbitrary ξ: no new uniformity is needed. Prescribed intersection: case
|A| ≤ 0.004b: |M \ A| ≥ ⌊b/100⌋ − 0.004b ≥ 0.005b; (1 − r/z)^(2s) ≤ e^(−0.001002b). Case |A| > 0.004b: the thinning
identity (z − r)_(2s)/(z)_(2s) = (z − 2s)_r/(z)_r and the avoid probability (z − 2s)_r/(z − |A|)_r re-derived;
bound C(1 − 0.004)^r = Ce^(−0.0000401b) ≤ C′e^(−0.000039b). Endpoints: the scaled power moves by < 3b^(−ℓ), so D's
words are prefixes of H's words of length ≥ s − ℓ off the exceptional set; Fejér plus the second-derivative test
(φ″ ≍ v b^(s−ℓ)/N² on u ∈ [1/2, 1)) gives ≪ b^(−ℓ/2) + b^(−0.26s+O(ℓ)); retracing ≤ 2ℓ letters: Σ_(i≤3·10⁻⁸b)C(b, i) ≤
e^(5.50·10⁻⁷ b) < e^(10⁻⁶b); per-trace probability ≤ Ce^(−0.000038b) ≤ e^(−0.00003b); traces > e^(b/40000) >
(10⁷e)^(b/10⁷) = e^(1.71·10⁻⁶ b). (For information: δ = 10⁻⁶ would also do; d = b/10⁷ has room.)

**(e) §7 [re-derived]. Sound.** Order of choices: h → Y (one set each, one residue, sets in U) → U → M (first
shattering, |M| ≥ ⌊b/100⌋) → X for that M (opposite residue, same h) → D_* (second shattering, |D_*| ≥ d). No
circularity, and `realize` asks X for EVERY large M, which §6 gives. Separation: D(x) ⊆ Z, E(y) ⊆ U, Z ∩ U = M, so
D ∩ E = (D ∩ M) ∩ (E ∩ M) = (D ∩ M) ∩ C = (D ∩ D_*) ∩ C = A ∩ C because C ⊆ D_*; the window ⊆ I, disjoint from U and
Z. Z_D, Z_S as stated are disjoint and marker-free. Dimension: given d′, p ∈ [(2·10⁷d′)^(1/9), 2·(…)], Q = p⁸ + 8p⁴ + 1:
10 | Q for every odd prime p ≠ 5 (p⁴ ≡ 1 mod 5, Q even), Q ≡ 1 mod p, p⁸ ≤ Q ≤ p⁹ (checked at p = 7, 11, 13, 101,
997); b ≥ p⁹ ≥ 2·10⁷d′, so d ≥ d′, and b ≤ 2⁹·(2·10⁷d′)·(1 + o(1)): linear in d′. §7.1 (multiplicity): the discard
counts (groups ≤ (b − 1)2^b resp. 2^b; at most half the points lost; per-trace bound doubles) re-derived; pools
p^s·e^(−O(b)) and N·e^(−O(b)), both b^(Ω(s)) since p ≈ b^(1/9) and O(b) = O(s). The 2^(−O(b)) per-vector draw rate is
WITH the data (h, U, M, D_*, residues) supplied; the text says so and that it misses 2^(−o(b)). Sound as stated.

**(a) The statement against Proposition E and the pinned join [re-derived].** Clause by clause (Lemma 1.1 of
`W3/C4-PROVE.md`) for all 4^d pairs: (i) n ∈ [n_lo, n_hi): x/B ∈ [1/2, 199/200), y < B (PR 210 `band`); (ii)
x + y ≡ 0 and 0 ∈ R_b for even b (b(b−1)/2 = (b/2)(b−1)); (iii) D nodup (sublist of a clean H), E nodup (L), D ∩ E =
A ∩ C; (iv) the window ⊆ I misses D and E. So A ∩ C = ∅ ⟹ pass; A ∩ C ≠ ∅ ⟹ (iii) fails at a marker of A ∩ C and at
nothing else, (i), (ii), (iv) holding: "fail at a shared marker only" is right. Injectivity: the traces recover A
and C. Validity: x ∈ [b^(s−1), b^s), y < b^s, distinct images. **Against Proposition E**: this supplies the
combinatorial content of (P2), (P3), (S2), (S3), the residue condition and the iff used in step 4 of Theorem I
(directly, without Lemma S/Theorem P), with b = Θ(d) (κ about 10^10). It does NOT supply: (P1)'s Mx | x with the
family conditions (prefixes are a translate, x ≡ p^s h mod p^(2s)); computability of b's data in d^κ (h, U, M, D_* exist
by averaging and pigeonhole only); PRE, SUF of cost d^κ with success 2^(−ε(d)d) (even with the data given, §7.1 gives
2^(−O(b)), and `rejection` shows that label-independent rejection is ≤ 2^(−d) for some label); E_det. Theorem I needs
the encoders (OV is a uniform conjecture; a table of 2^d witnesses is not polynomial advice), so **nothing on hardness
or on conjecture 4 follows**, as the contribution says.

**(f) `Markers.lean` (read in full; Lean not compiled by me).** Scan (rule 5 list): no hit. `extract`: a family F of
subsets of U with more members than U has subsets of size < d shatters some M ⊆ U with |M| ≥ d (Pajor via
Mathlib's `card_le_card_shatterer`). `compatible b s X Y U W M`: U ∩ W = ∅; each x ∈ X: b^(s−1) ≤ x < b^s, D(x) nodup,
set D(x) ∩ W = ∅, set D(x) ∩ U ⊆ M; each y ∈ Y: y < b^s, E(y) nodup, set E(y) ⊆ U; each pair: x·b^s + y ∈ A b and
the window's set ⊆ W. `pair` (rootLen b/2 = s, compatible, c ⊆ D, D ∩ (M ∩ set D(x)) = a, M ∩ set E(y) = c):
JoinPasses b x y ⟺ a ∩ c = ∅. This is (1) for one pair, with the markers D, the traces a, c. `realize` (rootLen b = 2s;
tail sets ⊆ U; #{distinct tail sets} > #{subsets of U of size < k}; for EVERY M ⊆ U with |M| ≥ k some X with
compatible and #{distinct traces M ∩ set D(x)} > #{subsets of M of size < d}) concludes: some D ⊆ U, |D| ≥ d, and f, g
injective on the subsets of D, the images valid `JoinInput` lists, JoinPasses b (f a) (g c) ⟺ a ∩ c = ∅ for all
a, c ⊆ D. Hypothesis by hypothesis: hy = §5, hx = §6, hu = §5's U, `compatible` = §7's bullet list with W = I. The
conclusion is (1) on the whole powerset of D (restriction to d markers is immediate). `choose_labels`: a choice
function with F(f a) = a is injective. `popular`: pruning by group size as §7.1 uses it. `rejection`: for any finite
S and F: S → subsets of D some a ⊆ D has |F⁻¹(a)|·2^|D| ≤ |S| — about one uniform finite source with exact-pattern
acceptance; it says nothing about samplers that use the label. **Lean does not carry**: the window formula (2), every
estimate (4)–(9), the existence of h, U, Y, X with `compatible`, the residues; i.e. every analytic step. It carries the
finite selection and the join iff (given PR 210's `forced_exact`, `band`, `common_left`, compiled for C4.39).

**(h) Cited revisions.** `git diff --quiet 3a8fa19 HEAD -- contrib/lumen/own-window/` and `f8bdd84 … cube-lifts/`
in the working copy (read-only commands): both exit 0, identical to the merged files. PR 214 is used only for the
progression and its §2 window formula (4), which I re-derived and tested above; its Inputs and all-pass result are not
used. PR 206, 208, 210 are cited by relative link (merged texts).

**(i) Kill rules of issue 215** (read with `gh issue view 215`, read only): one shared progression and opposite
residues — met; no short heads or window — met (actual capped D(x), full window; shortening only inside an upper
bound); unwanted intersections outside markers controlled on both sides — met (Z_D, Z_S); all 4^d pairs on actual lists
— met; selection bias after fixing the translate — met ((7) for every h; count of sets); explicit dimension — d =
⌊b/10⁷⌋; no sampler/OV/conjecture-4 claim — met.

## The sentence the record may state

*For every sufficiently large prime p (ineffective), Q with p⁸ ≤ Q ≤ p⁹, p ∤ Q, b = pQ, 10 | b, s = b/10, and d =
⌊b/10⁷⌋, there are one shift h < p^s, opposite residues (sum ≡ 0 mod b − 1), d marker digits and injective maps f, g
from the subsets of [d] into {x = p^s h + p^(2s)t : x/B ∈ [1/2, 199/200)} and {y = Q^s η}, with valid `JoinInput`
images, such that JoinPasses(b, f(A), g(C)) ⟺ A ∩ C = ∅ (failing pairs fail only at a shared marker); each label has
b^(Ω(s)) interchangeable witnesses. Hence for all large d′ such a matrix exists at a base b = Θ(d′).* Level: written,
contributed; read line by line by referee A (this report), every explicit inequality recomputed; the finite selection
and the join iff in Lean (compile pending in the separate report). **Conditional on**: C4.36 (PR 204) as extended to
Q ≤ p⁹ by PR 206 NOTES §2.1 (**checked in outline only**); C4.37 TRANSFER (5) and C4.38 count (1) (PR 208 §2–§3, with
its band and alphabet changes); PR 212 §3, §4 (7)–(8), §5 (argument of (9)) with the changes listed in (b) (under check
today); C4.39 (`band`, `forced_exact`, `common_left`). Not on PR 214's Inputs or all-pass result.
**Must NOT be stated**: Proposition E (no family moduli, no computable data, no encoder, no sampler with 2^(−o(d))
success); any hardness or OV consequence; anything on conjecture 4; V at h = 0 (item 9 unchanged); an effective p₀ or
an explicit base; that the estimates are formalised; "unconditional". Items 1 (b), (Q): this contribution does not
claim them and the record should not derive them from it here. Item 8: unchanged. Route to Proposition E: its
existence (combinatorial) half at linear dimension is now a written conditional result; the constructive half (the
encoders, statement (C) of `W3/C4-QS.md` §3 in this setting) is untouched.

## What I recomputed, what I only read

Recomputed (`A/check_a.py` → `A/check_a.out`): every numerical constant of §3–§7 (table above, 60-digit decimals
and exact binomials); the window identity (2), the bin step of (6), the top-word formula, exhaustively at small
splits (with a negative control). Re-derived by hand: §4 entirely (including R§4 (7)–(8) at the new parameters), §5,
§6 (given (9)), §7, §7.1, Lean `pair`/`realize`/`extract`/`choose_labels`/`popular`/`rejection` against the text.
**Only read, not re-derived**: O§3.2–§3.4 (projection; checked for PR 204) and its extension PR 206 NOTES §2.1
(outline only); R§3's potential, drift and mass argument (PR 212, under check) — I re-derived only the arithmetic
of the changes; the analytic core of (5) (gap 2); TRANSFER and PR 208 §2–§3 (cited from their checks; I verified
that the hypotheses as used match: band, alphabet ≥ 7s, arbitrary ξ, P ≤ b^(1/8−ε), N exponent). Not done: tests at
a small base (referee B's point (g)); the base-20 example not re-run. `check.py`'s fifth-power check is equivalent to
my per-s product with e^1.88 → 6 (2.3125 > 2).

## Rule notes

Three runs of my own script on ivory (each under 20 s, niced, idle I/O, 500 MB cap); one short debugging script
(removed). The first run of the bin-step test included a split with p | Q by my mistake; it is now reported as the
negative control. Nothing on the second machine. `gh issue view 215` and read-only `git diff`/`git log`/`git
cat-file` in the working copy. No process of mine left running on ivory (checked with `ps`). No plan file written.
