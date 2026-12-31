# PR 302, referee A: FIRST (written from the recorded text alone, before the contributed proofs)

Written 2026-12-31 (date -u at folder creation: 11:55 UTC). Source: C4.37 `TRANSFER.md` §§1-4, entries C4.37,
C4.74, C4.81, C4.84, C4.85 of `EXPERIMENTS.md`, and the assignment.

## What §3 asks of F (the record's F = f * (F_D (x) F_D), f = phi - Pi phi, |f| <= 2)

1. **"This is a polynomial test in z of degree at most 2D and norm at most four"** (|A(t,z)|^2, with
   A(t,z) = H^-1 sum_{h<H} F(z + h beta P'(t))). Needs: F is a trigonometric polynomial on R^2 (1-periodic, so
   the translate by h beta P'(t), a real vector not reduced mod 1, is again one) of coordinate degree <= D
   (F_D has frequencies |n| <= D - 1, so <= D - 1 in fact), and |F| <= 2. Then A(t,.) has coefficients
   F^(k) * H^-1 sum_h e(h beta k.P'(t)), degree <= D - 1, |A| <= 2, and |A|^2 has degree <= 2D - 2 <= 2D and
   norm <= 4, the form C4.81's (4) takes (after division by 4). No implied constant: 2D and 4 are exact.
2. **(6)**: (1/|I|) int_I int |A(t,z)|^2 dz dt = sum_k |F^(k)|^2 (1/|I|) int_I |H^-1 sum_h e(h beta k.P'(t))|^2 dt.
   Needs: the polynomial form of F with coefficients F^(k), the translation rule (coefficient times e(k.v)),
   and Parseval: the torus mean of |poly|^2 equals sum |coeff|^2. For the finite F, "dz" is C4.81's torusMean.
   Exact identity; no constant.
3. **"At |k|_inf <= b^(m/3), the coefficient is bounded by O(|k|_inf b^(1-m)) ... Smoothing does not increase
   any coefficient."** Quantifiers: for every k with |k|_inf <= b^(m/3) (and every i in range, b large),
   |F^(k)| <= |f^(k)| <= C |k|_inf b^(1-m), C absolute (|f| <= 2 and the parent cancellation). The first
   inequality is F^(k) = f^(k) F_D^(k1) F_D^(k2) with 0 <= F_D^ <= 1. "Total contribution O(b^(2-2m/3))":
   sum over |k| <= b^(m/3) of |k|^2 b^(2-2m) times the t-average (<= 1), constant absolute.
4. **"Use sum |F^|^2 <= 4"**: Parseval, ||F||_2^2 <= ||F||_inf^2 <= 4; exact, for all k (high modes).

## What a statement about the finite construction of C4.85 must contain to do the same work

- (a) An equality F(z) = sum_{|k|_inf <= D(-1)} c(k) e(k.z) for EVERY real z (not only z in [0,1)^2), with
  explicit c; vanishing of c outside the degree box; no condition on q vs D for the identity itself.
- (b) A Parseval/torus-mean statement for polynomials (C4.81 has `mean_poly`; Parseval on a grid needs order
  > 2 x degree), so that (6) can be written with the c(k).
- (c) For the low modes: a bound |c(k)| <= C|k|_inf b^(1-m) at |k| <= b^(m/3). With c = multiplier * (sampled
  coefficient of f on the q^2 nodes), "smoothing does not increase" becomes |c| <= |s_q(k)|, and the bound for
  s_q(k) must be PROVED FOR THE SAMPLES (parent cancellation on the node values, q a multiple of b^(m-1) or
  b^m); it does not follow from a bound on f^(k), and f^(k) itself plays no role any more.
- (d) For all modes: sum |c(k)|^2 <= 4 when |f| <= 2 (needs the weights to be >= 0 with sum one, i.e.
  0 < D <= q).

## Where a formal statement could fall short

- The coefficients are aliased (sampled) ones: s_q(k) is periodic in k mod q; |c| <= |s_q| is not |F^| <= |f^|.
  For q < 2D aliasing reaches the box; the energy bound cannot come from Parseval on the input grid alone.
- A polynomial identity proved only on [0,1)^2 or only at grid points, or only for q >= 2D, or with the sign
  of the character reversed (then c(k) is the coefficient of k -> -k).
- A degree box `box (D+1)` meaning |k| <= D: harmless (coefficients at |k| = D vanish) but must be stated.
- Lean division by zero: D = 0 or q = 0 make weights 0 and the statements may hold vacuously or say F = 0.
- Nothing here gives: the translation average A, its square as a test, (6) itself, the low-mode bound for
  s_q(k), (5), (1). Those must not be read into it.
