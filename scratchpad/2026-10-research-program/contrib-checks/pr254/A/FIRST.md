# PR 254 (matched-bins), referee A: FIRST.md

Written 2026-12-29 after reading only NOTES §1 (statement) and the sources (C4.44 §§1-2, §§4-9; C4.55 whole with
its dated notes; referee C of C4.55 whole; EXPERIMENTS C4.55, C4.58), before NOTES §§2-6, the Lean files and check.py.
(`date -u` at the start of this work: 17:50:14 UTC.)

## The statement in my words

Setting S(1): p > 5 prime, p ∤ Q, b = pQ, 10 | b, s = b/10, B = b^s, p^6 ≤ Q ≤ p^A, A ≥ 7 integral,
A = O((log log p)^(1/10)), t = log_p Q → ∞; d ≤ ⌊b/100⌋ markers; δ least integer ≥ 0 with Q^δ p^(3δ) ≥ b p^(2s);
M = p^(2s) Q^(2δ). For every fixed pair of labels (U, V) [uniformity in (U, V) is part of the claim: the threshold
"sufficiently large" must not depend on U, V], for all parameters beyond an (ineffective) threshold,
Pr over (permutation, residue r, bin check, h mod M, suffix private draws, prefix private draws) of
[PRE(U) and SUF⁺(V) both succeed] ≥ (3/100)^(3δ)/(4(b−1)) · exp(−C₁F − C₂G), with F, G as in §1.
Sub-claims: (§2) for each FIXED good root (ordered low list E of m = 2s distinct letters), conditional on a match of
(permutation, schedule) with E: Pr[some bin has < .03p letters of T∖E, or > .26p letters of T] ≤ 2Q(199/200)^⌊p/1000⌋,
assuming "the single-bin test is accurate to .001" (a property of the root, I expect |bin ∩ E|/p within .001 of m/b)
and b, p ≥ 1000. (§4) N = B/((b−1)M) ≥ b^(0.7606 s) when Q ≥ p^23, s ≥ 700. (§5) E_h[f(h)g(h)] ≥ min f · E g for the
prefix and suffix conditional success probabilities given the public data; `full_pair`: verified outputs pass the
whole pinned predicate iff U ∩ V = ∅.

## What would refute it

- A conditional law under a match other than: schedule uniform; given schedule, V-letters = the marker-slot letters
  of E; W = T∖E a uniform k-subset of C = [0,b)∖E, k = l − m + a, independent of the schedule. (Zero lies in C, so it
  can be in W; it is a digit, not a forbidden letter, for the window.) A small enumeration with a mismatch refutes.
- An exact hypergeometric tail exceeding the bound at some allowed size (p ≥ 1000 is out of reach of full
  enumeration but hypergeometric tails are exact sums of binomials: computable).
- The .03p threshold needs mean ≥ .04p: mean = |bin∩C|·k/(b−m); |bin∩C| = p − |bin∩E| ≈ p(1 − m/b) = .8p;
  k/(b−m) = (l−m+a)/(b−m) ≥ (.24b − .2b)/(.8b) = .05; product ≥ .04p. With accuracy only .001 the mean is
  ≥ .04p − O(.001p): a margin of .01p. The bound (199/200)^(p/1000) = exp(−p/199,500 roughly) is very weak; Hoeffding
  for sampling without replacement would give exp(−2(.01p)²/|bin∩C|) ≈ exp(−p/4000). Plausible.
- .26p upper on T: |T∩bin| = |bin∩E∖V| + |W∩bin|; |bin∩E∖V| ≤ |bin∩E| ≈ .2p (when a = 0), W mean ≈ .8p·(l−m+a)/(b−m).
  At a = 0: .2p + .8p·(l−m)/(b−m) = .2p + .8p·.05 = .24p (l = .24b) up to .25p: margin .01p. But |bin∩E∖V| is random
  through the schedule only if a > 0; at a = 0 it is |bin∩E| exactly. Expect the l ≤ .25b + 1 boundary to be tight.
- Grid: deficit (s − log_b N)/s → 6/(t+3); 0.7606 needs 6/(t+3) ≤ .2394, t ≥ 22.063. **Q ≥ p^23 suffices only for s
  large; at Q = p^22 it must fail for large s.** Q is coprime to p, so Q = p^t never exactly: the Lean form must handle
  real/fractional t via Q ≥ p^23 monotonicity of δ.
- Joint bound: if the averaging uses independence of PRE and SUF⁺ given only part of the public data, or uses the
  prefix bound only on average over h while the suffix's zone-T term depends on the top digits of h_p.

## Small exact cases I will test

Matched law by enumeration of all permutations of a tiny alphabet (b' ≤ 8) with small m, d, a (including a = 0,
π = 0 when l < m − a, zero in E and in C); hypergeometric tails at p in [1000, 20000] against 2Q(199/200)^⌊p/1000⌋ —
but the bound is per bin with means depending on the root, so test the worst admissible root counts. Grid inequality
in exact integers at Q near p^22, p^23 with p ∤ Q, s = pQ/10 (s is forced by p, Q: "s ≥ 700" is automatic).
Averaging inequality on a toy with dependence.

## Where a proof of this shape is weakest (my expectation)

1. The "single-bin test accurate to .001" is on GOOD roots (C4.44 (3), a 1 − o(1) set): the bound is for counted
   seeds, and the mass of counted seeds is C4.44 §6's; nothing about every match. The union of the bin event with the
   other §5 events (line fractions q, remaining counts, prefix triple tests) still rests on §5's martingale sketch
   unless the notes write those out too: §2 may cover bins only.
2. The factor 4 in (1) ("intersection of good seed events and bounded-rank implementation") looks unexplained.
3. "Uniform constants C₁, C₂" and "sufficiently large" are ineffective and come from cited, not re-proved estimates.
4. D6: min over suitable data and all h of Pr[PRE] — needs suitability to be implied by the counted event; the
   joint statement over "public and private draws together" must not drop the 1/(b−1) residue factor if r is shared.
5. `full_pair` on `Selected`'s band: may prove only a band/forced-digit equivalence, not `JoinPasses` itself.
