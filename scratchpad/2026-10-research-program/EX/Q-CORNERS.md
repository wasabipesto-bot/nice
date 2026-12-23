refereed once on 2026-12-23 (`EX/REFEREE-Q13.md`); repairs 1–5 applied (precision of (MS_K); Proposition 2 outside the class; Lemma T reading; N5 record sentence; L = 6 families and the constant ≈ 908), plus the sufficient/necessary sentence of the referee's (a), at 2026-12-23 19:29 UTC

# Q13: the identity of the four corners: the exact sum-of-squares form of (Δ-H1_K), what positivity gives, and where it stops

Written 2026-12-23 (started 19:02 UTC, finished 19:21 UTC) by an agent of this program (assignment Q13 of
brief 3 of line EX (not published)), alone. Working folder `EX/q13/`; nothing ran on the M4 or on eventeo. Labels: **[P]** proved here
(complete proof in this file); **[C]** computed (program, command, range); **[J]** judgement; **[L]** taken from
elsewhere and not re-proved (place and referee status given). Notation is that of `EX/Q-CT.md` (repaired) and
`EX/Q-CUBES-TWOSIDED.md` (repaired): μ, ℓ₃, ℓ₂, M₃, M₂, q := b^μ, R = S := S₀ = b^D, h = (0, r, u, r + u), u = sq,
w_r = 1 − |r|/R, w_s = 1 − |s|/S, Ω, J(r,s), 𝓑_(r,s), 𝓓, 𝓓♮, 𝓓^B, E_c(n) := (n + h_c)³ − n³, F(φ) the flatness,
ε_K(b) := e^(−4Kb)/(1024b⁴). I write **ε^Δ := 2ε_K = e^(−4Kb)/(512b⁴)** for the precision in (Δ-H1_K), and
**avg X := Ω⁻¹Σ_(1≤r<R, 1≤|s|<S) w_r w_s X_(r,s)**. Nothing here says anything about the existence of nice numbers.

## 0. Verdict

1. **(Δ-H1_K) and (CT^B_K) are not proved.** The kill criterion of the assignment is met: positivity gives no
   inequality in the direction the chain needs (shown at every large b by a positive-form instance OUTSIDE the class
   of (Δ-H1_K): its n-weight conj 𝔉∘X³ is not a square-digit product, so it refutes only monotonicity for an arbitrary
   weight and does not contradict (Δ-H1_K); and at b = 3 by exact in-class examples of both signs), and the 16-term splitting leaves exactly (Δ-H1_K) again (§§2–3).
2. **The exact sum-of-squares form [P, §1; C: identities checked to 10⁻¹⁵ at four (b, L, D)].** Put F := f·1_J,
   f(n) := 𝔊(⌊n²/q⌋ mod M₂)·𝔉(⌊n³/q⌋ mod M₃). Then avg 𝓑 is **real**, and
   - (SOS1) Ω N₀ · avg 𝓑 = Σ_(1≤r<R) w_r [ S⁻¹ Σ_(t∈ℤ) |Σ_(j<S) F(t+jq+r) F̄(t+jq)|² − |J ∩ (J − r)| ];
   - (SOS2) 2Ω N₀ · avg 𝓑 + Diag = (RS)⁻¹ Σ_(m∈ℤ) ‖G_m‖⁴_(S₄), with G_m := (F(m + i + jq))_(i<R, j<S) and ‖·‖_(S₄) the
     Schatten 4-norm; Diag ∈ [N₀, N₀(R+S−1)] is an explicit constant.

   **The truncation to J(r,s) costs nothing**: J(r,s) is exactly the set where all four corners of F = f·1_J are
   non-zero. The only cost is the missing diagonal (r = 0 or s = 0), which moves avg 𝓑 by at most 1/(S − 1) = b^(−D)(1 + o(1)).
3. **The direction the chain needs [P, §1.3].** avg 𝓑 ≥ −1/(S − 1) always, and b^(−D) ≤ e^(−(4K+1)b) ≪ ε^Δ. So
   (Δ-H1_K) ⟺ **avg 𝓑 ≤ ε^Δ**: an *upper* bound on a sum of squares. The lower bound, the one positivity gives, is free
   and unneeded. Exactly: (Δ-H1_K) ⟺ 𝔐̄ ≤ ε^Δ up to an additive b^(−D), where 𝔐̄ is the mean square of the
   averages of the once-differenced function f(n + r)f̄(n) over S consecutive terms of n + q·ℤ (statement (MS_K), §1.3).
4. **Equivalent single-copy form [P, §1.4].** With θ_m := ‖G_m‖²_op/(RS) (the squared normalised operator norm, i.e.
   the best correlation of f on the rectangle m + [0,R) + q·[0,S) with a rank-one test function a(i)β(j)) and π_m :=
   ‖G_m‖²_HS/(RSN₀): (E^π θ)² ≤ (avg 𝓑 + δ_D)/ρ ≤ E^π θ (ρ, δ_D explicit, ρ → 1, δ_D ≤ 3b^(−D)). So (Δ-H1_K) is implied by
   E^π θ ≤ ε^Δ/ρ and implies E^π θ ≤ (2ε^Δ)^(1/2): **(Δ-H1_K) is, up to squaring the precision, a statement linear in
   f.** This is the one place where the identity of the corners does formal work: it turns the four-linear form into
   a Schatten norm.
5. **Resampling [P, §2].** Theorem D's common translate is an average of the same positive form over translated
   functions: 𝓓 = E_V 𝓑(f_V), f_V(n) := 𝔊(…)𝔉(⌊(n³ + V)/q⌋ mod M₃). Q11's 𝓓♮ and 𝓓^B are not of this kind (their shift
   depends on the base point n). I add the **constant block shift** 𝓓^(B,sh) := E_(t mod H) 𝓑(f_t), f_t with n³ + t·b^(μ+ϖ),
   which is; **Lemma D″**: Theorem D holds for it with 4 replaced by 5, so (CT^(B,sh)_K)(h_b) ⇒ (Δ-H1_K). For these
   forms positivity gives exactly one inequality, the convexity 𝒬(E_t F_t) ≤ E_t 𝒬(F_t): the form of the *resampled
   function* is at most the *resampled form*. The chain needs the opposite kind, the true fibre t = 0 below the fibre
   average, and that is false for positive forms in general: Q11's N4 instance has the same function at the four corners
   (it is f ≡ 1 on J), true avg 𝓑 ≥ 1 − 4/b², resampled forms ≤ e^(−b), at every large b (Proposition 2.4). That instance is outside the
   class of (Δ-H1_K) (its n-weight is not a square-digit product): it refutes monotonicity for an arbitrary weight, not
   (Δ-H1_K).
6. **The 16-term splitting is tautological [P, §3].** For P = the block mean, or P = the average over block shifts,
   the flat block makes Pf small **in L^∞** (‖Pf‖_∞ ≤ ∏_B F, resp. 2(2 + ln H)∏_B F). So all 15 terms with a Pf corner
   are ≤ 4p(1+2p)³ trivially; Theorem D and Lemma D′ are not needed for them. The remaining term is the same form
   evaluated at g = f − Pf, which is outside (Δ-H1_K)'s class (|g| ≤ 1 + p, block factor A_B − EA_B not a digit
   product); (Δ-H1_K) for f is equivalent to the bound for this g up to 9(2 + h_b ln b)e^(−5Kb): the splitting returns
   the problem, for a wider class.
