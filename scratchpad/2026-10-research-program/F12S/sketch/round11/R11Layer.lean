import R11Defs

/-!
# Round 11 design sketch, part 2: additions to the layer (`R11Layer`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND11.md` Part 2, groups Y, Z, W, M, C). None of these
statements is specific to `c12_34` except by the modulus `2P` of the count (cofactor 8, class `g = 4`).
Each was tested by the designer before freezing (design Part 3).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- Y1 `cert_cross` (XII5 Lemmas 3 and 6 for an arbitrary phase; XII8 §3 (1)): round 10's `cert1` with the cube
labels `⌊b{F(k)/m}⌋` of ANY real phase `F` (another digit's end, or a middle segment) -/
theorem cert_cross {m x E : ℕ} {ε A lo hi : ℤ} {F : ℤ → ℝ} (hm : 2 ≤ m) (hW : CrossWin m x E ε A F lo hi)
    {T : ℕ} (hT : 1 ≤ T) {k₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi)
    (S : Finset ℤ) (hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a ≤ 1) :
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

/-- Y2 `gauss_gen` (XII8 Lemma 4 and Lemma 3 (c)): for a phase `F(k) = X·C(k, 2) + β·k + γ` with an integer `X`
and real `β`, `γ`, and `r` the denominator of `hX/m`: `|U(h)| ≤ √r/T` when `T ≤ r`, and `|U(h)| = D_T(hβ/m)`
when `r = 1` -/
theorem gauss_gen {m T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ)
    (hF : ∀ k : ℤ, F k = (X : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ) (k₀ h : ℤ) :
    let r : ℕ := m / Nat.gcd m (h * X).natAbs
    (T ≤ r → ‖Ugen m F T k₀ h‖ ≤ √(r : ℝ) / T) ∧
    (r = 1 → ‖Ugen m F T k₀ h‖ = DT T ((h : ℝ) * β / m)) := by
  sorry

/-- Z2 `xii2_lemma5_val` (XII2 Lemma 5 in full): if `4 ∣ m` and both run digits of a nice two-run word are even,
`2·v₂(n) + 1 = v₂(m)` (round 10's Z1 has only the parity of `v₂(m)`) -/
theorem xii2_lemma5_val {m n u v a c : ℕ} (hm : 16000000 < m) (h4 : 4 ∣ m) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hae : Even a) (hce : Even c) : 2 * n.factorization 2 + 1 = m.factorization 2 := by
  sorry

/-- W1 `wtab_bound` (EB §1): `2W(jP/b) ≤ w_j` for `j = 1, …, 15`, `b = 8P + 1` -/
theorem wtab_bound {P : ℕ} (hP2 : 2000000 ≤ P) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 15) :
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤ ((wtab j : ℚ) : ℝ) := by
  sorry

/-- M1 `mid7_digit` (XII8 Lemmas 1, 3 (a), (d) for the segment of `X₇`): round 8's `mid_cube_digit` for the
exponents above `cut7 u v = max(2L, L + 2v)` -/
theorem mid7_digit {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) {kn : ℕ} (hk1 : cut7 u v + 4 ≤ kn)
    (hk2 : kn + 1 ≤ cut7 u v + min u v) (hX : ¬ (m : ℤ) ∣ X7 a c) :
    digit m (Fcut m a c u v (cut7 u v) (kn : ℤ) / m) = ((dig (m + 1) (n ^ 3) kn : ℕ) : ℤ) := by
  sorry

/-- M1b `mid_quad` (XII8 Lemma 3 (b), (c), (d)): for even digits both segment phases are
`X·C(k, 2) + (−X/m + 8c₁)·k + γ` with `X = X₁` (cut `v`) and `X = X₇` (cut `cut7 u v`) -/
theorem mid_quad {m a c u v : ℕ} (hu : 1 ≤ u) (hv : 1 ≤ v) (hae : Even a) (hce : Even c) :
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v v k =
        (X1 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X1 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) ∧
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v (cut7 u v) k =
        (X7 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X7 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) := by
  sorry

/-- M2 `cross_windows` (EB's first paragraph, "a square in either forced window cannot equal a cube in either
window"; XII8 Theorem 2's hypothesis for both segments and both square windows): in a nice two-run word the high
square window of `a` (length `u`) and the low square window of `c` (length `v`) miss the cube labels of the OTHER
end, and the cube digits of the segments of `X₁` and `X₇` -/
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

/-- C1m `tri_mass` (T24 §1 "even and odd frequencies each contribute NH/2"; EB §3 "Proof of the improvement"):
the absolute Fourier mass of the weight in `n` on EACH parity class of frequencies modulo `N = 2P` is at most
`κ′·N·H/2`, `κ′ = 1` for the triangle `A_H` (`H` even, `H ≤ P`) and `.849` for `A_H − A_{H/2}/2`
(`4 ∣ H`, `9·(H/2) ≤ P`) -/
theorem tri_mass {P H : ℕ} (hP1 : 1 ≤ P) (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (e : ℕ) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
        ‖∑ n ∈ Finset.Icc (-(H : ℤ)) H, (triA H pert n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ ≤
      (if pert then (849 / 1000 : ℝ) else 1) * (2 * (P : ℝ)) * H / 2 := by
  sorry

/-- C1 `count2P` (T24 §1 Lemma with EB §3's polynomial and perturbed weight): for `Q(n) = A·n² + B·n + C` with
`P ∤ A` and `A + B` odd (so `Q(n) ≡ n + C (mod 2)`), a step `s` prime to `2P`, `H` even, `H, S, R ≤ P`: the count of
`Q(n) ≡ c + p·s (mod 2P)` with the weights `A(n)·B(p)·C(Q(n))` differs from `κ·(H²/N)·Σ_p B(p)·C(c + ps)` by at
most `κ′·√P·H·S·R`; `(κ, κ′) = (1, 1)` for the triangle and `(7/8, .849)` for the perturbed weight -/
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

/-- C2 `overlap9` (EB (9), the ordinary part of T24 (2)): if `|r·s|_P ≥ V` for `1 ≤ |r| ≤ J` and
`J, V ≤ N/1000`, `N = 2P`, then `Σ_p B(p)·C(c + ps) ≥ S²R·(R/N − (N/(3.14·S·V))² − N²/(3.14²·R·S·J²))` -/
theorem overlap9 {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {s c : ℤ} (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s)
    {S R J V : ℕ} (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (hJ1 : 1 ≤ J) (hJ : 1000 * J ≤ 2 * P)
    (hV1 : 1 ≤ V) (hV : 1000 * V ≤ 2 * P)
    (hsep : ∀ r n : ℤ, r ≠ 0 → |r| ≤ J → (V : ℤ) ≤ |r * s - n * P|) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    (S : ℝ) ^ 2 * (R : ℝ) ^ 2 / N - (R : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) -
        (S : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2) ≤
      ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s) := by
  sorry

/-- C3 `arc_hit` (T24 §2, EB §4 "every hit in this rectangle is a digit collision", no edge residue lost): the
square digits of `2·ys` (`ys` odd) at either end are `y_a = 4u_a + ρ + [u_a ≥ σ]`, `u_a = [c₁ + a·ys²]_{2P}`, with
the EXPLICIT `c₁ = arcC`, `ρ = arcRho`, `σ = arcSig` of `R11Defs` (the consumer C5 needs their values); and
for a cube digit `2y` with `2y³ = 4Ph + v₀`, `k = k₀ + 2n`, `Q = y³k(k − 1) + hn + C₀`,
`δ = 8P²·d_n` (EB §4's `d_n`): if `z = [Q]_{2P}`, lifted by `2P` exactly when `z < σ`, has
`4/N ≤ (z̃ − σ)/N + d_n ≤ 1 − 4/N` (scaled by `8P²`) and `Q ≡ c₁ + a·ys² (mod 2P)`, the cube digit at `k` equals
the square digit at address `a` -/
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

/-- E5 `wallW` (XII14 Lemma W and Corollary W, every cofactor `d`): if `q·x³ = m·ζ + τ`, `m = d·P`, `P` an odd
prime, `τ ≠ 0`, `q·d ≥ 4` and `6·|τ|·q·d² ≤ m`, no end of `x` reaches `P + 4qd + 6` -/
theorem wallW {d P x q : ℕ} {τ ζ : ℤ} (hP : P.Prime) (hP2 : P ≠ 2) (hd : 1 ≤ d) (hx1 : 1 ≤ x) (hxm : x < d * P)
    (hq : 1 ≤ q) (hτ : τ ≠ 0) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = ((d * P : ℕ) : ℤ) * ζ + τ) (hqd : 4 ≤ q * d)
    (hsize : 6 * |τ| * q * (d : ℤ) ^ 2 ≤ ((d * P : ℕ) : ℤ)) :
    ¬ JGe (d * P + 1) x (P + 4 * q * d + 6) ∧ ¬ KGe (d * P + 1) x (P + 4 * q * d + 6) := by
  sorry

end F12S.R11
