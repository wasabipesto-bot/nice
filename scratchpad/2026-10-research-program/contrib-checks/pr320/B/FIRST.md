# PR 320 (clean-redraw), referee B: FIRST.md

Written before reading any proof body of `contrib/lumen/clean-redraw/` (statements and definitions only:
`delta`, `functional` header, `decode`, `clean`, `cost`, and the statements of `decode_test`, `corner`, `atom`,
`separate`, `transfer`, `redraw`, `paired`), from TRANSFER.md §§1-4, the entry C4.37 and the printed
definitions of the recorded inputs (`Bins.Sep`, `Sep.transfer`, `ok`, `apart`, `allowed`, `signs`; `address`,
`combine`, `Idx`, `nodes`, `point`, `child`, `residual`, `differenceTest`, `UnitTest`, `Flat`, `InSquare`,
`torus`, `curve`, `window`, `sample`, `empirical`; `Shift.digits`, `Shift.bounded`, `W`), and the statement
`Replacement.paired` of 318 (taken as given).

## 1. What §4 of the record does between display (5) and the recursion

- Indicator: A_i's event at depth i, i.e. the 2i letters (first i fractional digits of t² and of t³) jointly
  distinct and all in Z. Split at m = ⌊ci⌋, r = i − m: the PREFIX word x = the first r digit pairs (read off
  ⌊R_* t²⌋, ⌊R_* t³⌋ with R_* = b^r: n = 2r letters), the FINE word y = the next m pairs (read off the cell
  of side b^(−m) containing z(t) = R_*P(t) mod 1: l = 2m letters). The clean indicator is
  C(x, y) = [x injective, in Z][y injective, in Z][no letter of x equals a letter of y]. Alphabet: the b digits;
  forbidden set F = [0, b) \ Z; the SAME Z (hence the same F) in both words and in both terms.
- Signs: independent fair signs on the b letters; G = [x internally repetition-free in Z]·[all signs of x +]
  (a function of the first r digits: a legal G of (5)); φ = [y repetition-free in Z]·[all signs of y −]
  (constant on the half-open squares of side b^(−m), bounded by one: a legal φ of (5)). Then
  4^i · E_σ[G_σ(x) φ_σ(y)] = C(x, y) exactly ("a shared letter cannot receive both signs").
- Redraw: "refreshing the final pair independently uniformly by Π": the last fine pair (the m-th fine digit of
  each coordinate = the i-th digit of t², t³) is replaced by a uniform pair of [0, b)², the prefix and the
  first m − 1 fine pairs are KEPT. The identity holds after the refresh because Π is linear and acts on φ only.
- Step obtained: |E_t C(x, y) − E_t Π_y C(x, y)| ≤ 4^i · max over the sign terms of |E_t G f| ≪ 4^i b^(−γi/2),
  by (5) applied once per colouring (the average of the bounds). Then E_t Π C = (z_* − 2i + 2)(z_* − 2i + 1)/b²
  · A_(i−1) (extension count; not part of 320). COST at this step: the factor 4^i = 2^(n+l). Then dividing by
  p_i ≥ 4^(−i) (needs z_* ≥ 3b/4 and 2i ≤ b/5: each factor (z_* − k)/b ≥ 3/4 − 1/5 > 1/2) gives 16^i b^(−γi/2),
  summable over i ≥ T only when b^(γ/2) > 16, i.e. b > 16^(2/γ) > 16^1000 ≈ 10^1204. Affordable in the record's
  OWN terms ("b sufficiently large", constants depending on c, γ); at no reachable size.

## 2. What a finite statement of this step must say

Same sample (the grid t_j = (j + ξ)/N in [1/2, 3/4), `empirical`), same prefix decoder p of the floor pair
⌊R t²⌋, ⌊R t³⌋ in both terms, the fine word decoded by ONE q from the cell address ⌊b^m z⌋ in the first term and
from the b² child corners of the parent ⌊b^(m−1) z⌋ in the second term, with equal weights b^(−2), and the SAME
kernel C_F (same F, same alphabet) in both terms. Bound |E_t [C(p, q(z)) − b^(−2) Σ_a C(p, q(child_a))]| ≤
2^(n+l) × (the bound of (5) as proved), under the record's hypotheses. `delta` as printed has all of this
(K applied in both terms; torus = fract so InSquare always holds; u uses natural m − 1, so m ≥ 1 is needed).

