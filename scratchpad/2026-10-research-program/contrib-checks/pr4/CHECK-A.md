# PR 4, referee A: `contrib/lumen/c12-effective` (effective bound for Conjecture 12)

Referee A, 2026-12-14 19:01–19:28 UTC. I worked alone and did not read referee B's report or any other referee's. My code and outputs are in `contrib-checks/pr4/A/` (outputs in `A/out/`); the runs were on eventeo under `~/research/pr4-refA/`.

## Verdict

**No ERROR found.** I would sign the theorem as stated. Every step of `PROOF.md` §§1–5 re-derives by hand. I recomputed every explicit constant with exact arithmetic of my own, and all 35 comparisons hold (`A/constants.py`). Every exact identity holds on real digits: about 1.15·10⁶ positions in 1,750 words, with 0 failures. The two Lean files compile with the standard axioms only, and each Lean statement is the step the text uses. On real words up to b ≈ 10⁵, every inequality of §§2–3 that does not depend on niceness holds (0 violations), with large margins.

What I found: four GAPs. Each is true and short, and I supply the arguments below. There are also five SLIPs. None of them changes a constant or the threshold.

## The theorem as I would sign it

**Theorem.** Let b be a base with m = b − 1 ≥ 10^(10⁹). Take digits 1 ≤ a ≤ m and 0 ≤ c ≤ m, and lengths u, v ≥ 1 (a = c and c = 0 are allowed). Then n = [a]^u [c]^v is not nice. In other words, the base-b digits of n² and n³ together are not a permutation of 0, …, m.

The argument as written proves more. For any m, take any real T with 10⁶L₀² ≤ T^(1/3) (where L₀ = 10 + log₂ b) and m ≥ T^(8.5·10⁶). All 35 of my comparisons hold for every T ≥ 10⁷², and the condition on L₀ already forces T ≥ 10⁷² in this range. That gives the threshold log₁₀ m ≥ 6.283·10⁸. If §4's "m ≥ H⁸⁵⁰" is replaced by its real requirement 8H⁸²⁴ < b, the threshold is about 10^(6.1·10⁸). I sign only 10^(10⁹), because that is what the text states and proves with room to spare.

## The chain of statements, with every explicit constant

- **§1.** t = ⌊log₁₀ m / 10⁷⌋ ≥ 100 and T = 10^t, so m ≥ T^(10⁷).
  - L₀ ≤ 10⁸t, since log₂ b ≤ 3.3220·10⁷(t+1) + 1.
  - 10⁶L₀² ≤ 10²²t² ≤ 10^(t/3) = T^(1/3) for t ≥ 100. It in fact holds from t ≥ 78.
  - Consequence used everywhere: L₀ ≤ T^(1/6)/1000.
- **§2: digit formula.** With (mn)^p = Σ Z_e b^e and the junctions e = iL + jv (i + j ≤ p), the digit at k is ⌊b{F_p(k)/m}⌋ by formula (1). This holds when k ≥ (largest junction ≤ k) + p + 1 and the phase is nonzero.
  - The neglected tail is at most 2^p·b^(−p−2) in total. After multiplying by b it is below m^(−p), which is at most the distance from b·x/m^p to ℤ.
  - At zero phase the digit is 0 or m, so by niceness there are at most 2 such positions.
  - Removed positions: at most 5·3 + 9·4 + 2 = 53. An interval of length s keeps a run of at least (s − 8)/3.
  - Niceness gives 5L − 3 ≤ b ≤ 5L, so L = ⌈b/5⌉.
- **§2: linear blocks.** F mod m = N_i + β with N_i = B + s·i mod m. The label is N_i + λ(N_i), where λ(y) = ⌊β + (y + β)/m⌋ ∈ {0, 1} and is monotone in y. That is the "one rounding cut": labels N below a threshold y₀ = ⌈m(1−β) − β⌉, and N + 1 from it on.
  - Distinctness gives N ≤ M = m/gcd(s, m).
  - Squares are always linear. A cube with m | qX splits by k mod q into at most q linear blocks.
  - Linear estimate: W(A) ≤ 100L₀².
