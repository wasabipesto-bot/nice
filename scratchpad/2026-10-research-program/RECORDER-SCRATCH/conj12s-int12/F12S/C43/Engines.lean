import F12S.C55.Defs
import F12S.C57.Engines
import F12S.C70.Bridge

/-!
# C43 E1–E2: the type H engines with a general odd q·D (owner L0-A)
Split from `F12S/sketch/C43.lean` (DESIGN-ROUND4.md Part 2; files and owners in `F12S/BRIEF-C43.md`).
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 1. The engines with a general q (Wall's criterion carries q; `scaled` and `zero_half` fix q = 1) -/

/-- `SixClasses.scaled` at f = 1 with a general odd q·D (XII16 Proposition 6, type H, ω′ ≠ 0) -/
theorem scaled_q (m X q D g H B t s v c : ℤ) (hm : m = g * D * H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hq : 0 < q) (hx : q * X = m * B + g * t) (hw : g * t * (s - 1) + 2 * B = g * H * v)
    (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v) (hc : 5 ≤ c) (ho : c % 2 = 1)
    (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m) (hn : ¬ H ∣ t * q * D) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧ r % 2 = 1 ∧
      (digit m X (left s q D r) = digit m X (right s q D r) ∨
       digit m X (left s q D (3 * r)) = digit m X (right s q D (3 * r))) := by
  obtain ⟨r, hr, hu, hodd, hsep⟩ := Lumen.SixClasses.scale_choice H (t * q * D) c hc ho hb hn
  have hp : parity s q D v := Or.inr ⟨hs, hqD, hv⟩
  have hi : r % 2 = s % 2 := by omega
  have he := even_halfTerm m q D B (g * t) s v r (2 * r) hp (Or.inr ⟨hs, dvd_mul_right 2 r⟩)
  refine ⟨r, hr, hu, hodd, criterion m X q D (g * H) B (g * t) s v r (3 * r) r (2 * r)
    hM (by rw [hm]; ring) hx (by linear_combination hw) hp hi (by omega)
    (by omega) (by omega) (by omega) (by omega) (even_far _ _ _ _ he ?_)⟩
  intro z
  let W := r ^ 2 * (t * q * D) + H * z
  have hpos : 0 < 2 * m ^ 2 * g * D :=
    mul_pos (mul_pos (mul_pos (by decide) (pow_pos hM _)) hg) hd
  have hv' : |drift m D (g * t)| = (m + 1) * 2 * m * D * g * |t| := by
    have h₀ : 0 < (m + 1) * 2 * m * D * g :=
      mul_pos (mul_pos (mul_pos (mul_pos (by omega) (by decide)) hM) hd) hg
    rw [show drift m D (g * t) = (m + 1) * 2 * m * D * g * t by unfold drift; ring]
    rcases le_total 0 t with h | h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg h₀.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos h₀.le h), mul_neg]
  have heq : omegaNum m q D (g * t) r (2 * r) + scale m * z = 2 * m ^ 2 * g * D * W := by
    unfold omegaNum scale W
    linear_combination 2 * m ^ 2 * z * hm
  rw [heq, hv']
  have ha : |2 * m ^ 2 * g * D * W| = 2 * m ^ 2 * g * D * |W| := by
    rcases le_total 0 W with h | h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg hpos.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hpos.le h), mul_neg]
  rw [ha]
  have hw' : c * r ≤ |W| := hsep z
  have hpos' : 0 < 2 * m * g * D * r := mul_pos (mul_pos (mul_pos (mul_pos (by decide) hM) hg) hd) hr
  linarith only [mul_le_mul_of_nonneg_left ht hpos'.le, mul_le_mul_of_nonneg_left hw' hpos.le]

/-- `zero_half` with a general odd q·D (Proposition 6, type H, ω′ = 0) -/
theorem zero_half_q (m X q D g H B t s v : ℤ) (hM : 0 < m) (hm : m = g * D * H) (hx : q * X = m * B + g * t)
    (hw : g * t * (s - 1) + 2 * B = g * H * v) (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v)
    (hn : H ∣ t * q * D) (hsmall : 2 * |drift m D (g * t)| < scale m) :
    digit m X (left s q D 1) = digit m X (right s q D 1) ∨
    digit m X (right s q D 1) = digit m X (right s q D 3) := by
  obtain ⟨u, hu⟩ := hn
  have hw' : g * t * (s + 2 * q * D - 1) + 2 * B = g * H * (v + 2 * u) := by
    linear_combination hw + 2 * g * hu
  have hp : parity s q D v := Or.inr ⟨hs, hqD, hv⟩
  have hs2 : (s + 2 * q * D) % 2 = 1 := by
    rw [mul_assoc, Int.add_mul_emod_self_left]; exact hs
  have hp' : parity (s + 2 * q * D) q D (v + 2 * u) :=
    Or.inr ⟨hs2, hqD, dvd_add hv (dvd_mul_right 2 u)⟩
  have hn' : m = D * (g * H) := by rw [hm]; ring
  have hab := pair_raw m X q D (g * H) B (g * t) s v 1 hn' hx (by linear_combination hw) hp (by omega)
  have hbc := pair_raw m X q D (g * H) B (g * t) (s + 2 * q * D) (v + 2 * u) 1 hn' hx
    (by linear_combination hw') hp' (by omega)
  have hl : left (s + 2 * q * D) q D 1 = right s q D 1 := by
    unfold left right; congr 1; ring
  have hr : right (s + 2 * q * D) q D 1 = right s q D 3 := by
    unfold right; congr 1; ring
  rw [hl, hr] at hbc
  have hs' : 2 * |1 * drift m D (g * t)| < scale m := by rw [one_mul]; exact hsmall
  exact Lumen.ThreeResiduals.adjacent _ _ _ _ _ _ (by unfold scale; positivity) hs' hab hbc

end F12S.C43
