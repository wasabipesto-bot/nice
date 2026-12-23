refereed once on 2026-12-23 (`EX/REFEREE-Q10.md`); repairs applied 2026-12-23 18:23 UTC

# Q10: the two-sided problem for cubes: the common-translation diagonal, a long-window theorem, and the open remainder

Written 2026-12-23 (started 17:44 UTC, final time in §11) by an agent of this program (assignment Q10), alone. Folder
`EX/q10/`, M4 folder `~/claude/exq-q10/`. Labels: **[P]** proved here (complete proof in this file); **[V]** verified by
computation (script, command, output file, range); **[R]** read (place); **[L]** a claim of the lead, not checked by me;
**[J]** my judgement. "The lead" is the outside model's three answers of 2026-12-23 listed under "Files" in
`ADVISOR/2026-12-23-cubes.md`, cited "lead 1/2/3, (n)" by their equation numbers; they are leads, not results, and nothing
below rests on them. Earlier items of the record are cited by file and item.

## 0. Verdict

1. **Lemma S3** is stated in §1.2 with all quantifiers. The **exploration identity** is proved (§1.3) [P, V]. It shows:
   - On A_b, H1 implies W3, and W3 implies S3 [P] (S3 itself also allows intervals and other classes; there it is not a
     special case of H1).
   - W3, a hypothesis weaker than H1, can replace H1 in `CONDITIONAL.md` step 3 as written there, the only place H1 is
     used (Proposition W) [P]. `CONDITIONAL.md` is not edited.
   - S3 is not logically necessary for that chain. It is necessary only for a proof that bounds every term of the
     identity separately [P for that statement].
2. **Theorem D [P] (§3).** Apply two van der Corput steps to the cubic box and replace the start by a uniform common
   translate; call the resulting average 𝓓. Then

       |𝓓| ≤ 4(2 + ln H)·Γ^(1/2)·max|Â₁|,

   where Â₁ is the Fourier transform of the function of one block of h digits (H = b^h) of one corner. Everything else is
   arbitrary: any functions of the lower and upper parts of all four corner words, and any bounded weight of n (the
   square factors). Γ is an explicit collision statistic of three increments; Lemma I gives Γ ≤ 3.4·10⁴·E, with E explicit
   and E → 1 for blocks in the interior of the window.
   - This is the lead's (44) and (52), re-derived with explicit constants. My first version claimed a missing factor in
     the lead's (46); that claim is withdrawn after the referee's pass (§9 item 1): (46) holds, and my Lemma G is a valid
     but weaker bound. No proved claim is affected.
   - The third increment, the moving cubic defect C(n), is what makes Γ bounded.
   - Theorem D makes the lead's low-conductor model 𝒫, its Proposition 2 diagonal argument, the pruning and (41)
     unnecessary for everything below.
3. **Proposition S [P] (§5.1). All of H1 follows from the flatness-free comparison (CT_K)**, not only S3:

       |Ω⁻¹ Σ_(r,s) w_r w_s (𝓑_(r,s) − 𝓓_(r,s))| ≤ e^(−4Kb) b^(−10)/2,

   for every family of digit functions of modulus ≤ 1. Here 𝓑 is the actual box and 𝓓 its common translate. The flats
   of H1 enter only through Theorem D, on one block, found by pigeonhole.
4. **Theorem L [P] (§4): the first theorem for cubes in our record with arbitrary factors on both sides of the middle
   window** (two-sided only outside the window: inside it at most about L/8 factors may be heavy; this is not two-sided in
   H1's sense). Fix K and ε > 0, let b be a large prime power, and fix D := ⌈(4K+1)b/ln b⌉ (repair after the referee's
   pass: my first statement allowed any D ≤ L/10⁴ and fails for ε < 3.2·10⁻⁴). Suppose:
   - the cube digit functions in the window [L − D − 3, 2L + 4D) have total shifted weight ∏W ≤ b^((1/16 − ε)L), that
     is, fewer than about (1/8 − 4ε)L heavy factors and light factors elsewhere;
   - some block of at most L/250 consecutive cube positions inside [1.01L, 1.99L) carries flat factors with
     ∏F ≤ e^(−5Kb). For quadratic phases this means about (10K + o(1))b/ln b of them.

   Then |E ∏| ≤ e^(−Kb) for n on I_b or on A_b. This holds with **arbitrary** factors of modulus ≤ 1 at every square
   digit and at every cube digit outside the window, on both sides of the middle band. `Q-CUBES.md` Theorem A and
   C1–C2 need trivial factors on the gaps. It covers some terms of the conditional existence theorem (dense terms with
   |I| ≲ (0.105 − 3ε)L, leaves with few unexplored positions) but not the bulk (|I| near L/2); nothing unconditional
   about existence follows (§4, Coverage; §8).
5. **What remains (§5):** (CT_K), an open statement. The lead's moment route reduces it to (SB_dig) [P]. Every step of
   that reduction is proved here: (67), (72), (74), (79) (with blocks of length in [δL, 2δL]) and the deletion lemma
   (83)–(84). (SB_dig), quantified over every J, is open; it is at least as strong as (CT_K), not weaker.
   Also: (CT) is **false** for window functions that are not digit products (𝔉 = indicator of the set of attained window
   values: 𝓑 ≈ 1, 𝓓 ≤ b^(−5D−3); proved by the author after the referee's pass, not re-checked, §5.1), so a proof of
   (CT_K) must use the product structure.
6. **The lower bound (61) [P]** rules out every argument that bounds 𝓑 − 𝓓 through the ℓ² norm of the frequency
   tensor alone, pointwise or averaged over the shifts. It does not rule out ℓ¹ arguments (Theorem L) or arguments
   that keep the product structure (the moment route).
7. **Rudin–Shapiro (§6) [P].** A base-2 comparison for four-corner block products implies the Rudin–Shapiro sequence
   along cubes. That version is the lead's (60) "for bounded block products", with independent corners and o(1)
   precision. The statement our chain needs, (CT_K), is not shown to imply anything about Rudin–Shapiro. The two
   regimes are not comparable by any reduction known to me [J].
8. **Steps of the lead that were wrong or had a gap** are listed in §9 (none fatal; my correction of its (46) is
   withdrawn).
9. **Tests [V] (§7).** Worst ratios per step:
   - identities: 0 failures, or errors of order 10⁻¹⁵;
   - Theorem D chain: 0.25, 0.998 and 1.000 (equality is attained) per inequality, and 0.098 overall;
   - per-term exponential-sum bounds: 0.128, 0.200 and 1.000 (equality at trivial frequencies);
   - boundary counts: 0.213;
   - Γ in the interior tends to 1 as L grows: 1.0022 at b = 3, L = 12. Γ is large only at the window ends.
   - The adversarial search, at b = 3, 5 and 7 with every other digit function and the weight free, finds
     |𝓓| ≈ ‖Â₁‖_∞ inside the window and |𝓓| → 1 at its ends, as the theorem's interior condition predicts.

## 1. Statements, the identity, and what S3 is for the chain

### 1.1 Notation

b is a prime power p^e, L = ⌈b/5⌉, N = b^L, d_j(x) = ⌊x/b^j⌋ mod b, e(x) = exp(2πix). I_b, A_b, the flatness F and the
shifted weight W are as in `CONDITIONAL.md` §0 and `Q-CUBES.md` §1:
- F(φ) = sup over β ∈ ℝ of |φ̂(β)|, with φ̂(β) = b⁻¹ Σ_(d<b) φ(d) e(−βd);
- W(φ) = Σ_(j<b) sup over 0 ≤ t ≤ 1 of |φ̂((j+t)/b)|.

Facts used, all proved in `Q-CUBES.md`:
- W(φ) ≤ (4 + ln b)√b for |φ| ≤ 1, and W(1) ≤ 4 + ln b (Lemma 2);
- F(e(c·²/b)) ≤ (3 + ln b)/√b for an odd prime b and a unit c (§4);
- I_b is an interval with |I_b| ≥ b^(L−1)/2, and A_b is a union of classes mod b − 1 inside I_b (§1).

**Differencing parameters, fixed throughout §§2–5.**
- D is an integer with 8 ≤ D ≤ L/10⁴. The choices made later all have D = Θ(b/ln b), so D = o(L). In this report D
  always means this differencing parameter; `CONDITIONAL.md`'s label set (also called D there) is written 𝐃 when it
  occurs. Likewise τ, σ, c* always carry `CONDITIONAL.md`'s meanings (10⁻¹⁷, 10⁻¹⁴, 5·10⁻¹⁸ or H1's constant), the
  carry fraction of Lemma R is κ_tr, the interval-completion kernel of Theorem D is ϰ(ξ), the shift normaliser is
  Ω := Σ w_r w_s, the exponential sums of Lemma I are Ξ(j,k,l), H always means b^h, and integer frequencies in §§4–5
  are ϑ.
- μ := L − D − 3 (window bottom); ℓ₃ := 2L + 4D (cube top cut); ℓ₂ := L + 4D (square top cut).
- M₃ := b^(ℓ₃−μ) = b^(L+5D+3) and M₂ := b^(ℓ₂−μ) = b^(5D+3).
- R := S₀ := b^D.
- The **cube window** is the set of positions [μ, ℓ₃) of n³; the **square window** is [μ, ℓ₂) of n².
- Shifts are 1 ≤ r < R and 1 ≤ |s| < S₀, with u := s·b^μ. The corners are h = (h₁, h₂, h₃, h₄) = (0, r, u, r + u).
- For a function 𝔉, 𝔉^(c) := 𝔉 when c ∈ {1, 4} and 𝔉^(c) := 𝔉̄ (complex conjugate) when c ∈ {2, 3}. Window functions are written 𝔉 (cube) and 𝔊 (square); F always means the flatness of a digit function.

### 1.2 Lemma S3 (the target of the liaison's prompt, with all quantifiers)

**Lemma S3 (model / full).** Fix K > 0 and 0 < c ≤ λ < 1. There is b₀ such that the following holds for every prime
b ≥ b₀ (model version), respectively every prime power b ≥ b₀ with b mod 5 ≠ 1 and b mod 4 ≠ 3 (full version).

Setting:
- n is uniform on an interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2, or on J ∩ (a + (b−1)ℤ) for some a. This covers
  I_b and A_b.
- There is a strip T = [L + a₀, L + a₀ + ⌈λL⌉) ⊂ [1.01L, 1.99L) and a set S ⊆ T of cube positions with |S| ≥ cL.
- At j ∈ S the factor of d_j(n³) is:
  - model version: e(c_j d²/b) with c_j a unit mod b;
  - full version: any φ_j with |φ_j| ≤ 1 and F(φ_j) ≤ η_b := (log b)^(−1/4).
- At every other cube position j < 3L, and at every square position j < 2L, the factor is an arbitrary f_j with
  |f_j| ≤ 1.

Then |E_n ∏_j (factor at j)| ≤ e^(−Kb). The full version is wanted with K > 2.53, as in `CONDITIONAL.md` §5.