- **§3: one quadratic block**, under A ≥ T, gcd(X, m) ≤ G and m ≥ G²A¹⁶:
  - Σ_j|c_j| ≤ 20L₀.
  - The van der Corput part, with H = A³ ≤ d_j, is at most A^(−3/2) + 2A³/m.
  - The tail estimates: 20L₀(A^(−3/2) + 2A³/m) < 1/(4A), and A⁶(4/A⁸ + 12L₀G/m) < 1/(4A).
  - Uniqueness of the remaining j: 2A⁸/m < (GA³)^(−2).
  - e₀ ≠ 0 because 4G²A¹¹ < m.
  - Output (2): r ≤ GA³, |z| ≤ 2A⁸, 2|p| ≤ 4GA¹¹ ≤ GA¹², and |e₀| ≤ 2Ar ≤ GA⁵.
  - Output (3): if 4KGA¹² < m then q·e₀ = 2pτ, |e₀| ≥ 2|p|/K, and |z|²|Ĉ(h)| ≤ K·|z|·|c_j| ≤ 4K.
  - Forcing: max over h ≠ 0 of |Ĉ(h)| is at least βγ/W(B).
- **§4: the binary lemma.** H ≥ T, m ≥ H⁸⁵⁰, and three applications of §3:
  - At A = H⁴¹, G = H, K = H¹³: G²A¹⁶ = H⁶⁵⁸ and 4KGA¹² = 4H⁵⁰⁶. This gives r_h ≤ H¹²⁴, |z_h| ≤ 2H³²⁸ and |z_h|²|f̂(h)| ≤ 80H¹³.
  - Exact relations: |product of 4 denominators × Σ lifts| ≤ 8H⁸²⁴ < b.
  - The mode h₀: |f̂(h₀)| ≥ 19/(400H) ≥ 1/(100H). Its block has coefficient at least 1/(2000H) ≥ H⁻² = 1/A at A = H², so r ≤ H⁷ and |z_{h₀}| ≥ H⁻⁷.
  - Norms: ‖P − f‖² ≤ H⁻³⁹, ‖P‖∞ ≤ H, ‖D‖² ≤ 80H¹⁴ ≤ H¹⁶, and ‖P − P²‖ ≤ (H + 2)H^(−19.5) ≤ H⁻¹⁸.
  - Conclusion: H⁻⁷·(H⁻² − H⁻³) > 6H⁻¹⁰.
- **§5.1 (w < m/T⁴³), with H = T.**
  - Anchor: gcd(x², m) ≤ 40 and gcd(x³, m) ≤ 1600.
  - Forcing at G = A = T: 50·50·100L₀² ≤ T, giving q ≤ T¹³ and |τ| ≤ T⁶.
  - The three gaps between junction groups have X = x³, −2x³, x³, with gcd ≤ 3200 and τ, −2τ, τ.
  - Omitted mass: (12w + 53)/b ≤ T⁻⁴². W(f) ≤ 1 + 700L₀² ≤ T. And m ≥ T⁸⁵⁰.
- **§5.2 (w ≥ m/T⁴³), with H = T¹⁰⁰⁰⁰.** My own ledger reproduces the author's numbers exactly:

| quantity | q₀ | v₀ | q | U, V | gcd(X₁, m) | G | r | K | B | C | D | Z | right sides | E |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| exponent of T | 615 | 307 | 1230 | 922 | 2766 (with factor 35) | 2767 | 3295 | 2987 | 4526 | 4218 | 9974 | 8744 | 9666 | 9667 |

Size conditions for §5.2: T^(6238) ≤ m and |D|·T⁸⁷ < m. For §4 with H = T¹⁰⁰⁰⁰: |D| ≤ H¹³, |E| ≤ H¹³, gcd ≤ |E| ≤ H, W(f) ≤ 1 + (7 + 11T⁹⁹⁷⁴)·100L₀² ≤ H, 53/b ≤ H⁻⁴², and m ≥ H⁸⁵⁰ = T^(8.5·10⁶) ≤ T^(10⁷).

