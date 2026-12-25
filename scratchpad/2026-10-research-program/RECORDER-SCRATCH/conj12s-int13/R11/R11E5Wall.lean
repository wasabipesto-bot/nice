import R11Defs
import R10E2Odd

/-!
# Round 11, leg L12: E5 `wallW` (XII14 Lemma W and Corollary W, every cofactor `d`)

The text (`PUSH24/XII14/PROOF.md` §§2–3). `m = dP`, `q·x³ = mζ + τ`, `τ ≠ 0`, `qd ≥ 4`, `6|τ|qd² ≤ m`. With round
10's `A(k) = X·(m²C(k) + mk + 1)` (the cube label is the block of `b·A(k)` modulo `b·m³`, `e2_lab`):
- (2), (3): at `P ∣ τ(2k + 2qdi − 1) + 2ζ`, `A(k + 2qdi) − A(k) ≡ 2mdiτ (mod m³)` (`l12_cong`);
- wall points: `2τ` is invertible modulo `P` (`|τ| < P`), so every `P` consecutive integers contain one;
- (6): at a wall point `k₁`, `2(A(k₁) − A(k₁ − qd)) = m³(dwζ + s) − 3m²τqd² + 2mdτ` (`l12_cong2`);
- if neither pair `(k₁, k₁ + 2qd)`, `(k₁ − qd, k₁ + 3qd)` collides, both in-block residues lie within
  `4b·md|τ|` of the same end of their blocks (`e2_shift`), while twice their difference is `≡ md τ(2m + 2 − 3mqd)`
  modulo `m³` (`e2_diff`), which is too far from `0` (`l12_num`: Steps 4–6 of the text in integers).
