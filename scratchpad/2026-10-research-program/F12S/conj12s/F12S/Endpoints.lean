import F12S.Defs

/-!
# F12S.Endpoints: the digits x = 0 and x = m have no long end (DESIGN §3, "the endpoint lemma")

For m > 16,000,000 the bar ⌈m/10⌉ is at least 8, and:
* low end: a residue y < b^v with b^v | y·m² − x² is unique (m = b − 1 is a b-adic unit), so y = 0 at x = 0 and
  y = 1 at x = m; then the low digits 1 and 2 of y are both 0, and no v ≥ 3 has 2v distinct digits;
* high end: the digits after the point of 0 and of (m/m)² = 1 are all 0, and positions 3 and 4 are always forced
  (`lead0 ≤ 2`) once u ≥ 7, so no u ≥ 7 has distinct forced digits.
Self-contained on `F12S.Defs` (the helper lemmas are private).
-/

namespace F12S
open Niceness

private theorem coprime_b (b v e : ℕ) : IsCoprime ((b : ℤ) ^ v) (((b : ℤ) - 1) ^ e) := by
  have : IsCoprime (b : ℤ) ((b : ℤ) - 1) := ⟨1, -1, by ring⟩
  exact this.pow

/-- uniqueness of the b-adic residue -/
private theorem resid_unique (b v e : ℕ) (y y' : ℕ) (T : ℤ) (hy : y < b ^ v) (hy' : y' < b ^ v)
    (h : (b : ℤ) ^ v ∣ (y : ℤ) * ((b : ℤ) - 1) ^ e - T)
    (h' : (b : ℤ) ^ v ∣ (y' : ℤ) * ((b : ℤ) - 1) ^ e - T) : y = y' := by
  have hd : (b : ℤ) ^ v ∣ ((y : ℤ) - y') * ((b : ℤ) - 1) ^ e := by
    have := dvd_sub h h'
    rw [show (y : ℤ) * ((b : ℤ) - 1) ^ e - T - ((y' : ℤ) * ((b : ℤ) - 1) ^ e - T)
        = ((y : ℤ) - y') * ((b : ℤ) - 1) ^ e by ring] at this
    exact this
  have hd2 := (coprime_b b v e).dvd_of_dvd_mul_right hd
  have hB : ((b ^ v : ℕ) : ℤ) = (b : ℤ) ^ v := by push_cast; ring
  have hy1 : (y : ℤ) < (b : ℤ) ^ v := by rw [← hB]; exact_mod_cast hy
  have hy2 : (y' : ℤ) < (b : ℤ) ^ v := by rw [← hB]; exact_mod_cast hy'
  have habs : |(y : ℤ) - y'| < (b : ℤ) ^ v := by
    rw [abs_sub_lt_iff]; constructor <;> omega
  have := Int.eq_zero_of_abs_lt_dvd hd2 habs
  omega

/-- two equal values at distinct positions of `range v` -/
private theorem not_nodup_range {f : ℕ → ℕ} {v i j : ℕ} (hi : i < v) (hj : j < v) (hij : i ≠ j)
    (he : f i = f j) : ¬ ((List.range v).map f).Nodup := by
  intro h
  exact hij (List.inj_on_of_nodup_map h (List.mem_range.mpr hi) (List.mem_range.mpr hj) he)

private theorem lead0_le (b p q : ℕ) : lead0 b p q ≤ 2 := by
  unfold lead0; split_ifs <;> omega

/-- J(0) ≤ 1: no low end of length v ≥ 2 at x = 0 -/
theorem lowOK_zero (b v : ℕ) (hb : 2 ≤ b) (hv : 2 ≤ v) : ¬ LowOK b 0 v := by
  rintro ⟨y, z, hy, hz, h2, h3, hnd⟩
  have hpos : 0 < b ^ v := pow_pos (by omega) _
  have ey : y = 0 := resid_unique b v 2 y 0 _ hy hpos h2 (by simp)
  subst ey
  exact not_nodup_range (f := dig b 0) (i := 0) (j := 1) (by omega) (by omega) (by omega)
    (by simp [dig]) hnd.of_append_left

/-- J(m) ≤ 2: no low end of length v ≥ 3 at x = m -/
theorem lowOK_top (m v : ℕ) (hm : 1 ≤ m) (hv : 3 ≤ v) : ¬ LowOK (m + 1) m v := by
  rintro ⟨y, z, hy, hz, h2, h3, hnd⟩
  have h1 : 1 < (m + 1) ^ v := Nat.one_lt_pow (by omega) (by omega)
  have hT : ((m + 1 : ℕ) : ℤ) ^ v ∣ ((1 : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 2 - (m : ℤ) ^ 2 := by
    have : ((1 : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 2 - (m : ℤ) ^ 2 = 0 := by push_cast; ring
    rw [this]; exact dvd_zero _
  have ey : y = 1 := resid_unique (m + 1) v 2 y 1 _ hy h1 h2 hT
  subst ey
  have d1 : dig (m + 1) 1 1 = 0 := by
    unfold dig; rw [Nat.div_eq_of_lt (Nat.one_lt_pow (by omega) (by omega))]; simp
  have d2 : dig (m + 1) 1 2 = 0 := by
    unfold dig; rw [Nat.div_eq_of_lt (Nat.one_lt_pow (by omega) (by omega))]; simp
  exact not_nodup_range (f := dig (m + 1) 1) (i := 1) (j := 2) (by omega) (by omega) (by omega)
    (by rw [d1, d2]) hnd.of_append_left

/-- if the square digits at positions 3 and 4 agree, no u ≥ 7 has distinct forced digits -/
theorem not_highOK (b x u : ℕ) (hu : 7 ≤ u)
    (he : fracDig b (x ^ 2) ((b - 1) ^ 2) 3 = fracDig b (x ^ 2) ((b - 1) ^ 2) 4) : ¬ HighOK b x u := by
  intro h
  have hA := (List.Nodup.of_append_left h)
  have hl := lead0_le b (x ^ 2) ((b - 1) ^ 2)
  have h34 := List.inj_on_of_nodup_map hA
    (List.Ico.mem.mpr ⟨(by omega : lead0 b (x ^ 2) ((b - 1) ^ 2) + 1 ≤ 3), (by omega : 3 < u - 2)⟩)
    (List.Ico.mem.mpr ⟨(by omega : lead0 b (x ^ 2) ((b - 1) ^ 2) + 1 ≤ 4), (by omega : 4 < u - 2)⟩) he
  omega

/-- **The endpoint lemma** (DESIGN §3): for m > 16,000,000 neither x = 0 nor x = m has an end ≥ ⌈m/10⌉. -/
theorem endpoints : Endpoints := by
  intro m hm
  have hbar : 8 ≤ bar (m + 1 - 1) := by
    simp only [Nat.add_sub_cancel, bar, cdiv]; omega
  have hsub : m + 1 - 1 = m := Nat.add_sub_cancel m 1
  refine ⟨?_, ?_⟩
  · unfold Long JGe KGe
    rintro (⟨v, hv, -, hok⟩ | (h7 | ⟨u, hu, -, hok⟩))
    · exact lowOK_zero (m + 1) v (by omega) (by omega) hok
    · omega
    · refine not_highOK (m + 1) 0 u (by omega) ?_ hok
      simp [fracDig]
  · unfold Long JGe KGe
    rintro (⟨v, hv, -, hok⟩ | (h7 | ⟨u, hu, -, hok⟩))
    · exact lowOK_top m v (by omega) (by omega) hok
    · omega
    · refine not_highOK (m + 1) m u (by omega) ?_ hok
      have hm2 : 0 < m ^ 2 := pow_pos (by omega) _
      unfold fracDig
      rw [hsub, Nat.mul_div_cancel _ hm2, Nat.mul_div_cancel _ hm2,
        Nat.mod_eq_zero_of_dvd (dvd_pow_self (m + 1) (by norm_num : (3 : ℕ) ≠ 0)),
        Nat.mod_eq_zero_of_dvd (dvd_pow_self (m + 1) (by norm_num : (4 : ℕ) ≠ 0))]

end F12S
