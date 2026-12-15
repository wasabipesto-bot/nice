import Mathlib
import C6K.Core

/-! C6-KERNEL spike: field calculus for the word-parallel routine (width-w fields of a natural number). -/

namespace C6K

/-- Field i of x at width w. -/
def fld (w x i : ℕ) : ℕ := x / 2 ^ (w * i) % 2 ^ w

/-- The set of the values of the first M fields. -/
def fset (w M x : ℕ) : Finset ℕ := (Finset.range M).image (fld w x)

theorem fld_lt (w x i : ℕ) : fld w x i < 2 ^ w := Nat.mod_lt _ (by positivity)

theorem fld_zero (w x : ℕ) : fld w x 0 = x % 2 ^ w := by simp [fld]

theorem fld_succ (w x i : ℕ) : fld w x (i + 1) = fld w (x / 2 ^ w) i := by
  simp only [fld, Nat.div_div_eq_div_mul, ← pow_add]
  congr 3; ring

theorem testBit_fld (w x i q : ℕ) :
    (fld w x i).testBit q = (decide (q < w) && x.testBit (q + w * i)) := by
  simp [fld, Nat.testBit_mod_two_pow, Nat.testBit_div_two_pow]

theorem fld_and (w x y i : ℕ) : fld w (x &&& y) i = fld w x i &&& fld w y i := by
  apply Nat.eq_of_testBit_eq; intro q
  simp only [testBit_fld, Nat.testBit_and]; cases decide (q < w) <;> simp

theorem fld_or (w x y i : ℕ) : fld w (x ||| y) i = fld w x i ||| fld w y i := by
  apply Nat.eq_of_testBit_eq; intro q
  simp only [testBit_fld, Nat.testBit_or]; cases decide (q < w) <;> simp

theorem fld_xor (w x y i : ℕ) : fld w (x ^^^ y) i = fld w x i ^^^ fld w y i := by
  apply Nat.eq_of_testBit_eq; intro q
  simp only [testBit_fld, Nat.testBit_xor]; cases decide (q < w) <;> simp

theorem fld_shr (w x s i : ℕ) : fld w (x >>> (w * s)) i = fld w x (i + s) := by
  apply Nat.eq_of_testBit_eq; intro q
  simp only [testBit_fld, Nat.testBit_shiftRight]
  congr 2; ring

theorem fld_shl (w x s i : ℕ) :
    fld w (x <<< (w * s)) i = if s ≤ i then fld w x (i - s) else 0 := by
  apply Nat.eq_of_testBit_eq; intro q
  split_ifs with h
  · simp only [testBit_fld, Nat.testBit_shiftLeft]
    rcases Nat.lt_or_ge q w with hq | hq
    · have e : w * i = w * (i - s) + w * s := by rw [← Nat.mul_add]; congr 1; omega
      simp only [hq, decide_true, Bool.true_and]
      rw [show q + w * i - w * s = q + w * (i - s) by omega]
      simp; omega
    · simp [show ¬ q < w by omega]
  · simp only [testBit_fld, Nat.testBit_shiftLeft, Nat.zero_testBit]
    rcases Nat.lt_or_ge q w with hq | hq
    · have : w * (i + 1) ≤ w * s := Nat.mul_le_mul_left _ (by omega)
      simp [show ¬ (q + w * i ≥ w * s) by rw [Nat.mul_add] at this; omega]
    · simp [show ¬ q < w by omega]

theorem fld_eq_zero_of_lt {w x s i : ℕ} (hx : x < 2 ^ (w * s)) (hi : s ≤ i) : fld w x i = 0 := by
  have : x < 2 ^ (w * i) := lt_of_lt_of_le hx (Nat.pow_le_pow_right (by norm_num) (Nat.mul_le_mul_left _ hi))
  simp [fld, Nat.div_eq_of_lt this]

theorem fld_mod (w x M i : ℕ) : fld w (x % 2 ^ (w * M)) i = if i < M then fld w x i else 0 := by
  apply Nat.eq_of_testBit_eq; intro q
  split_ifs with h
  · simp only [testBit_fld, Nat.testBit_mod_two_pow]
    rcases Nat.lt_or_ge q w with hq | hq
    · have : w * (i + 1) ≤ w * M := Nat.mul_le_mul_left _ (by omega)
      simp [hq, show q + w * i < w * M by rw [Nat.mul_add] at this; omega]
    · simp [show ¬ q < w by omega]
  · simp only [testBit_fld, Nat.testBit_mod_two_pow, Nat.zero_testBit]
    rcases Nat.lt_or_ge q w with hq | hq
    · have : w * M ≤ w * i := Nat.mul_le_mul_left _ (by omega)
      simp [show ¬ q + w * i < w * M by omega]
    · simp [show ¬ q < w by omega]

/-- Field-wise addition without carries. -/
theorem fld_add (w : ℕ) : ∀ i x y, (∀ j, fld w x j + fld w y j < 2 ^ w) →
    fld w (x + y) i = fld w x i + fld w y i := by
  intro i
  induction i with
  | zero =>
    intro x y h
    have h0 := h 0; simp only [fld_zero] at h0 ⊢
    rw [Nat.add_mod, Nat.mod_eq_of_lt h0]
  | succ i ih =>
    intro x y h
    have h0 := h 0; simp only [fld_zero] at h0
    have hpos : 0 < 2 ^ w := by positivity
    have e : (x + y) / 2 ^ w = x / 2 ^ w + y / 2 ^ w := by
      have : x + y = (x % 2 ^ w + y % 2 ^ w) + (x / 2 ^ w + y / 2 ^ w) * 2 ^ w := by
        have := Nat.mod_add_div x (2 ^ w); have := Nat.mod_add_div y (2 ^ w); nlinarith
      rw [this, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt h0, Nat.zero_add]
    rw [fld_succ, fld_succ, fld_succ, e]
    exact ih _ _ (fun j => by have := h (j + 1); rwa [fld_succ, fld_succ] at this)

