import F12S.Remaining11
import R13Check

namespace F12S.R13.Aud

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

theorem x1_I_le_one (z : ℝ) : x1_I z ≤ 1 := by
  sorry

theorem sub_kernel {B : ℝ} (hB : 1 ≤ B) (Δ : ℝ) (Hs : Finset ℤ)
    (hHs : ∀ n : ℤ, n ∉ Hs → Fmin ((n : ℝ) / B) = 0) :
    (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ B ∧
      ((∀ v : ℤ, 1 / 2 ≤ |B * (v : ℝ) - Δ|) →
        (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ 0) := by
  sorry

theorem sub_count {m k T : ℕ} (hm : 2 ≤ m) (hk : k ∣ m) (s ℓ a₀ : ℤ) (hg : Int.gcd s (m : ℤ) ∣ k) (i : ℕ) :
    (((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤
      (cg (Int.gcd s (m : ℤ)) : ℝ) * (1 + ((T : ℝ) - 1) * (Int.gcd s (m : ℤ) : ℝ) / k) := by
  sorry

theorem sub_mass {m n k : ℕ} (hm : 2 ≤ m) (hnk : n * k = m) (I : Finset ℕ) (α : ℕ → ℤ)
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (C : ℝ)
    (hC : ∀ i ∈ I, ((I.filter (fun i' : ℕ =>
        (α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨ (α i - α i' - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C)
    (Hs : Finset ℤ) (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 ≤
      ((m : ℝ) + 1) / n * (I.card * C) := by
  sorry

theorem med_sub {m n k T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hnk : n * k = m) (s ℓ a₀ : ℤ)
    (hg : Int.gcd s (m : ℤ) ∣ k) (I J : Finset ℕ) (hI : I ⊆ Finset.range T) (hJ : J ⊆ Finset.range T)
    (hIc : I.card = (T + 1) / 2) (hJc : J.card = (T + 1) / 2) (Hs : Finset ℤ)
    (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) ≤
      2 * (cg (Int.gcd s (m : ℤ)) : ℝ) * ((Int.gcd s (m : ℤ) : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by
  sorry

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
  sorry

theorem ubound_r {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst d ≤ k) (hk' : k ≤ klst d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ < uk k := by
  sorry

theorem red_exists {m : ℕ} (hm : 1 ≤ m) (X : ℤ) (h : ℕ) :
    ∃ (r : ℕ) (a : ℤ), 1 ≤ r ∧ Int.gcd a r = 1 ∧ (h : ℤ) * X * r = a * m := by
  sorry

theorem sub_r {i m d : ℕ} {Z : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 17)
    (hout : ¬ (m / (Kgrid d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r := by
  sorry

theorem cost13 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) {m T : ℝ} (hm : 9 * 2 ^ 21 ≤ m)
    (hT : 4439 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk (klst d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 := by
  sorry

theorem nest_sum {ι : Type*} (H : Finset ι) (a U : ι → ℝ) (ha : ∀ h ∈ H, 0 ≤ a h)
    (S : ℕ → ι → Prop) [∀ k, DecidablePred (S k)] (k₀ L : ℕ) (hkL : k₀ ≤ L) (u M : ℕ → ℝ) (Mtot : ℝ)
    (hu : ∀ k, k₀ ≤ k → k ≤ L → u (k + 1) ≤ u k) (hu0 : 0 ≤ u (L + 1))
    (hin : ∀ h ∈ H, U h ≤ u k₀)
    (hout : ∀ k, k₀ ≤ k → k ≤ L → ∀ h ∈ H, ¬ S k h → U h ≤ u (k + 1))
    (hM : ∀ k, k₀ ≤ k → k ≤ L → ∑ h ∈ H.filter (S k), a h ≤ M k)
    (htot : ∑ h ∈ H, a h ≤ Mtot) :
    ∑ h ∈ H, a h * U h ≤ ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * M k + u (L + 1) * Mtot := by
  sorry

theorem claim13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by
  sorry

theorem freq13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by
  sorry

theorem theta13 {U θ T M R γ : ℝ} (hγ : 221 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 1024) (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 21 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4439 / 100000) * (M * θ)) ^ 2 ≤ R * √R := by
  sorry

theorem inv_odd {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t := by
  sorry

theorem inv_even {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

theorem refl_int13 {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False := by
  sorry

theorem three_centres {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 324 * ((m : ℤ) + 1) * d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (36 * d)) + 18 * q + 6 ≤ E39 m) : False := by
  sorry

theorem two_centres {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hX : X = 9 * Z) (hZ : Odd Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 3 * (m / 36) + 2 * q + 6 ≤ E39 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 72 * ((m : ℤ) + 1) * |t| := by
  sorry

theorem end_rows13 {i x : ℕ} (hi21 : 21 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y := by
  sorry

theorem end_tested13 {i d x y : ℕ} (hi21 : 21 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

theorem nec_even {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 9 ∧ i ≤ 26 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 1261000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  sorry

theorem labC_sound {m : ℕ} (hm : 0 < m) (x k : ℕ) :
    ((R13K.labC m x k : ℕ) : ℤ) = digit m (phase m x (k : ℤ) / m) := by
  sorry

theorem labCn_sound {m : ℕ} (hm : 0 < m) (x n : ℕ) :
    ((R13K.labCn m x n : ℕ) : ℤ) = digit m (phase m x (-(n : ℤ)) / m) := by
  sorry

theorem labS_sound {m : ℕ} (hm : 0 < m) (x a : ℕ) :
    ((R13K.labS m x a : ℕ) : ℤ) = square m x 1 (a : ℤ) := by
  sorry

theorem labSn_sound {m : ℕ} (hm : 0 < m) (x a : ℕ) (ha : 1 ≤ a) :
    ((R13K.labSn m x a : ℕ) : ℤ) = square m x (-1) (a : ℤ) := by
  sorry

theorem ends_sound {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E39 m)
    (h : R13K.endsOK i m x = true) : ¬ KGe (m + 1) x (E39 m) ∧ ¬ JGe (m + 1) x (E39 m) := by
  sorry

theorem cube_root_unique {a y r : ℕ} (hy : Odd y) (hr : Odd r)
    (h : y ^ 3 % 2 ^ a = r ^ 3 % 2 ^ a) : y % 2 ^ a = r % 2 ^ a := by
  sorry

theorem chkCT_sound {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R13K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 9 * 2 ^ i)
    (hcong : c * y ^ 3 % (9 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    h * y + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) (h * y) = true := by
  sorry

theorem chkT_sound {i h c B fuel τ₀ : ℕ} (hchk : R13K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R13K.chkCT i h c ((9 * 2 ^ i + τ - B) % (9 * 2 ^ i)) = true := by
  sorry

theorem chkJ_sound {i h fuel j₀ : ℕ} (hchk : R13K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R13K.chkT i 3 (3 * j) 49 99 0 else R13K.chkT i h (j / Nat.gcd j 9) 178 357 0) = true := by
  sorry

theorem chkU_sound {i fuel u₀ : ℕ} (hchk : R13K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true := by
  sorry

theorem fin_of_runs {i : ℕ} (hi21 : 21 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 1 (j / Nat.gcd j 9) 178 357 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 143 → R13K.chkT i 2 (j / Nat.gcd j 9) 178 357 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 3 (3 * j) 49 99 0 = true)
    (h6 : i ≤ 26 → ∀ u, u < 210166 →
      R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i) (hn : Nec i d (Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by
  sorry

theorem fin13 {i d x y : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i)
    (hn : Nec i d (Zrow d y)) : x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by
  sorry

theorem inv13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    (∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t) ∨
      (∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
        (q : ℤ) * Z = (m : ℤ) * H + t) := by
  sorry

theorem nec13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) : Nec i d Z := by
  sorry

theorem m_big {i : ℕ} (hi21 : 21 ≤ i) : 18874368 ≤ 9 * 2 ^ i := by
  sorry

theorem y_odd {i : ℕ} (hi : 1 ≤ i) : Odd (3 * 2 ^ i - 1) := by
  sorry

theorem ends40 {i x : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hx3 : x + 3 ≠ 9 * 2 ^ i) :
    ¬ (JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) := by
  sorry

theorem c12_40_R13 : Field40 := by
  sorry

end F12S.R13.Aud

open Lean Elab Command Meta in
run_cmd liftTermElabM do
  let env ← getEnv
  for n in [`x1_I_le_one, `sub_kernel, `sub_count, `sub_mass, `med_sub, `seg_cert13, `ubound_r, `red_exists, `sub_r, `cost13, `nest_sum, `claim13, `freq13, `theta13, `inv_odd, `inv_even, `refl_int13, `three_centres, `two_centres, `end_rows13, `end_tested13, `nec_even, `labC_sound, `labCn_sound, `labS_sound, `labSn_sound, `ends_sound, `cube_root_unique, `chkCT_sound, `chkT_sound, `chkJ_sound, `chkU_sound, `fin_of_runs, `fin13, `inv13, `nec13, `m_big, `y_odd, `ends40, `c12_40_R13] do
    let a := (env.find? (`F12S.R13.Aud ++ n)).get!
    let b := (env.find? (`F12S.R13 ++ n)).get!
    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams}"
  let fld := (env.find? `F12S.Remaining11.c12_40).get!.type
  let d := (env.find? `F12S.R13.Field40).get!.value!
  let th := (env.find? `F12S.R13.c12_40_R13).get!.type
  match fld with
  | .forallE _ _ body _ => logInfo m!"FIELD closed {!body.hasLooseBVars} alpha {body == d} strict {body.equal d} thm_is_Field40 {th == .const `F12S.R13.Field40 []}"
  | _ => logInfo m!"FIELD unexpected"

example (R : F12S.Remaining11) : F12S.R13.Field40 := R.c12_40
example : ∀ i, 21 ≤ i → i ≤ 57 → F12S.NoTwoRun (9 * 2 ^ i + 1) := F12S.R13.c12_40_R13

#print axioms F12S.R13.x1_I_le_one
#print axioms F12S.R13.sub_kernel
#print axioms F12S.R13.sub_count
#print axioms F12S.R13.sub_mass
#print axioms F12S.R13.med_sub
#print axioms F12S.R13.seg_cert13
#print axioms F12S.R13.ubound_r
#print axioms F12S.R13.red_exists
#print axioms F12S.R13.sub_r
#print axioms F12S.R13.cost13
#print axioms F12S.R13.nest_sum
#print axioms F12S.R13.claim13
#print axioms F12S.R13.freq13
#print axioms F12S.R13.theta13
#print axioms F12S.R13.inv_odd
#print axioms F12S.R13.inv_even
#print axioms F12S.R13.refl_int13
#print axioms F12S.R13.three_centres
#print axioms F12S.R13.two_centres
#print axioms F12S.R13.end_rows13
#print axioms F12S.R13.end_tested13
#print axioms F12S.R13.nec_even
#print axioms F12S.R13.labC_sound
#print axioms F12S.R13.labCn_sound
#print axioms F12S.R13.labS_sound
#print axioms F12S.R13.labSn_sound
#print axioms F12S.R13.ends_sound
#print axioms F12S.R13.cube_root_unique
#print axioms F12S.R13.chkCT_sound
#print axioms F12S.R13.chkT_sound
#print axioms F12S.R13.chkJ_sound
#print axioms F12S.R13.chkU_sound
#print axioms F12S.R13.fin_of_runs
#print axioms F12S.R13.fin13
#print axioms F12S.R13.inv13
#print axioms F12S.R13.nec13
#print axioms F12S.R13.m_big
#print axioms F12S.R13.y_odd
#print axioms F12S.R13.ends40
#print axioms F12S.R13.c12_40_R13
