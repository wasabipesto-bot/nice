import F12C.Scale
import F12C.Binary
import F12C.Decomp

/-!
# F12C.Long: the long case, `m < w·16·Λ^36` (BLUEPRINT-F12C §6.3, §6.4)

Reused unchanged from `F12B.Long`: `mixed_gcd`, `mixed_ne`, `form_relation`, `lg_absorb`,
`lg_zabsorb`, `lg_gcd_num`, `lg_not_dvd`, `lg_gcd_cube`, `lg_abs_mul`, `lg_gcd_le`, `lg_sign`.
The statements below are those of F12B with the new ledger (exponents of `Λ = LL (b - 1)`).
Every row of the ledger is stated as `x ≤ Λ ^ k`; numerals are absorbed by `lgc_nabsorb`,
`lgc_nsize` (ℕ, through `Large.absorb`, `Large.pow_le`) and `lgc_zabsorb` (ℤ).
-/

namespace F12C

open Finset WeylTop F12B

/-! ### Absorption helpers (leg LONG, runner CL) -/

/-- `c·Λ^k ≤ Λ^l` for `c ≤ (2^24)^s`, `k + s ≤ l` -/
theorem lgc_nabsorb {b : ℕ} (hB : Large b) {c : ℕ} (s : ℕ) (hc : c ≤ (2 ^ 24) ^ s) (k l : ℕ)
    (hkl : k + s ≤ l) : c * LL (b - 1) ^ k ≤ LL (b - 1) ^ l :=
  (hB.absorb hc k).trans (Nat.pow_le_pow_right (lt_of_lt_of_le (by norm_num) hB.1) hkl)

/-- `c·Λ^k ≤ m` for `c ≤ (2^24)^s`, `k + s ≤ l ≤ 670000` -/
theorem lgc_nsize {b : ℕ} (hB : Large b) {c : ℕ} (s : ℕ) (hc : c ≤ (2 ^ 24) ^ s) (k l : ℕ)
    (hkl : k + s ≤ l) (hl : l ≤ 670000) : c * LL (b - 1) ^ k ≤ b - 1 :=
  (lgc_nabsorb hB s hc k l hkl).trans (hB.pow_le hl)

/-- the same absorption in `ℤ`, for `t ≥ 2^24` -/
theorem lgc_zabsorb {t c : ℤ} (ht : 2 ^ 24 ≤ t) (_hc0 : 0 ≤ c) (s : ℕ) (hc : c ≤ (2 ^ 24) ^ s)
    (k l : ℕ) (hkl : k + s ≤ l) : c * t ^ k ≤ t ^ l := by
  have ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have ht1 : (1 : ℤ) ≤ t := le_trans (by norm_num) ht
  have h1 : ((2 : ℤ) ^ 24) ^ s ≤ t ^ s := pow_le_pow_left₀ (by norm_num) ht s
  calc c * t ^ k ≤ t ^ s * t ^ k := mul_le_mul_of_nonneg_right (hc.trans h1) (pow_nonneg ht0 k)
    _ = t ^ (k + s) := by rw [← pow_add, add_comm]
    _ ≤ t ^ l := pow_le_pow_right₀ ht1 hkl

theorem lg_w_large_c {b u v : ℕ} (hB : Large b)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    LL (b - 1) < min u v ∧ 2 ^ 24 ≤ LL (b - 1) := by
  refine ⟨?_, hB.1⟩
  by_contra hcon
  have h1 : min u v * (16 * LL (b - 1) ^ 36) ≤ LL (b - 1) * (16 * LL (b - 1) ^ 36) :=
    Nat.mul_le_mul_right _ (not_lt.mp hcon)
  have e : LL (b - 1) * (16 * LL (b - 1) ^ 36) = 16 * LL (b - 1) ^ 37 := by ring
  rw [e] at h1
  have h2 : 16 * LL (b - 1) ^ 37 ≤ b - 1 := lgc_nsize hB 1 (by norm_num) 37 38 le_rfl (by norm_num)
  exact absurd (lt_of_lt_of_le hw (h1.trans h2)) (lt_irrefl _)

