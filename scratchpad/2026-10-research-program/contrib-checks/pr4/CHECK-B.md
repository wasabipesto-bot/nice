# PR 4 (Lumen, `c12-effective`): referee B, the assembly of the argument

Written 2026-12-14, 19:01–19:30 UTC. Referee B reads how the argument fits together. Referee A's report was not read.
None of the contribution's code was run. My own scripts are in `B/` (`slow.py`, `decay.py`). They ran on eventeo
under `~/research/pr4-refB/`, one process at a time under `nice -n 10`, using about 40 s of CPU. Their outputs
are `B/slow.out` and `B/decay.out`.

## Verdict

**I found no ERROR in the assembly.** I re-derived every step of §§2–5 that joins one estimate to the next, and
each holds as stated, up to the slips and gaps listed below. None of these changes the theorem or a constant by
more than the text's slack. I tested the mechanism on real slow-class words (G = 3, x³ ≡ ±9 mod 3m) at b ≈ 10⁴
and b ≈ 10⁶. Every niceness-free step behaves as the proof says. The test also shows the dichotomy the proof rests
on: a cube block's significant modes decay like 1/δ² along their lift (the claimed (3)), and the anchor's modes
decay like 1/δ.

I would therefore sign the theorem as stated, **conditional on referee A's constants, the Lean files, and the one
re-proved citation (the shift bound, which I re-derived myself, §3.1 below)**:

> There is no nice two-run word n = [a]^u[c]^v (1 ≤ a ≤ m, 0 ≤ c ≤ m, u, v ≥ 1) in a base b with m = b − 1 ≥ 10^(10⁹).

The strongest statement I sign independently of A covers the logic only. Suppose the numerical inequalities of
§§1, 3, 4, 5 hold as written (in particular 20L₀(A^{−3/2} + 2A³/m) < 1/(4A), the class-tail bound, and the
exponent ledger of §5.2). Then the theorem follows. I checked the exponents of §4 and §5 by hand, but I did not
audit them line by line.

## The skeleton (my words)

**What niceness gives.** The digits of n² and n³ together are a permutation of {0, …, m}. Hence there are b digits
in total, so L = u + v = ⌈b/5⌉. Every label occurs exactly once. At most two positions have zero phase (label 0
or m).

**Digit formulas (§2).** Expand m^p n^p = Σ Z_e b^e. Take a position k at least p + 1 above the last exponent
e* ≤ k. Its label is ⌊b·{F_p(k)/m}⌋, with F₂ = X/m + U − (k+1)X and F₃ = P(k) + (U − (k+1)X)/m + X/m². This is
XII8 Lemma 1, rewritten; I checked it against big-integer digits, 0 mismatches. Here X = Σ_{e>k} Z_e, and P is an
integer quadratic in k whose second difference is X.

- **Linear blocks.** A square interval is a progression N_i = B + s·i (mod m) with s ≡ −X. Its label is
  N_i + λ(N_i), where λ ∈ {0, 1} is monotone in N_i, so there is one cut. A cube interval with m | qX splits into q
  such progressions.
- **Linear estimate.** If all labels are distinct, then N ≤ m/gcd(s, m). Then W(A) = Σ_h |Â(h)| ≤ 100L₀². Write
  e(hd/b) = e(hN/m)·w_h(N); w_h has bounded variation, so |ŵ_h(j)| ≤ 6/(1+|j|). Sum the geometric sums over h,
  then over j. I re-derived this and get about 24L₀².

**Frequency lemma (§3).** Let C be a cube block with gcd(X, m) ≤ G and |Ĉ(h)| ≥ 1/A.

- **Binning.** The expansion e(hd/b) = Σ_j c_j e((h+jb)φ) is exact, with φ = F₃/m, m³φ ∈ ℤ and
  |c_j| ≤ 1/(2|j + h/b|).
