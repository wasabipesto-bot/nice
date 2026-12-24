import F12S.Remaining11
import R12F7Field
import R12K1Count
import R12K5aScal

namespace F12S.R12.Aud

open Real Finset F12S Lumen.Address F12S.R10

theorem phase_Fq (m x : ℕ) (k : ℤ) :
    phase m x k = Fq m ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / (m : ℝ) ^ 2) k := by
  sorry

theorem seg_high {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E) (h : KGe (m + 1) x E) :
    Seg m x E 1 1 (phase m x) 2 ((E : ℤ) - 5) := by
  sorry

theorem seg_low {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (h : JGe (m + 1) x E) :
    Seg m x E (-1) 3 (phase m x) (-(E : ℤ)) (-1) := by
  sorry

theorem quad_bounds {T r : ℕ} (hT : 1 ≤ T) (hr : 1 ≤ r) {A : ℤ} (hA : Int.gcd A r = 1) (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n) :
    let ηr : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(r : ℝ) * β + ηr - round ((r : ℝ) * β + ηr)|
    let Q : ℂ := ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)
    ‖Q‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖Q‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖Q‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    ‖Q‖ ≤ 1 / √(r : ℝ) * ∑ j ∈ Finset.range r, DT T (β + (ηr + j) / r) := by
  sorry

theorem cube_bounds {m : ℕ} (hm : 2 ≤ m) {X c₁ η : ℤ} (c₀ : ℝ) (hη : η = 1 ∨ η = -1) {T : ℕ} (hT : 1 ≤ T)
    (k₀ : ℤ) {h r : ℕ} {A : ℤ} (hr : 1 ≤ r) (hA : Int.gcd A r = 1) (hrel : (h : ℤ) * X * r = A * m)
    (hlin : (m : ℤ) ∣ h * c₁ * r) :
    let ηr : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(A : ℝ) / m + ηr - round ((A : ℝ) / m + ηr)|
    let U : ℂ := Ucub m (Fq m X c₁ η c₀) T k₀ h
    ‖U‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖U‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖U‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    ‖U‖ ≤ 1 / √(r : ℝ) * ∑ j ∈ Finset.range r, DT T (((η : ℝ) * A / m + ηr + j) / r) := by
  sorry

