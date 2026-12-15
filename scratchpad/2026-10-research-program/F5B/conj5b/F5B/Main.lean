import Conj5.Main
import F5B.IC
import F5B.Classes

/-!
# Theorems C and A and conjecture 5 with `b₀ = 216` (line F5B)

`theoremC` is the proof of `Conj5.theoremC` (`Conj5/Main.lean`) copied verbatim, with three changes only:
the hypothesis `4096 ≤ b` is `216 ≤ b`, IC comes from `F5B.ic_of_216` instead of `Conj5.ic_of_large`, and the
class of the leading coefficient from `F5B.class_big216` instead of `KNice5.class_big` (same conclusion
`BigClass`).  Every other step uses only `20 ≤ b` (or less) and the audited lemmas of `conj5f`/`knice`.
-/

namespace F5B

open Finset Conj5

/-- **Theorem C** for `b ≥ 216` -/
theorem theoremC {b : ℕ} (hb : 216 ≤ b) (k : ℕ) (hk : KK b ≤ k) (hfeas : Niceness.KFeasible b k) :
    ∃ n, Niceness.KNice b k n := by
  have hb20 : 20 ≤ b := by omega
  have hic := ic_of_216 hb
  obtain ⟨hM01, hm8, hmι, hmη, hη⟩ := M0_ge hb20 hic
  obtain ⟨hι, -⟩ := iota_pos hb20 hic
  have hρ := slv_rho_pos b
  have he0 := des_eps0_pos b
  have hP1 : 1 ≤ PP b := Nat.one_le_pow _ _ (dd_pos (by omega))
  obtain ⟨n₀, hlen₀, hmod₀⟩ := hfeas
  set r := n₀ % (b - 1) with hrdef
  have hr : r < b - 1 := Nat.mod_lt _ (by omega)
  obtain ⟨hL, hlift⟩ := liftsOf_spec hb20 r hm8 hη hmη
  have hHc : HcOf b r < b - 1 := by unfold HcOf; exact main_toNat_emod _ (by omega)
  have hMB : MacroBounds b (mm b) (Mr b r) := macroOf_bounds hb20 (strs b) (liftsOf b r) hL (HcOf b r) hHc
  set m := mm b with hm
  set P := PP b with hPdef
  set T := Tr b r with hT
  set Q := 5 * (m + 1) * P with hQdef
  have hQ : 0 < Q := Nat.mul_pos (by omega) (by omega)
  have hjmax : jmaxOf b = 30 + Q := rfl
  have hKK := (KK_ge (A := 0) hr (by positivity)).2
  have hkb : KK b ≤ k * b := hk.trans (Nat.le_mul_of_pos_right k (by omega))
  -- the length class `w` and the column number `V` (F5-D4 (c))
  set X := k * b - 5 * T - 30 with hX
  set w := 30 + X % Q with hw
  set V := P * (X / Q) with hV
  have hdm := Nat.div_add_mod X Q
  have hVQ : 5 * (m + 1) * V = Q * (X / Q) := by rw [hV, hQdef]; ring
  have hwQ : X % Q < Q := Nat.mod_lt _ hQ
  have hwV : 5 * (m + 1) * V + 5 * T + w = k * b := by
    have e1 : 5 * (m + 1) * (V0 b + P) = 5 * (m + 1) * V0 b + Q := by rw [hQdef]; ring
    rw [e1] at hKK
    generalize Q * (X / Q) = U at hdm hVQ
    generalize 5 * (m + 1) * V = Y at hVQ ⊢
    generalize 5 * (m + 1) * V0 b = Y0 at hKK
    generalize k * b = KB at hkb hX ⊢
    omega
  have hw5 : w % 5 ≠ 1 := by
    have h5 := KNice5.len_sum_mod5 (b := b) (n := n₀) (by omega)
    rw [hlen₀] at h5
    have hQ5 : 5 ∣ Q := ⟨(m + 1) * P, by rw [hQdef]; ring⟩
    have h55 := Nat.mod_mod_of_dvd X hQ5
    have e1 : 5 * (m + 1) * (V0 b + P) = 5 * (m + 1) * V0 b + Q := by rw [hQdef]; ring
    rw [e1] at hKK
    generalize X % Q = R0 at hw h55 ⊢
    generalize 5 * (m + 1) * V0 b = Y0 at hKK
    generalize k * b = KB at hkb hX h5
    omega
  have hVge : V0 b ≤ V := by
    have e1 : 5 * (m + 1) * (V0 b + P) = 5 * (m + 1) * V0 b + Q := by rw [hQdef]; ring
    rw [e1] at hKK
    have : 5 * (m + 1) * V0 b ≤ 5 * (m + 1) * V := by
      generalize 5 * (m + 1) * V = Y at hwV ⊢
      generalize 5 * (m + 1) * V0 b = Y0 at hKK ⊢
      generalize k * b = KB at hkb hwV
      omega
    exact Nat.le_of_mul_le_mul_left this (by omega)
  -- the leading coefficient (F5-D4 (b))
  obtain ⟨N₁, Mc, w₂, w₃, hcl⟩ := class_big216 hb hw5 (by omega)
  have hw₂ : 10 ≤ w₂ := by have := hcl.hw2; omega
  have hMc : b ^ 4 ≤ Mc := by
    by_contra h
    push_neg at h
    have h1 : Mc ^ 2 < (b ^ 4) ^ 2 := Nat.pow_lt_pow_left h (by norm_num)
    have h2 : b ^ 10 ≤ b ^ w₂ := Nat.pow_le_pow_right (by omega) hw₂
    have h3 := hcl.s2
    have h4 : b ^ 2 * Mc ^ 2 < b ^ 2 * (b ^ 4) ^ 2 := Nat.mul_lt_mul_of_pos_left h1 (by positivity)
    have h5 : b ^ 2 * (b ^ 4) ^ 2 = b ^ 10 := by ring
    omega
  have hdd : dd b ≤ 2 * (b - 1) := by unfold dd; split_ifs <;> omega
  have hD2 : dd b ^ 2 ≤ b ^ 4 := by
    have hb2 : 2 * b ≤ b ^ 2 := by rw [sq]; exact Nat.mul_le_mul_right b (by omega)
    calc dd b ^ 2 ≤ (b ^ 2) ^ 2 := Nat.pow_le_pow_left (by omega) 2
      _ = b ^ 4 := by ring
  have hD2pos : 0 < dd b ^ 2 := by have := dd_pos (b := b) (by omega); positivity
  set A := dd b ^ 2 * ((N₁ + dd b ^ 2 - 1) / dd b ^ 2) with hA
  have hAN : N₁ ≤ A ∧ A < N₁ + dd b ^ 2 := by
    have h1 := Nat.div_add_mod (N₁ + dd b ^ 2 - 1) (dd b ^ 2)
    have h2 := Nat.mod_lt (N₁ + dd b ^ 2 - 1) hD2pos
    rw [hA]
    generalize dd b ^ 2 * ((N₁ + dd b ^ 2 - 1) / dd b ^ 2) = A' at h1 ⊢
    generalize (N₁ + dd b ^ 2 - 1) % dd b ^ 2 = R' at h1 h2
    generalize dd b ^ 2 = D at *
    omega
  have hN1 := hcl.hN1
  have hlenA : Niceness.len b (A ^ 2) + Niceness.len b (A ^ 3) = w := (hcl.mem A).2 ⟨hAN.1, by omega⟩
  have hAlt : A < b ^ jmaxOf b := by
    have h1 := hcl.r2 (A - N₁) (by omega)
    rw [show N₁ + (A - N₁) = A by omega] at h1
    have h2 : A ≤ A ^ 2 := Nat.le_self_pow (by norm_num) A
    have h3 : b ^ w₂ ≤ b ^ jmaxOf b := Nat.pow_le_pow_right (by omega) (by have := hcl.hw; omega)
    omega
  set H := highOf b A with hH
  have hJ1 : 1 ≤ JJ b := by unfold JJ; omega
  have hHok : HighOk b m (Mr b r) (jmaxOf b) (nsw b) H := by
    refine ⟨hb20, by rw [hjmax]; omega, hAlt, by show 1 ≤ A; omega, dvd_mul_right _ _,
      fun ν => ⟨by simp [hH, highOf, ctypeOf], ?_⟩⟩
    simp only [hH, highOf, ctypeOf]
    have hν := ν.isLt
    have : (ν : ℕ) / (2 * JJ b) < b - 1 := by
      rw [Nat.div_lt_iff_lt_mul (by omega)]; unfold nsw at hν; linarith
    omega
  -- the exact affine formula and the chosen offset vector
  obtain ⟨E, hEsum, hE⟩ := count_affine hb20 hm8 hMB hHok (etaRef b)
  have hEof := Eof_spec (b := b) (r := r) (A := A) ⟨E, hE⟩
  -- the sizes (Lemma 7.6)
  have hV0 := (KK_ge hr hAlt).1
  have hVq : V0of b r A ≤ V := by
    have : (V0 b : ℚ) ≤ V := by exact_mod_cast hVge
    linarith
  have hmpos : (0 : ℚ) < m := by have : 0 < m := by omega
                                 exact_mod_cast this
  have hP' : (0 : ℚ) < P := by exact_mod_cast (show 0 < P by omega)
  unfold V0of at hVq
  have a1 : 0 ≤ 8 * iota b * (2 * ∑ c ∈ range b, |Eof b r A c| + PP b * ∑ c ∈ range b,
      |betaF (m := mm b) (Mr b r) (b - 1) c|) / (mm b * rho b) := by positivity
  have a2 : 0 ≤ 4 * (PP b : ℚ) / rho b := div_nonneg (mul_nonneg (by norm_num) (Nat.cast_nonneg _)) hρ.le
  have a3 : 0 ≤ 2 * (Thr b r : ℚ) / eps0 b := div_nonneg (mul_nonneg (by norm_num) (Nat.cast_nonneg _)) he0.le
  have hV1 : 8 * iota b * (2 * ∑ c ∈ range b, |Eof b r A c| + P * ∑ c ∈ range b,
      |betaF (m := m) (Mr b r) (b - 1) c|) ≤ m * rho b * V := by
    have : 8 * iota b * (2 * ∑ c ∈ range b, |Eof b r A c| + PP b * ∑ c ∈ range b,
      |betaF (m := mm b) (Mr b r) (b - 1) c|) / (mm b * rho b) ≤ V := by linarith
    rw [div_le_iff₀ (by positivity)] at this; linarith
  have hV2 : 4 * (P : ℚ) ≤ rho b * V := by
    have : 4 * (PP b : ℚ) / rho b ≤ V := by linarith
    rw [div_le_iff₀ hρ] at this; linarith
  have hV3 : 2 * (Thr b r : ℚ) ≤ eps0 b * V := by
    have : 2 * (Thr b r : ℚ) / eps0 b ≤ V := by linarith
    rw [div_le_iff₀ he0] at this; linarith
  have hPV : P ∣ V := dvd_mul_right _ _
  -- `E = E_of` through a point of the chamber
  obtain ⟨x0, hx0, hx0pos⟩ := main_chamber hb20 hP1 hPV hV2 hV3
  have hEE : ∀ c, E c = Eof b r A c := by
    intro c; have h1 := hE V x0 hx0 hx0pos c; have h2 := hEof V x0 hx0 hx0pos c; linarith
  have hk' : (k : ℚ) * b = 5 * (m + 1) * V + ∑ c ∈ range b, Eof b r A c := by
    rw [← sum_congr rfl (fun c _ => hEE c), hEsum]
    have : ((5 * (m + 1) * V + 5 * T + w : ℕ) : ℚ) = ((k * b : ℕ) : ℚ) := by rw [hwV]
    push_cast at this
    rw [← this, ← hlenA, hT]; unfold Tr; simp only [hH, highOf]; push_cast; ring
  -- Lemmas 7.5, 7.6
  have hF : IsAffine b (Fcnt 0 b m (Mr b r)) (alphaF (m := m) (Mr b r)) (betaF (m := m) (Mr b r)) :=
    fun t c => Fcnt_affine _ t c
  have hclose : ∀ t, InBox b (rho b) (fun j => t j) →
      ∑ c ∈ range b, |Fcnt 0 b m (Mr b r) t c - Fid b m t c|
        ≤ 3 * ((b : ℚ) - 1) ^ 2 + 3 * b * etaQ b * m :=
    fun t ht => F_close (ns := 0) (M₀ := M0 b) hb20 hic hM01 rfl hm8 (liftsOf b r) hL (HcOf b r) hHc
      (etaQ b) hη.le hlift ht
  have h24 : 24 * iota b * ((b : ℚ) - 1) ^ 2 ≤ m * rho b := by
    rw [div_le_iff₀ hρ] at hmι; linarith
  have hc₂ : 4 * iota b * (3 * ((b : ℚ) - 1) ^ 2 + 3 * b * etaQ b * m) ≤ m * rho b := by
    have e : 4 * iota b * (3 * b * etaQ b * m) = m * rho b / 2 := by
      unfold etaQ; field_simp; ring
    rw [mul_add, e]; linarith
  have hm5 : 40 * iota b ≤ m * rho b := by
    have : (19 : ℚ) ≤ (b : ℚ) - 1 := by have : (20 : ℚ) ≤ b := by exact_mod_cast hb20
                                        linarith
    have hp2 : (19 : ℚ) ^ 2 ≤ ((b : ℚ) - 1) ^ 2 := pow_le_pow_left₀ (by norm_num) this 2
    have := mul_le_mul_of_nonneg_left hp2 (by positivity : (0 : ℚ) ≤ 24 * iota b)
    linarith
  obtain ⟨x, hch, hxpos, hbd⟩ := solve_round hb20 hic hF hclose hc₂ hm5 (fun t => Fcnt_sum hb20 hm8 t) hP1
    (Eof b r A) hPV hV1 hV2 hV3 hk'
  -- the root and its counts
  have hroot : RootOk m (Mr b r) (jmaxOf b) H V x := ⟨hm8, hMB, hHok, chamber_sep hb20 hch hxpos, hch⟩
  set n := nR m (Mr b r) (jmaxOf b) H (etaRef b) V x with hn
  have hcnt : ∀ c, (KNice5.cnt b n c : ℚ) = V * Fcnt 0 b m (Mr b r) (fun j => (x j : ℚ) / V) c
      + Eof b r A c := by
    intro c; rw [hEof V x hch hxpos c, Fcnt_ns]
  set v : ℕ → ℤ := fun c => (k : ℤ) - KNice5.cnt b n c with hv
  have hBst : Bstar b P (betaF (m := m) (Mr b r)) ≤ Bst b :=
    single_le_sum (f := fun r' => Bstar b (PP b) (betaF (m := mm b) (Mr b r')))
      (fun _ _ => by unfold Bstar; positivity) (mem_range.2 hr)
  have hvb : ∀ c < b, |v c| ≤ ((⌈Bst b⌉₊ : ℕ) : ℤ) := by
    intro c hc
    have h1 := hbd c hc
    rw [← hcnt c, abs_sub_comm] at h1
    have h2 : (|v c| : ℚ) ≤ ((⌈Bst b⌉₊ : ℕ) : ℚ) := by
      have : ((|v c| : ℤ) : ℚ) = |(k : ℚ) - KNice5.cnt b n c| := by simp [hv]
      rw [Int.cast_abs] at this
      rw [this]
      exact h1.trans (hBst.trans (Nat.le_ceil _))
    exact_mod_cast h2
  -- `v ∈ Λ`
  have hsum_cnt : ∑ c ∈ range b, (KNice5.cnt b n c : ℤ) = k * b := by
    have h1 := KNice5.sum_cnt (b := b) (n := n) (by omega)
    rw [Fin.sum_univ_eq_sum_range (fun c => KNice5.cnt b n c) b, len_nR hroot] at h1
    have : ∑ c ∈ range b, KNice5.cnt b n c = k * b := by
      rw [h1, ← hwV, hT, hlenA.symm]; simp only [Tr, H, highOf]; ring
    exact_mod_cast this
  have hsum_v : ∑ c ∈ range b, v c = 0 := by
    simp only [hv, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, hsum_cnt]; push_cast; ring
  have hnr : n ≡ r [MOD b - 1] := by
    have h1 := nR_mod (η := etaRef b) hroot
    have hdvd1 : ((b : ℤ) - 1) ∣ (n : ℤ) - (∑ i ∈ range m, ((Mr b r).C i + ∑ j : Fin b, (Mr b r).Dm i j)
        + (Mr b r).Hc) := Int.dvd_of_emod_eq_zero h1
    set M₀' := macroOf b (strs b) (fun _ => 0) 0 with hM₀'
    set S₀ := ∑ i ∈ range m, (M₀'.C i + ∑ j : Fin b, M₀'.Dm i j) with hS₀
    have hS : ∑ i ∈ range m, ((Mr b r).C i + ∑ j : Fin b, (Mr b r).Dm i j)
        = S₀ + ((b : ℤ) - 1) * ∑ i ∈ range m, (liftsOf b r i : ℤ) := by
      rw [hS₀, mul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun i _ => ?_
      simp only [hM₀', Mr, macroOf]; push_cast; ring
    have hHcz : ((Mr b r).Hc : ℤ) = ((r : ℤ) - S₀) % ((b : ℤ) - 1) := by
      show ((HcOf b r : ℕ) : ℤ) = _
      unfold HcOf
      rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))]
    have hdvd2 : ((b : ℤ) - 1) ∣ ((r : ℤ) - S₀) % ((b : ℤ) - 1) - ((r : ℤ) - S₀) :=
      (Int.mod_modEq ((r : ℤ) - S₀) ((b : ℤ) - 1)).symm.dvd
    rw [hS, hHcz] at hdvd1
    rw [Nat.modEq_iff_dvd]
    have hcast : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by push_cast [show 1 ≤ b by omega]; ring
    rw [hcast]
    have : (r : ℤ) - n = -((n : ℤ) - (S₀ + ((b : ℤ) - 1) * ∑ i ∈ range m, (liftsOf b r i : ℤ)
        + ((r : ℤ) - S₀) % ((b : ℤ) - 1))) - ((b : ℤ) - 1) * ∑ i ∈ range m, (liftsOf b r i : ℤ)
        - (((r : ℤ) - S₀) % ((b : ℤ) - 1) - ((r : ℤ) - S₀)) := by ring
    rw [this]
    exact dvd_sub (dvd_sub (dvd_neg.2 hdvd1) (dvd_mul_right _ _)) hdvd2
  have hmod_v : ((b : ℤ) - 1) ∣ ∑ c ∈ range b, (c : ℤ) * v c := by
    have hS1 := KNice5.sum_mul_cnt_modEq (b := b) (n := n) (by omega)
    rw [Fin.sum_univ_eq_sum_range (fun c => c * KNice5.cnt b n c) b] at hS1
    have hr0 : n₀ ≡ r [MOD b - 1] := (Nat.mod_modEq n₀ (b - 1)).symm
    have hchain : ∑ c ∈ range b, c * KNice5.cnt b n c ≡ k * (b * (b - 1) / 2) [MOD b - 1] :=
      hS1.trans (((hnr.pow 2).add (hnr.pow 3)).trans ((((hr0.pow 2).add (hr0.pow 3))).symm.trans hmod₀))
    rw [Nat.modEq_iff_dvd] at hchain
    have hG : ∑ c ∈ range b, (c : ℤ) = ((b * (b - 1) / 2 : ℕ) : ℤ) := by
      rw [← Nat.cast_sum, Finset.sum_range_id]
    have hcast : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by push_cast [show 1 ≤ b by omega]; ring
    rw [hcast] at hchain
    have : ∑ c ∈ range b, (c : ℤ) * v c = ((k * (b * (b - 1) / 2) : ℕ) : ℤ)
        - ((∑ c ∈ range b, c * KNice5.cnt b n c : ℕ) : ℤ) := by
      simp only [hv, mul_sub, sum_sub_distrib]
      push_cast
      rw [← sum_mul, hG]; push_cast; ring
    rw [this]
    exact hchain
  obtain ⟨a, ha, hva⟩ := lam_decomp (by omega : 7 ≤ b) ⟨hsum_v, hmod_v⟩ hvb
  have ha' : ∀ c ∈ Icc 1 (b - 1), |a c| < JJ b := by
    intro c hc
    have := ha c hc
    have e : ((JJ b : ℕ) : ℤ) = (b : ℤ) * (b + 1) * ((⌈Bst b⌉₊ : ℕ) : ℤ) + 1 := by unfold JJ; push_cast; ring
    rw [e]; linarith
  -- the change of setting (Lemma 6.6)
  refine ⟨nR m (Mr b r) (jmaxOf b) H (etaNew b a) V x, fun d hd => ?_⟩
  have hsw := switch_many hroot (etaRef b) (etaNew b a) d
  have hms := main_switch (by omega : 7 ≤ b) a ha' d
  have hfin : (KNice5.cnt b (nR m (Mr b r) (jmaxOf b) H (etaNew b a) V x) d : ℤ) = k := by
    rw [hsw]
    have e : ∀ ν, H.ctype ν = ctypeOf b ν := fun ν => rfl
    simp only [e]
    rw [sub_eq_add_neg, add_assoc, ← sub_eq_add_neg, hms, ← hva d hd]
    simp only [hv]; ring
  exact_mod_cast hfin


/-- **Theorem A** with `b₀ = 216` -/
theorem theoremA : ∀ b : ℕ, 216 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n :=
  fun b hb => ⟨KK b, fun k hk hfeas => F5B.theoremC hb k hk hfeas⟩

/-- **conjecture 5**, re-derived from `theoremA` with `b₀ = 216` -/
theorem conj5_holds : Niceness.conj5 := ⟨216, F5B.theoremA⟩

end F5B