/-- Field-wise subtraction without borrows. -/
theorem fld_sub (w : ℕ) : ∀ i x y, y ≤ x → (∀ j, fld w y j ≤ fld w x j) →
    fld w (x - y) i = fld w x i - fld w y i := by
  intro i
  induction i with
  | zero =>
    intro x y hle h
    have h0 := h 0; simp only [fld_zero] at h0 ⊢
    have hpos : 0 < 2 ^ w := by positivity
    have : x - y = (x % 2 ^ w - y % 2 ^ w) + (x / 2 ^ w - y / 2 ^ w) * 2 ^ w := by
      have a := Nat.mod_add_div x (2 ^ w); have b := Nat.mod_add_div y (2 ^ w)
      have c : y / 2 ^ w ≤ x / 2 ^ w := Nat.div_le_div_right hle
      rw [Nat.sub_mul]
      have : y / 2 ^ w * 2 ^ w ≤ x / 2 ^ w * 2 ^ w := Nat.mul_le_mul_right _ c
      rw [Nat.mul_comm (2 ^ w) (x / 2 ^ w)] at a; rw [Nat.mul_comm (2 ^ w) (y / 2 ^ w)] at b
      omega
    rw [this, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt]
    exact lt_of_le_of_lt (Nat.sub_le _ _) (Nat.mod_lt _ hpos)
  | succ i ih =>
    intro x y hle h
    have h0 := h 0; simp only [fld_zero] at h0
    have hpos : 0 < 2 ^ w := by positivity
    have e : (x - y) / 2 ^ w = x / 2 ^ w - y / 2 ^ w := by
      have : x - y = (x % 2 ^ w - y % 2 ^ w) + (x / 2 ^ w - y / 2 ^ w) * 2 ^ w := by
        have a := Nat.mod_add_div x (2 ^ w); have b := Nat.mod_add_div y (2 ^ w)
        have c : y / 2 ^ w ≤ x / 2 ^ w := Nat.div_le_div_right hle
        rw [Nat.sub_mul]
        have : y / 2 ^ w * 2 ^ w ≤ x / 2 ^ w * 2 ^ w := Nat.mul_le_mul_right _ c
        rw [Nat.mul_comm (2 ^ w) (x / 2 ^ w)] at a; rw [Nat.mul_comm (2 ^ w) (y / 2 ^ w)] at b
        omega
      rw [this, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt, Nat.zero_add]
      exact lt_of_le_of_lt (Nat.sub_le _ _) (Nat.mod_lt _ hpos)
    rw [fld_succ, fld_succ, fld_succ, e]
    exact ih _ _ (Nat.div_le_div_right hle)
      (fun j => by have := h (j + 1); rwa [fld_succ, fld_succ] at this)

/-- Field-wise multiplication by a scalar without overflow. -/
theorem fld_mul (w m : ℕ) : ∀ i x, (∀ j, fld w x j * m < 2 ^ w) →
    fld w (x * m) i = fld w x i * m := by
  intro i
  induction i with
  | zero =>
    intro x h
    have h0 := h 0; simp only [fld_zero] at h0 ⊢
    have hpos : 0 < 2 ^ w := by positivity
    have : x * m = x % 2 ^ w * m + (x / 2 ^ w * m) * 2 ^ w := by
      have := Nat.mod_add_div x (2 ^ w); nlinarith
    rw [this, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt h0]
  | succ i ih =>
    intro x h
    have h0 := h 0; simp only [fld_zero] at h0
    have hpos : 0 < 2 ^ w := by positivity
    have e : x * m / 2 ^ w = x / 2 ^ w * m := by
      have : x * m = x % 2 ^ w * m + (x / 2 ^ w * m) * 2 ^ w := by
        have := Nat.mod_add_div x (2 ^ w); nlinarith
      rw [this, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt h0, Nat.zero_add]
    rw [fld_succ, fld_succ, e]
    exact ih _ (fun j => by have := h (j + 1); rwa [fld_succ] at this)

theorem eq_zero_of_fld (w : ℕ) (hw : 0 < w) : ∀ y, (∀ j, fld w y j = 0) → y = 0 := by
  intro y
  induction y using Nat.strong_induction_on with
  | _ y ih =>
    intro h
    have h0 := h 0; simp only [fld_zero] at h0
    by_contra hy
    have hlt : y / 2 ^ w < y := Nat.div_lt_self (by omega) (Nat.one_lt_two_pow (by omega))
    have hq := ih _ hlt (fun j => by have := h (j + 1); rwa [fld_succ] at this)
    have e := Nat.mod_add_div y (2 ^ w)
    rw [hq, h0] at e; simp at e; exact hy e.symm

theorem le_of_fld_le (w : ℕ) (hw : 0 < w) : ∀ x y, (∀ j, fld w y j ≤ fld w x j) → y ≤ x := by
  intro x
  induction x using Nat.strong_induction_on with
  | _ x ih =>
    intro y h
    by_cases hx : x = 0
    · subst hx
      have : y = 0 := eq_zero_of_fld w hw y (fun j => by
        have := h j; simp [fld] at this ⊢; omega)
      omega
    · have hlt : x / 2 ^ w < x := Nat.div_lt_self (by omega) (Nat.one_lt_two_pow (by omega))
      have hq := ih _ hlt (y / 2 ^ w) (fun j => by have := h (j + 1); rwa [fld_succ, fld_succ] at this)
      have h0 := h 0; simp only [fld_zero] at h0
      have a := Nat.mod_add_div x (2 ^ w); have b := Nat.mod_add_div y (2 ^ w)
      have : 2 ^ w * (y / 2 ^ w) ≤ 2 ^ w * (x / 2 ^ w) := Nat.mul_le_mul_left _ hq
      omega

