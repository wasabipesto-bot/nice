import Windows
import R6Base

/-!
# Round 10 design sketch, part 1: shared definitions (`R10Defs`) for the field `c12_32` (base 4P + 1)

SKETCH FILE (`F12S/DESIGN-ROUND10.md` Part 2). EVERY non-theorem declaration of the round-10 sketch and nothing
else (no theorem, no `sorry`). Builder A copies it verbatim to `src/R10Defs.lean` as the first action of leg 0.
Helpers in leg files carry the leg's prefix (`x1_`, `e4_`, …); no leg defines a declaration of this file.

The written proof: `contrib/lumen/four-bridge/PROOF.md` (FB) on top of `contrib/lumen/cofactor-four/PROOF.md` (F),
both resting on `PUSH24/XII5/PROOF.md` Lemmas 1–8 (the square/cube windows and the Fourier minorant), XII7 §6
Lemma R, XII14 Corollary 4 and XII2 Lemma 5. The package's `Lumen.Address` (`digit`, `square`, `phase`, `Window`)
is XII5 Lemmas 1–2 in the signed-address form; it is reused, not redefined.

Contents: `Field32` (verbatim); `Eeven`, `Eodd` (the end bounds as window lengths); `EvenEnds`, `OddEnds`; the
minorant's transform `Fmin` (XII5 Lemma 3 (ii), F's `W`); `wT`, `DT`, `eX`; the averages `Ucube`, `Vsq`; the
square-weight transforms `cSin2`, `cSin` (F §3.1, FB §3).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

/-- the type of the field `c12_32` of `Remaining11`, verbatim -/
def Field32 : Prop := ∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1)

/-- F's even bound `P/2 + 140` as a window length: an end `< P/2 + 140` is an end `< Eeven P` (P odd) -/
def Eeven (P : ℕ) : ℕ := (P + 1) / 2 + 140
/-- F's odd bound `3P/10 − 150` as a window length (`⌈3P/10⌉ − 150`) -/
def Eodd (P : ℕ) : ℕ := cdiv (3 * P) 10 - 150

/-- every even digit has both ends below `P/2 + 140` -/
def EvenEnds (P : ℕ) : Prop :=
  ∀ x, 1 ≤ x → x < 4 * P → Even x → ¬ JGe (4 * P + 1) x (Eeven P) ∧ ¬ KGe (4 * P + 1) x (Eeven P)
/-- every odd digit has both ends below `3P/10 − 150` -/
def OddEnds (P : ℕ) : Prop :=
  ∀ x, 1 ≤ x → x < 4 * P → ¬ Even x → ¬ JGe (4 * P + 1) x (Eodd P) ∧ ¬ KGe (4 * P + 1) x (Eodd P)

/-- `F(t) = (2 − |t| + sin(π|t|)/π)/4` on `[−2, 2]`, `0` outside: the transform of XII5's minorant, F's `W` -/
noncomputable def Fmin (t : ℝ) : ℝ := if |t| ≤ 2 then (2 - |t| + Real.sin (π * |t|) / π) / 4 else 0

/-- the Fejér weight `w_T(κ) = (T − |κ|)₊/T²` -/
noncomputable def wT (T : ℕ) (κ : ℤ) : ℝ := max 0 ((T : ℝ) - |(κ : ℝ)|) / (T : ℝ) ^ 2

/-- `D_T(z) = (sin(πTz)/(T sin(πz)))²`, `1` where `sin(πz) = 0` -/
noncomputable def DT (T : ℕ) (z : ℝ) : ℝ :=
  if Real.sin (π * z) = 0 then 1 else (Real.sin (π * T * z) / ((T : ℝ) * Real.sin (π * z))) ^ 2

/-- `e(t) = exp(2πit)` -/
noncomputable def eX (t : ℝ) : ℂ := Complex.exp (2 * π * Complex.I * t)

/-- the cube average `U(h) = Σ_{|κ|<T} w_T(κ)·e(h·φ(k₀ + κ))`, `φ(k) = phase m x k / m` (XII5 §3) -/
noncomputable def Ucube (m x T : ℕ) (k₀ : ℤ) (h : ℤ) : ℂ :=
  ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((h : ℝ) * (phase m x (k₀ + κ) / m))

/-- the square average `V(h) = Σ_{a ∈ S} v_a·e(−h·y_a/b)` over square addresses `a` (sign `ε`), `b = m + 1` -/
noncomputable def Vsq (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (h : ℤ) : ℂ :=
  ∑ a ∈ S, (v a : ℂ) * eX (-(h : ℝ) * (square m x ε a : ℝ) / ((m : ℝ) + 1))

/-- `c(u) = ∫₀¹ sin²(πt)·e(−ut) dt` (F §3.1) -/
noncomputable def cSin2 (u : ℝ) : ℂ := ∫ t in (0 : ℝ)..1, (Real.sin (π * t) ^ 2 : ℂ) * eX (-u * t)
/-- `c(u) = ∫₀¹ sin(πt)·e(−ut) dt` (FB §3) -/
noncomputable def cSin (u : ℝ) : ℂ := ∫ t in (0 : ℝ)..1, (Real.sin (π * t) : ℂ) * eX (-u * t)

end F12S.R10
