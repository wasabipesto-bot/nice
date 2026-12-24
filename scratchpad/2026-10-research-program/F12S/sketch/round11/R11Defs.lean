import R10Defs
import R8SDefs

/-!
# Round 11 design sketch, part 1: shared definitions (`R11Defs`) for the field `c12_34` (base 8P + 1)

SKETCH FILE (`F12S/DESIGN-ROUND11.md` Part 2). EVERY non-theorem declaration of the round-11 sketch and nothing
else (no theorem, no `sorry`). Builder A copies it verbatim to `src/R11Defs.lean` as the first action of leg 0.
Helpers in leg files carry the leg's prefix; no leg defines a declaration of this file.

The written proof: `contrib/lumen/eight-bridge/PROOF.md` (EB), with `contrib/lumen/cofactor-eight/PROOF.md` (E8)
§§1, 3.3, 3.4, 4 and `contrib/lumen/eight-24/PROOF.md` (T24) §§1–2 as it cites them, `PUSH24/XII8/PROOF.md` §§0–3
(Theorem 2), `PUSH24/XII14/PROOF.md` §2 (Lemma W) and `PUSH24/XII2/PROOF.md` §1 (Lemma 5). The window objects are
the package's (`Lumen.Address`), the layer is round 10's (`F12S.R10`), `CrossWin`, `cubeCoef` are round 8's
(`F12S.R8.S`); none is redefined.

Contents: `Field34` (verbatim); the lengths `E8`, `T8`, `Etop`; `OddEnds8`, `TopEnds8`; the general cube average
`Ugen`; the middle phase `Fcut` with the cut `cut7` and the segment cubes `X1`, `X7`, `Z1`, `Z7`; the weight table
`wtab` and the certificate inequality `Ineq7` (EB (7)); the end list `EndList`, `EndRel`, the middle relation
`MidRel`; the triangles `triW`, `triPer`, `triA` of the count; the square coordinates `arcB`, `arcC`, `arcRho`,
`arcSig` of an end; `PairShape`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the type of the field `c12_34` of the package's structure, verbatim -/
def Field34 : Prop := ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)

/-- EB's `E = ⌈.5994P⌉` -/
def E8 (P : ℕ) : ℕ := cdiv (5994 * P) 10000
/-- EB's `T = ⌊(E − 5)/2⌋` -/
def T8 (P : ℕ) : ℕ := (E8 P - 5) / 2
/-- XII14 Corollary 8(a) as a window length: an end `≤ P + 1029` is an end `< Etop P` -/
def Etop (P : ℕ) : ℕ := P + 1030

/-- every odd digit has both ends below `E8 P` (EB §1) -/
def OddEnds8 (P : ℕ) : Prop :=
  ∀ x, 1 ≤ x → x < 8 * P → ¬ Even x → ¬ JGe (8 * P + 1) x (E8 P) ∧ ¬ KGe (8 * P + 1) x (E8 P)

/-- every digit `1 ≤ x ≤ m − 1` has both ends at most `P + 1029` (XII14 Corollary 8(a)) -/
def TopEnds8 (P : ℕ) : Prop :=
  ∀ x, 1 ≤ x → x < 8 * P → ¬ JGe (8 * P + 1) x (Etop P) ∧ ¬ KGe (8 * P + 1) x (Etop P)

/-- the cube average for an arbitrary phase `F` (an end of either digit, or a middle segment):
`U_F(h) = Σ_{|κ|<T} w_T(κ)·e(h·F(k₀ + κ)/m)`; `Ucube m x = Ugen m (phase m x)` by `rfl` -/
noncomputable def Ugen (m : ℕ) (F : ℤ → ℝ) (T : ℕ) (k₀ h : ℤ) : ℂ :=
  ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((h : ℝ) * (F (k₀ + κ) / m))

