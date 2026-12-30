# Pull request 264, referee B: what I expect, written before reading the argument

Written from the recorded text only: C4.36 §6 to §6.2 (`offset-words/NOTES.md`, `Budget.lean`, `Potential.lean`),
C4.44 §3.3 (`low-sampler/NOTES.md`), the entries C4.36, C4.44, C4.63, C4.64, C4.65 and the printed statements of
compile 2026-12-29j. I have read the contribution's NOTES only through its statement ("Result and boundary").

## Objects

- Slots: the family of C4.63, |H| = R(s+1) + R^n + R^(n+1) + b^40 tests (padding included), two signs each:
  N_* = 2|H|, L_* = log N_*. The record writes N_* = 2|H| and "L_* = log N_*"; its (7) needs only "list length at
  most e^L", so any L ≥ log(number of signed entries) works; a smaller L (padding dropped, or the unsigned count |H|)
  is not covered.
- V_j(t) = Σ_{H,σ} exp(σ t δ_{H,j}); D_j = max_H |δ_{H,j}|; V_j is even in t and nondecreasing in t ≥ 0 ONLY as
  a paired sum (each pair e^x + e^(−x) increases in |x|; one sign alone e^(tδ) with δ < 0 decreases).
- ν_j f = average over the p^(j−1) roots of mass·f (mass zero on killed paths, no renormalisation). Every step below
  is pathwise and then averaged with nonnegative weights, so killed paths contribute 0 on both sides.
- Schedule: q = K/b, t_i = p^(1/4)(1+q)^(s−i) with natural subtraction (so t_i = p^(1/4) for i ≥ s);
  t_(i+1) ≤ t_i; (1+q)t_(i+1) = t_i exactly when i+1 ≤ s.
- A_i = ν_iV_i(t_i), B_i = A_i − ν_iV_i(t_(i+1)) ≥ 0 (pairing), and B_i ≤ A_i (V ≥ 0).

## Record's (7) and (8) (record index: i the LONGER depth, h = n+1, j = i−h)

(7) For u_α (α in a list of length ≤ e^L), x = max u_α, V = Σe^(u_α), V' = Σe^((1+q)u_α), q ≥ 0:
q x V ≤ q(L+1)V + V' − V. Applied to u = σtδ_H with t ≥ 0: x = tD_j, giving
q·tD_j·V_j(t) ≤ q(L_*+1)V_j(t) + V_j((1+q)t) − V_j(t). For t < 0 the left side is ≤ 0 and the right side ≥ 0
(V even and monotone in |t|), so it holds for every real t; with |t| in place of t the record's proof applies.

(6) at record depth i, temperature t = t_i: ν_iV_i(t) ≤ ν_(i−1)V_(i−1)(t) + (C/b)ν_j[(1+tD_j)V_j(t)] + 2ε_(i−1).

