# BLUEPRINT-E: the edge model in Lean (package `edge`, on top of `conj6`)

Written 2026-12-12 from 03:00 UTC by the designer of line E (PUSH24). The mathematics is `PUSH24/E/PROOF.md`
(cited "PROOF §x") as repaired by `PUSH24/E/CHECK.md` (cited "CHECK"), with the departures of §4 below, each
proved here in full. Checks behind this file: `PUSH24/E/blueprintE_check.py` (output
`blueprintE_check_out.txt`, 509,834 checks, 10 s, cited [bc §n]) and the scratch Lake package
`~/research/leanc/scratch-e/` on eventeo (what compiled there: §0 item 4 and `BLUEPRINT-E-NOTES.md` §4).
Lean 4 v4.36.0, Mathlib v4.36.0 (rev fc4f59e5). Names of `conj6` are cited as `Conj6.name` and were checked by
reading the Lean text in `LEAN610/conj6/Conj6/`. Difficulty: ★ routine, ★★ needs care, ★★★ long or risky.

**State of this file:** see the last section ("What is finished, what is missing").

## 0. Verdict

1. **E1, the law of large numbers, θ = 0.6405 and E3 all fit in one package `edge` of about 2,450 lines**
   (about 500 of them already compile in the scratch package) that imports `Conj6` and edits nothing. About
   seven relay legs after the skeleton.
2. **The four results as designed** (b ≥ 2^100 throughout; ℓ = ⌊log₂ b⌋; a position is p = (e, t), e ∈ {2, 3},
   and its digit is n^e / b^t % b):
   - **E1.** For all j, ρ, σ ≥ 0 put κ = 26(3j + ρ) + 1 and λ = (161j + 53ρ + σ + 3)(ℓ + 1). There is an
     explicit set E = `excE b j ρ σ` of residues modulo b^λ with **#E·b^σ ≤ b^λ** such that for all s, T, n₀
     with s + λ + κ ≤ T and n₀ mod b^λ ∉ E, every set J of at most j positions with s + 2λ ≤ t,
     t + κ + 2 ≤ e(s + T), t < b, and every v : J → [0, b):
     | #{x < b^T : digit_p(n₀ + x·b^s) = v(p) for all p ∈ J} − b^T/b^#J | ≤ 2·b^T/b^(#J + ρ).
   - **The law of large numbers.** If moreover b mod 5 ≠ 1, then for every real t > 0
     #{n ∈ I_b : |D(n) − (1 − 1/e)·b| > t·√b + 4000(ℓ + 1)²} ≤ (3/t²)·#I_b,
     where D(n) is his `distinctLetters b n` (the number of distinct digit values among all digits of n², n³).
     Behind it, on every fibre: |#{x : no middle digit in U} − b^T(1 − q/b)^g| ≤
     b^T·(2b^−ρ(1 + q/b)^g + 3·C(g, K)(q/b)^K) for every set U of q values and every K ≤ j (so every binomial
     moment of the number of missing values), and Σ_x (N₀(x) − b(1 − 1/b)^g)² ≤ (3/2)·b·b^T.
   - **θ.** For b mod 5 ≠ 1 some root of I_b has at least **0.6405·b** distinct digit values (the method's
     supremum is 0.640537); and for ε > 0 with 8000(ℓ + 1)² ≤ εb, all roots of I_b outside a proportion
     12/(ε²b) have at least (1 − 1/e − ε)·b.
   - **E3.** For a union S of blocks [H·b^(s+T), (H+1)·b^(s+T)) cut by any event in (H, n mod b^s):
     | #{n ∈ S : pattern on J} − #S/b^#J | ≤ 2·#S/b^(#J + ρ) + #{n ∈ S : n mod b^λ ∈ E}.
3. **Departures from PROOF** (each proved in §4):
   - **E-D1 (no gcd, no divisor sums).** The middle starts at s + 2λ instead of s + λ, and the low part must be
     divisible by p^λ for no prime p | b. Then the factor n₀ of PROOF's Res⁺ cancels, the resonance has the
     shape of `Conj6.Res`, and PROOF's Lemma C(ii), Lemma R, G₀ and E_gcd are not needed. λ is a quarter of
     PROOF's (the buffer 2λ is half of PROOF's).
   - **E-D2 (moments from one product).** Only the events "no middle digit takes a value in U" are needed;
     each is a product Π_p (1 − 1[d_p ∈ U]), and one Bonferroni inequality for such products replaces
     PROOF's Lemmas B, F, M1, M2 and Proposition M. It needs j ≥ K (PROOF: j ≥ 2K − 1), gives every binomial
     moment of the number of missing values, and does **not** give the counts N_A for A ≠ {0} (values
     occurring exactly r ≥ 1 times), which the law of large numbers for distinct values does not need.
   - **E-D3 (the variance by μ₂ ≤ μ², not Efron–Stein).** For the missing-value count the direct computation
     is two lines; the fibre bound is (3/2)·b·b^T, and the uncovered roots are absorbed, so the constant is
     3/t² for every t > 0 over all of I_b.
   - **E-D4 (roots without the four shapes).** I_b is order-convex and contains a block of b^(L−1)
     consecutive integers (`Conj6.lead_ok`); with h = 1 that is all the passage from fibres to roots needs.
     PROOF's Lemma 1.1 (the shapes with b^(1/3), b^(1/2), b^(2/3)) and Lemma 1.2 are not formalised.
   - **E-D5 (θ from the moment lemma).** θ comes from `count_avoid` with K = j = 10 used from one side, not
     from a separate Bonferroni inequality of order 6; the numerics use the partial sums of exp.
   - **E-D6 (E1 for every fibre).** E1 is stated for arbitrary n₀, s, T; the size hypothesis (S) is replaced
     by the two facts it was used for (`hT`, `hpb`), as CHECK asks. The family of position sets contains the
     empty set and is bounded by b^(2j).
4. **Compiled in the scratch package:** every statement of §1 and §5 (with `sorry`); and, **without `sorry`**:
   the arithmetic of E-D1 (`gcd_dvd_of_primepow_free`, `dvd_of_mul_primepow_free`), the Bonferroni inequality
   of E-D2 (`bonf_sign`, `prod_one_sub_bonf`), E1 summed over patterns (`count_in_set`) and the moment lemma
   (`count_avoid`), both from `E1` as stated, the model mean (`mu_near`), the parameter lemma of the law of
   large numbers (`paramsL`, five conjuncts), `card_midE`, `big_ell2`, and the numerics of θ (`numericsT`).
   So the two new arguments (E-D1, E-D2) are checked by the kernel down to the statement of E1, and what
   remains for E1 is the generalisation of four proved lemmas of `conj6`.
5. **The check's instructions are followed:** `phase_poly`, `numE_spec`, `numE_not_dvd` are used as they stand
   (their Lean statements already have no coprimality and no goodness hypothesis); the exceptional set is one
   Markov bound over the sum over all position sets; Lemma R is not needed at all; the variance is direct;
   3λ + κ ≤ m and 3m < b appear as hypotheses, not (S).

## 1. The theorems to prove, in convenient terms

All of this section compiles in `scratch-e` (`ScratchE/Defs.lean`, `Moments.lean`, `Roots.lean`; namespace
`Edge`, `open Finset WeylTop`), every theorem with `sorry` unless marked proved.

### 1.1 Conventions

- A **position** is `p : ℕ × ℕ`, `p.1 ∈ {2, 3}` the power, `p.2` the digit index. Its digit at the root `n` is
  `n ^ p.1 / b ^ p.2 % b`, which is `DigitSum.digit b p.2 (n ^ p.1)` by `unfold DigitSum.digit` and is
  abbreviated `dg b p n` in the moment group.
- A **fibre** is the map x ↦ `n₀ + x * b ^ s` on `range (b ^ T)`. PROOF's fibre (H, a) at level m is the case
  n₀ = H·b^m + a, T = m − s (`E1_block`).
- Counts are `Finset` cardinalities cast to ℝ; no probability measure appears anywhere.

### 1.2 Definitions

```lean
def kapE (j ρ : ℕ) : ℕ := 26 * (3 * j + ρ) + 1
def lamE (b j ρ σ : ℕ) : ℕ := (161 * j + 53 * ρ + σ + 3) * (Nat.log 2 b + 1)
def posE (b : ℕ) : Finset (ℕ × ℕ) := ({2, 3} : Finset ℕ) ×ˢ range b
def famE (b j : ℕ) : Finset (Finset (ℕ × ℕ)) := (posE b).powerset.filter (fun J => J.card ≤ j)

-- in a section with  variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def ResK (b lam K : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (a : ℕ) : Prop :=
  ∃ c ∈ ({1, 2} : Finset ℤ), ∃ Q ∈ Icc 1 K,
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (c * Conj6.numE b pos fq 2 + (a : ℤ) * (3 * Conj6.numE b pos fq 3))

open Classical in
noncomputable def resWK (b lam K : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : ℝ :=
  ∑ fq ∈ (Conj6.Freq b pos).filter (fun fq => fq ≠ 0 ∧ ResK b lam K pos fq a), Conj6.Wt b pos fq

open Classical in
/-- **the exceptional set** -/
noncomputable def excE (b j ρ σ : ℕ) : Finset ℕ :=
  (range (b ^ lamE b j ρ σ)).filter (fun a =>
    (∃ p ∈ b.primeFactors, p ^ lamE b j ρ σ ∣ a) ∨
      ((b : ℝ) ^ (j + ρ))⁻¹ < ∑ J ∈ famE b j,
        resWK b (lamE b j ρ σ) (b ^ kapE j ρ) (fun p : J => (p : ℕ × ℕ)) a)

def midE (lamv kapv s m : ℕ) : Finset (ℕ × ℕ) :=
  ({2} : Finset ℕ) ×ˢ Icc (s + 2 * lamv) (2 * m - kapv - 2) ∪
    ({3} : Finset ℕ) ×ˢ Icc (s + 2 * lamv) (3 * m - kapv - 2)

def dg (b : ℕ) (p : ℕ × ℕ) (n : ℕ) : ℕ := n ^ p.1 / b ^ p.2 % b
def missing (b : ℕ) (G : Finset (ℕ × ℕ)) (n : ℕ) : ℕ :=
  ((range b).filter (fun v => ∀ p ∈ G, dg b p n ≠ v)).card

/-- the hypotheses of E1 for a set `G` of positions and a fibre -/
def GoodFibre (b j ρ σ s T n₀ : ℕ) (G : Finset (ℕ × ℕ)) : Prop :=
  (∀ p ∈ G, (p.1 = 2 ∨ p.1 = 3) ∧ s + 2 * lamE b j ρ σ ≤ p.2 ∧
      (p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T)) ∧
      (p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T)) ∧ p.2 + 1 ≤ b) ∧
    s + lamE b j ρ σ + kapE j ρ ≤ T ∧ n₀ % b ^ lamE b j ρ σ ∉ excE b j ρ σ

def KL (b : ℕ) : ℕ := 2 * (Nat.log 2 b + 1) + 6          -- j and K of the law of large numbers
def lamL (b : ℕ) : ℕ := lamE b (KL b) 2 1
def kapL (b : ℕ) : ℕ := kapE (KL b) 2
def midL (b : ℕ) : Finset (ℕ × ℕ) := midE (lamL b) (kapL b) (lamL b) (Conj6.LL b - 2)

/-- `Conj6.T6` with the constant as a parameter; `Conj6.T6 ↔ Theta 633 1000` is `Iff.rfl` (compiled) -/
def Theta (num den : ℕ) : Prop :=
  ∃ B : ℕ, ∀ b : ℕ, B ≤ b → b % 5 ≠ 1 →
    ∃ n ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧
      b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ ∧
      ∃ P₂ P₃ : Finset ℕ, (∀ i ∈ P₂, i < ℓ₂) ∧ (∀ i ∈ P₃, i < ℓ₃) ∧
        num * b ≤ den *
          (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card
```

