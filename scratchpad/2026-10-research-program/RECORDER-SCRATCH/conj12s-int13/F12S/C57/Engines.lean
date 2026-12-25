import Short
import Integral
import F12S.Next.Defs

/-!
# F12S.C57.Engines (DESIGN-C57.md §1(b)): the window engines for `c12_57`.
`zero_half`, `center_half`, `short_Z_eq_lab`, `window_of_small_four` and `split2` proved; `placed_half` and
`placed_both` are leg 1's. Compiled against `Short.lean` (six-classes, unmodified) and the package's build.
-/

namespace F12S.C57
open F12S F12S.C70 F12S.Next Lumen.Wall

/-! ## 0. The engines (types printed by `#check`) -/
#check @Lumen.SixClasses.scaled
#check @Lumen.SixClasses.small_four
#check @Lumen.ThreeResiduals.nonzero
#check @Lumen.ThreeResiduals.zero
#check @Lumen.ThreeResiduals.center
#check @Lumen.ThreeResiduals.placed

/-- the label of `Short.lean` is the package's `lab` -/
theorem short_Z_eq_lab (m X k : ℤ) : Lumen.SixClasses.Z m X k = lab m X k := by
  have h : Lumen.SixClasses.raw m X k = Lumen.Wall.raw m X k := by
    unfold Lumen.SixClasses.raw Lumen.Wall.raw Lumen.Wall.phase; ring
  simp only [Lumen.SixClasses.Z, lab, Lumen.Wall.digit, Lumen.Wall.scale, h]

/-! ## 1. The new engine: the zero-residue case at a half-integral centre -/

