import F12S.Remaining11
import R10F3Final

namespace F12S.R10.Aud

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





/-! ## Group E: even digits (F §2 with FB §1) -/

/-- E1 `even_class` (F §2 to (3)): an even digit with an end `≥ Eeven P` has `qY = 2Pa + t`, `Y = (x/2)³`,
`1 ≤ q ≤ 7`, `0 < |t| ≤ 12`, `gcd(a, q) = 1` -/
theorem even_class {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hev : Even x)
    (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) :
    ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t := by
  sorry

/-- E2 `even_oddq` (F §2.1): odd `q` gives a collision -/
theorem even_oddq {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqo : ¬ Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) : False := by
  sorry

/-- E3 `even_evenq` (F §2.2 with FB §1): even `q` leaves `q = 2`, `t = ±2`: `Y = Pa + ε`, `a` odd, `x/2` even -/
theorem even_evenq {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqe : Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) :
    ∃ (ε a' : ℤ), (ε = 1 ∨ ε = -1) ∧ Odd a' ∧ ((x / 2 : ℕ) : ℤ) ^ 3 = P * a' + ε ∧ Even (x / 2) := by
  sorry

/-- E4 `even_last` (F §§2.3–2.4 with FB §1; XII7 Lemma R): the last class collides -/
theorem even_last {P x : ℕ} {ε a : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hε : ε = 1 ∨ ε = -1) (ha : Odd a) (hY : ((x / 2 : ℕ) : ℤ) ^ 3 = P * a + ε) (hh : Even (x / 2)) : False := by
  sorry

/-! ## Group O: odd digits (FB §§2–5, F §3) -/

/-- O1 `odd_class` (FB §2): an odd digit with an end `≥ Eodd P` is in case I (`qX = 2PA + τ`, `q ∈ {1,3,5,7}`,
`A` odd, `gcd(q, A) = 1`) or case II (`X = 4PA + τ`), `τ` odd, `0 < |τ| ≤ 121` -/
theorem odd_class {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x)
    (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) :
    (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ) := by
  sorry

/-- O2 `odd_caseI` (FB §§3, 4): case I is impossible -/
theorem odd_caseI {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hod : ¬ Even x) (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P))
    (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 121)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) : False := by
  sorry

/-- O3 `odd_caseII` (FB §§3, 5, F §3.3 for the digits 1 and m − 1): case II is impossible -/
theorem odd_caseII {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hod : ¬ Even x) (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P))
    (hτ : Odd τ) (hτ1 : |τ| ≤ 121) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  sorry

/-! ## Group F: assembly -/

