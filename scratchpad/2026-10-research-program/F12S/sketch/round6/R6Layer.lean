import R6Defs

/-!
# Round 6 design sketch, part 2: the zero test on a progression and the cost ledger

SKETCH FILE: every `sorry` is intended; these are statements for builders (`F12S/DESIGN-ROUND6.md` Part 2,
groups B to G). Weights: `x_j = |coef w h j|` (address trapezoid, index j), `y_i = |coef p c i|` (cell trapezoid,
index i); a mode is `(i, j)`.
-/

namespace F12S.R6

open Real Finset F12S

/-! ## Group B: the progression and the vanishing of the test (PG §1; XII15 Lemmas H, A, B, Corollary A) -/

/-- B1 (XII15 Lemma H, drifting grid) for an arbitrary constant `c₀` (here `c₀ = x³/m² − εx²/m`) -/
theorem lemmaH {g m Q : ℕ} {X A τ : ℤ} (hg : 0 < g) (hm : 0 < m) (hQ : 0 < Q)
    (hrel : (Q : ℤ) * X = (g : ℤ) * m * A + τ) (hco : Int.gcd A Q = 1) (c₀ : ℝ) (k₁ k₂ : ℤ) (hk : k₁ ≤ k₂) :
    ∃ (ks : ℤ) (ts : ℝ), (k₁ : ℝ) - (Q : ℝ) / 2 ≤ ks ∧ (ks : ℝ) ≤ (k₂ : ℝ) + (Q : ℝ) / 2 ∧
      |ts| ≤ (1 / 2) * max 0 ((g : ℝ) / Q - |(τ : ℝ)| * ((k₂ : ℝ) - k₁) / (Q * m)) + |(τ : ℝ)| / (2 * m) ∧
      ∀ v : ℤ, ∃ n : ℤ, (X : ℝ) * ((ks + Q * v : ℤ) : ℝ) / m + c₀ = ts + (τ : ℝ) * v / m + g * n := by
  sorry

/-- B2: the trimmed progression stays inside the cube window -/
theorem placement {Q T : ℕ} {lo hi ks : ℤ} (h1 : (lo : ℝ) + Q * T - (Q : ℝ) / 2 ≤ ks)
    (h2 : (ks : ℝ) ≤ (hi : ℝ) - Q * T + (Q : ℝ) / 2) {v : ℤ} (hv : |v| ≤ (T : ℤ) - 1) :
    lo ≤ ks + Q * v ∧ ks + Q * v ≤ hi := by
  sorry

