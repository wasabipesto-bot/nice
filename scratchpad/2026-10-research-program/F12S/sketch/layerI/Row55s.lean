import Mathlib
/-! Layer I: one row of the c12_55s ledger (contrib/lumen/divisor-ranks PROOF.md §1 error bound (1) and §5.3
table; bounds.py `cost`) as a real-number proposition. STATEMENT ONLY (compiled); not proved here. -/
namespace LayerI.R55
open Real Finset

noncomputable section

/-- the threshold of §5.3. -/
def M : ℝ := 9 * 10^12
/-- |coefficient| at n ≠ 0 of the XII15 §5 trapezoid with integral a and smoothing width h. -/
def xc (a h : ℝ) (n : ℕ) : ℝ := |sin (π * a * n) * sin (π * h * n)| / (π^2 * h * n^2)
/-- closed-form upper values of Σ_{n≠0} x_n and Σ_{n≠0} √|n| x_n (finite part to 4096 + tail). -/
def uU (a h : ℝ) : ℝ := ∑ n ∈ range 4096, 2 * xc a h (n+1) + 2 / (π^2 * h * 4096)
def u1U (a h : ℝ) : ℝ := ∑ n ∈ range 4096, 2 * √((n+1 : ℕ) : ℝ) * xc a h (n+1) + 4 / (π^2 * h * 64)
/-- y-weights used in the central maximum: y_i for 1 ≤ i ≤ 24, 0 at i = 0, 1/(25π) standing for all |l| ≥ 25. -/
def yy (p c : ℝ) (i : ℕ) : ℝ := if i = 0 then 0 else if i ≤ 24 then xc p c i else 1 / (25 * π)
/-- max over the central block of y_l (l² + n²)^(1/4), as reduced in bounds.py `center`. -/
def zc (p c : ℝ) (n : ℕ) : ℝ :=
  (range 26).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun i => (((i:ℝ)^2 + (n:ℝ)^2)) ^ ((1:ℝ)/4) * yy p c i)
/-- C = Σ_n x_n max_central y_l (l²+n²)^(1/4): finite part and tail, as in bounds.py. -/
def CU (w h p c : ℝ) : ℝ :=
  2 * ∑ n ∈ range 4096, xc w h (n+1) * zc p c (n+1)
    + 4 / (π^2 * h * 64) * min p (1 - p) * (1 + 40^2 / 4096^2)
/-- b₀, b₁: positive blocks 40+80i < l ≤ 120+80i, i < 50, and the integral tails from t = 4040. -/
def b0U (p c : ℝ) : ℝ :=
  ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun l => xc p c (40 + 80 * b + l + 1))
    + (1 + 4040 / 80) / (π^2 * c * 4040^2)
def b1U (p c : ℝ) : ℝ :=
  ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((40 + 80 * b + l + 1 : ℕ) : ℝ) * xc p c (40 + 80 * b + l + 1))
    + (1 + 2 * 4040 / 80) / (π^2 * c * 4040 * 63)
/-- b₂ = max over the central block of y_l. -/
def b2 (p c : ℝ) : ℝ := (range 40).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun l => xc p c (l + 1))
/-- the error bound (1) of §1 with L = 80, a = d Q²/M. -/
def Err (d Q dmin : ℕ) (w p c f : ℝ) (u u1 v v1 C b0 b1 : ℝ) : ℝ :=
  let a : ℝ := d * Q^2 / M
  let A : ℝ := a ^ ((1:ℝ)/4)
  let V : ℝ := (a^2 * 80^3 / 4) ^ ((1:ℝ)/6)
  let U : ℝ := min V ((a^3 * 80^6 / 27) ^ ((1:ℝ)/8))
  A^2 * (u1 * (1 - p) + v1 * w) + √(M / dmin) * ((w + u) * (1 - p + v)) / (f * M - 1)
    + 2 * A * (C + 2 * (b0 * u1 + b1 * u)) + U * u * v + (V - U) * u * (b2 p c + 2 * b0)

/-- **One c12_55s row**: for (d, Q, dmin, w, h, p, c, f) and margin μ, every admissible value of the seven series
(bounded by the analytic tail lemmas, taken as hypotheses) gives Err < μ. -/
def Row (d Q dmin : ℕ) (w h p c f μ : ℝ) : Prop :=
  ∀ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u → 0 ≤ u1 → 0 ≤ v → 0 ≤ v1 → 0 ≤ C → 0 ≤ b0 → 0 ≤ b1 →
    u ≤ uU w h → u1 ≤ u1U w h → v ≤ uU p c → v1 ≤ u1U p c → C ≤ CU w h p c →
    b0 ≤ b0U p c → b1 ≤ b1U p c →
    Err d Q dmin w p c f u u1 v v1 C b0 b1 < μ

/-- the 'interior' row of §5.3: d = 7, Q₊ = 1, d₋ = 7, (w,h,p,c) = (.50,.09,.43,.05), f = .00002, margin w − p. -/
def interior : Prop := Row 7 1 7 (50/100) (9/100) (43/100) (5/100) (2/100000) (50/100 - 43/100)
/-- the 'cross' row (g = 1, 4): Q₊ = 8, (w,h,p,c) = (.06,.024,.03,.02), f = .00002. -/
def cross : Prop := Row 7 8 7 (6/100) (24/1000) (3/100) (2/100) (2/100000) (6/100 - 3/100)

end
end LayerI.R55