/-- F1 `even_ends` (E1–E4) -/
theorem even_ends {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : EvenEnds P := by
  sorry

/-- F2 `odd_ends` (O1–O3) -/
theorem odd_ends {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : OddEnds P := by
  sorry

/-- F3 `field32_of_ends` (F's introduction: XII14 Corollary 4 via Z1, [C12] via `Next.c12_0_holds`, the endpoints
via `F12S.endpoints`; the length count `(P/2 + 140) + (3P/10 − 150) < ⌈(4P + 1)/5⌉`) -/
theorem field32_of_ends (h : ∀ P, P.Prime → 4000000 ≤ P → EvenEnds P ∧ OddEnds P) : Field32 := by
  sorry

/-- F4: the field (proved here from F1–F3, no `sorry` of its own) -/
theorem c12_32_R10 : Field32 := by
  sorry





/-- X2b `median_struct` (XII5 Lemma 4 made explicit; for O2's subcase `|s|ₘ < 100`): the median weights are the law
of `a₀ + i − j` on `I × J`. `I` is a threshold set of `aᵢ = [ℓ + (a₀ + i)s]ₘ` (its `n₂` largest when `top`, its `n₂`
smallest otherwise) and `J` the complementary threshold set of `bⱼ = [js]ₘ`, so `|V(h)| = |P(h)|·|Q(h)|`. The mass
bound of X2 holds for these weights. -/
theorem median_struct {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hW : Window m x E ε A lo hi) {T : ℕ} (hT : 1 ≤ T) {a₀ : ℤ}
    (hA : A ≤ a₀ - T + 1) (hA' : a₀ + T - 1 ≤ A + E - 5) {A₀ ℓ : ℤ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)]) :
    let s : ℤ := ((x ^ 2 % m : ℕ) : ℤ)
    let n₂ : ℕ := (T + 1) / 2
    let ai : ℕ → ℤ := fun i => (ℓ + (a₀ + i) * s) % (m : ℤ)
    let bj : ℕ → ℤ := fun j => ((j : ℤ) * s) % (m : ℤ)
    ∃ (I J : Finset ℕ) (θa θb : ℤ) (top : Bool),
      I.card = n₂ ∧ J.card = n₂ ∧
      I = (Finset.range T).filter (fun i => if top then θa ≤ ai i else ai i < θa) ∧
      J = (Finset.range T).filter (fun j => if top then bj j < θb else θb ≤ bj j) ∧
      let S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)
      let v : ℤ → ℝ := fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n₂ : ℝ) ^ 2
      (∀ a, 0 ≤ v a) ∧ ∑ a ∈ S, v a = 1 ∧
      ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ ≤ 2 * ((m : ℝ) + 1) / T ∧
      ∀ h : ℤ, ‖Vsq m x ε S v h‖ =
        ‖(1 / (n₂ : ℂ)) * ∑ i ∈ I, eX (-(h : ℝ) * (ai i : ℝ) / ((m : ℝ) + 1))‖ *
        ‖(1 / (n₂ : ℂ)) * ∑ j ∈ J, eX ((h : ℝ) * (bj j : ℝ) / ((m : ℝ) + 1))‖ := by
  sorry

/-- X4b `sq_expand` (F (7), FB (1), as an identity): for the smooth square weights of X4,
`e(hA₀/b)·V(h) = Σᵢ c(i − h/b)·Σ_{|κ|<T} w_T(κ)·e((i − h)(ℓ + (a₀ + κ)s)/m)`, absolutely convergent. It gives O2's
`V(0) > .49` (sin²) and O3's `V(0) > .623` (sin) as lower bounds; X4 is its corollary. -/
theorem sq_expand {m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) {ε : ℤ} (hε : ε = 1 ∨ ε = -1)
    {A₀ ℓ : ℤ} (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (sq : Bool) (h : ℤ) :
    let s : ℕ := x ^ 2 % m
    let f : ℝ → ℝ := fun t => if sq then Real.sin (π * t) ^ 2 else Real.sin (π * t)
    let c : ℝ → ℂ := if sq then cSin2 else cSin
    let S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)
    let v : ℤ → ℝ := fun a => wT T (a - a₀) * f ((((ℓ + a * s) % (m : ℤ) : ℤ) : ℝ) / m)
    HasSum (fun i : ℤ => c ((i : ℝ) - h / ((m : ℝ) + 1)) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m))
      (eX ((h : ℝ) * A₀ / ((m : ℝ) + 1)) * Vsq m x ε S v h) := by
  sorry

/-- X5b `sq_mass_par` (FB §3 (2), the parity saving): for even `m` (so `b` is odd), weighting `h` by
`γ(h) = 1/√2` (even `h`) or `1` (odd `h`) costs `((1 + 1/√2)/2)·L·m/T`. The proof is X5's with
`Σ_{k even} F(t + k) = Σ_{k odd} F(t + k) = 1/2`. -/
theorem sq_mass_par {m T s : ℕ} (hm : 2 ≤ m) (hmE : Even m) (hT : 1 ≤ T) (hTm : T ≤ m) (hs : Nat.Coprime s m)
    (c : ℝ → ℂ) (L : ℝ)
    (hL : ∀ t : ℝ, Summable (fun u : ℤ => ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ L) :
    ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * (if Even h then 1 / √2 else 1) *
      ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) ≤
      (1 + 1 / √2) / 2 * L * m / T := by
  sorry


end F12S.R10.Aud

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  match env.find? `F12S.R10.Aud.sq_prog, env.find? `F12S.R10.sq_prog with
  | some a, some b => if a.type == b.type then logInfo "SAME sq_prog" else logInfo "DIFF sq_prog"
  | _, _ => logInfo "MISSING sq_prog"
  match env.find? `F12S.R10.Aud.cert1, env.find? `F12S.R10.cert1 with
  | some a, some b => if a.type == b.type then logInfo "SAME cert1" else logInfo "DIFF cert1"
  | _, _ => logInfo "MISSING cert1"
  match env.find? `F12S.R10.Aud.median_mass, env.find? `F12S.R10.median_mass with
  | some a, some b => if a.type == b.type then logInfo "SAME median_mass" else logInfo "DIFF median_mass"
  | _, _ => logInfo "MISSING median_mass"
  match env.find? `F12S.R10.Aud.lemma8, env.find? `F12S.R10.lemma8 with
  | some a, some b => if a.type == b.type then logInfo "SAME lemma8" else logInfo "DIFF lemma8"
  | _, _ => logInfo "MISSING lemma8"
  match env.find? `F12S.R10.Aud.sq_weight, env.find? `F12S.R10.sq_weight with
  | some a, some b => if a.type == b.type then logInfo "SAME sq_weight" else logInfo "DIFF sq_weight"
  | _, _ => logInfo "MISSING sq_weight"
  match env.find? `F12S.R10.Aud.sq_mass, env.find? `F12S.R10.sq_mass with
  | some a, some b => if a.type == b.type then logInfo "SAME sq_mass" else logInfo "DIFF sq_mass"
  | _, _ => logInfo "MISSING sq_mass"
  match env.find? `F12S.R10.Aud.lemmaR, env.find? `F12S.R10.lemmaR with
  | some a, some b => if a.type == b.type then logInfo "SAME lemmaR" else logInfo "DIFF lemmaR"
  | _, _ => logInfo "MISSING lemmaR"
  match env.find? `F12S.R10.Aud.xii2_lemma5, env.find? `F12S.R10.xii2_lemma5 with
  | some a, some b => if a.type == b.type then logInfo "SAME xii2_lemma5" else logInfo "DIFF xii2_lemma5"
  | _, _ => logInfo "MISSING xii2_lemma5"
  match env.find? `F12S.R10.Aud.even_class, env.find? `F12S.R10.even_class with
  | some a, some b => if a.type == b.type then logInfo "SAME even_class" else logInfo "DIFF even_class"
  | _, _ => logInfo "MISSING even_class"
  match env.find? `F12S.R10.Aud.even_oddq, env.find? `F12S.R10.even_oddq with
  | some a, some b => if a.type == b.type then logInfo "SAME even_oddq" else logInfo "DIFF even_oddq"
  | _, _ => logInfo "MISSING even_oddq"
  match env.find? `F12S.R10.Aud.even_evenq, env.find? `F12S.R10.even_evenq with
  | some a, some b => if a.type == b.type then logInfo "SAME even_evenq" else logInfo "DIFF even_evenq"
  | _, _ => logInfo "MISSING even_evenq"
  match env.find? `F12S.R10.Aud.even_last, env.find? `F12S.R10.even_last with
  | some a, some b => if a.type == b.type then logInfo "SAME even_last" else logInfo "DIFF even_last"
  | _, _ => logInfo "MISSING even_last"
  match env.find? `F12S.R10.Aud.odd_class, env.find? `F12S.R10.odd_class with
  | some a, some b => if a.type == b.type then logInfo "SAME odd_class" else logInfo "DIFF odd_class"
  | _, _ => logInfo "MISSING odd_class"
  match env.find? `F12S.R10.Aud.odd_caseI, env.find? `F12S.R10.odd_caseI with
  | some a, some b => if a.type == b.type then logInfo "SAME odd_caseI" else logInfo "DIFF odd_caseI"
  | _, _ => logInfo "MISSING odd_caseI"
  match env.find? `F12S.R10.Aud.odd_caseII, env.find? `F12S.R10.odd_caseII with
  | some a, some b => if a.type == b.type then logInfo "SAME odd_caseII" else logInfo "DIFF odd_caseII"
  | _, _ => logInfo "MISSING odd_caseII"
  match env.find? `F12S.R10.Aud.even_ends, env.find? `F12S.R10.even_ends with
  | some a, some b => if a.type == b.type then logInfo "SAME even_ends" else logInfo "DIFF even_ends"
  | _, _ => logInfo "MISSING even_ends"
  match env.find? `F12S.R10.Aud.odd_ends, env.find? `F12S.R10.odd_ends with
  | some a, some b => if a.type == b.type then logInfo "SAME odd_ends" else logInfo "DIFF odd_ends"
  | _, _ => logInfo "MISSING odd_ends"
  match env.find? `F12S.R10.Aud.field32_of_ends, env.find? `F12S.R10.field32_of_ends with
  | some a, some b => if a.type == b.type then logInfo "SAME field32_of_ends" else logInfo "DIFF field32_of_ends"
  | _, _ => logInfo "MISSING field32_of_ends"
  match env.find? `F12S.R10.Aud.c12_32_R10, env.find? `F12S.R10.c12_32_R10 with
  | some a, some b => if a.type == b.type then logInfo "SAME c12_32_R10" else logInfo "DIFF c12_32_R10"
  | _, _ => logInfo "MISSING c12_32_R10"
  match env.find? `F12S.R10.Aud.median_struct, env.find? `F12S.R10.median_struct with
  | some a, some b => if a.type == b.type then logInfo "SAME median_struct" else logInfo "DIFF median_struct"
  | _, _ => logInfo "MISSING median_struct"
  match env.find? `F12S.R10.Aud.sq_expand, env.find? `F12S.R10.sq_expand with
  | some a, some b => if a.type == b.type then logInfo "SAME sq_expand" else logInfo "DIFF sq_expand"
  | _, _ => logInfo "MISSING sq_expand"
  match env.find? `F12S.R10.Aud.sq_mass_par, env.find? `F12S.R10.sq_mass_par with
  | some a, some b => if a.type == b.type then logInfo "SAME sq_mass_par" else logInfo "DIFF sq_mass_par"
  | _, _ => logInfo "MISSING sq_mass_par"

#print axioms F12S.R10.sq_prog
#print axioms F12S.R10.cert1
#print axioms F12S.R10.median_mass
#print axioms F12S.R10.lemma8
#print axioms F12S.R10.sq_weight
#print axioms F12S.R10.sq_mass
#print axioms F12S.R10.lemmaR
#print axioms F12S.R10.xii2_lemma5
#print axioms F12S.R10.even_class
#print axioms F12S.R10.even_oddq
#print axioms F12S.R10.even_evenq
#print axioms F12S.R10.even_last
#print axioms F12S.R10.odd_class
#print axioms F12S.R10.odd_caseI
#print axioms F12S.R10.odd_caseII
#print axioms F12S.R10.even_ends
#print axioms F12S.R10.odd_ends
#print axioms F12S.R10.field32_of_ends
#print axioms F12S.R10.c12_32_R10
#print axioms F12S.R10.median_struct
#print axioms F12S.R10.sq_expand
#print axioms F12S.R10.sq_mass_par

/-! the field, by the auditor -/
#check @F12S.R10.c12_32_R10
example (R : F12S.Remaining11) : F12S.R10.Field32 := R.c12_32
example : ∀ P, P.Prime → 4000000 ≤ P → F12S.NoTwoRun (4 * P + 1) := F12S.R10.c12_32_R10
open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_32).get!.type
  let d := (env.find? ``F12S.R10.Field32).get!.value!
  let c := (env.find? ``F12S.R10.c12_32_R10).get!.type
  logInfo m!"c12_32_R10 type is the constant Field32: {c == Lean.mkConst ``F12S.R10.Field32}"
  match f with
  | .forallE _ (.const ``F12S.Remaining11 []) body _ =>
    logInfo m!"field body closed: {!body.hasLooseBVars}; Expr-equal to Field32's value: {body == d}"
  | _ => throwError "unexpected field type"
