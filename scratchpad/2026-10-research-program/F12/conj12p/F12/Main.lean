import F12.Bridge
import F12.Endgame

/-!
# Conjecture 12 for prime `b - 1`, `b ≥ 2^24` (BLUEPRINT-F12 §2.7)

The proof below is complete given the lemmas of the other modules: it is the paper bridge of the
blueprint, written out, and it checks that the statements of `Digits`, `Bridge` and `Endgame` fit.
-/

namespace F12

open Finset

theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := by
  intro b n u v a c hb' hp hu hv hac ha0 hab hcb hd hnice
  have hb : BB ≤ b := hb'
  have hb2 : 2 ≤ b := by omega
  have hb3 : 3 ≤ b := by omega
  obtain ⟨hn1, hn2⟩ := tworun_bounds hb2 hu hd
  have hL : b ≤ 5 * (u + v) := nice_five hb2 hnice hn2
  have hl2 := len_sq_ge hb2 (by omega : 1 ≤ u + v) hn1
  have hl3 := len_cu_ge hb2 (by omega : 1 ≤ u + v) hn1
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  rcases le_total u v with huv | hvu
  · -- the low run is the long one
    have hv5 : 2 * TT b + 5 ≤ v := by omega
    by_cases hc1 : c ≤ 1
    · exact nice_cross hb2 hnice (by omega) (by omega) (lo_unit hb2 hc1 hv hd)
    by_cases hcm : c = b - 1
    · subst hcm
      obtain ⟨h0, h1⟩ := lo_top hb3 (by omega) hd
      exact nice_cu_inj hb2 hnice (i := 0) (j := 1) (by omega) (by omega) (by omega)
        (h0.trans h1.symm)
    by_cases hcm1 : c = b - 2
    · subst hcm1
      obtain ⟨h0, h1⟩ := lo_top1 (by omega) (by omega) hd
      exact nice_sq_inj hb2 hnice (i := 0) (j := 1) (by omega) (by omega) (by omega)
        (h0.trans h1.symm)
    obtain ⟨i, i', hi2, hi, hi'3, hi', heq⟩ := core_lo hb hp (x := c) (by omega) (by omega)
    have e1 := sq_lo (i := i) hb3 (by omega) (by omega) hab hu hi2 (by omega) hd
    have e2 := cu_lo (i := i') hb3 (by omega) (by omega) hab hu hi'3 (by omega) hd
    exact nice_cross hb2 hnice (i := i) (j := i') (by omega) (by omega) (by rw [e1, e2, heq])
  · -- the high run is the long one
    have hu5 : 2 * TT b + 5 ≤ u := by omega
    by_cases ham : a = b - 1
    · subst ham
      obtain ⟨h2, h3⟩ := hi_top hb3 (by omega) hcb hd
      have p2 : 2 * (u + v) - 1 < Niceness.len b (n ^ 2) :=
        lt_len_of_dig_ne_zero hb2 (by rw [h2]; omega)
      have p3 : 3 * (u + v) - 1 < Niceness.len b (n ^ 3) :=
        lt_len_of_dig_ne_zero hb2 (by rw [h3]; omega)
      exact nice_cross hb2 hnice p2 p3 (h2.trans h3.symm)
    by_cases ha1 : a = 1
    · subst ha1
      have e1 := sq_hi (k := 1) hb3 (by omega) (by omega) hcb hv (by omega) hd
      have e2 := cu_hi (k := 2) hb3 (by omega) (by omega) hcb hv (by omega) hd
      exact nice_cross hb2 hnice (i := 2 * (u + v) - 1 - 1) (j := 3 * (u + v) - 1 - 2)
        (by omega) (by omega)
        (by rw [e1, e2, sqHi_one (by omega), cubeDig_one (by omega)])
    by_cases ham1 : a = b - 2
    · subst ham1
      have e1 := sq_hi (k := 4) hb3 (by omega) (by omega) hcb hv (by omega) hd
      have e2 := cu_hi (k := 2) hb3 (by omega) (by omega) hcb hv (by omega) hd
      exact nice_cross hb2 hnice (i := 2 * (u + v) - 1 - 4) (j := 3 * (u + v) - 1 - 2)
        (by omega) (by omega)
        (by rw [e1, e2, sqHi_top1 (by omega), cubeDig_top1 (by omega)])
    obtain ⟨p, k, hp1, hp2, hk2, hk, heq⟩ := core_hi hb hp (x := a) (by omega) (by omega)
    have e1 := sq_hi (k := p) hb3 (by omega) (by omega) hcb hv (by omega) hd
    have e2 := cu_hi (k := k) hb3 (by omega) (by omega) hcb hv (by omega) hd
    exact nice_cross hb2 hnice (i := 2 * (u + v) - 1 - p) (j := 3 * (u + v) - 1 - k)
      (by omega) (by omega) (by rw [e1, e2, heq])

end F12
