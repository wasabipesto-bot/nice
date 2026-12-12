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
  obtain ⟨p, rfl⟩ : ∃ p, b = p + 1 := ⟨b - 1, by omega⟩
  have hp : p + 1 - 1 = p := by omega
  have h1 : Nat.Coprime p (p + 1) := by simp
  unfold dd; rw [hp]; split_ifs with h
  · exact h1
  · refine Nat.Coprime.mul_left ?_ h1
    rw [Nat.coprime_two_left]; exact Nat.odd_iff.mpr (by omega)

theorem twoP_mul_ups {b : ℕ} (hb : 3 ≤ b) : twoP b * ups b % (b - 1) = 1 % (b - 1) := by
  obtain ⟨p, rfl⟩ : ∃ p, b = p + 1 := ⟨b - 1, by omega⟩
  have hp : p + 1 - 1 = p := by omega
  unfold twoP ups dd; rw [hp]; split_ifs with h
  · have h2 : 2 * p / p = 2 := Nat.mul_div_cancel _ (by omega)
    rw [h2]
    have : 2 * ((p + 1) / 2) = p + 1 := by omega
    rw [this]; exact Nat.add_mod_left p 1
  · have h2 : 2 * p / (2 * p) = 1 := Nat.div_self (by omega)
    rw [h2]

theorem p_dvd_dd (b : ℕ) : (b - 1) ∣ dd b := by
  unfold dd; split_ifs
  · exact dvd_refl _
  · exact Dvd.intro_left 2 rfl

/-- Lemma 2.1: `b^P ≡ 1 (mod d³)` -/
theorem pow_PP_mod {b : ℕ} (hb : 3 ≤ b) : b ^ PP b % dd b ^ 3 = 1 % dd b ^ 3 := by
  have key : ∃ y e : ℕ, b ^ PP b = (y ^ (dd b ^ 2)) ^ e ∧ ((dd b : ℕ) : ℤ) ∣ (y : ℤ) - 1 := by
    obtain ⟨p, rfl⟩ : ∃ p, b = p + 1 := ⟨b - 1, by omega⟩
    have hp : p + 1 - 1 = p := by omega
    unfold PP dd; rw [hp]; split_ifs with h
    · refine ⟨p + 1, p, ?_, ?_⟩
      · rw [← pow_mul]; ring_nf
      · push_cast; simp
    · obtain ⟨m, rfl⟩ : ∃ m, p = 2 * m := ⟨p / 2, by omega⟩
      refine ⟨(2 * m + 1) ^ 2, 2 * m, ?_, ?_⟩
      · rw [← pow_mul, ← pow_mul]; ring_nf
      · push_cast; exact ⟨m + 1, by ring⟩
  obtain ⟨y, e, he, hy⟩ := key
  have h3 := dvd_sub_pow_of_dvd_sub hy 2
  rw [one_pow] at h3
  have h4 : ((dd b : ℤ) ^ 3) ∣ ((y : ℤ) ^ dd b ^ 2) ^ e - 1 := by
    refine dvd_trans h3 ?_
    simpa using sub_dvd_pow_sub_pow ((y : ℤ) ^ dd b ^ 2) 1 e
  rw [he]
  refine (Nat.modEq_iff_dvd.mpr ?_).symm
  push_cast; exact h4

/-- `b^P ≡ 1` modulo `d²` and `d` as well -/
theorem pow_PP_mod_dvd {b D : ℕ} (hb : 3 ≤ b) (hD : D ∣ dd b ^ 3) : b ^ PP b % D = 1 % D :=
  Nat.ModEq.of_dvd hD (pow_PP_mod hb)

/-- scaling of the period vector: `π(e·f / (e·D)) = π(f / D)` -/
theorem perVec_scale {b D P e f : ℕ} (he : 1 ≤ e) (neg : Bool) (c : ℕ) :
    perVec b (e * D) P (e * f) neg c = perVec b D P f neg c := by
  unfold perVec
  congr 1
  apply Finset.filter_congr
  intro r _
  rw [show b ^ r * (e * f) = e * (b ^ r * f) by ring, Nat.mul_mod_mul_left]
  unfold gdig
  have he0 : e ≠ 0 := by omega
  by_cases hz : b ^ r * f % D = 0
  · simp [hz]
  · rw [if_neg (by simp [he0, hz]), if_neg hz,
      show b * (e * (b ^ r * f % D)) = e * (b * (b ^ r * f % D)) by ring,
      Nat.mul_div_mul_left _ _ (by omega)]

