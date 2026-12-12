import Conj5.Strings

/-!
# The high part (BLUEPRINT-F5 §4.9, module `HighPart`; PROOF Definition 6.1, Lemmas 6.2, 6.3)

All sizes are behind definitions; nothing here is ever evaluated (`w`, `G`, `T` are astronomically large).
F5-D7: `w`, `G` are multiples of `P` defined through `Nat.log`, not the least such multiples.
Switches are 0-indexed (`ν : Fin ns`; PROOF's `ν` is `ν + 1`).
-/

namespace Conj5

open Finset

/-- `𝒜₀` (a natural upper bound for the sum of the absolute values of the coefficients of `n₀`) -/
def A0 {b : ℕ} (m : ℕ) (M : Macro b) : ℕ :=
  4 + ∑ i ∈ range m, ((M.C i).natAbs + ∑ j : Fin b, (M.Dm i j).natAbs) + M.Hc

/-- `A_max = b^{jmax} + L₀ b^h` (`A_top < b^{jmax}`) -/
def Amax (b jmax : ℕ) : ℕ := b ^ jmax + L0 b * b ^ hh b

/-- `𝒜 = 8(1 + 𝒜₀)³ A_max³ b^{h+3P}` -/
def Acal {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ :=
  8 * (1 + A0 m M) ^ 3 * Amax b jmax ^ 3 * b ^ (hh b + 3 * PP b)

/-- `w`: a multiple of `P` with `b^w > 2d³𝒜` -/
def wW {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ :=
  PP b * (Nat.log b (2 * dd b ^ 3 * Acal m M jmax) + 1)

/-- `Z₀ = w + 2h + 3P` -/
def Z0 {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ := wW m M jmax + 2 * hh b + 3 * PP b

/-- `G`: a multiple of `P`, `G ≥ w + 4h + 3Z_max + 3P`, `Z_max = Z₀ 4^{ns}` -/
def GG {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ :=
  PP b * ((wW m M jmax + 4 * hh b + 3 * (Z0 m M jmax * 4 ^ ns) + 3 * PP b) / PP b + 1)

/-- `T = G · 16^{3ns+1}` -/
def TT {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ := GG m M jmax ns * 16 ^ (3 * ns + 1)

/-- `Θ = 3T + 2w` -/
def Theta {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ := 3 * TT m M jmax ns + 2 * wW m M jmax

/-- the radix-16 codes `E_{ν,i}` (`i = 1, 2, 3`) -/
def Ec (ν i : ℕ) : ℕ := 16 ^ (3 * ν + i)

/-- the exponents of the labels (Definition 6.1); `η ν = true`: separated (`η_ν = P`) -/
def hexp {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) (η : Fin ns → Bool) : HighExp ns where
  elo := fun ν => GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) - Z0 m M jmax * 4 ^ (ν : ℕ)
  ehi := fun ν => GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) + (if η ν then PP b else 0)
  eU := fun ν => GG m M jmax ns * (3 * Ec ν 1)
  eV := fun ν => GG m M jmax ns * (3 * Ec ν 2)
  eW := fun ν => GG m M jmax ns * (3 * Ec ν 3) - hh b
  eT := TT m M jmax ns

/-- the label variables -/
def isLabel {q ns : ℕ} : Var q ns → Bool
  | .Y => false
  | .Z _ => false
  | _ => true

/-- a pattern: a monomial in the label variables of degree at most `3` -/
def IsPattern {q ns : ℕ} (L : Var q ns →₀ ℕ) : Prop :=
  (∀ v ∈ L.support, isLabel v = true) ∧ ldeg L ≤ 3

/-- the code of a pattern (`lo`/`hi` copies of `s_ν` both have code `σ_ν`) -/
def code {q ns : ℕ} (L : Var q ns →₀ ℕ) : ℕ :=
  ∑ ν : Fin ns, ((L (.lo ν) + L (.hi ν)) * (Ec ν 1 + Ec ν 2 + Ec ν 3) + L (.U ν) * (3 * Ec ν 1)
      + L (.Vv ν) * (3 * Ec ν 2) + L (.Ww ν) * (3 * Ec ν 3)) + L .T * 16 ^ (3 * ns + 1)

/-- the multiset `E` of a pattern (copies of `s_ν` identified) -/
def collapse {q ns : ℕ} (L : Var q ns →₀ ℕ) : (Fin ns → ℕ) × (Fin ns → ℕ) × (Fin ns → ℕ) × (Fin ns → ℕ) × ℕ :=
  (fun ν => L (.lo ν) + L (.hi ν), fun ν => L (.U ν), fun ν => L (.Vv ν), fun ν => L (.Ww ν), L .T)

/-- the designed pair of switch `ν`: `{s_ν, s_ν, s_ν}` (all upper copies) and `{u_ν, v_ν, w_ν}` -/
noncomputable def triS {q ns : ℕ} (ν : Fin ns) : Var q ns →₀ ℕ := Finsupp.single (.hi ν) 3

noncomputable def triU {q ns : ℕ} (ν : Fin ns) : Var q ns →₀ ℕ :=
  Finsupp.single (.U ν) 1 + Finsupp.single (.Vv ν) 1 + Finsupp.single (.Ww ν) 1

/-- **Lemma 6.2 (decoding)** -/
theorem code_decode {q ns : ℕ} {L L' : Var q ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (h : code L = code L') :
    collapse L = collapse L' ∨ ∃ ν, (collapse L = collapse (triS (q := q) ν) ∧ collapse L' = collapse (triU (q := q) ν)) ∨
      (collapse L = collapse (triU (q := q) ν) ∧ collapse L' = collapse (triS (q := q) ν)) := by
  sorry

theorem code_le {q ns : ℕ} {L : Var q ns →₀ ℕ} (hL : IsPattern L) :
    code L ≤ ldeg L * 16 ^ (3 * ns + 1) ∧ (code L = ldeg L * 16 ^ (3 * ns + 1) → L = Finsupp.single (Var.T : Var q ns) (ldeg L)) := by
  sorry

/-- the standing hypotheses on the high part (Definition 6.1) -/
structure HighOk (b m : ℕ) (M : Macro b) (jmax ns : ℕ) (H : High ns) : Prop where
  hb : 20 ≤ b
  hjmax : 3 ≤ jmax
  hAtop : H.Atop < b ^ jmax
  hAtop1 : 1 ≤ H.Atop
  hAtopd : dd b ^ 2 ∣ H.Atop
  hctype : ∀ ν, 1 ≤ H.ctype ν ∧ H.ctype ν ≤ b - 1

/-- **Lemma 6.3 (a)**: distinct patterns are `w + h` apart, except the designed pairs -/
theorem pattern_sep {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hne : L ≠ L') (hnd : ∀ ν, ¬ ((L = triS ν ∧ L' = triU ν) ∨ (L = triU ν ∧ L' = triS ν))) :
    mpos V x (hexp m M jmax ns η) L + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L' ∨
      mpos V x (hexp m M jmax ns η) L' + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L := by
  sorry

/-- the designed pair: `pos(triS) − pos(triU) = h + 3η` -/
theorem designed_gap {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) (ν : Fin ns) :
    mpos (q := b) V x (hexp m M jmax ns η) (triS ν)
      = mpos (q := b) V x (hexp m M jmax ns η) (triU ν) + hh b + 3 * (if η ν then PP b else 0) := by
  sorry

/-- **Lemma 6.3 (b)** (F5-D2 form): the position of a pattern is within `G/2` of `G · code` -/
theorem pattern_near_code {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    2 * mpos V x (hexp m M jmax ns η) L + GG m M jmax ns ≥ 2 * GG m M jmax ns * code L ∧
      2 * mpos V x (hexp m M jmax ns η) L ≤ 2 * GG m M jmax ns * code L + GG m M jmax ns := by
  sorry

/-- Lemma 6.3: within one multiset `E`, more lower copies means a lower position (by at least `w + 2h`) -/
theorem pattern_lower {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hE : collapse L = collapse L') (hlo : ∀ ν, L (.lo ν) ≤ L' (.lo ν)) (hne : L ≠ L') :
    mpos V x (hexp m M jmax ns η) L' + wW m M jmax + 2 * hh b ≤ mpos V x (hexp m M jmax ns η) L := by
  sorry

/-- **Lemma 6.3 (c)**: `0 ≤ pos ≤ |E| T`, the maximum only at `T^{|E|}` -/
theorem pattern_le_top {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    mpos V x (hexp m M jmax ns η) L ≤ ldeg L * TT m M jmax ns ∧
      (L ≠ Finsupp.single .T (ldeg L) →
        mpos V x (hexp m M jmax ns η) L + wW m M jmax ≤ ldeg L * TT m M jmax ns) := by
  sorry

end Conj5
