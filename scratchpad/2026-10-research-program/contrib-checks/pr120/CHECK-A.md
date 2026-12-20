# PR 120 (`contrib/lumen/explicit-intervals/`), referee A

Working copy at `b87ad27`; 118 read at the cited commit `afa62a3` (same text as the working copy). Files:
`pr120/A/` (FIRST.md, `thr.py` my exact-arithmetic script, `thr.out` its output from eventeo, `lean/` logs).
Finished 2026-12-20 05:25 UTC (read from `date -u` on eventeo).

## Verdict

Every statement of 120 is **PROVED AS STATED, GIVEN** the following inputs from 118 (not vouched for here):

- **[118-§3]** 118 §3 (initial block, lifting step, assembly; with `Lift.lean`) giving (5) there, re-run at
  exponents H = ⌊T^X⌋, R = T^{R0}, X = 4 + c0, R0 = 4 + .975c0, Λ = b³, with 120's own divisor bound
  τ(n) ≤ m^{2^m} n^{1/m};
- **[118-§4]** 118 §4 (the coverage table: (6), the good-shift weight (7), the linear estimate (8), the identity
  4rjc³α₂ = c(2qB) − (ch+2n₁)(2qA), and C10.3 §2 (2) spacing as 118 uses it), re-run with Y0 = 6 + 1.5c0;
- **[118-§5]** 118 §5 (9) (the prefix/suffix count by rational spacing), with 120's own one-digit envelope g(a).

Statement by statement:

1. **Explicit threshold for the joint law (2)**: PROVED AS STATED, GIVEN [118-§3,§4,§5]. Thresholds verified
   exactly (below). The 2^192 row is valid but nearly vacuous ("test size hypotheses", below).
2. **Half-count bound from 2^256** (.79/√b for both rounded half sizes, floor count, any nonempty union of classes,
   ordinary digits, any integer base): PROVED AS STATED, GIVEN the same. The margin is very large (.797 − 10⁻¹⁸).
3. **Any fixed δ < 1/20 eventually**: PROVED AS STATED, GIVEN the same (at general c0 = 9/m, m ≥ 45).
4. **Conditional digit patterns (3)** (relative error after balancing, up to ⌊b^.39⌋ prescribed interior digits):
   PROVED AS STATED, GIVEN (2), i.e. given the same inputs. The rare-event worry does not apply; see §4 below.

No gap found in 120's own steps. Slips are listed below; none changes a statement.

## Recordable statements

Let b ≥ 2 be an integer, B = log₂ b. The root is uniform on any nonempty union of residue classes mod b − 1 in
the length interval (combined length b; ordinary digits, leading digits included). Parameters: A ≥ 1, k ≥ 0,
integer m ≥ 45, c0 = 9/m, κ = 20 + 5c0, 0 < δ < γ < 1/κ, ω = 1 − κγ,
U = ⌈max(2^{m+5}(m/45)², (A+k+6)/ω)⌉, D = ⌈16UB⌉, d = 4D. Edges are the first and last D digits of each word.
Conditional on [118-§3], [118-§4], [118-§5] at the exponents above:

- **(J)** If B ≥ 192, U ≤ b^{2/5}, 2(2+ln b) ≤ b^{γ−δ} and b^{1/5−3δ} ≥ 2²⁰B², then (2) holds. Take interior tests
  of J intervals with Jb/|V| ≤ b^δ, ≤ k arbitrary positions (locations may vary), and edge partitions of ≤ b^δ
  intervals in total. The R_y ≥ 0 are common to all interior specifications, and Σ_y R_y ≤ b^{−A}. With m = 45,
  γ = .047 and A+k+6 ≤ .013·2⁵⁰ (so U = 2⁵⁰), these conditions hold for all real B ≥ 192 when δ = .001, for
  B ≥ 256 when δ = .01, and for B ≥ 2048 when δ = .04. For every fixed δ < 1/20 they hold for all large b.
- **(H)** For every b ≥ 2^256 with a nonempty sieve (or any nonempty union of classes), take each interval of
  ⌊b/2⌋ or ⌈b/2⌉ labels. It occurs exactly ⌊b/2⌋ times with probability ≥ .79/√b. More generally (4) holds
  under (J) for intervals with min(p, 1−p) ≥ 2b^{−δ}.
- **(C)** Under (J), take a partition into parts of J_i intervals with J_i b/m_i ≤ b^δ, let E be the exact
  histogram event, and take j ≤ k prescribed individual interior labels. Then (3) holds with
  ε = η + (1+η)b^{−A}, η = 2(d+k)²/min m_i (ε < 1/50 under the tests). It also holds with k = ⌊b^{.39}⌋ and the
  other parameters fixed, for all large b, with ε → 0.

