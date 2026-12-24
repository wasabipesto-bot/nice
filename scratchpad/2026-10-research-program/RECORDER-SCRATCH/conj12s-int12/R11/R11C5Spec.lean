import R11C3Arc

/-!
# Round 11, leg L24: C5 `special_digits` (EB §5 last paragraph with E8 §§3.3–3.4)

The digits `x = 4P ± 2`, `y = x/2 = 2P + ε` (`ε = ±1`). Squares and cubes are taken at the SAME end of `x` (the text:
"Return to the same end for both squares and cubes"), with C3 `arc_hit` for `ys = y`, `εs = η` (`η = 1` high,
`−1` low end). Here `ys² = 2P(2P + 2ε) + 1`, so the square coordinates are explicit (`l24_arc`): `(c₁, ρ, σ) =
(κ, 0, 2P − 1)` at the high end and `(−κ − 1, 3, 1)` at the low end, `2κ = P + ε`, and `u_a = [c₁ + a]_{2P}` advances
by one with the address. On the cube side `2y³ = 4Ph + 2ε` with `h = 4P² + 6Pε + 3`; with `k₀ = ηj`, `j ∈ {3, 4}` of
the parity that makes `k₀ + κ` even, `C₀ = 2P²k₀ + 3Pεk₀ + k₀ + (k₀ + κ)/2 + off`, the quantity `δ` of C3 is
`4P²ε + e` with `|e| ≤ .017P²` along `n = ηi`, `0 ≤ i ≤ ⌊√P⌋`. Modulo `2P`, `εQ(ηi)` is the small integer
`R(i) = k(k − 1) + 3εηi + εC₀`, `k = η(j + 2i)`, increasing in `i` with steps `≤ 8i + 25 ≤ P/20`, sweeping more
than `2P + P/20` (`l24_ivt`): so some `z = [Q]_{2P}` falls in a target interval of `P/20` residues, chosen per
case where the hit criterion of C3 holds and the matching address lies in the square window (`l24_end`; the four
cases `l24_hi`, `l24_lo`). The hit contradicts `Window.disjoint`.