/-- XII8 Lemma 3: the phase of the cube digit at physical position `k`, for the exponents `f > cut` of
`(a·z^(u+v) + (c − a)·z^v − c)³`; `Fmid m a c u v = Fcut m a c u v v` by `rfl` -/
noncomputable def Fcut (m a c u v cut : ℕ) (k : ℤ) : ℝ :=
  let fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f)
  let X : ℝ := ∑ f ∈ fs, (cubeCoef a c u v f : ℝ)
  let W : ℝ := ∑ f ∈ fs, (f : ℝ) * cubeCoef a c u v f
  X / (m : ℝ) ^ 2 + (W - (k + 1) * X) / m +
    ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2)

/-- the last exponent below the segment of `X₇`: `max(2L, L + 2v)`, `L = u + v` (XII8 §0, both orientations) -/
def cut7 (u v : ℕ) : ℕ := u + v + v + max u v

/-- `X₁ = 3ac² − 2c³` (XII8 §0) -/
def X1 (a c : ℕ) : ℤ := 3 * (a : ℤ) * (c : ℤ) ^ 2 - 2 * (c : ℤ) ^ 3
/-- `X₇ = 3a²c − 2a³` (XII8 §0) -/
def X7 (a c : ℕ) : ℤ := 3 * (a : ℤ) ^ 2 * (c : ℤ) - 2 * (a : ℤ) ^ 3
/-- EB §2: `Z₁ = 3AC² − 2C³`, `A = a/2`, `C = c/2` -/
def Z1 (a c : ℕ) : ℤ := 3 * ((a / 2 : ℕ) : ℤ) * ((c / 2 : ℕ) : ℤ) ^ 2 - 2 * ((c / 2 : ℕ) : ℤ) ^ 3
/-- EB §2: `Z₇ = 3A²C − 2A³` -/
def Z7 (a c : ℕ) : ℤ := 3 * ((a / 2 : ℕ) : ℤ) ^ 2 * ((c / 2 : ℕ) : ℤ) - 2 * ((a / 2 : ℕ) : ℤ) ^ 3

/-- EB §1: the upper bounds `w_j` for `2W(jP/b)`, `j = 1, …, 15` (`0` outside) -/
def wtab (j : ℕ) : ℚ :=
  ([999 / 1000, 988 / 1000, 960 / 1000, 910 / 1000, 835 / 1000, 738 / 1000, 624 / 1000, 501 / 1000, 377 / 1000,
    263 / 1000, 166 / 1000, 91 / 1000, 41 / 1000, 13 / 1000, 2 / 1000] : List ℚ).getD (j - 1) 0

/-- EB (7): `1/2 ≤ err + Σ_{j=1}^{15} 2W(jP/b)·D_T(jZ/(8P))`, `T = T8 P`, `b = 8P + 1` -/
def Ineq7 (P : ℕ) (err : ℝ) (Z : ℤ) : Prop :=
  (1 / 2 : ℝ) ≤ err + ∑ j ∈ Finset.Icc (1 : ℕ) 15,
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) * DT (T8 P) ((j : ℝ) * Z / (8 * (P : ℝ)))

/-- EB §2.2: the end list for `QY = 8Ph + t`, `Y = y³` (odd `y`: three rows; even `y`: `|t| = 8`) -/
def EndList (Q : ℕ) (t : ℤ) (y : ℕ) : Prop :=
  (Odd y ∧ ((Q = 2 ∧ (|t| = 2 ∨ |t| = 6 ∨ |t| = 10 ∨ |t| = 14)) ∨ (Q = 4 ∧ (|t| = 4 ∨ |t| = 12)) ∨
      (Q = 6 ∧ (|t| = 2 ∨ |t| = 10 ∨ |t| = 14)))) ∨
  (Even y ∧ (Q = 2 ∨ Q = 4 ∨ Q = 6) ∧ |t| = 8)

