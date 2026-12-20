# Angle G, first experiment: plan and kill criterion (fixed 2026-12-20 18:29 UTC, before any run)

Question: can an *aggregate* certificate of a natural kind prove a base empty, and how does its best value scale
with the base, against the value 1 it must go below?

Sets: P = I_b = {n : ℓ(n²) + ℓ(n³) = b} for b ∈ {12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25} (16 and 21 have no
candidates), and P = A_b (digit-sum congruence) where it is non-empty. All these bases hold no nice number, so the
true count is 0 and a successful certificate would have a value below 1. Positions: the ℓ(n²) digits of n² from the
units digit, then the ℓ(n³) digits of n³ from the units digit (b positions). X(n) = number of pairs of positions with
equal digits (X = 0 exactly when n is nice).

Certificates computed (all valid upper bounds for the number of nice n in P):

- **V_CS**: main term + the Cauchy–Schwarz (Parseval) bound for the whole remainder, in closed form
  μ + √(|E|·|P|·(1 − δ)(1 − |P|/|G|)), |G| = b^b, |E| = (b − 2)·(b − 1)!, δ = |E|/|G|, μ = δ·|P|.
- **V_pair**: the best Selberg-type smoothed count with one free real weight per pair of positions,
  min over λ of Σ_{n∈P} (1 − Σ_{p<q} λ_pq·[digit p = digit q])². Counts exact; the minimisation in double precision
  with a ridge; the reported value is re-evaluated directly as a sum of squares over P (any λ is a valid certificate).
- **V_k**: the best smoothed count Σ_{n∈P} q(X(n))², q a real polynomial of degree ≤ k with q(0) = 1. Exact rational
  arithmetic from the exact histogram of X. k_min = least k with V_k < 1.
- **J_d**: junta counts #{n ∈ P : the digits at the positions of J are distinct}: exact minimum over all J with
  |J| = 2, 3, 4 (4 only for b ≤ 24), and a greedy path J_1 ⊂ J_2 ⊂ … ; d_greedy = first d with count 0.

**Kill criterion** (the natural aggregate kinds are dead as a route) if all of K1–K3 hold on P = A_b at the
admissible bases, and on I_b:

- K1: V_CS > 1 and V_pair > 1 at every base, and each is larger at b = 24 than at b = 12.
- K2: k_min ≥ 3 at every base b ≥ 17, and mean k_min over {22, 24} (A_b) resp. {22, 23, 24} (I_b) is at least
  2 more than the mean over {12, 13, 14}.
- K3: d_greedy ≥ b/2 at every base.

**Survives** if: V_pair < 1 at some base b ≥ 17; or k_min ≤ 2 at some base b ≥ 17; or k_min does not grow over the
range; or d_greedy < b/3 at some base b ≥ 17. Anything between the two is reported as undecided, with the next step.

What I expect (stated before the run): V_CS ≈ √(|E|·|P|), between 10⁵ and 10¹⁶; V_pair ≈ |P|·2/(b + 2);
k_min growing roughly like 0.2·b·ln b; d_greedy about 0.8–0.95·b.

Machine: the M4 (directory `c2-assess` of the agents' area), one process, `nice -n 19`, each call under ten minutes.

## Addendum, fixed 2026-12-20 18:34 UTC, after the first run (bases 12–25) and before the second

Result of the first run against the criterion, by the letter: K2 and K3 hold; K1 holds on I_b at every base and on
A_b from base 17, but **fails on A_b at bases 12, 13, 14**, where V_pair = 0: there the candidates (33, 36, 62) are
fewer than the weights (66, 78, 91) and the certificate interpolates. None of the "survives" clauses is met. So the
outcome by the letter is "undecided". The criterion should have restricted K1 to b ≥ 17, as the survival clause did;
I do not change it after the fact.

Confirmation run (a second, weaker kind of evidence, since it is fixed after seeing the first data): P = A_28 and
A_29 (the next two admissible bases that fit the machine; about 6 million candidates each). Predictions: at both
bases V_pair ≥ 0.05·|P| (so above 10⁵), k_min ≥ 20, d_greedy ≥ 0.8·b. **If any of the three fails at either base,
the scaling claim is withdrawn and angle G stays open.**
