# PR 122 (`contrib/lumen/balanced-clt/`), referee A

Read in the working copy `~/projects/niceness-conjectures` (read-only). Working files are in `pr122/A/`:
- `FIRST.md`;
- `rate.py` and `rate.out`: my exponent bookkeeping and optimisation, sizes from #120's formulas, and the model
  occupancy checks;
- `AxiomsA.lean` and `lean/*.log`.

All computation and compiling ran on eventeo in `~/research/contrib-check-pr122-a/`, one niced process at a time.
`check.py` and `reproduce.sh` were read, not run. Finished 2026-12-20 14:30 UTC (`date -u` on eventeo).

## Verdict

**PROVED AS STATED, GIVEN** the inputs named below. I found no gap. There are three slips; none changes the
statement.

The inputs are the same ones C10.6 is recorded as conditional on: [118-§3], [118-§4] and [118-§5], re-run at #120's
exponents (as `pr120/CHECK-A.md` defines them).

The PR also uses C10.6 §§2–3 (the joint estimate (2) and its proof). The pr120 reports cover that proof only under
#120's test (1), and (1) includes U ≤ b^(2/5). This PR runs the proof at U ≍ b^(1/2−δ)/√(t·l), which is outside that
test. So that part is **not covered by the earlier reports**. I re-checked every place where #120 §3 uses (1); the
list is under (1) below. Each use is correctly replaced by §1 here, eventually in b.

## Recordable statement

Let t = ln b and l = ln t. Hypotheses:
- b ≢ 1 (mod 5);
- K ≥ 1 and 0 ≤ δ < 1/20 are fixed, and the fixed m ≥ 45, γ of #120 satisfy δ < γ < 1/(20 + 45/m);
- the root is uniform on any nonempty union of residue classes mod b − 1 of the length interval (the nonempty sieve
  included), and the digits are the ordinary digits, leading digits included;
- the alphabet is partitioned into parts i of m_i labels, each a union of J_i intervals, with J_i·b/m_i ≤ K·b^δ;
  the partition may vary with b arbitrarily, subject to this;
- E is the event "exactly m_i digits of the two words lie in part i, for every i", and D is the number of distinct
  labels.

Conditional on [118-§3], [118-§4] and [118-§5] at #120's exponents, there are b₀ and C, depending only on K, δ, m
and γ, such that for every b ≥ b₀:
- Pr(E) > 0;
- sup_z |Pr(D ≤ (1−e⁻¹)b + z·√((e⁻¹−2e⁻²)b) | E) − Φ(z)| ≤ C·b^(−1/4+δ/2)·t^(3/4)·l^(−1/4);
- the bound holds uniformly over the class union and the partition.

Remarks on the statement:
- It is asymptotic and not effective: b₀ is not computed. With the PR's constant in p_H, the interior-product step
  alone needs ln ln b ≳ 10¹⁰ (see slip 3).
- With one part, K = 1 and δ = 0, E is the sure event, and this is CLT.2's statement at the rate
  t^(3/4)·b^(−1/4)·l^(−1/4), on every class.

## The attack points

### (1) What is taken from C10.5/C10.6, and whether the reports cover it

§1 uses #120 §§1–3 (and, through it, #118 §§3–5) at two scales with A = 16p and k = ⌈64pt/l⌉:
- p_L = 2⌈t⌉;
- p_H = the largest even integer ≤ b^(1/2−δ)·√l·t^(−3/2).

Then U ≍ k ≍ pt/l, since k dominates A by t/l. At the H scale, U ≍ b^(1/2−δ)/√(tl), far above b^(2/5) and above
C10.6's "⌊b^.39⌋ prescribed digits" range. The conditional statement (3)/(C) of C10.6 is therefore **not** used at
all. §2 redoes the conditioning in a different way (see (2)).

Every use of the tests (1) in #120 §3, and its replacement:

