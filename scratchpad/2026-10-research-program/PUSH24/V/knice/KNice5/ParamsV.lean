import Ladder.ParamsJ

/-!
# KNice5.ParamsV: the parameters in a fixed base (BLUEPRINT-V §5.5, V-D5; PROOF §4)

Ladder's `tauJ`, `K1J`, `K2J`, `DJ`, `TJ` with `m := Y − 4`, `r := 446`; the hypothesis is
`G ^ 447 ≤ b` for a natural `G ≥ ⌊log₂ b⌋ + 5` in place of `GJ b m ^ (446 (r+1)) ≤ b ^ r`.

Leg P (runner VP): every proof takes the size facts out of `hG` (`sizeV`) and clears it before
any arithmetic; the arithmetic is in lemmas about the free parameters (`big_L`, `k_master`,
`arithV`); `DV` is unfolded only in `DV_eq`, `DV_ge` and `hLam`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `λ' = ⌈log_b (kb)⌉` -/
def lamV (b k : ℕ) : ℕ := Nat.clog b (k * b)

/-- `Y = 8 + (b + 1)·λ'`: `b ^ Y ≥ b⁸ (kb)^(b+1)` -/
def YV (b k : ℕ) : ℕ := 8 + (b + 1) * lamV b k

/-- ladder's `m` -/
def mV (b k : ℕ) : ℕ := YV b k - 4

/-- the edge `D = (37548 Y + 2)(⌊log₂ b⌋ + 1)`; irreducible: elaborating `x ^ DV b k` must not
unfold the literal `446` (maximum recursion, BLUEPRINT-V Appendix A) -/
irreducible_def DV (b k : ℕ) : ℕ := DJ b (mV b k) 446

/-- `N′ = kb − 4D` -/
def NV (b k : ℕ) : ℕ := k * b - 4 * DV b k

theorem mV_add (b k : ℕ) : mV b k + 4 = YV b k := by unfold mV YV; omega

/-- what `G ^ 447 ≤ b` gives (PROOF Lemma 4.1 (a)) -/
theorem sizeV {b G : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) :
    5364 ≤ Nat.log 2 b ∧ 5369 ≤ G ∧ G ^ 446 ≤ b ∧ b ≠ 0 ∧ 2 ^ 5364 ≤ b := by
  have hGpos : 0 < G := by omega
  have hb0 : b ≠ 0 := by
    rintro rfl
    have : 0 < G ^ 447 := pow_pos hGpos _
    omega
  have hlt := Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b
  have step : ∀ x : ℕ, 2 ^ x ≤ G → 447 * x ≤ Nat.log 2 b := by
    intro x hx
    have h1 : 2 ^ (x * 447) ≤ b := by
      rw [pow_mul]; exact (Nat.pow_le_pow_left hx 447).trans hG
    have h2 : 2 ^ (x * 447) < 2 ^ (Nat.log 2 b).succ := lt_of_le_of_lt h1 hlt
    have h3 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).1 h2
    omega
  have l1 := step 2 (le_trans (by norm_num) (show 5 ≤ G by omega))
  have l2 := step 9 (le_trans (by norm_num) (show 899 ≤ G by omega))
  have l3 := step 11 (le_trans (by norm_num) (show 4028 ≤ G by omega))
  have l4 := step 12 (le_trans (by norm_num) (show 4922 ≤ G by omega))
  have hL : 5364 ≤ Nat.log 2 b := by omega
  refine ⟨hL, by omega, ?_, hb0, two_pow_le_of_logJ hb0 hL⟩
  exact (Nat.pow_le_pow_right hGpos (by norm_num)).trans hG