- **Weyl.** Every bin whose second difference νX/m has order ≥ A³ is small, by the shift bound.
- **Isolation.** Bins of small order and |j| > A⁸ lie in ≤ A⁶ residue classes mod m/g, and their total is small.
  At most one bin of small order has |j| ≤ A⁸: two such bins would give two fractions of height ≤ GA³ that differ
  by (j − j')/m.
- So the one surviving bin ν carries half of Ĉ(h). Put z = ν/m = p/r. Then (p/r)P(k) is constant on classes
  mod 2r, so on each class the phase is exactly geometric with step −2pX/m. This gives
  |Ĉ(h)| ≤ 2|c_j|·r/|e₀|, where e₀ ≡ 2pX (mod m), which is (2).
- **(3).** If moreover qX ≡ τ with q, |τ| ≤ K, the congruence qe₀ ≡ 2pτ is an equality of integers. So
  |e₀| ≥ 2|p|/K. Since |z|·|c_j| ≤ ½·b/m, this gives |z|²|Ĉ(h)| ≤ 4K.
- **Forcing.** Let B be linear, C quadratic, and B ∩ C = ∅. Then Σ_{h≠0} B̂(h)·conj(Ĉ(h)) = −βγ, so
  max_{h≠0} |Ĉ(h)| ≥ βγ/W(B). By (2), C then has a relation qX ≡ τ with q ≤ GA¹² and 0 < |τ| ≤ GA⁵.

**Binary obstruction (§4).** This is an abstract lemma. Take f binary with mean in [1/20, 19/20] and W(f) ≤ H.
Suppose f = Σ (≤ 16 quadratic blocks) + error, where the error has ℓ¹ ≤ H^{−42} and each block has gcd ≤ H and a
relation with K = H¹³. Then:

- **Lifts.** Let S = {|f̂| ≥ H^{−40}}. Every h ∈ S has a block carrying at least |f̂(h)|/20. By (2) and (3), h has
  a lift z_h of bounded height with r_h·h ≡ −p_h (mod b) and |z_h|²|f̂(h)| ≤ 80H¹³. The lift is unique: two lifts
  of the same h differ by a rational whose numerator, once denominators are cleared, is < b and divisible by b.
- **Additivity.** By the same clearing, z is exactly additive on every relation i + j (+ k) ≡ h₀ inside S ∪ {0}.
  This holds pair by pair; no closure of S is needed, because P only contains modes in S.
- **A large mode with a small denominator.** Parseval gives h₀ with |f̂(h₀)| ≥ 1/(100H). Running §3 again at the
  coarse cutoff A = H² gives a lift of denominator ≤ H⁷. By uniqueness it is the same z_{h₀}, so
  |z_{h₀}| ≥ H^{−7}.
- **Contradiction.**
  - Let P be the part of f on S and D = Σ z_h f̂(h)e_h. Then ‖P − f‖₂² ≤ H^{−40}W, ‖P‖_∞ ≤ W and
    ‖D‖₂² ≤ 80H¹³W.
  - Since f² = f, P − P² = (P − f)(1 − P − f) is O(H^{−18}).
  - Additivity turns z into a derivation at the single coefficient h₀: z_{h₀}·L(3P² − 2P³) = 6·L(D(P − P²)).
  - The left side is ≥ ½H^{−9}. The right side is ≤ 6H^{−10}.

  The abstract content is the discrete form of "an indicator is not in H¹". I re-derived every line, including
  each error term.

**Producing the obstruction (§5).**

- The longer run has length ≥ b/10. Its square end (the anchor, linear, density ≥ 1/50) forces
  gcd(x², m) ≤ 40, by period ≥ length. Hence gcd(x³, m) ≤ 1600.
- Define f = 1 − (all retained linear blocks). It is binary by niceness, and its mean is ≥ 0.1 on both sides.
- **§5.1, w < m/T⁴³.** The anchor and the cube end force qx³ ≡ τ.
  - Grouping the cube exponents by i, or by i + j, leaves three gaps with X = x³, −2x³, x³: the coefficients of
    (xb^L − x)³.
  - The 12w internal positions are the error.
- **§5.2, w ≥ m/T⁴³.**
  - Both cube ends are forced: qa³ ≡ U and qc³ ≡ V.
  - The divisibility gcd(X₁, m) | V²(27U − 8V), and its mirror, bound one of the two segment gcds. That segment is
    forced too: rX₁ ≡ K.
  - Lift.allFour gives D·(a³, a²c, ac², c³) ≡ small. So every cube interval satisfies |D|X ≡ E. If E ≠ 0 the
    interval is quadratic, with gcd(X, m) ≤ |E|. If E = 0 it splits into ≤ |D| linear blocks, which are counted
    in W(f).

  Then §4 applies with H = T or H = T¹⁰⁰⁰⁰.

## Findings

No ERROR.

**GAPs** (true as far as I can see, not written; the argument for each is supplied):

- **G1, §3.2, "since h ≠ 0 modulo b, p ≠ 0".** This needs r invertible mod b. It holds because r is the reduced
  denominator of ν/m, so r | m, and gcd(m, b) = 1. The same fact is what makes r_h·h ≡ −p_h a statement about h at
  all.
- **G2, §3.1, shift bound.**
  - The H shifts reach positions k + i beyond the block, and the period sum runs over m ≥ N positions. Both use
    the polynomial extension of the phase νφ outside the block, not actual labels. This is legitimate because
    the bound concerns only Σ_{k<N} of the polynomial phase, but the text does not say so.
  - The cross terms vanish because Δ²(νφ) = νX/m exactly: the linear parts of F₃ drop out, and ν is an integer.
    Then the difference of two shifts is a linear phase with ratio e((i−i')νX/m) ≠ 1, whose m-th power is 1.
  - I re-derived this. The citation to `Cancellation.lean` is not needed.
- **G3, §5.1, "these groups are disjoint in order".** This needs 3v < L when v = w, and 2u < v when u = w. Both
  follow from w < m/T⁴³, but this is not said. If u < v < 2u, the groups by i + j interleave: 2L > 3v. That case
  is in §5.2.
- **G4, §5.2, c = 0 and other degenerate digits.** These are never treated explicitly.
  - For c = 0, the low square interval has X = 0. The bound N ≤ m/gcd(s, m) = 1 then contradicts its length
    ≥ m/(4T⁴³). So the step "the gcds … are at most 4T⁴³" already excludes c = 0. That case also has n² ending in
    00.
  - a = c, coincident junctions such as 2v = L, and short runs all pass through the formulas unchanged. I checked
    each formula for these.
- **G5, §4, "each nonzero h ∈ S has a block contributing at least |f̂(h)|/20".** The error term must be included:
  (H^{−40} − H^{−42})/16 ≥ H^{−40}/20. True, not written.

**SLIPs:**

- **S1.** In the linear estimate the cyclic variation is π + 4, not 2π + 4, since |h/b| ≤ ½. The text is
  conservative.
- **S2.** In §3.2, |e₀| ≤ 2A|c_j|r ≤ 2GA⁴, which the text weakens to GA⁵. Harmless.
- **S3.** In §5.2 the text says "the two right sides cannot both vanish". The actual argument is that 27U = 8V
  and 27V = 8U force U = 0, which contradicts |U| ≥ 1. This is correct, but worth one line.

**Answers to the author's three review points.**

- (i) *The finite tail in §3.1.* The partition of j mod m³ into three sets is complete:
  - order ≥ A³: Weyl bound times Σ|c_j|;
  - order < A³ with |j| > A⁸: A⁶ classes mod n*, each tail ≤ 4/A⁸ + (4 + 8.4L₀)/n*;
  - order < A³ with |j| ≤ A⁸: at most one bin.

  Both tail totals are < 1/(4A) under m ≥ G²A¹⁶.
- (ii) *Two cutoffs for one coefficient.* This is sound. Uniqueness needs only that the product of the two
  denominators times the two heights is < b. That holds: H^{131}·4H^{328} < b.
- (iii) *The two regimes of §5.* They are complementary in w. There is no gap at w = m/T⁴³: §5.1 uses <, §5.2
  uses ≥.

**On the brief's items.**

- **(a)** Every square piece is a one-cut progression, and every split cube piece is too. The ℓ¹ constant holds
  with room to spare, including the extra h.
- **(b)** What is discarded is 53 positions, plus 12w in §5.1. No case split on the factorisation is needed,
  because every gcd bound comes either from a period (anchor and ends) or from a relation (gcd(X, m) ≤ |E|). The
  earlier case splits are replaced by the single lift D. That is the real novelty, and it checks out algebraically
  (I verified the four congruences by hand).
- **(c)** It is not a cited inverse theorem. It is the self-contained Weyl-plus-binning argument above, with
  explicit constants, applied block by block. Different blocks agree on a mode by uniqueness of small lifts. No
  common denominator is used later.
- **(d)** Re-derived, as above.
- **(e)** As above.
- **(f)** As above.
- **(g)** Niceness is used for five things:
  - the total length (L);
  - distinctness (N ≤ period; at most two zero phases);
  - disjointness of the anchor from each forced cube block;
  - f binary;
  - the mean.

  Each use is a direct consequence of the permutation property, with the stated loss.

## Step 3: slow classes

**`B/slow.py`, b = 9958, m = 3·3319.** The class digits are x³ ≡ ±9 (mod 3m) with gcd(x², m) = 3. The word is
a = 2082, c = 2931, u = v = 996, and it is not nice (6369 distinct labels).

- The digit formula agrees with the big-integer digits on the cube top end and the square top end: 0 mismatches.
- The cube end has X = a³ ≡ 9 (mod m), so the relation has K = 9, gcd = 3.
- W(anchor) = 6.97. The forcing identity is exact: Σ_{h≠0} Â·conj(Ĉ) = −0.008508 = |A ∩ C|/b − βγ, where the
  overlap is 14.
- The two structured modes are h = ±M with z = ±1/3, and h = ±(M+1) with z = ∓2/3.
  - At these modes the single bin carries the coefficient: |c_j S_j/b| = 0.0708 against |Ĉ| = 0.0713.
  - The drift bound holds: |S_j|/b ≤ r/|e₀| = 1/6.
  - |z|²|Ĉ| is about 0.01, far below 4K = 36.
- All other modes ≥ 0.004 are at noise level, √N/b ≈ 0.003. At this size the threshold 1/A lies below the noise,
  and every h has a lift of height ≲ √b. So the asymptotic statements cannot be tested here, only the structure.

**`B/decay.py`, b = 999,058, m = 3·333,019.** Same class, a = 72183, c = 349920, blocks of length about 10⁵.

- **Cube block.**
  - |Ĉ(M + δ)| for δ = 0, 1, 2, 3 is 0.0709, 0.0206, 0.0036, 0.0014. From δ = 5 on it is noise, about 3·10⁻⁴.
  - |z|²|Ĉ| stays ≈ 0.01 on the structured modes. This is the claimed 1/δ² (H¹) decay.
  - The low modes h = δ (lift z = −δ) are pure noise.
- **Anchor.** Its modes h_δ = δ·s⁻¹ (mod m/3) have δ·|Â| ≈ 0.03–0.10, constant: 1/δ decay, as a one-cut
  progression must have. The cube block is at noise level at those modes.

**Outcome.** Every step that does not use niceness holds on these words:

- the digit formula;
- the linear structure and W;
- the forcing identity;
- the single-bin structure;
- the drift bound;
- the second power of decay.

The proof's f-structure is what it claims. A nice word would need the linear side (1/δ tails) to equal the
quadratic side (1/δ² at liftable modes) exactly, and §4 shows that this is impossible. The slow classes'
collision-free ends (m/9, m/12) do not conflict with the argument:

- forcing only extracts a relation from a disjointness, and in the G3 class the relation is the known x³ ≡ ±9;
- the contradiction is global (f binary on the whole alphabet) and never claims that an end collides.

## Least secure step

§3.1–3.2: isolating a single bin and the drift estimate behind (3). Everything rests on it, and the written text
is terse:

- the order-to-denominator step "d_j is the denominator of (h + j)/n*" (it uses b ≡ 1 mod n* and gcd(X/g, n*) = 1,
  neither stated);
- the class count;
- the tail normalisation;
- that the single bin carries half the coefficient.

I re-derived each part and found them correct. Second to this is the exponent bookkeeping of §5.2, which is A's
domain.

## Re-derived and only read

**Re-derived:**

- (1) from XII8 Lemma 1;
- the linear-block form and its W bound;
- the binning identity and |c_j|;
- the shift bound;
- the isolation of one bin;
- (2) and (3);
- the forcing inequality;
- the four-denominator additivity and uniqueness;
- every line of §4, including the error terms;
- the §5 coefficient identities: ends a², a³, −c², c³; X₁ and X₇ with their intervals; the group sums
  x³, −2x³, x³;
- the divisibility gcd(X₁, m) | V²(27U − 8V);
- the four congruences of Lift.allFour;
- the bounds 4526, 4218, 9974, 8744, 9666.

**Read only:**

- the remaining exponent arithmetic (§1 t ≥ 100 and the ratio argument; m ≥ G²A¹⁶ at each use);
- `NOTES.md`.

## Not checked

- The Lean files (`Chain.lean`, `Lift.lean`).
- `audit.py` and `check.py`: not run, by rule.
- The earlier contribution `c12-continuity`: the shift bound I re-derived myself, so nothing from it is assumed.
- A full line-by-line audit of every numerical constant (referee A).
- Nothing at sizes where the thresholds bite. That is impossible: the theorem starts at 10^(10⁹).