For n on A_b, S3 is the special case of H1 (`CONDITIONAL.md` §2) with 𝒥 = S, provided c* ≤ c: the positions L + i of S
satisfy .01L ≤ i < .99L because T ⊂ [1.01L, 1.99L) [P, by inspection]. H1 is stated for A_b only; for intervals and other
classes S3 is not a special case of H1 (repair after the referee's pass).

### 1.3 The exploration identity [P; V: `q10/t1_identities.py`, part (E)]

Let Π be a finite set of positions and s_i, r_i ∈ ℂ, with v_i := s_i + r_i for i ∈ Π. Let m ≥ 1. An **exploration
rule** ν assigns to every finite sequence of pairs (i_1, c_1), …, (i_k, c_k) a position of Π not among i_1, …, i_k. The
positions i_1, … are distinct and each c ∈ {s, r}.

The **ν-tree** grows paths from the empty path:
- at a path, explore the position ν(path) and branch into the choices s and r;
- stop when m choices r have been made, or when Π is exhausted.

A leaf λ stopped by the first rule has:
- the explored set P_λ;
- the set J_λ ⊆ P_λ of r-choices, with |J_λ| = m;
- the value g_λ := ∏_(i∈J_λ) r_i · ∏_(i∈P_λ∖J_λ) s_i · ∏_(i∈Π∖P_λ) v_i.

**Identity.** ∏_(i∈Π) v_i = Σ_(I⊆Π, |I|<m) ∏_(i∈I) r_i ∏_(i∉I) s_i + Σ_λ g_λ.

*Proof.* Expand ∏v_i = Σ_(I⊆Π) f_I with f_I = ∏_(i∈I) r_i ∏_(i∉I) s_i. Map each I to the path that follows ν and chooses
r at an explored position exactly when it lies in I. If that path explores all of Π with fewer than m choices r, then
|I| < m and its leaf is f_I. Otherwise it stops at a leaf λ with I ∩ P_λ = J_λ. The I that lead to λ are exactly those
with I ∩ P_λ = J_λ, and I ∖ P_λ is arbitrary; their sum is g_λ. Distinct leaves receive disjoint families of I, and
every I with |I| < m reaches an exhausted leaf. □

For a fixed order π the leaves are the m-sets J, and P_J is the set of positions up to max_π J. The computation
`t1_identities.py` checks the identity on 20 random instances (|Π| = 9, m = 1 to 5), with a fixed and with an adaptive
rule:
- maximal relative error 8.6·10⁻¹⁴;
- the exhausted leaves are exactly the f_I with |I| < m, each once;
- the other leaves have the stated form.

### 1.4 What the identity does for the chain [P]

**Hypothesis W3(ν).** Here ν is an exploration rule on the middle positions [g, L − g) (`CONDITIONAL.md` §0), the
parameters τ, σ, η_b are those of `CONDITIONAL.md`, and m := ⌈τL⌉. For all b ≥ b₀, every leaf λ of the ν-tree and every
J′ ⊆ J_λ with |J′| ≥ m/2, consider products with:
- factors of modulus ≤ 1 and F ≤ η_b at J′;
- factors of modulus ≤ 1 and W ≤ b^(σ/4) at P_λ ∖ J′;
- arbitrary factors of modulus ≤ 1 at every other digit of n² and n³.

W3(ν) asserts |E_(n∈A_b) ∏| ≤ e^(−Kb) for all such products.

**Proposition W [P].** For any rule ν, W3(ν) with K > 2.53, together with H2 and H3, implies the conclusion of the
conditional theorem of `CONDITIONAL.md` §1. H1 enters `CONDITIONAL.md` only in step 3 (the unprojected dense terms and
case B of the projected ones); W3(ν) replaces H1 there, in step 3 as written, and nothing else in that file changes
(`CONDITIONAL.md` itself is not edited). Whether `Q-ROUTES.md` Prop. K (K > 2.3322) carries over to W3 is not claimed.

*Proof.* In `CONDITIONAL.md` step 2 write ∏_(g≤i<L−g) v_ψ(z_i) = Σ_I f_I, and split this sum by the identity of §1.3:
- the part with |I| < m is the sparse part, handled by step 4 verbatim;
- the rest is Σ_λ g_λ.

Run step 3 with g_λ in place of f_I.

- **Unprojected terms.** g_λ = 2^m ∏_(P_λ∖J_λ) s ∏_(J_λ)(r/2) ∏_(rest) v_ψ, where:
  - F(r/2) ≤ η_b (Lemma B (iii) of `CONDITIONAL.md`, as used there);
  - W(s) ≤ b^(σ/4);
  - |v_ψ| ≤ 1.

  Multiplied by Φ_ψ and by each of the 2^(b−L) inclusion–exclusion products of step 3, this is a W3 product with
  J′ = J_λ.
- **Projected terms, case A** (|J_λ ∩ y| ≥ m/2). As in step 3, |c_θ| ≤ (2η_b)^(m/2) for every θ.
- **Projected terms, case B.** The y-digits now carry characters e(θb^(i−G)d), and W ≤ 4 + ln b ≤ b^(σ/4) for large b.
  The flats J′ := J_λ ∖ y lie in the guards, with |J′| ≥ m/2. W3 applies with the same P_λ, and §17 (5) bounds Σ|c_θ|
  as before.

The number of leaves is at most the number of root-to-leaf paths, which is at most 2^(L−2g). Every coefficient is the
same as in step 3, so the ledger of `CONDITIONAL.md` §5 is unchanged. □

**Relations [P].**
- H1 ⇒ W3(ν) for every ν: a W3 product is an H1 product with 𝒥 = J′, and c* = 5·10⁻¹⁸ ≤ τ/2.
- If ν starts with the m positions of a strip T (in any order), the leaf "r at each of them" has P_λ = J_λ = T. Hence
  W3(ν) ⇒ S3 (full) at that strip with S = T and λ = c = τ, for n on A_b (W3 is stated on A_b).
- So any proof that bounds every leaf term separately must prove S3 at T. The converse does not follow, and the chain
  needs only the sum over leaves: S3 is not shown necessary for the chain itself.

By Proposition S (§5.1), H1 itself follows from (CT_K), so W3 and S3 are no longer the narrowest point [P].

## 2. The two differencing steps for cubes (Lemma R) [P]

**Lemma R.** Let b ≥ 4, L ≥ 8·10⁴, 8 ≤ D ≤ L/10⁴, θ ∈ ℝ, and let J ⊂ [b^(L−1), b^L) be an interval of N₀ ≥ b^(L−1)/2
integers. Let Φ(n) = e(θn) ∏_(j<3L) φ_j(d_j(n³)) ∏_(j<2L) ψ_j(d_j(n²)). The factors have modulus 1 outside the two windows
and modulus ≤ 1 inside them. Put:
- 𝔉(x) := ∏_(0≤i<ℓ₃−μ) φ_(μ+i)(d_i(x)) on ℤ/M₃;
- 𝔊(y) := ∏_(i<ℓ₂−μ) ψ_(μ+i)(d_i(y)) on ℤ/M₂;
- X_c(n) := ⌊(n+h_c)³/b^μ⌋ mod M₃;
- w_(r,s)(n) := ∏_c 𝔊^(c)(⌊(n+h_c)²/b^μ⌋ mod M₂);
- J(r,s) := J ∩ (J − r) ∩ (J − u) ∩ (J − r − u);
- 𝓑_(r,s) := N₀⁻¹ Σ_(n∈J(r,s)) w_(r,s)(n) ∏_c 𝔉^(c)(X_c(n));
- w_r := 1 − r/R, w_s := 1 − |s|/S₀, Ω := Σ_(r,s) w_r w_s, and 𝓛 := |Ω⁻¹ Σ_(r,s) w_r w_s 𝓑_(r,s)|.

Then

    |E_(n∈J) Φ(n)|² ≤ 2b^(−D) + 2√2 (b^(−D) + 𝓛)^(1/2) + 24 b^(5−3D).                                    (R)

For a class, |E_(n∈J, n≡a (b−1)) Φ₀(n)| ≤ 2(b − 1) sup_θ |E_(n∈J) Φ_θ(n)|, where Φ_θ is Φ with the twist e(θn).

*Proof.* This repeats `Q-FOURFOLD.md` §4 Steps 2–4 and 7 (refereed in `REFEREE-Q7.md`) with n² replaced by the pair
(n³, n²). Only two facts about the polynomial are used there, (a) and (b); both are re-proved here for cubes.

(a) **Carries.** For 1 ≤ r < R and b ≥ 3:
- (n+r)³ − n³ ≤ 3b^(2L+D) + 3b^(L+2D) + b^(3D) ≤ b^(2L+D+2);
- (n+r)² − n² ≤ b^(L+D+2).

Let 𝔅 be the set of n ∈ J with n³ mod b^(ℓ₃) ≥ b^(ℓ₃) − b^(2L+D+2) or n² mod b^(ℓ₂) ≥ b^(ℓ₂) − b^(L+D+2). For n ∉ 𝔅
the digits of n³ at positions ≥ ℓ₃, and of n² at positions ≥ ℓ₂, equal those of (n+r)³ and (n+r)², so their unimodular
factors cancel in Φ(n+r)Φ̄(n).

Counting 𝔅:
- Consecutive cubes of n ≥ b^(L−1) differ by ≥ 3b^(2L−2). So each of the ≤ b^(3L−ℓ₃) + 1 ≤ 2b^(L−4D) bad windows holds
  ≤ b^(D+4) values of n.
- Consecutive squares differ by ≥ 2b^(L−1). So each of the ≤ 2b^(L−4D) square windows holds ≤ b^(D+3) values.

Hence |𝔅|/N₀ ≤ (2b^(L−3D+4) + 2b^(L−3D+3))/(b^(L−1)/2) ≤ 6b^(5−3D) =: κ_tr.

(b) **Exact cancellation below μ.** (n + sb^μ)^k ≡ n^k (mod b^μ) for k = 2, 3, so the unimodular factors at positions
< μ cancel in z_(n+u) z̄_n.

The computation:
- Lemma V of `Q-FOURFOLD.md` with q = 1 and H = R gives |Σ_J Φ|² ≤ ((N₀+R)/R)[N₀ + 2Σ_r w_r |T_r|].
- |T_r| ≤ |T′_r| + 2|𝔅|, where T′_r uses the truncated products.
- Lemma V with q = b^μ and H = S₀ on z_n := Φ_tr(n+r) Φ̄_tr(n) gives |T′_r|² ≤ ((N₀(r) + b^μ S₀)/S₀) B_r with
  B_r = N₀(r) + Σ_s w_s U(r,s) ≥ 0. The bracket is real and ≥ 0 by the positivity argument of `Q-FOURFOLD.md` Step 4.
- By (b), U(r,s) = Σ_(n∈J(r,s)) z_(n+u) z̄_n = N₀·𝓑_(r,s), the corners n, n+r, n+u, n+r+u entering as F^(1), …, F^(4).
  The twist contributes e(θr)e(−θr) = 1.
- b^μ S₀ = b^(L−3) ≤ N₀, so |T′_r|² ≤ (2N₀/S₀) B_r.
- Cauchy–Schwarz over r, with Σ_r w_r = (R−1)/2 and Σ_r w_r B_r ≤ N₀(R−1)/2 + N₀Ω𝓛, gives
  (2/N₀) Σ_r w_r |T′_r| ≤ R(2/S₀ + 2𝓛)^(1/2).
- Since R ≤ N₀: |E_J Φ|² ≤ (2/R)[1 + R(2/S₀ + 2𝓛)^(1/2) + 2Rκ_tr]. This is (R).

The class statement is `Q-FOURFOLD.md` Step 7, verbatim. □

The sum defining 𝓛 carries no absolute value inside, and Lemma R needs none. This is why the averaged form of (CT)
suffices in §5.

## 3. Theorem D: the common-translation average [P]

### 3.1 Statement

**Theorem D.** The setting:
- b ≥ 2, integers 0 ≤ μ < ℓ, M := b^(ℓ−μ), nonzero integers r and s, u := sb^μ, and h as in §1.1;
- I is a set of X consecutive integers;
- 𝔉₁, …, 𝔉₄ : ℤ/M → ℂ, and w : I → ℂ with |w| ≤ 1;
- the **common-translation average** is

      𝓓 := E_(n∈I) w(n) E_(V mod b^ℓ) ∏_c 𝔉_c^(c)(⌊((n+h_c)³ + V)/b^μ⌋ mod M);

- 0 ≤ ϖ and 1 ≤ h with ϖ + h ≤ ℓ − μ; H := b^h and T := b^(ϖ+h);
- each 𝔉_c(x) = L_c(x mod b^ϖ) · A_c(⌊x/b^ϖ⌋ mod H) · U_c(⌊x/(b^ϖ H)⌋), with |L_c| ≤ 1 and |U_c| ≤ 1;
- E_t|A_c(t)|² ≤ 1 for c = 2, 3, 4, and A₁ arbitrary.

Then

    |𝓓| ≤ 4(2 + ln H) · Γ^(1/2) · max_(ξ∈ℤ/H) |Â₁(ξ)|,     Â₁(ξ) := E_(t∈ℤ/H) A₁(t) e(−ξt/H),        (D)

where Γ := H³ Σ_(a∈(ℤ/H)³) p(a)². Here p is the law of a(n, z) := (⌊(z + E_c(n))/b^(μ+ϖ)⌋ mod H)_(c=2,3,4), with
E_c(n) := (n+h_c)³ − n³. The variables n and z are independent and uniform on I and on {0, …, b^(μ+ϖ) − 1}.

**Corollary D [P].** If 𝔉₁ is a digit product ∏_i φ_i(d_i(x)) with |φ_i| ≤ 1, then
max_ξ |Â₁(ξ)| ≤ ∏_(ϖ≤i<ϖ+h) F(φ_i). Indeed Â₁(ξ) = ∏_(i<h) φ̂_(ϖ+i)(ξb^i/H), because the digits of a uniform t are
independent. Digit products of modulus ≤ 1 at the other corners satisfy the hypotheses.

### 3.2 Proof

*Step 1 (the translate in digits; V: block decomposition in `t1_identities.py`, 20,000 random cases, 0 failures; and
`t1`'s check that A₀ equals this formula).*
- Put V′ := (V + n³) mod b^ℓ, which is uniform, and write V′ = vb^μ + z₀ with v uniform mod M and z₀ uniform below b^μ.
  Since ⌊·/b^μ⌋ mod M of an integer depends only on its residue mod b^ℓ, corner c reads (v + ⌊(z₀ + E_c)/b^μ⌋) mod M.
- Write v = v₀ + b^ϖ t + b^(ϖ+h) v₁, with v₀ < b^ϖ, t < H, v₁ < M/(b^ϖ H), and put z := v₀b^μ + z₀, which is uniform on
  [0, b^(μ+ϖ)).
- By nested floors, corner c has:
  - lower part ⌊(z + E_c)/b^μ⌋ mod b^ϖ, independent of t and v₁;
  - block value (t + a′_c) mod H, with a′_c := ⌊(z + E_c)/b^(μ+ϖ)⌋;
  - upper value v₁ + ⌊(t + a′_c)/H⌋.
- For c = 1, a′₁ = 0. For c ≥ 2, ⌊(t + a′_c)/H⌋ = ⌊a′_c/H⌋ + 1[t ≥ H − (a′_c mod H)].

So for fixed (n, z, v₁) the integrand is κ(t)·Π(t), where:
- Π(t) := A₁(t) · A₂^(2)(t + a₂) · A₃^(3)(t + a₃) · A₄(t + a₄), indices mod H and a_c := a′_c mod H;
- κ is constant on each of at most four intervals I_1, …, I_4 that partition [0, H), and |κ| ≤ 1.

*Step 2 (completion of the intervals).*
- 1_I(t) = Σ_ξ 1̂_I(ξ) e(ξt/H), where |1̂_I(ξ)| = |H⁻¹ Σ_(t∈I) e(−ξt/H)| ≤ ϰ(ξ) := min(1, 1/(2H‖ξ/H‖)), uniformly in the
  endpoints.
- Σ_ξ ϰ(ξ) ≤ 1 + Σ_(1≤ξ≤H/2) 1/ξ ≤ 2 + ln H.
- Hence |E_t κΠ| ≤ 4 Σ_ξ ϰ(ξ) |K_ξ(a)|, with K_ξ(a) := E_t e(ξt/H) Π(t).
- Averaging over (n, z, v₁) gives |𝓓| ≤ 4 Σ_ξ ϰ(ξ) E_(n,z)|K_ξ(a(n,z))|.

*Step 3 (three independent increments; lead 2 (54)).* Expand each function in its normalized discrete Fourier series.
Then

    E_(a uniform on (ℤ/H)³) |K_ξ(a)|² = Σ_(η₂,η₃,η₄) |Â₁(−ξ−η₂−η₃−η₄)|² ∏_(c≥2) |(A_c^(c))^(η_c)|²
                                     ≤ max|Â₁|² ∏_(c≥2) E|A_c|² ≤ max|Â₁|².

(Orthogonality in a₂, a₃, a₄, then Parseval.) Only the sup of Â₁ and the L² norms of the other three are used.

*Step 4 (Cauchy–Schwarz against the law).* E|K_ξ(a)| = Σ_a p(a)|K_ξ(a)| ≤ (Σp²)^(1/2)(Σ_a |K_ξ|²)^(1/2), which equals
Γ^(1/2)(E_a|K_ξ|²)^(1/2). Steps 2–4 give (D). □

### 3.3 Lemma I: the collision statistic Γ is bounded in the interior (lead 2 (44)–(51), re-derived; Lemma G is a valid bound weaker than the lead's (46)) [P]

Torus coordinates (with b^(μ+ϖ)H = b^μ T):
- Y(n) := E₂(n)/(b^μ T) = (3rn² + 3r²n + r³)/(b^μ T);
- Z(n) := E₃(n)/(b^μ T) = (3sn² + 3s²b^μ n + s³b^(2μ))/T;
- C(n) := (E₄ − E₂ − E₃)(n)/(b^μ T) = (6rsn + 3rs(r + u))/T, the moving defect (`Q-DEGREE-LOWERING.md` I1).

Then E₄/(b^μ T) = Y + Z + C.

Put Ξ(j,k,l) := E_(n∈I) e(jY(n) + kZ(n) + lC(n)), and let N_F + 1 := ⌊H/12⌋.

**Lemma I.** Let b be a prime power and H ≥ 156. Then Γ ≤ (13π²/4)³ · Σ_(|j|,|k|,|l|≤N_F) |Ξ(j,k,l)|². Moreover:

(W0) If j = k = 0 ≠ l and 12N_F|r||s| < T, then |Ξ| ≤ T/(12X|l|).

(W1) If j = 0 ≠ k, let q_k := T/gcd(T, 3ks). Then |Ξ|² ≤ 5(1 + ln q_k)(2/q_k + 1/X + q_k/X²).

(W2) If j ≠ 0, let α₀ := 3jr/(b^μ T), let a/q be the reduced form of 3ks/T (q = 1 when k = 0), and let ρ := 2|α₀|X. Then

    |Ξ| ≤ X⁻¹ (4qρ + 1) √(2/q) (12 + 2.26|α₀|^(−1/2) + 5.1 q(1 + ln q)).                   (Lemma G)

(E) Suppose further that I ⊂ [b^(L−1), b^L) with X ≥ b^(L−2), that 1 ≤ |r|, |s| < b^D, μ = L − D − 3, H² b^(2D) ≤ T, and
HT ≤ N. Then

    Σ_(|j|,|k|,|l|≤N_F) |Ξ|² ≤ 1 + 10⁶ L² (log₂ b)² b^(4D+8) (H²/T + HT/N + H⁴/N) =: E.

*Proof.*

**Collision implies closeness.** Write B := b^(μ+ϖ). If a(n,z) = a(n′,z′), then for each c:
- (z + E_c)/B − (z′ + E′_c)/B ∈ (−1, 1) + Hℤ;
- since |z − z′| < B, ‖(E_c − E′_c)/(BH)‖ < 2/H.

Applied to E₂, E₃, E₄ this gives ‖ΔY‖ < 2/H, ‖ΔZ‖ < 2/H and ‖Δ(Y + Z + C)‖ < 2/H, hence ‖ΔC‖ < 6/H.

**Fejér majorant.** Let K_N(x) = Σ_(|j|≤N)(1 − |j|/(N+1)) e(jx) = (N+1)⁻¹ (sin π(N+1)x / sin πx)² ≥ 0.
- K_N(x) ≥ 4(N+1)/π² when ‖x‖ ≤ 1/(2(N+1)).
- 6/H ≤ 1/(2(N_F+1)).
- So Σp² ≤ (π²/(4(N_F+1)))³ E_(n,n′) K(ΔY) K(ΔZ) K(ΔC). The right side is a weighted sum of |Ξ(j,k,l)|² with weights in
  [0, 1].
- H/(N_F+1) ≤ 13 for H ≥ 156.

**The cases.**
- (W0): the phase is linear with frequency 6lrs/T, and |6lrs| < T/2. So |Ξ| ≤ 1/(2X‖6lrs/T‖) ≤ T/(12X|l|).
- (W1): this is `Q-CUBES.md` Lemma 4, with q₂ ≥ q_k/2.
- (W2), Lemma G, proof:
  - Complete Gauss sum: e(an²/q) = Σ_(m mod q) c_m e(mn/q) with c_m = q⁻¹ Σ_x e((ax² − mx)/q). Then |q c_m|² =
    Σ_(x,y) e((a(x²−y²) − m(x−y))/q) = q Σ_(h: q|2ah) e(…) ≤ 2q, so |c_m| ≤ √(2/q).
  - Split I into P ≤ 4qρ + 1 subintervals on which the slow derivative 2α₀x + β varies by ≤ 1/(4q).
  - On one subinterval, at most one mode m/q brings the derivative within 1/(4q) of an integer (the translates of an
    interval of length ≤ 1/(4q) by m/q are 1/q apart).
  - The i-th nearest of the other modes stays at distance ≥ 3(i−1)/(8q). By the Kusmin–Landau inequality
    |Σ e(f)| ≤ 2/(πd) for monotone f′ with ‖f′‖ ≥ d [S, standard; e.g. Graham–Kolesnik, *Van der Corput's method of
    exponential sums* (1991), Thm 2.1], these modes contribute ≤ (16q/(3π))(1 + ln q) ≤ 5.1q(1 + ln q).
  - The nearest mode: the set where ‖f′‖ < Δ is one interval of ≤ Δ/|α₀| + 1 integers. The rest is two Kusmin–Landau
    pieces, ≤ 4/(πΔ) together. With Δ = min(1/4, 2(|α₀|/π)^(1/2)) this totals ≤ 12 + 2.26|α₀|^(−1/2).
  - Summing over the modes and the P pieces gives Lemma G.
- (E): square Lemma G, using (Σ₆ x)² ≤ 6Σx²:

      |Ξ|² ≤ 1728/(qX²) + 61.4/(q|α₀|X²) + 312q(1+ln q)²/X² + 110592 qα₀² + 3925 q|α₀| + 19968 q³α₀²(1+ln q)².

  Then sum over |j|, |k|, |l| ≤ N_F ≤ H/12, using:
  - q_k ≤ T;
  - Σ_k 1/q_k ≤ 1 + 12|s|N_F(1 + log₂ N_F)/T, since gcd(T, xy) ≤ gcd(T,x) gcd(T,y) for a prime power T and
    Σ_(k≤K) gcd(T,k) ≤ K(log_p K + 1);
  - 3|j|/(b^μ T) ≤ |α₀| ≤ 3|j|b^D/(b^μ T);
  - b^μ = Nb^(−D−3) and X ≥ N/b².

  The terms are:
  - the j ≠ 0 terms are ≪ L²(log₂ b)² b^(D+4)·HT/N (from 61.4/(q|α₀|X²)), b^(2D+3)H⁴/N (from 3925q|α₀|), and
    b^(4D+6) L²(ln b)² H⁵T/N² ≤ b^(4D+6)L²(ln b)²·H⁴/N (from the last term, using HT ≤ N);
  - the remaining j ≠ 0 terms are smaller;
  - (W1) gives ≪ L²(log₂ b)² b^(D+4)(H²/T + HT/N);
  - (W0) gives ≤ 0.023 b⁴ T²/N² ≤ 0.023 b⁴·HT/N.

  The constant 10⁶ covers all of them with room to spare. □

**Consequence (the interior).** Let the block lie in the interior, H²b^(γL) ≤ T ≤ N/(Hb^(γL)) and H⁴ ≤ Nb^(−γL) for a
fixed γ > 0, with D = o(L). Then E = 1 + O(L²(log b)² b^(4D+8−γL)) → 1, and

    |𝓓| ≤ 740 (2 + ln H)(1 + o(1)) max|Â₁|.

For the blocks used below, γ = 0.001 (§4).

**The role of the defect [P, from the proof].**
- If C ≡ const mod 1 (no defect), then lΔC ≡ 0 for all l, the l-sum in E has 2N_F + 1 terms of size |Ξ(j,k,0)|², and
  E ≥ 2N_F + 1 ≍ H: the bound fails.
- The defect is constant mod 1 exactly when T | 6rs. The observed failure is more degenerate than that (the referee's
  description, which I checked and adopt) [P]: at b = 3, ϖ = 0 (T = H = 3) and μ ≥ 1,
  - E₃/b^μ = 3sn² + 3s²b^μ n + s³b^(2μ) ≡ 0 (mod 3), so a₃ ≡ 0: corner 3 reads the same block digit as corner 1;
  - E₄ − E₂ − E₃ = 3b^μ s(2rn + r(r+u)) ≡ 0 (mod 3b^μ), so a₄ ≡ a₂: corner 4 reads the same block digit as corner 2;
  - so with the same unimodular block function A at the four corners, Π(t) = |A(t)|²|A(t + a₂)|² = 1, and |𝓓| = 1 for
    any flat A. Both the Z-increment and the defect C degenerate here, not only C (T = 3 divides 3s and 6rs). This is
    the computation `t3` at b = 3, ϖ = 0 below (|𝓓| = 1.000000; reproduced by the referee for all 8 shift pairs).
- Condition (W0), T > 12N_F|rs|, together with H²b^(2D) ≤ T, excludes this.

## 4. Theorem L: long windows with free factors on both sides of the window [P]

**Theorem L.** Fix K > 0 and ε ∈ (0, 1/16). There is b₀(K, ε) such that the following holds for every prime power
b ≥ b₀, with L = ⌈b/5⌉, **D := ⌈(4K+1)b/ln b⌉**, and μ, ℓ₃, ℓ₂ as in §1.1. Let n be uniform on an
interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2, or on a class mod b − 1 inside J; this includes I_b and A_b. Let φ_j
(j < 3L) and ψ_j (j < 2L) be cube and square digit functions with modulus ≤ 1. Assume:

(i) ∏_(μ≤j<ℓ₃) W(φ_j) ≤ b^((1/16−ε)L);

(ii) some block B = [a, a+h) of cube positions with B ⊂ [1.01L, 1.995L) and 1 ≤ h ≤ L/250 has
∏_(j∈B) F(φ_j) ≤ e^(−5Kb).

Then |E_n ∏_j φ_j(d_j(n³)) ∏_j ψ_j(d_j(n²))| ≤ e^(−Kb).

*Repair after the referee's pass.* My first statement allowed any D with (4K+1)b/ln b ≤ D ≤ L/10⁴. The proof needs the
O(D) terms of (S4) (10D from the square ℓ¹ mass and 5D/4 from the Weyl bound, 11.25D in all) to be o(εL); with D up to
L/10⁴ they reach 0.0011L, and the statement fails for ε < 3.2·10⁻⁴. With D := ⌈(4K+1)b/ln b⌉ = O(b/ln b) = o(L) they are
o(L). D is then the smallest allowed value, so the window is smallest and hypothesis (i) is weakest. (An alternative
repair, not used: any D with (4K+1)b/ln b ≤ D ≤ εL/100.)

**In words [P, arithmetic from Lemma 2 of `Q-CUBES.md`].** Condition (i) holds if the window contains at most
(1/8 − 4ε)L heavy factors (W ≤ (4 + ln b)√b) and every other window factor has W ≤ b^(ε/2); trivial factors have
W(1) ≤ 4 + ln b. Condition (ii) holds for quadratic phases on at least (10K + o(1))b/ln b positions of one block of
length ≤ L/250. Nothing is assumed about:
- the cube positions < L − D − 3 and ≥ 2L + 4D (about 2L positions);
- all 2L square positions.

*Proof.* First reduce to unimodular factors outside the windows by R0 of `Q-SQUARES.md` (the average is affine in each
factor value). Apply Lemma R on each class. It suffices to show:
- |Ω⁻¹ Σ w_r w_s (𝓑 − 𝓓)| ≤ e^(−4Kb) b^(−10)/2;
- Ω⁻¹ Σ w_r w_s |𝓓| ≤ e^(−4Kb) b^(−10)/2.

Then 𝓛 ≤ e^(−4Kb)b^(−10), and with b^(−D) ≤ e^(−(4K+1)b), (R) gives |E_J Φ| ≤ 2.3e^(−Kb)b^(−2.5) and the class average
≤ e^(−Kb). Here 𝓓_(r,s) := N₀⁻¹ Σ_(n∈J(r,s)) w_(r,s)(n) E_V ∏ 𝔉^(c)(…), as in Theorem D with weight w_(r,s).

*The diagonal.*
- |J(r,s)| ≥ N₀ − 2b^(L−3) ≥ b^(L−1)/4.
- The block B, measured from μ, has T = b^(a+h−μ). Its location gives:
  - H²b^(2D) ≤ T;
  - HT ≤ N;
  - H²/T ≤ b^(−0.006L);
  - HT/N ≤ b^(−0.001L+D+3);
  - H⁴/N ≤ b^(−0.98L).
- So E − 1 ≤ 3·10⁶ L²(log₂ b)² b^(5D+11−0.001L) → 0, because D = O(b/ln b) = o(L).
- If H < 156, enlarge B by neighbouring positions (all inside [1.01L, 1.995L)) until H ≥ 156; this only lowers
  ∏F. For b ≥ 156, h = 1 already suffices.
- Corollary D and Lemma I give |𝓓_(r,s)| ≤ 740(2 + h ln b)(1 + o(1)) e^(−5Kb) ≤ e^(−4Kb)b^(−10)/2.

*The rest, 𝓑 − 𝓓 (smoothing, then cubic Weyl × ℓ¹).*

Let f(x) := 𝔉(⌊M₃x⌋) on ℝ/ℤ and let K_A be the Fejér kernel (≥ 0, mass 1). Put f* := K_A ∗ f with A := M₃b^(4D),
and smooth the square window function in the same way with A₂ := M₂b^(4D).

(S1) **Away from cell edges.** If x is at distance ≥ η := b^(−2D)/M₃ from M₃⁻¹ℤ, then
|f*(x) − f(x)| ≤ 2∫_(|t|≥η) K_A ≤ 1/((A+1)η) ≤ b^(−2D). This uses K_A(t) ≤ 1/(4(A+1)t²) for |t| ≤ 1/2.

(S2) **Lemma C [P; V: `q10/t5_boundary.py`, worst count/bound 0.213 cubes, 0.154 squares, p ∈ {2, 3, 5, 7},
p^K ≤ 2·10⁵].** For a prime p, K ≥ 1 and E₀ ≥ 0:
- #{x mod p^K : x³ mod p^K ∈ [−E₀, E₀]} ≤ 12E₀ + 7p^(2K/3);
- the same count for x² is ≤ 16E₀ + 9p^(K/2).

*Proof.* Group x by v = v_p(x).
- For 3v < K, write x = p^v x′. Then x′³ ≡ y′ mod p^(K−3v) with |y′| ≤ E₀/p^(3v). There are ≤ 2E₀/p^(3v) + 1 values
  of y′. Each has ≤ 3 cube roots among units: the unit group is cyclic for odd p, and cubing is injective for p = 2.
  Each root lifts to p^(2v) classes mod p^(K−v). So the count is ≤ 3p^(2v)(2E₀p^(−3v) + 1).
- Sum over v < K/3, and add the ≤ p^(2K/3) values with x³ ≡ 0.
- Squares: the same, with ≤ 4 square roots of a unit. □

Consequently, the fraction of n in an interval of X ≥ b^μ integers with (n + h_c)³ within b^(μ−2D) of a multiple of b^μ
is ≤ 2(12b^(−2D) + 7b^(−μ/3)). For squares it is ≤ 2(16b^(−2D) + 9b^(−μ/2)).

(S3) **Total smoothing error.**
- Replacing the eight window factors (four cube, four square) by their smoothed versions changes 𝓑 by
  ≤ 4(49b^(−2D) + 28b^(−μ/3)) + 4(65b^(−2D) + 36b^(−μ/2)) ≤ 10³b^(−2D). Each factor has modulus ≤ 1, and
  |∏a − ∏a′| ≤ Σ|a − a′|; per factor E|f − f*| ≤ b^(−2D) + 2·Pr(near an edge).
- For 𝓓 the translate is uniform: ∫|f − f*| ≤ b^(−2D) + 2·2ηM₃ = 5b^(−2D), plus the same square term.

(S4) **Off-diagonal.** Write f* = Σ_(|ϑ|≤A) g(ϑ) e(ϑx), with g(ϑ) = 𝔉̂(ϑ mod M₃) · (1 − e(−ϑ/M₃))/(2πiϑ/M₃) ·
(1 − |ϑ|/(A+1)).
- By `Q-CUBES.md` Lemma 1 (ii) and the fibre sum Σ_(|t|≤A/M₃+1) min(1, 1/(π|t + ϑ₀/M₃|)) ≤ 3 + 4D ln b:
  Σ|g| ≤ (3 + 4D ln b) ∏_(window) W(φ_j).
- Similarly, the square window has Σ|g₂| ≤ (3 + 4D ln b)((4 + ln b)√b)^(5D+3).
- 𝓑* − 𝓓* is the sum over the frequency tuples with a := ϑ₁ − ϑ₂ − ϑ₃ + ϑ₄ ≠ 0, taken in the signed convention of the
  four corners (`t1` (5) checks the phase algebra). Each term is a cubic exponential sum over n ∈ J(r,s) with leading
  coefficient a/b^(ℓ₃).
- Since 0 < |a| ≤ 4A, the reduced denominator is q ∈ [b^(L−5D−3)/4, b^(2L+4D)].
- `Q-CUBES.md` Lemmas 3 and 5 (cubic Weyl with the divisor bound), with X ≥ b^(L−1)/4, give a bound of
  (800C(ε)(1 + 3L ln b))^(1/4) b^(εL/2) b^((−L+5D+3)/4) per term.
- So |𝓑* − 𝓓*| ≤ (3 + 4D ln b)⁸ b^(4(1/16−ε)L) b^(10D+o(D)) b^(−L/4+εL/2+5D/4+o(L)) = b^(−3.5εL+11.25D+o(L)).

Altogether, |𝓑_(r,s) − 𝓓_(r,s)| ≤ 2·10³b^(−2D) + b^(−3.5εL+11.25D+o(L)) ≤ e^(−4Kb)b^(−10)/2 for b ≥ b₀(K, ε). □

*Re-check of the proof under the restated hypothesis, line by line [P].*
- Lemma R needs 8 ≤ D ≤ L/10⁴: true for b ≥ b₀, since D = (4K+1+o(1))b/ln b and L ≥ b/5.
- b^(−D) ≤ e^(−(4K+1)b): from D ≥ (4K+1)b/ln b.
- Diagonal: H²b^(2D) ≤ T and HT ≤ N hold for B ⊂ [1.01L, 1.995L) with h ≤ L/250, since 0.006L ≥ D + 3 for large b;
  E − 1 ≤ 3·10⁶L²(log₂ b)²b^(5D+11−0.001L) → 0 because 5D = o(L); then |𝓓_(r,s)| ≤ e^(−4Kb)b^(−10)/2.
- Smoothing: 10³b^(−2D) ≤ 10³e^(−(8K+2)b) ≤ e^(−4Kb)b^(−10)/4 for large b; the b^(−μ/3), b^(−μ/2) terms are smaller
  since μ = L − D − 3 ≥ L/2.
- Off-diagonal: the exponent −3.5εL + 11.25D + o(L) ≤ −3εL for b ≥ b₀(K, ε), and b^(−3εL) ≤ e^(−4Kb)b^(−10)/4 since
  3εL ln b ≥ (3ε/5)b ln b ≫ 4Kb.
- Lemma R then gives the bound per interval and per class, as stated. Nothing else in the proof depends on D.

**What Theorem L covers, and what it does not [P].**
- It covers every configuration with fewer than about L/8 heavy window factors and a flat block. The factors at all
  square positions, and at all cube positions outside [L − D − 3, 2L + 4D), are completely arbitrary. It is two-sided
  only in that sense (free factors on both sides of the window); it is not two-sided in H1's sense.
- It does not cover configurations with Θ(L) heavy window factors beyond L/8. Those are exactly S3 and the short
  windows of W3.

**Coverage of the terms of the existence proof (the referee's count, §5 of `EX/REFEREE-Q10.md`, which I checked) [P,
arithmetic; J where marked].** In `CONDITIONAL.md` steps 3–4 a dense term f_I has these window factors:
- r/2 at I (flat, W up to (4 + ln b)√b/2);
- s at the other middle positions (W ≤ b^(σ/4));
- v_ψ = 1_𝐃 e(ψ) at the two g-ends: about 0.02L positions, heavy for general ψ;
- inclusion–exclusion indicators 1_S at the exterior window positions [L − D − 3, L) ∪ [2L, 2L + 4D): O(D) heavy ones.

So hypothesis (i) holds when |I| ≤ (1/8 − 3ε)L − 0.02L − O(D) ≈ (0.105 − 3ε)L, uniformly in ψ and 𝐃. Hypothesis (ii)
needs ≥ 20Kb/ln ln b flats of F ≤ η_b in one block; pigeonhole gives ≥ τL/246, enough once ln ln b ≥ 2.5·10²¹K
(astronomical, of the same kind as `CONDITIONAL.md` §5). Hence Theorem L bounds:
- every dense f_I with τL ≤ |I| ≲ (0.105 − 3ε)L;
- in the exploration form, every leaf with ≲ (0.105 − τ − 3ε)L unexplored positions (my first version wrote
  (1/8 − 4ε − τ)L, omitting the 0.02L ends and the O(D) exterior; repaired).

`Q-CUBES.md` C1/C2 cover none of these terms: every term carries 1_S at all exterior positions, so their gaps are never
trivial. Theorem L does not cover the bulk of the terms (|I| near L/2) or the leaves with short explored windows. So the
open hypothesis shrinks only to "H1 (or W3) for those terms" [J: a real but small step], and **nothing unconditional
about existence follows**.
- It does not answer the single-flat question of `Q-CUBES.md` O2. Lemma R loses a fourth root, so one flat digit
  (|𝓓| ≲ b^(−1/2+o(1))) gives at best b^(−1/8+o(1)).

## 5. The remainder: (CT), the lead's moment route, and what is ruled out

### 5.1 The open statement and Proposition S

**(CT_K) [open].** There are b₀ and a choice D = D(b) with (4K+1)b/ln b ≤ D ≤ L/10⁴ such that the following holds for
every prime power b ≥ b₀ and every interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2. For every family of window digit
functions φ_j (μ ≤ j < ℓ₃) and ψ_j (μ ≤ j < ℓ₂) of modulus ≤ 1, with 𝓑, 𝓓 as in §§2–4,

    |Ω⁻¹ Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s (𝓑_(r,s) − 𝓓_(r,s))| ≤ e^(−4Kb) b^(−10)/2.

(CT_K) involves no flatness at all. The pointwise version (|𝓑_(r,s) − 𝓓_(r,s)| ≤ … for each (r,s)) is stronger and
also suffices. The lead's (60) is the pointwise version for block products with four independent corners, at precision
b^(−Ω(D)).

**Proposition S [P].** (CT_K) with K > 2.53 implies H1 (`CONDITIONAL.md` §2) with this K, for every c* > 0 and every
flatness threshold η_b → 0, once b is large. Hence (CT_K), H2 and H3 together imply the conclusion of the conditional
theorem. It also implies Lemma S3 (full) and W3(ν) for every ν.

*Proof.*
- Take an H1 instance, apply R0 to the free factors, and apply Lemma R on each class.
- Split [1.01L, 1.99L) into at most 246 consecutive blocks of length h₀ = ⌊L/250⌋ (the last one ending below 1.995L).
  One block contains at least c*L/246 positions of 𝒥, so its ∏F ≤ η_b^(c*L/246) ≤ e^(−5Kb) for b ≥ b₀(K, c*).
- From here the proof of Theorem L applies, with (CT_K) in place of (S1)–(S4). □

So the whole two-sided difficulty for cubes is the flatness-free comparison (CT). The flats are used once, inside
Theorem D.

**(CT) fails for window functions that are not digit products.** The remark is the referee's (`EX/REFEREE-Q10.md` §4,
labelled there [J, with a sketch] using random signs off the image). The following deterministic version I proved after
the referee's pass; it is **not re-checked** by anyone.

*Claim.* Let V₀ := {⌊m³/b^μ⌋ mod M₃ : m ∈ J}, the window values attained on J, and take as window function at all four
corners 𝔉 := 1_(V₀), which is real, bounded by 1 and not a digit product. Take square weight 𝔊 ≡ 1. Then for every
(r, s):

    𝓑_(r,s) = |J(r,s)|/N₀ ≥ 1 − 4/b²   and   0 ≤ 𝓓_(r,s) ≤ |V₀|/M₃ ≤ b^(−5D−3).

So |Ω⁻¹Σ w_r w_s(𝓑 − 𝓓)| ≥ 1 − 4/b² − b^(−5D−3), far above the target of (CT_K).

*Proof.*
- For n ∈ J(r,s) all four corners n + h_c lie in J, so every X_c(n) ∈ V₀ and the product is 1. Then 𝓑_(r,s) =
  |J(r,s)|/N₀ ≥ (N₀ − 2b^(L−3))/N₀ ≥ 1 − 4/b², using N₀ ≥ b^(L−1)/2.
- In 𝓓, by Step 1 of §3.2, corner 1 reads v + ⌊z₀/b^μ⌋ = v (z₀ < b^μ), with v uniform mod M₃. The product of four
  indicators is ≤ 1_(V₀)(v), and it is ≥ 0. So 0 ≤ 𝓓_(r,s) ≤ (|J(r,s)|/N₀)·|V₀|/M₃, with |V₀| ≤ |J| ≤ b^L and
  M₃ = b^(L+5D+3). □

So any proof of (CT_K) must use the digit-product form of the window functions; (61) alone does not say this. The
referee's random-sign version (`Q-DEGREE-LOWERING.md` Lemma 5: g = 1 on V₀, random signs elsewhere) shows more: the
failure persists for window functions with a small Fourier sup, so no flatness hypothesis on 𝔉 rescues (CT) without the
product structure [J, the referee's sketch; not written out here].

### 5.2 The lead's moment route to (CT) (lead 3 §§1–4), checked [P]

**(67) Telescoping [P; V: `t1`, b = 3 with L = 3, D = 1 and b = 2 with L = 4, D = 2; defect ≤ 7.4·10⁻¹⁵].** For
0 ≤ k ≤ ℓ := ℓ₃, define A_k by replacing (n + h_c)³ by (n + h_c)³ + b^k V, with V uniform mod b^(ℓ−k), and averaging
over r, s and n as in 𝓛. Then:
- A_ℓ = the 𝓑-average and A₀ = the 𝓓-average (Step 1 of §3.2);
- A_(k+1) − A_k = Σ_(a=1)^(b−1) T_(k,a), with T_(k,a) the same average weighted by e(aV/b).

The second item holds because 1[b | V] = b⁻¹ Σ_(a mod b) e(aV/b), and V conditioned on b | V is b·(uniform mod
b^(ℓ−k−1)).

**(72), (74) [P; V: `q10/t4_deletion.py`, six random row spaces, sup|P| found inside [Z^(1/2m), N_m^(1/2m) Z^(1/2m)] every
time].** Let rows ω be distributed by some law, with coordinates Y_j(ω) ∈ [𝔥_j], χ(ω) unimodular, and
P(z) := E χ(ω) ∏_j z_(j,Y_j(ω)) for z in a torus. Then:
- Z_m := ∫|P|^(2m) dz = E[bal · ∏_i χ(ω_i)^(ε_i)], where bal is the event that the first m and the last m of 2m
  independent rows have equal histograms in every coordinate;
- Z_m^(1/2m) ≤ sup_(|z|≤1) |P| ≤ N_m^(1/2m) Z_m^(1/2m), with N_m := ∏_j C(𝔥_j + m − 1, m).

The first holds by orthogonality of the z_(j,x). For the second: P^m has at most N_m monomials, so
|P^m| ≤ N_m^(1/2)(Σ|coeff|²)^(1/2) = N_m^(1/2) Z_m^(1/2).

**Deletion lemma (83)–(84) [P].** Let ∼ be a symmetric relation on rows (it may be reflexive), and put
p* := sup_ω P(ω′ ∼ ω). Let Z^sep be Z_m restricted to tuples with no pair ω_i ∼ ω_(i′). Then

    |Z_m − Z^sep| ≤ e Σ_(v=2)^(2m) (2e m √p*)^v Z_m^(1−v/(2m)),   hence   Z_m^(1/2m) ≤ max((2|Z^sep|)^(1/2m), 8e·m√p*).

*Proof.*
- Insert ∏_(i<i′)(1 − 1[ω_i ∼ ω_(i′)]) = Σ_G (−1)^(|E(G)|) ∏_(G) 1[∼], under the z-integral that imposes bal.
- Group the graphs G by the set U of their non-isolated vertices (|U| = v) and by their components on U.
- The isolated rows integrate, for fixed z, to P(z) or P̄(z): modulus |P(z)|^(2m−v).
- For a component on s vertices, the alternating sum over connected spanning subgraphs of the neighbour graph has
  modulus T_Γ(1, 0) ≤ T_Γ(1, 1) = #spanning trees. This is the Tutte-polynomial form of the tree-graph bound [S, standard;
  Tutte's activity expansion].
- A fixed tree has E∏1[∼] ≤ p*^(s−1): remove leaves one at a time.
- The forests on U with no singleton components number ≤ (v+1)^(v−1) (rooted forests, Cayley), and have
  v − #components ≥ v/2 edges.
- C(2m, v)(v+1)^(v−1) ≤ (2m)^v e^(v+1)/(v+1)!·(v+1)^v ≤ e·(2em)^v.
- Hölder gives ∫|P|^(2m−v) ≤ Z_m^(1−v/2m).

For the second form, put x := 2em√p*/Z_m^(1/2m). If x ≤ 1/4, the sum is ≤ eZ_m x²/(1 − x) ≤ 0.23Z_m, so
|Z^sep| ≥ Z_m/2. Otherwise Z_m^(1/2m) < 8em√p*. □

[V: `t4`, (84) holds in all six cases, but the right side exceeds 1 in every case: vacuous at computable sizes.]

**(79) Rare neighbours [P].** Fix δ ∈ (0, 1/100) and a partition of the cube window into consecutive blocks of length
in [δL, 2δL] (repair after the referee's pass: the count of collections below needs the lower bound δL; with blocks of
arbitrary length the count is ≤ 2^(L+5D+3), which also suffices asymptotically). Call
two rows neighbours if, in some corner, their words agree on whole blocks of total length ≥ 5δL. Then
p* ≤ 4·2^(1/δ+1)(b^(−5δL) + b^(−L/4+o(L))).

*Proof.* Take a sub-collection of length g ∈ [5δL, 7δL] (7δ < 1/4).
- The indicator of the prescribed digits, as a function of m = (n + h_c)³ + b^kV mod b^(ℓ₃), has mean b^(−g).
- Its Fourier coefficients vanish at the frequencies ϑ with 1 < q_ϑ | b^μ (`Q-CUBES.md` Lemma 1 (iv)), and its ℓ¹ mass is
  ≤ (3 + μ ln b)(4 + ln b)^(L+5D+3) = b^(o(L)) (Lemma 1 (ii)–(iii)).
- Every remaining frequency has q_ϑ > b^μ, so `Q-CUBES.md` Lemma 3 gives b^(−L/4+o(L)), uniformly in (r, s, V).
- There are at most 4 corners and 2^(1/δ+1) collections. □

**(SB_dig) [open; the lead's (SB) in its digit form].** Fix δ ∈ (0, 1/100), C ≥ 3 and η > 0. The statement is
quantified over **every** interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2 (repair after the referee's pass: the row law
depends on J, and (CT_K) is quantified over J).
- Rows are ω = (r, s, n, V): (r, s) with probability ∝ w_r w_s |J(r,s)|, n uniform on J(r,s), and V uniform mod
  b^(ℓ₃−k).
- The coordinates are the digits of ⌊((n+h_c)³ + b^kV)/b^μ⌋ at the window positions and of ⌊(n+h_c)²/b^μ⌋ at the
  square window positions, for c = 1, …, 4.
- m := ⌈Cb⌉. The event 𝓔 requires bal in every digit coordinate and no neighbouring pair in the sense of (79).

The assertion: for b ≥ b₀, every such J, all 0 ≤ k < ℓ₃ and 1 ≤ a < b, |E[1_𝓔 e((a/b) Σ_i ε_i V_i)]| ≤ b^(−2mηD).

**Strength.** (SB_dig) implies (CT_K) (Proposition SB), so as a hypothesis it is **at least as strong** as (CT_K), not
weaker: it bounds each of the ≤ b³ telescoping terms separately, at the 2m-th moment, on the deleted balanced event. The
referee also observes [P, his §6; I checked it]: for μ ≤ k < ℓ₃, corner 1's digit at position k of n³ + b^kV is
(d_k(n³) + V) mod b with no carry in, so on the balanced event e((a/b)Σε_iV_i) = e(−(a/b)Σε_i d_k(n_i³)); for these k the
V-twist is a digit twist of the base points' cubes.

**Proposition SB [P].** If (SB_dig)(δ, C, η) holds with D := ⌈(4K+2)b/(η ln b)⌉ and D ≤ L/10⁴, then (CT_K) holds.

*Proof.*
- Each T_(k,a) = c₀P(z) with 0 ≤ c₀ ≤ 1, and z the window digit functions.
- The number of coordinates is d = 4(L + 5D + 3) + 4(5D + 3) ≤ 5L ≤ 1.01b, each with alphabet b. Using
  C(b+m−1, m) ≤ (e(b+m−1)/(b−1))^(b−1), (74) gives N_m^(1/2m) ≤ exp((d/(2C)) ln(e(C+2))) ≤ e^(b/2) for C ≥ 3.
- By the deletion lemma and (79), |T_(k,a)| ≤ e^(b/2) max(2b^(−ηD), 8eCb·b^(−2.5δL+o(L))).
- Summing ℓ₃(b − 1) ≤ b³ terms gives ≤ e^(−(4K+1)b)b³ ≤ e^(−4Kb)b^(−10)/2 for large b. □

The lead's own remarks on (SB) are [L, not checked]: that the probability of balance alone cannot give it, and its
interpretation as "distributed reconstruction".

### 5.3 The lower bound (61) and what it rules out [P]

Let ν_(r,s) be the empirical law of (X₁, …, X₄)(n) on (ℤ/M₃)⁴ over the X ≤ N values of n. Let ν̄ be its average over
common translations x ↦ x + t(1,1,1,1), and ρ := ν − ν̄.
- Averaging over the translation group is an orthogonal projection, so ‖ρ‖₂² = ‖ν‖₂² − ‖ν̄‖₂².
- ‖ν‖₂² ≥ 1/X, since the support has ≤ X points.
- ‖ν̄‖₂² ≤ ‖ν̄‖_∞ ≤ 1/M₃, since every orbit has M₃ points.
- Parseval: Σ_ϑ |ρ̂(ϑ)|² ≥ M₃⁴(1/X − 1/M₃) ≥ M₃⁴/(2N).

𝓑 − 𝓓 (without the square weight) is Σ_ϑ G(ϑ) ρ̂(−ϑ), where G is the tensor of the four normalized window transforms
and ‖G‖₂ ≤ 1. Hence:
- for one (r,s), sup over ‖G‖₂ ≤ 1 of |Σ G ρ̂| = ‖ρ̂‖₂ ≥ M₃²(2N)^(−1/2) = b^(3L/2+10D+6)/√2;
- for the operator from ℓ²(frequencies) to L² of the shift law w_r w_s/Ω, with Ω ≤ b^(2D), the norm is
  ≥ b^(3L/2+9D+6)/2;
- the same holds for the averaged functional of (CT), since the averaged ρ̄ is supported on ≤ Nb^(2D) points.

**Ruled out:** every proof of (CT), pointwise or averaged, that uses about the window functions only ‖G‖₂ ≤ 1. This
includes the dual large sieve over the two shifts, and any Cauchy–Schwarz in the frequency variables without further
structure. This is the ℓ² counterpart of `Q-DEGREE-LOWERING.md` Lemma 5 (sup norm).

**Not ruled out:**
- ℓ¹ arguments, which use Σ|G| (Theorem L);
- arguments that keep the tensor or product structure: the moment route of §5.2 uses only the separate histograms, so
  N_m counts histograms per coordinate.

The exclusion of §5.1 (failure of (CT) for window functions that are not digit products) is stronger and more
relevant than (61): it excludes every argument valid for all bounded window functions.

The lead's (63) (one corner, identical rows) is a special case [P, the same Parseval argument: Σ_(H≠0)|ν̂|² ≥ M₃/X − 1].

### 5.4 The lead's low-conductor model, Proposition 2's diagonal, the pruning and (41)

These are not used anywhere above. Status:

- **Operator bound (10) [P].**
  - The points Y(n) are distinct, monotone and lie in [0, 3b^(−3D)). Their spacing is ≥ 6b^(L−1)/b^(2L+4D).
  - The dual large sieve gives E_n |Σ_(|i|≤A) a_i e(iY(n))|² ≤ (2A + b^(L+4D+1))‖a‖²/X ≤ b^(9D+O(1))‖a‖², and the
    same for Y(n + u).
  - Cauchy–Schwarz in n gives ‖𝓜_e‖ ≤ b^(9D+O(1)) for any |w| ≤ 1.
- **Proposition 1 [P], with the constant the proof gives.**
  - Its set 𝓔 has |𝓔| ≤ (number of arcs ≤ b^(80D)) × (preimages ≤ (4Aα + 2)(2ε₀/α + 1) ≤ b^(22D+O(1))) = b^(102D+O(1)).
    Here α = 3B³s/M₃ and ε₀ = b^(−L+12D).
  - So |𝒫| ≤ b^(111D+O(1)) ∏_(j∈S) F(φ_j)². The lead's b^(120D) is a valid, weaker bound.
  - The pieces: (8) holds by Parseval for the Fejér-smoothed coefficients (‖g‖₂ ≤ 1), and (9) by
    ‖g‖_∞ ≤ ∏_S F (Corollary D's factorization at real frequencies).
- **Proposition 2, diagonal part (lead 1 §§4.2–4.4) [L, read, not re-derived].** I followed:
  - Young's inequality (19) (two ℓ¹ norms and two ℓ² norms; correct by Cauchy–Schwarz);
  - the uniqueness of a/q for fixed e (from (22));
  - the membership e ∈ 𝓔 for q ≤ b^(40D);
  - the rectangle decomposition (27)–(29) and the Gauss-factor operator (30)–(32).

  I found no error. I did not redo the constants, and I did not check that the square-frequency coefficient α₂ always
  fits the radius b^(−L+12D) of (11).
- **Pruning (lead 2 §4) [P, conditional on that Proposition 2 diagonal argument].** Checked line by line:
  - Telescoping ∏A − ∏A^big = Σ_j (∏_(i<j) A_i^big) A_j^small (∏_(i>j) A_i) is exact.
  - Each error term is a 𝓓-type average to which Theorem D applies with the small factor as A₁. Its other three
    same-block functions are originals or big parts, with L² ≤ 1 because pruning is an orthogonal projection. The
    other blocks have sup ≤ b^(D Σ_(i<j) E_i).
  - This gives (58). (59) follows from the operator bound with one small factor, whose real-frequency sup is
    ≤ (2 + ln H)b^(−E_j D).
  - The unpruned (non-interior) digits number ≤ (8δ + 2γ)L + 5D + 3 per word, so the pruned word has ∏W ≤ b^(0.042L+o(L)).
  - Smoothing is no obstacle: Fejér smoothing is a probability convolution, so each term is a 𝓓 with constant offsets,
    and Theorem D is uniform in them (the z-variable absorbs them).

  So (41) holds if Proposition 2's diagonal argument holds [L]. Neither is needed for H1, S3 or W3, because Theorem D
  bounds the whole 𝓓 directly as soon as one block is flat. The lead's (BC) and (41) concern configurations without
  flats, which the chain never meets.

## 6. The implication to the Rudin–Shapiro sequence along cubes (lead 3 §7)

**Proposition RS [P].** Let r(n) = (−1)^(Σ_j d_j(n) d_(j+1)(n)) be the binary Rudin–Shapiro sequence. Assume
**(CT_blk, base 2)**. For each fixed δ ∈ (0, 1/100), as L → ∞ with D = D(L) → ∞ and D = o(L), the following holds
uniformly:
- over intervals J ⊂ [2^(L−1), 2^L) with |J| ≥ 2^(L−2);
- over four corner functions, each a product of functions of modulus ≤ 1 of the blocks of a fixed partition of the
  window [μ, ℓ₃] into consecutive blocks of length in [δL, 2δL]; the four corners may differ;
- for the average over r and over even s (u ≡ 0 mod 2^(μ+1)).

The assertion is Ω⁻¹ Σ w_r w_s (𝓑 − 𝓓) → 0. Then X⁻¹ Σ_(n<X) r(n³) → 0.

*Proof.*
- **Differencing.** Apply Lemma R with b = 2 (the constants change by absolute factors; the cut is one digit higher) to
  Φ(n) = r(n³):
  - pairs (j, j+1) with j ≥ ℓ₃ cancel where there is no carry;
  - with u ≡ 0 mod 2^(μ+1), pairs with j + 1 ≤ μ cancel exactly;
  - the corner word is G(x) = ∏_(μ≤j<ℓ₃)(−1)^(x_j x_(j+1)) on the window [μ, ℓ₃].
- **Expansion into block products.** At each of the ≤ 1/δ + 1 junctions between blocks, expand
  (−1)^(xy) = Σ_(c∈{0,1}) 1[x = c](−1)^(cy). This writes G as a sum of ≤ 2^(1/δ+1) block products. The four-fold
  product is then a sum of ≤ 2^(4/δ+4) four-corner block products, to which (CT_blk) applies.
- **The diagonal.** For each 𝓓, take the block of corner 1 nearest to the middle of the window:
  - its function is A(t) = r(t)·1[t_(h−1) = c′]·(−1)^(c t₀);
  - with P_k(z) := Σ_(t<2^k) r(t) z^t and the recursion P_h = P_(h−1) + z^(2^(h−1)) Q_(h−1), the sum Σ_t A(t) z^t is
    P_(h−1)(±z) or (±z)^(2^(h−1)) Q_(h−1)(±z);
  - |P_k|² + |Q_k|² = 2^(k+1) on |z| = 1, so max_ξ|Â| ≤ 2^(−h/2) exactly.
- **Interior.** Lemma I holds with b = 2:
  - the Gauss-sum bound |c_m| ≤ √(2/q) holds for q = 2^k;
  - T = 2^(L/2+O(δL)) and H = 2^h with h ∈ [δL, 2δL], so H²/T, HT/N and H⁴/N are 2^(−Ω(L)), and E → 1.
- So |𝓓| ≤ 740(2 + h ln 2)(1 + o(1))2^(−h/2) → 0 for each of the finitely many products.
- Lemma R then gives E_(n∈J) r(n³) → 0, and a dyadic decomposition of [0, X) gives the claim. □

**Literature, as far as the record supports it [R, `Q-LITERATURE.md` §2].**
- Rudin–Shapiro along squares is proved: Mauduit–Rivat, Trans. AMS 2018 (#2), and Müllner, Canad. J. Math. 2018 (#5).
- Thue–Morse along cubes is proved: Spiegelhofer, arXiv:2308.09498 (#10).
- "Rudin–Shapiro (a Fourier-flat digital function) along cubes" was searched for and not found. A 2021 survey,
  arXiv:2105.03086, is recorded from a search snippet only [S] as listing Rudin–Shapiro along polynomials of degree ≥ 3
  as open.

I did not search further (rule: no network services).

**Comparison of regimes.**
- (CT_blk, base 2) and our (CT_K) are not special cases of each other [P, by their quantifiers]. They differ in:
  - parameter sets: b = 2 fixed with L → ∞, against b → ∞ with L = ⌈b/5⌉;
  - function classes: block products with four independent corners, against digit products identical at the four
    corners together with square weights;
  - precision: o(1), against e^(−4Kb)b^(−10) ≈ N^(−20K/ln b).
- Proposition RS does not transfer to (CT_K) [P]. The Rudin–Shapiro word is not a digit product in any base: the
  adjacent-pair factors couple neighbouring digits. The junction expansion produces different block products at
  different corners.
- The liaison's summary ("(60), in a fixed base, at least as strong as Rudin–Shapiro along cubes") is correct only for
  the block, four-corner version. It does not apply to the statement our chain needs.
- Whether (CT_K) is easier or harder than the base-2 statement [J]:
  - easier in precision, since only N^(−O(1/ln b)) is needed;
  - harder in uniformity, since the constants must be uniform as the alphabet b grows with L;
  - the moment route fits our regime well: at m = Cb the histogram loss N_m^(1/2m) is e^(O(L/C)), affordable against
    e^(−Kb).

  I know of no reduction in either direction.

## 7. Tests [V]

All tests ran on the M4 (`~/claude/exq-q10/`, batch `run.sh`, one process at a time under `nice -n 19 timeout`), except
`t5_boundary.py`, which ran on ivory under the IVORY-RULES wrapper (load 0.43, under a second). Outputs are copied to
`EX/q10/`. Theorems D, L and Lemma I are asymptotic: (D) with the bound of Lemma I is vacuous (> 1) at every computable
size. So the tests check each step separately.

| step | script / output | parameters | result (worst ratio; ≤ 1 required) |
|---|---|---|---|
| exploration identity §1.3 | `t1_identities.py` → `t1.out` | 20 instances × 2 rules, \|Π\| = 9, m ≤ 5 | rel. error 8.6·10⁻¹⁴, leaf sets exact |
| (5) diagonal phase, Y(n+u) = Y(n) + C(n) | `t1` | 5000 random integer cases | 0 failures |
| (88) alternating sum of the four words | `t1` | 5000 cases, b ≤ 13, with the translate b^kV | 0 failures |
| block decomposition (§3.2 Step 1) | `t1` | 20,000 cases, b ∈ {2, 3, 5, 7} | 0 failures |
| A_ℓ = 𝓑, A₀ = 𝓓 (two formulas), (67) | `t1` | b = 3 (L = 3, D = 1, r ∈ {1, 2}); b = 2 (L = 4, D = 2, s = ±1); random F on ℤ/M | errors ≤ 6·10⁻¹⁷; telescoping defect ≤ 7.4·10⁻¹⁵ |
| automaton evaluation of 𝓓 (used by `t3`) | `t3_adv.c`, flag 1 | b = 3 (L = 4); b = 2 (L = 5); against brute force over V mod b^ℓ | agree to 12 digits |
| (W2) Lemma G per term | `t2_collision.c` → `t2.out`, `t2_summary.txt` | 18 configurations, every block position, \|j\|,\|k\|,\|l\| ≤ 3 (2 for H = 49) | 0.128 |
| (W1) Lemma 4 per term | same | same | 0.200 |
| (W0) geometric sum | same | same | 1.000 (equality at frequencies ≡ 0 mod 1, where Ξ = 1) |
| summed bound vs Σ\|Ξ\|² | same | same | 0.076 |
| Theorem D, Step 2 (\|𝓓\| ≤ T_mid) | `t3_adv.c` → `t3.out`, `t3_summary.txt` | 60 optimizers, all block positions; b = 3 (L = 8, 9; h = 1, 2), b = 5 (L = 6), b = 7 (L = 5) | 0.250 |
| Theorem D, Step 4 (Cauchy–Schwarz against p) | same | same | 0.998 |
| Theorem D, Step 3 (Parseval) | same | same | 1.000 (equality for flat quadratic blocks, \|Â₁\| constant) |
| (D) overall with the actual Γ | same | same | 0.098 |
| Lemma C (boundary counts) | `t5_boundary.py` → `t5.out` | p ∈ {2, 3, 5, 7}, p^K ≤ 2·10⁵ | 0.213 (cubes), 0.154 (squares) |
| (72)/(74) | `t4_deletion.py` → `t4.out` | 6 random row spaces, m = 2, 3 | inside the bounds every time |
| deletion lemma (84) | same | same | holds, but vacuous (right side > 1) |

Not tested separately:
- the Fejér step of Lemma I, vacuous at computable H: N_F + 1 = ⌊H/12⌋ ≤ 4;
- Lemma R (24b^(5−3D) > 1 at computable D);
- Theorem L as a whole.

**Γ against L, the kill test of the liaison for (44).** At b = 3, h = 2, the minimum of Γ over the interior positions is:

| L | 9 | 10 | 11 | 12 |
|---|---|---|---|---|
| minimum Γ | 1.023 | 1.0086 | 1.0044 | 1.0022 |

The same pattern holds at b = 5 (L = 5 to 8: 1.059 → 1.0002) and at b = 7 (L = 5 to 7: 1.061 → 1.0005). No growth with L
appears at fixed relative position. Γ is large only at the ends of the window, and stable in L there:
- the bottom ϖ = 0 gives Γ ≈ 27 (b = 3, h = 2), 5.0 (b = 5) and 7.1 (b = 7);
- the top gives up to 2799 (b = 7, h = 2).

**Adversarial search against Theorem D (`t3_adv.c`).** For every block position, the corner-1 block carries the flat
phases e(d²/b). All other 4(ℓ₃ − μ) − h digit functions and the weight w(n) are free. The search is exact coordinate
ascent (𝓓 is multilinear once w = phase of G(n)), with 8 sweeps and 6 restarts: all ones, copy, perturbed copy, and
three random starts. Results (from `t3_summary.txt`):
- Interior positions (I1 = I2 = I3 = 1 with γ = 0 in `t3.out`): |𝓓|/‖Â₁‖_∞ ∈ [1.000, 1.31]. So |𝓓| ≈ ‖Â₁‖_∞ is attained, for example by all other factors ≡ 1:
  the bound is sharp up to its constant.
- The window ends: |𝓓| → 1:
  - b = 3, ϖ = 0, h = 1: |𝓓| = 1.000000, a genuine box because T | 6rs (§3.3);
  - b = 5, top position: 0.990;
  - b = 7, top position: 0.997.

  This confirms that the interior condition of Lemma I is needed at both ends.
- The proved chain held at every one of the 60 optimizers.
- The search is a local search, so these are lower bounds for the true maxima. Random starts alone stall at 0.15–0.4.
  The control with a non-flat block (A₁ ≡ 1, b = 5, L = 6, ϖ = 4) reaches |𝓓| = 1, but trivially, from the all-ones
  start.
- |𝓑_w| (the box with the same weight) is printed for illustration. It is within 0.16 of |𝓓| in every case. This says
  nothing about (CT) asymptotically.

## 8. Consequences, and comparison with the record

**For the chain of `Q-ROUTES.md` §0 [P].**
- H1 ⟸ (CT_K) (Proposition S). The conditional theorem therefore holds with (CT_K) (K > 2.53), H2 and H3. A new item
  for §0: "(CT_K) + H2 + H3 ⇒ existence at the model rate".
- H1 ⇒ W3(ν) ⇒ S3, and W3(ν) can replace H1 (Proposition W).
- Theorem L proves W3(ν) for the leaves λ whose explored window P_λ misses fewer than about (0.105 − τ − 3ε)L middle
  positions (§4, Coverage; light factors have W ≤ b^(σ/4) ≤ b^(ε/2)), and it bounds the dense terms f_I with
  τL ≤ |I| ≲ (0.105 − 3ε)L. It does not reach the bulk of the terms (|I| near L/2).
- Theorem L proves (CT_K) for every configuration of window weight ≤ b^((1/16−ε)L).

**What does not follow:** nothing unconditional about existence. The leaves with short windows (S3 among them) need
(CT_K) for configurations with Θ(L) heavy window factors, which is open.

**Against `Q-CUBES.md` [P, by comparing hypotheses].**

- *Theorem A and C1–C2.* These have:
  - one copy and no differencing;
  - a heavy budget ≤ (Δ/2 − ε)L ≤ L/2;
  - arbitrary factors only at LOW (< κL) and TOP (≥ (3 − ρ)L for cubes, ≥ (2 − ρ)L for squares);
  - trivial factors on the gaps.

  Theorem L has a heavy budget < L/8 in the window and needs a flat interior block, but allows arbitrary factors
  everywhere outside the window, on both sides. For instance, C2's example gaps (cube [0.05L, 0.65L) ∪ [2.05L, 2.95L),
  square [0.05L, 0.35L) ∪ [1.45L, 1.95L)) may now carry arbitrary factors. Each theorem covers instances the other does
  not.
- *O1* (pure Lemma Q beyond L/2): untouched.
- *O2*: its clause "any factors occupy the gaps" is settled for configurations with < L/8 heavy window factors and a
  flat block (Theorem L). Its main clause (Θ(L) arbitrary heavy band factors) is reduced to (CT_K) (Proposition S) and
  stays open. Its single-flat question is not answered (§4, last item).
- *§5 route 1, judgement*: it said "no step of this route uses or preserves Fourier flatness … from the second step on
  the configuration is U³ or higher, where quadratic digit phases cancel identically". **That judgement was wrong for
  the common-translation part.** After both steps, 𝓓 is controlled by the Fourier sup of one block of one corner
  (Theorem D), through the three increments Y, Z, C of which the third is the moving defect (except at degenerate
  blocks such as b = 3, ϖ = 0, §3.3). Replacement sentence (the referee's wording, which I adopt): "That judgement was
  wrong: after both steps the common-translate part is controlled by the flatness of one block (Theorem D). The
  remainder 𝓑 − 𝓓 does not involve flatness, and is open." No flatness bound on 𝓑 can hold for window functions that
  are not digit products (`Q-DEGREE-LOWERING.md` Lemma 5; §5.1).

**Against `Q-DEGREE-LOWERING.md` [P for the comparison, J where marked].**
- Its proved statements stand: I1–I3, the box-norm identity, Lemma 4, and Lemma 5.
- Its judgement, verdict item 2 ("degree lowering has nothing to lower except box → mean, and that step is no easier
  than Lemma Q"), is not contradicted but is now sharpened.
  - The lead's route does not lower the degree of the box norm. It goes around it: 𝓑 = 𝓓 + (𝓑 − 𝓓).
  - The common-translate part 𝓓 (an intermediate between the box and the mean of that sentence) is fully handled by
    Theorem D. This is the first lemma of `Q-LITERATURE.md` route 3 (control of
    the nonlinear configuration by a U¹/U²-type Fourier sup), true for the common translate at block level and false
    for the box itself (Lemma 5).
  - The remainder 𝓑 − 𝓓 is (CT_K), which by Proposition S carries the whole strength of H1 for the cube part [J that it
    is "no easier than Lemma Q"; not proved].
- Its stopping point stands, and is now identified exactly: it is (CT_K), the step from the box to its common
  translate, which is not passed. Everything after it is proved (Theorem D, Lemma I), and (CT_K) suffices for H1
  (Proposition S); "no easier than Lemma Q" remains a judgement. (My first version said "its stopping point is passed
  for 𝓓", which was misleading; withdrawn after the referee's pass.)

**Against `Q-FOURFOLD.md` §5 [P].**
- Its statement that the squares' diagonal step (a convolution of |𝔉̂|²) fails for cubes remains correct. Theorem D is a
  different argument that uses the moving defect instead of needing it constant.
- Its judgement that the window length is fatal is wrong for 𝓓, which has no window restriction.
- For 𝓑 − 𝓓 the window length is why the ℓ¹ part of Theorem L stops at L/8 heavy factors. In Corollary Q for squares
  it is the window < L/5.

**Against the prompt's stops (as recorded by the liaison).**
- Stop 2 (diagonal) is passed by Theorem D. No carry step and no complete cubic sums are needed: the block
  decomposition is exact.
- Stop 3 and stop 5 stand for 𝓑 − 𝓓.
- Stop 6 is consistent with Theorem D: flatness is used once, on the undifferenced block of corner 1.

## 9. Steps of the lead that were wrong or had a gap

1. **(46): my correction is withdrawn** (after the referee's pass, `EX/REFEREE-Q10.md` §9 item 1, which I checked). My
   first version said (46) omits a factor (1 + qρ). It does not: the lead counts as near all modes that are stationary
   or within 1/q of stationary over the whole n-range, b^(O(D))(1 + |j|q/T) of them (this includes the case where the
   derivative range is longer than 1/q), and applies Kusmin–Landau over the whole range only to the others, whose
   derivative ranges stay at distance ≥ i/q from ℤ; their sum is ≪ √q log q/X. So (46) holds up to b^(O(D)). My Lemma G
   (pieces, one near mode per piece) is what I proved; it is valid but weaker. **No proved claim of this report is
   affected**: Lemma G is used only in Lemma I, where its extra term is negligible in the interior.
   - The remark that the third term of (50) should be H³T/N² (the l-sum) stays; the referee did not check it.
2. **(42)** with h ≤ 2δL suffices for (44). For a block of general length, the condition H⁴ ≤ Nb^(−γL) (from the
   H⁴/N term) must be added. The condition T > 12N_F|rs| (Lemma I (W0)) is also needed; it is implied by (42) once
   γL > 2D. Without it the moving defect vanishes at block resolution and (44) fails: `t3` at b = 3, ϖ = 0 has
   |𝓓| = 1 with a flat block. Neither is an error inside the lead's own range.
3. **(13) and (12):** the proof gives |𝓔| ≤ b^(102D+O(1)) and |𝒫| ≤ b^(111D+O(1)) ∏F². The stated b^(110D) and b^(120D)
   are valid but weaker. Not an error.
4. **Smoothing boundary count (lead 1 §1):** "b^(−2D/p+o(D))" is a valid but weak upper bound. Lemma C gives
   O(b^(−2D) + b^(−μ/3)). Not an error.
5. **Not an error, but a missed consequence.** The lead's own turn-2 remark (lead 2 §5: for S3 "one interior block having
   the requisite Fourier flatness" suffices) implies that:
   - 𝒫, Proposition 2's diagonal, the pruning and (41) are not needed;
   - the whole of H1, not only S3, reduces to the flatness-free (60)/(CT) (Proposition S).

   The lead's "long windows close" (iii) is confirmed by a different and shorter proof (Theorem L).
6. **Rudin–Shapiro (v):** the implication is correct for the stated block version (the block sup is exactly 2^(−h/2)).
   The liaison's reading that this makes "the route's missing lemma (60), in a fixed base, at least as strong as RS"
   applies to the lead's block version only, not to (CT_K) (§6).
7. **Checked and correct:**
   - (5), (10), (54), (67), (72), (74), (87) and (88);
   - (79) (it needs 7δ < 1/4);
   - the deletion lemma (83)–(84) (constant C₀ = 8e);
   - (61)–(63) (with this report's parameters, the operator norm is ≥ b^(3L/2+9D+6)/2).
8. **Not checked [L]:**
   - Proposition 2's diagonal argument (lead 1 §§4.3–4.4), in its constants;
   - (41) as a whole;
   - the lead's (BC) and its experiment design;
   - the lead's remarks around (SB): that the probability of balance alone cannot give it, and "distributed
     reconstruction".

## 10. Paragraph for `DEAD-ENDS.md`

> **Two-sided Lemma Q for cubes via two van der Corput steps (EX-Q10, 2026-12-23).** Proved: after the steps r and
> s·b^μ, the average 𝓓 over a uniform common translate is bounded by 4(2 + ln H)Γ^(1/2)·sup|Â| for one block of one
> corner, with every other factor arbitrary. Γ is bounded for interior blocks, because the moving defect 6rsn is a third
> equidistributed increment (Theorem D). Hence H1 reduces to the flatness-free comparison (CT) of the box with its
> common translate (Proposition S). (CT) holds by cubic Weyl × ℓ¹ when the window carries fewer than about L/8 heavy
> factors. This gives a theorem with free factors everywhere outside the middle window, on both sides (Theorem L; at most
> about L/8 heavy factors inside the window, so not two-sided in H1's sense). (CT) is false for window functions that
> are not digit products, so a proof must use the product structure.
>
> The route stops at (CT) for Θ(L) heavy window factors. No argument that sees the frequency tensor only through its ℓ²
> norm can give it: the operator norm is ≥ b^(3L/2+9D) (61). The moment reduction to separated balanced tuples (SB) is
> proved, but (SB) is open. A base-2 block version of (CT) would imply the Rudin–Shapiro sequence along cubes. The
> digit version our chain needs is not shown to.

## 11. Files, rules, state

- **Report:** `EX/Q-CUBES-TWOSIDED.md` (this file). The pre-repair text is kept as `EX/q10/Q-CUBES-TWOSIDED.pre-repair.md`. Repairs after the
  referee's pass (2026-12-23 18:23 UTC): notation (one meaning per symbol, §1.1), S3/W3 on A_b and Proposition W's placement (§1.2,
  §1.4), the b = 3 bottom-block mechanism (§3.3), Theorem L restated with D := ⌈(4K+1)b/ln b⌉ and re-checked (§4), coverage
  (§4), (79) block lengths and (SB_dig) over every J, at least as strong as (CT_K) (§5.2), the failure of (CT) for
  non-product window functions (§5.1, proved after the pass, not re-checked), the withdrawn correction of the lead's (46)
  (§9), and the wording on "two-sided", route 1 and the `Q-DEGREE-LOWERING.md` stopping point (§§0, 8, 10). No point
  was contested. No computation was run for the repairs.
- **Programs:** `EX/q10/t1_identities.py`, `t2_collision.c`, `t3_adv.c`, `t4_deletion.py`, `t5_boundary.py`, `run.sh`.
- **Outputs:** `t1.out`, `t2.out` (+ `t2_summary.txt`), `t3.out` (+ `t3_summary.txt`), `t4.out`, `t5.out`, `run.log`,
  `run.start` and `run.done` (17:33:58–17:43 UTC).
- **M4:** `~/claude/exq-q10/` holds the same sources and outputs and the binaries.
  - One sequential batch (PID 86916), started after the busy count read 2; it finished before 17:43 UTC.
  - Short foreground calls: compiles, two validations, and `t4`, after a busy count of 2.
  - All under `nice -n 19` and `timeout`; no `sleep`; no waiting loop.
- **ivory:** only `t5_boundary.py` (under a second, under the wrapper, load 0.43) and small text processing. Nothing
  under `/tmp` or `/dev/shm`.
- **Rules:** all followed. No subagents. No network service. Nothing pushed or sent. No model name in any file.
- **Not opened:** the papers in `EX/q1`, `EX/q9`. The literature statements in §6 are as `Q-LITERATURE.md` records them.
- **State at 17:50 UTC (`date -u`):** `ps -o pid,ni,etimes,cmd -u $USER` on ivory lists only other sessions' processes
  and the checking command itself. On the M4, no process of this job runs.