/-- an end relation of EB §2: `Q·y³ = 8Ph + t`, `gcd(h, Q) = 1`, `(Q, t)` in the end list -/
def EndRel (P y Q : ℕ) (h t : ℤ) : Prop :=
  (Q : ℤ) * (y : ℤ) ^ 3 = 8 * P * h + t ∧ Int.gcd h Q = 1 ∧ EndList Q t y

/-- a middle relation of EB §2: `Z ≡ 0 (mod P)`, or `Q·Z = 8Ph + t` with `Q ≤ 7`, `0 < |t| ≤ 17` -/
def MidRel (P : ℕ) (Z : ℤ) : Prop :=
  (P : ℤ) ∣ Z ∨ ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 17 ∧ (Q : ℤ) * Z = 8 * P * h + t

/-- the triangle `(S − |p − p₀|)₊` -/
noncomputable def triW (S : ℕ) (p₀ p : ℤ) : ℝ := max 0 ((S : ℝ) - |((p - p₀ : ℤ) : ℝ)|)

/-- the triangle of half-width `R` around `z₀`, periodised modulo `N` -/
noncomputable def triPer (N R : ℕ) (z₀ z : ℤ) : ℝ :=
  ∑ z' ∈ Finset.Icc (z₀ - R) (z₀ + R), if (z' - z) % (N : ℤ) = 0 then triW R z₀ z' else 0

/-- EB §3's weight in `n`: the triangle `A_H`, or the perturbed `A_H − A_{H/2}/2` -/
noncomputable def triA (H : ℕ) (pert : Bool) (n : ℤ) : ℝ :=
  if pert then triW H 0 n - triW (H / 2) 0 n / 2 else triW H 0 n

/-- EB §4 / T24 §2, the square coordinates of the digit `2·ys` at the high end (`εs = 1`) or the low end: with
`B = ⌊ys²/N⌋`, `N = 2P`, the square digit at address `a` is `4u_a + ρ + [u_a ≥ σ]`, `u_a = [c₁ + a·ys²]_N`, where
`4c₁ + ρ = arcB` (`B` at the high end, `−B − 1` at the low end), `0 ≤ ρ < 4` -/
def arcB (P ys : ℕ) (εs : ℤ) : ℤ :=
  if εs = 1 then ((ys ^ 2 / (2 * P) : ℕ) : ℤ) else -((ys ^ 2 / (2 * P) : ℕ) : ℤ) - 1
/-- `c₁ = ⌊arcB/4⌋` -/
def arcC (P ys : ℕ) (εs : ℤ) : ℤ := arcB P ys εs / 4
/-- `ρ = arcB mod 4` -/
def arcRho (P ys : ℕ) (εs : ℤ) : ℤ := arcB P ys εs % 4
/-- `σ = N − [ys²]_N` at the high end, `[ys²]_N` at the low end -/
def arcSig (P ys : ℕ) (εs : ℤ) : ℤ :=
  if εs = 1 then 2 * (P : ℤ) - ((ys ^ 2 % (2 * P) : ℕ) : ℤ) else ((ys ^ 2 % (2 * P) : ℕ) : ℤ)

/-- what the reduction of EB's first paragraph leaves of a nice two-run word `[a]^u [c]^v` of base `8P + 1`:
both digits in `[1, m − 1]`, distinct, even, not both divisible by four, both runs of length in
`[E8 P, P + 1029]`, with the two ends of [C12] -/
def PairShape (P u v a c : ℕ) : Prop :=
  1 ≤ a ∧ a < 8 * P ∧ 1 ≤ c ∧ c < 8 * P ∧ a ≠ c ∧ Even a ∧ Even c ∧ u + v = Lw (8 * P + 1) ∧
    E8 P ≤ u ∧ E8 P ≤ v ∧ u < Etop P ∧ v < Etop P ∧ ¬ (4 ∣ a ∧ 4 ∣ c) ∧
    JGe (8 * P + 1) c v ∧ KGe (8 * P + 1) a u

end F12S.R11
