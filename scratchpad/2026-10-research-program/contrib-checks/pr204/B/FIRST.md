# PR 204, referee B: first notes, written before reading the contribution (2026-12-27 17:15 UTC)

## The statement as I understand it (claimed, from the assignment only)

For every prime p ≥ p₀ (p₀ absolute, not given) and every integer R with gcd(R, p) = 1 and p⁶ ≤ R ≤ p⁷, put b = pR,
L = ⌊(b+3)/5⌋, s = ⌊L/2⌋. Then #{η mod p^s : p ∤ η, the s low base-b digits of y² and of y³ (y = R^s·η) are 2s
pairwise distinct nonzero digits} ≥ p^(s−1)/(2·9^s). Since R^s | y, 2s ≥ s, Lemma D applies to both words (y² ≡ 0
mod R^(2s), y³ mod R^(3s)), so the 2s digits depend only on η mod p^s: the count is well defined.

Refutation would be: some (p, R) in range, p arbitrarily large, with fewer good classes. Not testable directly:
s ≈ pR/10 ≥ p⁷/10 levels; for p ≤ 9 the bound is < 1 (vacuous). Small computations can refute an explicit
intermediate lemma (a stated inequality with stated constants, claimed for all p or all levels), never the asymptotic
statement itself; they can show a mechanism is or is not the operative one.

## The tree of lifts (my own derivation from Lemma D, P = p, Q = R)

For level k (0 ≤ k < s): f_k = m_k/p^(k+1), m_k = R^(−(k+1))y² mod p^(k+1). Digit k of y² is ⌊b·f_k⌋ = c_k + R·a_k
with a_k = ⌊p f_k⌋ ∈ [0, p) and c_k = ⌊R·{p f_k}⌋ ∈ [0, R). Same for y³ with f′_k, c′_k, a′_k.
- Frozen: {p f_k} = (m_k mod p^k)/p^k depends only on η mod p^k, so the OFFSET CLASS (the residue c_k of the digit mod
  R) of both new digits is fixed by the parent node.
- Free: writing η = η₀ + t·p^k (t ∈ [0, p)), f_k moves by t·2η₀R^(2s)R^(−(k+1))/p (mod 1) [k ≥ 1; the t² term is
  divisible by p^(2k) ≥ p^(k+1)], so a_k = a_k(0) + t·g (mod p), g = 2η₀R^(2s−k−1) mod p ≠ 0 (p ∤ 2η₀R); for the
  cube g′ = 3η₀²R^(3s−k−1). Each word's new digit runs bijectively over its offset class {c + R·a : a ∈ [0, p)}.
- The child's next offsets: {p f_{k+1}} = {R̄·f_k} with R̄ ≡ R^(−1) mod p^(k+1), so as t runs, (c_{k+1}, c′_{k+1})
  run along a line: {p f_{k+1}}(t) = x₀ + t·g·R̄₁/p (mod 1) up to the frozen part: the p children's next offsets are
  p points of a coset of (1/p)ℤ in [0, 1), spacing ≈ R/p ≥ p⁵ in the digit scale, and the square and cube offsets move
  together along one line with slopes in ratio 2 : 3η₀ (mod p).
- Bad choices at level k: a_k(t) ∈ U(c_k) (digits already used in class c_k, both words), a′_k(t) ∈ U(c′_k), the two
  new digits equal (only if c_k = c′_k; then one t at most, slopes differ unless 2 ≡ 3η₀ (mod p)), digit 0 (class 0,
  one t). So available(t) ≥ p − |U(c_k)| − |U(c′_k)| − 2. Level 0: c₀ = 0 for both, choices η mod p with η ∉ {0, 1}
  (digits Rη²·R̄…; coincide iff p | y²(y−1)) and the zero digit.

## Random-model count

2s distinct nonzero digits among b: ∏_{i=1..2s}(1 − i/b) ≈ exp(b∫₀^{0.2} ln(1−u) du) = exp(−0.0215 b) ≈ exp(−0.215 s)
(2s/b ≈ 1/5). Classes prime to p: (p−1)p^(s−1). Model count ≈ p^s·e^(−0.215 s) = (0.81 p)^s, far above the claim
p^(s−1)/(2·9^s) ≈ (p/9)^s. So the claim gives away a factor ≈ 7.3^s: plausible in shape. Structure check: per level the
model keeps (1 − 2k/b)² ≥ 0.64 of the p choices; the claim needs ≥ p/9 on average: consistent with p choices per level
and two digits per level, IF no offset class fills up.

## Why ≥ p/3 per level, and what could go wrong (half page)

Used digits after level k: 2k, spread over R offset classes; on average 2k/R ≤ 2s/R ≈ p/5 per class. If the offsets
(c_j, c′_j) along a path behaved like independent uniform draws in [0, R), a class's load would be ≈ Poisson(p/5);
P(load ≥ p/3) ≈ exp(−p·((1/3)ln(5/3) − 1/3 + 1/5)) = exp(−0.0369 p); P(load ≥ 2p/3) ≈ exp(−0.336 p). A level is bad when
one of its two offset classes is overloaded. Over s ≈ p⁸/10 levels the expected number of bad levels on a path is
≈ s·2·P(overload) ≈ p⁸·e^(−0.037p)/5 for the p/3 threshold — that tends to 0 only for p ≳ 800, and the union over
levels is the whole game: an O(1/p) or O(p^(−1/2)) per-level error (typical for a Fourier step over p children) summed
over s ≈ p⁸ levels is p⁷ or p^7.5, not small. A proof must either make the per-level exceptional mass e^(−cp) (so
that p⁸e^(−cp) → 0: needs large deviations, not variance), or charge lost mass multiplicatively ((1 − ε)^s, which with
ε = 1/p gives e^(−p⁷), fine against 9^(−s) only if ε ≤ some constant: e.g. a factor 1/3 per level is affordable!).
Indeed the slack is large: the claim keeps only (p/9)^s, so a proof may lose a constant FRACTION of mass per level; that
is how I would expect it to work (keep ≥ 1/3 of choices on ≥ 1/3 of the mass…). What could go wrong: (1) the offsets are
deterministic functions of η mod p^k, not random; the measure on surviving paths is a weighted measure supported on an
exponentially thin set, and equidistribution of the next offset pair under it needs a Fourier bound on a LINE of p
points (one free parameter t for two offsets: (c_{k+1}, c′_{k+1}) are correlated); (2) a class filled by a long
stretch of levels whose offsets stay near one class (the map {p f} ↦ {R̄ f}, multiplication by R̄, could have short
orbits for special R, e.g. R ≡ ±1 mod p^j, or R with small multiplicative order — R near p⁶ is only a size condition);
(3) R even or divisible by 5 (needed later for TZ3) changes nothing in the p-adic structure but the zero digit;
(4) the "delayed charge": a class's load is not known when its earlier digits are placed, so the potential must be on
loads, and its exponential moment requires the offset distribution to be near uniform on R classes, with error
controlled relative to 1/R (not 1/p): the p children give only p points per level, spaced R/p, so the next offset is
NOT near uniform over R classes from one node — only over many levels. That last point is where I expect the weakest
step: a per-node law with p atoms cannot be uniform on R ≥ p⁶ classes.
