import Mathlib
import NicenessConjectures.Basic

/-!
# Site calculus (BLUEPRINT-F5 §4.1, module `Sites`; PROOF §1)

A *site list* is a finite family of sites `k : ι` with a position `pos k : ℕ` and an integer numerator
`num k : ℤ`; the coefficient of the site is `num k / D`.  Zero numerators are allowed (F5-D1): the sign of a
site is *inherited* from the partial sum below it, so that a site with coefficient `0` behaves as a continuation
of the gap below it.  Everything is stated in `ℕ`/`ℤ` (no reals): an upper fraction is a residue `f ∈ [0, D)`,
the digit of a gap is `b * (b ^ r * f % D) / D`, and the window digits are floor divisions in `ℤ`.
-/

namespace Conj5

open Finset

/-- a site list over the index type `ι`: positions and integer numerators -/
structure Sites (ι : Type*) where
  pos : ι → ℕ
  num : ι → ℤ

section defs

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `D · U = Σ_k num k · b ^ pos k` -/
def Sites.val (S : Sites ι) (b : ℕ) : ℤ := ∑ k, S.num k * (b : ℤ) ^ S.pos k

/-- the sites strictly above `k` -/
def Sites.above (S : Sites ι) (k : ι) : Finset ι := univ.filter (fun l => S.pos k < S.pos l)

/-- the sites at or above `k` -/
def Sites.atAbove (S : Sites ι) (k : ι) : Finset ι := univ.filter (fun l => S.pos k ≤ S.pos l)

/-- inherited sign of the gap above `k`: the partial sum of the sites at or below `k` is negative -/
def Sites.negLe (S : Sites ι) (b : ℕ) (k : ι) : Bool :=
  decide (∑ l ∈ univ.filter (fun l => S.pos l ≤ S.pos k), S.num l * (b : ℤ) ^ S.pos l < 0)

/-- inherited sign of the gap below `k`: the partial sum of the sites strictly below `k` is negative -/
def Sites.negLt (S : Sites ι) (b : ℕ) (k : ι) : Bool :=
  decide (∑ l ∈ univ.filter (fun l => S.pos l < S.pos k), S.num l * (b : ℤ) ^ S.pos l < 0)

