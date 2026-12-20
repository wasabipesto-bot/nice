# PR 116 (`contrib/lumen/quadratic-inverse/`): check B, statement audit and numerical tests

Referee B (statements read as mathematics, no Lean compiled). Report written 2026-12-20, ~05:25 UTC.

## Verdict

**The five Lean statements are (2) and (3) of C10.3 §2, and some are STRONGER.** `spacing` is (2) with the
tolerance ε = 0 also allowed. `c10_3_eq3` is (3) as written, with N = 0 allowed (the hypothesis cannot hold then).
`quadratic_inverse` is stronger than (3): it needs M ≥ 512/d⁴ instead of 2¹⁴/d⁴, and the B-numerator is 3104
instead of 4096. `leading` is the A-half of that, with q ≤ M added. `linear_transfer` is a new lemma for every q
with 0 ≤ q ≤ M. Lean (3) is in the form §3 of C10.3 uses, and nothing is missing: one q for both coefficients,
q ≤ 32/d², N = M − l ≤ M, d = d_l ≤ 1, and the same constants or better. No statement was refuted: about 18
million parameter cases met the hypotheses, and 46 billion (n, q) pairs were tested for `linear_transfer`. The
closest approach to a bound is 1/16 for `spacing`, 1/199 for 256, 1/2300 for 3104, and 2/3 for `linear_transfer`.

## Definitions (`LEANC/weyl-top/WeylTop/Basic.lean`, namespace `WeylTop`)

- `distInt x = |x − round x|`, where Mathlib's `round x = ⌊x + 1/2⌋`. This is ‖x‖, the distance to the nearest
  integer. At ties both choices give 1/2.
- `ee x = Complex.exp(2·π·I·x)`, the genuine e(x) = exp(2πix).

All four contributed files `open Finset WeylTop` in namespace `Lumen.Quadratic`. None of them defines its own
`ee`, `distInt` or notation; the one new definition is `private def weight`. `‖·‖` on the complex sum is the
complex modulus. The sum `∑ x ∈ range N` runs over 0 ≤ x ≤ N − 1. Natural numbers x, q, N, M, H and the card are
cast to ℝ. Under either elaboration of `M ^ 2` the value is the same.

## The five statements in ordinary mathematics

1. **`spacing`.** Hypotheses: β, η, ε are real and H is a natural number, with 0 < η ≤ 1, 0 ≤ ε ≤ η/32 and
   H ≥ 16/η, and #{i ∈ [1, H] : ‖iβ‖ ≤ ε} ≥ ηH. Conclusion: some integer q with 1 ≤ q ≤ 8/η has
   ‖qβ‖ ≤ 16ε/(ηH).
2. **`leading`.** Hypotheses: A, B, d are real and N, M are natural numbers, with N ≤ M, 0 < d ≤ 1, M ≥ 512/d⁴
   and |∑_{x<N} e(Ax² + Bx)| ≥ dM. Conclusion: some integer q with 1 ≤ q ≤ 32/d² and q ≤ M has
   ‖2qA‖ ≤ 256/(d⁴M²).
3. **`linear_transfer`.** Hypotheses: A, B, d are real and q, N, M are natural numbers, with q ≤ M, N ≤ M,
   d > 0, M > 0 and |∑_{x<N} e(Ax² + Bx)| ≥ dM. Conclusion: ‖2qB‖ ≤ q/(dM) + 12M‖2qA‖. There is no upper bound
   d ≤ 1, but it follows from N ≤ M. At q = 0 the statement is trivial.
4. **`quadratic_inverse`.** Same hypotheses as `leading`. Conclusion: one integer q with 1 ≤ q ≤ 32/d² has both
   ‖2qA‖ ≤ 256/(d⁴M²) and ‖2qB‖ ≤ 3104/(d⁴M).
5. **`c10_3_eq3`.** The same, with M ≥ 2¹⁴/d⁴ and the bounds 2⁸/(d⁴M²) and 2¹²/(d⁴M).