/-- `b ^ Y ≥ b⁸ (kb)^(b+1)` and `5 ≤ λ'` -/
theorem YV_pow {b k : ℕ} (hb : 2 ≤ b) (hk : b ^ 4 ≤ k) :
    b ^ 8 * (k * b) ^ (b + 1) ≤ b ^ YV b k ∧ 5 ≤ lamV b k ∧ k * b ≤ b ^ lamV b k := by
  have hb1 : 1 < b := by omega
  have hkb : k * b ≤ b ^ lamV b k := Nat.le_pow_clog hb1 _
  have h5 : 5 ≤ lamV b k := by
    by_contra h
    have h4 : b ^ lamV b k ≤ b ^ 4 := Nat.pow_le_pow_right (by omega) (by omega)
    have hpos : 0 < b ^ 4 := pow_pos (by omega) _
    have h6 : b ^ 4 * b ≤ k * b := Nat.mul_le_mul_right _ hk
    have h7 : b ^ 4 * 2 ≤ b ^ 4 * b := Nat.mul_le_mul_left _ hb
    omega
  refine ⟨?_, h5, hkb⟩
  unfold YV
  calc b ^ 8 * (k * b) ^ (b + 1) ≤ b ^ 8 * (b ^ lamV b k) ^ (b + 1) :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hkb _)
    _ = b ^ (8 + (b + 1) * lamV b k) := by
        rw [show 8 + (b + 1) * lamV b k = 8 + lamV b k * (b + 1) by ring, pow_add b 8,
          pow_mul b (lamV b k)]

/-! ### Auxiliary lemmas of leg P (own statements) -/

/-- `2^46 (L+1)² ≤ 2^L` for `L ≥ 120` -/
theorem big_L {L : ℕ} (hL : 120 ≤ L) : 2 ^ 46 * (L + 1) ^ 2 ≤ 2 ^ L := by
  have h1 : L + 1 ≤ 8 * (L / 4) := by omega
  have h2 : L / 4 < 2 ^ (L / 4) := (L / 4).lt_two_pow_self
  have e3 : 2 ^ (L / 4 + 3) = 8 * 2 ^ (L / 4) := by rw [pow_add]; ring
  have h3 : L + 1 ≤ 2 ^ (L / 4 + 3) := by omega
  have h4 : (L + 1) ^ 2 ≤ 2 ^ (2 * (L / 4) + 6) := by
    calc (L + 1) ^ 2 ≤ (2 ^ (L / 4 + 3)) ^ 2 := Nat.pow_le_pow_left h3 2
      _ = 2 ^ (2 * (L / 4) + 6) := by rw [← pow_mul]; congr 1; ring
  calc 2 ^ 46 * (L + 1) ^ 2 ≤ 2 ^ 46 * 2 ^ (2 * (L / 4) + 6) := Nat.mul_le_mul_left _ h4
    _ = 2 ^ (2 * (L / 4) + 52) := by rw [← pow_add]; congr 1; ring
    _ ≤ 2 ^ L := Nat.pow_le_pow_right (by norm_num) (by omega)

/-- the master inequality (BLUEPRINT-V V-D5) in the form used: `b³ λ'² ≤ 25 k` -/
theorem k_master {b k : ℕ} (hb : 4 ≤ b) (hk : b ^ 4 ≤ k) :
    b ^ 3 * lamV b k ^ 2 ≤ 25 * k := by
  obtain ⟨-, h5, -⟩ := YV_pow (by omega : 2 ≤ b) hk
  have hk1 : 1 ≤ k := le_trans (Nat.one_le_pow _ _ (by omega)) hk
  have hkb1 : 1 < k * b := by
    have : 1 * 4 ≤ k * b := Nat.mul_le_mul hk1 hb
    omega
  have hlt := Nat.pow_pred_clog_lt_self b hkb1
  change b ^ (lamV b k).pred < k * b at hlt
  generalize lamV b k = l at h5 hlt ⊢
  obtain ⟨n, rfl⟩ : ∃ n, l = n + 4 := ⟨l - 4, by omega⟩
  have hn : 1 ≤ n := by omega
  have e : (n + 4).pred = (n + 2) + 1 := rfl
  rw [e, pow_succ] at hlt
  have h1 : b ^ (n + 2) < k := Nat.lt_of_mul_lt_mul_right hlt
  have h2 : n ≤ 2 ^ (n - 1) := by have := (n - 1).lt_two_pow_self; omega
  have h3 : n ^ 2 ≤ b ^ (n - 1) := by
    calc n ^ 2 ≤ (2 ^ (n - 1)) ^ 2 := Nat.pow_le_pow_left h2 2
      _ = 4 ^ (n - 1) := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
      _ ≤ b ^ (n - 1) := Nat.pow_le_pow_left hb _
  have e2 : b ^ (n + 2) = b ^ 3 * b ^ (n - 1) := by rw [← pow_add]; congr 1; omega
  have h4 : b ^ 3 * n ^ 2 ≤ k := by
    rw [e2] at h1; exact (Nat.mul_le_mul_left _ h3).trans h1.le
  have h5' : (n + 4) ^ 2 ≤ 25 * n ^ 2 := by nlinarith
  calc b ^ 3 * (n + 4) ^ 2 ≤ b ^ 3 * (25 * n ^ 2) := Nat.mul_le_mul_left _ h5'
    _ = 25 * (b ^ 3 * n ^ 2) := by ring
    _ ≤ 25 * k := Nat.mul_le_mul_left _ h4

