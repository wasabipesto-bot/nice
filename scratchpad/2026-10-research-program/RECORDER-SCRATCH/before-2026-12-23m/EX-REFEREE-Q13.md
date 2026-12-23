# Referee report on `EX/Q-CORNERS.md` (Q13)

Written 2026-12-23 by an independent referee of this program, alone (started 19:23 UTC, finished 19:28 UTC).
- My files: `EX/q13-ref/`; M4 folder `~/claude/ex-q13-ref/`.
- Labels:
  - **[P]**: proved, or re-derived line by line;
  - **[V]**: verified by my own computation;
  - **[R]**: read;
  - **[J]**: my judgement.
- "The report" is `EX/Q-CORNERS.md`, cited by its numbering.
- I read the author's code (`EX/q13/`) but did not run it or reuse it.

## 0. Verdict per claim

1. **Theorem 1, Corollaries 1–2: proved as stated** [P].
   - Reality, SOS1, SOS2 and Diag ∈ [N₀, N₀(R+S−1)] hold.
   - "The truncation to J(r,s) costs nothing" holds. J(r,s) is exactly where the four corners of F = f·1_J are non-zero, so N₀𝓑_(r,s) = U(r,s) with no error.
   - Recomputed [V] at (b, L, D) = (3,5,1), (3,6,1) and (5,5,1):
     - the identities hold to ≤ 1.1·10⁻¹⁵;
     - Im avg 𝓑 ≤ 9·10⁻¹⁸;
     - Σ‖G_m‖²_HS = RSN₀ holds;
     - Diag lies in its range.
2. **Lower bound avg 𝓑 ≥ −1/(S−1), the equivalence (Δ-H1_K) ⟺ avg 𝓑 ≤ ε^Δ, (MS_K), and the motion of the window: proved, with one repair to the constant** (repair 1).
   - (MS_K) ⇒ (Δ-H1_K) loses the factor 1 + 1/(S−1) ≤ 1 + 2b^(−D), as stated.
   - (Δ-H1_K) ⇒ (MS_K) loses an **additive** b^(−D). Relative to ε^Δ this is ≤ 512b⁴e^(−b), not "1 ± 2b^(−D)", and not "relative size b^(−D)".
   - Immaterial either way, but the factor is stated wrongly in §1.3 and §5.
3. **The Schatten sandwich: proved as stated** [P, V]. The constants (ρ ≤ 1 + 3b^(−D), δ_D ≤ 3b^(−D) for b^D ≥ 5) and the direction of every inequality are right. See §2 for (a).
4. **𝓓 = E_V 𝓑(f_V), Lemma D″, and (CT^(B,sh)_K)(h_b) ⇒ (Δ-H1_K): proved as stated** [P].
   - The γ = 1[τ < β] threshold is the only change from Theorem D, giving ≤ 5 intervals.
   - 925 ≥ 5·(13π²/4)^(3/2) = 908.
5. **Proposition 2: proved as stated.** It does **not** contradict (Δ-H1_K). Its function lies outside the class (Δ-H1_K) quantifies over (see (b) in §3).
6. **Lemma T: the bound is proved as stated. The reading needs a repair** (repair 3). The remaining term 𝓑(g,g,g,g) is **not** "an instance of (Δ-H1_K)":
   - g = f − Pf is not unimodular;
   - for P_m, the block factor A_B − EA_B is not a digit product.

   What is true: the remaining term is a statement of the same form for a wider class, and it is equivalent to (Δ-H1_K) for f up to 9(2 + h_b ln b)e^(−5Kb).
7. **Claim 7.**
   - "N1–N4 are all f ≡ 1 on J" is **proved** (each composite is identically 1 on J).
   - The N5 comparison is **proved as two implications**:
     - (Δ-H1_K) ⇒ the unweighted single-copy bound |E_(I_b)𝔉(X³)| ≤ e^(−Kb)/(2b), by Lemma P with ψ ≡ 1 and trivial outside factors;
     - (CT⁴_K) ⇒ the f_J-weighted single-copy bound at e^(−4Kb)b^(−10)/2.
   - It **makes the EX.15 judgement vacuous as worded**. Corrected record sentence in (c) of §3.