## What 120 takes from 118, and the mixed-base question (attack point 1)

120 §2 uses 118 §§2–4 only for the two-row coverage table, and 118 §5 (9) for the prefix/suffix mass. It
replaces every base-specific item by its own:

- the length bounds (1) of 118, re-derived for any integer b ≥ 64 (§2, from C10 Lemma 1.2);
- 118's divisor bound (which used log₂ T ≥ 125·2⁵⁰), replaced by τ(n) ≤ m^{2^m} n^{1/m};
- 118's envelope G = 5 + .64 ln b (specific to the half test), replaced by Σ g(a) ≤ 2(2+ln b)b^δ ≤ b^γ.

I read 118 §§1–5 for any use of b = 2^k. Outside the items above there is none: §2 (4), the §3
packing/lifting, the §4 identity (checked by expansion), (8), and the (9) spacing argument are all
factorisation-free. So the mixed-base use is covered, conditionally on those sections being right. In 118 §3
I re-derived the constant 256Λ T^{.19}/R from (4) (it comes out as 16(3+6Λ)+10 ≤ 256Λ).

Citation slip: 120 says "the table and #118 §5 (9) give (5)". Its (5) is the analogue of 118's (10), built from
(9) by the three cases. I re-derived the intercepts: 32²G^{10}; 32G^{5}·G^{4} with w₂ ≤ 3 + 4/B + 2Y0λ; and
G^{7+10/B} with 5Xλ. Each is ≤ 2¹⁰G^{10+κλ}.

## Threshold arithmetic, recomputed exactly (attack point 2; `A/thr.py`, `A/thr.out`)

Fractions and integers throughout. ln 2 is bounded by the atanh series with an explicit tail; π lies in
[3.14159, 3.14160].

- m = 45: c0 = 1/5, κ = 21, ω = 13/1000. For γ = .047 and A+k+6 ≤ .013·2⁵⁰ ≈ 1.46·10¹³, U = 2⁵⁰ exactly.
- **The rows.** All four tests and the two derivative conditions ((γ−δ)B₀ ≥ 2, (1/5−3δ)B₀ ≥ 4) hold at
  B₀ = 192, 256, 2048. The derivative conditions are sufficient for monotonicity in real B, since 1/ln 2 < 2 and
  2/ln 2 < 4. ln b is replaced by .694B, and ln 2 < .694 is rigorous.
- **The first integers B** at which the tests (other than B ≥ 192) hold are 178, 225 and 1587. So the .01 and .04
  rows are valid but not minimal. The text's "take the first integer B₀ ≥ 192" describes the δ = .001 row only.
  This is a wording slip, harmless.
- **Where 2^192 comes from.** It is a chosen floor, not a binding test. It is used in "69UB ≤ b/100", in the
  unchanged intercepts (10/B ≤ 10/192), and in the divisor cost 45²/(5·32·192·m). The tests (1) alone hold from
  B = 178 at δ = .001.
- **Where 2^256 comes from.** It is the δ = .01 row: B₀ = 256 for (1), plus 2b^{−.01} ≤ (b−1)/(2b), which needs
  .01B ≥ 2 + o(1). The same argument with δ chosen per B (grid 10⁻³) works from B = 223 (δ = .009). So 256 is
  safe, not sharp.