The distinct cube labels of an end of length `E = P + 4qd + 6` cover `E − 6 = P + 4qd` consecutive positions
(round 10's `e2_cube_inj`), which hold a wall point with its four indices: so no end reaches `P + 4qd + 6`
(the frozen statement is 6 positions weaker than Corollary W's `J ≤ P + 4qd − 1`, as the design says).
Helpers carry the prefix `l12_`.
-/

namespace F12S.R11

open F12S F12S.R10

/-- (2), (3): `A(k + 2qdi) − A(k) − 2mdiτ ≡ 0 (mod m³)` when `P ∣ τ(2k + 2qdi − 1) + 2ζ` -/
theorem l12_cong {m d q P X ζ τ s : ℤ} (k i : ℤ) (hm : m = d * P) (hX : q * X = m * ζ + τ)
    (hs : τ * (2 * k + 2 * q * d * i - 1) + 2 * ζ = P * s) :
    e2_A m X (k + 2 * q * d * i) - e2_A m X k - 2 * m * d * i * τ =
      m ^ 3 * (d * i * ζ * (2 * k + 2 * q * d * i - 1) + i * s) := by
  have h1 := e2_tri (k + 2 * q * d * i)
  have h2 := e2_tri k
  unfold e2_A
  generalize (k + 2 * q * d * i) * (k + 2 * q * d * i - 1) / 2 = T1 at h1 ⊢
  generalize k * (k - 1) / 2 = T2 at h2 ⊢
  have hT : T1 - T2 = q * d * i * (2 * k + 2 * q * d * i - 1) := by linarith
  linear_combination (X * m ^ 2) * hT + (m ^ 2 * d * i * (2 * k + 2 * q * d * i - 1) + 2 * m * d * i) * hX +
    (m ^ 2 * d * i) * hs - (m ^ 2 * i * s) * hm

/-- (6): the two left ends at a wall point `k₁`, doubled: `2(A(k₁) − A(k₁ − qd))` -/
theorem l12_cong2 {m d q P X ζ τ s : ℤ} (k : ℤ) (hm : m = d * P) (hX : q * X = m * ζ + τ)
    (hs : τ * (2 * k + 2 * q * d - 1) + 2 * ζ = P * s) :
    2 * (e2_A m X k - e2_A m X (k - q * d)) =
      m ^ 3 * (d * (2 * k - q * d - 1) * ζ + s) - 3 * m ^ 2 * τ * q * d ^ 2 + 2 * m * d * τ := by
  have h1 := e2_tri k
  have h2 := e2_tri (k - q * d)
  unfold e2_A
  generalize k * (k - 1) / 2 = T1 at h1 ⊢
  generalize (k - q * d) * (k - q * d - 1) / 2 = T2 at h2 ⊢
  linear_combination (X * m ^ 2) * h1 - (X * m ^ 2) * h2 +
    (m ^ 2 * d * (2 * k - q * d - 1) + 2 * m * d) * hX + (m ^ 2 * d) * hs - (m ^ 2 * s) * hm

/-- Steps 4–6 in integers: both pairs failing is impossible -/
theorem l12_num {m M e Q r₁ r₂ N V1 V2 R : ℤ} (hM : M = m ^ 3) (hm : 24 ≤ m) (hQ : 4 ≤ Q)
    (hsz : 6 * |e| * Q ≤ m) (he : e ≠ 0) (h1 : 0 ≤ r₁) (h1' : r₁ < M) (h2 : 0 ≤ r₂) (h2' : r₂ < M)
    (hV1 : V1 = (m + 1) * (2 * m * e)) (hV2 : V2 = (m + 1) * (4 * m * e))
    (hR : R = m * e * (2 * m + 2 - 3 * m * Q))
    (f1 : ¬ (0 ≤ r₁ + V1 ∧ r₁ + V1 < M)) (f2 : ¬ (0 ≤ r₂ + V2 ∧ r₂ + V2 < M))
    (hj : 2 * (r₁ - r₂) = M * N + R) : False := by
  have hm0 : 0 < m := by omega
  have hs1 : 1 ≤ |e| := Int.one_le_abs he
  set s := |e| with hs
  set W := (m + 1) * m * e with hW
  have hV1' : V1 = 2 * W := by rw [hV1, hW]; ring
  have hV2' : V2 = 4 * W := by rw [hV2, hW]; ring
  have hmm : 0 < (m + 1) * m := by positivity
  -- `|r₁ − r₂| < 4(m + 1)m|e|`
  have hd : |r₁ - r₂| < 4 * ((m + 1) * m * s) := by
    rcases lt_or_gt_of_ne he with hn | hp
    · have hse : s = -e := abs_of_neg hn
      have hW0 : W < 0 := by rw [hW]; exact mul_neg_of_pos_of_neg hmm hn
      have hWs : (m + 1) * m * s = -W := by rw [hse, hW]; ring
      have a1 : r₁ + V1 < 0 := by
        by_contra hc; push Not at hc; exact f1 ⟨hc, by linarith⟩
      have a2 : r₂ + V2 < 0 := by
        by_contra hc; push Not at hc; exact f2 ⟨hc, by linarith⟩
      rw [hWs, abs_sub_lt_iff]
      constructor <;> linarith
    · have hse : s = e := abs_of_pos hp
      have hW0 : 0 < W := by rw [hW]; exact mul_pos hmm hp
      have hWs : (m + 1) * m * s = W := by rw [hse, hW]
      have a1 : M ≤ r₁ + V1 := by
        by_contra hc; push Not at hc; exact f1 ⟨by linarith, hc⟩
      have a2 : M ≤ r₂ + V2 := by
        by_contra hc; push Not at hc; exact f2 ⟨by linarith, hc⟩
      rw [hWs, abs_sub_lt_iff]
      constructor <;> linarith
  have hmQ : 4 * m ≤ m * Q := by nlinarith
  have hRabs : |R| = m * s * (3 * m * Q - 2 * m - 2) := by
    rw [hR, abs_mul, abs_mul, abs_of_pos hm0, abs_of_neg (by linarith : 2 * m + 2 - 3 * m * Q < 0)]
    ring
  by_cases hN : N = 0
  · rw [hN, mul_zero, zero_add] at hj
    have h3 : 2 * |r₁ - r₂| = m * s * (3 * m * Q - 2 * m - 2) := by
      rw [← hRabs, ← hj, abs_mul]
      norm_num
    have h4 : m * s * (3 * m * Q - 2 * m - 2) < m * s * (8 * m + 8) := by
      have : 2 * |r₁ - r₂| < 8 * ((m + 1) * m * s) := by linarith
      linarith
    have h5 := lt_of_mul_lt_mul_left h4 (by positivity : 0 ≤ m * s)
    linarith
  · have hMpos : 0 < M := by rw [hM]; positivity
    have hMN : M ≤ |M * N| := by
      rw [abs_mul, abs_of_pos hMpos]
      exact le_mul_of_one_le_right hMpos.le (Int.one_le_abs hN)
    have hMN2 : |M * N| ≤ 2 * |r₁ - r₂| + m * s * (3 * m * Q - 2 * m - 2) := by
      rw [← hRabs, show M * N = 2 * (r₁ - r₂) - R by linarith]
      have e1 := le_abs_self (r₁ - r₂)
      have e2 := neg_abs_le (r₁ - r₂)
      have e3 := le_abs_self R
      have e4 := neg_abs_le R
      rw [abs_le]
      constructor <;> linarith
    have hsQ : 24 * s ≤ m := by nlinarith
    have hA : 24 * ((m + 1) * m * s) ≤ (m + 1) * m * m := by
      have := mul_le_mul_of_nonneg_left hsQ hmm.le
      linarith
    have hB : m * m * (6 * s * Q) ≤ m * m * m := mul_le_mul_of_nonneg_left hsz (by positivity)
    have hD' : m * m ≤ m * m * m := le_mul_of_one_le_right (by positivity) (by omega)
    linarith

/-- E5 from an end that reaches `P + 4qd + 6` -/
theorem l12_core {d P x q : ℕ} {τ ζ : ℤ} (hP : P.Prime) (hP2 : P ≠ 2) (hd : 1 ≤ d) (hx1 : 1 ≤ x)
    (hxm : x < d * P) (hq : 1 ≤ q) (hτ : τ ≠ 0) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = ((d * P : ℕ) : ℤ) * ζ + τ)
    (hqd : 4 ≤ q * d) (hsize : 6 * |τ| * q * (d : ℤ) ^ 2 ≤ ((d * P : ℕ) : ℤ))
    (hend : JGe (d * P + 1) x (P + 4 * q * d + 6) ∨ KGe (d * P + 1) x (P + 4 * q * d + 6)) : False := by
  have hP3 : 3 ≤ P := by have := hP.two_le; omega
  have hm2 : 2 ≤ d * P := by nlinarith
  obtain ⟨K₁, hinj⟩ :=
    e2_cube_inj (m := d * P) (x := x) (E := P + 4 * q * d + 6) hm2 hx1 hxm (by omega) hend
  set m : ℤ := ((d * P : ℕ) : ℤ) with hmdef
  push_cast at hinj
  have hmdP : m = (d : ℤ) * P := by rw [hmdef]; push_cast; ring
  have hdZ : (1 : ℤ) ≤ d := by exact_mod_cast hd
  have hqZ : (1 : ℤ) ≤ q := by exact_mod_cast hq
  have hD4 : (4 : ℤ) ≤ q * d := by exact_mod_cast hqd
  have hPpos : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have hP3Z : (3 : ℤ) ≤ P := by exact_mod_cast hP3
  have hτ1 : 1 ≤ |τ| := Int.one_le_abs hτ
  -- sizes: `6|τ| ≤ P`, `m ≥ 24`
  have hqd2 : (d : ℤ) ≤ q * d ^ 2 := by
    have := mul_le_mul_of_nonneg_left (show (1 : ℤ) ≤ q * d by linarith) (show (0 : ℤ) ≤ d by linarith)
    linarith
  have hτd : (d : ℤ) * (6 * |τ|) ≤ (d : ℤ) * P := by
    rw [← hmdP]
    have := mul_le_mul_of_nonneg_left hqd2 (show (0 : ℤ) ≤ 6 * |τ| by positivity)
    linarith
  have hτP : 6 * |τ| ≤ P := le_of_mul_le_mul_left hτd (by omega)
  have hm24 : 24 ≤ m := by
    have hτd1 : 1 ≤ |τ| * d := by nlinarith
    have h1 : (q : ℤ) * d * 6 ≤ (q : ℤ) * d * 6 * (|τ| * d) :=
      le_mul_of_one_le_right (by positivity) hτd1
    linarith
  -- `2τ` is prime to `P`
  have hcopN : Int.gcd (2 * τ) P = 1 := by
    change Nat.gcd (2 * τ).natAbs P = 1
    have hlt : (2 * τ).natAbs < P := by
      have h2 : |2 * τ| < P := by
        rw [abs_mul, show |(2 : ℤ)| = 2 by norm_num]
        linarith
      have h3 : ((2 * τ).natAbs : ℤ) < P := by rw [Int.natCast_natAbs]; exact h2
      exact_mod_cast h3
    have hn : (2 * τ).natAbs ≠ 0 := Int.natAbs_ne_zero.2 (by omega)
    exact Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hP).2
      (fun h => by have := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) h; omega))
  have hB := Int.gcd_eq_gcd_ab (2 * τ) P
  rw [hcopN, Nat.cast_one] at hB
  -- the wall point `k₁ ∈ [K₁ + qd, K₁ + qd + P − 1]`
  obtain ⟨c, hc⟩ : ∃ c : ℤ, c = τ * (2 * (q * d) - 1) + 2 * ζ := ⟨_, rfl⟩
  obtain ⟨k₀, hk₀⟩ : ∃ k₀ : ℤ, k₀ = -c * Int.gcdA (2 * τ) P := ⟨_, rfl⟩
  obtain ⟨L, hL⟩ : ∃ L : ℤ, L = K₁ + q * d := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r : ℤ, r = (k₀ - L) % P := ⟨_, rfl⟩
  have hr0 : 0 ≤ r := hr ▸ Int.emod_nonneg _ hPpos.ne'
  have hr1 : r < P := hr ▸ Int.emod_lt_of_pos _ hPpos
  have hrdef : r = k₀ - L - P * ((k₀ - L) / P) := by rw [hr]; exact Int.emod_def _ _
  obtain ⟨k₁, hk₁⟩ : ∃ k₁ : ℤ, k₁ = L + r := ⟨_, rfl⟩
  obtain ⟨s, hs⟩ : ∃ s : ℤ, τ * (2 * k₁ + 2 * q * d - 1) + 2 * ζ = P * s :=
    ⟨c * Int.gcdB (2 * τ) P - 2 * τ * ((k₀ - L) / P), by
      linear_combination (2 * τ) * hk₁ + (2 * τ) * hrdef + (2 * τ) * hk₀ - hc + c * hB⟩
  -- the four indices lie in the distinct range
  have hX : (q : ℤ) * ((x : ℤ) ^ 3) = m * ζ + τ := hrel
  have i1 : K₁ ≤ k₁ - q * d := by linarith
  have i2 : k₁ + 3 * (q * d) ≤ K₁ + (P + 4 * q * d + 6) - 7 := by linarith
  have hne1 : F12S.C70.lab m ((x : ℤ) ^ 3) (k₁ + 2 * q * d * 1) ≠ F12S.C70.lab m ((x : ℤ) ^ 3) k₁ := by
    intro h
    have := hinj _ _ (by linarith) (by linarith) (by linarith) (by linarith) h
    linarith
  have hne2 : F12S.C70.lab m ((x : ℤ) ^ 3) (k₁ - q * d + 2 * q * d * 2) ≠
      F12S.C70.lab m ((x : ℤ) ^ 3) (k₁ - q * d) := by
    intro h
    have := hinj _ _ (by linarith) (by linarith) (by linarith) (by linarith) h
    linarith
  have hm0 : (0 : ℤ) < m := by omega
  simp only [e2_lab hm0] at hne1 hne2
  have hb : (0 : ℤ) < m + 1 := by omega
  have hM : (0 : ℤ) < m ^ 3 := by positivity
  have hs1 : τ * (2 * k₁ + 2 * q * d * 1 - 1) + 2 * ζ = P * s := by rw [mul_one]; exact hs
  have hs2 : τ * (2 * (k₁ - q * d) + 2 * q * d * 2 - 1) + 2 * ζ = P * s := by
    rw [show 2 * (k₁ - q * d) + 2 * q * d * 2 = 2 * k₁ + 2 * q * d by ring]; exact hs
  have f1 := e2_shift hb hM (l12_cong k₁ 1 hmdP hX hs1) hne1
  have f2 := e2_shift hb hM (l12_cong (k₁ - q * d) 2 hmdP hX hs2) hne2
  obtain ⟨j, hj⟩ := e2_diff (b := m + 1) (M := m ^ 3) (A₁ := e2_A m ((x : ℤ) ^ 3) k₁)
    (A₂ := e2_A m ((x : ℤ) ^ 3) (k₁ - q * d)) (δ := e2_A m ((x : ℤ) ^ 3) k₁ - e2_A m ((x : ℤ) ^ 3) (k₁ - q * d))
    (c := 0) (by ring)
  have hG := l12_cong2 k₁ hmdP hX hs
  have hsz : 6 * |(d : ℤ) * τ| * (q * d) ≤ m := by
    rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ d)]
    have : 6 * ((d : ℤ) * |τ|) * (q * d) = 6 * |τ| * q * (d : ℤ) ^ 2 := by ring
    rw [this]
    exact hsize
  have hMne : m ^ 3 ≠ 0 := hM.ne'
  exact l12_num (M := m ^ 3) (e := (d : ℤ) * τ) (Q := q * d) rfl hm24 hD4 hsz (mul_ne_zero (by omega) hτ)
    (Int.emod_nonneg _ hMne) (Int.emod_lt_of_pos _ hM) (Int.emod_nonneg _ hMne) (Int.emod_lt_of_pos _ hM)
    (by ring) (by ring) rfl f1 f2
    (N := (m + 1) * (d * (2 * k₁ - q * d - 1) * ζ + s) + 2 * j - 3 * τ * q * d ^ 2)
    (by linear_combination 2 * hj + (m + 1) * hG)

