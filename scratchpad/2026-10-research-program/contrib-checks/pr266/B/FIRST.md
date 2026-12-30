# FIRST.md, referee B of pull request 266 (written before reading the contributed argument beyond its statement)

Sources read: C4.36 §§2, 6, 7 (`offset-words/NOTES.md`); C4.49 (`adjacent-draws/NOTES.md`, `Discrepancy.lean`,
`MassLoss.lean`); C4.63 (`indexed-tests/NOTES.md`, `BinTest.lean`, `IndexedFamily.lean`); the entries C4.36, C4.49,
C4.63, C4.65 of `EXPERIMENTS.md`; the printed statements of C4.65 in the compile report 2026-12-29j (with its
correction: ν_j averages over p^(j−1) roots). Of pull request 266 only "Finite result" and "Objects and exact
hypotheses" of its NOTES.

## The objects as I expect them

- b = pR, gcd(p, R) = 1. Depth j ≥ 1, roots y = a₀ + p·k, 0 ≤ k < p^(j−1) (natural subtraction: one root at j = 1),
  c_j any inverse of R^j mod p^j. Path d(y): the 2j base-b digits of V_(e,j) = R^j·(c_j·y^e mod p^j), e = 2, 3, units
  first, square digit before cube digit at each position.
- Mass W_j(d): zero if a letter is 0 or repeats among the 2j letters, or some offset bin (letter mod R) has more than
  ⌊p/2⌋ uses; else ∏_c p^(k_c)/(m_c)_(k_c), m_c = p − [c = 0]. (Weights ≤ 3^(2j).)
- ν_j f = p^(−(j−1))·Σ_k W_j(d(y_k))·f(d(y_k)); NOT normalised by the surviving mass. ν_j1 is the "original mass".
- Spare fraction of bin c at depth j: H_c(j) = |{x ≡ c mod R, 0 ≤ x < b, x ≠ 0, x not among the 2j letters}|/p
  = (p − [c = 0] − k_c)/p on a path with distinct nonzero letters; the denominator is the whole bin, p.
- λ_j = 1 − 2j/b (`Adjacent.density p R j`, expected to coincide with `Family.density (p·R) j`).
- Exceptional event (C4.49 `bad`): ∃ c: λ_j − H_c(j) ≥ 1/10 (one-sided, equality included). E_j = ν_j[1_bad]
  (`exceptional`: the root's mass when bad, 0 otherwise; counted once per root whatever the number of bad bins).
- The bin test that should detect it (C4.63, item 1): bin c, deadline t, value H_c(min(j, t)), weighted centre
  λ_(min(j,t)). At deadline t = s and j ≤ s: value H_c(j), centre λ_j, deviation δ = H_c(j) − λ_j. So bad ⇒ δ ≤ −1/10
  ⇒ |δ| ≥ 1/10 ⇒ D_j ≥ 1/10 (D_j the maximum of |δ| over ALL slots, words and extras included). Only an implication:
  D_j ≥ 1/10 can come from other slots or from an upper deviation. At deadline 0 the bin reads S_0 and cannot detect.
- V_j(t) = Σ_slots e^(σtδ) ≥ e^(|t|·D_j) (`attained`) ≥ e^(t/10) on bad for t ≥ 0. Hence, pathwise and then averaged,
  with W ≥ 0 and V ≥ 0:  E_j·e^(t_j/10) ≤ ν_j[1_bad·V_j(t_j)] ≤ ν_jV_j(t_j) = A_j.
  t_j = p^(1/4)(1 + K/b)^(s−j) ≥ p^(1/4) for K ≥ 0 and j ≤ s, so E_j ≤ A_j·exp(−p^(1/4)/10).

## The mass comparison I expect

Index convention: C4.49 writes q for the SHORT depth (q = j + n) and q + 1 for the long one, lower depth j = q − n;
the record's §7 writes i = q + 1 (long), h = n + 1, j = i − h = q − n. Same lower depth.

One step (C4.49 `fixed_step` / `variable_step`): ν_(q+1)1 ≥ ν_q1 − E_(q−n) − 2ε_q, ε_q ≥ 0, ε_q^(1000N) ≤ p^(−q),
with original masses at the split widths ⌊q/(100N)⌋, ⌊(q+1)/(100N)⌋ (N = 1 fixed, N = A + 1 growing), which must be
identified with ν_q1, ν_(q+1)1 (expect: the original mass does not depend on the split width or on the inverse
representative, since the digits of R^q(c·y^e mod p^q) do not).

Summed over d ≤ q ≤ s − 1 (telescoping, empty at d = s):
  ν_s1 ≥ ν_d1 − Σ_{q=d}^{s−1} E_(q−n) − 2Σ_q ε_q,  lower depths d − n, …, s − 1 − n (need d − n ≥ 1).
With 264's delayed bound A_m ≤ ((n+1)U + 1)·exp(mc) (A_i ≤ U for 1 ≤ i ≤ d, m ≤ s) and exp(jc) ≤ exp(sc):
  E_(q−n) ≤ ((n+1)U + 1)·exp(sc)·exp(−p^(1/4)/10).
Error: 2ε ≤ 1/(pb) follows from ε^N' ≤ p^(−q) if (2pb)^N' ≤ p^q (N' = 1000N); pb ≤ p^(a+2) for R ≤ p^a, so
(a + 3)N' ≤ q suffices with p ≥ 2. Then (s − d)/(pb) ≤ s/(pb) ≤ 1/(8p) by 8s ≤ b. 1/b per step would give s/b
≤ 1/8: not small. If also the exceptional loss per step ≤ 1/(pb), the total loss ≤ 2·(1/(8p)) = 1/(4p).
So I expect exactly: ν_s1 ≥ ν_d1 − 1/(4p), and that this says nothing about ν_d1 itself (ν_d1 = 0 allowed).

Record (C4.36 §7): ν_i1 ≥ ν_(i−1)1 − p^(O(1))e^(−p^(1/4)/10) − 2ε_(i−1), d < i ≤ s; with ν_d1 = 1 + O(d²/p) from §2,
ν_s1 ≥ 1 − o(1). The record's starting estimate A_i = O(N_*) (§6.2); the contribution assumes A_i ≤ pN_* instead.

## What would refute, what I will test, where I expect weakness

- Refute `detect`: a bad root with D_j < 1/10 (e.g. a different centre, the bin read at deadline 0, a strict
  threshold, denominator p − 1 for bin 0). Test on enumerated roots: R = 1 (one bin: δ = −1/p always, bad iff
  p ≤ 10; p = 10 gives exact equality), roots with two bad bins, an upper deviation alone.
- Refute the mass bound: E_j·e^(t/10) > ν_jV_j(t) at some rational t (would need a failure of the pathwise inequality).
- Refute `total_eq`: original mass at width m differing from ν_j1, or depending on the inverse representative.
- Weak places I expect: the bin's deadline must be a live s ≥ j (j ≤ s at the top lower depth s − 1 − n: fine);
  t_j ≥ p^(1/4) needs K ≥ 0; the lower depth d − n ≥ 1 (A_0 = 0 convention of 264 must not be used for a real
  depth); the substitution "pR in place of R" in 264's `enough`; the width hypotheses of `variable_step`
  (short width ≥ 2n + 7) at q = d; the arithmetic e^(p^(1/4)/10) against p²N_*·e^(sc)·pb, where sc ≤ K(L_* + 2)/8
  and K ≤ log p/100; whether `A_i ≤ pN_*` and `max(1, C) ≤ K ≤ log p/100` can hold together (log p ≥ 100·C, of
  order 10^777).
