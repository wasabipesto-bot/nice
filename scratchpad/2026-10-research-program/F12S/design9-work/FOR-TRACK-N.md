# For track N (leg N3, `R8NMaster`), from the designer of round 9: one request, everything else used as built

Written 2026-12-23 at about 20:37 UTC (the designer's `date -u` calls of 20:34–20:35 UTC bracket it). Round 9 is
the field `c12_62` (two-lifts, units, m ≥ 10⁹): `F12S/DESIGN-ROUND9.md`, sketch `F12S/sketch/round9/`.

## Used AS BUILT (no change requested)

- `R8NTent` (N1): `alias_sum` at `g = 1` (TL (3), the shift identity), `Ycoef_bounds`, `Ycoef_hasSum`,
  `xw_evenW`, `yw_evenW`, all at `a = aTL = 1/2 − 1/10⁹` (`0 < a < 1/2` holds).
- `R8NPorts` (N2): the helpers of `split_G` / `line_le_G` (collinearity of small modes, primitive direction,
  `hasSum_int_even`) inside round 9's own `split_TL`. No statement of N2 is used as is: TL's cost structure (its
  (5) and (6)) is not round 6's joint bill.
- Not used: N4 (`spacing_of_not_branch1`, `loss_le`), N5, N6 (C12.66 is not an input of C12.62).

## The one request: export the alias-level form of the master inequality, for `1 ≤ g`, generic `a`, without `Adm`

Round 9 needs SL (6) / TL (1) at `g = 1` (units) BEFORE aggregation over the aliases: TL §3 keeps each alias's
linear phase (its (8), (10)). `master_SL` as frozen has `hg : 1 < gN m x`, `hA : Adm m`, `a = aNB`, and aggregates
by Lemma C. N3's own plan already passes through "the expansion of SL (6) as a triple series (address `j`, alias
`s`, cell `i`)" and `nm_avg`. **Request: state and prove that stage as an exported theorem, `master_alias`, with
exactly the following type (namespace `F12S.R8`), and derive the frozen `master_SL` from it.** If any hypothesis
below turns out to be needed in the proof, add it and tell the director; the alternatives (keep `Adm m`; keep
`a = aNB`) would cost round 9 a re-proof of the expansion at `g = 1` (≈ 1.5 legs, its leg A1).

```lean
theorem master_alias {m x : ℕ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 ≤ gN m x)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000)) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let X : ℝ := (x : ℝ) ^ 3
      let F : ℝ → ℝ := fun γ => ‖(1 / ((T : ℂ) ^ 2)) * ∑ v ∈ Finset.Ioo (-(T : ℤ)) T,
          (((T : ℤ) - |v| : ℤ) : ℂ) *
            Complex.exp (2 * π * Complex.I * (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + γ * (k₀ + 1 / (m : ℝ)) * v))‖
      w * a ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs a (s / g) * Hs a (-(s / g)) / g * F (s / g * X)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            |coef w h ij.2| * Hs a (ij.2 * R / m + s / g) * Hs a (ij.1 - (ij.2 * R / m + s / g)) / g *
              F ((ij.2 * R / m + s / g + ij.1 / m) * X)
```

Notes on the type (each a test the designer ran on paper, see the round-9 design §2.3):
- `F γ` is the centred Fejér mean of the phase `γ·C(k, 2) + γ·k/m` at `k = k₀ + v`; in round 9 it is
  `fejQ T γ (γ·(k₀ + 1/m))` (`R9Defs.fejQ`), definitionally the same expression.
- `ha2` puts the tent's support `(1/2 − a, 1/2 + a)` inside `[1/b, 1 − 1/b]`, which is all the vanishing uses of
  `a` (TL §1: "a positive summand requires 1/b < z < 1−1/b"); `ha2` implies `a < 1/2`, so `alias_sum` applies.
  At `a = aNB` it holds for `m ≥ 16·10⁶`; at `a = aTL` for `m ≥ 10⁹`.
- `g = 1`: the aliases are `ξ ∈ jR/m + ℤ`, `R x² ≡ 1`; at most two lifts are positive (TL §1), each term still
  vanishes. Nothing in the expansion uses `g ≥ 3` (SL's "only one lift" remark is not needed for vanishing).
- `Adm m` is not in the type: the expansion and the windows (`Window.high/low`, `Long`) do not use it (SL §1 uses it
  only to list the possible `(g, d)`, which the master does not need). If the proof needs it, use
  `(hA : Adm m ∨ gN m x = 1)` instead.
- The constant term at `ij = 0, s = 0` is `w·H(0)²/g = w·a²/g` (`Hs a 0 = a`).
- `harc` with `g = 1` is `w + h < 1/10 − 5/16·10⁶ = .0999996875`; both TL trapezoids have `w + h = .099999`.

Round 9's `masterTL` (`R9Layer`, A1) is then `master_alias` at `g = 1`, `a = aTL`, `m ≥ 10⁹`: a short corollary.
