import R8NExpand

/-!
# Round 8, track N, leg N3: M1 `master_SL` and round 9's `master_alias`, with no hypothesis left (`R8NMasterFinal`)

Builder A's `master_SL_H` and `master_alias_H` (`R8NMaster`) applied to `nm_expansion` (`R8NExpand`, builder K) and
builder B's group T (`R8NTent`: `alias_sum`, `Ycoef_hasSum`, `xw_evenW`). `master_SL` has the frozen type of the
sketch `R8Layer.lean`; `master_alias` has the type requested by round 9 (`F12S/design9-work/R9ReqN.lean`).
-/

namespace F12S.R8

open Real Finset F12S F12S.R6

/-- M1 `master_SL` (frozen type of the sketch `R8Layer.lean`) -/
theorem master_SL {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000)) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let β : ℝ := (x : ℝ) ^ 3 / ((gN m x : ℝ) * m)
      let Z : ℕ := m / dN m x
      w * aNB ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          wtG (fun j => |coef w h j|) (Ycoef aNB) ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) :=
  master_SL_H nm_expansion alias_sum Ycoef_hasSum xw_evenW hm hA hx1 hxm hg hL hh hhw hw1 harc

/-- round 9's `master_alias` (the requested type, `F12S/design9-work/R9ReqN.lean`) -/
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
              F ((ij.2 * R / m + s / g + ij.1 / m) * X) :=
  master_alias_H nm_expansion alias_sum Ycoef_hasSum xw_evenW hm hx1 hxm hg hL ha ha2 hh hhw hw1 harc

end F12S.R8