There are no hidden hypotheses. A and B are arbitrary reals; no integrality or positivity is required beyond what
is listed above.

## Comparison with C10.3 (`contrib/lumen/half-353/PROOF.md`)

### (2)

C10.3 states (2) for "integers 1 ≤ l ≤ H", with 0 < ε ≤ η/32. Lean takes H natural, which is how the proof uses
it (H = M in both uses), and allows ε = 0, which makes it stronger. The conclusion is identical. The rest is
identical.

### (3)

C10.3 states (3) for positive integers N ≤ M, with 0 < d ≤ 1, M ≥ 2¹⁴d⁻⁴ and |∑_{x=0}^{N−1}| ≥ dM. Its
conclusion is that one q with 1 ≤ q ≤ 32d⁻² has ‖2qA‖ ≤ 2⁸d⁻⁴/M² and ‖2qB‖ ≤ 2¹²d⁻⁴/M.

- `c10_3_eq3` is exactly this, with N = 0 vacuous because dM > 0.
- `quadratic_inverse` implies it.

The proof of (3) in C10.3 has an intermediate bound λ ≤ 4M|ν| + 8q/(dM), stated in the case λ > 4M|ν|.
`linear_transfer` replaces it with q/(dM) + 12M‖2qA‖, which holds with no case split. Its first term is better,
its second term is worse (12 against 4), and it holds for any q ≤ M. This is not an equation of C10.3, so it is
an additional lemma.

### Use in §3 of C10.3

§3 applies (3) to the difference sum at a good shift l, as follows:

- The length is N = M − l, with 1 ≤ N < M.
- d = d_l = |∑_{m<M−l} e(Am² + Bm + const)|/M, so d_l < 1. The constant phase does not change the modulus.
- A = 3lγ₃ and B = 2lγ₂ + 3l²γ₃.
- The hypothesis M ≥ 2¹⁴d_l⁻⁴ follows from M ≥ 2²⁶T⁸ and d_l ≥ 1/(8T²), because 2¹⁴·2¹²T⁸ = 2²⁶T⁸.

§3 then uses three things: the same q for 6qlc³α₃ = 2qA and for 2qB; the bound q ≤ 32/d², through
d_l ≤ √(32/q); and the bounds 2²⁰T⁸/M² and 2²⁴T⁸/M, which are 2⁸ and 2¹² times (8T²)⁴. `c10_3_eq3` gives
precisely these with the same constants. `quadratic_inverse` would give them under M ≥ 2²¹T⁸, with the
B-constant 3104. As the contributor says, this changes no cutoff unless §3 is redone.

## Numerical tests (my own code, run on the M4 in `~/claude/contrib-check-pr116-b/`)

Files are in `B/`: `quad.c`, `spacing.py`, and outputs `run2..5.out`, `sp2.out`, `sp3.out`.

### Reduction to a finite check

Every bound and hypothesis is monotone in the free parameters, so each test can use the tightest choice:

- **`spacing`:** for given β and H, take η = count/H and ε = the count-th smallest ‖iβ‖. Every distinct
  threshold is tested, together with ε = 0.
- **The three inverse statements:** take M = N and d = |S_N|/N. A larger M weakens both the conclusion and the
  hypothesis room.
- **`linear_transfer`:** take M = max(N, q) and d = |S_N|/M.

So a test of (A, B, N), or of (β, H), covers every admissible (d, M, η, ε) at once.

### `spacing`

β = P/R exactly, in integer arithmetic. There were 50,300 β (six families) with H ≤ 3000:

- exact rationals p/r, which give the zero-tolerance cases;
- p/r + δ with δ at the ε scale;
- large random denominators;
- p/r with r up to H;
- an edge family β = p/r + s/(32Hr), where ε = η/32 and H = 16/η hold exactly.

**Results:**