/-- Lemma 2.2 (constant digits): the fraction `a/p` (`1 ≤ a ≤ p − 1`) shows the digit `a` in every position;
here written with denominator `d²` (`f = a·d²/p`) -/
theorem perVec_const {b a : ℕ} (hb : 3 ≤ b) (ha1 : 1 ≤ a) (ha2 : a ≤ b - 2) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b (dd b ^ 2) P (a * (dd b ^ 2 / (b - 1))) neg c = if c = a then P else 0 := by
  have hdvd : (b - 1) ∣ dd b ^ 2 := dvd_pow (p_dvd_dd b) (by norm_num)
  have hg : 1 ≤ dd b ^ 2 / (b - 1) :=
    Nat.div_pos (Nat.le_of_dvd (pow_pos (dd_pos hb) 2) hdvd) (by omega)
  have hD : dd b ^ 2 = dd b ^ 2 / (b - 1) * (b - 1) := (Nat.div_mul_cancel hdvd).symm
  rw [hD, Nat.mul_div_cancel _ (by omega : 0 < b - 1), mul_comm a, perVec_scale hg]
  have hb1 : b % (b - 1) = 1 := by
    obtain ⟨p, rfl⟩ : ∃ p, b = p + 1 := ⟨b - 1, by omega⟩
    simp only [Nat.add_sub_cancel]; rw [Nat.add_mod_left]; exact Nat.mod_eq_of_lt (by omega)
  have hdig : ∀ r, gdig b (b - 1) (b ^ r * a % (b - 1)) neg = a := by
    intro r
    have h1 : b ^ r * a % (b - 1) = a := by
      rw [Nat.mul_mod, Nat.pow_mod, hb1, one_pow, Nat.mod_eq_of_lt (by omega : 1 < b - 1), one_mul,
        Nat.mod_mod, Nat.mod_eq_of_lt (by omega : a < b - 1)]
    rw [h1]; unfold gdig
    rw [if_neg (by omega)]
    have : b * a = a + (b - 1) * a := by
      obtain ⟨p, rfl⟩ : ∃ p, b = p + 1 := ⟨b - 1, by omega⟩
      simp only [Nat.add_sub_cancel]; ring
    rw [this, Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega)]; simp
  unfold perVec
  simp only [hdig]
  by_cases h : c = a
  · subst h; simp
  · rw [if_neg h, Finset.filter_false_of_mem (fun r _ => by omega)]; simp

/-- Lemma 2.2, the zero fraction: digit `0` (sign `+`) or `p` (sign `−`) -/
theorem perVec_zero {b D : ℕ} (hb : 3 ≤ b) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b D P 0 neg c = if c = (if neg then b - 1 else 0) then P else 0 := by
  unfold perVec gdig
  by_cases h : c = (if neg then b - 1 else 0)
  · rw [if_pos h, Finset.filter_true_of_mem (fun r _ => by simp [h])]; simp
  · rw [if_neg h, Finset.filter_false_of_mem (fun r _ => by simp; intro h'; exact h (by rw [← h'])) ]
    simp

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
  unfold InLam dvec
  by_cases h : c + 1 < b
  · simp only [if_pos h]
    simp [Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_add, mul_sub, h, Finset.mem_range,
      show c < b by omega, show 1 < b by omega, show 0 < b by omega]
  · simp only [if_neg h]
    simp [Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_add, mul_sub, Finset.mem_range,
      show b - 1 < b by omega, show 1 < b by omega, show 0 < b by omega, show b - 5 < b by omega,
      show b - 6 < b by omega]
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; exact ⟨-1, by ring⟩

namespace Arith

theorem dvec_mom {b c : ℕ} (hb : 7 ≤ b) (_hc2 : c ≤ b - 1) :
    ∑ x ∈ range b, (x : ℤ) * dvec b c x = if c + 1 < b then 0 else -((b : ℤ) - 1) := by
  unfold dvec
  by_cases h : c + 1 < b
  · simp only [if_pos h]
    simp [Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_add, mul_sub, h, Finset.mem_range,
      show c < b by omega, show 1 < b by omega, show 0 < b by omega]
  · simp only [if_neg h]
    simp [Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_add, mul_sub, Finset.mem_range,
      show b - 1 < b by omega, show 1 < b by omega, show 0 < b by omega, show b - 5 < b by omega,
      show b - 6 < b by omega]
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; ring

theorem dvec_abs {b : ℕ} (hb : 7 ≤ b) (x : ℕ) : |dvec b (b - 1) x| ≤ 2 := by
  unfold dvec
  rw [if_neg (by omega)]
  split_ifs <;> norm_num <;> omega

theorem dvec_low {b c x : ℕ} (hc : c + 1 < b) (hx : 2 ≤ x) :
    dvec b c x = (if x = c + 1 then 1 else 0) - (if x = c then 1 else 0) := by
  unfold dvec
  rw [if_pos hc, if_neg (by omega : x ≠ 1), if_neg (by omega : x ≠ 0)]; ring