C3 `arc_hit` (leg L11, builder 4) enters as the explicit hypothesis `l24_C3` (its frozen type) in `l24_special`,
and is discharged by the imported `arc_hit` (L11 DONE) in `special_digits`.
Helpers carry the prefix `l24_`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the frozen type of C3 `arc_hit` (leg L11, builder 4) -/
abbrev l24_C3 : Prop := ∀ {P ys : ℕ}, 0 < P → Odd ys → ∀ {εs : ℤ}, (εs = 1 ∨ εs = -1) →
    let c₁ : ℤ := arcC P ys εs
    let ρ : ℤ := arcRho P ys εs
    let σ : ℤ := arcSig P ys εs
    0 ≤ ρ ∧ ρ < 4 ∧ 1 ≤ σ ∧ σ ≤ 2 * (P : ℤ) - 1 ∧
      (∀ a : ℤ, square (8 * P) (2 * ys) εs a =
        4 * ((c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ))) + ρ +
          if σ ≤ (c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) then 1 else 0) ∧
      ∀ (y : ℕ) (h v₀ k₀ C₀ n a : ℤ), 2 * (y : ℤ) ^ 3 = 4 * (P : ℤ) * h + v₀ →
        let k : ℤ := k₀ + 2 * n
        let Qv : ℤ := (y : ℤ) ^ 3 * (k * (k - 1)) + h * n + C₀
        let δ : ℤ := 8 * (P : ℤ) * (y : ℤ) ^ 3 * k₀ + (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
          32 * (P : ℤ) ^ 2 * C₀ + 8 * (P : ℤ) * v₀ * n
        let z : ℤ := Qv % (2 * (P : ℤ))
        let zt : ℤ := z + if σ ≤ z then 0 else 2 * (P : ℤ)
        |δ| ≤ 16 * (P : ℤ) ^ 2 → 16 * (P : ℤ) ≤ 4 * (P : ℤ) * (zt - σ) + δ →
        4 * (P : ℤ) * (zt - σ) + δ ≤ 8 * (P : ℤ) ^ 2 - 16 * (P : ℤ) →
        (Qv - c₁ - a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) = 0 →
        digit (8 * P) (phase (8 * P) (2 * y) k / ((8 * P : ℕ) : ℝ)) = square (8 * P) (2 * ys) εs a

/-- a discrete intermediate value step: an increasing integer sequence with steps `≤ W` that rises by `M + W`
meets every residue class window `[L₀, L₀ + W)` modulo `M` -/
theorem l24_ivt (R : ℕ → ℤ) (N : ℕ) {M W : ℤ} (L0 : ℤ) (hM : 0 < M) (hW : 1 ≤ W)
    (hstep : ∀ i < N, 1 ≤ R (i + 1) - R i ∧ R (i + 1) - R i ≤ W) (hsweep : R 0 + M + W ≤ R N) :
    ∃ i ≤ N, ∃ t : ℤ, L0 ≤ R i - M * t ∧ R i - M * t < L0 + W := by
  obtain ⟨r, hr⟩ : ∃ r : ℤ, r = (L0 - R 0) % M := ⟨_, rfl⟩
  have hr0 : 0 ≤ r := hr ▸ Int.emod_nonneg _ hM.ne'
  have hr1 : r < M := hr ▸ Int.emod_lt_of_pos _ hM
  have hrd : r = L0 - R 0 - M * ((L0 - R 0) / M) := by rw [hr]; exact Int.emod_def _ _
  have hex : ∃ i, R 0 + r ≤ R i := ⟨N, by linarith⟩
  classical
  obtain ⟨i₀, hi₀, hi₀N, hmin⟩ : ∃ i₀, R 0 + r ≤ R i₀ ∧ i₀ ≤ N ∧ ∀ i < i₀, ¬ R 0 + r ≤ R i :=
    ⟨Nat.find hex, Nat.find_spec hex, Nat.find_min' hex (by linarith), fun i hi => Nat.find_min hex hi⟩
  refine ⟨i₀, hi₀N, -((L0 - R 0) / M), by linarith, ?_⟩
  rcases Nat.eq_zero_or_pos i₀ with h0 | hpos
  · subst h0
    linarith
  · obtain ⟨i', rfl⟩ : ∃ i', i₀ = i' + 1 := ⟨i₀ - 1, by omega⟩
    have hlt := hmin i' (by omega)
    have hs := hstep i' (by omega)
    push Not at hlt
    linarith

/-- the explicit square coordinates of `ys = 2P + ε` -/
theorem l24_arc {P y : ℕ} {ε κ : ℤ} (hP2 : 2 ≤ P) (hε : ε = 1 ∨ ε = -1) (hy : (y : ℤ) = 2 * P + ε)
    (hκ : (P : ℤ) + ε = 2 * κ) :
    arcC P y 1 = κ ∧ arcRho P y 1 = 0 ∧ arcSig P y 1 = 2 * P - 1 ∧
      arcC P y (-1) = -κ - 1 ∧ arcRho P y (-1) = 3 ∧ arcSig P y (-1) = 1 := by
  have hε2 : ε ^ 2 = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hP0 : (0 : ℤ) < 2 * P := by have : (2 : ℤ) ≤ P := by exact_mod_cast hP2
                                   linarith
  have hsq : (y : ℤ) ^ 2 = 1 + (2 * P + 2 * ε) * (2 * P) := by rw [hy]; linear_combination hε2
  have hq : ((y ^ 2 / (2 * P) : ℕ) : ℤ) = 2 * P + 2 * ε := by
    push_cast
    rw [hsq, Int.add_mul_ediv_right _ _ hP0.ne', Int.ediv_eq_zero_of_lt (by norm_num) (by omega)]
    ring
  have hr : ((y ^ 2 % (2 * P) : ℕ) : ℤ) = 1 := by
    push_cast
    rw [hsq, Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by norm_num) (by omega)]
  have hB1 : arcB P y 1 = 4 * κ := by
    unfold arcB
    rw [if_pos rfl, hq]
    linarith
  have hB2 : arcB P y (-1) = 3 + 4 * (-κ - 1) := by
    unfold arcB
    rw [if_neg (by norm_num), hq]
    linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold arcC; rw [hB1, Int.mul_ediv_cancel_left _ (by norm_num)]
  · unfold arcRho; rw [hB1, Int.mul_emod_right]
  · unfold arcSig; rw [if_pos rfl, hr]
  · unfold arcC; rw [hB2, Int.add_mul_ediv_left _ _ (by norm_num)]; norm_num
  · unfold arcRho; rw [hB2, Int.add_mul_emod_self_left]; norm_num
  · unfold arcSig; rw [if_neg (by norm_num), hr]

/-- `εQ(ηi)` modulo `2P` -/
def l24_R (η ε j C₀ : ℤ) (i : ℕ) : ℤ := (η * (j + 2 * i)) * (η * (j + 2 * i) - 1) + 3 * ε * (η * i) + ε * C₀

/-- the sweep at one end, for a target interval `[zL, zL + P/20)` of `z = [Q]_{2P}` given by the case -/
theorem l24_end (hC3 : l24_C3) {P y : ℕ} {ε η κ c₁ ρ σ A lo hi zL w off G : ℤ} (hP : P.Prime)
    (hP2 : 2000000 ≤ P) (hε : ε = 1 ∨ ε = -1) (hη : η = 1 ∨ η = -1) (hy : (y : ℤ) = 2 * P + ε)
    (hκ : (P : ℤ) + ε = 2 * κ) (hc₁ : arcC P y η = c₁) (hρ : arcRho P y η = ρ) (hσ : arcSig P y η = σ)
    (hW : Window (8 * P) (2 * y) (E8 P) η A lo hi)
    (hG : -8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * P * σ - 32 * (P : ℤ) ^ 2 * off = G) (hG4 : |G| ≤ 4 * P)
    (hT0 : 0 ≤ zL ∧ zL + (P : ℤ) / 20 ≤ 2 * P)
    (hT1 : ∀ z : ℤ, zL ≤ z → z ≤ zL + (P : ℤ) / 20 - 1 →
      A ≤ z - c₁ + 2 * P * w ∧ z - c₁ + 2 * P * w ≤ A + E8 P - 5)
    (hT2 : ∀ z e : ℤ, zL ≤ z → z ≤ zL + (P : ℤ) / 20 - 1 → 1000 * |e| ≤ 17 * (P : ℤ) ^ 2 →
      16 * (P : ℤ) ≤ 4 * P * ((z + if σ ≤ z then 0 else 2 * (P : ℤ)) - σ) + (4 * (P : ℤ) ^ 2 * ε + e) ∧
      4 * P * ((z + if σ ≤ z then 0 else 2 * (P : ℤ)) - σ) + (4 * (P : ℤ) ^ 2 * ε + e) ≤ 8 * (P : ℤ) ^ 2 - 16 * P)
    (hT3 : ∀ i j : ℤ, 0 ≤ i → 1000 * i ≤ P → 3 ≤ j → j ≤ 4 →
      lo ≤ η * (j + 2 * i) ∧ η * (j + 2 * i) ≤ hi) :
    False := by
  have hP0 : 0 < P := hP.pos
  have hPZ : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  have hε2 : ε ^ 2 = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hyo : Odd y := by
    have h1 : (y : ℤ) % 2 = 1 := by rcases hε with rfl | rfl <;> omega
    exact Nat.odd_iff.mpr (by omega)
  obtain ⟨-, -, -, -, -, hhit⟩ := hC3 hP0 hyo hη
  -- the length of the sweep
  obtain ⟨N1, hN1a, hN1b⟩ : ∃ N1 : ℕ, N1 * N1 ≤ P ∧ P < (N1 + 1) * (N1 + 1) :=
    ⟨Nat.sqrt P, Nat.sqrt_le P, Nat.lt_succ_sqrt P⟩
  have hN1P : 1000 * N1 ≤ P := by
    by_contra hc
    push Not at hc
    have h2 : 2000 < N1 := by omega
    nlinarith
  have hN1Z : (1000 : ℤ) * N1 ≤ P := by exact_mod_cast hN1P
  have hN1sq : (P : ℤ) < ((N1 : ℤ) + 1) * ((N1 : ℤ) + 1) := by exact_mod_cast hN1b
  -- the parameters `j`, `k₀`, `C₀`, `h`, `v₀`
  obtain ⟨j, μ, hj, hjμ⟩ : ∃ j μ : ℤ, (j = 3 ∨ j = 4) ∧ η * j + κ = 2 * μ := by
    rcases Int.emod_two_eq_zero_or_one κ with h0 | h1
    · exact ⟨4, (η * 4 + κ) / 2, Or.inr rfl, by rcases hη with rfl | rfl <;> omega⟩
    · exact ⟨3, (η * 3 + κ) / 2, Or.inl rfl, by rcases hη with rfl | rfl <;> omega⟩
  have hj3 : 3 ≤ j := by omega
  have hj4 : j ≤ 4 := by omega
  obtain ⟨k₀, hk₀⟩ : ∃ k₀ : ℤ, k₀ = η * j := ⟨_, rfl⟩
  have hjμ' : k₀ + κ = 2 * μ := by rw [hk₀]; exact hjμ
  obtain ⟨C₀, hC₀⟩ : ∃ C₀ : ℤ, C₀ = 2 * (P : ℤ) ^ 2 * k₀ + 3 * P * ε * k₀ + k₀ + μ + off := ⟨_, rfl⟩
  obtain ⟨hh, hhh⟩ : ∃ hh : ℤ, hh = 4 * (P : ℤ) ^ 2 + 6 * P * ε + 3 := ⟨_, rfl⟩
  obtain ⟨v₀, hv₀⟩ : ∃ v₀ : ℤ, v₀ = 2 * ε := ⟨_, rfl⟩
  have hrel : 2 * (y : ℤ) ^ 3 = 4 * (P : ℤ) * hh + v₀ := by
    rw [hy, hhh, hv₀]
    linear_combination (12 * (P : ℤ) + 2 * ε) * hε2
  -- the sweep
  have h20 : (P : ℤ) - 19 ≤ 20 * ((P : ℤ) / 20) ∧ 20 * ((P : ℤ) / 20) ≤ P := by omega
  have hstep : ∀ i < N1, 1 ≤ l24_R η ε j C₀ (i + 1) - l24_R η ε j C₀ i ∧
      l24_R η ε j C₀ (i + 1) - l24_R η ε j C₀ i ≤ (P : ℤ) / 20 := by
    intro i hi
    have hiZ : (i : ℤ) + 1 ≤ N1 := by exact_mod_cast hi
    have e : l24_R η ε j C₀ (i + 1) - l24_R η ε j C₀ i = 4 * (j + 2 * (i : ℤ)) + 4 - 2 * η + 3 * ε * η := by
      unfold l24_R
      push_cast
      rcases hη with rfl | rfl <;> ring
    rw [e]
    constructor <;> rcases hε with rfl | rfl <;> rcases hη with rfl | rfl <;> omega
  have hsweep : l24_R η ε j C₀ 0 + 2 * P + (P : ℤ) / 20 ≤ l24_R η ε j C₀ N1 := by
    have e : l24_R η ε j C₀ N1 - l24_R η ε j C₀ 0 =
        4 * (N1 : ℤ) * j + 4 * (N1 : ℤ) ^ 2 + (3 * ε - 2) * η * N1 := by
      unfold l24_R
      push_cast
      rcases hη with rfl | rfl <;> ring
    have hNj : (N1 : ℤ) * 3 ≤ N1 * j := mul_le_mul_of_nonneg_left hj3 (by positivity)
    have hN0 : (0 : ℤ) ≤ N1 := by positivity
    have hc : -5 * (N1 : ℤ) ≤ (3 * ε - 2) * η * N1 := by
      rcases hε with rfl | rfl <;> rcases hη with rfl | rfl <;> linarith
    linarith
  obtain ⟨i, hiN, t, ht1, ht2⟩ := l24_ivt (l24_R η ε j C₀) N1 (M := 2 * (P : ℤ)) (W := (P : ℤ) / 20)
    (if ε = 1 then zL else 1 - zL - (P : ℤ) / 20) (by positivity) (by omega) hstep hsweep
  -- the residue `z = v`
  obtain ⟨v, hv⟩ : ∃ v : ℤ, v = ε * (l24_R η ε j C₀ i - 2 * P * t) := ⟨_, rfl⟩
  have hvr : zL ≤ v ∧ v ≤ zL + (P : ℤ) / 20 - 1 := by
    rcases hε with rfl | rfl
    · rw [if_pos rfl] at ht1 ht2
      rw [hv]
      constructor <;> linarith
    · rw [if_neg (by norm_num)] at ht1 ht2
      rw [hv]
      constructor <;> linarith
  obtain ⟨n, hn⟩ : ∃ n : ℤ, n = η * (i : ℤ) := ⟨_, rfl⟩
  have hiZ : (i : ℤ) ≤ N1 := by exact_mod_cast hiN
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hcc : (y : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + hh * n + C₀ - v =
      2 * P * ((4 * (P : ℤ) ^ 2 + 6 * P * ε + 3) * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) +
        (2 * P + 3 * ε) * n + ε * t) := by
    unfold l24_R at hv
    subst hk₀ hn
    rw [hy, hhh]
    linear_combination (-1 : ℤ) * hv +
      ((6 * P + ε) * ((η * j + 2 * (η * i)) * (η * j + 2 * (η * i) - 1)) - 3 * (η * i) - C₀) * hε2
  have hv0 : 0 ≤ v := by linarith [hT0.1, hvr.1]
  have hv1 : v < 2 * P := by linarith [hT0.2, hvr.2]
  have hz : ((y : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + hh * n + C₀) % (2 * (P : ℤ)) = v := by
    rw [show (y : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + hh * n + C₀ =
        v + 2 * P * ((4 * (P : ℤ) ^ 2 + 6 * P * ε + 3) * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) +
          (2 * P + 3 * ε) * n + ε * t) by linarith,
      Int.add_mul_emod_self_left, Int.emod_eq_of_lt hv0 hv1]
  -- the address and the index
  obtain ⟨a, ha⟩ : ∃ a : ℤ, a = v - c₁ + 2 * P * w := ⟨_, rfl⟩
  obtain ⟨ha1, ha2⟩ := hT1 v hvr.1 hvr.2
  rw [← ha] at ha1 ha2
  have hi1000 : 1000 * (i : ℤ) ≤ P := by linarith
  obtain ⟨hk1, hk2⟩ := hT3 i j hi0 hi1000 hj3 hj4
  have hkk : k₀ + 2 * n = η * (j + 2 * i) := by rw [hk₀, hn]; ring
  rw [← hkk] at hk1 hk2
  -- `δ = 4P²ε + e`
  obtain ⟨e, he⟩ : ∃ e : ℤ, e = 6 * P + G + ε + 8 * P * ε * k₀ + 16 * P * ε * n := ⟨_, rfl⟩
  have hδ : 8 * (P : ℤ) * (y : ℤ) ^ 3 * k₀ + (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
      32 * (P : ℤ) ^ 2 * C₀ + 8 * (P : ℤ) * v₀ * n = 4 * (P : ℤ) ^ 2 * ε + e := by
    rw [hy, hC₀, hv₀, he]
    linear_combination (48 * (P : ℤ) ^ 2 * k₀ + 8 * P * ε * k₀ + 6 * P + ε) * hε2 + 16 * (P : ℤ) ^ 2 * hjμ' +
      8 * (P : ℤ) ^ 2 * hκ + hG
  have he1 : 1000 * |e| ≤ 17 * (P : ℤ) ^ 2 := by
    have hGb := abs_le.mp hG4
    have hPj : (P : ℤ) * j ≤ P * 4 := mul_le_mul_of_nonneg_left hj4 (by positivity)
    have hPj0 : (0 : ℤ) ≤ P * j := by positivity
    have hPi0 : (0 : ℤ) ≤ P * i := by positivity
    have hPi1 : (P : ℤ) * i ≤ P * N1 := mul_le_mul_of_nonneg_left hiZ (by positivity)
    have hPN : (P : ℤ) * (1000 * N1) ≤ P * P := mul_le_mul_of_nonneg_left hN1Z (by positivity)
    have hPP : (P : ℤ) * 2000000 ≤ P * P := mul_le_mul_of_nonneg_left hPZ (by positivity)
    have hb : -(10 * (P : ℤ) + 1 + 32 * P + 16 * (P * i)) ≤ e ∧ e ≤ 10 * (P : ℤ) + 1 + 32 * P + 16 * (P * i) := by
      rw [he, hk₀, hn]
      rcases hε with rfl | rfl <;> rcases hη with rfl | rfl <;> constructor <;> linarith
    have := abs_le.mpr hb
    linarith
  obtain ⟨hlow, hupp⟩ := hT2 v e hvr.1 hvr.2 he1
  have hy2 : (y : ℤ) ^ 2 = 4 * (P : ℤ) ^ 2 + 4 * P * ε + 1 := by rw [hy]; linear_combination hε2
  -- the hit
  have H2 := hhit y hh v₀ k₀ C₀ n a hrel
  simp only [hc₁, hρ, hσ, hz] at H2
  have hδ16 : |4 * (P : ℤ) ^ 2 * ε + e| ≤ 16 * (P : ℤ) ^ 2 := by
    have h1 : |4 * (P : ℤ) ^ 2 * ε| = 4 * (P : ℤ) ^ 2 := by
      rcases hε with rfl | rfl <;> simp [abs_of_nonneg (by positivity : (0 : ℤ) ≤ 4 * (P : ℤ) ^ 2)]
    have h2 := abs_add_le (4 * (P : ℤ) ^ 2 * ε) e
    have h3 : 0 ≤ (P : ℤ) ^ 2 := by positivity
    linarith
  refine hW.disjoint a (k₀ + 2 * n) ha1 ha2 hk1 hk2 (H2 ?_ ?_ ?_ ?_)
  · rw [hδ]; exact hδ16
  · linarith
  · linarith
  · exact Int.emod_eq_zero_of_dvd ⟨((4 * (P : ℤ) ^ 2 + 6 * P * ε + 3) * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) +
      (2 * P + 3 * ε) * n + ε * t) - w - a * (2 * P + 2 * ε), by linear_combination hcc - a * hy2 - ha⟩

/-- facts on `E8 P` and the bounds of `e` used by the four cases -/
theorem l24_E8 {P : ℕ} : 5994 * (P : ℤ) ≤ 10000 * (E8 P : ℤ) ∧ 10000 * (E8 P : ℤ) ≤ 5994 * P + 9999 := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  have : 5994 * P ≤ 10000 * E8 P ∧ 10000 * E8 P ≤ 5994 * P + 9999 := by rw [hE]; omega
  exact_mod_cast this

/-- the high end (`η = 1`) of `x = 2y`, `y = 2P + ε` -/
theorem l24_hi (hC3 : l24_C3) {P y : ℕ} {ε κ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hε : ε = 1 ∨ ε = -1)
    (hy : (y : ℤ) = 2 * P + ε) (hκ : (P : ℤ) + ε = 2 * κ) (hK : KGe (8 * P + 1) (2 * y) (E8 P)) : False := by
  have hPZ : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  have hEZ := l24_E8 (P := P)
  have hy1 : 1 ≤ 2 * y := by rcases hε with rfl | rfl <;> omega
  have hym : 2 * y < 8 * P := by rcases hε with rfl | rfl <;> omega
  have hE8 : 8 ≤ E8 P := by omega
  have hW := Lumen.Address.high (by omega : 2 ≤ 8 * P) hy1 hym hE8 hK
  obtain ⟨a1, a2, a3, -, -, -⟩ := l24_arc (by omega) hε hy hκ
  have hPP : (P : ℤ) * 2000000 ≤ P * P := mul_le_mul_of_nonneg_left hPZ (by positivity)
  have hT3 : ∀ i j : ℤ, 0 ≤ i → 1000 * i ≤ P → 3 ≤ j → j ≤ 4 →
      (2 : ℤ) ≤ 1 * (j + 2 * i) ∧ 1 * (j + 2 * i) ≤ (E8 P : ℤ) - 5 := by
    intro i j h0 h1 h3 h4
    constructor <;> omega
  rcases hε with rfl | rfl
  · refine l24_end hC3 (ε := 1) (η := 1) (κ := κ) (c₁ := κ) (ρ := 0) (σ := 2 * P - 1) (A := 1) (lo := 2)
      (hi := (E8 P : ℤ) - 5) (zL := κ + 1) (w := 0) (off := 0) (G := -4 * P) hP hP2 (Or.inl rfl) (Or.inl rfl)
      hy hκ a1 a2 a3 hW (by ring) (by rw [abs_le]; constructor <;> linarith) (by omega) ?_ ?_ hT3
    · intro z hz1 hz2
      constructor <;> omega
    · intro z e hz1 hz2 he
      have hσz : ¬ (2 * (P : ℤ) - 1 ≤ z) := by omega
      rw [if_neg hσz]
      have hea := le_abs_self e
      have heb := neg_abs_le e
      have hz20 : 20 * z ≤ 11 * (P : ℤ) + 10 := by omega
      have hPz := mul_le_mul_of_nonneg_left hz20 (by positivity : (0 : ℤ) ≤ P)
      have hPz0 : (0 : ℤ) ≤ P * z := mul_nonneg (by positivity) (by omega)
      constructor <;> linarith
  · refine l24_end hC3 (ε := -1) (η := 1) (κ := κ) (c₁ := κ) (ρ := 0) (σ := 2 * P - 1) (A := 1) (lo := 2)
      (hi := (E8 P : ℤ) - 5) (zL := P + (P : ℤ) / 100) (w := 0) (off := 0) (G := -4 * P) hP hP2 (Or.inr rfl)
      (Or.inl rfl) hy hκ a1 a2 a3 hW (by ring) (by rw [abs_le]; constructor <;> linarith) (by omega) ?_ ?_ hT3
    · intro z hz1 hz2
      constructor <;> omega
    · intro z e hz1 hz2 he
      have hσz : ¬ (2 * (P : ℤ) - 1 ≤ z) := by omega
      rw [if_neg hσz]
      have hea := le_abs_self e
      have heb := neg_abs_le e
      have hz100 : 101 * (P : ℤ) - 99 ≤ 100 * z := by omega
      have hz100' : 100 * z ≤ 106 * (P : ℤ) := by omega
      have hPz := mul_le_mul_of_nonneg_left hz100 (by positivity : (0 : ℤ) ≤ P)
      have hPz' := mul_le_mul_of_nonneg_left hz100' (by positivity : (0 : ℤ) ≤ P)
      constructor <;> linarith

/-- the low end (`η = −1`) of `x = 2y`, `y = 2P + ε` -/
theorem l24_lo (hC3 : l24_C3) {P y : ℕ} {ε κ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hε : ε = 1 ∨ ε = -1)
    (hy : (y : ℤ) = 2 * P + ε) (hκ : (P : ℤ) + ε = 2 * κ) (hJ : JGe (8 * P + 1) (2 * y) (E8 P)) : False := by
  have hPZ : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  have hEZ := l24_E8 (P := P)
  have hy1 : 1 ≤ 2 * y := by rcases hε with rfl | rfl <;> omega
  have hym : 2 * y < 8 * P := by rcases hε with rfl | rfl <;> omega
  have hW := Lumen.Address.low (by omega : 2 ≤ 8 * P) hy1 hym hJ
  obtain ⟨-, -, -, a1, a2, a3⟩ := l24_arc (by omega) hε hy hκ
  have hPP : (P : ℤ) * 2000000 ≤ P * P := mul_le_mul_of_nonneg_left hPZ (by positivity)
  have hT3 : ∀ i j : ℤ, 0 ≤ i → 1000 * i ≤ P → 3 ≤ j → j ≤ 4 →
      -(E8 P : ℤ) ≤ -1 * (j + 2 * i) ∧ -1 * (j + 2 * i) ≤ -1 := by
    intro i j h0 h1 h3 h4
    constructor <;> omega
  rcases hε with rfl | rfl
  · refine l24_end hC3 (ε := 1) (η := -1) (κ := κ) (c₁ := -κ - 1) (ρ := 3) (σ := 1) (A := 3)
      (lo := -(E8 P : ℤ)) (hi := -1) (zL := (P : ℤ) / 100) (w := 0) (off := -1) (G := 4 * P) hP hP2 (Or.inl rfl)
      (Or.inr rfl) hy hκ a1 a2 a3 hW (by ring) (by rw [abs_le]; constructor <;> linarith) (by omega) ?_ ?_ hT3
    · intro z hz1 hz2
      constructor <;> omega
    · intro z e hz1 hz2 he
      have hσz : (1 : ℤ) ≤ z := by omega
      rw [if_pos hσz]
      have hea := le_abs_self e
      have heb := neg_abs_le e
      have hz100 : 100 * z ≤ 6 * (P : ℤ) := by omega
      have hPz := mul_le_mul_of_nonneg_left hz100 (by positivity : (0 : ℤ) ≤ P)
      have hPz0 := mul_le_mul_of_nonneg_left hσz (by positivity : (0 : ℤ) ≤ P)
      constructor <;> linarith
  · refine l24_end hC3 (ε := -1) (η := -1) (κ := κ) (c₁ := -κ - 1) (ρ := 3) (σ := 1) (A := 3)
      (lo := -(E8 P : ℤ)) (hi := -1) (zL := 2 * P - (P : ℤ) / 4) (w := -1) (off := -1) (G := 4 * P) hP hP2
      (Or.inr rfl) (Or.inr rfl) hy hκ a1 a2 a3 hW (by ring) (by rw [abs_le]; constructor <;> linarith)
      (by omega) ?_ ?_ hT3
    · intro z hz1 hz2
      constructor <;> omega
    · intro z e hz1 hz2 he
      have hσz : (1 : ℤ) ≤ z := by omega
      rw [if_pos hσz]
      have hea := le_abs_self e
      have heb := neg_abs_le e
      have hz4 : 7 * (P : ℤ) ≤ 4 * z := by omega
      have hz20 : 20 * z ≤ 36 * (P : ℤ) := by omega
      have hPz := mul_le_mul_of_nonneg_left hz4 (by positivity : (0 : ℤ) ≤ P)
      have hPz' := mul_le_mul_of_nonneg_left hz20 (by positivity : (0 : ℤ) ≤ P)
      constructor <;> linarith

/-- C5 against the frozen type of C3 -/
theorem l24_special (hC3 : l24_C3) {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hx : x = 4 * P + 2 ∨ x = 4 * P - 2) :
    ¬ JGe (8 * P + 1) x (E8 P) ∧ ¬ KGe (8 * P + 1) x (E8 P) := by
  have hPodd : P % 2 = 1 := Nat.odd_iff.mp (hP.odd_of_ne_two (by omega))
  obtain ⟨y, ε, κ, hxy, hε, hy, hκ⟩ : ∃ (y : ℕ) (ε κ : ℤ), x = 2 * y ∧ (ε = 1 ∨ ε = -1) ∧
      (y : ℤ) = 2 * P + ε ∧ (P : ℤ) + ε = 2 * κ := by
    rcases hx with rfl | rfl
    · exact ⟨2 * P + 1, 1, ((P : ℤ) + 1) / 2, by omega, Or.inl rfl, by push_cast; ring, by omega⟩
    · exact ⟨2 * P - 1, -1, ((P : ℤ) - 1) / 2, by omega, Or.inr rfl, by omega, by omega⟩
  subst hxy
  exact ⟨fun hJ => l24_lo hC3 hP hP2 hε hy hκ hJ, fun hK => l24_hi hC3 hP hP2 hε hy hκ hK⟩

/-- **C5** `special_digits` (EB §5 last paragraph with E8 §3.4): the digits `4P ± 2` (`y = 2P ± 1`) have both ends
below `E8 P` -/
theorem special_digits {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx : x = 4 * P + 2 ∨ x = 4 * P - 2) :
    ¬ JGe (8 * P + 1) x (E8 P) ∧ ¬ KGe (8 * P + 1) x (E8 P) :=
  l24_special arc_hit hP hP2 hx

end F12S.R11
