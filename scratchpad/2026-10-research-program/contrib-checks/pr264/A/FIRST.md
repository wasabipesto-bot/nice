# PR 264 referee A: what I expect before reading the proofs (written 2026-12-30, 05:53 UTC)

Convention: i the SHORTER depth (as C4.65), j = i - n; the record (C4.36 §6.1) uses i for the longer depth and
h = n + 1, so record i = ours i + 1, record i - h = ours j.

Statement from the record (C4.36 §6.1-6.2, C4.44 §3.3), in my words:
- (7): for a finite list u_1..u_N (N <= e^L), x = max u, q >= 0: q x V <= q(L+1)V + V' - V, V = sum e^u, V' = sum e^((1+q)u).
  Applied to the signed list u = sigma*t*delta_z (both signs, every slot), x = |t| D_j when the list is paired.
  Proof: (x - u - L)e^u <= e^(x-L) summed gives xV - sum u e^u - LV <= N e^(x-L) <= e^x <= V; and q u e^u <= e^((1+q)u) - e^u.
  The second needs only e^y >= 1 + y; it holds for every real u, q >= 0 (no sign condition).
- Schedule: q = K/b, t_i = p^(1/4)(1+q)^(s-i), A_i = nu_i V_i(t_i), B_i = A_i - nu_i V_i(t_(i+1)) >= 0 (pairing:
  e^(ty)+e^(-ty) is increasing in t >= 0; one sign alone is not).
- (8) (ours): for every depth i in the range of (6): A_(i+1) <= A_i - B_i + B_j + c(A_j + 1), c = q(L+2) (any c >= C/b (L+2)
  with C/b <= q and 2E <= 1/b <= c). Derivation: (6) at t = t_(i+1); first term nu_i V_i(t_(i+1)) = A_i - B_i; lower term:
  raise t_(i+1) to t_(j+1) (j+1 <= i+1, monotone in t >= 0 for (1+tD)V), apply (7) with x = t_(j+1)D_j, V' = V_j(t_j).
- Delayed bound: W_i = A_i + sum_{i-n <= k < i} B_k (n terms); (8) becomes W_(i+1)+1 <= W_i+1 + c(W_j+1) (needs B_k <= A_k... and
  A_j <= W_j); induction gives A_m <= max_{initial}(W+1) exp(c m). Initial W_i + 1 <= (n+1)U + 1 if A_k <= U and B_k <= A_k.

What would refute it: a list where one sign alone fails monotonicity (shows pairing is needed); L_* smaller than the log
of the real list length (counterexample to (7) with many tied entries: N copies of -10 and one larger entry); an
index slip (B at j+1 or lag n); the "+1" of c not covered (needs K(L+2) >= 1, i.e. 1/b <= c); 2E <= 1/b requiring a
condition on N, i, b that the records do not meet; the initial range not containing the first n + 1 depths that (8)
needs (the step of C4.65 needs i >= exp(2 log p/5), so the iteration starts at d >= that).

Small exact cases: (7) on rational-exponent lists in exact intervals; averaged (7) on weighted path families with
zero mass; the recurrence on synthetic sequences; the error condition at p = 2, R = 1, N = 2.

Where I expect weakness: (a) the condition max(1, C) <= K <= log p/100 with C about 1.8e775: satisfiable only for
log p >= 100 max(1,C), i.e. log p about 1.8e777; check that every other hypothesis is compatible at that size
(8s <= b, d >= e^(2 log p/5), d <= s, extras Ready, inverses). (b) The size of exp(mc): with c = K(L+2)/b, m <= s <= b/8,
mc <= K(L+2)/8 and L ~ (a+1)(n+46) log p, so the multiplier is p^(K(a+1)(n+46)/8): not p^O(1) uniformly, it depends on
K >= C ~ 1e775; the record's "max A <= p^O(1)" holds only with a constant exponent of size 1e780. Whether it beats
exp(p^(1/4)/10) in §7 needs K(L+2)/8 << p^(1/4)/10: true for K <= log p/100 (then mc = O((log p)^2)).
(c) The convention A_0 = B_0 = 0 versus the real depth-zero object. (d) The `exponent` record's arithmetic.
