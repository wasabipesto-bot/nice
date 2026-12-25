import R13M5Sub
import R12C1Cert

/-!
# Round 13, leg M5 (`R13M5Cert`): `seg_cert13` (XII5 Lemmas 3–6 and 9)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Frozen statement M5 of `F12S/DESIGN-ROUND13.md` (`sketch/round13/R13Layer.lean`).

Round 12's `seg_cert` with round 10's `median_struct` in the place of `median_mass` (so the median weights come
with `|V(h)| = |P(h)|·|Q(h)|` along the two progressions of step `s = x² mod m`), and one more conclusion: on the
subgroup `nℤ` the folded mass `Σ_{n ∣ h} 2f(h/b)·w(h)` is the sum of `f(zn/b)|V(zn)|` over `z = ±h/n`, at most the
full sum over `|z| ≤ 3m`, which M5a bounds (`gcd(x² mod m, m) = gN m x`). Helpers carry the prefix `m5_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- `gcd(x² mod m, m) = gcd(m, x²)` -/
lemma m5_gcd (m x : ℕ) : Int.gcd ((x ^ 2 % m : ℕ) : ℤ) (m : ℤ) = gN m x := by
  rw [Int.gcd_natCast_natCast, gN, Nat.gcd_rec m (x ^ 2)]

/-- the fourth conclusion, for any median weights with the product structure of `median_struct` -/
lemma m5_sub {m x : ℕ} {ε : ℤ} (hm : 2 ≤ m) {T : ℕ} (hT : 1 ≤ T) (S : Finset ℤ) (v : ℤ → ℝ) (s ℓ a₀ : ℤ)
    (hgs : Int.gcd s (m : ℤ) = gN m x) (I J : Finset ℕ) (hI : I ⊆ Finset.range T) (hJ : J ⊆ Finset.range T)
    (hIc : I.card = (T + 1) / 2) (hJc : J.card = (T + 1) / 2)
    (hVeq : ∀ h : ℤ, ‖Vsq m x ε S v h‖ =
      ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
          ∑ i ∈ I, eX (-(h : ℝ) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
        ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
          ∑ j ∈ J, eX ((h : ℝ) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖)
    (n k : ℕ) (hnk : n * k = m) (hg : gN m x ∣ k) :
    ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => n ∣ h),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) ≤
      2 * (cg (gN m x) : ℝ) * ((gN m x : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by
  have hn0 : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; omega
    · exact h
  have hbpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  set F := (Finset.Icc 1 (2 * m - 1)).filter (fun h => n ∣ h) with hF
  set ψ : ℤ → ℝ := fun z => Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) * ‖Vsq m x ε S v (z * n)‖ with hψ
  have hψ0 : ∀ z, 0 ≤ ψ z := fun z => mul_nonneg (x2_Fmin_nonneg _) (norm_nonneg _)
  -- the two signs of `z = h/n`
  have hsum1 : ∑ h ∈ F, 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) =
      ∑ h ∈ F, ψ (((h / n : ℕ) : ℤ)) + ∑ h ∈ F, ψ (-((h / n : ℕ) : ℤ)) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun h hh => ?_)
    have hdiv : n ∣ h := (Finset.mem_filter.mp hh).2
    have hq : ((h / n : ℕ) : ℤ) * (n : ℤ) = (h : ℤ) := by exact_mod_cast Nat.div_mul_cancel hdiv
    have hqr : ((h / n : ℕ) : ℝ) * (n : ℝ) = (h : ℝ) := by exact_mod_cast Nat.div_mul_cancel hdiv
    have hq' : -((h / n : ℕ) : ℤ) * (n : ℤ) = -(h : ℤ) := by rw [neg_mul, hq]
    have hqr' : -((h / n : ℕ) : ℝ) * (n : ℝ) / ((m : ℝ) + 1) = -((h : ℝ) / ((m : ℝ) + 1)) := by
      rw [neg_mul, hqr, neg_div]
    simp only [hψ, Int.cast_neg, Int.cast_natCast, hq, hq', hqr, hqr', c1_Fmin_neg]
    ring
  -- the two images lie in `[−3m, 3m]`, apart
  have hinj1 : ∀ a ∈ F, ∀ b ∈ F, ((a / n : ℕ) : ℤ) = ((b / n : ℕ) : ℤ) → a = b := by
    intro a ha b hb he
    have h1 : a / n = b / n := by exact_mod_cast he
    rw [← Nat.div_mul_cancel (Finset.mem_filter.mp ha).2, ← Nat.div_mul_cancel (Finset.mem_filter.mp hb).2, h1]
  have hinj2 : ∀ a ∈ F, ∀ b ∈ F, -((a / n : ℕ) : ℤ) = -((b / n : ℕ) : ℤ) → a = b := by
    intro a ha b hb he
    exact hinj1 a ha b hb (neg_injective he)
  have hpos : ∀ h ∈ F, 1 ≤ h / n ∧ h / n ≤ 3 * m := by
    intro h hh
    obtain ⟨hh1, hh2⟩ := Finset.mem_filter.mp hh
    rw [Finset.mem_Icc] at hh1
    have hnh : n ≤ h := Nat.le_of_dvd (by omega) hh2
    exact ⟨Nat.div_pos hnh hn0, le_trans (Nat.div_le_self h n) (by omega)⟩
  have hdisj : Disjoint (F.image (fun h => ((h / n : ℕ) : ℤ))) (F.image (fun h => -((h / n : ℕ) : ℤ))) := by
    rw [Finset.disjoint_left]
    intro z hz1 hz2
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hz1
    obtain ⟨b, hb, hbe⟩ := Finset.mem_image.mp hz2
    have := (hpos a ha).1
    have := (hpos b hb).1
    omega
  have hsubs : F.image (fun h => ((h / n : ℕ) : ℤ)) ∪ F.image (fun h => -((h / n : ℕ) : ℤ)) ⊆
      Finset.Icc (-(3 * (m : ℤ))) (3 * m) := by
    intro z hz
    rw [Finset.mem_union] at hz
    rw [Finset.mem_Icc]
    rcases hz with hz | hz
    · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hz
      have := hpos a ha
      omega
    · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hz
      have := hpos a ha
      omega
  have hstep : ∑ h ∈ F, ψ (((h / n : ℕ) : ℤ)) + ∑ h ∈ F, ψ (-((h / n : ℕ) : ℤ)) ≤
      ∑ z ∈ Finset.Icc (-(3 * (m : ℤ))) (3 * m), ψ z := by
    rw [← Finset.sum_image hinj1, ← Finset.sum_image hinj2, ← Finset.sum_union hdisj]
    exact Finset.sum_le_sum_of_subset_of_nonneg hsubs (fun z _ _ => hψ0 z)
  -- the full sum is M5a's
  have hHs : ∀ z : ℤ, z ∉ Finset.Icc (-(3 * (m : ℤ))) (3 * m) → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0 := by
    intro z hz
    rw [Finset.mem_Icc] at hz
    have hh : 3 * (m : ℤ) + 1 ≤ |z| := by
      rw [le_abs]
      by_contra hc
      rw [not_or] at hc
      omega
    have hh' : 3 * (m : ℝ) + 1 ≤ |(z : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hh
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn0
    have h2 : 2 < |(z : ℝ) * n / ((m : ℝ) + 1)| := by
      rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos, abs_mul, abs_of_pos (by linarith : (0 : ℝ) < n)]
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      nlinarith
    exact c1_Fmin_zero h2
  have hfull : ∑ z ∈ Finset.Icc (-(3 * (m : ℤ))) (3 * m), ψ z =
      ∑ z ∈ Finset.Icc (-(3 * (m : ℤ))) (3 * m), Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) := by
    refine Finset.sum_congr rfl (fun z _ => ?_)
    have hc : (((z * (n : ℤ) : ℤ)) : ℝ) = (z : ℝ) * n := by simp only [Int.cast_mul, Int.cast_natCast]
    simp only [hψ]
    rw [hVeq (z * n), hc]
  have hM := med_sub hm hT hnk s ℓ a₀ (hgs ▸ hg) I J hI hJ hIc hJc _ hHs
  rw [hgs] at hM
  rw [hsum1]
  exact hstep.trans (hfull ▸ hM)

/-- M5 `seg_cert13` (XII5 Lemmas 3–6 and 9): round 12's `seg_cert` with one more conclusion, for the same
weights `w h = (|V(h)| + |V(−h)|)/2`: on every subgroup `nℤ` (`n·k = m`, `g = gcd(m, x²) | k`) the mass of the
nonzero frequencies is at most `2·c_g·(g + k/T)·b/m`. From `sq_prog`, `median_struct` (round 10; it replaces
`median_mass` in the proof of `seg_cert`), `cert_cross` (round 11) and M5a -/
theorem seg_cert13 {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 ∧
      ∀ n k : ℕ, n * k = m → gN m x ∣ k →
        ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => n ∣ h),
            2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤
          2 * (cg (gN m x) : ℝ) * ((gN m x : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by
  obtain ⟨lo', hi', hW⟩ := hS.win
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  obtain ⟨I, J, θa, θb, top, hIc, hJc, hIdef, hJdef, hv, hv1, hmed, hVeq⟩ :=
    median_struct hm hx1 hxm hε hW hT (a₀ := A + T - 1) (by omega) (by omega) hprog
  have hI : I ⊆ Finset.range T := by rw [hIdef]; exact Finset.filter_subset _ _
  have hJ : J ⊆ Finset.range T := by rw [hJdef]; exact Finset.filter_subset _ _
  have hsub := m5_sub hm hT _ _ ((x ^ 2 % m : ℕ) : ℤ) ℓ (A + T - 1) (m5_gcd m x) I J hI hJ hIc hJc hVeq
  set S : Finset ℤ := Finset.Icc (A + T - 1 - T + 1) (A + T - 1 + T - 1) with hSdef
  have hSr : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5 := by
    intro a ha
    rw [Finset.mem_Icc] at ha
    omega
  have hcert := F12S.R11.cert_cross (m := m) (x := x) (E := E) (ε := ε) (A := A) (lo := lo) (hi := hi)
    (F := F) hm hS.disjoint hT hlo hhi S hSr _ hv (le_of_eq hv1)
  have hbpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  set v : ℤ → ℝ := fun a => (((I ×ˢ J).filter (fun ij => A + T - 1 + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) /
    (((T + 1) / 2 : ℕ) : ℝ) ^ 2 with hvdef
  -- the mass side: a finite part of the median's series
  have hfs : Summable (fun z : ℤ => Fmin ((z : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v z‖) := by
    apply summable_of_ne_finset_zero (s := Finset.Icc (-(3 * (m : ℤ))) (3 * m))
    intro z hz
    rw [Finset.mem_Icc] at hz
    have hh : 3 * (m : ℤ) + 1 ≤ |z| := by
      rw [le_abs]
      by_contra hc
      rw [not_or] at hc
      omega
    have hh' : 3 * (m : ℝ) + 1 ≤ |(z : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hh
    have h2 : 2 < |(z : ℝ) / ((m : ℝ) + 1)| := by
      rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos]
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      linarith
    simp only [c1_Fmin_zero h2, zero_mul]
  have key1 : ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) =
      ∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ := by
    rw [c1_fold m (fun z : ℤ => Fmin ((z : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v z‖)]
    refine sum_congr rfl (fun h _ => ?_)
    have e1 : (((-(h : ℤ)) : ℤ) : ℝ) / ((m : ℝ) + 1) = -((h : ℝ) / ((m : ℝ) + 1)) := by push_cast; ring
    simp only [e1, c1_Fmin_neg, Int.cast_natCast]
    ring
  have key2 : ∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖F12S.R11.Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖ =
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) := by
    rw [c1_fold m (fun z : ℤ => Fmin ((z : ℝ) / ((m : ℝ) + 1)) * ‖F12S.R11.Ugen m F T k₀ z‖ *
      ‖Vsq m x ε S v z‖)]
    refine sum_congr rfl (fun h _ => ?_)
    have e1 : (((-(h : ℤ)) : ℤ) : ℝ) / ((m : ℝ) + 1) = -((h : ℝ) / ((m : ℝ) + 1)) := by push_cast; ring
    have e2 : ‖F12S.R11.Ugen m F T k₀ (-(h : ℤ))‖ = ‖Ucub m F T k₀ h‖ := c1_U_neg m F T k₀ h
    have e3 : ‖F12S.R11.Ugen m F T k₀ (h : ℤ)‖ = ‖Ucub m F T k₀ h‖ := rfl
    simp only [e1, e2, e3, c1_Fmin_neg, Int.cast_natCast]
    ring
  have c1 : ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) ≤ 2 * ((m : ℝ) + 1) / T := by
    rw [key1]
    exact (hfs.sum_le_tsum _ (fun z _ => mul_nonneg (x2_Fmin_nonneg _) (norm_nonneg _))).trans hmed
  have c2 : (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ‖Ucub m F T k₀ h‖ * ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) +
        8 / ((m : ℝ) + 1) ^ 3 := by
    rw [← key2]
    have h1 : (∑ a ∈ S, v a) / 2 = 1 / 2 := by rw [hv1]
    linarith [hcert]
  refine ⟨fun h => (‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2, fun h => ⟨?_, ?_⟩, c1, c2,
    fun n k hnk hg => hsub n k hnk hg⟩
  · show 0 ≤ (‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2
    positivity
  · have h1 := c1_V_le (m := m) (x := x) (ε := ε) S v hv hv1 (h : ℤ)
    have h2 := c1_V_le (m := m) (x := x) (ε := ε) S v hv hv1 (-(h : ℤ))
    show (‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2 ≤ 1
    linarith

end F12S.R13
