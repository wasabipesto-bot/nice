import R12K5aSetup
import R15Defs
import R15K5aScal
import R15K5aLem

/-!
# Round 15, leg K5a (`R15K5aSetup`): TD §6.1: the common interval of square coordinates

Leg module, proved (builder 2). The statement is the frozen one of `F12S/DESIGN-ROUND15.md` Part 3, unchanged.
Model modules: `R12K5aLem`, `R12K5aScal`, `R12K5aSetup`. New logic against the model: round 12's `k5a_core` has
`x² = g·y²` and the constants `.69`, `.0071`, `.29`, `.08` in its hypotheses; here `k5a41_core` has the square
step `Y = w·y²` (`x² = g·w·y²`, `w = 3` in the third row), the end of length `E₀ = E0c d m`, and the constants of
TD §6.1 per row as parameters (`c`, `A`, `v` with `A + 2v ≤ .9837` and the arc `N₀·.0163 − 8 > 4lR`), proved row
by row in `R15K5aScal` (added import) with exact rationals; the generalised lemmas `k5a41_sq`, `k5a41_delta0`,
`k5a41_room`, `k5a41_match` are in `R15K5aLem` (added import). Helpers carry the prefix `k5a41_`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

set_option maxHeartbeats 1000000 in
/-- TD §6.1 for abstract row data with the square step `Y` (`x² = g·Y`) and the scalars as parameters -/
theorem k5a41_core {m x Y q d g c lam l P N₀ H₀ S R E t' : ℕ} {H t Z sY : ℤ} {cc cA cB : ℚ}
    (hm2 : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE8 : 8 ≤ E)
    (hend : JGe (m + 1) x E ∨ KGe (m + 1) x E)
    (hg : 1 ≤ g) (hc : 1 ≤ c) (hP : 1 ≤ P) (hq : 1 ≤ q)
    (hd : d = g * c) (hgcd : Nat.gcd q (d / g) = c) (hl : l = c * lam) (hN : N₀ = l * P) (hmN : m = g * N₀)
    (hx2 : x ^ 2 = g * Y) (hx3 : (x : ℤ) ^ 3 = g * c * Z) (hsY : sY = (Y : ℤ))
    (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) (ht' : (t' : ℤ) = |t|)
    (hyN : ¬ (N₀ : ℤ) ∣ (Y : ℤ))
    (hbez : ∃ u v : ℤ, c * H * u - q * v = c)
    (hinv : ∃ r : ℤ, (l : ℤ) ∣ r * (Y : ℤ) - 1)
    (hZ : Odd Z) (hlamo : Odd (lam : ℤ))
    (hpar : Odd (q : ℤ) ∨ (4 ∣ (q : ℤ) ∧ Odd H ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧
      (2 : ℤ) ^ e ∣ Z * lam * (q : ℤ) ^ 2 ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ Z * lam * (q : ℤ) ^ 2))
    (hR1 : 1 ≤ R) (hqm : 100 * q ≤ 8 * m) (hcc : 8 / 100 ≤ cc)
    (sa : max 0 ((((g * Nat.gcd q (d / g) : ℕ) : ℚ) / q - cc * d * t' / q) / 2) + (d * t' : ℚ) / m < cA)
    (sb : (d * t' * lam * H₀ : ℚ) / m ≤ cB)
    (sK : cA + 2 * cB ≤ 9837 / 10000)
    (sc : (N₀ : ℚ) * (163 / 10000) - 8 > 4 * l * R)
    (sd : (E : ℚ) - 7 - 2 * q * lam * H₀ ≥ cc * m)
    (se : ((l * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V cq : ℤ),
      Window m x E ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H₀ : ℤ) → |h - ((S : ℤ) + 1)| < (S : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + cq - (u₀ + h * sY)) % ((P : ℕ) : ℤ) = 0 →
        0 < triP P R z₀ (u₀ + h * sY) →
        lo ≤ k₀ + (q : ℤ) * (lam : ℤ) * j ∧ k₀ + (q : ℤ) * (lam : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (l : ℤ) * h ∧ p₀ + (l : ℤ) * h ≤ A + (E : ℤ) - 5 ∧
        digit m (phase m x (k₀ + (q : ℤ) * (lam : ℤ) * j) / ((m : ℕ) : ℝ)) = square m x ε (p₀ + (l : ℤ) * h) := by
  subst hsY
  -- the window of the end
  obtain ⟨ε, A, lo, hi, hw, hε, hhl⟩ : ∃ ε A lo hi : ℤ, Window m x E ε A lo hi ∧ (ε = 1 ∨ ε = -1) ∧
      (E : ℤ) - 7 ≤ hi - lo := by
    rcases hend with h | h
    · exact ⟨-1, 3, -(E : ℤ), -1, Lumen.Address.low hm2 hx1 hxm h, Or.inr rfl, by omega⟩
    · exact ⟨1, 1, 2, (E : ℤ) - 5, Lumen.Address.high hm2 hx1 hxm hE8 h, Or.inl rfl, by omega⟩
  -- casts and sizes
  have hlam : 1 ≤ lam := by have := Int.odd_iff.mp hlamo; omega
  have hl1 : 1 ≤ l := by rw [hl]; exact Nat.mul_pos hc hlam
  have hN1 : 1 ≤ N₀ := by rw [hN]; exact Nat.mul_pos hl1 hP
  have hmZ : (m : ℤ) = g * N₀ := by exact_mod_cast hmN
  have hNZ : (N₀ : ℤ) = l * P := by exact_mod_cast hN
  have hlZ : (l : ℤ) = c * lam := by exact_mod_cast hl
  have hdZ : (d : ℤ) = g * c := by exact_mod_cast hd
  have hm0 : (0 : ℤ) < m := by omega
  have hg0 : (0 : ℤ) < g := by omega
  have hc0 : (0 : ℤ) < c := by omega
  have hq0 : (0 : ℤ) < q := by omega
  have hl0 : (0 : ℤ) < l := by omega
  have hP0 : (0 : ℤ) < P := by omega
  have hN0 : (0 : ℤ) < N₀ := by omega
  have hlam0 : (0 : ℤ) < lam := by omega
  have hgN : (g : ℤ) * N₀ = m := hmZ.symm
  -- the square digits
  obtain ⟨c₀, ρ, σ, hρ0, hρg, hσ1, hσN, hsq⟩ := k5a41_sq hmN hg hN1 hx2 hyN hε
  -- the interval of `k₀`
  obtain ⟨kL, hkL⟩ : ∃ kL : ℤ, kL = lo + q * lam * H₀ := ⟨_, rfl⟩
  obtain ⟨kU, hkU⟩ : ∃ kU : ℤ, kU = hi - q * lam * H₀ := ⟨_, rfl⟩
  have hkk : cc * m ≤ (kU : ℚ) - kL := by
    have h1 : ((E : ℤ) : ℚ) - 7 ≤ ((hi - lo : ℤ) : ℚ) := by exact_mod_cast hhl
    push_cast at h1
    rw [hkL, hkU]; push_cast; linarith
  have hqk : (q : ℤ) ≤ kU - kL := by
    have h1 : ((q : ℤ) : ℚ) ≤ ((kU - kL : ℤ) : ℚ) := by
      have : (100 * q : ℚ) ≤ 8 * m := by exact_mod_cast hqm
      have hccm : (8 / 100 : ℚ) * m ≤ cc * m := mul_le_mul_of_nonneg_right hcc (by positivity)
      push_cast; linarith
    exact_mod_cast h1
  -- the choice of `k₀` and `C`
  obtain ⟨u, v, huv⟩ := hbez
  obtain ⟨k₀, C, hk0L, hk0U, hgrid⟩ := k5a_grid (M2 := (m : ℤ) ^ 2) (e := g * c) (q := q)
    (μ := m * g * c * t) (c₁ := q * (g * c * Z - m ^ 2 * (ρ + 1) + m * g * σ)) (a := g * c * H) (b := q * g)
    (by positivity) (by positivity) hq0 hqk (fun n => ⟨-u * n, fun K hK => by
      obtain ⟨r, hr⟩ := hK
      exact ⟨-v * n + c * H * r, by
        rw [show K = -u * n + q * r by linarith]
        linear_combination (-(g : ℤ) * n) * huv⟩⟩)
  obtain ⟨X, hX⟩ : ∃ X : ℤ, X = g * c * Z := ⟨_, rfl⟩
  obtain ⟨Δ₀, hΔ₀⟩ : ∃ Δ₀ : ℤ, Δ₀ = m * X * k₀ + X - m ^ 2 * g * C - m ^ 2 * (ρ + 1) + m * g * σ := ⟨_, rfl⟩
  have hqΔ : (q : ℤ) * Δ₀ = m ^ 2 * (g * c * H * k₀ - q * g * C) + m * g * c * t * k₀ +
      q * (g * c * Z - m ^ 2 * (ρ + 1) + m * g * σ) := by
    rw [hΔ₀, hX]; linear_combination (m * g * c * k₀ : ℤ) * hrel
  rw [← hqΔ] at hgrid
  have habsμ : |(m : ℤ) * g * c * t| = m * g * c * t' := by
    rw [abs_mul, ← ht', abs_of_nonneg (show (0 : ℤ) ≤ m * g * c by positivity)]
  rw [habsμ, abs_mul, abs_of_pos hq0] at hgrid
  -- `|Δ₀| < A m²` (TD §6.1 (a), (d))
  have hΔ₀b : |(Δ₀ : ℚ)| < cA * (m : ℚ) ^ 2 := by
    have hgr : (2 : ℚ) * q * |(Δ₀ : ℚ)| ≤ max 0 ((m : ℚ) ^ 2 * (g * c) - m * g * c * t' * ((kU : ℚ) - kL)) +
        2 * (m * g * c * t' * q) := by
      have := (Int.cast_le (R := ℚ)).mpr hgrid
      push_cast at this
      linarith [this]
    rw [hgcd, hd] at sa
    push_cast at sa
    exact k5a41_delta0 (by exact_mod_cast hm0) (by exact_mod_cast hq0) (by positivity) (by positivity)
      (by positivity) hkk hgr sa
  -- the drift over `|j| < H₀` (TD §6.1 (b))
  obtain ⟨D₁, hD₁⟩ : ∃ D₁ : ℤ, D₁ = m * g * c * t' * lam * H₀ := ⟨_, rfl⟩
  have hD₁b : (D₁ : ℚ) ≤ cB * (m : ℚ) ^ 2 := by
    rw [hd] at sb
    push_cast at sb
    have hm' : (0 : ℚ) < m := by exact_mod_cast hm0
    rw [div_le_iff₀ hm'] at sb
    rw [hD₁]; push_cast; nlinarith [mul_le_mul_of_nonneg_left sb hm'.le]
  have hD₁0 : 0 ≤ D₁ := by rw [hD₁]; positivity
  -- the arc (9)
  have hT0 : (0 : ℤ) < (m : ℤ) ^ 2 * g := by positivity
  obtain ⟨a₁, ha₁⟩ : ∃ a₁ : ℤ, a₁ = ((m + 1) * max 0 (D₁ - Δ₀)) / ((m : ℤ) ^ 2 * g) + 1 := ⟨_, rfl⟩
  obtain ⟨a₂, ha₂⟩ : ∃ a₂ : ℤ, a₂ = ((m + 1) * max 0 (Δ₀ + D₁)) / ((m : ℤ) ^ 2 * g) + 1 := ⟨_, rfl⟩
  have ha₁1 : 1 ≤ a₁ := by
    rw [ha₁]
    have := Int.ediv_nonneg (mul_nonneg (by omega : (0 : ℤ) ≤ m + 1) (le_max_left 0 (D₁ - Δ₀))) hT0.le
    omega
  have ha₂1 : 1 ≤ a₂ := by
    rw [ha₂]
    have := Int.ediv_nonneg (mul_nonneg (by omega : (0 : ℤ) ≤ m + 1) (le_max_left 0 (Δ₀ + D₁))) hT0.le
    omega
  have hroom : σ + a₁ + 2 * l * R ≤ σ + N₀ - 1 - a₂ := by
    have := k5a41_room (by omega) hg hmN ha₁ ha₂ hD₁0 hD₁b hΔ₀b sK sc
    linarith
  -- the quadratic in `j`
  obtain ⟨c', hc'⟩ : ∃ c' : ℤ, c' = c * Z * (k₀ * (k₀ - 1) / 2) + C := ⟨_, rfl⟩
  obtain ⟨ξ, hξ⟩ : ∃ ξ : ℤ, ξ = c' % l := ⟨_, rfl⟩
  obtain ⟨cq, hcq⟩ : ∃ cq : ℤ, cq = c' / l := ⟨_, rfl⟩
  have hξc := Int.emod_add_mul_ediv c' l
  rw [← hξ, ← hcq] at hξc
  obtain ⟨z₀, hz₀⟩ := k5a_centre (ξ := ξ) hl0 hroom
  have hev : (2 : ℤ) ∣ q * (q * lam - 1) := by
    rcases Int.even_or_odd (q : ℤ) with he | ho
    · exact dvd_mul_of_dvd_left (even_iff_two_dvd.mp he) _
    · exact dvd_mul_of_dvd_right (even_iff_two_dvd.mp ((ho.mul hlamo).sub_odd odd_one)) _
  obtain ⟨h2q, hh2q⟩ : ∃ h2q : ℤ, h2q = q * (q * lam - 1) / 2 := ⟨_, rfl⟩
  have hh2q2 : 2 * h2q = q * (q * lam - 1) := by rw [hh2q]; exact Int.mul_ediv_cancel' hev
  obtain ⟨U, hU⟩ : ∃ U : ℤ, U = Z * lam * q ^ 2 := ⟨_, rfl⟩
  obtain ⟨V, hV⟩ : ∃ V : ℤ, V = Z * k₀ * q + Z * h2q + H := ⟨_, rfl⟩
  have hQ : ∀ j : ℤ, c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) + c * H * lam * j + C =
      ξ + l * (U * (j * (j - 1) / 2) + V * j + cq) := by
    intro j
    have h1 := k5a_B2_add k₀ (q * lam * j)
    have h2 := k5a_B2_mul (q * lam) j
    have h3 : (q * lam : ℤ) * (q * lam - 1) / 2 = lam * h2q := by
      have : 2 * ((q * lam : ℤ) * (q * lam - 1) / 2) = 2 * (lam * h2q) := by
        rw [Int.mul_ediv_cancel' (Int.even_mul_pred_self _).two_dvd]
        linear_combination (lam : ℤ) * hh2q2.symm
      exact mul_left_cancel₀ two_ne_zero this
    rw [h1, h2, h3, hU, hV]
    linear_combination -hc' - hξc - (Z * lam * q ^ 2 * (j * (j - 1) / 2) + (Z * k₀ * q + Z * h2q + H) * j) * hlZ
  have hpar' : Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U) := by
    rcases hpar with ho | ⟨h4, hH, he⟩
    · left; rw [hU]; exact (hZ.mul hlamo).mul (ho.pow)
    · right
      refine ⟨?_, by rw [hU]; exact he⟩
      obtain ⟨q₁, hq₁⟩ := h4
      have hh : h2q = 2 * (q₁ * (q * lam - 1)) := by
        have : 2 * h2q = 2 * (2 * (q₁ * (q * lam - 1))) := by rw [hh2q2, hq₁]; ring
        exact mul_left_cancel₀ two_ne_zero this
      have hV' : V = 2 * (Z * k₀ * 2 * q₁ + Z * (q₁ * (q * lam - 1))) + H := by
        rw [hV, hh]; linear_combination Z * k₀ * hq₁
      rw [hV']
      exact (even_two_mul _).add_odd hH
  -- the square positions
  obtain ⟨r, hr⟩ := hinv
  obtain ⟨pst, hpst⟩ : ∃ pst : ℤ, pst = r * (ξ - c₀) := ⟨_, rfl⟩
  obtain ⟨p₀, hp₀⟩ : ∃ p₀ : ℤ, p₀ = (A - l) + (pst - (A - l)) % l := ⟨_, rfl⟩
  have hp0a : A - l ≤ p₀ := by rw [hp₀]; have := Int.emod_nonneg (pst - (A - l)) hl0.ne'; linarith
  have hp0b : p₀ < A := by rw [hp₀]; have := Int.emod_lt_of_pos (pst - (A - l)) hl0; linarith
  have hp0d : (l : ℤ) ∣ c₀ + p₀ * (Y : ℤ) - ξ := by
    have h1 : (l : ℤ) ∣ p₀ - pst := by
      have := Int.emod_add_mul_ediv (pst - (A - l)) l
      exact ⟨-((pst - (A - l)) / l), by rw [hp₀]; linarith⟩
    obtain ⟨a1, ha1⟩ := h1
    obtain ⟨a2, ha2⟩ := hr
    exact ⟨a1 * (Y : ℤ) + (ξ - c₀) * a2, by
      rw [show p₀ = pst + l * a1 by linarith, hpst]
      linear_combination (ξ - c₀) * ha2⟩
  obtain ⟨u₀, hu₀⟩ : ∃ u₀ : ℤ, u₀ = (c₀ + p₀ * (Y : ℤ) - ξ) / l := ⟨_, rfl⟩
  have hu₀l : (l : ℤ) * u₀ = c₀ + p₀ * (Y : ℤ) - ξ := by rw [hu₀]; exact Int.mul_ediv_cancel' hp0d
  have hse : (l : ℤ) * (2 * S + 2) ≤ (E : ℤ) - 3 := by
    have h' : ((l * (2 * S + 2) + 3 : ℕ) : ℚ) ≤ (E : ℚ) := by push_cast at se ⊢; linarith
    have h'' : l * (2 * S + 2) + 3 ≤ E := by exact_mod_cast h'
    have h3 : ((l * (2 * S + 2) + 3 : ℕ) : ℤ) ≤ E := by exact_mod_cast h''
    push_cast at h3; linarith
  rw [hX] at hΔ₀
  -- the conclusion
  refine ⟨ε, A, lo, hi, k₀, p₀, u₀, z₀, U, V, cq, hw, hpar', fun j h hj hh hcong htri => ?_⟩
  have hqlj : |(q : ℤ) * lam * j| ≤ q * lam * H₀ := by
    rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ q * lam)]
    exact mul_le_mul_of_nonneg_left hj.le (by positivity)
  obtain ⟨hqj1, hqj2⟩ := abs_le.mp hqlj
  obtain ⟨hh1, hh2⟩ := abs_lt.mp hh
  have hlh1 : (l : ℤ) * 2 ≤ l * h := mul_le_mul_of_nonneg_left (by linarith) hl0.le
  have hlh2 : (l : ℤ) * h ≤ l * (2 * S) := mul_le_mul_of_nonneg_left (by linarith) hl0.le
  refine ⟨by linarith, by linarith, by linarith, by linarith, ?_⟩
  obtain ⟨z', hz'P, hz'R⟩ := k5a_triP htri
  obtain ⟨hw1, hw2⟩ := hz₀ z' hz'R
  have hΔb : |(Δ₀ + m * g * c * t * lam * j) - Δ₀| ≤ D₁ := by
    rw [hD₁, show Δ₀ + m * g * c * t * lam * j - Δ₀ = (m * g * c * lam : ℤ) * (t * j) by ring, abs_mul,
      abs_of_nonneg (show (0 : ℤ) ≤ m * g * c * lam by positivity), abs_mul, ← ht']
    have : (t' : ℤ) * |j| ≤ t' * H₀ := mul_le_mul_of_nonneg_left hj.le (by positivity)
    have h0 : (0 : ℤ) ≤ m * g * c * lam := by positivity
    calc (m * g * c * lam : ℤ) * (t' * |j|) ≤ (m * g * c * lam : ℤ) * (t' * H₀) :=
          mul_le_mul_of_nonneg_left this h0
      _ = _ := by ring
  exact k5a41_match (by omega) hgN hg0 hN0 hNZ hρ0 hρg hσ1 hσN (hsq _) hx3 hrel (hQ j) hu₀l
    (Int.dvd_of_emod_eq_zero hcong) (Int.dvd_of_emod_eq_zero hz'P) hw1 hw2 ha₁1 ha₂1 ha₁ ha₂ hΔb hΔ₀

lemma k5a41_notdvd {Y : ℕ} {N : ℤ} (hY : Odd Y) (h2 : (2 : ℤ) ∣ N) : ¬ N ∣ (Y : ℤ) := by
  intro h
  have h3 := dvd_trans h2 h
  have : Odd (Y : ℤ) := by obtain ⟨k, hk⟩ := hY; exact ⟨k, by rw [hk]; push_cast; ring⟩
  exact (Int.not_even_iff_odd.mpr this) (even_iff_two_dvd.mpr h3)

lemma k5a41_inv {n Y : ℕ} (h : Nat.Coprime Y n) : ∃ r : ℤ, (n : ℤ) ∣ r * (Y : ℤ) - 1 := by
  have := Nat.gcd_eq_gcd_ab Y n
  rw [Nat.Coprime.gcd_eq_one h] at this
  refine ⟨Nat.gcdA Y n, -(Nat.gcdB Y n), ?_⟩
  push_cast at this
  linear_combination -this

set_option maxHeartbeats 1000000 in
/-- K5a `count_setup41` (TD §6.1 with the parities of §6.2): for an end of length `E₀` of the row `d` and a
pair of `NonCube41 d` there are the window of that end, a cube position `k₀`, a square address `p₀`, a quadratic
`U·C(j,2) + V·j + c` (`U` odd, or `V` odd and the 2-part of `U` between `4` and `1024`) and `u₀`, `z₀` such that
every solution `(j, h)`, `|j| < H₀`, `|h − (S + 1)| < S`, of `U·C(j,2) + V·j + c ≡ u₀ + h·w·y² (mod P)` whose
coordinate `u₀ + h·w·y²` lies within `R` of `z₀` modulo `P` gives a cube label equal to a square label, both
inside the window (the rounding rule (8), the choice of `k₀` and `C`, the arc (9)). Round 12's `count_setup` with
the step `w·y²`, the length `E₀` and `R = ⌊.004P⌋` -/
theorem count_setup41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (3 * 2 ^ i) x (E0c d (3 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) %
            ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2)) →
        lo ≤ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr41 d : ℤ) * h ∧ p₀ + (lstr41 d : ℤ) * h ≤ A + (E0c d (3 * 2 ^ i) : ℤ) - 5 ∧
        digit (3 * 2 ^ i) (phase (3 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc41 d : ℤ) * j) / ((3 * 2 ^ i : ℕ) : ℝ)) =
          square (3 * 2 ^ i) x ε (p₀ + (lstr41 d : ℤ) * h) := by
  obtain ⟨hy, hrows⟩ := hrow
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hrows with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;> simp [h]
  have hsc := k5a41_scalars i d q t.natAbs hi58 hd hmem
  dsimp only [k5a41_goal] at hsc
  obtain ⟨sa, sb, sK, sc, sd, se⟩ := hsc
  have hpow : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  norm_num at hpow
  have hE8 : 8 ≤ E0c d (3 * 2 ^ i) := by
    have h1 := k5a41_Ep_ge (3 * 2 ^ i)
    have h2 := k5a41_E_ge (3 * 2 ^ i)
    unfold E0c; split <;> omega
  have ht' : ((t.natAbs : ℕ) : ℤ) = |t| := Int.natCast_natAbs t
  have hm2 : 2 ≤ 3 * 2 ^ i := by omega
  have hbez := k5a_bez (c := 1) hco
  have hyZ : Odd (y : ℤ) := k5a_oddZ hy
  rcases hrows with ⟨rfl, hxy, h3⟩ | ⟨rfl, rfl, h3⟩ | ⟨rfl, rfl⟩
  · -- d = 1: g = 1, c = 1, λ = l = 3, P = 2^i, Y = y²
    subst x
    have hqv : q = 1 := (by decide : ∀ p ∈ NonCube41 1, p.1 = 1) _ hmem
    have hk : kcnt 1 i = i := by simp [kcnt]
    subst hqv
    exact k5a41_core (m := 3 * 2 ^ i) (d := 1) (g := 1) (c := 1) (lam := lamc41 1) (l := lstr41 1)
      (P := 2 ^ kcnt 1 i) (N₀ := 3 * 2 ^ i / 1) (Y := wrow 1 * y ^ 2) (Z := Zrow41 1 y) (t' := t.natAbs)
      (cc := k5a41_cc 1) (cA := k5a41_cA 1) (cB := k5a41_cB 1)
      hm2 hx1 hxm hE8 hend le_rfl le_rfl Nat.one_le_two_pow le_rfl rfl (by simp) (by decide)
      (by simp [lstr41, hk]) (by simp) (by rw [show wrow 1 = 1 from rfl]; ring)
      (by rw [show Zrow41 1 y = (y : ℤ) ^ 3 from rfl]; norm_num) (by rw [Nat.cast_mul, Nat.cast_pow]) hrel ht'
      (k5a41_notdvd (by rw [show wrow 1 = 1 from rfl, one_mul]; exact hy.pow)
        (by rw [Nat.div_one]; push_cast; exact Dvd.dvd.mul_left (dvd_pow_self 2 (by omega)) 3))
      hbez (k5a41_inv (by
        rw [show wrow 1 = 1 from rfl, one_mul, show lstr41 1 = 3 from rfl]
        exact Nat.Coprime.pow_left 2 (k5a_cop3 h3)))
      (by rw [show Zrow41 1 y = (y : ℤ) ^ 3 from rfl]; exact hyZ.pow) ⟨1, by simp [lamc41]⟩ (Or.inl ⟨0, by norm_num⟩)
      (by simp only [Rcn41, hk]; omega) (by omega) (by norm_num [k5a41_cc]) sa sb sK sc sd se
  · -- d = 8: g = 4, c = 2, λ = 3, l = 6, P = 2^(i−3), Y = y²
    have hqv : q = 4 := (by decide : ∀ p ∈ NonCube41 8, p.1 = 4) _ hmem
    have hk : kcnt 8 i = i - 3 := by simp [kcnt]
    have hk8 : 2 ^ i = 2 ^ (i - 3) * 8 := by
      rw [show (8 : ℕ) = 2 ^ 3 by norm_num, ← pow_add, Nat.sub_add_cancel (by omega)]
    have hZ : Odd (Zrow41 8 y) := by rw [show Zrow41 8 y = (y : ℤ) ^ 3 from rfl]; exact hyZ.pow
    subst hqv
    have hpar : Odd ((4 : ℕ) : ℤ) ∨ (4 ∣ ((4 : ℕ) : ℤ) ∧ Odd H ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧
        (2 : ℤ) ^ e ∣ Zrow41 8 y * (lamc41 8 : ℕ) * ((4 : ℕ) : ℤ) ^ 2 ∧
        ¬ (2 : ℤ) ^ (e + 1) ∣ Zrow41 8 y * (lamc41 8 : ℕ) * ((4 : ℕ) : ℤ) ^ 2) := by
      right
      refine ⟨by norm_num, k5a_oddH hco (by norm_num), 4, by norm_num, by norm_num,
        ⟨Zrow41 8 y * 3, by simp [lamc41] <;> ring⟩, ?_⟩
      rw [show Zrow41 8 y * ((lamc41 8 : ℕ) : ℤ) * ((4 : ℕ) : ℤ) ^ 2 = (Zrow41 8 y * 3) * 2 ^ 4 by
        simp [lamc41] <;> ring]
      exact k5a_two_part (hZ.mul ⟨1, by norm_num⟩) 4
    have hbez8 := k5a_bez (c := 2) hco
    have hN8 : 3 * 2 ^ i / 4 = 2 * (3 * 2 ^ (i - 3)) := by rw [hk8]; omega
    have hNd : (2 : ℤ) ∣ ((3 * 2 ^ i / 4 : ℕ) : ℤ) := by rw [hN8]; push_cast; exact dvd_mul_right 2 _
    exact k5a41_core (m := 3 * 2 ^ i) (d := 8) (g := 4) (c := 2) (lam := lamc41 8) (l := lstr41 8)
      (P := 2 ^ kcnt 8 i) (N₀ := 3 * 2 ^ i / 4) (Y := wrow 8 * y ^ 2) (Z := Zrow41 8 y) (t' := t.natAbs)
      (cc := k5a41_cc 8) (cA := k5a41_cA 8) (cB := k5a41_cB 8)
      hm2 hx1 hxm hE8 hend (by norm_num) (by norm_num) Nat.one_le_two_pow (by norm_num) rfl
      (by norm_num) (by decide)
      (by simp only [lstr41, hk]; norm_num; rw [hk8]; omega) (by rw [hk8]; omega) (by rw [show wrow 8 = 1 from rfl]; ring)
      (by rw [show Zrow41 8 y = (y : ℤ) ^ 3 from rfl]; push_cast; ring) (by rw [Nat.cast_mul, Nat.cast_pow]) hrel ht'
      (k5a41_notdvd (by rw [show wrow 8 = 1 from rfl, one_mul]; exact hy.pow) hNd)
      hbez8 (k5a41_inv (by
        rw [show wrow 8 = 1 from rfl, one_mul, show lstr41 8 = 2 * 3 from rfl]
        exact Nat.Coprime.pow_left 2 (Nat.Coprime.mul_right (k5a_cop2 hy) (k5a_cop3 h3))))
      hZ ⟨1, by simp [lamc41]⟩ hpar
      (by simp only [Rcn41, hk]; omega) (by omega) (by norm_num [k5a41_cc]) sa sb sK sc sd se
  · -- d = 3: g = 3, c = 1, λ = l = 1, P = 2^i, Y = 3y²
    have hqv : q = 1 ∨ q = 3 := (by decide : ∀ p ∈ NonCube41 3, p.1 = 1 ∨ p.1 = 3) _ hmem
    have hk : kcnt 3 i = i := by simp [kcnt]
    have hN3 : 3 * 2 ^ i / 3 = 2 ^ i := by omega
    have hNd : (2 : ℤ) ∣ ((3 * 2 ^ i / 3 : ℕ) : ℤ) := by rw [hN3]; push_cast; exact dvd_pow_self 2 (by omega)
    have hYo : Odd (wrow 3 * y ^ 2) := by
      have : wrow 3 = 3 := rfl
      rw [this]; exact Odd.mul (⟨1, by norm_num⟩ : Odd 3) hy.pow
    exact k5a41_core (m := 3 * 2 ^ i) (d := 3) (g := 3) (c := 1) (lam := lamc41 3) (l := lstr41 3)
      (P := 2 ^ kcnt 3 i) (N₀ := 3 * 2 ^ i / 3) (Y := wrow 3 * y ^ 2) (Z := Zrow41 3 y) (t' := t.natAbs)
      (cc := k5a41_cc 3) (cA := k5a41_cA 3) (cB := k5a41_cB 3)
      hm2 hx1 hxm hE8 hend (by norm_num) le_rfl Nat.one_le_two_pow
      (by rcases hqv with rfl | rfl <;> norm_num) rfl (by norm_num) (by decide)
      (by simp only [lstr41, hk]; norm_num) (by omega) (by rw [show wrow 3 = 3 from rfl]; ring)
      (by rw [show Zrow41 3 y = 9 * (y : ℤ) ^ 3 from rfl]; push_cast; ring) (by rw [Nat.cast_mul, Nat.cast_pow]) hrel ht'
      (k5a41_notdvd hYo hNd)
      hbez ⟨0, by simp [lstr41]⟩
      (by rw [show Zrow41 3 y = 9 * (y : ℤ) ^ 3 from rfl]; exact Odd.mul (⟨4, by norm_num⟩ : Odd (9 : ℤ)) hyZ.pow)
      ⟨0, by simp [lamc41]⟩ (Or.inl (by rcases hqv with rfl | rfl; exacts [⟨0, by norm_num⟩, ⟨1, by norm_num⟩]))
      (by simp only [Rcn41, hk]; omega) (by rcases hqv with rfl | rfl <;> omega) (by norm_num [k5a41_cc]) sa sb sK sc
      sd se

end F12S.R15
