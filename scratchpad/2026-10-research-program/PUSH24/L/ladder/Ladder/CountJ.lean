import Ladder.ExpandL
import Ladder.Blocks

/-!
# Ladder.CountJ: inversion in `m` dimensions through one (J6)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- the number of the `w` lowest digits of `N` in block `c` -/
def blkc (b m c w N : ℕ) : ℕ := ∑ i ∈ range w, if blk b m (digit b i N) = c then 1 else 0

def blkcE (b m c w D N : ℕ) : ℕ :=
  ∑ i ∈ range D ∪ Ico (w - D) w, if blk b m (digit b i N) = c then 1 else 0

/-- `N_c(n)` for `n = N₁ + t` -/
def Ncnt (b m w₂ w₃ N₁ t c : ℕ) : ℕ :=
  blkc b m c w₂ ((N₁ + t) ^ 2) + blkc b m c w₃ ((N₁ + t) ^ 3)

def Nedge (b m w₂ w₃ D N₁ t c : ℕ) : ℕ :=
  blkcE b m c w₂ D ((N₁ + t) ^ 2) + blkcE b m c w₃ D ((N₁ + t) ^ 3)

/-- exact balance among the `m` blocks -/
def Bal (b m w₂ w₃ N₁ t : ℕ) : Prop := ∀ c < m, Ncnt b m w₂ w₃ N₁ t c = b / m

instance (b m w₂ w₃ N₁ : ℕ) : DecidablePred (Bal b m w₂ w₃ N₁) := fun _ =>
  inferInstanceAs (Decidable (∀ c < m, _))

/-- the code of a vector: its components as base-`n` digits -/
def code (n m : ℕ) (x : ℕ → ℕ) : ℕ := ∑ c ∈ range m, x c * n ^ c

/-- the characters of the inversion: `v_k(c) = e(k n^c / n^m)` -/
noncomputable def vchar (n m k : ℕ) (c : ℕ) : ℂ := ee ((k : ℝ) * (n : ℝ) ^ c / (n : ℝ) ^ m)

theorem ee_pow_nat' (x : ℝ) (k : ℕ) : ee x ^ k = ee ((k : ℝ) * x) := by
  induction k with
  | zero => simp [ee]
  | succ k ih => rw [pow_succ, ih, ← ee_add]; congr 1; push_cast; ring

theorem blk_lt {b m d : ℕ} (hmb : m ∣ b) (hd : d < b) : blk b m d < m := by
  obtain ⟨B, rfl⟩ := hmb
  unfold blk
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp at hd
  have hB : 0 < B := by
    rcases Nat.eq_zero_or_pos B with rfl | h
    · simp at hd
    · exact h
  rw [Nat.mul_div_cancel_left B hm, Nat.div_lt_iff_lt_mul hB]
  exact hd

theorem sum_blk_ind {b m d : ℕ} (hmb : m ∣ b) (hd : d < b) :
    ∑ c ∈ range m, (if blk b m d = c then 1 else 0) = 1 := sorry

theorem pdig_bfun_vchar {b m : ℕ} (hmb : m ∣ b) (hb : 0 < b) (n k : ℕ) (s : Finset ℕ) (N : ℕ) :
    ∏ i ∈ s, bfun b m (vchar n m k) (digit b i N)
      = ee ((k : ℝ) * (code n m
          (fun c => ∑ i ∈ s, if blk b m (digit b i N) = c then 1 else 0) : ℕ) / (n : ℝ) ^ m) := by
  have hcode : code n m (fun c => ∑ i ∈ s, if blk b m (digit b i N) = c then 1 else 0)
      = ∑ i ∈ s, n ^ blk b m (digit b i N) := by
    unfold code
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hlt : blk b m (digit b i N) ∈ range m :=
      Finset.mem_range.2 (blk_lt hmb (digit_lt i N hb))
    simp_rw [ite_mul, one_mul, zero_mul]
    rw [Finset.sum_ite_eq (range m) (blk b m (digit b i N)) (fun c => n ^ c)]
    simp only [hlt, ↓reduceIte]
  rw [hcode]
  unfold bfun vchar
  rw [← ee_sum]
  congr 1
  push_cast
  rw [Finset.mul_sum, Finset.sum_div]

theorem code_succ (n m : ℕ) (x : ℕ → ℕ) : code n (m + 1) x = code n m x + x m * n ^ m := by
  unfold code; rw [Finset.sum_range_succ]

theorem code_add (n m : ℕ) (x y : ℕ → ℕ) :
    code n m (fun c => x c + y c) = code n m x + code n m y := by
  unfold code
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun c _ => by ring

theorem code_lt {n m : ℕ} {x : ℕ → ℕ} (hx : ∀ c < m, x c < n) : code n m x < n ^ m := by
  induction m with
  | zero => simp [code]
  | succ m ih =>
    have h1 := ih (fun c hc => hx c (by omega))
    have h2 : x m + 1 ≤ n := hx m (by omega)
    rw [code_succ]
    calc code n m x + x m * n ^ m < n ^ m + x m * n ^ m := by omega
      _ = (x m + 1) * n ^ m := by ring
      _ ≤ n * n ^ m := Nat.mul_le_mul_right _ h2
      _ = n ^ (m + 1) := by ring