theorem tauV_eq (b k : ℕ) : tauJ (mV b k) 446 = 447 * YV b k := by
  unfold tauJ; rw [mV_add]; ring

theorem K1V_eq (b k : ℕ) : K1J (mV b k) 446 = 37548 * YV b k + 2 := by
  unfold K1J; rw [tauV_eq]; ring

theorem K2V_eq (b k : ℕ) : K2J (mV b k) 446 = 103704 * YV b k + 3 := by
  unfold K2J; rw [tauV_eq]; ring

theorem DV_eq (b k : ℕ) : DV b k = (37548 * YV b k + 2) * (Nat.log 2 b + 1) := by
  rw [DV_def]; unfold DJ; rw [K1V_eq]

theorem DV_ge {b k : ℕ} (hL : 4 ≤ Nat.log 2 b) : 5 * K1J (mV b k) 446 ≤ DV b k := by
  rw [DV_def]; unfold DJ
  rw [Nat.mul_comm 5]
  exact Nat.mul_le_mul_left _ (by omega)

/-- the arithmetic of `DV_facts` and `w2_room` in the free parameters -/
theorem arithV {b l L k Y D : ℕ} (hb : 4 ≤ b) (hl : 5 ≤ l) (hkl : b ^ 3 * l ^ 2 ≤ 25 * k)
    (hbig : 2 ^ 46 * (L + 1) ^ 2 ≤ b) (hY : Y = 8 + (b + 1) * l)
    (hD : D = (37548 * Y + 2) * (L + 1)) :
    b ≤ 4 * D ∧ 20 * (4 * D + 46 * b) ^ 2 ≤ k ∧
      3 * (2 * D + (37548 * Y + 2 + 2) * (7 * (448 * Y + 2) * (L + 1))) ≤ k := by
  have e1 : (b + 1) * l = b * l + l := by ring
  have h4l : 4 * l ≤ b * l := Nat.mul_le_mul_right _ hb
  have hbl : b ≤ b * l := Nat.le_mul_of_pos_right _ (by omega)
  have hYu : Y ≤ 2 * (b * l) := by omega
  have hbY : b ≤ Y := by omega
  generalize hv : L + 1 = v at hbig hD ⊢
  have hv1 : 1 ≤ v := by omega
  have hD1 : 37548 * Y + 2 ≤ D := by rw [hD]; exact Nat.le_mul_of_pos_right _ hv1
  have hDu : D ≤ 75098 * (b * l * v) := by
    rw [hD]
    calc (37548 * Y + 2) * v ≤ (75098 * (b * l)) * v := Nat.mul_le_mul_right _ (by omega)
      _ = 75098 * (b * l * v) := by ring
  have hblv : b * l ≤ b * l * v := Nat.le_mul_of_pos_right _ hv1
  have hQ : b * l * v ≤ (b * l) * (b * l * v) := Nat.le_mul_of_pos_left _ (by omega)
  clear hD hY e1
  refine ⟨by omega, ?_, ?_⟩
  · have hA : 4 * D + 46 * b ≤ 300438 * (b * l * v) := by omega
    have hA2 : (4 * D + 46 * b) ^ 2 ≤ 300438 ^ 2 * ((b * l) ^ 2 * v ^ 2) := by
      calc (4 * D + 46 * b) ^ 2 ≤ (300438 * (b * l * v)) ^ 2 := Nat.pow_le_pow_left hA 2
        _ = 300438 ^ 2 * ((b * l) ^ 2 * v ^ 2) := by ring
    have hB : 500 * 300438 ^ 2 * v ^ 2 ≤ b :=
      le_trans (Nat.mul_le_mul_right _ (by norm_num)) hbig
    have hC : 25 * (20 * (4 * D + 46 * b) ^ 2) ≤ 25 * k := by
      calc 25 * (20 * (4 * D + 46 * b) ^ 2)
          ≤ 25 * (20 * (300438 ^ 2 * ((b * l) ^ 2 * v ^ 2))) :=
            Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hA2)
        _ = (b * l) ^ 2 * (500 * 300438 ^ 2 * v ^ 2) := by ring
        _ ≤ (b * l) ^ 2 * b := Nat.mul_le_mul_left _ hB
        _ = b ^ 3 * l ^ 2 := by ring
        _ ≤ 25 * k := hkl
    omega
  · have hK : 37548 * Y + 2 + 2 ≤ 75100 * (b * l) := by omega
    have hX : 7 * (448 * Y + 2) * v ≤ 6300 * (b * l * v) := by
      calc 7 * (448 * Y + 2) * v ≤ (6300 * (b * l)) * v := Nat.mul_le_mul_right _ (by omega)
        _ = 6300 * (b * l * v) := by ring
    have hP : (37548 * Y + 2 + 2) * (7 * (448 * Y + 2) * v)
        ≤ 473130000 * ((b * l) * (b * l * v)) := by
      calc (37548 * Y + 2 + 2) * (7 * (448 * Y + 2) * v)
          ≤ (75100 * (b * l)) * (6300 * (b * l * v)) := Nat.mul_le_mul hK hX
        _ = 473130000 * ((b * l) * (b * l * v)) := by ring
    have hvv : v ≤ v ^ 2 := by nlinarith
    have hB' : 35496014700 * v ≤ b :=
      le_trans (Nat.mul_le_mul (by norm_num) hvv) hbig
    have hC : 25 * (1419840588 * ((b * l) * (b * l * v))) ≤ 25 * k := by
      calc 25 * (1419840588 * ((b * l) * (b * l * v)))
          = (b * l) ^ 2 * (35496014700 * v) := by ring
        _ ≤ (b * l) ^ 2 * b := Nat.mul_le_mul_left _ hB'
        _ = b ^ 3 * l ^ 2 := by ring
        _ ≤ 25 * k := hkl
    omega