- **"Test size hypotheses".** These are the conditions Jb/|V| ≤ b^δ (interior), ≤ b^δ edge intervals in total, and
  min(p, 1−p) ≥ 2b^{−δ} (local law). At δ = .001, b = 2^192 we have b^δ = 2^{.192} ≈ 1.14. So every ordinary
  interior test there is ONE interval of at least 87.5 % of the labels, and the edge record is trivial. Only the
  k arbitrary positions carry real content. With δ = .001 the first nontrivial corollaries need B ≥ 1000 (a
  two-part balanced partition, b^δ ≥ 2) and B ≥ 2000 (the local law at p = 1/2, b^δ ≥ 4). 120 says this ("some
  corollaries … have no eligible tests"). The record should say the 2^192 row is the joint law with these size
  conditions, not C10.2's corollaries from 2^192.
- **§2 divisor exponents, all m ≥ 45** (worst case m = 45): m × exponent is 8.4759 ≤ 8.55 (seed) and
  4.2609 ≤ 4.275 (lift). The m-dependent terms 18.45/m and 8.775/m decrease. log₂ m ≤ m/5 for m ≥ 45. The
  absorption .005c0U = 2^{m+5}m/45000 ≥ .001·2⁵⁰ is increasing in m.
- **The 11 affine exponent inequalities** were checked at c0 → 0⁺ and c0 = 1/5 (affine in c0; strict where needed):
  L² ≤ T^{8+2.05c0}; seed contradiction (.95c0 − R0 + .005c0 < −4); lift; cube W; the two square terms
  (6 + .9625c0 and 6 + 1.45c0, + .005c0 ≤ Y0); the square denominator 4 + .9625c0 < X − .005c0; 100Λ/H; and the
  three slopes 3X+Y0 = 18 + 4.5c0, 2X+2Y0 = 5X = 20 + 5c0 = κ. Two of the three slopes are equal to κ, so κ is
  forced by this method.
- **§3 consequences.** I checked each of the following:
  - d + k ≤ 64UB + 4 + U ≤ 69UB, and 69²/2²⁰ = .00454 < 1/200.
  - The block count ⌊b/(3(5U+1))⌋ − k ≥ b/(40U): it reduces to b ≥ 25U(U+1), true since b/U² ≥ 2^{38}.
  - The per-position contraction 1/288 ≥ 2⁻¹². The ordered-pair count for gaps in [N/4, N/2] is ≥ N²/8,
    checked exactly for 16 ≤ N ≤ 20000; it is ~5N²/16 beyond that.
  - exp(−b^{1−3δ}/(40·2¹²U)) ≤ b^{−4U}, which needs b^{1/5−3δ} ≥ 655360 ln b; this follows from 2²⁰B².
  - Both tails < b^{−A}/2, using Uω ≥ A+k+6, 1/ω ≤ U ≤ b^{2/5}, and 1 − 2^{−ω} ≥ ω/2.
  - The rational case 4πb^{1+7U−D} ≤ b^{−3U} (D ≥ 16UB ≥ 10U+2).
- **§5.** I re-derived the inequalities and the constants:
  - Taylor: v|t|/8 ≤ 5/6.
  - Moduli: 1/2 ≥ 2/π².
  - π³/2 + 1/π² < 15.61 < 17.
  - Location and scale derivatives ≤ 1/r²; s² ≥ σ²/2; (34 + 4d)/σ² ≤ (40 + 4d)/σ².
  - At the floor count |t − bp| ≤ 1 for both sizes (not 1/2: the ceil-size mean is ⌈b/2⌉ = t + 1).
  - Scaled error ≤ (280 + 1280UB)/√b + b^{−5/2} ≤ 1.1·10⁻¹⁸ at B = 256, decreasing.
  - 2/√(2π) ≥ .797, since 2/π > .797².
  - The lower bound is .797(1 − 5/(2b)) − 10⁻¹⁸ > .79.
- **Previous figure.** C10.2 as written needed ln b ≈ 1.1·10⁵ (G ≤ b^{1/900}, because its Fourier-mass slope was
  2·388 = 776, from C10 Prop. 4.5 with Q ~ T⁷⁸, V ~ T²³²). Here the slope is κ = 21 (118's Q, W ~ T^{4.2},
  T^{6.3}), so G ≤ b^γ with γ ≈ 1/21 suffices. That brings ln b down to ≈ 125–135 (B ≈ 178–192 at δ = .001). The
  whole gain is the 118 coverage table. 1/20 is the limit 1/(5·4) of the "no coordinate covered" slope 5X as
  c0 → 0, where X → 4 is the T⁴ loss of the double van der Corput step (4) of 118.

## §3, the common error bound (attack point 3)

I checked it step by step:

- The exact DFT factorisation over digits (the factor at position j is the transform at b^jα_i).
- Normalised interior means have modulus ≤ 1. Exceptions are bounded by b·g(a) because g ≥ b^{δ−1}.
- Σ_y L_y ≤ the product of the edge envelopes (y is a product over positions).
- The "independent summation" replacing 2G^ℓ by G^ℓ: g depends on one digit of h per position.
- At T = b^U only the "both covered" case occurs (M ≥ b^{Y0U}). Prefix and suffix lengths are ≤ 8.4U + 3 and
  ≤ 6.3U + 2, both < D, and the middle digits are fixed by the centre. So the edge-only sum is legitimate.
- "All primes of u divide b ⇒ u | b^{⌈5UB⌉}" (valuations ≤ log₂ u ≤ 5UB).
- The 5U+1 block argument, and the 1/(3b) margin from b^{7U−D−1}.
- The contraction lemma.
- Averaging over classes keeps a common R_y (take the weighted average of the class vectors).

No gap.

## §4, conditioning on balanced counts (attack point 4)

The worry was that E is rare, so dividing an absolute error by Pr(E) would fail. The proof never does that.
(2) is **relative to p_x with R_y common to all x** (exceptions included, at most b^k extra, paid by Uω ≥ A+k+6).
Here is the argument as I checked it:

- E∩F∩{Y=y} is the disjoint union, over the completions x ∈ J(y), of F_x ∩ {Y=y}.
- Summing (2) over them gives error ≤ (Σ_{J(y)} p_x)·R_y.
- The multinomial identity Σ_{J(y)} p_x = b^{−j}P_*·b^v/(b)_v·∏(m_i)_{r_i}/m_i^{r_i}: I re-derived it by hand.
  The ratio is within 2x ≤ η of 1 (x = v²/(2 min m_i) ≤ 1/400), uniformly in y.
- So the relative error is η + (1+η)Σ_y R_y. The division in the second bound uses the j = 0 case with the same
  ε, and 2ε/(1−ε) is right.

Uniformity in ⌊b^.39⌋ prescribed digits:

- U ~ b^{.39}/ω ≤ b^{2/5} for large b, and every other test in (1) is free of k.
- k ≤ U.
- The blocks avoid exceptions.
- η ≲ 2·69²U²B²/b^{1−δ} = O(B²b^{−.22+δ}) → 0.
- The prescribed digits are singletons, so they must be among the k exceptions (Jb/|V| = b > b^δ). That is why
  k must grow with j.
- The edges then grow to D ~ 16b^{.39}B/ω (NOTES says so).

No gap. (Note: the identity was checked by hand; I did not re-run the 168 small completion controls.)

## §5, the local law (attack point 5)

(4) follows from (2) (two-piece tests qualify: J b/|V| ≤ 2/(1−p) ≤ b^δ; edge partition of ≤ 3 intervals ≤ b^δ
since b^δ ≥ 4) and the binomial local CLT as written. Constants recomputed above. No gap.

## Slips (none affects a statement)

1. §1 "take the first integer B₀ ≥ 192 satisfying (1)": the table's 256 and 2048 are valid but not the first
   integers (225 and 1587).
2. §3 "#118 §5 (9) give (5)": the derivation is the analogue of 118's (10), built from (9).
3. §5 "(200 + 1360·2⁵⁰B)": the derived bound is 280 + 1280UB, which this majorises. Correct as an upper bound.

## Lean (`Relative.lean`)

**Scan.** I searched for every token in the brief's list. The only hit is the two `#print axioms` lines, which
are harmless: no sorry, axiom, native_decide, IO or elab.

**Compile.** On eventeo, in `~/research/contrib-check-pr120-a/lean/` (made like `contrib-check-pr46-a/lean/`;
Lean v4.36.0, Mathlib `fc4f59e`, the same commit the contributor names). I used flock on `pr-lean.lock`, a
systemd scope with MemoryMax=7500M and MemorySwapMax=0, 14 GB available.

- `lake env lean -DwarningAsError=true -o build/Relative.olean src/Relative.lean`: exit 0.
- My `AxiomsA.lean`: exit 0. Both `aggregate` and `condition` depend on [propext, Classical.choice, Quot.sound].

**What the theorems state:**

- `aggregate`: given finitely many edge records y with weights μ ≥ 0 summing to 1, and R ≥ 0 with ΣR ≤ ρ; given
  |P x y − p x μ y| ≤ p x R y for all x, y; and given |Σ_{J y} p − C| ≤ ηC for every y, then
  |Σ_y Σ_{J y} P − C| ≤ (η + (1+η)ρ)C.
- `condition`: |P − uS| ≤ εuS, |Q − S| ≤ εS, 0 < S, 0 < u, 0 ≤ ε < 1 ⇒ Q > 0 and |P/Q/u − 1| ≤ 2ε/(1−ε).

These are exactly the two bookkeeping steps of §4 (with P = Pr(F_x, Y=y), C = b^{−j}P_*; then P = Pr(E∩F),
Q = Pr(E), S = P_*, u = b^{−j}). The Lean does NOT prove:

- the disjoint decomposition of E∩F∩{Y=y};
- the multinomial formula and its η bound;
- (2) itself;
- anything Fourier-analytic or from 118.

## Not checked

- 118's §§3–5 as proofs. I used them only as cited, and checked only that their parameter substitution and
  base-independence are as 120 says.
- C10.3 §2 (2) as used inside 118 §4.
- C10 Lemma 1.2 and the C10.2 §3 expansion (recorded earlier). I spot-checked the length-interval and
  empty-sieve claims of 120 §2 by hand.
- The 168 completion controls (check.py was read, not run). No numerics at small bases (that is B's part).

## Rule breaches

None that I know of. Two edits of my own script text were made on ivory with a one-second `python3` string
replacement (no computation). All computation and the compile ran on eventeo. Nothing was written under /tmp.
No contributed program was run or copied (only `Relative.lean` was copied, to compile it, as the brief requires).
No process of mine is left on ivory or eventeo (checked with `ps`); `keep-up.*` was not touched.