| use in #120 §3 | here |
|---|---|
| 69UB ≤ b/100; d + k ≤ min m_i/2 | d ≍ Ut = o(b^(1−δ)), so d < m_*/2 eventually ✓ |
| w_i − 2D > b/3; prefixes and suffixes fit in the edges (Q ≤ b^(5U), W ≤ b^(7U), D ≥ 16U); M ≥ b^(Y0·U) | Ut = o(b) and M ≥ b^((b−11)/5)/4 ✓ |
| small sums: (2^13/ω)·b^(k+1−Uω) < b^(−A)/2 | needs only Uω ≥ A+k+6, by the definition of U; 1/ω is fixed ✓ |
| block count ⌊b/(3(5U+1))⌋ − k ≥ b/(40U) | k ≤ U holds by the definition of U, and U² = o(b) ✓ |
| contraction 1 − 2^(−12)·b^(−3δ) from the longest interval, and U² ≤ b^(4/5) | replaced; see the next two items |
| G = Σg ≤ b^γ | the envelope now has K·b^δ; G = O(K·b^δ·t) ≤ b^γ eventually, since γ > δ ✓ |
| large sums 2^11·b^(−3U+γ(10+κU)) < b^(−A)/2 | κ = 20 + 45/m, and U(3 − κγ) ≥ 2U ≥ A + O(1) ✓ |

The contraction. In a part, the intervals shorter than m_i/(2J_i) hold fewer than m_i/2 labels. So at least half
the labels lie in intervals of length N ≥ m_i/(2J_i) ≥ b^(1−δ)/(2K). By #120's pair-gap lemma (N‖t‖ < 1 gives a loss
of N²‖t‖²/16 in the squared modulus, and N‖t‖ ≥ 1 gives modulus ≤ 1/2), each such interval mean has modulus at most
1 − b^(−2δ)/(1152K²) at ‖t‖ ≥ 1/(3b). The part mean is a convex combination, so it has modulus at most
1 − c_K·b^(−2δ), with c_K = 1/(2304K²). The full alphabet qualifies too. ✓

The interior product is then at most exp(−c_K·b^(1−2δ)/(40U)), and this is ≤ b^(−4U) iff 160·U²·t ≤ c_K·b^(1−2δ).
At the PR's p_H:
- U²t ≈ 4096·b^(1−2δ)/(l·ω²) (`rate.out`, `U^2 t / b^(1−2δ) = l^(−1)`);
- so the condition holds once l ≥ 6.6·10⁵/(ω²·c_K), i.e. ln ln b ≳ 6·10⁹ (K = 1, ω = 1/2) to 10¹⁴.

This is "eventually", as the PR says. The rational-denominator case (vanishing past ⌈5UB⌉ positions,
4π·b^(1+7U−D) ≤ b^(−3U)) is unchanged, and the k exceptions are excluded from the blocks.

The edge record is the partition itself. There are at most Σ J_i ≤ K·b^δ intervals at an edge position. ✓

Class uniformity is unchanged: the R_y are per class, and the averaged R_y serve for unions.

Conclusion: (3) of §1 holds for b ≥ b₀(K, δ, m, γ), conditional on the same 118-inputs as C10.6.

### (2) §2, the comparison law after balancing (the rare event)

The proof never divides an absolute error by Pr(E). It keeps the exact mixture weights Pr(Y=y)·B_y.

- **The completion masses (4).** B_y/P_* = b^d/(b)_d · ∏(m_i)_{e_i}/m_i^{e_i}: re-derived by cancelling multinomials.
  |log| ≤ d²/b + Σ e_i²/m_i ≤ 2d²/m_*. At p_H this is ≍ K·b^(−δ)·t/l: o(t), and also at δ = 0. Hence
  max_y B_y/Z ≤ e^(o(t)) = b^(o(1)). (Even b^(O(1)) would do.)
