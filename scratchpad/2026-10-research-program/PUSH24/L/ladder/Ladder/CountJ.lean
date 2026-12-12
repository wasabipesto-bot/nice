import Ladder.ExpandL
import Ladder.Blocks

/-!
# Ladder.CountJ: inversion in `m` dimensions through one (J6)

Skeleton S0 (BLUEPRINT-L §2.2, §6); milestone M5: every statement proved (runner M5).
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
    ∑ c ∈ range m, (if blk b m d = c then 1 else 0) = 1 := by
  rw [Finset.sum_ite_eq (range m) (blk b m d) (fun _ => 1)]
  simp only [Finset.mem_range, blk_lt hmb hd, ↓reduceIte]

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

/-- (C6) for one edge set: its `2D` positions fall into exactly one block each -/
theorem sum_blkcE {b m w D : ℕ} (hmb : m ∣ b) (hb : 0 < b) (hw : 2 * D ≤ w) (N : ℕ) :
    ∑ c ∈ range m, blkcE b m c w D N = 2 * D := by
  unfold blkcE
  rw [Finset.sum_comm]
  rw [Finset.sum_congr rfl fun i _ => sum_blk_ind hmb (digit_lt i N hb)]
  rw [Finset.sum_const, smul_eq_mul, mul_one, Finset.card_union_of_disjoint (edge_disj hw),
    Finset.card_range, Nat.card_Ico]
  omega

theorem sum_Nedge {b m w₂ w₃ D N₁ t : ℕ} (hmb : m ∣ b) (hb : 0 < b) (h2 : 2 * D ≤ w₂)
    (h3 : 2 * D ≤ w₃) : ∑ c ∈ range m, Nedge b m w₂ w₃ D N₁ t c = 4 * D := by
  unfold Nedge
  rw [Finset.sum_add_distrib, sum_blkcE hmb hb h2, sum_blkcE hmb hb h3]
  ring

theorem Nedge_le {b m w₂ w₃ D N₁ t : ℕ} (hmb : m ∣ b) (hb : 0 < b) (h2 : 2 * D ≤ w₂)
    (h3 : 2 * D ≤ w₃) (c : ℕ) (hc : c < m) : Nedge b m w₂ w₃ D N₁ t c ≤ 4 * D := by
  rw [← sum_Nedge (N₁ := N₁) (t := t) hmb hb h2 h3]
  exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_range.2 hc)

theorem blkc_le (b m c w N : ℕ) : blkc b m c w N ≤ w := by
  unfold blkc
  calc ∑ i ∈ range w, (if blk b m (digit b i N) = c then 1 else 0)
      ≤ ∑ i ∈ range w, 1 := Finset.sum_le_sum fun i _ => by split_ifs <;> simp
    _ = w := by simp

theorem Ncnt_le {b m w₂ w₃ N₁ : ℕ} (hw : w₂ + w₃ = b) (t c : ℕ) :
    Ncnt b m w₂ w₃ N₁ t c ≤ b := by
  unfold Ncnt
  have := blkc_le b m c w₂ ((N₁ + t) ^ 2)
  have := blkc_le b m c w₃ ((N₁ + t) ^ 3)
  omega

/-- `code` sees only the components below `m` -/
theorem code_congr {n m : ℕ} {x y : ℕ → ℕ} (h : ∀ c < m, x c = y c) : code n m x = code n m y := by
  unfold code
  exact Finset.sum_congr rfl fun c hc => by rw [h c (Finset.mem_range.1 hc)]