**Binding inequality.** The binding one is §4's condition m ≥ H⁸⁵⁰ applied at H = T¹⁰⁰⁰⁰ in §5.2: it needs m ≥ T^(8.5·10⁶), against the m ≥ T^(10⁷) that §1 provides. What §4 really uses at that point is the exact-relation bound 8H⁸²⁴ < b.

Within §5.2, H itself must be at least about T⁹⁹⁷⁵: this comes from W(f) and from gcd ≤ |E| ≤ T⁹⁶⁶⁷. Every other inequality has a large exponent gap.

## Findings

**ERROR: none.**

**GAPs.** Each is true, tested and closable; I give the argument.

1. **§2, the linear estimate W(A) ≤ 100L₀², is only a sketch.**
   - The variation of w_h is at most π + 4: a phase drift of at most half a turn, plus the cut, plus the seam.
   - Summation by parts gives |ŵ_h(j)| ≤ (π + 4)/(4|j|) ≤ 6/(1 + |j|).
   - The envelope then sums to at most 1 + 12(1 + ln(m/2)) ≤ 50L₀.
   - For each j, summing over b consecutive h costs at most (m/M)·(N + M(1 + ln(M/2))) + N ≤ m(3 + ln M). After dividing by b this is at most 2L₀.
   - The product of the two is at most 100L₀². Measured values, all far below the bound:
     - largest W of a real linear block: 43 at b = 1001;
     - random full-period cut progressions: 4.96, 6.25, 6.63 and 8.11 at b = 1001, 2048, 5041 and 7200, about 0.1·(ln b)²;
     - for comparison, 100L₀² ≈ 4·10⁴ to 7·10⁴ at those sizes.
2. **§3.1, the shift bound, needs the polynomial extension of φ beyond the block and N ≤ m; both are implicit.**
   - The cross terms vanish over a full period of m consecutive n, because 0 < |i − i′| < H ≤ d_j.
   - Cauchy–Schwarz is applied on the N ≤ m starting points inside that period.
   - The boundary costs at most H(H − 1). The bound is fully reproved in the text, so nothing from PR 2's `Cancellation.lean` is needed.
   - 0 violations in 9,929 tests on real blocks.
3. **§2, the zero-phase case and the sign of the neglected tail, needs one line.**
   - For a nonzero phase, b·x/m^p is not an integer, because gcd(b, m) = 1. So its distance to ℤ is at least m^(−p), which exceeds |b·tail|, and the floor is unchanged whatever the sign of the tail.
   - For a zero phase, the true value is ±(tail), so the digit is 0 or m.
4. **§5, the mean bound in case 5.1.**
   - The text says "the cube on that end has nonzero remainder as established below". In §5.1 the relevant fact is different: every cube gap is declared quadratic, and the longer cube end lies in the retained gap with X = x³, of length at least m/10 − 8.
   - The mean bound therefore holds. The cross-reference points to §5.2's argument, not §5.1's.

**SLIPs.**

1. §4 asks for m ≥ H⁸⁵⁰, where 8H⁸²⁴ < b is what is used. This is harmless.
2. The contributor's `audit.py`, function `le`, accepts c ≤ d·T₀ whenever the exponent gap is positive, even when the gap is a quarter power of A. As a tool this is unsound in principle. It is harmless here because every c/d ≤ 100; my `constants.py` compares c/d against T^gap exactly.
3. §5 names U and V, which collide with U in (1). The author flags this.
4. §5.1 should say explicitly that no cube block is split in this case. All cube gaps are quadratic, and f removes only the 7 square blocks.
5. §4 lists "(4)" before the exact-relation paragraph, but uses r_h ≤ H¹²⁴ for all four denominators, including z₀ with denominator 1. This is correct, only terse.

## Lean audit