/-- **E5** `wallW` (XII14 Lemma W and Corollary W, every cofactor `d`): if `q·x³ = m·ζ + τ`, `m = d·P`, `P` an odd
prime, `τ ≠ 0`, `q·d ≥ 4` and `6·|τ|·q·d² ≤ m`, no end of `x` reaches `P + 4qd + 6` -/
theorem wallW {d P x q : ℕ} {τ ζ : ℤ} (hP : P.Prime) (hP2 : P ≠ 2) (hd : 1 ≤ d) (hx1 : 1 ≤ x) (hxm : x < d * P)
    (hq : 1 ≤ q) (hτ : τ ≠ 0) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = ((d * P : ℕ) : ℤ) * ζ + τ) (hqd : 4 ≤ q * d)
    (hsize : 6 * |τ| * q * (d : ℤ) ^ 2 ≤ ((d * P : ℕ) : ℤ)) :
    ¬ JGe (d * P + 1) x (P + 4 * q * d + 6) ∧ ¬ KGe (d * P + 1) x (P + 4 * q * d + 6) :=
  ⟨fun h => l12_core hP hP2 hd hx1 hxm hq hτ hrel hqd hsize (Or.inl h),
    fun h => l12_core hP hP2 hd hx1 hxm hq hτ hrel hqd hsize (Or.inr h)⟩

end F12S.R11