/-- Below 2^(w N), the value is congruent to its field sum modulo 2^w - 1. -/
theorem mod_eq_fsum (w : ℕ) : ∀ N x, x < 2 ^ (w * N) →
    x % (2 ^ w - 1) = (∑ i ∈ Finset.range N, fld w x i) % (2 ^ w - 1) := by
  intro N
  induction N with
  | zero => intro x hx; simp at hx; subst hx; simp
  | succ N ih =>
    intro x hx
    rw [Finset.sum_range_succ', fld_zero]
    simp only [fld_succ]
    have hq : x / 2 ^ w < 2 ^ (w * N) := by
      rw [Nat.div_lt_iff_lt_mul (by positivity), ← pow_add]
      rwa [show w * N + w = w * (N + 1) by ring]
    rw [Nat.add_mod, ← ih _ hq, ← Nat.add_mod]
    conv_lhs => rw [← Nat.mod_add_div x (2 ^ w)]
    have hB : 2 ^ w % (2 ^ w - 1) = 1 % (2 ^ w - 1) := by
      rcases Nat.eq_zero_or_pos w with h | h
      · subst h; simp
      · have : 2 ^ w = (2 ^ w - 1) + 1 := by have := Nat.one_le_two_pow (n := w); omega
        conv_lhs => rw [this]
        simp
    rw [Nat.add_mod, Nat.mul_mod, hB, ← Nat.mul_mod, one_mul, ← Nat.add_mod, Nat.add_comm (x / 2 ^ w)]

theorem lt_of_fld_zero {w M x : ℕ} (hw : 0 < w) (h : ∀ i, M ≤ i → fld w x i = 0) : x < 2 ^ (w * M) := by
  apply Nat.lt_pow_two_of_testBit
  intro p hp
  have e : p = p % w + w * (p / w) := (Nat.mod_add_div p w).symm
  have hM : M ≤ p / w := by
    rw [Nat.le_div_iff_mul_le hw]; rw [Nat.mul_comm]; exact hp
  have := testBit_fld w x (p / w) (p % w)
  rw [h _ hM, ← e] at this
  simp [Nat.mod_lt _ hw] at this
  exact this

theorem rep_lt (c u : ℕ) (hu : u < 2 ^ c) : ∀ t, rep c u t < 2 ^ (c * 2 ^ t)
  | 0 => by simpa [rep]
  | t+1 => by
    have ih := rep_lt c u hu t
    simp only [rep]
    have e : 2 ^ (c * 2 ^ (t+1)) = 2 ^ (c * 2 ^ t) * 2 ^ (c * 2 ^ t) := by rw [← pow_add]; congr 1; ring
    rw [e]
    have : rep c u t + 1 ≤ 2 ^ (c * 2 ^ t) := ih
    nlinarith

theorem rep_fld (w m u : ℕ) (hm : 0 < m) (hu : u < 2 ^ (w * m)) : ∀ t i,
    fld w (rep (w * m) u t) i = if i < m * 2 ^ t then fld w u (i % m) else 0 := by
  intro t
  induction t with
  | zero =>
    intro i
    simp only [rep, pow_zero, mul_one]
    split_ifs with h
    · rw [Nat.mod_eq_of_lt h]
    · exact fld_eq_zero_of_lt hu (by omega)
  | succ t ih =>
    intro i
    simp only [rep]
    have hR : rep (w * m) u t < 2 ^ (w * (m * 2 ^ t)) := by
      have := rep_lt (w * m) u hu t; rwa [Nat.mul_assoc] at this
    have hs : rep (w * m) u t * 2 ^ (w * m * 2 ^ t) = rep (w * m) u t <<< (w * (m * 2 ^ t)) := by
      rw [Nat.shiftLeft_eq, Nat.mul_assoc]
    rw [hs, fld_add]
    · rw [fld_shl, ih, ih]
      have e2 : m * 2 ^ (t+1) = m * 2 ^ t + m * 2 ^ t := by ring
      by_cases h1 : i < m * 2 ^ t
      · simp [h1, show i < m * 2 ^ (t+1) by omega, show ¬ m * 2 ^ t ≤ i by omega]
      · by_cases h2 : i < m * 2 ^ (t+1)
        · have hsub : (i - m * 2 ^ t) % m = i % m := Nat.sub_mul_mod (by omega)
          simp [h1, h2, show m * 2 ^ t ≤ i by omega, show i - m * 2 ^ t < m * 2 ^ t by omega, hsub]
        · simp [h1, h2, show m * 2 ^ t ≤ i by omega, show ¬ i - m * 2 ^ t < m * 2 ^ t by omega]
    · intro j
      rw [fld_shl]
      by_cases h : m * 2 ^ t ≤ j
      · rw [fld_eq_zero_of_lt hR h]; simp only [h, ite_true, zero_add]; exact fld_lt _ _ _
      · simp only [h, ite_false, add_zero]; exact fld_lt _ _ _

theorem unit_fld (w j i : ℕ) (hw : 0 < w) : fld w (rep w 1 j) i = if i < 2 ^ j then 1 else 0 := by
  have h1 : (1 : ℕ) < 2 ^ (w * 1) := Nat.one_lt_two_pow (by omega)
  have := rep_fld w 1 1 (by norm_num) h1 j i
  simp only [Nat.mul_one, one_mul, Nat.mod_one] at this
  rw [this]
  split_ifs <;> simp [fld_zero, Nat.mod_eq_of_lt (Nat.one_lt_two_pow (n := w) (by omega))]

theorem ones_fld (k w i : ℕ) (hw : 0 < w) : fld w (ones k w) i = if i < 2 ^ k then 1 else 0 :=
  unit_fld w k i hw

theorem bot_fld (k w j i : ℕ) (hw : 0 < w) (hj : j < k) :
    fld w (bot k w j) i = if i < 2 ^ k ∧ i % 2 ^ (j+1) < 2 ^ j then 1 else 0 := by
  have hu : rep w 1 j < 2 ^ (w * 2 ^ (j+1)) := by
    have := rep_lt w 1 (Nat.one_lt_two_pow (by omega)) j
    exact lt_of_lt_of_le this (Nat.pow_le_pow_right (by norm_num)
      (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) (by omega))))
  have := rep_fld w (2 ^ (j+1)) (rep w 1 j) (by positivity) hu (k - (j+1)) i
  unfold bot; rw [this, ← pow_add, show j + 1 + (k - (j+1)) = k by omega, unit_fld _ _ _ hw]
  by_cases h : i < 2 ^ k <;> simp [h]

/-! Partner arithmetic for the stage at distance P = 2^j inside 2^k fields. -/
theorem partner_lt {k j i : ℕ} (hj : j < k) (h : i < 2 ^ k) (hl : i % 2 ^ (j+1) < 2 ^ j) :
    i + 2 ^ j < 2 ^ k := by
  have hQ : 2 ^ (j+1) = 2 ^ j + 2 ^ j := by rw [pow_succ]; ring
  have hk : 2 ^ k = 2 ^ (k - (j+1)) * 2 ^ (j+1) := by rw [← pow_add]; congr 1; omega
  have hd : i / 2 ^ (j+1) < 2 ^ (k - (j+1)) := by
    rw [Nat.div_lt_iff_lt_mul (by positivity)]; rwa [← hk]
  have : (i / 2 ^ (j+1) + 1) * 2 ^ (j+1) ≤ 2 ^ (k - (j+1)) * 2 ^ (j+1) := Nat.mul_le_mul_right _ hd
  have a := Nat.mod_add_div i (2 ^ (j+1))
  rw [Nat.add_mul, one_mul, ← hk, Nat.mul_comm] at this
  omega

