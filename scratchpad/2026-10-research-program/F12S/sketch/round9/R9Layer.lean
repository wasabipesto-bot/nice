import R9Defs

/-!
# Round 9 design sketch, part 2: every statement one leg needs from another (`R9Layer`)

SKETCH FILE: every `sorry` is intended; each is the body of a statement for a builder (`F12S/DESIGN-ROUND9.md`
Part 2, groups A–D). Every statement was tested by the designer at degenerate values and vacuous instances before
freezing (design §2.3, table); the hypotheses that the tests added are marked `-- (test k)`.

Notation: `x_j = |coef w h j|` (address trapezoid), `Y_i = Ycoef a i` (cell aliases), `r(i,j) = m/gcd(m, i + jR)`
(`F12S.R6.rN m R i j`; for a unit `d = 1`, `Z = m`), `T = ⌊(⌈m/10⌉ − 5)/2⌋`.
-/

namespace F12S.R9

open Real Finset F12S F12S.R8

/-! ## Group A: the two-lift test (TL §1, (1)–(3)) and the Fejér average (TL §2) -/

/-- A1 `masterTL` (TL (1), (2), averaged): for a long unit digit, with the tent radius `a` (`1/(m+1) ≤ 1/2 − a`,
so that the tent's support lies in `(1/b, 1 − 1/b)`) and the address trapezoid in the arc (`w + h < 1/10 − 5/M`,
`M = 16·10⁶`, track N's form; both TL trapezoids have `w + h = .099999`),
the main term `w·a²` is at most the sum over all other modes and aliases `ξ = jR/m + s` of their weights times the
centred Fejér mean of their phase (binomial coefficient `(ξ + i/m)x³`, linear coefficient `(ξ + i/m)x³(k₀ + 1/m)`).
Track N's `master_SL` is the aggregated form of the same test for `g > 1` (see `FOR-TRACK-N.md`). -/
theorem masterTL {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      w * a ^ 2 ≤
        (∑' s : ℤ, if s = 0 then 0 else
          w * Hs a s * Hs a (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            let ξ : ℝ := ij.2 * R / m + s
            |F12S.R6.coef w h ij.2| * Hs a ξ * Hs a (ij.1 - ξ) *
              fejQ (Tw m) ((ξ + ij.1 / m) * (x : ℝ) ^ 3) ((ξ + ij.1 / m) * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ))) := by
  sorry

/-- A2 `master_agg`: the aggregated form at `a = aTL` (shift identity, Lemma C per mode; the origin's other
aliases paid in full, `w(Y₀ − a²)`) -/
theorem master_agg {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧
      w * (2 * aTL ^ 2 - Y0TL) ≤
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          |F12S.R6.coef w h ij.2| * Ycoef aTL ij.1 * Lumen.Fejer.rho (Tw m) (F12S.R6.rN m R ij.1 ij.2) := by
  sorry

/-! ## Group B: TL §2, the line and its caps -/

/-- B1 `series_U2`: the true series of TL §2 at `(w, h) = (.07, .029999)`, `a = aTL` are below the finite
upper values of the ledger -/
theorem series_U2 :
    let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    (∑' j : ℤ, if j = 0 then 0 else x j) ≤ F12S.R8.S.uU w2 h2 ∧
    (∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j) ≤ F12S.R8.S.u1U w2 h2 ∧
    (∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) ≤ LayerI.C62.KU ∧
    (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j) ≤ b05U ∧
    (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j) ≤ b15U := by
  sorry

/-- B2 `split_TL` (TL §2: `C`, (5) or (6), and the line): the aggregated sum is at most `C + W + line` for any
primitive line `(L, n)` containing the small vectors, with `W = W5`, or `min(W5, W6 D²)` once `D² ≥ r·max(L, N)` -/
theorem split_TL {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {T : ℕ}
    (hT : (m : ℝ) / 20 - 3 ≤ T) {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1)
    (hsm : SmallOn m R L n) (D2 : ℕ) (hD : D2 = 0 ∨ F12S.R6.rN m R L n * max L n.natAbs ≤ D2) :
    let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    let u : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
    let D1 : ℝ := ∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j
    let K : ℝ := ∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i
    let b0 : ℝ := (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j)
    let b1 : ℝ := (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j)
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (F12S.R6.rN m R ij.1 ij.2)) ≤
      C2 u D1 K + (if D2 = 0 then W5 u K b0 b1 else min (W5 u K b0 b1) (W6 D2 u D1 K)) +
      (2 / √(F12S.R6.rN m R L n : ℝ)) * ∑' k : ℕ,
        √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * x ((k + 1) * n) * Ycoef aTL ((k + 1) * L) := by
  sorry

/-- B3 `round_caps`: a round's numbers turn a lower bound `μ ≤ (2/√r)·Σ_k √gcd(k, r)·x_{kN}·Y_{kL}` into
`r ≤ cap` (far directions, the exact range `(cap, rmax]`, the `√k` range beyond; the tail `k > 128`) -/
theorem round_caps (rd : Round62) (hOK : rd.OK) {L N r : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (hcop : Nat.Coprime L N)
    (hr : 1 ≤ r)
    (hμ : (rd.mu : ℝ) ≤ (2 / √(r : ℝ)) * ∑' k : ℕ,
      √(Nat.gcd (k + 1) r : ℝ) * |F12S.R6.coef w2 h2 ((k + 1) * N : ℕ)| * Ycoef aTL ((k + 1) * L : ℕ)) :
    r ≤ capOf rd L N := by
  sorry

/-- B4 `short_line`: TL §2 through all rounds: a long unit digit has `R` and a primitive line `(L, n)` containing
its small vectors, with `r(L, n) ≤ cap` of the last round -/
theorem short_line {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK) (hne : rounds ≠ [])
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs := by
  sorry

/-! ## Group C: TL §3, the line with its linear phase -/

/-- C1 `fej_alias` (TL (8)): the centred Fejér mean of `e((A/d)·v(v−1)/2 + βv)`, `gcd(A, d) = 1`, is at most
`(1/√d)·d²/(4T²δ²)` with `δ = ‖dβ + η‖ > 0`, `η = 1/2` for even `d`, `0` for odd `d` -/
theorem fej_alias {T d : ℕ} (hT : 1 ≤ T) (hd : 1 ≤ d) {A : ℤ} (hA : Int.gcd A d = 1) (β : ℝ)
    (hδ : 0 < |(d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0) - round ((d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0))|) :
    fejQ T ((A : ℝ) / d) β ≤
      (1 / √(d : ℝ)) * (d : ℝ) ^ 2 /
        (4 * (T : ℝ) ^ 2 * |(d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0) -
          round ((d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0))| ^ 2) := by
  sorry

/-- C2 `elim9` (TL (9), `eliminate` in `Alias.lean`): `m ∣ r(Lx² + n)` and `t ≡ y·x³` give
`m ∣ r(L³t² + n³y²)` -/
theorem elim9 {m r : ℕ} {L x y t n : ℤ} (hdiv : (m : ℤ) ∣ r * (L * x ^ 2 + n))
    (ht : t ≡ y * x ^ 3 [ZMOD (m : ℤ)]) : (m : ℤ) ∣ r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2) := by
  sorry

/-- C3 `zero9` (TL "Zero in (9)"): with `L ≤ 2` the zero forces `L = 1`, `n = −c²`, `t = ±c³y` -/
theorem zero9 {L : ℕ} {n t y : ℤ} (hL : 1 ≤ L) (hL2 : L ≤ 2) -- (test 5: false for L = 4, n = −1, y = 8t)
    (hn : n ≠ 0) -- (test 4: false for n = 0, L = 1)
    (hcop : Int.gcd L n = 1) (hy : y ≠ 0) (h0 : (L : ℤ) ^ 3 * t ^ 2 + n ^ 3 * y ^ 2 = 0) :
    L = 1 ∧ ∃ c : ℕ, 1 ≤ c ∧ n = -((c : ℤ) ^ 2) ∧ (t = (c : ℤ) ^ 3 * y ∨ t = -((c : ℤ) ^ 3 * y)) := by
  sorry

/-- C4 `recover` (TL §3, `recover` in `Alias.lean`): `m ∣ r(x² − Z²)` and `m ∣ y(x³ − Z³)` give
`m ∣ lcm(r, |y|)·(x − Z)` for a unit `x` -/
theorem recover {m r : ℕ} {x Z y : ℤ} (hco : IsCoprime x (m : ℤ)) (h1 : (m : ℤ) ∣ r * (x ^ 2 - Z ^ 2))
    (h2 : (m : ℤ) ∣ y * (x ^ 3 - Z ^ 3)) : (m : ℤ) ∣ (Nat.lcm r y.natAbs : ℤ) * (x - Z) := by
  sorry

/-- C5 `tent_shift` (TL §3 "Summation"): the product of the two tent transforms at `a = aTL`, shifted by `kL/m`, is
at most the product at `a = 1/2` plus `(1 + .53kL)/M` -/
theorem tent_shift {m k L : ℕ} (hm : 1000000000 ≤ m) (t : ℝ) :
    Hs aTL (t - (k * L : ℝ) / m) * Hs aTL ((k * L : ℝ) - t + (k * L : ℝ) / m) ≤
      LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 := by
  sorry

/-- C6 `phase_main` (TL §3 whole): for a long unit digit outside TL §4's families, with the line of B4 and
`(L, N) ∈ {(1, 1…9), (2, 1)}`, the layer-I case `(L, N, r, u₀)` FAILS for admissible series values, i.e.
`w·a² ≤ lhs62` (`u₀ = ((L + nR)/gcd(m, L + nR)) mod r`) -/
theorem phase_main {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) (hS : ¬ Small4 m x) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hsm : SmallOn m R L n)
    (hLN : (L = 1 ∧ n.natAbs ≤ 9) ∨ (L = 2 ∧ n.natAbs = 1)) :
    let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    ∃ uR D1R KR : ℝ, 0 ≤ uR ∧ uR ≤ LayerI.C62.uU ∧ 0 ≤ D1R ∧ D1R ≤ LayerI.C62.D1U ∧ 0 ≤ KR ∧
      KR ≤ LayerI.C62.KU ∧
      LayerI.C62.wR * LayerI.C62.aR ^ 2 ≤ LayerI.C62.lhs62 L n.natAbs r u₀ uR D1R KR := by
  sorry

/-- C7 `u0_coprime`: the `u₀` of C6 is below `r` and coprime to it (`u₀ = 0` exactly when `r = 1`) -/
theorem u0_coprime {m : ℕ} (hm : 1 ≤ m) (R : ℤ) {L : ℕ} {n : ℤ} :
    let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    1 ≤ r ∧ u₀ < r ∧ Nat.Coprime u₀ r := by
  sorry

/-! ## Group D: TL §4 and C12.60 -/

/-- D1 `lemmaT` (XII15 Lemma T): the digits `1` and `m − 1` are not long for `m ≥ 71` -/
theorem lemmaT {m : ℕ} (hm : 71 ≤ m) : ¬ Long (m + 1) 1 ∧ ¬ Long (m + 1) (m - 1) := by
  sorry

/-- D2 `unit_arcs` (C12.60, `contrib/lumen/unit-arcs/NOTES.md` §§1–3): units `x = Z + aN`, `Z = ±1`,
`m = hN ≥ 2048(h² + 2)²`, `h ≥ 2`, `1 ≤ a < h`, `gcd(a, h) = 1`, have no long end -/
theorem unit_arcs {m h N a x : ℕ} {Z : ℤ} (hh : 2 ≤ h) (hmN : m = h * N) (hsize : 2048 * (h ^ 2 + 2) ^ 2 ≤ m)
    (ha1 : 1 ≤ a) (hah : a < h) (hcop : Nat.Coprime a h) (hZ : Z = 1 ∨ Z = -1)
    (hx : (x : ℤ) = Z + a * N) (hxm : x < m) (hco : Nat.Coprime x m) : ¬ Long (m + 1) x := by
  sorry

/-- D3 `two_shift` (TL §4, `Z = ±2`, `H ≤ 8`): with the eight progression tests, no long end -/
theorem two_shift {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK) (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) {Z : ℤ}
    (hZ : Z = 2 ∨ Z = -2) (hH : HZ m x Z ≤ 8) : ¬ Long (m + 1) x := by
  sorry

/-- D4 `small4_not_long`: TL §4 whole (D1 at `H = 1`, D2 for `2 ≤ H ≤ 24` since `2048·(24² + 2)² < 10⁹`, D3) -/
theorem small4_not_long {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK)
    (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) (hS : Small4 m x) :
    ¬ Long (m + 1) x := by
  sorry

end F12S.R9
