# PR 352, referee A: FIRST (written before reading the notes' proof or the Lean proofs)

Source of the statement: the assignments file (section of PR 352) and C4.38 §2.2 (full-heads NOTES, lines 146 to 171).

## The record's sentence (C4.38 §2.2)
"The phases {b g(k/b)} at fast left endpoints are asymptotically uniform, also on each fixed subinterval of the piece",
g = S∘F^(-1) = u^(3/2) (left piece, F = t², u in [1/4, 4/9)) or u^(2/3) (right piece, F = t³, u in [8/27, (199/200)³)).
Quantifiers: for each fixed subinterval [α, β] of the piece and each fixed arc of the circle, as b → ∞ the proportion of
k with k/b in [α, β] and {b g(k/b)} in the arc tends to the arc's length. Proof route: for fixed h ≠ 0 the second
derivative in k of h b g(k/b) is ≍ |h|/b; the second-derivative estimate gives O_h(√b); trigonometric approximation
of the arc indicator (Erdős–Turán type) gives uniformity. The slow-order use (slow left endpoints) needs the inverse
exponents with u = t³ in [1/8, 8/27) and u = t² in [4/9, (199/200)²).

## The offered end statements, as the assignments file reads them
- `any_scale`: for every real A, natural b ≥ 1 and n with b/8 ≤ A and A + max(n − 1, 0) ≤ b, q in {3/2, 2/3}, T ≥ 1 and
  every arc (a, l, f) in the sense of PR 350's `Arc`:  |Σ_{j<n} f(b((A+j)/b)^q) − l·n| ≤ 11n/T + 700 T³ √b.
- `first_level`: additionally (700T⁴)² ≤ b: error ≤ 12 b / T.
This is explicit and uniform (no O_h): more than the record's qualitative sentence, if true.

## What would refute it
A window, q, T, arc with the count error above the bound. Since the right side exceeds n whenever 700T³√b ≥ n, i.e.
for every b < (700T³)²·… (n ≤ 7b/8+1), the statement is trivially true at every computable size: no computation can
refute `any_scale` itself unless T and b are huge. So refutation must come from the statement's form: the endpoint
convention of `Arc` (f free at the arc's endpoints?), A real (non-integer start), n = 0 with natural subtraction,
q outside the two values, b small (b/8 ≤ A with A + n − 1 ≤ b forces n ≤ 7b/8 + 1).

## Small exact tests
- The mode bound (`single`): |Σ_j e(h b((A+j)/b)^q)| ≤ 4·80·b·√μ + 9/√μ with μ = |h|/(5b): compare with true sums
  at small b (it is much larger than n there; only the ranges of the second derivative can really be tested).
- The second derivative: F(j) = h b ((A+j)/b)^q, F'' = h q(q−1) b^(−1) ((A+j)/b)^(q−2). For q = 3/2: q(q−1) = 3/4,
  x^(−1/2) in [1, √8] on [1/8, 1]: |F''| in [3|h|/(4b), 3√8|h|/(4b)] ≈ [0.75, 2.12]|h|/b. For q = 2/3:
  q(q−1) = −2/9, x^(−4/3) in [1, 16]: |F''| in [2|h|/(9b), 32|h|/(9b)] ≈ [0.222, 3.56]|h|/b. So the ratio C must be
  ≥ 16 (q = 2/3) and μ ≤ 2|h|/(9b); μ = |h|/(5b) and C = 80 give [|h|/(5b), 16|h|/b]: fits (0.2 ≤ 0.222, 16 ≥ 3.56).
- Exact zero phases (f at an endpoint class: b = 64, q = 3/2, index with (A+j)/b = 1/4 gives 64·(1/8) = 8 an
  integer; 16 and 8 as named in the assignments), the linear control q = 1.

## Where I expect weakness
(1) `Arc` leaves f free at the endpoints: an arc count with ties can differ from l·n by the number of integer/endpoint
phases; the bound must absorb that (the trigonometric majorant should handle it, if `Arc` is a sandwich).
(2) The window field written with natural subtraction (n − 1 as ℕ) and A real: n = 0 fine; A non-integer fine.
(3) 11n/T ≤ 11b/T in `first_level` needs n ≤ b; the window gives n ≤ b − A + 1 ≤ 7b/8 + 1: needs care at b small,
    but (700T⁴)² ≤ b makes b huge.
(4) The C4.73 hypothesis M ≥ max(1, n − 1) and "the open span": the application must use M ≤ b (factor 4·C·M·√μ with
    M = b gives 320 b √(|h|/(5b)) = 320 √(|h| b /5)), and the sum over 2T² modes of weight ≤ 1/ (something) gives T³.
(5) Which statement of PR 350 turns mode bounds into arc counts, and whether its ρ, D match.