/-- the size facts every lemma below starts from, free of the big exponent -/
theorem sizeV' {b G k : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k) :
    5364 ≤ Nat.log 2 b ∧ 5369 ≤ G ∧ G ^ 446 ≤ b ∧ b ≠ 0 ∧ 4096 ≤ b ∧
      2 ^ 46 * (Nat.log 2 b + 1) ^ 2 ≤ b ∧ b ^ 3 * lamV b k ^ 2 ≤ 25 * k ∧ 5 ≤ lamV b k ∧
      k * b ≤ b ^ lamV b k := by
  obtain ⟨hL, h5369, h446, hb0, -⟩ := sizeV hG hG1
  clear hG
  have hbig : 2 ^ 46 * (Nat.log 2 b + 1) ^ 2 ≤ b :=
    (big_L (by omega)).trans (Nat.pow_log_le_self 2 hb0)
  have h4096 : 4096 ≤ b := by
    have := two_pow_le_of_logJ hb0 (n := 12) (by omega)
    norm_num at this; omega
  obtain ⟨-, hl, hkl⟩ := YV_pow (by omega : 2 ≤ b) hk
  exact ⟨hL, h5369, h446, hb0, h4096, hbig, k_master (by omega) hk, hl, hkl⟩

/-- `k` against the edge (PROOF Lemma 4.1 (c), (d)): `b ≤ 4D` and `20 (4D + 46 b)² ≤ k` -/
theorem DV_facts {b G k : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k) :
    b ≤ 4 * DV b k ∧ 20 * (4 * DV b k + 46 * b) ^ 2 ≤ k := by
  obtain ⟨-, -, -, -, h4096, hbig, hkl, hl, -⟩ := sizeV' hG hG1 hk
  clear hG
  have := arithV (Y := YV b k) (by omega) hl hkl hbig rfl (DV_eq b k)
  exact ⟨this.1, this.2.1⟩