Expected passage: (i) ν_(i−1)V_(i−1)(t_i) = A_(i−1) − B_(i−1) (definition). (ii) Raise t_i to u = t_(j+1)
(j+1 ≤ i, so u ≥ t_i): both V_j(t) and tD_jV_j(t) are nondecreasing in t ≥ 0 (pairing). (iii) C/b ≤ q (K ≥ C).
(iv) (7) at u: q u D_j V_j(u) ≤ q(L_*+1)V_j(u) + V_j(t_j) − V_j(u), using (1+q)t_(j+1) = t_j (needs j+1 ≤ s).
(v) q·V_j(u) + q(L_*+1)V_j(u) = q(L_*+2)V_j(u) ≤ q(L_*+2)V_j(t_j) (pairing again). Averaged: the charge is
≤ q(L_*+2)A_j + B_j. (vi) 2ε_(i−1) ≤ 1/b ≤ q(L_*+2) needs K(L_*+2) ≥ 1, implied by K ≥ 1.
So with c = q(L_*+2) = K(L_*+2)/b: (8) A_i ≤ A_(i−1) − B_(i−1) + B_(i−h) + c(A_(i−h) + 1).
The "+2" = 1 (from the "1" of (1+tD)) + 1 (from (7)'s L+1). The refund B_(i−h) = B_j is at the LOWER depth j and
comes from V_j(t_j) − V_j(t_(j+1)); the payment −B_(i−1) at depth i−1.

In the contribution's convention (SHORTER depth i, j = i − n): A_(i+1) ≤ A_i − B_i + B_j + c(A_j + 1), with
(6) at temperature t_(i+1), the raise at j to t_(j+1), j+1 = i+1−n ≤ i+1 ≤ s.

## Where max(1, C) ≤ K enters

C ≤ K only in (iii); 1 ≤ K only in (vi) (any K ≥ 1/(L_*+2) would do there). C4.65's records need K ≤ log p/100,
so together log p ≥ 100·max(1, C) = 100·coeff n M; at n = 800, M = 4, C ≈ 1.83·10^775, log p ≳ 1.8·10^777.

## The error

C4.65's `Step`: some E ≥ 0 with E^N ≤ p^(−i). If (2b)^N ≤ p^i then E ≤ p^(−i/N) ≤ 1/(2b), so 2E ≤ 1/b; with
p ≥ 2 and R ≤ p^a, 2b ≤ p^(a+2), so (a+2)N ≤ i suffices. Equality possible (E = 1/(2b) exactly when
p^(−i) = (2b)^(−N)). Fixed record: N = 1000, a = 8 (R² ≤ p^15 ⇒ R ≤ p^8): 10000 ≤ i; growing: a = A, N = 1000(A+1).

## The delayed bound (`Offset.delayed`, h = n+1)

Hypotheses: 1 ≤ h ≤ d, B ≥ 0, c ≥ 0, M ≥ 0, A_i + bank_i + 1 ≤ M for i ≤ d where
bank_i = Σ_{k<i} B_k − Σ_{k<i+1−h} B_k = Σ_{max(0,i−n) ≤ k < i} B_k (at most n terms), and the step for d ≤ i < N:
A_(i+1) ≤ A_i − B_i + B_(i+1−h) + c(A_(i+1−h) + 1). Conclusion A_N ≤ M·exp(Nc).
Expected application: M = (n+1)U + 1 from A_i ≤ U, 0 ≤ B_k ≤ A_k ≤ U for 1 ≤ k ≤ d and A_0 = B_0 = 0; the step
from (8) at every d ≤ i < m ≤ s, hence lower depths j from d − n ≥ 1 to m − 1 − n. Conditions per step: (6) at i
needs C4.65's hypotheses at i (Depth p i, i < s, inverses at i+1, i, i−n, extras Ready at i) and (2b)^N ≤ p^i.

## Where I expect a formal statement to fall short

1. The A_0 = B_0 = 0 convention: the real depth-zero potential is not 0; the conclusion at m = 0 (or any use of A_0)
   is a statement about the convention only. Depth 0 enters the step only if d − n < 1.
2. The clipping at the top: (1+q)t_(j+1) = t_j fails for j ≥ s; harmless only if j+1 ≤ s at every step.
3. Consistency of inverse choices: A_i must be the same ν_i (same c_i) on both sides of consecutive steps;
   C4.65's `original` says ν does not depend on the choice, so a family c_i with the conditions at every index works.
4. `Ready` of the extras is assumed at s − 1 and must pass to every i < s (deadline condition "beyond i" is
   monotone downwards: beyond s−1 implies beyond i).
5. Satisfiability: K ≥ C and K ≤ log p/100 together; the conclusion carries exp(mc) with mc up to K(L_*+2)/8,
   i.e. e^(K/4)·p^(K(a+1)(n+46)/8) with K ≥ 10^775: far above any p^(O(1)); the record's "max A_i ≤ p^(O(1))"
   for fixed K does not survive with K ≥ C, and §7 (mass loss p^(O(1))·e^(−p^(1/4)/10)) needs the multiplier
   below e^(p^(1/4)/10); with log p ≥ 100C, p^(1/4)/10 = e^(X/4)/10 vastly exceeds K·X·(a+1)(n+46), so it can
   still serve, but only at those thresholds.
6. Mutants that should fail: L_* without padding or with |H| instead of 2|H| (when many slots sit at deviation 0
   and one is large and negative); one sign only (monotonicity fails for negative δ); charge at t instead of u
   (then V_j(t_i(1+q)) ≠ V_j(t_j)); refund index shifted; lag n instead of n+1; c without the +2 or the +1.
