# PR 22 (`run-deficit`), referee B: foundations and first reading (written before reading the proof beyond its statement)

Started 05:00 UTC 2026-12-15 (`date -u`). Read so far: the statement block (lines 1–25 of PROOF.md), the earlier texts
`bounded-runs/PROOF.md`, `run-growth/PROOF.md`, `c12-density/PROOF.md` §§1–3, the three reports each of pr14, pr16
and the verdict lines of pr12.

## Foundations: what each earlier result proves

**F1. bounded-runs (C12.20, pr14 A/B/C: PROVED AS STATED).** For each k ≥ 1 there exist ε, δ > 0, B (not effective)
with: b ≥ B, n of length exactly L = ⌈b/5⌉, C_k(n) ≥ (1 − ε)L ⇒ D_b(n) ≤ (1 − δ)b. Outside digits arbitrary
(prefix, suffix, between runs). Method: compactness (sequence with L − C_k = o(m), D/b → 1); clusters of width o(m);
cube gaps split into linear (q bounded), bounded gcd, background (g, q → ∞); background enters only through its
marginal (uniform in the label coordinate); endgame (8) by IVT. D enters only through excess E and missing M,
both o(m). No constants; no rate.

**F2. run-growth (C12.21, pr16 A/B/C: PROVED, WITH THE GAPS FILLED).** b ≥ 2, n nice (each label exactly once),
exactly k runs ⇒ m < 10^(10^(30K³)), K = k + 1. Method: explicit; scales H_j = 10^(4(z+1)·10^(4j)) depend on b via
z = ⌊log log m⌋ (needed to absorb W(J) ≤ 100 L₀², L₀ = 10 + log₂ b); pigeonhole on 5K³ + 1 scales against ≤ 5K³
entries (run lengths, interval lengths, g and q of every cube interval); A = cube blocks with g ≤ H, B = g, q ≥ H^10000;
**exactness used**: AC = A exactly, E (deleted positions) tiny, linear blocks injective by distinctness; (10) bounds
B̂ only at short-lift frequencies (needs g, q ≥ H^10000); projection P² ≈ cP; chain rule. Referee C: true entry count
≈ K³/2, constant could be 2–11.

**F3. c12-density §§2–3 (pr12, three times PROVED AS STATED).** Linear lemma: ‖Â‖_{ℓ^{1.01}} ≤ 2·10⁶ for every
truncated linear block (uniform in b). Forcing via Hölder. Frequency lemma (2)–(3): for an unsplit cube block with
g ≤ G, |Ĉ(h)| ≥ 1/A, G, A ≤ m^{1/12}: a lift z = p/r with r ≤ 16GA², |z| ≤ 8A, 0 < |2pX|_m ≤ 32GA³; with qX ≡ τ,
q, |τ| ≤ K, 300KGA³ < m: |z|²|Ĉ(h)| ≤ 4K. Needs m ≥ 10^12000-type conditions (200 L₀ < m^{1/60}).

## The new statement in my words

K = k + 1, R = C(K+2, 3), T = 10^(10K), Z = T^(10000^R). For every k ≥ 1, every b ≥ Z + 1, every n with exactly
L = ⌈b/5⌉ base-b digits: if at least (1 − 1/Z)L positions of n are covered by ≤ k disjoint constant intervals (other
digits arbitrary), then D_b(n) ≤ (1 − 1/Z)b, i.e. at least ⌈b/Z⌉ labels are missing (at b ≤ 2Z: at least 2).
Corollary: nice with ≤ k runs ⇒ b − 1 < Z; log₁₀log₁₀Z = 4R + log₁₀(10K) ≤ (9/4)K³ (equality case K = 2 of
19K² − 24K − 28 ≥ 0: tight at K = 2, I will recheck).

## What the new theorem must add to F1–F3

1. Explicit ε with arbitrary outside digits: up to L/Z arbitrary positions, so the number of digit changes is not
   bounded by K. Junctions must be clusters of width ≤ ~L/Z, the error bound Σ|Z_e| must not use K terms, the anchor
   must be found with an arbitrary prefix of length ≤ L/Z plus short runs.
2. Non-exact distinctness: excess and missing up to ~b/Z + O(1). AC = A becomes approximate; injectivity of linear
   blocks needs truncation; every Fourier threshold must stay far above 1/Z at every scale used.
3. Scales independent of b (T fixed, Z fixed): W(J) ≤ 100L₀² cannot be absorbed; needs F3's uniform ℓ^{p*} bound and
   a Hölder replacement of every W-bound in the projection step.
4. Only R + 1 scale levels: one test per cube interval. Run lengths, square lengths, and the pair (g, q) per cube
   interval must be handled without their own test. Where is a g between H and H^10000 (or q there) handled?
   That is the "uniform estimate on B" (§4), which must bound B̂ at short-lift frequencies with no gap in g or q.
5. b ≥ Z + 1 instead of m ≥ (huge function of b): all F3 conditions (G, A ≤ m^{1/12}, 200L₀ < m^{1/60}) must hold
   at m ≥ Z.

## What would refute it; testable cases

Refutation: a word of length ⌈b/5⌉, b > Z, with the coverage and D > (1 − 1/Z)b: not testable. Testable: the cluster
model with many prefix changes; top-gap X = x^p; the counts of cube clusters (≤ R?) and gaps; the scale ledger at
k = 1, 2, 3 exactly (exponents of T, of 10); corollary arithmetic; any explicit inequality chain; Fejér/Hölder
constants; small instances of lemmas on Z/b.

## Where I expect it to be weakest

(a) Anchor without a run-length scale test (prefix vs anchor length). (b) Intermediate g or q with one test per
interval: the §4 uniform B-estimate. (c) Collision budget: excess b/Z against densities H^{-a}. (d) Hölder
replacement of W(P) ≤ 2W(C) and of the convolution bounds in (14) when only ℓ^{p*} norms are uniform:
W(P) may grow with |S| ≤ η^{-2}, fine, but W(C) involves all linear blocks. (e) Cluster count R vs actual number
of cube gaps (R cluster sums produce up to R − 1 + 2 gaps, ending pieces at 0 and 3L).
