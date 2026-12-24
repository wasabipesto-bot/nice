import F12S.Remaining11
import R11F2Final
import Lean

namespace F12S.R11.Aud

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

theorem cert_cross {m x E : ℕ} {ε A lo hi : ℤ} {F : ℤ → ℝ} (hm : 2 ≤ m) (hW : CrossWin m x E ε A F lo hi)
    {T : ℕ} (hT : 1 ≤ T) {k₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi)
    (S : Finset ℤ) (hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a ≤ 1) :
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

theorem gauss_gen {m T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ)
    (hF : ∀ k : ℤ, F k = (X : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ) (k₀ h : ℤ) :
    let r : ℕ := m / Nat.gcd m (h * X).natAbs
    (T ≤ r → ‖Ugen m F T k₀ h‖ ≤ √(r : ℝ) / T) ∧
    (r = 1 → ‖Ugen m F T k₀ h‖ = DT T ((h : ℝ) * β / m)) := by
  sorry

theorem xii2_lemma5_val {m n u v a c : ℕ} (hm : 16000000 < m) (h4 : 4 ∣ m) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hae : Even a) (hce : Even c) : 2 * n.factorization 2 + 1 = m.factorization 2 := by
  sorry

theorem wtab_bound {P : ℕ} (hP2 : 2000000 ≤ P) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 15) :
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤ ((wtab j : ℚ) : ℝ) := by
  sorry

theorem mid7_digit {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) {kn : ℕ} (hk1 : cut7 u v + 4 ≤ kn)
    (hk2 : kn + 1 ≤ cut7 u v + min u v) (hX : ¬ (m : ℤ) ∣ X7 a c) :
    digit m (Fcut m a c u v (cut7 u v) (kn : ℤ) / m) = ((dig (m + 1) (n ^ 3) kn : ℕ) : ℤ) := by
  sorry

theorem mid_quad {m a c u v : ℕ} (hu : 1 ≤ u) (hv : 1 ≤ v) (hae : Even a) (hce : Even c) :
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v v k =
        (X1 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X1 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) ∧
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v (cut7 u v) k =
        (X7 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X7 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) := by
  sorry

theorem cross_windows {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) (hu : 8 ≤ u) (hv : 8 ≤ v) :
    CrossWin m a u 1 1 (phase m c) (-(v : ℤ)) (-1) ∧
    CrossWin m c v (-1) 3 (phase m a) 2 ((u : ℤ) - 5) ∧
    (¬ (m : ℤ) ∣ X1 a c →
      CrossWin m a u 1 1 (Fcut m a c u v v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1) ∧
      CrossWin m c v (-1) 3 (Fcut m a c u v v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1)) ∧
    (¬ (m : ℤ) ∣ X7 a c →
      CrossWin m a u 1 1 (Fcut m a c u v (cut7 u v)) ((cut7 u v : ℤ) + 4) ((cut7 u v : ℤ) + min u v - 1) ∧
      CrossWin m c v (-1) 3 (Fcut m a c u v (cut7 u v)) ((cut7 u v : ℤ) + 4)
        ((cut7 u v : ℤ) + min u v - 1)) := by
  sorry