theorem code_inj {n m : ℕ} {x y : ℕ → ℕ} (hx : ∀ c < m, x c < n) (hy : ∀ c < m, y c < n)
    (h : code n m x = code n m y) : ∀ c < m, x c = y c := by
  induction m with
  | zero => intro c hc; omega
  | succ m ih =>
    have hxl := code_lt (n := n) (m := m) (x := x) (fun c hc => hx c (by omega))
    have hyl := code_lt (n := n) (m := m) (x := y) (fun c hc => hy c (by omega))
    rw [code_succ, code_succ] at h
    have hnm : 0 < n ^ m := by
      have := hx m (by omega)
      exact pow_pos (by omega) m
    have hq : x m = y m := by
      have e1 : (code n m x + x m * n ^ m) / n ^ m = x m := by
        rw [Nat.add_mul_div_right _ _ hnm, Nat.div_eq_of_lt hxl, zero_add]
      have e2 : (code n m y + y m * n ^ m) / n ^ m = y m := by
        rw [Nat.add_mul_div_right _ _ hnm, Nat.div_eq_of_lt hyl, zero_add]
      rw [← e1, ← e2, h]
    have hlow : code n m x = code n m y := by rw [hq] at h; omega
    intro c hc
    rcases Nat.lt_succ_iff_lt_or_eq.1 hc with hc' | rfl
    · exact ih (fun c hc => hx c (by omega)) (fun c hc => hy c (by omega)) hlow c hc'
    · exact hq

theorem sum_Nedge {b m w₂ w₃ D N₁ t : ℕ} (hmb : m ∣ b) (hb : 0 < b) (h2 : 2 * D ≤ w₂)
    (h3 : 2 * D ≤ w₃) : ∑ c ∈ range m, Nedge b m w₂ w₃ D N₁ t c = 4 * D := sorry

theorem Nedge_le {b m w₂ w₃ D N₁ t : ℕ} (hmb : m ∣ b) (hb : 0 < b) (h2 : 2 * D ≤ w₂)
    (h3 : 2 * D ≤ w₃) (c : ℕ) (hc : c < m) : Nedge b m w₂ w₃ D N₁ t c ≤ 4 * D := sorry

theorem Ncnt_le {b m w₂ w₃ N₁ : ℕ} (hw : w₂ + w₃ = b) (t c : ℕ) :
    Ncnt b m w₂ w₃ N₁ t c ≤ b := sorry

theorem chiL_coeffJ {b m w₂ w₃ N₁ M : ℕ} (hmb : m ∣ b) (hb : 0 < b) (hw : w₂ + w₃ = b) (k : ℕ) :
    chiL b w₂ w₃ N₁ M (bfun b m (vchar (b + 1) m k))
      = ∑ u ∈ range ((b + 1) ^ m),
          ((((range M).filter (fun t => Cong b N₁ t ∧
              code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = u)).card : ℝ) : ℂ)
            * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ)) := sorry

/-- the multinomial theorem for `lmean ^ N` at the characters `vchar` -/
theorem lmean_pow_vchar {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (n k N : ℕ) :
    lmean b (bfun b m (vchar n m k)) ^ N
      = ∑ y ∈ (range m).piAntidiag N,
          (((Nat.multinomial (range m) y : ℝ) / (m : ℝ) ^ N : ℝ) : ℂ)
            * ee ((k : ℝ) * (code n m y : ℕ) / (n : ℝ) ^ m) := by
  rw [lmean_bfun hm hmb hb, mul_pow, Finset.sum_pow_eq_sum_piAntidiag, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  have hprod : ∏ c ∈ range m, vchar n m k c ^ y c
      = ee ((k : ℝ) * (code n m y : ℕ) / (n : ℝ) ^ m) := by
    unfold vchar code
    simp_rw [ee_pow_nat']
    rw [← ee_sum]
    congr 1
    push_cast
    rw [Finset.mul_sum, Finset.sum_div]
    exact Finset.sum_congr rfl fun c _ => by ring
  rw [hprod]
  push_cast
  rw [inv_pow]
  ring

/-- the model's coefficient at the code `u` -/
noncomputable def qcoef (b m w₂ w₃ D N₁ M u : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁), ∑ y ∈ (range m).piAntidiag (b - 4 * D),
    if code (b + 1) m (fun c => y c + Nedge b m w₂ w₃ D N₁ t c) = u
      then (Nat.multinomial (range m) y : ℝ) / (m : ℝ) ^ (b - 4 * D) else 0

theorem chiML_coeffJ {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) (k : ℕ) :
    chiML b w₂ w₃ D N₁ M (bfun b m (vchar (b + 1) m k))
      = ∑ u ∈ range ((b + 1) ^ m), (qcoef b m w₂ w₃ D N₁ M u : ℂ)
          * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ)) := sorry

/-- the model's count at the balanced target -/
noncomputable def qmodJ (b m w₂ w₃ D N₁ M : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    (Nat.multinomial (range m) (fun c => b / m - Nedge b m w₂ w₃ D N₁ t c) : ℝ)
      / (m : ℝ) ^ (b - 4 * D)

theorem qcoef_bal {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) :
    qcoef b m w₂ w₃ D N₁ M (code (b + 1) m (fun _ => b / m)) = qmodJ b m w₂ w₃ D N₁ M := sorry

theorem card_bal {b m w₂ w₃ N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hw : w₂ + w₃ = b) :
    ((range M).filter (fun t => Cong b N₁ t ∧
        code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = code (b + 1) m (fun _ => b / m))).card
      = ((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card := sorry

/-- inversion in `m` dimensions through the code and the core's `coeff_extract` -/
theorem inversionJ {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hw : w₂ + w₃ = b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) (E : ℝ)
    (hE : ∀ v : ℕ → ℂ, (∀ c, ‖v c‖ ≤ 1) →
      ‖chiL b w₂ w₃ N₁ M (bfun b m v) - chiML b w₂ w₃ D N₁ M (bfun b m v)‖ ≤ E) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
      - qmodJ b m w₂ w₃ D N₁ M| ≤ E := sorry

end Ladder
