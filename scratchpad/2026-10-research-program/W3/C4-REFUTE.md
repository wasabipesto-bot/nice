# C4B: Orthogonal Vectors against conjecture 4 as pinned (the true `JoinPasses`)

Assignment C4B of `W3/BRIEF-C4.md`. Working files: `W3/c4b/`. Labels: [P] proved here, [C] computed (program and
range), [J] judgement, [L] lead from elsewhere, not re-proved.

## State and next step

- (2026-12-24 06:20 UTC) Read: the brief, the rules, the pinned Lean text (`Statements.lean` 62 to 122, `Basic.lean`,
  `Machine.lean`), the author's prose, C4.1 and its two referee reports. Written: `W3/c4b/pinned.py` (a direct
  transcription of the pinned definitions; not yet run). Nothing computed yet; nothing runs anywhere.
- Where the work stands (all of it derivation on paper so far, to be written as proofs and tested; see section
  "Working notes" below): no reduction to the true problem has been found. The encoding through the forced digits
  (clause 2 of `JoinPasses`) looks feasible for the bottom digits (a proof by a digit-by-digit choice exists), is
  not yet controlled at the top digits, and the window clause is NOT controlled on any family found: this is the
  step that fails.
- Next steps, in order: (1) read `W3/C4-PROVE.md` §1 and §4 (director's note); (2) run `pinned.py` against small
  bases; (3) write the bottom-digit lemma as a proof and test it; (4) the test that shows the failure at the
  window (constructed families passing clauses 1 and 2 by design, window pass rate measured); (5) the one page on
  the pinned Lean text.

## Running processes

None.

## Working notes (not yet proofs; each line will be replaced by a labelled statement or removed)

Notation: L = rootLen b, s = ⌊L/2⌋, B = b^s, ℓ = L − s (digits of x), n = xB + y. E(y) = the bottom s digits of
n² and of n³ (they depend on y only), D(x) = the two `commonTop` lists (they depend on x only),
W(x, y) = the window.

1. [J, to be proved] Bottom digits. For i ≥ 1 and y₀ = y mod b fixed, digit i of y² is c_i + 2·y₀·y_i mod b and
   digit i of y³ is c'_i + 3·y₀²·y_i mod b, where c_i, c'_i depend on the digits below i only. So if
   gcd(6·y₀, b) = 1 the pair (square digit, cube digit) at position i runs over a line of (ℤ/b)² with b points as
   y_i varies: one of the two digits can be prescribed, never both. Consequence: a suffix with E(y) duplicate-free
   and avoiding any given set T exists and is found digit by digit without backtracking whenever
   2·(|T| + 2s) + gcd(λ − 1, b) < b (λ = 3y₀/2 mod b).
2. [J] The same one-parameter limit holds at the top: the leading digits of x² can be prescribed exactly (integer
   square root), the leading digits of x³ are then determined. Closed forms (x near c·b^ℓ/(b − 1): square digits an
   arithmetic progression, cube digits a quadratic sequence mod b − 1) give repeated digits between the two lists.
3. [J] Window. W(x + P, y) − W(x, y) ≡ 3·y·P·(2x + P) + ⌊3·P·y²/B⌋ + small (mod B) for L = 2s: multiplication of
   the difference of two prefixes by dense numbers. On every family examined the window digits of different pairs
   are unrelated, so each pair passes the window clause at the pseudo-random rate, about (1 − 4s/b)^s.
4. [J] Replication cannot pay for that rate under the Orthogonal Vectors conjecture in its standard form: the
   arithmetic is in the notes and will be written out.