8. **The exact examples: verified** [V].
   - Rows 1 and 2 of the table in §2.5 were recomputed in exact rational arithmetic from the families printed there:
     - avg 𝓑 = 98/729, avg 𝓓^(B,sh) = −16/2187, difference = +310/2187;
     - avg 𝓑 = −19/243, avg 𝓓^(B,sh) = 2/27, difference = −37/243.
   - Both agree exactly with the report. I did not recompute the L = 6 rows: their families are not printed in the report.

## 1. Line-by-line notes on the proofs

**Theorem 1 [P].**
- (i): the substitutions n → n + sq and n → n + r give the conjugates, and |f| = 1 gives the r = 0 and s = 0 rows.
- (iii) and (iv): the counts S − |s| and (R − |r|)(S − |s|) are right.
- (v): the r < 0 part is the conjugate of the r > 0 part, which is real.

**Corollary 1 [P].**
- avg 𝓑 = (S/(S−1))𝔐̄ − c_D, using Ω = (S−1)Σ_(r≥1)w_r and Σ_(r≥1)w_r = (R−1)/2.
- (b): 1/(S−1) ≤ 2b^(−D) ≤ ε^Δ for large b. The two implications are right; only the precision wording is off (repair 1).

**Motion of the window [P].** (t + jq)³ − t³ = q(3t²j + 3tqj² + q²j³), and likewise for squares. Exact.

**Corollary 2 [P].**
- avg 𝓑 = ρ𝒬̃ − δ_D.
- σ₁⁴ ≤ Σσ⁴ ≤ σ₁²Σσ².
- π_m ≤ 1/N₀, because |F| ≤ 1.
- Hence (E^πθ)² ≤ E^πθ² ≤ N₀⁻¹Σθ² ≤ 𝒬̃ ≤ E^πθ.
- Recomputed [V, `corn.out`]. At (3,6,1): 0.454 ≤ 0.467 ≤ 0.474 ≤ 0.557 ≤ 0.674. At (5,5,1): 0.245 ≤ 0.248 ≤ 0.249 ≤ 0.361 ≤ 0.494. Also avg 𝓑 = ρ𝒬̃ − δ_D to 5·10⁻¹⁶.

**Lemma D″ [P].**
- (n+h_c)³ + tb^(μ+ϖ) = z + E_c + τb^(μ+ϖ) + (v₁⁰ + γ)b^(μ+ϖ+h).
- Block value (τ + a_c) mod H; upper value v₁⁰ + γ + ⌊a′_c/H⌋ + 1[τ ≥ H − a_c].
- τ is a bijective image of t.
- κ is constant on ≤ 5 intervals.
- Steps 3–4 and Lemma I are as in Lemma D′ (refereed in `REFEREE-Q11.md` §2).
- Not recomputed numerically by me. The author's check (`dsh_bound.py`) is random-family only.

**(2.1) [P].**
- 𝒬^(1/4) is an ℓ⁴-sum of Schatten-4 norms of maps linear in F, hence a seminorm.
- Jensen and the power-mean inequality follow.
- The convexity is correctly identified as the "easy" direction.

**Lemma T [P].**
- ‖P_m f‖_∞ ≤ ∏_B F.
- ‖P_s f‖_∞ ≤ 2(2 + ln H)∏_B F, from the decomposition with h_c = 0 and the interval-indicator completion.
- The 15 mixed terms: Σ_(k≥1) C(4,k)p^k(1+p)^(4−k) = (1+2p)⁴ − (1+p)⁴ ≤ 4p(1+2p)³.

**Observation N1–N4 [P].**
- N1: X³(n) ∈ V₀.
- N2: g = 1 on V₀.
- N3: the P-digits of X³(n) lie in S.
- N4: f = |𝔉∘X³|².
- In each case f ≡ 1 on J.

## 2. (a) Constants and directions in the sandwich; is the linear statement sufficient?

- **Sufficient side [P].** E^πθ ≤ ε^Δ/ρ ⇒ 𝒬̃ ≤ ε^Δ/ρ ⇒ avg 𝓑 ≤ ε^Δ − δ_D ≤ ε^Δ. By Corollary 1 this is (Δ-H1_K), and by Proposition S′ (ii) it gives H1.

  So the bilinear statement **(BL) at mean level ε^Δ/ρ = e^(−4Kb)/(512b⁴ρ) is sufficient for H1 at that precision, with no loss**. This is written: §1.4 "(BL) at mean level ε^Δ … suffices" and §5 item 1 "E^πθ ≤ ε^Δ/ρ (sufficient)".