theorem long_gcd_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2 := by
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  obtain ⟨hwT, hL⟩ := lg_w_large_c hB hw
  have h12 : 12 ≤ min u v := by
    have : (12 : ℕ) ≤ 2 ^ 24 := by norm_num
    omega
  have hlt : 2 * (16 * LL (b - 1) ^ 36) < b - 1 := by
    have h1 : 32 * LL (b - 1) ^ 36 < LL (b - 1) * LL (b - 1) ^ 36 :=
      Nat.mul_lt_mul_of_pos_right (by omega) (pow_pos (by omega) _)
    have e : LL (b - 1) * LL (b - 1) ^ 36 = 1 * LL (b - 1) ^ 37 := by ring
    have h2 : 1 * LL (b - 1) ^ 37 ≤ b - 1 := lgc_nsize hB 0 (by norm_num) 37 37 le_rfl (by norm_num)
    omega
  -- the high run: square block at `L + v`
  have hmA : (u + v) + v ∈ jvals (je2 u v) := Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩
  have hgA := anchor_gcd hb8 hu ha hc hT hN _ hmA
  rw [X2_top le_rfl (by omega)] at hgA
  have hA2 : Int.gcd ((a : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 2 * (16 * LL (b - 1) ^ 36) := by
    have := (end_hi (by omega) hu hT).1
    exact lg_gcd_num (by have := min_le_left u v; omega) hw h12 hgA
  -- the low run: square block at `0`
  have hmC : 0 ∈ jvals (je2 u v) := Finset.mem_image.mpr ⟨5, Finset.mem_univ _, rfl⟩
  have hgC := anchor_gcd hb8 hu ha hc hT hN _ hmC
  rw [X2_bot (by omega), Int.neg_gcd] at hgC
  have hC2 : Int.gcd ((c : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 2 * (16 * LL (b - 1) ^ 36) := by
    have := (end_lo (by omega) hu hT).1
    exact lg_gcd_num (by have := min_le_right u v; omega) hw h12 hgC
  have sq : ∀ g : ℕ, g ≤ 2 * (16 * LL (b - 1) ^ 36) → g ^ 2 ≤ 1024 * LL (b - 1) ^ 72 :=
    fun g hg => by
      calc g ^ 2 ≤ (2 * (16 * LL (b - 1) ^ 36)) ^ 2 := Nat.pow_le_pow_left hg 2
        _ = 1024 * LL (b - 1) ^ 72 := by ring
  refine ⟨(lg_gcd_cube _ (by omega)).trans (sq _ hA2), (lg_gcd_cube _ (by omega)).trans (sq _ hC2),
    lg_not_dvd (by omega) hlt hA2, lg_not_dvd (by omega) hlt hC2⟩

theorem lg_anchor_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ ε₂ ∈ jvals (je2 u v), ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂ ∧
      b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card := by
  obtain ⟨-, -, hna, hnc⟩ := long_gcd_c hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  have hlen := tworun_len (by omega) hu hT
  have hb5 : b ≤ 5 * (u + v) := by have := hN.1; omega
  obtain ⟨hwT, hL⟩ := lg_w_large_c hB hw
  have h12 : 12 ≤ min u v := by
    have : (12 : ℕ) ≤ 2 ^ 24 := by norm_num
    omega
  rcases le_total v u with hvu | huv
  · refine ⟨(u + v) + v, Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩, ?_, ?_⟩
    · rw [X2_top le_rfl (by omega)]; exact hna
    · have := (end_hi (by omega) hu hT).1
      have := min_le_left u v
      omega
  · refine ⟨0, Finset.mem_image.mpr ⟨5, Finset.mem_univ _, rfl⟩, ?_, ?_⟩
    · rw [X2_bot (by omega), dvd_neg]; exact hnc
    · have := (end_lo (by omega) hu hT).1
      have := min_le_right u v
      omega

/-- forcing on a cube block of length at least `w - 6`, with `A = 40960·Λ^38` -/
theorem lg_force_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36))
    (ε₂ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (h20 : b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card)
    (ε₃ : ℕ) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (h3 : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6)
    (G : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G)
    (hbig : 4 * G ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7 ≤ b - 1) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * (G : ℤ) * (40960 * (LL (b - 1) : ℤ) ^ 38) ^ 3 ∧ τ ≠ 0 ∧
      |τ| ≤ 32 * (G : ℤ) * (40960 * (LL (b - 1) : ℤ) ^ 38) ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  have hL := hB.1
  have hL0 : 0 < LL (b - 1) := lt_of_lt_of_le (by norm_num) hL
  have hA : 1 ≤ 40960 * LL (b - 1) ^ 38 := Nat.succ_le_of_lt (Nat.mul_pos (by norm_num) (pow_pos hL0 _))
  have h12 : 12 * (16 * LL (b - 1) ^ 36) ≤ b - 1 := by
    have h1 : 192 * LL (b - 1) ^ 36 ≤ b - 1 := lgc_nsize hB 1 (by norm_num) 36 37 le_rfl (by norm_num)
    omega
  have hN3 : b ≤ 2 * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * (16 * LL (b - 1) ^ 36) := by
    generalize (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card = N at h3 ⊢
    generalize 16 * LL (b - 1) ^ 36 = S at hw h12 ⊢
    have h1 : min u v * S ≤ (N + 6) * S := Nat.mul_le_mul_right _ h3
    have e : (N + 6) * S = N * S + 6 * S := by ring
    have e2 : 2 * N * S = 2 * (N * S) := by ring
    omega
  have hforce : b * (64 * LL (b - 1) ^ 2 * b)
      ≤ 40960 * LL (b - 1) ^ 38 * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card) := by
    have h := Nat.mul_le_mul_left (64 * LL (b - 1) ^ 2) (Nat.mul_le_mul h20 hN3)
    calc b * (64 * LL (b - 1) ^ 2 * b) = 64 * LL (b - 1) ^ 2 * (b * b) := by ring
      _ ≤ 64 * LL (b - 1) ^ 2 * (20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
          * (2 * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * (16 * LL (b - 1) ^ 36))) := h
      _ = 40960 * LL (b - 1) ^ 38 * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
          * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card) := by ring
  have hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card := by
    apply Nat.mul_pos
    · omega
    · rcases Nat.eq_zero_or_pos (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card with h | h
      · rw [h] at hN3; omega
      · exact h
  obtain ⟨q, τ, h1, h2, h3', h4, h5⟩ :=
    block_relation_lf hb8 hu ha hc hT hN ε₂ ε₃ hε₂ hε₃ hX2 G (40960 * LL (b - 1) ^ 38)
      (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) hG hA le_rfl hbig hpos hforce
  refine ⟨q, τ, h1, ?_, h3', ?_, h5⟩
  · exact_mod_cast h2
  · exact_mod_cast h4

theorem long_ends_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ LL (b - 1) ^ 378 ∧ U ≠ 0 ∧ |U| ≤ LL (b - 1) ^ 378 ∧
      V ≠ 0 ∧ |V| ≤ LL (b - 1) ^ 378 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V := by
  obtain ⟨hga, hgc, -, -⟩ := long_gcd_c hB hu hv ha hc hT hN hw
  obtain ⟨ε₂, hε₂, hX2, h20⟩ := lg_anchor_c hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  have hL := hB.1
  have hbig : 4 * (1024 * LL (b - 1) ^ 72) ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7
      ≤ b - 1 := by
    have e : 4 * (1024 * LL (b - 1) ^ 72) ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7
        = (4 * 1024 ^ 2 * 48 ^ 7 * 40960 ^ 7) * LL (b - 1) ^ 417 := by ring
    rw [e]
    exact lgc_nsize hB 8 (by norm_num) 417 425 le_rfl (by norm_num)
  -- the cube end of the high run
  have hmA : 2 * (u + v) + v ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩
  have hXA : X3 u v a c (2 * (u + v) + v) = (a : ℤ) ^ 3 := X3_top le_rfl (by omega)
  have hlA : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 := by
    have := (end_hi (by omega) hu hT).2
    have := min_le_left u v
    omega
  obtain ⟨q₁, τ₁, hq₁, hq₁', hτ₁, hτ₁', hd₁⟩ := lg_force_c hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _
    hmA hlA (1024 * LL (b - 1) ^ 72) (by rw [hXA]; exact hga) hbig
  rw [hXA] at hd₁
  -- the cube end of the low run
  have hmC : 0 ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨9, Finset.mem_univ _, rfl⟩
  have hXC : X3 u v a c 0 = (c : ℤ) ^ 3 := X3_bot (by omega)
  have hlC : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card + 6 := by
    have := (end_lo (by omega) hu hT).2
    have := min_le_right u v
    omega
  obtain ⟨q₂, τ₂, hq₂, hq₂', hτ₂, hτ₂', hd₂⟩ := lg_force_c hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _
    hmC hlC (1024 * LL (b - 1) ^ 72) (by rw [hXC]; exact hgc) hbig
  rw [hXC] at hd₂
  -- the ledger: `q_i, |τ_i| ≤ 32·1024·40960³·Λ^186 ≤ Λ^189`
  have ht : (2 : ℤ) ^ 24 ≤ ((LL (b - 1) : ℕ) : ℤ) := by exact_mod_cast hL
  push_cast at hq₁' hτ₁' hq₂' hτ₂'
  generalize ((LL (b - 1) : ℕ) : ℤ) = t at ht hq₁' hτ₁' hq₂' hτ₂' ⊢
  have ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have key : ∀ x y : ℤ, x ≤ y → y = (32 * 1024 * 40960 ^ 3) * t ^ 186 → x ≤ t ^ 189 :=
    fun x y hxy hy => hxy.trans (hy.le.trans
      (lgc_zabsorb ht (by norm_num) 3 (by norm_num) 186 189 le_rfl))
  have bq₁ : q₁ ≤ t ^ 189 := key _ _ hq₁' (by ring)
  have bq₂ : q₂ ≤ t ^ 189 := key _ _ hq₂' (by ring)
  have bτ₁ : |τ₁| ≤ t ^ 189 := key _ _ hτ₁' (by ring)
  have bτ₂ : |τ₂| ≤ t ^ 189 := key _ _ hτ₂' (by ring)
  have hp : (0 : ℤ) ≤ t ^ 189 := pow_nonneg ht0 _
  refine ⟨q₁ * q₂, q₂ * τ₁, q₁ * τ₂, by nlinarith, ?_, mul_ne_zero (by omega) hτ₁, ?_,
    mul_ne_zero (by omega) hτ₂, ?_, ?_, ?_⟩
  · calc q₁ * q₂ ≤ t ^ 189 * t ^ 189 := mul_le_mul bq₁ bq₂ (by omega) hp
      _ = t ^ 378 := by ring
  · calc |q₂ * τ₁| = q₂ * |τ₁| := by rw [abs_mul, abs_of_pos (by omega)]
      _ ≤ t ^ 189 * t ^ 189 := mul_le_mul bq₂ bτ₁ (abs_nonneg _) hp
      _ = t ^ 378 := by ring
  · calc |q₁ * τ₂| = q₁ * |τ₂| := by rw [abs_mul, abs_of_pos (by omega)]
      _ ≤ t ^ 189 * t ^ 189 := mul_le_mul bq₁ bτ₂ (abs_nonneg _) hp
      _ = t ^ 378 := by ring
  · have h := hd₁.mul_left q₂
    convert h using 1
    ring
  · have h := hd₂.mul_left q₁
    convert h using 1
    ring

theorem lg_mix_c {t U V : ℤ} (ht : 2 ^ 24 ≤ t) (hU : |U| ≤ t ^ 378) (hV : |V| ≤ t ^ 378) :
    |V ^ 2 * (27 * U - 8 * V)| ≤ 35 * t ^ 1134 := by
  have _ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have h1 : |27 * U - 8 * V| ≤ 35 * t ^ 378 := by
    rw [abs_le] at hU hV ⊢
    constructor <;> linarith [hU.1, hU.2, hV.1, hV.2]
  have h2 : |V ^ 2| ≤ (t ^ 378) ^ 2 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hV 2
  calc |V ^ 2 * (27 * U - 8 * V)| ≤ (t ^ 378) ^ 2 * (35 * t ^ 378) := lg_abs_mul h2 h1
    _ = 35 * t ^ 1134 := by ring

theorem lg_ledger_c {t q r K U V : ℤ} (ht : 2 ^ 24 ≤ t) (hq1 : 1 ≤ q) (hq : q ≤ t ^ 378)
    (hU : |U| ≤ t ^ 378) (hV : |V| ≤ t ^ 378) (hV0 : V ≠ 0) (hr1 : 1 ≤ r)
    (hr : r ≤ t ^ 1251) (hK : |K| ≤ t ^ 1251) :
    (3 * q * r) ^ 2 * V ≠ 0 ∧ |(3 * q * r) ^ 2 * V| ≤ 9 * t ^ 3636 ∧
    |3 * r * (3 * q * r) * V * U| ≤ 9 * t ^ 3636 ∧ |q * (q * K + 2 * r * V) ^ 2| ≤ 9 * t ^ 3636 ∧
    |3 * q * r * V * (q * K + 2 * r * V)| ≤ 9 * t ^ 3636 ∧
    |3 * r * (3 * q * r) * V * V| ≤ 9 * t ^ 3636 := by
  have _ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have aq : |q| ≤ t ^ 378 := by rw [abs_of_pos (by omega)]; exact hq
  have ar : |r| ≤ t ^ 1251 := by rw [abs_of_pos (by omega)]; exact hr
  have a3 : |(3 : ℤ)| ≤ 3 := by norm_num
  have a2 : |(2 : ℤ)| ≤ 2 := by norm_num
  have aB : |3 * q * r| ≤ 3 * t ^ 378 * t ^ 1251 := lg_abs_mul (lg_abs_mul a3 aq) ar
  have aC : |q * K + 2 * r * V| ≤ 3 * t ^ 1629 := by
    have h1 : |q * K| ≤ t ^ 378 * t ^ 1251 := lg_abs_mul aq hK
    have h2 : |2 * r * V| ≤ 2 * t ^ 1251 * t ^ 378 := lg_abs_mul (lg_abs_mul a2 ar) hV
    calc |q * K + 2 * r * V| ≤ |q * K| + |2 * r * V| := abs_add_le _ _
      _ ≤ t ^ 378 * t ^ 1251 + 2 * t ^ 1251 * t ^ 378 := add_le_add h1 h2
      _ = 3 * t ^ 1629 := by ring
  have aB2 : |(3 * q * r) ^ 2| ≤ (3 * t ^ 378 * t ^ 1251) ^ 2 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) aB 2
  have aC2 : |(q * K + 2 * r * V) ^ 2| ≤ (3 * t ^ 1629) ^ 2 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) aC 2
  refine ⟨mul_ne_zero (pow_ne_zero 2 (mul_ne_zero (mul_ne_zero (by norm_num) (by omega))
    (by omega))) hV0, ?_, ?_, ?_, ?_, ?_⟩
  · calc |(3 * q * r) ^ 2 * V| ≤ (3 * t ^ 378 * t ^ 1251) ^ 2 * t ^ 378 := lg_abs_mul aB2 hV
      _ = 9 * t ^ 3636 := by ring
  · calc |3 * r * (3 * q * r) * V * U|
        ≤ 3 * t ^ 1251 * (3 * t ^ 378 * t ^ 1251) * t ^ 378 * t ^ 378 :=
          lg_abs_mul (lg_abs_mul (lg_abs_mul (lg_abs_mul a3 ar) aB) hV) hU
      _ = 9 * t ^ 3636 := by ring
  · calc |q * (q * K + 2 * r * V) ^ 2| ≤ t ^ 378 * (3 * t ^ 1629) ^ 2 := lg_abs_mul aq aC2
      _ = 9 * t ^ 3636 := by ring
  · calc |3 * q * r * V * (q * K + 2 * r * V)|
        ≤ 3 * t ^ 378 * t ^ 1251 * t ^ 378 * (3 * t ^ 1629) := lg_abs_mul (lg_abs_mul aB hV) aC
      _ = 9 * t ^ 3636 := by ring
  · calc |3 * r * (3 * q * r) * V * V|
        ≤ 3 * t ^ 1251 * (3 * t ^ 378 * t ^ 1251) * t ^ 378 * t ^ 378 :=
          lg_abs_mul (lg_abs_mul (lg_abs_mul (lg_abs_mul a3 ar) aB) hV) hV
      _ = 9 * t ^ 3636 := by ring

theorem long_common_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ 9 * LL (b - 1) ^ 3636 ∧
      |r₀| ≤ 9 * LL (b - 1) ^ 3636 ∧ |r₁| ≤ 9 * LL (b - 1) ^ 3636 ∧
      |r₂| ≤ 9 * LL (b - 1) ^ 3636 ∧ |r₃| ≤ 9 * LL (b - 1) ^ 3636 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃ := by
  obtain ⟨q, U, V, hq1, hq, hU0, hU, hV0, hV, hdA, hdC⟩ := long_ends_c hB hu hv ha hc hT hN hw
  obtain ⟨ε₂, hε₂, hX2, h20⟩ := lg_anchor_c hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  have hL := hB.1
  have hbig : 4 * (35 * LL (b - 1) ^ 1134) ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7
      ≤ b - 1 := by
    have e : 4 * (35 * LL (b - 1) ^ 1134) ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7
        = (4 * 35 ^ 2 * 48 ^ 7 * 40960 ^ 7) * LL (b - 1) ^ 2541 := by ring
    rw [e]
    exact lgc_nsize hB 7 (by norm_num) 2541 2548 le_rfl (by norm_num)
  have ht : (2 : ℤ) ^ 24 ≤ ((LL (b - 1) : ℕ) : ℤ) := by exact_mod_cast hL
  have htP : 35 * ((LL (b - 1) : ℕ) : ℤ) ^ 1134 = ((35 * LL (b - 1) ^ 1134 : ℕ) : ℤ) := by
    push_cast; ring
  -- `r, |K| ≤ 32·35·40960³·Λ^1248 ≤ Λ^1251`
  have key : ∀ x y : ℤ, x ≤ y →
      y = (32 * 35 * 40960 ^ 3) * ((LL (b - 1) : ℕ) : ℤ) ^ 1248 →
      x ≤ ((LL (b - 1) : ℕ) : ℤ) ^ 1251 :=
    fun x y hxy hy => hxy.trans (hy.le.trans
      (lgc_zabsorb ht (by norm_num) 3 (by norm_num) 1248 1251 le_rfl))
  have hA' : q * (a : ℤ) ^ 3 ≡ U [ZMOD ((b - 1 : ℕ) : ℤ)] := (Int.modEq_iff_dvd.mpr hdA).symm
  have hC' : q * (c : ℤ) ^ 3 ≡ V [ZMOD ((b - 1 : ℕ) : ℤ)] := (Int.modEq_iff_dvd.mpr hdC).symm
  rcases mixed_ne (V := V) hU0 with hne | hne
  · -- the block `[v, v + w)`: `X₁ = c²(3a - 2c)`
    have hmv : v ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨8, Finset.mem_univ _, rfl⟩
    have hXv : X3 u v a c v = (c : ℤ) ^ 2 * (3 * a - 2 * c) :=
      X3_mid_lo le_rfl (by have := min_le_left u v; have : 1 ≤ min u v := le_min hu hv; omega)
    have hlv : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) v).card + 6 := by
      have := (mid_blocks (by omega) hu hv hT).1
      omega
    have hG : Int.gcd (X3 u v a c v) ((b - 1 : ℕ) : ℤ) ≤ 35 * LL (b - 1) ^ 1134 := by
      rw [hXv]; exact lg_gcd_le (mixed_gcd hdA hdC) hne (lg_mix_c ht hU hV) htP
    obtain ⟨r, K, hr1, hr, hK0, hK, hd⟩ :=
      lg_force_c hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _ hmv hlv _ hG hbig
    rw [hXv] at hd
    push_cast at hr hK
    have hk : r * (3 * (a : ℤ) * (c : ℤ) ^ 2 - 2 * (c : ℤ) ^ 3) ≡ K [ZMOD ((b - 1 : ℕ) : ℤ)] := by
      have := (Int.modEq_iff_dvd.mpr hd).symm
      convert this using 2
      ring
    have hall : _ ∧ _ ∧ _ ∧ _ := Lumen.Lift.allFour hA' hC' hk
    obtain ⟨e₀, e₁, e₂, e₃⟩ := hall
    obtain ⟨hD0, hDb, b₀, b₁, b₂, b₃⟩ :=
      lg_ledger_c ht hq1 hq hU hV hV0 hr1 (key _ _ hr (by ring)) (key _ _ hK (by ring))
    obtain ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
      lg_sign hD0 hDb b₀ b₁ b₂ b₃ e₀.symm.dvd e₁.symm.dvd e₂.symm.dvd e₃.symm.dvd
    exact ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
  · -- the block `[2L + v - w, 2L + v)`: `X₇ = a²(3c - 2a)`
    have hmv : 2 * (u + v) + v - min u v ∈ jvals (je3 u v) := by
      rcases le_total u v with h | h
      · exact Finset.mem_image.mpr ⟨2, Finset.mem_univ _, by
          show (u + v) + 2 * v = _
          rw [min_eq_left h]; omega⟩
      · exact Finset.mem_image.mpr ⟨4, Finset.mem_univ _, by
          show 2 * (u + v) = _
          rw [min_eq_right h]; omega⟩
    have hXv : X3 u v a c (2 * (u + v) + v - min u v) = (a : ℤ) ^ 2 * (3 * c - 2 * a) :=
      X3_mid_hi (by have := min_le_left u v; omega)
        (by have : 1 ≤ min u v := le_min hu hv; omega)
    have hlv : min u v
        ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)).card + 6 := by
      have := (mid_blocks (by omega) hu hv hT).2
      omega
    have hG : Int.gcd (X3 u v a c (2 * (u + v) + v - min u v)) ((b - 1 : ℕ) : ℤ)
        ≤ 35 * LL (b - 1) ^ 1134 := by
      rw [hXv]
      exact lg_gcd_le (mixed_gcd (a := (c : ℤ)) (c := (a : ℤ)) hdC hdA) hne (lg_mix_c ht hV hU) htP
    obtain ⟨r, K, hr1, hr, hK0, hK, hd⟩ :=
      lg_force_c hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _ hmv hlv _ hG hbig
    rw [hXv] at hd
    push_cast at hr hK
    have hk : r * (3 * (c : ℤ) * (a : ℤ) ^ 2 - 2 * (a : ℤ) ^ 3) ≡ K [ZMOD ((b - 1 : ℕ) : ℤ)] := by
      have := (Int.modEq_iff_dvd.mpr hd).symm
      convert this using 2
      ring
    have hall : _ ∧ _ ∧ _ ∧ _ := Lumen.Lift.allFour hC' hA' hk
    obtain ⟨e₀, e₁, e₂, e₃⟩ := hall
    obtain ⟨hD0, hDb, b₀, b₁, b₂, b₃⟩ :=
      lg_ledger_c ht hq1 hq hV hU hU0 hr1 (key _ _ hr (by ring)) (key _ _ hK (by ring))
    have f₁ := e₂.symm.dvd
    have f₂ := e₁.symm.dvd
    rw [mul_comm (c : ℤ) ((a : ℤ) ^ 2)] at f₁
    rw [mul_comm ((c : ℤ) ^ 2) (a : ℤ)] at f₂
    obtain ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
      lg_sign hD0 hDb b₃ b₂ b₁ b₀ e₃.symm.dvd f₁ f₂ e₀.symm.dvd
    exact ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-- the cube end of a long run is quadratic for the multiplier `D`: `m ∤ D·x`, because
