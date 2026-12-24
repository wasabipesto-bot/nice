import R11Defs
import R10E2Odd

/-!
# Round 11, leg L18: E3 `end_Qodd` (EB §2.1, "End multipliers must be even")

The text (`contrib/lumen/eight-bridge/PROOF.md` §2.1), the port of round 10's E2 (`R10E2Odd`, `m = 4P`) to
`m = 8P`. `x = 2y`, `Y = y³`, `X = x³ = 8Y`, `QY = 8Ph + t` with `Q` odd, `Q ≤ 9`, `0 < |t| ≤ 17`. Take `S` with
`P ∣ t(S − 1) + 2h`, `e = 1` for `S` odd and `2` for `S` even, `k± = (S ± Qe)/2`. With `A(k) = X·(m²C(k) + mk + 1)`:
* `A(k₊) − A(k₋) ≡ 8tem (mod m³)` (`l18_cong1`; it needs `e·w` even, where `t(S − 1) + 2h = Pw`: for `e = 1`,
  `S` is odd and `P` is odd, so `w` is even: the text's "e(S − 1) is even and P odd"), the same for `e′ = e + 16`;
* `A(k₋) − A(k₋ − 8Q) ≡ −32tQ(e+8)m² + 64tm (mod m³)` (`l18_cong2`).
If neither pair collides, both residues sit within `b·8|t|e′m` of the same end of their block, while their
difference is `≡ −tK (mod m³)`, `K = 32m²(Q(e+8) − 2) − 64m`: impossible (`l18_num`, `l18_facts`). The positions:
round 10's `e2_cube_inj` (any `m`), with `P + 194 ≤ 2E8 P`.
Reused from `R10E2Odd` as they are: `e2_cube_inj`, `e2_A`, `e2_lab`, `e2_shift`, `e2_diff`, `e2_tri`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

lemma l18_E8 (P : ℕ) : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl

/-- `A(k + Qe) − A(k) ≡ 8tem (mod m³)`, `m = 8P`, when `t(2k + Qe − 1) + 2h = Pw` and `ew = 2w′` -/
theorem l18_cong1 {P Y Q h t e w w' : ℤ} (k : ℤ) (hY : Q * Y = 8 * P * h + t)
    (hw : t * (2 * k + Q * e - 1) + 2 * h = P * w) (hew : e * w = 2 * w') :
    e2_A (8 * P) (8 * Y) (k + Q * e) - e2_A (8 * P) (8 * Y) k - 8 * t * e * (8 * P) =
      (8 * P) ^ 3 * (4 * e * (2 * k + Q * e - 1) * h + w') := by
  have h1 := e2_tri (k + Q * e)
  have h2 := e2_tri k
  unfold e2_A
  generalize (k + Q * e) * (k + Q * e - 1) / 2 = T1 at h1 ⊢
  generalize k * (k - 1) / 2 = T2 at h2 ⊢
  linear_combination (256 * P ^ 2 * Y) * h1 - (256 * P ^ 2 * Y) * h2 +
    (256 * P ^ 2 * e * (2 * k + Q * e - 1) + 64 * P * e) * hY + (256 * P ^ 2 * e) * hw + (256 * P ^ 3) * hew

/-- the left ends of the two pairs: `A(k) − A(k − 8Q) ≡ −32tQ(e+8)m² + 64tm (mod m³)` -/
theorem l18_cong2 {P Y Q h t e w : ℤ} (k : ℤ) (hY : Q * Y = 8 * P * h + t)
    (hw : t * (2 * k + Q * e - 1) + 2 * h = P * w) :
    e2_A (8 * P) (8 * Y) k - e2_A (8 * P) (8 * Y) (k - 8 * Q) -
        (-32 * t * Q * (e + 8) * (8 * P) ^ 2 + 64 * t * (8 * P)) =
      (8 * P) ^ 3 * (32 * h * (2 * k - 8 * Q - 1) + 4 * w) := by
  have h1 := e2_tri k
  have h2 := e2_tri (k - 8 * Q)
  unfold e2_A
  generalize k * (k - 1) / 2 = T1 at h1 ⊢
  generalize (k - 8 * Q) * (k - 8 * Q - 1) / 2 = T2 at h2 ⊢
  linear_combination (256 * P ^ 2 * Y) * h1 - (256 * P ^ 2 * Y) * h2 +
    (2048 * P ^ 2 * (2 * k - 8 * Q - 1) + 512 * P) * hY + (2048 * P ^ 2) * hw

/-- both pairs failing is impossible (round 10's `e2_num` with `|t| ≤ 17`) -/
theorem l18_num {t V V₁ K M j ρ₁ ρ₂ Δ₁ Δ₂ : ℤ} (ht0 : t ≠ 0) (ht : |t| ≤ 17) (hV1 : 0 ≤ V₁) (hV : V₁ ≤ V)
    (hVK : V < K) (hVK2 : 17 * (V + K) < M) (h1 : 0 ≤ ρ₁) (h1' : ρ₁ < M) (h2 : 0 ≤ ρ₂) (h2' : ρ₂ < M)
    (hΔ1 : Δ₁ = t * V₁) (hΔ2 : Δ₂ = t * V)
    (f1 : ¬ (0 ≤ ρ₁ + Δ₁ ∧ ρ₁ + Δ₁ < M)) (f2 : ¬ (0 ≤ ρ₂ + Δ₂ ∧ ρ₂ + Δ₂ < M))
    (hj : ρ₁ - ρ₂ + t * K = M * j) : False := by
  subst hΔ1 hΔ2
  have hV0 : 0 ≤ V := le_trans hV1 hV
  have hK0 : 0 < K := lt_of_le_of_lt hV0 hVK
  have hd : |ρ₁ - ρ₂| < |t| * V := by
    rcases lt_or_gt_of_ne ht0 with hn | hp
    · rw [abs_of_neg hn]
      have hm1 : t * V ≤ t * V₁ := mul_le_mul_of_nonpos_left hV hn.le
      have hm2 : t * V₁ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hn.le hV1
      have hm3 : t * V ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hn.le hV0
      have a1 : ρ₁ + t * V₁ < 0 := by
        by_contra hc; push_neg at hc; exact f1 ⟨hc, by linarith⟩
      have a2 : ρ₂ + t * V < 0 := by
        by_contra hc; push_neg at hc; exact f2 ⟨hc, by linarith⟩
      rw [abs_sub_lt_iff]; constructor <;> linarith
    · rw [abs_of_pos hp]
      have hm1 : t * V₁ ≤ t * V := mul_le_mul_of_nonneg_left hV hp.le
      have hm2 : 0 ≤ t * V₁ := mul_nonneg hp.le hV1
      have a1 : M ≤ ρ₁ + t * V₁ := by
        by_contra hc; push_neg at hc; exact f1 ⟨by linarith, hc⟩
      have a2 : M ≤ ρ₂ + t * V := by
        by_contra hc; push_neg at hc; exact f2 ⟨by linarith, hc⟩
      rw [abs_sub_lt_iff]; constructor <;> linarith
  have htK : |t * K| = |t| * K := by rw [abs_mul, abs_of_pos hK0]
  have hlt : |t| * V < |t| * K := mul_lt_mul_of_pos_left hVK (abs_pos.2 ht0)
  have hsum : |t| * V + |t| * K < M := by
    have h3 : |t| * (V + K) ≤ 17 * (V + K) := mul_le_mul_of_nonneg_right ht (by linarith)
    rw [mul_add] at h3; linarith
  by_cases hj0 : j = 0
  · rw [hj0, mul_zero] at hj
    have : |t * K| = |ρ₁ - ρ₂| := by
      rw [show ρ₁ - ρ₂ = -(t * K) by linarith, abs_neg]
    linarith
  · have hMpos : 0 < M := by linarith [abs_nonneg t, mul_nonneg (abs_nonneg t) hV0]
    have hMj : M ≤ |M * j| := by
      rw [abs_mul, abs_of_pos hMpos]
      exact le_mul_of_one_le_right hMpos.le (Int.one_le_abs hj0)
    have habs : |ρ₁ - ρ₂ + t * K| ≤ |ρ₁ - ρ₂| + |t * K| :=
      abs_le.2 ⟨by linarith [neg_abs_le (ρ₁ - ρ₂), neg_abs_le (t * K)],
        by linarith [le_abs_self (ρ₁ - ρ₂), le_abs_self (t * K)]⟩
    rw [hj] at habs
    linarith

/-- the scalar facts of EB §2.1 at `m ≥ 16·10⁶`, `1 ≤ Q ≤ 9`, `e ∈ {1, 2}` -/
theorem l18_facts {m q e : ℤ} (hm : 16000000 ≤ m) (hq1 : 1 ≤ q) (hq9 : q ≤ 9) (he : e = 1 ∨ e = 2) :
    0 ≤ 8 * e * m * (m + 1) ∧ 8 * e * m * (m + 1) ≤ 8 * (e + 16) * m * (m + 1) ∧
    8 * (e + 16) * m * (m + 1) < 32 * m ^ 2 * (q * (e + 8) - 2) - 64 * m ∧
    17 * (8 * (e + 16) * m * (m + 1) + (32 * m ^ 2 * (q * (e + 8) - 2) - 64 * m)) < m ^ 3 := by
  have hm0 : (0 : ℤ) ≤ m := by omega
  have hmm := mul_le_mul_of_nonneg_right hm hm0
  have hm3 := mul_le_mul_of_nonneg_right hm (mul_nonneg hm0 hm0)
  have hq1' := mul_le_mul_of_nonneg_left hq1 (mul_nonneg hm0 hm0)
  have hq9' := mul_le_mul_of_nonneg_left hq9 (mul_nonneg hm0 hm0)
  rcases he with rfl | rfl <;>
    refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩

/-- E3 `end_Qodd` (EB §2.1, "End multipliers must be even"): an even digit with an end `≥ E8 P` has no relation
`Q·y³ = 8Ph + t` with `Q` odd, `Q ≤ 9`, `0 < |t| ≤ 17` -/
theorem end_Qodd {P x Q : ℕ} {h t : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hQo : Odd Q) (hQ9 : Q ≤ 9)
    (ht0 : t ≠ 0) (ht : |t| ≤ 17) (hrel : (Q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 8 * P * h + t) : False := by
  obtain ⟨q', hq'⟩ := hQo
  have hE8 := l18_E8 P
  -- the distinct cube positions
  obtain ⟨K₁, hinj⟩ := e2_cube_inj (m := 8 * P) (x := x) (E := E8 P) (by omega) hx1 hxm
    (by rw [hE8]; omega) hend
  have hX : ((x : ℕ) : ℤ) ^ 3 = 8 * ((x / 2 : ℕ) : ℤ) ^ 3 := by
    obtain ⟨r, hr⟩ := id hev
    rw [show x / 2 = r by omega, hr]; push_cast; ring
  have hmZ : ((8 * P : ℕ) : ℤ) = 8 * (P : ℤ) := by norm_num
  rw [hmZ, hX] at hinj
  set Y : ℤ := ((x / 2 : ℕ) : ℤ) ^ 3 with hYdef
  have hE' : (P : ℤ) + 400 ≤ 2 * ((E8 P : ℕ) : ℤ) := by
    have : P + 400 ≤ 2 * E8 P := by rw [hE8]; omega
    exact_mod_cast this
  have hq1' : (1 : ℤ) ≤ Q := by exact_mod_cast (show 1 ≤ Q by omega)
  have hq9' : (Q : ℤ) ≤ 9 := by exact_mod_cast hQ9
  have hQZ : (Q : ℤ) = 2 * q' + 1 := by rw [hq']; push_cast; ring
  -- the class of `S` modulo `P`
  have hPpos : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have hPodd : (P : ℤ) % 2 = 1 := by
    have := Nat.odd_iff.1 (hP.odd_of_ne_two (by omega))
    omega
  have ht17 := abs_le.1 ht
  have hcop : Int.gcd t P = 1 := by
    change Nat.gcd t.natAbs P = 1
    have hn : t.natAbs ≠ 0 := Int.natAbs_ne_zero.2 ht0
    have hlt : t.natAbs < P := by
      rcases Int.natAbs_eq t with h | h <;> omega
    exact Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hP).2
      (fun h => by have := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) h; omega))
  have hB := Int.gcd_eq_gcd_ab t P
  rw [hcop, Nat.cast_one] at hB
  set gA := Int.gcdA t P
  set gB := Int.gcdB t P
  set L₀ : ℤ := 2 * K₁ + 162 with hL₀
  set S₀ : ℤ := 1 - 2 * h * gA with hS₀
  set r : ℤ := (S₀ - L₀) % P with hr
  have hr0 : 0 ≤ r := Int.emod_nonneg _ hPpos.ne'
  have hr1 : r < P := Int.emod_lt_of_pos _ hPpos
  have hrdef : r = S₀ - L₀ - P * ((S₀ - L₀) / P) := by rw [hr]; exact Int.emod_def _ _
  set S : ℤ := L₀ + r with hS
  obtain ⟨w, hw⟩ : ∃ w : ℤ, t * (S - 1) + 2 * h = P * w :=
    ⟨2 * h * gB - t * ((S₀ - L₀) / P), by rw [hS]; linear_combination t * hrdef + t * hS₀ + 2 * h * hB⟩
  -- the parity choice of `e` and the left index `k`; `e·w` is even
  obtain ⟨e, k, w', he, hk, hew⟩ : ∃ (e k w' : ℤ), (e = 1 ∨ e = 2) ∧ 2 * k + (Q : ℤ) * e = S ∧ e * w = 2 * w' := by
    rcases Int.emod_two_eq_zero_or_one S with hs | hs
    · exact ⟨2, (S - 2 * Q) / 2, w, Or.inr rfl, by omega, by ring⟩
    · -- `S` odd: `t(S − 1) + 2h` is even, so `P·w` is even and `w` is even
      have hev2 : Even ((P : ℤ) * w) := by
        rw [← hw]
        obtain ⟨s', hs'⟩ : ∃ s', S = 2 * s' + 1 := ⟨S / 2, by omega⟩
        exact ⟨t * s' + h, by rw [hs']; ring⟩
      rcases Int.even_mul.1 hev2 with hPe | hwe
      · exfalso; obtain ⟨c, hc⟩ := hPe; omega
      · obtain ⟨w₀, hw₀⟩ := hwe
        exact ⟨1, (S - Q) / 2, w₀, Or.inl rfl, by omega, by rw [hw₀]; ring⟩
  have hw1 : t * (2 * k + (Q : ℤ) * e - 1) + 2 * h = P * w := by rw [hk]; exact hw
  have hw2 : t * (2 * (k - 8 * Q) + (Q : ℤ) * (e + 16) - 1) + 2 * h = P * w := by
    rw [show 2 * (k - 8 * Q) + (Q : ℤ) * (e + 16) = 2 * k + (Q : ℤ) * e by ring]; exact hw1
  have hew2 : (e + 16) * w = 2 * (w' + 8 * w) := by linear_combination hew
  -- the four indices lie in the distinct range
  have hin : K₁ ≤ k - 8 * Q ∧ k - 8 * Q + Q * (e + 16) ≤ K₁ + ((E8 P : ℕ) : ℤ) - 7 ∧
      K₁ ≤ k ∧ k + Q * e ≤ K₁ + ((E8 P : ℕ) : ℤ) - 7 ∧ 0 < (Q : ℤ) * e := by
    rcases he with rfl | rfl <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  obtain ⟨i1, i2, i3, i4, i5⟩ := hin
  have hne1 : F12S.C70.lab (8 * P) (8 * Y) (k + Q * e) ≠ F12S.C70.lab (8 * P) (8 * Y) k := by
    intro h
    have := hinj _ _ (by linarith) i4 i3 (by linarith) h
    linarith
  have hne2 : F12S.C70.lab (8 * P) (8 * Y) (k - 8 * Q + Q * (e + 16)) ≠
      F12S.C70.lab (8 * P) (8 * Y) (k - 8 * Q) := by
    intro h
    have := hinj _ _ (by linarith) i2 i1 (by linarith) h
    have : (0 : ℤ) < Q * (e + 16) := by rcases he with rfl | rfl <;> linarith
    linarith
  have h8P : (0 : ℤ) < 8 * P := by omega
  simp only [e2_lab h8P] at hne1 hne2
  have hb : (0 : ℤ) < 8 * P + 1 := by omega
  have hM : (0 : ℤ) < (8 * P) ^ 3 := by positivity
  have f1 := e2_shift hb hM (l18_cong1 k hrel hw1 hew) hne1
  have f2 := e2_shift hb hM (l18_cong1 (k - 8 * Q) hrel hw2 hew2) hne2
  obtain ⟨j, hj⟩ := e2_diff (b := 8 * (P : ℤ) + 1) (M := (8 * P) ^ 3) (l18_cong2 k hrel hw1)
  obtain ⟨g1, g2, g3, g4⟩ := l18_facts (m := 8 * (P : ℤ)) (by omega) hq1' hq9' he
  have hMne : ((8 : ℤ) * P) ^ 3 ≠ 0 := hM.ne'
  exact l18_num ht0 ht g1 g2 g3 g4 (Int.emod_nonneg _ hMne) (Int.emod_lt_of_pos _ hM)
    (Int.emod_nonneg _ hMne) (Int.emod_lt_of_pos _ hM) (by ring) (by ring) f1 f2
    (j := j - 32 * t * Q * (e + 8)) (by linear_combination hj)

end F12S.R11