- **Necessary side [P].** (Δ-H1_K) ⇒ E^πθ ≤ (ε^Δ + 3b^(−D))^(1/2) ≤ (2ε^Δ)^(1/2). This is **not** inside the chain's tolerance. A bilinear bound at mean level (2ε^Δ)^(1/2) would not give (Δ-H1_K). It is a consequence only.

  "Up to squaring the precision" therefore means: sufficient at ε^Δ, necessary at about (ε^Δ)^(1/2). The report states it that way in §1.4, §5 and §0 item 4. It should not be shortened to "(Δ-H1_K) is equivalent to a linear statement".
- **The sufficient statement is not vacuously false [P, remark].** For an interior m, ‖G_m‖²_op ≥ ‖G_m‖²_HS/min(R,S), so θ_m ≥ b^(−D) ≤ e^(−(4K+1)b). This floor lies below ε^Δ for large b, since e^(−b) ≤ 1/(512b⁴). The bound is therefore not excluded by the trivial floor. At the computed sizes the floor b^(−D) dominates (`corn.out`, "lower floor"), as expected.

## 3. (b) Proposition 2, and (c) the sentence on N5

**(b) What Proposition 2 refutes [P].**
- Its function is f = g·𝔉∘X³ with g = conj 𝔉∘X³.
- 𝔉 is a unimodular digit product with a flat block (α holds), and the corners are identical (γ holds).
- But the n-weight g is **not** 𝔊(⌊n²/q⌋ mod M₂) for a square-window digit product (β fails). The report says so ("Here g … is not a square-window digit product"), and its table in §4 marks N4 with β = no.

So the instance is **outside** the class of (Δ-H1_K), and it does **not** contradict (Δ-H1_K), (CT^(B,sh)_K) or H1. What it refutes is the principle "for positive identical-corner forms whose cube part is a flat-block digit product, the true fibre is at most the fibre average plus ε", with the n-weight arbitrary.

That is, monotonicity cannot come from positivity plus (α) + (γ). Any proof must use (β), the square-digit structure of the weight. This is Q11's N4 conclusion restated in positive form.

The b = 3 examples are inside the class (α, β, γ). At L = 5 they show differences of both signs of size about 0.14, at the sampling floor, as the report says. They refute nothing asymptotic.

The report's §0 item 5 and §5 item 3 are correctly worded ("positivity, a digit-product … and identical corners do not imply"). §0 item 1, "shown at every large b by a positive-form instance", should add "outside the class: its weight is not a square-digit product" (repair 2).

**(c) N5 and the exponent [P for the implications, J for the reading].** Both implications are right.
- (Δ-H1_K) at precision ε^Δ on the differenced average gives, through Lemma P, |E_(I_b)𝔉(X³(n))| ≤ e^(−Kb)/(2b) for every unimodular cube-window product with a flat block (∏_B F ≤ e^(−5Kb)). This is unweighted, on I_b, and on classes ≤ e^(−Kb).
- (CT⁴_K) gives the f_J-weighted bound at e^(−4Kb)b^(−10)/2 for the same class.

So **every** route to (Δ-H1_K), with identical corners or not, proves a single-copy bound of the O1/O2 kind. This is unavoidable, since (Δ-H1_K) implies H1, which is itself a single-copy statement.

The EX.15 sentence "a proof must use that the four corners carry the same function, or prove such a single-copy bound" is therefore **vacuous as worded**: its second branch is always taken. It does not become false, but it says nothing.

