# PR 28 (`long-prefix`), referee B: foundations and first reading (before the proofs)

Written 2026-12-15 from ~05:00 UTC (`date -u` 05:00:05), after reading only the two statements.

## 0. Foundations (ours)

**C6/PROOF.md (written, θ = 0.635).** b ≥ B (ineffective-size but effective), b mod 5 ≠ 1. n = x·b^s + a.
Mechanism: (i) low part a ≡ −1 (mod b) built by the deterministic greedy of Lemma 2.2: at depth k the two new
digits are A = c₂ − 2d, B = c₃ + 3d (mod b), and at most (g₂ + g₃)·2k + g₅ ≤ 10k + 5 of the b digits d are
excluded; so the greedy lives only for k < ~b/10, and s ≈ σ*·b, σ* = 0.0995 (≈ L/2): 2s ≈ 0.2b distinct low
letters. (ii) the high part x ranges over an interval of X = b^{T₀}, T₀ ≈ L − s ≥ b/11, and Weyl/van der Corput
sums in x with exact rational leading coefficients (denominators from b-adic valuations) give joint
equidistribution of ≤ 4 digits at all "good" positions (all but o(b) + 15δT₀), for a low part a avoiding finitely
many resonances. (iii) order-4 Bonferroni: E D ≥ 2s + (b − 2s)·P₄(γ), γ ≈ 1 − 2σ, → 0.63798.

**Lean `Edge.theta_I` (PUSH24/E/edge/Edge/Theta.lean l.331).** For b ≥ 2^100, b % 5 ≠ 1: ∃ n ∈ Niceness.I b
with 6405·b ≤ 10000·distinctLetters b n. Same mechanism with s = ssT ≈ (L − 1)/2 (s + T = L − 1), λ, κ =
O(log b) margins, the low block giving y = 2(s − λ)/b ≥ 0.19999 distinct letters and a middle set of G ≥ 0.79999b
positions jointly equidistributed to order j = 10, missing-probability π ≤ e^{−G}; numericsT:
0.6405 ≤ y + (1 − y)(1 − e^{−G} − η). **Where 0.6405 comes from:** y → 1/5, G → 4/5:
1/5 + (4/5)(1 − e^{−4/5}) = 1 − (4/5)e^{−4/5} = 0.640537. The constraint y ≤ 1/5 is s ≤ T (the free high part
must be at least as long as the controlled low part for the x-sums), not the greedy (Lemma 2.2 alone allows
s ≈ b/10 ≈ L/2 too).

**W1 (PUSH24/III/NOTES.md §4).** b ≥ 16, b mod 5 ≠ 1, s ≤ b/10: ≥ b^{−1}∏_{1≤j<s}(1 − (10j + 5)/b)·|A_b|(1 − o(1))
≥ e^{−0.1b − O(log b)}|A_b| roots in A_b have low s digits of n², n³ pairwise distinct. Mechanism: Lemma 2.2 tree +
CRT with mod b − 1. Limited to s ≤ b/10 by the 10k + 5 worst case.

**Independent model.** 2s letters uniform independent in Z/b: P(all distinct) = ∏_{i<2s}(1 − i/b)
= exp(b∫₀^{2s/b} ln(1 − x)dx + O(log b)), with ∫₀^c ln(1 − x)dx = −(1 − c)ln(1 − c) − c. A collision-free tree of
depth s therefore has, in the model, b^s·exp(b·I(2s/b)) nodes; for s/b → α: I(2α). At α = 1/5 (s/L → 1):
I(2/5) = −(0.4 + 0.6 ln 0.6) = −0.0935046 (recomputed: −0.09350462574). "Matching the independent model in the
exponential rate from below" must mean: #tree ≥ b^s·exp(b(I(2s/b) − o(1))), o(1) → 0 as b → ∞, uniformly for
s/b in compact subsets of (0, 1/2). With 2s = 0.4b distinct low letters and the remaining 0.6b positions
independent uniform, the expected count of distinct letters is 0.4b + 0.6b(1 − e^{−0.6}) = (1 − 0.6e^{−0.6})b
= 0.6707130183·b. The claimed constants 0.093505 and 0.670713 are on the right (strict) side of these by
4.7·10⁻⁷ and 1.8·10⁻⁸: fine only as "any c > c*, θ < θ*".

**What the new theorem must add.** (a) A greedy/tree beyond k ≈ b/10 (Lemma 2.2's worst case 10k + 5 must be
replaced by the typical u²b, u = 1 − 2k/b, which needs the unused set to be equidistributed along the lines
3A + 2B = I, including when 2 | b or 3 | b, where A or B ranges over a coset of a subgroup). (b) Equidistribution
of the remaining ≈ 0.6b digits when the free part x has only T = o(b) digits, so s ≫ T: C6's/Edge's constraint
s ≤ T must be removed; the only available averaging is then over the low parts a themselves (a sparse set of
density e^{−0.0935b}) or a superexponentially small exceptional set of a's.

## 1. The statements in my words

**GREEDY (G).** For every α ∈ (0, 1/2) and every sequence s = s(b) with s/b → α:
#{a ∈ [0, b^s) : the 2s digits digit_i(a²), digit_i(a³), 0 ≤ i < s, are pairwise distinct}
≥ b^s·exp(b(I(2α) − o(1))) as b → ∞ (all b, no residue condition on b).

**PROOF (Theorem).** θ* = 1 − (3/5)e^{−3/5}, c* = 2/5 + (3/5)ln(3/5). ∀θ < θ*, ∀c > c*, ∃B, ∀b ≥ B with b mod 5 ≠ 1,
∀r mod b − 1: #{n ∈ I_b : n ≡ r, D(n) ≥ θb, low s digits of n², n³ are 2s distinct} ≥ e^{−cb}·#{n ∈ I_b : n ≡ r},
with s = L − 1 − ⌈b/√log b⌉.

## 2. Refutation / tests

- (G) false if the tree is exponentially smaller than the model at some α < 1/2, e.g. a systematic deficit for
  6 | b (A on a coset of 2Z/b, B on a coset of 3Z/b) or a carry structure forcing collisions. Exact test: count the
  tree for b ≤ ~40 to depth L (and further), restricted to a ≡ −1 mod b and unrestricted, against ∏(1 − i/b);
  look at the per-level ratio (children per node)/(b·u²) and at its dependence on b mod 6.
- Theorem: not testable at small b (asymptotic, no threshold). Testable pieces: the block [HP, (H+1)P) ⊂ I_b
  claim; residue classes mod b − 1 being hit uniformly by the tree's completions; D(n) distribution over x for a
  tree a at moderate b (sampling).

## 3. Where I expect weakness

- GREEDY: the counting step (a random greedy gives one path; a count needs a subtree with uniformly many children
  or E[∏ deg] under uniform descent); the lookahead "typical next line" for order-2/3 characters when 6 | b;
  uniformity of o(1) in the depth; whether errors accumulated over Θ(b) steps stay o(b) in the exponent.
- PROOF: equidistribution of ~0.6b high digits with only T = o(b) free digits; exceptional set of a must be
  < e^{−Cb} of all a (to be missed by a tree of density e^{−0.0935b}), proved uniformly; joint (order-j)
  equidistribution needed for Bonferroni with j growing or fixed; digits at positions in [s, s + T] and near the
  top; uniformity over the residue class r mod b − 1 (the a-tree and x interact with r through n mod b − 1).