end Arith

/-- Lemma 2.7: `Λ = ⟨d_1, …, d_p⟩` with the coefficient bound `(p+1)(p+2)·max|v|` -/
theorem lam_decomp {b : ℕ} (hb : 7 ≤ b) {v : ℕ → ℤ} (hv : InLam b v) {M : ℤ}
    (hM : ∀ c < b, |v c| ≤ M) :
    ∃ a : ℕ → ℤ, (∀ c ∈ Icc 1 (b - 1), |a c| ≤ (b : ℤ) * (b + 1) * M) ∧
      ∀ x < b, v x = ∑ c ∈ Icc 1 (b - 1), a c * dvec b c x := by
  obtain ⟨hsum, k, hk⟩ := hv
  have hM0 : 0 ≤ M := le_trans (abs_nonneg _) (hM 0 (by omega))
  set ap : ℤ := -k with hap
  set v' : ℕ → ℤ := fun x => v x - ap * dvec b (b - 1) x with hv'
  set A : ℕ → ℤ := fun i => -∑ c ∈ range (i + 1), v' c with hA
  -- bounds
  have hb1 : (1 : ℤ) ≤ (b : ℤ) - 1 := by
    have : (7 : ℤ) ≤ b := by exact_mod_cast hb
    linarith
  have hk2 : 2 * |k| ≤ (b : ℤ) * M := by
    have h1 : |∑ c ∈ range b, (c : ℤ) * v c| ≤ ∑ c ∈ range b, (c : ℤ) * M := by
      refine le_trans (Finset.abs_sum_le_sum_abs _ _) (Finset.sum_le_sum (fun c hc => ?_))
      rw [abs_mul, Nat.abs_cast]
      exact mul_le_mul_of_nonneg_left (hM c (Finset.mem_range.mp hc)) (by positivity)
    have h2 : (∑ c ∈ range b, (c : ℤ)) * 2 = (b : ℤ) * ((b : ℤ) - 1) := by
      have := Finset.sum_range_id_mul_two b
      have h' : ((∑ i ∈ range b, i : ℕ) : ℤ) * 2 = ((b * (b - 1) : ℕ) : ℤ) := by exact_mod_cast this
      push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at h'
      exact h'
    rw [← Finset.sum_mul, hk, abs_mul, abs_of_pos (by linarith : (0 : ℤ) < (b : ℤ) - 1)] at h1
    nlinarith
  have hv'b : ∀ x < b, |v' x| ≤ ((b : ℤ) + 1) * M := by
    intro x hx
    have h1 := hM x hx
    have h2 := Arith.dvec_abs hb x
    have h3 : |ap * dvec b (b - 1) x| ≤ |k| * 2 := by
      rw [abs_mul, hap, abs_neg]; exact mul_le_mul_of_nonneg_left h2 (abs_nonneg _)
    calc |v' x| ≤ |v x| + |ap * dvec b (b - 1) x| := abs_sub _ _
      _ ≤ _ := by linarith
  -- identities
  have hv'sum : ∑ x ∈ range b, v' x = 0 := by
    simp only [hv', Finset.sum_sub_distrib, ← Finset.mul_sum, hsum,
      (dvec_mem hb (by omega) le_rfl).1, mul_zero, sub_zero]
  have hv'mom : ∑ x ∈ range b, (x : ℤ) * v' x = 0 := by
    simp only [hv', mul_sub, Finset.sum_sub_distrib]
    rw [hk]
    have : ∑ x ∈ range b, (x : ℤ) * (ap * dvec b (b - 1) x)
        = ap * ∑ x ∈ range b, (x : ℤ) * dvec b (b - 1) x := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun x _ => by ring)
    rw [this, Arith.dvec_mom hb le_rfl, if_neg (by omega), hap]; ring
  have hAtop : A (b - 1) = 0 := by
    simp only [hA, show b - 1 + 1 = b by omega, hv'sum, neg_zero]
  have hAsucc : ∀ i, A (i + 1) = A i - v' (i + 1) := by
    intro i; simp only [hA]; rw [Finset.sum_range_succ]; ring
  set Z : ℕ → ℤ := fun x => ∑ c ∈ Icc 1 (b - 2), A c * dvec b c x with hZ
  have hZhigh : ∀ x, 2 ≤ x → x < b → Z x = v' x := by
    intro x hx2 hxb
    have e1 : Z x = ∑ c ∈ Icc 1 (b - 2), ((if c = x - 1 then A c else 0) - (if c = x then A c else 0)) := by
      refine Finset.sum_congr rfl (fun c hc => ?_)
      rw [Finset.mem_Icc] at hc
      rw [Arith.dvec_low (by omega) hx2]
      split_ifs <;> first | (exfalso; omega) | ring
    rw [e1, Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
    rw [if_pos (Finset.mem_Icc.mpr ⟨by omega, by omega⟩)]
    have hx' : A x = A (x - 1) - v' x := by
      have := hAsucc (x - 1); rwa [show x - 1 + 1 = x by omega] at this
    by_cases hxt : x ≤ b - 2
    · rw [if_pos (Finset.mem_Icc.mpr ⟨by omega, hxt⟩), hx']; ring
    · rw [if_neg (by simp; omega)]
      have : x = b - 1 := by omega
      subst this
      rw [hAtop] at hx'
      linarith
  have hZsum : ∑ x ∈ range b, Z x = 0 := by
    simp only [hZ]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero (fun c hc => ?_)
    rw [Finset.mem_Icc] at hc
    rw [← Finset.mul_sum, (dvec_mem hb hc.1 (by omega)).1, mul_zero]
  have hZmom : ∑ x ∈ range b, (x : ℤ) * Z x = 0 := by
    simp only [hZ, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero (fun c hc => ?_)
    rw [Finset.mem_Icc] at hc
    have : ∑ x ∈ range b, (x : ℤ) * (A c * dvec b c x) = A c * ∑ x ∈ range b, (x : ℤ) * dvec b c x := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun x _ => by ring)
    rw [this, Arith.dvec_mom hb (by omega), if_pos (by omega), mul_zero]
  -- the low coordinates
  have hlow : v' 0 = Z 0 ∧ v' 1 = Z 1 := by
    have hrest : ∀ x ∈ range (b - 2), v' (x + 2) - Z (x + 2) = 0 := by
      intro x hx; rw [Finset.mem_range] at hx; rw [hZhigh (x + 2) (by omega) (by omega)]; ring
    have hs : ∑ x ∈ range b, (v' x - Z x) = 0 := by
      rw [Finset.sum_sub_distrib, hv'sum, hZsum]; ring
    have hm : ∑ x ∈ range b, (x : ℤ) * (v' x - Z x) = 0 := by
      simp only [mul_sub, Finset.sum_sub_distrib, hv'mom, hZmom]; ring
    rw [show b = b - 2 + 1 + 1 by omega, Finset.sum_range_succ', Finset.sum_range_succ'] at hs hm
    rw [Finset.sum_eq_zero hrest] at hs
    rw [Finset.sum_eq_zero (fun x hx => by
      have := hrest x hx
      simp only [show x + 1 + 1 = x + 2 by ring] at *
      rw [this, mul_zero])] at hm
    push_cast at hm
    constructor <;> linarith
  refine ⟨fun c => if c = b - 1 then ap else A c, ?_, ?_⟩
  · intro c hc
    rw [Finset.mem_Icc] at hc
    have hbM : (0 : ℤ) ≤ (b : ℤ) * M := by positivity
    by_cases hcb : c = b - 1
    · simp only [hcb, if_true, hap, abs_neg]
      nlinarith
    · simp only [hcb, if_false, hA, abs_neg]
      calc |∑ x ∈ range (c + 1), v' x| ≤ ∑ x ∈ range (c + 1), |v' x| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ x ∈ range (c + 1), ((b : ℤ) + 1) * M :=
            Finset.sum_le_sum (fun x hx => hv'b x (by rw [Finset.mem_range] at hx; omega))
        _ = ((c : ℤ) + 1) * (((b : ℤ) + 1) * M) := by rw [Finset.sum_const, Finset.card_range]; ring
        _ ≤ (b : ℤ) * (((b : ℤ) + 1) * M) := by
            have : (c : ℤ) + 1 ≤ b := by exact_mod_cast (by omega : c + 1 ≤ b)
            exact mul_le_mul_of_nonneg_right this (by positivity)
        _ = _ := by ring
  · intro x hx
    rw [show b - 1 = b - 2 + 1 by omega, Finset.sum_Icc_succ_top (by omega)]
    beta_reduce
    rw [if_pos rfl]
    have e : ∑ c ∈ Icc 1 (b - 2), (if c = b - 2 + 1 then ap else A c) * dvec b c x = Z x := by
      refine Finset.sum_congr rfl (fun c hc => ?_)
      rw [Finset.mem_Icc] at hc
      rw [if_neg (by omega)]
    rw [e, show b - 2 + 1 = b - 1 by omega]
    have hvx : v x = v' x + ap * dvec b (b - 1) x := by simp only [hv']; ring
    rw [hvx]
    congr 1
    rcases Nat.lt_or_ge x 2 with h2 | h2
    · interval_cases x
      · exact hlow.1
      · exact hlow.2
    · exact (hZhigh x h2 hx).symm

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
  have hcop : Nat.Coprime (dd b ^ 2) (b ^ 2) := Nat.Coprime.pow 2 2 (dd_coprime (by omega))
  have : NeZero (b ^ 2) := ⟨by positivity⟩
  have hmod : L0 b % b ^ 2 = (b - 1) ^ 2 % b ^ 2 := by
    rw [← ZMod.natCast_eq_natCast_iff']
    unfold L0
    rw [Nat.cast_mul, ZMod.natCast_zmod_val, mul_comm, mul_assoc,
      mul_comm _ ((dd b ^ 2 : ℕ) : ZMod (b ^ 2)), ZMod.coe_mul_inv_eq_one _ hcop, mul_one]
    push_cast; ring
  have hlt : (b - 1) ^ 2 < b ^ 2 := Nat.pow_lt_pow_left (by omega) (by norm_num)
  have hpos : 0 < (b - 1) ^ 2 := pow_pos (by omega) 2
  refine ⟨?_, hmod, ?_, ?_⟩
  · unfold L0; exact Dvd.intro _ rfl
  · by_contra h0
    have : L0 b = 0 := by omega
    rw [this, Nat.zero_mod, Nat.mod_eq_of_lt hlt] at hmod
    omega
  · unfold L0; exact Nat.mul_le_mul_left _ (ZMod.val_lt _).le

namespace Arith

theorem PP_pos {b : ℕ} (hb : 3 ≤ b) : 1 ≤ PP b := by
  unfold PP; exact Nat.one_le_pow _ _ (dd_pos hb)

theorem XX_pos {b : ℕ} (hb : 7 ≤ b) : 1 ≤ XX b := by
  unfold XX; exact Nat.one_le_pow _ _ (L0_props hb).2.2.1

end Arith

theorem hh_props {b : ℕ} (hb : 7 ≤ b) : PP b ∣ hh b ∧ 1 ≤ hh b ∧ 6 * XX b < b ^ hh b := by
  have hP := Arith.PP_pos (b := b) (by omega)
  refine ⟨Dvd.intro _ rfl, ?_, ?_⟩
  · unfold hh; exact Nat.mul_pos hP (Nat.succ_pos _)
  · unfold hh
    calc 6 * XX b < b ^ (Nat.log b (6 * XX b) + 1) := Nat.lt_pow_succ_log_self (by omega) _
      _ ≤ b ^ (PP b * (Nat.log b (6 * XX b) + 1)) :=
        Nat.pow_le_pow_right (by omega) (Nat.le_mul_of_pos_left _ hP)

theorem rC_lt {b c : ℕ} (hb : 7 ≤ b) : rC b c < 6 * XX b ∧ 6 * XX b * aC b c = c * b ^ hh b + rC b c := by
  have hN : 1 ≤ 6 * XX b := by have := Arith.XX_pos hb; omega
  unfold rC aC
  generalize 6 * XX b = N at hN ⊢
  generalize c * b ^ hh b = y
  have h1 := Nat.div_add_mod (y + N - 1) N
  have h2 := Nat.mod_lt (y + N - 1) (by omega : N > 0)
  generalize (y + N - 1) / N = q at *
  generalize (y + N - 1) % N = r at *
  generalize N * q = z at *
  omega

namespace Arith

/-- positional digit count of `K` over the positions `i < n` -/
def pcnt (b n K x : ℕ) : ℕ := ∑ i ∈ range n, if K / b ^ i % b = x then 1 else 0

theorem winVec_eq_pcnt {b D w K : ℕ} (_hb : 2 ≤ b) (hD : 1 ≤ D) (c : ℕ) :
    winVec b D w 0 ((D : ℤ) * K) false c = pcnt b w K c := by
  unfold winVec pcnt
  rw [Finset.card_filter]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  have h : winDig b D w 0 ((D : ℤ) * K) false i = K / b ^ i % b := by
    unfold winDig
    simp only [Nat.cast_zero, mul_zero, zero_add, Bool.false_and, Bool.false_eq_true, if_false, sub_zero]
    rw [Int.mul_ediv_mul_of_pos _ _ (by omega), ← Nat.cast_pow, ← Int.natCast_div, ← Int.natCast_mod,
      Int.toNat_natCast]
  rw [h]

theorem pcnt_concat {b h n A r : ℕ} (hb : 2 ≤ b) (hr : r < b ^ h) (x : ℕ) :
    pcnt b (h + n) (A * b ^ h + r) x = pcnt b h r x + pcnt b n A x := by
  unfold pcnt
  rw [Finset.sum_range_add]
  congr 1
  · refine Finset.sum_congr rfl (fun i hi => ?_)
    rw [Finset.mem_range] at hi
    have hp : b ^ h = b ^ (h - i - 1) * b * b ^ i := by
      rw [← pow_succ, ← pow_add]; congr 1; omega
    have e1 : A * b ^ h + r = r + (A * b ^ (h - i - 1) * b) * b ^ i := by rw [hp]; ring
    rw [e1, Nat.add_mul_div_right _ _ (by positivity), Nat.add_mul_mod_self_right]
  · refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [pow_add, ← Nat.div_div_eq_div_mul, add_comm, Nat.add_mul_div_right _ _ (by positivity),
      Nat.div_eq_of_lt hr, zero_add]

theorem pcnt_zero (b n x : ℕ) : pcnt b n 0 x = if x = 0 then n else 0 := by
  unfold pcnt
  by_cases h : x = 0
  · subst h; simp
  · simp [h, Ne.symm h]

theorem pcnt_digit {b n A e : ℕ} (hb : 2 ≤ b) (he : e < b) (x : ℕ) :
    pcnt b (1 + n) (A * b + e) x = (if x = e then 1 else 0) + pcnt b n A x := by
  have := pcnt_concat (n := n) (A := A) hb (by rwa [pow_one]) x
  rw [pow_one] at this
  rw [this]
  congr 1
  unfold pcnt
  rw [Finset.sum_range_one, pow_zero, Nat.div_one, Nat.mod_eq_of_lt he]
  split_ifs <;> omega

theorem pcnt_pad {b m n A : ℕ} (hb : 2 ≤ b) (hA : A < b ^ m) (hmn : m ≤ n) (x : ℕ) :
    pcnt b n A x = pcnt b m A x + (if x = 0 then n - m else 0) := by
  have := pcnt_concat (n := n - m) (A := 0) hb hA x
  rw [zero_mul, zero_add, show m + (n - m) = n by omega, pcnt_zero] at this
  exact this

theorem pcnt_digits {b : ℕ} (hb : 2 ≤ b) (K : ℕ) :
    ∀ n, K < b ^ n → ∀ x, pcnt b n K x
      = (Nat.digits b K).count x + (if x = 0 then n - Niceness.len b K else 0) := by
  induction K using Nat.strong_induction_on with
  | _ K ih =>
    intro n hn x
    rcases Nat.eq_zero_or_pos K with rfl | hK
    · simp [pcnt_zero, Niceness.len]
    · have hn1 : 1 ≤ n := by
        rcases Nat.eq_zero_or_pos n with rfl | h
        · simp at hn; omega
        · omega
      have hK' : K / b < b ^ (n - 1) := by
        rw [Nat.div_lt_iff_lt_mul (by omega), ← pow_succ, show n - 1 + 1 = n by omega]; exact hn
      have e : K = K / b * b + K % b := (Nat.div_add_mod' K b).symm
      have hd := Nat.digits_def' (by omega : 1 < b) hK
      have ih' := ih (K / b) (Nat.div_lt_self hK (by omega)) (n - 1) hK' x
      have := pcnt_digit (n := n - 1) (A := K / b) hb (Nat.mod_lt K (by omega)) x
      rw [← e, show 1 + (n - 1) = n by omega] at this
      rw [this, ih']
      unfold Niceness.len at *
      rw [hd, List.count_cons, List.length_cons]
      have hl : (Nat.digits b (K / b)).length + 1 ≤ n := by
        have h1 : (Nat.digits b K).length = (Nat.digits b (K / b)).length + 1 := by
          rw [hd, List.length_cons]
        rw [← h1]; exact (Nat.digits_length_le_iff (by omega) K).mpr hn
      simp only [beq_iff_eq]
      split_ifs <;> omega

end Arith

/-- a window with zero upper fraction and a positive integer coefficient shows its digits padded with zeros
(Remark 1.5) -/
theorem winVec_int {b D w K : ℕ} (hb : 2 ≤ b) (hD : 1 ≤ D) (hK : K < b ^ w) (c : ℕ) :
    winVec b D w 0 ((D : ℤ) * K) false c
      = (Nat.digits b K).count c + (if c = 0 then w - Niceness.len b K else 0) := by
  rw [Arith.winVec_eq_pcnt hb hD, Arith.pcnt_digits hb K w hK c]

namespace Arith

theorem XX_mod {b : ℕ} (hb : 7 ≤ b) : XX b % b ^ 2 = (b - 6) * b + 1 := by
  have h1 : XX b % b ^ 2 = (b - 1) ^ 6 % b ^ 2 := by
    unfold XX
    rw [Nat.pow_mod, (L0_props hb).2.1, ← Nat.pow_mod, ← pow_mul]
  have h2 : (b - 1) ^ 6 % b ^ 2 = ((b - 6) * b + 1) % b ^ 2 := by
    refine Nat.modEq_iff_dvd.mpr ?_
    push_cast [Nat.cast_sub (by omega : 6 ≤ b), Nat.cast_sub (by omega : 1 ≤ b)]
    exact ⟨-((b : ℤ) ^ 4 - 6 * b ^ 3 + 15 * b ^ 2 - 20 * b + 14), by ring⟩
  have h3 : (b - 6) * b + 1 < b ^ 2 := by
    obtain ⟨q, rfl⟩ : ∃ q, b = q + 7 := ⟨b - 7, by omega⟩
    rw [show q + 7 - 6 = q + 1 by omega]; nlinarith
  rw [h1, h2, Nat.mod_eq_of_lt h3]

theorem collision_counts {b c X Y Q m h r : ℕ} (hb : 7 ≤ b) (hc1 : 1 ≤ c) (hc2 : c ≤ b - 1)
    (hQ : 1 ≤ Q) (eX : X = (Y * b + (b - 6)) * b + 1) (hY : Y < b ^ m) (hr : r < b ^ h) (x : ℕ) :
    ((pcnt b (h + (Q + 2 + m)) ((X + c) * b ^ h + r) x : ℕ) : ℤ)
      - (pcnt b (h + (Q + 2 + m)) ((X * b ^ Q + c) * b ^ h + r) x : ℕ) = dvec b c x := by
  have hb2 : 2 ≤ b := by omega
  rw [pcnt_concat hb2 hr, pcnt_concat hb2 hr]
  -- the separated side
  have es1 : X * b ^ Q + c = (X * b ^ (Q - 1)) * b + c := by
    rw [mul_assoc, ← pow_succ, Nat.sub_add_cancel hQ]
  have es2 : pcnt b (Q + 2 + m) (X * b ^ Q + c) x
      = (if x = c then 1 else 0) + ((if x = 0 then Q - 1 else 0)
        + ((if x = 1 then 1 else 0) + ((if x = b - 6 then 1 else 0) + pcnt b m Y x))) := by
    rw [es1, show Q + 2 + m = 1 + (Q - 1 + (2 + m)) by omega, pcnt_digit hb2 (by omega)]
    congr 1
    have := pcnt_concat (n := 2 + m) (A := X) (r := 0) hb2 (pow_pos (by omega) (Q - 1)) x
    rw [add_zero] at this
    rw [this, pcnt_zero]
    congr 1
    rw [eX, show 2 + m = 1 + (1 + m) by omega, pcnt_digit hb2 (by omega), pcnt_digit hb2 (by omega)]
  have hpad : pcnt b (Q + m) Y x = pcnt b m Y x + (if x = 0 then Q else 0) := by
    rw [pcnt_pad hb2 hY (by omega : m ≤ Q + m), show Q + m - m = Q by omega]
  rw [es2]
  by_cases hc : c + 1 < b
  · have ea : X + c = (Y * b + (b - 6)) * b + (1 + c) := by rw [eX]; ring
    rw [ea, show Q + 2 + m = 1 + (1 + (Q + m)) by omega, pcnt_digit hb2 (by omega),
      pcnt_digit hb2 (by omega), hpad]
    unfold dvec; rw [if_pos hc]
    push_cast
    generalize pcnt b h r x = A; generalize pcnt b m Y x = B
    split_ifs <;> omega
  · have hcp : c = b - 1 := by omega
    have ea : X + c = (Y * b + (b - 5)) * b + 0 := by
      rw [eX, hcp]
      obtain ⟨q, rfl⟩ : ∃ q, b = q + 7 := ⟨b - 7, by omega⟩
      simp only [show q + 7 - 6 = q + 1 by omega, show q + 7 - 5 = q + 2 by omega,
        show q + 7 - 1 = q + 6 by omega]
      ring
    rw [ea, show Q + 2 + m = 1 + (1 + (Q + m)) by omega, pcnt_digit hb2 (by omega),
      pcnt_digit hb2 (by omega), hpad]
    unfold dvec; rw [if_neg hc]
    push_cast
    generalize pcnt b h r x = A; generalize pcnt b m Y x = B
    split_ifs <;> omega

end Arith

/-- **Lemma 2.9 (collision)**: aligned minus separated is `d_c` -/
theorem collision {b c D w : ℕ} (hb : 7 ≤ b) (hc1 : 1 ≤ c) (hc2 : c ≤ b - 1) (hD : 1 ≤ D)
    (hw : Ksep b c < b ^ w) (x : ℕ) :
    (winVec b D w 0 ((D : ℤ) * Kal b c) false x : ℤ) - winVec b D w 0 ((D : ℤ) * Ksep b c) false x
      = dvec b c x := by
  rw [Arith.winVec_eq_pcnt (by omega) hD, Arith.winVec_eq_pcnt (by omega) hD]
  obtain ⟨-, -, hhX⟩ := hh_props hb
  obtain ⟨hr, -⟩ := rC_lt (c := c) hb
  have hrB : rC b c < b ^ hh b := lt_trans hr hhX
  have hP := Arith.PP_pos (b := b) (by omega)
  have hXm := Arith.XX_mod hb
  have eal : Kal b c = (XX b + c) * b ^ hh b + rC b c := rfl
  have esep : Ksep b c = (XX b * b ^ (3 * PP b) + c) * b ^ hh b + rC b c := by
    unfold Ksep; rw [pow_add]; ring
  rw [esep] at hw ⊢; rw [eal]
  have eX : XX b = (XX b / b ^ 2 * b + (b - 6)) * b + 1 := by
    have := Nat.div_add_mod (XX b) (b ^ 2)
    rw [hXm] at this
    generalize XX b / b ^ 2 = Y at this ⊢
    calc XX b = b ^ 2 * Y + ((b - 6) * b + 1) := this.symm
      _ = _ := by ring
  generalize XX b / b ^ 2 = Y at eX
  have hQ : 1 ≤ 3 * PP b := by omega
  generalize hh b = h at *
  generalize rC b c = r at *
  generalize 3 * PP b = Q at *
  generalize XX b = X at *
  subst eX
  have h6 : b ≤ (b - 6) * b := Nat.le_mul_of_pos_left _ (by omega)
  have hXge : Y * b ^ 2 + b ≤ (Y * b + (b - 6)) * b + 1 := by nlinarith
  have hlow : (Y * b ^ 2 + b) * b ^ (h + Q)
      ≤ (((Y * b + (b - 6)) * b + 1) * b ^ Q + c) * b ^ h + r := by
    calc (Y * b ^ 2 + b) * b ^ (h + Q) ≤ ((Y * b + (b - 6)) * b + 1) * b ^ (h + Q) :=
          Nat.mul_le_mul_right _ hXge
      _ = ((Y * b + (b - 6)) * b + 1) * b ^ Q * b ^ h := by rw [pow_add]; ring
      _ ≤ _ := by nlinarith
  have hn : h + Q + 2 ≤ w := by
    by_contra hc
    have h1 : b ^ w ≤ b ^ (h + Q + 1) := Nat.pow_le_pow_right (by omega) (by omega)
    have h2 : b ^ (h + Q + 1) ≤ (Y * b ^ 2 + b) * b ^ (h + Q) := by
      rw [pow_succ, mul_comm]; exact Nat.mul_le_mul_right _ (by omega)
    omega
  obtain ⟨m, rfl⟩ : ∃ m, w = h + Q + 2 + m := ⟨w - (h + Q + 2), by omega⟩
  have hY : Y < b ^ m := by
    have h1 : Y * b ^ (h + Q + 2) < b ^ m * b ^ (h + Q + 2) := by
      calc Y * b ^ (h + Q + 2) ≤ (Y * b ^ 2 + b) * b ^ (h + Q) := by
            rw [pow_add _ (h + Q) 2]; nlinarith [Nat.zero_le (b * b ^ (h + Q))]
        _ ≤ _ := hlow
        _ < b ^ (h + Q + 2 + m) := hw
        _ = b ^ m * b ^ (h + Q + 2) := by rw [← pow_add]; ring_nf
    exact Nat.lt_of_mul_lt_mul_right h1
  rw [show h + Q + 2 + m = h + (Q + 2 + m) by omega]
  exact Arith.collision_counts hb hc1 hc2 hQ rfl hY hrB x

theorem Kal_lt_Ksep {b c : ℕ} (hb : 7 ≤ b) : Kal b c < Ksep b c ∧ 0 < Kal b c := by
  have hX := Arith.XX_pos hb
  have hB : 1 ≤ b ^ hh b := Nat.one_le_pow _ _ (by omega)
  have h3 : 2 ≤ b ^ (3 * PP b) := by
    have := Arith.PP_pos (b := b) (by omega)
    calc 2 ≤ b ^ 1 := by simp; omega
      _ ≤ b ^ (3 * PP b) := Nat.pow_le_pow_right (by omega) (by omega)
  unfold Kal Ksep
  rw [pow_add]
  generalize XX b = X at *
  generalize b ^ hh b = B at *
  generalize b ^ (3 * PP b) = t at *
  generalize rC b c = r
  have hXB : 1 ≤ X * B := Nat.one_le_iff_ne_zero.mpr (by positivity)
  have : X * (B * t) ≥ X * B * 2 := by rw [← mul_assoc]; exact Nat.mul_le_mul_left _ h3
  constructor
  · nlinarith
  · nlinarith

end Conj5