/-- the product of `bfun (vchar …)` over the `w₂` lowest digits of `n²` and the `w₃` lowest of `n³` -/
theorem pdig_pair_vchar {b m w₂ w₃ N₁ : ℕ} (hmb : m ∣ b) (hb : 0 < b) (k t : ℕ) :
    pdig b w₂ (bfun b m (vchar (b + 1) m k)) ((N₁ + t) ^ 2)
        * pdig b w₃ (bfun b m (vchar (b + 1) m k)) ((N₁ + t) ^ 3)
      = ee ((k : ℝ) * (code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) : ℕ)
          / (((b + 1) ^ m : ℕ) : ℝ)) := by
  unfold pdig
  rw [pdig_bfun_vchar hmb hb, pdig_bfun_vchar hmb hb, ← ee_add]
  have hc : code (b + 1) m (Ncnt b m w₂ w₃ N₁ t)
      = code (b + 1) m (fun c => ∑ i ∈ range w₂,
            if blk b m (digit b i ((N₁ + t) ^ 2)) = c then 1 else 0)
        + code (b + 1) m (fun c => ∑ i ∈ range w₃,
            if blk b m (digit b i ((N₁ + t) ^ 3)) = c then 1 else 0) :=
    code_add _ _ _ _
  rw [hc]
  congr 1
  push_cast
  ring

/-- the same over the edge positions -/
theorem pdigE_pair_vchar {b m w₂ w₃ D N₁ : ℕ} (hmb : m ∣ b) (hb : 0 < b) (k t : ℕ) :
    pdigE b w₂ D (bfun b m (vchar (b + 1) m k)) ((N₁ + t) ^ 2)
        * pdigE b w₃ D (bfun b m (vchar (b + 1) m k)) ((N₁ + t) ^ 3)
      = ee ((k : ℝ) * (code (b + 1) m (Nedge b m w₂ w₃ D N₁ t) : ℕ)
          / (((b + 1) ^ m : ℕ) : ℝ)) := by
  unfold pdigE
  rw [pdig_bfun_vchar hmb hb, pdig_bfun_vchar hmb hb, ← ee_add]
  have hc : code (b + 1) m (Nedge b m w₂ w₃ D N₁ t)
      = code (b + 1) m (fun c => ∑ i ∈ range D ∪ Ico (w₂ - D) w₂,
            if blk b m (digit b i ((N₁ + t) ^ 2)) = c then 1 else 0)
        + code (b + 1) m (fun c => ∑ i ∈ range D ∪ Ico (w₃ - D) w₃,
            if blk b m (digit b i ((N₁ + t) ^ 3)) = c then 1 else 0) :=
    code_add _ _ _ _
  rw [hc]
  congr 1
  push_cast
  ring