- **Summing (3).** For each y, the events F_x over the interior part strings x with the totals n_i = m_i − e_i are
  disjoint, and their union is E∩H∩{Y=y}. The exceptional tests (part ∩ prescribed set) are nonempty or give empty
  events. Σ_x p_x = B_y(H) ≤ B_y. So |Pr(H∩E) − Z·Pr_*(H)| ≤ Σ_y R_y·B_y(H) ≤ b^(−16p)·max B_y.
- **Dividing.** This uses Pr(E) ≥ Z(1 − b^(−16p+o(1))): |Pr_E(H) − Pr_*(H)| ≤ 2b^(−16p)·max B_y/Pr(E) ≤ b^(−15p). ✓
- **The model.** Given y, the part strings are uniform among those with the right totals, and the labels are i.i.d.
  uniform within each part. Each string has probability ∏(m_i/b)^(n_i). ✓

### (3) §§3–4: mixed avoidance, moments, the conditional mean and variance, the high order step

**Mixed avoidance.**
- (5): Σ_w q_w ≤ Σ_i n_i·|S∩part i|/m_i ≤ |S| ≤ p, using n_i ≤ m_i.
- The j-th elementary symmetric sum is ≤ (Σq)^j/j!.
- The decisive point is that the comparison error for every hit event H_I is Σ_y R_y·B_y(H_I), with the same R_y.
  Summing over |I| = j first gives Σ_I B_y(H_I) ≤ B_y·p^j/j!, so the total over j ≤ k is ≤ b^(−16p)·e^p·max B_y.
  This avoids the binomial-coefficient blow-up the PR warns about.
- The model truncation error is ≤ p^k/k! ≤ (ep/k)^k. Then k·log(k/(ep)) ≥ 32pt iff log(64t/(e·l)) ≥ l/2, which
  holds for all t ≥ 5 (`rate.out`).
- Bracketing the true numerator by consecutive Bonferroni sums and dividing gives b^(−14p). ✓

**(6).**
- (D(C) − z)^j with D(C) = b − Σ_a 1{a missing on C}: absolute coefficients ≤ (|b−z| + b)^j ≤ (4b)^j.
- For X = D(W) − D(C) = Σ_a (1{miss C} − 1{miss W}): ≤ (|z| + 2b)^j.
- Each product is an avoidance event with S_w ⊆ S and |S| ≤ j ≤ p. The total error is ≤ 5^p·b^(−13p) ≤ b^(−12p). ✓

**The conditional mean and variance, the without-replacement question.**

Conditioning on part totals makes the draws i.i.d. uniform *within* each part, with load n_i/m_i = 1 − e_i/m_i ≈ 1.
So each part is an (m_i, m_i − e_i) occupancy, and:
- the mean is a·m_i − e_i/e + O(1 + e_i²/m_i). I re-derived the expansion; numerically the sup of
  |error|/(1 + h²/m) is 0.219 over m ≤ 10⁶, h ≤ m/2.
- the variance is f(m_i − e_i) = v·m_i + θ(0.7 + 4.03e_i), by CLT Lemma 3(b,c) (m_i ≥ 1000; numerically the ratio
  is ≤ 0.027).

Summing gives (7): μ_* = ab − d/e + O(r + d²/m_*) and s_*² = vb + O(r + d). So a and v are unchanged at this order.
The only effect of balancing is O(1) per part. Exactly, at b = 10⁶ split into r equal parts, Σ Var(part) − vb is
0.019·r, against 0.019 unconditionally (`rate.out`). Relative to vb this is O(K·b^(δ−1)). ✓

**The high order step (§4).**
- α = E_E Z₀ = O(β) by (6) at j = 1.
- The model p-th moment: McDiarmid/Hoeffding per component gives a tail of 2exp(−2v·x²) with ≤ b variables of
  range 1, plus a shift o(1). Then transfer by (6), with p even.
- The characteristic-function difference: the Taylor expansion through order p−1 and p! ≥ (p/e)^p are as written.
  The integral of |ψ_E − ψ_*|/|u| over |u| ≤ Ω = √p/(2C₂) is O(2^(−p)).