theorem tri_mass {P H : ℕ} (hP1 : 1 ≤ P) (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (e : ℕ) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
        ‖∑ n ∈ Finset.Icc (-(H : ℤ)) H, (triA H pert n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ ≤
      (if pert then (849 / 1000 : ℝ) else 1) * (2 * (P : ℝ)) * H / 2 := by
  sorry

theorem count2P {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {A B Cc s c : ℤ} (hA : ¬ (P : ℤ) ∣ A) (hAB : Odd (A + B))
    (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s) {H S R : ℕ} (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H)
    (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    let Q : ℤ → ℤ := fun n => A * n ^ 2 + B * n + Cc
    |(∑ n ∈ Finset.Icc (-(H : ℤ)) H, ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S),
        if (Q n - c - p * s) % (N : ℤ) = 0 then triA H pert n * triW S p₀ p * triPer N R z₀ (Q n) else 0) -
      (if pert then (7 / 8 : ℝ) else 1) * ((H : ℝ) ^ 2 / N) *
        ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s)| ≤
      (if pert then (849 / 1000 : ℝ) else 1) * √(P : ℝ) * H * S * R := by
  sorry

theorem overlap9 {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {s c : ℤ} (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s)
    {S R J V : ℕ} (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (hJ1 : 1 ≤ J) (hJ : 1000 * J ≤ 2 * P)
    (hV1 : 1 ≤ V) (hV : 1000 * V ≤ 2 * P)
    (hsep : ∀ r n : ℤ, r ≠ 0 → |r| ≤ J → (V : ℤ) ≤ |r * s - n * P|) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    (S : ℝ) ^ 2 * (R : ℝ) ^ 2 / N - (R : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) -
        (S : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2) ≤
      ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s) := by
  sorry

theorem arc_hit {P ys : ℕ} (hP : 0 < P) (hys : Odd ys) {εs : ℤ} (hεs : εs = 1 ∨ εs = -1) :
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
        digit (8 * P) (phase (8 * P) (2 * y) k / ((8 * P : ℕ) : ℝ)) = square (8 * P) (2 * ys) εs a := by
  sorry

theorem wallW {d P x q : ℕ} {τ ζ : ℤ} (hP : P.Prime) (hP2 : P ≠ 2) (hd : 1 ≤ d) (hx1 : 1 ≤ x) (hxm : x < d * P)
    (hq : 1 ≤ q) (hτ : τ ≠ 0) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = ((d * P : ℕ) : ℤ) * ζ + τ) (hqd : 4 ≤ q * d)
    (hsize : 6 * |τ| * q * (d : ℤ) ^ 2 ≤ ((d * P : ℕ) : ℤ)) :
    ¬ JGe (d * P + 1) x (P + 4 * q * d + 6) ∧ ¬ KGe (d * P + 1) x (P + 4 * q * d + 6) := by
  sorry

theorem odd_class8 {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    (∃ (q : ℕ) (A τ : ℤ), Odd q ∧ q ≤ 15 ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 300 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧ (x : ℤ) ^ 3 = 8 * P * A + τ) := by
  sorry

theorem odd_caseI8 {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hq : Odd q) (hq15 : q ≤ 15)
    (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  sorry

theorem odd_caseII8 {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ) : False := by
  sorry

theorem odd_ends8 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : OddEnds8 P := by
  sorry

theorem end_ineq {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hev : Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ¬ P ∣ x ∧ Ineq7 P (127 / 1000) (((x / 2 : ℕ) : ℤ) ^ 3) := by
  sorry

theorem rel_of_ineq {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ} (hZ : ¬ (P : ℤ) ∣ Z) {err : ℝ}
    (herr : err ≤ 127 / 1000) (h7 : Ineq7 P err Z) :
    ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 9 ∧ Q ≠ 8 ∧ (err ≤ 95 / 1000 → Q ≤ 7) ∧ Int.gcd h Q = 1 ∧ t ≠ 0 ∧
      |t| ≤ 17 ∧ (Even Q → |t| ≠ 16) ∧ (Q : ℤ) * Z = 8 * P * h + t := by
  sorry

theorem end_Qodd {P x Q : ℕ} {h t : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hQo : Odd Q) (hQ9 : Q ≤ 9)
    (ht0 : t ≠ 0) (ht : |t| ≤ 17) (hrel : (Q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 8 * P * h + t) : False := by
  sorry

theorem even_end_list {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ∃ (Q : ℕ) (h t : ℤ), EndRel P (x / 2) Q h t := by
  sorry

theorem top_ends8 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : TopEnds8 P := by
  sorry

theorem pair_shape {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (ha : a < 8 * P + 1) (hc : c < 8 * P + 1)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n) :
    PairShape P u v a c := by
  sorry

theorem mid_ineq {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) :
    (¬ (P : ℤ) ∣ Z7 a c → Ineq7 P (95 / 1000) (Z7 a c)) ∧
    (¬ (P : ℤ) ∣ Z1 a c → Ineq7 P (95 / 1000) (Z1 a c)) := by
  sorry

theorem pair_alg {P A C QA QC : ℕ} {hA tA hC tC : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hA1 : 1 ≤ A) (hA4 : A < 4 * P) (hC1 : 1 ≤ C) (hC4 : C < 4 * P) (hAC : A ≠ C)
    (hpar : ¬ (Even A ∧ Even C)) (hEA : EndRel P A QA hA tA) (hEC : EndRel P C QC hC tC)
    (hM7 : MidRel P (3 * (A : ℤ) ^ 2 * (C : ℤ) - 2 * (A : ℤ) ^ 3))
    (hM1 : MidRel P (3 * (A : ℤ) * (C : ℤ) ^ 2 - 2 * (C : ℤ) ^ 3)) :
    Odd A ∧ Odd C ∧ (QA = 4 ∨ QC = 4) ∧ (QA = 2 ∨ QA = 4) ∧ (QC = 2 ∨ QC = 4) ∧
      ((|tA| = QA ∧ |tC| = QC) ∨ (|tA| = 3 * QA ∧ |tC| = 3 * QC)) ∧
      ((P : ℤ) ∣ (C : ℤ) - A ∨ (P : ℤ) ∣ (C : ℤ) + A) := by
  sorry

theorem count_hit {P y ys Es Ec : ℕ} {h v₀ εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hy : Odd y) (hy4 : y < 4 * P) (hys : Odd ys) (hys4 : ys < 4 * P)
    (hrel : 2 * (y : ℤ) ^ 3 = 4 * P * h + v₀) (hh : Odd h) (hv : v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6)
    (hs6 : (P : ℤ) ∣ (ys : ℤ) ^ 6 - (v₀ / 2) ^ 2)
    (hns : (v₀ = 2 ∨ v₀ = -2) → ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2 - 1)
    (hEc : E8 P ≤ Ec) (hcw : (lo = 2 ∧ hi = (Ec : ℤ) - 5) ∨ (lo = -(Ec : ℤ) ∧ hi = -1))
    (hsw : (εs = 1 ∧ As = 1) ∨ (εs = -1 ∧ As = 3))
    (hlen : 8 * P ≤ 5 * Es + min (5 * Ec) (4 * P)) :
    ¬ CrossWin (8 * P) (2 * ys) Es εs As (phase (8 * P) (2 * y)) lo hi := by
  sorry

theorem special_digits {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx : x = 4 * P + 2 ∨ x = 4 * P - 2) :
    ¬ JGe (8 * P + 1) x (E8 P) ∧ ¬ KGe (8 * P + 1) x (E8 P) := by
  sorry

theorem pair_final {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) : False := by
  sorry

theorem c12_34_R11 : Field34 := by
  sorry

end F12S.R11.Aud

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  match env.find? `F12S.R11.Aud.cert_cross, env.find? `F12S.R11.cert_cross with
  | some a, some b => logInfo m!"cert_cross: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING cert_cross"
  match env.find? `F12S.R11.Aud.gauss_gen, env.find? `F12S.R11.gauss_gen with
  | some a, some b => logInfo m!"gauss_gen: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING gauss_gen"
  match env.find? `F12S.R11.Aud.xii2_lemma5_val, env.find? `F12S.R11.xii2_lemma5_val with
  | some a, some b => logInfo m!"xii2_lemma5_val: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING xii2_lemma5_val"
  match env.find? `F12S.R11.Aud.wtab_bound, env.find? `F12S.R11.wtab_bound with
  | some a, some b => logInfo m!"wtab_bound: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING wtab_bound"
  match env.find? `F12S.R11.Aud.mid7_digit, env.find? `F12S.R11.mid7_digit with
  | some a, some b => logInfo m!"mid7_digit: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING mid7_digit"
  match env.find? `F12S.R11.Aud.mid_quad, env.find? `F12S.R11.mid_quad with
  | some a, some b => logInfo m!"mid_quad: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING mid_quad"
  match env.find? `F12S.R11.Aud.cross_windows, env.find? `F12S.R11.cross_windows with
  | some a, some b => logInfo m!"cross_windows: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING cross_windows"
  match env.find? `F12S.R11.Aud.tri_mass, env.find? `F12S.R11.tri_mass with
  | some a, some b => logInfo m!"tri_mass: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING tri_mass"
  match env.find? `F12S.R11.Aud.count2P, env.find? `F12S.R11.count2P with
  | some a, some b => logInfo m!"count2P: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING count2P"
  match env.find? `F12S.R11.Aud.overlap9, env.find? `F12S.R11.overlap9 with
  | some a, some b => logInfo m!"overlap9: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING overlap9"
  match env.find? `F12S.R11.Aud.arc_hit, env.find? `F12S.R11.arc_hit with
  | some a, some b => logInfo m!"arc_hit: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING arc_hit"
  match env.find? `F12S.R11.Aud.wallW, env.find? `F12S.R11.wallW with
  | some a, some b => logInfo m!"wallW: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING wallW"
  match env.find? `F12S.R11.Aud.odd_class8, env.find? `F12S.R11.odd_class8 with
  | some a, some b => logInfo m!"odd_class8: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING odd_class8"
  match env.find? `F12S.R11.Aud.odd_caseI8, env.find? `F12S.R11.odd_caseI8 with
  | some a, some b => logInfo m!"odd_caseI8: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING odd_caseI8"
  match env.find? `F12S.R11.Aud.odd_caseII8, env.find? `F12S.R11.odd_caseII8 with
  | some a, some b => logInfo m!"odd_caseII8: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING odd_caseII8"
  match env.find? `F12S.R11.Aud.odd_ends8, env.find? `F12S.R11.odd_ends8 with
  | some a, some b => logInfo m!"odd_ends8: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING odd_ends8"
  match env.find? `F12S.R11.Aud.end_ineq, env.find? `F12S.R11.end_ineq with
  | some a, some b => logInfo m!"end_ineq: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING end_ineq"
  match env.find? `F12S.R11.Aud.rel_of_ineq, env.find? `F12S.R11.rel_of_ineq with
  | some a, some b => logInfo m!"rel_of_ineq: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING rel_of_ineq"
  match env.find? `F12S.R11.Aud.end_Qodd, env.find? `F12S.R11.end_Qodd with
  | some a, some b => logInfo m!"end_Qodd: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING end_Qodd"
  match env.find? `F12S.R11.Aud.even_end_list, env.find? `F12S.R11.even_end_list with
  | some a, some b => logInfo m!"even_end_list: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING even_end_list"
  match env.find? `F12S.R11.Aud.top_ends8, env.find? `F12S.R11.top_ends8 with
  | some a, some b => logInfo m!"top_ends8: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING top_ends8"
  match env.find? `F12S.R11.Aud.pair_shape, env.find? `F12S.R11.pair_shape with
  | some a, some b => logInfo m!"pair_shape: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING pair_shape"
  match env.find? `F12S.R11.Aud.mid_ineq, env.find? `F12S.R11.mid_ineq with
  | some a, some b => logInfo m!"mid_ineq: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING mid_ineq"
  match env.find? `F12S.R11.Aud.pair_alg, env.find? `F12S.R11.pair_alg with
  | some a, some b => logInfo m!"pair_alg: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING pair_alg"
  match env.find? `F12S.R11.Aud.count_hit, env.find? `F12S.R11.count_hit with
  | some a, some b => logInfo m!"count_hit: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING count_hit"
  match env.find? `F12S.R11.Aud.special_digits, env.find? `F12S.R11.special_digits with
  | some a, some b => logInfo m!"special_digits: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING special_digits"
  match env.find? `F12S.R11.Aud.pair_final, env.find? `F12S.R11.pair_final with
  | some a, some b => logInfo m!"pair_final: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING pair_final"
  match env.find? `F12S.R11.Aud.c12_34_R11, env.find? `F12S.R11.c12_34_R11 with
  | some a, some b => logInfo m!"c12_34_R11: alpha-equal {a.type == b.type}, strictly equal {a.type.equal b.type}, levels {a.levelParams == b.levelParams}"
  | _, _ => logInfo "MISSING c12_34_R11"

#print axioms F12S.R11.cert_cross
#print axioms F12S.R11.gauss_gen
#print axioms F12S.R11.xii2_lemma5_val
#print axioms F12S.R11.wtab_bound
#print axioms F12S.R11.mid7_digit
#print axioms F12S.R11.mid_quad
#print axioms F12S.R11.cross_windows
#print axioms F12S.R11.tri_mass
#print axioms F12S.R11.count2P
#print axioms F12S.R11.overlap9
#print axioms F12S.R11.arc_hit
#print axioms F12S.R11.wallW
#print axioms F12S.R11.odd_class8
#print axioms F12S.R11.odd_caseI8
#print axioms F12S.R11.odd_caseII8
#print axioms F12S.R11.odd_ends8
#print axioms F12S.R11.end_ineq
#print axioms F12S.R11.rel_of_ineq
#print axioms F12S.R11.end_Qodd
#print axioms F12S.R11.even_end_list
#print axioms F12S.R11.top_ends8
#print axioms F12S.R11.pair_shape
#print axioms F12S.R11.mid_ineq
#print axioms F12S.R11.pair_alg
#print axioms F12S.R11.count_hit
#print axioms F12S.R11.special_digits
#print axioms F12S.R11.pair_final
#print axioms F12S.R11.c12_34_R11
#print axioms F12S.R11.l8_majorant
#print axioms F12S.R11.l23_row22

/-! the field, by the auditor -/
example (R : F12S.Remaining11) : F12S.R11.Field34 := R.c12_34
example : ∀ P, P.Prime → 2000000 ≤ P → F12S.NoTwoRun (8 * P + 1) := F12S.R11.c12_34_R11
open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_34).get!.type
  let d := (env.find? ``F12S.R11.Field34).get!.value!
  let c := (env.find? ``F12S.R11.c12_34_R11).get!.type
  logInfo m!"c12_34_R11 type is the constant Field34: {c == Lean.mkConst ``F12S.R11.Field34}"
  match f with
  | .forallE _ (.const ``F12S.Remaining11 []) body _ =>
    logInfo m!"field body closed: {!body.hasLooseBVars}; alpha-equal to Field34's value: {body == d}; strictly equal: {body.equal d}"
  | _ => throwError "unexpected field type"
