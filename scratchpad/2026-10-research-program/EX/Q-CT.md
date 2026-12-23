refereed once on 2026-12-23 (`EX/REFEREE-Q11.md`); repairs applied 2026-12-23 19:00 UTC

# Q11: the comparison (CT_K): the weakest sufficient form, four routes to their stopping points, and what a proof must use

Written 2026-12-23 (started 18:21 UTC, finished 18:51 UTC) by an agent of this program (assignment Q11 of brief 3 of line EX (not published)),
alone. Folder `EX/q11/`, M4 folder `~/claude/ex-q11/`. Labels: **[P]** proved here (complete proof in this file);
**[C]** computed (program, command, range); **[J]** judgement; **[L]** taken from elsewhere and not re-proved here (for
results of our record the place and its referee status are given). "The report" is `EX/Q-CUBES-TWOSIDED.md` as repaired
(first line: "repairs applied 2026-12-23 18:23 UTC"); its numbering and notation are used throughout (μ, ℓ₃, ℓ₂, M₃, M₂,
R = S₀ = b^D, h = (h₁,…,h₄) = (0, r, u, r + u), u = s b^μ, 𝔉^(c), w_r, w_s, Ω, J(r,s), 𝓑_(r,s), 𝓓_(r,s), E_c(n) :=
(n + h_c)³ − n³). Nothing here says anything about the existence of nice numbers.

## 0. Verdict

1. **(CT_K) is not proved.** Every route of the brief stops at a statement equivalent to (CT_K) or stronger (§§3–6).
   The kill criterion of the brief is met for "prove (CT_K)", with the sharpenings below.
