import R12Defs
import F12S.Next.C0

/-!
# Round 12 design sketch, part 2: the tests of ND §§1–3 on one cube interval (`R12Layer`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND12.md` Part 3, groups G, S, R, C, N). The text is
`contrib/lumen/nine-dyadic/PROOF.md` (ND) §§1–3. Hand-over chain (design §4.2): an end (G1, G2) or an interior
segment (S1, S2) is a `Seg` of a phase (1) (`Fq`); a `Tested` object is handed to C7 `pairs`, which returns the
relation `qZ = mH + t` with `(q, |t|)` in the list `Tab d`. Inside: G3 (pure quadratic sums) → C0 ((4) for the
phase (1)) → C4 (even `r`), C4b (the grid), C5 (one relation), C6 with N1a ((5)), N1b (the list), R1, R2 (the
reflections that remove `q ≡ 2 (mod 4)` and, for `d = 8`, odd `q`).
No statement of this file depends on the value of `c₀`, and `c₁` enters only through `d | c₁`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-! ## Group G: the layer (ND §1 with XII5 Lemmas 1, 2, 7, 8) -/

/-- G0 `phase_Fq` (ND (1) for ends): `X = x³`, `W = 0`, `η = 1`, constant `X/m²` -/
theorem phase_Fq (m x : ℕ) (k : ℤ) :
    phase m x k = Fq m ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / (m : ℝ) ^ 2) k := by
  sorry

/-- G1 `seg_high` (XII5 Lemmas 1, 2 at a high end: `Window.high` with the cube–cube distinctness of
`C70.Bridge.highOK_inj`) -/
theorem seg_high {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E) (h : KGe (m + 1) x E) :
    Seg m x E 1 1 (phase m x) 2 ((E : ℤ) - 5) := by
  sorry