The content that survives is about precision. Relative to the flatness budget ∏_B F ≤ e^(−5Kb), the two outputs are:
- e^(−Kb) for an identical-corner proof (one square root lost in Lemma R's Cauchy–Schwarz);
- e^(−4Kb) for an independent-corner proof (none lost).

Since K is any fixed constant > 2.53, the second is again an H1-type single-copy bound, with a larger constant relative to the flatness. It is not a different kind of problem [J].

**Corrected sentence for the record (replacing EX.15's judgement) [P for the two implications, J for the last clause]:**

> Every proof of (Δ-H1_K) proves an unweighted single-copy bound |E_(I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for unimodular
> cube-window digit products with a flat block (Lemma P), and a proof of the four-independent-corner version (CT⁴_K),
> such as the moment route through (SB_dig), would prove an f_J-weighted one at e^(−4Kb); so the identity of the four
> corners is not needed to avoid a single-copy problem, and what it could buy is only precision (the exponent), which
> we judge not to change the kind of problem.

## 4. Numbered repairs

1. **§1.3 (MS_K) paragraph and §5.**
   - Replace "up to replacing ε^Δ by ε^Δ(1 ± 2b^(−D))" and "Both errors are of relative size b^(−D)" with: "(MS_K) ⇒ (Δ-H1_K) at ε^Δ(1 + 2b^(−D)); (Δ-H1_K) ⇒ (MS_K) at ε^Δ + b^(−D) = ε^Δ(1 + O(b⁴e^(−b)))".
   - §0 item 3 ("up to an additive b^(−D)") is already right.
2. **§0 item 1** (and the dead-end paragraph's first bullet).
   - Add that the large-b instance of Proposition 2 lies outside (Δ-H1_K)'s class, because its weight is not a square-digit product (β).
   - So it refutes only the positivity-plus-(α)(γ) principle, not (Δ-H1_K).
3. **§0 item 6 and §3 "What the splitting does".**
   - Replace "an instance of (Δ-H1_K) with the same block Fourier sup" by: "the same form evaluated at g = f − Pf, which is outside (Δ-H1_K)'s class (|g| ≤ 1 + p, block factor A_B − EA_B not a digit product); (Δ-H1_K) for f is equivalent to the bound for this g up to 9(2 + h_b ln b)e^(−5Kb)".
   - Lemma T itself stands.
4. **§0 item 7, last sentence, and §4.**
   - Replace "a statement about precision only [J]" with the corrected record sentence of §3 (c).
   - Point out explicitly that EX.15's dichotomy is vacuous as worded.
5. **Minor.**
   - §0 item 8 says "both signs" for the L = 6 rows. Their families are not printed, so they cannot be reproduced from the report. Print them, or cite the output file line.
   - The 925 constant: state 5·(13π²/4)^(3/2) ≈ 908.

## 5. Two sentences for P13 of `PUBLIC/OPEN.md`

> *Checked once (EX.Q13, refereed):* with the four corners carrying the same function the twice-differenced average is
> exactly a sum of squares (Schatten 4-norms of b^D × b^D digit rectangles of n), so the narrowest open statement
> (Δ-H1) is an upper bound on a mean square, and it follows from a bound of order e^(−4Kb) on the average best
> correlation of the digit function along n with rank-one test functions on those rectangles; positivity itself only
> gives the opposite (lower) bound. Every route to (Δ-H1), identical corners or not, proves a single-copy bound along
> cubes of the kind still open in `Q-CUBES.md` (O1/O2), so the identity of the corners can matter only for the
> precision, and the proved obstructions all reduce to digit functions that are identically 1 along the actual cubes.

## 6. Not checked

- Lemma D″ numerically: I re-derived it, but did not run my own computation.
- The L = 6 rows and the h = 2 rows of the table in §2.5. The families of the L = 6 rows are not printed.
- The unfrozen `mono` runs.
- The author's `dsh_bound.py` results.
- The case (3, 7, 2) of the identities.
- §2.3's [J] that "positivity relates averages to lifts, never a fibre to the fibre average", beyond the translation remark.
- The head of `EX/Q-CT-ADVERSARY.md` and anything in `EX/q12/`.

## 7. Files, rules, state

- **Files:**
  - `EX/q13-ref/corn.py`: independent code (definition-level avg 𝓑, U, Diag, SOS1, SOS2, θ by power iteration, sandwich; exact rational mode for the examples);
  - `batch.sh`;
  - `corn.out`, `batch.start`, `batch.done`.
- **ivory:** editing only. No computation ran here. Load 0.17 at the start. Nothing under /tmp or /dev/shm.
- **M4 (`~/claude/ex-q13-ref/`):**
  - busy count read in its own call: 3;
  - one batch, `nohup nice -n 19 bash ./batch.sh`, PID 24516, 19:26:08–19:26:15 UTC, `timeout 500` per run;
  - one process; no sleep; no waiting loop.
- **Rules:** all followed. No subagents. Nothing sent or pushed. No model name in any file. The author's files were read only.
- **State at 19:26 UTC (`date -u`):** no process of mine runs on the M4 (count 0) or on ivory.
