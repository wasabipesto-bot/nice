# PR 236, referee B: what I expect, written before any proof or Lean body of `continued-draw/` was read

Read so far: the assignments, O (`offset-words/NOTES.md`) §2, §3.4, §5, §5.1, §6, the compile reports of
228 and 232 (printed `draw`, `odds`, `factor`, `mass`, `drawn`, `paid`, `allowed`, `adjacent`, `deadlines`), the
verdict sections of the four checks of 228 and 232, and the claim as the assignments file summarises it.

## The steps of the record that the contribution says it formalises (O, target B step (1))

Fix p, R ≥ 1 coprime, b = pR, a lower root (r pairs, letters x) and the two words w at depth r+m with inverse c;
time u = 2r + 2k letters, k < m. Bins c mod R, m_c = p − [c = 0]; q_c(u) = uses of bin c among the first u letters.

1. **Continued draw Q (O §3.4 last sentences).** For l ≤ h pairs: at each pair, the square letter uniform among
   the unused nonzero letters of the bin fixed by the next divisibility condition, then the cube letter uniform
   among the unused nonzero letters of its bin with the square already removed; no killing. It is a probability
   law as long as every bin keeps a spare letter; O claims this for l ≤ h because each bin has at least
   p − 1 − ⌊p/2⌋ choices at the start (a start under the cap). Needed: p − 1 − ⌊p/2⌋ − (2h − 1) ≥ 1 in the worst
   bin, i.e. roughly ⌊p/2⌋ + 2h ≤ p − 1 (both letters of all h pairs in one bin, the bin of zero).
2. **Identity with the killed draw (O (2) "use this latter probability law with the survival indicator").**
   For every payoff f and every start: K_n f = mass_start · Q_n[J_n f], where J_n = 1 if the cap
   (every count ≤ ⌊p/2⌋) holds after each of the 2n letters. Since counts only grow, J_n = cap test at the end of n
   pairs; the starting cap J_0 is absorbed by the starting mass (mass 0 above the cap). Cut version: for
   n + l pairs, Q_{n+l}[J_n f] = J_0·K_n(Q_l f) (killed through n, continued after). No division by a survival
   probability.
3. **Drop the last pair's survival (O §6).** For Re f ≥ 0: Re K_{n+1} f ≤ Re mass·Q_{n+1}[J_n f], since
   J_{n+1} ≤ J_n pathwise and the extra factor is nonnegative.
4. **Across depths (O §6).** With j = r + k = r′ + k′, long depth i = j + n + 1, short q = j + n: at a fixed lower
   root y, Re(L F − S G) ≤ Re(M·Q_{n+1}[J_n (F − G)]) for Re F ≥ 0 and G a function of the first 2q letters (the
   short process equals the long one through n pairs: C4.49 `prefix_law`). With F = e^{s(A+Z)}, G = e^{sA}:
   integrand J_n e^{sA}(e^{sZ} − 1), A = σtδ_{H,i−1}(S_−), Z = δ_{H,i}(S_+) − δ_{H,i−1}(S_−) for s = σt, both signs.
5. **Density (O §5.1).** p/3 ≤ spare count, so each rate ≤ 3 and the first-n-pairs density ≤ 3^{2n} relative to
   two independent ordinary words (the reference of PR 234).

## What would refute it / small exact cases

- Total mass of Q ≠ 1 under the room condition (or = 1 in a case the room condition excludes: the notes' p = 3,
  R = 2 example where both next digits are in bin zero and no spare is left).
- cut_at failing for some (n, l) and payoff, especially on paths that cross the cap at the last letter of a pair
  (square in bin, cube in same bin: the cube sees the square), or at a start above the cap.
- drop_last failing for a nonnegative payoff; strictness should show when some path dies at the last pair.
- across failing at a fixed root for m = m′ + 1, or the J index off by one.
- Mutants: strict cap (< ⌊p/2⌋ passes), cube rate without the square removed, J_{n+1} on the right of across,
  G depending on the last pair, Re f < 0 in drop_last, rate with the whole bin as denominator, retained with
  ⌊p/2⌋ + 2h ≤ p.
Cases: p ∈ {3, 4, 5, 6, 7, 9}, R ∈ {2, 3, 4, 6} coprime, r + m ≤ 3 or 4, all roots y.

## Where I expect a formal statement to fall short

- `run` defined with natural subtraction and total division: off the room condition it is not a law; is that
  harmless where used (cut_at has no spare hypothesis: then the identity must hold because J kills those paths
  before the rate can go wrong; check that a zero-spare bin really forces a cap violation first, or that the
  division by 0 = 0 makes both sides agree)?
- J_n tested after n pairs vs at every time: equal only because counts are monotone; a test only at pair
  boundaries misses a mid-pair crossing (square over the cap, cube elsewhere) unless the end test catches it
  (it does, counts never decrease).
- `across`: L is paid at the long depth with n + 1 steps; is it identified with ν_i's projected side for a general
  payoff (C4.47's drawn summand), or only by definition? S is short paid with n steps (deadlines ties it to drawn).
  The exponent A must be a function of the first 2q letters (S_−) only; δ_{H,i−1} vs δ_{H,i} centres
  (λ_{i−1} vs λ_i) are inside the payoff, so the centre move (issue 237) is not needed for the inequality itself.
- The density 3^{2n} relative to the reference words is likely not proved; only the rate bound 3.
- Ranges: ⌊p/2⌋ + 2h + 1 ≤ p needs p ≥ 4h + 2 or so; 3(⌊p/2⌋ + 2h) ≤ 2p needs p ≥ 12h roughly: at n = 800, 1129
  these hold for p large, which the record assumes (20(n+1) ≤ p in C4.49's `loss`). Check exactly.