/-- G2 `seg_low` (the same at a low end: `Window.low` with `C70.Bridge.lowOK_inj`) -/
theorem seg_low {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (h : JGe (m + 1) x E) :
    Seg m x E (-1) 3 (phase m x) (-(E : ℤ)) (-1) := by
  sorry

/-- G3 `quad_bounds` (XII5 Lemmas 7, 8 for any quadratic phase `ψ(κ) ≡ (A/r)·C(κ,2) + βκ + γ (mod 1)`,
`gcd(A, r) = 1`): the three bounds of the Fejér average and the expansion into `r` kernels at the arguments
`β + (η + j)/r`, `η = 1/2` for even `r`. Consumers: C0 (the cube average) and K2 (ND (8), `T = H₀`) -/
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

/-- C0 `cube_bounds` (ND (4) and the expansion used for (5)): for the phase (1), a frequency `h` with
`h·X/m = A/r` in lowest terms and `r·h·c₁/m` integral, `θ = ‖A/m + [2 | r]/2‖` (for `X = dZ`: `A = NZ`,
`θ = ‖NZ/m + [2 | r]/2‖`). From G3 with `β = A·k₀/r + h·c₁/m + η·A/(r·m)` -/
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

/-! ## Group S: the two interior segments (ND §1 with XII8 §0 and Lemma 3) -/

/-- S1 `seg_x1` (the segment of `X₁ = 3ac² − 2c³ = 27C²(3A − 2C)` at the positions `v + 4 … v + min(u, v) − 1`,
with the high square window of `a = 3A` (`Next.c12_0_holds` and `Lumen.Address.high` for `win`); from round 8's
`mid_cube_digit`, `middle_runs`, the niceness of the word for the cube–cube distinctness, and the binomial
rewriting of `Fmid` into (1): `η = −1`, `27 | c₁`) -/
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

/-- S2 `seg_x7` (the segment of `X₇ = 3a²c − 2a³ = 27A²(3C − 2A)` at the positions
`max(2L, L + 2v) + 4 … 2L + v − 1`, `L = u + v`; XII8 Lemma 3 for the exponents above `max(2L, L + 2v)`:
round 11's `mid7_digit` and `cross_windows` if built, else on the model of round 8's `mid_cube_digit`) -/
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

/-! ## Group R: the two reflections (ND §2) -/

/-- R1 `refl_int` (ND §2, integer test): `qZ = mH + t` with `q` even, `H` odd, `t ≡ 2 (mod 4)`,
`7.1·d·|t|·q·D² ≤ m` and `M/4 + 4qD ≤ E − 6` (`M = m/(dD)`) makes a cube digit repeat -/
theorem refl_int {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False := by
  sorry

/-- R2 `refl_half` (ND §2, half-integer test for the end with `d = 8`, through `R12Half`'s `half`): odd `q ≤ 143`
and odd `|t| ≤ 700` make a cube digit repeat. End phase only (`c₁ = 0`, `η = 1`, constant `X/m²`) -/
theorem refl_half {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq143 : q ≤ 143) (ht : Odd t) (ht700 : |t| ≤ 700) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False := by
  sorry

/-! ## Group C: the certificate, the grid and the list (ND §3) -/

/-- C1 `seg_cert` (ND (3); XII5 Lemmas 3–6 for an arbitrary cube phase, folded to `h ≥ 1`): weights
`w h = (|V(h)| + |V(−h)|)/2 ∈ [0, 1]` of the median square average with `Σ 2f(h/b)·w h ≤ 2b/T` and
`1/2 ≤ Σ 2f(h/b)·|U(h)|·w h + 8/b³`. Only `disjoint` and `win` of the `Seg` are used: `median_mass` (round 10)
on the window of `win`, the certificate `cert1` for an arbitrary phase (round 11's `cert_cross`, `Ugen = Ucub`
by `rfl`), `|U(−h)| = |U(h)|` and the finite support of `Fmin` -/
theorem seg_cert {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

/-- C4 `even_small` (ND §3, "Even r"): off the grid `h = j·m/K` the cube average is below `.0013` (from C0,
the inversion to `2NZ = mH + t`, `|t| < 8 800 000`, `N < 2d·600 000`, and R1) -/
theorem even_small {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kgrid d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ h‖ < 13 / 10000 := by
  sorry

/-- C4b `grid_cert` (ND §3: (3) split into the grid and the rest): for some centre `k₀`,
`1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0013·(2b/T) + 8/b³`, `h_j = j·m/K` (from C1 and C4) -/
theorem grid_cert {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
        2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖
      + 13 / 10000 * (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

/-- C5 `odd_rel` (ND §3, "Odd r", first half): one grid index has `|U| ≥ .003`, hence `qZ = mH + t` with
`gcd(q, H) = 1`, `1 ≤ q ≤ 143`, `|t| ≤ 700` (from C4b and C0) -/
theorem odd_rel {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 143 ∧ |t| ≤ 700 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

/-- N1a `w72_le` (the numeric interface of (5)): the table bounds `min(1, 2f(j/72) + 2/m₀)`, `m₀ = 9·2^58` -/
theorem w72_le {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 143) :
    min 1 (2 * Fmin ((j : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 j : ℚ) : ℝ) := by
  sorry

/-- C6 `five` (ND (5), with the rational table): a relation `qZ = mH + t`, `gcd(q, H) = 1`, `q ≤ 143`,
`0 < |t| ≤ 700` of a tested phase gives `.44 ≤ S5q d q |t|` (from C4b, C0, N1a) -/
theorem five {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 143) (ht0 : t ≠ 0)
    (ht : |t| ≤ 700) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S5q d q t.natAbs := by
  sorry

/-- N1b `tab_complete` (ND §3, "Exact bounds", rational arithmetic only): an admissible pair that passes (5) is
in the list -/
theorem tab_complete {d q t : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) (hadm : Adm d q t)
    (h5 : (44 / 100 : ℚ) ≤ S5q d q t) : (q, t) ∈ Tab d := by
  sorry

/-- C7 `pairs` (ND §3, summary): a tested phase has a relation `qZ = mH + t`, `gcd(q, H) = 1`, with `(q, |t|)`
in the list of its row. For `d = 8` the phase must be the end phase (R2). From C5, the arithmetic of `Adm`,
R1 (`q ≡ 2 (mod 4)`), R2 (`d = 8`, odd `q`), C6 and N1b -/
theorem pairs {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d := by
  sorry

end F12S.R12
