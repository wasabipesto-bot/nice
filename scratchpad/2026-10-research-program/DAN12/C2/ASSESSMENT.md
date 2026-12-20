# Conjecture 2 (listing nice numbers faster): assessment before any fifth round

*Written 2026-12-20 18:12 UTC by one assessor agent; amended 2026-12-20 18:43 UTC after an independent referee's report
(`CHECK-LEMMA2.md`). An assessment: the problem was not attempted. Verdict in §5: **park** (unchanged).*

## Amendment after the referee's report (2026-12-20 18:43 UTC)

The referee (`CHECK-LEMMA2.md`, own code in `check/`) found Lemma 2 proved as stated, three of my inferences from it
wider than what it proves, and Lemma 3 proved with two wording repairs. I accept every point. What changed:

1. **The reach of Lemma 2** (§0, §1.3 item 4, §2.1, §2.3, rows A1 and A2 of §3, §5). It closes by proof only the
   certificates "main term + one size bound per Fourier mode" (in any abelian representation, the histogram torus of
   the local limit laws included). For a certificate with an exact part it gives two *necessary* conditions, and the
   binding one is the mass (the exact part must carry more than (T − 1)/2 of the ℓ¹ mass), not the "view": two
   characters can give the complete view while the value stays near T. That evaluating half the mass costs as much
   as the trees is a judgment resting on measurements at bases 12–20; it is now labelled so. My sentence "a
   Fourier-analytic decision method is a view method" is withdrawn.
2. **Aggregate error bounds are outside Lemma 2.** Accepted. New Lemma 2b (§2.1) settles one part of that class:
   a remainder bound that is blind to the phases of the coefficients, or of the sums, is no better than the
   per-mode one. The rest is the new **angle G** (§3), with a first experiment run under a criterion fixed
   beforehand (`G/PLAN.md`, `G/RESULTS.md`) and a new Lemma 4. A3 is now listed as one instance of G.
3. **Lemma 3**: 0 ≤ r < b^k; the fibre clause holds for k ≤ p < f only. Its consequence is restricted to those
   positions, and angle B says what rests on Lemma 3, on X2 and on `E3`.
4. **One remark, not a disagreement.** The referee's aggregate bound of 0.768 is the exact modulus of the remainder
   (main term + |Z − main term| with Z = 0). It marks where the class of Lemma 2 ends; it is not a bound anyone could
   derive without already knowing Z. Angle G asks which aggregate bounds can be derived.
5. **Verdict unchanged: park.** The natural kinds of angle G are closed by proof (phase-blind bounds; Lemma 2b,
   which no referee has read yet) or by their scaling with the base (smoothed counts, measured at bases 12–29).
   What stays open is named in §5 (R6).

The file is now longer than the 400 lines the brief asked for, by this section, Lemma 2b and angle G (about 170
lines); the experiment's detail is in `G/RESULTS.md`.

Read for the original: `DAN12/README.md` (conjectures 2, 4), `LEDGER.md` (N5, BX, CEIL, CX, G2), `EXPERIMENTS.md`
(BX.1–BX.5, BX.2a, N5.1, CEIL.1, EDGE.1, LADDER.1, C10.2, C10.6, C10.7, C12.42, C12.72, C6A.1), `N5/REVIEW.md`,
`BX/ROUND3.md`, `PUSH24/X/BRIEF.md`, `PUSH24/X/X4/NOTES.md`, `ADVISOR/2026-12-01-middle-join.md`,
`ADVISOR/2026-12-12-subexp.md`, `ADVISOR/2026-12-14-conj2alias.md`, `PUBLIC/DEAD-ENDS.md` §§1–2,
`PUSH24/XII15/PROOF.md` (§§0–3, 7), `PUSH24/XII16/PROOF.md` (§0), and the conjecture's own text
(`../2026-11-external/dan-1130/conjectures/README.md`, items 2 and 4).

Labels: **[P]** proved (place given), **[L]** proved in Lean, **[M]** measured, **[J]** a judgment or a model estimate.
New here: Lemmas 1, 2, 2b, 4 with their proofs (Lemma 2 and 3 checked by the referee; 2b and 4 by nobody but me);
Lemma 3 restates the coset fact of `PUSH24/X/X3/NOTES.md`; the experiment of angle G.

## 0. In short

- The methods do not stand at b^(L/2). They stand at N_b·e^(−cb) = b^(L(1−o(1))): base 64 costs 1.7·10¹⁹ pair tests
  against b^(L/2) = 10^11.7. The conjecture asks for something below even the half-length lists.
- The obstacle is one statement: nobody can evaluate, for a set of candidates, any function of the *middle* output
  digits without evaluating it member by member. Counting methods need exact values of digit-product sums along n²
  and n³ (statement (H), §1.2); listing methods need a join through the middle block of a product (statement (O)).
- Every new tool estimates the *size* of such sums; a decision needs their *value*. Proved (Lemma 2): a certificate
  "main term + one size bound per Fourier mode" is at least 1 at every base, in every Fourier representation; with
  an exact part, that part must carry more than half of the ℓ¹ mass. Measured (X4.3, bases 12–20): that takes 10³–10⁹
  sums per candidate. Error bounds taken in aggregate escape Lemma 2: those blind to phases are no better
  (Lemma 2b, proved); smoothed counts of bounded order stay a fixed share of the candidate set and the order they
  need grows with the base (angle G, measured at bases 12–29). No other bound of that class is in hand.
- Theorem S works on roots whose digit phases are polynomial in the position (two constant runs); the search's digit
  trees already discard those. The limit laws and `E3` prove the uniform model, which is the premise of the wall.
- Practical question: no. Verdict: park, with six reopening conditions (§5).

## 1. The obstacle

### 1.1 Where the methods stand (the "b^(L/2)" of the brief is the size of a list, not the cost)

The statement: "There are ε > 0 and an algorithm, with a proven running time, that lists every nice number of base b
in b^((1/2−ε)L+o(L)) bit operations", L = ⌊(b + 3)/5⌋. Its page adds that every known method "costs at least b^(L/2)".
At least, and in fact far more:

| quantity | base 64 | large b (uniform-digit model) | source |
|---|---|---|---|
| candidates N_b | 10^22.6 | b^L up to bounded factors | BX.4 |
| pair tests of the present join | 1.7·10¹⁹ | N_b·e^(−cb), c ≤ 2·I(0.4) = 0.187 | BX.3 [M]; BX.4 [J] |
| pairs passing both certified ends (37 digits) | 1.3·10¹⁶ | | BX.3 [M] |
| n with both ends certified to full depth (52 digits) | about 10⁹ | N_b·e^(−0.478b), I(0.8) = 0.478 | BX.3 [J] |
| a half-length list, b^(L/2) | 10^11.7 | b^(L/2) | |
| the conjecture's target | below 10^11.7 | b^((1/2−ε)L) | |
| nice numbers expected | 1.2·10⁻⁴ | N_b·e^(−b)·b^O(1) | BX.3 [J] |

(I(u) = u + (1 − u)·ln(1 − u).) Three gaps follow, and they are different problems.

- **G0, inside the "view" model** (pair tests → the 10⁹ line; rates 0.187 → 0.478). An orthogonal-vectors problem
  on digit masks. At the live bases it is closed by measurement: a perfect skip test is worth ×1.99, every exact
  order, key or skip ×1.18 at most, ×1.36 with free auxiliary data (CEIL.1, BX.2a [M]). Asymptotically it is not a
  mathematical question: disjointness of masks in an alphabet of b labels can be reported in about b·2^b operations
  per unit plus the output, by partial sums over the subset lattice (a classical technique; from memory, not in our
  records, unverified), which beats pair testing once b^(L−o) exceeds 2^b·b·e^(0.19b) at overlap o ≈ 0.4·L, that is
  for ln b ≳ 7, b of order 10³ [J: my arithmetic in the model]. At b = 64, 2^b equals the pair count (BX.5).
- **G1, from the view floor N_b·e^(−0.478b) to b^(L/2).** Needs a test on the middle digits applied to many pairs at
  once. This is conjecture 4 with δ → 1 and a pass test strong enough to keep Z small. Nothing known either way.
- **G2, below b^(L/2).** The half-length lists cannot even be written. And see Lemma 1.

**Lemma 1 (output size) [P].** If the number Z_b of nice numbers satisfies Z_b ≥ b^(L/2) for infinitely many b, the
literal statement fails for every ε > 0. *Proof.* Listing takes at least one operation per number listed, and
b^((1/2−ε)L+o(L)) < b^(L/2) for large L. ∎ Under the uniform model E Z_b = N_b·e^(−b)·b^O(1) ≥ b^(L/2) as soon as
(L/2)·ln b ≥ b·(1 + o(1)), i.e. ln b ≳ 10, b ≳ 2.2·10⁴. This is the record's remark (BX.4), and it stays **[J]**:
to make it a theorem one needs Z_b ≥ b^(L/2), a tiny share b^(−L/2) of the model's count, but still the existence
of nice numbers in large bases. No tool gives one: the proved ladder stops at parts of size b^(1−δ) with δ small
(C10.2, C10.6) or at m ≤ b^(1/447) blocks (LADDER.1), and the conjectures' own H4 remark says statistics of that
kind cannot reach single labels. So the literal conjecture is *believed false* for large b and *finite* below;
the readings with content are "b^((1/2−ε)L) plus output" and "a cost far below Z at bases 60–200" (BX.4).

### 1.2 The obstacle as a mathematical statement

Write n = x·B + y (high part, low part). The low digits of n², n³ are functions of y, the leading digits functions
of x; the rest, the *middle* digits m(x, y), depend on both. Two statements, one per kind of method:

- **(O), for listing methods.** *Given the surviving lists X and Y (entries whose own certified digits are distinct),
  list the pairs (x, y) for which m(x, y) completes a permutation, in time o(#{pairs with disjoint certificates})
  plus output.* What would have to be decided without listing: for a sub-rectangle X′ × Y′, that no pair in it has
  admissible middle digits. Every handle known on m: positions inside the overlap zone are the low tree continued
  (X2 [P]); leading positions are the high tree; over a subtree, a digit below its free range takes every value of
  a coset (Lemma 3 below; X3 [P]); above that range the digits are jointly uniform (`E3` [L] for b ≥ 2^100; [M] to
  10⁻⁴ per digit at b ≤ 62). For arbitrary lists the simplest relative of (O) is as hard as Hopcroft's problem
  (advisor 12-01, reduction checked [P]); for our lists there is no algorithm and no lower bound.
- **(H), for counting and decision methods.** For functions h_p, h′_q of one digit with |h| ≤ 1 put
  **F(P) = Σ_{n∈P} ∏_p h_p(digit p of n²)·∏_q h′_q(digit q of n³)**. *No algorithm computes F(P) exactly, for P an
  interval or a rectangle X′ × Y′, in |P|^(1−δ) operations*, except when the h involve only positions the trees
  certify. Every exact identity for the number of nice n is a signed sum of such F: Ryser (h = indicators of a
  digit set, 2^b terms), parity (h = ±1, 2^b terms; BX.5), a Vandermonde determinant in the digits (h_p(d) = d^σ(p),
  b! terms). Every limit law is a bound on |F| for h = e(θ·d) or block indicators. (H) is not proved; [M] the kernel
  of F across the split is full rank and as flat as a random matrix at 13 of 13 (base, split) pairs (BX.5). The
  first instance with two phases, the pair-collision count #{n ∈ P : digit p of n² = digit q of n³} for middle p, q,
  already has no sublinear exact method that I know of [J]. (A single digit of the square is not the obstacle: over an
  interval of n its count is a lattice-point count under a parabola of curvature 2/b^(p+1), which stepping methods
  should handle in sublinear time [J, not checked]; the refutation in the 12-01 consultation concerns curvature of
  order 1, the cube's case over a subtree. But a single digit is uniform anyway, so that count decides nothing.)

**Lemma 3 (a digit just above a low node, over a subtree) [P; referee: proved, with the two repairs made here].**
Let b ≥ 2, k ≥ 1, f ≥ k + 1, 0 ≤ r < b^k, r₀ = r mod b, and P = {n ∈ [N₀, N₀ + b^f) : n ≡ r (mod b^k)} with b^f | N₀.
For e ∈ {2, 3}, digit k of n^e equals (c_e + e·r₀^(e−1)·d) mod b, where d is digit k of n and c_e = ⌊r^e/b^k⌋ mod b.
So on P it takes exactly b/gcd(e·r₀^(e−1), b) values, each equally often; the same holds at every position p with
k ≤ p < f on each fibre of n mod b^p (for p < k the digit is constant on P). *Proof.* n = r + d·b^k + t·b^(k+1), so
n^e ≡ r^e + e·r^(e−1)·d·b^k (mod b^(k+1)), the other terms carrying b^(2k) or b^(k+1); divide by b^k. ∎ (The referee's
exhaustive check: 2,972,232 evaluations, no failure.) So at the positions k ≤ p < f no bound "over a subtree",
p-adic, real or mixed, restricts a digit beyond that coset (worth 1.8 % and 0.7 % of pairs at bases 64 and 65,
X3 [M]). The lemma says nothing about middle positions above f; there the record's answer is X2 [P] for the
overlap zone and `E3` [L, b ≥ 2^100] or BX.1 [M, b ≤ 62] beyond it. With that division of labour the question left
open in the README under conjecture 4 ("is there a p-adic or mixed bound that does?") is answered: no.

### 1.3 What is proved, what is a model, what is experience

**Theorems** (none is a lower bound for all algorithms, and none can be expected: BX.3 says why).

1. A digit is a function of a suffix of n or of its leading part, so a set on which it is constant is a union of
   nodes of the two trees [P: N5, BX.3; wording corrected 11-30: a gap coincidence has probability about 1/(63·64)
   per pair and position at base 64].
2. A list entry certifies at most two output digits per fixed digit; more only through the overlap [P: N5 §B].
3. Every batch test on the bilinear structure is the low tree deepened [P: X2]; over a subtree a digit below the
   free range is known only up to a coset [P: X3; Lemma 3].
4. A certificate "main term + one size bound per Fourier mode" never proves a set empty [P: X4.1; Lemma 2 (i)]. A
   certificate with an exact part must evaluate exactly modes carrying more than (T − 1)/2 of the ℓ¹ mass
   [P: Lemma 2 (ii)]. A remainder bound blind to the phases of the coefficients or of the sums is no better than the
   per-mode one [P: Lemma 2b]. A smoothed count of order d ≤ L + 1 does not certify a set of b^L strings with
   uniform low-order counts [P: Lemma 4, prime-power b].
5. The middle is uniform given any event on the two ends, for up to about b/(10⁴·log₂ b) positions and a long
   enough gap of free digits [L: EDGE.1 `E1`, `E3`, b ≥ 2^100]. At b ≤ 62 the same is [M] to 10⁻⁴ per digit (BX.1).
6. A histogram checksum into an abelian group factors through the digit sum or has separation rank b^Ω(L)
   [P: lemma of an outside model, checked here; asymptotic, vacuous below about 35 blocks of digits]. At bases
   12–25 the rank is full in 13 of 13 cases [M].
7. For arbitrary lists, an interval test on frac(xy/B) encodes point–line incidences [P: the reduction; the
   hardness of that problem is itself a lower bound in a model only, as our record cites it].
8. Overlap exchange: k extra certified digits per low entry compete with b^⌈k/2⌉ [P up to the uniform model;
   M at base 40].
9. In the view model the flat join is within ×1.03–1.11 of the exact optimum at bases 20–33 [P inside the model]:
   **a lower bound in a model**.

**Model-based judgments.** The floors and rates of §1.1 beyond the two measured lines; "the cost per expected find
grows with the base" (N5 §D); the literal exponent failing above b ≈ 2.2·10⁴ (Lemma 1 needs Z_b ≥ b^(L/2)); that
evaluating half of the ℓ¹ mass exactly costs as much as the trees beyond the bases where it was measured.

**Experience: failures of particular attempts [M].** Lattices (232 of 232 pairs lose), exact cover and SAT, the
hunt for hidden structure, pairing orders, keys, skips and signatures, resonant progressions as a prefilter, root
cells (×1.136 against a bar of ×1.15), ordering by odds (≤ 2 %), the count of frequencies an exact truncation needs
(10³–10⁹ per point at bases 12–20), the Subset Sum checksum method, and now smoothed counts of bounded order at
bases 12–29 (angle G).

## 2. What the new tools change

### 2.1 Lemma 2: what it settles and what it does not

Setting (any finite abelian group G and any map π work; here G = ℤ/N₂ × ℤ/N₃ with N_e = b^(w_e) and
π(n) = (n² mod N₂, n³ mod N₃)): E ⊆ G any event (for niceness, the pairs whose digit strings form a permutation);
1_E = Σ_χ c_χ·χ over the characters of G; P a finite set of integers; S(χ) = Σ_{n∈P} χ(π(n));
Z_v = #{n ∈ P : π(n) + v ∈ E} for v ∈ G, so Z = Z₀ is the count wanted. A *mixed certificate* evaluates exactly the
terms of a set 𝔐 of characters and bounds each other sum separately by a number s_χ ≥ |S(χ)|:

 U(𝔐) = Re Σ_{χ∈𝔐} c_χ·S(χ) + Σ_{χ∉𝔐} |c_χ|·s_χ ≥ Z, and it proves Z = 0 when U(𝔐) < 1.

Put T = Σ_χ |c_χ|·|S(χ)|, T_𝔐 the same sum over 𝔐, η_𝔐(v) = max_{χ∈𝔐} |χ(v) − 1| and 𝔐^⊥ = {v : χ(v) = 1 for all
χ ∈ 𝔐}.

**Lemma 2 [P; referee: proved as stated].** (i) T ≥ max_v Z_v, and max_v Z_v ≥ 1 when P and E are non-empty (X4.1).
(ii) U(𝔐) ≥ T − 2·T_𝔐. (iii) U(𝔐) ≥ Z_v − η_𝔐(v)·T_𝔐 for every v ∈ G; in particular U(𝔐) ≥ max{Z_v : v ∈ 𝔐^⊥}.
(iv) If M ≥ 1_E is a real function on G with Fourier support in 𝔐 (a majorant), then
Σ_{n∈P} M(π(n)) ≥ Z_v − η_𝔐(v)·Σ_{χ∈𝔐} |M̂(χ)|·|S(χ)| for every v, hence ≥ max{Z_v : v ∈ 𝔐^⊥}.

*Proof.* Expanding 1_E(π(n) + v) gives Z_v = Σ_χ c_χ·χ(v)·S(χ). (i) |Z_v| ≤ T; for n₀ ∈ P, e ∈ E and v = e − π(n₀),
Z_v ≥ 1. (ii) U(𝔐) ≥ T − Σ_{χ∈𝔐} (|c_χS(χ)| − Re c_χS(χ)) ≥ T − 2T_𝔐. (iii) Z_v is real, so
Z_v = Re Σ_𝔐 c_χS(χ) + Re Σ_𝔐 c_χ(χ(v) − 1)S(χ) + Re Σ_{χ∉𝔐} c_χχ(v)S(χ) ≤ U(𝔐) + η_𝔐(v)·T_𝔐; on 𝔐^⊥, η = 0.
(iv) Σ_P M(π(n) + v) ≥ Z_v, and it differs from Σ_P M(π(n)) by at most η_𝔐(v)·Σ_𝔐 |M̂(χ)||S(χ)|. ∎

Checks: mine, `check_lemma2.py` (32 cases in ℤ/25 × ℤ/25, 0 violations of (i)–(iii)); the referee's, independent
(`check/recheck.py`: 741,364 certificates enumerated exhaustively in seven small groups and 66 structured cases
including the digit group, 0 violations, (iv) included).

**What it settles, at the strength the referee grants.**
1. *Main term plus one size bound per mode* (𝔐 = the trivial character): U ≥ max_v Z_v ≥ 1, always [P]. However
   sharp the Weyl, inverse-theorem or local-limit input, such a certificate is at least the largest count over
   shifted copies of the event. It holds in every abelian representation. On the histogram torus where local limit
   laws are proved it reads ∫|S(θ)|dθ ≥ max_h #{n ∈ P : histogram of n = h} ≥ 1. This is a property of the form, not
   of the size of the error terms at base 64.
2. *With an exact part, two necessary conditions* [P]. By (iii), every n ∈ P must be excluded by the values at n of
   the exactly evaluated characters (the coset π(n) + 𝔐^⊥ misses E). By (ii), the exact part must carry more than
   (T − 1)/2 of the ℓ¹ mass. The first can be vacuous: two characters generating the dual group give the complete
   view while U stays near T (the referee's case: U = 301.8 with T_𝔐 = 0.66 of T = 302.8). **The second is the one
   that binds.**
3. *What that costs is measured, not proved.* T is 17–3,400 at bases 12–20 and spread over essentially all
   frequencies; an exact truncation needs 10³–10⁹ times more frequencies than P has points (X4.3 [M]). Beyond those
   bases it is **[J]** that half the mass cannot be had for less than the trees cost: a character of high level is
   a function of all of n, and single quadratic sums over an interval have fast exact evaluations (from memory,
   unverified), so the cost per sum is not the obstacle; their number is. For subgroups the view is a coarsening of
   the low tree (each χ∘π is a function of n mod b^j, j the level of χ [P]) and low frequencies give the high tree
   (X4.2 [P/M]); for other sets of characters I have no proof.

**What it does not settle: error bounds taken in aggregate.** If the whole remainder R = Σ_{χ∉𝔐} c_χS(χ), or blocks
of it, is bounded by one number ρ ≥ |R| rather than mode by mode, the proof above does not apply: it needs the
bound to hold for every shifted event E − v, and a per-mode size bound does so automatically while an aggregate bound
need not (the referee's Part C; see the amendment, point 4). One part of that class is closed by proof:

**Lemma 2b (aggregate bounds that are blind to phases, or valid for shifts) [P; not yet checked by a referee].**
Let ρ ≥ |R| be the bound a certificate U = Re Σ_{χ∈𝔐} c_χS(χ) + ρ uses. (a) If the argument giving ρ uses the
coefficients only through their moduli (it would give the same ρ for any a_χ with |a_χ| = |c_χ|: Hölder, weighted
Cauchy–Schwarz, Parseval), or uses the sums only through their moduli (a large-sieve or mean-value bound for
Σ |S(χ)|², pointwise bounds), then ρ ≥ Σ_{χ∉𝔐} |c_χ|·|S(χ)|: the certificate is at least the per-mode one and Lemma 2
applies to it. (b) If ρ is valid for the shifted events E − v for every v in a subset H of 𝔐^⊥, then
U ≥ max_{v∈H} Z_v. This covers ρ = a sum of exact moduli of block sums over the cosets of a subgroup K of characters,
with H = K^⊥ ∩ 𝔐^⊥. (c) For any family V of shifts containing 0, (Σ_{v∈V} Z_v²)^(1/2) ≥ max_{v∈V} Z_v, and over all of G
the second moment is Σ_v Z_v² ≥ |P|·|E|.
*Proof.* (a) Take a_χ = |c_χ|·conj(S(χ))/|S(χ)|, resp. replace S(χ) by |S(χ)|·conj(c_χ)/|c_χ|: the sum becomes
Σ |c_χ||S(χ)|. (b) Z_v = Re Σ_𝔐 c_χS(χ) + Re R_v ≤ U, R_v the remainder of E − v; a shift v ∈ K^⊥ multiplies the block
sum of the coset χ₀K by χ₀(v). (c) An ℓ² norm is at least a maximum; Σ_v Z_v² = Σ_{n,n′} #{(e, e′) ∈ E² :
e − e′ = π(n) − π(n′)} and the terms n = n′ give |P|·|E|. ∎

So an aggregate bound can beat the per-mode class only by using the phases of the coefficients *and* of the sums
together, that is, by being a genuine upper bound for a count. That class is angle G (§3).

### 2.2 The tools, one by one

Classes: (a) counts or decides without listing; (b) restricts where nice numbers can be; (c) nothing.

| tool | it sums over | class |
|---|---|---|
| Theorem S, walls, Theorem L (`PUSH24/XII15`, `XII16`; C12.42–C12.72) | positions inside one root | (b) on a negligible family; (c) for the search |
| blocks of the alphabet (Theorem J, LADDER.1) | n | (c) |
| interval and histogram laws (C10.2, C10.5, C10.6) | n | (c) |
| conditional digit patterns (C10.6 (C); EDGE.1 `E1`, `E3`) | n, given the ends | (c); proves the wall's premise |
| CLT for distinct digits (CLT.1, CLT.2, C10.7) | n | (c) |
| digit-sum theorems (C10U, C10D, C10B, LOW) | n | (c) |
| conjecture 5 (C5.3–C5.8) | a construction | (c) |
| conjecture 6 (C6A.1, C6M.1, C6W) | a construction | (c) for listing |

**Theorem S.** Estimate: among the ⌈m/10⌉ digits that one run of a root forces, a square digit and a cube digit
coincide, unless Q·x³ = g·m·A + τ with small Q and τ (15 classes, 11 in admissible bases, none for unit digits).
Error against need: in Proposition 1 the main term g·(ι − β − a₀ − γ − 2/m)·Λ₋ must exceed
(d/m)^(1/4)·B₁ + (√m/T)·B₀; it does for m ≥ 10¹⁶ (non-units) and 2·10¹⁷ (units), and below that the record used a
computation per base. Why it does not generalise: it does not bound a count of nice numbers from above (its
per-mode estimates could not, by Lemma 2 (i)). It bounds a count of *collisions* from below, for one root, summing
over positions; the main term there is large, so sizes suffice. That needs the digit at position k to be a
polynomial phase in k, which holds because b ≡ 1 (mod m) makes multiplication by b unipotent modulo m² and m³
(b^k ≡ 1 + km). For a general n the phase of digit p is n^e·b^(−p−1): multiplication by b is expanding and there is
nothing to sum over. A root with r runs has such phases only on windows of length about 2L/r² in the square, so
the mechanism stops near r ≈ b^(1/4) [J], and what it excludes the high tree excludes at the same depth (a prefix
a…a longer than K(a) shows a repeat). It concerns about b²·L roots per base, at most b^O(b^(1/4)) with more runs,
out of b^(b/5).

**Blocks (Theorem J, LADDER.1 [L]).** #{n : every block of b/m labels receives b/m digits} = C·P·(1 ± 2m(4D)²/b),
D = (37548(m + 4) + 2)(⌊log₂ b⌋ + 1), for (m(⌊log₂ b⌋ + 5))^447 ≤ b. At m = b (niceness) the error exceeds the main
term by more than b²·10¹⁰. The proofs of this family bound the remainder through the sizes of exponential sums (as
far as I have read them; I did not audit every step for this), and a bound of that form cannot decide emptiness
however it is sharpened (Lemma 2 (i), Lemma 2b).

**Interval and histogram laws (C10.2, C10.5, C10.6; `interval-law`, `cubic-cutoff`, `explicit-intervals`).**
Pr(C_i = m_i for all i) = (1 + O((log b)²·b^(−1+δ)))·(b!/b^b)·∏ m_i^(m_i)/m_i! for parts of size ≥ b^(1−δ), δ = 1/1000
(C10.2, asymptotic); the joint law for every fixed δ < 1/20, explicit from 2^192 to 2^2048, conditionally (C10.6).
A relative error on a coarse event. Conditioning on it leaves Pr(nice ∣ balanced in J parts) =
e^(−b)·(2πb/J)^(J/2) for J equal parts [my Stirling arithmetic], J ≤ b^δ: still e^(−b(1−o(1))).

**Conditional digit patterns (C10.6 (C); EDGE.1 `E1`, `E3` [L]).** #{n ∈ S : pattern v on J interior positions} =
#S/b^#J·(1 ± 2b^(−ρ)) plus an exceptional set, for #J ≤ b^0.39, resp. about b/(10⁴·log₂ b), and S filtered by *any*
event on the two ends. It proves that the ends say nothing about the middle: item 5 of §1.3, the premise of the
wall, is now a theorem at large b.

**CLT (CLT.1, CLT.2, C10.7; `balanced-clt`).** Kolmogorov distance ≤ C·b^(−1/4+δ/2) up to logarithms. The event
D = b lies of order √b standard deviations out; a polynomial rate says nothing there.

**Digit-sum theorems (C10U, C10D, C10B, LOW).** Bounds on Σ_n e(θ·s_b(P(n))) and the local law for s_b(n³), cubes
from b ≥ e^946 (in Lean from 2^166). These are exactly the sums of (H) with h = e(θd): their size, not their value.

**Conjecture 5.** k-nice numbers in a fixed base for large k, by a construction with no explicit number: fixed b
and length → ∞, the regime opposite to k = 1.

**Conjecture 6.** One explicit root per base 2ᵏ with ≥ 3b/4 distinct digits, through digit formulas valid beyond
the two ends (about b^(2/3)/20 reset blocks, k ≥ 27; below one block at b = 64). One designed root, not a family
with free digits. It did lift a recorded barrier ("the digits of n control at most 40 % of the output",
`PUBLIC/DEAD-ENDS.md` §2), but that bears on *constructing* one number (lead CX), not on listing all of them.

The limit laws are, if anything, evidence against the literal conjecture: they confirm the model's count at every
scale they reach (Lemma 1).

### 2.3 Does this kill every route of type (a)?

Not by one lemma, as the first version said. The expected count at the live bases is far below 1 (1.2·10⁻⁴ at base
64), so an upper bound within a factor 8,000 of the model would prove base 64 empty. Where each kind stands:

- **Main term + per-mode size bounds** (the form of the limit laws and exponential-sum estimates in our record, as
  far as I have read their proofs): dead at every base, by proof (Lemma 2 (i)).
- **Exact part + per-mode sizes**: the exact part must carry more than half of the ℓ¹ mass (proved); that this costs
  more sums than there are candidates is measured at bases 12–20 and a judgment beyond.
- **Aggregate bounds blind to phases** (ℓ², Hölder, large sieve; second moments over shifts): no better than
  per-mode, by proof (Lemma 2b).
- **Phase-sensitive upper bounds** (smoothed counts, sieves, anything else): outside both lemmas. This is angle G.
  For the three natural families of smoothed counts the scaling with the base is against (§3, G). For "anything
  else" there is neither a closing argument nor a candidate.

The three regimes the brief names, for the per-mode kind:

- *Large L (bases where nice numbers are expected).* A lower certificate (exact part minus sizes) is at most
  min_v Z_v by the same proof, so it proves existence only if every shifted copy of the event is hit, which under
  the model needs a mean of about ln |G| ≈ b·ln b, i.e. b ≳ 165 rather than 130–150 [J]. It would need a local law
  at single labels, which nobody has. And it would prove existence without locating anything: descending a tree by
  counts stops where the mean of a subtree drops to 1, at about e^b/b^1.5 candidates, and from there on it is the
  emptiness problem again (N5 §D: the cost per find depends on b only).
- *Structured sub-families.* A family with a mean above 1 needs at least e^b·b^(−O(1)) members whose digits are not
  designed; thin families have a mean far below 1 and are decided by collision witnesses (Theorem S), a mechanism
  confined to unipotent roots.
- *Conditional counts.* Conditioning on anything the laws reach changes the mean by e^(O(b^δ·log b)) (above).

## 3. Angles: what is left, with the first test and the kill criterion

| angle | status |
|---|---|
| A1. Main term + per-mode size bounds | closed by proof (Lemma 2 (i)) |
| A2. Exact part + per-mode sizes; majorants with small support | needs half the ℓ¹ mass exactly (proved); its cost measured at bases 12–20 |
| A3. Sign-exact identities | one instance of G; needs (H) to fail; watch |
| B. The structure of the lists (trees with certificates) | closed: proof (X2, X3, Lemma 3), `E3` at large b, measurement at live bases |
| C. Batching through the cross term (mine) | killed on paper (not refereed) |
| D. Refuting the literal statement (mine) | needs the top of the ladder; watch |
| E. The wall as a theorem at large b (mine) | provable in part; no use to the search |
| F. Amortised run construction (12-12 consultation) | unchanged, low prior |
| G. Aggregate or phase-sensitive error bounds (the referee's) | natural kinds closed by proof or by scaling; the class itself open, no candidate |

**A1, A2. "A decision or counting method that never lists pairs"** (the README's first untried angle; every new
limit law is of this kind). A1 is closed by proof for per-mode size bounds. A2 is closed only in the form "the
exact part must carry more than (T − 1)/2 of the ℓ¹ mass"; that this is expensive is [M] at bases 12–20 (X4.3's
ratios of 2,375–34,920 terms per point at base 12) and [J] elsewhere. Optional confirmation, one leg: on X4's
exact spectrum at base 12, the ℓ¹ mass of the |P| largest terms against (T − 1)/2 on its three empty subtrees.
*Kill:* less than (T − 1)/2 on all three.

**A3. Sign-exact identities** (Ryser, parity, determinant): the phase-sensitive extreme of G, where the whole sum
is evaluated exactly. They need (H) to fail. No idea in hand. *First test:* on paper, an exact count of
#{n < X : digit p of n² = digit q of n³} for middle p, q in X^(1−δ) operations. *Kill:* no method after one leg of
reading at the next literature sweep. Even a success would not open a route by inclusion–exclusion, which needs
depth about b/2 (BX.1, A2; and k_min in G below).

**B. "The structure of the lists"** (the README under conjecture 4: a join that walks both trees and prunes on the
interior block's possible values over a subtree). A batch test is the low tree deepened (X2 [P]); over a subtree a
digit below the free range takes a whole coset (X3, Lemma 3 [P]); above it the digits are uniform (`E3` [L] for
b ≥ 2^100; BX.1 [M] at b ≤ 62). So: closed by proof in the overlap zone and below the free range, by a theorem at
large bases and by measurement at the live ones for the rest.

**C. Batching a middle test over a whole rectangle through the cross term 2xy·B** (mine; not refereed). For one
frequency A the sum Σ_{x,y} f(x)·g(y)·e(A(xB + y)²/N) is a chirp transform, about M·log M operations instead of M²
(classical; from memory, unverified). So a test function of the square's middle digits with K frequencies can be
summed over a unit in about K·M operations. It dies on paper, three times. An *exact* test of digit p needs all
b^(p+1) frequencies of its level, fewer than M only when p + 1 < log_b M: the positions the low tree already
certifies. A *smoothed* test of j digits needs about (b/2)^j frequencies and can discard only rectangles of fewer
than q^(−j) ≤ 2.4^j pairs (q ≈ 0.42, the unused share of the alphabet at base 64). And the cube's kernel
e(αx²y + βxy²) has no fast transform known to me. *Test, if anyone doubts the count:* at bases 12–16, the smallest
number of frequencies of a majorant of "digit s of n² is unused" with mean ≤ 2q. *Kill:* more than 2.4 per digit.

**D. Refuting the literal statement by Lemma 1** (mine). Needs Z_b ≥ b^(L/2) in large bases, i.e. the top of the
ladder. No test fits a session; the nearest objects are conjecture 3 (open; C3.1 gives one clause) and a histogram
law with parts of size 1. A watch item (R4 below).

**E. The wall written as a theorem at large b** (mine). (1) Every view method lists at least b^(L/2)·e^(−O(b))
entries: from the greedy bound of `PUSH24/III/NOTES.md` (proved there, not independently checked). (2) At least
N_b·e^(−Cb) pairs survive at every overlap: this needs joint distinctness of low and leading digits in the overlap
zone, whose extreme case is the exterior clause of conjecture 3 (open). *First lemma:* survivors ≥ N_b·e^(−Cb) for
overlaps up to half of `E3`'s range of positions. *Kill:* if one session cannot pass `E3`'s range, only
"b^(L/2−o(L))" results, which is the conjecture's own premise: stop. It is a theorem about the known method.

**F. Amortising the run construction across low residues.** As recorded in `ADVISOR/2026-12-12-subexp.md`: base 40,
s = 4, w = 1. *Kill:* amortised cost below Q = 40 on no more than 1 % of the low residues.

### Angle G: aggregate or phase-sensitive error bounds

**What such a certificate is.** A number ρ, valid as a bound for the whole remainder (count minus exact part) or
for blocks of it, with exact part + ρ < 1. What it has to beat: the true count is 0 and the model mean μ is 10⁻⁵ to
10⁻³ at the bases concerned, so any valid upper bound within a factor 1/μ of the model certifies. What it competes
with: the per-mode value T (17–3,400 on X4's subtrees). The kinds I can name:

- **G-α, an ℓ², Hölder or large-sieve bound over a family of characters.** Closed by proof: Lemma 2b (a). In closed
  form the Parseval bound is √(|E|·|P|·(1 − δ)(1 − |P|/|G|)), from 10^5.1 at base 12 to 10^18.8 at base 29.
- **G-β, a second moment over a family.** Over shifts of the event: at least the maximum over the family
  (Lemma 2b (c)), so it certifies only a family that is empty throughout, which is the view condition again [P].
  Over residue classes or subtrees of n: the classes partition P and their counts add up to Z; a variance bound
  controls how Z is spread, not Z. Over bases: I know no inequality linking the digit structures of two bases [J].
- **G-γ, a bound on a smoothed count:** Z ≤ Σ_{n∈P} M(n) for a function M ≥ 1_nice built from few positions at a
  time and summed exactly. This is the phase-sensitive kind that exists in practice (it is what a sieve is). Its
  *order* is the largest number of positions one of its terms involves.
- **G-δ, any other valid upper bound.** No candidate. Block bounds with exact moduli over blocks that are not
  cosets (the referee's conjugate pairs, 6.2 against 9.6 term by term) belong here: they need the phase of each
  block, which is the exact evaluation of A3 under another name [J].

**Lemma 4 (smoothed counts of bounded order in the uniform model) [P; not yet checked by a referee].** Let b be a
prime power, the b positions indexed by the field F_b, E the strings that are permutations of the alphabet with
non-zero digits at two given positions, and M ≥ 1_E a function on all strings that is a sum of functions of at
most d positions each, 2 ≤ d ≤ b. Then the average of M over all b^b strings is at least (b − 1)(b − 2)/b^d. So on
any measure of total mass b^L whose counts on every set of at most d positions are uniform, the smoothed count is
at least 1 as long as d ≤ L + 1. *Proof.* The strings (f(α))_α with f a polynomial of degree < d form an array in
which every pattern on every d positions occurs exactly once (interpolation). Summing M over the array therefore
gives b^d times its average; and it gives at least the number of members of E in the array, which contains the
(b − 1)(b − 2) affine permutations α ↦ aα + c with non-zero values at the two positions. ∎ This is the mirror, for
upper bounds, of the conjectures' H4 remark (statistics on fewer than about b/5 positions cannot prove existence).
For real candidate sets it is [J]; the experiment measures them.

**First experiment** (`G/PLAN.md`, criterion fixed before the run; `G/RESULTS.md`; the M4, 3 minutes in all; counts
exact, the polynomial family in exact rationals and cross-checked, the pair-weight minimisation in double
precision and re-evaluated directly). Sets: A_b and I_b at every base 12–25 that has candidates, all known to hold
no nice number. X(n) = number of pairs of positions with equal digits. Certificates: **V_CS** (G-α, closed form);
**V_pair** = min over real weights of Σ_n (1 − Σ_{p<q} λ_pq·[digit p = digit q])², order 4; **V_k** = min of
Σ_n q(X(n))² over polynomials of degree ≤ k with q(0) = 1, order min(b, 4k), and k_min the least k with V_k < 1;
juntas (digits at d positions distinct): exact minima for d ≤ 4 and a greedy path of length d_greedy to count 0.

| b | \|A_b\| | V_CS | V_pair | k_min | d_greedy |
|---|---|---|---|---|---|
| 12 | 33 | 10^5.1 | 0 | 2 | 7 |
| 13 | 36 | 10^5.6 | 0 | 2 | 8 |
| 14 | 62 | 10^6.3 | 0 | 3 | 9 |
| 17 | 483 | 10^8.6 | 46.6 | 5 | 12 |
| 18 | 1,112 | 10^9.4 | 115 | 6 | 13 |
| 20 | 10,638 | 10^11.2 | 1,297 | 11 | 17 |
| 22 | 80,406 | 10^13.0 | 8,370 | 14 | 18 |
| 24 | 98,707 | 10^14.4 | 9,043 | 14 | 19 |
| 25 | 1,606,456 | 10^15.7 | 140,312 | 21 | 22 |
| 28 | 5,749,318 | 10^18.1 | 428,873 | 24 | 24 |
| 29 | 5,939,393 | 10^18.8 | 423,147 | 22 | 24 |

(I_b, twelve bases from 12 to 25: V_pair from 25.5 to 560,960, k_min from 5 to 25, d_greedy/b from 0.75 to 0.88.)

- **Kill criterion** (fixed before the run): K1, V_CS > 1 and V_pair > 1 at every base and larger at 24 than at
  12; K2, k_min ≥ 3 from base 17 and at least 2 more at bases 22–24 than at 12–14 on average; K3, d_greedy ≥ b/2
  everywhere. Survival: V_pair < 1 or k_min ≤ 2 at some base ≥ 17, or k_min not growing, or d_greedy < b/3.
- **Outcome by the letter: undecided.** K2 and K3 hold. K1 holds on I_b everywhere and on A_b from base 17, and
  **fails on A_b at bases 12, 13, 14**, where V_pair = 0: there the candidates (33, 36, 62) are fewer than the
  weights (66, 78, 91) and the weights interpolate the list. No survival clause is met. I should have restricted K1
  to b ≥ 17, as I did the survival clause; I did not change the criterion after the fact.
- **Confirmation run** (bases 28 and 29 on A_b; three predictions written after the first data and before the run,
  so weaker evidence): V_pair ≥ 0.05·|P| (0.075, 0.071), k_min ≥ 20 (24, 22), d_greedy ≥ 0.8·b (24, 24). All hold.
- **Reading.** At a fixed order the best smoothed count is a fixed share of the set: wherever the set is larger than
  the number of weights, V_pair/|P| is 0.9–1.6 times the model's 2/(b + 2), and |P| grows like b^(b/5). The order at
  which a smoothed count falls below 1 grows with the base: k_min is 0.8–1.6 times ln |P| from base 17, so its order
  4·k_min exceeds the number of positions; a junta needs 0.7–0.9 of all positions, and its first positions are the
  units and leading digits, which the trees certify. The one way to go below 1 at low order is to have more free
  weights than candidates, and then the weights are computed from the list. Each of these certificates is evaluated
  from joint collision counts over P of its order, which for middle positions are sums of type (H): by every known
  method its evaluation costs at least one operation per candidate. So G-γ, where it works, is enumeration in other
  clothes.
- **Verdict on G.** G-α: closed by proof (Lemma 2b, not yet refereed). G-β: closed by proof for shifts, no instance
  otherwise. G-γ: the scaling is against in all three families (measured at eleven bases; the letter of my first
  criterion was not met because of the three smallest sets, the confirmation run was). G-δ: open, and it cannot be
  closed by a lemma of this kind, since it contains every valid upper bound; no method is in hand. *If something of
  G-γ had survived*, the next step would have been one leg on whether its collision counts can be had below
  enumeration, which is A3.

I looked for an angle of my own that survives its first arithmetic and found none. C is the one that looked new.
D and E are honest statements one could watch or prove; neither attacks the problem.

## 4. The practical question (bases 60 to 100, constants)

**No.** The join's cost at base 64 is 60 % pairing, and the pairing's ceilings are measured on real units: ×1.99
for a free and perfect skip test, ×1.18 for the best exact variant, ×1.36 with free auxiliary data (CEIL.1, BX.2a);
reordering by where the odds lie is worth 1–2 % (X5); the one sound rule outside the view model saves ×1.136 (X6).
A new tool could move these numbers only by supplying a fact about the digits that the kernel does not already
use: a bias of the middle digits given the ends, a new exact necessary condition readable from a partial view, or
a cheaper exact test of a middle digit. The new tools supply the opposite. `E3` and the conditional pattern law say
there is no bias beyond an explicit exceptional set of density b^(−σ); the histogram and digit-sum laws give
necessary conditions (balance, the exact digit sum) that are functions of all the digits and are implied by
distinctness of the certified ones (BX.3 [P]); Theorem S speaks about roots made of two runs, about b²·L of 10^22.6
candidates, which the high tree drops at once; conjectures 1, 8 and 9 found no penalty and no bonus in the last
steps of the ladder. Their thresholds (2^100, 2^192, 10¹⁶) are also far from base 64, but that is secondary: even
at their own bases they assert uniformity. Finding out costs nothing beyond this reading. The constant-factor
items still open are the ones already on the ledger and owe nothing to the new mathematics (the width-128 word on
the RX 9070 XT, one microbenchmark; X6 without reordering, a few percent).

## 5. Verdict: park conjecture 2

**The reason, at the strength of the evidence.** Every method tried and every tool acquired since falls in one of
the classes below; none has an idea in hand that escapes its entry.

1. *View methods* (the two trees, overlap, cells, resonant progressions): certificates are tree nodes up to
   negligible exceptions [P]; any extra certificate of k digits competes with b^⌈k/2⌉ [P/M]; the pairing is within
   ×1.2–2 of its ceiling at base 64 [M]; the floor is N_b·e^(−0.478b) [J], which is b^(L(1−o(1))).
2. *Analytic methods with per-mode size bounds* (Fourier expansions, Weyl and inverse theorems, the limit laws as
   far as I have read their proofs): closed by proof (Lemma 2 (i)).
3. *The same with an exact part*: the exact part must carry more than half of the ℓ¹ mass [P]; where measured
   (bases 12–20) that is 10³–10⁹ sums per candidate [M]; beyond, a judgment.
4. *Aggregate error bounds*: blind to phases, closed by proof (Lemma 2b, not yet refereed); smoothed counts of
   bounded order, a fixed share of the set, with the needed order growing like the logarithm of the set and reaching
   all positions from base 17 [M, bases 12–29]; any other phase-sensitive upper bound: **not closed, no candidate**.
5. *Exact identities* (Ryser, parity, determinants, the Subset Sum checksum): they need the values of the sums F of
   (H); full rank and flat [M]; no algorithm known for the smallest two-phase instance.

Above b ≈ 2.2·10⁴ the literal statement is false under the model the limit laws keep confirming (Lemma 1 [J]).
The amendment does not change the verdict, for this reason: what the referee opened is a class without a method.
Its three natural kinds were tried in this turn and fall by proof or by scaling; an attempt on the remainder would
have nothing to start from. A fifth round on any listed kind would restate the above.

**What would have to change for it to be reopened** (each is checkable at a literature sweep or when a result
arrives; R1–R3 and R6 could be added to `L7/WATCH.md` beside O3 and O5):

- **R1.** An exact evaluation, in |P|^(1−δ) operations, of any non-trivial digit-product sum along squares over an
  interval, or of a pair-collision count for (n², n³). That is the failure of (H). Asymptotic bounds do not count.
- **R2.** An algorithm (or a lower bound) for listing pairs under a sparse test on an *interior block of a product*,
  on structured lists: watch items O3 (Hopcroft's problem) and O5 (a square-root barrier broken for a bilinear or
  multiplicative join). To verify at the next sweep, from memory and not in our records: lower bounds for the
  middle bit of integer multiplication in restricted models (ordered decision diagrams, communication); if they
  are as I recall, they are the nearest proved statement to "no transfer operator for a middle digit".
- **R3.** A new exact necessary condition for niceness that can be read from a partial view of n and passes the
  overlap-exchange benchmark (k digits for less than b^⌈k/2⌉ per low entry). A congruence beyond b − 1 would do.
- **R4.** A local law at single labels with an explicit error (existence of nice numbers in large bases). It would
  refute the literal statement and settle its wording; it would not help the search.
- **R5.** For the practical side only: a measured structural gain of ×1.3 or more on the pairing (the CEIL bar).
- **R6 (new).** A valid upper bound for the number of nice numbers in a set, within a factor 1/μ of the model
  (8,000 at base 64), obtained by an argument that uses the phases of the event's coefficients and of the sums
  together and is not a smoothed count of bounded order: for instance a sieve whose value falls below 1 on A_b at
  some base ≥ 17 with fewer weights than candidates, or a theorem of the kind "every n in this family has a
  repeated digit" for a family that is not thin. Also what would reopen A2: a set of modes carrying half of the ℓ¹
  mass that can be summed exactly in fewer operations than the set has members.

**What I would do instead of an attempt** (bookkeeping, no research legs):

- In `DAN12/README.md` under conjecture 2, replace "Angles not yet tried" by "none known; see `DAN12/C2/ASSESSMENT.md`
  (open class: G-δ)", and under conjecture 4 mark the tree-walk question as answered (X2, X3, Lemma 3, `E3`).
- One row in `PUBLIC/DEAD-ENDS.md` §1 for Lemma 2 in the referee's wording (per-mode size bounds closed by proof;
  an exact part needs half the ℓ¹ mass), one for angle G's experiment, one for angle C. Lemmas 2b and 4 and angle C
  have had no independent reader: one checker leg, 10–20 minutes, before they are quoted anywhere.
- If the conjecture's wording is ever discussed with its author (the director's decision; nothing is sent from
  here): the statement with content is the output-sensitive one, b^((1/2−ε)L) + Z, or "far below Z at bases 60–200".

**If the director overrules the verdict**, the only item sure to end in a recordable statement is E (the wall as a
theorem at large b): one prover leg of 20–40 minutes for the lemma named in §3, one checker leg, a third leg only
if the first passes its kill criterion. I do not recommend it: it is a theorem about the known method.

## Files

`ASSESSMENT.md` (this file); `check_lemma2.py`, `check_lemma2.out` (my check of Lemma 2); `CHECK-LEMMA2.md` and
`check/` (the referee's report and code, not mine); `G/PLAN.md` (criterion, fixed before each run), `G/RESULTS.md`,
`G/gcert.c`, `G/vk.py`, `G/vk_check.py`, `G/out/` (raw outputs and histograms). The experiment ran on the M4 only,
one process at low priority; nothing is left running there or on ivory; nothing was sent anywhere.