`excE` is **explicit**: a residue a < b^λ is exceptional iff some prime p | b has p^λ | a, or the total weight of
the frequency vectors (over all sets of at most j positions among {2, 3} × [0, b)) that resonate with a exceeds
b^−(j+ρ). It depends on (b, j, ρ, σ) only; σ enters through λ.

### 1.3 E1

```lean
/-- Proposition X as designed -/
theorem card_excE_le {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) :
    (excE b j ρ σ).card * b ^ σ ≤ b ^ lamE b j ρ σ

/-- **Theorem E1** (fibre form) -/
theorem E1 {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T n₀ : ℕ} (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lamE b j ρ σ ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T))
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T))
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lamE b j ρ σ + kapE j ρ ≤ T)
    (hn₀ : n₀ % b ^ lamE b j ρ σ ∉ excE b j ρ σ)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, (n₀ + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (b : ℝ) ^ T / (b : ℝ) ^ J.card|
      ≤ 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ)

/-- **Theorem E1** in the form of PROOF §0 -/
theorem E1_block {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s m H a : ℕ}
    (hs : lamE b j ρ σ ≤ s) (hm : 2 * s + lamE b j ρ σ + kapE j ρ ≤ m) (h3m : 3 * m ≤ b)
    (ha : a % b ^ lamE b j ρ σ ∉ excE b j ρ σ)
    (J : Finset (ℕ × ℕ)) (hJm : J ⊆ midE (lamE b j ρ σ) (kapE j ρ) s m) (hJ : J.card ≤ j)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b) :
    |(((range (b ^ (m - s))).filter
          (fun x => ∀ p ∈ J, (H * b ^ m + x * b ^ s + a) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (b : ℝ) ^ (m - s) / (b : ℝ) ^ J.card|
      ≤ 2 * (b : ℝ) ^ (m - s) / (b : ℝ) ^ (J.card + ρ)
```

**Against PROOF §0.** Quantifier order: ∀ j ρ σ ∀ b ≥ 2^100: the set `excE b j ρ σ`; then ∀ s T n₀ J v. The
statement is PROOF's with these changes: (i) the middle starts at s + 2λ and λ is the design's (E-D1);
(ii) any fibre (E-D6): no I_b, no h, no (S); `hT` is "s admissible" (PROOF: 2s + λ + κ ≤ m) and `hpb` is
1.3(b); (iii) J may be empty and ρ, σ, j may be 0 (the proof does not need ρ ≥ 1); (iv) #E·b^σ ≤ b^λ instead
of #E < b^(λ−σ) (PROOF's bound has a factor b to spare; so has the design, [bc §1], and it is not claimed).
`hv` is needed (a value ≥ b never occurs). `E1_block` is `E1` at n₀ = H·b^m + a, T = m − s.

### 1.4 The moment lemma and the law of large numbers on a fibre

