import R11O1Class
import R10O2CaseI
import R10O3Num

/-!
# Round 11, leg L14, part a (`R11O2a`): the cube averages `U(jP)` in case I for `m = 8P`, and the median subcase

Text: `contrib/lumen/eight-bridge/PROOF.md` (EB) §§1, 1.2. Case I: `qX = 4PA + τ`, `q` odd `≤ 15`, `A` odd,
`gcd(A, q) = 1`, `τ` odd, `|τ| ≤ 300`, `X = x³`, `x` odd. For `h = jP`, `1 ≤ j ≤ 15`: `r = 8/gcd(8, j)`,
`p = j/gcd(8, j)`.
* `l14_U_inact`: `|U(jP)| ≤ 10⁻⁷` for the inactive `j` (`j = 8`, or `q ∤ p`): `θ ≥ 1/(2q) − 10⁻³ ≥ 1/31`
  (XII5 Lemma 8 (ii); EB: "the inactive j have θ > .03", "each inactive |U| is < 10⁻⁸").
* `l14_U_act`: for the active `j` (`j ≠ 8`, `q ∣ p`), the Gauss expansion of XII5 Lemma 7 (round 10's `x3_U_le`):
  `|U(jP)| ≤ r^{−1/2}·Σ_{t<r} D_T(φ_t)`, the `φ_t` are `k/r + δ` with `δ = jτ/(8qm)`; the nearest one costs
  `D_T(δ) ≤ min(1, (68.1q/(j|τ|))²)` and the other `r − 1` together `≤ 10⁻⁹`. With `r^{−1/2} ≤ c_r`,
  `(c₂, c₄, c₈) = (.708, .501, .354)` (EB's table constants).
* `l14_Q_small`: the median subcase `|s|ₘ < 100` (EB: "at most six runs since 100T/m < 4", "frequency distance
  ≥ .12"): `|Q(jP)| ≤ 1/1000` for `j ≢ 0 (mod 8)` (port of round 10's `o2_Q_small`).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness WeylTop

/-! ## 1. The residue facts of `j` -/

lemma l14_jfacts (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) :
    1 ≤ 8 / Nat.gcd 8 j ∧ 8 / Nat.gcd 8 j ≤ 8 ∧
    (j ≠ 8 → (8 / Nat.gcd 8 j = 2 ∨ 8 / Nat.gcd 8 j = 4 ∨ 8 / Nat.gcd 8 j = 8)) ∧
    (j = 8 → 8 / Nat.gcd 8 j = 1 ∧ j / Nat.gcd 8 j = 1) ∧ j / Nat.gcd 8 j ∣ j ∧ j / Nat.gcd 8 j ≤ 15 ∧
    (j ≠ 8 → (j / Nat.gcd 8 j) % 2 = 1) ∧ Nat.gcd 8 j * (8 / Nat.gcd 8 j) = 8 ∧
    Nat.gcd 8 j * (j / Nat.gcd 8 j) = j := by
  interval_cases j <;> decide

lemma l14_cop (x : ℕ) (hod : ¬ Even x) (j : ℕ) : Nat.gcd (8 / Nat.gcd 8 j) (x ^ 3) = 1 := by
  have h2 : Nat.Coprime 2 (x ^ 3) := Nat.coprime_two_left.mpr (Odd.pow (Nat.not_even_iff_odd.mp hod))
  have h8 : Nat.Coprime 8 (x ^ 3) := by
    have := Nat.Coprime.pow_left 3 h2
    simpa using this
  exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 8 j)) h8

/-- XII5 Lemma 8 (ii) at `h = jP`, `m = 8P` -/
lemma l14_U_L3 {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T) (k₀ : ℤ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) :
    0 < |((j / Nat.gcd 8 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
        (if (8 / Nat.gcd 8 j) % 2 = 0 then 1 / 2 else 0 : ℝ) -
        round (((j / Nat.gcd 8 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
        (if (8 / Nat.gcd 8 j) % 2 = 0 then 1 / 2 else 0 : ℝ))| →
      ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ ((8 / Nat.gcd 8 j : ℕ) : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 *
        Real.sin (π * |((j / Nat.gcd 8 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
        (if (8 / Nat.gcd 8 j) % 2 = 0 then 1 / 2 else 0 : ℝ) -
        round (((j / Nat.gcd 8 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
        (if (8 / Nat.gcd 8 j) % 2 = 0 then 1 / 2 else 0 : ℝ))|) ^ 2) := by
  have hP0 := hP.pos
  have hg : Nat.gcd (8 * P) (j * P) = Nat.gcd 8 j * P := Nat.gcd_mul_right 8 P j
  have hℓ : 8 * P / Nat.gcd (8 * P) (j * P) = 8 / Nat.gcd 8 j := by rw [hg, Nat.mul_div_mul_right _ _ hP0]
  have hp : j * P / Nat.gcd (8 * P) (j * P) = j / Nat.gcd 8 j := by rw [hg, Nat.mul_div_mul_right _ _ hP0]
  have he : Nat.gcd (8 * P / Nat.gcd (8 * P) (j * P)) (x ^ 3) = 1 := by rw [hℓ]; exact l14_cop x hod j
  have hh1 : 1 ≤ j * P := Nat.one_le_iff_ne_zero.mpr (by positivity)
  have hh2 : j * P ≤ 2 * (8 * P) - 1 := by
    have : j * P ≤ 15 * P := Nat.mul_le_mul_right P hj15
    omega
  intro hθ
  exact o1_L3 (m := 8 * P) (by omega) hx1 hT k₀ hh1 hh2 (p := j / Nat.gcd 8 j) (e₀ := 1)
    (r := 8 / Nat.gcd 8 j) hp.symm he.symm (by rw [Nat.div_one, hℓ]) hθ

/-! ## 2. The inactive frequencies -/

/-- `|V − round V| ≥ 1/31` for `V = K/(2q) + δ`, `K ∉ 2qℤ`, `q ≤ 15`, `|δ| ≤ 1/1000` -/
lemma l14_dist (K : ℤ) (q : ℕ) (hq1 : 1 ≤ q) (hq15 : q ≤ 15) (δ V : ℝ) (hV : V = K / (2 * q) + δ)
    (hδ : |δ| ≤ 1 / 1000) (hK : ∀ N : ℤ, K ≠ 2 * q * N) : 1 / 31 ≤ |V - round V| := by
  set N := round V
  have hne : K - 2 * q * N ≠ 0 := fun h => hK N (by linarith)
  have h1 : (1 : ℝ) ≤ |((K - 2 * q * N : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs hne
  have hq : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hq15' : (q : ℝ) ≤ 15 := by exact_mod_cast hq15
  have e : V - N = ((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ := by
    rw [hV]; push_cast; field_simp; ring
  rw [e]
  have h2 : 1 / (2 * q) ≤ |((K - 2 * q * N : ℤ) : ℝ) / (2 * q)| := by
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 * q)]
    exact div_le_div_of_nonneg_right h1 (by positivity)
  have h3 : (1 : ℝ) / 30 ≤ 1 / (2 * q) := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
  have h4 : |((K - 2 * q * N : ℤ) : ℝ) / (2 * q)| ≤ |((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ| + |δ| := by
    calc |((K - 2 * q * N : ℤ) : ℝ) / (2 * q)| = |(((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ) + (-δ)| := by
          ring_nf
      _ ≤ |((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ| + |-δ| := abs_add_le _ _
      _ = _ := by rw [abs_neg]
  linarith

/-- `|U(jP)| ≤ 10⁻⁷` at `j = 8` and at `q ∤ p` (EB §1: the inactive `j`) -/
lemma l14_U_inact {P x T q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x)
    (hod : ¬ Even x) (hT : 500000 ≤ T) (k₀ : ℤ) (hq : Odd q) (hq15 : q ≤ 15) (hA : Odd A)
    (hco : Int.gcd A q = 1) (hτ1 : |τ| ≤ 300) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) (hact : j = 8 ∨ ¬ q ∣ j / Nat.gcd 8 j) :
    ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ 1 / 10000000 := by
  have L3 := l14_U_L3 (T := T) hP hx1 hod (by omega) k₀ j hj1 hj15
  obtain ⟨hr1, hr8, h248, h8, hpj, hp15, hpodd, -, -⟩ := l14_jfacts j hj1 hj15
  set r := 8 / Nat.gcd 8 j with hrdef
  set p := j / Nat.gcd 8 j with hpdef
  have hq1 : 1 ≤ q := by obtain ⟨k, hk⟩ := hq; omega
  have hqR : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hX : (x : ℝ) ^ 3 = (4 * P * A + τ) / q := by
    have := congrArg (fun z : ℤ => (z : ℝ)) hrel
    push_cast at this
    field_simp
    linarith
  have hτR : |(τ : ℝ)| ≤ 300 := by exact_mod_cast hτ1
  have hpR : (p : ℝ) ≤ 15 := by exact_mod_cast hp15
  have hδ : ∀ c : ℝ, 0 ≤ c → c ≤ 15 → |c * τ / (8 * P * q)| ≤ 1 / 1000 := by
    intro c hc0 hc15
    rw [abs_div, abs_mul, abs_of_nonneg hc0, abs_of_pos (by positivity : (0 : ℝ) < 8 * P * q),
      div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 1 ≤ (q : ℝ) := by exact_mod_cast hq1
    nlinarith [abs_nonneg (τ : ℝ)]
  have hθ : 1 / 31 ≤ |(p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
      (if r % 2 = 0 then 1 / 2 else 0 : ℝ) -
      round ((p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))| := by
    by_cases hj : j = 8
    · obtain ⟨hr, hp⟩ := h8 hj
      rw [hr, hp]
      refine l14_dist A q hq1 hq15 ((1 : ℝ) * τ / (8 * P * q)) _ ?_ (hδ 1 (by norm_num) (by norm_num)) ?_
      · rw [if_neg (by norm_num), hX]; push_cast; field_simp; ring
      · intro N hN
        have h2 : (2 : ℤ) ∣ A := ⟨q * N, by rw [hN]; ring⟩
        exact (Int.not_even_iff_odd.mpr hA) (even_iff_two_dvd.mpr h2)
    · have hqj := hact.resolve_left hj
      have hre : r % 2 = 0 := by rcases h248 hj with h | h | h <;> rw [h]
      rw [if_pos hre]
      refine l14_dist (p * A + q) q hq1 hq15 ((p : ℝ) * τ / (8 * P * q)) _ ?_ (hδ p (by positivity) hpR) ?_
      · rw [hX]; push_cast; field_simp; ring
      · intro N hN
        have hqp : (q : ℤ) ∣ p * A := ⟨2 * N - 1, by linarith⟩
        have hcop : IsCoprime (q : ℤ) A := by
          rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]; exact_mod_cast hco
        have hqp' : (q : ℤ) ∣ p := hcop.dvd_of_dvd_mul_right hqp
        exact hqj (Int.natCast_dvd_natCast.mp hqp')
  have hθ1 := abs_sub_round ((p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
      (if r % 2 = 0 then 1 / 2 else 0 : ℝ))
  set θ := |(p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) +
      (if r % 2 = 0 then 1 / 2 else 0 : ℝ) -
      round ((p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))|
    with hθdef
  have hU := L3 (by linarith)
  have hs : 2 / 31 ≤ Real.sin (π * θ) := by
    have := Real.mul_le_sin (x := π * θ) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    have e : 2 / π * (π * θ) = 2 * θ := by field_simp
    linarith
  have hrr : ((r : ℕ) : ℝ) ^ (3 / 2 : ℝ) ≤ 64 := by
    have h1 : (1 : ℝ) ≤ r := by exact_mod_cast hr1
    have h8' : (r : ℝ) ≤ 8 := by exact_mod_cast hr8
    calc ((r : ℕ) : ℝ) ^ (3 / 2 : ℝ) ≤ ((r : ℕ) : ℝ) ^ (2 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le h1 (by norm_num)
      _ = ((r : ℕ) : ℝ) ^ 2 := by rw [Real.rpow_two]
      _ ≤ 64 := by nlinarith
  have hTr : (500000 : ℝ) ≤ T := by exact_mod_cast hT
  refine hU.trans ?_
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  have hs2 : (2 / 31 : ℝ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by norm_num) hs 2
  have hT2 : (250000000000 : ℝ) ≤ (T : ℝ) ^ 2 := by nlinarith
  nlinarith [mul_le_mul hT2 hs2 (by norm_num) (by positivity)]

/-! ## 3. The active frequencies: the Gauss expansion -/

/-- the `r` Fejér terms of the expansion: one at `δ`, the others at distance `≥ 1/9` from `ℤ` -/
lemma l14_sumDT (T : ℕ) (hT : 500000 ≤ T) (r : ℕ) (hr1 : 1 ≤ r) (hr8 : r ≤ 8) (c : ℤ) (δ : ℝ)
    (hδ : |δ| ≤ 1 / 10000) (M : ℝ) (hM : DT T δ ≤ M) :
    ∑ t ∈ range r, DT T (((c + t : ℤ) : ℝ) / r + δ) ≤ M + 1 / 1000000000 := by
  have hr0 : (0 : ℤ) < r := by exact_mod_cast (show 0 < r by omega)
  have hrR : (0 : ℝ) < r := by exact_mod_cast (show 0 < r by omega)
  set t₀ : ℕ := ((-c) % (r : ℤ)).toNat with ht₀
  have ht₀v : (t₀ : ℤ) = (-c) % (r : ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ hr0.ne')
  have ht₀r : t₀ < r := by
    have := Int.emod_lt_of_pos (-c) hr0
    omega
  have hmem : t₀ ∈ range r := mem_range.mpr ht₀r
  rw [← Finset.add_sum_erase _ _ hmem]
  -- the term at `t₀`
  have hdiv0 : (r : ℤ) ∣ c + t₀ := by
    rw [ht₀v]
    refine ⟨-((-c) / (r : ℤ)), ?_⟩
    have := Int.emod_def (-c) (r : ℤ)
    linarith
  obtain ⟨k, hk⟩ := hdiv0
  have hterm0 : DT T (((c + t₀ : ℤ) : ℝ) / r + δ) = DT T δ := by
    rw [hk, show (((r : ℤ) * k : ℤ) : ℝ) / r = (k : ℝ) by push_cast; exact mul_div_cancel_left₀ _ hrR.ne',
      o3_DT_periodic]
  -- the other terms
  have hTR : (500000 : ℝ) ≤ T := by exact_mod_cast hT
  have hsin9 : 2 / 9 ≤ Real.sin (π * (1 / 9)) := by
    have := Real.mul_le_sin (x := π * (1 / 9)) (by positivity) (by nlinarith [Real.pi_pos])
    have e : 2 / π * (π * (1 / 9)) = 2 / 9 := by field_simp
    linarith
  have hother : ∀ t ∈ (range r).erase t₀, DT T (((c + t : ℤ) : ℝ) / r + δ) ≤ 1 / 10000000000 := by
    intro t ht
    rw [Finset.mem_erase, mem_range] at ht
    have hnd : ∀ N : ℤ, c + t - r * N ≠ 0 := by
      intro N hN
      apply ht.1
      have h1 : (r : ℤ) ∣ (t : ℤ) - t₀ := ⟨N - k, by linarith⟩
      have h2 : |(t : ℤ) - t₀| < r := by
        rw [abs_lt]; constructor <;> omega
      have := Int.eq_zero_of_abs_lt_dvd h1 h2
      omega
    set z : ℝ := ((c + t : ℤ) : ℝ) / r + δ with hz
    have hd : 1 / 9 ≤ |z - round z| := by
      set N := round z
      have h1 : (1 : ℝ) ≤ |((c + t - r * N : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs (hnd N)
      have e : z - N = ((c + t - r * N : ℤ) : ℝ) / r + δ := by
        rw [hz]; push_cast; field_simp; ring
      have hr8R : (r : ℝ) ≤ 8 := by exact_mod_cast hr8
      have h2 : 1 / 8 ≤ |((c + t - r * N : ℤ) : ℝ) / r| := by
        rw [abs_div, abs_of_pos hrR, le_div_iff₀ hrR]; nlinarith
      have h3 := abs_sub_abs_le_abs_sub (((c + t - r * N : ℤ) : ℝ) / r) (-δ)
      rw [abs_neg, sub_neg_eq_add] at h3
      rw [e]; linarith
    refine (o2_DT_far T (by omega) z (1 / 9) (by norm_num) (by norm_num) hd).trans ?_
    have h1 : (2 / 9 * T : ℝ) ≤ T * Real.sin (π * (1 / 9)) := by nlinarith
    have h2 := pow_le_pow_left₀ (by positivity) h1 2
    have h3 : (10000000000 : ℝ) ≤ (T * Real.sin (π * (1 / 9))) ^ 2 := by nlinarith
    calc 1 / ((T : ℝ) * Real.sin (π * (1 / 9))) ^ 2 ≤ 1 / 10000000000 :=
          one_div_le_one_div_of_le (by norm_num) h3
      _ = 1 / 10000000000 := rfl
  have hcard : ((range r).erase t₀).card ≤ 8 := by
    rw [Finset.card_erase_of_mem hmem, card_range]; omega
  have hsum : ∑ t ∈ (range r).erase t₀, DT T (((c + t : ℤ) : ℝ) / r + δ) ≤ 8 * (1 / 10000000000) := by
    calc _ ≤ ((range r).erase t₀).card • (1 / 10000000000 : ℝ) := Finset.sum_le_card_nsmul _ _ _ hother
      _ = (((range r).erase t₀).card : ℝ) * (1 / 10000000000) := nsmul_eq_mul _ _
      _ ≤ 8 * (1 / 10000000000) := by
          apply mul_le_mul_of_nonneg_right _ (by norm_num); exact_mod_cast hcard
  rw [hterm0]
  linarith

/-- the phases of the expansion -/
lemma l14_phi (P q A X τ p' t c g r : ℝ) (hP : P ≠ 0) (hq : q ≠ 0) (hr : r ≠ 0) (hgr : g * r = 8)
    (hX : q * X = 4 * P * A + τ) (hc : 2 * c = p' * A + 1) :
    (g * q * p') * P * X / (8 * P) ^ 2 + 1 / 2 / r + t / r = (c + t) / r + (g * q * p') * τ / (64 * P * q) := by
  have hg : g = 8 / r := by field_simp; linarith
  have hX' : X = (4 * P * A + τ) / q := by field_simp; linarith
  have hc' : c = (p' * A + 1) / 2 := by linarith
  subst hg hX' hc'
  field_simp
  ring

/-- the table constants: `r^{−1/2} ≤ c_r` -/
noncomputable def l14_cr (j : ℕ) : ℝ := if j % 2 = 1 then 354 / 1000 else if j % 4 = 2 then 501 / 1000 else 708 / 1000

lemma l14_cr_le (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) (hj8 : j ≠ 8) :
    1 / √((8 / Nat.gcd 8 j : ℕ) : ℝ) ≤ l14_cr j := by
  have hc : (j % 2 = 1 ∧ 8 / Nat.gcd 8 j = 8) ∨ (j % 4 = 2 ∧ 8 / Nat.gcd 8 j = 4) ∨
      (j % 4 = 0 ∧ 8 / Nat.gcd 8 j = 2) := by
    interval_cases j <;> first | exact absurd rfl hj8 | decide
  unfold l14_cr
  rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [if_pos h1, h2]
    have : (2828 / 1000 : ℝ) ≤ √((8 : ℕ) : ℝ) := by
      rw [show (2828 / 1000 : ℝ) = √((2828 / 1000) ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt (by norm_num)
    rw [div_le_iff₀ (by positivity)]; nlinarith
  · rw [if_neg (by omega), if_pos h1, h2]
    have : √((4 : ℕ) : ℝ) = 2 := by
      rw [show ((4 : ℕ) : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [this]; norm_num
  · rw [if_neg (by omega), if_neg (by omega), h2]
    have : (14142 / 10000 : ℝ) ≤ √((2 : ℕ) : ℝ) := by
      rw [show (14142 / 10000 : ℝ) = √((14142 / 10000) ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt (by norm_num)
    rw [div_le_iff₀ (by positivity)]; nlinarith

/-- the decay of the nearest term: `D_T(jτ/(8qm)) ≤ min(1, (68.1q/(j|τ|))²)` -/
lemma l14_DT_delta {P T q j : ℕ} {τ : ℤ} (hP2 : 2000000 ≤ P) (hT : 500000 ≤ T)
    (hTb : 10 * (8 * P + 1) ≤ 267 * T) (hq1 : 1 ≤ q) (hq15 : q ≤ 15) (hj1 : 1 ≤ j) (hj15 : j ≤ 15)
    (hτ0 : τ ≠ 0) (hτ1 : |τ| ≤ 300) :
    DT T ((j : ℝ) * τ / (64 * P * q)) ≤ min 1 ((681 * q / (10 * j * |(τ : ℝ)|)) ^ 2) := by
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hqR : (1 : ℝ) ≤ q := by exact_mod_cast hq1
  have hq15R : (q : ℝ) ≤ 15 := by exact_mod_cast hq15
  have hjR : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have hj15R : (j : ℝ) ≤ 15 := by exact_mod_cast hj15
  have hτR : |(τ : ℝ)| ≤ 300 := by exact_mod_cast hτ1
  have hτ0R : (0 : ℝ) < |(τ : ℝ)| := abs_pos.mpr (by exact_mod_cast hτ0)
  have hτ1R : (1 : ℝ) ≤ |(τ : ℝ)| := by exact_mod_cast Int.one_le_abs hτ0
  have hTR : (500000 : ℝ) ≤ T := by exact_mod_cast hT
  have hTbR : (80 : ℝ) * P ≤ 267 * T := by
    have : ((10 * (8 * P + 1) : ℕ) : ℝ) ≤ ((267 * T : ℕ) : ℝ) := by exact_mod_cast hTb
    push_cast at this; linarith
  refine le_min (x4_DT_le_one T (by omega) _) ?_
  set y : ℝ := π * ((j : ℝ) * |(τ : ℝ)| / (64 * P * q)) with hy
  have hy0 : 0 < y := by positivity
  have hy1 : y ≤ 1 / 1000 := by
    rw [hy, mul_div_assoc', div_le_div_iff₀ (by positivity) (by norm_num)]
    have h4 := Real.pi_le_four
    have hjt : (j : ℝ) * |(τ : ℝ)| ≤ 4500 := by nlinarith [mul_le_mul hj15R hτR (abs_nonneg _) (by norm_num)]
    have hpjt : π * ((j : ℝ) * |(τ : ℝ)|) ≤ 4 * 4500 := mul_le_mul h4 hjt (by positivity) (by norm_num)
    have hPq : 64 * 2000000 * 1 ≤ 64 * (P : ℝ) * q := by nlinarith
    linarith
  have hs := o3_num_sin hy0 hy1
  have habs : Real.sin (π * ((j : ℝ) * τ / (64 * P * q))) ^ 2 = Real.sin y ^ 2 := by
    rcases le_or_gt 0 (τ : ℝ) with h | h
    · rw [hy, abs_of_nonneg h]
    · rw [hy, abs_of_neg h, show π * ((j : ℝ) * -(τ : ℝ) / (64 * P * q)) =
        -(π * ((j : ℝ) * τ / (64 * P * q))) by ring, Real.sin_neg, neg_sq]
  have hsy : 0 < Real.sin y := by nlinarith
  have hne : Real.sin (π * ((j : ℝ) * τ / (64 * P * q))) ≠ 0 := by
    intro h0; rw [h0] at habs; nlinarith
  refine (o3_DT_le T hne).trans ?_
  rw [habs]
  have hpi : (3141592 / 1000000 : ℝ) < π := by have := Real.pi_gt_d6; norm_num at this ⊢; linarith
  have hq0 : (q : ℝ) ≠ 0 := by positivity
  have hj0 : (j : ℝ) ≠ 0 := by positivity
  have hτne : |(τ : ℝ)| ≠ 0 := hτ0R.ne'
  have hP0 : (P : ℝ) ≠ 0 := by positivity
  set u : ℝ := (j : ℝ) * |(τ : ℝ)| / q with hudef
  have hu : 0 < u := by positivity
  have hTP : (80 : ℝ) / 267 ≤ T / P := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
  have eTy : (T : ℝ) * y = π * u * (T / P) / 64 := by rw [hy, hudef]; field_simp
  have h1 : 3141592 / 1000000 * u * (80 / 267) ≤ π * u * (T / P) :=
    mul_le_mul (mul_le_mul_of_nonneg_right hpi.le hu.le) hTP (by norm_num) (by positivity)
  have hTy : 10 * u / 681 * (100001 / 100000) ≤ (T : ℝ) * y := by rw [eTy]; linarith
  have hT0 : (0 : ℝ) ≤ T := by positivity
  have h2 := mul_le_mul_of_nonneg_left hs hT0
  have hkey : 10 * u / 681 ≤ (T : ℝ) * Real.sin y := by
    have e2 : (T : ℝ) * ((1 - 1 / 10 ^ 6) * y) = (1 - 1 / 10 ^ 6) * ((T : ℝ) * y) := by ring
    nlinarith
  have hK : 0 < 10 * u / 681 := by positivity
  have eK : 681 * (q : ℝ) / (10 * j * |(τ : ℝ)|) = 1 / (10 * u / 681) := by rw [hudef]; field_simp
  rw [eK, one_div_pow, one_div_le_one_div (mul_pos (by positivity) (pow_pos hsy 2)) (by positivity)]
  have hsq := pow_le_pow_left₀ hK.le hkey 2
  rw [mul_pow] at hsq
  linarith

/-- EB §1.2 for the active `j`: `|U(jP)| ≤ c_r·(min(1, (68.1q/(j|τ|))²) + 10⁻⁹)` -/
lemma l14_U_act {P x T q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x)
    (hod : ¬ Even x) (hT : 500000 ≤ T) (hTb : 10 * (8 * P + 1) ≤ 267 * T) (k₀ : ℤ) (hq : Odd q)
    (hq15 : q ≤ 15) (hA : Odd A) (hτ0 : τ ≠ 0) (hτ1 : |τ| ≤ 300)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) (hj8 : j ≠ 8) (hact : q ∣ j / Nat.gcd 8 j) :
    ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤
      l14_cr j * (min 1 ((681 * q / (10 * j * |(τ : ℝ)|)) ^ 2) + 1 / 1000000000) := by
  obtain ⟨hr1, hr8, h248, -, hpj, hp15, hpodd, hgr, hgp⟩ := l14_jfacts j hj1 hj15
  set g := Nat.gcd 8 j with hgdef
  set r := 8 / g with hrdef
  set p := j / g with hpdef
  have hP0 := hP.pos
  have hq1 : 1 ≤ q := by obtain ⟨k, hk⟩ := hq; omega
  have hre : r % 2 = 0 := by rcases h248 hj8 with h | h | h <;> rw [h]
  obtain ⟨p', hp'⟩ := hact
  -- `p'·A` is odd
  have hp'o : p' % 2 = 1 := by
    have := hpodd hj8
    rw [hp'] at this
    exact Nat.odd_iff.mp (Nat.odd_mul.mp (Nat.odd_iff.mpr this)).2
  obtain ⟨c, hc⟩ : ∃ c : ℤ, 2 * c = (p' : ℤ) * A + 1 := by
    obtain ⟨a, ha⟩ := hA
    obtain ⟨u, hu⟩ : ∃ u, p' = 2 * u + 1 := ⟨p' / 2, by omega⟩
    exact ⟨(2 * u + 1) * a + u + 1, by rw [ha, hu]; push_cast; ring⟩
  -- the Gauss expansion
  have hmR : ((8 * P : ℕ) : ℝ) ≠ 0 := by positivity
  have hrZ : Int.gcd ((p : ℤ) * (x : ℤ) ^ 3) (r : ℕ) = 1 := by
    have h1 : Nat.Coprime (p * x ^ 3) r := by
      have h2 : Nat.Coprime 2 (p * x ^ 3) := by
        apply Nat.coprime_two_left.mpr
        exact Odd.mul (Nat.odd_iff.mpr (hpodd hj8)) (Odd.pow (Nat.not_even_iff_odd.mp hod))
      rcases h248 hj8 with h | h | h <;> rw [h]
      · exact h2.symm
      · have := Nat.Coprime.pow_left 2 h2; simpa using this.symm
      · have := Nat.Coprime.pow_left 3 h2; simpa using this.symm
    have : Int.gcd (((p * x ^ 3 : ℕ) : ℤ)) ((r : ℕ) : ℤ) = Nat.gcd (p * x ^ 3) r := Int.gcd_natCast_natCast _ _
    rw [show ((p : ℤ) * (x : ℤ) ^ 3) = ((p * x ^ 3 : ℕ) : ℤ) by push_cast; ring, this]
    exact h1
  have hθ : (((p : ℤ) * (x : ℤ) ^ 3 : ℤ) : ℝ) / ((r : ℕ) : ℝ) =
      (((j * P : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / ((8 * P : ℕ) : ℝ) := by
    have hgr' : (g : ℝ) * r = 8 := by exact_mod_cast hgr
    have hgp' : (g : ℝ) * p = j := by exact_mod_cast hgp
    have hr0 : (r : ℝ) ≠ 0 := by exact_mod_cast (show r ≠ 0 by omega)
    have hg0 : (g : ℝ) ≠ 0 := by intro h; rw [h, zero_mul] at hgr'; norm_num at hgr'
    have hP0' : (P : ℝ) ≠ 0 := by positivity
    push_cast
    rw [← hgp', ← hgr']
    field_simp
  have hU := x3_U_le (m := 8 * P) (x := x) (T := T) (by omega) hmR k₀ ((j * P : ℕ) : ℤ)
    (by omega : 1 ≤ r) hrZ hθ (β := (((j * P : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / ((8 * P : ℕ) : ℝ) ^ 2)
    (γ := (((j * P : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / ((8 * P : ℕ) : ℝ) ^ 3) rfl rfl
  refine hU.trans ?_
  -- the terms as `D_T`
  have hDT : ∀ t ∈ range r, 1 / (T : ℝ) ^ 2 *
      ‖∑ i ∈ range T, ee (((((j * P : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / ((8 * P : ℕ) : ℝ) ^ 2 +
        (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / (r : ℕ) + (t : ℝ) / (r : ℕ)) * i)‖ ^ 2 =
      DT T (((c + t : ℤ) : ℝ) / r + (j : ℝ) * τ / (64 * P * q)) := by
    intro t _
    rw [x3_DT T (by omega)]
    congr 1
    rw [if_pos hre]
    have hgr' : (g : ℝ) * r = 8 := by exact_mod_cast hgr
    have hj' : (j : ℝ) = g * q * p' := by
      have : j = g * (q * p') := by rw [← hgp, hp']
      rw [this]; push_cast; ring
    have hX : (q : ℝ) * ((x : ℝ) ^ 3) = 4 * P * A + τ := by exact_mod_cast hrel
    have hc' : 2 * (c : ℝ) = p' * A + 1 := by exact_mod_cast hc
    have e := l14_phi (P : ℝ) q A ((x : ℝ) ^ 3) τ p' t c g r (by positivity) (by positivity)
      (by exact_mod_cast (show r ≠ 0 by omega)) hgr' hX hc'
    push_cast
    rw [hj']
    linear_combination e
  rw [← mul_assoc, mul_comm (1 / (T : ℝ) ^ 2), mul_assoc, mul_sum, sum_congr rfl hDT]
  have hS := l14_sumDT T hT r hr1 hr8 c ((j : ℝ) * τ / (64 * P * q)) (by
      have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
      have hqR : (1 : ℝ) ≤ q := by exact_mod_cast hq1
      have hjR : (j : ℝ) ≤ 15 := by exact_mod_cast hj15
      have hτR : |(τ : ℝ)| ≤ 300 := by exact_mod_cast hτ1
      rw [abs_div, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 64 * P * q),
        abs_of_nonneg (by positivity : (0 : ℝ) ≤ j), div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith [abs_nonneg (τ : ℝ), mul_le_mul hjR hτR (abs_nonneg _) (by norm_num)])
    _ (l14_DT_delta hP2 hT hTb hq1 hq15 hj1 hj15 hτ0 hτ1)
  have hcr := l14_cr_le j hj1 hj15 hj8
  have hs0 : 0 ≤ ∑ t ∈ range r, DT T (((c + t : ℤ) : ℝ) / r + (j : ℝ) * τ / (64 * P * q)) :=
    sum_nonneg (fun t _ => x4_DT_nonneg _ _)
  have hi0 : 0 ≤ 1 / √((r : ℕ) : ℝ) := by positivity
  exact mul_le_mul hcr hS hs0 (by unfold l14_cr; split_ifs <;> norm_num)

/-! ## 4. The median subcase `|s|ₘ < 100` -/

lemma l14_Q_small {P : ℕ} (hP2 : 2000000 ≤ P) {T : ℕ} (hT1 : 500000 ≤ T) (hT : 10 * T ≤ 3 * P) (s : ℤ)
    (hs0 : 0 ≤ s) (hsm : s < 8 * (P : ℤ)) (hsodd : s % 2 = 1) (hnear : s < 100 ∨ 8 * (P : ℤ) - 100 < s)
    (θb : ℤ) (top : Bool) (jn : ℤ) (hjn1 : 1 ≤ jn) (hjn15 : jn ≤ 15) (hjn8 : jn ≠ 8) :
    ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) * ∑ j ∈ (Finset.range T).filter (fun (j : ℕ) => if top then
        ((j : ℤ) * s) % ((8 * P : ℕ) : ℤ) < θb else θb ≤ ((j : ℤ) * s) % ((8 * P : ℕ) : ℤ)),
        eX (((jn * (P : ℤ) : ℤ) : ℝ) * ((((j : ℤ) * s) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1))‖
      ≤ 1 / 1000 := by
  set m : ℤ := ((8 * P : ℕ) : ℤ) with hmdef
  have hm : m = 8 * P := by rw [hmdef]; push_cast; ring
  have hm0 : 0 < m := by rw [hm]; omega
  set J := (Finset.range T).filter (fun (j : ℕ) => if top then
        ((j : ℤ) * s) % m < θb else θb ≤ ((j : ℤ) * s) % m) with hJ
  set s₀ : ℤ := if s < 100 then s else s - m with hs₀
  have hs₀b : -100 < s₀ ∧ s₀ < 100 := by rw [hs₀]; split_ifs <;> omega
  have hs₀o : s₀ % 2 = 1 := by rw [hs₀]; split_ifs <;> omega
  have hs₀m : ∀ j : ℕ, ((j : ℤ) * s) % m = ((j : ℤ) * s₀) % m := by
    intro j
    rw [hs₀]; split_ifs
    · rfl
    · rw [show (j : ℤ) * (s - m) = (j : ℤ) * s + m * (-(j : ℤ)) by ring, Int.add_mul_emod_self_left]
  set kf : ℕ → ℤ := fun j => ((j : ℤ) * s₀) / m with hkf
  have hTR : (99 : ℤ) * T < 4 * m := by rw [hm]; omega
  have hmaps : ∀ j ∈ J, kf j ∈ Finset.Icc (-4 : ℤ) 3 := by
    intro j hj
    rw [hJ, mem_filter, mem_range] at hj
    have hjT : (j : ℤ) < T := by exact_mod_cast hj.1
    have hj0 : (0 : ℤ) ≤ j := Nat.cast_nonneg j
    have h1 : -(4 * m) ≤ (j : ℤ) * s₀ := by nlinarith
    have h2 : (j : ℤ) * s₀ < 4 * m := by nlinarith
    rw [Finset.mem_Icc]
    constructor
    · rw [hkf]; exact Int.le_ediv_of_mul_le hm0 (by linarith)
    · rw [hkf]; exact Int.lt_add_one_iff.mp (Int.ediv_lt_of_lt_mul hm0 (by linarith))
  set H : ℝ := ((jn * (P : ℤ) : ℤ) : ℝ) with hH
  set z : ℝ := H * s₀ / ((m : ℝ) + 1) with hz
  have hmR : (m : ℝ) = 8 * P := by rw [hm]; push_cast; ring
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hzfar : 24 / 100 ≤ |Real.sin (π * z)| := by
    have hd : 12 / 100 ≤ |z - round z| := by
      set N := round z
      have hne : jn * s₀ - 8 * N ≠ 0 := by
        intro h
        have h8 : (jn * s₀) % 8 = 0 := by omega
        have hodd8 : s₀ % 8 = 1 ∨ s₀ % 8 = 3 ∨ s₀ % 8 = 5 ∨ s₀ % 8 = 7 := by omega
        have hjm : jn % 8 ≠ 0 := by omega
        have : (jn * s₀) % 8 = ((jn % 8) * (s₀ % 8)) % 8 := Int.mul_emod _ _ _
        rw [this] at h8
        have hj0 : 0 ≤ jn % 8 := Int.emod_nonneg _ (by norm_num)
        have hj7 : jn % 8 < 8 := Int.emod_lt_of_pos _ (by norm_num)
        generalize jn % 8 = a at h8 hjm hj0 hj7
        rcases hodd8 with h' | h' | h' | h' <;> rw [h'] at h8 <;> interval_cases a <;> omega
      have h1 : (1 : ℝ) ≤ |((jn * s₀ - 8 * N : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs hne
      have e : z - N = ((jn * s₀ - 8 * N : ℤ) : ℝ) / 8 - (jn : ℝ) * s₀ / (8 * ((m : ℝ) + 1)) := by
        rw [hz, hH, hmR]; push_cast; field_simp; ring
      have hjR : |(jn : ℝ)| ≤ 15 := by
        rw [abs_le]; constructor <;> exact_mod_cast (by omega : _)
      have hsR : |(s₀ : ℝ)| ≤ 100 := by
        rw [abs_le]; constructor <;> exact_mod_cast (by omega : _)
      have hnum : |(jn : ℝ) * s₀| ≤ 1500 := by
        rw [abs_mul]; nlinarith [mul_le_mul hjR hsR (abs_nonneg _) (by norm_num)]
      have hden : (0 : ℝ) < 8 * ((m : ℝ) + 1) := by rw [hmR]; positivity
      have hcorr : |(jn : ℝ) * s₀ / (8 * ((m : ℝ) + 1))| ≤ 5 / 1000 := by
        rw [abs_div, abs_of_pos hden, div_le_iff₀ hden, hmR]
        nlinarith
      rw [e]
      have h2 : 1 / 8 ≤ |((jn * s₀ - 8 * N : ℤ) : ℝ) / 8| := by
        rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 8)]; linarith
      have h3 := abs_sub_abs_le_abs_sub (((jn * s₀ - 8 * N : ℤ) : ℝ) / 8) ((jn : ℝ) * s₀ / (8 * ((m : ℝ) + 1)))
      linarith
    have := o2_sin_far z (12 / 100) (by norm_num) hd
    linarith
  have hzpos : 0 < |Real.sin (π * z)| := by linarith
  have hrun : ∀ k : ℤ, ‖∑ j ∈ J.filter (fun j => kf j = k),
      eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ≤ 1 / |Real.sin (π * z)| := by
    intro k
    have hterm : ∀ j ∈ J.filter (fun j => kf j = k), eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1)) =
        ee (-(H * m * k) / ((m : ℝ) + 1)) * ee (z * j) := by
      intro j hj
      rw [mem_filter] at hj
      have hb : ((j : ℤ) * s) % m = (j : ℤ) * s₀ - m * k := by
        rw [hs₀m, Int.emod_def, ← hj.2]
      rw [hb, x4_eX, ← ee_add]
      congr 1
      rw [hz]; push_cast; ring
    rw [sum_congr rfl hterm, ← mul_sum, norm_mul, norm_ee, one_mul]
    apply o2_convex_sum _ _ z hzpos
    intro a ha c hc b hab hbc
    rw [mem_filter, hJ, mem_filter, mem_range] at ha hc ⊢
    have hbT : b < T := by omega
    have hya : (a : ℤ) * s₀ / m = k := ha.2
    have hyc : (c : ℤ) * s₀ / m = k := hc.2
    have hab' : (a : ℤ) ≤ b := by exact_mod_cast hab
    have hbc' : (b : ℤ) ≤ c := by exact_mod_cast hbc
    have hbet : ((a : ℤ) * s₀ ≤ (b : ℤ) * s₀ ∧ (b : ℤ) * s₀ ≤ (c : ℤ) * s₀) ∨
        ((c : ℤ) * s₀ ≤ (b : ℤ) * s₀ ∧ (b : ℤ) * s₀ ≤ (a : ℤ) * s₀) := by
      rcases le_or_gt 0 s₀ with h | h
      · left; constructor <;> nlinarith
      · right; constructor <;> nlinarith
    have hyb : (b : ℤ) * s₀ / m = k := by
      rcases hbet with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · have := Int.ediv_le_ediv hm0 h1
        have := Int.ediv_le_ediv hm0 h2
        omega
      · have := Int.ediv_le_ediv hm0 h1
        have := Int.ediv_le_ediv hm0 h2
        omega
    have hval : ∀ j : ℕ, (j : ℤ) * s₀ / m = k → ((j : ℤ) * s) % m = (j : ℤ) * s₀ - m * k := by
      intro j hj; rw [hs₀m, Int.emod_def, hj]
    refine ⟨⟨hbT, ?_⟩, hyb⟩
    have ha1 := ha.1.2
    have hc1 := hc.1.2
    rw [hval a hya] at ha1
    rw [hval c hyc] at hc1
    rw [hval b hyb]
    cases top
    · simp only [Bool.false_eq_true, ↓reduceIte] at ha1 hc1 ⊢
      rcases hbet with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
    · simp only [↓reduceIte] at ha1 hc1 ⊢
      rcases hbet with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
  have hall : ‖∑ j ∈ J, eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ≤ 8 * (1 / |Real.sin (π * z)|) := by
    rw [← Finset.sum_fiberwise_of_maps_to hmaps]
    refine (norm_sum_le _ _).trans ?_
    calc ∑ k ∈ Finset.Icc (-4 : ℤ) 3, ‖∑ j ∈ J.filter (fun j => kf j = k),
          eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖
        ≤ ∑ k ∈ Finset.Icc (-4 : ℤ) 3, 1 / |Real.sin (π * z)| := sum_le_sum (fun k _ => hrun k)
      _ = 8 * (1 / |Real.sin (π * z)|) := by rw [sum_const]; simp
  have hn2 : (250000 : ℝ) ≤ (((T + 1) / 2 : ℕ) : ℝ) := by exact_mod_cast (by omega : 250000 ≤ (T + 1) / 2)
  rw [norm_mul, norm_div, norm_one, Complex.norm_natCast]
  have h16 : 8 * (1 / |Real.sin (π * z)|) ≤ 34 := by
    rw [mul_one_div, div_le_iff₀ hzpos]; linarith
  calc 1 / (((T + 1) / 2 : ℕ) : ℝ) * ‖∑ j ∈ J, eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ 1 / 250000 * 34 := by
        apply mul_le_mul (one_div_le_one_div_of_le (by norm_num) hn2) (hall.trans h16) (norm_nonneg _)
          (by norm_num)
    _ ≤ 1 / 1000 := by norm_num

end F12S.R11
