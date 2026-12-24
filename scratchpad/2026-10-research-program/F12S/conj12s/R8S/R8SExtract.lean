import R8SExtractCore
import R8SDefs2

/-!
# Round 8, leg S8 part 2: T2 `test_extract` (heavy-seven §3 "Extraction") (`R8SExtract`), builder E

Proved as `test_extract'` (see `NOTES-E.md`): the frozen statement plus
* `hlohi : E85 m − 7 ≤ hi − lo` (rule 5: the frozen `Window m x E ε A lo hi` puts no condition on the cube positions
  `lo … hi`, so a Fejér window of half-width `⌊(E − 5)/2⌋ ≈ .0424m` need not fit; both windows the stages use
  satisfy it);
* `hS3` (rule 3, as in builder A's `test_sep'`, until leg S3 is DONE);
* `hFi`, `hFii`: XII15 Lemma F (i), (ii) at `a₀ = .026`, `Q₁ = 80` (rule 3, until builder B's leg S4 is DONE).
Proof: the weighted core `ext_core` (`R8SExtractCore`) with `Λ = (1 − ‖·‖/a₀)₊`, Lemma F (ii) for the Fejér mean
of `Λ` along `f(k) = β₀k + f₀` (`β₀ = x³/(7m)`; the `C(k, 2)` part of `f` is an integer multiple), `π² < 10`, and the
assembly of `test_sep'` (copied, `q = Q₊ = 1`, `f = .0424`).
-/

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address

/-- `gcd(x², m) = 7 ⇒ gcd(x³, m) = 7` -/
lemma ext_gcd_cube {m x : ℕ} (hg : gN m x = 7) : Int.gcd ((x : ℤ) ^ 3) m = 7 := by
  have h7x2 : 7 ∣ x ^ 2 := hg ▸ Nat.gcd_dvd_right m (x ^ 2)
  have h7m : 7 ∣ m := hg ▸ Nat.gcd_dvd_left m (x ^ 2)
  obtain ⟨y, rfl⟩ := Nat.prime_seven.dvd_of_dvd_pow h7x2
  obtain ⟨m', rfl⟩ := h7m
  have hg' : Nat.gcd (7 * m') (7 * (7 * y ^ 2)) = 7 := by
    unfold gN at hg; rw [show 7 * (7 * y ^ 2) = (7 * y) ^ 2 by ring]; exact hg
  rw [Nat.gcd_mul_left] at hg'
  have hc : Nat.Coprime m' (7 * y ^ 2) := by unfold Nat.Coprime; omega
  have hc7 : Nat.Coprime m' 7 := Nat.Coprime.coprime_dvd_right (dvd_mul_right 7 _) hc
  have hcy2 : Nat.Coprime m' (y ^ 2) := Nat.Coprime.coprime_dvd_right (dvd_mul_left _ 7) hc
  have hcy : Nat.Coprime m' y := Nat.Coprime.coprime_dvd_right (dvd_pow_self y two_ne_zero) hcy2
  have h49 : Nat.Coprime m' 49 := by
    have := hc7.pow_right 2; norm_num at this; exact this
  have hc49 : Nat.Coprime (49 * y ^ 3) m' := (Nat.Coprime.mul_right h49 (hcy.pow_right 3)).symm
  have : Nat.gcd ((7 * y) ^ 3) (7 * m') = 7 := by
    rw [show (7 * y) ^ 3 = 7 * (49 * y ^ 3) by ring, Nat.gcd_mul_left, hc49.gcd_eq_one]
  rw [show ((7 * y : ℕ) : ℤ) ^ 3 = (((7 * y) ^ 3 : ℕ) : ℤ) by push_cast; ring, Int.gcd_natCast_natCast]
  exact this

/-- the phase of the cube, minus the square, over `7`: linear in `k` modulo an integer (`7 ∣ x`) -/
lemma ext_shift {m x y : ℕ} {ε : ℤ} (hm : 0 < m) (hy : x = 7 * y) (k : ℤ) :
    (phase m x k - ε * (x : ℝ) ^ 2 / m) / 7 =
      (x : ℝ) ^ 3 / (7 * m) * (k : ℝ) + ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 - ε * (x : ℝ) ^ 2 / m) / 7 +
        ((49 * (y : ℤ) ^ 3 * (k * (k - 1) / 2) : ℤ) : ℝ) := by
  have hk2 : ((k * (k - 1) / 2 : ℤ) : ℝ) = (k : ℝ) * ((k : ℝ) - 1) / 2 := by
    rw [Int.cast_div (Int.even_mul_pred_self k).two_dvd (by norm_num)]; push_cast; ring
  have hxy : (x : ℝ) = 7 * y := by rw [hy]; push_cast; ring
  have hmR : (m : ℝ) ≠ 0 := by positivity
  rw [Int.cast_mul, hk2]
  simp only [phase]
  push_cast
  rw [hxy]
  field_simp
  ring