7. **Obstructions, sharpened [P, §4].**
   - **N1, N2, N3 and N4 of Q11 are all the constant function f ≡ 1 on J**, dressed as flat window functions (indicator
     of the attained values; random signs equal to 1 on them; indicator of the attained block values; the weight conj 𝔉∘X³).
     All four have identical corners and are positive-form instances, so positivity escapes none of them.
   - They are also counterexamples to the single-copy statement (|E_J f| = 1). A proof must use a property of the class
     that excludes f ≈ const on J.
   - **N5 does not separate identical from independent corners qualitatively**: (Δ-H1_K) itself implies, through Lemma P,
     the unweighted single-copy bound |E_(I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for every unimodular cube-window product with a flat
     block, the same class N5 reaches from (CT⁴_K). The difference is the precision (e^(−4Kb) versus e^(−Kb)) and the
     weight f_J. Corrected record sentence (referee's §3 (c)) [P for the two implications, J for the last clause]: every proof of
     (Δ-H1_K) proves an unweighted single-copy bound |E_(I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for unimodular cube-window digit
     products with a flat block (Lemma P), and a proof of the four-independent-corner version (CT⁴_K), such as the moment
     route through (SB_dig), would prove an f_J-weighted one at e^(−4Kb); so the identity of the four corners is not
     needed to avoid a single-copy problem, and what it could buy is only precision (the exponent), which we judge not to
     change the kind of problem. In particular the EX.15 dichotomy "use the identity of the corners, or prove such a
     single-copy bound" is vacuous as worded: its second branch is always taken.
8. **Computations [C, §6].** All on ivory, seconds each, pure Python under the IVORY-RULES wrapper.
   - The identities SOS1, SOS2 and Diag, and the Schatten sandwich, hold to relative error ≤ 1.5·10⁻¹⁵, at
     (b, L, D) = (3,5,1), (3,6,1), (5,5,1), (3,7,2).
   - Lemma D″: no violation in 3 runs (b = 3; every block offset; 8 shift pairs; random and quadratic-phase blocks).
     Worst ratio 0.0088 (random families, not adversarial).
   - Exact rational in-class examples at b = 3 (±1 digit products, identical corners, non-constant block function), one
     per sign. At L = 5, block {6}: avg 𝓑 − avg 𝓓^(B,sh) = +310/2187 (≈ +0.142) and −37/243 (≈ −0.152).
     At L = 6: +436/6561 and −503/6561. Both signs occur, at the sampling floor.
9. **Refereed once** (`EX/REFEREE-Q13.md`, his folder `EX/q13-ref/`). **Not checked by the referee** (his §6):
   - Lemma D″ numerically (re-derived, not recomputed);
   - the L = 6 and h = 2 rows of §2.5 (the L = 6 families are now printed there);
   - the unfrozen `mono` runs;
   - the `dsh_bound.py` results;
   - the case (3, 7, 2) of the identities;
   - §2.3's [J] "positivity relates averages to lifts, never a fibre to the fibre average", beyond the translation
     remark;
   - the head of `EX/Q-CT-ADVERSARY.md` and anything in `EX/q12/`.

## 1. The exact positive form

### 1.1 Setting

Fix b ≥ 2, integers μ ≥ 0, R, S ≥ 2, q := b^μ, a finite interval J ⊂ ℤ with N₀ := |J| and any f : J → ℂ with |f| = 1.
Put F := f·1_J on ℤ, Fejér weights w_r = 1 − |r|/R (|r| < R), w_s = 1 − |s|/S (|s| < S), and

    U(r,s) := Σ_(n∈ℤ) F(n) F̄(n+r) F̄(n+sq) F(n+r+sq),
    𝒬 := Σ_(|r|<R, |s|<S) w_r w_s U(r,s),
    G_m := (F(m + i + jq))_(0≤i<R, 0≤j<S) ∈ ℂ^(R×S)  (m ∈ ℤ),
    Z_r(n) := F(n + r) F̄(n).

**The instance.** For the report's setting, f(n) := 𝔊(⌊n²/q⌋ mod M₂)·𝔉(⌊n³/q⌋ mod M₃) on J. Since 𝔉^(c), 𝔊^(c) are 𝔉, 𝔊
at c ∈ {1, 4} and their conjugates at c ∈ {2, 3}, w_(r,s)(n)∏_c 𝔉^(c)(X_c(n)) = f(n) f̄(n+r) f̄(n+u) f(n+r+u). A term of
U(r,s) is non-zero exactly when n, n+r, n+u, n+r+u ∈ J, i.e. n ∈ J(r,s). Hence

    N₀ 𝓑_(r,s) = U(r,s)  (1 ≤ r < R, 1 ≤ |s| < S),                                                     (1.1)

**with no error term**: the truncation to J(r,s) is the extension of f by zero. (The truncations of Lemma R, digits
outside the windows and the bad set 𝔅, are already paid inside (R); (Δ-H1_K) is stated with J(r,s) exactly.)

### 1.2 Theorem 1 [P]

(i) U(−r,s) = U(r,−s) = conj U(r,s); U(0,s) = |J ∩ (J − sq)|; U(r,0) = |J ∩ (J − r)|; U(0,0) = N₀.

(ii) Σ_(1≤r<R, 1≤|s|<S) w_r w_s U(r,s) is real. In the instance, avg 𝓑 is real.

(iii) (SOS1) For every r, Σ_(|s|<S) w_s U(r,s) = S⁻¹ Σ_(t∈ℤ) |Σ_(j<S) Z_r(t + jq)|² ≥ 0.

(iv) (SOS2) 𝒬 = (RS)⁻¹ Σ_(m∈ℤ) ‖G_m G_m^*‖²_HS = (RS)⁻¹ Σ_m ‖G_m‖⁴_(S₄) ≥ 0.

(v) 𝒬 = Diag + 2 Σ_(1≤r<R, 1≤|s|<S) w_r w_s U(r,s), with
    Diag := N₀ + Σ_(0<|s|<S) w_s |J ∩ (J − sq)| + Σ_(0<|r|<R) w_r |J ∩ (J − r)| ∈ [N₀, N₀(R + S − 1)].

*Proof.* (i) Substitute n → n + sq in U(r,−s): the summand becomes F(n+sq)F̄(n+r+sq)F̄(n)F(n+r), the conjugate of the
summand of U(r,s) with all four factors conjugated, i.e. U(r,−s) = conj U(r,s). Substituting n → n + r in U(−r,s) gives
the same. For r = 0 the summand is |F(n)|²|F(n+sq)|² = 1_J(n)1_J(n+sq) since |f| = 1; likewise for s = 0.

(ii) By (i) the terms s and −s are conjugate and carry the same weight. With (1.1), Ω N₀ avg 𝓑 is that sum.

(iii) Z_r(n + sq) Z̄_r(n) = F(n+sq+r)F̄(n+sq)F̄(n+r)F(n), the summand of U(r,s). So Σ_(|s|<S) w_s U(r,s) =
Σ_s w_s Σ_n Z_r(n+sq)Z̄_r(n). Expanding the right side of (iii):
S⁻¹ Σ_t Σ_(j,j′<S) Z_r(t+jq) Z̄_r(t+j′q) = S⁻¹ Σ_(|s|<S) #{(j,j′) : j − j′ = s} Σ_n Z_r(n+sq) Z̄_r(n) (put n = t + j′q),
and #{…} = S − |s| = S w_s. All sums are finite since F has finite support.

(iv) (G_m G_m^*)_(i,i′) = Σ_(j<S) F(m+i+jq) F̄(m+i′+jq). Then
‖G_m G_m^*‖²_HS = Σ_(i,i′<R) Σ_(j,j′<S) F(m+i+jq) F̄(m+i′+jq) F̄(m+i+j′q) F(m+i′+j′q).
With n := m + i + jq, r := i′ − i, s := j′ − j the summand is F(n)F̄(n+r)F̄(n+sq)F(n+r+sq). For fixed (n, r, s) the
number of (m, i, j) with 0 ≤ i, i + r < R, 0 ≤ j, j + s < S is (R − |r|)(S − |s|) = RS w_r w_s. So
Σ_m ‖G_m G_m^*‖²_HS = RS 𝒬. And ‖GG^*‖²_HS = Σσ_k⁴ = ‖G‖⁴_(S₄) (σ_k the singular values).

(v) Split the sum defining 𝒬 into r = s = 0; r = 0 ≠ s; s = 0 ≠ r; r ≠ 0 ≠ s. The first three give Diag by (i). In
the last, by (i), U(−r,s) = conj U(r,s) and U(−r,−s) = U(r,s), so the part with r < 0 is the conjugate of the part
with r > 0, which is real by (ii). The bounds on Diag: each |J ∩ (J − x)| ≤ N₀, Σ_(0<|s|<S) w_s = S − 1,
Σ_(0<|r|<R) w_r = R − 1. □

### 1.3 Consequences: the direction, and the exact restatement (MS) [P]

Ω = Σ_(1≤r<R) w_r · Σ_(1≤|s|<S) w_s = ((R − 1)/2)(S − 1). Put

    𝔐_r := N₀⁻¹ Σ_(t∈ℤ) |S⁻¹ Σ_(j<S) Z_r(t + jq)|²,   𝔐̄ := Σ_(1≤r<R) w_r 𝔐_r / Σ_(1≤r<R) w_r,
    c_D := Σ_(1≤r<R) w_r |J ∩ (J − r)| / ((S − 1) N₀ Σ_(1≤r<R) w_r) ∈ [(1 − R/N₀)/(S − 1), 1/(S − 1)].

**Corollary 1.** (a) avg 𝓑 = (S/(S − 1)) 𝔐̄ − c_D. In particular avg 𝓑 ≥ −1/(S − 1).
(b) Let K > 0 and D ≥ (4K+1)b/ln b, S = b^D. For b ≥ b₀ (b₀ with b^(−D)·2 ≤ ε^Δ, e.g. 2e^(−b) ≤ 1/(512b⁴)):
- |avg 𝓑| ≤ ε^Δ ⟺ avg 𝓑 ≤ ε^Δ;
- 𝔐̄ ≤ (1 − 1/S) ε^Δ ⟹ (Δ-H1_K)-bound for this family ⟹ 𝔐̄ ≤ ε^Δ + 1/S.

*Proof.* (a) By (iii), Σ_(s≠0) w_s U(r,s) = S N₀ 𝔐_r − |J ∩ (J − r)|. Multiply by w_r, sum over 1 ≤ r < R and divide by
Ω N₀ = (S − 1) N₀ Σ_r w_r. Since 𝔐̄ ≥ 0 and c_D ≤ 1/(S − 1), avg 𝓑 ≥ −1/(S − 1).
(b) 1/(S − 1) ≤ 2b^(−D) ≤ 2e^(−(4K+1)b) ≤ ε^Δ, so the lower bound in (a) makes |avg 𝓑| ≤ ε^Δ equivalent to
avg 𝓑 ≤ ε^Δ. With (a), avg 𝓑 ≤ ε^Δ ⟺ 𝔐̄ ≤ ((S−1)/S)(ε^Δ + c_D); insert the two bounds on c_D. □

**So the chain needs an upper bound on a sum of squares** (the brief's guess was right). The inequality that positivity
supplies, avg 𝓑 ≥ −1/(S − 1), is the unneeded one. This is the precise content of "positivity" for (Δ-H1_K).

**The exact restatement (MS_K) [P].** By Corollary 1, (MS_K) ⇒ (Δ-H1_K) at ε^Δ(1 + 2b^(−D)), and (Δ-H1_K) ⇒ (MS_K) at
ε^Δ + b^(−D) = ε^Δ(1 + O(b⁴e^(−b))) (an ADDITIVE loss b^(−D), of relative size ≤ 512b⁴e^(−b)), where (MS_K) reads, for
every block B and every family as in (Δ-H1_K):

    Σ_(1≤r<R) w_r N₀⁻¹ Σ_(t∈ℤ) | S⁻¹ Σ_(j<S) F(t + jb^μ + r) F̄(t + jb^μ) |²  ≤  ε^Δ · Σ_(1≤r<R) w_r.          (MS_K)

That is: the once-differenced window function n ↦ f(n + r)f̄(n) has mean square ≤ ε^Δ after averaging over b^D
consecutive values of the digit block [μ, μ + D) of n (sliding). Along such a progression the window arguments move by
explicit polynomials [P: (t + jq)³ − t³ = q(3t²j + 3tqj² + q²j³)]:

    ⌊(t + jq)³/q⌋ = ⌊t³/q⌋ + 3t²j + 3tq j² + q² j³,   ⌊(t + jq)²/q⌋ = ⌊t²/q⌋ + 2tj + q j²   (exactly).

So (MS_K) is a mean-square statement about correlations 𝔉(x′ + P_(t+r)(j)) 𝔉̄(x + P_t(j)) along the cubic progression
P_t(j) = 3t²j + 3tqj² + q²j³ in ℤ/M₃, of length b^D. This is the setting in which Theorem L's Weyl sums act, and Theorem L
stops at about L/8 heavy factors [L: `Q-CT.md` §6.6, report §4]. I did not get further with it [J].

### 1.4 The Schatten sandwich: (Δ-H1_K) is a single-copy statement up to a square [P]

Let θ_m := ‖G_m‖²_op/(RS) ∈ [0, 1] and π_m := ‖G_m‖²_HS/(RSN₀). Then Σ_m ‖G_m‖²_HS = RS N₀ (each n ∈ J is m + i + jq for
exactly RS triples), so π is a probability on ℤ with π_m ≤ 1/N₀. Put 𝒬̃ := 𝒬/(RSN₀), ρ := RS/((R−1)(S−1)) and
δ_D := Diag/((R−1)(S−1)N₀) ∈ [0, (R+S−1)/((R−1)(S−1))].

**Corollary 2.** avg 𝓑 = ρ𝒬̃ − δ_D and (E^π θ)² ≤ E^π θ² ≤ 𝒬̃ ≤ E^π θ. Hence, with R = S = b^D ≥ 5 (so ρ ≤ 1 + 3b^(−D),
δ_D ≤ 3b^(−D)):
- E^π θ ≤ ε^Δ/ρ ⟹ avg 𝓑 ≤ ε^Δ;
- avg 𝓑 ≤ ε^Δ ⟹ E^π θ ≤ (ε^Δ + 3b^(−D))^(1/2) ≤ (2ε^Δ)^(1/2) (b ≥ b₀).

*Proof.* avg 𝓑 = (𝒬 − Diag)/(2ΩN₀) by Theorem 1 (v) and 2Ω = (R−1)(S−1). For one matrix G with singular values σ₁ ≥
σ₂ ≥ …: σ₁⁴ ≤ Σσ_k⁴ ≤ σ₁²Σσ_k². So by (iv), RS Σ_m θ_m² ≤ 𝒬 ≤ Σ_m θ_m ‖G_m‖²_HS. Dividing by RSN₀ gives
N₀⁻¹Σθ_m² ≤ 𝒬̃ ≤ E^π θ. And E^π θ² = Σ π_m θ_m² ≤ N₀⁻¹Σθ_m², (E^π θ)² ≤ E^π θ² by Cauchy–Schwarz. The constants: for
x := b^D ≥ 5, (x/(x−1))² ≤ 1 + 3/x and (2x−1)/(x−1)² ≤ 3/x. □

**What the referee confirmed (`REFEREE-Q13.md` (a)).** The bilinear statement E^π θ ≤ ε^Δ/ρ is SUFFICIENT for
(Δ-H1_K), hence for H1, with no loss of precision, while E^π θ ≤ (2ε^Δ)^(1/2) is only NECESSARY; (Δ-H1_K) is not
equivalent to a linear statement at one precision.

**Reading.** ‖G_m‖_op/√(RS) = sup over unit a ∈ ℂ^R, β ∈ ℂ^S of |Σ_(i,j) a_i β_j F(m + i + jq)|/√(RS). So (Δ-H1_K) is
sandwiched between two single-copy statements **linear in f**, against rank-one test functions a(i)β(j) on the
rectangles m + [0, b^D) + b^μ·[0, b^D) (i: the lowest D digits of n, j: the digits [μ, μ+D) of n), with coefficients
allowed to depend on m:
- (BL) at mean level ε^Δ (amplitude about e^(−2Kb)) suffices;
- (Δ-H1_K) gives mean level (2ε^Δ)^(1/2) (amplitude about e^(−Kb)).

Here the identity of the corners does formal work: for four different functions the form is
(RS)⁻¹Σ_m tr(G₁G₂^*G₄G₃^*)-type, neither real nor positive, and only bounded by ∏_c ‖G_c‖_(S₄) (Gowers–Cauchy–Schwarz
for the box [R]×[S] at each m). For one function it *is* a Schatten norm. (Remark on `Q-CT.md` §4.3: the box structure
in n exists exactly, for every m, through the Fejér weights. What is missing is a box structure in the window
variable, which Theorem D supplies only for the common translate [J].)

## 2. Positivity and resampling

### 2.1 Which comparison objects are averages of positive forms [P]

For an integer V let f_V(n) := 𝔊(⌊n²/q⌋ mod M₂)·𝔉(⌊(n³ + V)/q⌋ mod M₃) (cube shifted by the constant V, square weight
true), F_V := f_V·1_J, and 𝓑(f_V) the box (1.1) with f_V.
- **𝓓 (Theorem D's common translate) = E_(V mod b^(ℓ₃)) 𝓑(f_V)** for every (r, s). Indeed 𝓓_(r,s) averages over V uniform
  the box with corners ⌊((n + h_c)³ + V)/q⌋, and the summand is f_V(n) f̄_V(n+r) f̄_V(n+u) f_V(n+r+u). So the symmetric
  form of 𝓓 is E_V 𝒬(F_V) ≥ 0.
- **𝓓♮ and 𝓓^B are not written so**: their corner c is (n + h_c)³ + (v − x(n))q, resp. (n + h_c)³ + (t − β(n))b^(μ+ϖ),
  a shift that depends on the base point n, so corner c is not a function of the corner point n + h_c. I did not
  determine whether their symmetric forms are positive; nothing below needs it.
- **The constant block shift.** For a block B = [μ+ϖ, μ+ϖ+h) of cube positions, H := b^h, put
  𝓓^(B,sh)_(r,s) := E_(t∈ℤ/H) 𝓑_(r,s)(f_(t·b^(μ+ϖ))). Its symmetric form is E_t 𝒬(F_t) ≥ 0.

  It differs from Q11's 𝓓^B only by the carry out of the block. Write β(n) := ⌊n³/b^(μ+ϖ)⌋ mod H and
  τ := (β(n) + t) mod H. Then 𝓓^(B,sh) has corner (n+h_c)³ − β(n)b^(μ+ϖ) + τb^(μ+ϖ) + 1[τ < β(n)]·b^(μ+ϖ+h), and 𝓓^B
  has the same without the last term.

### 2.2 Lemma D″ (Theorem D for the constant block shift) [P]

**Lemma D″.** Take the setting of Theorem D (report §3.1: b, μ < ℓ, M = b^(ℓ−μ), r, s, u, h, I of X consecutive integers,
|w| ≤ 1, ϖ, h, H = b^h, 𝔉_c = L_c·A_c·U_c with |L_c|, |U_c| ≤ 1 and E|A_c|² ≤ 1 for c = 2, 3, 4). Put

    𝓓^sh := E_(n∈I) w(n) E_(t∈ℤ/H) ∏_c 𝔉_c^(c)(⌊((n+h_c)³ + t b^(μ+ϖ))/b^μ⌋ mod M).

Then |𝓓^sh| ≤ 5(2 + ln H) Γ_det^(1/2) max_ξ |Â₁(ξ)|, where Γ_det := H³Σ_a p(a)², p the law of
a(n) := (⌊(z(n) + E_c(n))/b^(μ+ϖ)⌋ mod H)_(c=2,3,4) with z(n) := n³ mod b^(μ+ϖ), n uniform on I. Γ_det is Lemma D′'s Γ_Y
for the instance 𝓓^B, so Lemma I and its interior consequence apply to it unchanged.

*Proof.* Fix n. Write z := n³ mod b^(μ+ϖ), β := ⌊n³/b^(μ+ϖ)⌋ mod H, v₁⁰ := ⌊n³/b^(μ+ϖ+h)⌋, so that
n³ = z + β b^(μ+ϖ) + v₁⁰ b^(μ+ϖ+h). For t ∈ [0, H) put τ := (β + t) mod H and γ := 1[β + t ≥ H] = 1[τ < β]. Then

    (n + h_c)³ + t b^(μ+ϖ) = z + E_c(n) + τ b^(μ+ϖ) + (v₁⁰ + γ) b^(μ+ϖ+h),

and since τb^(μ+ϖ) and (v₁⁰ + γ)b^(μ+ϖ+h) are multiples of b^μ,

    ⌊((n+h_c)³ + tb^(μ+ϖ))/b^μ⌋ = ⌊(z + E_c)/b^μ⌋ + b^ϖ τ + b^(ϖ+h)(v₁⁰ + γ).

With a′_c := ⌊(z + E_c)/b^(μ+ϖ)⌋ and a_c := a′_c mod H, corner c therefore has lower part ⌊(z + E_c)/b^μ⌋ mod b^ϖ
(independent of t), block value (τ + a_c) mod H, and upper value v₁⁰ + ⌊a′_c/H⌋ + γ + 1[τ ≥ H − a_c] (when a_c ≠ 0;
reduced mod M/(b^ϖ H) inside U_c). For c = 1, E₁ = 0, so a′₁ = 0 and the block value is τ.

As t runs over ℤ/H, τ runs over ℤ/H bijectively, so E_t = E_τ. The integrand is κ(τ)Π(τ) with
Π(τ) := A₁(τ)A₂^(2)(τ + a₂)A₃^(3)(τ + a₃)A₄(τ + a₄) (indices mod H) and κ the product of the lower and upper factors.
- κ depends on τ only through γ = 1[τ < β] and the three indicators 1[τ ≥ H − a_c]. So it is constant on each of at most
  five intervals partitioning [0, H), and |κ| ≤ 1.
- This is the only change from Step 1 of the report's §3.2: Theorem D has at most four intervals, because there the
  upper value has no γ.
- Step 2 gives |E_τ κΠ| ≤ 5 Σ_ξ ϰ(ξ)|K_ξ(a(n))|, with K_ξ(a) := E_τ e(ξτ/H)Π(τ). The vector a(n) = (a₂, a₃, a₄) depends
  on n only.
- Step 3 (E over a uniform of |K_ξ|² ≤ max|Â₁|²) involves no law.
- Step 4 (Cauchy–Schwarz against the law p of a(n)) gives E_n|K_ξ(a(n))| ≤ Γ_det^(1/2) max|Â₁|.
- Σ_ξ ϰ(ξ) ≤ 2 + ln H.

Lemma I bounds Σp² using only that z, z′ ∈ [0, b^(μ+ϖ)) [L: Lemma D′'s proof, refereed in `REFEREE-Q11.md` §2]. □

**Consequence [P].** In the interior (B ⊂ [1.01L, 1.995L), 1 ≤ h ≤ L/250, H ≥ 156, D ≤ L/10⁴),
|𝓓^(B,sh)_(r,s)| ≤ 925(2 + h ln b)(1 + o(1))∏_B F(φ_j) for unimodular digit products (Corollary D; 5·(13π²/4)^(3/2) ≈ 908 ≤ 925).
Hence, exactly as in Proposition S′ (i):

**(CT^(B,sh)_K)(h_b)** — |avg(𝓑 − 𝓓^(B,sh))| ≤ ε_K for every block B of h_b positions in [1.01L, 1.995L) and every
unimodular family — **implies (Δ-H1_K)** [P]. It is a flatness-free comparison in which both sides are positive forms
(one fibre against the average of H fibres). [C: `EX/q13/dsh_bound.py`, b = 3, (L, h) = (5, 1), (5, 2), (6, 1), D = 1,
every block offset, all 8 shift pairs, random complex families and quadratic-phase blocks: no violation, worst ratio
|𝓓^sh_(r,s)|/bound = 0.0088; random families, not an adversary.]

### 2.3 What positivity gives [P]

𝒬(F)^(1/4) = ((RS)⁻¹Σ_m ‖G_m(F)‖⁴_(S₄))^(1/4) is a seminorm in F (G_m is linear in F, ‖·‖_(S₄) is a norm, and an ℓ⁴-sum
of seminorms is a seminorm). Hence for any family (F_t) and probability on t:

    𝒬(E_t F_t)^(1/4) ≤ E_t 𝒬(F_t)^(1/4) ≤ (E_t 𝒬(F_t))^(1/4).                                         (2.1)

With F_t = f_(t b^(μ+ϖ))1_J this says: **the form of the resampled function is at most the resampled form**
(Theorem D's object). This is the "easy" direction. It is useless here: the resampled function E_t f_t is already
small in L^∞ (§3), so 𝒬̃(E_t F_t) ≤ ‖E_t f_t‖⁴_∞ trivially. In the same way, for a genuine conditional expectation E(·|𝒜) on
a lifted space carrying the box (fibres averaged by independent uniform shifts), the form of the projection is at most
the form of the lift. That would bound the true form only if f were a conditional expectation of a lift whose form is
controlled.

**What the chain needs** (Corollary 1, Proposition S′, §2.2) is the other kind: the true form 𝒬(F_0) (the fibre
V = 0, the actual cubes) at most the fibre average E_V 𝒬(F_V) or E_t 𝒬(F_t), up to ε^Δ. The true f is the restriction of
the lifted function f̃(n, y) := 𝔊(…)𝔉(⌊y/q⌋ mod M₃) to the fibre y = n³. It is not an average of fibres. No symmetry maps
fibres to fibres either:
- The only bijections of ℤ that commute with the box shifts n ↦ n + 1 are the translations n ↦ n + c [P, trivial].
- These move the cube by 3cn² + 3c²n + c³, which is not constant in n.

So positivity relates averages to lifts, never one fibre to the fibre average [J]. The next proposition shows that no
inequality of the needed kind holds for positive forms in general.

### 2.4 Proposition 2: positive-form instances violating the needed direction [P]

**Proposition 2.** For every K > 0 and every prime power b ≥ b₀(K), with D in the range of (CT_K) and J = I_b, there is a
unimodular function f on J with all of the following:
- it has the form f(n) = g(n)·𝔉(⌊n³/q⌋ mod M₃), with 𝔉 a unimodular digit product on the cube window with a flat block B
  of h = ⌈6b/ln b⌉ positions in [1.01L, 1.995L) and ∏_B F ≤ e^(−2b);
- the same f sits at the four corners, so the symmetric form is positive (Theorem 1);
- avg 𝓑(f) ≥ 1 − 4/b², while |avg 𝓓^(B,sh)|, |avg 𝓓^B| and |avg 𝓓| (resampling 𝔉 only, g kept) are ≤ e^(−b).

Here g := conj 𝔉∘X³ is not a square-window digit product.

*Proof.* This is Q11's N4 [L: `Q-CT.md` Lemma N4, refereed in `REFEREE-Q11.md` §3], read as a positive form.
- N4's weight w_(r,s)(n) = conj ∏_c 𝔉^(c)(X_c(n)) equals ∏_c g^(c)(n + h_c) for g := conj 𝔉∘X³ (conjugation pattern
  checked: g, ḡ, ḡ, g gives conj(𝔉(X₁)𝔉̄(X₂)𝔉̄(X₃)𝔉(X₄))).
- So f := g·𝔉∘X³ = |𝔉∘X³|² ≡ 1 on J, and N₀𝓑_(r,s) = |J(r,s)| ≥ N₀(1 − 4/b²) [L: Fact 0 of `Q-CT.md` §6].
- The three resampled objects keep g and resample 𝔉. Theorem D, Lemma D′ and Lemma D″ allow any weight |w| ≤ 1 and give
  ≤ 925(2 + h ln b)(1 + o(1))e^(−2b) ≤ e^(−b) for large b.
- The block is interior and 6b/ln b ≤ L/250 for large b. □

So **positivity together with a unimodular digit product carrying a flat block does not imply "true ≤ resampled + ε"**:
the inequality fails by about 1 at every large b. **This instance lies outside the class (Δ-H1_K) quantifies over**:
its n-weight conj 𝔉∘X³ is not a square-window digit product (property (β) of §4 fails). It does not contradict
(Δ-H1_K), (CT^(B,sh)_K) or H1. What it refutes is monotonicity for an arbitrary n-weight: the principle "for positive
identical-corner forms whose cube part is a flat-block digit product, the true fibre is at most the fibre average
plus ε". Any proof of monotonicity must use (β). The same holds for the full translate with Q11's N2 (𝔊 ≡ 1, 𝔉 a
non-product with small Fourier sup; also f ≡ 1 on J, §4) [L: `Q-CT.md` Lemma N2, refereed].

### 2.5 In-class exact examples at b = 3 [C]

Within the class of (Δ-H1_K)'s families (𝔉, 𝔊 unimodular digit products, here ±1-valued; identical corners; the true
square weight), the sign of avg 𝓑 − avg 𝓓^(B,sh) is not fixed: both directions fail at these sizes. Program
`EX/q13/mono.py` (coordinate ascent over ±1 digit functions; the block function frozen to the non-constant (1, 1, −1)
at each block position; final values recomputed in exact rational arithmetic).
- Analogue: J = [b^(L−1), b^L), D = 1, μ = L − D − 3, ℓ₃ = 2L + 4D, ℓ₂ = L + 4D, R = S = 3, the 8 shift pairs with
  Fejér weights, as in `Q-CT.md` §7.
- Search sizes: 6 restarts (L = 5, h = 1), 4 restarts (h = 2), 3 restarts (L = 6).
- The 𝓓^B column is in double precision.

| b, L | block B (cube positions) | sense | avg 𝓑 (exact) | avg 𝓓^(B,sh) (exact) | difference (exact) | avg 𝓓^B (Q11) |
|---|---|---|---|---|---|---|
| 3, 5 | {6} | max | 98/729 | −16/2187 | **+310/2187 ≈ +0.1417** | +0.0110 |
| 3, 5 | {6} | min | −19/243 | 2/27 | **−37/243 ≈ −0.1523** | +0.0194 |
| 3, 5 | {5, 6} | max | 5/27 | 91/6561 | +1124/6561 ≈ +0.1713 | +0.0002 |
| 3, 5 | {5, 6} | min | −61/729 | 305/6561 | −854/6561 ≈ −0.1302 | +0.0170 |
| 3, 6 | {8} | max | 53/729 | 41/6561 | +436/6561 ≈ +0.0665 | +0.0149 |
| 3, 6 | {8} | min | −34/729 | 197/6561 | −503/6561 ≈ −0.0767 | +0.0183 |

The families of the first two rows (digit functions φ_j(0), φ_j(1), φ_j(2) for cube window positions j = 1, …, 13 and
ψ_j for square window positions j = 1, …, 8; block position 6) are, exactly:
- max: φ = (1,−1,1), (−1,1,1), (−1,1,−1), (−1,1,−1), (−1,−1,1), **(1,1,−1)**, (1,−1,1), (1,−1,−1), (−1,1,1), (−1,−1,−1),
  (1,−1,−1), (−1,−1,−1), (−1,−1,1); ψ = (−1,1,1), (−1,−1,1), (1,1,−1), (1,−1,−1), (−1,−1,1), (1,1,1), (1,1,−1), (−1,−1,1).
- min: φ = (1,1,−1), (−1,−1,−1), (−1,−1,−1), (−1,1,−1), (1,−1,−1), **(1,1,−1)**, (1,1,1), (−1,−1,1), (−1,1,1), (−1,1,1),
  (−1,1,1), (1,−1,1), (−1,−1,−1); ψ = (−1,−1,1), (1,1,−1), (1,−1,1), (1,1,−1), (−1,−1,1), (−1,−1,1), (−1,1,−1), (−1,−1,1).

The families of the two L = 6 rows (cube window positions j = 2, …, 15, block position 8 in bold; square window
positions j = 2, …, 9), from `EX/q13/mono_b3L6_w6h1_max_fz.out` and `…_min_fz.out`, are, exactly:
- max (+436/6561): φ = (1,1,1), (1,1,−1), (1,−1,1), (1,−1,−1), (−1,1,1), (1,−1,1), **(1,1,−1)**, (−1,−1,−1), (−1,1,1),
  (−1,1,1), (1,1,−1), (1,1,1), (−1,1,1), (1,−1,1); ψ = (1,−1,1), (−1,1,1), (1,1,1), (−1,−1,1), (−1,1,1), (−1,1,−1),
  (1,−1,1), (1,1,−1).
- min (−503/6561): φ = (−1,−1,1), (−1,−1,−1), (1,1,−1), (−1,1,−1), (1,1,1), (1,−1,1), **(1,1,−1)**, (−1,1,1), (1,−1,−1),
  (−1,1,−1), (1,1,1), (1,1,−1), (−1,−1,1), (−1,−1,−1); ψ = (1,1,1), (−1,−1,−1), (1,1,1), (1,−1,−1), (1,1,1),
  (−1,−1,−1), (−1,−1,−1), (1,1,−1).

In every run the convexity (2.1) held, with a wide margin; for the first row, 𝒬̃(f) = 0.608, E_t 𝒬̃(f_t) = 0.545 and
𝒬̃(E_t f_t) = 0.076. Unfrozen runs, where the optimiser may choose the block function, give the same picture
(`mono_*[!z].out`, differences from +0.155 to −0.149 at L = 5).

What this shows and does not show [J]:
- At b = 3, N₀ = 162 and 486, these are sampling-floor quantities. The differences shrink from L = 5 to L = 6 by a
  factor of about 2 (N₀ grows by 3), roughly like N₀^(−0.65).
- They say nothing about b → ∞: there, the in-class question is (CT^(B,sh)_K) itself.
- They do show that no principle that holds for every positive digit-product form at every (b, L) yields an inequality
  between the true and the resampled form in either direction with an error below about 0.07 at L = 6. Proposition 2
  is the large-b statement.

## 3. The 16-term splitting [P]

Write 𝓑(f₁, f₂, f₃, f₄) := Ω⁻¹ Σ w_r w_s N₀⁻¹ Σ_(n∈J(r,s)) f₁(n) f̄₂(n+r) f̄₃(n+u) f₄(n+r+u), so avg 𝓑 = 𝓑(f, f, f, f) and
|𝓑(f₁, …, f₄)| ≤ ∏_c ‖f_c‖_∞ (since |J(r,s)| ≤ N₀).

**Two resampling operators.** Let B be the block, A_B(t) := ∏_(i<h) φ_(μ+ϖ+i)(t_i) its block function on ℤ/H.
- **Block mean** P_m: replace each φ_j, j ∈ B, by its mean φ̂_j(0). Then |P_m f| = ∏_B |φ̂_j(0)| ≤ ∏_B F(φ_j).
- **Block-shift average** P_s f := E_(t∈ℤ/H) f_(t b^(μ+ϖ)). By the decomposition in the proof of Lemma D″ (with h_c = 0),
  P_s f(n) = 𝔊(…)·(lower factors)·[U(v₁⁰)·H⁻¹Σ_(τ≥β) A_B(τ) + U(v₁⁰ + 1)·H⁻¹Σ_(τ<β) A_B(τ)]. Each partial sum
  satisfies |H⁻¹Σ_(τ∈I) A_B(τ)| = |Σ_ξ Â_B(ξ)·conj(1̂_I(ξ))| ≤ (2 + ln H) max|Â_B| ≤ (2 + ln H)∏_B F (Step 2 of Theorem D;
  Corollary D). So ‖P_s f‖_∞ ≤ 2(2 + ln H)∏_B F.

**Lemma T.** Let P ∈ {P_m, P_s}, p := ‖Pf‖_∞ and g := f − Pf. Then |avg 𝓑(f) − 𝓑(g, g, g, g)| ≤ (1 + 2p)⁴ − (1 + p)⁴ ≤ 4p(1 + 2p)³.
For a family as in (Δ-H1_K), p ≤ 2(2 + ln H)e^(−5Kb), so the difference is ≤ 9(2 + h_b ln b)e^(−5Kb) ≪ ε^Δ.

*Proof.* Expand 𝓑 multilinearly in f = Pf + g at each corner (conjugation is additive). The 15 terms with k ≥ 1 corners
Pf are each ≤ p^k (1 + p)^(4−k), and Σ_(k≥1) C(4,k) p^k (1+p)^(4−k) = (1 + 2p)⁴ − (1 + p)⁴ ≤ 4p(1+2p)³ by the mean
value theorem. □

**What the splitting does and does not do [P].**
- Theorem D and Lemma D′ are **not needed** for the 15 terms: the flat block makes Pf small in L^∞, the strongest norm,
  and the trivial bound p is better than Theorem D's 740(2 + h ln b)∏F.
- The remaining term is 𝓑(g, g, g, g) with g = f − Pf, the same function at all four corners. It is the same form
  evaluated at g, which is **outside (Δ-H1_K)'s class**: |g| ≤ 1 + p (g is not unimodular) and its block factor
  A_B − EA_B is not a digit product. For P_m:
  - g = 𝔊∘X²·∏_(j∉B)φ_j·(A_B − E A_B)∘(block digits), a box of one function;
  - its block function A′ := A_B − EA_B has Â′(ξ) = Â_B(ξ) for ξ ≠ 0 and Â′(0) = 0, and E|A′|² ≤ 1;
  - Theorem D, Lemma D′ and Lemma D″ apply to it with the same bound, and (Δ-H1_K) for f is equivalent, up to
    9(2 + h_b ln b)e^(−5Kb), to the same bound for g.
- So the splitting returns the same problem for a wider class: (Δ-H1_K) for f is equivalent to the bound for g up to
  9(2 + h_b ln b)e^(−5Kb). **The remaining term is small for no reason other than the (Δ-H1_K)-type bound itself**; the flat block enters only as the Fourier sup of A′, which is the hypothesis of
  (Δ-H1_K).
- For Q11's 𝓓♮ and 𝓓^B there is no 16-term splitting at all. The resampling is coherent across the corners (one
  base point), so 𝓑 − 𝓓^B is not 𝓑 evaluated at f and at a function Pf.

## 4. The obstructions: what each step escapes [P, except where marked]

**Observation [P].** Q11's counterexamples N1, N2, N3 and N4 are all **the constant function f ≡ 1 on J**:
- N1: 𝔉 = 1_(V₀), and X³(n) ∈ V₀ for every n ∈ J (V₀ is the set of attained window values);
- N2: g = 1 on V₀;
- N3: 1_S(x|_P), with S the set of attained block values;
- N4: f = |𝔉∘X³|² (§2.4).

In each, (𝔊, 𝔉) is chosen so that the window function is flat or a flat-block product as a function on ℤ/M₃, while its
composition with the actual cubes is 1. Consequently:
- all four are identical-corner, positive-form instances: positivity (Theorem 1) holds in them and escapes none of them;
- all four violate the single-copy statement too (|E_J f| = 1). They exclude arguments whose hypotheses do not rule out
  "f ≈ const on J". By Lemma P, (Δ-H1_K) implies a single-copy bound on I_b, so any proof of it must use such a
  property of the class.

**N5 against (Δ-H1_K) [P].**
- Q11's N5: (CT⁴_K) ⇒ |E_J f_J 𝔉(X³(n)) − (E f_J)E𝔉| ≤ e^(−4Kb)b^(−10)/2 for every cube-window product.
- Lemma P with (Δ-H1_K), taking ψ ≡ 1 and trivial factors outside the window [L: Lemma P, refereed in `REFEREE-Q11.md`
  §1]: (Δ-H1_K) ⇒ |E_(n∈I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for every unimodular cube-window product with a flat block.
- So the identical-corner statement also implies a single-copy bound of the O1/O2 kind, unweighted. The difference from
  N5 is precision, e^(−Kb) against e^(−4Kb), not kind.
- **Corrected record sentence (referee, `REFEREE-Q13.md` §3 (c)) [P for the two implications, J for the last clause]:**
  Every proof of (Δ-H1_K) proves an unweighted single-copy bound |E_(I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for unimodular
  cube-window digit products with a flat block (Lemma P), and a proof of the four-independent-corner version (CT⁴_K),
  such as the moment route through (SB_dig), would prove an f_J-weighted one at e^(−4Kb); so the identity of the four
  corners is not needed to avoid a single-copy problem, and what it could buy is only precision (the exponent), which
  we judge not to change the kind of problem.
- Hence the EX.15 judgement "a proof must use that the four corners carry the same function, or prove such a
  single-copy bound" is **vacuous as worded**: its second branch is always taken, since (Δ-H1_K) implies H1, itself a
  single-copy statement. It is not false; it says nothing.

**Table.** (α) 𝔉 is a unimodular digit product (one digit per factor) with a flat block; (β) the n-weight is
𝔊(⌊n²/q⌋ mod M₂) with 𝔊 a square-window digit product; (γ) the four corners carry the same function in the pattern
f, f̄, f̄, f.

| instance | (α) | (β) | (γ) | f on J | fails |
|---|---|---|---|---|---|
| N1 (indicator of attained values) | no | yes (𝔊 ≡ 1) | yes | ≡ 1 | (CT), single copy |
| N2 (random signs, flat) | no (not a product) | yes | yes | ≡ 1 | (CT), single copy |
| N3 (one block of ≥ L digits) | no (block factor) | yes | yes | ≡ 1 | (CT), single copy |
| N4 (weight conj 𝔉∘X³) | yes | no | yes | ≡ 1 | (CT), (Δ-H1) analogue, single copy |
| N5 (independent corners) | yes | yes | no | — | not a counterexample: an implication to a single copy at e^(−4Kb) |

So (α) + (γ) is not enough (N4), and (β) + (γ) is not enough (N1, N2) [P]. Whether (α) + (β) without (γ) is enough is
open; N5 only shows that it would give more [J].

**Which obstruction each step escapes.**

| step | uses | escapes | does not escape, and why |
|---|---|---|---|
| Theorem 1 (SOS1, SOS2, reality) | (γ) and the product (Fejér) weights | N5: with four different functions the form is not real and not positive | N1–N4: all satisfy (γ) |
| Corollary 1 (direction, MS) | (γ) | — | it is an equivalence; the needed direction is the hard one |
| Corollary 2 (Schatten, BL) | (γ) | N5 has no analogue: BL is linear in f | N1–N4: f ≡ 1 gives θ_m = 1 at every interior m |
| §2 (convexity, Lemma D″) | (γ); Lemma D″ uses (α) for the flat block | — | Proposition 2 (N4) satisfies (α) and (γ), and the needed inequality fails by ≈ 1 |
| §3 (16 terms) | (α) (to define P) and (γ) | — | the remaining term is the same bound for g = f − Pf, a wider class |

## 5. Stopping point, narrowest statement, dead-end paragraph

**The sharpest true statements here [P].**
1. Theorem 1 and Corollaries 1 and 2: avg 𝓑 is real; (Δ-H1_K) is exactly the upper bound (MS_K) on a mean square of short
   averages of f(n + r)f̄(n) along n + b^μ·[0, b^D). It is sandwiched between the single-copy bilinear statements
   E^π θ ≤ ε^Δ/ρ (sufficient) and E^π θ ≤ (2ε^Δ)^(1/2) (necessary). In one sentence: the bilinear bound E^π θ ≤ ε^Δ/ρ
   suffices for H1 with no loss, while E^π θ ≤ (2ε^Δ)^(1/2) is only necessary.
2. Lemma D″ and the sufficiency of (CT^(B,sh)_K)(h_b): a block comparison in which both sides are positive forms.
3. Proposition 2: positivity, a digit-product cube function with a flat block, and identical corners do not imply the
   needed inequality (true ≤ resampled + ε) at any large b, when the n-weight is arbitrary (its instance is outside
   the class of (Δ-H1_K); it does not contradict (Δ-H1_K)).
4. Lemma T: the 16-term splitting with either block-killing P is an equivalence, up to 9(2 + h_b ln b)e^(−5Kb), of
   (Δ-H1_K) for f with the same bound for g = f − Pf, a function outside the class (not unimodular, block factor not a
   digit product).
5. §4: every proved obstruction N1–N4 is f ≡ 1 on J. Every route to (Δ-H1_K) proves a single-copy bound (Lemma P); N5's
   differs only in precision (exponent) and the weight f_J, and the EX.15 dichotomy is vacuous as worded.

**Exact stopping point.** Positivity converts (Δ-H1_K) into an upper bound for a sum of squares ((MS_K), or the
Schatten form), and stops there. It supplies only the lower bound and convexity (2.1). The needed inequality compares
one fibre (the true cubes) with the fibre average that Theorem D controls. For positive forms this comparison is false
in general (Proposition 2, at every large b, for an arbitrary n-weight; §2.5 in-class at b = 3, both signs). So what remains is an upper bound
that must come from arithmetic, not from positivity.

**The narrowest open statement.** I have nothing narrower than Q11's (Δ-H1_K) (`Q-CT.md` §8, all quantifiers there) [J].
Its exact sum-of-squares form, equivalent up to the precision losses stated below (Corollary 1), is:

> **(MS_K), K > 2.53 fixed.** There is b₀ such that for every prime power b ≥ b₀ with b mod 5 ≠ 1 and b mod 4 ≠ 3, with
> L, D, μ, ℓ₃, ℓ₂, M₃, M₂, R = S = b^D, w_r, J = I_b, N₀, h_b as in `Q-CT.md` §8, for every block B of h_b consecutive
> integers with B ⊂ [1.01L, 1.995L) and all unimodular φ_j (μ ≤ j < ℓ₃), ψ_j (μ ≤ j < ℓ₂) with ∏_(j∈B) F(φ_j) ≤ e^(−5Kb),
> with f(n) := ∏_(0≤i<ℓ₂−μ) ψ_(μ+i)(d_i(⌊n²/b^μ⌋)) · ∏_(0≤i<ℓ₃−μ) φ_(μ+i)(d_i(⌊n³/b^μ⌋)) for n ∈ J and f := 0 off J:
>
>     Σ_(1≤r<R) w_r · N₀⁻¹ Σ_(t∈ℤ) | b^(−D) Σ_(0≤j<b^D) f(t + j b^μ + r) · conj f(t + j b^μ) |²  ≤  (e^(−4Kb)/(512 b⁴)) · Σ_(1≤r<R) w_r.

(MS_K) ⇒ (Δ-H1_K) with ε^Δ replaced by ε^Δ(1 + 2b^(−D)), and (Δ-H1_K) ⇒ (MS_K) with ε^Δ replaced by ε^Δ + b^(−D)
(Corollary 1). The first loss is a factor 1 + 2b^(−D); the second is an additive b^(−D), of relative size
≤ 512b⁴e^(−b) against ε^Δ, i.e. ε^Δ + b^(−D) = ε^Δ(1 + O(b⁴e^(−b))). Both are immaterial for large b. Its flatness-free core in positive form is
(CT^(B,sh)_K)(h_b) (§2.2).

**Dead-end paragraph (kill criterion of the assignment).**
- Positivity gives no inequality in the needed direction. Shown by Proposition 2 at every large b (an identical-corner,
  digit-product, flat-block instance with true form ≈ 1 and every resampled form ≤ e^(−b); it lies outside the class
  of (Δ-H1_K), since its weight is not a square-digit product, so it refutes only the positivity-plus-(α)(γ)
  principle, not (Δ-H1_K)) and by exact in-class
  examples at b = 3 with both signs (±0.14 at L = 5).
- The 16-term splitting leaves the same bound at g = f − Pf (Lemma T), the problem again for a wider class.
- What positivity does yield is an exact reformulation, (MS_K) and the Schatten sandwich. It uses the identity of the
  corners and turns the problem into an upper bound for a mean square, or, up to squaring the precision, into a linear
  single-copy statement against rank-one test functions on digit rectangles of n.
- Any further progress needs an arithmetic upper bound. In the form (MS_K), that is cancellation in
  E_j 𝔉(x′ + P_(t+r)(j)) 𝔉̄(x + P_t(j)) along the cubic progressions P_t(j) = 3t²j + 3tqj² + q²j³ of length b^D in ℤ/M₃.
  With hundreds of heavy factors, that is the open Weyl-sum problem that stops Theorem L [J].
- By the brief's criterion this line is at a dead end.

## 6. Computations [C]

All programs are mine, in `EX/q13/`, pure Python (ivory has no numpy). Each was run on ivory under
`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 250–300 python3 -I …'`, one process at a time, after reading
the load (0.16–1.29). The longest run took 23 s.
- `corners.py`: library (box U(r,s), avg 𝓑 exact or float, 𝒬 directly, by SOS1 and by Schatten via ‖GG^*‖²_HS; θ_m by
  power iteration on GG^*; Diag; avg 𝓓^(B,sh); Q11's avg 𝓓^B from its definition).
- `check_ident.py` → `check_ident.out` (19:10:31–19:10:46 UTC): two random complex unimodular families at each of
  (b, L, D) = (3,5,1), (3,6,1), (5,5,1), (3,7,2). Results:
  - |𝒬_sym − 𝒬_Schatten|/𝒬 ≤ 1.5·10⁻¹⁵;
  - |𝒬_sym − (Diag + 2ΩN₀ avg 𝓑)|/𝒬 ≤ 8.8·10⁻¹⁶;
  - the SOS1 relation is exact to 1.5·10⁻¹⁶;
  - |Im avg 𝓑| ≤ 7.6·10⁻¹⁸;
  - the sandwich N₀⁻¹Σθ² ≤ 𝒬̃ ≤ E^πθ held in all 8 cases (e.g. 0.099 ≤ 0.205 ≤ 0.311 at (3,7,2)).
- `dsh_bound.py` → `dsh_3_5_1_1_1.out`, `dsh_3_5_1_2_2.out`, `dsh_3_6_1_1_3.out` (19:16:06–19:16:12 UTC): Lemma D″ per
  shift pair, every block offset, two families per offset (random complex; quadratic phase e(d²/3) on the block), Γ_det
  from the exact law. 0 violations; worst ratios 0.0088, 0.0016, 0.0048.
- `mono.py` → `mono_b3L5_w5h1_{max,min}[_fz].out`, `mono_b3L5_w4h2_{max,min}[_fz].out`, `mono_b3L6_w6h1_{max,min}[_fz].out`
  (19:11:22–19:15:45 UTC): §2.5. Exact values in rational arithmetic (`fractions`); 𝓓^B in double precision.
  Block offsets w = 5 (cube position 6), w = 4 with h = 2 (positions 5, 6) at L = 5 and w = 6 (position 8) at L = 6.
  The first unfrozen run (`mono_b3L5_w5h1_max.out` with 2 restarts) was overwritten by the 6-restart run of the same
  name.

## 7. Used / proved here / taken from where

| item | status | source |
|---|---|---|
| Theorem 1, Corollaries 1, 2, (MS_K), the polynomial identity of §1.3 | proved here [P] | — |
| (2.1) convexity; translations are the only shift-commuting bijections | proved here [P] | — |
| Lemma D″, (CT^(B,sh)_K) ⇒ (Δ-H1_K) | proved here [P], using Theorem D Steps 2–4, Corollary D, Lemma I | [L] report §3, refereed once (`REFEREE-Q10.md`); Lemma D′ refereed (`REFEREE-Q11.md` §2) |
| Proposition 2 | proved here [P] from Lemma N4 and Fact 0 | [L] `Q-CT.md` §6, refereed (`REFEREE-Q11.md` §3) |
| Lemma T and the reading of the splitting | proved here [P] | Step 2 of Theorem D for the partial sums |
| §4 observation (N1–N4 are f ≡ 1 on J) and the N5 comparison | proved here [P] by inspection of Q11's lemmas and Lemma P | [L] `Q-CT.md` §§2.1, 6, refereed |
| Proposition S′, Lemma P, (Δ-H1_K) | used | [L] `Q-CT.md` §§2, 8, refereed |
| "positivity relates averages to lifts, never a fibre to the fibre average"; the Weyl-sum stopping point; "nothing narrower" | judgement [J] | — |

## 8. Files, rules, state

- **Report:** `EX/Q-CORNERS.md` (this file). **Programs and outputs:** `EX/q13/` (`corners.py`, `check_ident.py`,
  `dsh_bound.py`, `mono.py`, `*.out`; a `__pycache__` directory made by the imports).
- **ivory:** only the Python runs listed in §6, each seconds long, one at a time, under the wrapper, load read before
  each (≤ 1.29). Nothing under /tmp or /dev/shm. No compiler.
- **M4, eventeo:** not used. No hold file was created.
- **Rules:** no subagents; nothing sent, posted or pushed; other agents' files only read (`EX/Q-CT.md`, `EX/REFEREE-Q11.md`,
  `EX/Q-CUBES-TWOSIDED.md`, brief 3 of line EX (not published), the head of `EX/Q-CT-ADVERSARY.md`); no model name in any file.
- **State:** see the closing line, written from `date -u` and `ps` in the same call.

**State at 2026-12-23 19:21:51 UTC (`date -u`, same call):** `ps -o pid,ni,etimes,cmd -u $USER` lists 0 processes of mine (no `corners.py`, `mono.py`, `dsh_bound.py`, `check_ident.py`); nothing of mine runs on ivory, and nothing was started on the M4 or eventeo.
