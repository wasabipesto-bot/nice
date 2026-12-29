# PR 254, referee B: what I expect, written from the record before reading the contribution

Written 2026-12-29 (`date -u` 17:51:58 UTC in the call before writing). Read before this: the rules, the brief, the
assignment files in force; C4.44 `NOTES.md` §§1–9 (lines 1–760); C4.43 §2, §3 (start), §8; `W3/C4-FW.md` whole;
its referee C whole, referee A §§ failing steps, A, B, F; EXPERIMENTS C4.44, C4.55, C4.58 entries. Of the
contribution: its §1 (lines 1–49) and, by overrunning the listing, the first 20 lines of its §2 (the count of π and
the sentence "W = T ∖ E a uniform k-subset of C"). Not read: the rest of its NOTES, its Lean files, `check.py`.
I say so because those 20 lines were read before this file was written; what follows was derived independently.

## (1) The law under a match, for one fixed good root u (C4.44 §5, lines 419–438)

Objects. E = (e_1, …, e_m) the ordered low list of u, m = 2s, distinct NONZERO letters (weight zero on a zero,
C4.44 l. 131). C = [0, b) ∖ E, |C| = b − m, 0 ∈ C. Public: a uniform assignment of the b letters to d ordered
marker roles, z = ⌊3b/4⌋ Z-roles, l = b − z − d T-roles. Private: a uniform a-subset S of the m slots (a = |V|).
Match: the letters at the slots of S are exactly the a markers labelled by V (in any order), every other slot's
letter is in T.

- π = a!·(l)_(m−a)/(b)_m, the same for every S [P: the roles of e_1 … e_m are a uniform injection into b roles;
  a! fillings of the a requested marker roles, (l)_(m−a) of T-roles by the others]. π = 0 iff m − a > l (or a > d,
  impossible since V labels markers). In C4.44's regime l ≥ .24b > m, so π > 0.
- Given a match: S is still uniform (π constant in S, S independent of the permutation) [P]. Given S and the match,
  the injection of E is uniform among the a!·(l)_(m−a) compatible ones, and C is mapped by a uniform bijection onto the
  remaining b − m roles: d − a ordered free markers, z Z-roles, k = l − m + a T-roles [P].
- Hence W := T ∖ E is a uniform k-subset of C, independent of S and of the injection of E; Z is a uniform z-subset
  of C ∖ W; T ∩ E = {e_j : j ∉ S} is a uniform (m − a)-subset of E, independent of W [P].
- Per bin c (residue c mod Q, p letters), with k_c = |E ∩ bin c|: X_c = |W ∩ bin c| ~ Hyp(b − m, k, p − k_c)
  (population, sample, marked); Y_c = |T ∩ bin c| = X_c + Hyp(m, m − a, k_c), the two independent [P].
- Zero: 0 ∈ C always, so it is in W with probability k/(b − m); it counts in bin 0 like any letter. a = 0: S = ∅,
  T ⊇ E, Y_c = X_c + k_c. These follow from the same count [P]; to be confirmed by enumeration (k).

## (2) The tail I expect

Root accuracy: C4.44 (3) for the single-bin tests at deadline s gives |(p − k_c − [c = 0])/p − (1 − m/b)| ≤ ε =
p^(−1/10) on a good root. "Accurate to .001" should mean |k_c − mp/b| ≤ .001p (+ O(1)) for every c, which (3)
delivers only once p^(−1/10) ≤ .001, i.e. p ≥ 10^30: a property of the ROOT, not of the match.
Means: E X_c = k(p − k_c)/(b − m) ≥ .04b·.799p/(.8b) ≈ .03995p (l ≥ .24b, k ≥ l − m ≥ .04b); E Y_c ≈ lp/b ≤ .2509p.
Gaps to .03p and .26p are about .01p and .009p; Chernoff (KL) rates about .0014p and .0008p per bin; Hoeffding
exp(−2nτ²) about .00025p. So any per-bin bound of the form exp(−cp) with c ≤ 10^(−4) should hold from moderate p on;
(199/200)^⌊p/1000⌋ = exp(−≈5·10^(−6)·p) is far weaker than the truth: mutants that only weaken the rate (⌊p/100⌋,
99/100) will probably NOT fail on exact tails; the threshold .05 must fail (mean ≈ .04p). Union over Q bins and two
sides: 2Q·(per-bin bound). Q = p^6 or p^23 cannot hold exactly (p ∤ Q); read as the size Q ≈ p^t.

## (3) The joint lower bound D6 needs (one fixed pair U, V; random public data)

Pr[PRE ∧ SUF⁺] = E_pub,h[Pr(PRE | pub, h)·Pr(SUF⁺ | pub, h)] (private draws independent given pub, h)
≥ min_{suitable pub, all h} Pr(PRE | pub, h) · E[1_counted·Pr(SUF⁺ | pub, h)]. Factors:
- prefix: exp(−O(b^(3/4) + 1 + (s − R) + b·p^(−1/40) + b·p^(−1/80)·log b)) [C4.43 §8, C4.44 §7 with θ = p^(−1/20),
  δ' = p^(−1/40)], s − R = 2s·log_b p + 2δ·log_b Q + O(1) at M = p^(2s)Q^(2δ); needs the transfer N ≥ b^(0.7606s),
  i.e. log_p Q ≥ 22.063 (referee C). CONDITIONAL on C4.43, C4.37/C4.38, C4.44 §7.
- suffix counted mass: (6) good roots ≥ N(b)_m/b^m·exp(−O(bε + Q)); each keeps ≥ (1 − o(1))π of seeds satisfying
  ALL of §5's bullets (the bins being one); path probability 1/(N∏q_i) with (9): exp(−O(bε^(1/2) + (bξ + 1)log b)),
  ξ = p^(−1/40). Product: exp(−O(bp^(−1/10) + Q + bp^(−1/20) + (bp^(−1/40) + 1)log b)). CONDITIONAL on C4.44 (3), (6),
  (9) and the other three bullets of §5 (only sketched there).
- residue: 1/(b − 1) if C4.44's residue check is kept (D's step (4) makes it unnecessary; keeping it is a loss only).
- zone L: factor 1 (≥ ⌈.03p⌉ allowed children each level on the counted event). Zone T: ≥ (⌈.03p⌉/p)^(3δ) ≥ .03^(3δ),
  inside the expectation over the top 3δ digits of h_p, uniform given everything the suffix read.
- implementation (bounded ranks) and (1 − o(1)) shares: a constant factor such as 1/4.
So I expect (3/100)^(3δ)/(c·(b − 1))·exp(−C₁F − C₂G) with exactly the F and G of §1 of the notes, in nats. Its
negative log is ≈ 2.10·b/(t + 3) nats (3.04·b/(t + 3) bits) plus lower order: o(b) only as t → ∞.

## Where I expect it to be weakest

1. "Accurate to .001" is not delivered by (3) below p ≈ 10^30; and the bound must be per ROOT, summed over the seeds
   of the counted event, intersected with the other three §5 bullets (the q-bounds, remaining counts, prefix triple
   tests), which this contribution may leave cited. 2. Whether the per-bin bound is derived for the matched law
   or for an independent model. 3. The grid statement in Lean probably takes s as a free variable (s = b/10 makes
   s astronomically large at Q ≥ p^23). 4. `joint` is likely the trivial inequality E[fg] ≥ (min f)·E[g]; the
   content is in what f and g are. 5. `full_pair`: whether the window hypothesis is all s positions in T ∖ E(y).