- CLT Lemma 5's proof uses only "independent centred Bernoulli sum with variance σ²", so it applies to each
  component (Lemma 2 per part, independent across parts) at argument u·s_*/s with |u| ≤ s/2. Ω ≤ s/2 holds since
  p = o(b).
- The Gaussian mismatch (β|u| + ζu²)·e^(−u²/4) integrates to O(β + ζ).
- Esseen [E] is applied to Z₁, which has mean 0 under the true law. Then translate back by α.
- (8): the error is O(p^(−1/2) + 2^(−p) + b^(−1/2) + β + ζ). I checked β√p and ζ√p → 0 exponent by exponent
  (`rate.out`). ✓

### The rate, re-derived (`rate.py`, exact exponents of b, t, l)

Use U ~ pt/l and d ~ Ut. The binding terms are:
- the smoothing term p^(−1/2);
- the increment term √(t·d_H)/√b = p^(1/2)·t^(3/2)·l^(−1/2)·b^(−1/2);
- the cap U²t ≲ b^(1−2δ), i.e. p ≲ b^(1/2−δ)·l·t^(−3/2).

The other terms (r/√b, d²/(m_*√b), d/b, d_L/√b) are of lower order for every δ < 1/20.

- **δ = 0:** balancing the first two gives p = b^(1/2)·l^(1/2)·t^(−3/2). This is the PR's p_H, and the rate is
  b^(−1/4)·t^(3/4)·l^(−1/4): exactly the claim, and the optimum of this method. This is where the claimed rate
  comes from.
- **δ > 0:** at the PR's p_H the smoothing term is b^(−1/4+δ/2)·t^(3/4)·l^(−1/4) and the increment term is
  b^(−1/4−δ/2)·t^(3/4)·l^(−1/4). So the claim holds. The method's optimum is at the cap, p ≍ b^(1/2−δ)·l·t^(−3/2)
  with a small enough constant, giving b^(−1/4+δ/2)·t^(3/4)·l^(−1/2). That is better by l^(1/4) than claimed, so the
  claim is not sharp for δ > 0. This is not an error.

### (4) §5, the omitted digits

- The component means of X = D(W) − D(C) differ from h/e by O(r + d_H²/m_*). Subtracting the two expansions is
  correct, since the part counts on W\C are fixed in a component.
- The Doob ranges: one central draw changes the conditional expectation by at most 1 − (1−1/m_i)^(h_i) ≤ h_i/m_i,
  and an extra draw by at most 1. The sum of squared ranges is ≤ Σ h_i²/m_i + h ≤ 2h. This gives a tail of
  2e^(−y²/h) (the CLT.2 §3 sub-Gaussian iteration) and a moment of 2j!h^j.
- r + d_H²/m_* = o(√h) needs δ < 1/6 for the r = O(K·b^δ) term, which holds.
- Transfer at the L scale by (6), with moment order 2j = p_L ≤ p_L and the deterministic C ⊆ W_(p_L).
- Markov gives 4^(−⌈t⌉) ≤ b^(−1.38).
- 0 ≤ D − D(W) ≤ d_L deterministically, and |D − D(W) − d_L/e| ≤ d_L.
- Combining the two scales needs no coupling: both statements are about the same true conditional law. ✓

### (5) Comparison with CLT.2

CLT.2 (recorded) gives 100·t^(3/4)·b^(−1/4), explicitly, for all b ≥ 2^100, on I_b. This PR gives
C·t^(3/4)·b^(−1/4)·l^(−1/4) with C and b₀ not computed.

So "improves" means only in order of growth: the ratio of the two rates is l^(1/4)/C. No crossover base is claimed,
and none can be read off. l^(1/4) ≥ 2 already needs b ≥ e^(e^16). In practice, CLT.2 stays the explicit statement.