## 3. The sign identity (own derivation)

For words x ∈ D^n, y ∈ D^l and σ ∈ {+, −}^D put G_σ(x) = [ok_F x]·Π_j [σ(x_j) = +],
Φ_σ(y) = [ok_F y]·Π_k [σ(y_k) = −]. Average over all 2^|D| colourings (a fair binary tree of depth |D|):
E_σ G_σ(x)Φ_σ(y) = [ok x][ok y]·Pr(every letter of x is +, every letter of y is −). If a letter occurs in both,
the probability is 0. Otherwise the letters of x ∪ y are distinct (ok = injective and allowed) and there are
exactly n + l of them, each with its own fair sign: probability 2^(−(n+l)). Hence
C_F(x, y) = 2^(n+l) · E_σ G_σ(x) Φ_σ(y): 2^|D| terms, normalisation 2^(n+l), each term a product of a real
function of x alone and one of y alone, both bounded by one. The colouring must be COMMON: with independent
σ (for x) and τ (for y), E_σ E_τ G_σ Φ_τ = 2^(−n)·2^(−l)[ok x][ok y], which ignores apartness: 2^(n+l)·that
is [ok x][ok y] ≠ C_F whenever an allowed injective x and y share a letter. Without the injectivity factors the
probability is 2^(−#distinct letters), not 2^(−(n+l)), so the factors [ok] must be inside G, Φ (or the tree must
weight multiplicities, as `Bins.signs` does with pass(k) = 2/2^k). Then for ANY real-linear T: if
|T(g⊗f)| ≤ ε for all real |g|, |f| ≤ 1, then |T(C_F)| ≤ 2^(n+l)·ε (triangle inequality over the average).

## 4. Hypotheses without which the step must fail (examples to compute)

- Different forbidden sets in the two terms: n = 0, l = 1, q constant = letter d₀, F₁ = ∅ in the observed term,
  F₂ = {d₀} in the refreshed term: the difference is 1 for every sample, while any bound tending to 0 says
  otherwise. (Not of the form T(K) for one K.)
- A functional that is not linear in the kernel: T(K) = K(x₀,y₀)K(x₁,y₁) − K(x₀,y₁)K(x₁,y₀) vanishes on every
  product g⊗f (ε = 0) but equals 1 on C_F with x₀,y₀ apart, x₁,y₁ apart, x₀,y₁ and x₁,y₀ sharing a letter.
- A fine decoder not constant on the small squares (reads digit m + 1): with F = {0}, l = 1, y = digit m + 1
  of z₁, the child corners all have digit m + 1 equal to 0, so the refreshed term is 0 and the observed term is
  the share of sample points with digit m + 1 ≠ 0, about 1 − 1/b: no decay. In Lean this is excluded by the
  type (q is applied to `address (b^m) z` only), which is the right form.

## 5. Degenerate cases

n = 0 or l = 0 (empty word: ok and apart vacuous, C_F = [ok of the other word]); n = l = 0: C_F = 1, and then
delta = 1 − b²/b² = 0 exactly (empirical of the constant 0; empty window: empirical 0). One-letter alphabet:
C_F = 0 once n + l ≥ 2. F empty: C_F = injective and apart. F = D: C_F = [n = l = 0]. m = 1: the parent index
is address(1) = (0, 0), children a ∈ [0, b)²: fine. m = 0: natural subtraction gives parent address(1) again,
children [0, b)² of the WHOLE square while the observed word reads address(1) = (0, 0): not the parent/child
relation; `corner`/`atom` need m > 0, and `redraw` has m = splitIndex ≥ 1 by `split_gap`. b = 2 allowed by the
generic lemmas. Trivial bound: C_F ∈ {0, 1}, both terms are means of values in [0, 1], so |delta| ≤ 1
(sharper than the 2 named in the assignment).

## 6. Where I expect weakness

Not in the algebra (it is exact). In (a) the size: 4^i·C₀·b^(−γi/2) < 1 needs b^(γ/2) > 4 roughly, with
γ < 1/500, so b > 4^1000 ≈ 10^602; at b = 500,010, i = 50,001 the bound is ~10^29822: no content at any
reachable size. (b) Whether `atom` matches the test of 318 exactly (U = g∘p with `bounded` at realized pairs,
φ = decode, UnitTest and Flat (b^m), the corners of `child` at m ≥ 1). (c) The extension count and the passage
to (1) are NOT in this pull request.
