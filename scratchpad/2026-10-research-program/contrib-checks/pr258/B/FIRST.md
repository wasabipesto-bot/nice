# Referee B, pull request 258: what I expect, from the record only (written before the contributed argument)

Read so far: the record (C4.44 §§3–3.2, C4.36 §§2, 4–5, EXPERIMENTS C4.48, C4.50, C4.57, C4.61, C4.62, the
printed `Fine.Balanced`, `Avoid.WordTests`, `Tuple.distinct`, `Tuple.aligned`, `ChargeBound`, `Absolute.four`,
`Family.Slot`, `Family.Test` in the compile reports 28d, 29e, 29g, 29h, 29i) and the contribution's statement only
(NOTES.md lines 1–49). b = pR; λ_j = 1 − 2j/b; S_j = unused nonzero letters after 2j letters; H_j = mass of atoms
whose letter q lies in S_(min(j, t_q)).

## The family I expect (C4.44 §3 with C4.36 §4, in the slot type of C4.48)

1. **Bins** (C4.44 §3 "every single bin at every deadline, with its uniform one-letter law"; C4.36 §4 item 1): for
   each c mod R and each deadline 0 ≤ t ≤ s, arity 1, one atom per letter x ≡ c (mod R), x < b, all p of them,
   weight 1/p, ZERO INCLUDED in bin 0 (C4.36: "sampled uniformly among its p letters"; zero never lies in S, so it
   counts nothing). Value at depth j: #(S_(min(j,t)) ∩ bin c)/p = (p − [c=0] − k_c(min(j,t)))/p. Centre: C4.44's
   u_j = w·λ_(min(j,t)) with w = 1 (weighted). For t ≥ j and u = λ_j the value is exactly `#spare(c)/p` of
   `Fine.Balanced`. Zero bin at j = 0: (p − 1)/p against 1, deviation 1/p (C4.36 §5: "the initial deletion of zero
   gives only an O(1/p) error"). An ordinary centre λ_j on a bin with t < j would leave a spurious deviation.
   Count R(s + 1).
2. **Ordinary classes**: for each residue mod R^n, the p^n words 0 ≤ w < b^n in it, n digits from the units, deadlines
   all s, weight 1/p^n on words with distinct digits, 0 on repeats, NOT renormalised (C4.44: "repeats discarded
   without renormalizing"). Value: #good/#W, good = distinct and every digit in S_j. Count R^n.
3. **Narrow classes**: the same for each residue mod R^(n+1), p^n/R ± 1 words (strict). Count R^(n+1).
   Centre of 2 and 3: here the record has two readings. C4.44 §2: u_i = w·∏λ with w the TOTAL MASS (after the repeats
   are discarded, w < 1 by about n²/(2p)); C4.36 §5: λ_j^(a_H) on tests that keep repeats. `Avoid.WordTests` compares
   #good/#W (full denominator) with u^n, i.e. the ordinary centre λ_j^n and w NOT in the centre. I expect the
   contribution to use λ_j^n (needed for `WordTests`); then 1 − w is a standing part of δ_j, of size ≈ n²/(2p) at
   every depth, inside D_j: a difference from C4.44's weighted centre to be named, not a defect of the theorem.
4. **Extras**: at most b^40 further tests of length ≤ 3, mass ≤ C/p on any one letter per coordinate; C4.44 gives
   them the weighted centre and deadlines in [0, s]. Count b^40, padding (vacant) for unused slots.
5. **Signs**: every test twice, σ = ±1, entering only exp(σtδ). Slot count 2(R(s + 1) + R^n + R^(n+1) + b^40),
   exactly C4.48's `count`. Z of a slot is δ_(i+1) − δ_i of the underlying test; |σZ| = |Z|.

## What `Balanced` and `WordTests` ask, and how one bound D_j ≤ D should give them

- `Fine.Balanced d (2j) (2(n+1)) u D`: legal start (first 2j letters distinct, nonzero, ≤ ⌊p/2⌋ per bin);
  3/4 ≤ u ≤ 1; D ≤ 1/10; 20·2(n + 1) ≤ 3p, i.e. 40(n + 1) ≤ 3p; every bin c: |#spare(c)/p − u| ≤ D. From the family
  with u = λ_j: the bin test at any deadline t ≥ j (needs j ≤ s) gives the bin line from |δ_j| ≤ D_j ≤ D; 3/4 ≤ λ_j
  is 8j ≤ b; legality, D ≤ 1/10 and the budget stay hypotheses.
- `Avoid.WordTests p R n S u D`: for E ∈ {1, R} and EVERY natural C, |#good(W)/#W − u^n| ≤ D, W = words < b^n
  ≡ C mod R^n·E, real division (empty W gives 0). From the family: residue C mod R^n·E picks the class test; its value
  is #good/#W exactly when the weight is 1/#W on distinct words and the denominator is not renormalised; centre λ_j^n.
  An empty narrow class would make `WordTests` demand u^n ≤ D: excluded by `Windows`, which must then be used.
- `Absolute.four` at D = D_j: `ChargeBound` M for every test (bins 1/p, ordinary 1/p, narrow 4/p under `Windows`
  by C4.50, extras by assumption: so M ≥ 4); fine branch: `Windows`, `Balanced`, `WordTests`, arity ≤ n (n ≥ 3 for the
  extras of length three), `distinct`, `aligned` at i (ordinary centre ⇒ every deadline > i: words have deadline s > i;
  bins weighted: vacuous), |δ_j| ≤ D_j (by definition of the maximum), u = λ_j, 2(i + 1) ≤ b (from 8j ≤ b and the
  budget: 2j + 2(n+1) ≤ b/4 + 3b/20), R ≤ p^n (from `Windows`), 3(⌊p/2⌋ + 2(n + 1)) ≤ 2p (from 40(n+1) ≤ 3p).

## What would refute it; small cases; where I expect weakness

- Refutation: a frozen history where some family value differs from its direct count, or D_j ≤ D < 1/10 and a bin
  or word inequality fails; a slot whose test is not `Ready`/`ChargeBound` with M = 4 (a narrow class at small p
  outside `Windows`); an ordinary-centred test with a deadline ≤ i.
- Small exact cases: p ∈ {3, 5, 7, 11}, R ∈ {1, 2, 3}, n ∈ {1, 2, 3}, all legal frozen histories of a few pairs;
  every bin at every deadline, every word class (residues beyond the representative range too), an extra.
- Weak points: (i) the word centre without w (standing n²/(2p) inside D_j; the fine branch then needs p ≳ 5n²);
  (ii) the zero bin; (iii) the extras arbitrary, so D_j can be driven up by one extra: the theorem stays true (coarse
  branch) but the fine branch is reached only if every extra is itself balanced; (iv) whether `extra` may have an
  ordinary centre with a deadline ≤ i (must be excluded by `Ready`); (v) narrow `ChargeBound` 4/p only under
  `Windows`; (vi) whether the theorem quietly assumes something stronger than C4.44's extras (arity ≤ n vs ≤ 3).