/-- **NEW.** six-classes/NOTES.md, "Proved in writing for H | a₀", with f = 1: the centre s + 2D satisfies the
same wall equation with v + 2u (tD = Hu), so the three positions (s−D)/2, (s+D)/2, (s+3D)/2 have two successive
changes of raw equal to the drift; twice the drift is below the scale, so one floor does not change. -/
theorem zero_half (m X D g H B t s v : ℤ) (hM : 0 < m) (hm : m = g * D * H) (hx : X = m * B + g * t)
    (hw : g * t * (s - 1) + 2 * B = g * H * v) (hs : s % 2 = 1) (hD : D % 2 = 1) (hv : 2 ∣ v)
    (hn : H ∣ t * D) (hsmall : 2 * |drift m D (g * t)| < scale m) :
    digit m X (left s 1 D 1) = digit m X (right s 1 D 1) ∨
    digit m X (right s 1 D 1) = digit m X (right s 1 D 3) := by
  obtain ⟨u, hu⟩ := hn
  have hw' : g * t * (s + 2 * D - 1) + 2 * B = g * H * (v + 2 * u) := by
    linear_combination hw + 2 * g * hu
  have hD1 : (1 * D) % 2 = 1 := by rw [one_mul]; exact hD
  have hp : parity s 1 D v := Or.inr ⟨hs, hD1, hv⟩
  have hp' : parity (s + 2 * D) 1 D (v + 2 * u) :=
    Or.inr ⟨by omega, hD1, dvd_add hv (dvd_mul_right 2 u)⟩
  have hn' : m = D * (g * H) := by rw [hm]; ring
  have hx' : 1 * X = m * B + g * t := by rw [one_mul]; exact hx
  have hab := pair_raw m X 1 D (g * H) B (g * t) s v 1 hn' hx' (by linear_combination hw) hp (by omega)
  have hbc := pair_raw m X 1 D (g * H) B (g * t) (s + 2 * D) (v + 2 * u) 1 hn' hx'
    (by linear_combination hw') hp' (by omega)
  have hl : left (s + 2 * D) 1 D 1 = right s 1 D 1 := by
    unfold left right; congr 1; ring
  have hr : right (s + 2 * D) 1 D 1 = right s 1 D 3 := by
    unfold right; congr 1; ring
  rw [hl, hr] at hbc
  have hs' : 2 * |1 * drift m D (g * t)| < scale m := by rw [one_mul]; exact hsmall
  exact Lumen.ThreeResiduals.adjacent _ _ _ _ _ _ (by unfold scale; positivity) hs' hab hbc

/-- a half-integral centre in every H consecutive k (gcd(t, H) = 1) -/
theorem center_half (a t z w H C : ℤ) (hh : 0 < H) (hz : t * z = 1 + H * w) :
    ∃ k v : ℤ, a ≤ k ∧ k < a + H ∧ t * k + C = H * v := by
  let P := t * a + C
  let y := -z * P
  refine ⟨a + y % H, -w * P - t * (y / H), ?_, ?_, ?_⟩
  · have := Int.emod_nonneg y hh.ne'; omega
  · have := Int.emod_lt_of_pos y hh; omega
  have hy := Int.emod_add_mul_ediv y H
  have hy' : t * y = -(1 + H * w) * P := by unfold y; linear_combination -P * hz
  have hp : P = t * a + C := rfl
  linear_combination t * hy + hy' - hp

/-- positions (s ∓ uD)/2 of a half-integral centre s = 2k + 1 (u, D odd) chosen in
[a + (3cD − 1)/2, … + H), for u ≤ 3c, lie in [a, a + H + 3cD) -/
theorem half_bound (a k D c H m : ℤ) (hD : 0 < D) (hDo : D % 2 = 1) (ho : c % 2 = 1)
    (hk : a + (3 * c * D - 1) / 2 ≤ k) (hk' : k < a + (3 * c * D - 1) / 2 + H)
    (hw : 500 * (H + 3 * c * D + 1) < 49 * m) (u : ℤ) (hu : 1 ≤ u) (hu' : u ≤ 3 * c) (huo : u % 2 = 1) :
    a ≤ left (2 * k + 1) 1 D u ∧ left (2 * k + 1) 1 D u < right (2 * k + 1) 1 D u ∧
      500 * (right (2 * k + 1) 1 D u - a) < 49 * m := by
  have hP : (u * D) % 2 = 1 := by rw [Int.mul_emod, huo, hDo]; decide
  have hX : (c * D) % 2 = 1 := by rw [Int.mul_emod, ho, hDo]; decide
  have hP0 : D ≤ u * D := by nlinarith
  have hP1 : u * D ≤ 3 * (c * D) := by nlinarith
  have e1 : u * 1 * D = u * D := by ring
  have e2 : 3 * c * D = 3 * (c * D) := by ring
  unfold left right
  rw [e1]
  rw [e2] at hk hk' hw
  omega

/-- 2|drift| < scale from 2|t|(m + 1) ≤ cm and c < H -/
theorem small_drift (m D g H t c : ℤ) (hm : m = g * D * H) (hD : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hh : c < H) (ht : 2 * |t| * (m + 1) ≤ c * m) : 2 * |drift m D (g * t)| < scale m := by
  have hP : 0 < 2 * m * D * g := mul_pos (mul_pos (mul_pos (by decide) hM) hD) hg
  have hu := mul_lt_mul_of_pos_right (ht.trans_lt (mul_lt_mul_of_pos_right hh hM)) hP
  have hmt := congrArg (fun x : ℤ => 2 * m ^ 2 * x) hm
  have hv : |drift m D (g * t)| = (m + 1) * (2 * m * D * g) * |t| := by
    rw [show drift m D (g * t) = (m + 1) * (2 * m * D * g) * t by unfold drift; ring, abs_mul,
      abs_of_pos (mul_pos (by omega) hP)]
  rw [hv]; unfold scale
  nlinarith

/-- positions (s ∓ u)/2 (D = 1, s + u even) of a centre s in [2a + 6c, 2a + 6c + H), for 1 ≤ u ≤ 6c, lie in
[a, a + 6c + H/2) -/
theorem both_bound (a s c H m : ℤ) (hs : 2 * a + 6 * c ≤ s) (hs' : s < 2 * a + 6 * c + H)
    (hw : 1000 * (6 * c + 1) + 500 * H < 98 * m) (u : ℤ) (hu : 1 ≤ u) (hu' : u ≤ 6 * c)
    (hpar : (s + u) % 2 = 0) :
    a ≤ left s 1 1 u ∧ left s 1 1 u < right s 1 1 u ∧ 500 * (right s 1 1 u - a) < 49 * m := by
  unfold left right
  rw [mul_one, mul_one]
  omega

/-- the window from a half-integral centre (D odd, g ∣ B, gcd(t, H) = 1; f = 1, c ≥ 2|t| + 1 odd):
`scaled` (f = 1) when H ∤ tD, `zero_half` when H ∣ tD; positions in [a, a + H + 3cD + 1) -/
theorem placed_half (m X D g H B t z w c a : ℤ) (hm : m = g * D * H) (hD : 0 < D) (hDo : D % 2 = 1)
    (hg : 0 < g) (hM : 0 < m) (hx : X = m * B + g * t) (hdv : g ∣ B) (hz : t * z = 1 + H * w)
    (hc : 5 ≤ c) (ho : c % 2 = 1) (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m)
    (hwidth : 500 * (H + 3 * c * D + 1) < 49 * m) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ digit m X i = digit m X j := by
  have hh : c < H := by nlinarith
  obtain ⟨C, hC⟩ := hdv
  obtain ⟨k, v, hk, hk', he⟩ := center_half (a + (3 * c * D - 1) / 2) t z w H C (by omega) hz
  have hw : g * t * ((2 * k + 1) - 1) + 2 * B = g * H * (2 * v) := by
    rw [hC]; linear_combination 2 * g * he
  have hs : (2 * k + 1) % 2 = 1 := by omega
  have hv : (2 : ℤ) ∣ 2 * v := dvd_mul_right 2 v
  have hb' := half_bound a k D c H m hD hDo ho hk hk' hwidth
  by_cases hn : H ∣ t * D
  · have hsmall : 2 * |drift m D (g * t)| < scale m := small_drift m D g H t c hm hD hg hM hh ht
    have h1 := hb' 1 (by decide) (by omega) (by decide)
    have h3 := hb' 3 (by decide) (by omega) (by decide)
    rcases zero_half m X D g H B t (2 * k + 1) (2 * v) hM hm hx hw hs hDo hv hn hsmall with h | h
    · exact ⟨_, _, h1.1, h1.2.1, h1.2.2, h⟩
    · refine ⟨_, _, h1.1.trans h1.2.1.le, ?_, h3.2.2, h⟩
      unfold right; omega
  · have hp : parity (2 * k + 1) 1 D (2 * v) := Or.inr ⟨hs, by omega, hv⟩
    obtain ⟨r, hr, hr', hro, h⟩ := Lumen.SixClasses.scaled m X D g H B t (2 * k + 1) (2 * v) 1 c hm hD hg
      hM hx hw hp le_rfl (by omega) hc ho hb (by linarith only [ht]) (by rwa [one_pow, one_mul])
    rw [one_mul] at h
    rcases h with h | h
    · obtain ⟨h1, h2, h3⟩ := hb' r hr (by omega) hro
      exact ⟨_, _, h1, h2, h3, h⟩
    · obtain ⟨h1, h2, h3⟩ := hb' (3 * r) (by omega) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩

/-- the window with both centre types (D = 1, H odd, g ∣ B, gcd(t, H) = 1): s in any H consecutive integers;
even s: `nonzero`/`zero` (q = 1, c₂ = 4|t| + 1); odd s: `scaled` (f = 1)/`zero_half` (c₁ = 2|t| + 1) -/
theorem placed_both (m X g H B t z w a : ℤ) (hm : m = g * H) (hHo : H % 2 = 1) (hg : 0 < g) (hM : 0 < m)
    (hx : X = m * B + g * t) (hdv : g ∣ B) (hz : t * z = 1 + H * w) (ht2 : 2 ≤ |t|)
    (hb : 2 * (4 * |t| + 3) ^ 2 ≤ H) (ht : 4 * |t| * (m + 1) ≤ (4 * |t| + 1) * m)
    (hwidth : 1000 * (6 * (4 * |t| + 1) + 1) + 500 * H < 98 * m) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ digit m X i = digit m X j := by
  obtain ⟨C, hC⟩ := hdv
  have hH : 0 < H := by nlinarith
  -- H ∤ 4t and H ∤ t, since 0 < |t| and 4|t| < H
  have hndv : ∀ n : ℤ, n ≠ 0 → |n| ≤ 4 * |t| → ¬ H ∣ n := by
    intro n hn0 hn h
    exact hn0 (Int.eq_zero_of_abs_lt_dvd h (by nlinarith))
  have ht0 : t ≠ 0 := by rintro rfl; simp at ht2
  obtain ⟨s, v, hs, hs', he⟩ := center_half (2 * a + 6 * (4 * |t| + 1)) t z w H (2 * C - t) hH hz
  have hw : g * t * (s - 1) + 2 * B = g * H * v := by rw [hC]; linear_combination g * he
  have hm1 : m = g * 1 * H := by rw [hm]; ring
  have hbd := both_bound a s (4 * |t| + 1) H m hs hs' hwidth
  rcases Int.emod_two_eq_zero_or_one s with hse | hso
  · -- even centre: the integral engine with q = 1, D = 1, c = 4|t| + 1
    have hx1 : 1 * X = m * B + g * t := by rw [one_mul]; exact hx
    obtain ⟨r, hr, hr', h⟩ := Lumen.ThreeResiduals.nonzero m X 1 1 g H B t s v (4 * |t| + 1) hm1 one_pos hg
      hM hx1 hw (Int.dvd_of_emod_eq_zero hse) (by omega) (by omega) (by rw [show 4 * |t| + 1 + 2 = 4 * |t| + 3 by ring]; exact hb)
      ht (hndv _ (by simpa using ht0) (by rw [mul_one, mul_one, abs_mul]; norm_num))
    rcases h with h | h
    · obtain ⟨h1, h2, h3⟩ := hbd (2 * r) (by omega) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩
    · obtain ⟨h1, h2, h3⟩ := hbd (6 * r) (by omega) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩
  · -- odd centre: `scaled` with f = 1, D = 1, c = 4|t| + 1; v is even since H is odd
    have hv : (2 : ℤ) ∣ v := by
      have hHv : H * v = t * (s - 1) + 2 * C := by linear_combination -he
      have h1 : (t * (s - 1)) % 2 = 0 := by
        rw [Int.mul_emod, show (s - 1) % 2 = 0 by omega]; simp
      have h2 : (H * v) % 2 = 0 := by rw [hHv]; omega
      rw [Int.mul_emod, hHo, one_mul, Int.emod_emod_of_dvd _ (by decide)] at h2
      exact Int.dvd_of_emod_eq_zero h2
    have hp : parity s 1 1 v := Or.inr ⟨hso, by decide, hv⟩
    obtain ⟨r, hr, hr', hro, h⟩ := Lumen.SixClasses.scaled m X 1 g H B t s v 1 (4 * |t| + 1) hm1 one_pos hg
      hM hx hw hp le_rfl (by omega) (by omega) (by omega)
      (by rw [show 4 * |t| + 1 + 2 = 4 * |t| + 3 by ring]; exact hb)
      (by nlinarith [abs_nonneg t])
      (hndv _ (by simpa using ht0) (by rw [one_pow, one_mul, mul_one]; linarith [abs_nonneg t]))
    rw [one_mul] at h
    rcases h with h | h
    · obtain ⟨h1, h2, h3⟩ := hbd r hr (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩
    · obtain ⟨h1, h2, h3⟩ := hbd (3 * r) (by omega) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩

/-- `small_four`'s conclusion is a window -/
theorem window_of_small_four (m X A e H D z w : ℤ) (hx : X = 2 * m * A + 8 * e) (hs : e = 1 ∨ e = -1)
    (hm : m = 4 * D * H) (hh : 7 ≤ H) (hz : 4 * z = 1 + H * w) (hup : H ≤ 255) (hbase : 16000000 < m) :
    Window m X := by
  intro a
  obtain ⟨l, h1, h2, h3, h4⟩ := Lumen.SixClasses.small_four m X A e H D z w a hx hs hm hh hz hup hbase
  exact ⟨l, l + 2 * D, h1, h2, h3, by rwa [short_Z_eq_lab, short_Z_eq_lab] at h4⟩

/-- m/G = R·U with R = 2^j and U odd -/
theorem split2 (n : ℕ) (hn : 0 < n) : ∃ j U : ℕ, n = 2 ^ j * U ∧ U % 2 = 1 := by
  obtain ⟨j, U, hU, h⟩ := Nat.exists_eq_two_pow_mul_odd hn.ne'
  exact ⟨j, U, h, Nat.odd_iff.mp hU⟩

end F12S.C57