/-- PROOF Lemma 4.1 (e) in the form `etaV` needs -/
theorem w2_room {b G k w₂ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : k * b ≤ 3 * w₂) :
    2 * DV b k + (K1J (mV b k) 446 + 2) * (7 * (448 * YV b k + 2) * (Nat.log 2 b + 1)) ≤ w₂ := by
  obtain ⟨-, -, -, -, h4096, hbig, hkl, hl, -⟩ := sizeV' hG hG1 hk
  clear hG
  have h3 := (arithV (Y := YV b k) (by omega) hl hkl hbig rfl (DV_eq b k)).2.2
  rw [K1V_eq]
  have : k ≤ k * b := Nat.le_mul_of_pos_right _ (by omega)
  omega

/-- ladder's `hsmall_termJ` for an arbitrary natural `Gn` -/
theorem hsmall_termV {b Gn m r : ℕ} (h1227 : 2 ^ 1227 ≤ b) (hG1 : 1 ≤ Gn)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (j : ℕ) :
    8 * (Gn : ℝ) ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        / (TJ b m r j : ℝ)
      ≤ 2 ^ (r + 3) * (Gn : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * (1 / 2 : ℝ) ^ j := by
  have hb2 : 2 ≤ b := by
    have := (Nat.pow_le_pow_right (by norm_num : 0 < 2) (by norm_num : 1 ≤ 1227)).trans h1227
    simpa using this
  have hX1 : 1 ≤ b ^ (m + 4) * 2 ^ (j + 1) :=
    Nat.mul_pos (pow_pos (by omega) _) (pow_pos (by norm_num) _)
  have hs := sigma_le_arcs hb2 h1227 hG hX1 hG1
  clear hG
  have hcast : ((TJ b m r j : ℕ) : ℝ) = ((b : ℝ) ^ (m + 4) * 2 ^ j) ^ (r + 1) := by
    unfold TJ; push_cast; ring
  rw [hcast]
  have hbR : (0 : ℝ) < (b : ℝ) ^ (m + 4) := pow_pos (by exact_mod_cast (by omega : 0 < b)) _
  exact hsmall_real hbR (Nat.cast_nonneg _) (by exact_mod_cast hs)

/-- ladder's `hsmallJ` for an arbitrary natural `Gn` -/
theorem hsmallV {b Gn m r : ℕ} (h1227 : 2 ^ 1227 ≤ b) (hG1 : 1 ≤ Gn)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (J : ℕ) :
    ∑ j ∈ range J,
      8 * (Gn : ℝ) ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        / (TJ b m r j : ℝ)
      ≤ 2 ^ (r + 4) * (Gn : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) := by
  calc _ ≤ ∑ j ∈ range J, 2 ^ (r + 3) * (Gn : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * (1 / 2 : ℝ) ^ j :=
        Finset.sum_le_sum fun j _ => hsmall_termV h1227 hG1 hG j
    _ = 2 ^ (r + 3) * (Gn : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * ∑ j ∈ range J, (1 / 2 : ℝ) ^ j := by
        rw [Finset.mul_sum]
    _ ≤ 2 ^ (r + 3) * (Gn : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * 2 := by
        gcongr; exact sum_geometric_two_le J
    _ = 2 ^ (r + 4) * (Gn : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) := by ring

/-- `G ^ (446·447) ≤ b ^ 446` from `G ^ 447 ≤ b` -/
theorem G447V {b G : ℕ} (hG : G ^ 447 ≤ b) : G ^ (446 * (446 + 1)) ≤ b ^ 446 := by
  calc G ^ (446 * (446 + 1)) = (G ^ 447) ^ 446 := by rw [← pow_mul]
    _ ≤ b ^ 446 := Nat.pow_le_pow_left hG 446

/-- `HypL` for the fixed base (PROOF Lemma 4.2) -/
theorem hypV {b G k w₂ w₃ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : k * b ≤ 3 * w₂) (hw23 : w₂ ≤ w₃) :
    HypL b w₂ w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (b ^ tauJ (mV b k) 446)
      (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
      (G : ℝ) (TJ b (mV b k) 446) (2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k) := by
  have hroom := w2_room hG hG1 hk hw
  have hG447 := G447V hG
  obtain ⟨hL, h5369, h446, hb0, h4096, -, -, -, -⟩ := sizeV' hG hG1 hk
  clear hG
  have hG1' : 1 ≤ G := by omega
  have h1227 : 2 ^ 1227 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have hsm := hsmallV (m := mV b k) h1227 hG1' hG447
  clear hG447
  have hb1 : 1 ≤ b := by omega
  have hD5 := DV_ge (b := b) (k := k) (by omega)
  have hK1 := hD5; have hK2 := hD5
  unfold K1J at hK1 hK2
  have p257 : 2 ^ 257 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have p31 : 2 ^ 31 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have p710 : 2 ^ (707 + 2 + 1) ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have p74 : 2 ^ (73 + 1) ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have hQ2 : QT b 257 84 1 (b ^ tauJ (mV b k) 446) ≤ b ^ K1J (mV b k) 446 :=
    hQJ hb1 p257 (by unfold K1J; omega)
  have hQ3 : QT b 31 10 1 (b ^ tauJ (mV b k) 446) ≤ b ^ K1J (mV b k) 446 :=
    hQJ hb1 p31 (by unfold K1J; omega)
  have hV2 : VT b (707 + 2) 232 2 (b ^ tauJ (mV b k) 446) ≤ b ^ K2J (mV b k) 446 :=
    hVJ hb1 p710 (by unfold K2J; omega)
  have hV3 : VT b 73 26 2 (b ^ tauJ (mV b k) 446) ≤ b ^ K2J (mV b k) 446 :=
    hVJ hb1 p74 (by unfold K2J; omega)
  have hsmall : ∀ J : ℕ, ∑ j ∈ range J,
      8 * (G : ℝ) ^ (psA b (QT b 257 84 1 (TJ b (mV b k) 446 (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b (mV b k) 446 (j + 1)))
          + psA b (QT b 31 10 1 (TJ b (mV b k) 446 (j + 1)))
            (VT b 73 26 2 (TJ b (mV b k) 446 (j + 1))))
        / (TJ b (mV b k) 446 j : ℝ) ≤ 2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k := by
    intro J
    have h := hsm J
    rw [mV_add] at h
    exact h
  exact
    { hb := by omega
      hw2 := by omega
      hw3 := by omega
      hT0 := Nat.one_le_pow _ _ hb1
      hQ2 := hQ2
      hQ3 := hQ3
      hV2 := hV2
      hV3 := hV3
      hD := by unfold K2J; omega
      hLam := by rw [DV_def]; exact stabIndex_log (by omega) _
      hp2 := hpJ (by omega) hQ2 (by unfold K1J; omega)
      hs2 := hsJ (by omega) hV2 (by unfold K2J; omega)
      hp3 := hpJ (by omega) hQ3 (by unfold K1J; omega)
      hs3 := hsJ (by omega) hV3 (by unfold K2J; omega)
      hTmono := TJ_strictMono hb1 _ _
      hT := by simp [TJ, tauJ, pow_mul]
      hsmall := hsmall }

/-- the first term of `etaL` when `N ≤ B ^ l`: `3π·N·B^K/B^D ≤ 1/B^Y` -/
theorem eta_term1V {B N : ℝ} {K D l Y : ℕ} (hB : 12 ≤ B) (hN0 : 0 ≤ N) (hN : N ≤ B ^ l)
    (hD : K + 2 + l + Y ≤ D) : 3 * Real.pi * N * B ^ K / B ^ D ≤ 1 / B ^ Y := by
  have hB0 : 0 < B := by linarith
  have hB1 : 1 ≤ B := by linarith
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  have hpi : 3 * Real.pi ≤ B * B := by nlinarith [Real.pi_le_four, Real.pi_pos]
  have h1 : 3 * Real.pi * N ≤ B * B * B ^ l :=
    mul_le_mul hpi hN hN0 (by positivity)
  calc 3 * Real.pi * N * B ^ K * B ^ Y ≤ B * B * B ^ l * B ^ K * B ^ Y := by gcongr
    _ = B ^ (K + 2 + l + Y) := by ring
    _ ≤ B ^ D := pow_le_pow_right₀ hB1 hD

/-- the second term of `etaL` at `ρ = 9/10`: `(9/10)^n ≤ 1/b^Y` once `n ≥ 7 Y (L+1)` -/
theorem eta_term2V {b L Y n : ℕ} (hb : 1 ≤ b) (hbL : b < 2 ^ (L + 1))
    (hn : 7 * (Y * (L + 1)) ≤ n) :
    (9 / 10 : ℝ) ^ n ≤ 1 / (b : ℝ) ^ Y := by
  have hbR : (b : ℝ) ≤ (2 : ℝ) ^ (L + 1) := by exact_mod_cast hbL.le
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  calc (9 / 10 : ℝ) ^ n ≤ (9 / 10 : ℝ) ^ (7 * (Y * (L + 1))) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) hn
    _ = ((9 / 10 : ℝ) ^ 7) ^ (Y * (L + 1)) := pow_mul _ _ _
    _ ≤ (1 / 2 : ℝ) ^ (Y * (L + 1)) := pow_le_pow_left₀ (by norm_num) (by norm_num) _
    _ = 1 / ((2 : ℝ) ^ (L + 1)) ^ Y := by rw [one_div_pow, ← pow_mul, mul_comm Y]
    _ ≤ 1 / (b : ℝ) ^ Y :=
        one_div_le_one_div_of_le (pow_pos hb0 _) (pow_le_pow_left₀ hb0.le hbR _)

/-- `η_w ≤ 3/b^(447Y+1)` for `w₂ ≤ w ≤ kb` (PROOF Prop. 4.3, the η part) -/
theorem etaV {b G k w₂ w : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw2 : k * b ≤ 3 * w₂) (hw : w₂ ≤ w) (hwk : w ≤ k * b) :
    etaL b w (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (9 / 10)
      ≤ 3 / (b : ℝ) ^ (446 * YV b k + mV b k + 5) := by
  have hroom := w2_room hG hG1 hk hw2
  obtain ⟨hL, -, -, hb0, h4096, -, -, hl5, hkbl⟩ := sizeV' hG hG1 hk
  clear hG
  have hD5 := DV_ge (b := b) (k := k) (by omega)
  rw [K1V_eq] at hD5 hroom
  have hK2 := K2V_eq b k
  have hexp : 446 * YV b k + mV b k + 5 = 447 * YV b k + 1 := by
    have := mV_add b k; omega
  rw [hexp]
  have hlY : lamV b k ≤ YV b k := by
    unfold YV
    have : lamV b k ≤ (b + 1) * lamV b k := Nat.le_mul_of_pos_left _ (by omega)
    omega
  have hDY : K2J (mV b k) 446 + 2 + lamV b k + (447 * YV b k + 1) ≤ DV b k := by omega
  have hbR : (12 : ℝ) ≤ b := by exact_mod_cast (by omega : 12 ≤ b)
  have hN : ((w - 2 * DV b k : ℕ) : ℝ) ≤ (b : ℝ) ^ lamV b k := by
    exact_mod_cast (by omega : w - 2 * DV b k ≤ b ^ lamV b k)
  have t1 := eta_term1V hbR (Nat.cast_nonneg _) hN hDY
  have hnb : 7 * ((447 * YV b k + 1) * (Nat.log 2 b + 1))
      ≤ (w - 2 * DV b k) / (K1J (mV b k) 446 + 2) := by
    rw [K1V_eq, Nat.le_div_iff_mul_le (by omega)]
    have a1 : (447 * YV b k + 1) * (Nat.log 2 b + 1) ≤ (448 * YV b k + 2) * (Nat.log 2 b + 1) :=
      Nat.mul_le_mul_right _ (by omega)
    have a2 : 7 * (448 * YV b k + 2) * (Nat.log 2 b + 1)
        = 7 * ((448 * YV b k + 2) * (Nat.log 2 b + 1)) := by ring
    generalize (448 * YV b k + 2) * (Nat.log 2 b + 1) = X at a1 a2
    generalize (447 * YV b k + 1) * (Nat.log 2 b + 1) = Z at a1
    rw [a2] at hroom
    have a3 : 7 * Z * (37548 * YV b k + 2 + 2) ≤ (37548 * YV b k + 2 + 2) * (7 * X) := by
      rw [Nat.mul_comm (7 * Z)]; exact Nat.mul_le_mul_left _ (by omega)
    omega
  have t2 := eta_term2V (by omega : 1 ≤ b) (Nat.lt_pow_succ_log_self (by norm_num) b) hnb
  unfold etaL
  have e3 : (3 : ℝ) / (b : ℝ) ^ (447 * YV b k + 1)
      = 1 / (b : ℝ) ^ (447 * YV b k + 1) + 2 * (1 / (b : ℝ) ^ (447 * YV b k + 1)) := by
    ring
  rw [e3]
  exact add_le_add t1 (mul_le_mul_of_nonneg_left t2 (by norm_num))

/-- `E_small + E_big ≤ b^(2−Y)` (PROOF Prop. 4.3, final lines; ladder's `eaddJ` pattern) -/
theorem eaddV {b G k w₂ w₃ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : w₂ + w₃ = k * b) (hw2 : k * b ≤ 3 * w₂) (hw23 : w₂ ≤ w₃) :
    2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k
        + EbigL b w₂ w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (b ^ tauJ (mV b k) 446)
            (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2) (G : ℝ) (9 / 10)
      ≤ 1 / (b : ℝ) ^ (YV b k - 2) := by
  have he2 := etaV hG hG1 hk hw2 le_rfl (by omega : w₂ ≤ k * b)
  have he3 := etaV hG hG1 hk hw2 hw23 (by omega : w₃ ≤ k * b)
  have hG447 := G447V hG
  obtain ⟨hL, h5369, h446, hb0, h4096, -, -, -, -⟩ := sizeV' hG hG1 hk
  clear hG
  have hG1' : 1 ≤ G := by omega
  have h1227 : 2 ^ 1227 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have hb2 : 2 ≤ b := by omega
  have hX1 : 1 ≤ b ^ (mV b k + 4) := Nat.one_le_pow _ _ (by omega)
  have hs := sigma_le_arcs hb2 h1227 hG447 hX1 hG1'
  clear hG447
  rw [← pow_mul b (mV b k + 4) 446] at hs
  have e4 : b ^ ((mV b k + 4) * 446) = b ^ (446 * YV b k) := by
    rw [mV_add, Nat.mul_comm]
  rw [e4] at hs
  have hTau : b ^ tauJ (mV b k) 446 = (b ^ (mV b k + 4)) ^ (446 + 1) := by
    unfold tauJ; rw [pow_mul]
  have h4096G : 2 ^ 12 ≤ G := le_trans (by norm_num) h5369
  have hPE : 2 * (2 ^ 450 * G ^ 14) ≤ b := by
    calc 2 * (2 ^ 450 * G ^ 14) = 2 ^ (450 + 1) * G ^ 14 := by rw [← mul_assoc, ← pow_succ']
      _ ≤ 2 ^ (12 * 38) * G ^ 14 :=
          Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) (by norm_num))
      _ = (2 ^ 12) ^ 38 * G ^ 14 := by rw [pow_mul]
      _ ≤ G ^ 38 * G ^ 14 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left h4096G 38)
      _ = G ^ 52 := by rw [← pow_add]
      _ ≤ b := (Nat.pow_le_pow_right (by omega) (by norm_num)).trans h446
  have h48 : 48 * G ^ 14 ≤ b := by
    calc 48 * G ^ 14 ≤ G * G ^ 14 := Nat.mul_le_mul_right _ (by omega)
      _ = G ^ 15 := by ring
      _ ≤ b := (Nat.pow_le_pow_right (by omega) (by norm_num)).trans h446
  have he0 : 0 ≤ etaL b w₂ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (9 / 10)
      + etaL b w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (9 / 10) := by
    unfold etaL
    have := Real.pi_pos
    positivity
  have hY2 : YV b k - 2 = mV b k + 2 := by have := mV_add b k; omega
  have hYb : (b : ℝ) ^ YV b k = (b : ℝ) ^ (mV b k + 4) := by rw [mV_add]
  unfold EbigL
  rw [hTau, hY2, hYb]
  refine eadd_finalJ (n := 446 * YV b k) (m := mV b k) ?_ (by positivity) (by positivity) ?_ ?_
    (by positivity) ?_ he2 he3 he0
  · exact_mod_cast (by omega : 1 ≤ b)
  · exact_mod_cast hPE
  · exact_mod_cast h48
  · exact_mod_cast hs

end KNice5
