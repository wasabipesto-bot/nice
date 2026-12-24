import R9Defs

/-!
# Round 9, leg L4 (builder I): C2 `elim9`, C3 `zero9`, C4 `recover`, C7 `u0_coprime`, D1 `lemmaT`

Statements verbatim from `F12S/sketch/round9/R9Layer.lean`. Texts: two-lifts `PROOF.md` §3 ((9), "Zero in (9)",
`recover`, `u₀`); XII15 `PROOF.md` §9.3 Lemma T. Helpers carry the prefix `l4_`.
-/

namespace F12S.R9

open Real Finset F12S F12S.R8

/-! ## C2 -/

/-- C2 `elim9` (TL (9), `eliminate` in `Alias.lean`): `m ∣ r(Lx² + n)` and `t ≡ y·x³` give
`m ∣ r(L³t² + n³y²)` -/
theorem elim9 {m r : ℕ} {L x y t n : ℤ} (hdiv : (m : ℤ) ∣ r * (L * x ^ 2 + n))
    (ht : t ≡ y * x ^ 3 [ZMOD (m : ℤ)]) : (m : ℤ) ∣ r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2) := by
  obtain ⟨c, hc⟩ := hdiv
  obtain ⟨e, he⟩ := Int.ModEq.dvd ht
  refine ⟨y ^ 2 * (L ^ 2 * x ^ 4 - L * x ^ 2 * n + n ^ 2) * c - r * L ^ 3 * e * (t + y * x ^ 3), ?_⟩
  linear_combination (y ^ 2 * (L ^ 2 * x ^ 4 - L * x ^ 2 * n + n ^ 2)) * hc -
    ((r : ℤ) * L ^ 3 * (t + y * x ^ 3)) * he

/-! ## C3 -/

