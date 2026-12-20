# PR 120, referee A: statement before reading the proof

Setting: base b, B = log2 b; root n uniform on a nonempty union of residue classes mod b-1 inside the
length interval (len(n^2)+len(n^3) = b); the 2-digit-pair word (n^2, n^3), ordinary digits.

Parameters: A >= 1, k >= 0 exceptions, integer m >= 45, c0 = 9/m, kappa = 20 + 5 c0, 0 < delta < gamma < 1/kappa,
omega = 1 - kappa*gamma, U = ceil(max(2^(m+5)(m/45)^2, (A+k+6)/omega)), D = ceil(16 U B), d = 4D.
Tests (1): B >= 192, U <= b^(2/5), 2(2+ln b) <= b^(gamma-delta), b^(1/5-3 delta) >= 2^20 B^2.

Claims:
 (J) for all b satisfying (1): for every edge partition (<= b^delta intervals) and every interior specification x
     (interval sets V with J b/|V| <= b^delta, plus <= k arbitrary positions), there exist R_y >= 0 independent
     of x with |P(F_x, Y=y) - p_x P(Y=y)| <= p_x R_y and sum_y R_y <= b^-A.
 (T) thresholds B0 = 192 / 256 / 2048 for delta = .001/.01/.04 with m = 45, gamma = .047, A+k+6 <= .013*2^50.
 (H) b >= 2^256: each interval of floor(b/2) or ceil(b/2) labels occurs exactly floor(b/2) times with prob
     >= .79/sqrt b.
 (E) every fixed delta < 1/20 eventually (needs kappa -> 20 as m -> infinity).
 (C) balanced counts E for a partition with J_i b/m_i <= b^delta; j <= k prescribed individual labels:
     |P(E∩F)/(b^-j P_*) - 1| <= eps = eta + (1+eta) b^-A, eta = 2(d+k)^2/min m_i, and the conditional version;
     k = floor(b^.39) allowed eventually with eps = o(1).
 (L) local law (4).

What would refute: a parameter set satisfying (1) where U's lower bound is not what the argument needs; an
arithmetic slip in B0; .79 failing at the floor count for odd b (the floor count for the ceil-size interval is
below its mean by ~1/2, Gaussian factor e^{-1/(2 sigma^2)}... harmless), or the constant 2/sqrt(2 pi) = .7979
minus error (40+4d)/sigma^2 + b^-A not leaving .79.
Small exact cases: none of the analytic claims has small instances (B >= 192). Arithmetic tests: B0 per row,
the .79 margin at b = 2^256, the eps budget at k = b^.39.
Expected weak points: (i) (C) — P(E) is about b^{-(#parts-1)/2}, polynomially small; the relative error of
P(E ∩ F) needs the joint law (2) to control an event built from b positions with only k = j exceptions allowed:
E is not a product of interior tests; how is E expressed? The factor eta = 2(d+k)^2/min m_i suggests that the
edges (d digits) and the j prescribed positions are handled by a combinatorial ratio, and the rest by (2) via
the count over interior positions. Uniformity in a growing k = b^.39: U grows with k, D grows, d grows, and (2)
must hold with k growing — check whether 118's input is uniform in the number of exceptions. (ii) where the
mixed-base claim relies on 118, which treats b = 2^k only. (iii) 1/20: kappa = 20 + 45/m -> 20.