/-- upper fraction of the gap above `k`, as a residue in `[0, D)` (PROOF's `F_k · D`) -/
def Sites.up (S : Sites ι) (D : ℕ) (k : ι) : ℕ := ((∑ l ∈ S.above k, S.num l) % (D : ℤ)).toNat

/-- upper fraction of the gap below `k` (the sites at or above `k`) -/
def Sites.upGe (S : Sites ι) (D : ℕ) (k : ι) : ℕ := ((∑ l ∈ S.atAbove k, S.num l) % (D : ℤ)).toNat

/-- position of the next site above `k` (or `pos k` if `k` is the top) -/
noncomputable def Sites.nextPos (S : Sites ι) (k : ι) : ℕ :=
  if h : (S.above k).Nonempty then ((S.above k).image S.pos).min' (h.image _) else S.pos k

/-- the gap above `k` (distance to the next site) -/
noncomputable def Sites.gap (S : Sites ι) (k : ι) : ℕ := S.nextPos k - S.pos k

/-- `k` is a top site -/
def Sites.IsTop (S : Sites ι) (k : ι) : Prop := ∀ l, S.pos l ≤ S.pos k

end defs

/-- the digit shown in a gap whose upper fraction is `f / D` (`f < D`) under the inherited sign `neg`
(PROOF's `dig(φ, σ)`) -/
def gdig (b D f : ℕ) (neg : Bool) : ℕ :=
  if f = 0 then (if neg then b - 1 else 0) else b * f / D

/-- count of the digit `c` over one period of `P` positions (PROOF's `π(φ, σ)_c`) -/
def perVec (b D P f : ℕ) (neg : Bool) (c : ℕ) : ℕ :=
  ((range P).filter (fun r => gdig b D (b ^ r * f % D) neg = c)).card

/-- the digit at position `i < w` of a window with upper fraction `f / D`, coefficient `a / D` and the sign
`neg` of the gap below (PROOF's `ω_i`; `X_i = (b^w f + a) / (D b^i)`) -/
def winDig (b D w f : ℕ) (a : ℤ) (neg : Bool) (i : ℕ) : ℕ :=
  let X : ℤ := (b : ℤ) ^ w * f + a
  let Q : ℤ := (D : ℤ) * (b : ℤ) ^ i
  ((X / Q - (if neg && decide (Q ∣ X) then 1 else 0)) % (b : ℤ)).toNat

/-- count of the digit `c` in a window (PROOF's `Ω(φ, A, σ)_c`) -/
def winVec (b D w f : ℕ) (a : ℤ) (neg : Bool) (c : ℕ) : ℕ :=
  ((range w).filter (fun i => winDig b D w f a neg i = c)).card

section hyps

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Setting 1.0 with (S1)–(S4) (F5-D1: zero numerators allowed, signs inherited) -/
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

/-- (S4): a top site with numerator `D · A`, `A ≥ 1`, and a non-negative partial sum strictly below it -/
structure Sites.TopOk (S : Sites ι) (b D : ℕ) (t : ι) (A : ℕ) : Prop where
  isTop : S.IsTop t
  num_top : S.num t = (D : ℤ) * A
  one_le : 1 ≤ A
  below : S.negLt b t = false

end hyps

section lemmas

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {S : Sites ι} {b D P w : ℕ}

/-- the integer `U` of a site list (`val / D`, a natural number under `TopOk`) -/
def Sites.U (S : Sites ι) (b D : ℕ) : ℕ := (S.val b / D).toNat

/-! ### Auxiliary lemmas (SITES leg) -/

namespace SitesAux

set_option linter.unusedSectionVars false

variable {t : ι} {A : ℕ}

theorem w_pos_of_top (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) : 1 ≤ w := by
  rcases Nat.eq_zero_or_pos w with hw | hw
  · have h1 := h.small t
    rw [ht.num_top, hw, pow_zero] at h1
    have hD : (1 : ℤ) ≤ D := by exact_mod_cast h.hD
    have hA : (1 : ℤ) ≤ A := by exact_mod_cast ht.one_le
    have : (0 : ℤ) ≤ (D : ℤ) * A := by positivity
    rw [abs_of_nonneg this] at h1
    nlinarith
  · exact hw

/-- the sites strictly below `pos m + 1` are `m` and the sites strictly below `m` -/
theorem filter_lt_succ (h : S.Ok b D P w) (m : ι) :
    univ.filter (fun l => S.pos l < S.pos m + 1) = insert m (univ.filter (fun l => S.pos l < S.pos m)) := by
  ext l
  simp only [mem_filter, mem_univ, true_and, mem_insert]
  constructor
  · intro hl
    by_cases hlm : l = m
    · exact Or.inl hlm
    · exact Or.inr (lt_of_le_of_ne (by omega) (fun h' => hlm (h.inj h')))
  · rintro (rfl | hl) <;> omega

/-- geometric bound (PROOF (1.1)): the weighted mass of the sites below `E` -/
theorem abs_mass_lt (h : S.Ok b D P w) :
    ∀ E, (∀ l, S.pos l < E → S.pos l + w ≤ E) →
      2 * ∑ l ∈ univ.filter (fun l => S.pos l < E), |S.num l| * (b : ℤ) ^ S.pos l < (b : ℤ) ^ E := by
  intro E
  induction E using Nat.strong_induction_on with
  | _ E ih =>
    intro hE
    have hb1 : (1 : ℤ) ≤ b := by exact_mod_cast (by have := h.hb; omega : 1 ≤ b)
    by_cases hne : (univ.filter (fun l => S.pos l < E)).Nonempty
    · obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image _ S.pos hne
      have hmE : S.pos m < E := (mem_filter.1 hm).2
      have hset : univ.filter (fun l => S.pos l < E) = univ.filter (fun l => S.pos l < S.pos m + 1) := by
        ext l
        simp only [mem_filter, mem_univ, true_and]
        constructor
        · intro hl; have := hmax l (by simp [hl]); omega
        · intro hl; omega
      rw [hset, filter_lt_succ h, sum_insert (by simp)]
      have ih' := ih (S.pos m) hmE (fun l hl => h.sep l m hl)
      have hsm := h.small m
      have hwE := hE m hmE
      have h3 : (b : ℤ) ^ (S.pos m + w) ≤ (b : ℤ) ^ E := pow_le_pow_right₀ hb1 hwE
      rw [pow_add] at h3
      have h2 : 2 * |S.num m| + 1 ≤ (b : ℤ) ^ w := by linarith
      have hp : 0 < (b : ℤ) ^ S.pos m := by positivity
      have h4 := mul_le_mul_of_nonneg_right h2 hp.le
      nlinarith
    · rw [not_nonempty_iff_eq_empty.1 hne]
      simp only [sum_empty, mul_zero]
      positivity

theorem abs_low_lt (h : S.Ok b D P w) (E : ℕ) (hE : ∀ l, S.pos l < E → S.pos l + w ≤ E) :
    2 * |∑ l ∈ univ.filter (fun l => S.pos l < E), S.num l * (b : ℤ) ^ S.pos l| < (b : ℤ) ^ E := by
  have h1 := abs_mass_lt h E hE
  have h2 : |∑ l ∈ univ.filter (fun l => S.pos l < E), S.num l * (b : ℤ) ^ S.pos l|
      ≤ ∑ l ∈ univ.filter (fun l => S.pos l < E), |S.num l| * (b : ℤ) ^ S.pos l := by
    refine (abs_sum_le_sum_abs _ _).trans (le_of_eq ?_)
    refine sum_congr rfl (fun l _ => ?_)
    rw [abs_mul, abs_pow, Nat.abs_cast]
  linarith

/-- the partial sum strictly below a site -/
theorem abs_below_lt (h : S.Ok b D P w) (m : ι) :
    2 * |∑ l ∈ univ.filter (fun l => S.pos l < S.pos m), S.num l * (b : ℤ) ^ S.pos l| < (b : ℤ) ^ S.pos m :=
  abs_low_lt h _ (fun l hl => h.sep l m hl)

/-- the partial sum at or below a site, against the end of its window -/
theorem abs_le_lt (h : S.Ok b D P w) (k : ι) :
    2 * |∑ l ∈ univ.filter (fun l => S.pos l < S.pos k + w), S.num l * (b : ℤ) ^ S.pos l|
      < (b : ℤ) ^ (S.pos k + w) := by
  refine abs_low_lt h _ (fun l hl => ?_)
  rcases lt_or_ge (S.pos k) (S.pos l) with h1 | h1
  · have := h.sep k l h1; omega
  · omega

theorem filter_lt_add_w (h : S.Ok b D P w) (hw : 1 ≤ w) (k : ι) :
    univ.filter (fun l => S.pos l < S.pos k + w) = univ.filter (fun l => S.pos l ≤ S.pos k) := by
  ext l
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · intro hl
    by_contra h1
    have := h.sep k l (by omega); omega
  · intro hl; omega

/-- dominance in general form: the sign of the partial sum below `E` -/
theorem neg_low_iff (h : S.Ok b D P w) (E : ℕ) :
    ∑ l ∈ univ.filter (fun l => S.pos l < E), S.num l * (b : ℤ) ^ S.pos l < 0 ↔
      ∃ l, S.pos l < E ∧ S.num l < 0 ∧ ∀ l', S.pos l < S.pos l' → S.pos l' < E → S.num l' = 0 := by
  set Z := univ.filter (fun l => S.pos l < E ∧ S.num l ≠ 0) with hZ
  by_cases hne : Z.Nonempty
  · obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image _ S.pos hne
    simp only [hZ, mem_filter, mem_univ, true_and] at hm hmax
    have hzero : ∀ l', S.pos m < S.pos l' → S.pos l' < E → S.num l' = 0 := by
      intro l' h1 h2
      by_contra h3
      have := hmax l' ⟨h2, h3⟩; omega
    have hsum : ∑ l ∈ univ.filter (fun l => S.pos l < E), S.num l * (b : ℤ) ^ S.pos l
        = S.num m * (b : ℤ) ^ S.pos m
          + ∑ l ∈ univ.filter (fun l => S.pos l < S.pos m), S.num l * (b : ℤ) ^ S.pos l := by
      rw [← sum_insert (s := univ.filter (fun l => S.pos l < S.pos m)) (a := m)
        (f := fun l => S.num l * (b : ℤ) ^ S.pos l) (by simp), ← filter_lt_succ h]
      symm
      apply sum_subset
      · intro l; simp only [mem_filter, mem_univ, true_and]; omega
      · intro l hl hl'
        simp only [mem_filter, mem_univ, true_and, not_lt] at hl hl'
        rw [hzero l (by omega) hl, zero_mul]
    have hR := abs_below_lt h m
    have hb0 : (0 : ℤ) < b := by exact_mod_cast (by have := h.hb; omega : 0 < b)
    have hp : 0 < (b : ℤ) ^ S.pos m := by positivity
    have hiff : S.num m < 0 ↔ ∃ l, S.pos l < E ∧ S.num l < 0 ∧
        ∀ l', S.pos l < S.pos l' → S.pos l' < E → S.num l' = 0 := by
      constructor
      · intro hneg; exact ⟨m, hm.1, hneg, hzero⟩
      · rintro ⟨l, hl1, hl2, hl3⟩
        have hle := hmax l ⟨hl1, hl2.ne⟩
        rcases lt_or_eq_of_le hle with hlt | heq
        · exact absurd (hl3 m hlt hm.1) hm.2
        · rw [h.inj heq] at hl2; exact hl2
    rw [hsum, ← hiff]
    set R := ∑ l ∈ univ.filter (fun l => S.pos l < S.pos m), S.num l * (b : ℤ) ^ S.pos l
    have hRa := abs_lt.1 (show |R| < (b : ℤ) ^ S.pos m by linarith [abs_nonneg R])
    constructor
    · intro hlt
      by_contra hge
      have : 1 ≤ S.num m := by have := hm.2; omega
      nlinarith
    · intro hlt
      have : S.num m ≤ -1 := by omega
      nlinarith
  · rw [not_nonempty_iff_eq_empty] at hne
    have hall : ∀ l, S.pos l < E → S.num l = 0 := by
      intro l hl
      by_contra h1
      have : l ∈ Z := by simp [hZ, hl, h1]
      rw [hne] at this; simp at this
    rw [sum_eq_zero (fun l hl => by rw [hall l (mem_filter.1 hl).2, zero_mul])]
    simp only [lt_self_iff_false, false_iff, not_exists, not_and]
    intro l hl hneg
    rw [hall l hl] at hneg; exact absurd hneg (lt_irrefl 0)

/-! #### Integer floors -/

theorem ediv_eq_of_bounds {x y q : ℤ} (hy : 0 < y) (h1 : q * y ≤ x) (h2 : x < (q + 1) * y) :
    x / y = q := by
  apply le_antisymm
  · have := (Int.ediv_lt_iff_lt_mul hy).2 h2; omega
  · exact (Int.le_ediv_iff_mul_le hy).2 h1

/-- floor of a quotient under a perturbation smaller than one unit of the lower scale -/
theorem ediv_perturb {B Q X L : ℤ} (hB : 0 < B) (hQ : 0 < Q) (hL : |L| < B) :
    (B * X + L) / (B * Q) = X / Q - (if L < 0 ∧ Q ∣ X then 1 else 0) := by
  have hX := Int.mul_ediv_add_emod X Q
  have hv0 := Int.emod_nonneg X hQ.ne'
  have hvQ := Int.emod_lt_of_pos X hQ
  have hLa := abs_lt.1 hL
  have hdvd : Q ∣ X ↔ X % Q = 0 := Int.dvd_iff_emod_eq_zero
  have hBX : B * X = B * Q * (X / Q) + B * (X % Q) := by
    conv_lhs => rw [← hX]
    ring
  have hBQ : B ≤ B * Q := by nlinarith
  apply ediv_eq_of_bounds (mul_pos hB hQ)
  · split_ifs with hc
    · have hv : X % Q = 0 := hdvd.1 hc.2
      rw [hBX, hv]; nlinarith
    · rw [hBX]
      have : 0 ≤ B * (X % Q) + L := by
        by_cases hv : X % Q = 0
        · have hL0 : 0 ≤ L := by
            by_contra hL0; exact hc ⟨by linarith, hdvd.2 hv⟩
          rw [hv]; linarith
        · have : 1 ≤ X % Q := by omega
          nlinarith
      nlinarith
  · split_ifs with hc
    · have hv : X % Q = 0 := hdvd.1 hc.2
      rw [hBX, hv]; nlinarith
    · rw [hBX]
      have : B * (X % Q) + L < B * Q := by
        have : X % Q ≤ Q - 1 := by omega
        nlinarith
      nlinarith

/-- `b ^ e ≡ 1 (mod D)` for multiples `e` of the period -/
theorem pow_mod_one (h : S.Ok b D P w) {e : ℕ} (he : P ∣ e) : (D : ℤ) ∣ (b : ℤ) ^ e - 1 := by
  obtain ⟨n, rfl⟩ := he
  have h1 : b ^ P ≡ 1 [MOD D] := h.hper
  have h2 : b ^ (P * n) ≡ 1 [MOD D] := by rw [pow_mul]; simpa using h1.pow n
  have := (Nat.modEq_iff_dvd.1 h2.symm)
  push_cast at this
  exact this

/-- the sites of `s`, all at or above a multiple `j` of the period, sum to `b ^ j` times a number
`≡ Σ num (mod D)` -/
theorem upper_split (h : S.Ok b D P w) (s : Finset ι) (j : ℕ) (hj : P ∣ j) (hs : ∀ l ∈ s, j ≤ S.pos l) :
    ∃ q : ℤ, ∑ l ∈ s, S.num l * (b : ℤ) ^ S.pos l
      = (b : ℤ) ^ j * ((D : ℤ) * q + (∑ l ∈ s, S.num l) % D) := by
  have hdiff : (D : ℤ) ∣ ∑ l ∈ s, S.num l * (b : ℤ) ^ (S.pos l - j) - ∑ l ∈ s, S.num l := by
    rw [← sum_sub_distrib]
    apply dvd_sum
    intro l _
    have : S.num l * (b : ℤ) ^ (S.pos l - j) - S.num l = S.num l * ((b : ℤ) ^ (S.pos l - j) - 1) := by ring
    rw [this]
    apply Dvd.dvd.mul_left
    exact pow_mod_one h (Nat.dvd_sub (h.mulP l) hj)
  obtain ⟨q', hq'⟩ := hdiff
  refine ⟨q' + (∑ l ∈ s, S.num l) / D, ?_⟩
  have hsplit : ∑ l ∈ s, S.num l * (b : ℤ) ^ S.pos l
      = (b : ℤ) ^ j * ∑ l ∈ s, S.num l * (b : ℤ) ^ (S.pos l - j) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro l hl
    have : (b : ℤ) ^ S.pos l = (b : ℤ) ^ j * (b : ℤ) ^ (S.pos l - j) := by
      rw [← pow_add, Nat.add_sub_cancel' (hs l hl)]
    rw [this]; ring
  rw [hsplit]
  congr 1
  have hed := Int.mul_ediv_add_emod (∑ l ∈ s, S.num l) D
  linear_combination hq' - hed

omit [DecidableEq ι] in
theorem filter_le_eq (S : Sites ι) (k : ι) :
    univ.filter (fun l => S.pos l ≤ S.pos k) = univ.filter (fun l => S.pos l < S.pos k + 1) := by
  ext l; simp only [mem_filter, mem_univ, true_and]; omega


/-! #### The value split at a site, the integer `U` -/

theorem top_lt (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) {k : ι} (hk : k ≠ t) :
    S.pos k < S.pos t :=
  lt_of_le_of_ne (ht.isTop k) (fun h' => hk (h.inj h'))

theorem above_top (ht : S.TopOk b D t A) : S.above t = ∅ := by
  ext l
  simp only [Sites.above, mem_filter, mem_univ, true_and]
  simp [ht.isTop l]

theorem val_split (S : Sites ι) (b : ℕ) (k : ι) :
    S.val b = ∑ l ∈ S.above k, S.num l * (b : ℤ) ^ S.pos l
      + ∑ l ∈ univ.filter (fun l => S.pos l ≤ S.pos k), S.num l * (b : ℤ) ^ S.pos l := by
  unfold Sites.val Sites.above
  rw [← sum_filter_add_sum_filter_not univ (fun l => S.pos k < S.pos l)]
  simp only [not_lt]

theorem val_split3 (h : S.Ok b D P w) (k : ι) :
    S.val b = ∑ l ∈ S.above k, S.num l * (b : ℤ) ^ S.pos l
      + (S.num k * (b : ℤ) ^ S.pos k
        + ∑ l ∈ univ.filter (fun l => S.pos l < S.pos k), S.num l * (b : ℤ) ^ S.pos l) := by
  rw [val_split, filter_le_eq, filter_lt_succ h, sum_insert (by simp)]

theorem low_top_nonneg (ht : S.TopOk b D t A) :
    0 ≤ ∑ l ∈ univ.filter (fun l => S.pos l < S.pos t), S.num l * (b : ℤ) ^ S.pos l := by
  have := ht.below
  unfold Sites.negLt at this
  simpa using this

theorem val_top (h : S.Ok b D P w) (ht : S.TopOk b D t A) :
    S.val b = (D : ℤ) * A * (b : ℤ) ^ S.pos t
      + ∑ l ∈ univ.filter (fun l => S.pos l < S.pos t), S.num l * (b : ℤ) ^ S.pos l := by
  rw [val_split3 h t, above_top ht, sum_empty, ht.num_top]; ring

theorem val_nonneg (h : S.Ok b D P w) (ht : S.TopOk b D t A) : 0 ≤ S.val b := by
  rw [val_top h ht]
  exact add_nonneg (by positivity) (low_top_nonneg ht)

theorem U_cast (h : S.Ok b D P w) (ht : S.TopOk b D t A) : (S.U b D : ℤ) = S.val b / D := by
  unfold Sites.U
  exact Int.toNat_of_nonneg (Int.ediv_nonneg (val_nonneg h ht) (by positivity))

theorem digit_int (h : S.Ok b D P w) (ht : S.TopOk b D t A) (i : ℕ) :
    ((S.U b D / b ^ i % b : ℕ) : ℤ) = S.val b / ((D : ℤ) * (b : ℤ) ^ i) % b := by
  push_cast
  rw [U_cast h ht, Int.ediv_ediv_of_nonneg (by positivity)]

theorem up_cast (h : S.Ok b D P w) (k : ι) :
    ((S.up D k : ℕ) : ℤ) = (∑ l ∈ S.above k, S.num l) % D := by
  unfold Sites.up
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast (show D ≠ 0 by have := h.hD; omega)))

/-- `U = A · b ^ pos t + R` with `R < b ^ pos t` -/
theorem U_eq (h : S.Ok b D P w) (ht : S.TopOk b D t A) :
    ∃ R, R < b ^ S.pos t ∧ S.U b D = A * b ^ S.pos t + R := by
  have hD0 : (0 : ℤ) < D := by exact_mod_cast (by have := h.hD; omega : 0 < D)
  have hU := U_cast h ht
  rw [val_top h ht] at hU
  set Lo := ∑ l ∈ univ.filter (fun l => S.pos l < S.pos t), S.num l * (b : ℤ) ^ S.pos l with hLo
  have h0 := low_top_nonneg ht
  have h1 := abs_below_lt h t
  rw [← hLo, abs_of_nonneg h0] at h1
  rw [show (D : ℤ) * A * (b : ℤ) ^ S.pos t + Lo = Lo + D * (A * (b : ℤ) ^ S.pos t) by ring,
    Int.add_mul_ediv_left _ _ hD0.ne'] at hU
  have hq0 : 0 ≤ Lo / D := Int.ediv_nonneg h0 hD0.le
  have hq1 : Lo / D ≤ Lo := Int.ediv_le_self _ h0
  refine ⟨(Lo / D).toNat, ?_, ?_⟩
  · have : ((Lo / D).toNat : ℤ) < (b : ℤ) ^ S.pos t := by
      rw [Int.toNat_of_nonneg hq0]; linarith
    exact_mod_cast this
  · have : (S.U b D : ℤ) = (A : ℤ) * (b : ℤ) ^ S.pos t + ((Lo / D).toNat : ℤ) := by
      rw [Int.toNat_of_nonneg hq0, hU]; ring
    exact_mod_cast this

theorem U_lt (h : S.Ok b D P w) (ht : S.TopOk b D t A) : S.U b D < b ^ (S.pos t + w) := by
  obtain ⟨R, hR, hU⟩ := U_eq h ht
  have hA : 2 * (D : ℤ) * A < (b : ℤ) ^ w := by
    have := h.small t
    rw [ht.num_top, abs_of_nonneg (by positivity)] at this
    linarith
  have hA' : A + 1 ≤ b ^ w := by
    have : (A : ℤ) + 1 ≤ (b : ℤ) ^ w := by
      have hD1 : (1 : ℤ) ≤ D := by exact_mod_cast h.hD
      have hA1 : (1 : ℤ) ≤ A := by exact_mod_cast ht.one_le
      nlinarith
    exact_mod_cast this
  rw [hU, pow_add]
  nlinarith

/-! #### Next positions and the partition into windows and gaps -/

theorem np_le {k l : ι} (hl : S.pos k < S.pos l) : S.nextPos k ≤ S.pos l := by
  have hl' : l ∈ S.above k := by simp [Sites.above, hl]
  unfold Sites.nextPos; rw [dif_pos ⟨l, hl'⟩]; exact min'_le _ _ (mem_image_of_mem _ hl')

theorem np_spec (h : S.Ok b D P w) (ht : S.TopOk b D t A) {k : ι} (hk : k ≠ t) :
    ∃ m, S.pos k < S.pos m ∧ S.nextPos k = S.pos m := by
  have hne : (S.above k).Nonempty := ⟨t, by simp [Sites.above, top_lt h ht hk]⟩
  unfold Sites.nextPos; rw [dif_pos hne]
  have := min'_mem ((S.above k).image S.pos) (hne.image _)
  simp only [mem_image, Sites.above, mem_filter, mem_univ, true_and] at this
  obtain ⟨m, hm1, hm2⟩ := this
  exact ⟨m, hm1, hm2.symm⟩

theorem np_top (ht : S.TopOk b D t A) : S.nextPos t = S.pos t := by
  unfold Sites.nextPos
  rw [dif_neg (by rw [above_top ht]; simp)]

theorem np_ge (h : S.Ok b D P w) (ht : S.TopOk b D t A) {k : ι} (hk : k ≠ t) :
    S.pos k + w ≤ S.nextPos k := by
  obtain ⟨m, hm1, hm2⟩ := np_spec h ht hk
  rw [hm2]; exact h.sep k m hm1

theorem np_le_top (h : S.Ok b D P w) (ht : S.TopOk b D t A) (k : ι) : S.nextPos k ≤ S.pos t := by
  by_cases hk : k = t
  · rw [hk, np_top ht]
  · exact np_le (top_lt h ht hk)

/-- the positions below `pos t + w` split into the windows and the gaps of the sites -/
theorem sum_blocks (h : S.Ok b D P w) (ht : S.TopOk b D t A) (g : ℕ → ℕ) :
    ∑ i ∈ range (S.pos t + w), g i
      = ∑ k, (∑ i ∈ Ico (S.pos k) (S.pos k + w), g i + ∑ i ∈ Ico (S.pos k + w) (S.nextPos k), g i) := by
  have hcov : range (S.pos t + w)
      = univ.biUnion (fun k => Ico (S.pos k) (max (S.nextPos k) (S.pos k + w))) := by
    ext i
    simp only [mem_range, mem_biUnion, mem_univ, true_and, mem_Ico]
    constructor
    · intro hi
      obtain ⟨z, hz⟩ := h.zero
      have hne : (univ.filter (fun l => S.pos l ≤ i)).Nonempty := ⟨z, by simp [hz]⟩
      obtain ⟨k, hk, hmax⟩ := Finset.exists_max_image _ S.pos hne
      simp only [mem_filter, mem_univ, true_and] at hk hmax
      refine ⟨k, hk, ?_⟩
      by_cases hiw : i < S.pos k + w
      · exact lt_max_of_lt_right hiw
      · have hkt : k ≠ t := by rintro rfl; omega
        obtain ⟨m, hm1, hm2⟩ := np_spec h ht hkt
        apply lt_max_of_lt_left
        rw [hm2]
        by_contra hc
        have := hmax m (by omega); omega
    · rintro ⟨k, hk1, hk2⟩
      have h1 := np_le_top h ht k
      have h2 := ht.isTop k
      rcases le_total (S.nextPos k) (S.pos k + w) with hh | hh
      · rw [max_eq_right hh] at hk2; omega
      · rw [max_eq_left hh] at hk2; omega
  rw [hcov, sum_biUnion]
  · apply sum_congr rfl
    intro k _
    rcases le_total (S.nextPos k) (S.pos k + w) with hh | hh
    · rw [max_eq_right hh, Ico_eq_empty_of_le hh, sum_empty, add_zero]
    · rw [max_eq_left hh, sum_Ico_consecutive _ (by omega) hh]
  · intro k _ l _ hkl
    simp only [Function.onFun]
    have key : ∀ k l : ι, S.pos k < S.pos l →
        Disjoint (Ico (S.pos k) (max (S.nextPos k) (S.pos k + w)))
          (Ico (S.pos l) (max (S.nextPos l) (S.pos l + w))) := by
      intro k l hkl
      rw [Finset.disjoint_left]
      intro i hi hi'
      simp only [mem_Ico] at hi hi'
      have h1 := np_le hkl
      have h2 := h.sep k l hkl
      have : i < S.pos l := lt_of_lt_of_le hi.2 (max_le h1 h2)
      omega
    rcases lt_or_gt_of_ne (fun e => hkl (h.inj e)) with hlt | hlt
    · exact key k l hlt
    · exact (key l k hlt).symm

/-- the digit counts by positions (as `knice`'s `count_digits`) -/
theorem count_pos (hb : 2 ≤ b) (N c : ℕ) :
    (Nat.digits b N).count c = ((range (Niceness.len b N)).filter (fun i => N / b ^ i % b = c)).card := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.count_cons, List.length_cons, ih', Finset.card_filter, Finset.card_filter,
        Finset.sum_range_succ' _ (List.length _)]
      have hs : ∀ i, N / b ^ (i + 1) % b = N / b / b ^ i % b := by
        intro i; rw [Nat.div_div_eq_div_mul, pow_succ']
      simp only [hs, pow_zero, Nat.div_one]
      congr 1
      by_cases h : N % b = c <;> simp [h]

/-- periodicity of the gap digits -/
theorem per_sum (hper : b ^ P % D = 1 % D) (f : ℕ) (neg : Bool) (c m : ℕ) :
    ∑ x ∈ range (m * P), (if gdig b D (b ^ x * f % D) neg = c then 1 else 0)
      = m * perVec b D P f neg c := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.succ_mul, sum_range_add, ih, Nat.succ_mul]
    congr 1
    unfold perVec
    rw [card_filter]
    apply sum_congr rfl
    intro x _
    have h1 : b ^ P ≡ 1 [MOD D] := hper
    have h2 : b ^ (m * P) ≡ 1 [MOD D] := by rw [mul_comm, pow_mul]; simpa using h1.pow m
    have h3 : b ^ (m * P + x) * f ≡ b ^ x * f [MOD D] := by
      rw [pow_add, mul_assoc]; simpa using h2.mul_right (b ^ x * f)
    rw [show b ^ (m * P + x) * f % D = b ^ x * f % D from h3]

theorem gdig_lt (hb : 2 ≤ b) {f : ℕ} (hf : f < D) (neg : Bool) : gdig b D f neg < b := by
  unfold gdig
  split_ifs with h0 hn
  · omega
  · omega
  · rw [Nat.div_lt_iff_lt_mul (by omega)]
    exact Nat.mul_lt_mul_of_pos_left hf (by omega)

/-- the digit of a gap in integer form (PROOF Lemma 1.1 (a), last step) -/
theorem gap_core (hb : 2 ≤ b) (hD : 1 ≤ D) (hcop : Nat.Coprime D b) (r : ℕ) (q : ℤ) (fn : ℕ)
    (negP : Prop) [Decidable negP] :
    ((b : ℤ) * ((b : ℤ) ^ r * ((D : ℤ) * q + fn)) / D
      - (if negP ∧ (D : ℤ) ∣ (b : ℤ) * ((b : ℤ) ^ r * ((D : ℤ) * q + fn)) then 1 else 0)) % b
      = (gdig b D (b ^ r * fn % D) (decide negP) : ℤ) := by
  have hb0 : (0 : ℤ) < b := by exact_mod_cast (by omega : 0 < b)
  have hD0 : (0 : ℤ) < D := by exact_mod_cast (by omega : 0 < D)
  have hnat : b ^ r * fn = D * (b ^ r * fn / D) + b ^ r * fn % D := (Nat.div_add_mod _ _).symm
  have hs0D : b ^ r * fn % D < D := Nat.mod_lt _ (by omega)
  generalize b ^ r * fn / D = m0 at hnat
  generalize hs : b ^ r * fn % D = s0 at hnat hs0D
  have hcast : (b : ℤ) ^ r * fn = D * (m0 : ℤ) + s0 := by exact_mod_cast hnat
  have hX : (b : ℤ) * ((b : ℤ) ^ r * ((D : ℤ) * q + fn))
      = b * s0 + D * (b * ((b : ℤ) ^ r * q + m0)) := by
    have : (b : ℤ) ^ r * ((D : ℤ) * q + fn) = D * ((b : ℤ) ^ r * q) + (b : ℤ) ^ r * fn := by ring
    rw [this, hcast]; ring
  rw [hX, Int.add_mul_ediv_left _ _ hD0.ne']
  have hdvd : (D : ℤ) ∣ b * s0 + D * (b * ((b : ℤ) ^ r * q + m0)) ↔ s0 = 0 := by
    rw [dvd_add_left (dvd_mul_right _ _)]
    constructor
    · intro hd
      have hcopI : IsCoprime (D : ℤ) (b : ℤ) := Nat.isCoprime_iff_coprime.2 hcop
      have h1 := hcopI.dvd_of_dvd_mul_left hd
      have h2 : D ∣ s0 := by exact_mod_cast h1
      exact Nat.eq_zero_of_dvd_of_lt h2 hs0D
    · intro h0; rw [h0]; simp
  simp only [hdvd]
  generalize (b : ℤ) ^ r * q + m0 = Y
  unfold gdig
  by_cases h0 : s0 = 0
  · subst h0
    by_cases hn : negP
    · simp only [hn, true_and, if_true, decide_true, Nat.cast_zero, mul_zero, Int.zero_ediv, zero_add]
      have hb1 : 1 ≤ b := by omega
      push_cast [hb1]
      rw [show (b : ℤ) * Y - 1 = ((b : ℤ) - 1) + b * (Y - 1) by ring, Int.add_mul_emod_self_left,
        Int.emod_eq_of_lt (by linarith) (by linarith)]
    · simp [hn]
  · simp only [h0, and_false, if_false, if_neg h0, sub_zero]
    push_cast
    rw [Int.add_mul_emod_self_left]
    apply Int.emod_eq_of_lt (Int.ediv_nonneg (by positivity) hD0.le)
    rw [Int.ediv_lt_iff_lt_mul hD0]
    have : (s0 : ℤ) < D := by exact_mod_cast hs0D
    nlinarith

end SitesAux

open SitesAux

/-- (1.2) dominance: the inherited sign is the sign of the highest non-zero site at or below `k`
(`+` if there is none) -/
theorem negLe_iff (h : S.Ok b D P w) (k : ι) :
    S.negLe b k = true ↔ ∃ l, S.pos l ≤ S.pos k ∧ S.num l < 0 ∧
      ∀ l', S.pos l < S.pos l' → S.pos l' ≤ S.pos k → S.num l' = 0 := by
  unfold Sites.negLe
  rw [decide_eq_true_eq, filter_le_eq, neg_low_iff h]
  simp only [Nat.lt_succ_iff]

theorem negLt_iff (h : S.Ok b D P w) (k : ι) :
    S.negLt b k = true ↔ ∃ l, S.pos l < S.pos k ∧ S.num l < 0 ∧
      ∀ l', S.pos l < S.pos l' → S.pos l' < S.pos k → S.num l' = 0 := by
  unfold Sites.negLt
  rw [decide_eq_true_eq, neg_low_iff h]

/-- Lemma 1.1 (a) (gap digits): a position `i` with `pos k + w ≤ i < nextPos k` shows
`gdig (b ^ (nextPos k - 1 - i) · F_k)` -/
theorem digit_gap (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (k : ι) (hk : k ≠ t) {i : ℕ}
    (hi1 : S.pos k + w ≤ i) (hi2 : i < S.nextPos k) :
    S.U b D / b ^ i % b = gdig b D (b ^ (S.nextPos k - 1 - i) * S.up D k % D) (S.negLe b k) := by
  have hw := w_pos_of_top h ht
  have hkt := top_lt h ht hk
  have hne : (S.above k).Nonempty := ⟨t, by simp [Sites.above, hkt]⟩
  have hnp_le : ∀ l ∈ S.above k, S.nextPos k ≤ S.pos l := by
    intro l hl; unfold Sites.nextPos; rw [dif_pos hne]; exact min'_le _ _ (mem_image_of_mem _ hl)
  obtain ⟨m, hm, hmeq⟩ : ∃ m ∈ S.above k, S.pos m = S.nextPos k := by
    unfold Sites.nextPos; rw [dif_pos hne]
    have := min'_mem ((S.above k).image S.pos) (hne.image _)
    simpa using this
  obtain ⟨q, hq⟩ := upper_split h (S.above k) (S.nextPos k) (hmeq ▸ h.mulP m) hnp_le
  have hup := up_cast h k
  have hb0 : (0 : ℤ) < b := by exact_mod_cast (by have := h.hb; omega : 0 < b)
  have hD0 : (0 : ℤ) < D := by exact_mod_cast (by have := h.hD; omega : 0 < D)
  have hLo2 := abs_le_lt h k
  have hval : S.val b = (b : ℤ) ^ i * ((b : ℤ) * ((b : ℤ) ^ (S.nextPos k - 1 - i)
      * ((D : ℤ) * q + ((S.up D k : ℕ) : ℤ))))
      + ∑ l ∈ univ.filter (fun l => S.pos l < S.pos k + w), S.num l * (b : ℤ) ^ S.pos l := by
    rw [val_split S b k, ← filter_lt_add_w h hw k, hq, hup]
    have : (b : ℤ) ^ (S.nextPos k) = (b : ℤ) ^ i * ((b : ℤ) * (b : ℤ) ^ (S.nextPos k - 1 - i)) := by
      rw [← pow_succ', ← pow_add]; congr 1; omega
    rw [this]; ring
  have hB : (0 : ℤ) < (b : ℤ) ^ i := by positivity
  have hpw : (b : ℤ) ^ (S.pos k + w) ≤ (b : ℤ) ^ i :=
    pow_le_pow_right₀ (by exact_mod_cast (by have := h.hb; omega : 1 ≤ b)) hi1
  have hL : |∑ l ∈ univ.filter (fun l => S.pos l < S.pos k + w), S.num l * (b : ℤ) ^ S.pos l|
      < (b : ℤ) ^ i := by
    linarith [abs_nonneg (∑ l ∈ univ.filter (fun l => S.pos l < S.pos k + w),
      S.num l * (b : ℤ) ^ S.pos l)]
  suffices hZ : ((S.U b D / b ^ i % b : ℕ) : ℤ)
      = ((gdig b D (b ^ (S.nextPos k - 1 - i) * S.up D k % D) (S.negLe b k) : ℕ) : ℤ) by
    exact_mod_cast hZ
  rw [digit_int h ht, hval, show (D : ℤ) * (b : ℤ) ^ i = (b : ℤ) ^ i * D by ring,
    ediv_perturb hB hD0 hL, filter_lt_add_w h hw k]
  exact gap_core h.hb h.hD h.hcop _ _ _ _

/-- Lemma 1.1 (b) (window digits) -/
theorem digit_win (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (k : ι) {i : ℕ}
    (hi1 : S.pos k ≤ i) (hi2 : i < S.pos k + w) :
    S.U b D / b ^ i % b = winDig b D w (S.up D k) (S.num k) (S.negLt b k) (i - S.pos k) := by
  obtain ⟨q, hq⟩ := upper_split h (S.above k) (S.pos k + w) (dvd_add (h.mulP k) h.hPw)
    (fun l hl => h.sep k l (by simpa [Sites.above] using hl))
  have hup := up_cast h k
  set f : ℤ := (∑ l ∈ S.above k, S.num l) % D with hf
  set Lo := ∑ l ∈ univ.filter (fun l => S.pos l < S.pos k), S.num l * (b : ℤ) ^ S.pos l with hLo
  have hLo2 := abs_below_lt h k
  obtain ⟨i', rfl⟩ : ∃ i', i = S.pos k + i' := ⟨i - S.pos k, by omega⟩
  have hi' : i' < w := by omega
  rw [← Int.toNat_natCast (S.U b D / b ^ (S.pos k + i') % b), digit_int h ht]
  unfold winDig
  rw [show S.pos k + i' - S.pos k = i' by omega, hup]
  congr 1
  have hb0 : (0 : ℤ) < b := by exact_mod_cast (by have := h.hb; omega : 0 < b)
  have hD0 : (0 : ℤ) < D := by exact_mod_cast (by have := h.hD; omega : 0 < D)
  have h2 : (b : ℤ) ^ w = (b : ℤ) ^ i' * (b : ℤ) ^ (w - i') := by rw [← pow_add]; congr 1; omega
  have hval : S.val b = (b : ℤ) ^ S.pos k * (((b : ℤ) ^ w * f + S.num k)
      + ((D : ℤ) * (b : ℤ) ^ i') * (q * (b : ℤ) ^ (w - i'))) + Lo := by
    rw [val_split3 h k, hq, pow_add, h2]; ring
  have hDb : (D : ℤ) * (b : ℤ) ^ (S.pos k + i') = (b : ℤ) ^ S.pos k * ((D : ℤ) * (b : ℤ) ^ i') := by
    rw [pow_add]; ring
  have hB : (0 : ℤ) < (b : ℤ) ^ S.pos k := by positivity
  have hQ : (0 : ℤ) < (D : ℤ) * (b : ℤ) ^ i' := by positivity
  have hL : |Lo| < (b : ℤ) ^ S.pos k := by linarith [abs_nonneg Lo]
  rw [hval, hDb, ediv_perturb hB hQ hL, Int.add_mul_ediv_left _ _ hQ.ne']
  simp only [dvd_add_left (dvd_mul_right _ _), Sites.negLt, Bool.and_eq_true, decide_eq_true_eq]
  have hpow : (b : ℤ) ^ (w - i') = b * (b : ℤ) ^ (w - i' - 1) := by
    rw [← pow_succ']; congr 1; omega
  rw [hpow]
  generalize (if Lo < 0 ∧ (D : ℤ) * (b : ℤ) ^ i' ∣ (b : ℤ) ^ w * f + S.num k then (1 : ℤ) else 0) = c
  rw [show ((b : ℤ) ^ w * f + S.num k) / ((D : ℤ) * (b : ℤ) ^ i') + q * (b * (b : ℤ) ^ (w - i' - 1)) - c
      = (((b : ℤ) ^ w * f + S.num k) / ((D : ℤ) * (b : ℤ) ^ i') - c) + b * (q * (b : ℤ) ^ (w - i' - 1))
      by ring, Int.add_mul_emod_self_left]

/-- Lemma 1.2: the length -/
theorem len_U (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) :
    Niceness.len b (S.U b D) = S.pos t + Niceness.len b A := by
  obtain ⟨R, hR, hU⟩ := U_eq h ht
  have hb1 : 1 < b := by have := h.hb; omega
  have hA0 : A ≠ 0 := by have := ht.one_le; omega
  have hpos : 0 < b ^ S.pos t := by positivity
  have hU0 : S.U b D ≠ 0 := by
    rw [hU]; have : 0 < A * b ^ S.pos t := Nat.mul_pos (by omega) hpos; omega
  unfold Niceness.len
  rw [Nat.length_digits b _ hb1 hU0, Nat.length_digits b _ hb1 hA0]
  have hlog : Nat.log b (S.U b D) = S.pos t + Nat.log b A := by
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · rw [pow_add, hU]
      have := Nat.pow_log_le_self b hA0
      nlinarith
    · have h1 : A < b ^ (Nat.log b A + 1) := Nat.lt_pow_succ_log_self hb1 A
      rw [show S.pos t + Nat.log b A + 1 = S.pos t + (Nat.log b A + 1) by ring, pow_add, hU]
      have h2 := Nat.mul_le_mul_left (b ^ S.pos t) (show A + 1 ≤ b ^ (Nat.log b A + 1) by omega)
      nlinarith
  omega

/-- **Lemma 1.2 (count formula)**, with zero sites allowed (F5-D1) -/
theorem count_formula (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (c : ℕ) :
    (Nat.digits b (S.U b D)).count c + (if c = 0 then w - Niceness.len b A else 0)
      = ∑ k ∈ univ.erase t, ((S.gap k - w) / P) * perVec b D P (S.up D k) (S.negLe b k) c
        + ∑ k, winVec b D w (S.up D k) (S.num k) (S.negLt b k) c := by
  have hb1 : 1 < b := by have := h.hb; omega
  have hw := w_pos_of_top h ht
  have hlen := len_U h ht
  have hlenw : Niceness.len b (S.U b D) ≤ S.pos t + w := by
    unfold Niceness.len; exact (Nat.digits_length_le_iff hb1 _).2 (U_lt h ht)
  have hL : (Nat.digits b (S.U b D)).count c + (if c = 0 then w - Niceness.len b A else 0)
      = ∑ i ∈ range (S.pos t + w), (if S.U b D / b ^ i % b = c then 1 else 0) := by
    rw [count_pos h.hb, card_filter]
    have : S.pos t + w = Niceness.len b (S.U b D) + (w - Niceness.len b A) := by omega
    rw [this, sum_range_add]
    congr 1
    have hz : ∀ x, S.U b D / b ^ (Niceness.len b (S.U b D) + x) = 0 := by
      intro x
      apply Nat.div_eq_of_lt
      calc S.U b D < b ^ Niceness.len b (S.U b D) := by
            unfold Niceness.len; exact Nat.lt_base_pow_length_digits hb1
        _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)
    simp only [hz, Nat.zero_mod]
    by_cases hc : c = 0
    · subst hc; simp
    · simp [hc, Ne.symm hc]
  rw [hL, sum_blocks h ht, sum_add_distrib, add_comm]
  congr 1
  · rw [← sum_erase univ (a := t) (f := fun k => ∑ i ∈ Ico (S.pos k + w) (S.nextPos k),
      (if S.U b D / b ^ i % b = c then 1 else 0)) (by simp [np_top ht])]
    apply sum_congr rfl
    intro k hk
    have hkt : k ≠ t := ne_of_mem_erase hk
    obtain ⟨m, hm1, hm2⟩ := np_spec h ht hkt
    have hge := np_ge h ht hkt
    have hdvd : P ∣ S.nextPos k - (S.pos k + w) := by
      rw [hm2]; exact Nat.dvd_sub (h.mulP m) (dvd_add (h.mulP k) h.hPw)
    unfold Sites.gap
    rw [show S.nextPos k - S.pos k - w = S.nextPos k - (S.pos k + w) by omega]
    rw [sum_Ico_eq_sum_range]
    have hrefl := sum_range_reflect (fun x => if S.U b D / b ^ (S.pos k + w + x) % b = c then 1 else 0)
      (S.nextPos k - (S.pos k + w))
    rw [← hrefl, ← per_sum h.hper _ _ c ((S.nextPos k - (S.pos k + w)) / P), Nat.div_mul_cancel hdvd]
    apply sum_congr rfl
    intro x hx
    simp only [mem_range] at hx
    rw [digit_gap h ht k hkt (by omega) (by omega)]
    rw [show S.nextPos k - 1 - (S.pos k + w + (S.nextPos k - (S.pos k + w) - 1 - x)) = x by omega]
  · apply sum_congr rfl
    intro k _
    rw [sum_Ico_eq_sum_range, show S.pos k + w - S.pos k = w by omega]
    unfold winVec; rw [card_filter]
    apply sum_congr rfl
    intro i hi
    simp only [mem_range] at hi
    rw [digit_win h ht k (by omega) (by omega), show S.pos k + i - S.pos k = i by omega]

/-- the period vector has total mass `P` -/
theorem sum_perVec (hb : 2 ≤ b) (hD : 1 ≤ D) {f : ℕ} (hf : f < D) (neg : Bool) :
    ∑ c ∈ range b, perVec b D P f neg c = P := by
  unfold perVec
  rw [← card_eq_sum_card_fiberwise (f := fun r => gdig b D (b ^ r * f % D) neg) (s := range P)]
  · simp
  · intro r _
    simp only [coe_range, Set.mem_Iio]
    exact gdig_lt hb (Nat.mod_lt _ (by omega)) neg

/-! #### Summation by parts (auxiliary) -/

namespace SitesAux

set_option linter.unusedSectionVars false

variable {t : ι} {A : ℕ}

theorem gapP (h : S.Ok b D P w) (ht : S.TopOk b D t A) {k : ι} (hk : k ≠ t) :
    (((S.gap k - w) / P : ℕ) : ℤ) * P = (S.nextPos k : ℤ) - S.pos k - w := by
  obtain ⟨m, hm1, hm2⟩ := np_spec h ht hk
  have hge := np_ge h ht hk
  have hdvd : P ∣ S.gap k - w := by
    unfold Sites.gap
    rw [show S.nextPos k - S.pos k - w = S.nextPos k - (S.pos k + w) by omega, hm2]
    rw [hm2] at hge
    exact Nat.dvd_sub (h.mulP m) (dvd_add (h.mulP k) h.hPw)
  have : (S.gap k - w) / P * P = S.gap k - w := Nat.div_mul_cancel hdvd
  have h2 : (((S.gap k - w) / P : ℕ) : ℤ) * P = ((S.gap k - w : ℕ) : ℤ) := by exact_mod_cast this
  rw [h2]
  unfold Sites.gap
  push_cast [show S.pos k ≤ S.nextPos k by omega, show w ≤ S.nextPos k - S.pos k by omega]
  ring

theorem GP (h : S.Ok b D P w) (ht : S.TopOk b D t A) (π : ι → ℕ) :
    ((∑ k ∈ univ.erase t, ((S.gap k - w) / P) * π k : ℕ) : ℤ) * P
      = ∑ k ∈ univ.erase t, ((S.nextPos k : ℤ) - S.pos k - w) * π k := by
  simp only [Nat.cast_sum, Nat.cast_mul]
  rw [sum_mul]
  apply sum_congr rfl
  intro k hk
  rw [← gapP h ht (ne_of_mem_erase hk)]
  ring

theorem atAbove_eq_insert (h : S.Ok b D P w) (k : ι) : S.atAbove k = insert k (S.above k) := by
  ext l
  simp only [Sites.atAbove, Sites.above, mem_filter, mem_univ, true_and, mem_insert]
  constructor
  · intro hl
    rcases lt_or_eq_of_le hl with h1 | h1
    · exact Or.inr h1
    · exact Or.inl (h.inj h1).symm
  · rintro (rfl | h1)
    · exact le_rfl
    · exact h1.le

theorem upGe_eq_up (h : S.Ok b D P w) (k : ι) (hk : (D : ℤ) ∣ S.num k) : S.upGe D k = S.up D k := by
  unfold Sites.upGe Sites.up
  rw [atAbove_eq_insert h, sum_insert (by simp [Sites.above])]
  obtain ⟨c, hc⟩ := hk
  rw [hc, add_comm, Int.add_mul_emod_self_left]

end SitesAux

/-- Corollary 1.3 in "moving" form (F5-D2): same index set, same numerators, same order, same top numerator;
the count changes by `Σ_k Δ(k) · (π below k − π above k)` (summation by parts).  A moved site whose numerator is
`≡ 0 (mod D)` and whose sign agrees with the inherited one below contributes nothing. -/
theorem count_move {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hnum : S'.num = S.num)
    (hord : ∀ k l, S.pos k < S.pos l ↔ S'.pos k < S'.pos l) (c : ℕ) :
    ((Nat.digits b (S'.U b D)).count c : ℤ) * P - (Nat.digits b (S.U b D)).count c * P
      = ∑ k, ((S'.pos k : ℤ) - S.pos k) *
          ((perVec b D P (S.upGe D k) (S.negLt b k) c : ℤ)
            - if k = t then 0 else (perVec b D P (S.up D k) (S.negLe b k) c : ℤ)) := by
  have hle : ∀ k l, S'.pos k ≤ S'.pos l ↔ S.pos k ≤ S.pos l := fun k l => by
    rw [← not_lt, ← not_lt, hord]
  have habove : ∀ k, S'.above k = S.above k := fun k => by
    ext l; simp only [Sites.above, mem_filter, mem_univ, true_and]; exact (hord k l).symm
  have hup : ∀ k, S'.up D k = S.up D k := fun k => by unfold Sites.up; rw [habove, hnum]
  have hneLe : ∀ k, S'.negLe b k = S.negLe b k := fun k => by
    apply Bool.eq_iff_iff.2
    rw [negLe_iff h', negLe_iff h, hnum]
    simp only [hle, ← hord]
  have hneLt : ∀ k, S'.negLt b k = S.negLt b k := fun k => by
    apply Bool.eq_iff_iff.2
    rw [negLt_iff h', negLt_iff h, hnum]
    simp only [← hord]
  have hF := count_formula h ht c
  have hF' := count_formula h' ht' c
  simp only [hup, hneLe, hneLt, hnum] at hF'
  set πp : ι → ℕ := fun k => perVec b D P (S.up D k) (S.negLe b k) c with hπp
  set πm : ι → ℕ := fun k => perVec b D P (S.upGe D k) (S.negLt b k) c with hπm
  generalize hG : ∑ k ∈ univ.erase t, ((S.gap k - w) / P) * πp k = G at hF
  generalize hG' : ∑ k ∈ univ.erase t, ((S'.gap k - w) / P) * πp k = G' at hF'
  generalize ∑ k, winVec b D w (S.up D k) (S.num k) (S.negLt b k) c = W at hF hF'
  have hGP := GP h ht πp
  have hGP' := GP h' ht' πp
  rw [hG] at hGP
  rw [hG'] at hGP'
  have e1 : ((Nat.digits b (S'.U b D)).count c : ℤ) * P - (Nat.digits b (S.U b D)).count c * P
      = (G' : ℤ) * P - (G : ℤ) * P := by
    have e1 := congrArg (Nat.cast : ℕ → ℤ) hF
    have e2 := congrArg (Nat.cast : ℕ → ℤ) hF'
    push_cast at e1 e2
    rw [← sub_mul, ← sub_mul]
    congr 1
    linarith
  rw [e1, hGP, hGP', ← sum_sub_distrib]
  -- the successor of a site
  have hsc : ∀ k, k ≠ t → ∃ m, S.pos k < S.pos m ∧ S.nextPos k = S.pos m :=
    fun k hk => np_spec h ht hk
  choose sc hsc1 hsc2 using hsc
  have hnp' : ∀ k (hk : k ≠ t), S'.nextPos k = S'.pos (sc k hk) := by
    intro k hk
    obtain ⟨m', hm'1, hm'2⟩ := np_spec h' ht' hk
    have h1 : S'.nextPos k ≤ S'.pos (sc k hk) := np_le ((hord k _).1 (hsc1 k hk))
    have h2 : S'.pos (sc k hk) ≤ S'.pos m' := by
      rw [hle, ← hsc2]; exact np_le ((hord k m').2 hm'1)
    omega
  have hπ : ∀ k (hk : k ≠ t), πp k = πm (sc k hk) := by
    intro k hk
    have hset1 : S.above k = S.atAbove (sc k hk) := by
      ext l
      simp only [Sites.above, Sites.atAbove, mem_filter, mem_univ, true_and]
      constructor
      · intro hl; rw [← hsc2]; exact np_le hl
      · intro hl; exact lt_of_lt_of_le (hsc1 k hk) hl
    have hset2 : univ.filter (fun l => S.pos l ≤ S.pos k)
        = univ.filter (fun l => S.pos l < S.pos (sc k hk)) := by
      ext l
      simp only [mem_filter, mem_univ, true_and]
      constructor
      · intro hl; exact lt_of_le_of_lt hl (hsc1 k hk)
      · intro hl
        by_contra hc
        have := np_le (not_le.1 hc)
        rw [hsc2 k hk] at this; omega
    simp only [hπp, hπm]
    unfold Sites.up Sites.upGe Sites.negLe Sites.negLt
    rw [hset1, hset2]
  -- the bottom site
  obtain ⟨z, hz⟩ := h.zero
  have hz' : S'.pos z = 0 := by
    obtain ⟨z', hz'⟩ := h'.zero
    by_contra hc
    have := (hord z' z).2 (by omega)
    omega
  have hdel : ∀ k (hk : k ≠ t), ((S'.nextPos k : ℤ) - S'.pos k - w) - ((S.nextPos k : ℤ) - S.pos k - w)
      = ((S'.pos (sc k hk) : ℤ) - S.pos (sc k hk)) - ((S'.pos k : ℤ) - S.pos k) := by
    intro k hk; rw [hnp' k hk, hsc2 k hk]; ring
  have hsplit : ∑ k ∈ univ.erase t, ((((S'.nextPos k : ℤ) - S'.pos k - w) * πp k)
        - (((S.nextPos k : ℤ) - S.pos k - w) * πp k))
      = ∑ k ∈ (univ.erase t).attach, ((S'.pos (sc k.1 (ne_of_mem_erase k.2)) : ℤ)
          - S.pos (sc k.1 (ne_of_mem_erase k.2))) * πm (sc k.1 (ne_of_mem_erase k.2))
        - ∑ k ∈ univ.erase t, ((S'.pos k : ℤ) - S.pos k) * πp k := by
    rw [← sum_attach (univ.erase t), ← sum_attach (univ.erase t)
      (fun k => ((S'.pos k : ℤ) - S.pos k) * πp k), ← sum_sub_distrib]
    apply sum_congr rfl
    intro k _
    rw [← sub_mul, hdel k.1 (ne_of_mem_erase k.2), hπ k.1 (ne_of_mem_erase k.2)]
    ring
  rw [hsplit]
  have hbij : ∑ k ∈ (univ.erase t).attach, ((S'.pos (sc k.1 (ne_of_mem_erase k.2)) : ℤ)
          - S.pos (sc k.1 (ne_of_mem_erase k.2))) * πm (sc k.1 (ne_of_mem_erase k.2))
      = ∑ j ∈ univ.erase z, ((S'.pos j : ℤ) - S.pos j) * πm j := by
    apply sum_bij (fun k _ => sc k.1 (ne_of_mem_erase k.2))
    · intro k _
      simp only [mem_erase, mem_univ, and_true]
      intro hc
      have := hsc1 k.1 (ne_of_mem_erase k.2)
      rw [hc] at this; omega
    · intro k1 _ k2 _ he
      apply Subtype.ext
      have a1 := hsc1 k1.1 (ne_of_mem_erase k1.2)
      have a2 := hsc1 k2.1 (ne_of_mem_erase k2.2)
      have b1 := hsc2 k1.1 (ne_of_mem_erase k1.2)
      have b2 := hsc2 k2.1 (ne_of_mem_erase k2.2)
      rw [he] at a1 b1
      apply h.inj
      rcases lt_trichotomy (S.pos k1.1) (S.pos k2.1) with c1 | c1 | c1
      · have := np_le c1; omega
      · exact c1
      · have := np_le c1; omega
    · intro j hj
      have hjz : j ≠ z := ne_of_mem_erase hj
      have hj0 : 0 < S.pos j := by
        rcases Nat.eq_zero_or_pos (S.pos j) with e | e
        · exact absurd (h.inj (e.trans hz.symm)) hjz
        · exact e
      have hne : (univ.filter (fun l => S.pos l < S.pos j)).Nonempty := ⟨z, by simp [hz, hj0]⟩
      obtain ⟨k, hk, hmax⟩ := Finset.exists_max_image _ S.pos hne
      simp only [mem_filter, mem_univ, true_and] at hk hmax
      have hkt : k ≠ t := by
        rintro rfl; have := ht.isTop j; omega
      refine ⟨⟨k, mem_erase.2 ⟨hkt, mem_univ _⟩⟩, mem_attach _ _, ?_⟩
      simp only
      apply h.inj
      have a1 := hsc1 k hkt
      have b1 := hsc2 k hkt
      have c1 := np_le hk
      rcases lt_or_eq_of_le (show S.pos (sc k hkt) ≤ S.pos j by omega) with d | d
      · have := hmax _ d; omega
      · exact d
    · intro k _; rfl
  rw [hbij, sum_erase univ (f := fun j => ((S'.pos j : ℤ) - S.pos j) * (πm j : ℤ)) (a := z)
    (by simp [hz, hz'])]
  simp only [hπp, hπm, mul_sub, sum_sub_distrib]
  congr 1
  rw [← sum_erase univ (a := t) (f := fun k => ((S'.pos k : ℤ) - S.pos k)
    * (if k = t then (0 : ℤ) else (perVec b D P (S.up D k) (S.negLe b k) c : ℤ))) (by simp)]
  apply sum_congr rfl
  intro k hk
  rw [if_neg (ne_of_mem_erase hk)]

/-- the criterion used for the switches (Lemma 6.6) -/
theorem count_move_zero {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hnum : S'.num = S.num)
    (hord : ∀ k l, S.pos k < S.pos l ↔ S'.pos k < S'.pos l)
    (hmove : ∀ k, S'.pos k ≠ S.pos k → k ≠ t ∧ (D : ℤ) ∣ S.num k ∧ S.negLt b k = S.negLe b k) :
    ∀ c, (Nat.digits b (S'.U b D)).count c = (Nat.digits b (S.U b D)).count c := by
  intro c
  have hm := count_move h h' ht ht' hnum hord c
  have hzero : ∑ k, ((S'.pos k : ℤ) - S.pos k) *
          ((perVec b D P (S.upGe D k) (S.negLt b k) c : ℤ)
            - if k = t then 0 else (perVec b D P (S.up D k) (S.negLe b k) c : ℤ)) = 0 := by
    apply sum_eq_zero
    intro k _
    by_cases hk : S'.pos k = S.pos k
    · rw [hk, sub_self, zero_mul]
    · obtain ⟨hkt, hdvd, hsg⟩ := hmove k hk
      rw [if_neg hkt, upGe_eq_up h k hdvd, hsg, sub_self, mul_zero]
  rw [hzero, ← sub_mul] at hm
  have hP : (P : ℤ) ≠ 0 := by exact_mod_cast (show P ≠ 0 by have := h.hP; omega)
  have := (mul_eq_zero.1 hm).resolve_right hP
  exact_mod_cast (sub_eq_zero.1 this)

/-- change of one numerator by a multiple of `D`, keeping its sign (the merged site of a switch) -/
theorem count_recoef {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hpos : S'.pos = S.pos) (k₀ : ι) (hk₀ : k₀ ≠ t)
    (hother : ∀ k, k ≠ k₀ → S'.num k = S.num k) (hmod : (D : ℤ) ∣ S'.num k₀ - S.num k₀)
    (hsgn0 : 0 < S.num k₀) (hsgn1 : 0 < S'.num k₀) (c : ℕ) :
    ((Nat.digits b (S'.U b D)).count c : ℤ) - (Nat.digits b (S.U b D)).count c
      = (winVec b D w (S.up D k₀) (S'.num k₀) (S.negLt b k₀) c : ℤ)
        - winVec b D w (S.up D k₀) (S.num k₀) (S.negLt b k₀) c := by
  have hdiff : ∀ l, (D : ℤ) ∣ S'.num l - S.num l := by
    intro l
    by_cases hl : l = k₀
    · rw [hl]; exact hmod
    · rw [hother l hl, sub_self]; exact dvd_zero _
  have hneg : ∀ l, S'.num l < 0 ↔ S.num l < 0 := by
    intro l
    by_cases hl : l = k₀
    · rw [hl]; constructor <;> intro hc <;> linarith
    · rw [hother l hl]
  have hz : ∀ l, S'.num l = 0 ↔ S.num l = 0 := by
    intro l
    by_cases hl : l = k₀
    · rw [hl]; constructor <;> intro hc <;> linarith
    · rw [hother l hl]
  have hup : ∀ k, S'.up D k = S.up D k := by
    intro k
    unfold Sites.up Sites.above
    rw [hpos]
    congr 1
    apply Int.ModEq.eq
    apply Int.modEq_iff_dvd.2
    rw [← sum_sub_distrib]
    exact dvd_sum (fun l _ => dvd_sub_comm.1 (hdiff l))
  have hneLe : ∀ k, S'.negLe b k = S.negLe b k := fun k => by
    apply Bool.eq_iff_iff.2
    rw [negLe_iff h', negLe_iff h, hpos]
    simp only [hneg, hz]
  have hneLt : ∀ k, S'.negLt b k = S.negLt b k := fun k => by
    apply Bool.eq_iff_iff.2
    rw [negLt_iff h', negLt_iff h, hpos]
    simp only [hneg, hz]
  have hgap : ∀ k, S'.gap k = S.gap k := by
    intro k
    simp only [Sites.gap, Sites.nextPos, Sites.above, hpos]
    rfl
  have hF := count_formula h ht c
  have hF' := count_formula h' ht' c
  simp only [hup, hneLe, hneLt, hgap] at hF'
  generalize ∑ k ∈ univ.erase t, ((S.gap k - w) / P) * perVec b D P (S.up D k) (S.negLe b k) c = G
    at hF hF'
  have e1 := congrArg (Nat.cast : ℕ → ℤ) hF
  have e2 := congrArg (Nat.cast : ℕ → ℤ) hF'
  push_cast at e1 e2
  have hW : ∑ k, (winVec b D w (S.up D k) (S'.num k) (S.negLt b k) c : ℤ)
      - ∑ k, (winVec b D w (S.up D k) (S.num k) (S.negLt b k) c : ℤ)
      = (winVec b D w (S.up D k₀) (S'.num k₀) (S.negLt b k₀) c : ℤ)
        - winVec b D w (S.up D k₀) (S.num k₀) (S.negLt b k₀) c := by
    rw [← sum_sub_distrib]
    rw [sum_eq_single k₀]
    · intro k _ hk; rw [hother k hk, sub_self]
    · intro hk; exact absurd (mem_univ k₀) hk
  linarith

end lemmas

end Conj5
