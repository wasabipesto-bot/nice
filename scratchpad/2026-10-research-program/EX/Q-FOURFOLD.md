# Q7: the four-fold window-average lemma for squares

*Refereed once (`EX/REFEREE-Q7.md`, scripts `EX/q7-ref/`) on 2026-12-23; repairs applied 2026-12-23 16:23 UTC. The
referee found Theorem W proved as stated and Corollary Q proved with two repairs (both applied, §4 Steps 4 and 6).
Not checked by the referee: the runs of `EX/q7/ol.c` (§2.1); Mauduit–Rivat 2009 and 2018 (not available in q1/ (downloaded papers or their text; not published));
the base-2 paper's §7 was read for structure only, not line by line; P4 (the flat bound) was re-tested numerically
only. Theorem W as a whole is vacuous at every computable size (its error terms drop below 1 only from L = 44, 36, 33
at b = 3, 5, 7), so all tests, the referee's and mine, are tests of its steps.*

Written 2026-12-23 16:03 UTC (header time; final edits at the time in the last section) by an agent of this program,
alone (assignment Q7). Folder `EX/q7/`, M4 folder `~/claude/exq-q7/`.
Labels: **[P]** proved here (complete proof below), **[V]** verified by computation (script, command, output file),
**[R]** read only, **[S]** a source's claim, unchecked, **[J]** my judgement.

## 0. Verdict

1. **The open lemma as stated is not proved, not refuted.** Exact computation at b = 5, 7, 11 (windows of 4 to 8
   digits) finds no growth: the largest ratio left side / E_(b^κ)(F) is 2.43 over all digit products tried
   (structured families at most 0.146; local search up to 2.43, reached only by F that became Fourier-concentrated;
   searches that end at well-spread F stay below 0.99). These sizes are far from the asymptotic regime [V, §2].
