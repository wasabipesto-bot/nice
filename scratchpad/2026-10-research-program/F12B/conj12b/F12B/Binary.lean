import F12B.Freq
import F12B.LumenChain
import F12B.LumenLift

/-!
# F12B.Binary: the binary obstruction (PROOF §4; CHECK-B "Binary obstruction"; CHECK-C §1(h), §2 "§4")

A set `Sf` of labels (a 0/1-valued function on the alphabet) of mean in `[1/20, 19/20]`, of small
ℓ¹ Fourier norm, which is a sum of at most 16 quadratic blocks with small relations and a small
error, does not exist.
-/

namespace F12B

open Finset WeylTop

/-- the hypotheses of the binary obstruction (PROOF §4, conditions 1–3), at height `H` -/
structure BinData (m H : ℕ) (Sf R : Finset ℕ) {ι : Type} (Q : Finset ι)
    (X U α β : ι → ℤ) (k₁ N : ι → ℕ) : Prop where
  hm : 2 ≤ m
  hH : 1536 * LL m ≤ H
  hHm : H ^ 401 ≤ m
  hSf : Sf ⊆ range (m + 1)
  hR : R ⊆ range (m + 1)
  hmean : m + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (m + 1)
  hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (H : ℝ) * (m + 1)
  hRc : 2 * R.card * H ^ 35 ≤ m + 1
  hQ : Q.card ≤ 16
  hN : ∀ i ∈ Q, N i ≤ m
  hG : ∀ i ∈ Q, Int.gcd (X i) m ≤ H
  hrel : ∀ i ∈ Q, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ H ^ 7 ∧ τ ≠ 0 ∧ |τ| ≤ H ^ 7 ∧ (m : ℤ) ∣ q * X i - τ
  hdec : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ i ∈ Q, qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h + fsum (m + 1) R h

/-- `Λ(m) ≥ 1` (BINARY-A auxiliary) -/
theorem ba_LL_pos (m : ℕ) : 1 ≤ LL m := by
  unfold LL; omega

/-- the exponential sum of a set at the zero frequency is its cardinality (BINARY-A auxiliary) -/
theorem ba_fsum_zero (b : ℕ) (S : Finset ℕ) : fsum b S 0 = S.card := by
  unfold fsum
  simp [show ee 0 = 1 by simpa using ee_intCast 0]

/-- Parseval gives a large non-constant mode (PROOF §4, "There is h₀ ≠ 0 …") -/
theorem big_mode {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 1 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hmean : b ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b) :
    ∃ h₀ ∈ sres b, h₀ ≠ 0 ∧ (b : ℝ) ≤ 32 * H * ‖fsum b Sf h₀‖ := by
  have hcard : Sf.card ≤ b := by simpa using Finset.card_le_card hSf
  have hb2 : 2 ≤ b := by omega
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have h0 := zero_mem_sres hb
  have hne : ((sres b).erase 0).Nonempty :=
    ⟨-1, Finset.mem_erase.mpr ⟨by norm_num, by unfold sres; rw [Finset.mem_Ico]; omega⟩⟩
  obtain ⟨h₀, hh₀, hmax⟩ :=
    Finset.exists_max_image ((sres b).erase 0) (fun h => ‖fsum b Sf h‖) hne
  obtain ⟨h₀0, h₀s⟩ := Finset.mem_erase.mp hh₀
  refine ⟨h₀, h₀s, h₀0, ?_⟩
  have hF0 : ‖fsum b Sf 0‖ = Sf.card := by rw [ba_fsum_zero]; simp
  have hpars := parseval_fsum hb Sf hSf
  have hs2 := Finset.add_sum_erase (sres b) (fun h => ‖fsum b Sf h‖ ^ 2) h0
  have hs1 := Finset.add_sum_erase (sres b) (fun h => ‖fsum b Sf h‖) h0
  simp only [hF0] at hs2 hs1
  have hsq : ∑ h ∈ (sres b).erase 0, ‖fsum b Sf h‖ ^ 2
      ≤ ‖fsum b Sf h₀‖ * ∑ h ∈ (sres b).erase 0, ‖fsum b Sf h‖ := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun h hh => ?_
    rw [sq]
    exact mul_le_mul_of_nonneg_right (hmax h hh) (norm_nonneg _)
  have hc0 : (0 : ℝ) ≤ Sf.card := by positivity
  have hsum1 : ∑ h ∈ (sres b).erase 0, ‖fsum b Sf h‖ ≤ H * b := by linarith
  have hm1 : (b : ℝ) ≤ 20 * Sf.card := by exact_mod_cast hmean.1
  have hm2 : 20 * (Sf.card : ℝ) ≤ 19 * b := by exact_mod_cast hmean.2
  have hprod := mul_le_mul_of_nonneg_left hsum1 (norm_nonneg (fsum b Sf h₀))
  have hkey : 19 * (b : ℝ) ^ 2 ≤ 400 * (‖fsum b Sf h₀‖ * (H * b)) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hm1) (sub_nonneg.mpr hm2)]
  have hX : 0 ≤ (H : ℝ) * ‖fsum b Sf h₀‖ := by positivity
  have h19 : 19 * (b : ℝ) ≤ 400 * (H * ‖fsum b Sf h₀‖) := by
    have : (b : ℝ) * (19 * b) ≤ b * (400 * (H * ‖fsum b Sf h₀‖)) := by nlinarith
    exact le_of_mul_le_mul_left this hbR
  nlinarith

