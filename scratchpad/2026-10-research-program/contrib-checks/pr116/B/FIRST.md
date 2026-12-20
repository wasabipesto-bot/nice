# PR 116, referee B: first reading (written after reading the five Lean statements, the two
definitions and C10.3 §2; before reading the Lean proofs)

Definitions (LEANC/weyl-top/WeylTop/Basic.lean, unmodified in our package):
`distInt x = |x - round x|` (Mathlib `round x = ⌊x + 1/2⌋`), i.e. ‖x‖, distance to the nearest integer;
`ee x = Complex.exp (2 * Real.pi * Complex.I * x)`, i.e. e(x) = exp(2πix). No redefinition in the
contributed files (grep: only `private def weight` is new).

Statements to test, with the tightest choice of the free parameters (all monotone):
- spacing: for given β, H, the tightest choice is η = count/H and ε = the count-th smallest ‖iβ‖;
  refuted by (β, H, ε) with count ≥ 16, 32Hε ≤ count, and no q ≤ 8H/count with ‖qβ‖ ≤ 16ε/count.
- leading / quadratic_inverse / c10_3_eq3: tightest M = N and d = |S_N|/N; refuted by (A, B, N) with
  |S_N|⁴ ≥ 512 N³ (resp. 2¹⁴ N³) and no q ≤ 32N²/|S_N|² (and q ≤ N for leading) meeting the bound(s)
  (simultaneously for one q in quadratic_inverse, c10_3_eq3).
- linear_transfer: tightest M = max(N, q), d = |S_N|/M; refuted by ‖2qB‖ > q/|S_N| + 12·max(N,q)·‖2qA‖.
  Nontrivial only when |S_N| > 2q and ‖2qA‖ < 1/(24N).
Small exact cases: β = p/r ± δ (exact rationals), A = a/(2q₀) + ν with ν ≈ c/N², B near b/(2q₀), A = 0 with
B ≈ 1/(πdN) (the geometric sum, where q/(dM) is within 2/π of sharp).
Expected weak point: the B-bound for general q (12M‖2qA‖ term) and the short-prefix case (maximal
prefix L < 2q); hidden hypotheses on casts (ℕ → ℝ) and N = 0.
