import R10Layer

/-!
# Round 10 design sketch, Amendment 1 (`R10Amend1`): three statements the consumers O2, O3 need

SKETCH FILE (`F12S/DESIGN-ROUND10.md`, section "Amendment 1"). Added beside the frozen X2, X4, X5 (which stay as
they are), after the reading audit `F12S/r10-work/AUDIT-R10.md` (D1–D3). Every `sorry` is a statement for a builder:
- X2b `median_struct`: builder C;
- X4b `sq_expand`: builder E;
- X5b `sq_mass_par`: builder G.

Each was tested numerically before freezing (`F12S/design10-work/probe_amend.py`, Amendment 1 §A.2).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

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

end F12S.R10
