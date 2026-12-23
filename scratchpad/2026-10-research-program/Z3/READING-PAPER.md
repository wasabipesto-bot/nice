# Reading of the outside proof of conjecture 3: the main paper (Z-B1)

*Written 2026-12-23 03:45 UTC by agent Z-B1 of the round's brief, working alone. Source: the clone
a local clone of `github.com/zeolite311/Nice3-proof` (commit `389b0ab`): `paper/Conjecture_3.md` read in full (1,615 lines),
`lean/Conjecture3.lean` in full, the statement block of `lean/Nice3.lean` (lines 1–330) and `conj3_of_middleZ` in
`lean/Inclusion.lean`. No Lean was compiled here; the audit of the Lean theorem is Z-A's (`Z3/AUDIT-LEAN.md`). My
checks are in `Z3/b1/` (`legal.py`, `plemmas.py`, outputs `*.out`; each ran in seconds on ivory under the
IVORY-RULES wrapper; the M4 was not needed).*

Labels: **[V: how]** verified by me, with how; **[R]** read only (I followed the text but did not check every step);
**[S]** the source's claim, unchecked; **[J]** my judgement or my own argument, read by nobody else.

## 0. In short

- The Lean theorem is Dan's pinned `conj3` for b = 2^s (s ≥ 3, 4 ∤ s), large b, with the hidden constant ¼ of the
  model rate. The paper claims more: every admissible prime power, the full model rate (1 − o(1))·b!L^L/(L!b^b), any
  residue class mod b − 1, and, on the way, an asymptotic count of roots whose whole exterior is distinct.
- Method in three sentences: the target precision is e^(−0.85b) while there are N = b^L = e^(Θ(b log b)) roots, so
  any power saving in N, and any power saving in a digit window of Θ(b/log b) digits (that is e^(−Θ(Gb))), beats
  every e^(O(b)) loss; the exterior is counted by scale-by-scale recursion with a random-sign trick at both ends and
  by Cauchy–Schwarz comparison lemmas that hold for arbitrary bounded tests (no Fourier ℓ¹ mass is ever paid);
  the middle event, given the actual leftover alphabet D, is a product of single-digit indicators, written as a
  convex combination of centered products, the dense ones killed by Gowers norms lifted through carries and a
  Spiegelhofer-type reduction to linear digit windows, the sparse ones by one common rational projection whose
  value on the full product is computed exactly.
- What Lean does not cover (odd prime powers, the constant 1 − o(1), residue classes): no gap found in what I read
  line by line (Sections 1, 3, 9, 16, 17 and the prime-power lemmas of Sections 4, 7, 9.1, two of them checked
  exhaustively at small prime powers); Sections 2, 4–8, 10–15 read once, not line by line.
- The most useful transfer: the tail law (P2) follows from the paper's Section 3 for every large prime power, with
  relative error O(b^(−1/2)), for k ≤ L as stated and, by my reading, for every k ≤ (b − 1)/2; P3 (both ends) follows
  from Sections 2, 4 and 8; and Section 8 (1) gives #nice ≤ |A_b|·e^(−(0.478 + o(1))b) for large admissible prime
  powers, far below our tree bound e^(−0.0467b).
- For existence of a nice number nothing is given: the middle may repeat letters, and the tools handle products of
  single-digit functions only (§5).

## 1. The theorems exactly

**The Lean theorem [R].** `Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3`, where (`Nice3.lean` l. 99)

    conj3 := ∃ B, ∀ b ∈ powTwoFamily, B ≤ b →
      exp(−(85/100)·b)·|A b| ≤ |(A b).filter (MiddleUsesLeftover b)|,

powTwoFamily = {2^k : k ≥ 3, 4 ∤ k}; A b = roots n < b^((b−2)/5+1) with len(n²) + len(n³) = b and
n² + n³ ≡ b(b − 1)/2 (mod b − 1); MiddleUsesLeftover b n = (the canonical digits of n² followed by the digits of n³ at
positions i < len(n³) with i < L or i ≥ 2L, L = ⌊(b + 3)/5⌋) are pairwise distinct, and no cube digit at positions
L, …, 2L − 1 is among them (repeats inside the middle allowed). In plain words: for all large b = 2^k with 4 ∤ k, at
least e^(−0.85b)·|A_b| roots of A_b have their b − L exterior letters distinct and every middle letter in the L labels
the exterior leaves unused. (Whether this is Dan's statement verbatim is Z-A's item.)