/-- a significant mode is carried by one block (CHECK-B G5, CHECK-C G9) -/
theorem block_of_mode {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
  have hH1 : 1 ≤ H := le_trans (by have := ba_LL_pos m; omega) D.hH
  have hHpos : (0 : ℝ) < (H : ℝ) ^ 35 := by
    have : (0 : ℝ) < H := by exact_mod_cast hH1
    positivity
  have hdec := D.hdec h
  have hRle : ‖fsum (m + 1) R h‖ ≤ R.card := norm_fsum_le _ _ _
  have hRc : (2 * R.card * H ^ 35 : ℝ) ≤ m + 1 := by exact_mod_cast D.hRc
  have h2R : 2 * (R.card : ℝ) ≤ ‖fsum (m + 1) Sf h‖ := by
    have : (2 * R.card) * (H : ℝ) ^ 35 ≤ ‖fsum (m + 1) Sf h‖ * (H : ℝ) ^ 35 := by linarith
    exact le_of_mul_le_mul_right this hHpos
  have hsumE : ‖fsum (m + 1) Sf h‖
      ≤ ∑ i ∈ Q, ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ + R.card := by
    rw [hdec]
    exact le_trans (norm_add_le _ _) (add_le_add (norm_sum_le _ _) hRle)
  have hm0 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  rcases Q.eq_empty_or_nonempty with hQ | hQ
  · exfalso
    rw [hQ, Finset.sum_empty] at hsumE
    have hF : ‖fsum (m + 1) Sf h‖ ≤ 0 := by linarith
    have : (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖ ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hHpos.le hF
    linarith
  · obtain ⟨i, hi, hmax⟩ := Finset.exists_max_image Q
      (fun i => ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖) hQ
    refine ⟨i, hi, ?_⟩
    have hS : ∑ j ∈ Q, ‖qsum (m + 1) (X j) (U j) (α j) (β j) (k₁ j) (N j) h‖
        ≤ Q.card * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
      calc _ ≤ ∑ j ∈ Q, ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ :=
            Finset.sum_le_sum hmax
        _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
    have hQc : (Q.card : ℝ) ≤ 16 := by exact_mod_cast D.hQ
    have h16 := mul_le_mul_of_nonneg_right hQc
      (norm_nonneg (qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h))
    linarith

/-- `c·H^k < H^n` for `c < H`, `k < n` (BINARY-A auxiliary) -/
theorem ba_mul_pow_lt {c H k n : ℕ} (hc : c < H) (hk : k < n) : c * H ^ k < H ^ n := by
  have hH : 0 < H := by omega
  have hp : 0 < H ^ k := pow_pos hH k
  calc c * H ^ k < H * H ^ k := by nlinarith
    _ = H ^ (k + 1) := by ring
    _ ≤ H ^ n := Nat.pow_le_pow_right hH hk

/-- the lift of a significant mode, at the fine cutoff `H^(-35)` (PROOF (4)) -/
theorem lift_fine {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 73 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 181 ∧ Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (r : ℝ) ^ 2 * (m + 1) := by
  have hL := ba_LL_pos m
  have hH : 1536 ≤ H := le_trans (by omega) D.hH
  obtain ⟨i, hi, hFE⟩ := block_of_mode D h hbig
  have hsize : 4 * H ^ 2 * (H ^ 36) ^ 7 ≤ m :=
    calc 4 * H ^ 2 * (H ^ 36) ^ 7 = 4 * H ^ 254 := by ring
      _ ≤ H ^ 401 := (ba_mul_pow_lt (by omega) (by norm_num)).le
      _ ≤ m := D.hHm
  have hh2 : 2 * |h| ≤ (m : ℤ) + 1 := by
    have := sres_abs hh; push_cast at this; exact this
  have hHr : (1536 * LL m : ℝ) ≤ H := by exact_mod_cast D.hH
  have hP : (0 : ℝ) ≤ (H : ℝ) ^ 35 := by positivity
  have hL0 : (0 : ℝ) ≤ LL m := by positivity
  have hE : 48 * (LL m : ℝ) * (m + 1)
      ≤ ((H ^ 36 : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
    have hEn := norm_nonneg (qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h)
    calc 48 * (LL m : ℝ) * (m + 1) ≤ 48 * (LL m) * ((H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :=
          mul_le_mul_of_nonneg_left hbig (by positivity)
      _ ≤ 48 * (LL m) * ((H : ℝ) ^ 35 *
            (32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hFE hP) (by positivity)
      _ = (1536 * LL m) * (H : ℝ) ^ 35 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
          ring
      _ ≤ H * (H : ℝ) ^ 35 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hHr hP) hEn
      _ = ((H ^ 36 : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
          push_cast; ring
  obtain ⟨j, r, p, e₀, -, hr1, hrG, hp0, hpG, hrel, -, -, -, hK⟩ :=
    freq_lemma D.hm (X i) (U i) (α i) (β i) (k₁ i) (N i) (D.hN i hi) H (H ^ 36) (D.hG i hi)
      (Nat.one_le_pow _ _ (by omega)) hsize h h0 hh2 hE
  obtain ⟨q, τ, hq1, hqH, hτ0, hτH, hqdiv⟩ := D.hrel i hi
  have h5 : 5 * H ^ 7 * H * (H ^ 36) ^ 5 < m :=
    calc 5 * H ^ 7 * H * (H ^ 36) ^ 5 = 5 * H ^ 188 := by ring
      _ < H ^ 401 := ba_mul_pow_lt (by omega) (by norm_num)
      _ ≤ m := D.hHm
  have hKres := hK q τ (H ^ 7) hq1 (by push_cast; exact hqH) hτ0 (by push_cast; exact hτH) hqdiv h5
  refine ⟨p, r, hr1, le_trans hrG (le_of_eq (by push_cast; ring)), hp0,
    le_trans hpG (le_of_eq (by push_cast; ring)), Lumen.Lift.binFrequency hrel, ?_⟩
  have hp2 : (0 : ℝ) ≤ (p : ℝ) ^ 2 := sq_nonneg _
  have h32 := mul_le_mul_of_nonneg_left hFE hp2
  push_cast at hKres
  linarith

/-- `32 H ≤ H^35` (BINARY-A auxiliary) -/
theorem ba_32H {H : ℕ} (hH : 33 ≤ H) : (32 * (H : ℝ)) ≤ (H : ℝ) ^ 35 := by
  have h := ba_mul_pow_lt (c := 32) (H := H) (k := 1) (n := 35) (by omega) (by norm_num)
  rw [pow_one] at h
  exact_mod_cast h.le

/-- the lift of a large mode, at the coarse cutoff `1/(32H)` (PROOF (5)) -/
theorem lift_coarse {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 7 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 16 ∧ Lumen.Lift.Rep m h p r := by
  have hL := ba_LL_pos m
  have hH : 1536 ≤ H := le_trans (by omega) D.hH
  have hfine : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖ :=
    le_trans hbig (mul_le_mul_of_nonneg_right (ba_32H (by omega)) (norm_nonneg _))
  obtain ⟨i, hi, hFE⟩ := block_of_mode D h hfine
  have hsize : 4 * H ^ 2 * (H ^ 3) ^ 7 ≤ m :=
    calc 4 * H ^ 2 * (H ^ 3) ^ 7 = 4 * H ^ 23 := by ring
      _ ≤ H ^ 401 := (ba_mul_pow_lt (by omega) (by norm_num)).le
      _ ≤ m := D.hHm
  have hh2 : 2 * |h| ≤ (m : ℤ) + 1 := by
    have := sres_abs hh; push_cast at this; exact this
  have hsq : 49152 * LL m ≤ H ^ 2 :=
    calc 49152 * LL m ≤ 1536 * (1536 * LL m) := by omega
      _ ≤ H * H := Nat.mul_le_mul hH D.hH
      _ = H ^ 2 := by ring
  have hsqR : (49152 * LL m : ℝ) ≤ (H : ℝ) ^ 2 := by exact_mod_cast hsq
  have hHR : (0 : ℝ) ≤ H := by positivity
  have hE : 48 * (LL m : ℝ) * (m + 1)
      ≤ ((H ^ 3 : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
    have hEn := norm_nonneg (qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h)
    calc 48 * (LL m : ℝ) * (m + 1) ≤ 48 * (LL m) * (32 * H * ‖fsum (m + 1) Sf h‖) :=
          mul_le_mul_of_nonneg_left hbig (by positivity)
      _ ≤ 48 * (LL m) * (32 * H *
            (32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hFE (by positivity)) (by positivity)
      _ = (49152 * LL m) * H * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
          ring
      _ ≤ (H : ℝ) ^ 2 * H * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hsqR hHR) hEn
      _ = ((H ^ 3 : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
          push_cast; ring
  obtain ⟨j, r, p, e₀, -, hr1, hrG, hp0, hpG, hrel, -⟩ :=
    freq_lemma D.hm (X i) (U i) (α i) (β i) (k₁ i) (N i) (D.hN i hi) H (H ^ 3) (D.hG i hi)
      (Nat.one_le_pow _ _ (by omega)) hsize h h0 hh2 hE
  exact ⟨p, r, hr1, le_trans hrG (le_of_eq (by push_cast; ring)), hp0,
    le_trans hpG (le_of_eq (by push_cast; ring)), Lumen.Lift.binFrequency hrel⟩

/-- `|x y₁ y₂ y₃| ≤ P R³` (BINARY-A auxiliary) -/
theorem ba_abs_term {x y₁ y₂ y₃ P R : ℤ} (hx : |x| ≤ P) (h1 : 0 ≤ y₁) (h1' : y₁ ≤ R)
    (h2 : 0 ≤ y₂) (h2' : y₂ ≤ R) (h3 : 0 ≤ y₃) (h3' : y₃ ≤ R) :
    |x * y₁ * y₂ * y₃| ≤ P * R ^ 3 := by
  rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg h1, abs_of_nonneg h2, abs_of_nonneg h3]
  have hP : 0 ≤ P := le_trans (abs_nonneg _) hx
  have hR : 0 ≤ R := le_trans h1 h1'
  have e1 := mul_le_mul hx h1' h1 hP
  have e2 := mul_le_mul e1 h2' h2 (mul_nonneg hP hR)
  have e3 := mul_le_mul e2 h3' h3 (mul_nonneg (mul_nonneg hP hR) hR)
  calc |x| * y₁ * y₂ * y₃ ≤ P * R * R * R := e3
    _ = P * R ^ 3 := by ring

/-- the integer of `Lumen.Lift.Rep.triple` is at most `4 P R³` (BINARY-A auxiliary) -/
theorem ba_triple_bound {a b c p u v w r P R : ℤ} (ha : |a| ≤ P) (hb : |b| ≤ P) (hc : |c| ≤ P)
    (hp : |p| ≤ P) (hu : 0 ≤ u) (hu' : u ≤ R) (hv : 0 ≤ v) (hv' : v ≤ R) (hw : 0 ≤ w)
    (hw' : w ≤ R) (hr : 0 ≤ r) (hr' : r ≤ R) :
    |((a * v + b * u) * w + c * (u * v)) * r - p * (u * v * w)| ≤ 4 * (P * R ^ 3) := by
  have e : ((a * v + b * u) * w + c * (u * v)) * r - p * (u * v * w)
      = a * v * w * r + b * u * w * r + c * u * v * r - p * u * v * w := by ring
  rw [e]
  obtain ⟨l1, u1⟩ := abs_le.mp (ba_abs_term ha hv hv' hw hw' hr hr')
  obtain ⟨l2, u2⟩ := abs_le.mp (ba_abs_term hb hu hu' hw hw' hr hr')
  obtain ⟨l3, u3⟩ := abs_le.mp (ba_abs_term hc hu hu' hv hv' hr hr')
  obtain ⟨l4, u4⟩ := abs_le.mp (ba_abs_term hp hu hu' hv hv' hw hw')
  rw [abs_le]; constructor <;> linarith

/-- `|x| < m + 1` gives the `natAbs` form of `Lumen.Lift` (BINARY-A auxiliary) -/
theorem ba_natAbs_lt {x : ℤ} {m : ℕ} (h : |x| < (m : ℤ) + 1) :
    x.natAbs < ((m : ℤ) + 1).natAbs := by
  rw [← Int.natAbs_abs x]
  exact Int.natAbs_lt_natAbs_of_nonneg_of_lt (abs_nonneg x) h

/-- the lifts as one function: a rational `z h` for every significant mode, zero at `0`, additive
on every relation of length at most three that ends at a significant mode, of small height at `h₀`
(PROOF §4, (4), (5) and "For a relation i + j + k = h …") -/
theorem lifts_exist {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (H : ℝ) ^ 7 * |((z h₀ : ℚ) : ℝ)| := by
  have hL := ba_LL_pos m
  have hH : 1536 ≤ H := le_trans (by omega) D.hH
  have hHm := D.hHm
  have hex : ∀ h : ℤ, ∃ pr : ℤ × ℤ, (h = 0 → pr = (0, 1)) ∧ (h ∈ S →
      1 ≤ pr.2 ∧ pr.2 ≤ (H : ℤ) ^ 73 ∧ |pr.1| ≤ 2 * (H : ℤ) ^ 181 ∧
      Lumen.Lift.Rep m h pr.1 pr.2 ∧
      (pr.1 : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (pr.2 : ℝ) ^ 2 * (m + 1)) := by
    intro h
    by_cases h0 : h = 0
    · subst h0
      refine ⟨(0, 1), fun _ => rfl, fun _ => ⟨le_rfl, ?_, ?_, ?_, ?_⟩⟩
      · exact one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ H))
      · show |(0 : ℤ)| ≤ _
        rw [abs_zero]; positivity
      · simp [Lumen.Lift.Rep, Int.ModEq]
      · have : (0 : ℝ) ≤ 16 * (H : ℝ) ^ 7 * ((1 : ℤ) : ℝ) ^ 2 * (m + 1) := by positivity
        simpa using this
    · by_cases hS' : h ∈ S
      · obtain ⟨hh, hbig'⟩ := (hS h).mp hS'
        obtain ⟨p, r, hr1, hrH, -, hpH, hrep, hle⟩ := lift_fine D h hh h0 hbig'
        exact ⟨(p, r), fun h' => absurd h' h0, fun _ => ⟨hr1, hrH, hpH, hrep, hle⟩⟩
      · exact ⟨(0, 1), fun h' => absurd h' h0, fun h' => absurd h' hS'⟩
  choose pr hpr0 hprS using hex
  -- the bound for `Rep.triple`: `8 H^400 < m + 1`
  have hNat : 4 * (2 * H ^ 181 * (H ^ 73) ^ 3) < m + 1 := by
    have : 4 * (2 * H ^ 181 * (H ^ 73) ^ 3) < H ^ 401 :=
      calc 4 * (2 * H ^ 181 * (H ^ 73) ^ 3) = 8 * H ^ 400 := by ring
        _ < H ^ 401 := ba_mul_pow_lt (by omega) (by norm_num)
    omega
  have hInt : 4 * (2 * (H : ℤ) ^ 181 * ((H : ℤ) ^ 73) ^ 3) < (m : ℤ) + 1 := by
    exact_mod_cast hNat
  have hrep0 : Lumen.Lift.Rep m 0 0 1 := by simp [Lumen.Lift.Rep, Int.ModEq]
  have h₀S : h₀ ∈ S :=
    (hS h₀).mpr ⟨hh₀, le_trans hbig (mul_le_mul_of_nonneg_right (ba_32H (by omega))
      (norm_nonneg _))⟩
  -- the additivity of the fine lifts, for three significant modes (the third may be `0`)
  have hadd : ∀ i j k : ℤ, (1 ≤ (pr i).2 ∧ (pr i).2 ≤ (H : ℤ) ^ 73 ∧ |(pr i).1| ≤ 2 * (H : ℤ) ^ 181 ∧
        Lumen.Lift.Rep m i (pr i).1 (pr i).2) →
      (1 ≤ (pr j).2 ∧ (pr j).2 ≤ (H : ℤ) ^ 73 ∧ |(pr j).1| ≤ 2 * (H : ℤ) ^ 181 ∧
        Lumen.Lift.Rep m j (pr j).1 (pr j).2) →
      ∀ c w : ℤ, 1 ≤ w → w ≤ (H : ℤ) ^ 73 → |c| ≤ 2 * (H : ℤ) ^ 181 → Lumen.Lift.Rep m k c w →
      ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ →
      (((pr i).1 * (pr j).2 + (pr j).1 * (pr i).2) * w + c * ((pr i).2 * (pr j).2)) * (pr h₀).2
        = (pr h₀).1 * ((pr i).2 * (pr j).2 * w) := by
    intro i j k ⟨hu1, huH, ha, hri⟩ ⟨hv1, hvH, hb, hrj⟩ c w hw1 hwH hc hrk hdvd
    obtain ⟨hr1, hrH, hp, hrh, -⟩ := hprS h₀ h₀S
    have hit : i + j + k ≡ h₀ [ZMOD (m : ℤ) + 1] := by
      refine (Int.modEq_iff_dvd.mpr ?_).symm
      push_cast at hdvd; exact hdvd
    refine Lumen.Lift.Rep.triple hri hrj hrk hrh hit (ba_natAbs_lt (lt_of_le_of_lt ?_ hInt))
    exact ba_triple_bound ha hb hc hp (by omega) huH (by omega) hvH (by omega) hwH (by omega) hrH
  have hzR : ∀ h, ((((pr h).1 : ℚ) / ((pr h).2 : ℚ) : ℚ) : ℝ) = ((pr h).1 : ℝ) / ((pr h).2 : ℝ) := by
    intro h; rw [Rat.cast_div, Rat.cast_intCast, Rat.cast_intCast]
  refine ⟨fun h => ((pr h).1 : ℚ) / ((pr h).2 : ℚ), ?_, ?_, ?_, ?_, ?_⟩
  · show ((pr 0).1 : ℚ) / ((pr 0).2 : ℚ) = 0
    rw [hpr0 0 rfl]; simp
  · intro h hS'
    obtain ⟨hr1, -, -, -, hle⟩ := hprS h hS'
    have hr : (0 : ℝ) < ((pr h).2 : ℝ) := by exact_mod_cast (by omega : (0 : ℤ) < (pr h).2)
    show ((((pr h).1 : ℚ) / ((pr h).2 : ℚ) : ℚ) : ℝ) ^ 2 * _ ≤ _
    rw [hzR, div_pow, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    linarith
  · intro i hi j hj hdvd
    obtain ⟨hu1, huH, ha, hri, -⟩ := hprS i hi
    obtain ⟨hv1, hvH, hb, hrj, -⟩ := hprS j hj
    obtain ⟨hr1, -, -, -, -⟩ := hprS h₀ h₀S
    have key := hadd i j 0 ⟨hu1, huH, ha, hri⟩ ⟨hv1, hvH, hb, hrj⟩ 0 1 le_rfl
      (one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ H))) (by rw [abs_zero]; positivity) hrep0
      (by simpa using hdvd)
    have key' : ((((pr i).1 * (pr j).2 + (pr j).1 * (pr i).2) * 1 + 0 * ((pr i).2 * (pr j).2))
        * (pr h₀).2 : ℚ) = (pr h₀).1 * ((pr i).2 * (pr j).2 * 1) := by exact_mod_cast key
    have hu : ((pr i).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr i).2 ≠ 0)
    have hv : ((pr j).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr j).2 ≠ 0)
    have hr : ((pr h₀).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr h₀).2 ≠ 0)
    show ((pr h₀).1 : ℚ) / ((pr h₀).2 : ℚ)
      = ((pr i).1 : ℚ) / ((pr i).2 : ℚ) + ((pr j).1 : ℚ) / ((pr j).2 : ℚ)
    rw [div_add_div _ _ hu hv, div_eq_div_iff hr (mul_ne_zero hu hv)]
    linear_combination -key'
  · intro i hi j hj k hk hdvd
    obtain ⟨hu1, huH, ha, hri, -⟩ := hprS i hi
    obtain ⟨hv1, hvH, hb, hrj, -⟩ := hprS j hj
    obtain ⟨hw1, hwH, hc, hrk, -⟩ := hprS k hk
    obtain ⟨hr1, -, -, -, -⟩ := hprS h₀ h₀S
    have key := hadd i j k ⟨hu1, huH, ha, hri⟩ ⟨hv1, hvH, hb, hrj⟩ (pr k).1 (pr k).2 hw1 hwH hc
      hrk hdvd
    have key' : ((((pr i).1 * (pr j).2 + (pr j).1 * (pr i).2) * (pr k).2
        + (pr k).1 * ((pr i).2 * (pr j).2)) * (pr h₀).2 : ℚ)
        = (pr h₀).1 * ((pr i).2 * (pr j).2 * (pr k).2) := by exact_mod_cast key
    have hu : ((pr i).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr i).2 ≠ 0)
    have hv : ((pr j).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr j).2 ≠ 0)
    have hw : ((pr k).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr k).2 ≠ 0)
    have hr : ((pr h₀).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr h₀).2 ≠ 0)
    show ((pr h₀).1 : ℚ) / ((pr h₀).2 : ℚ)
      = ((pr i).1 : ℚ) / ((pr i).2 : ℚ) + ((pr j).1 : ℚ) / ((pr j).2 : ℚ)
        + ((pr k).1 : ℚ) / ((pr k).2 : ℚ)
    rw [div_add_div _ _ hu hv, div_add_div _ _ (mul_ne_zero hu hv) hw,
      div_eq_div_iff hr (mul_ne_zero (mul_ne_zero hu hv) hw)]
    linear_combination -key'
  · -- the coarse lift of `h₀` is the fine one (`Rep.unique`), and it has height at most `H^7`
    obtain ⟨p', r', hr'1, hr'H, hp'0, hp'H, hrep'⟩ := lift_coarse D h₀ hh₀ h₀0 hbig
    obtain ⟨hr1, hrH, hp, hrh, -⟩ := hprS h₀ h₀S
    have hsmall : |(pr h₀).1 * r' - p' * (pr h₀).2| < (m : ℤ) + 1 := by
      have b1 : |(pr h₀).1 * r'| ≤ 2 * (H : ℤ) ^ 181 * (H : ℤ) ^ 7 := by
        rw [abs_mul, abs_of_pos (by omega : (0 : ℤ) < r')]
        exact mul_le_mul hp hr'H (by omega) (by positivity)
      have b2 : |p' * (pr h₀).2| ≤ 2 * (H : ℤ) ^ 16 * (H : ℤ) ^ 73 := by
        rw [abs_mul, abs_of_pos (by omega : (0 : ℤ) < (pr h₀).2)]
        exact mul_le_mul hp'H hrH (by omega) (by positivity)
      have hN2 : 2 * H ^ 181 * H ^ 7 + 2 * H ^ 16 * H ^ 73 < m + 1 := by
        have e1 : 2 * H ^ 16 * H ^ 73 ≤ 2 * H ^ 181 * H ^ 7 := by
          have : H ^ 89 ≤ H ^ 188 := Nat.pow_le_pow_right (by omega) (by norm_num)
          calc 2 * H ^ 16 * H ^ 73 = 2 * H ^ 89 := by ring
            _ ≤ 2 * H ^ 188 := by omega
            _ = 2 * H ^ 181 * H ^ 7 := by ring
        have e2 : 4 * H ^ 188 < H ^ 401 := ba_mul_pow_lt (by omega) (by norm_num)
        have e3 : 2 * H ^ 181 * H ^ 7 = 2 * H ^ 188 := by ring
        omega
      have hZ : 2 * (H : ℤ) ^ 181 * (H : ℤ) ^ 7 + 2 * (H : ℤ) ^ 16 * (H : ℤ) ^ 73 < (m : ℤ) + 1 := by
        exact_mod_cast hN2
      obtain ⟨l1, u1⟩ := abs_le.mp b1
      obtain ⟨l2, u2⟩ := abs_le.mp b2
      rw [abs_lt]; constructor <;> linarith
    have key := Lumen.Lift.Rep.unique hrh hrep' (Int.ModEq.refl _) (ba_natAbs_lt hsmall)
    have hrpos : (0 : ℤ) < (pr h₀).2 := by omega
    have h1 : (pr h₀).2 ≤ |(pr h₀).1| * r' := by
      have := congrArg abs key
      rw [abs_mul, abs_mul, abs_of_pos (by omega : (0 : ℤ) < r'), abs_of_pos hrpos] at this
      have hp1 : 1 ≤ |p'| := Int.one_le_abs hp'0
      nlinarith
    have h2 : (pr h₀).2 ≤ |(pr h₀).1| * (H : ℤ) ^ 7 :=
      le_trans h1 (mul_le_mul_of_nonneg_left hr'H (abs_nonneg _))
    have h2R : ((pr h₀).2 : ℝ) ≤ |((pr h₀).1 : ℝ)| * (H : ℝ) ^ 7 := by exact_mod_cast h2
    have hrR : (0 : ℝ) < ((pr h₀).2 : ℝ) := by exact_mod_cast hrpos
    show 1 ≤ (H : ℝ) ^ 7 * |((((pr h₀).1 : ℚ) / ((pr h₀).2 : ℚ) : ℚ) : ℝ)|
    rw [hzR, abs_div, abs_of_pos hrR, mul_div_assoc', le_div_iff₀ hrR]
    linarith

/-- (BB) the coefficient at `h₀` of a scaled character vanishes off the class of `h₀` -/
theorem bb_coef_smul_chi {b : ℕ} (hb : 0 < b) (h₀ h : ℤ) (c : ℂ) (hn : ¬ (b : ℤ) ∣ h - h₀) :
    coef b h₀ (c • chi b h) = 0 := by
  rw [map_smul, coef_chi hb, if_neg hn, smul_zero]

/-- the chain rule at one coefficient, for a trigonometric polynomial on `ℤ/b`
(PROOF (6); from `Lumen.Chain.chain`) -/
theorem chain_fourier {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (a z : ℤ → ℂ) (h₀ : ℤ)
    (hadd2 : ∀ i ∈ S, ∀ j ∈ S, (b : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j)
    (hadd3 : ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, (b : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) :
    z h₀ * (3 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 2)
        - 2 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 3))
      = 6 * coef b h₀ ((∑ h ∈ S, (z h * a h) • chi b h)
          * ((∑ h ∈ S, a h • chi b h) - (∑ h ∈ S, a h • chi b h) ^ 2)) := by
  have h2 : ∀ i ∈ S, ∀ j ∈ S, z h₀ = z i + z j ∨
      coef b h₀ ((fun h => a h • chi b h) i * (fun h => a h • chi b h) j) = 0 := by
    intro i hi j hj
    by_cases hd : (b : ℤ) ∣ i + j - h₀
    · exact Or.inl (hadd2 i hi j hj hd)
    · right
      beta_reduce
      rw [smul_mul_smul_comm, chi_mul]
      exact bb_coef_smul_chi hb h₀ _ _ hd
  have h3 : ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, z h₀ = z i + z j + z k ∨
      coef b h₀ ((fun h => a h • chi b h) i * (fun h => a h • chi b h) j
        * (fun h => a h • chi b h) k) = 0 := by
    intro i hi j hj k hk
    by_cases hd : (b : ℤ) ∣ i + j + k - h₀
    · exact Or.inl (hadd3 i hi j hj k hk hd)
    · right
      beta_reduce
      rw [smul_mul_smul_comm, chi_mul, smul_mul_smul_comm, chi_mul]
      exact bb_coef_smul_chi hb h₀ _ _ hd
  have key := Lumen.Chain.chain S (fun h => a h • chi b h) z (coef b h₀) (z h₀) h2 h3
  simp only [Lumen.Chain.value, Lumen.Chain.deriv, smul_smul] at key
  exact key

/-- (BB) the norm of a normalised conjugate coefficient -/
theorem bb_norm_acoef (b : ℕ) (x : ℂ) : ‖(1 / (b : ℂ)) * (starRingEnd ℂ) x‖ = ‖x‖ / b := by
  rw [norm_mul, Complex.norm_conj, norm_div, norm_one, Complex.norm_natCast]; ring

/-- (BB) the ℓ¹ norm of the normalised coefficients on a set of signed residues -/
theorem bb_sum_acoef_le {b : ℕ} (hb : 0 < b) (H : ℕ) (Sf : Finset ℕ)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b) (S : Finset ℤ) (hS : S ⊆ sres b) :
    ∑ h ∈ S, ‖(1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)‖ ≤ H := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  simp_rw [bb_norm_acoef]
  rw [← Finset.sum_div, div_le_iff₀ hb']
  exact (Finset.sum_le_sum_of_subset_of_nonneg hS (fun _ _ _ => norm_nonneg _)).trans hW

/-- (BB) the pointwise bound of a trigonometric polynomial -/
theorem bb_norm_trig_le (b : ℕ) (S : Finset ℤ) (c : ℤ → ℂ) (d : Fin b) :
    ‖(∑ h ∈ S, c h • chi b h) d‖ ≤ ∑ h ∈ S, ‖c h‖ := by
  rw [Finset.sum_apply]
  refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl fun h _ => ?_))
  simp [chi, norm_ee]

/-- the smoothed function is almost idempotent (PROOF §4, "Since f² = f …") -/
theorem smooth_idem {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 4 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (H : ℝ) ^ 35 * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ H) ∧
      (H : ℝ) ^ 31 * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ 1 := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hH4 : (4 : ℝ) ≤ H := by exact_mod_cast hH
  have hH0 : (0 : ℝ) < H := by linarith
  obtain ⟨a, ha⟩ : ∃ a : ℤ → ℂ, a = fun h => (1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h) :=
    ⟨fun h => (1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h), rfl⟩
  have hP' : P = ∑ h ∈ S, a h • chi b h := by rw [hP, ha]
  have hSs : S ⊆ sres b := fun h hh => ((hS h).mp hh).1
  have hsumS : ∑ h ∈ S, ‖a h‖ ≤ H := by rw [ha]; exact bb_sum_acoef_le hb H Sf hW S hSs
  have hsumAll : ∑ h ∈ sres b, ‖a h‖ ≤ H := by
    rw [ha]; exact bb_sum_acoef_le hb H Sf hW _ subset_rfl
  have hPd : ∀ d, ‖P d‖ ≤ H := fun d => by
    rw [hP']; exact (bb_norm_trig_le b S a d).trans hsumS
  refine ⟨hPd, ?_⟩
  obtain ⟨f, hf⟩ : ∃ f : Fin b → ℂ, ∀ d, f d = if (d : ℕ) ∈ Sf then (1 : ℂ) else 0 :=
    ⟨fun d => if (d : ℕ) ∈ Sf then (1 : ℂ) else 0, fun d => rfl⟩
  have hfd : ∀ d, f d ^ 2 = f d := fun d => by rw [hf]; split_ifs <;> simp
  have hfn : ∀ d, ‖f d‖ ≤ 1 := fun d => by rw [hf]; split_ifs <;> simp
  have hfP : f - P = ∑ h ∈ sres b \ S, a h • chi b h := by
    funext d
    have e := inversion_fsum hb Sf hSf d
    rw [← Finset.sum_sdiff hSs] at e
    simp only [hP', hf, Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ha, ← e]
    ring
  have hsmall : ∀ h ∈ sres b \ S, (H : ℝ) ^ 35 * ‖a h‖ ≤ 1 := by
    intro h hh
    rw [Finset.mem_sdiff] at hh
    have hlt : (H : ℝ) ^ 35 * ‖fsum b Sf h‖ < b := by
      by_contra hc
      exact hh.2 ((hS h).mpr ⟨hh.1, not_lt.mp hc⟩)
    rw [ha]; beta_reduce
    rw [bb_norm_acoef, mul_div_assoc', div_le_one hb']
    exact hlt.le
  have hs0 : 0 ≤ ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := Finset.sum_nonneg fun _ _ => by positivity
  have hT2 : (H : ℝ) ^ 34 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 ≤ 1 := by
    have h1 : (H : ℝ) ^ 35 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 ≤ H := by
      rw [Finset.mul_sum]
      calc ∑ h ∈ sres b \ S, (H : ℝ) ^ 35 * ‖a h‖ ^ 2 ≤ ∑ h ∈ sres b \ S, ‖a h‖ := by
            refine Finset.sum_le_sum fun h hh => ?_
            have h35 := hsmall h hh
            have hn := norm_nonneg (a h)
            nlinarith [mul_le_mul_of_nonneg_left h35 hn]
        _ ≤ ∑ h ∈ sres b, ‖a h‖ :=
            Finset.sum_le_sum_of_subset_of_nonneg Finset.sdiff_subset (fun _ _ _ => norm_nonneg _)
        _ ≤ H := hsumAll
    have h2 : (H : ℝ) * ((H : ℝ) ^ 34 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2) ≤ (H : ℝ) * 1 := by
      have e : (H : ℝ) * ((H : ℝ) ^ 34 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2)
          = (H : ℝ) ^ 35 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := by ring
      rw [e, mul_one]; exact h1
    exact le_of_mul_le_mul_left h2 hH0
  have hl2 : (1 / (b : ℝ)) * ∑ d : Fin b, ‖(f - P) d‖ ^ 2 = ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := by
    rw [hfP]; exact l2_of_coeffs hb _ Finset.sdiff_subset a
  have hpt : ∀ d, ‖(P - P ^ 2) d‖ ^ 2 ≤ ((H : ℝ) + 2) ^ 2 * ‖(f - P) d‖ ^ 2 := by
    intro d
    have e : (P - P ^ 2) d = (f - P) d * (P d + f d - 1) := by
      simp only [Pi.sub_apply, Pi.pow_apply]
      linear_combination (-1 : ℂ) * hfd d
    have hn : ‖P d + f d - 1‖ ≤ H + 2 := by
      calc ‖P d + f d - 1‖ ≤ ‖P d + f d‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
        _ ≤ ‖P d‖ + ‖f d‖ + ‖(1 : ℂ)‖ := by gcongr; exact norm_add_le _ _
        _ ≤ H + 1 + 1 := by rw [norm_one]; linarith [hPd d, hfn d]
        _ = H + 2 := by ring
    rw [e, norm_mul, mul_pow, mul_comm]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hn 2) (sq_nonneg _)
  have hsum : (1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2
      ≤ ((H : ℝ) + 2) ^ 2 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := by
    have h1 := Finset.sum_le_sum fun d (_ : d ∈ (univ : Finset (Fin b))) => hpt d
    rw [← Finset.mul_sum] at h1
    rw [← hl2]
    have hb1 : (0 : ℝ) ≤ 1 / b := by positivity
    calc (1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2
        ≤ (1 / b) * (((H : ℝ) + 2) ^ 2 * ∑ d : Fin b, ‖(f - P) d‖ ^ 2) :=
          mul_le_mul_of_nonneg_left h1 hb1
      _ = _ := by ring
  have hcube : ((H : ℝ) + 2) ^ 2 ≤ (H : ℝ) ^ 3 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hH4) (sq_nonneg (H : ℝ)), mul_le_mul hH4 hH4 (by norm_num) hH0.le]
  calc (H : ℝ) ^ 31 * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2)
      ≤ (H : ℝ) ^ 31 * (((H : ℝ) + 2) ^ 2 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2) :=
        mul_le_mul_of_nonneg_left hsum (by positivity)
    _ ≤ (H : ℝ) ^ 31 * ((H : ℝ) ^ 3 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2) := by gcongr
    _ = (H : ℝ) ^ 34 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := by ring
    _ ≤ 1 := hT2

/-- **The binary obstruction** (PROOF §4, Lemma) -/
theorem binary_obstruction {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) : False := by
  -- the scale
  have hLL : 1 ≤ LL m := by unfold LL; omega
  have hH100 : 100 ≤ H := by have := D.hH; omega
  have hb : 0 < m + 1 := Nat.succ_pos m
  have hbR : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hHr : (100 : ℝ) ≤ H := by exact_mod_cast hH100
  have hH0 : (0 : ℝ) < H := by linarith
  have hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (H : ℝ) * ((m + 1 : ℕ) : ℝ) := by
    push_cast; exact D.hW
  -- a large non-constant mode `h₀`
  obtain ⟨h₀, hh₀, h₀0, hbig₀⟩ := big_mode hb H (by omega) Sf D.hSf D.hmean hW
  have hbig₀' : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h₀‖ := by exact_mod_cast hbig₀
  -- the significant modes
  obtain ⟨S, hS⟩ : ∃ S : Finset ℤ, ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖ :=
    ⟨(sres (m + 1)).filter (fun h => ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖),
      fun h => Finset.mem_filter⟩
  have hS' : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m + 1 : ℕ) : ℝ) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖ := by
    intro h; simp only [hS, Nat.cast_add, Nat.cast_one]
  have hSs : S ⊆ sres (m + 1) := fun h hh => ((hS h).mp hh).1
  have h32 : (32 : ℝ) * H ≤ (H : ℝ) ^ 35 := by
    have h1 : (32 : ℝ) ≤ (H : ℝ) ^ 34 :=
      calc (32 : ℝ) ≤ (H : ℝ) ^ 1 := by rw [pow_one]; linarith
        _ ≤ (H : ℝ) ^ 34 := pow_le_pow_right₀ (by linarith) (by norm_num)
    calc (32 : ℝ) * H ≤ (H : ℝ) ^ 34 * H := by gcongr
      _ = (H : ℝ) ^ 35 := by ring
  have hh₀S : h₀ ∈ S :=
    (hS h₀).mpr ⟨hh₀, hbig₀'.trans (mul_le_mul_of_nonneg_right h32 (norm_nonneg _))⟩
  -- the lifts (BINARY-A)
  obtain ⟨z, -, hzb, hz2, hz3, hzh₀⟩ := lifts_exist D S hS h₀ hh₀ h₀0 hbig₀'
  -- the smoothed function and its derivative
  obtain ⟨a, ha⟩ : ∃ a : ℤ → ℂ,
      a = fun h => (1 / ((m + 1 : ℕ) : ℂ)) * (starRingEnd ℂ) (fsum (m + 1) Sf h) :=
    ⟨fun h => (1 / ((m + 1 : ℕ) : ℂ)) * (starRingEnd ℂ) (fsum (m + 1) Sf h), rfl⟩
  obtain ⟨P, hP⟩ : ∃ P : Fin (m + 1) → ℂ, P = ∑ h ∈ S, a h • chi (m + 1) h :=
    ⟨∑ h ∈ S, a h • chi (m + 1) h, rfl⟩
  obtain ⟨Dq, hDq⟩ : ∃ Dq : Fin (m + 1) → ℂ,
      Dq = ∑ h ∈ S, (((z h : ℚ) : ℂ) * a h) • chi (m + 1) h :=
    ⟨∑ h ∈ S, (((z h : ℚ) : ℂ) * a h) • chi (m + 1) h, rfl⟩
  have hsm := smooth_idem hb H (by omega) Sf D.hSf hW S hS' P (by rw [hP, ha])
  obtain ⟨hPd, hQ⟩ := hsm
  have hQ0 : 0 ≤ (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2 := by
    positivity
  -- the identity of the chain rule
  have hid := chain_fourier hb S a (fun h => ((z h : ℚ) : ℂ)) h₀
    (fun i hi j hj hd => by
      have := hz2 i hi j hj hd
      beta_reduce
      exact_mod_cast this)
    (fun i hi j hj k hk hd => by
      have := hz3 i hi j hj k hk hd
      beta_reduce
      exact_mod_cast this)
  beta_reduce at hid
  rw [← hP, ← hDq] at hid
  -- norms of the coefficients
  have hna : ∀ h, ‖a h‖ = ‖fsum (m + 1) Sf h‖ / ((m : ℝ) + 1) := by
    intro h; rw [ha]; beta_reduce; rw [bb_norm_acoef, Nat.cast_add, Nat.cast_one]
  have hsumS : ∑ h ∈ S, ‖a h‖ ≤ H := by rw [ha]; exact bb_sum_acoef_le hb H Sf hW S hSs
  -- (a) the height of the lift at `h₀`
  have ha' : 1 ≤ (H : ℝ) ^ 7 * ‖((z h₀ : ℚ) : ℂ)‖ := by
    rw [Complex.norm_ratCast]; exact hzh₀
  -- (p) the coefficient of `P` at `h₀`
  have hLP : coef (m + 1) h₀ P = a h₀ := by
    rw [hP, map_sum, Finset.sum_eq_single h₀]
    · rw [map_smul, coef_chi hb, if_pos (by simp), smul_eq_mul, mul_one]
    · intro h hh hne
      rw [map_smul, coef_chi hb, if_neg, smul_zero]
      intro hd
      exact hne (sres_inj (hSs hh) hh₀ hd)
    · intro hn; exact absurd hh₀S hn
  have hp : 1 ≤ (H : ℝ) ^ 2 * ‖coef (m + 1) h₀ P‖ := by
    rw [hLP, hna, mul_div_assoc', le_div_iff₀ hbR, one_mul]
    have : (32 : ℝ) * H ≤ (H : ℝ) ^ 2 := by nlinarith
    exact hbig₀'.trans (mul_le_mul_of_nonneg_right this (norm_nonneg _))
  -- (g) `p - g` is the coefficient of `(1 - 2P)(P - P²)`
  have hpg : coef (m + 1) h₀ P - (3 * coef (m + 1) h₀ (P ^ 2) - 2 * coef (m + 1) h₀ (P ^ 3))
      = coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2)) := by
    have e : (1 - (2 : ℂ) • P) * (P - P ^ 2) = P - (3 : ℂ) • P ^ 2 + (2 : ℂ) • P ^ 3 := by
      funext d
      simp only [Pi.mul_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, Pi.pow_apply,
        Pi.one_apply, smul_eq_mul]
      ring
    rw [e, map_add, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul]; ring
  have hq : ∀ d, ‖(1 - (2 : ℂ) • P) d‖ ≤ 1 + 2 * H := by
    intro d
    simp only [Pi.sub_apply, Pi.one_apply, Pi.smul_apply, smul_eq_mul]
    calc ‖1 - 2 * P d‖ ≤ ‖(1 : ℂ)‖ + ‖2 * P d‖ := norm_sub_le _ _
      _ = 1 + 2 * ‖P d‖ := by rw [norm_one, norm_mul]; norm_num
      _ ≤ 1 + 2 * H := by linarith [hPd d]
  have hq2 : (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(1 - (2 : ℂ) • P) d‖ ^ 2
      ≤ (1 + 2 * (H : ℝ)) ^ 2 := by
    have hb1 : (0 : ℝ) ≤ 1 / ((m + 1 : ℕ) : ℝ) := by positivity
    calc (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(1 - (2 : ℂ) • P) d‖ ^ 2
        ≤ (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), (1 + 2 * (H : ℝ)) ^ 2 := by
          refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun d _ => ?_) hb1
          exact pow_le_pow_left₀ (norm_nonneg _) (hq d) 2
      _ = (1 + 2 * (H : ℝ)) ^ 2 := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
          field_simp
  have hg : (H : ℝ) ^ 3 * ‖coef (m + 1) h₀ P
      - (3 * coef (m + 1) h₀ (P ^ 2) - 2 * coef (m + 1) h₀ (P ^ 3))‖ ≤ 1 := by
    rw [hpg]
    have h1 := coef_mul_norm_sq_le hb h₀ (1 - (2 : ℂ) • P) (P - P ^ 2)
    have hc : (1 + 2 * (H : ℝ)) ^ 2 * (H : ℝ) ^ 6 ≤ (H : ℝ) ^ 31 := by
      have e1 : (1 + 2 * (H : ℝ)) ^ 2 ≤ (H : ℝ) ^ 3 := by
        nlinarith [mul_le_mul_of_nonneg_right hHr (sq_nonneg (H : ℝ))]
      calc (1 + 2 * (H : ℝ)) ^ 2 * (H : ℝ) ^ 6 ≤ (H : ℝ) ^ 3 * (H : ℝ) ^ 6 := by gcongr
        _ ≤ (H : ℝ) ^ 31 := by
          rw [← pow_add]; exact pow_le_pow_right₀ (by linarith) (by norm_num)
    have hx0 : 0 ≤ (H : ℝ) ^ 3 * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖ := by
      positivity
    have hsq : ((H : ℝ) ^ 3 * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖) ^ 2 ≤ 1 := by
      calc ((H : ℝ) ^ 3 * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖) ^ 2
          = (H : ℝ) ^ 6 * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖ ^ 2 := by ring
        _ ≤ (H : ℝ) ^ 6 * ((1 + 2 * (H : ℝ)) ^ 2
              * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)) :=
          mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_right hq2 hQ0)) (by positivity)
        _ = ((1 + 2 * (H : ℝ)) ^ 2 * (H : ℝ) ^ 6)
              * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2) := by ring
        _ ≤ (H : ℝ) ^ 31 * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2) :=
          mul_le_mul_of_nonneg_right hc hQ0
        _ ≤ 1 := hQ
    exact (sq_le_one_iff₀ hx0).mp hsq
  -- (e) the coefficient of `D (P - P²)`
  have hD2 : (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖Dq d‖ ^ 2 ≤ 16 * (H : ℝ) ^ 8 := by
    rw [hDq, l2_of_coeffs hb S hSs]
    calc ∑ h ∈ S, ‖((z h : ℚ) : ℂ) * a h‖ ^ 2 ≤ ∑ h ∈ S, 16 * (H : ℝ) ^ 7 * ‖a h‖ := by
          refine Finset.sum_le_sum fun h hh => ?_
          have hy0 : 0 ≤ ‖fsum (m + 1) Sf h‖ / ((m : ℝ) + 1) := by positivity
          have hzy : ((z h : ℚ) : ℝ) ^ 2 * (‖fsum (m + 1) Sf h‖ / ((m : ℝ) + 1))
              ≤ 16 * (H : ℝ) ^ 7 := by
            rw [← mul_div_assoc, div_le_iff₀ hbR]; exact hzb h hh
          rw [norm_mul, mul_pow, hna h, Complex.norm_ratCast, sq_abs]
          nlinarith [mul_le_mul_of_nonneg_left hzy hy0]
      _ = 16 * (H : ℝ) ^ 7 * ∑ h ∈ S, ‖a h‖ := by rw [Finset.mul_sum]
      _ ≤ 16 * (H : ℝ) ^ 7 * H := by gcongr
      _ = 16 * (H : ℝ) ^ 8 := by ring
  have he : (H : ℝ) ^ 10 * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖ ≤ 1 := by
    have h1 := coef_mul_norm_sq_le hb h₀ Dq (P - P ^ 2)
    have hc : 16 * (H : ℝ) ^ 28 ≤ (H : ℝ) ^ 31 := by
      have : (16 : ℝ) ≤ (H : ℝ) ^ 3 := by nlinarith [mul_le_mul_of_nonneg_right hHr (sq_nonneg (H : ℝ))]
      calc 16 * (H : ℝ) ^ 28 ≤ (H : ℝ) ^ 3 * (H : ℝ) ^ 28 := by gcongr
        _ = (H : ℝ) ^ 31 := by ring
    have hx0 : 0 ≤ (H : ℝ) ^ 10 * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖ := by positivity
    have hsq : ((H : ℝ) ^ 10 * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖) ^ 2 ≤ 1 := by
      calc ((H : ℝ) ^ 10 * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖) ^ 2
          = (H : ℝ) ^ 20 * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖ ^ 2 := by ring
        _ ≤ (H : ℝ) ^ 20 * (16 * (H : ℝ) ^ 8
              * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)) :=
          mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_right hD2 hQ0)) (by positivity)
        _ = (16 * (H : ℝ) ^ 28)
              * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2) := by ring
        _ ≤ (H : ℝ) ^ 31 * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2) :=
          mul_le_mul_of_nonneg_right hc hQ0
        _ ≤ 1 := hQ
    exact (sq_le_one_iff₀ hx0).mp hsq
  exact Lumen.Chain.obstruction hHr _ _ _ _ hid ha' hp hg he

end F12B
