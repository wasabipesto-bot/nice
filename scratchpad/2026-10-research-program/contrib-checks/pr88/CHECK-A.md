# PR 88 (`two-lifts`): referee A report (written 2026-12-18 18:12 UTC)

Contribution: `~/projects/niceness-conjectures/contrib/lumen/two-lifts/` at working copy `931c772` (read-only).
Working files: `contrib-checks/pr88/A/` (FIRST.md, ledger.py, divtest.py, all.out, scan1.out, scan2.out, lean/).
Computation on eventeo `~/research/contrib-check-pr88-a/`, one process at a time, nice 15, `ulimit -v 3000000`.

## Verdict

**PROVED, CONDITIONAL ON PR 84 (#84 at 3daf333), AS STATED.** I found no gap in the written argument. All 354
phase cases, the four §2 direction rounds and the eight ±2 progression bounds were redone in my own outward-rounded
interval arithmetic, and every one passes. The ledger holds at m ≥ 10⁹ with a margin of 1.6 % at the worst case. It
is tied to that threshold: with the text's trapezoids it stops working at about 6.25·10⁸, and the §2 caps change
already below about 9·10⁸.

## Recordable statement

For every m = b − 1 ≥ 10⁹, with no condition on the factorisation of m, and every digit x with gcd(x, m) = 1:
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. **This holds provided** the unit theorem of PR 84 (not yet established) is true for
x = Z + j·m/H with Z = ±1, 2 ≤ H ≤ 24, H | m, 1 ≤ j < H and gcd(j, H) = 1. Its size condition
m ≥ 2048(H² + 2)² is met for every such H at m ≥ 10⁹: the largest value, at H = 24, is 684,204,032. PR 84 is used
nowhere else. The other exceptional families are settled inside PR 88:
- x ≡ ±1 with H = 1, by XII15 Lemma T;
- x ≡ ±2 mod m/H with H ≤ 8, by §4.
It also relies on XII15 (Lemmas A, B, C, D, E, H, T, Proposition 2, [X5.7]) and on the rank-three lemma of
`divisor-ranks` §1, as recorded.

## What I checked, step by step

1. **Two-tent test (§1).** B(z) > 0 forces 1/M < z < 1 − 1/M, and hence Lemma A(ii) (1/M ≥ 1/m > 1/b). B(z+A−j) > 0
   gives Lemma A(i) with t = A − j. U(Rj/m) > 0 puts the address in the interior of the Lemma B(d) arc: the support
   is .099999 < .1 − 5/m. So the identity G = 0 is legitimate at both ends, on the whole window, with every integer j
   (only two can be nonzero).
   - Periodization: Σ_j e(αj)B(v−j) = Σ_{ξ∈α+ℤ} B̂(ξ)e(ξv). I re-derived this.
   - Expansion of B(z)e(ξz) on [0, 1]: the coefficients are B̂(l−ξ). B vanishes at 0 and 1, so the series converges
     everywhere.
   - Phases: the binomial coefficient is (l + nR)X/m mod 1 and the linear one is (ξ + l/m)X/m. I re-derived both.
   - Shift identity (3): Σ_{ξ∈α+ℤ} B̂(ξ)B̂(l−ξ) is the l-th Fourier coefficient of B², so it does not depend on α. I
     redid by hand the closed form [1 − sinc(2al)]/(π²al²) and Y₀ = 2a/3. Y_l ≤ Y/l² holds with equality of the
     constants (1/(2a) = 1 + 2/(M−2)).
   - The absolute series converge to (w + u)·1.
2. **§2 cost terms.**
   - C covers both axes and every √r/T allowance; I checked the monotonicity of √m/(m/20 − 3).
   - Bound (6) follows from (4) and |lj − in| ≤ max(L, N)(|i| + |j|).
   - Bound (5): the two block leaders are not small, so 1/√r ≤ m^(−1/4)(√|i| + √|j|). From rank three on I re-derived
     G₁G₂G₃ ≤ m·32³/4 from lcm/gcd and differences of at most 32. That is `divisor-ranks` §1 with L = 32.
   - The lower bound (7) on the origin is w(2a² − Y₀). The exclusions for L > 32 and N > 32 hold (ζ(3/2) ≤ 3,
     ζ(7/2) ≤ 7/5).
   - I **recomputed the four rounds independently**:

     | round | μ | D² | directions |
     |---|---|---:|---:|
     | 1 | [.0040101, .0040620] | 234 | 18 |
     | 2 | [.0089125, .0089376] | 42 | 11 |
     | 3 | [.0099905, .0100017] | 36 | 10 |
     | 4 | [.0100493, .0100597] | 36 | 10 |

     The final caps are identical to the text: (1, N) for N = 1…9 capped at 24, 16, 12, 8, 6, 4, 3, 2, 1, plus
     (2, 1) with r = 1. The phase count is Σφ = 354. My computed values: C ≤ .0008837 and (5) ≤ .0067729, against
     the author's 886 and 6777 millionths.
3. **§3 retaining the linear phase.**
   - The P/d bookkeeping is right, and gcd(P, d) = 1.
   - Bound (8): I re-derived it, using X5.7 with the η shift and orthogonality over j mod d. It does not need the
     √d/T term.
   - δ ≥ |t|/(σm) holds for even d as well, through ‖2y‖ ≤ 2‖y‖.
   - Bound (9) and its consequence t² ≥ Δ hold for both signs of n: when Δ > 0 the other branch is impossible.
   - Zero case: L and N are squares, so (L, N) ∈ {(1, 1), (1, 4), (1, 9)}. Then m | H₀(x − Z) (`recover`).
   - Charge (10), the exceptional list, the H₁ comparison (1 + .53kL)/M (L¹ distance of the tents 1/M,
     |H′| ≤ 2πa²/3 < .5236) and both tails all agree with my derivation.
4. **Ledger: all 354 cases, exact.** These are outward-rounded intervals at 2⁻¹⁶⁰, with π bracketed by Machin's
   formula and sin by Taylor series with remainder. The interval width comes from the rigorous tails of u and D₁.
   Worst ratio to w·a² in each row:

   | (L, N) | cases | worst (r, u₀) | ratio |
   |---|---:|---|---|
   | (1, 1) | 180 | (1, 0) | [0.9835304, 0.9837653] |
   | (1, 2) | 80 | (1, 0) | [0.9038872, 0.9041837] |
   | (1, 3) | 46 | (1, 0) | [0.8256959, 0.8260397] |
   | (1, 4) | 22 | (5, 2) | [0.7694018, 0.7701529] |
   | (1, 5) | 12 | (1, 0) | [0.6744663, 0.6748850] |
   | (1, 6) | 6 | (1, 0) | [0.5928323, 0.5932827] |
   | (1, 7) | 4 | (1, 0) | [0.4911789, 0.4916585] |
   | (1, 8) | 2 | (1, 0) | [0.3925762, 0.3930829] |
   | (1, 9) | 1 | (1, 0) | [0.9446136, 0.9451459] |
   | (2, 1) | 1 | (1, 0) | [0.0655146, 0.0658111] |

   - Every case is below 1. **None is within rounding of failing**: the worst upper end is .98377, against the
     author's looser .989243.
   - **Threshold.** Same trapezoids and caps, M replaced by M′, run on the (1, 1) row:

     | M′ | upper end of the (1, 1) ratio |
     |---|---|
     | 9.5·10⁸ | .98537 |
     | 9·10⁸ | .98710 |
     | 6.5·10⁸ | .99858 |
     | 6.3·10⁸ | .99979 |
     | 6.2·10⁸ | [1.00011, 1.00041], fails |

     **The ledger fails below m ≈ 6.25·10⁸.**
   - Below about 9·10⁸ the §2 caps grow. At 8·10⁸, (1, 2) has cap 18. At 6.5·10⁸, (1, 4) has cap 9 and the new
     direction (1, 10) appears.
   - At M′ = 4·10⁸ the L, N > 32 exclusion of §2 fails.
5. **§4.**
   - c = 1 case: the H = 1 and H ≥ 2 split is correct. The form x = Z + j·m/H with gcd(j, H) = 1 and 1 ≤ j < H is
     exactly #84's statement form.
   - c = 2 case. This is XII15 Proposition 2 with g = 1, u = |τ| = 8Q and T₂ = ⌊ρm/Q⌋, plus Lemma E's period
     refinement: the support .099999 is below one period 1/4, so the projection is ≥ w − p/4.
   - The claim m | s₂H²(4i + j) (s₂H(4i + j) for Q = 1) is stated tersely. It is **true**: a valuation argument using
     4R ≡ 1 mod m/H, and m/H is odd. I also tested it by brute force (`divtest.py`): every m < 400, every unit
     x ≡ ±2 mod m/H with H ≤ 8, and |i|, |j| ≤ 6, which is 299,464 cases with 0 violations.
   - **All eight bounds, in exact arithmetic:**

     | Q | margin w − p/4 | cost |
     |---|---|---|
     | 1 | .0294965 | ≤ .0228453 |
     | 2 to 8 | .0429965 | ≤ .016657, .019025, .021021, .022780, .024370, .025832, .027193 |

   - Every shape condition holds exactly. The tightest is p − c₀ − t̄ − 2/M ≈ 1.0·10⁻⁵ > 0 (exact rational).
6. **Statement of #84** as invoked: h = H ∈ [2, 24], m = hN, 1 ≤ a < h, gcd(a, h) = 1, Z = ±1, a unit x. It matches.
   2048(24² + 2)² = 684,204,032 ≤ 10⁹.

## Lean

- `Alias.lean`: I read it in full and scanned it. The only hits are three `#print axioms` lines.
- Compile: on eventeo (Mathlib at the program's v4.36.0 packages, not the author's fc4f59e), `-DwarningAsError=true`,
  systemd scope with MemoryMax=7500M. **Exit 0.**
- Axioms of `linear`, `eliminate` and `recover`, from my own `Ax.lean`: [propext, Classical.choice, Quot.sound].
- The three theorems state exactly the algebraic identities used: the P/d formula, (9), and m | H₀(x − Z). They prove
  nothing analytic and not the theorem.

## Not checked

- PR 84 itself.
- The cited XII15 lemmas and `divisor-ranks` §1, beyond checking that each is invoked with its hypotheses.
- `test.py` measurements.
- I did not run any contributed script.

## Rule notes

The harness's Monitor tool kept its own event log under its default directory in /tmp on ivory: a few lines of my
ledger output. I wrote nothing else under /tmp. No processes of mine are left on ivory or eventeo.
