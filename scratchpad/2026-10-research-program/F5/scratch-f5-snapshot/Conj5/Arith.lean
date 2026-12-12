import Conj5.Sites

/-!
# Arithmetic of the base (BLUEPRINT-F5 §4.2, module `Arith`; PROOF §2.0–2.2, 2.7–2.9)

`p = b − 1`, `d = p` (p odd) or `2p` (p even), `P = d³`.  The lattice `Λ` and its generators `d_c`; the
collision integers `K^al_c`, `K^sep_c` (F5-D7: `h` is *a* multiple of `P` with `b^h > 6X`, not the least one).
-/

namespace Conj5

open Finset

/-- `d` of Notation 2.0 -/
def dd (b : ℕ) : ℕ := if (b - 1) % 2 = 1 then b - 1 else 2 * (b - 1)

/-- `P = d³` -/
def PP (b : ℕ) : ℕ := dd b ^ 3

/-- `2p/d ∈ {2, 1}` -/
def twoP (b : ℕ) : ℕ := 2 * (b - 1) / dd b

/-- `υ`: the inverse of `2p/d` modulo `p` -/
def ups (b : ℕ) : ℕ := if (b - 1) % 2 = 1 then b / 2 else 1

theorem dd_pos {b : ℕ} (hb : 3 ≤ b) : 1 ≤ dd b := by
  unfold dd; split_ifs <;> omega

theorem dd_coprime {b : ℕ} (hb : 3 ≤ b) : Nat.Coprime (dd b) b := by
  sorry

theorem twoP_mul_ups {b : ℕ} (hb : 3 ≤ b) : twoP b * ups b % (b - 1) = 1 % (b - 1) := by
  sorry

theorem p_dvd_dd (b : ℕ) : (b - 1) ∣ dd b := by
  unfold dd; split_ifs
  · exact dvd_refl _
  · exact Dvd.intro_left 2 rfl

/-- Lemma 2.1: `b^P ≡ 1 (mod d³)` -/
theorem pow_PP_mod {b : ℕ} (hb : 3 ≤ b) : b ^ PP b % dd b ^ 3 = 1 % dd b ^ 3 := by
  sorry

/-- `b^P ≡ 1` modulo `d²` and `d` as well -/
theorem pow_PP_mod_dvd {b D : ℕ} (hb : 3 ≤ b) (hD : D ∣ dd b ^ 3) : b ^ PP b % D = 1 % D := by
  sorry

/-- scaling of the period vector: `π(e·f / (e·D)) = π(f / D)` -/
theorem perVec_scale {b D P e f : ℕ} (he : 1 ≤ e) (neg : Bool) (c : ℕ) :
    perVec b (e * D) P (e * f) neg c = perVec b D P f neg c := by
  sorry

/-- Lemma 2.2 (constant digits): the fraction `a/p` (`1 ≤ a ≤ p − 1`) shows the digit `a` in every position;
here written with denominator `d²` (`f = a·d²/p`) -/
theorem perVec_const {b a : ℕ} (hb : 3 ≤ b) (ha1 : 1 ≤ a) (ha2 : a ≤ b - 2) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b (dd b ^ 2) P (a * (dd b ^ 2 / (b - 1))) neg c = if c = a then P else 0 := by
  sorry

/-- Lemma 2.2, the zero fraction: digit `0` (sign `+`) or `p` (sign `−`) -/
theorem perVec_zero {b D : ℕ} (hb : 3 ≤ b) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b D P 0 neg c = if c = (if neg then b - 1 else 0) then P else 0 := by
  sorry

/-! ### The lattice (Lemma 2.7) -/

/-- the generators `d_c` (`1 ≤ c ≤ p`) as functions of the digit -/
def dvec (b c : ℕ) (x : ℕ) : ℤ :=
  if c + 1 < b then
    (if x = c + 1 then 1 else 0) - (if x = c then 1 else 0) - (if x = 1 then 1 else 0) + (if x = 0 then 1 else 0)
  else
    2 * (if x = 0 then 1 else 0) - (if x = b - 1 then 1 else 0) - (if x = 1 then 1 else 0)
      + (if x = b - 5 then 1 else 0) - (if x = b - 6 then 1 else 0)