What the Lean file proves on the way [R, from the source of `Conjecture3.lean` and `conj3_of_middleZ`]: for
b = 2^s, 4 ∤ s, s ≥ s₀ with s₀ ≥ 10^15 + (two constants from existential lemmas, not explicit),
#{n ∈ A_b : X and Y} ≥ ¼·b!·L^L/(L!·b^b)·|A_b| (`rate`: e^(−0.85b) ≤ benchmark/4 for b ≥ 100;
`populationZ`: a subfamily of exterior-distinct roots of size ≥ ½·exteriorMass·|A_b|; `middleAU`: the middle succeeds
on ≥ ½·middleMass of them). So the threshold is b ≥ 2^(10^15) at least, ineffective, and the rate proved is the model
rate up to the factor ¼.

**The paper's Theorem 1 [S; partly checked, §3].** As b → ∞ through admissible prime powers (b mod 5 ≠ 1,
b mod 4 ≠ 3), for n uniform on A_b, and also on I_b restricted to any single residue class mod b − 1 or any nonempty
union of classes:

    Pr(X ∩ Y) ≥ (1 − o(1))·b!·L^L/(L!·b^b) = exp(−(b − L) + ½·ln(b/L) + o(1)) = e^(−0.8b + O(1)).

X = all exterior digits distinct; Y = every middle digit in the unused set D. Corollary: conjecture 3, with margin
e^(0.05b). Beyond Lean: (a) odd prime powers; (b) the factor 1 − o(1) in place of ¼; (c) arbitrary classes mod b − 1.

**Intermediate statements the paper proves on the way, each of independent interest [S unless marked]:**
- Section 2: leading inventories. For every base b (no prime-power hypothesis), fixed forbidden list of size ≤ C,
  h ≤ (1/5 − ε)b: Pr(the first h leading digits of n² and n³ are 2h distinct labels outside the list)
  = (b − |list|)_(2h)/b^(2h)·(1 + O(b^(−1/9))). [R]
- Section 3: low inventories, b a prime power: q_d/p_d = q_T/p_T + O(b^(−2)) uniformly for T ≤ d ≤ L, and q_T/p_T =
  1 + O(b^(−1/2)) [V: read line by line, §3 below].
- Section 4: joint transfer with prescribed exclusions, both ends to depth about L − g (g = ⌈Gb/log b⌉):
  Pr(J) = (b)_m/b^m·(1 + O(b^(−1/9))). [R]
- Section 8 (1): Pr(X) = (b)_(b−L)/b^(b−L)·(1 + O(b^(−1/9))) — the number of roots with all b − L exterior letters
  distinct is the model's, two-sided. And (1a): Pr(A ⊆ D | X) ≤ C_δ·(L)_u/(b)_u for |A| ≤ b^(1−δ). [R]
- Section 9 (1): for fixed u, Pr(A ⊆ D | X) = (L)_u/(b)_u·(1 + O(b^(−1/9))): the unused alphabet is, in its fixed-size
  marginals, a uniform L-subset. (2): ‖(1_D − p)/(1 − p)‖_(U^s(ℤ/b)) ≤ b^(−c) with conditional probability → 1. [V: read]
- Section 15 (dense estimate): any product of bounded digit functions on n², n³ with at least c₀L factors exactly
  (1_D − p)/(1 − p) at cube-middle positions .01L–.99L has root average ≤ N^(−δ), uniformly in D with small U^s norms
  (s ≤ 10^13). [R]

## 2. The method (the chain of ideas)

1. **Scale.** Main term e^(−0.8b)·|A_b|; roots N = b^L = e^(0.2·b·ln b). A digit window of length g = ⌈Gb/log b⌉
   has b^g = e^(Gb) states, so a power saving in the window size is e^(−cGb): with G large, every comparison error
   is below e^(−Db) for any fixed D, and power savings in N are exp(−Θ(b log b)) = exp(−ω(b)). Losses of e^(O(b))
   (2^b alphabets, 4^b unordered outside sets, exp(O(b)) Fourier truncations) are therefore affordable. This is
   the single fact that dissolves the "precision" side of our wall [J].
2. **Leading ends (Section 2).** Continuous model y ↦ f(y) = y^(3/2) for the two leading words; a mixing estimate on
   B×B grid functions with mean zero on coarse cells (Fejér smoothing of slope and offset, van der Corput on
   φ″); a **random-sign trick**: give each label a fair sign; "old pairs positive, new pairs negative" turns the
   distinctness of 2d labels into a product of an old test and a new test times 4^d, which kills cross-collisions
   without an inclusion–exclusion; projecting the new test onto its low k pairs gives exactly the falling-factorial
   ratio. Iterating d → r + k down to a fixed depth gives (1).