- **Compilation.** Before compiling I read both files: they contain no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro` or `syntax`. They were compiled on eventeo with Lean 4.36.0 and the Mathlib v4.36.0 packages, linked from `leanc/conj5f`, using `lean -DwarningAsError=true` with `LEAN_PATH` set to those packages (the same as `lake env`). There was no `lake update` and no cache download.
  - `Chain.lean`: exit 0.
  - `Lift.lean`: exit 0.
  - Axioms of chain, obstruction, binFrequency, Rep.triple, align and allFour: [propext, Classical.choice, Quot.sound] only, with no `sorryAx` (`A/out/Chain.out`, `A/out/Lift.out`).
- **Each statement against the sentence of `PROOF.md` that uses it:**
  - `Chain.chain`: abstract over Ω, I and L. It gives a·(3L(P²) − 2L(P³)) = 6L(D(P − P²)) under "additive or L kills the product" for pairs and for triples. This is exactly (6). In the application, L is the h₀-coefficient, u_i = f̂(i)e_i, L(u_i u_j) = 0 unless i + j ≡ h₀, and additivity on S ∪ {0} is §4's relation paragraph. The hypotheses are met.
  - `obstruction`: takes H ≥ 100, a·g = 6e, H⁷‖a‖ ≥ 1, H²‖p‖ ≥ 1, H³‖p − g‖ ≤ 1 and H¹⁰‖e‖ ≤ 1. This matches §4's final paragraph with a = z_{h₀}, g = L(G*(P)), p = L(P) and e = L(D(P − P²)); the text's "6H⁻¹⁰" is the bound for 6e.
  - `binFrequency` (r(h + jb) = pm implies rh ≡ −p mod b): this is §3.2's "rh ≡ −p".
  - `Rep.unique` and `Rep.triple`: these are §4's exact relations, with the hypothesis `small` being the bound 8H⁸²⁴ < b.
  - `align`: this is (3)'s q·e₀ = 2pτ, under |q·e₀ − 2pτ| < m (implied by 4KGA¹² < m).
  - `allFour`: the same B, C (named T in Lean), D and Z, and the same four right-hand sides, as §5.2.
- **Scope.** Lean covers only the algebra. The Fourier expansions, the norms and the cutoffs are on paper, and I checked them by hand.

## Experiments

All code is my own: `lib.py`, `ident.py`, `fourier.py`, `dft.c`, `words.py`, `linstress.py` and `constants.py`. The contributor's two scripts were run only after reading each in full (standard library only, no file access, network or subprocess). `audit.py` printed "height audit passed, 24 power comparisons". `check.py` printed "all checks passed", with counts matching NOTES: bins 8,771, orders 43,855, chain coefficients 112, drift steps 25,000, linear splits 25,000, nonzero phases 701,811, zero phases 1,423, words 1,500. `reproduce.sh` was not run; I did its steps myself.

1. **Identities on real words** (`ident.py`; bases 50–1000 with 1,500 words and 1000–3000 with 250 words). The words covered generic digits, a = c, c = 0, u = 1, v = 1, digits sharing factors with m, short runs of 1–3, and free L. All counts are with 0 failures:
   - Formula (1) against the exact digits of n² and n³: 1,147,590 positions.
   - Zero phases giving 0 or m: 64,793.
   - Linear form N + λ(N): 474,951.
   - Square steps (−X mod m, constant β): 485,191.
   - Cube split classes (an arithmetic progression with constant β when q = m/gcd(X, m) ≤ 40): 5,099.
   - Lengths 5L − 3 ≤ |n²| + |n³| ≤ 5L: 1,558 words.
   - End coefficients a², a³, −c² and c³; X₁ = c²(3a − 2c) and X₇ = a²(3c − 2a), each on a single junction interval: 1,750 words.
   - X₁ | c⁶(27a³ − 8c³).
   - The §5.1 grouping (X = x³, −2x³, x³, omitted part ≤ 12w): 1,425 words.
   - Removing the first p + 1 places is needed: 12,000 of the 71,198 low places differ from (1).
2. **§§3–4 on real words** (`fourier.py` and `dft.c`). Bases 994 (m = 3·331), 1001 (m = 1000), 9994 and 99994 (m = 3·33331). At each base, 6 words: generic with u ≈ L/2 and 2L/3, a short run v = 1, a short run u = 2, and a slow class x³ ≡ ±1 (mod m) with one or both digits. In total 24 words, 493 block-modes and about 9,900 (j, mode) terms.
   - **Rigorous for every term, with 0 violations:**
     - the drift bound |S_j| ≤ r·m/(b|e₀|): 0 of 9,933 tests;
     - the shift bound with H = min(d_j, N): 0 of 9,929.
   - **Structure:**
     - The expansion truncated at |j| ≤ 8–10 reproduces Ĉ(h) to between 2·10⁻⁴ and 2·10⁻³.
     - One term dominates (|c_j S_j| ≥ |Ĉ|/2) in 450 of 493 modes. I did not classify the other 43; at these sizes the hypotheses of §3 (A ≥ T with m ≥ G²A¹⁶) cannot hold, so §3 does not claim dominance there.
     - For the slow-class blocks (X ≡ ±1, K = 1), the largest modes sit at exactly the predicted small-height frequencies at every size: z = ∓1/3 and ±2/3 (r = 3) when m = 3·M, and z = ±1/5 and ±2/5 when m = 1000. In every such case alignment q·e₀ = 2pτ holds exactly.
   - **(3)'s quantity** |z|²|Ĉ(h)|/(4K) is at most 0.0043 over all modes and all words (bound: 1).
   - **Relations among the significant modes of the sum of quadratic blocks** (pairs i + j ≡ h, all carrying a lift):
     - at b = 9994 and 99994, all relations are exactly additive in every word: 0 non-additive out of 25 to 67 per word;
     - at b ≈ 10³, 12–18 non-additive pairs occur in the generic-half and generic-2/3 words at 994 and in both slow words at 1001; the other words have none. These sets include lifts of height r up to m, so the size condition 8H⁸²⁴ < b has no analogue at that size. I did not check pair by pair that every failure involves a high-height lift.
   - For non-nice words, f = 1 − (linear blocks) is not binary, and its top modes come from collisions, with no small-height z. This is as expected, since niceness is what makes f equal to the sum of quadratic blocks.
   - W(f) ranges from 5.6 to 50 (b ≈ 10³) and from 13 to 32 (b ≈ 10⁵). By contrast W(Σ quadratic) ≈ 220 at b ≈ 10⁵: real words are far from the niceness identity W(Σ quad) = W(f) ≤ 1 + 700L₀².
   - The FFT step is double precision with no certified error. It was used only to choose modes and to measure W; the rigorous inequalities above were checked on separately computed sums.
3. **Constants** (`constants.py`, exact integers and fractions). 35 comparisons hold for all T ≥ 10⁷². The ledger reproduces the author's exponents. The threshold computation gives log₁₀ m ≥ 6.283·10⁸ for the argument as written.

## Re-derived versus only read

- **Re-derived by hand:**
  - §2 (the formula, trimming, linear form, splitting, the linear estimate with constants);
  - §3 (the c_j bound, the shift bound, class counting, the finite tail, uniqueness of j, the drift bound, (2), (3), forcing);
  - §4 (all steps, including the two-cutoff uniqueness and the case b/2, where the lemma forces b/2 ∉ S);
  - §5 (coefficients, intervals, the divisibility, the nonvanishing of the two right sides, the algebra of `allFour`, the mean bound, the W and gcd bounds).
- **Only read:** the contributor's claim about the project's Lean target `Niceness.conj12` at the pinned commit (NOTES).

## Not checked

- PR 2's files. They are not needed: the shift bound and the mixed-gcd step are reproved in this text.
- Any certified-precision Fourier computation; the FFT is double precision.
- Sizes anywhere near the theorem's range. These are impossible; at b ≤ 10⁵ the bounds of §3 are vacuous, so only the structure and the niceness-free inequalities could be tested.
- Whether the statement in the project's Lean (`Niceness.conj12`) matches this one. I read only the contributor's description of it.
