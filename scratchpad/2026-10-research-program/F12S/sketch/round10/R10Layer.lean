import R10Defs

/-!
# Round 10 design sketch, part 2: the XII5 layer (`R10Layer`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND10.md` Part 2, group X and Z). Each statement was tested
by the designer against the text's side conditions and at degenerate and vacuous instances (design §2.3 table).
The layer is not specific to `c12_32`: XII5 §§1–4 are the common ground of C12.32, C12.34, C12.39, C12.40 (§§1–3),
C12.41 and C12.35 (e ≥ 19).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

/-- X0 `sq_prog` (XII5 Lemma 1 in address form): the square labels along the addresses form the progression
`y_a ≡ A₀ + [ℓ + a·s]_m (mod b)`, `s = x² mod m`, for EVERY integer address (the package's `square` is the
digit of the real number `x²(ε + ma)/m²`, so no carry exception arises) -/
theorem sq_prog {m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    ∃ A₀ ℓ : ℤ, ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)] := by
  sorry

/-- X1 `cert1` (XII5 Lemmas 3 and 6, F (1)): every square label of the window misses every cube label, so for any
non-negative square weights of total mass `≤ 1`, `V(0)/2 ≤ Σ_{0<|h|<2m} F(h/b)|U(h)||V(h)| + 8/b³` -/
theorem cert1 {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hW : Window m x E ε A lo hi) {T : ℕ} (hT : 1 ≤ T)
    {k₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi)
    (S : Finset ℤ) (hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a ≤ 1) :
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

