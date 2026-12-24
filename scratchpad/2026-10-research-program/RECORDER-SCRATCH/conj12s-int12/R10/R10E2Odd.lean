import R10Defs

/-!
# Round 10, leg L9: E2 `even_oddq` (F §2.1 with FB §1): odd `q` gives a collision

The text (`contrib/lumen/cofactor-four/PROOF.md` §2.1). `m = 4P`, `x = 2h`, `Y = h³`, `X = x³ = 8Y`, and
`qY = 2Pa + t` with `q` odd. Take `S` with `P ∣ t(S − 1) + a` (one class mod P), `e = 1` for `S` odd and `2` for `S`
even, `k± = (S ± qe)/2`. With `A(k) = X·(m²C(k) + mk + 1)` (so that the cube label is `⌊b·{A(k)/m³}⌋`):
* `A(k₊) − A(k₋) ≡ 8tem (mod m³)` (`e2_cong1`), the same for `e′ = e + 16` and `k₋ − 8q`;
* `A(k₋) − A(k₋ − 8q) ≡ −32tq(e+8)m² + 64tm (mod m³)` (`e2_cong2`).
If neither pair has equal labels, both left values sit within `b·8|t|e′m` of the same end of their label block
(`e2_shift`), while their difference is `≡ −t·K (mod m³)` with `K = 32m²(q(e+8) − 2) − 64m`, too far from `0`
(`e2_num`, `e2_facts`): one pair collides. Every `P + 1` consecutive values of `S` contain the class, so the four
indices fit in the `E − 6` cube positions whose labels are distinct (`e2_cube_inj`, from `hend` through
`HighOK`/`LowOK`, not from `Window`: audit note N2).
-/

namespace F12S.R10

open F12S

/-! ## 1. Cube–cube distinctness from the ends -/