```lean
/-- **the moment lemma** (E-D2); compiled without `sorry` from `E1` (scratch `Try3.count_avoid'`) -/
theorem count_avoid {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {U : Finset ℕ} (hU : U ⊆ range b) {K : ℕ} (hK : K ≤ j) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (2 / (b : ℝ) ^ ρ * (1 + (U.card : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((U.card : ℝ) / b) ^ K)

/-- binomial moments of the number of missing values, every order `q` (E2 for A = {0}) -/
theorem binom_moment {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {K : ℕ} (hK : K ≤ j) (q : ℕ) :
    |∑ x ∈ range (b ^ T), ((missing b G (n₀ + x * b ^ s)).choose q : ℝ)
        - (b : ℝ) ^ T * (b.choose q : ℝ) * (1 - (q : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (b.choose q : ℝ) * (2 / (b : ℝ) ^ ρ * (1 + (q : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((q : ℝ) / b) ^ K)

/-- **the variance bound on a fibre** (j = K = KL b, ρ = 2, any σ) -/
theorem fibre_var {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T),
        ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2
      ≤ 3 / 2 * b * (b : ℝ) ^ T

/-- **the law of large numbers on a fibre** -/
theorem fibre_lln {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {t : ℝ} (ht : 0 < t) :
    (((range (b ^ T)).filter (fun x => t * Real.sqrt b
        < |(missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|)).card : ℝ)
      ≤ 3 / 2 / t ^ 2 * (b : ℝ) ^ T
```

**Against PROOF §5–§6.** `binom_moment` is Theorem E2 for A = {0} in the form of binomial moments
(E[C(N₀, q)] = E[(N₀)_q]/q!), for every q, with the error left as the explicit expression of `count_avoid`
(PROOF: 8e^(2q)·b^(q−ρ) after choosing K = ⌈e²q + ρ ln b⌉). **Decision on q:** the lemma `count_avoid` is
proved for every set U (every q) because U enters the proof only through the number q^k of patterns on k
positions, so general q costs nothing; the error is put in closed form only for q ≤ 2 (`avoid_small`: at most
19·b^T/b² for j = K = `KL b`, ρ = 2), which is what the variance needs. A closed form for general q would need
q^K/K! ≤ b^−ρ for K ≥ e²q + ρ·ln b, i.e. a Stirling-type bound, for no use in this package. `binom_moment` is
optional (one corollary of `count_avoid`, about 30 lines); it is listed because it is the statement of E2 that
survives. N_A for A ≠ {0} is not formalised (E-D2).

### 1.5 The law of large numbers over I_b

```lean
/-- **the law of large numbers** for the number of distinct digit values among all digits of n², n³ -/
theorem LLN {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ 3 / t ^ 2 * (Niceness.I b).card

/-- the form the proof gives first: Chebyshev on the covered roots plus the uncovered roots -/
theorem LLN_cov {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (… the same set …).card ≤ (3 / 2 / t ^ 2 + 3 / b) * (Niceness.I b).card

/-- the law of large numbers read from below -/
theorem almost_all_lower {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {ε : ℝ} (hε : 0 < ε)
    (hεb : 8000 * ((Nat.log 2 b : ℝ) + 1) ^ 2 ≤ ε * b) :
    (((Niceness.I b).filter (fun n =>
        (Niceness.distinctLetters b n : ℝ) < (1 - Real.exp (-1) - ε) * b)).card : ℝ)
      ≤ 12 / (ε ^ 2 * b) * (Niceness.I b).card
```

These are stated against **his** `Niceness.I b` and `Niceness.distinctLetters b n` (imported through `Conj6`,
never restated), so "all digits" and "all roots" are his words. The bridge from positions to his definitions is
two lemmas of `Roots` (`distinctLetters_eq`, `distinct_vs_missing`) and three of `Conj6.Bridge`.

**Against PROOF Corollary 6.1.** PROOF: all n ∈ R outside a proportion 2/t² of R have
|D_all − (1 − 1/e)b| ≤ t√b + 2(b − g) + 1, and I_b ∖ R has proportion b^−σ + 3b^(−1/3−h). Design: the constant
is 3/t² (CHECK G2's constant), the statement is over **all of I_b** with no exceptional proportion beside it
(with σ = 1, h = 1 the uncovered roots are at most (3/b)·#I_b, and (3/2)/t² + 3/b ≤ 3/t² for t² ≤ b/2, while
for t² > b/2 the set is empty), and the edge term is the explicit 4000(ℓ+1)² ≥ 2(b − g) + 1
([bc §6]: 3998.2·(ℓ+1)² at b = 2^100, against √b = 2^50).

### 1.6 θ in conjecture 6

```lean
theorem numericsT {y G π η : ℝ} (hy : (19999 : ℝ) / 100000 ≤ y) (hy1 : y ≤ 1)
    (hG : (79999 : ℝ) / 100000 ≤ G) (hπ : π ≤ Real.exp (-G)) (hη : η ≤ 1 / 1000000) :
    (6405 : ℝ) / 10000 ≤ y + (1 - y) * (1 - π - η)          -- proved in scratch (`Try1.numericsT'`)

/-- **θ = 0.6405**, the strengthening of `Conj6.T6_holds : Conj6.T6` (which is `Theta 633 1000`) -/
theorem theta_holds : Theta 6405 10000                      -- with B = 2 ^ 100
theorem T6_of_theta (h : Theta 6405 10000) : Conj6.T6
theorem theta_I {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ n ∈ Niceness.I b, 6405 * b ≤ 10000 * Niceness.distinctLetters b n
theorem conj6_theta : ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Niceness.Admissible b →
    ∃ n ∈ Niceness.I b, (6405 / 10000 : ℝ) * b ≤ Niceness.distinctLetters b n
```

The constant: the method gives 0.2 + 0.8(1 − e^−0.8) − O(log b / b) = 0.640537 (§2.4); 6405/10000 leaves
3.7·10^−5, and the proved numerical lemma has 2.7·10^−5 to spare at its own hypotheses [bc §9]. The fallback
640/1000 changes one line of `numericsT` and nothing else.

### 1.7 E3

```lean
/-- **Theorem E3** for a union of blocks `H ∈ 𝓗` and an event `P` on (top block, low block) -/
theorem E3 {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T : ℕ} (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw …) (hlo …) (hhi2 …) (hhi3 …) (hpb …)                      -- as in `E1`
    (hs : lamE b j ρ σ ≤ s) (hT : s + lamE b j ρ σ + kapE j ρ ≤ T)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b)
    (𝓗 : Finset ℕ) (P : ℕ → ℕ → Prop) [∀ H a, Decidable (P H a)] (S : Finset ℕ)
    (hS : S = (𝓗.biUnion (fun H => Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T)))).filter
      (fun n => P (n / b ^ (s + T)) (n % b ^ s))) :
    |((S.filter (fun n => ∀ p ∈ J, n ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (S.card : ℝ) / (b : ℝ) ^ J.card|
      ≤ 2 * (S.card : ℝ) / (b : ℝ) ^ (J.card + ρ)
        + ((S.filter (fun n => n % b ^ lamE b j ρ σ ∈ excE b j ρ σ)).card : ℝ)
```

**Against PROOF §7.** PROOF's 𝓔 ⊂ I_b "depending only on (H, n mod b^s)" is the set S for 𝓗 = the full blocks
of I_b and P the event; dividing by #S gives |P(pattern | 𝓔) − b^−#J| ≤ 2b^(−#J−ρ) + P(n mod b^λ ∈ E | 𝓔). The
design states it for blocks of arbitrary integers (E1 does not need I_b) and as counts. The partial blocks of
I_b and Corollary E3.3 (leading digits) are not formalised: they need the interval structure of the events and
are bookkeeping on top of this statement. E3 is short **because** `card_block_fibres` exists for the law of
large numbers: about 110 lines (§5.11).

## 2. Constants, parameters, the proofs in one page

### 2.1 Constants (PROOF against the design)

| quantity | PROOF | design | why |
|---|---|---|---|
| d, δ, κ | d = 3j + ρ, δ = b^−d, κ = 26d + 1 | the same (`kapE j ρ`) | `es_chain` as it stands |
| λ | 4(W(ℓ+1) + j + 4), W = 160j + 53ρ + σ + 5 | (161j + 53ρ + σ + 3)(ℓ+1) (`lamE`) | E-D1: no 2^(3λ/4) lost to divisors of b^∞ |
| first middle position | s + λ | s + 2λ | E-D1: the factor n₀ cancels |
| exclusion of low parts | gcd(a, b^λ) > 2^(λ/2) | p^λ divides a for a prime p ∣ b | E-D1 |
| resonance | Res⁺ (two shapes, Q ≤ b^κ) | `ResK` = shape of `Conj6.Res`, Q ≤ b^κ | E-D1 |
| family 𝒥 | 1 ≤ #J ≤ j, #𝒥 ≤ 2(2b)^j | #J ≤ j, #𝒥 ≤ b^(2j) | E-D6 |
| #E | < b^(λ−σ) | #E·b^σ ≤ b^λ | natural-number form |
| moments | K = ⌈e²q + ρ ln b⌉, j ≥ 2K − 1 | K = j = 2(ℓ+1) + 6 (q ≤ 2, ρ = 2) | E-D2 |
| per-set error (q ≤ 2) | (2e^(2q) + 3e^q + 3)·b^−2 | 19·b^−2 | E-D2 |
| fibre variance | ≤ 2b | ≤ (3/2)·b | E-D3 |
| top block h, σ in the LLN | free | h = 1, σ = 1 | E-D4 |
| LLN constant | 2/t² on R, plus b^−σ + 3b^(−1/3−h) | 3/t² on I_b | E-D3 |
| LLN edge term | 2(b − g) + 1 | 4000(ℓ+1)² | explicit |
| θ | (line VI: 0.640 by Bonferroni of order 6) | 0.6405 by `count_avoid`, K = j = 10, ρ = 1, σ = 2 | E-D5 |

At b = 2^100 [bc §6, §9, §10]: the law of large numbers has K = j = 208, κ = 16,277, λ = 3,393,398, middle from
position 3λ, edge 12λ + 4κ + 25 = 40,785,909; θ has κ = 807, λ = 168,468. The parameter set of the law of large
numbers is consistent from b = 2^22 on; 2^100 is kept because `Conj6.lead_ok` and the E1 group assume it.

### 2.2 E1 in one page

Fix J (#J ≤ j), the configuration ι = ↥J, pos = the inclusion (injective, powers in {2, 3}).
1. `Conj6.joint_expand` (F7) with the digit function v: the count is Σ_{𝐡 ∈ Freq} (Π dcoef)·S(𝐡),
   S(𝐡) = Σ_{x<X} e(phase(𝐡, n₀ + x b^s)).
2. 𝐡 = 0 gives X·b^−#J (`Conj6.dcoef_zero`). For 𝐡 ≠ 0, |Π dcoef| ≤ Wt(𝐡) (`Conj6.norm_dcoef_le`).
3. **Lemma P′** (`es_resK`, §4 E-D1): if no p^λ (p ∣ b prime) divides n₀ and ¬ResK(𝐡, n₀) then |S(𝐡)| < δX,
   δ = b^−(3j+ρ). Otherwise |S(𝐡)| ≤ X and 𝐡 is counted in `resWK`.
4. Σ Wt ≤ b^(2#J) (`Conj6.sum_Wt_le`), so the error is at most X·(δ·b^(2#J) + resWK_J(n₀)) ≤
   X·(b^(−#J−ρ) + b^(−j−ρ)) ≤ 2X·b^(−#J−ρ) once resWK_J(n₀) ≤ b^−(j+ρ). (`joint_countK`.)
5. n₀ mod b^λ ∉ `excE` gives both hypotheses: p^λ ∤ n₀ (p^λ ∣ b^λ) and resWK_J(n₀) = resWK_J(n₀ mod b^λ) ≤
   Σ_{J′ ∈ famE} resWK_{J′}(n₀ mod b^λ) ≤ b^−(j+ρ) (`ResK_congr`, J ∈ `famE b j`). (`E1`.)
6. **Proposition X′** (`card_excE_le`): Σ_{a<b^λ} Σ_{J′} resWK_{J′}(a) ≤ #famE·b^(2j)·6·b^(2κ)·(b/2)^λ by
   `card_resK_le` (= `Conj6.card_res_le` with K for b^365) and `Conj6.sum_Wt_le`; Markov at b^−(j+ρ); the
   prime-power part has at most b·(b/2)^λ elements; and b^(161j+53ρ+σ+3) ≤ 2^λ because b < 2^(ℓ+1).

### 2.3 The law of large numbers in one page

Fibre (n₀, s, T), G a set of g ≤ b good positions, X = b^T, j = K = `KL b`, ρ = 2.
1. For a set U of q values and J ⊆ G, #J = k ≤ j: N_J := #{x : d_p ∈ U ∀p ∈ J} = Σ over the q^k patterns
   = X(q/b)^k(1 + 2θ/b^ρ) by E1 (`count_in_set`).
2. 1[∀p ∈ G : d_p(x) ∉ U] = Π_{p∈G}(1 − a_p(x)), a_p(x) = 1[d_p(x) ∈ U]. Bonferroni for products
   (`prod_one_sub_bonf`): |Π_{p∈G}(1 − a_p) − Σ_{J⊆G, #J<K} (−1)^#J Π_{p∈J} a_p| ≤ Σ_{#J=K} Π_{p∈J} a_p for
   0 ≤ a_p ≤ 1. Summed over x, the right sides become N_J; applied to a_p ≡ q/b it gives the model
   (1 − q/b)^g. Hence `count_avoid`.
3. q ≤ 2: (1 + q/b)^g ≤ e² ≤ 9 and 3·C(g, K)(q/b)^K ≤ 3·2^K/K! ≤ 1/(2b²): error ≤ 19X/b² (`avoid_small`).
4. Σ_x N₀ = Σ_v A_{v}, Σ_x N₀² = Σ_{v,w} A_{v,w} (A_U the avoid-count): with π₁ = (1 − 1/b)^g,
   π₂ = (1 − 2/b)^g ≤ π₁², μ = bπ₁: Σ_x (N₀ − μ)² ≤ X(b + 58) ≤ (3/2)bX (`fibre_var`); Chebyshev (`fibre_lln`).
5. Roots: m = L − 2, s = λ, T = m − s, G = `midL b`. n ∈ I_b has L digits (`root_len`); I_b is order-convex
   (`I_convex`), so the roots whose block [H b^m, (H+1) b^m) is not inside I_b number at most 2b^m
   (`card_partial_le`) ≤ (2/b)·#I_b (`card_I_ge`); a full block is the disjoint union of its b^s fibres
   (`card_block_fibres`), of which a share ≤ 1/b has a ∈ E (σ = 1).
6. On a root: b − N₀ ≤ D ≤ b − N₀ + (b − g) (`distinct_vs_missing`) and −1 ≤ μ − b/e ≤ b − g (`mu_near`),
   so |D − (1 − 1/e)b| ≤ |N₀ − μ| + 2(b − g) + 1 ≤ |N₀ − μ| + 4000(ℓ+1)² (`paramsL`). Sum: `LLN_cov`; two
   cases on t: `LLN`.

### 2.4 θ in one page

j = K = 10, ρ = 1, σ = 2: κ = 807, λ = 1668(ℓ+1); s = ⌊(L − 1 − λ − κ)/2⌋, T = L − 1 − s (as in `conj6`, with
the new λ, κ); G = `midE λ κ s (L − 1)`, g = 5L − 2s − 4λ − 2κ − 7.
1. `Conj6.lead_ok`: c₀, ℓ₂, ℓ₃. 2. A prefix a′ < b^λ, a′ ≡ −1 (mod b), a′ ∉ `excE b 10 1 2`: there are
b^(λ−1) such residues (`Conj6.card_prefix`) and #E ≤ b^(λ−2). 3. `Conj6.exists_completion`: a < b^s with
prefix a′ and 2(s − λ) distinct digits of a², a³ at positions λ ≤ i < s. 4. n₀ = c₀b^(L−1) + a
(`Conj6.root_spec`). 5. For each value v outside the controlled set S, `count_avoid` with U = {v}:
#{x : v not at a middle position} ≤ X((1 − 1/b)^g + η), η ≤ 6/b + 3/10! ≤ 10^−6. 6. The average over x of
the number of distinct values is at least 2(s − λ) + (b − 2(s − λ))(1 − π − η), π = (1 − 1/b)^g ≤ e^−g/b;
with y = 2(s − λ)/b ≥ 0.19999 and g/b ≥ 0.79999 (`paramsT`), `numericsT` gives 0.6405·b; some x does as well
as the average. The limit of the method: y → 0.2, g/b → 0.8, 0.2 + 0.8(1 − e^−0.8) = 0.640537 (y cannot exceed
0.2 because T ≥ s + λ + κ forces s ≤ L/2).

### 2.5 Room

- `card_excE_le`: exact, not tight: 6b^N + b ≤ b^(N+1) wastes a factor b/7, and b^W ≤ 2^λ wastes up to 2^W
  [bc §1]. PROOF's remark that #E has a factor b to spare holds for the design too (not used).
- The buffer 2λ is sharp for the argument: at N = 2λ − 2 the cancellation fails (664 toy cases, [bc §2]); the
  design uses N ≥ 2λ + 1, two more than needed.
- `fibre_var`: needs the total error ≤ b/2; it is 58 [bc §5]. So ρ = 2 could not be 1 (then the error is
  about 15b), but K could be as small as 2(ℓ+1) + 5 and the constants 9, 19 are loose.
- `LLN`: the fibre constant may be up to 1.77 for the absorption (3/2 is used) [bc §8]; the edge term has
  0.05 % of room at b = 2^100 with the triangle inequality as written, and a factor 2 if the signs are used
  (D − D_mid ≥ 0 and μ − b/e ≤ b − g have opposite effects: 2000(ℓ+1)² would do).
- θ: 2.7·10^−5 [bc §9]. y and g/b are within 10^−20 of 0.2 and 0.8; `paramsT` proves only 0.19999, 0.79999.

## 3. Architecture

### 3.1 The package

`~/research/leanc/edge/` (integration repository, as `conj6`): `lakefile.toml` = the scratch package's with the
names `edge` / `Edge` (it requires mathlib `v4.36.0`, `niceness-conjectures` at `7eb2feab`, `WeylTop`,
`digitsumCrude` and `conj6` by path `../conj6`); `lake-manifest.json` = `scratch-e/lake-manifest.json` with the
name changed; `.lake/packages` a real directory of symbolic links to `conj6/.lake/packages/*` (NOTES §3).
No finished package is edited. `import Conj6` brings `WeylTop`, `DigitSumCore` and his `Statements`.
Module headers as in `conj6`: `set_option linter.unusedVariables false`, `open Finset WeylTop`, `namespace Edge`.

### 3.2 Modules, contents, sizes

| module | content | lines (est.) | of which compiled in scratch |
|---|---|---|---|
| `Edge.Defs` | the definitions of §1.2; `Res_iff_ResK`, `T6_iff` | 90 | 90 |
| `Edge.Arith` | `gcd_dvd_of_primepow_free`, `dvd_of_mul_primepow_free`, `big_ltK`, `big_leK`, `card_div_le`, `card_famE_le`, `big_ell2`, `block_mod` | 150 | 75 |
| `Edge.PhaseK` | `res_of_g1K`, `es_resK` (Lemma P′) | 170 | 0 |
| `Edge.ResonanceK` | `ResK_congr`, `resWK_congr`, `resWK_nonneg`, `card_resK_le`, `sum_resWK_le`, `card_excE_le` (Proposition X′) | 280 | 0 |
| `Edge.EquiK` | `joint_countK`, `E1`, `E1_block` | 240 | 0 |
| `Edge.Bonf` | `bonf_sign`, `prod_one_sub_bonf` | 100 | 100 |
| `Edge.Occupancy` | `count_in_set`, `count_avoid`, `binom_moment`, `tail_small`, `one_add_pow_le`, `avoid_small`, `moment1`, `moment2`, `fibre_var`, `fibre_lln` | 400 | 190 |
| `Edge.Roots` | `root_len`, `I_convex`, `card_I_ge`, `card_partial_le`, `card_block_fibres`, `distinctLetters_eq`, `distinct_vs_missing`, `mu_near` | 330 | 70 |
| `Edge.LLN` | `card_midE`, `paramsL`, `LLN_cov`, `LLN`, `almost_all_lower` | 300 | 45 |
| `Edge.Theta` | `paramsT`, `numericsT`, `exists_prefixE`, `count_geT`, `theta_holds`, `T6_of_theta`, `theta_I`, `conj6_theta` | 330 | 20 |
| `Edge.E3` | `E3` | 110 | 0 |
| `Edge.lean`, `Check.lean` | imports; `#print axioms` | 30 | |
| | **total** | **≈ 2,500** | **≈ 590** |

### 3.3 Dependency graph, and what runs in parallel

```
Conj6 ── Defs ── Arith ── PhaseK ── ResonanceK ── EquiK (E1) ──┬── Occupancy ──┬── LLN
                   │                                            │               └── Theta
                   └── (Mathlib) Bonf ──────────────────────────┘
Conj6.{Bridge, Lead} ── Roots ──────────────────────────────────┬── LLN
                                                                └── E3 (also EquiK)
Conj6.{Greedy, Lead, Bridge, Main.root_spec, LinCong.card_prefix}, ResonanceK.card_excE_le ── Theta
```

After the skeleton every module depends only on the *statements* of its imports, so three chains can run at
once: {`Arith`, `PhaseK`, `ResonanceK`, `EquiK`} ∥ {`Bonf`, `Occupancy`} ∥ {`Roots`}; then `LLN` ∥ `Theta` ∥ `E3`.

### 3.4 Reuse, decided lemma by lemma

**Used as they stand** (statement read in the Lean source; none has a coprimality, goodness or `kap` hypothesis):

| `conj6` lemma | module | used in |
|---|---|---|
| `joint_expand` (F7, digit function `v : ι → ℕ`), `dcoef_zero`, `norm_dcoef_le` (need `c < b`), `wt_nonneg`, `sum_Wt_le` (F8, needs `(pos i).2 + 1 ≤ b`), defs `Freq`, `Wt`, `phase`, `cen` | `Fourier` | `joint_countK`, `sum_resWK_le` |
| `es_chain` (any δ ∈ (0, 1]) | `ExpSum` | `es_resK` |
| `phase_poly` (hypothesis `hpw` only), `numE_spec` (`2 ≤ b` only), `EE_denom`, `lvl_ge`, `le_lvl`, `res_of_g2` (no coprimality), `g1_int`, defs `EE`, `lvl`, `numE` | `Phase` | `es_resK`, `res_of_g1K` |
| `numE_not_dvd` (`hinj`, `hpw`, `hfq`, `h0`, `hW` only) | `Resonance` | `card_resK_le` |
| `card_lin_cong_le`, `int_gcd_mul_le`, `gcd_pow_le_of_not_dvd`, `card_prefix` | `LinCong` | `card_resK_le`, `exists_prefixE` |
| `exists_completion` (generic `lam`, `s`) | `Greedy` | `theta_holds` |
| `lead_ok`, def `LL` | `Lead`, `Params` | `card_I_ge`, `theta_holds` |
| `len_eq`, `mem_I`, `card_le_distinctLetters`, `digit_mem_digits`, def `T6` | `Bridge` | `Roots`, `Theta` |
| `digit_pow_congr`, `root_mod` | `Digits` | `count_geT` |
| `root_spec` (generic `lam`, `s`, `T`, `L`) | `Main` | `theta_holds` |
| `powersetCard_filter_card` | `Bonferroni` | `binom_moment` |

**Restated in generalised form and re-proved in `edge`, reusing the old proof's steps:**

| `conj6` lemma | what it is tied to | `edge` lemma | change in the proof |
|---|---|---|---|
| `Res` | `Q ∈ Icc 1 (b ^ kap)`, `kap = 365` | `ResK` (bound `K`) | definition; `Conj6.Res b lam = ResK b lam (b ^ 365)` by `Iff.rfl` (compiled) |
| `Res_congr`, `resW`, `Main.resW_congr` | `Res` | `ResK_congr`, `resWK`, `resWK_congr` | none (text with `ResK`) |
| `card_res_le` | `b ^ kap` | `card_resK_le` (6K²(b/2)^λ) | `b ^ kap` ↦ `K` throughout; `hIcard : I.card = 2 * K` |
| `sum_resW_le` | `card_res_le` | `sum_resWK_le` | none |
| `big_lt`, `big_le` | δ = b^−14 | `big_ltK`, `big_leK` (any d) | `14` ↦ `d`, `366` ↦ `26d + 2`, `ring` |
| `res_of_g1` | `Nat.Coprime n₀ b` | `res_of_g1K` | the last two lines: `dvd_of_mul_primepow_free` instead of `IsCoprime.dvd_of_dvd_mul_right` |
| `es_res` (D4.4) | `Nat.Coprime n₀ b`, `kap`, δ = b^−14 | `es_resK` (Lemma P′) | δ = (b^d)⁻¹, κ = 26d + 1; `hlo` with 2λ; case 2 by `res_of_g1K` |
| `exists_prefix` (D4.8) | 𝒥 with `J.card ≤ 4`, a′ ≡ −1, `b^5`, `b^8`, `758` | `card_excE_le` (Proposition X′) | Markov on the sum instead of an average; all a < b^λ; exponents of §4 E-D1 |
| `joint_count` (D4.9) | `J.card ≤ 4`, one value `v`, coprimality, b^−6 | `joint_countK` | `fun _ => v` ↦ `v`; `b ^ 8` ↦ `(b^2)^#J`; δ·b^(2#J) ≤ b^(−#J−ρ) |
| `params_ok`, `good_spec`, `count_ge`, defs `lam`, `kap`, `ss`, `TT`, `good`, `P2`, `P3` | λ = 800(ℓ+1), κ = 365 | `paramsT`, `count_geT` | the same `omega` pattern with the new λ, κ and the buffer 2λ |
| `bonferroni4`, `sum_choose_count`, `bonferroni_count`, `numerics`, `bracket_ge`, `choose3_ge`, `card_J_le` | order 4 | not used | replaced by `prod_one_sub_bonf`, `count_avoid`, `numericsT` |

**Of `WeylTop` and `DigitSumCore`:** nothing directly (they are behind `Conj6.es_chain` and `Conj6.Fourier`);
`DigitSum.digit` appears in `joint_countK` because `Conj6.joint_expand` is stated with it.

## 4. Departures from PROOF, proved in full

Notation as PROOF: e(t) = exp(2πit); a configuration is (ι, pos), pos i = (e_i, t_i) with e_i ∈ {2, 3}; for a
frequency vector 𝐡 ∈ ℤ^ι, 𝐡 ≠ 0: μ = lvl(𝐡) = 1 + max{t_i : h_i ≠ 0}, 𝐀 = numE 2, 𝐁 = numE 3 (integers with
E₂ = 𝐀/b^μ, E₃ = 𝐁/b^μ: `Conj6.numE_spec`); the phase at n₀ + x·b^s is γ₀ + γ₁x + γ₂x² + γ₃x³ with
γ₃ = b^(3s)E₃, γ₂ = b^(2s)(E₂ + 3n₀E₃), γ₁ = b^s(2n₀E₂ + 3n₀²E₃) (`Conj6.phase_poly`, for every n₀).

### E-D1. The factor n₀ cancels: no gcd, no divisor sums (replaces PROOF Lemma P, Lemma C, Lemma R, Proposition X)

**Definition.** For K ≥ 1: ResK(𝐡, a) :⟺ there are c ∈ {1, 2} and an integer 1 ≤ Q ≤ K with
b^λ | Q·(c·𝐀 + 3a·𝐁). It depends on a only modulo b^λ (the two values differ by (a′ − a)·3Q𝐁). For K = b^365
this is `Conj6.Res` literally.

**Lemma D1.1 (cancellation; compiled: `gcd_dvd_of_primepow_free`, `dvd_of_mul_primepow_free`).** Let b ≥ 2,
λ ≥ 1, and let n₀ ≥ 0 be divisible by p^λ for no prime p | b. Then
 (a) gcd(n₀, b^N) | b^(λ−1) for every N ≥ 0;
 (b) if N ≥ 2λ − 1, Z ∈ ℤ and b^N | Z·n₀, then b^λ | Z.

*Proof.* n₀ ≠ 0, because b has a prime factor p and p^λ | 0. (a) Let g = gcd(n₀, b^N) and let p be a prime.
If p ∤ b then v_p(g) ≤ v_p(b^N) = 0. If p | b then v_p(g) ≤ v_p(n₀) ≤ λ − 1 ≤ (λ − 1)·v_p(b) = v_p(b^(λ−1)).
So v_p(g) ≤ v_p(b^(λ−1)) for every p. (b) By Bézout g = n₀u + b^N w with integers u, w, so
Z·g = (Z·n₀)·u + b^N·(Z·w) is divisible by b^N. As g | b^(λ−1), b^N | Z·b^(λ−1). Cancel b^(λ−1):
b^(N−λ+1) | Z, and N − λ + 1 ≥ λ. ∎

[bc §2]: (a), (b) exhaustively for 92,952 low parts (b ≤ 30, λ ≤ 3); the bound N ≥ 2λ − 1 is sharp (664
failures at N = 2λ − 2). The design uses N ≥ 2λ + 1.

**Lemma P′ (`es_resK`; replaces PROOF Lemma P).** Let b ≥ 2^80, d ≥ 0, κ = 26d + 1, δ = b^−d, integers s ≥ 0,
λ ≥ 1, T with s + λ + κ ≤ T, X = b^T. Let (ι, pos) have powers in {2, 3} and positions with
**s + 2λ ≤ t_i**, t_i + κ + 2 ≤ 2(s + T) if e_i = 2, t_i + κ + 2 ≤ 3(s + T) if e_i = 3. Let n₀ ≥ 0 be divisible
by p^λ for no prime p | b. If 𝐡 ≠ 0 and ¬ResK(𝐡, n₀) with K = b^κ, then |Σ_{x<X} e(phase(𝐡, n₀ + x b^s))| < δX.

*Proof.* Suppose |S| ≥ δX. Apply `Conj6.es_chain` with M₃ = b^(3T−κ−1), M₂ = b^(2T−κ−1), exactly as in PROOF
Lemma P (i), (ii) (these two steps use only t_i + κ + 2 ≤ e_i(s + T) and T ≥ s + λ + κ, and n₀ is arbitrary in
them): γ₃M₃ ∈ ℤ; Q₃γ₃ ∈ ℤ ⇒ Q₃²γ₂M₂ ∈ ℤ; and 2^80·δ^−26·M₃ = 2^80·b^(26d)·b^(3T−κ−1) < b^(3T) = X³,
likewise for M₂, because 2^80 < b² and 26d + 2 = κ + 1 (`big_ltK`). So there is an integer
1 ≤ Q ≤ 2^68·δ^−22 = 2^68·b^(22d) ≤ b^(26d+1) = b^κ (`big_leK`) with Qγ₃, Qγ₂ ∈ ℤ, and with Qγ₁ ∈ ℤ whenever
some integer M₁ ≥ 1 has γ₁M₁ ∈ ℤ and 2^80·δ^−26·M₁ < X. Some h_i ≠ 0 and t_i ≥ s + 2λ, so **μ ≥ s + 2λ + 1**.

*Case μ ≥ 2s + λ.* Qγ₂ = Q·b^(2s−μ)·(𝐀 + 3n₀𝐁) ∈ ℤ, so b^(μ−2s) | Q(𝐀 + 3n₀𝐁), so b^λ | Q(1·𝐀 + 3n₀𝐁):
ResK with c = 1. (This is `Conj6.res_of_g2`, which has no coprimality hypothesis.)

*Case μ < 2s + λ.* Take M₁ = b^(μ−s) (μ ≥ s): γ₁M₁ = n₀(2𝐀 + 3n₀𝐁) ∈ ℤ (`Conj6.g1_int`), and
2^80·b^(26d)·b^(μ−s) < b^(μ−s+κ+1) ≤ b^T because μ − s ≤ s + λ − 1 and T ≥ s + λ + κ. So Qγ₁ ∈ ℤ, that is
b^(μ−s) | Q(2𝐀 + 3n₀𝐁)·n₀, with μ − s ≥ 2λ + 1. By Lemma D1.1(b) with N = μ − s and Z = Q(2𝐀 + 3n₀𝐁):
b^λ | Q(2𝐀 + 3n₀𝐁): ResK with c = 2.

Both cases contradict ¬ResK. ∎

What changed against PROOF's Lemma P: the positions start at s + 2λ (PROOF: s + λ), which makes μ − s ≥ 2λ + 1
in the second case; the hypothesis on n₀; the conclusion is the two-shape resonance of `conj6`, not Res⁺.
d ≥ 0 is enough (PROOF: d ≥ 1). [bc §3]: the implication "cleared denominators ⇒ ResK" on 82,370 hits (case 1:
77,536; case 2: 4,834), and 41 case-2 premises with p^λ | n₀ where the conclusion fails, so the hypothesis on
n₀ is used.

**Lemma C′ (`card_resK_le`; replaces PROOF Lemma C).** Let b ≥ 2, λ ≥ 0, K ≥ 0, pos injective with powers in
{2, 3}, 𝐡 ∈ Freq, 𝐡 ≠ 0, Wt(𝐡) ≠ 0. Then #{a < b^λ : ResK(𝐡, a)} ≤ 6K²·(b/2)^λ.

*Proof.* By `Conj6.numE_not_dvd`, b ∤ 𝐀 or b ∤ 𝐁. For fixed c ∈ {1, 2} and 1 ≤ Q ≤ K the set
{a < b^λ : b^λ | Qc𝐀 + a·3Q𝐁} has at most gcd(Qc𝐀, b^λ) ≤ Qc·gcd(𝐀, b^λ) ≤ 2K⌊b/2⌋^λ elements if b ∤ 𝐀, and at
most gcd(3Q𝐁, b^λ) ≤ 3K⌊b/2⌋^λ if b ∤ 𝐁 (`Conj6.card_lin_cong_le`, `int_gcd_mul_le`, `gcd_pow_le_of_not_dvd`).
There are 2K pairs (c, Q). ∎ (The proof of `Conj6.card_res_le` with K in place of b^365.)

**Proposition X′ (`card_excE_le`; replaces PROOF Proposition X).** Let b ≥ 2^100, j, ρ, σ ≥ 0,
κ = 26(3j + ρ) + 1, W = 161j + 53ρ + σ + 3, λ = W(ℓ + 1). Let 𝒥 be the family of all J ⊂ {2, 3} × {0, …, b−1}
with #J ≤ j (J = ∅ included), and for a < b^λ let resW_J(a) = Σ_{𝐡 ∈ Freq(J), 𝐡 ≠ 0, ResK(𝐡, a)} Wt(𝐡) with
K = b^κ. Put E_div = {a < b^λ : p^λ | a for some prime p | b},
E_res = {a < b^λ : Σ_{J∈𝒥} resW_J(a) > b^−(j+ρ)}, E = E_div ∪ E_res. Then #E·b^σ ≤ b^λ.

*Proof.* (a) #E_div ≤ b·⌊b/2⌋^λ: for a prime p | b write b = pc; the multiples of p^λ below b^λ = p^λc^λ number
c^λ ≤ ⌊b/2⌋^λ, and b has at most b prime factors (crude; they are ≤ b).
(b) #𝒥 ≤ b^(2j): 𝒥 is contained in the union over i ≤ j of the i-subsets of a set of 2b elements, and
C(2b, i) ≤ (2b)^i ≤ (2b)^j, so #𝒥 ≤ (j + 1)(2b)^j ≤ 2^j·(2b)^j = 4^j·b^j ≤ b^(2j) (j + 1 ≤ 2^j; 4 ≤ b).
(c) For J ∈ 𝒥 the inclusion is injective, has powers in {2, 3}, and t + 1 ≤ b. Exchanging the sums,
Σ_{a<b^λ} resW_J(a) = Σ_{𝐡≠0} Wt(𝐡)·#{a < b^λ : ResK(𝐡, a)} ≤ (Σ_𝐡 Wt(𝐡))·6b^(2κ)(b/2)^λ ≤
b^(2j)·6b^(2κ)·(b/2)^λ, by Lemma C′ for the 𝐡 with Wt(𝐡) ≠ 0 and (F8) (`Conj6.sum_Wt_le`: Σ Wt ≤ b^(2#J)).
(d) Markov: #E_res·b^−(j+ρ) ≤ Σ_{a∈E_res} Σ_J resW_J(a) ≤ Σ_{a<b^λ} Σ_J resW_J(a) ≤ b^(2j)·6b^(2j+2κ)·(b/2)^λ,
so #E_res ≤ 6·b^(5j+ρ+2κ)·(b/2)^λ.
(e) Put N = 5j + ρ + 2κ (≥ 2). #E ≤ (6b^N + b)·(b/2)^λ ≤ b^(N+1)·b^λ/2^λ since 7 ≤ b. Now
N + 1 + σ = 5j + ρ + 2(78j + 26ρ + 1) + 1 + σ = 161j + 53ρ + σ + 3 = W, and b < 2^(ℓ+1) gives
b^W ≤ 2^(W(ℓ+1)) = 2^λ. Hence #E·b^σ ≤ b^(N+1+σ)·b^λ/2^λ ≤ b^λ. ∎

[bc §1]: the identity N + 1 + σ = W for all j < 60, ρ < 12, σ < 8; (j+1)2^j ≤ 4^j for j < 400; #𝒥 ≤ b^(2j)
exactly for b ∈ {4, …, 2^100}, j < 12; (6b^N + b)·b^σ ≤ 2^λ in exact integers at b ∈ [2^ℓ, 2^(ℓ+1)),
ℓ ∈ {100, 101, 137, 256}, seven parameter sets, including the two used (θ: (10, 1, 2); the law of large
numbers: exponents at ℓ up to 5000).

**Theorem E1 from Lemma P′ and Proposition X′.** As PROOF §4 with the changes of §2.2: for a fibre (n₀, s, T),
J with #J ≤ j at positions s + 2λ ≤ t, t + κ + 2 ≤ e(s + T), t + 1 ≤ b, and n₀ mod b^λ ∉ E: (i) no p^λ divides
n₀ (p^λ | b^λ, so p^λ | n₀ iff p^λ | n₀ mod b^λ); (ii) J ∈ 𝒥 and resW is non-negative, so
resW_J(n₀) = resW_J(n₀ mod b^λ) ≤ Σ_{J′∈𝒥} resW_{J′}(n₀ mod b^λ) ≤ b^−(j+ρ). Summing (F7) over x < X = b^T, the
term 𝐡 = 0 is X·b^−#J; for 𝐡 ≠ 0 with ¬ResK, |S(𝐡)| < δX by Lemma P′ with d = 3j + ρ; for the others
|S(𝐡)| ≤ X. The difference is at most δX·Σ Wt + X·resW_J(n₀) ≤ X·(b^(−3j−ρ+2#J) + b^(−j−ρ)) ≤ 2X·b^(−#J−ρ),
as #J ≤ j. ∎ Nothing here needs ρ ≥ 1, j ≥ 1 or J ≠ ∅ (for J = ∅ there is no 𝐡 ≠ 0).

**Remarks.** (1) PROOF's Remark E1.3 survives: the low parts with b^(2λ+1) | a (for s ≥ 2λ + 1) make the
middle position (2, s + 2λ) constant, and they are in E_div. As in PROOF, no claim is made that E1 fails on the
rest of E. (2) PROOF's Remark E1.2 (the range of j): 3λ + κ ≤ m now allows j up to b/(2,443·log₂ b) at
b = 2^100 (PROOF: b/(10,240·log₂ b)) [bc §10]; the uncovered edge 6λ + 2κ at s = λ is smaller than PROOF's
4λ_PROOF + 2κ for the same j. (3) CHECK's X3b (b = 7, a = 115: gcd 1, a two-position resonance) shows E_res is
needed; the design's E_res is PROOF's with the two-shape resonance.

### E-D2. Moments from one product (replaces PROOF Lemma B, Lemma F, M1, M2, Proposition M)

Fix a fibre (n₀, s, T), X = b^T, and a set G of g positions satisfying the hypotheses of E1 for (j, ρ, σ)
(`GoodFibre`). Write d_p(x) for the digit at p of n₀ + x·b^s. For a set U ⊂ {0, …, b−1} of q values put
A_U = #{x < X : d_p(x) ∉ U for all p ∈ G} and, for J ⊂ G, N_J = #{x < X : d_p(x) ∈ U for all p ∈ J}.

**Lemma D2.1 (Bonferroni for products; compiled: `bonf_sign`, `prod_one_sub_bonf`).** Let G be a finite set
and 0 ≤ a_p ≤ 1 for p ∈ G. Put e_k = Σ_{J⊂G, #J=k} Π_{p∈J} a_p and T_K = Σ_{k<K} (−1)^k e_k. Then for every K ≥ 0
 (−1)^K·(Π_{p∈G}(1 − a_p) − T_K) ≥ 0, and hence |Π_{p∈G}(1 − a_p) − T_K| ≤ e_K.

*Proof.* Induction on G, for all K at once. G = ∅: the product is 1, T₀ = 0 and T_K = 1 for K ≥ 1. Step
G′ = G ∪ {p₀}, a₀ = a_{p₀}: splitting the subsets of G′ by whether they contain p₀,
e_k(G′) = e_k(G) + a₀·e_{k−1}(G) (k ≥ 1), e₀ = 1, so T_K(G′) = T_K(G) − a₀·T_{K−1}(G) for K ≥ 1. With
Π′ = (1 − a₀)Π: (−1)^K(Π′ − T_K(G′)) = (−1)^K(Π − T_K(G)) + a₀·(−1)^(K−1)(Π − T_{K−1}(G)) ≥ 0 for K ≥ 1, and
for K = 0 it is Π′ ≥ 0 (all factors in [0, 1]). For the second claim put R_K = (−1)^K(Π − T_K) ≥ 0; then
R_{K+1} = −R_K + e_K ≥ 0, so 0 ≤ R_K ≤ e_K. ∎ [bc §4]: 5,180 exact cases.

**Lemma D2.2 (`count_in_set`; compiled from `E1`).** For J ⊂ G with k = #J ≤ j:
|N_J − X(q/b)^k| ≤ X(q/b)^k·2b^−ρ.

*Proof.* The event {d_p ∈ U ∀p ∈ J} is the disjoint union over the q^k maps w : J → U of the patterns
{d_p = w(p) ∀p ∈ J}; E1 for each (w takes values < b). ∎

**Lemma D2.3 (`count_avoid`; compiled from `E1`).** Let ρ ≥ 1 and K ≤ j. Then
 |A_U − X(1 − q/b)^g| ≤ X·(2b^−ρ·(1 + q/b)^g + 3·C(g, K)·(q/b)^K).

*Proof.* Put ε = 2b^−ρ ≤ 1, r = q/b ∈ [0, 1], a_p(x) = 1[d_p(x) ∈ U]. Then 1[d_p(x) ∉ U ∀p ∈ G] =
Π_{p∈G}(1 − a_p(x)) and Π_{p∈J} a_p(x) = 1[d_p(x) ∈ U ∀p ∈ J]. Sum Lemma D2.1 over x:
|A_U − Σ_{J⊂G, #J<K} (−1)^#J N_J| ≤ Σ_{#J=K} N_J. Lemma D2.1 for the constants a_p = r:
|(1 − r)^g − Σ_{J⊂G, #J<K} (−1)^#J r^#J| ≤ C(g, K)·r^K. By Lemma D2.2 (every J in these sums has #J ≤ K ≤ j):
|Σ_{#J<K} (−1)^#J (N_J − X r^#J)| ≤ Xε·Σ_{J⊂G} r^#J = Xε(1 + r)^g, and Σ_{#J=K} N_J ≤ (1 + ε)·X·C(g, K)·r^K ≤
2X·C(g, K) r^K. Add the three. ∎ [bc §4]: the model truncation, and A_U = (b − q)^g on exactly uniform toy
fibres.

**Corollary D2.4 (`binom_moment`).** For N₀(x) = #{v < b : d_p(x) ≠ v ∀p ∈ G} and q ≥ 0:
C(N₀(x), q) = #{U ⊂ {0..b−1} : #U = q, d_p(x) ∉ U ∀p ∈ G} (`Conj6.powersetCard_filter_card`), so
Σ_x C(N₀(x), q) = Σ_{#U=q} A_U, and Lemma D2.3 for each of the C(b, q) sets gives the statement of §1.4. ∎

**Lemma D2.5 (`avoid_small`: q ≤ 2 in closed form).** Let g ≤ b, q ≤ 2, ρ = 2, j = K = 2(ℓ + 1) + 6. Then
|A_U − X(1 − q/b)^g| ≤ 19·X/b².

*Proof.* (1 + q/b)^g ≤ (1 + 2/b)^b ≤ (e^(2/b))^b = e² < 9 (1 + x ≤ e^x; e < 2.7182818286). For the tail:
C(g, K)·(q/b)^K ≤ (g^K/K!)·(2/b)^K ≤ 2^K/K!; K! ≥ 3!·4^(K−3) (each factor 4, …, K is ≥ 4), so
2^K/K! ≤ 2^K/(6·4^(K−3)) = (4/3)·2^−(K−3); and 2^(K−3) = 8·(2^(ℓ+1))² > 8b². So
3·C(g, K)(q/b)^K ≤ 4/(8b²) = 1/(2b²), and the error is at most X·(2b^−2·9 + 1/(2b²)) ≤ 19X/b². ∎ [bc §5]

**What is lost.** PROOF's Theorem E2 covers N_A for every A ⊂ ℕ (for instance the number of values occurring
exactly r times); the design covers A = {0} only, because the indicator of "v occurs exactly r times" is not a
product over positions. Formalising general A would need PROOF's Lemma B (multivariate) and Lemma F as written
(about 250 more lines, and j ≥ 2K − 1). The transfer of all fixed-order moments of N₀ (PROOF Corollary 6.2 for
A = {0}) follows from `binom_moment` once the error is put in closed form for q ≤ q₀; not designed.

### E-D3. The variance by μ₂ ≤ μ²; the constant 3/t² (PROOF Corollary 6.1, CHECK G2)

**Lemma D3.1 (`moment1`, `moment2`, `fibre_var`).** In the setting of Lemma D2.5 let π₁ = (1 − 1/b)^g,
π₂ = (1 − 2/b)^g, μ = bπ₁. Then |Σ_x N₀ − Xμ| ≤ 19X/b, Σ_x N₀² ≤ X(μ + 19/b + b²π₂ + 19), and
 Σ_{x<X} (N₀(x) − μ)² ≤ X·(b + 58) ≤ (3/2)·b·X.

*Proof.* N₀(x) = Σ_{v<b} 1[v missing at x], so Σ_x N₀ = Σ_v A_{v} and Σ_x N₀² = Σ_{v,w<b} A_{v,w}, where
{v, w} has one element if v = w. By Lemma D2.5, A_{v} = X(π₁ + θ·19/b²) and, for v ≠ w,
A_{v,w} ≤ X(π₂ + 19/b²). There are b diagonal and b(b − 1) ≤ b² off-diagonal pairs, and π₂ ≥ 0. So
Σ_x N₀ ≥ X(μ − 19/b) and Σ_x N₀² ≤ X(μ + 19/b) + X(b²π₂ + 19). Then
Σ_x (N₀ − μ)² = Σ_x N₀² − 2μ·Σ_x N₀ + Xμ² ≤ X·[μ + 19/b + b²π₂ + 19 − 2μ² + 38μ/b + μ²]
≤ X·[b + 19/b + 19 + 38], using b²π₂ ≤ b²π₁² = μ² (1 − 2/b ≤ (1 − 1/b)²) and μ ≤ b. Finally 58 ≤ b/2. ∎
[bc §5]: the algebra on 2,000 random instances, π₂ ≤ π₁² exactly for b < 40.

**Why not Efron–Stein.** CHECK G2 proposes Efron–Stein for the model variance of N_A with general A. For
A = {0} the model variance is not needed as such: the inequality μ₂ = b(b−1)π₂ ≤ μ² bounds the fibre's second
moment about μ directly, in one line, with no product space. (Efron–Stein in Lean would need the model as a
measure on `Fin g → Fin b`.) The constant 3/t² asked for is reached with room: the fibre constant is 3/2.

**Lemma D3.2 (`fibre_lln`).** For t > 0: #{x < X : |N₀(x) − μ| > t√b} ≤ (3/2)·X/t².
*Proof.* Each such x contributes more than t²b to Σ_x (N₀ − μ)² ≤ (3/2)bX. ∎

### E-D4. From fibres to all roots of I_b without the four shapes (replaces PROOF Lemmas 1.1, 1.2, Corollary E1.1)

Let b ≥ 2^100, b mod 5 ≠ 1, L = ⌊(b + 3)/5⌋ (`Conj6.LL b`), len = his `Niceness.len b` (the number of digits),
I_b = his `Niceness.I b` = {n < b^(rootBound) : len(n²) + len(n³) = b}.

**D4.1 (`root_len`).** Every n ∈ I_b has exactly L digits: b^(L−1) ≤ n < b^L. *Proof.* n ≠ 0. If n has N ≥ 1
digits, b^(N−1) ≤ n < b^N gives 2N − 1 ≤ len(n²) ≤ 2N and 3N − 2 ≤ len(n³) ≤ 3N, so 5N − 3 ≤ b ≤ 5N. From
b ≤ 5N: L = ⌊(b+3)/5⌋ ≤ N; from 5N ≤ b + 3: N ≤ L. ∎ (No use of b mod 5; this is the first half of PROOF
Lemma 1.1.)

**D4.2 (`I_convex`).** If n₁ ≤ n ≤ n₂ and n₁, n₂ ∈ I_b then n ∈ I_b. *Proof.* x ↦ len(x) is non-decreasing, so
n ↦ len(n²) + len(n³) is; it equals b at n₁ and n₂. `Conj6.mem_I` turns the length equation into membership. ∎

**D4.3 (`card_I_ge`).** #I_b ≥ b^(L−1). *Proof.* `Conj6.lead_ok` gives c₀ with every n in
[c₀b^(L−1), (c₀+1)b^(L−1)) satisfying the four length inequalities with ℓ₂ + ℓ₃ = b; `Conj6.len_eq` and
`Conj6.mem_I` put that block inside I_b. ∎

**D4.4 (`card_partial_le`).** For m ≥ 0 call n ∈ I_b *partial* if its block [Hb^m, (H+1)b^m), H = ⌊n/b^m⌋, is
not contained in I_b. There are at most 2b^m partial roots. *Proof.* Let n₋ = min I_b, n₊ = max I_b (if I_b is
empty there is nothing to prove). If n is partial, its block contains some n′ ∉ I_b; by D4.2, n′ < n₋ or
n′ > n₊. In the first case Hb^m ≤ n′ < n₋ ≤ n < (H+1)b^m, so n lies in the block of n₋; in the second in the
block of n₊. ∎

**D4.5 (`card_block_fibres`).** For any predicate P: #{n ∈ [Hb^(s+T), (H+1)b^(s+T)) : P(n)} =
Σ_{a<b^s} #{x < b^T : P(Hb^(s+T) + a + x·b^s)}. *Proof.* (a, x) ↦ Hb^(s+T) + a + x·b^s is a bijection from
[0, b^s) × [0, b^T) onto the block (a = n mod b^s, x = ⌊(n − Hb^(s+T))/b^s⌋). ∎

**D4.6 (`distinctLetters_eq`, `distinct_vs_missing`).** For b ≥ 2, his `distinctLetters b n` is the number of
distinct values of n²/b^i % b (i < len(n²)) and n³/b^i % b (i < len(n³)). If n ∈ I_b and G is a set of
positions (2, t) with t < 2L − 1 and (3, t) with t < 3L − 2, and N₀ = `missing b G n`, then
 b − N₀ ≤ distinctLetters ≤ (b − N₀) + (b − #G).
*Proof.* The list `Nat.digits b x` has the entries x/b^i % b, i < its length (`Nat.getD_digits`). By D4.1,
len(n²) ≥ 2L − 1 and len(n³) ≥ 3L − 2, so G is a subset of the set 𝒜 of all positions, #𝒜 = len(n²) + len(n³)
= b. The values at G are the b − N₀ values of {0..b−1} that are not missing (digits are < b), and the values
at 𝒜 are those at G together with at most #(𝒜 ∖ G) = b − #G more. ∎

**D4.7 (`mu_near`; compiled).** For b ≥ 2 and 0 ≤ g ≤ b: −1 ≤ b(1 − 1/b)^g − b/e ≤ b − g.
*Proof.* Upper: 1 − u ≤ e^−u (u = 1/b) gives (1 − u)^g ≤ e^(−g/b), and
e^(−g/b) − e^−1 = e^(−g/b)(1 − e^(−(1−g/b))) ≤ 1 − g/b (1 − e^−x ≤ x, x = 1 − g/b ≥ 0, and e^(−g/b) ≤ 1).
Lower: 1/(1 − u) = 1 + 1/(b − 1) ≤ e^(1/(b−1)), so (1 − u)^(b−1) ≥ e^−1; then
b(1 − u)^g ≥ b(1 − u)^b = (b − 1)(1 − u)^(b−1) ≥ (b − 1)/e ≥ b/e − 1. ∎ [bc §7]: 2 ≤ b < 400, all g.
(PROOF uses e^(−g/b−g/b²) ≤ (1 − 1/b)^g; this route avoids the second-order bound on log.)

**D4.8 (the parameters; `paramsL`, five conjuncts compiled).** j = K = 2(ℓ+1) + 6, ρ = 2, σ = 1:
λ = 322(ℓ+1)² + 1076(ℓ+1), κ = 156(ℓ+1) + 521. Blocks at level m = L − 2 (PROOF's h = 1), low block s = λ,
T = m − λ, G = `midL b` = {(2, t) : 3λ ≤ t ≤ 2m − κ − 2} ∪ {(3, t) : 3λ ≤ t ≤ 3m − κ − 2},
g = 5m − 2κ − 6λ − 2 = 5L − 2κ − 6λ − 12. As b ≤ 5L ≤ b + 3 (b mod 5 ≠ 1): g ≤ b and
b − g ≤ 6λ + 2κ + 12. With 10^9(ℓ+1)² ≤ 2^ℓ ≤ b (ℓ ≥ 100): 3λ + κ + 2 ≤ L, so T ≥ s + λ + κ; the positions of
G satisfy the hypotheses of E1 (t + κ + 2 ≤ e·m = e(s + T), t + 1 ≤ 3m ≤ b) and lie below the lengths
(2m − κ − 2 < 2L − 1, 3m − κ − 2 < 3L − 2). And 2(b − g) + 1 ≤ 12λ + 4κ + 25 =
3864(ℓ+1)² + 13536(ℓ+1) + 2109 ≤ 4000(ℓ+1)² for ℓ ≥ 100 (13536 ≤ 135·101 − 99, 2109 ≤ 101²). [bc §6]

**D4.9 (`LLN_cov`).** Let t > 0 and call n ∈ I_b *bad* if |D(n) − (1 − 1/e)b| > t√b + 4000(ℓ+1)². Then
#{bad} ≤ ((3/2)/t² + 3/b)·#I_b.

*Proof.* (i) On every n ∈ I_b, with N₀ = `missing b (midL b) n` and μ = b(1 − 1/b)^g: by D4.6 and D4.7,
D − (1 − 1/e)b = (D − (b − N₀)) − (N₀ − μ) − (μ − b/e) with 0 ≤ D − (b − N₀) ≤ b − g and
−1 ≤ μ − b/e ≤ b − g, so |D − (1 − 1/e)b| ≤ |N₀ − μ| + 2(b − g) + 1 ≤ |N₀ − μ| + 4000(ℓ+1)² (D4.8). So a bad
root has |N₀ − μ| > t√b.
(ii) Partial roots (D4.4 with m = L − 2): at most 2b^(L−2) ≤ (2/b)·#I_b (D4.3).
(iii) Let 𝓗 be the set of H whose block is inside I_b; the blocks are disjoint, so #𝓗·b^m ≤ #I_b. For H ∈ 𝓗,
by D4.5 with s = λ the bad roots of the block number Σ_{a<b^λ} #{x < b^T : bad(Hb^m + a + x b^λ)}. For a ∈ E
bound the inner count by b^T: in total #E·b^T ≤ b^(λ−1)·b^T = b^m/b (Proposition X′ with σ = 1). For a ∉ E the
fibre n₀ = Hb^m + a has n₀ mod b^λ = a ∉ E, so `GoodFibre` holds and Lemma D3.2 bounds the inner count by
(3/2)b^T/t²: in total at most b^λ·(3/2)b^T/t² = (3/2)b^m/t². Sum over H ∈ 𝓗 and add (ii). ∎

**D4.10 (`LLN`).** #{bad} ≤ (3/t²)·#I_b for every t > 0. *Proof.* If t² ≤ b/2 then 3/b ≤ (3/2)/t² and D4.9
gives the claim. If t² > b/2 then t√b > b/√2 > 0.7b, while 0 ≤ D ≤ b (D ≤ len(n²) + len(n³) = b) and
0.63 < 1 − 1/e < 0.64 give |D − (1 − 1/e)b| ≤ 0.64b: no root is bad. ∎ [bc §8]

**D4.11 (`almost_all_lower`).** If ε > 0 and 8000(ℓ+1)² ≤ εb, apply D4.10 with t = ε√b/2: t√b = εb/2 and
4000(ℓ+1)² ≤ εb/2, so D < (1 − 1/e − ε)b implies bad; 3/t² = 12/(ε²b). ∎

What is not formalised of PROOF §1 and Corollary E1.1: the four shapes of I_b, the bound #I_b ≥ (b^(1/3) − 1)P,
the general top block h, the set R as a definition (it appears only inside the proof of D4.9), and the pattern
count over R or I_b (it is E3 with 𝓗 = the full blocks).

### E-D5. θ = 0.6405 from the moment lemma (line VI; replaces "Bonferroni of order 6" and `Conj6`'s order 4)

Let b ≥ 2^100, b mod 5 ≠ 1; j = K = 10, ρ = 1, σ = 2; κ = 807, λ = 1668(ℓ+1), E = `excE b 10 1 2`,
s = ⌊(L − 1 − λ − κ)/2⌋, T = L − 1 − s, X = b^T, G = `midE λ κ s (L − 1)`,
g = (2L − κ − 3 − s − 2λ) + (3L − κ − 4 − s − 2λ) = 5L − 2s − 4λ − 2κ − 7.

**D5.1 (`paramsT`; an `omega` lemma as `Conj6.params_ok`).** 1 ≤ λ ≤ s; s + λ + κ ≤ T; s + T = L − 1;
λ ≤ L − 1; 10(s − λ) ≤ b; 19999·b ≤ 100000·2(s − λ); 2(s − λ) ≤ b; 79999·b ≤ 100000·g; g ≤ b; the positions of
G satisfy the hypotheses of E1 for the fibre (s, T) and lie below 2L − 1, 3L − 2. [bc §9: all hold at b ∈
[2^ℓ, 2^(ℓ+1)), ℓ ∈ {100, 101, 150, 400}; they need only b ≥ about 10^7·(3λ + κ).]

**D5.2 (`exists_prefixE`).** There is a′ < b^λ with a′ ≡ −1 (mod b) and a′ ∉ E. *Proof.* The residues
a′ < b^λ with a′ ≡ −1 (mod b) number b^(λ−1) (`Conj6.card_prefix`); #E·b² ≤ b^λ gives #E ≤ b^(λ−2) < b^(λ−1). ∎

**D5.3 (the root).** `Conj6.exists_completion` (with `lam := λ`): a < b^s, a mod b^λ = a′, and the 2(s − λ)
digits of a², a³ at positions λ ≤ i < s are distinct; S := the set of these values. `Conj6.lead_ok`: c₀, ℓ₂,
ℓ₃. n₀ := c₀b^(L−1) + a, n(x) = n₀ + x·b^s, x < X. `Conj6.root_spec`: n₀ mod b^λ = a mod b^λ = a′ ∉ E, and
n(x) is in the leading-digit block for every x < X, so the lengths are ℓ₂, ℓ₃. `GoodFibre b 10 1 2 s T n₀ G`
holds (D5.1).

**D5.4 (the count).** For v ∈ V := {0..b−1} ∖ S, Lemma D2.3 with U = {v}, K = 10 gives
#{x < X : v at no position of G} ≤ X·(π + η), π = (1 − 1/b)^g, η = (2/b)(1 + 1/b)^g + 3·C(g, 10)/b^10 ≤
6/b + 3/10! ≤ 10^−6 ((1 + 1/b)^g ≤ e < 3; C(g, 10) ≤ g^10/10! ≤ b^10/10!; 3/10! < 8.3·10^−7). So
Σ_{x<X} #{v ∈ V : v at some position of G} ≥ X·#V·(1 − π − η), #V = b − 2(s − λ). For every x the digits of
n(x)², n(x)³ at positions < s are those of a², a³ (`Conj6.digit_pow_congr`, `Conj6.root_mod`), so the number of
distinct values at the counted positions P₂ = [λ, s) ∪ {t : (2, t) ∈ G}, P₃ = [λ, s) ∪ {t : (3, t) ∈ G} is at
least 2(s − λ) + #{v ∈ V : v at some position of G} (`count_geT`, the analogue of `Conj6.count_ge`).

**D5.5 (numerics; compiled: `numericsT`).** With y = 2(s − λ)/b ∈ [0.19999, 1], π ≤ e^(−g/b) ≤ e^−0.79999 and
η ≤ 10^−6: y + (1 − y)(1 − π − η) ≥ 0.6405. *Proof.* e^0.79999 ≥ Σ_{i<9} 0.79999^i/i! = 2.2255182… ≥
10^6/449335, so π + η ≤ 0.449336; the expression is increasing in y (its y-coefficient is π + η ≥ 0), so it is
at least 0.19999 + 0.80001·0.550664 = 0.6405267. ∎ [bc §9]

So the average over x of the number of distinct values at the counted positions is at least 0.6405·b, and some
x attains it: `Theta 6405 10000` with B = 2^100. `Conj6.T6` follows (`T6_of_theta`: 6330·b ≤ 6405·b), and his
form follows as in `Conj6.conj6_of_T6` (`len_eq`, `mem_I`, `card_le_distinctLetters`).

**Why this route.** Line VI planned Bonferroni of order 6 on E1 for j ≤ 6 (the truncated series
G − G²/2 + … − G⁶/720 gives 0.640506 at G = 0.8, y = 0.2). With `count_avoid` available the same E1 is used at
K = 10 from one side, the truncation error 3·C(g, 10)/b^10 ≤ 8.3·10^−7 is negligible, and no new combinatorial
lemma is needed; the price is the exponential (three lines with `Real.sum_le_exp_of_nonneg`). The constant
rises from 0.640 to 0.6405.

### E-D6. Small changes of statement

1. **E1 for every fibre** (n₀, s, T), not only n₀ = Hb^m + a with m = L − 1 − h: nothing in Lemma P′ or in the
   proof of E1 uses the shape of n₀ or of m. (S) is replaced by `hT` and `hpb`. `E1_block` recovers PROOF's
   form: T = m − s; `hT` is 2s + λ + κ ≤ m; for p ∈ `midE λ κ s m`, t ≥ s + 2λ ≥ 2 so the truncated subtraction
   in 2m − κ − 2 (3m − κ − 2) is honest and t + κ + 2 ≤ e·m; t + 1 ≤ 3m ≤ b; (Hb^m + a) mod b^λ = a mod b^λ as
   λ ≤ s ≤ m.
2. **𝒥 contains ∅ and #𝒥 ≤ b^(2j)** (PROOF: 1 ≤ #J, #𝒥 ≤ 2(2b)^j): for J = ∅ the weight resW is an empty sum.
3. **`count_avoid` needs ρ ≥ 1** (for 2b^−ρ ≤ 1); E1 does not.
4. **Natural-number form of #E:** #E·b^σ ≤ b^λ.
5. **The edge term of the law of large numbers** is the explicit 4000(ℓ+1)² (PROOF: 2(b − g) + 1 with
   b − g ≤ 4λ + 2κ + 5h + 7); the design's b − g is at most 6λ + 2κ + 12 with its own λ, κ.