- 3,607,680 admissible cases, with no failure.
- 9,039 zero-tolerance cases; in all of them some q ≤ 8/η has ‖qβ‖ = 0.
- 143,243 cases exactly at ε = η/32, and 22,180 at count = 16, that is, H = 16/η.
- The maximum of min_q ‖qβ‖·ηH/(16ε) is exactly 1/16.

That 1/16 is the β ≈ p/r + δ configuration: the true bound is about ε/(ηH), so 16 is 16 times from sharp.

### `leading`, `quadratic_inverse`, `c10_3_eq3`

A = a/2⁶⁴ and B = b/2⁶⁴ are exact. The phases Ax² + Bx mod 1 and ‖2qA‖, ‖2qB‖ are computed exactly in 64-bit
fixed point, and only the cos/sin are in double precision. There were 51,000 random (A, B, N) with
512 ≤ N ≤ 4·10⁶, in eight families:

- A near a/(2q₀) with q₀ ≤ 40 or ≤ 400, an offset c/N² and B near b/(2q₀);
- exact dyadic A, where ‖2qA‖ = 0;
- A ∈ {0, 1/2} with small B;
- stationary phase inside [0, N);
- tiny A and B;
- uniform A and B.

Every prefix length in a grid of about 1,700 per trial was tested. The q-range is never truncated, since
32/d² ≤ 1.42√N.

**Results:**

- Cases meeting the hypotheses: 13,765,387 for M ≥ 512/d⁴ and 4,934,788 for M ≥ 2¹⁴/d⁴. No failure.
- The worst value of min_q ‖2qA‖/(256/(d⁴M²)) is 0.005016. It occurs at A ≈ 0 with ν = −A, νN² ≈ 0.9 and
  d ≈ 0.88, where the true value is about 1.28/(d⁴M²).
- By bins of d, the worst ratio is 2.7·10⁻⁴ at d ∈ [0.1, 0.2), rising to 5.0·10⁻³ at d ∈ [0.8, 1]. Cases had
  d ≥ 0.105, the smallest d the hypothesis allows at N ≤ 4·10⁶.
- For the B-part, the worst over cases of the minimum over q meeting the A-bound of ‖2qB‖/(3104/(d⁴M)) is
  4.3·10⁻⁴, that is, an observed value of about 1.3/(d⁴M).

So 256 and 3104 are plausible as constants of a true statement, and far from sharp: about 200 and 2300 times
above the worst cases found, with the slack growing as d decreases (the d⁻⁴ is not attained).

### `linear_transfer`

Same trials, with every q ≤ min(4096, |S|), giving 4.6·10¹⁰ nontrivial (n, q) pairs (right side < 1/2). No
failure. The maximum ratio is 0.6667, at |S| = 2, q = 1 and B ≈ 1/6. This is the geometric-sum bound, which is
within a constant of sharp: for A = 0 and q = 1 the ratio can reach about 1/√2 only when the right side is ≥ 1/2.
Where the term 12M‖2qA‖ dominates (2.8·10⁹ pairs), the maximum is 0.365, in the stationary-phase family. This
matches the constant 4 of C10.3 against Lean's 12.

## Not checked

- Compilation, axioms, and the import narrowing (referee A's part). I read the statements, not the Lean proofs.
- d below 0.105. That needs N > 4·10⁶ for the hypothesis to hold.
- `linear_transfer` with q > 4096.
- The tests are evidence, not proof. Only the C10.3 §2 statements were examined, not §§3–6.

## Rule breaches

None that I know of. On ivory I ran only file edits (sed and short Python string replacements, under a second
each) and ssh. All computation ran on the M4 inside `~/claude/contrib-check-pr116-b/`, one niced foreground
process at a time, every run under three minutes. I wrote nothing under `/tmp`, and read neither A's files nor
those of PR 118 or PR 120. Nothing of mine is running on ivory or on the M4: I checked `ps` on both.