`0 < gcd(x, m)·D ≤ 9216·Λ^3708 < Λ^3709 ≤ m` (`dvd_mul_gcd`) -/
theorem lg_inQS_c {b : ℕ} (hB : Large b) {D x : ℤ} (hD1 : 1 ≤ D)
    (hD : D ≤ 9 * (LL (b - 1) : ℤ) ^ 3636)
    (hg : Int.gcd x ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72) :
    ¬ ((b - 1 : ℕ) : ℤ) ∣ D * x := by
  intro hd
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  have hL := hB.1
  have h1 := dvd_mul_gcd (m := b - 1) (by omega) hd
  have hgpos : 0 < Int.gcd x ((b - 1 : ℕ) : ℤ) := Int.gcd_pos_of_ne_zero_right _ (by omega)
  have hgpos' : (0 : ℤ) < (Int.gcd x ((b - 1 : ℕ) : ℤ) : ℤ) := by exact_mod_cast hgpos
  have h2 := Int.le_of_dvd (mul_pos hgpos' (by omega)) h1
  have hg' : ((Int.gcd x ((b - 1 : ℕ) : ℤ) : ℕ) : ℤ) ≤ 1024 * ((LL (b - 1) : ℕ) : ℤ) ^ 72 := by
    exact_mod_cast hg
  have ht : (2 : ℤ) ^ 24 ≤ ((LL (b - 1) : ℕ) : ℤ) := by exact_mod_cast hL
  have h3 : (Int.gcd x ((b - 1 : ℕ) : ℤ) : ℤ) * D
      ≤ 1024 * ((LL (b - 1) : ℕ) : ℤ) ^ 72 * (9 * ((LL (b - 1) : ℕ) : ℤ) ^ 3636) :=
    mul_le_mul hg' hD (by omega) (by positivity)
  have h4 : 1024 * ((LL (b - 1) : ℕ) : ℤ) ^ 72 * (9 * ((LL (b - 1) : ℕ) : ℤ) ^ 3636)
      < ((LL (b - 1) : ℕ) : ℤ) ^ 3709 := by
    have e1 : 1024 * ((LL (b - 1) : ℕ) : ℤ) ^ 72 * (9 * ((LL (b - 1) : ℕ) : ℤ) ^ 3636)
        = 9216 * ((LL (b - 1) : ℕ) : ℤ) ^ 3708 := by ring
    have e2 : ((LL (b - 1) : ℕ) : ℤ) ^ 3709
        = ((LL (b - 1) : ℕ) : ℤ) * ((LL (b - 1) : ℕ) : ℤ) ^ 3708 := by ring
    rw [e1, e2]
    exact mul_lt_mul_of_pos_right (by linarith) (by positivity)
  have h5 : ((LL (b - 1) : ℕ) : ℤ) ^ 3709 ≤ ((b - 1 : ℕ) : ℤ) := by
    exact_mod_cast hB.pow_le (by norm_num : 3709 ≤ 670000)
  linarith

/-- **the long case** -/
theorem long_case_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) : False := by
  obtain ⟨D, r₀, r₁, r₂, r₃, hD1, hD, hr₀, hr₁, hr₂, hr₃, d₀, d₁, d₂, d₃⟩ :=
    long_common_c hB hu hv ha hc hT hN hw
  obtain ⟨hga, hgc, -, -⟩ := long_gcd_c hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.base_large
  have hL := hB.1
  have hL0 : 0 < LL (b - 1) := lt_of_lt_of_le (by norm_num) hL
  obtain ⟨hwT, -⟩ := lg_w_large_c hB hw
  have h12 : 12 ≤ min u v := by
    have : (12 : ℕ) ≤ 2 ^ 24 := by norm_num
    omega
  have hmin := min_le_left u v
  have hmin' := min_le_right u v
  have hlen := tworun_len (by omega) hu hT
  have hb5 : b ≤ 5 * (u + v) := by have := hN.1; omega
  have hb1 : b - 1 + 1 = b := by omega
  -- every cube coefficient satisfies a relation with the multiplier `D` (`form_relation`)
  have hRb : ∀ r : ℤ, |r| ≤ 9 * ((LL (b - 1) : ℕ) : ℤ) ^ 3636 →
      |r| ≤ ((9 * LL (b - 1) ^ 3636 : ℕ) : ℤ) := fun r h => by push_cast; exact h
  have hform : ∀ k, ∃ E : ℤ, |E| ≤ 64 * ((9 * LL (b - 1) ^ 3636 : ℕ) : ℤ) ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c k - E := fun k =>
    form_relation d₀ d₁ d₂ d₃ (hRb _ hr₀) (hRb _ hr₁) (hRb _ hr₂) (hRb _ hr₃) k
  have hRB : 64 * ((9 * LL (b - 1) ^ 3636 : ℕ) : ℤ) ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) := by
    have h : 576 * LL (b - 1) ^ 3636 ≤ LL (b - 1) ^ 3637 :=
      lgc_nabsorb hB 1 (by norm_num) 3636 3637 le_rfl
    have h' : 64 * (9 * LL (b - 1) ^ 3636) ≤ LL (b - 1) ^ 3637 := by omega
    exact_mod_cast h'
  -- the split of the cube junction values by `m ∣ D·X`
  set LS := (jvals (je3 u v)).filter (fun ε => ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c ε) with hLS
  set QS := (jvals (je3 u v)).filter (fun ε => ¬ ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c ε) with hQS
  have hD0 : ((D.toNat : ℕ) : ℤ) = D := Int.toNat_of_nonneg (by omega)
  obtain ⟨Sf, R, hSf, hR, hdec, hRc, hW, hQc, hSf2⟩ := nice_decomp hb8 hu ha hc hT hN QS LS
    (filter_subset _ _) (filter_subset _ _) (disjoint_filter_filter_not _ _ _).symm
    (fun ε hε hd => (mem_filter.mp hε).2 (hd.mul_left D)) D.toNat (by omega)
    (fun ε hε => by rw [hD0]; exact (mem_filter.mp hε).2)
  have hUn : QS ∪ LS = jvals (je3 u v) := by
    rw [Finset.union_comm]
    exact filter_union_filter_not_eq _ _
  rw [hUn, Finset.sdiff_self, Finset.sum_empty] at hRc
  -- the two cube ends lie in `QS`
  have hmA : 2 * (u + v) + v ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩
  have hmC : 0 ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨9, Finset.mem_univ _, rfl⟩
  have hAQ : 2 * (u + v) + v ∈ QS := mem_filter.mpr ⟨hmA, by
    rw [X3_top le_rfl (by omega)]; exact lg_inQS_c hB hD1 hD hga⟩
  have hCQ : 0 ∈ QS := mem_filter.mpr ⟨hmC, by
    rw [X3_bot (by omega)]; exact lg_inQS_c hB hD1 hD hgc⟩
  have hsumQ : (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card ≤ Sf.card := by
    have hne : 2 * (u + v) + v ≠ 0 := by omega
    have hsub : ({2 * (u + v) + v, 0} : Finset ℕ) ⊆ QS := by
      intro x hx
      rw [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact hAQ
      · exact hCQ
    have := Finset.sum_le_sum_of_subset
      (f := fun ε => (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card) hsub
    rw [Finset.sum_pair hne] at this
    exact this.trans hQc
  -- the square ends bound `Sf` from above
  have hS2A := hSf2 _ (Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩ :
    (u + v) + v ∈ jvals (je2 u v))
  have hS2C := hSf2 _ (Finset.mem_image.mpr ⟨5, Finset.mem_univ _, rfl⟩ : 0 ∈ jvals (je2 u v))
  have eA := end_hi (by omega) hu hT
  have eC := end_lo (by omega) hu hT
  -- the blocks of `QS` as `qsum`s
  have hch : ∀ ε : ℕ, ∃ k₁ N : ℕ, N = (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ∧
      ∀ h : ℤ, ∑ k ∈ blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε,
        ee ((h : ℝ) * (qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k : ℝ) / b)
        = qsum b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k₁ N h :=
    fun ε => blk_sum_eq_qsum (je3 u v) _ ε _ _ _ _
  choose k₁ N hNc hsum using hch
  -- the relation and the gcd on `QS`: `|E| ≤ 576·Λ^3636 ≤ Λ^3637`
  have hrelE : ∀ ε ∈ QS, ∃ E : ℤ, E ≠ 0 ∧ |E| ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c ε - E := by
    intro ε hε
    obtain ⟨E, hE, hdE⟩ := hform ε
    refine ⟨E, ?_, hE.trans hRB, hdE⟩
    rintro rfl
    exact (mem_filter.mp hε).2 (by simpa using hdE)
  -- the four parameters: `W = Λ^3639`, `G = K = Λ^3637`, `Θ = Λ^47304`
  have fW2 : 2 ≤ LL (b - 1) ^ 3639 :=
    le_trans (by omega : 2 ≤ LL (b - 1)) (Nat.le_self_pow (by norm_num) _)
  have fG1 : 1 ≤ LL (b - 1) ^ 3637 := Nat.one_le_pow _ _ hL0
  have fΘ : 2 ^ 72 * (LL (b - 1) ^ 3637) ^ 2 * LL (b - 1) ^ 3637 * (LL (b - 1) ^ 3639) ^ 10
      ≤ LL (b - 1) ^ 47304 := by
    have e : 2 ^ 72 * (LL (b - 1) ^ 3637) ^ 2 * LL (b - 1) ^ 3637 * (LL (b - 1) ^ 3639) ^ 10
        = 2 ^ 72 * LL (b - 1) ^ 47301 := by ring
    rw [e]
    exact lgc_nabsorb hB 3 (by norm_num) 47301 47304 le_rfl
  have ffine : 4 * (LL (b - 1) ^ 3637) ^ 2 * (48 * LL (b - 1) * (32 * LL (b - 1) ^ 47304)) ^ 7
      ≤ b - 1 := by
    have e : 4 * (LL (b - 1) ^ 3637) ^ 2 * (48 * LL (b - 1) * (32 * LL (b - 1) ^ 47304)) ^ 7
        = (4 * 48 ^ 7 * 32 ^ 7) * LL (b - 1) ^ 338409 := by ring
    rw [e]
    exact lgc_nsize hB 4 (by norm_num) 338409 338413 le_rfl (by norm_num)
  have fadd : 2 ^ 63 * (LL (b - 1) ^ 3637) ^ 4 * (LL (b - 1) ^ 47304) ^ 9 ≤ b - 1 := by
    have e : 2 ^ 63 * (LL (b - 1) ^ 3637) ^ 4 * (LL (b - 1) ^ 47304) ^ 9
        = 2 ^ 63 * LL (b - 1) ^ 440284 := by ring
    rw [e]
    exact lgc_nsize hB 3 (by norm_num) 440284 440287 le_rfl (by norm_num)
  have fSf : Sf ⊆ range (b - 1 + 1) := by rw [hb1]; exact hSf
  have fR : R ⊆ range (b - 1 + 1) := by rw [hb1]; exact hR
  have fmean : b - 1 + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (b - 1 + 1) := by
    rw [hb1]; constructor <;> omega
  have fW : ∑ h ∈ sres (b - 1 + 1), ‖fsum (b - 1 + 1) Sf h‖
      ≤ ((LL (b - 1) ^ 3639 : ℕ) : ℝ) * (((b - 1 : ℕ) : ℝ) + 1) := by
    rw [hb1]
    have hbR : ((b - 1 : ℕ) : ℝ) + 1 = (b : ℝ) := by exact_mod_cast hb1
    rw [hbR]
    refine hW.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
    have hq : D.toNat ≤ 9 * LL (b - 1) ^ 3636 := Int.toNat_le.mpr (by push_cast; exact hD)
    have hP1 : 1 ≤ LL (b - 1) ^ 3636 := Nat.one_le_pow _ _ hL0
    have h1 : 64 * LL (b - 1) ^ 2 * (6 + 10 * D.toNat)
        ≤ 64 * LL (b - 1) ^ 2 * (96 * LL (b - 1) ^ 3636) :=
      Nat.mul_le_mul_left _ (by omega)
    have e1 : 64 * LL (b - 1) ^ 2 * (96 * LL (b - 1) ^ 3636) = 6144 * LL (b - 1) ^ 3638 := by ring
    have h3 : 1 ≤ LL (b - 1) ^ 3638 := Nat.one_le_pow _ _ hL0
    have h4 : 6147 * LL (b - 1) ^ 3638 ≤ LL (b - 1) ^ 3639 :=
      lgc_nabsorb hB 1 (by norm_num) 3638 3639 le_rfl
    have hnat : 3 + 64 * LL (b - 1) ^ 2 * (6 + 10 * D.toNat) ≤ LL (b - 1) ^ 3639 := by
      omega
    exact_mod_cast hnat
  have fRc : 2 * R.card * LL (b - 1) ^ 47304 ≤ b - 1 + 1 := by
    rw [hb1]
    have h1 := Nat.mul_le_mul_right (LL (b - 1) ^ 47304) (show 2 * R.card ≤ 120 by omega)
    have h2 : 120 * LL (b - 1) ^ 47304 ≤ b - 1 :=
      lgc_nsize hB 1 (by norm_num) 47304 47305 le_rfl (by norm_num)
    omega
  have fQ : QS.card ≤ 16 := by
    refine (Finset.card_filter_le _ _).trans ((Finset.card_image_le).trans ?_)
    simp
  have fN : ∀ ε ∈ QS, N ε ≤ b - 1 := by
    intro ε hε
    rw [hNc ε]
    have h1 := Finset.sum_le_sum_of_subset
      (f := fun ε => (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card)
      (Finset.singleton_subset_iff.mpr hε)
    rw [Finset.sum_singleton] at h1
    omega
  have fG : ∀ ε ∈ QS, Int.gcd (X3 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ LL (b - 1) ^ 3637 := by
    intro ε hε
    obtain ⟨E, hE0, hE, hdE⟩ := hrelE ε hε
    have hgE : (Int.gcd (X3 u v a c ε) ((b - 1 : ℕ) : ℤ) : ℤ) ∣ E := by
      have h := dvd_sub ((Int.gcd_dvd_left (X3 u v a c ε) ((b - 1 : ℕ) : ℤ)).mul_left D)
        ((Int.gcd_dvd_right (X3 u v a c ε) ((b - 1 : ℕ) : ℤ)).trans hdE)
      rwa [sub_sub_cancel] at h
    have h1 := Nat.le_of_dvd (Int.natAbs_pos.mpr hE0) (Int.natCast_dvd.mp hgE)
    have h2 : E.natAbs ≤ LL (b - 1) ^ 3637 := by
      have : ((E.natAbs : ℕ) : ℤ) ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) := by
        rw [Int.natCast_natAbs]; exact hE
      exact_mod_cast this
    omega
  have hDK : D ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) := by
    have h : 9 * LL (b - 1) ^ 3636 ≤ LL (b - 1) ^ 3637 :=
      lgc_nabsorb hB 1 (by norm_num) 3636 3637 le_rfl
    have h' : ((9 * LL (b - 1) ^ 3636 : ℕ) : ℤ) ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) := by
      exact_mod_cast h
    push_cast at h' ⊢
    linarith
  have frel : ∀ ε ∈ QS, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) ∧ τ ≠ 0 ∧
      |τ| ≤ ((LL (b - 1) ^ 3637 : ℕ) : ℤ) ∧ ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε - τ := by
    intro ε hε
    obtain ⟨E, hE0, hE, hdE⟩ := hrelE ε hε
    exact ⟨D, E, hD1, hDK, hE0, hE, hdE⟩
  have fdec : ∀ h : ℤ, fsum (b - 1 + 1) Sf h
      = ∑ ε ∈ QS, qsum (b - 1 + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε)
          (k₁ ε) (N ε) h + fsum (b - 1 + 1) R h := by
    intro h
    rw [hb1, hdec h]
    exact congrArg (· + fsum b R h) (Finset.sum_congr rfl fun ε _ => hsum ε h)
  exact binary_obstruction_p (m := b - 1) (W := LL (b - 1) ^ 3639) (G := LL (b - 1) ^ 3637)
    (K := LL (b - 1) ^ 3637) (Θ := LL (b - 1) ^ 47304) (Sf := Sf) (R := R) (Q := QS)
    (X := fun ε => X3 u v a c ε) (U := fun ε => U3 u v a c ε) (α := fun ε => A3 u v a c ε)
    (β := fun ε => B3 u v a c ε) (k₁ := k₁) (N := N)
    ⟨by omega, fW2, fG1, fG1, fΘ, ffine, fadd, fSf, fR, fmean, fW, fRc, fQ, fN, fG, frel, fdec⟩

end F12C