3. **Low ends (Section 3).** The same recursion b-adically: n = x + Pz, the next m digits of n², n³ are
   C(x) + (2a, 3a²)z mod B; (a, C(x)) is shown nearly uniform (complete quadratic sums mod P, divisor bound τ(P));
   then only frequencies with denominator > b^k survive centering — this is where the prime-power hypothesis
   enters — and the proportion of a with 2ua + 3va² ≡ 0 is ≤ √(12/q).
4. **Both ends with forbidden lists (Section 4):** a centered progression estimate (4) uniform over 2^b
   inventories and every progression mod b − 1; inclusion bounds Pr(A ⊆ D₀ | J) ≤ C(d)_u/(b)_u.
5. **The unused alphabet is pseudo-random (Section 5):** for an injective sample of t ≈ Gb/log b labels from a
   random D obeying the inclusion bounds, Σ over rationals p/q (q ≤ e^(Cb), gcd(q, b) = 1) of |E e(pS/q)| ≤ b^(−A):
   a coding of each rational by its centered base-b digits, an entropy cost M, Cauchy coefficient bounds on the
   generating function of injections, and a concentration inequality for sets that are only inclusion-dominated.
6. **Central square (Section 6)** and **cube windows next to the middle (Section 7):** comparison lemmas: replacing a
   bounded test F of the 2g square digits around position L by its projection ΠF onto rational characters
   (Section 6), or averaging the g cube digits below L and above 2L independently (Section 7), costs e^(−Db).
   Section 7 uses two Cauchy–Schwarz steps on four translates of the same root (horizontal shift by y < Y,
   vertical by Pz), a vertical-mode lattice count (prime powers again) and stationary phase in t. **No hypothesis on
   the Fourier norm of the test** — this is why the indicator of "all exterior letters distinct" never has to be
   expanded.
7. **Exterior count (Section 8):** classify by unordered low/high label sets (≤ 4^b), apply 6 and 7; the
   central-square test projected by (4) has main term p_s and nonconstant terms bounded under the true law of D by
   Section 5; the three independent factors telescope to (b)_(b−L)/b^(b−L). Then inclusion for D (1a) and
   concentration: D has Fourier bias ≤ C√(log b/b).
8. **Gowers norms and carries (Section 9):** fixed-set inclusion asymptotics ⇒ ‖g_D‖_(U^s) ≤ b^(−c) for typical D;
   a carry transfer matrix lifts per-digit Gowers bounds to products: ‖∏ f_i(x_i)‖_(U^s(ℤ/b^m)) ≤ b^(−ck/2).
9. **Middle ends (Section 10):** the two g-digit ends of the middle can be averaged independently given the whole
   exterior and the actual D (error e^(−Db)); a twisted version: correlations with e(κM/A) of height > E^50000 are
   ≤ E^(−1).
10. **Dense products (Sections 11–15):** Spiegelhofer's method for Thue–Morse along cubes: a Fejér-weighted cubic
    difference, vertical shifts n + P₀m s chosen so 6m x₀/R^42 is near an integer, two Cauchy steps, after which
    every remaining window is an exact linear floor window in z (Section 11 §5); successive removal of nuisance
    windows by shifts with good increments (Sections 13–14); the target factor's U^(s+2) norm, small by 8, gives
    N^(−δ). Equidistribution under the cubic-difference weight (Section 12) supplies the boundary and slope bounds.