/-- `Λ`: coordinate sum `0` and first moment `≡ 0 (mod p)` -/
def InLam (b : ℕ) (v : ℕ → ℤ) : Prop :=
  ∑ c ∈ range b, v c = 0 ∧ ((b : ℤ) - 1) ∣ ∑ c ∈ range b, (c : ℤ) * v c

theorem dvec_mem {b c : ℕ} (hb : 7 ≤ b) (hc1 : 1 ≤ c) (hc2 : c ≤ b - 1) : InLam b (dvec b c) := by
  sorry

/-- Lemma 2.7: `Λ = ⟨d_1, …, d_p⟩` with the coefficient bound `(p+1)(p+2)·max|v|` -/
theorem lam_decomp {b : ℕ} (hb : 7 ≤ b) {v : ℕ → ℤ} (hv : InLam b v) {M : ℤ}
    (hM : ∀ c < b, |v c| ≤ M) :
    ∃ a : ℕ → ℤ, (∀ c ∈ Icc 1 (b - 1), |a c| ≤ (b : ℤ) * (b + 1) * M) ∧
      ∀ x < b, v x = ∑ c ∈ Icc 1 (b - 1), a c * dvec b c x := by
  sorry

/-! ### Collision integers (Definition 2.8, Lemma 2.9) -/

/-- `L₀ = d² · [p² · (d²)⁻¹]_{b²}` -/
def L0 (b : ℕ) : ℕ :=
  dd b ^ 2 * (((b - 1 : ℕ) : ZMod (b ^ 2)) ^ 2 * ((dd b ^ 2 : ℕ) : ZMod (b ^ 2))⁻¹).val

/-- `X = L₀³` -/
def XX (b : ℕ) : ℕ := L0 b ^ 3

/-- `h`: a positive multiple of `P` with `b^h > 6X` (F5-D7) -/
def hh (b : ℕ) : ℕ := PP b * (Nat.log b (6 * XX b) + 1)

/-- `a_c = ⌈c b^h / (6X)⌉` -/
def aC (b c : ℕ) : ℕ := (c * b ^ hh b + 6 * XX b - 1) / (6 * XX b)

/-- `r_c = 6X a_c − c b^h` -/
def rC (b c : ℕ) : ℕ := 6 * XX b * aC b c - c * b ^ hh b

def Kal (b c : ℕ) : ℕ := (XX b + c) * b ^ hh b + rC b c

def Ksep (b c : ℕ) : ℕ := XX b * b ^ (hh b + 3 * PP b) + c * b ^ hh b + rC b c

theorem L0_props {b : ℕ} (hb : 7 ≤ b) :
    dd b ^ 2 ∣ L0 b ∧ L0 b % b ^ 2 = (b - 1) ^ 2 % b ^ 2 ∧ 1 ≤ L0 b ∧ L0 b ≤ dd b ^ 2 * b ^ 2 := by
  sorry

theorem hh_props {b : ℕ} (hb : 7 ≤ b) : PP b ∣ hh b ∧ 1 ≤ hh b ∧ 6 * XX b < b ^ hh b := by
  sorry

theorem rC_lt {b c : ℕ} (hb : 7 ≤ b) : rC b c < 6 * XX b ∧ 6 * XX b * aC b c = c * b ^ hh b + rC b c := by
  sorry

/-- a window with zero upper fraction and a positive integer coefficient shows its digits padded with zeros
(Remark 1.5) -/
theorem winVec_int {b D w K : ℕ} (hb : 2 ≤ b) (hD : 1 ≤ D) (hK : K < b ^ w) (c : ℕ) :
    winVec b D w 0 ((D : ℤ) * K) false c
      = (Nat.digits b K).count c + (if c = 0 then w - Niceness.len b K else 0) := by
  sorry

/-- **Lemma 2.9 (collision)**: aligned minus separated is `d_c` -/
theorem collision {b c D w : ℕ} (hb : 7 ≤ b) (hc1 : 1 ≤ c) (hc2 : c ≤ b - 1) (hD : 1 ≤ D)
    (hw : Ksep b c < b ^ w) (x : ℕ) :
    (winVec b D w 0 ((D : ℤ) * Kal b c) false x : ℤ) - winVec b D w 0 ((D : ℤ) * Ksep b c) false x
      = dvec b c x := by
  sorry

theorem Kal_lt_Ksep {b c : ℕ} (hb : 7 ≤ b) : Kal b c < Ksep b c ∧ 0 < Kal b c := by
  sorry

end Conj5
