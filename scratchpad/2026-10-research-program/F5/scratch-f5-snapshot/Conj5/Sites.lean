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

/-- (1.2) dominance: the inherited sign is the sign of the highest non-zero site at or below `k`
(`+` if there is none) -/
theorem negLe_iff (h : S.Ok b D P w) (k : ι) :
    S.negLe b k = true ↔ ∃ l, S.pos l ≤ S.pos k ∧ S.num l < 0 ∧
      ∀ l', S.pos l < S.pos l' → S.pos l' ≤ S.pos k → S.num l' = 0 := by
  sorry

theorem negLt_iff (h : S.Ok b D P w) (k : ι) :
    S.negLt b k = true ↔ ∃ l, S.pos l < S.pos k ∧ S.num l < 0 ∧
      ∀ l', S.pos l < S.pos l' → S.pos l' < S.pos k → S.num l' = 0 := by
  sorry

/-- Lemma 1.1 (a) (gap digits): a position `i` with `pos k + w ≤ i < nextPos k` shows
`gdig (b ^ (nextPos k - 1 - i) · F_k)` -/
theorem digit_gap (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (k : ι) (hk : k ≠ t) {i : ℕ}
    (hi1 : S.pos k + w ≤ i) (hi2 : i < S.nextPos k) :
    S.U b D / b ^ i % b = gdig b D (b ^ (S.nextPos k - 1 - i) * S.up D k % D) (S.negLe b k) := by
  sorry

/-- Lemma 1.1 (b) (window digits) -/
theorem digit_win (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (k : ι) {i : ℕ}
    (hi1 : S.pos k ≤ i) (hi2 : i < S.pos k + w) :
    S.U b D / b ^ i % b = winDig b D w (S.up D k) (S.num k) (S.negLt b k) (i - S.pos k) := by
  sorry

/-- Lemma 1.2: the length -/
theorem len_U (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) :
    Niceness.len b (S.U b D) = S.pos t + Niceness.len b A := by
  sorry

/-- **Lemma 1.2 (count formula)**, with zero sites allowed (F5-D1) -/
theorem count_formula (h : S.Ok b D P w) {t : ι} {A : ℕ} (ht : S.TopOk b D t A) (c : ℕ) :
    (Nat.digits b (S.U b D)).count c + (if c = 0 then w - Niceness.len b A else 0)
      = ∑ k ∈ univ.erase t, ((S.gap k - w) / P) * perVec b D P (S.up D k) (S.negLe b k) c
        + ∑ k, winVec b D w (S.up D k) (S.num k) (S.negLt b k) c := by
  sorry

/-- the period vector has total mass `P` -/
theorem sum_perVec (hb : 2 ≤ b) (hD : 1 ≤ D) {f : ℕ} (hf : f < D) (neg : Bool) :
    ∑ c ∈ range b, perVec b D P f neg c = P := by
  sorry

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
  sorry

/-- the criterion used for the switches (Lemma 6.6) -/
theorem count_move_zero {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hnum : S'.num = S.num)
    (hord : ∀ k l, S.pos k < S.pos l ↔ S'.pos k < S'.pos l)
    (hmove : ∀ k, S'.pos k ≠ S.pos k → k ≠ t ∧ (D : ℤ) ∣ S.num k ∧ S.negLt b k = S.negLe b k) :
    ∀ c, (Nat.digits b (S'.U b D)).count c = (Nat.digits b (S.U b D)).count c := by
  sorry

/-- change of one numerator by a multiple of `D`, keeping its sign (the merged site of a switch) -/
theorem count_recoef {S S' : Sites ι} (h : S.Ok b D P w) (h' : S'.Ok b D P w) {t : ι} {A : ℕ}
    (ht : S.TopOk b D t A) (ht' : S'.TopOk b D t A) (hpos : S'.pos = S.pos) (k₀ : ι) (hk₀ : k₀ ≠ t)
    (hother : ∀ k, k ≠ k₀ → S'.num k = S.num k) (hmod : (D : ℤ) ∣ S'.num k₀ - S.num k₀)
    (hsgn0 : 0 < S.num k₀) (hsgn1 : 0 < S'.num k₀) (c : ℕ) :
    ((Nat.digits b (S'.U b D)).count c : ℤ) - (Nat.digits b (S.U b D)).count c
      = (winVec b D w (S.up D k₀) (S'.num k₀) (S.negLt b k₀) c : ℤ)
        - winVec b D w (S.up D k₀) (S.num k₀) (S.negLt b k₀) c := by
  sorry

end lemmas

end Conj5