/-- B3 (PG §1 "Thus the average vanishes"): at a window position, if the lift `l` is small the product of the
address trapezoid (centred in the address arc) and the cell trapezoid (centred at 1/2) is zero -/
theorem vanish {m x E : ℕ} {ε A lo hi : ℤ} (W : Lumen.Address.Window m x E ε A lo hi) (hm : 0 < m)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) (harc : w + h < ((E : ℝ) - 5) / Lumen.Address.M m x)
    {k j : ℤ} (hk : lo ≤ k) (hk' : k ≤ hi) {l : ℝ}
    (he : Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m = l + gN m x * (j : ℝ))
    (hl : |l| + 2 / ((m : ℝ) + 1) ≤ 1 - p - c) :
    trap w h (((R * j : ℤ) : ℝ) / Lumen.Address.M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x) *
      trap p c (Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + l / 2 - 1 / 2) = 0 := by
  sorry

/-! ## Group C: expansion along the progression and Lemma C (PG §§1–2; SL (2)) -/

/-- one parameter row of PG: `w` and `h` are absolute (that is, `g·(w/g)` and `.099999g − w`), `f` the
progression's relative length; `T = ⌊f·m⌋` -/
structure Par where
  w : ℚ
  h : ℚ
  p : ℚ
  c : ℚ
  f : ℚ

/-- the rational side conditions of PG §1 for `(g, Q, t)` at `M = 16·10⁶`, including the window inequality (3) -/
def SideOK (g Q t : ℕ) (P : Par) : Prop :=
  let M : ℚ := 16000000
  let α : ℚ := 1 / 10 - 2 * Q * P.f - 9 / M
  2 < P.f * M ∧ 0 < α ∧ P.w + P.h < g * (1 / 10 - 5 / M) ∧ 0 < P.h ∧ P.h ≤ P.w ∧ 0 < P.c ∧ P.c ≤ P.p ∧
    P.w + P.h < 1 ∧ P.p + P.c < 1 ∧ P.f * Q < 1 / 20 ∧
    g * (max 0 (1 - α * t) / (2 * Q) + t / (2 * M) + t * P.f) + 2 * g / M < 1 - P.p - P.c

/-- the weight of mode `(i, j)`: `y_i · x_j` -/
noncomputable def wt (P : Par) (ij : ℤ × ℤ) : ℝ := |coef P.p P.c ij.1| * |coef P.w P.h ij.2|

/-- C1 (the master inequality, PG §§1–2): for a long non-unit end with relation (1) and admissible
parameters, the constant mode `w·p` is at most the Lemma-C-weighted sum of the other modes, with the exact
denominators `r(i,j) = Z/gcd(Z, i + jR)` and `T = ⌊f·m⌋` -/
theorem master {m x Q : ℕ} {A u : ℤ} (P : Par) (hm : 16000000 ≤ m) (hA : Adm m)
    (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x) (hL : Long (m + 1) x) (hQ : 1 ≤ Q)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u ≠ 0) (hS : SideOK (gN m x) Q u.natAbs P) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ((P.w : ℝ) * P.p ≤ ∑' ij : ℤ × ℤ,
        if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho (Nat.floor ((P.f : ℝ) * m)) (rN (ZN m Q x) R ij.1 ij.2)) := by
  sorry

/-- C2: absolute summability of the weights (needed for every `tsum` below) -/
theorem wt_summable (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) : Summable (wt P) := by
  sorry

/-! ## Group D: from Lemma C to a baseline plus an excess (PG §2, SL (13), NB §1) -/

/-- D1: `ρ_T(r) ≤ S + [1/√r − s]₊` with `s = S − b₀`, for `r ≤ Zmax`, `S ≥ √Zmax/T`, `b₀ ≥ 1/(4√T)` -/
theorem rho_split {T r Zmax : ℕ} (hT : 0 < T) (hr : 0 < r) (hrZ : r ≤ Zmax) {S b₀ : ℝ}
    (hS : Real.sqrt Zmax / T ≤ S) (hb : 1 / (4 * Real.sqrt T) ≤ b₀) :
    Lumen.Fejer.rho T r ≤ S + max 0 (1 / Real.sqrt r - (S - b₀)) := by
  sorry

/-- D2: the per-row constants at `M` dominate those at any `m ≥ M`
(`√(m/e₋)/(⌊fm⌋) ≤ √(M/e₋)/(fM − 1)`, `1/(4√⌊fm⌋) ≤ 1/(4√(fM − 1))`) -/
theorem S_mono {m eLo : ℕ} {f : ℝ} (hm : 16000000 ≤ m) (he : 0 < eLo) (hf : 2 < f * 16000000) :
    Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt (16000000 / eLo) / (f * 16000000 - 1) ∧
    1 / (4 * Real.sqrt (Nat.floor (f * m))) ≤ 1 / (4 * Real.sqrt (f * 16000000 - 1)) := by
  sorry

/-- `α(i,j) = 1/√r(i,j)` -/
noncomputable def alpha (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) : ℝ := 1 / Real.sqrt (rN Z R ij.1 ij.2)

