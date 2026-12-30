# PR 258, referee A: what I expect before reading the proofs (written 2026-12-29 23:51 UTC)

Read so far: the assignment, the notes' statement part (lines 1-93), C4.44 §3 to §3.2, the entries C4.61, C4.62, C4.48,
and the printed definitions of `Balanced` (29e), `WordTests` (29g), `Windows` (29b), `distinct`, `aligned` (29h),
`ChargeBound`, `four`, `uniform_drift` (29i). Not yet the Lean files or the notes from line 94.

## The statement in my words

For all coprime p, R ≥ 1, b = pR, n ≥ 1, all lengths r, k, m with k + n + 1 ≤ m, j = r + k, i = j + n, all frozen
histories (x, w) whose first 2j letters are nonzero and distinct with at most ⌊p/2⌋ uses of each bin, all s > i
with 8j ≤ b, 40(n + 1) ≤ 3p, some (l, t) with `Windows p R n l t`, all M ≥ 4 and all functions `extra` from b^40 slots
to tests each `Ready` at i: for EVERY slot z of `family` (2(R(s+1) + R^n + R^(n+1) + b^40) slots), with D_j the max of
|δ_j| over all slots, the three bounds |Z| ≤ 2a(M+1)/p, E|Z| ≤ C/b, |E[JZ]| ≤ G(D_j + 1/p)/b.
Proof shape I expect: apply `Absolute.four` with D := D_j. Its fine branch (D_j < 1/10) needs `Balanced` at 2j with
budget 2(n+1), u = λ_j: legality (hyp), 3/4 ≤ λ_j (8j ≤ b), λ_j ≤ 1, D_j ≤ 1/10, 40(n+1) ≤ 3p, bins within D_j of λ_j
(these are |δ_j| of the bin tests at deadline ≥ j, which exist since t ranges to s > i ≥ j); `WordTests` (the word
slots' deviations, provided value = #good/|W| exactly); Windows (hyp); |δ_j(z)| ≤ D_j (definition of max); arity ≤ n,
`distinct`, `aligned` for every slot (bins: arity 1; words: arity n, repeats at weight 0, deadline s > i; extras:
`Ready`); `ChargeBound` M: bins 1/p per letter per coordinate (M = 1); ordinary words: letter mass at a position
≤ 1/p (C4.50 `ordinary_tests`, C = 1); narrow: ≤ 4/p (`narrow_tests`, C = 4 under Windows) hence M ≥ 4. Coarse
hypotheses: 3(⌊p/2⌋ + 2(n+1)) ≤ 2p from 40(n+1) ≤ 3p; R ≤ p^n from Windows; 2(i+1) ≤ b from 8j ≤ b and ... needs
i + 1 ≤ b/2, i.e. j + n + 1 ≤ b/2: from 8j ≤ b we get j ≤ b/8, and n + 1 ≤ 3p/40 ≤ b/13: fine.

## What would refute it / small cases

- A slot whose Lean value differs from the record's test (zero bin, early deadline, renormalised denominator).
- A bin with deadline t < j and ordinary centre λ_j: its δ would not be small (frozen value vs moving centre). The
  notes say weighted centre λ_min(j,t), so the bin's deviation is the frozen deviation at depth t. Concern: D_j then
  includes deviations frozen at early depths t < j, which may be larger than the record's D_j if the record's bins at
  early deadlines also have frozen centres (they do: u_i = w ∏ λ_min(i, j_q)). That is the record's family, fine.
- `ChargeBound` for narrow word tests at the zero-weight repeated words: weights are 1/|W| on distinct words only, so
  mass ≤ the count bound; fine. Empty narrow classes (excluded by Windows).
- Small cases: p = 5, R = 2, n = 1..4 enumerations of word classes; bins at every deadline on random legal histories.

## Where I expect weakness

1. Whether `family`'s word test value is EXACTLY `#good/|W|` with the alphabet `Avoid.alphabet` at 2j (zero excluded,
   used letters excluded), so that `WordTests` follows with u = λ_j: off-by-one in depth (2j vs j), digit order.
2. Whether the word test centre is λ_j^n with deadlines s and `aligned` needs s > i (true if i < s).
3. `Ready` vs what `four` needs: `ChargeBound` with the same M for every slot; M ≥ 4 must cover the narrow class
   bound 4/p, which C4.50 proves under Windows only with #S·p ≤ 4·#W: per letter at a position mass ≤ 4/p. Good.
4. The fine branch requires |dev z j| ≤ D for the SELECTED slot's underlying test, and D_j bounds the signed max:
   sign handling of `Family.Slot` (Bool) must not change |δ|.
5. The hypothesis i < s: needed for word deadlines s > i (aligned); bins at deadline s also. Possibly 8j ≤ b is used
   for 2(i+1) ≤ b too, which needs n small against b: n + 1 ≤ 3p/40 suffices as above.
6. The statement may be vacuous if Windows + 40(n+1) ≤ 3p + 8j ≤ b cannot hold together: I expect a witness at
   R = 1 (Windows at R = 1: 2 ≤ p^n etc.).