/-- X2 `median_mass` (XII5 Lemmas 4, 5): on any `2T − 1` consecutive addresses of the window there are median
weights (uniform law of `k_c + i − j` on `I × J`) of mass one with `Σ_h F(h/b)|V(h)| ≤ 2b/T` -/
theorem median_mass {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hε : ε = 1 ∨ ε = -1)
    (hW : Window m x E ε A lo hi) {T : ℕ} (hT : 1 ≤ T) {a₀ : ℤ}
    (hA : A ≤ a₀ - T + 1) (hA' : a₀ + T - 1 ≤ A + E - 5) :
    ∃ (S : Finset ℤ) (v : ℤ → ℝ), (∀ a ∈ S, a₀ - T + 1 ≤ a ∧ a ≤ a₀ + T - 1) ∧ (∀ a, 0 ≤ v a) ∧
      ∑ a ∈ S, v a = 1 ∧
      ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ ≤ 2 * ((m : ℝ) + 1) / T := by
  sorry

/-- X3 `lemma8` (XII5 Lemmas 7, 8): with `h/m = p/ℓ` in lowest terms, `e₀ = gcd(ℓ, x³)`, `r = ℓ/e₀`, `η = 1/2`
for even `r`, `θ = ‖p·x³/(e₀m) + η‖`: the three bounds of `|U(h)|`, and `|U(h)| = D_T(h·x³/m²)` at `r = 1` -/
theorem lemma8 {m x T : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hT : 1 ≤ T) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h)
    (hh2 : h ≤ 2 * m - 1) :
    let ℓ := m / Nat.gcd m h
    let p := h / Nat.gcd m h
    let e₀ := Nat.gcd ℓ (x ^ 3)
    let r := ℓ / e₀
    let η : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + η - round ((p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + η)|
    ‖Ucube m x T k₀ h‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖Ucube m x T k₀ h‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖Ucube m x T k₀ h‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    (r = 1 → ‖Ucube m x T k₀ h‖ = DT T ((h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2)) := by
  sorry

/-- X4 `sq_weight` (F (7), FB (1)): smooth square weights `v_a = w_T(a − a₀)·f(ℓ_a/m)`, `f = sin²(π·)` (`sq`) or
`sin(π·)`, on the `2T − 1` addresses around `a₀`, give `|V(h)| ≤ Σ_i |c(i − h/b)|·D_T((h − i)s/m)` -/
theorem sq_weight {m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) {ε : ℤ} (hε : ε = 1 ∨ ε = -1)
    {A₀ ℓ : ℤ} (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (sq : Bool) (h : ℤ) :
    let s : ℕ := x ^ 2 % m
    let f : ℝ → ℝ := fun t => if sq then Real.sin (π * t) ^ 2 else Real.sin (π * t)
    let c : ℝ → ℂ := if sq then cSin2 else cSin
    let S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)
    let v : ℤ → ℝ := fun a => wT T (a - a₀) * f ((((ℓ + a * s) % (m : ℤ) : ℤ) : ℝ) / m)
    ‖Vsq m x ε S v h‖ ≤ ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) := by
  sorry

/-- X5 `sq_mass` (F §3.1, FB §3): if the scaled transform has `Σ_u |c((m/b)(u − t))| ≤ L` for every `t` and
`gcd(s, m) = 1`, `T ≤ m`, the `F`-weighted mass of the majorant of X4 is at most `L·m/T` -/
theorem sq_mass {m T s : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hTm : T ≤ m) (hs : Nat.Coprime s m) (c : ℝ → ℂ) (L : ℝ)
    (hL : ∀ t : ℝ, Summable (fun u : ℤ => ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ L) :
    ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
      ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) ≤ L * m / T := by
  sorry

/-- X6 `lemmaR` (XII7 §6 Lemma R): exact counting on a rectangle modulo an odd prime -/
theorem lemmaR {M : ℕ} (hM : M.Prime) (hM2 : M ≠ 2) {α β γ s c : ℤ} (hα : ¬ (M : ℤ) ∣ α) (hs : ¬ (M : ℤ) ∣ s)
    {T₁ T₂ T₃ : ℕ} (h1 : 1 ≤ T₁) (h1' : T₁ ≤ M) (h2 : 1 ≤ T₂) (h2' : T₂ ≤ M) (h3 : 1 ≤ T₃) (h3' : T₃ ≤ M)
    (t₀ p₀ y₀ : ℤ) :
    let Q : ℤ → ℤ := fun t => α * (t * (t - 1) / 2) + β * t + γ
    let w₁ : ℤ → ℝ := fun t => max 0 ((T₁ : ℝ) - |((t - t₀ : ℤ) : ℝ)|)
    let w₂ : ℤ → ℝ := fun p => max 0 ((T₂ : ℝ) - |((p - p₀ : ℤ) : ℝ)|)
    let w₃ : ℤ → ℝ := fun y => ∑ y' ∈ Finset.Icc (y₀ - T₃) (y₀ + T₃),
      if (y' - y) % (M : ℤ) = 0 then max 0 ((T₃ : ℝ) - |((y' - y₀ : ℤ) : ℝ)|) else 0
    |(∑ t ∈ Finset.Icc (t₀ - T₁) (t₀ + T₁), ∑ p ∈ Finset.Icc (p₀ - T₂) (p₀ + T₂),
        if (Q t - c - p * s) % (M : ℤ) = 0 then w₁ t * w₂ p * w₃ (Q t) else 0) -
      ((T₁ : ℝ) ^ 2 / M) * ∑ p ∈ Finset.Icc (p₀ - T₂) (p₀ + T₂), w₂ p * w₃ (c + p * s)| ≤
      √(M : ℝ) * T₁ * T₂ * T₃ := by
  sorry

/-- Z1 `xii2_lemma5` (XII2 Lemma 5, used as XII14 Corollary 4): if `4 ∣ m` and both run digits of a nice two-run
word are even (and nonzero), `v₂(m)` is odd -/
theorem xii2_lemma5 {m n u v a c : ℕ} (hm : 16000000 < m) (h4 : 4 ∣ m) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (hc0 : c ≠ 0) (ha : a < m + 1) (hc : c < m + 1)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Niceness.Nice (m + 1) n)
    (hae : Even a) (hce : Even c) : Odd (m.factorization 2) := by
  sorry

end F12S.R10