theorem partner_down_not_lower {j i : ℕ} (hl : i % 2 ^ (j+1) < 2 ^ j) (hP : 2 ^ j ≤ i) :
    ¬ ((i - 2 ^ j) % 2 ^ (j+1) < 2 ^ j) := by
  have hQ : 2 ^ (j+1) = 2 ^ j + 2 ^ j := by rw [pow_succ]; ring
  have a := Nat.mod_add_div i (2 ^ (j+1))
  have hq : 1 ≤ i / 2 ^ (j+1) := by
    rcases Nat.eq_zero_or_pos (i / 2 ^ (j+1)) with h0 | h0
    · rw [h0, Nat.mul_zero, Nat.add_zero] at a; omega
    · exact h0
  have hm : 2 ^ (j+1) ≤ 2 ^ (j+1) * (i / 2 ^ (j+1)) := Nat.le_mul_of_pos_right _ hq
  have e : i - 2 ^ j = (i % 2 ^ (j+1) + 2 ^ j) + 2 ^ (j+1) * (i / 2 ^ (j+1) - 1) := by
    rw [Nat.mul_sub_one]; omega
  rw [e, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  omega

theorem partner_up {j i : ℕ} (hl : ¬ (i % 2 ^ (j+1) < 2 ^ j)) :
    2 ^ j ≤ i ∧ (i - 2 ^ j) % 2 ^ (j+1) < 2 ^ j := by
  have hQ : 2 ^ (j+1) = 2 ^ j + 2 ^ j := by rw [pow_succ]; ring
  have a := Nat.mod_add_div i (2 ^ (j+1))
  have hr : i % 2 ^ (j+1) < 2 ^ (j+1) := Nat.mod_lt _ (by positivity)
  refine ⟨by omega, ?_⟩
  have e : i - 2 ^ j = (i % 2 ^ (j+1) - 2 ^ j) + 2 ^ (j+1) * (i / 2 ^ (j+1)) := by omega
  rw [e, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  omega

theorem and_full {x w : ℕ} (h : x < 2 ^ w) : x &&& (2 ^ w - 1) = x := by
  rw [Nat.and_two_pow_sub_one_eq_mod, Nat.mod_eq_of_lt h]

/-- (C) one stage: the output is below 2^(w 2^k) and each of its fields is a field of the input. -/
theorem stage_fld (k w j dsc x : ℕ) (hw : 0 < w) (hj : j < k) (hx : x < 2 ^ (w * 2 ^ k)) :
    stage k w j dsc x < 2 ^ (w * 2 ^ k) ∧
    ∀ i < 2 ^ k, ∃ i' < 2 ^ k, fld w (stage k w j dsc x) i = fld w x i' := by
  simp only [stage]
  generalize hg : (((x &&& bot k w j * (2 ^ w - 1)) ||| (bot k w j <<< k)) -
      ((x >>> (w * 2 ^ j)) &&& bot k w j * (2 ^ w - 1))) >>> k &&& bot k w j = g
  have hb := fun i => bot_fld k w j i hw hj
  have hf : 2 ^ w - 1 < 2 ^ w := by have := Nat.one_le_two_pow (n := w); omega
  have hl : ∀ i, fld w (bot k w j * (2 ^ w - 1)) i =
      if i < 2 ^ k ∧ i % 2 ^ (j+1) < 2 ^ j then 2 ^ w - 1 else 0 := by
    intro i
    rw [fld_mul]
    · rw [hb]; split_ifs <;> simp
    · intro j'; rw [hb]; split_ifs <;> simp [hf]
  set e := (g ^^^ dsc) &&& bot k w j with he
  have hes : ∀ i, fld w e i ≤ 1 ∧ (fld w e i = 1 → i < 2 ^ k ∧ i % 2 ^ (j+1) < 2 ^ j) := by
    intro i
    have : fld w e i ≤ fld w (bot k w j) i := by rw [he, fld_and]; exact Nat.and_le_right
    rw [hb] at this
    split_ifs at this with h
    · exact ⟨this, fun _ => h⟩
    · omega
  have hc : ∀ i, fld w (e * (2 ^ w - 1)) i = fld w e i * (2 ^ w - 1) := by
    intro i; apply fld_mul; intro j'
    have := (hes j').1
    calc fld w e j' * (2 ^ w - 1) ≤ 1 * (2 ^ w - 1) := Nat.mul_le_mul_right _ this
      _ < 2 ^ w := by simpa using hf
  set t := ((x &&& bot k w j * (2 ^ w - 1)) ^^^ ((x >>> (w * 2 ^ j)) &&& bot k w j * (2 ^ w - 1)))
      &&& e * (2 ^ w - 1) with ht
  have htf : ∀ i, fld w t i = if fld w e i = 1 then fld w x i ^^^ fld w x (i + 2 ^ j) else 0 := by
    intro i
    rw [ht, fld_and, fld_xor, fld_and, fld_and, fld_shr, hc, hl]
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hes i).1 with h0 | h1
    · simp [h0]
    · have hlw := (hes i).2 h1
      simp only [h1, hlw, and_self, ite_true, one_mul]
      rw [and_full (fld_lt _ _ _), and_full (fld_lt _ _ _), and_full (Nat.xor_lt_two_pow (fld_lt _ _ _) (fld_lt _ _ _))]
  have hx0 : ∀ i, 2 ^ k ≤ i → fld w x i = 0 := fun i hi => fld_eq_zero_of_lt hx hi
  have hout : ∀ i, fld w (x ^^^ t ^^^ (t <<< (w * 2 ^ j))) i =
      fld w x i ^^^ fld w t i ^^^ (if 2 ^ j ≤ i then fld w t (i - 2 ^ j) else 0) := by
    intro i; rw [fld_xor, fld_xor, fld_shl]
  constructor
  · apply lt_of_fld_zero hw
    intro i hi
    rw [hout, hx0 i hi, htf, htf]
    have h1 : ¬ fld w e i = 1 := fun h => by have := ((hes i).2 h).1; omega
    simp only [h1, ite_false, Nat.zero_xor]
    split_ifs with h2 h3
    · have := (hes _).2 h3
      have := partner_lt hj this.1 this.2; omega
    · rfl
    · rfl
  · intro i hi
    rw [hout, htf]
    by_cases hlw : i % 2 ^ (j+1) < 2 ^ j
    · have hup : (if 2 ^ j ≤ i then fld w t (i - 2 ^ j) else 0) = 0 := by
        split_ifs with hP
        · rw [htf]
          have : ¬ fld w e (i - 2 ^ j) = 1 := fun h =>
            partner_down_not_lower hlw hP ((hes _).2 h).2
          simp [this]
        · rfl
      rw [hup, Nat.xor_zero]
      split_ifs with h1
      · refine ⟨i + 2 ^ j, partner_lt hj hi hlw, ?_⟩
        rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
      · exact ⟨i, hi, by simp⟩
    · obtain ⟨hP, hlo⟩ := partner_up hlw
      have h1 : ¬ fld w e i = 1 := fun h => hlw ((hes i).2 h).2
      simp only [h1, ite_false, Nat.xor_zero, hP, ite_true]
      rw [htf]
      split_ifs with h2
      · refine ⟨i - 2 ^ j, by omega, ?_⟩
        rw [show i - 2 ^ j + 2 ^ j = i by omega, Nat.xor_comm (fld w x (i - 2 ^ j)), ← Nat.xor_assoc,
          Nat.xor_self, Nat.zero_xor]
      · exact ⟨i, hi, by simp⟩

theorem merge_fld (k w dsc : ℕ) (hw : 0 < w) : ∀ n x, n ≤ k → x < 2 ^ (w * 2 ^ k) →
    merge k w dsc n x < 2 ^ (w * 2 ^ k) ∧
    ∀ i < 2 ^ k, ∃ i' < 2 ^ k, fld w (merge k w dsc n x) i = fld w x i' := by
  intro n
  induction n with
  | zero => intro x _ hx; exact ⟨hx, fun i hi => ⟨i, hi, rfl⟩⟩
  | succ n ih =>
    intro x hn hx
    obtain ⟨s1, s2⟩ := stage_fld k w n dsc x hw (by omega) hx
    obtain ⟨m1, m2⟩ := ih _ (by omega) s1
    refine ⟨m1, fun i hi => ?_⟩
    obtain ⟨i1, hi1, e1⟩ := m2 i hi
    obtain ⟨i2, hi2, e2⟩ := s2 i1 hi1
    exact ⟨i2, hi2, by simp only [merge]; rw [e1, e2]⟩

theorem sortB_fld (k w : ℕ) (hw : 0 < w) : ∀ r x, r ≤ k → x < 2 ^ (w * 2 ^ k) →
    sortB k w r x < 2 ^ (w * 2 ^ k) ∧
    ∀ i < 2 ^ k, ∃ i' < 2 ^ k, fld w (sortB k w r x) i = fld w x i' := by
  intro r
  induction r with
  | zero => intro x _ hx; exact ⟨hx, fun i hi => ⟨i, hi, rfl⟩⟩
  | succ r ih =>
    intro x hr hx
    simp only [sortB]
    obtain ⟨s1, s2⟩ := merge_fld k w _ hw (k - (r+1) + 1) x (by omega) hx
    obtain ⟨m1, m2⟩ := ih _ (by omega) s1
    refine ⟨m1, fun i hi => ?_⟩
    obtain ⟨i1, hi1, e1⟩ := m2 i hi
    obtain ⟨i2, hi2, e2⟩ := s2 i1 hi1
    exact ⟨i2, hi2, by rw [e1, e2]⟩

theorem and_two_pow_eq (x k : ℕ) : x &&& 2 ^ k = if x.testBit k then 2 ^ k else 0 := by
  apply Nat.eq_of_testBit_eq; intro q
  rw [Nat.testBit_and, Nat.testBit_two_pow]
  by_cases h : q = k
  · subst h; cases hb : x.testBit q <;> simp [hb, Nat.testBit_two_pow]
  · split_ifs <;> simp [Nat.testBit_two_pow, Ne.symm h]

/-- The guard bit after a field subtraction. -/
theorem guard_bit {a b k : ℕ} (ha : a < 2 ^ k) (hb : b < 2 ^ k) :
    (a + 2 ^ k - b) &&& 2 ^ k = if b ≤ a then 2 ^ k else 0 := by
  rw [and_two_pow_eq]
  by_cases h : b ≤ a
  · rw [show a + 2 ^ k - b = 2 ^ k + (a - b) by omega, Nat.testBit_two_pow_add_eq,
      Nat.testBit_lt_two_pow (by omega)]
    simp [h]
  · rw [Nat.testBit_lt_two_pow (by omega)]; simp [h]

theorem or_guard {a k : ℕ} (ha : a < 2 ^ k) : a ||| 2 ^ k = a + 2 ^ k := by
  rw [Nat.lor_comm, ← Nat.one_shiftLeft, ← Nat.shiftLeft_add_eq_or_of_lt ha, Nat.one_shiftLeft, Nat.add_comm]

theorem xor_eq_zero {a b : ℕ} (h : a ^^^ b = 0) : a = b := by
  have : a = (a ^^^ b) ^^^ b := by rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
  rw [this, h, Nat.zero_xor]

/-- (B) A passing sortedness check bounds the change count by the number of distinct field values. -/
theorem changes2_le (k y : ℕ) (hk : 1 ≤ k) (hy : y < 2 ^ ((k + 1) * 2 ^ k))
    (hf : ∀ i < 2 ^ k, fld (k + 1) y i < 2 ^ k) (hs : sorted2 k (k + 1) y = true) :
    changes2 k (k + 1) y ≤ (fset (k + 1) (2 ^ k) y).card := by
  have hw : 0 < k + 1 := by omega
  have hy0 : ∀ i, (2 ^ k) ≤ i → fld (k + 1) y i = 0 := fun i hi => fld_eq_zero_of_lt hy hi
  have hk2 : (2 : ℕ) ^ k < 2 ^ (k + 1) := Nat.pow_lt_pow_right (by norm_num) (by omega)
  -- the previous-field word
  have hp : ∀ i, fld (k + 1) (prev2 k (k + 1) y) i = if 1 ≤ i ∧ i < (2 ^ k) then fld (k + 1) y (i - 1) else 0 := by
    intro i
    simp only [prev2]
    rw [Nat.one_shiftLeft, Nat.and_two_pow_sub_one_eq_mod, fld_mod,
      show y <<< (k + 1) = y <<< ((k + 1) * 1) by rw [Nat.mul_one], fld_shl]
    by_cases h1 : 1 ≤ i <;> by_cases h2 : i < (2 ^ k) <;> simp [h1, h2]
  have hpl : ∀ i, fld (k + 1) (prev2 k (k + 1) y) i < 2 ^ k := by
    intro i; rw [hp]; split_ifs with h
    · exact hf _ (by omega)
    · positivity
  -- the guard word
  have hg : ∀ i, fld (k + 1) (ones k (k + 1) <<< k) i = if i < (2 ^ k) then 2 ^ k else 0 := by
    intro i
    rw [Nat.shiftLeft_eq, fld_mul, ones_fld _ _ _ hw]
    · split_ifs <;> simp
    · intro j; rw [ones_fld _ _ _ hw]; split_ifs <;> simp [hk2]
  have hor : ∀ z, (∀ i, i < (2 ^ k) → fld (k + 1) z i < 2 ^ k) → (∀ i, (2 ^ k) ≤ i → fld (k + 1) z i = 0) →
      ∀ i, fld (k + 1) (z ||| ones k (k + 1) <<< k) i = if i < (2 ^ k) then fld (k + 1) z i + 2 ^ k else 0 := by
    intro z hz hz0 i
    rw [fld_or, hg]
    split_ifs with h
    · exact or_guard (hz i h)
    · rw [hz0 i (by omega)]; rfl
  -- sortedness
  have hsorted : ∀ i, 1 ≤ i → i < (2 ^ k) → fld (k + 1) y (i - 1) ≤ fld (k + 1) y i := by
    intro i h1 h2
    simp only [sorted2, beq_iff_eq] at hs
    have hle : prev2 k (k + 1) y ≤ y ||| ones k (k + 1) <<< k := by
      apply le_of_fld_le (k + 1) hw
      intro j; rw [hor y (fun i hi => hf i hi) hy0]
      split_ifs with h
      · have := hpl j; omega
      · rw [hp]; simp [show ¬ j < (2 ^ k) from h]
    have := congrArg (fun z => fld (k + 1) z i) hs
    rw [fld_and, fld_sub (k + 1) i _ _ hle, hor y (fun i hi => hf i hi) hy0, hg] at this
    · simp only [h2, ite_true] at this
      rw [guard_bit (hf i h2) (hpl i), hp] at this
      simp only [h1, h2, and_self, ite_true] at this
      by_contra hc; simp [hc] at this; exact absurd this (by positivity)
    · intro j; rw [hor y (fun i hi => hf i hi) hy0]
      split_ifs with h
      · have := hpl j; omega
      · rw [hp]; simp [show ¬ j < (2 ^ k) from h]
  have hmono : ∀ a b, a ≤ b → b < (2 ^ k) → fld (k + 1) y a ≤ fld (k + 1) y b := by
    intro a b hab hb
    induction b with
    | zero => rw [show a = 0 by omega]
    | succ b ih =>
      rcases Nat.eq_or_lt_of_le hab with h | h
      · rw [h]
      · have := hsorted (b + 1) (by omega) hb
        simp only [Nat.add_sub_cancel] at this
        exact le_trans (ih (by omega) (by omega)) this
  -- the change count
  set e := y ^^^ prev2 k (k + 1) y with he
  have hef : ∀ i, fld (k + 1) e i = fld (k + 1) y i ^^^ fld (k + 1) (prev2 k (k + 1) y) i := fun i => by rw [he, fld_xor]
  have hel : ∀ i, i < (2 ^ k) → fld (k + 1) e i < 2 ^ k := fun i hi => by
    rw [hef]; exact Nat.xor_lt_two_pow (hf i hi) (hpl i)
  have he0 : ∀ i, (2 ^ k) ≤ i → fld (k + 1) e i = 0 := fun i hi => by
    rw [hef, hy0 i hi, hp]; simp [show ¬ i < (2 ^ k) by omega]
  have hone : ones k (k + 1) ≤ e ||| ones k (k + 1) <<< k := by
    apply le_of_fld_le (k + 1) hw
    intro j; rw [hor e hel he0, ones_fld _ _ _ hw]
    split_ifs <;> omega
  set Z := (e ||| ones k (k + 1) <<< k) - ones k (k + 1) &&& ones k (k + 1) <<< k with hZ
  have hZf : ∀ i, fld (k + 1) Z i = if i < (2 ^ k) ∧ fld (k + 1) e i ≠ 0 then 2 ^ k else 0 := by
    intro i
    rw [hZ, fld_and, fld_sub (k + 1) i _ _ hone, hor e hel he0, hg, ones_fld _ _ _ hw]
    · by_cases h : i < (2 ^ k)
      · simp only [h, ite_true, true_and]
        rw [guard_bit (hel i h) (Nat.one_lt_two_pow (by omega))]
        by_cases h0 : fld (k + 1) e i = 0 <;> simp [h0] <;> omega
      · simp [h]
    · intro j; rw [hor e hel he0, ones_fld _ _ _ hw]
      split_ifs <;> omega
  have hZbit : ∀ i q, q < k → (fld (k + 1) Z i).testBit q = false := by
    intro i q hq; rw [hZf]; split_ifs
    · rw [Nat.testBit_two_pow]; simp; omega
    · simp
  set V := Z >>> k with hV
  have hVf : ∀ i, fld (k + 1) V i = if i < (2 ^ k) ∧ fld (k + 1) e i ≠ 0 then 1 else 0 := by
    intro i
    apply Nat.eq_of_testBit_eq; intro q
    rw [testBit_fld, hV, Nat.testBit_shiftRight]
    rcases Nat.eq_zero_or_pos q with hq | hq
    · subst hq
      have := testBit_fld (k + 1) Z i k
      simp only [show k < (k + 1) by omega, decide_true, Bool.true_and] at this
      rw [show k + (0 + (k + 1) * i) = k + (k + 1) * i by ring, ← this, hZf]
      split_ifs <;> simp [Nat.testBit_two_pow, hw]
    · by_cases hqw : q < (k + 1)
      · have := testBit_fld (k + 1) Z (i + 1) (q - 1)
        simp only [show q - 1 < (k + 1) by omega, decide_true, Bool.true_and] at this
        rw [show k + (q + (k + 1) * i) = q - 1 + (k + 1) * (i + 1) by
            have : (k + 1) * (i + 1) = (k + 1) * i + (k + 1) := by ring
            omega, ← this,
          hZbit _ _ (by omega)]
        split_ifs <;> simp [Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (n := q) (by omega))]
      · simp only [hqw, decide_false, Bool.false_and]
        split_ifs <;> simp [Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (n := q) (by omega))]
  have hVlt : V < 2 ^ ((k + 1) * (2 ^ k)) := lt_of_fld_zero hw (fun i hi => by rw [hVf]; simp [show ¬ i < (2 ^ k) by omega])
  have hcount : changes2 k (k + 1) y = ∑ i ∈ Finset.range (2 ^ k), fld (k + 1) V i := by
    simp only [changes2]
    rw [Nat.one_shiftLeft]
    show V % (2 ^ (k + 1) - 1) = _
    rw [mod_eq_fsum (k + 1) (2 ^ k) V hVlt, Nat.mod_eq_of_lt]
    calc ∑ i ∈ Finset.range (2 ^ k), fld (k + 1) V i ≤ ∑ i ∈ Finset.range (2 ^ k), 1 := by
          apply Finset.sum_le_sum; intro i _; rw [hVf]; split_ifs <;> simp
      _ = (2 ^ k) := by simp
      _ < 2 ^ (k + 1) - 1 := by rw [pow_succ]; have := Nat.one_lt_two_pow (n := k) (by omega); omega
  rw [hcount]
  have hsum : ∑ i ∈ Finset.range (2 ^ k), fld (k + 1) V i =
      ((Finset.range (2 ^ k)).filter (fun i => fld (k + 1) y i ≠ fld (k + 1) (prev2 k (k + 1) y) i)).card := by
    rw [Finset.card_filter]
    apply Finset.sum_congr rfl; intro i hi
    rw [hVf, hef]
    have hi' := Finset.mem_range.mp hi
    by_cases h : fld (k + 1) y i = fld (k + 1) (prev2 k (k + 1) y) i
    · simp [h, Nat.xor_self]
    · have : fld (k + 1) y i ^^^ fld (k + 1) (prev2 k (k + 1) y) i ≠ 0 := fun h0 => h (xor_eq_zero h0)
      simp [h, hi', this]
  rw [hsum]
  apply Finset.card_le_card_of_injOn (fld (k + 1) y)
  · intro i hi
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hi
    simp only [fset, Finset.coe_image, Finset.coe_range, Set.mem_image, Set.mem_Iio]
    exact ⟨i, hi.1, rfl⟩
  · -- strict increase at change points
    have key : ∀ a b, a < b → b < (2 ^ k) → fld (k + 1) y b ≠ fld (k + 1) (prev2 k (k + 1) y) b → fld (k + 1) y a < fld (k + 1) y b := by
      intro a b hab hb hne
      rw [hp] at hne; simp only [show 1 ≤ b by omega, hb, and_self, ite_true] at hne
      have h1 := hsorted b (by omega) hb
      have h2 := hmono a (b - 1) (by omega) (by omega)
      omega
    intro a ha b hb hab
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at ha hb
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · have := key a b h hb.1 hb.2; omega
    · have := key b a h ha.1 ha.2; omega

/-- Splitting a wide field into m narrow ones. -/
theorem fld_split (a m g r x : ℕ) (hr : r < m) : fld a x (m * g + r) = fld a (fld (a * m) x g) r := by
  apply Nat.eq_of_testBit_eq; intro q
  simp only [testBit_fld]
  rcases Nat.lt_or_ge q a with hq | hq
  · have h1 : q + a * r < a * m := by
      have : a * (r + 1) ≤ a * m := Nat.mul_le_mul_left _ hr
      rw [Nat.mul_add, Nat.mul_one] at this; omega
    simp only [hq, decide_true, Bool.true_and, h1]
    congr 1; ring
  · simp [show ¬ q < a by omega]

theorem and_hi (u K : ℕ) (hu : u < 2 ^ (2 * K)) :
    u &&& (((1 <<< K) - 1) <<< K) = u / 2 ^ K * 2 ^ K := by
  apply Nat.eq_of_testBit_eq; intro q
  rw [Nat.testBit_and, Nat.one_shiftLeft, Nat.testBit_shiftLeft, ← Nat.shiftLeft_eq,
    Nat.testBit_shiftLeft, ← Nat.shiftRight_eq_div_pow, Nat.testBit_shiftRight]
  by_cases h : K ≤ q
  · simp only [h, decide_true, Bool.true_and, ge_iff_le]
    rw [Nat.testBit_two_pow_sub_one, show K + (q - K) = q by omega]
    by_cases h2 : q - K < K
    · simp [h2]
    · have hq : u < 2 ^ q := lt_of_lt_of_le hu (Nat.pow_le_pow_right (by norm_num) (by omega))
      simp [h2, Nat.testBit_lt_two_pow hq]
  · simp [show ¬ (q ≥ K) by omega]

/-- (D) the re-packing: field i of `spread k t x` (width k+1) is the narrow field i mod 2^t of group i / 2^t. -/
theorem spread_fld (k : ℕ) : ∀ t, t ≤ k → ∀ x, x < 2 ^ ((k + 1) * 2 ^ k) →
    (∀ g, fld ((k + 1) * 2 ^ t) x g < 2 ^ (k * 2 ^ t)) →
    spread k t x < 2 ^ ((k + 1) * 2 ^ k) ∧
    ∀ i, fld (k + 1) (spread k t x) i = fld k (fld ((k + 1) * 2 ^ t) x (i / 2 ^ t)) (i % 2 ^ t) := by
  intro t
  induction t with
  | zero =>
    intro _ x hx hg
    refine ⟨hx, fun i => ?_⟩
    simp only [spread, pow_zero, mul_one, Nat.div_one, Nat.mod_one, fld_zero]
    exact (Nat.mod_eq_of_lt (by simpa using hg i)).symm
  | succ t ih =>
    intro ht x hx hg
    simp only [spread]
    set K := k * 2 ^ t with hK
    set h := 2 ^ t with hh
    set c := (k + 1) * 2 ^ (t + 1) with hc
    set c' := (k + 1) * 2 ^ t with hc'
    have hcc : c = c' * 2 := by rw [hc, hc', pow_succ]; ring
    have hc'K : c' = K + h := by rw [hc', hK, hh]; ring
    have hcK : c = 2 * K + 2 * h := by rw [hcc, hc'K]; ring
    have hgK : ∀ g, fld c x g < 2 ^ (2 * K) := fun g => by
      have := hg g; rwa [show k * 2 ^ (t + 1) = 2 * K by rw [hK, pow_succ]; ring] at this
    set Q := 2 ^ (k - (t + 1)) with hQ
    have hcQ : c * Q = (k + 1) * 2 ^ k := by
      rw [hc, hQ, Nat.mul_assoc, ← pow_add, show t + 1 + (k - (t + 1)) = k by omega]
    have hx0 : ∀ g, Q ≤ g → fld c x g = 0 := fun g hg' => fld_eq_zero_of_lt (by rwa [hcQ]) hg'
    -- the mask
    have hmv : ((1 <<< K) - 1) <<< K < 2 ^ (c * 1) := by
      rw [Nat.one_shiftLeft, Nat.shiftLeft_eq, Nat.mul_one]
      calc (2 ^ K - 1) * 2 ^ K < 2 ^ K * 2 ^ K := Nat.mul_lt_mul_of_pos_right (by have := Nat.one_le_two_pow (n := K); omega) (by positivity)
        _ = 2 ^ (2 * K) := by rw [← pow_add]; ring_nf
        _ ≤ 2 ^ c := Nat.pow_le_pow_right (by norm_num) (by omega)
    have hS : ∀ g, fld c (x &&& sprMask k t) g = fld c x g / 2 ^ K * 2 ^ K := by
      intro g
      have hr := rep_fld c 1 _ (by norm_num) hmv (k - (t + 1)) g
      simp only [Nat.mul_one, one_mul, Nat.mod_one] at hr
      rw [fld_and]
      unfold sprMask
      rw [← hK, ← hc, hr]
      split_ifs with hgQ
      · rw [show fld c (((1 <<< K) - 1) <<< K) 0 = ((1 <<< K) - 1) <<< K by
          rw [fld_zero, Nat.mod_eq_of_lt (by simpa using hmv)]]
        exact and_hi _ _ (hgK g)
      · rw [hx0 g (by omega)]; simp
    have hh1 : (1 <<< 2 ^ t) - 1 = 2 ^ h - 1 := by rw [Nat.one_shiftLeft]
    rw [hh1]
    have hlohi : ∀ u, u < 2 ^ (2 * K) → u / 2 ^ K < 2 ^ K := fun u hu => by
      rw [Nat.div_lt_iff_lt_mul (by positivity), ← pow_add]; rwa [show K + K = 2 * K by ring]
    have hv : ∀ u, u < 2 ^ (2 * K) →
        u + u / 2 ^ K * 2 ^ K * (2 ^ h - 1) = u % 2 ^ K + u / 2 ^ K * 2 ^ c' := by
      intro u hu
      have e := Nat.mod_add_div u (2 ^ K)
      rw [hc'K, pow_add, Nat.mul_sub_one]
      have h1 : u / 2 ^ K * 2 ^ K ≤ u / 2 ^ K * 2 ^ K * 2 ^ h := Nat.le_mul_of_pos_right _ (by positivity)
      have h2 : u / 2 ^ K * (2 ^ K * 2 ^ h) = u / 2 ^ K * 2 ^ K * 2 ^ h := by ring
      rw [h2]; rw [Nat.mul_comm (2 ^ K) (u / 2 ^ K)] at e; omega
    have hvlt : ∀ u, u < 2 ^ (2 * K) → u % 2 ^ K + u / 2 ^ K * 2 ^ c' < 2 ^ c := by
      intro u hu
      have h1 := Nat.mod_lt u (show 0 < 2 ^ K by positivity)
      have h2 := hlohi u hu
      have : 2 ^ c = 2 ^ c' * 2 ^ c' := by rw [← pow_add, hcc]; ring_nf
      have h3 : 2 ^ K ≤ 2 ^ c' := Nat.pow_le_pow_right (by norm_num) (by omega)
      have h4 : (u / 2 ^ K + 1) * 2 ^ c' ≤ 2 ^ c' * 2 ^ c' := Nat.mul_le_mul_right _ (by omega)
      rw [Nat.add_mul, one_mul] at h4
      rw [this]; omega
    have hx'f : ∀ g, fld c (x + (x &&& sprMask k t) * (2 ^ h - 1)) g =
        fld c x g % 2 ^ K + fld c x g / 2 ^ K * 2 ^ c' := by
      intro g
      rw [fld_add, fld_mul, hS, hv _ (hgK g)]
      · intro j; rw [hS]
        have := hvlt _ (hgK j); rw [← hv _ (hgK j)] at this; omega
      · intro j; rw [fld_mul, hS]
        · have := hvlt _ (hgK j); rw [← hv _ (hgK j)] at this; omega
        · intro j'; rw [hS]
          have := hvlt _ (hgK j'); rw [← hv _ (hgK j')] at this; omega
    have hnarrow : ∀ g e, e < 2 → fld c' (x + (x &&& sprMask k t) * (2 ^ h - 1)) (2 * g + e) =
        fld K (fld c x g) e := by
      intro g e he
      rw [fld_split c' 2 g e _ he, ← hcc, hx'f]
      have hu := hgK g
      have h1 := Nat.mod_lt (fld c x g) (show 0 < 2 ^ K by positivity)
      have h2 := hlohi _ hu
      have h3 : 2 ^ K ≤ 2 ^ c' := Nat.pow_le_pow_right (by norm_num) (by omega)
      interval_cases e
      · rw [fld_zero, fld_zero, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (by omega)]
      · rw [fld_succ, fld_succ, fld_zero, fld_zero, Nat.add_mul_div_right _ _ (by positivity),
          Nat.div_eq_of_lt (by omega), Nat.zero_add, Nat.mod_eq_of_lt (by omega),
          Nat.mod_eq_of_lt h2]
    have hfields : ∀ j, fld c' (x + (x &&& sprMask k t) * (2 ^ h - 1)) j < 2 ^ K := by
      intro j
      rw [show j = 2 * (j / 2) + j % 2 by omega, hnarrow _ _ (Nat.mod_lt _ (by norm_num))]
      exact fld_lt _ _ _
    have hbound : x + (x &&& sprMask k t) * (2 ^ h - 1) < 2 ^ ((k + 1) * 2 ^ k) := by
      rw [← hcQ]
      apply lt_of_fld_zero (by positivity)
      intro g hg'; rw [hx'f, hx0 g hg']; simp
    obtain ⟨r1, r2⟩ := ih (by omega) _ hbound hfields
    refine ⟨r1, fun i => ?_⟩
    rw [r2, show i / 2 ^ t = 2 * (i / 2 ^ (t + 1)) + i / 2 ^ t % 2 by
      rw [pow_succ, ← Nat.div_div_eq_div_mul]; omega]
    rw [hnarrow _ _ (Nat.mod_lt _ (by norm_num)), ← fld_split k (2 ^ t) _ _ _ (Nat.mod_lt _ (by positivity))]
    congr 1
    rw [pow_succ, Nat.mod_mul]; ring

end C6K