theorem seg_x1 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1
        (Fq (9 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1) := by
  sorry

theorem seg_x7 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1
        (Fq (9 * 2 ^ i) (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀)
        (((u + v + v + max u v : ℕ) : ℤ) + 4) (((2 * (u + v) + v : ℕ) : ℤ) - 1) := by
  sorry

theorem refl_int {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False := by
  sorry

theorem refl_half {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq143 : q ≤ 143) (ht : Odd t) (ht700 : |t| ≤ 700) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False := by
  sorry

theorem seg_cert {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

theorem even_small {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kgrid d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ h‖ < 13 / 10000 := by
  sorry

theorem grid_cert {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
        2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖
      + 13 / 10000 * (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

theorem odd_rel {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 143 ∧ |t| ≤ 700 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

theorem w72_le {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 143) :
    min 1 (2 * Fmin ((j : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 j : ℚ) : ℝ) := by
  sorry

theorem five {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 143) (ht0 : t ≠ 0)
    (ht : |t| ≤ 700) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S5q d q t.natAbs := by
  sorry

theorem tab_complete {d q t : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) (hadm : Adm d q t)
    (h5 : (44 / 100 : ℚ) ≤ S5q d q t) : (q, t) ∈ Tab d := by
  sorry

theorem pairs {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d := by
  sorry

theorem count2 {P H₀ S R : ℕ} (hP : 1 ≤ P) (hH : 1 ≤ H₀) (hS : 1 ≤ S) (hSP : S ≤ P) (hR : 1 ≤ R) (hRP : R ≤ P)
    {s : ℤ} (hs : IsCoprime s (P : ℤ)) (Zf : ℤ → ℤ) (u₀ z₀ h₀ : ℤ) {Bq : ℝ}
    (h8 : ∀ a₀ : ℤ, ¬ (P : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * (Zf j : ℝ) / P)‖ ≤ Bq) :
    let Mm : ℝ := ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S), tri S h₀ h * triP P R z₀ (u₀ + h * s)
    let cnt : ℝ := ∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S),
      if (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 then tri H₀ 0 j * tri S h₀ h * triP P R z₀ (u₀ + h * s) else 0
    |cnt - (H₀ : ℝ) ^ 2 * Mm / P| ≤ Bq * S * R := by
  sorry

theorem quad2 {k H₀ : ℕ} (hH : 1 ≤ H₀) (hHP : 1600 * H₀ ≤ 2 ^ k) {U V c : ℤ}
    (hUV : Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) :
    ∀ a₀ : ℤ, ¬ ((2 ^ k : ℕ) : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀,
          (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * ((U * (j * (j - 1) / 2) + V * j + c : ℤ) : ℝ) / ((2 ^ k : ℕ) : ℝ))‖ ≤
        (H₀ : ℝ) * √((2 ^ k : ℕ) : ℝ) := by
  sorry

theorem mass2 {k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ) :
    (5 / 100 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn (2 ^ k)) z₀ (u₀ + h * s) := by
  sorry

theorem sep_noncube {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 9) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt d i| := by
  sorry

theorem count_setup {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (9 * 2 ^ i) x (E39 (9 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * (y : ℤ) ^ 2)) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2) →
        lo ≤ k₀ + (q : ℤ) * (lamc d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr d : ℤ) * h ∧ p₀ + (lstr d : ℤ) * h ≤ A + (E39 (9 * 2 ^ i) : ℤ) - 5 ∧
        digit (9 * 2 ^ i) (phase (9 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc d : ℤ) * j) / ((9 * 2 ^ i : ℕ) : ℝ)) =
          square (9 * 2 ^ i) x ε (p₀ + (lstr d : ℤ) * h) := by
  sorry

theorem count_end {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) : False := by
  sorry

theorem cube_shape {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) :
    ∃ (h : ℕ) (e : ℤ), Shape39 q h e ∧
      3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e := by
  sorry

theorem arc_all {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape39 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  sorry

theorem arc_hit {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape39 q h e)
    (hx : 3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i) (hok : ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))) : False := by
  sorry

theorem cube_end {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) : False := by
  sorry

theorem end_rows {i x : ℕ} (hi58 : 58 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y := by
  sorry

theorem end_tested {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

theorem tab_split {d : ℕ} (hd : d ≠ 9) {p : ℕ × ℕ} (hp : p ∈ Tab d) : p ∈ CubeTab d ∨ p ∈ NonCube d := by
  sorry

theorem no_end_12 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) : False := by
  sorry

theorem end_row3 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 9 x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    (3 * (y : ℤ) ^ 3) % 512 ∈ Lumen.NineDyadic.ends := by
  sorry

theorem interior {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    Lumen.NineDyadic.middle (A : ℤ) (C : ℤ) % 512 ∈ Lumen.NineDyadic.interiors ∧
      Lumen.NineDyadic.middle (C : ℤ) (A : ℤ) % 512 ∈ Lumen.NineDyadic.interiors := by
  sorry

theorem two_run_data {i n u v a c : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c) (ha0 : a ≠ 0)
    (hab : a < 9 * 2 ^ i + 1) (hcb : c < 9 * 2 ^ i + 1)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a)
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    ∃ A C : ℕ, a = 3 * A ∧ c = 3 * C ∧ Odd A ∧ Odd C ∧ 3 * A < 9 * 2 ^ i ∧ 3 * C < 9 * 2 ^ i ∧
      E39 (9 * 2 ^ i) ≤ u ∧ E39 (9 * 2 ^ i) ≤ v ∧
      KGe (9 * 2 ^ i + 1) (3 * A) (E39 (9 * 2 ^ i)) ∧ JGe (9 * 2 ^ i + 1) (3 * C) (E39 (9 * 2 ^ i)) := by
  sorry

theorem digit_sum {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hA : Odd A) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    1 ≤ 5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ∧
      5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ≤ 4 ∧
      (n : ℤ) ≡ 3 * ((A : ℤ) * (u : ℤ) + (C : ℤ) * (v : ℤ)) [ZMOD 512] ∧
      (512 : ℤ) ∣ (n : ℤ) ^ 2 * ((n : ℤ) + 1) := by
  sorry

theorem c12_39_R12 : Field39 := by
  sorry

end F12S.R12.Aud

open Lean Meta in
def audStrip : Nat → Expr → Expr → MetaM Bool
  | 0, _, _ => return false
  | fuel+1, .forallE nm t b bi, .forallE nm2 t2 b2 bi2 => do
      if nm2 == `hBq then
        logInfo m!"COUNT2PRIME extra hypothesis {nm2} : {t2}"
        return b2.lowerLooseBVars 1 1 == b
      else if t == t2 && nm == nm2 && bi == bi2 then audStrip fuel b b2 else return false
  | _, _, _ => return false

open Lean Elab Command Meta in
run_cmd liftTermElabM do
  let env ← getEnv
  for n in [`phase_Fq, `seg_high, `seg_low, `quad_bounds, `cube_bounds, `seg_x1, `seg_x7, `refl_int, `refl_half, `seg_cert, `even_small, `grid_cert, `odd_rel, `w72_le, `five, `tab_complete, `pairs, `quad2, `mass2, `sep_noncube, `count_setup, `count_end, `cube_shape, `arc_all, `arc_hit, `cube_end, `end_rows, `end_tested, `tab_split, `no_end_12, `end_row3, `interior, `two_run_data, `digit_sum, `c12_39_R12] do
    let a := (env.find? (`F12S.R12.Aud ++ n)).get!
    let b := (env.find? (`F12S.R12 ++ n)).get!
    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams}"
  -- the false frozen count2: k1_count2_false has the type ¬ (frozen count2)
  let c := (env.find? `F12S.R12.Aud.count2).get!
  let k := (env.find? `F12S.R12.k1_count2_false).get!
  logInfo m!"K1NEG alpha {k.type == mkNot c.type} strict {k.type.equal (mkNot c.type)}"
  -- count2' = frozen count2 with one more hypothesis (hBq : 0 ≤ Bq) after h8
  let p := (env.find? `F12S.R12.count2').get!
  logInfo m!"COUNT2PRIME equal-after-removing-hBq {← audStrip 200 c.type p.type}"
  -- the field
  let fld := (env.find? `F12S.Remaining11.c12_39).get!.type
  let d := (env.find? `F12S.R12.Field39).get!.value!
  let th := (env.find? `F12S.R12.c12_39_R12).get!.type
  match fld with
  | .forallE _ _ body _ => logInfo m!"FIELD closed {!body.hasLooseBVars} alpha {body == d} strict {body.equal d} thm_is_Field39 {th == .const `F12S.R12.Field39 []}"
  | _ => logInfo m!"FIELD unexpected"

example (R : F12S.Remaining11) : F12S.R12.Field39 := R.c12_39
example : ∀ i, 58 ≤ i → F12S.NoTwoRun (9 * 2 ^ i + 1) := F12S.R12.c12_39_R12

#print axioms F12S.R12.phase_Fq
#print axioms F12S.R12.seg_high
#print axioms F12S.R12.seg_low
#print axioms F12S.R12.quad_bounds
#print axioms F12S.R12.cube_bounds
#print axioms F12S.R12.seg_x1
#print axioms F12S.R12.seg_x7
#print axioms F12S.R12.refl_int
#print axioms F12S.R12.refl_half
#print axioms F12S.R12.seg_cert
#print axioms F12S.R12.even_small
#print axioms F12S.R12.grid_cert
#print axioms F12S.R12.odd_rel
#print axioms F12S.R12.w72_le
#print axioms F12S.R12.five
#print axioms F12S.R12.tab_complete
#print axioms F12S.R12.pairs
#print axioms F12S.R12.quad2
#print axioms F12S.R12.mass2
#print axioms F12S.R12.sep_noncube
#print axioms F12S.R12.count_setup
#print axioms F12S.R12.count_end
#print axioms F12S.R12.cube_shape
#print axioms F12S.R12.arc_all
#print axioms F12S.R12.arc_hit
#print axioms F12S.R12.cube_end
#print axioms F12S.R12.end_rows
#print axioms F12S.R12.end_tested
#print axioms F12S.R12.tab_split
#print axioms F12S.R12.no_end_12
#print axioms F12S.R12.end_row3
#print axioms F12S.R12.interior
#print axioms F12S.R12.two_run_data
#print axioms F12S.R12.digit_sum
#print axioms F12S.R12.c12_39_R12
#print axioms F12S.R12.count2'
#print axioms F12S.R12.k1_count2_false
#print axioms F12S.R12.k5a_scalars