/-- the clip `A₁(i² + j²)^{1/4}`, `A₁ = Z₀^{−1/4}` -/
noncomputable def clip (Z₀ : ℝ) (ij : ℤ × ℤ) : ℝ :=
  Z₀ ^ (-(1 / 4 : ℝ)) * (((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ (1 / 4 : ℝ))

/-- the four parts of the excess: axes, mixed modes in the box `1 ≤ |i|, |j| ≤ I` (clipped), mixed modes
outside the box (clipped, no subtraction of `s`), the part above the clip -/
noncomputable def axisEx (P : Par) (s : ℝ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wt P ij * max 0 (alpha Z R ij - s) else 0
noncomputable def boxEx (P : Par) (s Z₀ : ℝ) (I : ℕ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑ i ∈ Icc (-(I : ℤ)) I, ∑ j ∈ Icc (-(I : ℤ)) I,
    if i ≠ 0 ∧ j ≠ 0 then wt P (i, j) * max 0 (min (alpha Z R (i, j)) (clip Z₀ (i, j)) - s) else 0
noncomputable def outEx (P : Par) (Z₀ : ℝ) (I : ℕ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
    wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0
noncomputable def lineEx (P : Par) (Z₀ : ℝ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wt P ij * max 0 (alpha Z R ij - clip Z₀ ij) else 0

/-- D3 (PG §2 "pay base on all modes except (0,0)", NB (1), Charge.lean `excess`): the master sum splits -/
theorem split {Z Z₀ T : ℕ} {R : ℤ} (P : Par) (I : ℕ) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (hT : 0 < T) {S b₀ : ℝ}
    (hS : Real.sqrt Z / T ≤ S) (hb : 1 / (4 * Real.sqrt T) ≤ b₀) (hs : 0 < S - b₀)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
      S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
           (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) +
      axisEx P (S - b₀) Z R + boxEx P (S - b₀) Z₀ I Z R + outEx P Z₀ I Z R + lineEx P Z₀ Z R := by
  sorry

/-- D4 (axes, NB §1 "On the axes use α ≤ √(|index|/Z₀)"): needs `R` a unit modulo `Z` -/
theorem axis_le {Z Z₀ : ℕ} {R : ℤ} (P : Par) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (hR : IsCoprime R (Z : ℤ)) (s : ℝ)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    axisEx P s Z R ≤
      (P.p : ℝ) * ∑' j : ℤ, (if j = 0 then 0 else |coef P.w P.h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) +
      (P.w : ℝ) * ∑' i : ℤ, (if i = 0 then 0 else |coef P.p P.c i| * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s)) := by
  sorry

/-! ## Group E: the joint prime-power bill on the box (NB §§2–3, with `x, y` the trapezoid weights) -/

/-- `f_P(t) = Σ_{k ≤ K} 2·x_{kN}·y_{kL}·[√(k/Z₀)·2^{t/2} − s]₊` (NB §2) -/
noncomputable def fP (P : Par) (Z₀ s : ℝ) (K L N : ℕ) (t : ℝ) : ℝ :=
  ∑ k ∈ Icc 1 K, 2 * |coef P.w P.h ((k * N : ℕ) : ℤ)| * |coef P.p P.c ((k * L : ℕ) : ℤ)| *
    max 0 (Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s)

/-- E1 (NB (2), the chord): from the values at `0` and `U`, a linear bound valid at `min(t, U)` for all `t ≥ 0` -/
theorem chord (P : Par) {Z₀ s U B C : ℝ} (K L N : ℕ) (hU : 0 < U) (hC : 0 ≤ C)
    (h0 : fP P Z₀ s K L N 0 ≤ B) (hUb : fP P Z₀ s K L N U ≤ B + C * U) {t : ℝ} (ht : 0 ≤ t) :
    fP P Z₀ s K L N (min t U) ≤ B + C * t := by
  sorry

/-- E2: the clipped cost of the multiples of a primitive direction `(L, n)` in the box is `f_P(min(t_P, U_P))`,
`t_P = log₂ G_P · log₂ Z₀ / log₂ Z`, `U_P = ½ log₂(Z₀(L² + N²))`, `G_P = gcd(Z, L + nR)` -/
theorem clipped_dir {Z Z₀ : ℕ} {R : ℤ} (P : Par) (hZ : Z₀ ≤ Z) (hZ0 : 2 ≤ Z₀) (s : ℝ) (I L : ℕ) (n : ℤ)
    (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) :
    (∑ k ∈ Icc 1 (min (I / L) (I / n.natAbs)),
        2 * wt P (((k * L : ℕ) : ℤ), (k : ℤ) * n) *
          max 0 (min (alpha Z R ((k * L : ℕ), (k : ℤ) * n)) (clip Z₀ ((k * L : ℕ), (k : ℤ) * n)) - s)) ≤
      fP P Z₀ s (min (I / L) (I / n.natAbs)) L n.natAbs
        (min (Real.logb 2 (Int.gcd (Z : ℤ) (L + n * R)) * Real.logb 2 Z₀ / Real.logb 2 Z)
             ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)))) := by
  sorry

/-- the primitive directions of the box `1 ≤ L ≤ I`, `1 ≤ |n| ≤ I` (both signs of `n`) -/
def boxDirs (I : ℕ) : Finset (ℕ × ℤ) :=
  ((Icc 1 I) ×ˢ (Icc (-(I : ℤ)) I)).filter (fun P => P.2 ≠ 0 ∧ Int.gcd P.1 P.2 = 1)

/-- E3 (NB (3)): the prime-power aggregation. `H q` bounds, for every prime power `q ≤ Qmax` (`5 ∤ q`) and every
unit residue `u` mod `q`, the total slope of the directions with `q ∣ L + n·u`; `θ` bounds every slope; above
`Qmax ≥ 2I²` a class holds at most one direction (determinant). -/
theorem joint {Z Z₀ : ℕ} {R : ℤ} (I Qmax : ℕ) (hQ : 2 * I ^ 2 ≤ Qmax) (hZ : Z₀ ≤ Z) (hZ0 : 2 ≤ Z₀)
    (h5 : ¬ 5 ∣ Z) (hR : IsCoprime R (Z : ℤ)) (C : ℕ × ℤ → ℝ) (θ : ℝ) (H : ℕ → ℝ)
    (hC : ∀ P ∈ boxDirs I, 0 ≤ C P ∧ C P ≤ θ)
    (hH : ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ P ∈ (boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * v), C P ≤ H q) :
    ∑ P ∈ boxDirs I, C P * (Real.logb 2 (Int.gcd (Z : ℤ) (P.1 + P.2 * R)) * Real.logb 2 Z₀ / Real.logb 2 Z) ≤
      θ * Real.logb 2 Z₀ +
        ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 (H q - θ) * Real.logb 2 q.minFac := by
  sorry

/-- E4: the box total, from E1–E3 (B, C per direction; `U_P` replaced by any lower bound `Ulo P`) -/
theorem box_le {Z Z₀ : ℕ} {R : ℤ} (P : Par) (I Qmax : ℕ) (hQ : 2 * I ^ 2 ≤ Qmax) (hZ : Z₀ ≤ Z)
    (hZ0 : 2 ≤ Z₀) (h5 : ¬ 5 ∣ Z) (hR : IsCoprime R (Z : ℤ)) (s : ℝ)
    (Bd Cd Ulo : ℕ × ℤ → ℝ) (θ : ℝ) (H : ℕ → ℝ)
    (hU : ∀ D ∈ boxDirs I, 0 < Ulo D ∧ Ulo D ≤ (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)))
    (hB : ∀ D ∈ boxDirs I, fP P Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ Bd D)
    (hBU : ∀ D ∈ boxDirs I,
      fP P Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ Bd D + Cd D * Ulo D)
    (hC : ∀ D ∈ boxDirs I, 0 ≤ Cd D ∧ Cd D ≤ θ)
    (hH : ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ D ∈ (boxDirs I).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), Cd D ≤ H q) :
    boxEx P s Z₀ I Z R ≤ ∑ D ∈ boxDirs I, Bd D + θ * Real.logb 2 Z₀ +
      ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 (H q - θ) * Real.logb 2 q.minFac := by
  sorry

/-! ## Group F: outside the box (NB §4, the rank-three lemma of `divisor-ranks` §1) -/

/-- F1 (divisor-ranks §1; contributed `Lumen.Ranks.rankThree`, NOT in the package: re-prove here) -/
theorem rank_three {Z : ℕ} (hZ : 0 < Z) (y₁ y₂ y₃ B : ℤ) (h12 : y₁ < y₂) (h23 : y₂ < y₃) (hB : y₃ - y₁ ≤ B) :
    4 * ((Int.gcd (Z : ℤ) y₁ : ℤ) * Int.gcd (Z : ℤ) y₂ * Int.gcd (Z : ℤ) y₃) ≤ (Z : ℤ) * B ^ 3 := by
  sorry

/-- the block maxima of NB §4 beyond index `I`, blocks of length `I`: sums over blocks `b ≥ 0` of the maximum of
`f` on `[I + 1 + bI, I + (b+1)I]` (both signs are counted by the factor 2 in F2) -/
noncomputable def blockMaxSum (f : ℤ → ℝ) (I : ℕ) : ℝ :=
  ∑' b : ℕ, ⨆ j : Icc ((I : ℤ) + 1 + b * I) ((I : ℤ) + (b + 1) * I), f j

/-- F2 (PG §2 second bullet, NB §4): the clipped cost outside the box -/
theorem out_le {Z Z₀ : ℕ} {R : ℤ} (P : Par) (I : ℕ) (hI : 1 ≤ I) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀)
    (hR : IsCoprime R (Z : ℤ)) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    outEx P Z₀ I Z R ≤
      let A₁ : ℝ := (Z₀ : ℝ) ^ (-(1 / 4 : ℝ))
      let V₃ : ℝ := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ)
      let xs : ℤ → ℝ := fun j => |coef P.w P.h j|
      let ys : ℤ → ℝ := fun i => |coef P.p P.c i|
      let Vy : ℝ := ∑' i : ℤ, if i = 0 then 0 else ys i
      let Ky : ℝ := ∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * ys i
      let Ux : ℝ := ∑' j : ℤ, if j = 0 then 0 else xs j
      let Hx : ℝ := ∑' j : ℤ, if j = 0 then 0 else Real.sqrt |(j : ℝ)| * xs j
      let u' : ℝ := 2 * ∑' j : ℕ, xs ((I : ℤ) + 1 + j)
      let v' : ℝ := 2 * ∑' i : ℕ, ys ((I : ℤ) + 1 + i)
      (2 * A₁ * (2 * blockMaxSum xs I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum ys I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I * Ux) +
         V₃ * v' * Ux) := by
  sorry

/-! ## Group G: the exceptional line (PG (4), §3; NB §4) -/

/-- G1: all modes above the clip lie on one line through a primitive `(L, n)`, and the part above the clip is at
most the full payment `(2/√r)·Σ_k √k·x_{kN}·y_{kL}` on it (PG (4)); if no mode is above the clip it is 0 -/
theorem line_le {Z Z₀ : ℕ} {R : ℤ} (P : Par) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    lineEx P Z₀ Z R = 0 ∨
      ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
        ((rN Z R L n : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) < Z₀) ∧
        lineEx P Z₀ Z R ≤ (2 / Real.sqrt (rN Z R L n)) *
          ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
            |coef P.p P.c (((k : ℤ) + 1) * L)| := by
  sorry

/-- G2 (PG §3 first sentence): directions with `L > I` or `N > I` pay at most `10/(3π³·min(h,c)·(I+1)²)` -/
theorem far_line (P : Par) (I : ℕ) (L : ℕ) (n : ℤ) (hfar : I < L ∨ (I : ℤ) < |n|) (hL : 1 ≤ L) (hn : n ≠ 0)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    2 * ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
      |coef P.p P.c (((k : ℤ) + 1) * L)| ≤ 10 / (3 * π ^ 3 * min (P.h : ℝ) P.c * ((I : ℝ) + 1) ^ 2) := by
  sorry

/-- G3 (PG §3, the tail through 64): for the box directions, the series up to 64 plus the integral tail -/
theorem line_tail (P : Par) (L : ℕ) (n : ℤ) (hL : 1 ≤ L) (hn : n ≠ 0)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| * |coef P.p P.c (((k : ℤ) + 1) * L)| ≤
      ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef P.w P.h ((k : ℤ) * n)| * |coef P.p P.c ((k : ℤ) * L)| +
        4 / (5 * π ^ 4 * (P.h : ℝ) * P.c * ((L : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) := by
  sorry

end F12S.R6