What is genuinely new is the extension to single residue classes, unions and the nonempty sieve, and to balanced
partitions. The PR's own wording ("asymptotically", "no explicit effective crossover") is accurate.

Changing the centring and scale to ab and √(vb) costs O(b^(−1/2)).

## Slips (none changes the statement)

1. **(2) and §5: d_L = O(t²/l) is wrong.** U_L ≈ (16p_L + 64p_L·t/l)/ω ≈ 128t²/(lω), so
   d_L ≈ (64/ln 2)·U_L·t ≍ t³/l. `rate.out` gives d·l/t³ → 9.1·10⁵ (m = 45, γ = .047). The §5 term b^(−1/2)·t²/l
   becomes b^(−1/2)·t³/l, which is still o(p_H^(−1/2)).
2. **The rate for δ > 0 is not the method's best.** It can be improved by l^(1/4); see the rate section.
3. **b₀ is enormous with the PR's constant 1 in p_H.** The interior-product condition 160·U²·t ≤ c_K·b^(1−2δ) needs
   l ≳ 6·10⁵·2304K²/ω². A small constant in p_H removes this, at the cost of the implied constant only. The
   statement is asymptotic anyway.

Not a slip: (4)'s claim o(t) is right, but at δ = 0 it is only t/l, as the PR says.

## Lean (`Shared.lean`, with `../clt-rate/Transfer.lean`)

**Scan.** I searched both files for every token in the brief's list. The only hits are the four `#print axioms`
lines. Transfer.lean has sha256 2e564a89…59c5, the file compiled under PR 26.

**Compile.** On eventeo, in `~/research/contrib-check-pr122-a/lean/`, set up like `pr9-11-review` (Lean v4.36.0,
same package links). It ran under `flock ~/research/pr-lean.lock`, with `nice -n 15` and `-DwarningAsError=true`.

| file | exit code |
|---|---|
| `Transfer.lean` | 0 |
| `Shared.lean` (build/ on LEAN_PATH) | 0 |
| my `AxiomsA.lean` | 0 |

`total_hits`, `shared` and `moment` all depend on [propext, Classical.choice, Quot.sound].

**What it proves:**
- `total_hits`: for reals with m_i > 0, n_i ≤ m_i, a_i ≥ 0 and Σa_i ≤ p, we have Σ n_i·a_i/m_i ≤ p. This is the
  arithmetic of (5).
- `shared`: let Δ be any linear functional on functions of the word, and let each term i forbid at every position a
  subset of a single label (or nothing). If every avoidance event whose forbidden sets lie in one common set S with
  |S| ≤ p has |Δ| ≤ ε, then |Δ((Σ c_i·avoid_i)^p)| ≤ (Σ|c_i|)^p·ε. This is the algebraic step (5)+(3) ⇒ (6), with
  Δ = E_E − E_*.

**What it does not prove:** (3), (4), the Bonferroni argument, any probabilistic or Fourier estimate, the
smoothing, or the CLT itself. It is two auxiliary lemmas, as the PR says.

## Not checked

- #118 §§3–5 and the C10.6 parameter table as proofs. I took them as cited inputs, as the pr118/pr120 referees
  framed them.
- CLT Lemmas 2, 3, 5, [E] and CLT.2 §3: I used the recorded, checked versions. I checked only that each is used with
  its hypotheses.
- No small-base numerics on real digits (B's part), and check.py was not run.

## Rule breaches

None that I know of. One textual edit of my own script `rate.py` was made on ivory with a one-second python3 string
replacement (no computation). Nothing was written under /tmp. No contributed program was run or copied, except
`Shared.lean` and `Transfer.lean`, which were copied for the compile the brief requires.

Nothing of mine is left running on ivory or eventeo (checked with `ps`), and `keep-up.*` was not touched. I did not
read `pr122/B/` or `CHECK-B.md`, or any file of pull requests 124–130, and I did not write into the plan file.