2. **The weakest sufficient statement [P] (§2).** H1 follows, through Lemma R and a block version of Theorem D, from
   the differenced statement **(Δ-H1_K)** of §2.5. It needs, for one K > 2.53 and only for the interval J = I_b:
   - unimodular window digit functions only (Lemma U, §2.2);
   - only families with one flat block B ⊂ [1.01L, 1.995L) of h_b = ⌈50Kb/(c\* ln ln b)⌉ = o(b) positions;
   - precision e^(−4Kb)/(512 b⁴) on the twice-differenced average, which is b⁶/256 times weaker than the report's
     e^(−4Kb) b^(−10)/2 (§2.1, re-derived from (R)).

   (Δ-H1_K) is implied by (CT_K), by the base-point comparison (CT♮_K) (only the window digits of the base point are
   resampled, the carry from below μ is the true one) and by the block comparison (CT^B_K) (only h_b base digits are
   resampled) (Lemma D′, Proposition S′, §2.3–2.5). **(CT^B_K) is the narrowest flatness-free comparison I can show
   sufficient, and (Δ-H1_K) the narrowest statement in this chain [J]** (§8). (Δ-H1_K) is sufficient for H1; nobody
   shows that it follows from H1 (the referee's remark, `EX/REFEREE-Q11.md`).
3. **Route (a), carries [P] (§3).** The premise of the brief's route (a) is false. 𝓑 − 𝓓 splits exactly into:
   - a base-point part 𝓑 − 𝓓♮, which involves no carry at all;
   - a carry part 𝓓♮ − 𝓓, which comes from one bit κ(n) shared by corners 2 and 4.

   The carry event has density about 1/2, not small. A measure bound alone gives |carry part from positions < μ − m₀| ≤
   2b^(−m₀), exactly (Lemma C2), so it disposes of every position below μ − ⌈(4Kb + 4 ln b + 9)/ln b⌉ and of none
   above. The carry part is not needed at all (Proposition S′ (i)). Route (a) therefore stops at (CT♮_K), which is (CT_K)
   without its carry part.
4. **Route (b), hybrids (§4).** Position by position: (CT^B_K) follows from a single-digit decorrelation (SD) at
   precision e^(−4Kb)/(1024 b⁴ h_b) [P], and (SD) is formally stronger than (CT^B_K). Corner by corner: the steps
   reproduce 𝓑 itself when |E𝔉| is small [P], and Gowers–Cauchy–Schwarz needs a box structure that the cube
   configuration does not have [J]. Stops at (SD).
5. **Route (c), transfer operator (§5).** 𝓑 and 𝓓♮ are products of 8×8 digit matrices: at the actual digits of the base
   point, respectively at their average [P]. (CT♮_K) says exactly that the two products agree on average. No contraction
   statement can give it [J]: with φ ≡ 1 on all but one position the averaged matrices are stochastic and do not
   contract [P], yet the comparison is expected to hold there, by a Weyl-sum fact (proved for 𝓑 − 𝓓 by Theorem L, not
   for 𝓑 − 𝓓♮; repair 4 of `EX/REFEREE-Q11.md`). What is needed is a mixing property of the
   digit sequence of the cube window, which is (CT♮_K) restated [J]. Stops at a restatement.
6. **Route (d), the referee's counterexample class [P] (§6).** Five exclusions, all proved here (N1 re-checks the
   report's deterministic version):
   - **N1** (the report's indicator, re-checked);
   - **N2** (the referee's random-sign sketch, written out in full): there is g = ±1 on ℤ/M₃, 1 on the attained window
     values, with ‖ĝ‖_∞ ≤ b^(−5D−3) + 2(ln(8M₃)/M₃)^(1/2) and |avg(𝓑 − 𝓓)| ≥ 1 − 4/b² − 13b^(−2D−1). No flatness
     hypothesis on the whole window function rescues (CT).
   - **N3**: (CT) fails for block products with one block of L consecutive window positions, |avg(𝓑 − 𝓓)| ≥ (1 − 4/b²)/b,
     and for L + j positions ≥ (1 − 4/b²)(1 − b^(−j)). A proof must use that every factor sees fewer than L consecutive
     digits.
   - **N4**: (CT) fails, by 1 − 4/b² − e^(−b), for a unimodular digit product with a flat block when the square weight is
     replaced by an arbitrary unimodular weight. A proof must use more about the weight than |w| ≤ 1. In particular no
     argument that bounds E_n|·| works.
   - **N5**: (CT) with four *independent* corner products (the lead's (60), and everything (SB_dig) gives) implies an
     undifferenced single-copy statement along cubes for every product on the window, with all L + 5D + 3 window
     positions heavy. It implies an f_J-weighted single-copy bound on intervals, at precision e^(−4Kb), for every window
     product with a flat block, of the kind of O1/O2 of `Q-CUBES.md` (which are stated on A_b without weight) [P for the
     implication, J for "as hard as O1/O2"]. (SB_dig) ⇒ (CT⁴_K), so (SB_dig) is at least as strong as this f_J-weighted
     single-copy statement [P]. A proof of (CT_K) that does not also give such a bound must use that the four corners
     carry the same function [J].

   The properties a proof must use are therefore: digit products with factors on fewer than L consecutive digits (N1–N3);
   the identity of the four corner functions (N5, [J]); more about the square weight than |w| ≤ 1 (N4); more than ℓ² ((61)).
   Per-digit factorisation is used by every tool in the record. The weight's structure is used by Theorem L (its ℓ¹
   mass) and by the moment route (as tensor coordinates), not by Theorem D. **The identity of the corners is used by no
   tool in our record**: Theorem D, Theorem L and the moment route all hold for four independent corner functions
   [P, §6.6]. I found no way to use it [J].
7. **Computations [C] (§7).** Lemma D′ was tested exactly at b ∈ {3, 5, 7}, L ≤ 7, D = 1, h ∈ {1, 2}, every block
   position and 72 shift pairs at b = 7: the bound held everywhere, worst ratio 0.082. The base-point part dominates
   the carry part in random families by a factor of about 10² (worst carry part 0.0002). In the structured family
   (flat block, all else 1) the two are comparable at the two lowest window positions only. N2 was checked at b = 2, 3.
8. **Not checked by anyone:** everything labelled [P] here (first writing).

## 1. (CT_K) as the repaired report states it

**(CT_K) [open; the report §5.1].** Fix K > 0. There are b₀ and a choice D = D(b) with (4K+1)b/ln b ≤ D ≤ L/10⁴ such
that the following holds for every prime power b ≥ b₀, L = ⌈b/5⌉, and every interval J ⊂ [b^(L−1), b^L) with
|J| ≥ b^(L−1)/2. For every family of window digit functions φ_j (μ ≤ j < ℓ₃) and ψ_j (μ ≤ j < ℓ₂) with |φ_j|, |ψ_j| ≤ 1,
with 𝔉(x) = ∏_(i<ℓ₃−μ) φ_(μ+i)(d_i(x)) on ℤ/M₃, 𝔊 likewise on ℤ/M₂, the weight w_(r,s)(n) = ∏_c 𝔊^(c)(⌊(n+h_c)²/b^μ⌋ mod M₂),
and

- 𝓑_(r,s) = N₀⁻¹ Σ_(n∈J(r,s)) w_(r,s)(n) ∏_c 𝔉^(c)(⌊(n+h_c)³/b^μ⌋ mod M₃),
- 𝓓_(r,s) = N₀⁻¹ Σ_(n∈J(r,s)) w_(r,s)(n) E_(V mod b^(ℓ₃)) ∏_c 𝔉^(c)(⌊((n+h_c)³ + V)/b^μ⌋ mod M₃),

one has |Ω⁻¹ Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s (𝓑_(r,s) − 𝓓_(r,s))| ≤ e^(−4Kb) b^(−10)/2.

**Proposition S [L: the report §5.1, refereed once in `EX/REFEREE-Q10.md` §4].** (CT_K) with K > 2.53 implies H1 of
`CONDITIONAL.md` §2.

## 2. The weakest variant I can show sufficient

### 2.1 The precision the proof of Proposition S really uses [P]

**Lemma P.** Let K > 0, b ≥ 80, and assume the hypotheses of Lemma R (L ≥ 8·10⁴, 8 ≤ D ≤ L/10⁴), with moreover
D ≥ (4K+1)b/ln b. Let Φ be an instance of Lemma R (unimodular factors
outside the windows, twist e(θn)) on an interval J. If 𝓛 := |Ω⁻¹ Σ w_r w_s 𝓑_(r,s)| ≤ e^(−4Kb)/(512 b⁴), then
|E_(n∈J)Φ(n)| ≤ e^(−Kb)/(2b). Hence, for n uniform on a class mod b − 1 inside J, |E Φ₀| ≤ e^(−Kb).

*Proof.* (R) gives |E_JΦ|² ≤ 2b^(−D) + 2√2(b^(−D) + 𝓛)^(1/2) + 24b^(5−3D) [L: Lemma R, refereed once]. Here
b^(−D) ≤ e^(−(4K+1)b), and (x + y)^(1/2) ≤ x^(1/2) + y^(1/2). With 𝓛 ≤ e^(−4Kb)/(512b⁴):
- 2√2·𝓛^(1/2) ≤ 2√2·e^(−2Kb)/(16√2·b²) = e^(−2Kb)/(8b²);
- the rest is ≤ 2e^(−(4K+1)b) + 2√2 e^(−(2K+1/2)b) + 24b⁵e^(−3(4K+1)b) ≤ e^(−2Kb)·e^(−b/2)(2 + 2√2 + 24b⁵), and this is
  ≤ e^(−2Kb)/(8b²) as soon as 8b²(4.83 + 24b⁵) ≤ e^(b/2), which holds for b ≥ 80 (at b = 80: 4.0·10¹⁵ ≤ 2.4·10¹⁷).

So |E_JΦ|² ≤ e^(−2Kb)/(4b²). The twist does not enter 𝓛 (Lemma R's proof: e(θr)e(−θr) = 1), so the bound holds for every
θ, and the class statement of Lemma R gives |EΦ₀| ≤ 2(b − 1)e^(−Kb)/(2b) < e^(−Kb). □

In Proposition S, 𝓛 ≤ |avg 𝓓| + |avg(𝓑 − 𝓓)| and |avg 𝓓| ≤ max_(r,s)|𝓓_(r,s)| ≤ 740(2 + h ln b)(1 + o(1))∏_B F(φ_j) ≤
e^(−4Kb)/(1024b⁴) once ∏_B F ≤ e^(−5Kb) [L: Corollary D, Lemma I, refereed once]. **So the precision (CT_K) needs is
e^(−4Kb)/(1024 b⁴).** The report's e^(−4Kb)b^(−10)/2 is stronger than needed by the factor b⁶/512; the difference is
immaterial for every argument below.

**Only J = I_b is needed [P, by inspection].** H1 averages over A_b, a union of classes mod b − 1 inside the interval
I_b. Proposition S applies Lemma R's class statement with J = I_b and nothing else. So the quantifier "every interval
J" in (CT_K) may be replaced by "J = I_b" (|I_b| ≥ b^(L−1)/2 [L: `Q-CUBES.md` §1]).

### 2.2 Unimodular window functions suffice (Lemma U) [P]

**Lemma U.** Let c\* > 0, η_b ∈ (0, 1] and K < K′. Suppose that for all large b, every instance of H1 (`CONDITIONAL.md`
§2) in which **every** factor φ_j is unimodular, with constants c\*/2 and η′_b := η_b + b^(−1/4), has
|E_(A_b) ∏| ≤ e^(−K′b). Then H1 holds with c\*, η_b and K for all large b.

*Proof.* Let A(φ) := E_(n∈A_b) ∏_j φ_j(d_j(n², n³)). For each n the product uses one value of each φ_j, so A is
affine in each single value φ_j(d).
- *Positions outside 𝒥.* An affine function of one complex variable has its largest modulus on the closed unit disc
  on the circle. Replacing the values one at a time therefore gives unimodular φ_j (j ∉ 𝒥) with |A| not smaller. The
  factors at 𝒥 are untouched, so this is still an H1 instance.
- *Positions in 𝒥 (random rounding).* For j ∈ 𝒥 and each d write φ_j(d) = ρ ω with ρ ∈ [0, 1], |ω| = 1 (ω := 1 if
  ρ = 0), α := arccos ρ ∈ [0, π/2], and put ψ_j(d) := ω e^(iσα) with independent uniform signs σ = σ_(j,d) ∈ {±1}.
  Then |ψ_j(d)| = 1 and E ψ_j(d) = ω cos α = φ_j(d). A is affine in each value and the values are independent, so
  E_σ A(ψ) = A(φ), hence |A(φ)| ≤ E_σ|A(ψ)|.
- *ψ_j stays flat.* ψ_j(d) − φ_j(d) = iσω sin α =: iσ c_d with |c_d| ≤ 1. For real β put
  Y(β) := b⁻¹Σ_d (ψ_j(d) − φ_j(d)) e(βd). Re Y(β) and Im Y(β) are sums of independent terms ±(real number of modulus
  ≤ 1/b), so by Hoeffding P(|Re Y(β)| ≥ t) ≤ 2e^(−t²b/2), the same for Im, and P(|Y(β)| ≥ √2 t) ≤ 4e^(−t²b/2).
  - |Y(β) − Y(β′)| ≤ b⁻¹Σ_(d<b) 2π d|β − β′| ≤ πb|β − β′|, and Y has period 1.
  - On a grid of spacing b^(−5/4)/(2π) (at most 7b^(5/4) points), require |Y| ≤ b^(−1/4)/2 (t = b^(−1/4)/(2√2)).
    This fails at some grid point with probability ≤ 28b^(5/4)e^(−√b/16) =: p_b. Between grid points Y moves by
    ≤ b^(−1/4)/2.
  - So P(F(ψ_j) > F(φ_j) + b^(−1/4)) ≤ p_b, independently over j ∈ 𝒥.
- *Most of 𝒥 stays flat.* Let G be the event that at least half of the j ∈ 𝒥 have F(ψ_j) ≤ η′_b. Then
  P(Gᶜ) ≤ 2^(|𝒥|) p_b^(|𝒥|/2) = (4p_b)^(|𝒥|/2) ≤ (4p_b)^(c\*L/2) ≤ exp(−(c\*b/10)(√b/16 − ln(112b^(5/4)))), which is
  ≤ e^(−Kb)/2 for large b.
- On G, ψ is a unimodular H1 instance with 𝒥′ = {good j}, |𝒥′| ≥ c\*L/2 and F ≤ η′_b on 𝒥′, so |A(ψ)| ≤ e^(−K′b).
  Hence |A(φ)| ≤ e^(−K′b) + P(Gᶜ) ≤ e^(−Kb) for large b. □

**Consequence [P].** In Proposition S, Lemma U first makes every factor unimodular. The window functions handed to
(CT_K) are then unimodular digit products. So (CT_K) is needed only for |φ_j| = |ψ_j| = 1. Indicator-type families,
and the counterexamples N1 and N3 below, lie outside what the chain needs.

### 2.3 Theorem D for partial translates (Lemma D′) [P]

**Lemma D′.** Take the setting of Theorem D (the report §3.1: b, μ < ℓ, M = b^(ℓ−μ), r, s, u, h, the interval I of X
integers, |w| ≤ 1, ϖ, h, H = b^h, T, 𝔉_c = L_c·A_c·U_c with |L_c|, |U_c| ≤ 1 and E|A_c|² ≤ 1 for c = 2, 3, 4). Let
(Ω′, P′) be a probability space and Y : I × Ω′ → ℤ any function whose digits at positions μ + ϖ, …, μ + ϖ + h − 1 are 0,
i.e. ⌊Y/b^(μ+ϖ)⌋ ≡ 0 (mod H). Put

    𝓓_Y := E_(n∈I) w(n) E_(ω′) E_(t∈ℤ/H) ∏_c 𝔉_c^(c)(⌊(Y(n,ω′) + b^(μ+ϖ)t + E_c(n))/b^μ⌋ mod M).

Then |𝓓_Y| ≤ 4(2 + ln H) Γ_Y^(1/2) max_ξ|Â₁(ξ)|, where Γ_Y := H³ Σ_a p_Y(a)² and p_Y is the law of
a(n, z) := (⌊(z + E_c(n))/b^(μ+ϖ)⌋ mod H)_(c=2,3,4) with z := Y(n,ω′) mod b^(μ+ϖ), for (n, ω′) uniform on I times P′.
Lemma I holds for Γ_Y verbatim: Γ_Y ≤ (13π²/4)³ Σ_(|j|,|k|,|l|≤N_F)|Ξ(j,k,l)|², with (W0)–(W2) and (E) unchanged.

*Proof.* Put y := Y + b^(μ+ϖ)t, z := y mod b^(μ+ϖ) = Y mod b^(μ+ϖ), and v₁ := ⌊Y/b^(μ+ϖ+h)⌋. Since the block digits of
Y vanish and 0 ≤ t < H, ⌊y/b^(μ+ϖ)⌋ = Hv₁ + t. Hence

    ⌊(y + E_c)/b^μ⌋ = b^ϖ(Hv₁ + t) + ⌊(z + E_c)/b^μ⌋,

whose digits below ϖ are those of ⌊(z + E_c)/b^μ⌋ mod b^ϖ, whose block is (t + a′_c) mod H with
a′_c = ⌊(z + E_c)/b^(μ+ϖ)⌋, and whose part above is v₁ + ⌊(t + a′_c)/H⌋. For c = 1, a′₁ = ⌊z/b^(μ+ϖ)⌋ = 0. This is
Step 1 of the report's §3.2 word for word, with (n, z, v₁) now a function of (n, ω′) instead of independent uniform
variables, and t still uniform and independent of (n, ω′).
- Step 2 bounds |E_t κΠ| ≤ 4Σ_ξ ϰ(ξ)|K_ξ(a)| pointwise in (n, z, v₁); averaging over (n, ω′) instead changes nothing.
- Step 3 (E over a uniform of |K_ξ(a)|² ≤ max|Â₁|²) involves no law.
- Step 4 is Cauchy–Schwarz against the law of a(n, z) under whatever measure is averaged; with p_Y it gives Γ_Y.
- Lemma I bounds Σ_a p(a)² = P[a(n,z) = a(n′,z′)] for independent copies. Its proof uses only |z − z′| < b^(μ+ϖ),
  which holds for every z, z′ ∈ [0, b^(μ+ϖ)), to conclude ‖ΔY‖, ‖ΔZ‖ < 2/H and ‖ΔC‖ < 6/H, and then bounds the
  probability of that event over (n, n′) alone. □

**Three instances.** With n ∈ J(r,s) and the weight w_(r,s)(n) (Theorem D allows any |w| ≤ 1):
- Y = (n³ + V) mod b^(ℓ₃), V uniform: the report's 𝓓 (Theorem D itself).
- **The base-point translate 𝓓♮_(r,s)**: Y = (n³ mod b^μ) + b^μ v′, v′ uniform mod M₃ with its block digits set to 0.
  Equivalently, the base point is (n³ mod b^μ) + b^μ v with v uniform mod M₃: the window digits of n³ are resampled,
  the part of n³ below μ (hence every carry into the window) is the true one. This is A_μ in the report's (67).
- **The block translate 𝓓^B_(r,s)** for a block B = [μ + ϖ, μ + ϖ + h) of cube positions: Y(n) = n³ with its digits at B
  set to 0 (deterministic). Only the h base digits at B are resampled.

In all three, Corollary D and the report's "Consequence (interior)" of Lemma I apply unchanged: for B ⊂ [1.01L, 1.995L),
1 ≤ h ≤ L/250, H ≥ 156 and D ≤ L/10⁴, |𝓓♮_(r,s)|, |𝓓^B_(r,s)| ≤ 740(2 + h ln b)(1 + o(1))∏_B F(φ_j). The conditions
of (E) concern only n, r, s, μ, H, T, and are those checked in Theorem L.

### 2.4 The variants

For K > 0 write ε_K(b) := e^(−4Kb)/(1024 b⁴). Fix J := I_b and a choice D = D(b) with
(4K+1)b/ln b ≤ D ≤ L/10⁴ (for definiteness D = ⌈(4K+1)b/ln b⌉). All statements below use the same D, and Lemma P,
Lemma D′ and Proposition S′ hold for every such choice; for the implication from (CT_K), take (CT_K)'s D.
- **(CT♮_K):** for every family of unimodular window digit functions, |Ω⁻¹Σ w_r w_s (𝓑_(r,s) − 𝓓♮_(r,s))| ≤ ε_K(b).
- **(CT^B_K)(h):** for every block B of h consecutive cube positions with B ⊂ [1.01L, 1.995L) and every family of
  unimodular window digit functions, |Ω⁻¹Σ w_r w_s (𝓑_(r,s) − 𝓓^B_(r,s))| ≤ ε_K(b).

### 2.5 Proposition S′ and the weakest form [P]

Let c\* > 0 and η_b → 0 be H1's constants (`CONDITIONAL.md`: c\* = 5·10⁻¹⁸, η_b = (log b)^(−1/4)), and let h_b ≥ 1 with
h_b ≤ L/250 and (η_b + b^(−1/4))^(c\*h_b/2) ≤ e^(−5Kb). For `CONDITIONAL.md`'s constants, h_b := ⌈50Kb/(c\* ln ln b)⌉
works once ln ln b is large enough for h_b ≤ L/250 (about ln ln b ≥ 6.3·10⁴K/c\*, astronomical, of the same kind as
`CONDITIONAL.md` §5).

**(Δ-H1_K) [open].** For every large prime power b with b mod 5 ≠ 1 and b mod 4 ≠ 3, with L, D, μ, ℓ₃, ℓ₂, R, S₀ as above and J = I_b: for every
block B of h_b consecutive cube positions with B ⊂ [1.01L, 1.995L), and every family of unimodular window digit
functions φ_j (μ ≤ j < ℓ₃), ψ_j (μ ≤ j < ℓ₂) with ∏_(j∈B) F(φ_j) ≤ e^(−5Kb),

    |Ω⁻¹ Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s 𝓑_(r,s)| ≤ e^(−4Kb)/(512 b⁴).

**Proposition S′.**
(i) Each of (CT_K), (CT♮_K), (CT^B_K)(h_b) implies (Δ-H1_K).
(ii) (Δ-H1_K) for some K > 2.53 implies H1 (with `CONDITIONAL.md`'s c\*, η_b) for every K″ ∈ (2.53, K), hence, with H2
and H3, the conclusion of the conditional theorem.

*Proof.* (i) For a family as in (Δ-H1_K), 𝓛 ≤ |avg 𝓧| + |avg(𝓑 − 𝓧)| with 𝓧 = 𝓓, 𝓓♮ or 𝓓^B, and
|avg 𝓧| ≤ 740(2 + h_b ln b)(1 + o(1))e^(−5Kb) ≤ ε_K(b) by Lemma D′ for large b. (For (CT_K), whose precision
e^(−4Kb)b^(−10)/2 is smaller than ε_K(b), the same.)
(ii) Take an H1 instance with K″ < K. By Lemma U (with K′ = K and K″ in place of K) it suffices to treat unimodular
instances with constants c\*/2 and η′_b = η_b + b^(−1/4). Apply Lemma R on each class mod b − 1 of I_b (the factors
outside the windows are unimodular). The flats lie at cube positions L + i, 0.01L ≤ i < 0.99L. Partition
[⌈1.01L⌉, ⌊1.99L⌋) into consecutive blocks of h_b positions; there are m ≤ 0.98L/h_b + 1 ≤ 0.99L/h_b of them, the last
ending below 1.995L. Some block holds ≥ (c\*L/2)/m ≥ c\*h_b/2 flats, so its ∏F ≤ η′_b^(c\*h_b/2) ≤ e^(−5Kb). (Δ-H1_K)
gives 𝓛 ≤ e^(−4Kb)/(512 b⁴), and Lemma P gives |E_(class)| ≤ e^(−Kb) ≤ e^(−K″b). □

**Relations [P for the implications; J for "narrowest"].**
- (CT_K) ⇒ (Δ-H1_K), (CT♮_K) ⇒ (Δ-H1_K), (CT^B_K)(h_b) ⇒ (Δ-H1_K) ⇒ H1. No other implication among the four
  comparisons is known to me. (CT_K) − (CT♮_K) is the carry part (§3).
- (CT^B_K) asks only that resampling h_b = o(b) digits of the base point, inside [1.01L, 1.995L), not change the
  averaged box. It involves no flatness, like (CT_K).
- (Δ-H1_K) is (CT^B_K) restricted to families with a flat block, by Lemma D′; it is the weakest statement in this
  chain. It is "H1 after the two differencing steps", with Theorem D already absorbed.

## 3. Route (a): carries

### 3.1 The exact decomposition [P; C: `dext`, "carry-identity failures 0" in every run of §7]

**Lemma C1.** Fix (r, s) and n ∈ J(r,s). Put x(n) := ⌊n³/b^μ⌋ mod M₃, z(n) := n³ mod b^μ, q_c := ⌊E_c(n)/b^μ⌋,
ρ(n) := E₂(n) mod b^μ, κ(n) := 1[z(n) + ρ(n) ≥ b^μ], δ(n) := 6rsn + 3rs(r+u). Then, in ℤ/M₃,

    (X₁, X₂, X₃, X₄)(n) = (x, x + q₂ + κ, x + q₃, x + q₂ + κ + q₃ + δ),

and q₃ = E₃/b^μ exactly. In 𝓓 the base point x is replaced by v uniform mod M₃ and κ by an independent Bernoulli(ρ/b^μ)
bit; in 𝓓♮ only x is replaced.

*Proof.* ⌊(n³ + E_c)/b^μ⌋ = ⌊n³/b^μ⌋ + ⌊(z + E_c)/b^μ⌋. E₃ = (n+u)³ − n³ ≡ 0 (mod b^μ) since u ≡ 0; E₄ − E₂ =
(n+r+u)³ − (n+r)³ ≡ 0 (mod b^μ). So ⌊(z + E₃)/b^μ⌋ = q₃, and the carries of corners 2 and 4 are the same bit κ.
E₄ − E₂ − E₃ = (n+r+u)³ − (n+r)³ − (n+u)³ + n³ = 6run + 3ru(r+u) = b^μ δ(n). In 𝓓, Step 1 of the report's §3.2 writes
the corners as v + ⌊(z₀ + E_c)/b^μ⌋ with z₀ uniform below b^μ independent of v; the carry is then 1[z₀ + ρ ≥ b^μ],
which has probability ρ/b^μ. □

So, with Q_n(k) := E_v ∏_c 𝔉^(c)(corner c with base v and carry bit k):

    𝓑 − 𝓓 = (𝓑 − 𝓓♮) + (𝓓♮ − 𝓓),   𝓓♮_(r,s) − 𝓓_(r,s) = N₀⁻¹ Σ_n w(n)·(κ(n) − ρ(n)/b^μ)·(Q_n(1) − Q_n(0)).

The base-point part 𝓑 − 𝓓♮ compares 𝔉-boxes with **identical offsets and identical carries** at the true base point
x(n) and at a uniform one. **It involves no carry.** The brief's description of route (a) ("𝓑 − 𝓓 is supported on rows
where a carry from below position μ reaches the window differently in the four corners") is therefore false: the carry
structure accounts only for the second part [P].

### 3.2 What the measure of the carry event gives [P]

The carry event {κ = 1} is not rare [C: `q11/kappa.py` → `kappa.out`, all n ∈ J(r,s) for r < b^D and s ∈ {1, −(b^D − 1)}:
its density lies in [0.43, 0.47] at b = 3, L = 9; [0.46, 0.51] at b = 5, L = 7; [0.41, 0.51] at b = 7, L = 6;
[0.36, 0.64] at b = 11, L = 5]. What a measure bound gives, position by position:

**Lemma C2.** For 0 ≤ k ≤ μ let A_k be the report's (67) average (base point n³ + b^kV, V uniform mod b^(ℓ₃−k)), so
A₀ = avg 𝓓 and A_μ = avg 𝓓♮. Then |A_k − A₀| ≤ 2b^(k−μ).

*Proof.* In A_k the part of the base point below μ is z_k = (n³ mod b^k) + b^kU with U uniform on [0, b^(μ−k)), and the
window part is uniform, so A_k differs from A₀ only in the law of the carry bit. P(κ = 1 | n) is
1 − ⌈(b^μ − ρ − c₀)/b^k⌉/b^(μ−k) (clamped to [0, 1]) with c₀ = n³ mod b^k ∈ [0, b^k), against ρ/b^μ =
1 − ((b^μ − ρ)/b^k)/b^(μ−k) in A₀. The numerators differ by c₀/b^k ∈ [0, 1) plus a rounding in [0, 1), so the two
probabilities differ by less than b^(k−μ). Since |w| ≤ 1 and |Q_n(1) − Q_n(0)| ≤ 2, |A_k − A₀| ≤ 2b^(k−μ). □

So the digits of n³ below μ − m₀ contribute at most 2b^(−m₀) to the carry part, and this is below ε_K(b)/2 once
m₀ ≥ (4Kb + 4 ln b + ln 4096)/ln b. **That is exactly what "small measure" gives:** the ≈ 4Kb/ln b digits just below μ
and all window digits remain, and for them the carry bit has probability of order 1. The remaining carry part
A_μ − A_(μ−m₀) is again a correlation of digits of n³ with the box, of the same kind as the base-point part.

### 3.3 Stopping point of (a)

By Proposition S′ (i) the carry part is not needed at all: (CT♮_K) suffices. What remains is the base-point part
(CT♮_K), in which no carry differs between the two sides. **Route (a) stops at (CT♮_K)**, that is (CT_K) with its
(unneeded) carry part removed. It is not weaker in substance [J]: the computations (§7) show the carry part is smaller
than the base-point part except at the lowest window block.

## 4. Route (b): hybrids

### 4.1 Position by position [P]

Let B = [p, p + h) be the block of (CT^B_K). For 0 ≤ i ≤ h let H_i be the average 𝓑 with the base digits at
p, …, p + i − 1 resampled (uniform, independent) and all other base digits true; H₀ = avg 𝓑, H_h = avg 𝓓^B. Then
avg(𝓑 − 𝓓^B) = Σ_(i<h)(H_i − H_(i+1)), and each step is

    H_i − H_(i+1) = Ω⁻¹Σ w_r w_s N₀⁻¹ Σ_n w(n) E_(t′)[G_(n,t′)(d_(p+i)(n³)) − E_(d<b) G_(n,t′)(d)],

where t′ are the already resampled digits and G_(n,t′)(d) is the box product with base digit p + i set to d. Writing
G(d) = Σ_(a mod b) Ĝ(a)e(ad/b), the step is Σ_(a≠0) E[Ĝ(a) e(a d_(p+i)(n³)/b)]: the report's T_(k,a) with a partly
resampled base point.

**(SD) [open]:** every such step is ≤ ε_K(b)/h_b in modulus, for every unimodular family and every position
p + i ∈ [1.01L, 1.995L). (SD) ⇒ (CT^B_K)(h_b) by summation [P]. (SD) is formally stronger than (CT^B_K), since it
asks for each step separately.

**Order of resampling [P].** If the resampled digits include a sub-block with enough flats, Theorem D bounds the hybrid
itself (Lemma D′): |H_i| ≤ 740(2 + i ln b)(1 + o(1))∏_(p≤j<p+i)F(φ_j). So only the steps before the flats of B accumulate
to e^(−5Kb) matter; this is (CT^B_K) for a shorter block, nothing new.

**Is (SD) refuted by the digit-sum relation (`Q-CUBES.md` Consequence 1)?** No [P for the identity]. There, the
single-digit relative statement fails because the environment T (all other digits of the full numbers) knows z_p mod
(b − 1). In the box, the window value satisfies Σ_i d_i(X) ≡ X (mod b − 1) and X₁ − X₂ − X₃ + X₄ ≡ δ(n) − κ′M₃ with
M₃ ≡ 1 (mod b − 1) (κ′ the top wrap count). So for 𝔉 = ∏_(i≠q) e(d_i/(b−1))·ψ(d_q) the box product is
e((δ − κ′)/(b−1)) times the box of the single digit q under e(c d²/b). In a hybrid step the environment is recomputed
with the new digit, so the step is not of the separable form ψ(d)T(n) of Consequence 1. This 𝔉 is light outside one
position, so Theorem L covers it; the example does not transfer.

### 4.2 Corner by corner [P]

Telescoping 𝔉 → c := E𝔉 one corner at a time writes 𝓑(𝔉,𝔉,𝔉,𝔉) − 𝓑(c,c,c,c) as four steps such as 𝓑(𝔉 − c, 𝔉, 𝔉, 𝔉),
and the same for 𝓓. For unimodular 𝔉 with a flat block, |c| = ∏|mean φ_j| ≤ e^(−5Kb), so the first step equals 𝓑 up to
e^(−5Kb) and the others are O(e^(−5Kb)): the steps reproduce the problem. Bounding a step through one corner, e.g. by
Cauchy–Schwarz in n, gives (E_n|𝔉 − c|²(X₁(n)))^(1/2) ≈ 1. And by N5 (§6.5) a bound for all products in the slots of a
mixed-corner box contains the single-copy problem.

### 4.3 Gowers–Cauchy–Schwarz [J]

The GCS inequality |E f₁(x)f₂(x+α)f₃(x+β)f₄(x+α+β)| ≤ ∏‖f_c‖_□ needs x, α, β independent and uniform. Here
(α, β) = (q₂ + κ, q₃)(n) takes at most N₀ values in (ℤ/M₃)², a set of density ≤ b^(−L−10D−6), and there is the defect δ(n).
In 𝓓 Theorem D replaces GCS (it uses the defect as a third increment). In 𝓑 the base point is a function of the same n.
I see no box inequality for 𝓑 that does not pass through (CT♮).

**Stopping point of (b):** (SD), stronger than (CT^B_K).

## 5. Route (c): the transfer operator [P for the formulas; J for the stopping point]

Fix (r, s, n) and let γ_(c,i) be the i-th digit of the offset o_c := (q_c + κ·1[c ∈ {2,4}]) mod M₃ (o₁ = 0; o₄ includes δ).
Index states by σ = (σ₂, σ₃, σ₄) ∈ {0, 1}³ (the carries of corners 2–4 into the next position; corner 1 is the base
point itself) and put, for a base digit d,

    M_i(n; d)[σ′, σ] := 1[σ′_c = 1[d + γ_(c,i) + σ_c ≥ b] for c = 2,3,4] · φ_i(d) · ∏_(c=2..4) φ_i^(c)((d + γ_(c,i) + σ_c) mod b).

With e₀ the state 0 and 𝟙 the all-ones vector (the carry out of the top is discarded mod M₃):

    𝓑_(r,s) = N₀⁻¹ Σ_n w(n) 𝟙ᵀ M_(W−1)(n; d_(W−1)(x(n))) ⋯ M₀(n; d₀(x(n))) e₀,
    𝓓♮_(r,s) = N₀⁻¹ Σ_n w(n) 𝟙ᵀ T_(W−1)(n) ⋯ T₀(n) e₀,   T_i(n) := b⁻¹ Σ_(d<b) M_i(n; d),

with W = ℓ₃ − μ. [C: `dext` computes 𝓓♮ by this recursion and agrees with brute force over v to 4.9·10⁻¹⁶.]
So (CT♮_K) says that the matrix product at the true digits of x(n) and the product of the digit-averaged matrices have
the same average over n, (r, s), with the square weight.

**No contraction statement can give it [P for the first bullet; J for the second and third].**
- Take φ_j ≡ 1 at all window positions but one, q. Then every T_i (i ≠ q) is the transfer matrix of the carries of
  b-adic addition: a column-stochastic 0/1 average with eigenvalue 1, so products of the T_i do not contract.
- Yet the comparison should hold there, for a different reason: the configuration is light, and Theorem L's cubic Weyl
  sum gives |𝓑 − 𝓓| ≤ b^(−3.5εL+O(D)) [L: Theorem L, refereed once]. This bounds 𝓑 − 𝓓, not 𝓑 − 𝓓♮: for q near the
  bottom of the window the carry part 𝓓♮ − 𝓓 is not bounded by anything in the record (Lemma C2 removes only the
  digits below μ − m₀), so (CT♮) there is not proved [J; repair 4 of `EX/REFEREE-Q11.md`]. The conclusion below does
  not depend on it: the T_i do not contract either way.
- So any route through contraction of ∏T_i proves at most the part of (CT♮) where the averaged products are small.
  There, both averages are already small by Theorem D when there is a flat block, and nothing is gained.

What the transfer form would need is a **mixing property of the digit process** i ↦ d_i(x(n)) relative to the
environment (o_c(n), w(n)): that a non-autonomous product of 8 × 8 matrices driven by the true digits has the same
average as the product driven by independent uniform digits. That is (CT♮_K) restated, or, step by step, (SD).

The cube map has no finite transfer operator in n [J, standard]: the carry state of n ↦ n³ read from either end grows
without bound (at depth k it is n mod b^k, up to a bounded factor). The finite transfer form exists only for 𝓓♮ and 𝓓,
where the base digits are independent.

**Stopping point of (c):** a restatement of (CT♮_K) as a matrix-product mixing statement; no spectral gap is
available or relevant.

## 6. Route (d): the counterexample class and what a proof must use

Throughout this section D ≥ 1, μ ≥ D + 1, L ≥ 10D + 8, b ≥ 3, J ⊂ [b^(L−1), b^L) an interval with N₀ ≥ b^(L−1)/2.
These hold in the regime of (CT_K). V₀ := {⌊m³/b^μ⌋ mod M₃ : m ∈ J}, so |V₀| ≤ N₀.

**Fact 0 [P].** For n ∈ J(r,s) all four n + h_c lie in J, so every X_c(n) ∈ V₀. And |J(r,s)| ≥ N₀ − 2b^(L−3) ≥
N₀(1 − 4/b²): J(r,s) removes r + u ≤ 2b^(L−3) points at one end if u > 0, or |u| at one end and r at the other if
u < 0, with |u| < b^(D+μ) = b^(L−3) and r < b^D ≤ b^(L−3).

### 6.1 N1: the indicator of the attained values (the report's deterministic version) [P, re-checked]

𝔉 := 1_(V₀) (same at all corners, 𝔊 ≡ 1). By Fact 0, 𝓑_(r,s) = |J(r,s)|/N₀ ≥ 1 − 4/b². The product of four indicators
lies in [0, 1_(V₀)(corner 1)], and corner 1 of 𝓓 is v + ⌊z₀/b^μ⌋ = v, uniform. So 0 ≤ 𝓓_(r,s) ≤ |V₀|/M₃ ≤ b^(−5D−3).
Hence |avg(𝓑 − 𝓓)| ≥ 1 − 4/b² − b^(−5D−3). The report's proof is correct as written.

### 6.2 N2: random signs, with a small Fourier sup (the referee's sketch, written out) [P]

**Lemma N2.** There is g : ℤ/M₃ → {±1} with g = 1 on V₀ and ‖ĝ‖_∞ := max_h |M₃⁻¹Σ_v g(v)e(−hv/M₃)| ≤
b^(−5D−3) + 2(ln(8M₃)/M₃)^(1/2), such that with 𝔉 := g at all four corners and 𝔊 ≡ 1,

    |Ω⁻¹ Σ w_r w_s (𝓑_(r,s) − 𝓓_(r,s))| ≥ 1 − 4/b² − 13 b^(−2D−1).

*Proof.* Let ε_v (v ∉ V₀) be independent uniform signs and g := 1 on V₀, ε_v elsewhere.
- *The box.* By Fact 0, 𝓑_(r,s) = |J(r,s)|/N₀ for every choice of signs, so avg 𝓑 ≥ 1 − 4/b².
- *The translate as an average over rows.* By Step 1 of the report's §3.2, 𝓓_(r,s) = N₀⁻¹Σ_(n∈J(r,s)) E_(z₀,v)∏_c g(Y_c)
  with Y_c := v + a_c mod M₃, a_c := ⌊(z₀ + E_c(n))/b^μ⌋, v uniform mod M₃ and z₀ uniform on [0, b^μ), independent. So
  A := Ω⁻¹Σ w_r w_s 𝓓_(r,s) = Σ_ω π(ω)Π(ω) over rows ω = (r, s, n, z₀, v), with π ≥ 0 of total mass ≤ 1 and
  Π(ω) = ∏_c g(Y_c(ω)).
- *Second moment.* E_ε|A|² = Σ_(ω,ω′) π(ω)π(ω′) E_ε[Π(ω)Π(ω′)]. The inner expectation is 1 if every point outside V₀
  occurs an even number of times among the eight points Y_c(ω), Y_c(ω′), and 0 otherwise. If it is 1, then:
  - Y₁(ω) ∈ V₀; or
  - Y₁(ω) = Y_c(ω) for some c ∈ {2, 3, 4}, i.e. a_c ≡ 0 (mod M₃); or
  - Y₁(ω) = Y_(c′)(ω′) for some c′.

  Hence E_ε|A|² ≤ P(v ∈ V₀) + Σ_(c=2..4) P(a_c ≡ 0) + Σ_ω π(ω) Σ_(c′) P_(ω′)(v′ ≡ v − a′_(c′)), with P taken under π.
  The pieces:
  - P(v ∈ V₀) = |V₀|/M₃ ≤ b^(−5D−3).
  - **a₂ ≢ 0.** a₂ ≥ ⌊3n²/b^μ⌋ ≥ 3b^(2L−2−μ) ≥ 1. And z₀ + E₂ < b^μ + 3rn² + 3r²n + r³ < 4b^(2L+D) (using r < b^D,
    n < b^L, L ≥ 2D + 1, b ≥ 3), so a₂ < 4b^(L+2D+3) < M₃. So 1 ≤ a₂ < M₃.
  - **a₃ ≡ 0.** a₃ = E₃/b^μ = 3sn² + 3s²b^μn + s³b^(2μ). If a₃ ≡ 0 (mod M₃) then 3sn² ≡ 0 (mod b^μ). With b = p^e,
    v_p(3s) ≤ eD (since 0 < |s| < p^(eD)), so v_p(n) ≥ e(μ − D)/2. The fraction of such n in J(r,s) (relative to N₀) is
    ≤ b^(−(μ−D)/2) + 1/N₀ ≤ b^(−(L−2D−3)/2) + 2b^(1−L).
  - **a₄ ≡ 0.** a₄ ≡ 0 (mod M₃) means z₀ + E₄ ∈ [kb^(ℓ₃), kb^(ℓ₃) + b^μ) for some integer k, which forces E₄(n) into
    I_k := [kb^(ℓ₃) − b^μ, kb^(ℓ₃) + b^μ). Put η := r + u; then |η| ≥ b^μ − b^D ≥ b^μ/2 (μ ≥ D + 1) and |η| < 2b^(L−3).
    E₄(n+1) − E₄(n) = 3η(2n + 1 + η), with 2n + 1 + η ≥ 2b^(L−1) − 2b^(L−3) ≥ b^(L−1). So E₄ is strictly monotone on
    J(r,s), with steps of modulus ≥ (3/2)b^(μ+L−1) > 2b^μ and ≤ 18b^(2L−3) < b^(ℓ₃).
    - Each I_k (length 2b^μ) contains at most one value E₄(n).
    - The values span a range ≤ N₀·18b^(2L−3) ≤ 18b^(3L−3), which meets at most 18b^(L−4D−3) + 2 of the I_k.
    - So the fraction of n with E₄(n) in some I_k is ≤ (18b^(L−4D−3) + 2)/N₀ ≤ 36b^(−4D−2) + 4b^(1−L).
  - The cross term: for fixed ω and fixed (r′, s′, n′, z₀′), v′ must take one value mod M₃, so it is ≤ 4/M₃.

  With L ≥ 10D + 8 each of b^(−5D−3), b^(−(L−2D−3)/2), 6b^(1−L) and 4/M₃ is ≤ b^(−4D−2). So E_ε|A|² ≤ 40b^(−4D−2) =: β.
- *Choice of signs.* By Markov, P(|A|² > 4β) ≤ 1/4. For the Fourier sup, ĝ(h) = M₃⁻¹(Σ_(v∈V₀)e(−hv/M₃) + X_h) with
  X_h := Σ_(v∉V₀) ε_v e(−hv/M₃). Real and imaginary parts are sums of ≤ M₃ independent mean-zero terms bounded by 1, so
  by Hoeffding P(|X_h| ≥ √2 a) ≤ 4e^(−a²/(2M₃)). With a = (2M₃ ln(8M₃))^(1/2) and a union bound over the M₃
  frequencies, the probability that some |X_h| > 2(M₃ ln(8M₃))^(1/2) is ≤ 1/2. This is `Q-DEGREE-LOWERING.md` Lemma 5's
  argument, re-derived.
- So with probability ≥ 1/4 both hold: |A| ≤ 2β^(1/2) ≤ 13b^(−2D−1) and ‖ĝ‖_∞ ≤ |V₀|/M₃ + 2(ln(8M₃)/M₃)^(1/2). Fix such
  signs. Then |avg(𝓑 − 𝓓)| ≥ avg 𝓑 − |A| ≥ 1 − 4/b² − 13b^(−2D−1). □

[C: `q11/rsign.c`, b = 2, L = 6 and b = 3, L = 4 (μ = 0, outside the lemma's μ ≥ D + 1, where a₄ ≡ 0 for 27 % of the
rows because r + u can vanish), three sign seeds: avg 𝓑 = 0.844 resp. 0.951, |avg 𝓓| ≤ 0.0021 resp. 0.0001; the run at
b = 3, L = 5 is in §7.]

So the analogue of (CT) fails for window functions with ‖ĝ‖_∞ = b^(−5D−3+o(1)), as flat as one likes. No flatness
hypothesis on the whole window function rescues (CT) without the product structure.

### 6.3 N3: block products with one long block [P]

**Lemma N3.** Let P be a set of λ ≥ L consecutive window positions, S := {(digits at P of ⌊m³/b^μ⌋ mod M₃) : m ∈ J}
⊂ [b]^λ, and 𝔉(x) := 1_S(x|_P) (a block product: one block P with an indicator, factor 1 at the other positions),
𝔊 ≡ 1. Then

    Ω⁻¹ Σ w_r w_s (𝓑_(r,s) − 𝓓_(r,s)) ≥ (1 − 4/b²)(1 − |S|/b^λ) ≥ (1 − 4/b²)·max(1/b, 1 − b^(L−λ)).

*Proof.* By Fact 0 every corner of 𝓑 has its P-digits in S, so 𝓑_(r,s) = |J(r,s)|/N₀. In 𝓓 the product lies in
[0, 1_S(v|_P)], and v|_P is uniform on [b]^λ, so 0 ≤ 𝓓_(r,s) ≤ (|J(r,s)|/N₀)|S|/b^λ. Finally
|S| ≤ |J| ≤ b^L − b^(L−1). □

**Consequence [P].** Any proof of (CT_K) as stated (|φ| ≤ 1) must fail for some product over consecutive blocks with one
block of L positions; it must use that each factor sees fewer than L consecutive digits. Whether (CT) holds for block
products with all blocks of length ≤ (1 − ε)L is open. For λ ≤ (1/4 − ε)L the image of a block should be all of [b]^λ
by the cubic Weyl bound (`Q-CUBES.md` Lemmas 1, 3), so the construction is empty there [J, not written out]; for
λ between, I do not know. N3 uses indicators, which Lemma U puts
outside the chain's needs. A unimodular version (random signs off S, as in N2) needs a count of n for which the offsets'
digits at P are all 0 or all b − 1; I did not write it out.

### 6.4 N4: arbitrary weights [P]

**Lemma N4.** For every K > 0 and every prime power b ≥ b₀(K), with D in the range of (CT_K), there are a unimodular
digit product 𝔉 on the cube window and unimodular weights w_(r,s)(n) in place of the square weight such that
|Ω⁻¹Σ w_r w_s (𝓑^w_(r,s) − 𝓓^w_(r,s))| ≥ 1 − 4/b² − e^(−b).

*Proof.* Let h := ⌈6b/ln b⌉ ≤ L/250 and B ⊂ [1.01L, 1.995L) a block of h cube positions. Put φ_j(d) := e(d²/b) for
j ∈ B and φ_j ≡ 1 at the other window positions. Then F(φ_j) ≤ √2(3 + ln b)/√b [L: `Q-CUBES.md` §4, proved there for
prime powers] ≤ b^(−1/3) for large b, so ∏_B F ≤ e^(−2b). Let w_(r,s)(n) := conj(∏_c 𝔉^(c)(X_c(n))). Then
𝓑^w_(r,s) = |J(r,s)|/N₀ ≥ 1 − 4/b². Theorem D holds for every weight with |w| ≤ 1; with Lemma I in the interior it gives
|𝓓^w_(r,s)| ≤ 740(2 + h ln b)(1 + o(1))e^(−2b) ≤ e^(−b) [L: Theorem D, Lemma I, refereed once]. □

**Consequence [P].** (CT) is a cancellation statement in n that can hold, if at all, only for restricted weights
(here: products of square-window functions). Any argument that uses only |w| ≤ 1 is excluded: bounding E_n|Ψ_n(x(n)) − E_vΨ_n(v)|,
Cauchy–Schwarz in n with the weight outside, or treating the square factors as an arbitrary bounded weight. Theorem D
allows arbitrary weights; (CT) does not.

### 6.5 N5: four independent corners contain a single-copy problem [P]

Let **(CT⁴_K)** be (CT_K) with four possibly different digit products 𝔉₁, …, 𝔉₄ at the corners (conjugation pattern
kept), all other quantifiers as in (CT_K).

**Lemma N5.** (CT⁴_K) implies: for every interval J as in (CT_K) and every digit product 𝔉 on the cube window with
|φ_j| ≤ 1,

    |E_(n∈J) f_J(n) 𝔉(x(n)) − (E_J f_J)·E_(v mod M₃) 𝔉(v)| ≤ e^(−4Kb) b^(−10)/2,

with f_J(n) := Ω⁻¹Σ w_r w_s 1[n ∈ J(r,s)] ∈ [0, 1], equal to 1 except within 2b^(L−3) of the ends of J.

*Proof.* Take 𝔉₁ := 𝔉, 𝔉₂ = 𝔉₃ = 𝔉₄ :≡ 1 and 𝔊 ≡ 1. Then 𝓑_(r,s) = N₀⁻¹Σ_(n∈J(r,s))𝔉(x(n)) and
𝓓_(r,s) = (|J(r,s)|/N₀)E_v𝔉(v), since corner 1 of 𝓓 is v, uniform. Average over (r, s). □

**Consequences [P for the implications; L for the status of O1/O2].**
- If moreover ∏_B F(φ_j) ≤ e^(−5Kb) for some block, then |E𝔉| ≤ e^(−5Kb) and Lemma N5 gives
  |E_J f_J 𝔉(x(n))| ≤ 2e^(−4Kb)b^(−10). This is a single-copy, undifferenced bound along cubes for a product with
  arbitrary factors at all L + 5D + 3 positions of [L − D − 3, 2L + 4D), trivial factors elsewhere, on an interval with
  the weight f_J.
- So (CT⁴_K) implies an f_J-weighted single-copy bound on intervals for every window product with a flat block, of
  the kind of O1/O2 (with quadratic phases on |S| ≈ 0.98L band positions, resp. arbitrary heavy factors), which
  `Q-CUBES.md` states on A_b without weight [P for the implication, J for "as hard as O1/O2"; O1/O2 open, L:
  `Q-CUBES.md` §6]. Removing the weight f_J costs O(b⁻²), far above e^(−4Kb), and N5 gives no twist, so O1/O2 as
  stated are not shown to follow (repair 2 of `EX/REFEREE-Q11.md`).
- **(SB_dig) implies (CT⁴_K)** (with the D of Proposition SB). Proposition SB bounds each T_(k,a) by sup over the whole torus |z| ≤ 1 of |P(z)|, in
  which the four corners (and the four square windows) are independent coordinates (the referee's remark in
  `REFEREE-Q10.md` §6). So the proof of Proposition SB gives (CT⁴_K) verbatim, and (SB_dig) is at least as strong as
  the f_J-weighted single-copy statement above.
- The lead's (60) is stated for four independent corners. It too contains a single-copy statement of the same kind,
  for block products.

What is proved: any argument that yields (CT⁴_K), in particular the moment route through (SB_dig), yields the
f_J-weighted single-copy bound above. My judgement [J]: the vdC differencing is useful only if the comparison is proved
for **identical** corner functions, since a method that treats the corners independently has to prove a single-copy
bound of the O1/O2 kind along the way. With identical corners I see no way to isolate one corner [J]. Corners 1 and 4 carry 𝔉, corners 2 and 3 carry
𝔉̄, and a polynomial-coefficient extraction in a parameter t (φ_j = (1 + t g_j)/(1 + |t|)) mixes corners 1 and 4 and
loses factors C^L.

### 6.6 Which property of products a proof must use [P for the exclusions; J for the rest]

| property of the window functions | excluded if not used, by | used by |
|---|---|---|
| beyond ‖G‖₂ (the frequency tensor's ℓ² norm) | (61) [L: report §5.3] | Theorem L (ℓ¹), Theorem D (sup of one block) |
| digit-product structure at all | N1, N2 | Theorem D, Theorem L, moment route |
| each factor sees < L consecutive digits | N3 | moment route (its loss N_m^(1/2m) grows like b^(λ/2) for a block of length λ); Theorem L (ℓ¹ mass) |
| structure of the square weight (not just \|w\| ≤ 1) | N4 | Theorem L (ℓ¹ mass of the square window, b^(10D+o(D))) and the moment route (square digits as tensor coordinates); not Theorem D (any \|w\| ≤ 1) |
| identity of the four corner functions [J] | N5 (else an f_J-weighted single-copy bound of O1/O2 type is proved on the way; the necessity is a judgement) | **nothing in the record** (Theorem D, Theorem L and the moment route allow independent corners) |

Theorem L is the only tool that uses the window product beyond one block, through Σ|𝔉̂| ≤ ∏W, and it stops at about
L/8 heavy factors. Mixing ℓ¹ on three corners with ℓ² on the fourth does not help [J]. The ℓ² step over one corner's
frequencies |ϑ| ≤ A with A ≥ M₃ costs about (A/N₀)^(1/2) ≥ b^((5D+3)/2) when the points (n + h_c)³/b^(ℓ₃) are
1/A-separated. That exceeds the target by itself: the window is longer than n, the sparsity of (61).

**Kill-criterion paragraph.** Every route stops at (CT_K) or something stronger:
- (a) at (CT♮_K), which is (CT_K) without its carry part;
- (b) at (SD), stronger than (CT^B_K);
- (c) at a restatement of (CT♮_K).

Route (d) shows that a proof must use, in my judgement [J], the identity of the four corner functions, which no tool
in our record uses (N5 proves only that an independent-corner proof yields an f_J-weighted single-copy bound), and more about the square weight than |w| ≤ 1 (N4), which Theorem L and the moment route use only as an ℓ¹ mass
or as tensor coordinates. It must also use the per-digit factorisation (blocks shorter than L), which Theorem D,
Theorem L and the moment route already use. I found no way to use the identity of the corners [J]. In that sense (d)
yields no usable new property, only a necessary one, which the moment route as formulated discards. By the brief's
criterion this line of attack on (CT_K) is at a dead end for now.

## 7. Computations [C]

All runs used my own code. `EX/q11/dext.c` computes, for each shift pair (r, s) and each n ∈ J(r,s) with
J = [b^(L−1), b^L):
- 𝓑 from the definition, checked against the decomposition x + a_c of Lemma C1 (0 failures in every run);
- 𝓓♮ by the transfer recursion of §5, checked against brute force over v mod M₃ (b = 3, L = 4: max difference
  4.9·10⁻¹⁶, `check.out`);
- 𝓓 = (1 − ρ/b^μ)·(recursion with κ = 0) + (ρ/b^μ)·(recursion with κ = 1), using ρ₃ = 0 and ρ₄ = ρ₂, which was checked
  in every row (0 failures);
- 𝓓^B by enumerating the H block values.

For every block position it computes Γ exactly for each of the three laws of Lemma D′ (thresholds in z handled
exactly), max|Â₁|, and E_n|inner| (the worst weight).

Families (window functions identical at the four corners, square weight ≡ 1, D = 1, seed 1):
- f0: block e(d²/b), all else 1;
- f1: block e(d²/b), all else random unimodular;
- f2: all random unimodular.

Runs: batch `run.sh` on the M4 (`~/claude/ex-q11/`, one process, nice 19, started 18:40:30 UTC, PID 17637; finished
18:49:11 UTC). Outputs copied to `EX/q11/m4/`. Two small runs (b = 3, L = 5) on ivory under the IVORY-RULES wrapper.

**Lemma D′ (the bound 4(2 + ln H)Γ_Y^(1/2) max|Â₁| against E_n|inner|, worst over all block positions and shift pairs; families
f0 and f1, which have a flat block; f2 has none and is not a test of the bound).** Box checks and carry identities: 0
failures in all 38 runs.

| b | L | pairs (r,s) | h | worst ratio, 𝓓♮ | worst ratio, 𝓓 (Theorem D itself) | worst ratio, 𝓓^B |
|---|---|---|---|---|---|---|
| 3 | 5 (ivory; h = 1 with f1 only, h = 2 with f0 only) | 8 | 1 / 2 | 0.0015 / 0.0148 | 0.0016 / 0.0148 | 0.082 / 0.019 |
| 3 | 6 | 8 | 1 / 2 | 0.058 / 0.020 | 0.058 / 0.020 | 0.081 / 0.027 |
| 3 | 7 | 8 | 1 / 2 | 0.058 / 0.023 | 0.058 / 0.023 | 0.082 / 0.033 |
| 5 | 4 | 32 | 1 / 2 | 0.046 / 0.0037 | 0.046 / 0.0037 | 0.059 / 0.0052 |
| 5 | 5 | 32 | 1 / 2 | 0.051 / 0.0081 | 0.051 / 0.0081 | 0.066 / 0.012 |
| 7 | 4 | 72 | 1 / 2 | 0.044 / 0.0030 | 0.044 / 0.0030 | 0.054 / 0.0042 |
| 7 | 5 | 72 | 1 / 2 | 0.047 / 0.0077 | 0.047 / 0.0077 | 0.059 / 0.011 |

Worst ratio over everything: 0.0823 (𝓓^B, b = 3, L = 7, h = 1, f1). The deterministic law of 𝓓^B gives a larger Γ
(Σp² ≥ 1/|J(r,s)|), hence the slightly larger ratios. The bound is not tight at these sizes (factor 4(2 + ln H) ≈ 12–25).

**The two parts of 𝓑 − 𝓓 (Lemma C1), averaged over (r, s) with the weights; maximum over the block positions (for f2 the
family is the same at every position).**

| b, L | f0: base part \|𝓑 − 𝓓♮\| / carry part \|𝓓♮ − 𝓓\| | f1: base / carry | f2: base / carry | f1: \|𝓑 − 𝓓^B\| (h = 1) |
|---|---|---|---|---|
| 3, 6 | 0.072 / 0.042 | 0.028 / 0.00024 | 0.018 / 0.00005 | 0.019 |
| 3, 7 | 0.037 / 0.0073 | 0.015 / 0.00005 | 0.0022 / < 10⁻⁶ | 0.013 |
| 5, 5 | 0.026 / 0.045 | 0.0070 / 0.000004 | 0.00084 / 0.000001 | 0.0067 |
| 7, 5 | 0.020 / 0.023 | 0.0024 / < 10⁻⁶ | 0.0019 / < 10⁻⁶ | 0.0019 |

At L = 4 (b = 5, 7) μ = 0 and there is no carry (the carry part is exactly 0). Reading [J]:
- In random families the carry part is 10² to 10⁴ times smaller than the base-point part.
- In f0 (one flat block, all else 1) they are comparable, but only when the block sits at the lowest one or two window
  positions (`AVG` lines of `m4/d_b5L5h1f0.out`: carry part 0.045 at w = 0, 0.0031 at w = 1, < 10⁻⁴ from w = 2 on).
  There the box sees only digits next to the carry.
- The block comparison |𝓑 − 𝓓^B| (one resampled digit) is of the same size as the full comparison. At these sizes all
  of these are sampling-floor quantities (N₀ ≤ 1.5·10⁴), as the referee found for (CT) itself, and say nothing about
  b → ∞.

**Lemma N2 at b = 3, L = 5** (`rsign 3 5 1 3` on the M4, 18:49:33–18:49:42 UTC, output `m4/rsign_b3L5.out`; μ = 1 = D,
so the lemma's μ ≥ D + 1 fails narrowly, but r + u ≠ 0 holds there; M₃ = 3¹³, N₀ = 162, |V₀| = 162). Three sign seeds:
- avg 𝓑 = 0.9671 (= Ω⁻¹Σw_rw_s|J(r,s)|/N₀, as Fact 0 says);
- avg 𝓓 ∈ {1.2·10⁻⁵, −3.8·10⁻⁵, 1.6·10⁻⁵};
- the second-moment quantities: P(a₃ ≡ 0) = P(a₄ ≡ 0) = 0, and β (with the exact terms) = 1.04·10⁻⁴, so β^(1/2) =
  0.010 ≥ |avg 𝓓|.

At b = 3, L = 4 (μ = 0) the second-moment bound is 0.27, because r + u = 0 for (r, s) = (1, −1), so a₄ ≡ 0 for those
rows: the hypothesis μ ≥ D + 1 is needed for the a₄ count. The true |avg 𝓓| there was still ≤ 10⁻⁴.

## 8. The sharpest partial statements and the narrowest open statement

**Proved here [P]:**
1. Lemma P (the precision e^(−4Kb)/(1024 b⁴) suffices for (CT_K); 512 for 𝓛), Lemma U (unimodular factors suffice),
   "J = I_b suffices".
2. Lemma D′: Theorem D and Lemma I for any partial translate that resamples a block of base digits uniformly, the rest
   of the base point arbitrary (true digits, random, or mixed).
3. Proposition S′: (CT_K), (CT♮_K), (CT^B_K)(h_b) ⇒ (Δ-H1_K) ⇒ H1 (K > 2.53).
4. Lemmas C1, C2 (exact carry decomposition; what measure gives).
5. Lemmas N2–N5 (with N1 re-checked): what a proof must use.

**The narrowest open statement [J for "narrowest"; the statement is exact].**

> **(Δ-H1_K), K > 2.53 fixed (e.g. K = 2.54).** There is b₀ such that for every prime power b ≥ b₀ with b mod 5 ≠ 1
> and b mod 4 ≠ 3, with
> - L = ⌈b/5⌉, D = ⌈(4K+1)b/ln b⌉, μ = L − D − 3, ℓ₃ = 2L + 4D, ℓ₂ = L + 4D, M₃ = b^(ℓ₃−μ), M₂ = b^(ℓ₂−μ);
> - R = S₀ = b^D, w_r = 1 − r/R, w_s = 1 − |s|/S₀, Ω = Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s;
> - J = I_b, N₀ = |J|, J(r,s) = J ∩ (J − r) ∩ (J − sb^μ) ∩ (J − r − sb^μ);
> - h_b = ⌈50Kb/(c\* ln ln b)⌉ with c\* = 5·10⁻¹⁸;
>
> the following holds for every block B of h_b consecutive integers with B ⊂ [1.01L, 1.995L), and for all functions
> φ_j : [b] → ℂ (μ ≤ j < ℓ₃) and ψ_j : [b] → ℂ (μ ≤ j < ℓ₂) with |φ_j(d)| = |ψ_j(d)| = 1 for all d and
> ∏_(j∈B) sup_(β∈ℝ)|b⁻¹Σ_(d<b) φ_j(d)e(βd)| ≤ e^(−5Kb). With 𝔉(x) = ∏_(0≤i<ℓ₃−μ) φ_(μ+i)(d_i(x)) and
> 𝔊(y) = ∏_(0≤i<ℓ₂−μ) ψ_(μ+i)(d_i(y)),
>
>     | Ω⁻¹ Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s N₀⁻¹ Σ_(n∈J(r,s)) ∏_(c=1..4) 𝔊^(c)(⌊(n+h_c)²/b^μ⌋ mod M₂) 𝔉^(c)(⌊(n+h_c)³/b^μ⌋ mod M₃) |
>         ≤ e^(−4Kb) / (512 b⁴),
>
> where h = (0, r, sb^μ, r + sb^μ), and 𝔉^(c) = 𝔉 for c ∈ {1, 4}, 𝔉̄ for c ∈ {2, 3} (likewise 𝔊).

By Proposition S′ (ii), (Δ-H1_K) with H2 and H3 gives the conclusion of the conditional theorem. Its flatness-free core
is (CT^B_K)(h_b) (§2.4): resampling h_b = o(b) consecutive digits of the base point in [1.01L, 1.995L) does not change
the averaged box by more than e^(−4Kb)/(1024 b⁴). By §6, a proof must use more about the square weight than |w| ≤ 1
(N4), and, in my judgement [J], it must use the identity of the four corners unless it also proves an f_J-weighted
single-copy bound of the O1/O2 kind (N5 proves only the latter implication). (Δ-H1_K) is sufficient for H1; nobody
shows that it follows from H1.

## 9. Files, rules, state

- **Report:** `EX/Q-CT.md` (this file).
- **Programs:** `EX/q11/dext.c` (Lemma D′ test, decomposition, check mode), `EX/q11/rsign.c` (Lemma N2 test),
  `EX/q11/kappa.py` (density of the carry bit), `EX/q11/run.sh` (M4 batch).
- **Outputs:** ivory: `EX/q11/t_b3L5h1f1.out`, `t_b3L5h2f0.out`, `rsign_small.out` (b = 2, L = 6 and b = 3, L = 4),
  `kappa.out`; M4: `EX/q11/m4/*` (copied: `d_*.out`, `check.out`, `rsign_b3L5.out`, run logs and times).
- **ivory:** two compiles of single small C files (`cc -O2`), runs of seconds under
  `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`, load 0.26–1.93 before each. Text edits by small
  Python one-offs. Nothing under /tmp or /dev/shm.
- **M4:** `~/claude/ex-q11/` only. The busy count was read in a call of its own before every start (4 at 18:34:31,
  3 before the copy, 2 at 18:40:27, 2 at 18:49:26). First start 18:34:50 UTC (PID 16274) died at once ("Permission
  denied": scp had dropped the execute bit, nothing ran). Batch `bash ./run.sh`: PID 17637, 18:40:30–18:49:11 UTC.
  `rsign`: PID 18883, 18:49:33–18:49:42 UTC. All under `nice -n 19` (the batch with `timeout 400` per run, `rsign` with
  `timeout 500`), one process at a time, detached with `nohup`, no sleep, no waiting loop. eventeo was not used.
- **Rules:** no subagents, nothing sent, posted or pushed, no network service, other agents' files only read
  (`EX/q12/PROTOCOL.md`, the head of `EX/q12/ctx.c`); no model name in any file.
- **State at 18:51 UTC (`date -u`):** on ivory, `ps -o pid,ni,etimes,cmd -u $USER` lists none of my programs (no `dext`,
  `rsign`, `kappa.py`); on the M4, `ps -p 17637,18883,16274` lists nothing and no process matching `ex-q11` runs.
  Nothing of mine is running anywhere.
