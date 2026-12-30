# FIRST.md, referee B of pull request 270 (written 2026-12-30, before reading the contributed proofs)

Sources read so far: C4.36 §1, §2 (measure, "Initial depths, written proof") and §7 of
`contrib/lumen/offset-words/NOTES.md`; EXPERIMENTS.md C4.36, C4.67, C4.68; the statement part (lines 1-56) of
`contrib/lumen/initial-mass/NOTES.md`; the definition line of `Tail.total` (`nu p R i (v i) a₀ (fun _ => 1)`).

## The measure ν_i (from the record)

- p prime, R ≥ 1 with gcd(p, R) = 1, b = pR. Depth i ≥ 1. Roots y mod p^i with y ≡ 2 mod p: y = 2 + p·a,
  a ∈ [0, p^(i−1)), p^(i−1) of them, each with probability 1/p^(i−1) (denominator p^(i−1), also at i = 1: one root).
- Words, k = 2, 3: V_(k,i) = R^i·((v_i·y^k) mod p^i) ∈ [0, b^i), with v_i any integer with R^i·v_i ≡ 1 mod p^i
  (only v_i mod p^i matters, so V is independent of the representative). V_(k,i) ≡ 0 mod R^i, ≡ y^k mod p^i.
- Letters: the i base-b digits of V_(2,i), then the i digits of V_(3,i), units first, zeros read: 2i letters.
- Bins: offset c = digit mod R; bin c has p letters; zero deleted, m_0 = p − 1, m_c = p (c ≠ 0).
- Retained (legal and under the cap): the 2i letters pairwise distinct, nonzero, and k_c ≤ ⌊p/2⌋ for every c.
- Weight ∏_c F_c(k_c), F_c(k) = p^k/(m_c)_k for k ≤ ⌊p/2⌋, 0 above. ν_i1 = p^(−(i−1))·Σ_a weight(retained path).
  The weight depends only on the bin counts, so the order of the letters does not change ν_i1; it matters only for
  a sequential (killed) reading, where a killed path has weight 0 either way.
- Mass at depth 1: two letters 4R·v_1-type multiples of R in bin 0 (digits R·(v_1·4 mod p), R·(v_1·8 mod p)),
  distinct and nonzero for p > 3 (4 ≢ 8, both ≢ 0); weight p²/((p−1)(p−2)) > 1 (C4.36 referee note).

## Lifts (my derivation)

y' = y + p^l·t, t ∈ [0, p), depth l → l + 1 (l ≥ 1).
- Old digits: V_(k,l+1) mod b^l is ≡ 0 mod R^l and ≡ y^k mod p^l, hence equals V_(k,l) (CRT, 0 ≤ both < b^l):
  all 2l old letters agree on every lift, for every representative v_l, v_(l+1).
- New digit D_k = ⌊V_(k,l+1)/b^l⌋. With W = (v_(l+1)·y'^k) mod p^(l+1) = W_0 + p^l·w (W_0 < p^l):
  D_k = ⌊R·W_0/p^l⌋ + R·w. W_0 = (v_(l+1)·y^k) mod p^l does not depend on t, so the offset ⌊R·W_0/p^l⌋ < R is
  fixed; w ≡ w(0) + r·k·y^(k−1)·t mod p with r = v_(l+1) mod p = R^(−(l+1)) mod p. Slopes 4r (square), 12r (cube),
  difference 8r: all units for p > 3 (p = 5: 4, 2, 3 mod 5).
- Exclusions per legal parent: new square letter = 0 (one t at most, only if its offset is 0); = each of the 2l old
  letters (one t if same bin, none otherwise); the same for the cube letter; the two new letters equal (needs equal
  offsets; then 8r·t ≡ const, one t). Total ≤ 2(2l + 1) + 1 = 4l + 3, overlaps allowed, no independence.
  Expectation: R = 1 (one bin) is the extreme case; there many parents should attain 4l + 3; for R > 1 the letters
  spread over bins and few parents attain it. When 4l + 3 ≥ p the bound is vacuous.

## Expected bounds

- Illegal fraction (zero or repeat, cap ignored) at depth i: ≤ Σ_(l=1)^(i−1) (4l + 3)/p = (i − 1)(2i + 3)/p
  (illegality is hereditary because old letters are unchanged; each illegal parent charged one at most, each step
  adds ≤ (4l + 3)/p of the mass of legal parents). i = 1: 0.
- Cap: k_c ≤ 2i ≤ ⌊p/2⌋ when 4i ≤ p (2i ≤ p/2 and integer). Each factor p/(m_c − j) ≥ 1 (including bin 0:
  p/(p − 1 − j) ≥ 1). So on legal paths weight ≥ 1, ν_i1 ≥ 1 − (i − 1)(2i + 3)/p for 4i ≤ p.
- Upper: each factor ≤ p/(p − 2i) (j ≤ 2i − 1, bin 0 shifts by one), weight ≤ (1 − 2i/p)^(−2i) ≤ exp(8i²/p)
  for 2i/p ≤ 1/2. Record: (1 − (2d + 1)/p)^(−2d).
- First estimate, i ≤ d = ⌈p^(2/5)⌉: (i − 1)(2i + 3) = 2i² + i − 3 ≤ 3i² always; exp(x) ≤ 1 + e·x for x ∈ [0,1]
  with x = 8i²/p ≤ 8d²/p ≤ 1 (true for log p ≥ 160 by a wide margin). Record: ν_i1 = 1 + O(d²/p).
- Every depth: s ≥ d₀ through C4.68 (ν_s1 ≥ ν_(d₀)1 − 1/(4p)) and the first estimate at d₀; with d₀ ≤ 2p^(2/5)
  (true for large p), 3d₀²/p + 1/(4p) ≤ 12p^(−1/5) = 12·exp(−log p/5) ≤ 3/8. s < d₀ through `early` (4s ≤ p).

## Where I expect a formal statement to fall short

(1) The object: `failure`'s paths must be those of `Tail.total` (same root y = 2 + p·a, same v_i, same letter set,
zeros read, the denominator p^(i−1)); (2) the cap: `failures` is before the cap, so `early` needs 4i ≤ p and the
cap must really be inactive on legal paths; (3) the end statements: whether C4.68's `fixed`/`growing` hypotheses
(inverses at every index, a₀ a unit below p, d₀ ≤ s, 8s ≤ b, the coefficient row) are all supplied and whether
for s < d₀ the condition 4s ≤ p is derived; (4) whether the hypotheses can hold together (R = 1, v_i = 1,
s = ⌊p/8⌋, log p ≥ 100·coeff: beyond any computation, so `fixed`/`growing` can only be read, not evaluated).
Refutation would be: a root depth with illegal fraction above (i − 1)(2i + 3)/p, a legal parent with more than
4l + 3 illegal lifts, or an exact ν_i1 outside either side of `early` with 4i ≤ p.