lemma ext_lam_eq : (lam55 : ℝ) = 26 / 1000 * (1 - 10 * (1 / (400 * (424 / 10000 : ℝ))) ^ 2 / 6) -
    (1 + 10 * (1 / (400 * (424 / 10000 : ℝ))) ^ 2 / 4) / (3 * (26 / 1000) * 80 ^ 2) := by
  simp only [lam55]; push_cast; ring

/-- `λ` of the text (with `10` for `π²`) is below the bound of Lemma F (ii) once `π²e² ≤ 10e₁²` -/
lemma ext_lam_le (E2 : ℝ) (hE2 : π ^ 2 * E2 ≤ 10 * (1 / (400 * (424 / 10000 : ℝ))) ^ 2) :
    (lam55 : ℝ) ≤ 26 / 1000 - π ^ 2 / 6 * (26 / 1000) * E2 -
      1 / (3 * (26 / 1000) * ((80 : ℕ) : ℝ) ^ 2) * (1 + π ^ 2 / 4 * E2) := by
  rw [ext_lam_eq]
  push_cast
  nlinarith [hE2]

set_option maxHeartbeats 1000000 in
/-- T2 `test_extract` as `test_extract'` (see the header) -/
theorem test_extract' {m x : ℕ} {ε A lo hi : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hwin : Window m x (E85 m) ε A lo hi)
    (hspace : ∀ q : ℕ, 1 ≤ q → q ≤ 80 →
      400 / (m : ℝ) < |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m))|)
    {w h p c : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E85 m : ℝ) - 5) * 7 / m) (hplat : 7 * (26 / 1000) + 14 / M55 ≤ p - c)
    (hlohi : (E85 m : ℤ) - 7 ≤ hi - lo)
    (hS3 : S3Est w h p c (7 * ((1 : ℕ) : ℝ) ^ 2 / M55))
    (hFi : ∀ lam : ℝ, ∃ cf : ℤ → ℝ, (∀ j, 0 ≤ cf j) ∧ HasSum cf 1 ∧ ∀ y : ℝ,
      HasSum (fun j : ℤ => ((cf j : ℝ) : ℂ) * WeylTop.ee ((j : ℝ) * y))
        (((max 0 (1 - WeylTop.distInt y / (26 / 1000)) : ℝ) : ℂ) * WeylTop.ee (lam * (y - round y))))
    (hFii : ∀ {δ β₀ f₀ : ℝ} {T : ℕ}, 0 < δ → (∀ q : ℕ, 1 ≤ q → q ≤ 80 → δ < WeylTop.distInt ((q : ℝ) * β₀)) →
      1 ≤ T → ∀ kc : ℤ,
      (26 / 1000 : ℝ) - π ^ 2 / 6 * (26 / 1000) * (1 / (T * δ)) ^ 2 -
          1 / (3 * (26 / 1000) * ((80 : ℕ) : ℝ) ^ 2) * (1 + π ^ 2 / 4 * (1 / (T * δ)) ^ 2) ≤
        ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) *
          max 0 (1 - WeylTop.distInt (β₀ * ((kc + k : ℤ) : ℝ) + f₀) / (26 / 1000))) :
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      (w - p) * (lam55 : ℝ) ≤ Err 7 1 7 w p c (424 / 10000) u u1 v v1 C b0 b1 := by
  have hm0' : 0 < m := by omega
  have hmpos' : (0 : ℝ) < m := by exact_mod_cast hm0'
  have hmR' : (9000000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hg3 : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7 := Or.inr (Or.inr hg)
  obtain ⟨Qp, hQp1⟩ : ∃ Qp : ℕ, Qp = 1 := ⟨1, rfl⟩
  rw [← hQp1] at hS3
  have hqQ : 1 ≤ Qp := by omega
  set f : ℝ := 424 / 10000 with hfdef
  have hfM : 2 < f * M55 := by rw [hfdef]; unfold M55; norm_num
  set E := E85 m with hEdef
  have hE1 : 85 * m ≤ 1000 * E := by rw [hEdef]; unfold E85 cdiv; omega
  have hE6 : 6 ≤ E := by omega
  set T : ℕ := (E - 5) / 2 with hTdef
  have hT : 1 ≤ T := by omega
  have hT2 : E - 6 ≤ 2 * T := by omega
  have hT2R : (E : ℝ) - 6 ≤ 2 * T := by
    have : ((E - 6 : ℕ) : ℝ) ≤ ((2 * T : ℕ) : ℝ) := by exact_mod_cast hT2
    push_cast [Nat.cast_sub hE6] at this; linarith
  have hE1R : (85 : ℝ) * m ≤ 1000 * E := by exact_mod_cast hE1
  have hfT : f * m - 1 ≤ T := by rw [hfdef]; linarith
  set k₀ : ℤ := lo + T - 1 with hk₀
  have hwin' : CrossWin m x E ε A (phase m x) (k₀ - ((T : ℤ) - 1)) (k₀ + ((T : ℤ) - 1)) := by
    intro a k h1 h2 h3 h4
    exact hwin.disjoint a k h1 h2 (by omega) (by omega)
  set X : ℤ := (x : ℤ) ^ 3 with hXdef
  have hF : ∀ k : ℤ, phase m x k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (x : ℝ) ^ 3 / m * k +
      (x : ℝ) ^ 3 / (m : ℝ) ^ 2 := by
    intro k; simp only [phase, hXdef]; push_cast; ring
  have hX : Int.gcd X m = 7 := ext_gcd_cube hg
  have h7x : 7 ∣ x := by
    have := Nat.gcd_dvd_right m (x ^ 2)
    have hg' := hg; unfold gN at hg'; rw [hg'] at this
    exact Nat.prime_seven.dvd_of_dvd_pow this
  obtain ⟨y, hy⟩ := h7x
  have h7XZ : (7 : ℤ) ∣ X := ⟨49 * (y : ℤ) ^ 3, by rw [hXdef, hy]; push_cast; ring⟩
  have harc' : w + h ≤ ((E : ℝ) - 5) * gN m x / m := by rw [hg]; push_cast; exact harc
  have hΛs : ∀ z : ℝ, 0 < (fun y => max 0 (1 - WeylTop.distInt y / (26 / 1000))) z →
      |z - round z| < 26 / 1000 := by
    intro z hz
    simp only at hz
    have : 0 < 1 - WeylTop.distInt z / (26 / 1000) := by
      by_contra hn; push_neg at hn; rw [max_eq_left hn] at hz; exact lt_irrefl _ hz
    have h2 : WeylTop.distInt z < 26 / 1000 := by
      rw [sub_pos, div_lt_one (by norm_num : (0 : ℝ) < 26 / 1000)] at this
      exact this
    exact h2
  -- Lemma F (ii) along `f(k) = β₀k + f₀`
  set β₀ : ℝ := (x : ℝ) ^ 3 / (7 * m) with hβ₀
  set f₀ : ℝ := ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 - ε * (x : ℝ) ^ 2 / m) / 7 with hf₀
  have hshift : ∀ k : ℤ, (phase m x k - ε * (x : ℝ) ^ 2 / m) / 7 =
      β₀ * (k : ℝ) + f₀ + ((49 * (y : ℤ) ^ 3 * (k * (k - 1) / 2) : ℤ) : ℝ) := fun k => ext_shift hm0' hy k
  have hδ : (0 : ℝ) < 400 / m := by positivity
  have hsp : ∀ q : ℕ, 1 ≤ q → q ≤ 80 → 400 / (m : ℝ) < WeylTop.distInt ((q : ℝ) * β₀) := by
    intro q h1 h2
    unfold WeylTop.distInt
    rw [show (q : ℝ) * β₀ = (q : ℝ) * (x : ℝ) ^ 3 / (7 * m) by rw [hβ₀]; ring]
    exact hspace q h1 h2
  have hB := hFii (δ := 400 / m) (β₀ := β₀) (f₀ := f₀) (T := T) hδ hsp hT k₀
  have hWeq : ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) *
        max 0 (1 - WeylTop.distInt (β₀ * ((k₀ + k : ℤ) : ℝ) + f₀) / (26 / 1000)) =
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) *
        max 0 (1 - WeylTop.distInt ((phase m x (k₀ + v) - ε * (x : ℝ) ^ 2 / m) / 7) / (26 / 1000)) := by
    apply sum_congr rfl
    intro v _
    rw [hshift (k₀ + v), WeylTop.distInt_add_int]
  rw [hWeq] at hB
  have hTδ : 400 * (424 / 10000 : ℝ) ≤ T * (400 / m) := by
    have e : (T : ℝ) * (400 / (m : ℝ)) = 400 * T / m := by ring
    rw [e, le_div_iff₀ hmpos']; linarith
  have hπ : π ^ 2 ≤ 10 := by nlinarith [Real.pi_lt_d2, Real.pi_pos]
  have he0 : (0 : ℝ) ≤ 1 / (T * (400 / m)) := by positivity
  have hee : 1 / (T * (400 / (m : ℝ))) ≤ 1 / (400 * (424 / 10000)) := one_div_le_one_div_of_le (by norm_num) hTδ
  have he2 : (1 / (T * (400 / (m : ℝ)))) ^ 2 ≤ (1 / (400 * (424 / 10000 : ℝ))) ^ 2 := pow_le_pow_left₀ he0 hee 2
  have hP : π ^ 2 * (1 / (T * (400 / (m : ℝ)))) ^ 2 ≤ 10 * (1 / (400 * (424 / 10000 : ℝ))) ^ 2 :=
    mul_le_mul hπ he2 (sq_nonneg _) (by norm_num)
  have hlam0 : (0 : ℝ) ≤ lam55 := by rw [ext_lam_eq]; norm_num
  have hW : (lam55 : ℝ) ≤ ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) *
        max 0 (1 - WeylTop.distInt ((phase m x (k₀ + v) - ε * (x : ℝ) ^ 2 / m) / 7) / (26 / 1000)) := by
    exact le_trans (ext_lam_le _ hP) hB
  set F : ℤ → ℝ := phase m x with hFdef
  have hm0 : 0 < m := by omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have hM : (0 : ℝ) < M55 := by unfold M55; norm_num
  have hmR : M55 ≤ (m : ℝ) := by unfold M55; exact_mod_cast hm
  have hg0 : 0 < gN m x := Nat.gcd_pos_of_pos_left _ hm0
  have hw0 : 0 ≤ w := by linarith
  have hp0 : 0 ≤ p := by linarith
  set a : ℝ := 7 * (Qp : ℝ) ^ 2 / M55 with hadef
  -- Z
  set e : ℕ := Nat.gcd m (1 ^ 2 * X.natAbs) with hedef
  set Z : ℕ := m / e with hZdef
  have hem : e ∣ m := Nat.gcd_dvd_left _ _
  have he0 : 0 < e := Nat.gcd_pos_of_pos_left _ hm0
  have hZe : Z * e = m := Nat.div_mul_cancel hem
  have hZ0 : 0 < Z := by
    rcases Nat.eq_zero_or_pos Z with h0 | h0
    · rw [h0, zero_mul] at hZe; omega
    · exact h0
  have hX' : Nat.gcd m X.natAbs = 7 := by
    rw [Nat.gcd_comm]; have := hX; rw [Int.gcd_comm, igcd, Nat.gcd_comm] at this; exact this
  have h7m : 7 ∣ m := hX' ▸ Nat.gcd_dvd_left m X.natAbs
  have h7X : 7 ∣ X.natAbs := hX' ▸ Nat.gcd_dvd_right m X.natAbs
  have h7e : 7 ∣ e := Nat.dvd_gcd h7m (dvd_mul_of_dvd_right h7X _)
  have hele : e ≤ 7 * 1 ^ 2 := by
    have h1 : e ∣ 1 ^ 2 * Nat.gcd m X.natAbs := by
      rw [← Nat.gcd_mul_left]
      exact Nat.dvd_gcd (dvd_trans (Nat.gcd_dvd_left _ _) (dvd_mul_left _ _)) (Nat.gcd_dvd_right _ _)
    rw [hX'] at h1
    have h3 := Nat.le_of_dvd (by positivity) h1
    linarith
  have he7 : 7 ≤ e := Nat.le_of_dvd he0 h7e
  have hZR : (Z : ℝ) * e = m := by exact_mod_cast hZe
  have heR : (0 : ℝ) < e := by exact_mod_cast he0
  have hZle : (Z : ℝ) ≤ m / 7 := by
    rw [le_div_iff₀ (by norm_num)]
    have : (7 : ℝ) ≤ e := by exact_mod_cast he7
    have hZ0' : (0 : ℝ) ≤ Z := Nat.cast_nonneg Z
    have := mul_le_mul_of_nonneg_left this hZ0'
    linarith only [this, hZR]
  have hZa : 1 / (Z : ℝ) ≤ a := by
    have hZp : (0 : ℝ) < Z := by exact_mod_cast hZ0
    have h1 : 1 / (Z : ℝ) = e / m := by rw [← hZR]; field_simp
    rw [h1, hadef, div_le_div_iff₀ hmpos hM]
    have heq : (e : ℝ) ≤ 7 * ((1 : ℕ) : ℝ) ^ 2 := by exact_mod_cast hele
    have hqQ' : ((1 : ℕ) : ℝ) ≤ Qp := by exact_mod_cast hqQ
    have hq2 : ((1 : ℕ) : ℝ) ^ 2 ≤ (Qp : ℝ) ^ 2 := pow_le_pow_left₀ (by positivity) hqQ' 2
    push_cast at heq hq2
    have z1 : (e : ℝ) * M55 ≤ 7 * M55 := by nlinarith only [heq, hM]
    have z2 : 7 * M55 ≤ 7 * (Qp : ℝ) ^ 2 * m := by nlinarith only [hq2, hmR, hM]
    linarith only [z1, z2]
  -- g = 7 ⇒ 7 ∤ Z
  have h7Z : gN m x = 7 → ¬ 7 ∣ Z := by
    intro hg7 h7Z
    have h49 : 49 ∣ m := by rw [← hZe]; exact mul_dvd_mul h7Z h7e
    have h7x2 : 7 ∣ x ^ 2 := hg7 ▸ Nat.gcd_dvd_right m (x ^ 2)
    have h7x : 7 ∣ x := (Nat.Prime.dvd_of_dvd_pow (by norm_num) h7x2)
    have h49x : 49 ∣ x ^ 2 := by obtain ⟨y, hy⟩ := h7x; exact ⟨y ^ 2, by rw [hy]; ring⟩
    have := Nat.dvd_gcd h49 h49x
    rw [show Nat.gcd m (x ^ 2) = gN m x from rfl, hg7] at this
    omega
  obtain ⟨R, hR, hRc⟩ := exists_R_unit hm0 hg3 ⟨e, hZe.symm⟩ h7Z
  obtain ⟨l₀, n₀, hl₀, hn₀, hoff⟩ := small_line hZ0 hRc
  have hplat' : 7 * (26 / 1000 : ℝ) + 2 / ((m : ℝ) + 1) ≤ p - c := by
    have : 2 / ((m : ℝ) + 1) ≤ 14 / M55 := by
      rw [div_le_div_iff₀ (by linarith) hM]; linarith only [hmR]
    linarith
  obtain ⟨G, I, hI0, hIpos, hGs, hGb⟩ := ext_core hm hx1 hxm hg F X ((x : ℝ) ^ 3 / m) ((x : ℝ) ^ 3 / (m : ℝ) ^ 2)
    hF h7XZ k₀ hT hwin' (a₀ := 26 / 1000) (fun y => max 0 (1 - WeylTop.distInt y / (26 / 1000)))
    (fun y => le_max_left _ _) hΛs hFi hh hhw hc hcp hw1 hp1 harc' hplat' R hR l₀ n₀ hl₀ hn₀
  have hI : (w - p) * (lam55 : ℝ) ≤ I := by
    rcases le_or_gt w p with hwp | hwp
    · have : (w - p) * (lam55 : ℝ) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) hlam0
      linarith
    · have := mul_le_mul_of_nonneg_left hW (by linarith : (0 : ℝ) ≤ w - p)
      linarith
  -- the comparison functions
  set S7 : ℝ := Real.sqrt (M55 / 7) / (f * M55 - 1) with hS7
  have hS70 : 0 ≤ S7 := div_nonneg (Real.sqrt_nonneg _) (by linarith)
  set f2 : ℤ → ℝ := fun n => (1 - p) * (|coef w h n| * (cA a ^ 2 * Real.sqrt |(n : ℝ)|)) with hf2
  set f3 : ℤ → ℝ := fun l => w * (|coef p c l| * (cA a ^ 2 * Real.sqrt |(l : ℝ)|)) with hf3
  set K1 : ℤ × ℤ → ℝ := fun ij => |Pt p c ij.1| * |coef w h ij.2| * S7 with hK1
  set K2 : ℤ × ℤ → ℝ := fun ij => if ij.1 = 0 then f2 ij.2 else 0 with hK2
  set K3 : ℤ × ℤ → ℝ := fun ij => if ij.2 = 0 then f3 ij.1 else 0 with hK3
  set K4 : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then |coef w h ij.2| * |coef p c ij.1| *
      min (1 / Real.sqrt (rN Z R ij.1 ij.2)) (cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) else 0
    with hK4
  obtain ⟨sK4, hK4le⟩ := hS3 Z R hZ0 hRc hZa
  have hcA0 : 0 ≤ cA a := Real.rpow_nonneg (by positivity) _
  have hf20 : ∀ n, 0 ≤ f2 n := fun n => by simp only [hf2]; have : 0 ≤ 1 - p := by linarith
                                           positivity
  have hf30 : ∀ l, 0 ≤ f3 l := fun l => by simp only [hf3]; positivity
  have sK1 : Summable K1 := (summable_prod_abs (Pt p c) (coef w h) (Pt_summable hc (by linarith))
    (coef_summable hh)).mul_right S7
  have sf2 : Summable f2 := by
    have := ((sqrt_coef_summable (w := w) hh).mul_left (cA a ^ 2)).mul_left (1 - p)
    refine this.congr (fun n => ?_)
    simp only [hf2]; ring
  have sf3 : Summable f3 := by
    have := ((sqrt_coef_summable (w := p) hc).mul_left (cA a ^ 2)).mul_left w
    refine this.congr (fun n => ?_)
    simp only [hf3]; ring
  have sK2 : Summable K2 := axis1_summable sf2
  have sK3 : Summable K3 := axis2_summable sf3
  -- pointwise
  have hsq7 : ∀ r : ℕ, r ≤ Z → Real.sqrt r / T ≤ S7 := by
    intro r hr
    have h1 : Real.sqrt r ≤ Real.sqrt (m / 7) := Real.sqrt_le_sqrt (le_trans (by exact_mod_cast hr) hZle)
    have hTp : (0 : ℝ) < T := by exact_mod_cast hT
    exact (div_le_div_of_nonneg_right h1 hTp.le).trans (sqrtT_mono hmR hfM hfT)
  have hpt : ∀ ij : ℤ × ℤ, ‖G ij‖ ≤ K1 ij + K2 ij + K3 ij + K4 ij := by
    intro ij
    refine (hGb ij).trans ?_
    have hK10 : 0 ≤ K1 ij := by simp only [hK1]; positivity
    have hK20 : 0 ≤ K2 ij := by simp only [hK2]; split_ifs <;> [exact hf20 _; exact le_refl 0]
    have hK30 : 0 ≤ K3 ij := by simp only [hK3]; split_ifs <;> [exact hf30 _; exact le_refl 0]
    have hK40 : 0 ≤ K4 ij := by
      simp only [hK4]; split_ifs
      · exact mul_nonneg (by positivity) (le_min (by positivity) (by positivity))
      · exact le_refl 0
    split_ifs with hl
    · linarith
    rw [red_eq_rN m hm0 1 X R ij.1 ij.2]
    have hax : ij ≠ 0 := by rintro rfl; apply hl; simp
    exact mode_split hZ0 hRc hZa hw0 (by linarith) hT hsq7 ij (hoff ij hl) hax
  -- the sums
  have hre := re_le_of_hasSum hGs (((sK1.add sK2).add sK3).add sK4) hpt
  rw [Complex.ofReal_re] at hre
  rw [((sK1.add sK2).add sK3).tsum_add sK4, (sK1.add sK2).tsum_add sK3, sK1.tsum_add sK2] at hre
  -- Σ K1
  have hnP : Summable (fun n : ℤ => ‖|Pt p c n|‖) := by simpa using Pt_summable hc (by linarith : p ≤ 1)
  have hnW : Summable (fun n : ℤ => ‖|coef w h n|‖) := by simpa using coef_summable (w := w) hh
  have eK1 : ∑' ij, K1 ij = (∑' l, |Pt p c l|) * (∑' n, |coef w h n|) * S7 := by
    rw [tsum_prod_gen (fun n => |Pt p c n|) (fun n => |coef w h n|) hnP hnW, ← tsum_mul_right]
  have hPsum : ∑' l, |Pt p c l| ≤ 1 - p + uU p c := by
    rw [tsum_split0 _ (Pt_summable hc (by linarith))]
    rw [Pt_abs p c (by linarith), if_pos rfl]
    have e1 : ∑' l : ℤ, (if l = 0 then 0 else |Pt p c l|) = ∑' l : ℤ, (if l = 0 then 0 else |coef p c l|) := by
      apply tsum_congr; intro l; split_ifs with hl
      · rfl
      · rw [Pt_abs p c (by linarith), if_neg hl]
    rw [e1]
    have := u_le_uU (a := p) hc
    linarith
  have hWsum : ∑' n, |coef w h n| ≤ w + uU w h := by
    rw [tsum_split_y hh hw0]
    have := u_le_uU (a := w) hh
    linarith
  have hP0 : 0 ≤ ∑' l, |Pt p c l| := tsum_nonneg (fun _ => abs_nonneg _)
  have hW0 : 0 ≤ ∑' n, |coef w h n| := tsum_nonneg (fun _ => abs_nonneg _)
  have hK1b : ∑' ij, K1 ij ≤ (1 - p + uU p c) * (w + uU w h) * S7 := by
    rw [eK1]
    apply mul_le_mul_of_nonneg_right _ hS70
    exact mul_le_mul hPsum hWsum hW0 (by linarith [hP0])
  -- Σ K2, Σ K3
  have hsq_eq : ∀ (g : ℤ → ℝ), Summable (fun n : ℤ => Real.sqrt |(n : ℝ)| * |g n|) →
      ∑' n : ℤ, Real.sqrt |(n : ℝ)| * |g n| = ∑' n : ℤ, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |g n|) := by
    intro g _
    apply tsum_congr; intro n; split_ifs with hn
    · rw [hn]; simp
    · rfl
  have hK2b : ∑' ij, K2 ij ≤ (1 - p) * (cA a ^ 2 * u1U w h) := by
    rw [axis1_tsum f2]
    have e : ∑' n, f2 n = (1 - p) * (cA a ^ 2 * ∑' n : ℤ, Real.sqrt |(n : ℝ)| * |coef w h n|) := by
      rw [← tsum_mul_left, ← tsum_mul_left]
      apply tsum_congr; intro n; simp only [hf2]; ring
    rw [e, hsq_eq (coef w h) (sqrt_coef_summable hh)]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    exact mul_le_mul_of_nonneg_left (u1_le_u1U hh) (by positivity)
  have hK3b : ∑' ij, K3 ij ≤ w * (cA a ^ 2 * u1U p c) := by
    rw [axis2_tsum f3]
    have e : ∑' n, f3 n = w * (cA a ^ 2 * ∑' n : ℤ, Real.sqrt |(n : ℝ)| * |coef p c n|) := by
      rw [← tsum_mul_left, ← tsum_mul_left]
      apply tsum_congr; intro n; simp only [hf3]; ring
    rw [e, hsq_eq (coef p c) (sqrt_coef_summable hc)]
    apply mul_le_mul_of_nonneg_left _ hw0
    exact mul_le_mul_of_nonneg_left (u1_le_u1U hc) (by positivity)
  refine ⟨uU w h, u1U w h, uU p c, u1U p c, CU w h p c, b0U p c, b1U p c, uU_nonneg w h hh, u1U_nonneg w h hh,
    uU_nonneg p c hc, u1U_nonneg p c hc, CU_nonneg w h p c hh hc hp0 (by linarith), b0U_nonneg p c hc,
    b1U_nonneg p c hc, le_rfl, le_rfl, le_rfl, le_rfl, le_rfl, le_rfl, le_rfl, ?_⟩
  have hfinal : (w - p) * (lam55 : ℝ) ≤ cA a ^ 2 * (u1U w h * (1 - p) + u1U p c * w) +
      Real.sqrt (M55 / 7) * ((w + uU w h) * (1 - p + uU p c)) / (f * M55 - 1) +
      (2 * cA a * (CU w h p c + 2 * (b0U p c * u1U w h + b1U p c * uU w h)) + cU a * uU w h * uU p c +
        (cV a - cU a) * uU w h * (b2 p c + 2 * b0U p c)) := by
    have e1 : (1 - p + uU p c) * (w + uU w h) * S7 =
        Real.sqrt (M55 / 7) * ((w + uU w h) * (1 - p + uU p c)) / (f * M55 - 1) := by
      rw [hS7]; ring
    linarith only [hK1b, hK2b, hK3b, hK4le, hre, hI, e1]
  clear_value a
  subst hadef
  subst hQp1
  simp only [Nat.cast_one] at hfinal
  simp only [Err, Nat.cast_ofNat, Nat.cast_one]
  unfold cU at hfinal
  unfold cV cA at hfinal
  linarith only [hfinal]

end F12S.R8.S