theorem chiL_coeffJ {b m w₂ w₃ N₁ M : ℕ} (hmb : m ∣ b) (hb : 0 < b) (hw : w₂ + w₃ = b) (k : ℕ) :
    chiL b w₂ w₃ N₁ M (bfun b m (vchar (b + 1) m k))
      = ∑ u ∈ range ((b + 1) ^ m),
          ((((range M).filter (fun t => Cong b N₁ t ∧
              code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = u)).card : ℝ) : ℂ)
            * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ)) := by
  have hmaps : ∀ t ∈ (range M).filter (Cong b N₁),
      code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) ∈ range ((b + 1) ^ m) := fun t _ =>
    Finset.mem_range.2 (code_lt fun c _ => Nat.lt_succ_of_le (Ncnt_le hw t c))
  have hf := Finset.sum_fiberwise_of_maps_to' hmaps
    (fun u : ℕ => ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ)))
  unfold chiL
  rw [Finset.sum_congr rfl fun t _ => pdig_pair_vchar (N₁ := N₁) (w₂ := w₂) (w₃ := w₃) hmb hb k t,
    ← hf]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [Finset.sum_const, nsmul_eq_mul, Finset.filter_filter]
  push_cast
  ring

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
          * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ)) := by
  have h4D : 4 * D ≤ b := le_trans (by nlinarith) hD
  unfold chiML qcoef
  symm
  simp_rw [Complex.ofReal_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [pdigE_pair_vchar hmb hb, lmean_pow_vchar (by omega) hmb hb, Finset.sum_mul, Finset.sum_comm]
  refine Finset.sum_congr rfl fun y hy => ?_
  have hy' := Finset.mem_piAntidiag.1 hy
  have hlt : code (b + 1) m (fun c => y c + Nedge b m w₂ w₃ D N₁ t c) < (b + 1) ^ m := by
    refine code_lt fun c hc => ?_
    have h1 : y c ≤ b - 4 * D := by
      rw [← hy'.1]
      exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_range.2 hc)
    have h2 := Nedge_le (N₁ := N₁) (t := t) hmb hb h2 h3 c hc
    omega
  rw [Finset.sum_eq_single_of_mem _ (Finset.mem_range.2 hlt)
    (fun u _ hu => by simp [Ne.symm hu])]
  simp only [↓reduceIte]
  rw [mul_assoc, ← ee_add, code_add]
  congr 2
  push_cast
  ring

/-- the model's count at the balanced target -/
noncomputable def qmodJ (b m w₂ w₃ D N₁ M : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    (Nat.multinomial (range m) (fun c => b / m - Nedge b m w₂ w₃ D N₁ t c) : ℝ)
      / (m : ℝ) ^ (b - 4 * D)

theorem qcoef_bal {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) :
    qcoef b m w₂ w₃ D N₁ M (code (b + 1) m (fun _ => b / m)) = qmodJ b m w₂ w₃ D N₁ M := by
  have h4D : 4 * D ≤ b := le_trans (by nlinarith) hD
  have hmB : m * (b / m) = b := Nat.mul_div_cancel' hmb
  have hBm : 4 * D ≤ b / m := (Nat.le_div_iff_mul_le (by omega)).2 (by rw [mul_comm]; exact hD)
  have hBb : b / m ≤ b := Nat.div_le_self b m
  unfold qcoef qmodJ
  refine Finset.sum_congr rfl fun t _ => ?_
  have hN : ∀ c < m, Nedge b m w₂ w₃ D N₁ t c ≤ 4 * D := fun c hc =>
    Nedge_le (N₁ := N₁) (t := t) hmb hb h2 h3 c hc
  obtain ⟨yt, hyt⟩ : ∃ yt : ℕ → ℕ,
      yt = fun c => if c < m then b / m - Nedge b m w₂ w₃ D N₁ t c else 0 := ⟨_, rfl⟩
  have hmem : yt ∈ (range m).piAntidiag (b - 4 * D) := by
    rw [Finset.mem_piAntidiag]
    constructor
    · have hs : ∑ c ∈ range m, (yt c + Nedge b m w₂ w₃ D N₁ t c) = ∑ c ∈ range m, b / m :=
        Finset.sum_congr rfl fun c hc => by
          have hc' := Finset.mem_range.1 hc
          have := hN c hc'
          simp only [hyt, hc', ↓reduceIte]
          omega
      rw [Finset.sum_add_distrib, sum_Nedge hmb hb h2 h3, Finset.sum_const, Finset.card_range,
        smul_eq_mul, hmB] at hs
      have hs' : (range m).sum yt + 4 * D = b := hs
      omega
    · intro i hi
      by_cases h : i < m
      · exact Finset.mem_range.2 h
      · simp only [hyt, h, ↓reduceIte, ne_eq, not_true_eq_false] at hi
  have hcode : code (b + 1) m (fun c => yt c + Nedge b m w₂ w₃ D N₁ t c)
      = code (b + 1) m (fun _ => b / m) := code_congr fun c hc => by
    have := hN c hc
    simp only [hyt, hc, ↓reduceIte]
    omega
  rw [Finset.sum_eq_single_of_mem yt hmem ?_]
  · simp only [hcode, ↓reduceIte]
    congr 2
    exact Nat.multinomial_congr fun c hc => by simp only [hyt, Finset.mem_range.1 hc, ↓reduceIte]
  · intro y hy hne
    have hy' := Finset.mem_piAntidiag.1 hy
    have hne' : code (b + 1) m (fun c => y c + Nedge b m w₂ w₃ D N₁ t c)
        ≠ code (b + 1) m (fun _ => b / m) := by
      intro hc
      apply hne
      have hy1 : ∀ c < m, y c + Nedge b m w₂ w₃ D N₁ t c < b + 1 := fun c hc' => by
        have h1 : y c ≤ b - 4 * D := by
          rw [← hy'.1]
          exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_range.2 hc')
        have := hN c hc'
        omega
      have heq := code_inj hy1 (fun c _ => Nat.lt_succ_of_le hBb) hc
      funext c
      by_cases hcm : c < m
      · have h1 := heq c hcm
        have := hN c hcm
        simp only [hyt, hcm, ↓reduceIte]
        omega
      · simp only [hyt, hcm, ↓reduceIte]
        by_contra h
        exact hcm (Finset.mem_range.1 (hy'.2 c h))
    simp only [hne', ↓reduceIte]

theorem card_bal {b m w₂ w₃ N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hw : w₂ + w₃ = b) :
    ((range M).filter (fun t => Cong b N₁ t ∧
        code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = code (b + 1) m (fun _ => b / m))).card
      = ((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card := by
  congr 1
  refine Finset.filter_congr fun t _ => and_congr_right fun _ => ?_
  unfold Bal
  constructor
  · intro h c hc
    exact code_inj (fun c _ => Nat.lt_succ_of_le (Ncnt_le hw t c))
      (fun c _ => Nat.lt_succ_of_le (Nat.div_le_self b m)) h c hc
  · intro h
    exact code_congr h

/-- inversion in `m` dimensions through the code and the core's `coeff_extract` -/
theorem inversionJ {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hw : w₂ + w₃ = b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) (E : ℝ)
    (hE : ∀ v : ℕ → ℂ, (∀ c, ‖v c‖ ≤ 1) →
      ‖chiL b w₂ w₃ N₁ M (bfun b m v) - chiML b w₂ w₃ D N₁ M (bfun b m v)‖ ≤ E) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
      - qmodJ b m w₂ w₃ D N₁ M| ≤ E := by
  have hE0 : 0 ≤ E := (norm_nonneg _).trans (hE (fun _ => 0) (fun _ => by simp))
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · obtain ⟨rfl, rfl⟩ : w₂ = 0 ∧ w₃ = 0 := by omega
    obtain rfl : D = 0 := by omega
    have e1 : (range M).filter (fun t => Cong 0 N₁ t ∧ Bal 0 m 0 0 N₁ t)
        = (range M).filter (Cong 0 N₁) :=
      Finset.filter_congr fun t _ => by simp [Bal, Ncnt, blkc]
    have e2 : qmodJ 0 m 0 0 0 N₁ M = (((range M).filter (Cong 0 N₁)).card : ℝ) := by
      unfold qmodJ
      simp [Nedge, blkcE, Nat.multinomial]
    rw [e1, e2, sub_self, abs_zero]
    exact hE0
  have hn : 0 < (b + 1) ^ m := by positivity
  have hu0 : code (b + 1) m (fun _ => b / m) < (b + 1) ^ m :=
    code_lt fun c _ => Nat.lt_succ_of_le (Nat.div_le_self b m)
  have hcs := coeff_extract ((b + 1) ^ m)
    (fun u => (((((range M).filter (fun t => Cong b N₁ t ∧
        code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = u)).card : ℝ)
      - qcoef b m w₂ w₃ D N₁ M u : ℝ) : ℂ)) E hn ?_ _ hu0
  · rw [card_bal hm hmb hw, qcoef_bal hm hmb hb h2 h3 hD] at hcs
    simpa only [Complex.norm_real, Real.norm_eq_abs] using hcs
  · intro k _
    have e1 := chiL_coeffJ (N₁ := N₁) (M := M) hmb hb hw k
    have e2 := chiML_coeffJ (N₁ := N₁) (M := M) hm hmb hb h2 h3 hD k
    have : ∑ u ∈ range ((b + 1) ^ m),
        (((((range M).filter (fun t => Cong b N₁ t ∧
          code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = u)).card : ℝ)
          - qcoef b m w₂ w₃ D N₁ M u : ℝ) : ℂ) * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ))
        = chiL b w₂ w₃ N₁ M (bfun b m (vchar (b + 1) m k))
          - chiML b w₂ w₃ D N₁ M (bfun b m (vchar (b + 1) m k)) := by
      rw [e1, e2, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [Complex.ofReal_sub, sub_mul]
    rw [this]
    exact hE _ fun c => by unfold vchar; rw [norm_ee]

end Ladder