11. **Sparse products and reassembly (Sections 16–17):** ∏_i 1_D(z_i) = Σ_I p^(L−|I|)(1 − p)^|I| ∏_(i∈I) h_D(z_i),
    weights ≥ 0 summing to 1 (Lean's `blend_bound`). For |I| ≥ τL: dense estimate. For |I| < τL: choose a cut w so
    that I is sparse near both ends of the core (3), apply one projection Π on a fixed core word y (rationals of
    denominator ≤ e^(Cb) coprime to b); f − Πf is controlled by the twisted estimate (high height) plus a
    low-height Fourier mass bound that uses the sparsity (6). By linearity Σ_I weights·Π(∏ h_D) = Π(∏ 1_D), whose
    value is (1 + o(1))·p^(L−2G)·(ends) pointwise (Section 16, error exp(−Ω(log² b))); the ends are averaged by
    Section 10 (2e). Hence Pr(X, Y, D typical) = (1 + o(1))·Pr(X)·p^L.

**Where the difficulty lies [J].** In the sparse terms: a product with few centered factors is not small, so it
cannot be bounded term by term; the proof needs a single linear operator Π, the same for every cut, so that all
2^L projected terms reassemble into Π of the positive product, which can be computed. The dense side is heavy but
standard in kind (Gowers norms, van der Corput, Spiegelhofer); the exterior is long but each step is a comparison.

## 3. What Lean does not cover: line-by-line check

Lean covers b = 2^s with factor ¼ on A_b. Not covered: (a) odd prime powers; (b) the constant 1 − o(1) (needs the
two-sided forms); (c) classes mod b − 1 other than the sieve. I spent the checking effort there.

| part | what | verdict |
|---|---|---|
| §1 legal interval, admissibility | the band table for j = 0…3, no band for j = 4, digit-sum class nonempty iff b mod 4 ≠ 3, witnesses 0 (b even) and (b − 3)/2 (b ≡ 1 mod 4) | **proved** [V: `legal.py`, exact, every b = 6…200: table, endpoints and class existence agree; witnesses by hand]. Slip: "L = ⌈b/5⌉ = ⌊(b + 3)/5⌋" is false for b ≡ 1 (mod 5) (inadmissible, so harmless) [V] |
| §1 deduction | log of b!L^L/(L!b^b) = −(b − L) + ½ log(b/L) + O(1/L) by Stirling; margin to 0.85b | **proved** [V: by hand] |
| §3 low inventories (prime powers) | the step identity n² ≡ x² + 2xPz, n³ ≡ x³ + 3x²Pz mod b^d; offset energy bound H²/Y + H²τ(P)²/√P; Fejér smoothing to b^(−m/16+o(m)); centered frequencies have q > b^k by the prime-power hypothesis; root proportion ≤ √(12/q); the random-sign identity (E over signs of the projected test is exactly 4^(−d)·P_d/P_(r+k), via E[(Bin(n, ½))_j] = (n)_j 2^(−j)); recursion and geometric tail | **proved** as far as I can see [V: read line by line; the root-count lemma checked exhaustively for q = p^t ≤ 128, p = 2, 3, 5, 7, all 40,967 primitive (u, v): max zeros/√(12q) = 0.577, `plemmas.py`] |
| §3 collisions at fixed depth | u² ≡ u³ (mod p^e) iff u = 1 or p^⌈e/2⌉ ∣ u; multiplicities 2p^s, 3p^(2s); gcd(u(2 − 3u), b) bound; failure O_T(b^(−1/2)) | **proved** [V: the coincidence rule exhaustively for 22,016 pairs (b, u), b = p^e ≤ 5000, p ≤ 13; the rest by hand] |
| §4 centered grid estimate (4) | complete mean of e((2u₀a + 3v₀a²)/q₀) vanishes unless gcd(3v₀, q₀) ∣ 2u₀, then ≤ 12/q₀ in square | **proved** [V: by hand for every prime power (the gcd is ≤ 4 at p = 2, 3 at p = 3, 1 at p ≥ 5); exhaustively for q ≤ 128, p = 2, 3, 5, 7: max |mean|²·q/12 = 0.333] |
| §4 rest, §2, §5, §6, §8 | transfers, rational phases for sampling without replacement, the central square, the exterior count | **not checked line by line** [R]; nothing in them is p-specific beyond τ(·) divisor bounds and coprimality of denominators to b, both valid for every prime power [R] |
| §7 §5 vertical modes | "at least one of A, L is a unit mod p if d > 1" and the count of u with u(A + Lu) ≡ 0 | **proved** [V: by hand; general p] |
| §9.1 low hits at odd p | y² ≡ 1 (mod 2^h): ≤ 4 roots; y³ ≡ 1 (mod 3^h): ≤ 3 roots; slope argument | **proved** [V: by hand; root counts ≤ 4 checked exhaustively for p^h ≤ 10^5, p ≤ 7, r = 2, 3] |
| §9.2–9.3 Gowers norms, carries | Markov from (1); transfer matrix with row sums ≤ b^(−c2^s/2) | **proved** as read [V: read line by line] |
| §10–15 dense estimate | p-specific step: gcd(3jc, W) < R^22 by valuations (§12 §3), valuation of a + j′Q/D₁ (§15 §2) | p-specific steps **proved** [V: by hand]; the rest **not checked** [R] |
| §16 projection | pointwise (1): coding of θ by centered digits, active positions, count of fractions with k nonzero symbols, exp(−Ω(log² b)) | **proved** [V: read line by line] |
| §17 sparse/dense split, reassembly | cut choice (3), (4), Fourier mass (6), shells, dense terms with exterior inclusion–exclusion (2^b), Section 16 with zero-length guards on the core, ends by (2e) | **proved** as read [V: read line by line, given Sections 10 and 15]; Section 16 is invoked with guards of length zero although stated for s = O(b/log b): harmless, the product factors exactly [V] |
| the constant 1 − o(1) | needs §4 and §8 two-sided and §17 (1) | the two-sided steps are as written (comparisons are absolute-value bounds; §4's first assertion uses only fixed-depth failure rates) [R]; **no gap found** |
| classes mod b − 1 | a class indicator is a character sum with coefficient ℓ¹ = 1; each character splits across every cut n = x + Pz | **proved** [V: by hand] |

No gap found. The unchecked parts (§2, §4–§8, §10–§15 outside their p-specific lemmas) are where Lean's 2^s
version, if Z-A's audit passes, is the only check; for odd prime powers they rest on the written text alone [J].

## 4. Against our record

**How the proof gets the lower bound our agenda said no tool gives [J, from §2 above].** Our sentence was: conjecture 3
"needs a lower bound for which no tool exists", because of "single-label resolution on the 3L = 0.6·b middle-regime
output digits" (AGENDA §0), and, for the exterior clause, "no lower bound of any kind" (AGENDA §1; OPEN 2(g)). The
proof does not resolve labels exactly; it computes the relevant probabilities asymptotically, with errors e^(−Db) or
exp(−ω(b)) against a main term e^(−0.8b). Four moves do it:
1. precision is bought with window length Θ(b/log b) and with power savings in N = e^(Θ(b log b)), so e^(O(b))
   losses (summing over 2^b alphabets and 4^b outside sets) are free;
2. the exterior's distinctness is never Fourier-expanded: it is built by recursion over scales with the random-sign
   trick (ends) and by comparison lemmas valid for every bounded test (windows near the cuts);
3. the alphabet D is never fixed in advance: one conditions on the actual D with error e^(−100b) per D, and proves
   that D is pseudo-random (inclusion asymptotics, Fourier bias √(log b/b), small Gowers norms);
4. the middle product is expanded in centered factors with convex weights; dense terms die by Gowers norms, sparse
   terms are projected by one common operator and reassembled.

**Sentences it contradicts or refines.**
- AGENDA-2026-12-21 §0, "One wall, two faces. Conjectures 1 to 4 are all blocked by the same thing": **contradicted
  for conjecture 3** (if the proof stands). Refined: the wall's two faces as stated, (H) exact evaluation in
  |P|^(1−δ) operations and (O) listing, are untouched — they concern algorithms; conjecture 3 needed approximate
  counts, and those are reachable. Conjecture 1 still needs counts of nice numbers (§5).
- AGENDA §1, conjecture 3: "By judgment: out of reach"; "there is, in the record, no lower bound of any kind: not
  e^(−Cb)·|A_b| for any C, and not the existence of a single root with all 4L exterior letters distinct in a large
  base": **contradicted**: Lean (b = 2^s, subject to Z-A) gives ≥ ½ of the model's count of exterior-distinct roots;
  the paper gives the model's count two-sided for admissible prime powers (Section 8 (1)).
- `DAN12/C2/ASSESSMENT.md` §1.2, "Every limit law is a bound on |F| for h = e(θ·d) or block indicators": **refined**:
  the dense estimate (Section 15) is a limit law with power saving for F with Θ(b) simultaneous centered tests
  h = (1_D − p)/(1 − p) at middle positions, arbitrary bounded functions elsewhere. "(H) is not proved" and R1 ("an
  exact evaluation for about b simultaneous digit tests") are **unchanged**: nothing here is exact or algorithmic.
- ASSESSMENT §1.3 item 5 ("the middle is uniform given any event on the two ends, for up to about b/(10⁴·log₂ b)
  positions"): **refined**: Section 10 (2e) averages the two middle ends of length w ∈ [.01L, .03L] independently
  given the whole exterior and the actual D, for prime powers, asymptotically [S].
- OPEN 2(g) item 3 ("the open core is the exterior clause … no lower bound of any kind"): **contradicted** (as above).
- DEAD-ENDS §3a, the "[P/M]" bullet ("For the actual leftover sets it fails three times over"): the three failures
  are of that Fourier route and stay true as such; the proof **avoids each**: (i) Fourier mass 1.8·√b per digit — no
  ℓ¹ mass is used, only Gowers norms and the convex expansion; (ii) "fixing the set costs C(b, L)" — the set is not
  fixed, it is conditioned on; (iii) "the indicator of all exterior letters distinct has Fourier mass about
  b^(0.4b)" — the indicator is handled by recursion and norm-free comparisons.
- C3.1 (separation alone, exp(−0.624b), prime powers) and C6E.2(i): **superseded** for large admissible prime
  powers by the joint statement; their remark "this fixed-M route cannot reach the joint statement (model cost
  1.300 > 0.85)" stays true of that route. W1 (e^(−0.1b) for the low ⌊b/10⌋ digits, every b ≥ 16): overlaps; W1 is
  explicit and for every base, Section 3 is asymptotic and for prime powers.
- C3.2 (Fourier certification by sets of small Wiener norm): consistent; the proof never certifies D by its Wiener
  norm.
- ROUND2 Theorem 3 (no progression longer than 2^(O(b)) has all cube digits above αL affine): **consistent**: the
  proof linearises along progressions of length R = b^(10⁻⁷L) = 2^(Θ(b log b)), but only the cube positions with
  place value below P² = N²/R², i.e. below 2L − 2·10⁻⁷L (the whole middle .01L–.99L lies there); the top band is
  removed by Cauchy–Schwarz in the Fejér frequency, not by affine control [R, J].

**The barrier of `MB/PROOF.md`.** MB.1: a law matching the uniform model on every label-symmetric statistic of degree
< D can put pandigital mass 0 (the lower-bound face) or up to e^(−0.85b) (Theorem 6), and at most about e^(−0.312b);
so such statistics cannot certify a lower bound. The paper states the same fact for its own event in Section 1 ("Why
this scale arises": a density 1 − ∏ g(z_i) with all proper marginals uniform gives D^L no mass). **Consistent** [J]:
the proof uses no bounded-degree statistic; its information is arithmetic and of every order (products over Θ(b)
positions, controlled through the polynomial maps n ↦ n², n³ by Weyl/van der Corput sums and Gowers norms). MB.1 is
also about the pandigital event, which the paper does not touch. Nothing in the paper conflicts with MB's upper
bound either: the paper's only upper bounds are the two-sided exterior asymptotics, which concern a different event.

## 5. What transfers

| target | verdict | first statement | kill criterion |
|---|---|---|---|
| **tail law (P2)** and **both ends (P3)** | **transfers directly; the most useful item** [J] | (a) For every prime power b ≥ b₀ and every 1 ≤ k ≤ (b − 1)/2: T_k(b) = b^k·(b)_(2k)/b^(2k)·(1 + O(b^(−1/2))). Section 3 states it for k ≤ L with hypothesis b − 2k ≥ b/10; by my reading that hypothesis is used only for p_d ≥ 10^(−2d), and p_d = ∏_(i<2d)(1 − i/b) ≥ e^(−2d) holds for all 2d ≤ b (left Riemann sum of ln(1 − t)), so the step error 4^d·e^(2d)·b^(−m/32+o(m)) is still ≤ b^(−d/300) once ln b ≳ 3000 [J, my argument]. Hence tail-nice residues exist for every prime b ≥ b₀ (not for every b ≥ 5). (b) P3: Section 2 (every base) and Sections 4, 8 (prime powers) give the ends and the whole exterior. (c) Corollary: #{nice n ∈ A_b} ≤ #(X ∩ A_b) = |A_b|·e^(bG(0.8)+O(log b)) = |A_b|·e^(−(0.478+o(1))b) for large admissible prime powers (nice numbers exist only there), against TB's e^(−0.0467b). First step: one referee leg on Section 3 with my extension (⅓ point), exact T_k at small primes already in hand (0.90–1.02 at every depth, primes 11–37, AGENDA §2 B (ii) [R]). | a step of Section 3 that needs b − 2k ≥ εb beyond p_d's lower bound; or the offset energy bound failing for some prime power |
| **conjecture 1** (Q₁ ≤ m(m−1)Q₀, b = 2^k) | **nothing directly** [J] | Q₀ counts nice numbers; it needs the piece missing for existence (next row). Pair-balance is a multiset condition on the whole word, not a product of single-digit functions. | — |
| **existence of a nice number in large bases** | **nothing given; the missing piece is precise** [J, my argument, unchecked] | Missing: a lower bound for "the middle is a permutation of D" given X and Y, at the model rate L!/L^L ≈ e^(−L). Injectivity is a pair constraint. Its single-digit expansions: Ryser over S ⊆ D needs relative error ≈ e^(−1.31L) in the main terms, while Section 16's projection gives exp(−Ω(log² b)) (intrinsic to the rational cutoff e^(Cb)); Glynn's signs, 1[perm] = E_δ ∏_(k∈D)δ_k ∏_i δ(z_i)1_D(z_i), have weights summing to 1, but the dense estimate needs per-digit U^s norms ≤ b^(−a₀) and the sign vectors failing that have mass exp(−b^(1−o(1))), far above the e^(−0.2b) that would make them negligible. First statement to aim at: **a version of Section 15 whose per-digit hypothesis is a constant bound ‖g‖_(U^s) ≤ 1 − η instead of b^(−a₀)**; with it the Glynn route would need only the projected main term of the full permutation indicator (Section 5's rational phases for an injective sample, extended from t = o(b) to t ≈ L, keeping the frequencies q ∣ b − 1, which carry the digit-sum constraint). | the constant-bias dense estimate fails in a model: if products of L/s₀ digit factors with per-digit Gowers norm 1 − η have U^(s+2) norm only e^(−Θ(L)), not b^(−Θ(L)), then the loss (16/τ)^(s/2) = R^(Θ(1)) in Section 15 (4) swamps it (R = b^(10⁻⁷L)) — this looks likely, so I expect the route to die at its first step |
| **explicit construction** (a root with X and Y in poly(b) time) | **nothing** [J] | The paper is an averaging argument over b^L roots; it gives a density e^(−0.8b), i.e. a randomized search with e^(0.8b) expected trials, and no derandomisation. Nothing in the main paper supports "more useful constructively". Our C6B.2 lane calculus (explicit, 4b/5 − 281·b^(2/3) distinct exterior values) remains the only constructive line, and the paper has no tool for its b^(2/3) defects. | — |
| **conjecture 2** (listing in b^((1/2−ε)L)) | **nothing** [J] | Asymptotic counts do not list; the dense estimate is an approximation, not an exact evaluation, so R1 is not met. The model remark that the literal statement fails above b ≈ 2.2·10⁴ still needs a lower bound on nice numbers. | — |
| **conjecture 4** (end-passing pairs in M^(2−δ) + Z) | **nothing** [J] | Algorithmic. Sections 2–4 could turn our model estimate of the output size Z into an asymptotic theorem, which changes nothing at bases 60–100. | — |
| **search at bases 60–100** | **nothing** [J] | Every statement is asymptotic and ineffective (Lean: b ≥ 2^(10^15); Gowers degree up to 10^13, R = b^(10⁻⁷L)); no algorithm, no pruning rule. The nice-count upper bound e^(−0.478b) is asymptotic and the search counts its lists exactly already. | — |

## 6. Sentences of our public files that must change

(The status of conjecture 3 waits for Z-A; wording below says "proved in Lean elsewhere" with that reservation. The
outside work is credited as: zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`.)

**`README.md`**
1. Table, l. 52: "| 3 | many roots have distinct exterior letters and a disjoint cube middle | open; judged out of
   reach here |" → "| 3 | … | proved in Lean elsewhere (b = 2ᵏ; audit here pending); in writing for prime powers |".
2. L. 68, 82, 102, 121 (the "Shared obstruction" bullet under conjectures 1, 2, 3, 4): "conjectures 1 to 4 share one
   obstruction, single-label resolution on the 3L = 0.6·b middle-regime output digits …" → under 1, 2, 4: "conjectures
   1, 2 and 4 share one obstruction (a judgment), exact single-label resolution on the 3L = 0.6·b middle-regime output
   digits …; conjecture 3, which needs only approximate counts, was proved past it elsewhere (section 3)". Under 3:
   delete the bullet.
3. L. 101: "**Status:** open; assessed as out of reach of the tools here (a judgement)." → "**Status:** proved in Lean
   elsewhere for b = 2ᵏ (zeolite311, Nice3-proof @ 389b0ab; `Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3`;
   audit here pending), with ¼ of the model rate and an ineffective threshold (b ≥ 2^(10^15) at least); a written
   proof there (read once here, no gap found) gives (1 − o(1)) of the model rate b!L^L/(L!b^b) for every admissible
   prime power. Our own assessment had judged it out of reach of our tools."
4. L. 103: "the first explicit object of the kind the conjecture asks about. It proves nothing about conjecture 3 (one
   root, o(b) defects)." → keep, but "It proves nothing about conjecture 3" → "It is not needed for conjecture 3
   (proved elsewhere by averaging); it remains the only explicit construction here". (Z-B2 may refine.)
5. L. 104–105: "In writing: the prescription trees control 12 % of the exponent; the rest is a large-deviation event on
   0.6·b middle digits whose Fourier mass is far beyond the method of conjecture 10." → "In writing (our 2026-12-12
   assessment, now superseded): the prescription trees control 12 % of the exponent, and the method of conjecture 10
   cannot reach the rest; the outside proof gets it with comparison lemmas, Gowers norms and a rational projection
   instead."
6. L. 108–112 (the partial result C6E.2(i) and C3.1): append to each: "superseded for large admissible prime powers by
   the outside proof (in writing), which gives both clauses jointly at the model rate".
7. L. 83 (TB.1, TB.2), after "… the constant not given)": add "Asymptotically much stronger, for large admissible
   prime powers (the only bases with nice numbers among prime powers): #nice ≤ |A_b|·e^(−(0.478+o(1))b), from the
   outside proof's count of roots with distinct exterior (zeolite311, Nice3-proof, paper §8 (1); written, not in Lean;
   read once here)."

**`OPEN.md`**
8. P2 (l. 182): "(P2) The tail law. T_k(b) = bᵏ·exp(b·G(2k/b) + o(b)) uniformly in k ≤ (b − 1)/2 for prime b; existence
   of a tail-nice residue for every prime b ≥ 5." → prefix "**Answered asymptotically elsewhere (pending one referee
   here):** for prime powers b ≥ b₀, T_k = bᵏ·(b)_(2k)/b^(2k)·(1 + O(b^(−1/2))) for k ≤ L (zeolite311, Nice3-proof,
   paper §3), and by the same argument for every k ≤ (b − 1)/2 (our reading, `Z3/READING-PAPER.md` §5); tail-nice
   residues for every prime b ≥ b₀. Still open: an explicit b₀, every prime b ≥ 5, Lean."
9. P3 (l. 188): prefix "**Answered asymptotically elsewhere:** leading inventories in every base (paper §2), both ends
   and the whole exterior for prime powers (§§4, 8). Open: finite b, the first overlap layers at finite b."
10. 2(g), l. 240: "Open; by judgment all four stand behind one obstruction" → "1, 2 and 4 open; by judgment these three
    stand behind one obstruction (exact single-label resolution …). 3 is proved in Lean elsewhere (audit pending)."
11. 2(g) item 3, l. 249–252: replace "the open core is the exterior clause: the two digit trees produce 2L of the 4L
    exterior letters, and for the other 2L there is no lower bound of any kind (not e^(−Cb)·|A_b| for any C); …" by
    "proved in Lean elsewhere for b = 2ᵏ (zeolite311, Nice3-proof @ 389b0ab; audit pending) and in writing for every
    admissible prime power at the model rate; the exterior clause alone holds at the model rate, two-sided (paper
    §8 (1)). Left here: Lean for odd prime powers and for the constant 1 − o(1); nice numbers themselves (the middle
    may repeat letters there)."

**`DEAD-ENDS.md`**
12. §3a title "Conjecture 3: assessed, out of reach of these tools" → "Conjecture 3: our routes, which failed (the
    conjecture was proved elsewhere)", and a first line: "Proved in Lean elsewhere for b = 2ᵏ, in writing for
    admissible prime powers (zeolite311, Nice3-proof @ 389b0ab; audit pending). What follows is why our routes failed."
13. §3a "[P/M] … For the actual leftover sets it fails three times over: …" → keep, and add: "The outside proof avoids
    all three: no Fourier ℓ¹ mass (Gowers norms of 1_D − p and a convex centered expansion), no fixed set (conditioning
    on the actual unused set with error e^(−100b) per set), and no Fourier expansion of exterior distinctness
    (recursion over scales and norm-free comparison lemmas)."
14. §3a last bullet ("Weaker statements within reach: …"): add "superseded asymptotically for prime powers by the
    outside proof; W1 remains the only explicit, every-base statement."

**`RESULTS.md`**: no sentence is wrong (it lists our results only). Optional: none needed unless the program
lists results proved elsewhere.

**`DAN12/README.md`**
15. L. 23 (table) and l. 67 ("**Status:** open; judged out of reach here.") → as items 1 and 3.
16. L. 39, 52, 68, 84 (Shared obstruction) → as item 2.
17. L. 72 ("**assessed 2026-12-12 as out of reach** …") → prefix "superseded: proved elsewhere (above);".
18. L. 73–74 (C6E.2(i), C3.1) → as item 6.
19. L. 77 ("**Angles not yet tried:** the exterior clause by itself: … there is no lower bound of any kind …") → "Done
    elsewhere: the exterior clause at the model rate, two-sided (paper §8 (1)); nothing left here but Lean for odd
    prime powers."

## Files

- `Z3/b1/legal.py`, `legal.out`: legal-interval table, admissibility and digit-sum classes for b = 6…200; the
  units-digit coincidence rule of §3.
- `Z3/b1/plemmas.py`, `plemmas.out`: the prime-power lemmas of §3 and §4 for q = p^t ≤ 128, p = 2, 3, 5, 7; root
  counts of §9.1.