/-- `a·b² = c²` with `b ≠ 0` makes `a` a square -/
theorem l4_isSquare_of_mul_sq {a b c : ℤ} (hb : b ≠ 0) (h : a * b ^ 2 = c ^ 2) : IsSquare a := by
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
  have hq : (a : ℚ) = ((c : ℚ) / b) ^ 2 := by
    rw [div_pow, eq_div_iff (pow_ne_zero 2 hb')]
    exact_mod_cast h
  exact Rat.isSquare_intCast_iff.mp ⟨(c : ℚ) / b, by rw [hq]; ring⟩

/-- C3 `zero9` (TL "Zero in (9)"): with `L ≤ 2` the zero forces `L = 1`, `n = −c²`, `t = ±c³y` -/
theorem zero9 {L : ℕ} {n t y : ℤ} (hL : 1 ≤ L) (hL2 : L ≤ 2) -- (test 5: false for L = 4, n = −1, y = 8t)
    (hn : n ≠ 0) -- (test 4: false for n = 0, L = 1)
    (hcop : Int.gcd L n = 1) (hy : y ≠ 0) (h0 : (L : ℤ) ^ 3 * t ^ 2 + n ^ 3 * y ^ 2 = 0) :
    L = 1 ∧ ∃ c : ℕ, 1 ≤ c ∧ n = -((c : ℤ) ^ 2) ∧ (t = (c : ℤ) ^ 3 * y ∨ t = -((c : ℤ) ^ 3 * y)) := by
  have hy2 : 0 < y ^ 2 := by positivity
  have hn0 : n < 0 := by
    by_contra hc
    push_neg at hc
    have hnpos : 0 < n := lt_of_le_of_ne hc (Ne.symm hn)
    have h1 : 0 < n ^ 3 * y ^ 2 := by positivity
    have h2 : 0 ≤ (L : ℤ) ^ 3 * t ^ 2 := by positivity
    linarith
  obtain ⟨k, hk⟩ : ∃ k : ℕ, n = -(k : ℤ) := ⟨n.natAbs, by omega⟩
  have hk1 : 1 ≤ k := by omega
  subst hk
  have h1 : (k : ℤ) ^ 3 * y ^ 2 = (L : ℤ) ^ 3 * t ^ 2 := by linear_combination -h0
  have hky : (k : ℤ) * y ≠ 0 := mul_ne_zero (by exact_mod_cast (show k ≠ 0 by omega)) hy
  interval_cases L
  · simp only [Nat.cast_one, one_pow, one_mul] at h1
    refine ⟨rfl, ?_⟩
    obtain ⟨s, hs⟩ := l4_isSquare_of_mul_sq hky (show (k : ℤ) * ((k : ℤ) * y) ^ 2 = t ^ 2 by
      linear_combination h1)
    have hks : (k : ℤ) = ((s.natAbs : ℕ) : ℤ) ^ 2 := by
      rw [Int.natCast_natAbs, sq_abs, sq]; exact hs
    refine ⟨s.natAbs, ?_, by rw [hks], ?_⟩
    · by_contra h0'
      push_neg at h0'
      have : s.natAbs = 0 := by omega
      rw [this] at hks
      push_cast at hks
      omega
    · have ht2 : t ^ 2 = (((s.natAbs : ℕ) : ℤ) ^ 3 * y) ^ 2 := by
        rw [← h1, hks]; ring
      exact sq_eq_sq_iff_eq_or_eq_neg.mp ht2
  · exfalso
    push_cast at h1
    obtain ⟨s, hs⟩ := l4_isSquare_of_mul_sq hky (show (2 * (k : ℤ)) * ((k : ℤ) * y) ^ 2 = (4 * t) ^ 2 by
      linear_combination 2 * h1)
    obtain ⟨s', hs'⟩ := (Int.even_mul.mp (show Even (s * s) from ⟨k, by rw [← hs]; ring⟩)).elim id id
    have h4 : s * s = 4 * (s' * s') := by rw [hs']; ring
    have h2k : (2 : ℤ) ∣ (k : ℤ) := ⟨s' * s', by linarith⟩
    have h2k' : 2 ∣ k := by exact_mod_cast h2k
    have hc' : Nat.gcd 2 k = 1 := by
      rw [Int.gcd_eq_natAbs] at hcop
      simpa using hcop
    have := Nat.dvd_gcd (dvd_refl 2) h2k'
    rw [hc'] at this
    omega

/-! ## C4 -/

/-- C4 `recover` (TL §3, `recover` in `Alias.lean`): `m ∣ r(x² − Z²)` and `m ∣ y(x³ − Z³)` give
`m ∣ lcm(r, |y|)·(x − Z)` for a unit `x` -/
theorem recover {m r : ℕ} {x Z y : ℤ} (hco : IsCoprime x (m : ℤ)) (h1 : (m : ℤ) ∣ r * (x ^ 2 - Z ^ 2))
    (h2 : (m : ℤ) ∣ y * (x ^ 3 - Z ^ 3)) : (m : ℤ) ∣ (Nat.lcm r y.natAbs : ℤ) * (x - Z) := by
  have hr : (r : ℤ) ∣ (Nat.lcm r y.natAbs : ℤ) := Int.natCast_dvd_natCast.mpr (Nat.dvd_lcm_left _ _)
  have hy : y ∣ (Nat.lcm r y.natAbs : ℤ) :=
    Int.natAbs_dvd.mp (Int.natCast_dvd_natCast.mpr (Nat.dvd_lcm_right _ _))
  obtain ⟨a, ha⟩ := hr
  obtain ⟨c, hc⟩ := hy
  obtain ⟨p, hp⟩ := h1
  obtain ⟨q, hq⟩ := h2
  have h3 : (m : ℤ) ∣ (Nat.lcm r y.natAbs : ℤ) * (x - Z) * x ^ 2 :=
    ⟨c * q - Z * a * p, by
      linear_combination (x ^ 3 - Z ^ 3) * hc + c * hq - Z * (x ^ 2 - Z ^ 2) * ha - Z * a * hp⟩
  exact (hco.symm.pow_right (n := 2)).dvd_of_dvd_mul_right h3

/-! ## C7 -/

/-- C7 `u0_coprime`: the `u₀` of C6 is below `r` and coprime to it (`u₀ = 0` exactly when `r = 1`) -/
theorem u0_coprime {m : ℕ} (hm : 1 ≤ m) (R : ℤ) {L : ℕ} {n : ℤ} :
    let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    1 ≤ r ∧ u₀ < r ∧ Nat.Coprime u₀ r := by
  dsimp only
  unfold F12S.R6.rN
  generalize (L : ℤ) + n * R = A
  have hg0 : 0 < Int.gcd (m : ℤ) A :=
    Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast (show m ≠ 0 by omega))
  have hgm : Int.gcd (m : ℤ) A ∣ m := by
    have h : ((Int.gcd (m : ℤ) A : ℕ) : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_left ..
    exact_mod_cast h
  have hc0 : Int.gcd ((m : ℤ) / (Int.gcd (m : ℤ) A : ℤ)) (A / (Int.gcd (m : ℤ) A : ℤ)) = 1 :=
    Int.gcd_div_gcd_div_gcd hg0
  generalize Int.gcd (m : ℤ) A = g at hg0 hgm hc0 ⊢
  have hr1 : 1 ≤ m / g := Nat.div_pos (Nat.le_of_dvd (by omega) hgm) hg0
  have hrc : ((m / g : ℕ) : ℤ) = (m : ℤ) / (g : ℤ) := by push_cast [Int.natCast_div]; rfl
  have hrpos : (0 : ℤ) < ((m / g : ℕ) : ℤ) := by exact_mod_cast hr1
  have hnn : 0 ≤ (A / (g : ℤ)) % ((m / g : ℕ) : ℤ) := Int.emod_nonneg _ (ne_of_gt hrpos)
  have hlt : (A / (g : ℤ)) % ((m / g : ℕ) : ℤ) < ((m / g : ℕ) : ℤ) := Int.emod_lt_of_pos _ hrpos
  have hcast : ((((A / (g : ℤ)) % ((m / g : ℕ) : ℤ)).toNat : ℕ) : ℤ) = (A / (g : ℤ)) % ((m / g : ℕ) : ℤ) :=
    Int.toNat_of_nonneg hnn
  refine ⟨hr1, by omega, ?_⟩
  have hg : Int.gcd ((((A / (g : ℤ)) % ((m / g : ℕ) : ℤ)).toNat : ℕ) : ℤ) ((m / g : ℕ) : ℤ) = 1 := by
    rw [hcast, Int.gcd_emod, Int.gcd_comm, hrc]
    exact hc0
  rw [Int.gcd_natCast_natCast] at hg
  exact hg

/-! ## D1 -/

theorem l4_not_nodup_append {α : Type*} {l1 l2 : List α} {a : α} (h1 : a ∈ l1) (h2 : a ∈ l2) :
    ¬ (l1 ++ l2).Nodup := by
  intro h
  obtain ⟨_, _, hd⟩ := List.nodup_append.mp h
  exact hd a h1 a h2 rfl

theorem l4_bar {m : ℕ} (hm : 71 ≤ m) : 8 ≤ bar (m + 1 - 1) := by
  unfold bar cdiv; omega

/-- `x = 1`, low end: digit 0 of `1/m²` and of `−1/m³` are both `1` -/
theorem l4_J1 {m : ℕ} (hm : 71 ≤ m) : ¬ JGe (m + 1) 1 (bar (m + 1 - 1)) := by
  rintro ⟨v, hv, -, y, z, -, -, hyd, hzd, hnd⟩
  have hv1 : v ≠ 0 := by have := l4_bar hm; omega
  have hb : ((m + 1 : ℕ) : ℤ) ∣ ((m + 1 : ℕ) : ℤ) ^ v := dvd_pow_self _ hv1
  have hy : ((m : ℤ) + 1) ∣ (y : ℤ) * (m : ℤ) ^ 2 - 1 := by
    have h := hb.trans hyd
    push_cast at h
    ring_nf at h ⊢
    exact h
  have hz : ((m : ℤ) + 1) ∣ (z : ℤ) * (m : ℤ) ^ 3 + 1 := by
    have h := hb.trans hzd
    push_cast at h
    ring_nf at h ⊢
    exact h
  have hy1 : (y : ℤ) % ((m : ℤ) + 1) = 1 := by
    have hd : ((m : ℤ) + 1) ∣ (y : ℤ) - 1 := by
      have e : (y : ℤ) - 1 = ((y : ℤ) * (m : ℤ) ^ 2 - 1) - ((m : ℤ) + 1) * (y * ((m : ℤ) - 1)) := by
        ring
      rw [e]; exact dvd_sub hy (dvd_mul_right _ _)
    have h := (Int.modEq_iff_dvd.mpr hd : (1 : ℤ) ≡ y [ZMOD ((m : ℤ) + 1)])
    unfold Int.ModEq at h
    rw [← h, Int.emod_eq_of_lt (by norm_num) (by omega)]
  have hz1 : (z : ℤ) % ((m : ℤ) + 1) = 1 := by
    have hd : ((m : ℤ) + 1) ∣ (z : ℤ) - 1 := by
      have e : (z : ℤ) - 1 = ((m : ℤ) + 1) * (z * ((m : ℤ) ^ 2 - m + 1)) -
          ((z : ℤ) * (m : ℤ) ^ 3 + 1) := by
        ring
      rw [e]; exact dvd_sub (dvd_mul_right _ _) hz
    have h := (Int.modEq_iff_dvd.mpr hd : (1 : ℤ) ≡ z [ZMOD ((m : ℤ) + 1)])
    unfold Int.ModEq at h
    rw [← h, Int.emod_eq_of_lt (by norm_num) (by omega)]
  have hy1' : y % (m + 1) = 1 := by
    have : ((y % (m + 1) : ℕ) : ℤ) = 1 := by push_cast; exact hy1
    exact_mod_cast this
  have hz1' : z % (m + 1) = 1 := by
    have : ((z % (m + 1) : ℕ) : ℤ) = 1 := by push_cast; exact hz1
    exact_mod_cast this
  apply l4_not_nodup_append (a := 1) _ _ hnd
  · exact List.mem_map.mpr ⟨0, List.mem_range.mpr (by omega), by simp [Niceness.dig, hy1']⟩
  · exact List.mem_map.mpr ⟨0, List.mem_range.mpr (by omega), by simp [Niceness.dig, hz1']⟩

/-- `x = 1`, high end: square digit 2 and cube digit 3 are both `1` -/
theorem l4_K1 {m : ℕ} (hm : 71 ≤ m) : ¬ KGe (m + 1) 1 (bar (m + 1 - 1)) := by
  have h8 := l4_bar hm
  rintro (h | ⟨u, hu, -, h⟩)
  · omega
  unfold HighOK at h
  have e1 : m + 1 - 1 = m := by omega
  simp only [e1, one_pow] at h
  have hm2 : m * 71 ≤ m ^ 2 := by rw [sq]; exact Nat.mul_le_mul_left _ hm
  have hm3 : m ^ 2 * 71 ≤ m ^ 3 := by rw [pow_succ]; exact Nat.mul_le_mul_left _ hm
  have hl2 : lead0 (m + 1) 1 (m ^ 2) = 1 := by
    unfold lead0
    rw [if_neg (by intro h'; nlinarith), if_pos (by nlinarith)]
  have hl3 : lead0 (m + 1) 1 (m ^ 3) = 2 := by
    unfold lead0
    rw [if_neg (by intro h'; nlinarith [hm2, hm3]), if_neg (by intro h'; nlinarith [hm2, hm3])]
  have hf2 : fracDig (m + 1) 1 (m ^ 2) 2 = 1 := by
    unfold fracDig
    rw [Nat.div_eq_of_lt_le (k := 1) (by nlinarith) (by nlinarith)]
    exact Nat.mod_eq_of_lt (by omega)
  have hf3 : fracDig (m + 1) 1 (m ^ 3) 3 = 1 := by
    unfold fracDig
    rw [Nat.div_eq_of_lt_le (k := 1) (by nlinarith [hm2, hm3]) (by nlinarith [hm2, hm3])]
    exact Nat.mod_eq_of_lt (by omega)
  rw [hl2, hl3] at h
  apply l4_not_nodup_append (a := 1) _ _ h
  · exact List.mem_map.mpr ⟨2, List.Ico.mem.mpr ⟨by omega, by omega⟩, hf2⟩
  · exact List.mem_map.mpr ⟨3, List.Ico.mem.mpr ⟨by omega, by omega⟩, hf3⟩

/-- `x = m − 1`, low end: digits 0 and 1 of `x²/m²` are both `4` (`x²/m² ≡ 4 + 4b mod b²`) -/
theorem l4_Jm {m : ℕ} (hm : 71 ≤ m) : ¬ JGe (m + 1) (m - 1) (bar (m + 1 - 1)) := by
  obtain ⟨q, rfl⟩ : ∃ q, m = q + 2 := ⟨m - 2, by omega⟩
  rw [show q + 2 + 1 = q + 3 by omega, show q + 2 - 1 = q + 1 by omega]
  rintro ⟨v, hv, -, y, z, -, -, hyd, -, hnd⟩
  have hv2 : 2 ≤ v := by unfold bar cdiv at hv; omega
  have hb : ((q + 3 : ℕ) : ℤ) ^ 2 ∣ ((q + 3 : ℕ) : ℤ) ^ v := pow_dvd_pow _ hv2
  have hy : ((q : ℤ) + 3) ^ 2 ∣ (y : ℤ) * ((q : ℤ) + 2) ^ 2 - ((q : ℤ) + 1) ^ 2 := by
    have h := hb.trans hyd
    push_cast at h
    ring_nf at h ⊢
    exact h
  have hd : ((q : ℤ) + 3) ^ 2 ∣ ((y : ℤ) - 4 - 4 * ((q : ℤ) + 3)) * (1 - 2 * ((q : ℤ) + 3)) := by
    have e : ((y : ℤ) - 4 - 4 * ((q : ℤ) + 3)) * (1 - 2 * ((q : ℤ) + 3)) =
        ((y : ℤ) * ((q : ℤ) + 2) ^ 2 - ((q : ℤ) + 1) ^ 2) - ((q : ℤ) + 3) ^ 2 * ((y : ℤ) - 9) := by
      ring
    rw [e]; exact dvd_sub hy (dvd_mul_right _ _)
  have hcop : IsCoprime (((q : ℤ) + 3) ^ 2) (1 - 2 * ((q : ℤ) + 3)) := ⟨4, 1 + 2 * ((q : ℤ) + 3), by ring⟩
  have hd' := hcop.dvd_of_dvd_mul_right hd
  have hmod : (y : ℤ) % (((q : ℤ) + 3) ^ 2) = 4 + 4 * ((q : ℤ) + 3) := by
    have h := (Int.modEq_iff_dvd.mpr (show ((q : ℤ) + 3) ^ 2 ∣ (y : ℤ) - (4 + 4 * ((q : ℤ) + 3)) by
      rw [show (y : ℤ) - (4 + 4 * ((q : ℤ) + 3)) = (y : ℤ) - 4 - 4 * ((q : ℤ) + 3) by ring]; exact hd') :
      (4 + 4 * ((q : ℤ) + 3)) ≡ y [ZMOD ((q : ℤ) + 3) ^ 2])
    unfold Int.ModEq at h
    rw [← h, Int.emod_eq_of_lt (by omega) (by nlinarith)]
  have hmodN : y % ((q + 3) * (q + 3)) = 4 + 4 * (q + 3) := by
    have : ((y % ((q + 3) * (q + 3)) : ℕ) : ℤ) = ((4 + 4 * (q + 3) : ℕ) : ℤ) := by
      push_cast; rw [← sq]; exact hmod
    exact_mod_cast this
  have hd0 : Niceness.dig (q + 3) y 0 = 4 := by
    simp only [Niceness.dig, pow_zero, Nat.div_one]
    rw [← Nat.mod_mul_right_mod y (q + 3) (q + 3), hmodN,
      show 4 + 4 * (q + 3) = 4 + (q + 3) * 4 by ring,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  have hd1 : Niceness.dig (q + 3) y 1 = 4 := by
    simp only [Niceness.dig, pow_one]
    rw [← Nat.mod_mul_right_div_self y (q + 3) (q + 3), hmodN]
    exact Nat.div_eq_of_lt_le (by omega) (by omega)
  obtain ⟨hs, -, -⟩ := List.nodup_append.mp hnd
  have := List.inj_on_of_nodup_map hs (List.mem_range.mpr (show 0 < v by omega))
    (List.mem_range.mpr (show 1 < v by omega)) (by rw [hd0, hd1])
  omega

/-- `x = m − 1`, high end: square digit 1 and cube digit 1 are both `m − 2` -/
theorem l4_Km {m : ℕ} (hm : 71 ≤ m) : ¬ KGe (m + 1) (m - 1) (bar (m + 1 - 1)) := by
  have h8 := l4_bar hm
  obtain ⟨q, rfl⟩ : ∃ q, m = q + 2 := ⟨m - 2, by omega⟩
  rintro (h | ⟨u, hu, -, h⟩)
  · omega
  unfold HighOK at h
  have e1 : q + 2 + 1 - 1 = q + 2 := by omega
  have e2 : q + 2 - 1 = q + 1 := by omega
  have e3 : q + 2 + 1 = q + 3 := by omega
  simp only [e1, e2, e3] at h
  have hq : 69 ≤ q := by omega
  have hl2 : lead0 (q + 3) ((q + 1) ^ 2) ((q + 2) ^ 2) = 0 := by
    unfold lead0
    rw [if_pos (by nlinarith)]
  have hl3 : lead0 (q + 3) ((q + 1) ^ 3) ((q + 2) ^ 3) = 0 := by
    unfold lead0
    have h3 : (q + 2) ^ 3 ≤ (q + 3) * (q + 1) ^ 3 := by
      have : (q + 2) ^ 3 ≤ (q + 2) * (q + 1) ^ 2 * 2 := by
        rw [pow_succ]; nlinarith
      nlinarith
    rw [if_pos h3]
  have hf2 : fracDig (q + 3) ((q + 1) ^ 2) ((q + 2) ^ 2) 1 = q := by
    unfold fracDig
    rw [pow_one, Nat.div_eq_of_lt_le (k := q) (by nlinarith) (by nlinarith)]
    exact Nat.mod_eq_of_lt (by omega)
  have hf3 : fracDig (q + 3) ((q + 1) ^ 3) ((q + 2) ^ 3) 1 = q := by
    unfold fracDig
    have lo : q * (q + 2) ^ 3 ≤ (q + 3) ^ 1 * (q + 1) ^ 3 := by
      have e : (q + 3) ^ 1 * (q + 1) ^ 3 = q * (q + 2) ^ 3 + (2 * q + 3) := by ring
      omega
    have hi : (q + 3) ^ 1 * (q + 1) ^ 3 < (q + 1) * (q + 2) ^ 3 := by
      have e : (q + 1) * (q + 2) ^ 3 = q * (q + 2) ^ 3 + (q + 2) ^ 3 := by ring
      have e' : (q + 3) ^ 1 * (q + 1) ^ 3 = q * (q + 2) ^ 3 + (2 * q + 3) := by ring
      have e4 : (q + 2) ^ 3 = q ^ 3 + 6 * q ^ 2 + 12 * q + 8 := by ring
      have : 2 * q + 3 < (q + 2) ^ 3 := by omega
      omega
    rw [Nat.div_eq_of_lt_le (k := q) lo hi]
    exact Nat.mod_eq_of_lt (by omega)
  rw [hl2, hl3] at h
  apply l4_not_nodup_append (a := q) _ _ h
  · exact List.mem_map.mpr ⟨1, List.Ico.mem.mpr ⟨by omega, by omega⟩, hf2⟩
  · exact List.mem_map.mpr ⟨1, List.Ico.mem.mpr ⟨by omega, by omega⟩, hf3⟩

/-- D1 `lemmaT` (XII15 Lemma T): the digits `1` and `m − 1` are not long for `m ≥ 71` -/
theorem lemmaT {m : ℕ} (hm : 71 ≤ m) : ¬ Long (m + 1) 1 ∧ ¬ Long (m + 1) (m - 1) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · unfold Long at h
    exact h.elim (l4_J1 hm) (l4_K1 hm)
  · unfold Long at h
    exact h.elim (l4_Jm hm) (l4_Km hm)

end F12S.R9
