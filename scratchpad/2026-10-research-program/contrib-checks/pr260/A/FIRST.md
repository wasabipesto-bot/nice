# Pull request 260 (masked-taylor), referee A: what I expect before reading the proofs

Read so far: the statement part of NOTES.md (lines 1 to 66), C4.36 §5 and §6, C4.44 §3.2 and §3.3, the entries
C4.52, C4.61, C4.62 and the printed statements of `Moving.contribution` (compile 2026-12-29c) and of
`Absolute.pointwise`, `earlier_block`, `absolute_mean`, `four`, `constant` (compile 2026-12-29i).

## The recorded step (C4.36 §6, C4.44 §3.3), in the notes' index (i = j + n the shorter depth, i + 1 the longer)

At one lower root, for one test and one sign sigma, with S the frozen prefix at depth j (2j letters), the continued
draw of n + 1 pairs, J the survival through the first n of them, Z = delta_(i+1) - delta_i:

  E[J e^(sigma t delta_i)(e^(sigma t Z) - 1)]
    = e^(sigma t delta_j(S)) sigma t E[J Z] + e^(sigma t delta_j(S)) O(t^2 E[Z^2] + (t^2/p) E|Z|)

and with (4): |E[JZ]| <= C(D + 1/p)/b, E|Z| <= C/b, E[Z^2] <= C/(pb), the whole is at most
e^(sigma t delta_j(S)) (C/b)(t(D + 1/p) + t^2/p) <= e^(sigma t delta_j(S)) (C/b)(1 + tD) once (t + t^2)/p <= 1.
Multiplied by the root's mass and summed over tests and signs this is the middle term of (6). Quantifiers: for
every root, every test of the family, both signs, 0 < t <= C_* p^(1/4) (C4.36) or t <= p^0.26 (C4.44), with C a
constant depending on n only (exp(O(n))), D the maximum over ALL tests at depth j at that root.

## What would refute the Lean statement

- a case (small p, R, n) where |contribution| exceeds W e^(theta delta_j) K(1 + |t|D)/b with every hypothesis met;
- for `masked_linear`: a case where the error exceeds E (4n + 1) t^2 (P_a/p) E|Z|; this needs |v| + |u| <= 1
  (Mathlib's |e^x - 1 - x| <= x^2 and |e^x - 1| <= 2|x| hold only for |x| <= 1), so `Small` must give that;
- for `temperature`: p >= 8, |t|^3 <= p, ((n + 1)P_n)^2 <= p must imply (n + 1)|t|P_n/p <= 1 and |t| + t^2 <= p.
  My expectation: the first is p^(1/3 + 1/2 - 1) <= 1; the second is x + x^2 <= x^3 with x = p^(1/3) >= 2, true.

## Small exact cases that can test it

The continued draw at (p, R) = (5, 1), (7, 1), (5, 2), n = 0, 1, k small, one or two tests of arity 1 or 2, with
exact enumeration of the free pairs and rational enclosures of the exponentials; t = 0; both signs; W = 0; a test
whose deadline falls inside the block; a mask that kills part of the paths. At such sizes K is astronomically
larger than the left side, so only the intermediate `masked_linear` (factor 4n + 1) can be tested with room to see.

## Where I expect a statement of this shape to be weakest

1. The depth of the prefactor: the record puts it at j (the frozen prefix); the Lean statement must too, and
   v = theta(delta_i - delta_j) needs `earlier_block` on continuations that agree with the root path through 2j
   letters (and 2(j + n) <= b).
2. The mask: J at k + n inside a run of n + 1 pairs, the same J as C4.62's third estimate; no independence of J and Z.
3. The passage from means to the final bound: |t| <= p and t^2 <= p separately, D >= 0 (from |delta_j| <= D when
   fine, from D >= 1/10 otherwise; W = 0 when neither), monotonicity of P, C, G in the arity a <= n.
4. `FineInputs` must be exactly the fine package of `Absolute.four` (Windows, Balanced at lambda_j, WordTests,
   arity <= n, distinct, aligned at i, |delta_j| <= D); any field missing or added changes the statement.
5. The prefactor W = mass(path x w, 2j) and the real part: |Re(W z)| <= W |z| needs W >= 0 real.
6. For the record's (6): the per-slot bound must be one-sided at most where (6) needs it, with a coefficient that
   does not depend on the slot, and the D in 1 + |t|D must be a D common to all slots at the root (the maximum).
