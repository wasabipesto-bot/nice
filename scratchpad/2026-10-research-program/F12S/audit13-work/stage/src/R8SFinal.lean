import R8SDefs2
import F12S.Endpoints
import F12S.Next.C0

/-!
# Round 8, leg S12 (builder D): S9 `c12_55s_of_ledger`, from the stage theorems as explicit hypotheses

`c12_55s_of_ledger` is stated in its frozen form (sketch `R8S.lean`) PLUS three explicit hypotheses (rule 3): the
frozen types of S6 `stage_pass2` and S8 `stage_pair`, and the PRIMED type of S7, `stage_cross'` = frozen + `1 ≤ u`,
`1 ≤ v` (builder E's finding: false without them; `Field55s` supplies both); it closes by application when those legs are
DONE. S5 `stage_extract` is not used here (it is used inside S6 and S8), nor W1, W2 (used inside S7, S8).

The argument (design §2.4, step 1 and the hand-overs): C12.0 (`Next.c12_0_holds`) gives `u + v = ⌈b/5⌉`,
`J(c) ≥ v`, `K(a) ≥ u`. If the a-run has `m ≤ 10u` and `g(a) = 7`: S6 for `a` gives `K(a) < ⌈.115m⌉`, so `u` is below it
and `v ≥ ⌈.085m⌉`; `c ∉ {0, m}` (the endpoint lemmas `lowOK_zero`, `lowOK_top`: `J(0)`, `J(m)` are tiny); S7 gives
`g(c) = 7`; S8 gives `False`. Symmetrically for the c-run, with `a ≠ m` by `not_highOK` (`K(m)` is tiny).

Degenerate values: `c = 0` (the field allows it) and `c = m`, `a = m` are disposed of as above; `u`, `v` small cannot
occur in either branch (`m ≤ 10u` resp. `m ≤ 10v`, and the other run is then `≥ ⌈.085m⌉`); `Ledger55 []` is false
(`complete`), so the statement is then vacuous; `i ≥ 41` gives `m ≥ 7·2⁴¹ > 16·10⁶` for C12.0 and `m ≠ 7`.
-/

namespace F12S.R8.S

open F12S Niceness

/-- `K(m) < 8` in base `m + 1` (the high end of the top digit is short; the proof of `F12S.endpoints`) -/
theorem not_KGe_top (m u : ℕ) (hm : 1 ≤ m) (hu : 8 ≤ u) : ¬ KGe (m + 1) m u := by
  rintro (h7 | ⟨u', hu', -, hok⟩)
  · omega
  · refine not_highOK (m + 1) m u' (by omega) ?_ hok
    have hm2 : 0 < m ^ 2 := pow_pos (by omega) _
    have hsub : m + 1 - 1 = m := Nat.add_sub_cancel m 1
    unfold fracDig
    rw [hsub, Nat.mul_div_cancel _ hm2, Nat.mul_div_cancel _ hm2,
      Nat.mod_eq_zero_of_dvd (dvd_pow_self (m + 1) (by norm_num : (3 : ℕ) ≠ 0)),
      Nat.mod_eq_zero_of_dvd (dvd_pow_self (m + 1) (by norm_num : (4 : ℕ) ≠ 0))]

/-- `J(0) < 2`, `J(m) < 3` in base `m + 1` -/
theorem not_JGe_zero (m v : ℕ) (hm : 1 ≤ m) (hv : 2 ≤ v) : ¬ JGe (m + 1) 0 v := by
  rintro ⟨v', hv', -, hok⟩
  exact lowOK_zero (m + 1) v' (by omega) (by omega) hok

theorem not_JGe_top (m v : ℕ) (hm : 1 ≤ m) (hv : 3 ≤ v) : ¬ JGe (m + 1) m v := by
  rintro ⟨v', hv', -, hok⟩
  exact lowOK_top m v' hm (by omega) hok

theorem KGe_mono {b x E E' : ℕ} (h : KGe b x E) (hE : E' ≤ E) : KGe b x E' := by
  rcases h with h | ⟨u, hu, hu', hok⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨u, by omega, hu', hok⟩

theorem JGe_mono {b x E E' : ℕ} (h : JGe b x E) (hE : E' ≤ E) : JGe b x E' := by
  obtain ⟨v, hv, hv', hok⟩ := h
  exact ⟨v, by omega, hv', hok⟩

theorem gN_zero (m : ℕ) : gN m 0 = m := by simp [gN]
theorem gN_self (m : ℕ) : gN m m = m := by
  unfold gN; exact Nat.gcd_eq_left (dvd_pow_self m (by norm_num))

/-- the arithmetic of the two runs: `u + v = ⌈(m+1)/5⌉`, one run below `⌈.115m⌉` ⇒ the other at least `⌈.085m⌉` -/
theorem other_run (m u v : ℕ) (hL : u + v = Lw (m + 1)) (hu : u < E115 m) : E85 m ≤ v := by
  unfold Lw cdiv at hL; unfold E115 E85 cdiv at *; omega

theorem tenth_run (m u : ℕ) (h : m ≤ 10 * u) : E85 m ≤ u := by
  unfold E85 cdiv; omega

theorem m_big (i : ℕ) (hi : 41 ≤ i) : 16000000 < 7 * 2 ^ i := by
  have : 2 ^ 41 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  have h41 : (2 : ℕ) ^ 41 = 2199023255552 := by norm_num
  omega

theorem E85_ge (m : ℕ) (hm : 16000000 < m) : 8 ≤ E85 m := by unfold E85 cdiv; omega

/-- S9 `c12_55s_of_ledger`, against the stage theorems S6, S7, S8 in their frozen types -/
theorem c12_55s_of_ledger {rows : List Row55} (hL : Ledger55 rows)
    (hS6 : ∀ {rows : List Row55}, Ledger55 rows → ∀ {i x : ℕ}, 41 ≤ i → 1 ≤ x → x < 7 * 2 ^ i →
      gN (7 * 2 ^ i) x = 7 →
      (KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) →
      ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
        ¬ KGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) ∧ ¬ JGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)))
    (hS7 : ∀ {rows : List Row55}, Ledger55 rows → ∀ {i n u v a c : ℕ}, 41 ≤ i →
      Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
      a ≠ c → 1 ≤ a → a < 7 * 2 ^ i → 1 ≤ c → c < 7 * 2 ^ i → 1 ≤ u → 1 ≤ v →
      ((7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) → gN (7 * 2 ^ i) c = 7) ∧
        ((7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7) → gN (7 * 2 ^ i) a = 7))
    (hS8 : ∀ {rows : List Row55}, Ledger55 rows → ∀ {i n u v a c : ℕ}, 41 ≤ i →
      Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
      a ≠ c → 1 ≤ a → a < 7 * 2 ^ i → 1 ≤ c → c < 7 * 2 ^ i →
      gN (7 * 2 ^ i) a = 7 → gN (7 * 2 ^ i) c = 7 →
      E85 (7 * 2 ^ i) ≤ u → E85 (7 * 2 ^ i) ≤ v → False) :
    Field55s := by
  intro i n u v a c hi hu hv hac ha0 ham hcm hd hN
  set m := 7 * 2 ^ i with hmdef
  have hmb := m_big i hi
  have h8 := E85_ge m hmb
  obtain ⟨hLw, hJ, hK⟩ := Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 ham hcm hd hN
  have hm7 : m ≠ 7 := by omega
  refine ⟨?_, ?_⟩
  · -- the a-run is long and g(a) = 7
    rintro ⟨hlong, hga⟩
    have ham' : a < m := by
      rcases Nat.lt_or_ge a m with h | h
      · exact h
      · exfalso; have : a = m := by omega
        rw [this, gN_self] at hga; exact hm7 hga
    have hu85 := tenth_run m u hlong
    obtain ⟨-, hK115, -⟩ := hS6 hL hi (by omega) ham' hga (Or.inl (KGe_mono hK hu85))
    simp only [← hmdef] at hK115
    have hu115 : u < E115 m := by
      by_contra h; exact hK115 (KGe_mono hK (by omega))
    have hv85 := other_run m u v hLw hu115
    have hc0 : c ≠ 0 := by
      rintro rfl; exact not_JGe_zero m v (by omega) (by omega) hJ
    have hcm' : c < m := by
      rcases Nat.lt_or_ge c m with h | h
      · exact h
      · exfalso; have : c = m := by omega
        rw [this] at hJ; exact not_JGe_top m v (by omega) (by omega) hJ
    have hgc := (hS7 hL hi hd hN hac (by omega) ham' (by omega) hcm' hu hv).1 ⟨hlong, hga⟩
    exact hS8 hL hi hd hN hac (by omega) ham' (by omega) hcm' hga hgc hu85 hv85
  · -- the c-run is long and g(c) = 7
    rintro ⟨hlong, hgc⟩
    have hc0 : c ≠ 0 := by rintro rfl; rw [gN_zero] at hgc; exact hm7 hgc
    have hcm' : c < m := by
      rcases Nat.lt_or_ge c m with h | h
      · exact h
      · exfalso; have : c = m := by omega
        rw [this, gN_self] at hgc; exact hm7 hgc
    have hv85 := tenth_run m v hlong
    obtain ⟨-, -, hJ115⟩ := hS6 hL hi (by omega) hcm' hgc (Or.inr (JGe_mono hJ hv85))
    simp only [← hmdef] at hJ115
    have hv115 : v < E115 m := by
      by_contra h; exact hJ115 (JGe_mono hJ (by omega))
    have hu85 := other_run m v u (by omega) hv115
    have ham' : a < m := by
      rcases Nat.lt_or_ge a m with h | h
      · exact h
      · exfalso; have : a = m := by omega
        rw [this] at hK; exact not_KGe_top m u (by omega) (by omega) hK
    have hga := (hS7 hL hi hd hN hac (by omega) ham' (by omega) hcm' hu hv).2 ⟨hlong, hgc⟩
    exact hS8 hL hi hd hN hac (by omega) ham' (by omega) hcm' hga hgc hu85 hv85

end F12S.R8.S
