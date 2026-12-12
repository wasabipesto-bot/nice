# BLUEPRINT-F5: conjecture 5 in Lean (package `conj5`, library `Conj5`, on top of `knice`)

Written 2026-12-12 12:47–13:46 UTC by one designer, alone. The mathematics is `PUSH24/V2/PROOF.md` ("PROOF §x"),
read with its three referee reports `CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md` and `NOTES.md` ("After the checks").
The Lean basis is the audited package `knice` (`PUSH24/V/knice/`, library `KNice5`; used: `Classes`, `Feasible`,
`Word`). Checks behind this file: `F5/blueprintF5_check.py` (output `F5/blueprintF5_check_out.txt`, cited as
[c §X name]) and the scratch Lake package `eventeo:~/research/leanc/scratch-f5/` (library `Conj5`, sources copied to
`F5/scratch-f5-snapshot/`). **Every Lean statement of this file compiles there** (Lean 4 v4.36.0, Mathlib of
`knice`; last full build `logs/b21.log`, exit 0, 93 `sorry` warnings; a copy is in the snapshot's `logs/`). Difficulty marks: ★ routine, ★★ needs care, ★★★ long or risky.
Designer's notes: `F5/BLUEPRINT-F5-NOTES.md`.

## 0. Verdict

**Nothing in the written proof was found false or unproved by stating it formally.** Every lemma of PROOF §§1–9
that the formal route uses was restated in Lean (with the departures below) and every restated lemma whose sizes
allow it was tested against real integers or exact rationals: the count formula on real digits (with zero-coefficient
sites and inherited signs), the collision on real integers with this package's `h`, the full formal root `npoly` at
b = 7, 8, 10 with all q = b offsets and one switch, where the exact affine formula (Lemma 7.2) was confirmed with
*this package's* definition of the slope map `Fcnt` at three chamber points, the bulk fractions, the sign rule, the
lift formula, the switch criterion, Lemma 6.2/6.3 with this package's `w`, `G`, `T` ([c] 0 failures). Two
observations, neither a defect of the proof:

- PROOF Lemma 6.6, first case (the consecutiveness of a group, CHECK-A G2) is replaced by a *local* criterion
  (F5-D2): the count is invariant under any order-preserving move in which every moved site has an integer
  coefficient whose sign is the inherited sign below it. This is a corollary of the count formula by summation by
  parts and needs no group/run bookkeeping; the clusters only enter through "the site just below a moved site is in
  its own group" (Lemma 6.3 (b)).
- PROOF Lemma 7.5: the constants are right as written (4ιc₂ ≤ mρ, |τ′| ≤ ρ/4 with this package's lower-bound
  route); a stronger hypothesis I first wrote (8ι(c₂+5) ≤ mρ) is *not* implied by η = ρ/(24bι) [c §L], and was
  corrected before any leg sees it. Recorded so that nobody "simplifies" back.

**What can be formalised.** All of `conj5`, as `theorem Conj5.conj5_holds : Niceness.conj5`, with **b₀ = 4096**
instead of 216 (F5-D4: Proposition IC by a crude inequality chain, and PROOF Lemma 8.1 replaced by `knice`'s
`class_big`, both valid for b ≥ 4096 only). K(b) is a definition never evaluated. The composite case b − 1 is
included (the lift lemma becomes a finite averaging argument, F5-D5).

**Size: about 8,300 new lines in 14 modules** (statements now 1,566 lines, of which the proofs of `theoremA`,
`conj5_holds`, the averaging lemma `exists_small_of_sum_sq` and a few small facts compile), **13 proving legs** of
300–900 lines after a skeleton, three at a time; first stand-alone deliverable: the site calculus (leg SITES).

### 0.1 The final statements (compiled; `theoremC` is `sorry`)

```lean
theorem theoremC {b : ℕ} (hb : 4096 ≤ b) (k : ℕ) (hk : KK b ≤ k) (hfeas : Niceness.KFeasible b k) :
    ∃ n, Niceness.KNice b k n
theorem theoremA : ∀ b : ℕ, 4096 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n :=
  fun b hb => ⟨KK b, fun k hk hfeas => theoremC hb k hk hfeas⟩
theorem conj5_holds : Niceness.conj5 := ⟨4096, theoremA⟩
```

`Niceness.conj5`, `KFeasible`, `KNice`, `word`, `len` are imported unchanged from `niceness-conjectures` @ `7eb2feab`
(nothing is defined in namespace `Niceness`). The counts are `KNice5.cnt b n c = (word b 2 3 n).count c`.

### 0.2 The main intermediate theorems (verbatim, all compile)

```lean
-- Sites: the count formula (PROOF Lemma 1.2, F5-D1)
theorem count_formula (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (c : ℕ) :
    (Nat.digits b (S.U b D)).count c + (if c = 0 then w - Niceness.len b A else 0)
      = ∑ k ∈ univ.erase t, ((S.gap k - w) / P) * perVec b D P (S.up D k) (S.negLe b k) c
        + ∑ k, winVec b D w (S.up D k) (S.num k) (S.negLt b k) c
-- Expansion: n^j is a site list (PROOF Lemma 6.5) and the exact affine formula (PROOF Lemma 7.2)
theorem siteList_ok … : (siteList m M jmax H η V x j).Ok b (dd b ^ j) (PP b) (wW m M jmax) ∧
      (siteList m M jmax H η V x j).TopOk b (dd b ^ j) ⟨topSite b m ns j, topSite_mem hj⟩ (H.Atop ^ j) ∧
      (siteList m M jmax H η V x j).U b (dd b ^ j) = nR m M jmax H η V x ^ j ∧ 1 ≤ nR m M jmax H η V x
theorem count_affine … : ∃ E : ℕ → ℚ, (∑ c ∈ range b, E c
        = 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3)) ∧
      ∀ V x, Chamber b (PP b) (Theta m M jmax ns) V x → (∀ j < b, 0 < x j) →
        ∀ c, (KNice5.cnt b (nR m M jmax H η V x) c : ℚ) = V * Fcnt ns b m M (fun j => (x j : ℚ) / V) c + E c
-- Switch: PROOF Lemma 6.6
theorem switch_many … (h : RootOk m M jmax H V x) (η η' : Fin ns → Bool) (c : ℕ) :
    (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ) = KNice5.cnt b (nR m M jmax H η V x) c
        + ∑ ν ∈ univ.filter (fun ν => η ν = true ∧ η' ν = false), dvec b (H.ctype ν) c
        - ∑ ν ∈ univ.filter (fun ν => η ν = false ∧ η' ν = true), dvec b (H.ctype ν) c
-- Compare: PROOF Lemma 7.3
theorem F_close … (hlift : LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η) {t : ℕ → ℚ}
    (ht : InBox b (rho b) (fun j => t j)) :
    ∑ c ∈ range b, |Fcnt ns b m (macroOf b (designStrs b M₀) L Hc) t c - Fid b m t c|
      ≤ 3 * ((b : ℚ) - 1) ^ 2 + 3 * b * η * m
-- Lifts: PROOF Lemma 7.4 (F5-D5)
theorem lifts_exist … (hmη : 3 * b * ((b + 3).choose 3 : ℚ) < η ^ 2 * m) :
    ∃ L : ℕ → ℕ, (∀ i, L i < 4 * (b - 1)) ∧ LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η
-- Solve: PROOF Lemmas 7.5, 7.6 (F5-D6), abstract in the affine map
theorem solve_round … : ∃ x : ℕ → ℕ, Chamber b P Θ V x ∧ (∀ j < b, 0 < x j) ∧
      ∀ c < b, |(V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k| ≤ Bstar b P β
-- Design: Proposition IC (F5-D4)
theorem ic_of_large {b : ℕ} (hb : 4096 ≤ b) : IC b
```

## 1. How the formal proof is shaped (the representation decisions)

1. **Digits and counts.** All digit statements are in `ℕ`/`ℤ`: the digit at position i of U is `U / b^i % b`;
   counts are `(Nat.digits b U).count c` (bridge to positions: `KNice5.count_digits`); the word count is
   `KNice5.cnt` with `sum_cnt`, `sum_mul_cnt_modEq` (lengths and digit sum mod b − 1) from `knice`'s `Word`.
2. **Sites (PROOF §1)** are a finite index type `ι` with `pos : ι → ℕ` and an integer *numerator* `num : ι → ℤ`
   (coefficient `num/D`). An upper fraction is a residue `up k ∈ [0, D)`; the digit of a gap is
   `gdig = b·(b^r f mod D)/D` (or 0 / b − 1 at f = 0); a window digit is an `Int` floor division. **No reals, no
   fractional parts.** Zero numerators are allowed and the sign of a gap is the sign of a partial sum (F5-D1).
3. **The root (PROOF §§3, 6) is an `MvPolynomial (Var b ns) ℚ`** (F5-D3) in the variables `Y` (B = b^V), `Z j`
   (b^{x_j}, j < b), and one variable per label of the high part (`lo ν`, `hi ν`, `U ν`, `Vv ν`, `Ww ν`, `T`).
   `MvPolynomial.eval` is a ring hom, so `n^j = eval (npoly^j)` is free; the *sites* of n^j are monomials, their
   coefficients are `coeff`, their positions the linear form `mpos` in (V, x, label exponents). Patterns (E, l) of
   PROOF §6 are the label parts of monomials; κ^{(s)}_μ·coef(E, l) is a coefficient of `npoly^j` (support lemma
   `support_npoly_pow`, `coeff_npoly_pow_macro`).
4. **The slope map is defined by formula (7.1)** (F5-D10): `Fcnt ns b m M t c` = Σ_{j ∈ {2,3}} Σ over the macro
   monomials μ of n^j (formal order: column, then Σ t⁰ over the offsets) of `gapQ t μ · piSl μ c / P`, with
   `piSl μ = perVec(upF μ, sgnTop μ)`; `upF` is the upper fraction of `n₀^j` above μ, `sgnTop` the lexicographic
   sign of the κ^{(s)}_{μ′}, μ′ ≤ μ (PROOF Lemma 6.5 (c)). It depends on the macro data only (`Fcnt_ns`), so B_* is
   defined before the high part, as PROOF §9 requires. The affine structure is `Fcnt_affine` (α = F(0),
   β_j = F(e_j) − F(0)); no density argument.
5. **Linear algebra over ℚ, abstract** (module `Solve`): `solve_round` takes any affine F that is c₂-close to F^id
   on the box. Invertibility by a lower bound and finite dimension (F5-D6).
6. **Probability becomes counting** (module `Lifts`, F5-D5): lifts indexed by independent differences Δ ∈ [0, 4p)^m,
   an exact second-moment identity `sum_sq_indep`, and the pigeonhole `exists_small_of_sum_sq`.
7. **Sizes.** All parameters are definitions of b (`Main`): M₀ (hence m), N_s, T, Θ, V₀, K are
   `irreducible_def` where they contain `4^b`-sized rationals or a sum over `range (b ^ jmax)`; nothing is ever
   evaluated. Thresholds are proved by monotonicity, never by `norm_num` on a size.

## 2. Constants: PROOF against the design

| object | PROOF | here | why |
|---|---|---|---|
| b₀ | 216 (IC by hand; Lemma 8.1 for b ≥ 20) | **4096** | F5-D4: crude IC chain, `class_big` |
| d, P | p or 2p; P = d³ | same (`dd`, `PP`) | — |
| h | least multiple of P with b^h > 6X | P·(⌊log_b 6X⌋ + 1) (`hh`) | F5-D7 |
| w | least multiple of P with b^w > 2d³𝒜 | P·(⌊log_b 2d³𝒜⌋ + 1) (`wW`); 𝒜₀ a natural upper bound (`A0`) | F5-D7 |
| G | least multiple of P ≥ w + 4h + 3Z_max + 3P | P·(⌊(w + 4h + 3Z₀4^{ns} + 3P)/P⌋ + 1) | F5-D7 (Z₀4^{ns} ≥ Z_max) |
| t⁰, σ, ε₀, ρ, z, ε, A_*, A_l | Def. 5.1, 5.2 | same (0-indexed) | — |
| η | ρ/(24bι) (0 for prime p) | ρ/(24bι) for every b | lifts for all b (PROOF §9 as written) |
| m | 2(p−1)M₀ ≥ max(24ιp²/ρ, 3bC(q+3,3)/η² + 1, 8) | M₀ := ⌈24ιp²/ρ + 3bC(b+3,3)/η² + 8⌉₊ + 1 | crude, one formula |
| B_* | (P/2) max_c Σ_{j≤p} \|β_{j,c}\|, max over r | (P/2) Σ_c Σ_{j<p} \|β_{j,c}\|, **summed** over r | F5-D9 (larger is harmless) |
| J, n_s | (p+1)(p+2)B_*, 2pJ | b(b+1)⌈B_*⌉ + 1, 2(b−1)J | — |
| j_max, A_top | 2 + (m+1)P; A_{λ,j} of Lemma 8.1 | class w ∈ [30, 30 + 5(m+1)P), A_top a multiple of d² in `class_big`'s interval, A_top < b^{jmax}, jmax = 30 + 5(m+1)P | F5-D8 |
| V₀ | max over (r, λ, j) | ⌈Σ_{r<p} Σ_{A<b^{jmax}} \|V₀(r, A)\|⌉ | F5-D9 |
| K(b) | ⌈(5(m+1)(V₀+P) + 5T_max + 5j_max + 5)/b⌉ | 5(m+1)(V₀+P) + 5Σ_r T_r + 5 jmax + 5 (no division by b) | crude |

## 3. Departures from PROOF, proved in full

### F5-D1. Zero-coefficient sites with inherited signs (replaces the hypothesis A_k ≠ 0 of Setting 1.0)

*Setting.* Sites k with positions e_k (distinct, multiples of P, pairwise ≥ w apart, one at 0) and numerators
a_k ∈ ℤ (**zero allowed**), coefficient A_k = a_k/D, with (S2) 2|a_k| < b^w, (S3) D | Σ a_k b^{e_k} =: D·U, (S4′) the
top site t has a_t = D·A, A ≥ 1, and **Σ_{e_l < e_t} a_l b^{e_l} ≥ 0**. Define σ_{≤k} := sign of the partial sum
Π_{≤k} := Σ_{e_l ≤ e_k} a_l b^{e_l} ("−" iff < 0; `negLe`) and σ_{<k} likewise with e_l < e_k (`negLt`).

*Claim (= PROOF Lemmas 1.1, 1.2 verbatim, with σ_k := σ_{≤k} and σ_{k−1} := σ_{<k}).* The proof of Lemma 1.1 uses
the coefficients only through (i) the bound (1.1) |T(k, i)| < b^{e_k+w−i}/D, which needs (S1), (S2) and nothing
about a_k ≠ 0, and (ii) the sign of T(k, i) = Π_{≤k}/(D b^i) — which is σ_{≤k} *by definition* now. (1.2) is no
longer used inside Lemma 1.1; it becomes the separate lemma `negLe_iff` (dominance): let l be the highest site ≤ k
with a_l ≠ 0, so Π_{≤k} = Π_{≤l} = a_l b^{e_l} + Π_{<l} with |a_l b^{e_l}| ≥ b^{e_l}; if l* is the highest site below l,
then by separation and (S2) |Π_{<l}| ≤ max|a|·b^{e_{l*}}·Σ_{t≥0} b^{−tw} ≤ 2 max|a|·b^{e_{l*}} < b^{e_{l*}+w} ≤ b^{e_l}, so
Π_{≤k} has the sign of a_l; if there is no such l, Π_{≤k} = 0 and σ = +. In the window of a zero site k, X_i = b^{w−(i−e_k)}F_k: the same floor argument applies
(X is a multiple of 1/(D b^{i−e_k}) and |T(k−1, i)| < 1/(D b^{i−e_k})). In Lemma 1.2 nothing changes; (S4′) replaces
"A_{r−1} > 0" (it is what the proof of Lemma 1.2 uses for the top window: no borrow into the digits of A), and
"e_1 = 0" becomes "some site is at 0" (positions below the lowest site do not exist).

*Why.* The site set of n^j can then be a fixed formal set (all macro monomials of n^j plus the support), with no
need to decide which coefficients of n₀^j vanish; the formal gaps g of PROOF §7 are exactly the gaps between
consecutive macro sites. Tested: 390 random site lists with 374 zero sites, every digit position, real integers
[c §S]. Note the lowest site at 0 may be a zero site.

### F5-D2. Corollary 1.3 by summation by parts; the switch lemma by a local criterion (replaces PROOF Cor. 1.3, 1.4 and the group argument of Lemma 6.6)

*Lemma (`count_move`).* Let S, S′ be site lists on the same index set with the same numerators, the same order of
positions, the same top t (hence the same A), both satisfying the setting. Put Δ(k) := e′_k − e_k (so Δ = 0 at the
site at position 0) and π^+_k := π(F_k, σ_{≤k}) (gap above k; 0 for k = t), π^−_k := π(F^≥_k, σ_{<k}) with
F^≥_k := Σ_{e_l ≥ e_k} A_l mod 1 (the gap below k). Then

  P·(N(U′) − N(U)) = Σ_k Δ(k)·(π^−_k − π^+_k).

*Proof.* By Lemma 1.2 both counts have the same window terms (F_k, A_k, σ's depend on the order and numerators only)
and P·N = Σ_{k≠t} (gap_k − w)π^+_k + (windows). So P(N′ − N) = Σ_{k≠t} (Δ(next k) − Δ(k))π^+_k. The map k ↦ next k
is a bijection from ι∖{t} onto ι∖{bottom}, and the gap above prev(j) is the gap below j: π^+_{prev j} = π^−_j
(F_{prev j} = F^≥_j, σ_{≤prev j} = σ_{<j}). Hence Σ_{k≠t} Δ(next k)π^+_k = Σ_{j≠bottom} Δ(j)π^−_j, and with Δ(bottom) =
0 the claim follows. ∎

*Corollary (`count_move_zero`).* If every moved site k (Δ(k) ≠ 0) satisfies k ≠ t, D | a_k and σ_{<k} = σ_{≤k}, then
N(U′) = N(U): D | a_k gives F^≥_k = F_k, and the signs agree, so π^−_k = π^+_k. ∎ (σ_{<k} = σ_{≤k} holds iff a_k = 0 or
sign a_k = σ_{<k}, by `negLe_iff`.)

*Corollary (`count_recoef`).* Same positions, numerators equal except at one site k₀ ≠ t where a′_{k₀} ≡ a_{k₀} (mod D)
and both are > 0: all F_k, σ's are unchanged (residues mod D; dominance), so N′ − N = Ω(F_{k₀}, A′_{k₀}, σ_{<k₀}) −
Ω(F_{k₀}, A_{k₀}, σ_{<k₀}). ∎

*Use in Lemma 6.6 (`moved_site_ok`, `switch_one`).* A switch ν₀ from separated to aligned keeps the order of all
sites (two sites of the same group differ by ≥ Z₀ − 3P = w + 2h ≫ P; different codes by ≥ G/2 (Lemma 6.3 (b),
`pattern_near_code`); clusters by Θ − 3T). It moves exactly the sites whose monomial contains `hi ν₀`; each of them
has label degree ≥ 1, hence an integer coefficient (Lemma 3.1), and the site just below it is in the same group
(same macro part and same collapsed multiset E, one more lower copy; `pattern_lower`, `pattern_near_code`), whose
coefficient has the same sign κ^{(|E|)}_μ (all coef(E, l) > 0) or is zero together with it. So `count_move_zero`
applies to the move, then `count_recoef` to the merged site (K^sep → K^al, F = 0 because every site above it is
integral, σ = + because the top cluster of the cube is positive), and Lemma 2.9 gives d_c. Tested: count_move on
7,326 instances, real integers [c §S]; the criterion holds at all 3,955 moved sites of the formal root at b = 7, 8,
10 [c §E].

### F5-D3. The root as a multivariate polynomial (replaces the bookkeeping of PROOF §3 "macro sites", §6 "Patterns" and Lemma 6.5 (a))

`npoly = Rpoly + Cpoly + C(H_c)·Y^{m+1} + Hplus·Y^{m+1}` (module `Formal`). Facts needed, each a short induction on
the power:

1. (`support_npoly_pow`) every monomial s of `npoly^j` has zdeg s + ldeg s ≤ j, s(Y) ≤ j(m+1), (m+1)·ldeg s ≤ s(Y):
   each monomial of `npoly` has (zdeg + ldeg) ≤ 1, Y-degree ≤ m + 1, and Y-degree m + 1 when it has a label;
   `MvPolynomial.support_mul` and additivity of degrees.
2. (coefficient factorisation) n^j = Σ_s C(j, s) n₀^{j−s}(H⁺Y^{m+1})^s; n₀ has no label variable and H⁺ has only label
   variables, so the coefficient of Y^a Z^S·L with ldeg L = s is C(j, s)·coeff_{Y^{a−s(m+1)}Z^S}(n₀^{j−s})·coeff_L((H⁺)^s)
   = κ^{(s)}_{(a,S)}·coef(E, l) of PROOF. In particular (`coeff_npoly_pow_macro`) label-free coefficients are those
   of n₀^j, and (`coeff_npoly_pow_int`, Lemma 3.1) d^j·coeff ∈ ℤ, coeff ∈ ℤ when a label is present (d² | L₀, d² | A_top).
3. **Site set** (`siteSet`): (support of `npoly^j`) ∪ (`macroSet`: all Y^aZ^S, a < j(m+1), |S| ≤ j, and Y^{j(m+1)}
   alone) minus the upper members `topM 3 + triS ν` of the designed pairs; numerator d^j·coeff, plus the merge
   correction d³·X·b^{h+3η} on `topM 3 + triU ν` (`mergeNum`). *Design slip found and fixed while stating*:
   `macroSet` must not contain Y^{j(m+1)}Z^S with S ≠ ∅ (those positions lie above the top site Y^{j(m+1)}T^j;
   such monomials never occur in `npoly^j`, because Y-degree j(m+1) forces every factor to be R's, H_c's or H⁺'s
   Y^{m+1}-term). Tested: positions ≤ top at b = 7, 8, 10 [c §E].
4. Positions: `mpos` is additive (`mpos_add`, proved); separation of distinct monomials = Θ-separation of macro
   parts (`Sep`, from the chamber, Lemma 5.1 (c)) + Lemma 6.3 for label parts.

### F5-D4. b₀ = 4096 (replaces Proposition IC for 216 ≤ b < 4096 and Lemma 8.1)

*(a) `ic_of_large`.* Let p = b − 1 ≥ 4095, η_u := 6/(p(p−1)) (Lemma 2.5: |u_c − 1/b| ≤ η_u). The chain, every
step a rational inequality in p that is monotone in p, so checked at p = 4095 [c §D "hand chain"]:
1. N₁ ∈ [5p/4 − 3/4, 5p/4] ⇒ σ ∈ [0.12/(p + 0.2), 0.12/(p − 0.4)].
2. ε₀(4^j − 1) ≤ ε₀4^{b−1} = σ/64 for j ≤ b − 1 (no power is evaluated: 4^{b−1}/4^{b+2} = 1/64).
3. z − t₁ = pσ + ε₀(4^p − 1) ∈ [pσ, pσ(1 + 1/(64p))] ⊂ [0.1199, 0.1203].
4. w_l = (σ + 3ε₀4^{l−1})/(z − t₁) ≤ (1 + 3/256)/p ≤ 1.012/p.
5. Q = 5/b − 3u₀ ∈ [2/b − 3η_u, 2/b + 3η_u].
6. (A_*)₀ = Q/1.7 ≥ (2/b − 3η_u)/1.7 ≥ 1/(2(p−1)).
7. (A_*)_c = (1 − Q/1.7)/(p − 1) ≥ 0.99/(p − 1).
8. For c ≠ 0: (z − t₁)A′_c = Ā_c − (1 − (z − t₁))(A_*)_c ≥ (1/b − 1.5η_u) − (1 − (z − t₁))/(p − 1), so
   A′_c ≥ 1/(p−1) − (2/((p+1)(p−1)) + 1.5η_u)/0.1199 ≥ (1 − 93/p)/(p − 1).
9. (A_l)_c ≥ A′_c − ε·w_{c+1} ≥ (1 − 93/p)/(p−1) − 0.0506/p ≥ 1/(2(p−1)) (margin ×1.85 at p = 4095).
10. A′₀ = κ(z)Q, κ(z) = (0.55 + z)/(1.7(z − 0.15)) ≥ 4 (z ≤ 0.2703); (A_l)₀ ≥ 4Q − 0.0506/p ≥ 1/(2(p−1)).
11. ι = 20(1 + 3/(A_*)₀) = 20(1 + 5.1/Q) ≤ 120p.
Exact computation of IC at 11 sampled b ∈ [4096, 10007] agrees (smallest exact ratio entry/threshold 1.88; the hand chain guarantees 1.85) [c §D].

*(b) Lemma 8.1 → `KNice5.class_big`.* For b ≥ 4096, w ≥ 15, w ≢ 1 (mod 5), `class_big` gives N₁, M, w₂, w₃ with
ℓ(A²) + ℓ(A³) = w ⟺ A ∈ [N₁, N₁ + M), b^{w₂} ≤ b²M², w ≤ 3w₂. For w ≥ 30: w₂ ≥ 10, M² ≥ b^8, M ≥ b⁴ ≥ d², so the
interval contains a multiple A_top of d² (A_top ≥ 1), and A_top² < b^{w₂} ≤ b^w gives A_top < b^w < b^{jmax}.

*(c) Length bookkeeping (`theoremC`).* With T := T_r, choose w ∈ [30, 30 + 5(m+1)P) with w ≡ kb − 5T (mod 5(m+1)P);
then w ≡ kb (mod 5), so w ≢ 1 (Lemma 0.1 (b): `KNice5.len_sum_mod5` on the feasibility witness), and
V := (kb − 5T − w)/(5(m+1)) is a multiple of P with V ≥ V₀ because kb ≥ k ≥ KK b. Then
ℓ(n²) + ℓ(n³) = 5(m+1)V + 5T + w = kb (`len_nR`). [c §M: 2,000 mock instances.] *Lost:* the threshold 216 (and the
by-hand range 216 ≤ b < 4096); restoring it needs the written Prop. IC chain with its tighter constants and a
proof of Lemma 8.1 for b ≥ 20 (`Classes`' `croot` machinery would do).

### F5-D5. The lifts by differences; the second moment as a finite identity (replaces PROOF Lemma 7.4's probability)

*Parametrisation.* For Δ : ℕ → ℕ put L₀ := 0, L_i := (L_{i−1} + 4p − (Δ_i mod 4p)) mod 4p (`liftOf`); then
L_i < 4p and L_{i−1} − L_i ≡ Δ_i (mod 4p) (`liftOf_diff`). By Lemma 3.8 (`upF_lift`) the cube's bulk numerator in
column βm + i is ξ_i(0) + 3k′_β p Δ_i (mod d²), and d²/p | 4p, so f_{i}(Δ_i) := [π(ξ_i/d²)]_c/P depends on Δ_i alone.

*Expectation (`lift_average`).* (1/4p)Σ_{Δ<4p} f_i(Δ) = [ω_{k′}(δ_i)]_c for every ξ_i(0) ∈ 𝒦_{k′}(δ_i) (Lemma 2.4 (d), (e)).

*Second moment (`sum_sq_indep`).* For g_i : [0, N) → ℚ with Σ_a g_i(a) = 0 (i < m):
Σ_{Δ ∈ [0,N)^m} (Σ_i g_i(Δ_i))² = N^{m−1} Σ_i Σ_a g_i(a)². *Proof:* expand; a cross term i ≠ i′ factors as
N^{m−2}(Σ_a g_i(a))(Σ_a g_{i′}(a)) = 0; a diagonal term is N^{m−1}Σ_a g_i(a)². ∎ With g_i := f_i − Ef_i ∈ [−1, 1] and
Σ_a g_i(a)² ≤ N/4: average over Δ of (X_τ − X̄_τ)² ≤ m/4 for every triple τ = (β, μ₀, c).

*Pigeonhole (`exists_small_of_sum_sq`, **proved**).* If Σ_ω Σ_{τ∈s} X_τ(ω)² ≤ |Ω|·B and B < ε², some ω has |X_τ(ω)| < ε
for all τ ∈ s. Applied with ε := ηm, B := |T|·m/4, |T| = 3·C(b+3, 3)·b: B < (ηm)² ⟸ 3b·C(b+3,3) < 4η²m, implied by
`lifts_exist`'s hypothesis 3bC(b+3,3) < η²m (PROOF's threshold; 4 × room). No Chebyshev, no union bound, no measure.

### F5-D6. Invertibility of 𝔅 by a lower bound (replaces the Neumann series of PROOF Lemma 7.5 (a))

Let G := F − F^id with ‖G(t)‖₁ ≤ c₂ on the box. `slope_of_box`: for every τ, ‖Σ_j τ_j γ_j‖₁ ≤ (2c₂/ρ)|τ|_∞ (γ_j the
slopes of G; apply the bound at t⁰ ± ρτ/|τ|_∞ and subtract). `jac_lower` (Lemma 5.4 (c)): |τ|_∞ ≤ ι‖Jτ‖₁ on the
digits 0…p−1. So for τ supported on 0…p−1: ‖Π𝔅τ‖₁ ≥ 2m‖Jτ‖₁ − (2c₂/ρ)|τ|_∞ ≥ (2m/ι − m/(2ι))|τ|_∞ =
(3m/(2ι))|τ|_∞ when 4ιc₂ ≤ mρ (`sys_lower`). So the linear map ℚ^p → ℚ^p is injective, hence surjective
(`LinearMap.injective_iff_surjective`), with |𝔅⁻¹r|_∞ ≤ (2ι/(3m))‖r‖₁. Then (Lemma 7.5 (b)) |τ′|_∞ ≤ (2ι/(3m))(5 + c₂)
≤ ρ/12 + ρ/6 = ρ/4 using 40ι ≤ mρ and 4ιc₂ ≤ mρ; the E-correction (Lemma 7.6) ≤ (2ι/(3m))e₁/V ≤ ρ/12 when 8ιe₁ ≤ mρV;
rounding ≤ P/(2V) ≤ ρ/8 when 4P ≤ ρV; x_q = P⌊zV/P⌋ within P/V ≤ ρ/4. Total < ρ. With c₂ = 3p² + 3bηm, η = ρ/(24bι),
m ≥ 24ιp²/ρ: 4ιc₂ = 12ιp² + mρ/2 ≤ mρ ✓, 40ι ≤ mρ ✓ [c §L]. The last coordinate follows from Σ_c F_c = 5(m+1)
(`Fcnt_sum`) and Σ_c of the target = kb. Everything is over ℚ.

### F5-D7. Multiples of P through `Nat.log` (Definition 6.1, Definition 2.8)

h := P(⌊log_b 6X⌋ + 1) is a multiple of P with b^h ≥ b^{⌊log_b 6X⌋+1} > 6X (`Nat.lt_pow_succ_log_self`); likewise w.
The proofs never use minimality. G uses Z₀4^{ns} ≥ Z_max. All of Lemma 6.3 holds verbatim [c §H: every pattern for
n_s ≤ 3, every setting, with these definitions].

### F5-D8. A_top from `class_big` — see F5-D4 (b), (c).

### F5-D9. Sums instead of maxima (B_*, V₀, T_max)

Each maximum of finitely many non-negative quantities is replaced by their sum (an upper bound); every use is an
upper bound (J ≥ (p+1)(p+2)B_*^{(r)}, V ≥ V₀(r, A), kb ≥ 5T_r + …). V₀ sums over all A < b^{jmax}, so it covers
whichever A_top the class picks.

### F5-D10. Formal definitions instead of limits

`Fcnt` is formula (7.1) itself (so PROOF's density argument in Lemma 7.2 disappears: `count_affine` says
N = V·Fcnt(x/V) + E on the chamber); `sgnTop` is the lexicographic sign of the κ's (PROOF Lemma 6.5 (c)
"sign of κ^{(s*)}"), equal to the inherited sign at the cluster top (`negLe_clusterTop`, tested at 18,063 cluster
tops [c §E]). Lemma 6.3 (b) is used in the form "position within G/2 of G·code" (`pattern_near_code`).

## 4. Architecture

### 4.0 The package

`~/research/leanc/conj5/` (make it from `scratch-f5`: sources of the snapshot, names unchanged): `lakefile.toml` package
`conj5`, `defaultTargets = ["Conj5"]`, requires mathlib `v4.36.0`, `niceness-conjectures` (pinned `7eb2feab…`,
`subDir = "conjectures/lean"`), and by path `../weyl-top`, `../digitsum-crude`, `../conj10`, `../ladder`, `../knice`
(the last four only because `knice` requires them; `Conj5` imports only `KNice5.Word`, `KNice5.Feasible`,
`KNice5.Classes`); `[[lean_lib]] name = "Conj5"`, `leanOptions = {autoImplicit = false}`. `.lake/packages`: a real
directory of absolute links (`readlink -f` of `knice/.lake/packages/*`); manifest = `knice`'s with a `knice` path entry
at the head, name `conj5`. Never `lake update`, never `lake exe cache get`. First build: 18,314 jobs, only `Conj5.*`
compiled, nothing fetched.

### 4.1 Modules (lines: now = statements in the scratch package; est. = after proofs)

| module | content (PROOF) | now | est. |
|---|---|---|---|
| `Sites` | site calculus §1, F5-D1, F5-D2 | 191 | 850 |
| `Arith` | §2.0–2.2, 2.7–2.9 | 137 | 500 |
| `Cosets` | Def. 2.3, Lemmas 2.4, 2.5, Def. 2.6 | 89 | 550 |
| `Formal` | the polynomial root, F5-D3 | 176 | 450 |
| `Design` | §5, Prop. IC (F5-D4), chamber | 145 | 700 |
| `Macro` | Def. 3.2, 4.2, Lemmas 3.3, 3.5, 3.6, 3.8, 4.3, formula (7.1) | 161 | 900 |
| `Strings` | Lemma 4.1 | 52 | 350 |
| `HighPart` | Def. 6.1, Lemmas 6.2, 6.3 | 137 | 550 |
| `Expansion` | Lemma 6.5, 7.2, 8.2 | 119 | 950 |
| `Switch` | Lemma 6.6 (F5-D2) | 45 | 350 |
| `Compare` | columns (i), (ii), Lemma 7.3 | 75 | 800 |
| `Lifts` | Lemma 7.4 (F5-D5) | 68 | 350 |
| `Solve` | Lemmas 7.5, 7.6 (F5-D6) | 53 | 450 |
| `Main` | §9, Theorems C, A, `conj5_holds` | 103 | 500 |
| **total** | | **1,566** | **≈ 8,300** |

### 4.2 Dependency graph (imports)

`Sites` → `Arith` → `Cosets` → `Formal` → `Design` → `Macro` → `Strings` → `HighPart` → `Expansion` → {`Switch`,
`Compare`} ; `Compare` → `Lifts`; `Design` → `Solve`; {`Switch`, `Lifts`, `Solve`} → `Main`. The chain is linear for
convenience only: every statement compiles with `sorry`, so **all legs are independent** (a leg proves the lemmas of
its modules from the *statements* of earlier modules).

## 5. Every lemma, module by module (statements in Appendix C; marks; route)

### 5.1 `Sites` (PROOF §1; F5-D1, F5-D2)
`negLe_iff`, `negLt_iff` ★★ (dominance: geometric bound Σ_{t≥0} b^{−tw} ≤ 2 and (S2)); `digit_gap` ★★★ and
`digit_win` ★★★ (Lemma 1.1 in `ℤ`: split `val` at the cut, `Int.ediv` of a sum whose upper part is a multiple of
D·b^{…}; the borrow; **riskiest lemma of the module**); `len_U` ★★; `count_formula` ★★★ (partition of
`range (len U)` into windows and gaps, `KNice5.count_digits`, periodicity of `b^r f mod D` with `hper`); `sum_perVec` ★;
`count_move` ★★ (two `count_formula`s + the bijection next/prev, F5-D2); `count_move_zero` ★; `count_recoef` ★★.

### 5.2 `Arith` (PROOF §2.0–2.2, 2.7–2.9)
`dd_pos`, `p_dvd_dd` **proved**; `dd_coprime` ★, `twoP_mul_ups` ★, `pow_PP_mod` ★★ (binomial lifting: y ≡ 1 (N) ⇒
y^N ≡ 1 (N²); `Nat.ModEq.pow`, `sub_one_dvd_pow_sub_one`-type lemmas), `pow_PP_mod_dvd` ★, `perVec_scale` ★,
`perVec_const` ★ (b·a/p = a + a/p), `perVec_zero` ★; `dvec_mem` ★, `lam_decomp` ★★ (explicit a_c as PROOF; bound
b(b+1)M); `L0_props` ★★ (`ZMod.val`, unit d² mod b²), `hh_props` ★, `rC_lt` ★, `winVec_int` ★★, `collision` ★★★
(digits of K^al, K^sep through `Nat.digits_add_two_add_one`/`Nat.digits_append`-style lemmas; the carry at c = p;
**riskiest of the module**), `Kal_lt_Ksep` ★.

### 5.3 `Cosets` (PROOF Def. 2.3, Lemmas 2.4, 2.5)
`Kset_card` ★★, `zero_mem_Kset` ★, `Kset_disjoint` ★, `mul_b_mem_Kset` ★, `lift_average` ★★★ (Lemma 2.4 (d),(e): the
map Δ ↦ 3k′pΔ mod d² onto 𝔤p·ℤ/d² with equal fibres, then the permutation ξ ↦ b^ρξ of the coset inside the period
sum; **riskiest**), `orbit_identity` ★★ (p prime: b^ρ(a + pj) ≡ a + p(j + ρa)), `omg_nonneg` **proved**, `sum_omg` ★,
`uk_close` ★★ (counting integers and multiples of p in intervals), `uk_symm` ★★ (R′ ↦ U − R′), `uu_*` ★.

### 5.4 `Formal` (F5-D3)
`evalB_monomial`, `mpos_add`, `zdeg_add`, `ldeg_add` **proved**, `support_npoly_pow` ★★ (induction on j with `support_mul`), 
`coeff_npoly_pow_int` ★★ (the binomial split of F5-D3.2; `MvPolynomial.coeff_mul`), `coeff_npoly_pow_macro` ★★,
`evalB_npoly` ★.

### 5.5 `Design` (PROOF §5; F5-D4)
`t0_sums_sep` ★★ (PROOF Lemma 5.1 (b): three cases; base-4 uniqueness of Σ4^{j−1} over multisets ≤ 3), `t0_shape` ★★,
`chamber_sep` ★★, `chamber_order` ★★, `Sid_sum` ★, `Fid_t0` ★★ (Lemma 5.4 (b), uses `uu_symm`), `jac_lower` ★★
(the bidiagonal solve of Lemma 5.4 (c) as an inequality), `Sid_lip` ★, `iota_pos` ★, `ic_of_large` ★★★ (the chain
F5-D4 (a); rational inequalities in p with ⌊5p/4⌋; keep each step a separate lemma, never a `nlinarith` with the
whole context; **riskiest**).

### 5.6 `Macro` (PROOF Def. 3.2, 4.2; Lemmas 3.3, 3.5, 3.6, 3.8, 4.3)
`macroOf_bounds` ★, `cst_macroOf` ★★ (Lemma 4.3: telescoping in ℤ/p), `upF_sq` ★★★ (Lemma 3.3 (a) via the upper mass
functional on `MvPolynomial`: linear, shifts under multiplication by Y^c; then bulk columns), `upF_cu` ★★★ (Lemma
3.3 (b); the 3RS₀² term is an integer multiple of 3/d; ξ ≡ 3k′δ (mod d·gcd(3,d)) ⊆ coset mod 𝔤p; **riskiest of the
leg**), `sgnTop_sq` ★★, `coeff_sq_sign` ★★★ (Lemma 3.6, coefficients of n₀² at Y^i, Y^iZ_j, Y^iZ_jZ_l and of the
H-part in band 1; uses `MacroBounds`), `upF_lift` ★★ (Lemma 3.8).

### 5.7 `Strings` (PROOF Lemma 4.1)
`strings_exist` ★★★ (the block construction with rounding n_a; the difference histogram: one deletion, ≤ p − 1 block
boundaries), `strOf_spec` ★ (from `Classical.choose_spec`), `Amarg_prob` ★★ (from IC and Σ = 1).

### 5.8 `HighPart` (PROOF Def. 6.1, Lemmas 6.2, 6.3)
`code_decode` ★★★ (base-16 digits ≤ 12 determine the multiplicities; `Nat.ofDigits` injectivity or div/mod by
16^{3ν+i}; **riskiest**), `code_le` ★★, `pattern_sep` ★★, `designed_gap` ★, `pattern_near_code` ★★,
`pattern_lower` ★★ (radix-4 guards Z₀4^ν), `pattern_le_top` ★★.

### 5.9 `Expansion` (PROOF Lemmas 6.5, 7.2, 8.2)
`topSite_mem` ★, `siteList_ok` ★★★ ((S1): macro parts Θ-apart, label parts by Lemma 6.3, designed pairs merged;
(S2): |κ·coef| ≤ 𝒜 < b^w/(2d³); (S3): n ≥ 1 as CHECK-A G1; (S4): top cluster positive; **riskiest of the package**:
size of the case analysis), `len_nR` ★★ (`len_U` with A = A_top^j), `nR_mod` ★★, `negLe_clusterTop` ★★★,
`Fcnt_ns` ★★ (`MvPolynomial.rename` along the injection `Var b 0 → Var b ns`), `Fcnt_sum` ★★ (telescoping per column),
`count_affine` ★★★ (`count_formula` + clusters: the gaps inside a cluster are constant, the gap from a cluster top to
the next macro site is L_{μ⁺} − L_μ − const), `Fcnt_affine` ★.

### 5.10 `Switch` (PROOF Lemma 6.6; F5-D2)
`moved_site_ok` ★★★, `switch_one` ★★ (`count_move_zero` then `count_recoef` then `collision`), `switch_many` ★★
(induction on the set of flipped switches; lengths unchanged).

### 5.11 `Compare` (PROOF §7 columns (i), (ii), Lemma 7.3)
`Fcnt_cols` ★, `Gam_prob` ★★, `Gam_sq` ★★★ (formula (i): `upF_sq`, `sgnTop_sq`, `cst_macroOf`, `perVec_const`,
`perVec_zero`; the formal gaps of one state), `Gam_cu` ★★, `F_close` ★★★ (Lemma 7.3: square p(p−2)+3 per band from
`strOf_spec`, cube (p−1) + (2p+1) + bηm per band from the difference histogram and `LiftOk`, 19 boundary columns by
`Gam_prob`; **riskiest of the leg**).

### 5.12 `Lifts` (PROOF Lemma 7.4; F5-D5)
`exists_small_of_sum_sq` **proved**, `sum_sq_indep` ★★ (induction on m via `Fin.consEquiv`/`Fintype.sum_pow`-type
splitting), `liftOf_lt` **proved**, `liftOf_diff` ★, `lifts_exist` ★★★ (compose: `upF_lift`, `lift_average`,
`sum_sq_indep`, the pigeonhole), `lifts_prime` ★★ (orbit identity; not used by `conj5`).

### 5.13 `Solve` (PROOF Lemmas 7.5, 7.6; F5-D6)
`slope_of_box` ★★, `sys_lower` ★★, `solve_round` ★★★ (linear map on `Fin (b−1) → ℚ`, injective ⇒ surjective, then
rounding with `round`/`Int.floor` and the chamber; **riskiest**).

### 5.14 `Main` (PROOF §9)
`theoremA`, `conj5_holds` **proved** (from `theoremC`). `theoremC` ★★★: residue r from the `KFeasible` witness;
w, V (F5-D4 (c)); `class_big` and a multiple of d² (F5-D4 (b)); `RootOk` for `Mr b r`, `highOf b A` (from
`macroOf_bounds`, `chamber_sep`); `count_affine` with `Eof` (`Classical.epsilon_spec`); `F_close` with `liftsOf`
(`lifts_exist`), `Fcnt_ns`; `solve_round`; v := k − cnt ∈ Λ (`KNice5.sum_cnt`, `sum_mul_cnt_modEq`, `nR_mod`);
`lam_decomp`; the new setting; `switch_many`. Give the leg spec lemmas for each choice (`liftsOf_spec`, `Eof_spec`,
`M0_ge`, `KK_ge`) first.

## 6. Milestones

- **S0 (skeleton; one runner, ≈ 20 min).** `~/research/leanc/conj5/` from `scratch-f5` as §4.0, a git repository,
  `integration.lock` discipline as in `knice`'s NOTES, `Check.lean` printing the axioms of `conj5_holds`,
  `theoremC` and of every proved lemma. Full build exit 0.
- **Legs (300–900 lines; three at a time; each in its own clone `c5-<leg>`):**

| leg | modules / lemmas | est. lines | riskiest lemma | stands alone? |
|---|---|---|---|---|
| SITES | `Sites` (all) | 850 | `digit_win` | **yes: the first deliverable** (digits of sparse rational sums) |
| ARITH | `Arith` (all) | 500 | `collision` | yes |
| COSETS | `Cosets` (all) | 550 | `lift_average` | yes |
| DESIGN | `Design` (all) | 700 | `ic_of_large` | yes |
| FORMAL | `Formal` (all), `Fcnt_ns`, `Fcnt_affine` | 550 | `coeff_npoly_pow_int` | — |
| MACRO | `Macro` (all) | 900 | `upF_cu` | — |
| STRINGS | `Strings`, `Lifts` | 700 | `strings_exist` | — |
| HIGH | `HighPart` (all) | 550 | `code_decode` | — |
| EXPAND | `Expansion`: `siteList_ok`, `len_nR`, `nR_mod`, `topSite_mem` | 650 | `siteList_ok` | — |
| AFFINE | `Expansion`: `negLe_clusterTop`, `count_affine`, `Fcnt_sum` | 600 | `count_affine` | — |
| SWITCH | `Switch` (all) | 400 | `moved_site_ok` | — |
| COMPARE | `Compare` (all) | 800 | `F_close` | — |
| SOLVE+MAIN | `Solve`, `Main` | 950 | `theoremC` | — |

  Order (three at a time, riskiest first within the independence): **round 1: SITES, MACRO, HIGH**; **round 2:
  EXPAND, COMPARE, DESIGN**; **round 3: AFFINE, COSETS, STRINGS**; **round 4: SWITCH, FORMAL, ARITH**; **round 5:
  SOLVE+MAIN** (needs nothing proved, but best last because it exercises every statement). Estimate: 13 legs,
  ≈ 8,300 new lines; at the measured rate of this week (300–900 lines per leg in 10–40 min, `knice` 7 legs) five
  rounds of under an hour each; add one repair leg per round as contingency (statements may need hypotheses added
  — see §7).
- **Fallback deliverables:** after round 1, the site calculus alone; after round 3, Lemma 7.2 + Lemma 7.3 (the
  count map is affine and close to the ideal map), which is the mathematical heart.

## 7. Risks and open choices

### 7.1 Risks, most serious first

1. **Statement-level omissions in the large compositions** (`siteList_ok`, `count_affine`, `theoremC`). The
   statements compile and were tested numerically through their definitions, but a prover may find a missing
   side hypothesis (e.g. a positivity of an offset, `m ≥ 8`, `1 ≤ ns`). Rule for legs: add the hypothesis to the
   statement, prove it at the use site, and record it; never weaken a conclusion.
2. **`siteList_ok` (S1)** over all monomials: the case split (macro part equal / different; label parts; designed
   pairs) over `Finsupp` monomials. Mitigation: prove first `mono_split : s = macroPart s + labelPart s`,
   `mpos_split`, and Lemma 6.3 in the label-only form already stated.
3. **`upF_cu` / `coeff_sq_sign`**: computing upper masses and coefficients of products of `MvPolynomial`s. Route:
   define the upper-mass functional as a linear map (Finset sum over the support filtered by the formal order);
   prove its shift rule for `X .Y ^ c * f` once; never expand `n₀^3` coefficient-wise.
4. **`F_close`**: long ℓ¹ bookkeeping in ℚ (bands, states, boundary columns). Route: one lemma per band and term;
   the bound is generous (PROOF's 2p² + 5p + 25 ≤ 3p²).
5. **Elaboration of sizes.** `hh`, `wW`, `GG`, `TT`, `Theta` are plain `def`s with `b ^ …`; if a leg hits `whnf`
   or `maximum recursion` (as `knice` did with 446/447), make them `irreducible_def` (no statement changes; unfold
   with `_def`). `M0`, `V0`, `KK` are already irreducible.
6. **API of this Mathlib**: `MvPolynomial` coefficients are `p.coeff m` (argument order changed in 2026; `MvPolynomial.coeff`
   does not exist as a constant); see Appendix A.

### 7.2 Open choices (the director's)

- b₀ = 4096 vs 216: restoring 216 costs a sharper IC proof (PROOF's constants: margin 0.02/(p−1) at p = 215) and a
  formal Lemma 8.1 for b ≥ 20 (≈ 400 lines more). Theorem B (b − 1 prime ≥ 19) would also need both. Not designed.
- `lifts_prime` is stated (Theorem B route) but not needed; drop it if time is short.
- The computer-assisted range 71 ≤ b ≤ 215 is left out entirely.

### 7.3 What would change the architecture

- A proof of Lemma 7.5 with chamber changes (small m) would change `Solve` and `Compare` only.
- Replacing `MvPolynomial` by explicit lists of sites would touch `Formal`, `Expansion`, `Switch`; not recommended.

## Appendix A. Pitfalls met in the scratch package

1. `MvPolynomial.coeff` is not a constant in this Mathlib: write `(p).coeff s` (`AddMonoidAlgebra`-style, polynomial
   first).
2. `autoImplicit` was on in a fresh package: set `leanOptions = {autoImplicit = false}` in `lakefile.toml` (done);
   otherwise a misspelt name becomes a silent implicit variable.
3. `Finsupp.filter` needs a `DecidablePred`: filter by a `Bool`-valued function (`isMacroVar v = true`), not by a
   `match` returning `Prop`.
4. Implicit `q` in `Var q ns` is not inferred from `mpos … (triS ν)`: write `mpos (q := b) …`.
5. `Finset.sup'` in a *statement* needs a nonemptiness proof: state bounds with an explicit `r` and `∀ j < b, |τ j| ≤ r`.
6. Offsets are `x : ℕ → ℕ` (only `j < b` matters), not `Fin b → ℕ`, to avoid `⟨0, _⟩` in definitions.

## Appendix B. What compiles with proofs (build `logs/b21.log`)

Proved (no `sorry` in the proof): `dd_pos`, `p_dvd_dd` (Arith); `omg_nonneg` (Cosets); `evalB_monomial`,
`mpos_add`, `zdeg_add`, `ldeg_add` (Formal: the evaluation and degree bookkeeping of F5-D3, proved to test the
`MvPolynomial` route, which is the main representation risk); `exists_small_of_sum_sq` (the pigeonhole of F5-D5:
the replacement for Chebyshev + union bound, CHECK-A's least-trusted step), `liftOf_lt` (Lifts). Proved* (composed from `sorry` lemmas, no further work): `theoremA`,
`conj5_holds` (Main). Everything else is stated with `sorry`.

## Appendix C. Every definition and statement (extracted from `scratch-f5-snapshot/Conj5/*.lean` by script; proofs omitted)

### C.1 `Conj5.Sites`

```lean
structure Sites (ι : Type*) where
  pos : ι → ℕ
  num : ι → ℤ
def Sites.val (S : Sites ι) (b : ℕ) : ℤ := ∑ k, S.num k * (b : ℤ) ^ S.pos k
def Sites.above (S : Sites ι) (k : ι) : Finset ι := univ.filter (fun l => S.pos k < S.pos l)
def Sites.atAbove (S : Sites ι) (k : ι) : Finset ι := univ.filter (fun l => S.pos k ≤ S.pos l)
def Sites.negLe (S : Sites ι) (b : ℕ) (k : ι) : Bool :=
  decide (∑ l ∈ univ.filter (fun l => S.pos l ≤ S.pos k), S.num l * (b : ℤ) ^ S.pos l < 0)
def Sites.negLt (S : Sites ι) (b : ℕ) (k : ι) : Bool :=
  decide (∑ l ∈ univ.filter (fun l => S.pos l < S.pos k), S.num l * (b : ℤ) ^ S.pos l < 0)
def Sites.up (S : Sites ι) (D : ℕ) (k : ι) : ℕ := ((∑ l ∈ S.above k, S.num l) % (D : ℤ)).toNat
def Sites.upGe (S : Sites ι) (D : ℕ) (k : ι) : ℕ := ((∑ l ∈ S.atAbove k, S.num l) % (D : ℤ)).toNat
noncomputable def Sites.nextPos (S : Sites ι) (k : ι) : ℕ :=
  if h : (S.above k).Nonempty then ((S.above k).image S.pos).min' (h.image _) else S.pos k
noncomputable def Sites.gap (S : Sites ι) (k : ι) : ℕ := S.nextPos k - S.pos k
def Sites.IsTop (S : Sites ι) (k : ι) : Prop := ∀ l, S.pos l ≤ S.pos k
def gdig (b D f : ℕ) (neg : Bool) : ℕ :=
  if f = 0 then (if neg then b - 1 else 0) else b * f / D
def perVec (b D P f : ℕ) (neg : Bool) (c : ℕ) : ℕ :=
  ((range P).filter (fun r => gdig b D (b ^ r * f % D) neg = c)).card
def winDig (b D w f : ℕ) (a : ℤ) (neg : Bool) (i : ℕ) : ℕ :=
  let X : ℤ := (b : ℤ) ^ w * f + a
  let Q : ℤ := (D : ℤ) * (b : ℤ) ^ i
  ((X / Q - (if neg && decide (Q ∣ X) then 1 else 0)) % (b : ℤ)).toNat
def winVec (b D w f : ℕ) (a : ℤ) (neg : Bool) (c : ℕ) : ℕ :=
  ((range w).filter (fun i => winDig b D w f a neg i = c)).card
structure Sites.Ok (S : Sites ι) (b D P w : ℕ) : Prop where
  hb : 2 ≤ b
  hD : 1 ≤ D
  hcop : Nat.Coprime D b
  hP : 1 ≤ P
  hper : b ^ P % D = 1 % D
  hPw : P ∣ w
  inj : Function.Injective S.pos
  mulP : ∀ k, P ∣ S.pos k
  sep : ∀ k l, S.pos k < S.pos l → S.pos k + w ≤ S.pos l
  small : ∀ k, 2 * |S.num k| < (b : ℤ) ^ w
  dvd : (D : ℤ) ∣ S.val b
  zero : ∃ k, S.pos k = 0
structure Sites.TopOk (S : Sites ι) (b D : ℕ) (t : ι) (A : ℕ) : Prop where
  isTop : S.IsTop t
  num_top : S.num t = (D : ℤ) * A
  one_le : 1 ≤ A
  below : S.negLt b t = false
def Sites.U (S : Sites ι) (b D : ℕ) : ℕ := (S.val b / D).toNat
theorem negLe_iff (h : S.Ok b D P w) (k : ι) :
    S.negLe b k = true ↔ ∃ l, S.pos l ≤ S.pos k ∧ S.num l < 0 ∧
      ∀ l', S.pos l < S.pos l' → S.pos l' ≤ S.pos k → S.num l' = 0 := …
theorem negLt_iff (h : S.Ok b D P w) (k : ι) :
    S.negLt b k = true ↔ ∃ l, S.pos l < S.pos k ∧ S.num l < 0 ∧
      ∀ l', S.pos l < S.pos l' → S.pos l' < S.pos k → S.num l' = 0 := …
theorem digit_gap (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (k : ι) (hk : k ≠ t) {i : ℕ}
    (hi1 : S.pos k + w ≤ i) (hi2 : i < S.nextPos k) :
    S.U b D / b ^ i % b = gdig b D (b ^ (S.nextPos k - 1 - i) * S.up D k % D) (S.negLe b k) := …
theorem digit_win (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (k : ι) {i : ℕ}
    (hi1 : S.pos k ≤ i) (hi2 : i < S.pos k + w) :
    S.U b D / b ^ i % b = winDig b D w (S.up D k) (S.num k) (S.negLt b k) (i - S.pos k) := …
theorem len_U (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) :
    Niceness.len b (S.U b D) = S.pos t + Niceness.len b A := …
theorem count_formula (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (c : ℕ) :
    (Nat.digits b (S.U b D)).count c + (if c = 0 then w - Niceness.len b A else 0)
      = ∑ k ∈ univ.erase t, ((S.gap k - w) / P) * perVec b D P (S.up D k) (S.negLe b k) c
        + ∑ k, winVec b D w (S.up D k) (S.num k) (S.negLt b k) c := …
theorem sum_perVec (hb : 2 ≤ b) (hD : 1 ≤ D) {f : ℕ} (hf : f < D) (neg : Bool) :
    ∑ c ∈ range b, perVec b D P f neg c = P := …
theorem count_move {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hnum : S'.num = S.num)
    (hord : ∀ k l, S.pos k < S.pos l ↔ S'.pos k < S'.pos l) (c : ℕ) :
    ((Nat.digits b (S'.U b D)).count c : ℤ) * P - (Nat.digits b (S.U b D)).count c * P
      = ∑ k, ((S'.pos k : ℤ) - S.pos k) *
          ((perVec b D P (S.upGe D k) (S.negLt b k) c : ℤ)
            - if k = t then 0 else (perVec b D P (S.up D k) (S.negLe b k) c : ℤ)) := …
theorem count_move_zero {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hnum : S'.num = S.num)
    (hord : ∀ k l, S.pos k < S.pos l ↔ S'.pos k < S'.pos l)
    (hmove : ∀ k, S'.pos k ≠ S.pos k → k ≠ t ∧ (D : ℤ) ∣ S.num k ∧ S.negLt b k = S.negLe b k) :
    ∀ c, (Nat.digits b (S'.U b D)).count c = (Nat.digits b (S.U b D)).count c := …
theorem count_recoef {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hpos : S'.pos = S.pos) (k₀ : ι) (hk₀ : k₀ ≠ t)
    (hother : ∀ k, k ≠ k₀ → S'.num k = S.num k) (hmod : (D : ℤ) ∣ S'.num k₀ - S.num k₀)
    (hsgn0 : 0 < S.num k₀) (hsgn1 : 0 < S'.num k₀) (c : ℕ) :
    ((Nat.digits b (S'.U b D)).count c : ℤ) - (Nat.digits b (S.U b D)).count c
      = (winVec b D w (S.up D k₀) (S'.num k₀) (S.negLt b k₀) c : ℤ)
        - winVec b D w (S.up D k₀) (S.num k₀) (S.negLt b k₀) c := …
```

### C.2 `Conj5.Arith`

```lean
def dd (b : ℕ) : ℕ := if (b - 1) % 2 = 1 then b - 1 else 2 * (b - 1)
def PP (b : ℕ) : ℕ := dd b ^ 3
def twoP (b : ℕ) : ℕ := 2 * (b - 1) / dd b
def ups (b : ℕ) : ℕ := if (b - 1) % 2 = 1 then b / 2 else 1
theorem dd_pos {b : ℕ} (hb : 3 ≤ b) : 1 ≤ dd b := …
theorem dd_coprime {b : ℕ} (hb : 3 ≤ b) : Nat.Coprime (dd b) b := …
theorem twoP_mul_ups {b : ℕ} (hb : 3 ≤ b) : twoP b * ups b % (b - 1) = 1 % (b - 1) := …
theorem p_dvd_dd (b : ℕ) : (b - 1) ∣ dd b := …
theorem pow_PP_mod {b : ℕ} (hb : 3 ≤ b) : b ^ PP b % dd b ^ 3 = 1 % dd b ^ 3 := …
theorem pow_PP_mod_dvd {b D : ℕ} (hb : 3 ≤ b) (hD : D ∣ dd b ^ 3) : b ^ PP b % D = 1 % D := …
theorem perVec_scale {b D P e f : ℕ} (he : 1 ≤ e) (neg : Bool) (c : ℕ) :
    perVec b (e * D) P (e * f) neg c = perVec b D P f neg c := …
theorem perVec_const {b a : ℕ} (hb : 3 ≤ b) (ha1 : 1 ≤ a) (ha2 : a ≤ b - 2) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b (dd b ^ 2) P (a * (dd b ^ 2 / (b - 1))) neg c = if c = a then P else 0 := …
theorem perVec_zero {b D : ℕ} (hb : 3 ≤ b) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b D P 0 neg c = if c = (if neg then b - 1 else 0) then P else 0 := …
def dvec (b c : ℕ) (x : ℕ) : ℤ :=
  if c + 1 < b then
    (if x = c + 1 then 1 else 0) - (if x = c then 1 else 0) - (if x = 1 then 1 else 0) + (if x = 0 then 1 else 0)
  else
    2 * (if x = 0 then 1 else 0) - (if x = b - 1 then 1 else 0) - (if x = 1 then 1 else 0)
      + (if x = b - 5 then 1 else 0) - (if x = b - 6 then 1 else 0)
def InLam (b : ℕ) (v : ℕ → ℤ) : Prop :=
  ∑ c ∈ range b, v c = 0 ∧ ((b : ℤ) - 1) ∣ ∑ c ∈ range b, (c : ℤ) * v c
theorem dvec_mem {b c : ℕ} (hb : 7 ≤ b) (hc1 : 1 ≤ c) (hc2 : c ≤ b - 1) : InLam b (dvec b c) := …
theorem lam_decomp {b : ℕ} (hb : 7 ≤ b) {v : ℕ → ℤ} (hv : InLam b v) {M : ℤ}
    (hM : ∀ c < b, |v c| ≤ M) :
    ∃ a : ℕ → ℤ, (∀ c ∈ Icc 1 (b - 1), |a c| ≤ (b : ℤ) * (b + 1) * M) ∧
      ∀ x < b, v x = ∑ c ∈ Icc 1 (b - 1), a c * dvec b c x := …
def L0 (b : ℕ) : ℕ :=
  dd b ^ 2 * (((b - 1 : ℕ) : ZMod (b ^ 2)) ^ 2 * ((dd b ^ 2 : ℕ) : ZMod (b ^ 2))⁻¹).val
def XX (b : ℕ) : ℕ := L0 b ^ 3
def hh (b : ℕ) : ℕ := PP b * (Nat.log b (6 * XX b) + 1)
def aC (b c : ℕ) : ℕ := (c * b ^ hh b + 6 * XX b - 1) / (6 * XX b)
def rC (b c : ℕ) : ℕ := 6 * XX b * aC b c - c * b ^ hh b
def Kal (b c : ℕ) : ℕ := (XX b + c) * b ^ hh b + rC b c
def Ksep (b c : ℕ) : ℕ := XX b * b ^ (hh b + 3 * PP b) + c * b ^ hh b + rC b c
theorem L0_props {b : ℕ} (hb : 7 ≤ b) :
    dd b ^ 2 ∣ L0 b ∧ L0 b % b ^ 2 = (b - 1) ^ 2 % b ^ 2 ∧ 1 ≤ L0 b ∧ L0 b ≤ dd b ^ 2 * b ^ 2 := …
theorem hh_props {b : ℕ} (hb : 7 ≤ b) : PP b ∣ hh b ∧ 1 ≤ hh b ∧ 6 * XX b < b ^ hh b := …
theorem rC_lt {b c : ℕ} (hb : 7 ≤ b) : rC b c < 6 * XX b ∧ 6 * XX b * aC b c = c * b ^ hh b + rC b c := …
theorem winVec_int {b D w K : ℕ} (hb : 2 ≤ b) (hD : 1 ≤ D) (hK : K < b ^ w) (c : ℕ) :
    winVec b D w 0 ((D : ℤ) * K) false c
      = (Nat.digits b K).count c + (if c = 0 then w - Niceness.len b K else 0) := …
theorem collision {b c D w : ℕ} (hb : 7 ≤ b) (hc1 : 1 ≤ c) (hc2 : c ≤ b - 1) (hD : 1 ≤ D)
    (hw : Ksep b c < b ^ w) (x : ℕ) :
    (winVec b D w 0 ((D : ℤ) * Kal b c) false x : ℤ) - winVec b D w 0 ((D : ℤ) * Ksep b c) false x
      = dvec b c x := …
theorem Kal_lt_Ksep {b c : ℕ} (hb : 7 ≤ b) : Kal b c < Ksep b c ∧ 0 < Kal b c := …
```

### C.3 `Conj5.Cosets`

```lean
def gg (b k' : ℕ) : ℕ := Nat.gcd (3 * k') (dd b ^ 2 / (b - 1))
def Kset (b k' δ : ℕ) : Finset ℕ :=
  (range (dd b ^ 2)).filter (fun ξ => ξ % (gg b k' * (b - 1)) = 3 * k' * δ % (gg b k' * (b - 1)))
noncomputable def omg (b k' δ c : ℕ) : ℚ :=
  (((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card : ℚ) / (Kset b k' δ).card
noncomputable def uk (b k' c : ℕ) : ℚ := (∑ δ ∈ Icc 1 (b - 2), omg b k' δ c) / ((b : ℚ) - 2)
noncomputable def uu (b c : ℕ) : ℚ := (2 * uk b 1 c + uk b 2 c) / 3
theorem Kset_card {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    (Kset b k' δ).card * (gg b k' * (b - 1)) = dd b ^ 2 := …
theorem zero_mem_Kset {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    0 ∈ Kset b k' δ ↔ (b - 1) ∣ δ := …
theorem Kset_disjoint {b k' δ δ' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (h : δ % (b - 1) ≠ δ' % (b - 1)) :
    Disjoint (Kset b k' δ) (Kset b k' δ') := …
theorem mul_b_mem_Kset {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hξ : ξ ∈ Kset b k' δ) :
    b * ξ % dd b ^ 2 ∈ Kset b k' δ := …
theorem lift_average {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ)
    (hξ : ξ ∈ Kset b k' δ) (neg : Bool) (c : ℕ) :
    (∑ Δ ∈ range (4 * (b - 1)),
        (perVec b (dd b ^ 2) (PP b) ((ξ + 3 * k' * (b - 1) * Δ) % dd b ^ 2) neg c : ℚ))
      = 4 * ((b : ℚ) - 1) * PP b * omg b k' δ c := …
theorem orbit_identity {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hp : (b - 1).Prime) (hk : k' = 1 ∨ k' = 2)
    (hδ : ¬ (b - 1) ∣ δ) (hξ : ξ ∈ Kset b k' δ) (neg : Bool) (c : ℕ) :
    (perVec b (dd b ^ 2) (PP b) ξ neg c : ℚ) = PP b * omg b k' δ c := …
theorem omg_nonneg (b k' δ c : ℕ) : 0 ≤ omg b k' δ c := …
theorem sum_omg {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    ∑ c ∈ range b, omg b k' δ c = 1 := …
theorem uk_close {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hc : c < b) :
    |uk b k' c - 1 / b| ≤ 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) := …
theorem uk_symm {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hc : c < b) :
    uk b k' c = uk b k' (b - 1 - c) := …
theorem uu_close {b c : ℕ} (hb : 7 ≤ b) (hc : c < b) :
    |uu b c - 1 / b| ≤ 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) := …
theorem uu_symm {b : ℕ} (hb : 7 ≤ b) : uu b 0 = uu b (b - 1) := …
theorem sum_uu {b : ℕ} (hb : 7 ≤ b) : ∑ c ∈ range b, uu b c = 1 := …
```

### C.4 `Conj5.Formal`

```lean
inductive Var (q ns : ℕ) where
  | Y : Var q ns
  | Z : Fin q → Var q ns
  | lo : Fin ns → Var q ns
  | hi : Fin ns → Var q ns
  | U : Fin ns → Var q ns
  | Vv : Fin ns → Var q ns
  | Ww : Fin ns → Var q ns
  | T : Var q ns
  deriving DecidableEq
structure HighExp (ns : ℕ) where
  elo : Fin ns → ℕ
  ehi : Fin ns → ℕ
  eU : Fin ns → ℕ
  eV : Fin ns → ℕ
  eW : Fin ns → ℕ
  eT : ℕ
def vpos (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) : Var q ns → ℕ
  | .Y => V
  | .Z j => x j
  | .lo ν => E.elo ν
  | .hi ν => E.ehi ν
  | .U ν => E.eU ν
  | .Vv ν => E.eV ν
  | .Ww ν => E.eW ν
  | .T => E.eT

/-- the position of a monomial -/
def mpos (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var q ns →₀ ℕ) : ℕ :=
  s.sum (fun v e => e * vpos V x E v)
noncomputable def evalB (b V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) : MvPolynomial (Var q ns) ℚ →+* ℚ :=
  MvPolynomial.eval (fun v => (b : ℚ) ^ vpos V x E v)
theorem evalB_monomial (b V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var q ns →₀ ℕ) (a : ℚ) :
    evalB b V x E (monomial s a) = a * (b : ℚ) ^ mpos V x E s := …
theorem mpos_add (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s s' : Var q ns →₀ ℕ) :
    mpos V x E (s + s') = mpos V x E s + mpos V x E s' := …
structure Macro (b : ℕ) where
  C : ℕ → ℤ
  Dm : ℕ → Fin b → ℤ
  Hc : ℕ
structure High (ns : ℕ) where
  ctype : Fin ns → ℕ
  Atop : ℕ
noncomputable def Rpoly (b m : ℕ) : MvPolynomial (Var b ns) ℚ :=
  C ((dd b : ℚ)⁻¹) * (X .Y ^ (m + 1) + X .Y - X .Y ^ m - 1)
noncomputable def Cpoly (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  ∑ i ∈ range m, (C (M.C i : ℚ) * X .Y ^ i + ∑ j : Fin b, C (M.Dm i j : ℚ) * X .Y ^ i * X (.Z j))
noncomputable def Hplus (b : ℕ) (H : High ns) : MvPolynomial (Var b ns) ℚ :=
  ∑ ν : Fin ns, (C (L0 b : ℚ) * (X (.lo ν) + X (.hi ν) + X (.U ν) + X (.Vv ν))
      + C ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * X (.Ww ν))
    + C (H.Atop : ℚ) * X .T
noncomputable def n0poly (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  Rpoly b m + Cpoly b m M + C (M.Hc : ℚ) * X .Y ^ (m + 1)
noncomputable def npoly (b m : ℕ) (M : Macro b) (H : High ns) : MvPolynomial (Var b ns) ℚ :=
  n0poly b m M + Hplus b H * X .Y ^ (m + 1)
noncomputable def nRoot (b m V : ℕ) (x : ℕ → ℕ) (M : Macro b) (H : High ns) (E : HighExp ns) : ℕ :=
  (⌊evalB b V x E (npoly b m M H)⌋).toNat
noncomputable def macroMono {j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) : Var q ns →₀ ℕ :=
  Finsupp.single .Y a + ∑ i, (match f i with
    | none => 0
    | some l => Finsupp.single (.Z l) 1)
noncomputable def macroSet (q ns m j : ℕ) : Finset (Var q ns →₀ ℕ) :=
  ((range (j * (m + 1))) ×ˢ (univ : Finset (Fin j → Option (Fin q)))).image
    (fun af => macroMono af.1 af.2) ∪ {Finsupp.single .Y (j * (m + 1))}
def zdeg (s : Var q ns →₀ ℕ) : ℕ := ∑ j : Fin q, s (.Z j)
def ldeg (s : Var q ns →₀ ℕ) : ℕ :=
  ∑ ν : Fin ns, (s (.lo ν) + s (.hi ν) + s (.U ν) + s (.Vv ν) + s (.Ww ν)) + s .T
theorem zdeg_add (s t : Var q ns →₀ ℕ) : zdeg (s + t) = zdeg s + zdeg t := …
theorem ldeg_add (s t : Var q ns →₀ ℕ) : ldeg (s + t) = ldeg s + ldeg t := …
def isMacroVar : Var q ns → Bool
  | .Y => true
  | .Z _ => true
  | _ => false

/-- the macro part `Y^a Z^S` of a monomial -/
noncomputable def macroPart (s : Var q ns →₀ ℕ) : Var q ns →₀ ℕ :=
  s.filter (fun v => isMacroVar v = true)
noncomputable def labelPart (s : Var q ns →₀ ℕ) : Var q ns →₀ ℕ := s - macroPart s
theorem support_npoly_pow {b m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : s ∈ (npoly b m M H ^ j).support) :
    zdeg s + ldeg s ≤ j ∧ s .Y ≤ j * (m + 1) ∧ (m + 1) * ldeg s ≤ s .Y := …
theorem coeff_npoly_pow_int {b m j : ℕ} (hb : 7 ≤ b) (hj : j ≤ 3) (M : Macro b) (H : High ns)
    (hA : dd b ^ 2 ∣ H.Atop) (s : Var b ns →₀ ℕ) :
    (∃ z : ℤ, (dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s = z) ∧
      (1 ≤ ldeg s → ∃ z : ℤ, (npoly b m M H ^ j).coeff s = z) := …
theorem coeff_npoly_pow_macro {b m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : ldeg s = 0) : (npoly b m M H ^ j).coeff s = (n0poly b m M ^ j).coeff s := …
theorem evalB_npoly {b m V : ℕ} {x : ℕ → ℕ} (M : Macro b) (H : High ns) (E : HighExp ns)
    (hint : ∃ z : ℤ, evalB b V x E (npoly b m M H) = z) (hpos : 0 < evalB b V x E (npoly b m M H)) :
    evalB b V x E (npoly b m M H) = nRoot b m V x M H E := …
```

### C.5 `Conj5.Design`

```lean
def N1 (b : ℕ) : ℕ := 5 * (b - 1) / 4
noncomputable def sig (b : ℕ) : ℚ := (3 / 20) / ((N1 b : ℚ) + 1 / 4)
noncomputable def eps0 (b : ℕ) : ℚ := sig b / 4 ^ (b + 2)
noncomputable def rho (b : ℕ) : ℚ := eps0 b / 12
noncomputable def t0 (b : ℕ) (j : ℕ) : ℚ := 3 / 20 + j * sig b + eps0 b * (4 ^ j - 1)
noncomputable def zz (b : ℕ) : ℚ := t0 b (b - 1)
noncomputable def wt (b l : ℕ) : ℚ := (t0 b l - t0 b (l - 1)) / (zz b - 3 / 20)
noncomputable def tsum {ns : ℕ} (b : ℕ) (s : Var b ns →₀ ℕ) : ℚ := ∑ j : Fin b, (s (.Z j) : ℚ) * t0 b j
def InBox (b : ℕ) (r : ℚ) (t : Fin b → ℚ) : Prop := ∀ j, |t j - t0 b j| ≤ r
def Sep (b P Θ V : ℕ) (x : ℕ → ℕ) : Prop :=
  P ∣ V ∧ (∀ j, P ∣ x j) ∧ (∀ j < b, 0 < x j) ∧ StrictMonoOn x (Set.Iio b) ∧ x (b - 1) < 2 * x 0 ∧
    3 * x (b - 1) + Θ ≤ V ∧
    ∀ s s' : Fin 3 → Option (Fin b), (∑ i, (s i).elim 0 (fun j => x j)) ≠ (∑ i, (s' i).elim 0 (fun j => x j)) →
      (∑ i, (s i).elim 0 (fun j => x j)) + Θ ≤ (∑ i, (s' i).elim 0 (fun j => x j)) ∨ (∑ i, (s' i).elim 0 (fun j => x j)) + Θ ≤ (∑ i, (s i).elim 0 (fun j => x j))
def Chamber (b P Θ V : ℕ) (x : ℕ → ℕ) : Prop :=
  0 < V ∧ P ∣ V ∧ (∀ j, P ∣ x j) ∧ InBox b (rho b) (fun j => (x j : ℚ) / V) ∧ 2 * (Θ : ℚ) ≤ eps0 b * V
theorem t0_sums_sep {b : ℕ} (hb : 20 ≤ b) (s s' : Fin 3 → Option (Fin b))
    (h : Multiset.map (fun i => s i) Finset.univ.val ≠ Multiset.map (fun i => s' i) Finset.univ.val) :
    eps0 b ≤ |(∑ i, (s i).elim 0 (fun j => t0 b j)) - (∑ i, (s' i).elim 0 (fun j => t0 b j))| := …
theorem t0_shape {b : ℕ} (hb : 20 ≤ b) :
    t0 b (b - 1) < 2 * t0 b 0 ∧ eps0 b ≤ 1 - 3 * zz b ∧ StrictMono (fun j : ℕ => t0 b j) ∧
      0 < eps0 b ∧ (∀ l ∈ Icc 1 (b - 1), wt b l ≤ 67 / (64 * ((b : ℚ) - 1))) := …
theorem chamber_sep {b P Θ V : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (hx : ∀ j < b, 0 < x j) :
    Sep b P Θ V x := …
theorem chamber_order {b P Θ V ns : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (hΘ : 1 ≤ Θ)
    (E : HighExp ns) (s s' : Var b ns →₀ ℕ) (hs : zdeg s ≤ 3) (hs' : zdeg s' ≤ 3)
    (hm : macroPart s = s) (hm' : macroPart s' = s') :
    mpos V x E s < mpos V x E s' ↔ (s .Y < s' .Y ∨ (s .Y = s' .Y ∧ tsum b s < tsum b s')) := …
noncomputable def QQ (b : ℕ) : ℚ := 5 / b - 3 * uu b 0
noncomputable def Abar (b c : ℕ) : ℚ := if c = 0 then QQ b else (5 / b - 3 * uu b c) / 2
noncomputable def Astar (b c : ℕ) : ℚ :=
  if c = 0 then QQ b / (2 * (1 - 3 / 20)) else (1 - QQ b / (2 * (1 - 3 / 20))) / ((b : ℚ) - 2)
noncomputable def Aprime (b c : ℕ) : ℚ := (Abar b c - (1 + 3 / 20 - zz b) * Astar b c) / (zz b - 3 / 20)
def epsD : ℚ := 1 / 20
noncomputable def Al (b l c : ℕ) : ℚ := Aprime b c + epsD * ((if c = l - 1 then 1 else 0) - wt b (c + 1))
noncomputable def Amarg (b l c : ℕ) : ℚ := if l = 0 ∨ b ≤ l then Astar b c else Al b l c
def IC (b : ℕ) : Prop :=
  ∀ c < b - 1, 1 / (2 * ((b : ℚ) - 2)) ≤ Astar b c ∧ ∀ l ∈ Icc 1 (b - 1), 1 / (2 * ((b : ℚ) - 2)) ≤ Al b l c
noncomputable def Sid (b : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  if c = 0 then (1 - t 0) * Astar b 0
  else if c < b - 1 then
    (1 + t 0 - t (b - 1)) * Astar b c + ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l c
  else ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l 0 + (2 * t 0 - t (b - 1)) * Astar b 0
noncomputable def Fid (b m : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ := m * (2 * Sid b t c + 3 * uu b c)
noncomputable def iota (b : ℕ) : ℚ := (1 + 3 / Astar b 0) / epsD
theorem Sid_sum {b : ℕ} (hb : 20 ≤ b) (t : ℕ → ℚ) : ∑ c ∈ range b, Sid b t c = 1 := …
theorem Fid_t0 {b m : ℕ} (hb : 20 ≤ b) (c : ℕ) (hc : c < b) :
    Fid b m (fun j => t0 b j) c = 5 * m / b := …
theorem jac_lower {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (t τ : ℕ → ℚ) (hτ : τ (b - 1) = 0) (j : ℕ) (hj : j < b - 1) :
    |τ j| ≤ iota b * ∑ c ∈ range (b - 1), |Sid b (fun i => t i + τ i) c - Sid b t c| := …
theorem Sid_lip {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (t τ : ℕ → ℚ) :
    ∑ c ∈ range b, |Sid b (fun i => t i + τ i) c - Sid b t c| ≤ 3 * ∑ j ∈ range b, |τ j| := …
theorem iota_pos {b : ℕ} (hb : 20 ≤ b) (hic : IC b) : 0 < iota b ∧ iota b ≤ 120 * ((b : ℚ) - 1) := …
theorem ic_of_large {b : ℕ} (hb : 4096 ≤ b) : IC b := …
```

### C.6 `Conj5.Macro`

```lean
abbrev Strs := ℕ → ℕ → ℕ
def cres (b : ℕ) (a : Strs) (l i : ℕ) : ℕ := ups b * a l i % (b - 1)
def dres (b : ℕ) (a : Strs) (i j : ℕ) : ℕ :=
  ((∑ r ∈ range (i + 1), ((cres b a (j + 1) r : ℤ) - cres b a j r)) % ((b : ℤ) - 1)).toNat
def dresPrev (b : ℕ) (a : Strs) (i j : ℕ) : ℕ := if i = 0 then 0 else dres b a (i - 1) j
def macroOf (b : ℕ) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ) : Macro b where
  C := fun i => 2 * ((b : ℤ) - 1)
      + (((cres b a 0 i : ℤ) - ∑ j ∈ range b, (dresPrev b a i j : ℤ)) % ((b : ℤ) - 1))
      + ((b : ℤ) - 1) * L i
  Dm := fun i j => -2 * ((b : ℤ) - 1) + dres b a i j
  Hc := Hc
def MacroBounds (b m : ℕ) (M : Macro b) : Prop :=
  (∀ i < m, 2 * ((b : ℤ) - 1) ≤ M.C i ∧ M.C i < 3 * ((b : ℤ) - 1) + 4 * ((b : ℤ) - 1) ^ 2) ∧
    (∀ i < m, ∀ j, -2 * ((b : ℤ) - 1) ≤ M.Dm i j ∧ M.Dm i j ≤ -((b : ℤ) - 1) - 1) ∧ M.Hc < b - 1
theorem macroOf_bounds {b m : ℕ} (hb : 20 ≤ b) (a : Strs) (L : ℕ → ℕ) (hL : ∀ i, L i < 4 * (b - 1))
    (Hc : ℕ) (hHc : Hc < b - 1) : MacroBounds b m (macroOf b a L Hc) := …
def cst {b : ℕ} (M : Macro b) (i l : ℕ) : ℤ :=
  M.C i + ∑ j : Fin b, (if (j : ℕ) < l then M.Dm i j else if i = 0 then 0 else M.Dm (i - 1) j)
theorem cst_macroOf {b : ℕ} (hb : 20 ≤ b) (a : Strs) (ha : ∀ l i, a l i < b - 1) (L : ℕ → ℕ) (Hc i l : ℕ)
    (hl : l ≤ b) :
    ((twoP b : ℤ) * cst (macroOf b a L Hc) i l) % ((b : ℤ) - 1) = a l i ∧
      (1 ≤ i → ((cst (macroOf b a L Hc) (i - 1) l - cst (macroOf b a L Hc) i l) % ((b : ℤ) - 1))
        = ((ups b : ℤ) * ((a l (i - 1) : ℤ) - a l i)) % ((b : ℤ) - 1)) := …
def flt {b ns : ℕ} (s s' : Var b ns →₀ ℕ) : Prop := s .Y < s' .Y ∨ (s .Y = s' .Y ∧ tsum b s < tsum b s')
noncomputable instance {b ns : ℕ} (s s' : Var b ns →₀ ℕ) : Decidable (flt s s') := Classical.dec _
noncomputable def stateOf {b ns : ℕ} (s : Var b ns →₀ ℕ) : ℕ :=
  ((range b).filter (fun j => t0 b j ≤ tsum b s)).card
noncomputable def upF {ns : ℕ} (b m : ℕ) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) : ℕ :=
  ((∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
      ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) % ((dd b : ℤ) ^ j)).toNat
noncomputable def kappa {ns : ℕ} (b m : ℕ) (M : Macro b) (j s : ℕ) (μ : Var b ns →₀ ℕ) : ℚ :=
  (j.choose s : ℚ) * (if s * (m + 1) ≤ μ .Y then
    (n0poly (ns := ns) b m M ^ (j - s)).coeff (μ - Finsupp.single .Y (s * (m + 1))) else 0)
noncomputable def sgnTop {ns : ℕ} (b m : ℕ) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) : Bool :=
  decide (∃ μ' ∈ macroSet b ns m j, ∃ s ≤ j, ¬ flt μ μ' ∧ kappa b m M j s μ' < 0 ∧
    ∀ μ'' ∈ macroSet b ns m j, ∀ s'' ≤ j, ¬ flt μ μ'' →
      (flt μ' μ'' ∨ (μ'' = μ' ∧ s < s'')) → kappa b m M j s'' μ'' = 0)
noncomputable def piSl {ns : ℕ} (b m : ℕ) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) (c : ℕ) : ℕ :=
  perVec b (dd b ^ j) (PP b) (upF b m M j μ) (sgnTop b m M j μ) c
noncomputable def succM {ns : ℕ} (b m j : ℕ) (μ : Var b ns →₀ ℕ) : Var b ns →₀ ℕ :=
  if h : ((macroSet b ns m j).filter (fun μ' => flt μ μ')).Nonempty then
    Classical.choose (((macroSet b ns m j).filter (fun μ' => flt μ μ')).exists_min_image
      (fun μ' => (toLex (μ' .Y, tsum b μ'))) h)
  else μ
noncomputable def topM {ns : ℕ} (b m j : ℕ) : Var b ns →₀ ℕ := Finsupp.single .Y (j * (m + 1))
noncomputable def tsumAt {ns : ℕ} (b : ℕ) (t : ℕ → ℚ) (s : Var b ns →₀ ℕ) : ℚ :=
  ∑ j : Fin b, (s (.Z j) : ℚ) * t j
noncomputable def gapQ {ns : ℕ} (b m j : ℕ) (t : ℕ → ℚ) (μ : Var b ns →₀ ℕ) : ℚ :=
  ((succM b m j μ) .Y : ℚ) - μ .Y + tsumAt b t (succM b m j μ) - tsumAt b t μ
noncomputable def Fcnt (ns b m : ℕ) (M : Macro b) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  ∑ j ∈ ({2, 3} : Finset ℕ), ∑ μ ∈ (macroSet b ns m j).erase (topM b m j),
    gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b
def BulkSq (m a : ℕ) : Prop := (2 ≤ a ∧ a ≤ m - 1) ∨ (m + 2 ≤ a ∧ a ≤ 2 * m - 2)
def BulkCu (m a : ℕ) : Prop := 3 ≤ a % m ∧ a % m ≤ m - 1 ∧ a / m ≤ 2 ∧ 1 ≤ m
def kpr (β : ℕ) : ℕ := if β = 1 then 2 else 1
theorem upF_sq {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    upF b m M 2 μ = (dd b ^ 2 / (b - 1)) *
      ((((twoP b : ℤ) * cst M (μ .Y % m) (stateOf μ)) % ((b : ℤ) - 1)).toNat) := …
theorem upF_cu {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y)) :
    dd b ∣ upF b m M 3 μ ∧
      upF b m M 3 μ / dd b ∈ Kset b (kpr (μ .Y / m))
        (((cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ)) % ((b : ℤ) - 1)).toNat) := …
theorem sgnTop_sq {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    sgnTop b m M 2 μ = decide (zdeg μ = 1) := …
theorem coeff_sq_sign {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    (zdeg μ = 1 → (n0poly (ns := ns) b m M ^ 2).coeff μ < 0) ∧
theorem upF_lift {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y)) :
    (upF b m (macroOf b a L Hc) 3 μ / dd b) % dd b ^ 2
      = (upF b m (macroOf b a 0 Hc) 3 μ / dd b
          + 3 * kpr (μ .Y / m) * (b - 1) * ((L (μ .Y % m - 1) + 4 * (b - 1) - L (μ .Y % m)) % (4 * (b - 1))))
        % dd b ^ 2 := …
```

### C.7 `Conj5.Strings`

```lean
def symCount (a : ℕ → ℕ) (m r : ℕ) : ℕ := ((range m).filter (fun i => a i = r)).card
def diffCount (p : ℕ) (a : ℕ → ℕ) (m δ : ℕ) : ℕ :=
  ((Ico 1 m).filter (fun i => (a (i - 1) + p - a i) % p = δ)).card
theorem strings_exist {p M₀ : ℕ} (hp : 3 ≤ p) (hM : 1 ≤ M₀) (v : ℕ → ℚ)
    (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (hsum : ∑ r ∈ range p, v r = 1) :
    ∃ a : ℕ → ℕ, (∀ i, a i < p) ∧
      (∀ r < p, |(symCount a (2 * (p - 1) * M₀) r : ℚ) - (2 * (p - 1) * M₀ : ℕ) * v r| < (p : ℚ) - 2) ∧
      (∑ δ ∈ Ico 1 p, |(diffCount p a (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
        + diffCount p a (2 * (p - 1) * M₀) 0 ≤ 2 * p - 1 := …
noncomputable def strOf (p M₀ : ℕ) (v : ℕ → ℚ) : ℕ → ℕ := by
  classical
  exact if h : 3 ≤ p ∧ 1 ≤ M₀ ∧ (∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) ∧ ∑ r ∈ range p, v r = 1 then
    Classical.choose (strings_exist h.1 h.2.1 v h.2.2.1 h.2.2.2) else fun _ => 0
theorem strOf_spec {p M₀ : ℕ} (hp : 3 ≤ p) (hM : 1 ≤ M₀) (v : ℕ → ℚ)
    (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (hsum : ∑ r ∈ range p, v r = 1) :
    (∀ i, strOf p M₀ v i < p) ∧
      (∀ r < p, |(symCount (strOf p M₀ v) (2 * (p - 1) * M₀) r : ℚ) - (2 * (p - 1) * M₀ : ℕ) * v r|
        < (p : ℚ) - 2) ∧
      (∑ δ ∈ Ico 1 p, |(diffCount p (strOf p M₀ v) (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
        + diffCount p (strOf p M₀ v) (2 * (p - 1) * M₀) 0 ≤ 2 * p - 1 := …
noncomputable def designStrs (b M₀ : ℕ) : Strs := fun l => strOf (b - 1) M₀ (Amarg b l)
theorem Amarg_prob {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (l : ℕ) :
    (∀ r < b - 1, 1 / (2 * (((b - 1 : ℕ) : ℚ) - 1)) ≤ Amarg b l r) ∧ ∑ r ∈ range (b - 1), Amarg b l r = 1 := …
```

### C.8 `Conj5.HighPart`

```lean
def A0 {b : ℕ} (m : ℕ) (M : Macro b) : ℕ :=
  4 + ∑ i ∈ range m, ((M.C i).natAbs + ∑ j : Fin b, (M.Dm i j).natAbs) + M.Hc
def Amax (b jmax : ℕ) : ℕ := b ^ jmax + L0 b * b ^ hh b
def Acal {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ :=
  8 * (1 + A0 m M) ^ 3 * Amax b jmax ^ 3 * b ^ (hh b + 3 * PP b)
def wW {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ :=
  PP b * (Nat.log b (2 * dd b ^ 3 * Acal m M jmax) + 1)
def Z0 {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ := wW m M jmax + 2 * hh b + 3 * PP b
def GG {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ :=
  PP b * ((wW m M jmax + 4 * hh b + 3 * (Z0 m M jmax * 4 ^ ns) + 3 * PP b) / PP b + 1)
def TT {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ := GG m M jmax ns * 16 ^ (3 * ns + 1)
def Theta {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ := 3 * TT m M jmax ns + 2 * wW m M jmax
def Ec (ν i : ℕ) : ℕ := 16 ^ (3 * ν + i)
def hexp {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) (η : Fin ns → Bool) : HighExp ns where
  elo := fun ν => GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) - Z0 m M jmax * 4 ^ (ν : ℕ)
  ehi := fun ν => GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) + (if η ν then PP b else 0)
  eU := fun ν => GG m M jmax ns * (3 * Ec ν 1)
  eV := fun ν => GG m M jmax ns * (3 * Ec ν 2)
  eW := fun ν => GG m M jmax ns * (3 * Ec ν 3) - hh b
  eT := TT m M jmax ns
def isLabel {q ns : ℕ} : Var q ns → Bool
  | .Y => false
  | .Z _ => false
  | _ => true

/-- a pattern: a monomial in the label variables of degree at most `3` -/
def IsPattern {q ns : ℕ} (L : Var q ns →₀ ℕ) : Prop :=
  (∀ v ∈ L.support, isLabel v = true) ∧ ldeg L ≤ 3
def code {q ns : ℕ} (L : Var q ns →₀ ℕ) : ℕ :=
  ∑ ν : Fin ns, ((L (.lo ν) + L (.hi ν)) * (Ec ν 1 + Ec ν 2 + Ec ν 3) + L (.U ν) * (3 * Ec ν 1)
      + L (.Vv ν) * (3 * Ec ν 2) + L (.Ww ν) * (3 * Ec ν 3)) + L .T * 16 ^ (3 * ns + 1)
def collapse {q ns : ℕ} (L : Var q ns →₀ ℕ) : (Fin ns → ℕ) × (Fin ns → ℕ) × (Fin ns → ℕ) × (Fin ns → ℕ) × ℕ :=
  (fun ν => L (.lo ν) + L (.hi ν), fun ν => L (.U ν), fun ν => L (.Vv ν), fun ν => L (.Ww ν), L .T)
noncomputable def triS {q ns : ℕ} (ν : Fin ns) : Var q ns →₀ ℕ := Finsupp.single (.hi ν) 3
noncomputable def triU {q ns : ℕ} (ν : Fin ns) : Var q ns →₀ ℕ :=
  Finsupp.single (.U ν) 1 + Finsupp.single (.Vv ν) 1 + Finsupp.single (.Ww ν) 1
theorem code_decode {q ns : ℕ} {L L' : Var q ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (h : code L = code L') :
    collapse L = collapse L' ∨ ∃ ν, (collapse L = collapse (triS (q := q) ν) ∧ collapse L' = collapse (triU (q := q) ν)) ∨
theorem code_le {q ns : ℕ} {L : Var q ns →₀ ℕ} (hL : IsPattern L) :
    code L ≤ ldeg L * 16 ^ (3 * ns + 1) ∧ (code L = ldeg L * 16 ^ (3 * ns + 1) → L = Finsupp.single (Var.T : Var q ns) (ldeg L)) := …
structure HighOk (b m : ℕ) (M : Macro b) (jmax ns : ℕ) (H : High ns) : Prop where
  hb : 20 ≤ b
  hjmax : 3 ≤ jmax
  hAtop : H.Atop < b ^ jmax
  hAtop1 : 1 ≤ H.Atop
  hAtopd : dd b ^ 2 ∣ H.Atop
  hctype : ∀ ν, 1 ≤ H.ctype ν ∧ H.ctype ν ≤ b - 1
theorem pattern_sep {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hne : L ≠ L') (hnd : ∀ ν, ¬ ((L = triS ν ∧ L' = triU ν) ∨ (L = triU ν ∧ L' = triS ν))) :
    mpos V x (hexp m M jmax ns η) L + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L' ∨
      mpos V x (hexp m M jmax ns η) L' + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L := …
theorem designed_gap {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) (ν : Fin ns) :
    mpos (q := b) V x (hexp m M jmax ns η) (triS ν)
theorem pattern_near_code {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    2 * mpos V x (hexp m M jmax ns η) L + GG m M jmax ns ≥ 2 * GG m M jmax ns * code L ∧
      2 * mpos V x (hexp m M jmax ns η) L ≤ 2 * GG m M jmax ns * code L + GG m M jmax ns := …
theorem pattern_lower {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hE : collapse L = collapse L') (hlo : ∀ ν, L (.lo ν) ≤ L' (.lo ν)) (hne : L ≠ L') :
    mpos V x (hexp m M jmax ns η) L' + wW m M jmax + 2 * hh b ≤ mpos V x (hexp m M jmax ns η) L := …
theorem pattern_le_top {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    mpos V x (hexp m M jmax ns η) L ≤ ldeg L * TT m M jmax ns ∧
      (L ≠ Finsupp.single .T (ldeg L) →
        mpos V x (hexp m M jmax ns η) L + wW m M jmax ≤ ldeg L * TT m M jmax ns) := …
```

### C.9 `Conj5.Expansion`

```lean
noncomputable def dropSet (b m ns j : ℕ) : Finset (Var b ns →₀ ℕ) :=
  if j = 3 then univ.image (fun ν : Fin ns => topM b m 3 + triS ν) else ∅
noncomputable def siteSet (b m : ℕ) (M : Macro b) (H : High ns) (j : ℕ) : Finset (Var b ns →₀ ℕ) :=
  ((npoly b m M H ^ j).support ∪ macroSet b ns m j) \ dropSet b m ns j
noncomputable def mergeNum (b m : ℕ) (η : Fin ns → Bool) (j : ℕ) (s : Var b ns →₀ ℕ) : ℤ :=
  if j = 3 ∧ ∃ ν, s = topM b m 3 + triU ν then
    (dd b : ℤ) ^ 3 * XX b * (b : ℤ) ^ (hh b + 3 * (if (∃ ν, s = topM b m 3 + triU ν ∧ η ν = true) then PP b else 0))
  else 0
noncomputable def siteList (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (η : Fin ns → Bool) (V : ℕ)
    (x : ℕ → ℕ) (j : ℕ) : Sites {s // s ∈ siteSet b m M H j} where
  pos := fun s => mpos V x (hexp m M jmax ns η) s.1
  num := fun s => ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s.1⌋ + mergeNum b m η j s.1
noncomputable def topSite (b m ns j : ℕ) : Var b ns →₀ ℕ := topM b m j + Finsupp.single .T j
noncomputable def nR (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) : ℕ :=
  nRoot b m V x M H (hexp m M jmax ns η)
structure RootOk (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (V : ℕ) (x : ℕ → ℕ) : Prop where
  hm : 8 ≤ m
  hM : MacroBounds b m M
  hH : HighOk b m M jmax ns H
  hsep : Sep b (PP b) (Theta m M jmax ns) V x
theorem topSite_mem {M : Macro b} {H : High ns} {j : ℕ} (hj : j = 2 ∨ j = 3) :
    topSite b m ns j ∈ siteSet b m M H j := …
theorem siteList_ok {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) :
    (siteList m M jmax H η V x j).Ok b (dd b ^ j) (PP b) (wW m M jmax) ∧
      (siteList m M jmax H η V x j).TopOk b (dd b ^ j) ⟨topSite b m ns j, topSite_mem hj⟩ (H.Atop ^ j) ∧
      (siteList m M jmax H η V x j).U b (dd b ^ j) = nR m M jmax H η V x ^ j ∧
      1 ≤ nR m M jmax H η V x := …
theorem len_nR {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) :
    Niceness.len b (nR m M jmax H η V x ^ 2) + Niceness.len b (nR m M jmax H η V x ^ 3)
      = 5 * (m + 1) * V + 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3) := …
theorem nR_mod {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) :
    ((nR m M jmax H η V x : ℤ) - (∑ i ∈ range m, (M.C i + ∑ j : Fin b, M.Dm i j) + M.Hc)) % ((b : ℤ) - 1) = 0 := …
theorem negLe_clusterTop {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j)
    (k : {s // s ∈ siteSet b m M H j}) (hk : macroPart k.1 = μ)
    (htop : ∀ k' : {s // s ∈ siteSet b m M H j}, macroPart k'.1 = μ →
      (siteList m M jmax H η V x j).pos k' ≤ (siteList m M jmax H η V x j).pos k) :
    (siteList m M jmax H η V x j).negLe b k = sgnTop b m M j μ ∧
      (siteList m M jmax H η V x j).up (dd b ^ j) k = upF b m M j μ := …
theorem Fcnt_ns (M : Macro b) (t : ℕ → ℚ) (c : ℕ) : Fcnt ns b m M t c = Fcnt 0 b m M t c := …
theorem Fcnt_sum {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (t : ℕ → ℚ) :
    ∑ c ∈ range b, Fcnt ns b m M t c = 5 * (m + 1) := …
theorem count_affine {M : Macro b} {H : High ns} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M)
    (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) :
    ∃ E : ℕ → ℚ, (∑ c ∈ range b, E c
        = 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3)) ∧
      ∀ V x, Chamber b (PP b) (Theta m M jmax ns) V x → (∀ j < b, 0 < x j) →
        ∀ c, (KNice5.cnt b (nR m M jmax H η V x) c : ℚ) = V * Fcnt ns b m M (fun j => (x j : ℚ) / V) c + E c := …
noncomputable def alphaF (M : Macro b) (c : ℕ) : ℚ := Fcnt 0 b m M (fun _ => 0) c
noncomputable def betaF (M : Macro b) (j c : ℕ) : ℚ :=
  Fcnt 0 b m M (fun i => if i = j then 1 else 0) c - Fcnt 0 b m M (fun _ => 0) c
theorem Fcnt_affine (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt 0 b m M t c = alphaF (m := m) M c + ∑ j ∈ range b, t j * betaF (m := m) M j c := …
```

### C.10 `Conj5.Switch`

```lean
theorem moved_site_ok {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) (k : {s // s ∈ siteSet b m M H j})
    (ν₀ : Fin ns) (hk : 1 ≤ k.1 (.hi ν₀)) (hnd : ∀ ν, k.1 ≠ topM b m 3 + triS ν) :
    (dd b : ℤ) ^ j ∣ (siteList m M jmax H η V x j).num k ∧
      (siteList m M jmax H η V x j).negLt b k = (siteList m M jmax H η V x j).negLe b k := …
theorem switch_one {M : Macro b} {H : High ns} {η η' : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (ν₀ : Fin ns) (h0 : η ν₀ = true) (h1 : η' ν₀ = false)
    (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) :
    Niceness.len b (nR m M jmax H η' V x ^ 2) = Niceness.len b (nR m M jmax H η V x ^ 2) ∧
      Niceness.len b (nR m M jmax H η' V x ^ 3) = Niceness.len b (nR m M jmax H η V x ^ 3) ∧
      ∀ c, (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
        = KNice5.cnt b (nR m M jmax H η V x) c + dvec b (H.ctype ν₀) c := …
theorem switch_many {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (η η' : Fin ns → Bool) (c : ℕ) :
    (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
      = KNice5.cnt b (nR m M jmax H η V x) c
        + ∑ ν ∈ univ.filter (fun ν => η ν = true ∧ η' ν = false), dvec b (H.ctype ν) c
        - ∑ ν ∈ univ.filter (fun ν => η ν = false ∧ η' ν = true), dvec b (H.ctype ν) c := …
```

### C.11 `Conj5.Compare`

```lean
noncomputable def delta (M : Macro b) (i l : ℕ) : ℕ := (((cst M (i - 1) l - cst M i l) % ((b : ℤ) - 1))).toNat
noncomputable def Gam (ns : ℕ) (M : Macro b) (j a : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  ∑ μ ∈ ((macroSet b ns m j).erase (topM b m j)).filter (fun μ => μ .Y = a),
    gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b
theorem Fcnt_cols (ns : ℕ) (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt ns b m M t c = ∑ j ∈ ({2, 3} : Finset ℕ), ∑ a ∈ range (j * (m + 1)), Gam (m := m) ns M j a t c := …
theorem Gam_prob {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j))
    {j a : ℕ} (hj : j = 2 ∨ j = 3) (ha : a < j * (m + 1)) :
    (∀ c, 0 ≤ Gam (m := m) ns M j a t c) ∧ ∑ c ∈ range b, Gam (m := m) ns M j a t c = 1 := …
noncomputable def psiCol (b : ℕ) (t : ℕ → ℚ) (l r c : ℕ) : ℚ :=
  if r ≠ 0 then (if c = r then 1 else 0)
  else if l = 0 then (if c = 0 then 1 else 0)
  else if l < b then (if c = b - 1 then 1 else 0)
  else ((2 * t 0 - t (b - 1)) * (if c = b - 1 then 1 else 0) + (1 - 2 * t 0) * (if c = 0 then 1 else 0))
    / (1 - t (b - 1))
theorem Gam_sq {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M) (a : Strs)
    (ha : ∀ l i, a l i < b - 1) (hMa : ∀ i l, ((twoP b : ℤ) * cst M i l) % ((b : ℤ) - 1) = a l i)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) {col : ℕ} (hbulk : BulkSq m col) (c : ℕ) :
    Gam (m := m) ns M 2 col t c
theorem Gam_cu {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m)
    {t : ℕ → ℚ} {col : ℕ} (hbulk : BulkCu m col) (c : ℕ) :
    Gam (m := m) ns M 3 col t c
def LiftOk (ns : ℕ) (b m : ℕ) (M : Macro b) (η : ℚ) : Prop :=
  ∀ β ≤ 2, ∀ μ₀ ∈ macroSet b ns m 3, μ₀ .Y = 0 → ∀ c < b,
    |∑ i ∈ (Icc 3 (m - 1)).filter (fun i => ¬ (b - 1) ∣ delta M i (stateOf μ₀)),
        ((piSl b m M 3 (μ₀ + Finsupp.single .Y (β * m + i)) c : ℚ) / PP b
          - omg b (kpr β) (delta M i (stateOf μ₀)) c)| ≤ η * m
theorem F_close {ns M₀ : ℕ} (hb : 20 ≤ b) (hic : IC b) (hM₀ : 1 ≤ M₀) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m)
    (L : ℕ → ℕ) (hL : ∀ i, L i < 4 * (b - 1)) (Hc : ℕ) (hHc : Hc < b - 1) (η : ℚ) (hη : 0 ≤ η)
    (hlift : LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) :
    ∑ c ∈ range b, |Fcnt ns b m (macroOf b (designStrs b M₀) L Hc) t c - Fid b m t c|
      ≤ 3 * ((b : ℚ) - 1) ^ 2 + 3 * b * η * m := …
```

### C.12 `Conj5.Lifts`

```lean
theorem exists_small_of_sum_sq {Ω T : Type*} [Fintype Ω] [Nonempty Ω] (X : T → Ω → ℚ) (s : Finset T)
    (B ε : ℚ) (hε : 0 < ε) (hsum : ∑ ω, ∑ τ ∈ s, X τ ω ^ 2 ≤ Fintype.card Ω * B) (hB : B < ε ^ 2) :
    ∃ ω, ∀ τ ∈ s, |X τ ω| < ε := …
theorem sum_sq_indep {N m : ℕ} (hN : 1 ≤ N) (f : ℕ → Fin N → ℚ) (hf : ∀ i < m, ∑ a, f i a = 0) :
    ∑ Δ : Fin m → Fin N, (∑ i : Fin m, f i (Δ i)) ^ 2
      = (N : ℚ) ^ (m - 1) * ∑ i ∈ range m, ∑ a, f i a ^ 2 := …
def liftOf (b : ℕ) (Δ : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => (liftOf b Δ i + 4 * (b - 1) - Δ (i + 1) % (4 * (b - 1))) % (4 * (b - 1))

theorem liftOf_lt {b : ℕ} (hb : 3 ≤ b) (Δ : ℕ → ℕ) (i : ℕ) : liftOf b Δ i < 4 * (b - 1) := by
  cases i with
  | zero => simp [liftOf]; omega
  | succ i => exact Nat.mod_lt _ (by omega)
theorem liftOf_diff {b : ℕ} (hb : 3 ≤ b) (Δ : ℕ → ℕ) {i : ℕ} (hi : 1 ≤ i) :
    (liftOf b Δ (i - 1) + 4 * (b - 1) - liftOf b Δ i) % (4 * (b - 1)) = Δ i % (4 * (b - 1)) := …
theorem lifts_exist {ns M₀ m : ℕ} (hb : 20 ≤ b) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m) (Hc : ℕ)
    (η : ℚ) (hη : 0 < η) (hmη : 3 * b * ((b + 3).choose 3 : ℚ) < η ^ 2 * m) :
    ∃ L : ℕ → ℕ, (∀ i, L i < 4 * (b - 1)) ∧ LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η := …
theorem lifts_prime {ns M₀ m : ℕ} (hb : 20 ≤ b) (hp : (b - 1).Prime) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m)
    (Hc : ℕ) : LiftOk ns b m (macroOf b (designStrs b M₀) (fun _ => 0) Hc) 0 := …
```

### C.13 `Conj5.Solve`

```lean
noncomputable def Bstar (b P : ℕ) (β : ℕ → ℕ → ℚ) : ℚ :=
  (P / 2 : ℚ) * ∑ c ∈ range b, ∑ j ∈ range (b - 1), |β j c|
def IsAffine (b : ℕ) (F : (ℕ → ℚ) → ℕ → ℚ) (α : ℕ → ℚ) (β : ℕ → ℕ → ℚ) : Prop :=
  ∀ t c, F t c = α c + ∑ j ∈ range b, t j * β j c
theorem slope_of_box {b : ℕ} {F G : (ℕ → ℚ) → ℕ → ℚ} {α β α' β'} (hb : 20 ≤ b) (hF : IsAffine b F α β)
    (hG : IsAffine b G α' β') {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - G t c| ≤ c₂)
    (τ : ℕ → ℚ) (r : ℚ) (hτ : ∀ j < b, |τ j| ≤ r) :
    ∑ c ∈ range b, |∑ j ∈ range b, τ j * (β j c - β' j c)| ≤ (2 * c₂ / rho b) * r := …
theorem sys_lower {b m : ℕ} (hb : 20 ≤ b) (hic : IC b) {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ} {β : ℕ → ℕ → ℚ}
    (hF : IsAffine b F α β) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - Fid b m t c| ≤ c₂)
    (hc₂ : 4 * iota b * c₂ ≤ m * rho b) (τ : ℕ → ℚ) (j : ℕ) (hj : j < b - 1) :
    |τ j| * (3 * m) ≤ 2 * iota b * ∑ c ∈ range (b - 1), |∑ i ∈ range (b - 1), τ i * β i c| := …
theorem solve_round {b m P Θ : ℕ} (hb : 20 ≤ b) (hic : IC b) {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ}
    {β : ℕ → ℕ → ℚ} (hF : IsAffine b F α β) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - Fid b m t c| ≤ c₂)
    (hc₂ : 4 * iota b * c₂ ≤ m * rho b) (hm5 : 40 * iota b ≤ m * rho b) (hsum : ∀ t, ∑ c ∈ range b, F t c = 5 * (m + 1))
    (hP : 1 ≤ P) (E : ℕ → ℚ) {V : ℕ} (hPV : P ∣ V)
    (hV1 : 8 * iota b * (2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β (b - 1) c|) ≤ m * rho b * V)
    (hV2 : 4 * (P : ℚ) ≤ rho b * V) (hV3 : 2 * (Θ : ℚ) ≤ eps0 b * V)
    {k : ℕ} (hk : (k : ℚ) * b = 5 * (m + 1) * V + ∑ c ∈ range b, E c) :
    ∃ x : ℕ → ℕ, Chamber b P Θ V x ∧ (∀ j < b, 0 < x j) ∧
      ∀ c < b, |(V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k| ≤ Bstar b P β := …
```

### C.14 `Conj5.Main`

```lean
noncomputable def etaQ (b : ℕ) : ℚ := rho b / (24 * b * iota b)
noncomputable irreducible_def M0 (b : ℕ) : ℕ :=
  ⌈24 * iota b * ((b : ℚ) - 1) ^ 2 / rho b + 3 * b * ((b + 3).choose 3 : ℚ) / etaQ b ^ 2 + 8⌉₊ + 1
noncomputable def mm (b : ℕ) : ℕ := 2 * (b - 2) * M0 b
noncomputable def strs (b : ℕ) : Strs := designStrs b (M0 b)
noncomputable def HcOf (b r : ℕ) : ℕ :=
  (((r : ℤ) - ∑ i ∈ range (mm b), ((macroOf b (strs b) (fun _ => 0) 0).C i
      + ∑ j : Fin b, (macroOf b (strs b) (fun _ => 0) 0).Dm i j)) % ((b : ℤ) - 1)).toNat
noncomputable def liftsOf (b r : ℕ) : ℕ → ℕ :=
  Classical.epsilon (fun L : ℕ → ℕ => (∀ i, L i < 4 * (b - 1)) ∧
    LiftOk 0 b (mm b) (macroOf b (strs b) L (HcOf b r)) (etaQ b))
noncomputable def Mr (b r : ℕ) : Macro b := macroOf b (strs b) (liftsOf b r) (HcOf b r)
noncomputable def Bst (b : ℕ) : ℚ := ∑ r ∈ range (b - 1), Bstar b (PP b) (betaF (m := mm b) (Mr b r))
noncomputable def JJ (b : ℕ) : ℕ := b * (b + 1) * ⌈Bst b⌉₊ + 1
noncomputable def nsw (b : ℕ) : ℕ := 2 * (b - 1) * JJ b
noncomputable def ctypeOf (b : ℕ) (ν : Fin (nsw b)) : ℕ := (ν : ℕ) / (2 * JJ b) + 1
noncomputable def etaRef (b : ℕ) (ν : Fin (nsw b)) : Bool := decide ((ν : ℕ) % (2 * JJ b) < JJ b)
noncomputable def jmaxOf (b : ℕ) : ℕ := 30 + 5 * (mm b + 1) * PP b
noncomputable def highOf (b A : ℕ) : High (nsw b) := ⟨ctypeOf b, A⟩
noncomputable def Tr (b r : ℕ) : ℕ := TT (mm b) (Mr b r) (jmaxOf b) (nsw b)
noncomputable def Thr (b r : ℕ) : ℕ := Theta (mm b) (Mr b r) (jmaxOf b) (nsw b)
noncomputable def Eof (b r A : ℕ) : ℕ → ℚ :=
  Classical.epsilon (fun E : ℕ → ℚ => ∀ V x, Chamber b (PP b) (Thr b r) V x → (∀ j < b, 0 < x j) →
    ∀ c, (KNice5.cnt b (nR (mm b) (Mr b r) (jmaxOf b) (highOf b A) (etaRef b) V x) c : ℚ)
      = V * Fcnt (nsw b) b (mm b) (Mr b r) (fun j => (x j : ℚ) / V) c + E c)
noncomputable def V0of (b r A : ℕ) : ℚ :=
  8 * iota b * (2 * ∑ c ∈ range b, |Eof b r A c| + PP b * ∑ c ∈ range b, |betaF (m := mm b) (Mr b r) (b - 1) c|)
      / (mm b * rho b)
    + 4 * PP b / rho b + 2 * Thr b r / eps0 b
noncomputable irreducible_def V0 (b : ℕ) : ℕ :=
  ⌈∑ r ∈ range (b - 1), ∑ A ∈ range (b ^ jmaxOf b), |V0of b r A|⌉₊
noncomputable irreducible_def KK (b : ℕ) : ℕ :=
  5 * (mm b + 1) * (V0 b + PP b) + 5 * ∑ r ∈ range (b - 1), Tr b r + 5 * jmaxOf b + 5
theorem theoremC {b : ℕ} (hb : 4096 ≤ b) (k : ℕ) (hk : KK b ≤ k) (hfeas : Niceness.KFeasible b k) :
    ∃ n, Niceness.KNice b k n := …
theorem theoremA : ∀ b : ℕ, 4096 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := …
theorem conj5_holds : Niceness.conj5 := ⟨4096, theoremA⟩

end Conj5

```