2. **Restricted-range version, proved [P] (Theorem W, §3).** Theorem W is not the open lemma but a restricted-range
   variant of it. It is stronger in F (every F : ℤ/b^w → ℂ with |F| ≤ 1, no digit-product hypothesis) and in n
   (arbitrary subintervals I(r, s), normalised by N′). It needs short windows (5ρ + 4σ + 5κ + 2θ + 5 ≤ L and
   4ρ + 5σ + 4κ + 3θ + 5 ≤ L, roughly ρ + σ + κ ≤ L/5), and its error is explicit: C_W·E_(b^κ)(F) + poly(L log b)·b^(−θ),
   C_W = O(L³·b·log²b). It gives the open lemma's own form (absolute C, c) only for ρ, σ, κ ≤ L/25 and b ≥ b₁ with
   b₁ absolute, with c = 1/25 − o(1). The right side (ℓ² mass of F̂ on intervals of length b^κ) is a sufficient
   control there [P]; anything more ("the natural control") is [J]. No quadratic-phase supremum is needed (§2.2).
   **Literature [J, the referee's judgement, which I share]:** Theorem W is the double van der Corput method of the
   cited papers along squares (Mauduit–Rivat; Drmota–Mauduit–Rivat) made explicit in the base, not new in substance;
   Corollary Q (verdict 4) is the first two-sided case in our record.
3. **Where it stops [P for the bookkeeping, J for "no other way"]:** the only step that costs b^C *per digit* is the
   off-diagonal part (quadratic frequency a ≠ 0): its Fourier ℓ¹ mass is up to b^(2w) (b^(1/2) per window digit,
   four times) against a quadratic Weyl saving b^(L − (5w+μ)/2). The same per-digit cost is in the published
   fixed-base proof. Everything else (carries, smoothing, the diagonal, both van der Corput steps) costs
   poly(L log b) in total. That this proof's bookkeeping stops at windows of about L/5 is [P]; that longer windows
   are out of reach of the method is [J].
4. **Implication [P] (Corollary Q, §4).** For every K > 0, ε ∈ (0, 1/5) and every **prime** b ≥ b₀(K, ε): the bound
   |E| ≤ e^(−Kb) holds for n uniform on an interval J ⊂ [b^(L−1), b^L) with b^L/|J| ≤ 2b^(2/3) (e.g. I_b) or on a
   class mod b − 1 inside J (hence on A_b), with flat factors e(c_i d_i(n²)²/b) on S and **arbitrary functions
   f_j with |f_j| ≤ 1 of the digit of n² at every position j < 2L outside S (both sides free)**, whenever S has at
   least (4K + o(1))·b/ln b positions in the strip [L + εL, L + L/5 − C_K b/ln b) (the strip may start at L − u,
   u = ⌈4Kb/ln b⌉ + 20). Only about (4K + o(1))b/ln b = o(L) flat positions are needed; this strip form is the
   content. As a consequence, Lemma Q₂ holds for prime b ≥ b₀(K, ε, τ) when τ > 4/5 − ε (every S of τL positions in
   the band meets the strip), with ln b₀ ≈ 64K/(τ − 4/5 + ε). Theorems A, B, B1, B2 of `Q-SQUARES.md` never allow
   free factors on both sides, so this reaches sets S they do not. For the strip form b₀ is of order
   exp(320K/(1 − 5ε)) at leading order.
5. **Not reached:** S lying in [1.2L, 2L − εL) with both sides free (the upper four fifths of the band). Cubes: the
   diagonal step of the proof uses the constant box defect (§5).

## 1. The statement under test (copied from `Q-SQUARES.md` §5, with every symbol defined)

Copied exactly:

> **Notation.** For w ≥ 1 and F : ℤ/b^w → ℂ, F̂(h) := b^(−w)Σ_(y mod b^w)F(y)e(−hy/b^w). A cyclic interval of length H in
> ℤ/b^w is {h₀, h₀ + 1, …, h₀ + H − 1} mod b^w.
>
> **Statement (open).** There are absolute constants C, c > 0 and a function ω(b) → ∞ such that the following holds.
> Take any prime b ≥ 3 and any L with b/6 ≤ L ≤ b/4. Take integers ρ, σ, κ ≥ 1 with σ ≤ L − 1 and
> L − ρ − κ ≥ ω(b)·b/ln b (so ρ may be as large as L − ω(b)·b/ln b − κ). Put μ = L − σ, λ = L + ρ + 1 + κ, w = λ − μ.
> Let F(y) = ∏_(i<w) g_i(d_i(y)) on ℤ/b^w with every |g_i| = 1, and X, Y, Z as in V3. Then
>
>     |Σ_(1≤r<b^ρ) Σ_(1≤|s|<b^σ) (1 − r/b^ρ)(1 − |s|/b^σ) E_(n∈[b^(L−1), b^L)) F(X)·conj F(X+Y)·conj F(X+Z)·F(X+Y+Z+2rs)|
>         / Σ_(1≤r<b^ρ) Σ_(1≤|s|<b^σ) (1 − r/b^ρ)(1 − |s|/b^σ)
>       ≤ b^C·max_(J cyclic, |J| = b^κ) Σ_(h∈J)|F̂(h)|² + b^(−cL).

Symbols:
- d_i(y) = ⌊y/b^i⌋ mod b; e(x) = exp(2πix).
- **Window** [μ, λ) = [L − σ, L + ρ + 1 + κ), of length w = ρ + σ + 1 + κ, positions of n²; Q := b^w.
- **X, Y, Z (V3)**, functions of n, r, s, all mod Q: X = ⌊n²/b^μ⌋, Y = ⌊(n+r)²/b^μ⌋ − X, Z = 2sn + s²b^μ.
  The four window values are exactly the windows of n², (n+r)², (n+sb^μ)², (n+r+sb^μ)² (V3, proved in Q-SQUARES,
  confirmed by its referee [R]): X, X+Y, X+Z, X+Y+Z+2rs. Hence, with G(m) := F(⌊m²/b^μ⌋ mod Q),
  F(X)F̄(X+Y)F̄(X+Z)F(X+Y+Z+2rs) = G(n)Ḡ(n+r)Ḡ(n+sb^μ)G(n+r+sb^μ).
- **F**: a digit product with unimodular factors g_i (position i of the window = position μ + i of n²).
- **Fejér weights**: w_r = 1 − r/R (1 ≤ r < R = b^ρ), w_s = 1 − |s|/S (1 ≤ |s| < S = b^σ). Their total is
  W = Σw_r·Σw_s = ((R − 1)/2)(S − 1).
- **F̂** as above; **J** a cyclic interval of length b^κ in ℤ/Q. Write E_T(F) := max over cyclic J with |J| = T of
  Σ_(h∈J)|F̂(h)|² (for T ≤ Q), so the right side is b^C·E_(b^κ)(F) + b^(−cL).

## 2. Is it true? Tests

### 2.1 Exact computation [V]

- **Code.** `EX/q7/ol.c` computes the left side exactly as stated (signed Fejér-weighted average, slices r = 0 and
  s = 0 excluded, n over all of [b^(L−1), b^L)) through the table G(m), and RHS0 := E_(b^κ)(F) (the right side
  without b^C), and prints ratio = LHS/RHS0. With iters > 0 it hill-climbs over all w·b digit-function values
  (random phase moves on 1 to 3 values, accepted when the ratio increases).
- **Validation.** `EX/q7/check_ol.py` (independent Python brute force) and `ol` agree to all printed digits at
  b = 5, L = 4, ρ = σ = κ = 1: LHS = 1.074776e−2, RHS0 = 1.180097e−1 (`EX/q7/check_ol.out`; ivory,
  `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 120 python3 -I check_ol.py 5 4 1 1 1'`, load 0.13).
- **Runs** (M4, `~/claude/exq-q7/`, `nice -n 19 sh ./run.sh`, then `nice -n 19 sh ./run2.sh`; copies of the scripts
  and outputs in `EX/q7/`): `out_struct.txt` (24 parameter sets × 7 or 8 families), `out_search.txt`,
  `out_search2.txt`.
- **Families** (mode numbers of `ol.c`): 1 = e(d²/b) at every window position; 2 = flat on the lower part
  [0, w − κ), 1 on the top κ; 3 = flat lower part, random phases on top; 4 = random phases everywhere;
  5 = the character e(y/(2Q)) (Fourier-concentrated control); 6 = flat lower part, carry-detecting top factors
  e(1[d = b − 1]/2); 8 = flat lower part except one random position; 7 = e(y²/Q), **not** a digit product
  (reference only, run where Q ≤ 3125 or 2401).
- **Parameter sets.** (b, L) = (5, 5), (5, 6), (5, 7), (7, 5), (7, 6), (11, 4), with (ρ, σ, κ) among (1,1,1),
  (2,1,1), (3,1,1), (5,1,1), (1,2,1), (2,2,1), (1,3,1), (2,3,1), (1,1,2); w from 4 to 8.

| family | largest ratio LHS/RHS0 | where |
|---|---|---|
| digit products 1, 2, 3, 4, 6, 8 | 0.146 | b = 5, L = 5, (2,1,1), mode 2 |
| character (5) | 1.033 | b = 7, L = 5, (3,1,1) |
| e(y²/Q), not a product (7) | 2.416 | b = 5, L = 6, (2,1,1) |
| local search, 1500 iterations (10 runs) | 1.802 | b = 5, L = 5, (1,1,1), start mode 2 |
| local search, 4000 iterations (10 runs) | 2.430 | b = 7, L = 5, (2,1,1), start mode 3 (final RHS0 = 0.096) |
| local search ending at small RHS0 (< 0.005) | 0.985 | b = 5, L = 6, (3,1,1), start mode 1 (RHS0 = 0.0022) |

- **Reading.** The search maxima are reached by F that have become Fourier-concentrated (RHS0 grows from about
  0.02–0.1 to 0.1–0.27 during the search); for those the left side is itself of order RHS0. No ratio grows with the window: at b = 5, L = 7 the all-flat ratio is 0.035, 0.059,
  0.032 for w = 4, 6, 8. **Limitation:** b^C with C ≥ 1 is invisible at b ≤ 11, and every tested size violates the
  hypotheses of both the stated lemma (L − ρ − κ ≥ ω(b)b/ln b is meaningless here) and Theorem W. The computation
  only excludes a gross failure. It cannot distinguish the stated lemma from the restricted-range version.

### 2.2 The natural counterexamples [P unless marked]

- **Quadratic phases in y are not enemies.** Let F(y) = e(αy²/Q) (not a digit product). With D = 2rs,
  F(X)F̄(X+Y)F̄(X+Z)F(X+Y+Z+D) = e(α(2DX + 2YZ + 2D(Y+Z) + D²)/Q), by expanding the four squares
  ((X+Y+Z+D)² − (X+Y)² − (X+Z)² + X² = D² + 2DX + 2YZ + 2DY + 2DZ). Since 1 ≤ r < b^ρ and 1 ≤ |s| < b^σ give
  0 < |D| < 2b^(ρ+σ) < Q, the frequency 2αD of X is non-zero mod Q for α a unit, and X = ⌊n²/b^μ⌋ enters a quadratic
  Weyl sum. This is the opposite of a U³-type average, where quadratic phases survive. Theorem W (§3) proves the
  inequality for every bounded F in its range, quadratic phases included. Numerically the ratio for e(y²/Q) is at
  most 2.42 [V].
- **Characters** F(y) = e(βy): the four-fold product is e(2βrs), and E_(b^κ)(F) is of order 1 for β·b^w small.
  The ratio is ≈ 1 [V, mode 5]; no contradiction.
- **The slices s ≡ 0 mod b^t** are partial diagonals: (n + sb^μ)² ≡ n² mod b^(μ+t), so the four-fold product is
  trivial on the lowest t window positions. They have weight ≤ b^(−t) (proved in §3, step 6b), and their
  contribution is still bounded by the same E (§3, step 6b, which shows that b^(−t) exactly pays for the lost t
  positions). The excluded slices r = 0, s = 0 are the extreme cases (`REFEREE-Q3.md` §5 [R]).
- **Decision [P for the short-window range, J beyond].** The right side E_(b^κ)(F) is a sufficient control in the
  short-window range, for all F (Theorem W); it is what the diagonal produces (the energy of F̂ along the
  Y-direction, whose range has length about b^(κ+1)). That it is the natural or necessary control is [J]. What the
  proof restricts is the **range**: the window must be shorter than about L/5 (precisely: the two inequalities of
  Theorem W). Whether the stated range (window up to ≈ 2L − o(L)) is true is open. I found neither a proof nor a
  counterexample; §3.4 says why this proof's bookkeeping does not reach it ([J] for the method in general).

## 3. Theorem W (the restricted-range version) and its proof [P]

### 3.1 Statement

**Theorem W.** Let b ≥ 3 be an odd prime and L, ρ, σ, κ, δ, η, k positive integers with σ ≤ L − 1. Put μ = L − σ,
λ = L + ρ + 1 + κ, w = λ − μ = ρ + σ + 1 + κ, Q = b^w, R = b^ρ, S = b^σ, N′ = b^L − b^(L−1),
j := ⌈(2w + η)/k⌉, M₀ := b^(w+δ+j), Λ_δ := 3.5 + δ ln b. Assume

  (V) μ ≥ w + ρ + δ + j + 2   and   k ≤ b^δ.

Let F : ℤ/Q → ℂ be any function with |F| ≤ 1, G(m) := F(⌊m²/b^μ⌋ mod Q) (m ∈ ℤ), and for each pair (r, s) with
1 ≤ r < R, 1 ≤ |s| < S let I(r, s) ⊂ [b^(L−1), b^L) be an interval (possibly empty). Put

  𝓛 := W⁻¹ Σ_(r,s) w_r w_s · N′⁻¹ Σ_(n∈I(r,s)) G(n)·Ḡ(n+r)·Ḡ(n+sb^μ)·G(n+r+sb^μ).

Then

  |𝓛| ≤ σ·(3 + 2log₂(4M₀))·(1.125(1 + ρ ln b)·b + 2)·E_(b^κ)(F)                            (main)
      + 8k·b^(−δ) + 19(1 + μ ln b)·b^(−μ/2)                                                   (carries)
      + 4Λ_δ³·b^(−η)                                                                          (tail)
      + Λ_δ⁴·[√8·b^((4w+δ+j−μ)/2) + (7.5 + 3λ ln b)^(1/2)·b^(2w−L/2) + (4.5(1 + λ ln b))^(1/2)·b^((5w+μ)/2−L)]   (off-diagonal)
      + 1.5Λ_δ³·b^(5w/2−L).                                                                    (near-diagonal)

With I(r, s) = [b^(L−1), b^L) this is the left side of the open lemma (by V3); with I(r, s) the van der Corput ranges
it is what §4 needs.

**Corollary W (the open lemma in its own format, for short windows).** Take k = 2w + θ, δ = η = θ with
b^θ ≥ 2w + θ (so j = 1). If

  5ρ + 4σ + 5κ + 2θ + 5 ≤ L   and   4ρ + 5σ + 4κ + 3θ + 5 ≤ L,

then for every F with |F| ≤ 1:

  left side of the open lemma ≤ C_W·max_(|J|=b^κ)Σ_(h∈J)|F̂(h)|² + b^(−θ)·[16w + 8θ + 5.5Λ_θ³ + Λ_θ⁴(2.9 + 2(7.5 + 4.5λ ln b)^(1/2))] + 19(1 + μ ln b)b^(−3θ/2),

with C_W = σ(7 + 2(w + θ + 1)log₂ b)(1.125(1 + ρ ln b)b + 2) and Λ_θ = 3.5 + θ ln b. *Proof.* The two inequalities
give μ ≥ 4w + 3θ + 1 and L + σ ≥ 5w + 2θ (substitute w = ρ + σ + 1 + κ, μ = L − σ). Then (V) holds
(4w + 3θ + 1 ≥ w + ρ + θ + 3 because w ≥ ρ + 3); √8·b^((4w+θ+1−μ)/2) ≤ √8·b^(−θ); 2w − L/2 ≤ −1.5θ (as L ≥ μ);
(5w + μ)/2 − L = (5w − L − σ)/2 ≤ −θ; 5w/2 − L ≤ −θ; μ ≥ 3θ; and log₂(4M₀) = 2 + (w + θ + 1)log₂ b. □
In particular ρ, σ, κ, θ ≤ L/25 is allowed (with L ≥ 14 and b^θ ≥ 2w + θ). Theorem W is a restricted-range variant
of the open lemma, not the open lemma: with L ≍ b it gives the open lemma's own form (absolute C, c = 1/25 − o(1))
only for ρ, σ, κ ≤ L/25 and b ≥ b₁ with b₁ absolute (needed to absorb poly(L log b) into b^(−cL);
C_W = O(L³·b·log²b) ≤ b⁵ for large b when L ≤ b). **The hypothesis "F is a digit product" is not needed.**

### 3.2 Proof

Throughout, ‖x‖ is the distance to the nearest integer, |H|_λ := b^λ‖H/b^λ‖ for H ∈ ℤ/b^λ, and three standard facts
are used: (G1) |Σ_(c∈I)e(cθ)| ≤ min(|I|, 1/(2‖θ‖)) for an interval I of integers; (G2) for M odd,
Σ_(0<j<M)1/(2‖j/M‖) ≤ M(1 + ln M); (G3) for b an odd prime, m ≥ 1 and b ∤ k′, |Σ_(x mod b^m)e(k′x²/b^m)| = b^(m/2).

**Step 0: G as a function of n² mod b^λ.** Define g on ℤ/b^λ by g(m) := F(⌊m/b^μ⌋ mod Q); it is well defined since
⌊(m + b^λ)/b^μ⌋ = ⌊m/b^μ⌋ + Q. Then G(n) = g(n² mod b^λ). With ĝ(H) := b^(−λ)Σ_(m mod b^λ)g(m)e(−Hm/b^λ), writing
m = yb^μ + c (y mod Q, 0 ≤ c < b^μ):

  ĝ(H) = F̂(H mod Q)·D(H),   D(H) := b^(−μ)Σ_(0≤c<b^μ)e(−Hc/b^λ).

(F1) For each h mod Q, Σ_(H≡h mod Q)|D(H)|² = 1: with H = h + tQ, t mod b^μ, D is b^(−μ) times the discrete Fourier
transform in t of c ↦ e(−hc/b^λ), and Parseval gives b^(−2μ)·b^μ·b^μ = 1.

**Step 1: smoothing (the carry step).** Let C := b^(μ−δ) and g♯(m) := C^(−k)Σ_(c₁,…,c_k<C)g(m + c₁ + … + c_k). If
(m mod b^μ) + k(C − 1) < b^μ, all arguments have the same ⌊·/b^μ⌋, so g♯(m) = g(m). Call m *bad* otherwise; the bad
residues mod b^μ form an interval 𝔇 of length ≤ kC (≤ b^μ by k ≤ b^δ). Put G♯(n) := g♯(n² mod b^λ); |g♯| ≤ 1,
|g − g♯| ≤ 2. By telescoping, |∏ of the four G-factors − ∏ of the four G♯-factors| ≤ 2Σ_(four arguments m)1[m² mod b^μ ∈ 𝔇].
For each argument shift c ∈ {0, r, sb^μ, r + sb^μ}, the integers n + c, n ∈ [b^(L−1), b^L), form N′ consecutive
integers, and b^μ | N′ (μ ≤ L − 1). So Σ_(n∈I(r,s))1[(n+c)² mod b^μ ∈ 𝔇] ≤ (N′/b^μ)·#{x mod b^μ : x² mod b^μ ∈ 𝔇}.
Counting with additive characters mod b^μ: # = Σ_(t mod b^μ)1̂_𝔇(t)Γ(t), with 1̂_𝔇(t) = b^(−μ)Σ_(c∈𝔇)e(−tc/b^μ) and
Γ(t) = Σ_x e(tx²/b^μ). The term t = 0 is |𝔇| ≤ kC. For t = b^v t′ (b ∤ t′, 0 ≤ v < μ), |Γ(t)| = b^((μ+v)/2) by (G3),
|1̂_𝔇(t)| ≤ b^(−μ)/(2‖t′/b^(μ−v)‖) by (G1), and the sum over t′ is ≤ b^(−v)(1 + (μ − v)ln b) by (G2). Hence
# ≤ kC + Σ_(v<μ)b^((μ−v)/2)(1 + (μ − v)ln b) ≤ kC + (1 + μ ln b)b^(μ/2)/(1 − 3^(−1/2)), and

  |𝓛 − 𝓛♯| ≤ 8ε,   ε := k b^(−δ) + 2.37(1 + μ ln b)b^(−μ/2),

where 𝓛♯ is 𝓛 with G♯. This is the (carries) term.

**Step 2: the Fourier coefficients of g♯.** ĝ♯(H) = ĝ(H)κ(H)^k with κ(H) := C^(−1)Σ_(c<C)e(Hc/b^λ) (a shift of the
argument multiplies the transform by a character). So ĝ♯(H) = F̂(H mod Q)·φ(H), φ := Dκ^k, |φ| ≤ 1, and by (F1)
Σ_(H≡h)|φ(H)|² ≤ 1. For fixed h, the points t_H := H/b^λ (H ≡ h mod Q) are b^μ points spaced exactly b^(−μ) on the
circle; on each side of 0 the i-th of them (i = 0, 1, …) has ‖t‖ ≥ i/b^μ and ‖t‖ < (i + 1)/b^μ. By (G1)
|D(H)| ≤ min(1, 1/(2b^μ‖t_H‖)) and |κ(H)| ≤ min(1, 1/(2C‖t_H‖)).
- (F2) Σ_(H≡h)|φ(H)| ≤ Λ_δ. Per side: i = 0 gives ≤ 1; 1 ≤ i ≤ b^δ gives ≤ 1/(2i), total ≤ (1 + δ ln b)/2;
  i > b^δ gives ≤ (1/(2i))(b^δ/(2i))^k, total ≤ (1/2)(b^δ/2)^k·b^(−δk)/k ≤ 1/4. Two sides: ≤ 3.5 + δ ln b.
- (F3) Σ_(H≡h, |H|_λ > M₀)|φ(H)| ≤ b^(−(2w+η)). Such H have index i ≥ M₀/Q − 1 = b^(δ+j) − 1 > b^δ, so the third bound
  applies; Σ_(i≥i₀)i^(−k−1) ≤ (i₀ − 1)^(−k)/k with i₀ − 1 ≥ M₀/Q − 2 ≥ M₀/(2Q). Per side
  ≤ (1/(2k))(b^δ/2)^k(2Q/M₀)^k; two sides ≤ (b^δQ/M₀)^k = b^(−jk) ≤ b^(−(2w+η)).
- Consequences, with ‖F̂‖₁ ≤ Q^(1/2) (Cauchy–Schwarz and Parseval, |F| ≤ 1) and Σ|F̂|² ≤ 1:
  ‖ĝ♯‖₁ ≤ Λ_δQ^(1/2); Σ_(|H|_λ>M₀)|ĝ♯(H)| ≤ Q^(1/2)b^(−2w−η); Σ_H|ĝ♯(H)|² ≤ 1; |ĝ♯| ≤ 1.
- Conditions used below, all implied by (V): 8M₀RQ ≤ b^λ (this is w + δ + j + ρ + log_b 8 ≤ μ, and log_3 8 < 2), hence
  4M₀ < b^λ; M₀ ≥ 4Q.

**Step 3: expansion.** G♯(n) = Σ_(H mod b^λ)ĝ♯(H)e(Hn²/b^λ). With t := sb^μ,

  G♯(n)Ḡ♯(n+r)Ḡ♯(n+t)G♯(n+r+t) = Σ_(H₁,…,H₄) c(H)·e((an² + βn + γ)/b^λ),

c(H) := ĝ♯(H₁)·conj ĝ♯(H₂)·conj ĝ♯(H₃)·ĝ♯(H₄), a = H₁ − H₂ − H₃ + H₄, β = 2((H₄ − H₂)r + (H₄ − H₃)t), γ ∈ ℤ.
So |𝓛♯| ≤ W⁻¹Σ_(r,s)w_rw_sΣ_H |c(H)|·|Σ_(n∈I(r,s))e((an² + βn)/b^λ)|/N′.

**Step 4: tail.** Tuples with some |H_i|_λ > M₀: Σ|c| ≤ 4·Q^(1/2)b^(−2w−η)·(Λ_δQ^(1/2))³ = 4Λ_δ³b^(−η), n-sum ≤ N′.
This is the (tail) term. From now on every H_i is identified with the integer in [−M₀, M₀] representing it (unique,
as 2M₀ < b^λ).

**Step 5: off-diagonal, a ≠ 0 mod b^λ.** As integers 0 < |a| ≤ 4M₀ < b^λ, so the b-adic valuation v of a has
b^v ≤ 4M₀, and 2a/b^λ has reduced denominator q = b^(λ−v) ≥ b^λ/(4M₀) (b odd). Weyl differencing on an interval I of
length N_I ≤ N′: |Σ_n e((an² + βn)/b^λ)|² ≤ N_I + 2Σ_(1≤u<N_I)min(N_I, 1/(2‖2ua/b^λ‖)) (expand |Σ|², the inner sum
for difference u is a linear sum in n; (G1)). As u runs over < N_I consecutive integers each residue mod q occurs
≤ N_I/q + 1 times, and u ↦ 2ua/b^λ permutes (1/q)ℤ/ℤ, so by (G2) the sum is ≤ (N_I/q + 1)(N_I + q(1 + ln q)).
With q ≤ b^λ, N_I ≤ N′ and N′ ≥ (2/3)b^L:

  |Σ|/N′ ≤ (8M₀/b^λ)^(1/2) + ((5 + 2λ ln b)/N′)^(1/2) + (2b^λ(1 + λ ln b))^(1/2)/N′.

Summing over all tuples with Σ|c| ≤ ‖ĝ♯‖₁⁴ ≤ Λ_δ⁴Q² gives the (off-diagonal) term (λ = μ + w is used in the first
exponent: 2w + (w + δ + j − λ)/2 = (4w + δ + j − μ)/2).

**Step 6: diagonal, a ≡ 0 mod b^λ.** Then a = 0 as an integer, H₄ = H₁ + d + e with d := H₃ − H₁, e := H₂ − H₁
(|d|, |e| ≤ 2M₀), and β = 2(dr + esb^μ), so β/b^λ ≡ 2dr/b^λ + 2es/Q (mod 1). Note |2dr/b^λ| ≤ 4M₀R/b^λ ≤ 1/(2Q) < 1/2.

*(6a) es ≢ 0 mod Q.* Then ‖2es/Q‖ ≥ 1/Q, so ‖β/b^λ‖ ≥ 1/(2Q) and the n-sum is ≤ Q by (G1). The tuples with a = 0
have Σ|c| ≤ max|ĝ♯|·‖ĝ♯‖₁³ ≤ Λ_δ³Q^(3/2). Contribution ≤ Λ_δ³Q^(5/2)/N′ ≤ 1.5Λ_δ³b^(5w/2−L): the (near-diagonal) term.

*(6b) es ≡ 0 mod Q.* Then β/b^λ ≡ 2dr/b^λ, of absolute value < 1/2, so the n-sum is ≤ min(N′, b^λ/(4|d|r)) (N′ if
d = 0). The weights factor: W⁻¹Σ_(r,s)w_rw_s(·)(·) = [(2/(R−1))Σ_r w_r(·)]·[(1/(S−1))Σ_s w_s(·)].
- r-factor: ω(d) := (2/(R−1))Σ_(1≤r<R)(1 − r/R)min(1, b^λ/(4N′|d|r)) ≤ min(1, T*/|d|), where
  T* := b^λ(1 + ρ ln b)/(2(R − 1)N′) ≤ 1.125(1 + ρ ln b)b^(κ+1) (using Σ_(r<R)1/r ≤ 1 + ln R,
  b^λ/((R−1)N′) = b^(κ+2)/((1 − b^(−ρ))(b − 1)) ≤ 2.25b^(κ+1) for b ≥ 3, ρ ≥ 1); ω(0) = 1.
- s-factor: if Q | e every s counts, mass 1. If e ≠ 0 has valuation u < w, es ≡ 0 mod Q iff b^(w−u) | s; with
  τ := w − u the mass is (1/(S−1))·2Σ_(1≤i<S/b^τ)(1 − ib^τ/S) = (S/b^τ − 1)/(S − 1) ≤ b^(−τ) when τ < σ, and 0 when
  τ ≥ σ. So the mass is ≤ Σ_(τ=0)^(σ−1)b^(−τ)·1[b^(w−τ) | e].
- Hence (6b) ≤ Σ_(τ=0)^(σ−1)b^(−τ)·Σ_(|d|≤2M₀)ω(d)·Σ_(H₁)Σ_(e : b^(w−τ)|e)P_d(H₁)P_d(H₁+e), with
  P_d(x) := |ĝ♯(x)ĝ♯(x+d)|. (Given the integer triple (H₁, d, e) the four residues determine it, so extending H₁ and
  e to all residues mod b^λ with b^(w−τ) | e only adds non-negative terms.)
- For fixed d, τ: Σ_(x≡y mod b^(w−τ))P_d(x)P_d(y) = Σ_(c mod b^(w−τ))(Σ_(x≡c)P_d(x))² ≤ Σ_c A_cA_(c+d) (Cauchy–Schwarz),
  A_c := Σ_(x≡c mod b^(w−τ))|ĝ♯(x)|² ≤ a_c := Σ_(h∈ℤ/Q, h≡c mod b^(w−τ))|F̂(h)|² (by Σ_(H≡h)|φ|² ≤ 1).
- Σ_c a_c a_(c+d) = Σ_(h∈ℤ/Q)|F̂(h)|²·a_(h+d), and a_(h+d) = Σ_(i<b^τ)|F̂(h + d + ib^(w−τ))|². So
  Σ_d ω(d)Σ_c a_c a_(c+d) ≤ Σ_h|F̂(h)|²·b^τ·Ξ ≤ b^τΞ, where Ξ := sup_(h₀∈ℤ/Q)Σ_(|d|≤2M₀)ω(d)|F̂(h₀ + d)|².
  **The weight b^(−τ) of the slice cancels the b^τ translates exactly**, so (6b) ≤ σ·Ξ.
- Ξ: let T₁ = ⌈T*⌉ and E′_T := max_(h₀)Σ_(0≤d<T)|F̂(h₀ + d)|² (T consecutive integers, residues mod Q), which is
  subadditive: E′_(mT) ≤ mE′_T. The range |d| ≤ T₁ gives ≤ E′_(2T₁+1) ≤ 3E′_(T₁). The shell 2^iT₁ < |d| ≤ 2^(i+1)T₁
  has ω ≤ 2^(−i) and mass ≤ 2E′_(2^iT₁) ≤ 2^(i+1)E′_(T₁), so contributes ≤ 2E′_(T₁); there are ≤ log₂(4M₀) shells.
  So Ξ ≤ (3 + 2log₂(4M₀))E′_(T₁), and E′_(T₁) ≤ ⌈T₁/b^κ⌉E_(b^κ)(F) ≤ (1.125(1 + ρ ln b)b + 2)E_(b^κ)(F).
  This is the (main) term. □

### 3.3 Checks of the ingredients [V]

`EX/q7/check_facts.py` (ivory, `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 200 python3 -I check_facts.py'`,
load 0.25; output `EX/q7/check_facts.out`): (F1) to 1e−14; (F2) maximum 2.92 against bounds 4.6 to 6.7; (F3) at most
0.15 of the bound; the square count of step 1 far below its bound; the identity G(n) = Σ_H ĝ(H)e(Hn²/b^λ) and
ĝ = F̂·D to 4e−11; five (b, μ, w, δ) settings with k = 1. "all checks passed". Theorem W itself cannot be tested
numerically: (V) fails at every computable size.

### 3.4 Where the base dependence sits, and where the argument stops

- **Per window digit (fatal when the window is long):** ‖ĝ♯‖₁ ≤ Λ_δ·b^(w/2), so the off-diagonal mass is up to
  b^(2w); the tail cut M₀ ≥ b^(w+δ) adds b^(1/2) per window digit inside the Weyl term. These are paid against the
  quadratic Weyl saving: relative size (M₀/b^λ)^(1/2) from the part with q ≥ b^λ/(4M₀), and b^(λ/2−L) from the
  worst incomplete Gauss sum (a of size 1, q = b^λ > N′). The products are b^((4w+δ+j−μ)/2) and b^((5w+μ)/2−L), so
  the argument needs 4w + δ + j < μ and 5w + μ < 2L, i.e. a window shorter than L/5 (5w < L + σ with w ≥ ρ + σ gives
  5ρ + 4σ < L). [P: the bookkeeping above.] The published fixed-base proof has the same cost: in
  q1/src/dmr_alongsquares.pdf (downloaded papers or their text; not published) §7 (base 2, read [R]) the term S′₄ (h₁ + h₂ ≠ 0) is bounded by summing the window
  variables trivially (U²U₃V) against 2^(λ/2), which forces the window to be ≲ ν/8; there the exponents are in
  digits too, so letting the base grow does not change this constraint [J].
- **In total (harmless):** both van der Corput steps (factors 2, (1 + β₀)^(1/2)); the top truncation
  (b^(1−κ)·b^L/|J|); the carries (k b^(−δ), μ ln b·b^(−μ/2)); Λ_δ = O(δ ln b); the dyadic shells (O(w log b)); the
  slices (σ); the Y-range ≈ b^(κ+1) (a factor ≈ b ρ ln b against E_(b^κ)). The published proof's other base-specific
  ingredients (the matrix-contraction Fourier bound) are replaced here by E_(b^κ), which for digit products is
  bounded through the flatness of each position (§4, step 4).
- **No other step uses a fixed base** in this proof; every constant is explicit.
- **Why longer windows are out of reach of Fourier expansion [J].** After the constraint a = 0 there are about Q³
  frequency triples against N′ ≈ b^L summands. Any treatment of the a ≠ 0 terms by Cauchy–Schwarz or a large sieve
  over unstructured coefficients loses (Q³/N′)^(1/2), which exceeds 1 once w > L/3. Reaching windows of length
  ≈ L (needed for S near 2L) would need structure of F beyond its Fourier transform, or a different differencing.

## 4. The implication (Corollary Q) [P]

**Corollary Q (strip form).** Fix K > 0 and ε ∈ (0, 1/5). There is b₀(K, ε) such that the following holds for every
**prime** b ≥ b₀ (prime only: Step 1 of Theorem W uses (G3) for b prime, and P4 is proved for b prime), with
L = ⌈b/5⌉. Let n be uniform on an interval J ⊂ [b^(L−1), b^L) with b^L/|J| ≤ 2b^(2/3) (e.g. I_b, b admissible), or
on a residue class mod b − 1 inside such a J (hence on A_b, a union of such classes). Put

  u := ⌈4Kb/ln b⌉ + 20,  ρ* := ⌊(L − 11u − 17)/5⌋,  s_K := ⌈(u + 7)·ln b/(ln b − 2 ln(3 + ln b))⌉ = (4K + o(1))b/ln b.

If S ⊂ [L, 2L) satisfies |S ∩ [L + εL, L + ρ* + 1)| ≥ s_K (the proof uses only S ∩ [L − u, L + ρ* + 1), so the strip
may start at L − u; the start L + εL only matches Q₂'s band), then for all units c_i mod b (i ∈ S) and all
functions f_j : {0, …, b − 1} → ℂ with |f_j| ≤ 1, one for every position j < 2L outside S and applied to the digit of
**n²** at position j (below, inside and above the window, on both sides of S):

  |E_n ∏_(i∈S)e(c_i d_i(n²)²/b)·∏_(j∉S, j<2L)f_j(d_j(n²))| ≤ e^(−Kb).

So about (4K + o(1))b/ln b = o(L) flat positions in a strip of length ≈ L/5 suffice; this is the content.
**Consequence (density form).** Since ρ* = L/5 − O(Kb/ln b) and the band has length (1 − 2ε)L, every S of τL
positions in [L + εL, 2L − εL) meets the strip in ≥ (τ − 4/5 + ε)L − (11/5)u − O(1) positions. Hence Lemma Q₂ holds
for prime b ≥ b₀(K, ε, τ) whenever ε < 1/5 and τ > 4/5 − ε, with ln b₀ ≈ (64K + o(1))/(τ − 4/5 + ε).

*Proof.*
- **Step 1: reductions.** By R0 of `Q-SQUARES.md` §1 (proved there, refereed [R]) we may take |f_j| = 1. Write
  Φ(m) := ∏_(i∈S)e(c_i d_i(m²)²/b)∏_(j∉S, j<2L)f_j(d_j(m²)) for all integers m; |Φ| = 1.
- **Step 2: van der Corput (Lemma V).** For z_n ∈ ℂ, an interval J of N₀ integers and integers H, q ≥ 1:
  |Σ_(n∈J)z_n|² ≤ ((N₀ + q(H−1))/H)·Σ_(|h|<H)(1 − |h|/H)Σ_(n∈J, n+qh∈J)z_(n+qh)z̄_n.
  *Proof.* With y = z·1_J, Σ_n y_n = H⁻¹Σ_(m∈ℤ)Σ_(0≤i<H)y_(m+qi), and the inner sum vanishes unless
  m ∈ J − q[0, H), a set of ≤ N₀ + q(H−1) integers. Cauchy–Schwarz, then
  Σ_m|Σ_i y_(m+qi)|² = Σ_(|h|<H)(H − |h|)Σ_n y_(n+qh)ȳ_n. □
- **Step 3: first step and truncation.** Lemma V with q = 1, H = R = b^ρ, N₀ = |J| ≥ R:
  |Σ_JΦ|² ≤ ((N₀ + R)/R)[N₀ + 2Σ_(1≤r<R)w_r|T_r|], T_r := Σ_(n∈J(r))Φ(n+r)Φ̄(n), J(r) = J ∩ (J − r).
  For n ∈ [b^(L−1), b^L), 0 ≤ r < R ≤ b^L: (n+r)² − n² < 2b^(L+ρ) + b^(2ρ) ≤ b^(L+ρ+1). If n ∉ 𝔅 := {n ∈ J :
  n² mod b^λ ≥ b^λ − b^(L+ρ+1)}, no multiple of b^λ lies in (n², (n+r)²], so the digits at positions ≥ λ of n² and
  (n+r)² agree and their unimodular factors cancel: Φ(n+r)Φ̄(n) = Φ_λ(n+r)Φ̄_λ(n), Φ_λ the product over positions < λ.
  Counting (n² increasing, n ≥ b^(L−1)): for each m ≤ b^(2L−λ) + 1 the n with n² ∈ [mb^λ − b^(L+ρ+1), mb^λ) number
  ≤ b^(ρ+2)/2 + 1. So |𝔅|/N₀ ≤ β₀τ_tr with β₀ := b^L/N₀ and τ_tr := b^(1−κ)/2 + b^(−ρ−1−κ) + b^(ρ+2−L)/2 + b^(−L).
  Then |T_r| ≤ |T′_r| + 2|𝔅|, T′_r with Φ_λ.
- **Step 4: second step and the window.** Lemma V with q = b^μ, H = S = b^σ on T′_r (z_n = Φ_λ(n+r)Φ̄_λ(n), interval
  J(r)): |T′_r|² ≤ ((N₀ + b^L)/S)[N₀ + Σ_(1≤|s|<S)w_sU(r,s)]. Since (n + sb^μ)² ≡ n² mod b^μ (also with n + r), the
  factors at positions < μ cancel in pairs, and by V3
  U(r,s) = Σ_(n∈J(r,s))G(n)Ḡ(n+r)Ḡ(n+sb^μ)G(n+r+sb^μ), G(m) = F(⌊m²/b^μ⌋ mod Q), F(y) := ∏_(i<w)φ_(μ+i)(d_i(y))
  with φ_j the factor at position j (the flat factor for j ∈ S, f_j otherwise). So Σ_(r,s)w_rw_sU(r,s) = W·N′·𝓛
  with I(r,s) = J(r,s). **The bracket is real and ≥ 0** (repair after the referee): with y = z·1_(J(r)) and
  N₀(r) = |J(r)|, the proof of Lemma V shows B_r := N₀(r) + Σ_(1≤|s|<S)w_sU(r,s) = S⁻¹Σ_m|Σ_(0≤i<S)y_(m+ib^μ)|² ≥ 0
  (expand the square: the h-th diagonal of the double sum over i, i′ has S − |h| terms). Hence
  Σ_r w_r|T′_r|² ≤ ((N₀ + b^L)/S)Σ_r w_rB_r = ((N₀ + b^L)/S)·Σ_r w_r·|B_r| ≤ ((N₀ + b^L)/S)(N₀(R − 1)/2 + W·N′·|𝓛|),
  using Σ_r w_rB_r ≤ Σ_r w_rN₀ + |Σ_(r,s)w_rw_sU(r,s)|; without B_r ≥ 0 the r-sum would only give
  Σ_r w_r|Σ_s w_sU(r,s)|. Then Cauchy–Schwarz over r (Σ_r w_r = (R−1)/2) and N′ ≤ b^L = β₀N₀ give, with
  A := |E_(n∈J)Φ(n)|:

    A² ≤ 2/R + 2(1 + β₀)^(1/2)(1/S + β₀|𝓛|)^(1/2) + 4β₀τ_tr.                                   (4.1)

- **Step 5: E for digit products [P].** For F(y) = ∏_(i<w)φ_i(d_i(y)), F̂(h) = ∏_iφ̂_i(h/b^(w−i)) with
  φ̂(x) := b⁻¹Σ_(d<b)φ(d)e(−dx). On an aligned block {cb^κ + t : 0 ≤ t < b^κ} the factors of positions i ≥ w − κ
  depend only on h mod b^κ = t (position i sees h/b^(w−i) with w − i ≤ κ) and their product is the transform at t
  of the digit product of the top κ positions on ℤ/b^κ, whose Parseval sum over t is ≤ 1; the factors of positions
  i < w − κ are ≤ F(φ_i) := sup_x|φ̂_i(x)|. A cyclic interval of length b^κ meets ≤ 2 blocks, so
  E_(b^κ)(F) ≤ 2∏_(i<w−κ)F(φ_(μ+i))². For e(cd²/b), b prime, c a unit, F ≤ γ := (3 + ln b)/√b
  (`Q-LITERATURE.md` P4, proved there, re-verified by its referee [R]). Hence E_(b^κ)(F) ≤ 2γ^(2|S′|),
  S′ := S ∩ [μ, λ − κ) = S ∩ [L − σ, L + ρ + 1).
- **Step 6: parameters.** σ = κ = θ := u, k := 2w + u, ρ := ρ* (so w = ρ* + 2u + 1). For b large:
  - b^u ≥ 2w + u, and ρ* ≥ u;
  - 5ρ* + 4u + 5u + 2u + 5 ≤ L by the definition of ρ* (5ρ* ≤ L − 11u − 17);
  - 4ρ* + 5u + 4u + 3u + 5 ≤ L, because 4ρ* ≤ (4L − 44u − 68)/5 ≤ L − 12u − 5 as soon as 16u ≤ L + 43.
  So Corollary W applies. Λ_u = 3.5 + u ln b = (4K + o(1))b (repair after the referee: u ln b = 4Kb + O(ln b)), so
  Λ_u⁴ = O_K(b⁴), Λ_u³ = O_K(b³), w, u ≤ b and (7.5 + 4.5λ ln b)^(1/2) = O((b ln b)^(1/2)); the bracket of
  Corollary W's error is therefore b^(4.5+o(1)) ≤ b^4.6 for large b. Also C_W ≤ b⁵ for large b. With E_(b^κ) ≤ 2γ^(2|S′|) ≤ 2γ^(2s_K) ≤ 2b^(−u−7) (definition of s_K):
  |𝓛| ≤ 2b^(−u−2) + b^(4.6−u) + 19(1 + μ ln b)b^(−1.5u) ≤ b^(5−u).
  With β₀ ≤ 2b^(2/3) ≤ b (b ≥ 8), R = b^(ρ*) ≥ b^u, S = b^u and τ_tr ≤ b^(1−u) (large b), (4.1) gives
  A² ≤ 2b^(−u) + 2(2b)^(1/2)(b^(−u) + b^(6−u))^(1/2) + 4b^(2−u) ≤ 2b^(−u) + 4b^(3.5−u/2) + 4b^(2−u) ≤ 5b^(3.5−u/2),
  so A ≤ 2.3b^(1.75−u/4) ≤ 3b^(−3)e^(−Kb), since u ≥ 4Kb/ln b + 20 gives b^(−u/4) ≤ b^(−5)e^(−Kb).
- **Step 7: A_b.** A twist e(θn) changes T_r only by the constant e(θr) (|T_r| is used) and cancels in step 4, so
  (4.1) holds for |E_(n∈J)Φ(n)e(θn)| for every real θ. For a class n ≡ a mod q₀ (q₀ = b − 1) inside J,
  Σ_(n∈J, n≡a)Φ(n) = q₀⁻¹Σ_(i mod q₀)e(−ia/q₀)Σ_(n∈J)Φ(n)e(in/q₀), and the class has ≥ |J|/q₀ − 1 ≥ |J|/(2q₀) elements,
  so the class average is ≤ 2q₀·max_θ A_θ ≤ 6b^(−2)e^(−Kb). A_b ⊂ I_b is a union of such classes (convex combination).
- **Step 8: the strip.** S′ ⊇ S ∩ [L + εL, L + ρ* + 1) (σ ≥ 1), and that set has ≥ s_K elements by hypothesis. □

**b₀ (leading order, [P] up to the o(1) terms).** The strip must hold s_K positions: (1/5 − ε)L ≥ (11/5)u + s_K + O(1)
with u, s_K ≈ 4Kb/ln b and L ≈ b/5, i.e. ln b ≥ (64K + o(1))/(1/5 − ε) = 320K/(1 − 5ε) + o(1). For the density form:
(τ − 4/5 + ε)L − (11/5)u − O(1) ≥ s_K gives ln b ≥ (64K + o(1))/(τ − 4/5 + ε).

**Comparison with Theorems A, B, B1, B2 (`Q-SQUARES.md` §§2–3) [P, by reading their hypotheses].** A and A′ need
factor 1 on [k₀, p) with p ≥ L + k₀ + O(b/log b); B, B1 need factor 1 above P; B2 needs factor 1 on [F, P) \ S and
above P. None allows arbitrary factors on both sides of S. Corollary Q does, for S meeting [L + εL, 1.2L − o(L)).
So it reaches every such S together with free factors everywhere else, which none of A, B, B1, B2 reaches. It does
not reach S inside [1.2L, 2L − εL) with both sides free; there only the one-sided theorems apply. Its saving per flat
position is b^(−1/4) (the fourth root from the two van der Corput steps), against b^(−1/2) in A and B, so it needs
(4K + o(1))b/ln b flat positions instead of (2K + o(1))b/ln b.

## 5. Cubes (one paragraph)

The diagonal step of the proof uses the constant defect [P, by inspection of step 6]: for squares, a = 0 leaves a
*linear* sum in n whose frequency β = 2(dr + esb^μ) depends only on the differences d = H₃ − H₁, e = H₂ − H₁. That is
what makes the diagonal a convolution of |F̂|² with a kernel concentrated on short intervals (step 6b). For cubes,
with Ψ(n) = H₁n³ − H₂(n+r)³ − H₃(n+t)³ + H₄(n+r+t)³ and a = 0, the n² coefficient is 3(dr + et) and the n
coefficient is 3(dr² + et² + 2H₄rt): the term 6H₄rt (the defect 6rtn) involves the frequency H₄ itself, not only
differences, so the diagonal is no longer a convolution and step 6b does not apply. Other steps also change: Step 1
counts squares mod b^μ through the quadratic Gauss sum (G3), and for cubes it would need complete cubic sums (a
different bound); Step 3's polynomial structure changes; Step 5 would need a cubic Weyl bound (smaller saving, same
per-digit ℓ¹ cost). Steps 0 and 2 (G(n) = g(n³ mod b^λ), Fourier tails) look generic [J]. Independently, the window-length obstruction of `Q-LITERATURE.md` P5b (the cube
window is longer than the range of n) excludes the short-window regime that Theorem W needs [J that this is fatal;
the defect analysis is the other agent's].

## 6. Paragraph for `DEAD-ENDS.md`

> Route 1 for Lemma Q₂ (two van der Corput steps along squares, `EX/Q-FOURFOLD.md`). A restricted-range version of
> the four-fold window lemma is proved for every bounded F when the window is shorter than about L/5 (Theorem W,
> explicit constants, base → ∞ allowed), and gives the bound of Lemma Q₂ with both sides free for S meeting
> [L + εL, 1.2L − o(L)) (Corollary Q, prime b). This proof stops for longer windows (that the method does is a
> judgement): the off-diagonal terms carry Fourier ℓ¹ mass b^(w/2) per window factor (b^(2w) in all) against a
> quadratic Weyl saving that is at most b^(L − (5w + μ)/2), and the window must contain [L − σ, L + ρ] to see
> position L + ρ. The same cost is in the published fixed-base proof. S in [1.2L, 2L − εL) with free factors on both
> sides is not reached by this route.

## 7. Files, rules, state

- **Files.** `EX/q7/ol.c` (exact LHS/RHS and search), `check_ol.py` + `check_ol.out` (independent check),
  `check_facts.py` + `check_facts.out` (proof ingredients), `run.sh`, `run2.sh`, outputs `out_struct.txt`,
  `out_search.txt`, `out_search2.txt` (copied from the M4).
- **Second search batch** (4000 iterations, starts mode 1 and 3, `out_search2.txt`): best ratios 1.75, 1.76
  (b = 5, L = 6, (1,1,1)); 0.985, 0.734 (b = 5, L = 6, (3,1,1)); 0.588, 2.430 (b = 7, L = 5, (2,1,1)); 0.882, 0.844
  (b = 11, L = 4, (1,1,1)); 1.939, 1.826 (b = 5, L = 5, (1,1,1)).
- **What was not done.** Theorem W and Corollary Q have been refereed once (`EX/REFEREE-Q7.md`), not more. The constant 1/5 (window length) is what
  this proof gives, not a proved limit of the method (§3.4 is [J] beyond the bookkeeping). I did not read
  Mauduit–Rivat 2018 (not in q1/ (downloaded papers or their text; not published)); the comparison with the published proof rests on the base-2 paper's §7 [R].
- **Rules.** Followed, with these notes. (1) One ssh command contained `sleep 0` (no waiting, but it is a foreground
  sleep in form). (2) The first M4 launch failed at once ("Permission denied", the script had lost its execute bit
  in the copy); nothing ran; it was relaunched with `sh` after a new count. (3) M4 busy counts read before each
  launch: 4, 3, 4 (all below 5); one process at a time, `nice -n 19`, only in `~/claude/exq-q7/`. (4) ivory: two
  Python checks of a few seconds each under the prescribed wrapper, load 0.13 and 0.25. (5) Nothing written under
  /tmp by me (the tool harness writes its own working-directory file there on every shell call; I cannot change
  that). No subagents. Nothing pushed or sent.
- **Final state** (`ps` on ivory and the M4, 2026-12-23 16:08 UTC): nothing of mine runs on either machine (the
  processes listed on ivory belong to other sessions).
