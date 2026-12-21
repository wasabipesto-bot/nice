# PR 150 (alphabet-entropy), referee B: statement before reading the proof

Read so far: NOTES.md lines 1-40 (the two claims), PUSH24/III/NOTES.md §1, §3, §4, DAN12 README conj 3.

## Claim 1 (deterministic count)

For b ≥ 1, S ⊆ Z/b, ŝ(j) = (1/b) Σ_{a∈S} e(−aj/b), A(S) = Σ_{j=0}^{b−1} |ŝ(j)|.
𝒮_b = {S : A(S) ≤ √b/100}; 𝒯_b = {T ⊆ Z/b : ∃ S ∈ 𝒮_b with |T Δ S| ≤ b/200}.
Claim: |𝒯_b| ≤ exp(0.213 b) (to be read: for every b? or for b ≥ b₀? — check), sizes of S, T unrestricted.
General form: if A(S) ≤ ε₁(b)√b and distance ≤ ε₂(b) b with ε₁, ε₂ → 0, then |𝒯_b| = exp(o(b)), uniformly.

Facts I know before the proof:
- Fourier inversion: 1_S(a) = Σ_j ŝ(j) e(aj/b), so A(S) ≥ 1 for S ≠ ∅; A(∅) = 0. Hence for b < 10⁴,
  𝒮_b = {∅} and 𝒯_b = sets of size ≤ b/200: the literal claim is trivial at every testable b. Small-b tests
  must use a scaled threshold c√b (and scaled distance), comparing with the proof's bound as a function of c.
- Cauchy–Schwarz + Parseval: A(S) ≤ √b·(|S|/b)^{1/2} = √|S|. So every S with |S| ≤ b/10⁴ is in 𝒮_b;
  A(Z/b \ S) = A(S) + 1 − 2|S|/b, so complements of those too. Lower bound for |𝒯_b|:
  ≈ C(b, ~0.0051 b) = exp(≈0.032 b). So the truth lies in [exp(0.03b), ...]; 0.213 must be an upper bound.
- Translation, dilation by units, complement preserve A (up to the +1−2δ term): structured families
  (intervals: A ≍ log b; APs; unions of k intervals: A ≲ k log b) are only polynomially / e^{o(b)} many.

What would refute it: a family of more than exp(0.213b) sets with A ≤ √b/100 (or their b/200-neighbourhood).
Random sets have A ≈ 0.886·√(δ(1−δ))·√b, so density δ ≲ 1.3·10⁻⁴ for random sets: entropy H(1.3e-4) ≈ 0.0013;
any refutation would need a large structured-but-numerous class (e.g. sets that are unions of many
subgroup cosets in composite b, or sparse sets plus structure). Expected weakest point: the covering argument
(Maurey/empirical approximation of ŝ by k terms, k ~ (A/√b)²·b/ε) — the count of approximants must be
exp(O(b)) with explicit constant, which needs a careful entropy (not b^k) count; check constants and whether
the rounding (ℓ² error → Hamming error) is done right; check every b or only large b.

## Claim 2 (uniform-word model)

w_1..w_b iid uniform on Z/b; L = ⌊(b+3)/5⌋; X = b−L exterior letters, M = L middle letters.
E = {X pairwise distinct} ∩ {∃ T ∈ 𝒯_b : M ⊆ T, T ∩ X = ∅}. Claim P(E) ≤ exp(−0.882 b + o(b)).
Expected route: union bound over T: Σ_{T∈𝒯} P(X distinct, X∩T=∅)·(|T|/b)^L; with |T| = t ≤ L,
P = (b−t)_{(b−L)} b^{−(b−L)} (t/b)^L. My first estimate (Stirling, λ = 1/5, τ = t/b):
g(τ) = (1−τ)ln(1−τ) − (λ−τ)ln(λ−τ) − (1−λ) + λ ln τ, max ≈ −1.12 at τ ≈ 0.093 (to be recomputed);
with count min(C(b,t), e^{0.213b}) the exponent would be about −0.91. Check how −0.882 arises and whether
the count should be min(C(b,t), …) (it should be). Small exact tests: exhaustive model probability at
b ≤ ~10 with a scaled threshold.

Expected weakest: whether the union bound uses the count for each size correctly; the o(b) terms.