/-- the cube labels on `E − 6` consecutive positions are distinct (high end: positions `2 … E − 5`; low end:
positions `−E … −7` inside `−E … −1`) -/
theorem e2_cube_inj {m x E : ℕ} (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (hE : 8 ≤ E)
    (hend : JGe (m + 1) x E ∨ KGe (m + 1) x E) :
    ∃ K₁ : ℤ, ∀ k k' : ℤ, K₁ ≤ k → k ≤ K₁ + E - 7 → K₁ ≤ k' → k' ≤ K₁ + E - 7 →
      F12S.C70.lab m ((x : ℤ) ^ 3) k = F12S.C70.lab m ((x : ℤ) ^ 3) k' → k = k' := by
  rcases hend with h | h
  · obtain ⟨v, hv, -, y, z, hy, hz, hyd, hzd, hnd⟩ := h
    have hc := hnd.of_append_right
    refine ⟨-(E : ℤ), fun k k' hk1 hk2 hk1' hk2' he => ?_⟩
    have hj : (-k - 1).toNat < v := by omega
    have hj' : (-k' - 1).toNat < v := by omega
    have e1 := F12S.C70.dig_low_eq_lab m x v z _ hm h1 hx hz hzd hj
    have e2 := F12S.C70.dig_low_eq_lab m x v z _ hm h1 hx hz hzd hj'
    rw [show -(((-k - 1).toNat : ℕ) : ℤ) - 1 = k by omega] at e1
    rw [show -(((-k' - 1).toNat : ℕ) : ℤ) - 1 = k' by omega] at e2
    have hd : Niceness.dig (m + 1) z (-k - 1).toNat = Niceness.dig (m + 1) z (-k' - 1).toNat := by
      have : (Niceness.dig (m + 1) z (-k - 1).toNat : ℤ) = Niceness.dig (m + 1) z (-k' - 1).toNat := by
        rw [e1, e2, he]
      exact_mod_cast this
    have := List.inj_on_of_nodup_map hc (List.mem_range.mpr hj) (List.mem_range.mpr hj') hd
    omega
  · rcases h with h | ⟨u, hu, -, h⟩
    · omega
    obtain ⟨-, hc, -⟩ := List.nodup_append.mp h
    have hz : lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) ≤ 2 := by
      unfold lead0; split_ifs <;> omega
    refine ⟨2, fun k k' hk1 hk2 hk1' hk2' he => ?_⟩
    have hm1 : k.toNat + 1 ∈ List.Ico (lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) + 1) (u - 3) :=
      List.Ico.mem.mpr ⟨by omega, by omega⟩
    have hm2 : k'.toNat + 1 ∈ List.Ico (lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) + 1) (u - 3) :=
      List.Ico.mem.mpr ⟨by omega, by omega⟩
    have e1 := F12S.C70.fracDig_eq_lab m x (k.toNat + 1) hm h1 hx (by omega)
    have e2 := F12S.C70.fracDig_eq_lab m x (k'.toNat + 1) hm h1 hx (by omega)
    rw [show ((k.toNat + 1 : ℕ) : ℤ) - 1 = k by omega] at e1
    rw [show ((k'.toNat + 1 : ℕ) : ℤ) - 1 = k' by omega] at e2
    have hd : fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (k.toNat + 1) =
        fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (k'.toNat + 1) := by
      have : (fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (k.toNat + 1) : ℤ) =
          fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (k'.toNat + 1) := by
        rw [e1, e2, he]
      exact_mod_cast this
    have := List.inj_on_of_nodup_map hc hm1 hm2 hd
    omega

/-! ## 2. Labels as blocks of a residue -/

/-- `A(k) = X·(m²·C(k) + m·k + 1)` -/
def e2_A (m X k : ℤ) : ℤ := X * (m ^ 2 * (k * (k - 1) / 2) + m * k + 1)

/-- the cube label is the block index of `b·A(k) mod b·m³` in blocks of `m³` -/
theorem e2_lab {m : ℤ} (hm : 0 < m) (X k : ℤ) :
    F12S.C70.lab m X k = ((m + 1) * e2_A m X k) % ((m + 1) * m ^ 3) / m ^ 3 := by
  rw [F12S.C70.lab_eq_rho _ _ _ hm, Int.mul_emod_mul_of_pos _ _ (by omega : 0 < m + 1)]
  rfl

/-- a residue in `[0, NM)` moved by `Δ` without leaving its block of length `M` keeps its block index -/
theorem e2_block {N M Φ Φ' Δ : ℤ} (hM : 0 < M) (h0 : 0 ≤ Φ) (h1 : Φ < N * M) (h0' : 0 ≤ Φ')
    (h1' : Φ' < N * M) (hc : N * M ∣ Φ' - (Φ + Δ)) (hr0 : 0 ≤ Φ % M + Δ) (hr1 : Φ % M + Δ < M) :
    Φ' / M = Φ / M := by
  have hQ : Φ / M < N := Int.ediv_lt_of_lt_mul hM h1
  have hdec : Φ = Φ % M + M * (Φ / M) := (Int.emod_add_mul_ediv Φ M).symm
  have h2 : M * (Φ / M) + M ≤ M * N := by
    have := mul_le_mul_of_nonneg_left (show Φ / M + 1 ≤ N by omega) hM.le
    rw [mul_add, mul_one] at this; exact this
  have hNM : N * M = M * N := mul_comm N M
  have hq0 : 0 ≤ M * (Φ / M) := mul_nonneg hM.le (Int.ediv_nonneg h0 hM.le)
  have h3 : Φ' - (Φ + Δ) = 0 :=
    Int.eq_zero_of_abs_lt_dvd hc (abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩)
  have h4 : Φ' = (Φ % M + Δ) + (Φ / M) * M := by linarith [mul_comm M (Φ / M)]
  rw [h4, Int.add_mul_ediv_right _ _ hM.ne', Int.ediv_eq_zero_of_lt hr0 hr1, zero_add]

/-- if `A′ ≡ A + δ (mod M)` and the labels differ, the residue of `A` sits within `b·δ` of the end of its block -/
theorem e2_shift {b M A A' δ c : ℤ} (hb : 0 < b) (hM : 0 < M) (h : A' - A - δ = M * c)
    (hne : (b * A') % (b * M) / M ≠ (b * A) % (b * M) / M) :
    ¬ (0 ≤ (b * A) % (b * M) % M + b * δ ∧ (b * A) % (b * M) % M + b * δ < M) := by
  rintro ⟨h0, h1⟩
  have hbM : 0 < b * M := mul_pos hb hM
  apply hne
  refine e2_block (N := b) hM (Int.emod_nonneg _ hbM.ne') (Int.emod_lt_of_pos _ hbM)
    (Int.emod_nonneg _ hbM.ne') (Int.emod_lt_of_pos _ hbM) ?_ h0 h1
  refine ⟨c - (b * A') / (b * M) + (b * A) / (b * M), ?_⟩
  have e1 := Int.emod_def (b * A') (b * M)
  have e2 := Int.emod_def (b * A) (b * M)
  linear_combination e1 - e2 + b * h

/-- the difference of the two in-block residues is `b·δ` modulo `M` -/
theorem e2_diff {b M A₁ A₂ δ c : ℤ} (hc : A₁ - A₂ - δ = M * c) :
    ∃ j, (b * A₁) % (b * M) % M - (b * A₂) % (b * M) % M - b * δ = M * j := by
  refine ⟨b * c - b * ((b * A₁) / (b * M) - (b * A₂) / (b * M)) -
    ((b * A₁) % (b * M) / M - (b * A₂) % (b * M) / M), ?_⟩
  have e1 := Int.emod_def (b * A₁) (b * M)
  have e2 := Int.emod_def (b * A₂) (b * M)
  have e3 := Int.emod_def ((b * A₁) % (b * M)) M
  have e4 := Int.emod_def ((b * A₂) % (b * M)) M
  linear_combination e3 - e4 + e1 - e2 + b * hc

/-! ## 3. The two congruences (F (4) and the comparison of the left ends) -/

theorem e2_tri (k : ℤ) : 2 * (k * (k - 1) / 2) = k * (k - 1) := by
  obtain ⟨u, hu⟩ := Int.even_mul_pred_self k
  rw [hu]; omega

/-- F (4): `A(k + qe) − A(k) ≡ 8tem (mod m³)`, `m = 4P`, when `P ∣ t(S − 1) + a`, `S = 2k + qe` -/
theorem e2_cong1 {P Y q a t e w : ℤ} (k : ℤ) (hY : q * Y = 2 * P * a + t)
    (hw : t * (2 * k + q * e - 1) + a = P * w) :
    e2_A (4 * P) (8 * Y) (k + q * e) - e2_A (4 * P) (8 * Y) k - 8 * t * e * (4 * P) =
      (4 * P) ^ 3 * (2 * a * e * (2 * k + q * e - 1) + e * w) := by
  have h1 := e2_tri (k + q * e)
  have h2 := e2_tri k
  unfold e2_A
  generalize (k + q * e) * (k + q * e - 1) / 2 = T1 at h1 ⊢
  generalize k * (k - 1) / 2 = T2 at h2 ⊢
  linear_combination (64 * P ^ 2 * Y) * h1 - (64 * P ^ 2 * Y) * h2 +
    (64 * P ^ 2 * e * (2 * k + q * e - 1) + 32 * P * e) * hY + (64 * P ^ 2 * e) * hw

/-- the left ends of the two pairs: `A(k) − A(k − 8q) ≡ −32tq(e+8)m² + 64tm (mod m³)` -/
theorem e2_cong2 {P Y q a t e w : ℤ} (k : ℤ) (hY : q * Y = 2 * P * a + t)
    (hw : t * (2 * k + q * e - 1) + a = P * w) :
    e2_A (4 * P) (8 * Y) k - e2_A (4 * P) (8 * Y) (k - 8 * q) -
        (-32 * t * q * (e + 8) * (4 * P) ^ 2 + 64 * t * (4 * P)) =
      (4 * P) ^ 3 * (16 * a * (2 * k + q * e - 1 - q * (e + 8)) + 8 * w) := by
  have h1 := e2_tri k
  have h2 := e2_tri (k - 8 * q)
  unfold e2_A
  generalize k * (k - 1) / 2 = T1 at h1 ⊢
  generalize (k - 8 * q) * (k - 8 * q - 1) / 2 = T2 at h2 ⊢
  linear_combination (64 * P ^ 2 * Y) * h1 - (64 * P ^ 2 * Y) * h2 +
    (512 * P ^ 2 * (2 * k + q * e - 1 - q * (e + 8)) + 256 * P) * hY + (512 * P ^ 2) * hw

/-! ## 4. The scalar contradiction -/

/-- both pairs failing is impossible: the two residues lie within `|t|V` of the same block end, their difference is
`−tK` modulo `M`, and `V < K`, `12(V + K) < M` -/
theorem e2_num {t V V₁ K M j ρ₁ ρ₂ Δ₁ Δ₂ : ℤ} (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hV1 : 0 ≤ V₁) (hV : V₁ ≤ V)
    (hVK : V < K) (hVK2 : 12 * (V + K) < M) (h1 : 0 ≤ ρ₁) (h1' : ρ₁ < M) (h2 : 0 ≤ ρ₂) (h2' : ρ₂ < M)
    (hΔ1 : Δ₁ = t * V₁) (hΔ2 : Δ₂ = t * V)
    (f1 : ¬ (0 ≤ ρ₁ + Δ₁ ∧ ρ₁ + Δ₁ < M)) (f2 : ¬ (0 ≤ ρ₂ + Δ₂ ∧ ρ₂ + Δ₂ < M))
    (hj : ρ₁ - ρ₂ + t * K = M * j) : False := by
  subst hΔ1 hΔ2
  have hV0 : 0 ≤ V := le_trans hV1 hV
  have hK0 : 0 < K := lt_of_le_of_lt hV0 hVK
  have hd : |ρ₁ - ρ₂| < |t| * V := by
    rcases lt_or_gt_of_ne ht0 with hn | hp
    · rw [abs_of_neg hn]
      have hm1 : t * V ≤ t * V₁ := mul_le_mul_of_nonpos_left hV hn.le
      have hm2 : t * V₁ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hn.le hV1
      have hm3 : t * V ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hn.le hV0
      have a1 : ρ₁ + t * V₁ < 0 := by
        by_contra hc; push_neg at hc; exact f1 ⟨hc, by linarith⟩
      have a2 : ρ₂ + t * V < 0 := by
        by_contra hc; push_neg at hc; exact f2 ⟨hc, by linarith⟩
      rw [abs_sub_lt_iff]; constructor <;> linarith
    · rw [abs_of_pos hp]
      have hm1 : t * V₁ ≤ t * V := mul_le_mul_of_nonneg_left hV hp.le
      have hm2 : 0 ≤ t * V₁ := mul_nonneg hp.le hV1
      have a1 : M ≤ ρ₁ + t * V₁ := by
        by_contra hc; push_neg at hc; exact f1 ⟨by linarith, hc⟩
      have a2 : M ≤ ρ₂ + t * V := by
        by_contra hc; push_neg at hc; exact f2 ⟨by linarith, hc⟩
      rw [abs_sub_lt_iff]; constructor <;> linarith
  have htK : |t * K| = |t| * K := by rw [abs_mul, abs_of_pos hK0]
  have hlt : |t| * V < |t| * K := mul_lt_mul_of_pos_left hVK (abs_pos.2 ht0)
  have hsum : |t| * V + |t| * K < M := by
    have h3 : |t| * (V + K) ≤ 12 * (V + K) := mul_le_mul_of_nonneg_right ht (by linarith)
    rw [mul_add] at h3; linarith
  by_cases hj0 : j = 0
  · rw [hj0, mul_zero] at hj
    have : |t * K| = |ρ₁ - ρ₂| := by
      rw [show ρ₁ - ρ₂ = -(t * K) by linarith, abs_neg]
    linarith
  · have hMpos : 0 < M := by linarith [abs_nonneg t, mul_nonneg (abs_nonneg t) hV0]
    have hMj : M ≤ |M * j| := by
      rw [abs_mul, abs_of_pos hMpos]
      exact le_mul_of_one_le_right hMpos.le (Int.one_le_abs hj0)
    have habs : |ρ₁ - ρ₂ + t * K| ≤ |ρ₁ - ρ₂| + |t * K| :=
      abs_le.2 ⟨by linarith [neg_abs_le (ρ₁ - ρ₂), neg_abs_le (t * K)],
        by linarith [le_abs_self (ρ₁ - ρ₂), le_abs_self (t * K)]⟩
    rw [hj] at habs
    linarith

/-- the scalar facts of F §2.1 at `m ≥ 16·10⁶`, `1 ≤ q ≤ 7`, `e ∈ {1, 2}` -/
theorem e2_facts {m q e : ℤ} (hm : 16000000 ≤ m) (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (he : e = 1 ∨ e = 2) :
    0 ≤ 8 * e * m * (m + 1) ∧ 8 * e * m * (m + 1) ≤ 8 * (e + 16) * m * (m + 1) ∧
    8 * (e + 16) * m * (m + 1) < 32 * m ^ 2 * (q * (e + 8) - 2) - 64 * m ∧
    12 * (8 * (e + 16) * m * (m + 1) + (32 * m ^ 2 * (q * (e + 8) - 2) - 64 * m)) < m ^ 3 := by
  have hm0 : (0 : ℤ) ≤ m := by omega
  have hmm := mul_le_mul_of_nonneg_right hm hm0
  have hm3 := mul_le_mul_of_nonneg_right hm (mul_nonneg hm0 hm0)
  have hq1' := mul_le_mul_of_nonneg_left hq1 (mul_nonneg hm0 hm0)
  have hq7' := mul_le_mul_of_nonneg_left hq7 (mul_nonneg hm0 hm0)
  rcases he with rfl | rfl <;>
    refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩

/-! ## 5. E2 -/

/-- E2 `even_oddq` (F §2.1): odd `q` gives a collision -/
theorem even_oddq {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqo : ¬ Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) : False := by
  have hq2 : q % 2 = 1 := Nat.odd_iff.1 (Nat.not_even_iff_odd.1 hqo)
  -- the distinct cube positions
  obtain ⟨K₁, hinj⟩ := e2_cube_inj (m := 4 * P) (x := x) (E := Eeven P) (by omega) hx1 hxm
    (by unfold Eeven; omega) hend
  have hX : ((x : ℕ) : ℤ) ^ 3 = 8 * ((x / 2 : ℕ) : ℤ) ^ 3 := by
    obtain ⟨r, hr⟩ := id hev
    rw [show x / 2 = r by omega, hr]; push_cast; ring
  have hmZ : ((4 * P : ℕ) : ℤ) = 4 * (P : ℤ) := by norm_num
  rw [hmZ, hX] at hinj
  set Y : ℤ := ((x / 2 : ℕ) : ℤ) ^ 3 with hYdef
  have hE' : (P : ℤ) + 281 ≤ 2 * ((Eeven P : ℕ) : ℤ) := by
    have hPo : P % 2 = 1 := Nat.odd_iff.1 (hP.odd_of_ne_two (by omega))
    have : P + 281 ≤ 2 * Eeven P := by unfold Eeven; omega
    exact_mod_cast this
  have hq1' : (1 : ℤ) ≤ q := by exact_mod_cast hq1
  have hq7' : (q : ℤ) ≤ 7 := by exact_mod_cast hq7
  -- the class of `S` modulo `P`
  have hPpos : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have ht12 := abs_le.1 ht
  have hcop : Int.gcd t P = 1 := by
    change Nat.gcd t.natAbs P = 1
    have hn : t.natAbs ≠ 0 := Int.natAbs_ne_zero.2 ht0
    have hlt : t.natAbs < P := by
      rcases Int.natAbs_eq t with h | h <;> omega
    exact Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hP).2
      (fun h => by have := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) h; omega))
  have hB := Int.gcd_eq_gcd_ab t P
  rw [hcop, Nat.cast_one] at hB
  set gA := Int.gcdA t P
  set gB := Int.gcdB t P
  set L₀ : ℤ := 2 * K₁ + 126 with hL₀
  set S₀ : ℤ := 1 - a * gA with hS₀
  set r : ℤ := (S₀ - L₀) % P with hr
  have hr0 : 0 ≤ r := Int.emod_nonneg _ hPpos.ne'
  have hr1 : r < P := Int.emod_lt_of_pos _ hPpos
  have hrdef : r = S₀ - L₀ - P * ((S₀ - L₀) / P) := by rw [hr]; exact Int.emod_def _ _
  set S : ℤ := L₀ + r with hS
  obtain ⟨w, hw⟩ : ∃ w : ℤ, t * (S - 1) + a = P * w :=
    ⟨a * gB - t * ((S₀ - L₀) / P), by rw [hS]; linear_combination t * hrdef + t * hS₀ + a * hB⟩
  -- the parity choice of `e` and the left index `k`
  obtain ⟨e, k, he, hk⟩ : ∃ e k : ℤ, (e = 1 ∨ e = 2) ∧ 2 * k + (q : ℤ) * e = S := by
    rcases Int.emod_two_eq_zero_or_one S with hs | hs
    · exact ⟨2, (S - 2 * q) / 2, Or.inr rfl, by omega⟩
    · exact ⟨1, (S - q) / 2, Or.inl rfl, by omega⟩
  have hw1 : t * (2 * k + (q : ℤ) * e - 1) + a = P * w := by rw [hk]; exact hw
  have hw2 : t * (2 * (k - 8 * q) + (q : ℤ) * (e + 16) - 1) + a = P * w := by
    rw [show 2 * (k - 8 * q) + (q : ℤ) * (e + 16) = 2 * k + (q : ℤ) * e by ring]; exact hw1
  -- the four indices lie in the distinct range
  have hin : K₁ ≤ k - 8 * q ∧ k - 8 * q + q * (e + 16) ≤ K₁ + ((Eeven P : ℕ) : ℤ) - 7 ∧
      K₁ ≤ k ∧ k + q * e ≤ K₁ + ((Eeven P : ℕ) : ℤ) - 7 ∧ 0 < (q : ℤ) * e := by
    rcases he with rfl | rfl <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  obtain ⟨i1, i2, i3, i4, i5⟩ := hin
  have hne1 : F12S.C70.lab (4 * P) (8 * Y) (k + q * e) ≠ F12S.C70.lab (4 * P) (8 * Y) k := by
    intro h
    have := hinj _ _ (by linarith) i4 i3 (by linarith) h
    linarith
  have hne2 : F12S.C70.lab (4 * P) (8 * Y) (k - 8 * q + q * (e + 16)) ≠
      F12S.C70.lab (4 * P) (8 * Y) (k - 8 * q) := by
    intro h
    have := hinj _ _ (by linarith) i2 i1 (by linarith) h
    have : (0 : ℤ) < q * (e + 16) := by rcases he with rfl | rfl <;> linarith
    linarith
  have h4P : (0 : ℤ) < 4 * P := by omega
  simp only [e2_lab h4P] at hne1 hne2
  have hb : (0 : ℤ) < 4 * P + 1 := by omega
  have hM : (0 : ℤ) < (4 * P) ^ 3 := by positivity
  have f1 := e2_shift hb hM (e2_cong1 k hrel hw1) hne1
  have f2 := e2_shift hb hM (e2_cong1 (k - 8 * q) hrel hw2) hne2
  obtain ⟨j, hj⟩ := e2_diff (b := 4 * (P : ℤ) + 1) (M := (4 * P) ^ 3) (e2_cong2 k hrel hw1)
  obtain ⟨g1, g2, g3, g4⟩ := e2_facts (m := 4 * (P : ℤ)) (by omega) hq1' hq7' he
  have hMne : ((4 : ℤ) * P) ^ 3 ≠ 0 := hM.ne'
  exact e2_num ht0 ht g1 g2 g3 g4 (Int.emod_nonneg _ hMne) (Int.emod_lt_of_pos _ hM)
    (Int.emod_nonneg _ hMne) (Int.emod_lt_of_pos _ hM) (by ring) (by ring) f1 f2
    (j := j - 32 * t * q * (e + 8)) (by linear_combination hj)

end F12S.R10
