# Pull request 2 (`contrib/lumen/c12-continuity`): referee B, the limiting argument

Referee B, 2026-12-14, 18:41–19:20 UTC. Read cold, alone; referee A's report not read. The contribution's code was
not run; no Lean was run. My own script and its outputs are in `B/` (`refB_exact.py`, `A.out`, `B.out`, `B2.out`,
`B3.out`, `C0.out`, `C.out`); they were run on eventeo, one process at a time, 7.2 minutes of CPU in total.

## 1. Verdict

**I found no error.** I attacked the limits of §§3–6 point by point (the list of the brief, §4 below), traced the
argument on the slow classes, on prime m, on m = 2^i·3^j and on a = c (§5), and tested its two limit laws and its
digit formula on real words with my own exact code (§6). Every step I could re-derive on paper came out as the
text says, and the two laws the whole proof rests on, (7) and (9), are reproduced by real digits to within
sampling noise, in every regime I tried, including the regime where our own certificate fails.

The argument is sound as an outline. It is not a complete write-up: three places are stated in a few lines
where a full proof needs a page (G1–G3 of §3; I supply each argument), and the constants are not effective (G4).
None of the three is in doubt.

**What I would sign:** the theorem in its sequence form, as the contribution states it:

> There is no sequence of bases b → ∞ with two-run words n = [a]^u[c]^v (1 ≤ a < b, 0 ≤ c < b, u, v ≥ 1, the
> digits may agree), u + v = L, L/(b − 1) → 1/5, for which the number D of different digits of n² and n³ has
> D/b → 1. Hence there are δ > 0 and B with D ≤ (1 − δ)·b for every b ≥ B and every two-run word of length ⌈b/5⌉.

with two reservations that are not about the limits: (i) the exact digit formula (1) and the Lean files are
referee A's part (I tested (1) on 1.75 million positions of nine real words: no mismatch); (ii) δ and B are not
effective, and by the structure of the proof an explicit B would be astronomically large (§7).

## 2. The skeleton, in my words

**Assumed.** A sequence with m = b − 1 → ∞, L/m → 1/5, D/b → 1. Then the squares and cubes have m + o(m)
positions together, o(m) labels are missing and o(m) positions repeat a label ("near-permutation"). Everything
below is up to o(m) positions.

**Objects.** m·n = a·b^L + (c − a)·b^v − c. Between two consecutive exponents of (m·n)^p the digit at position k is
⌊(m + 1)·{F(k)/m}⌋, where F is linear in k for the square (step −X, X the sum of the coefficients above k) and
quadratic for the cube (second difference X, plus the term −(k + 1)X/m, which moves the fractional part of F slowly:
the "carry drift"). There are at most 5 square segments and 9 cube segments. A *linear block* is a stretch where
F mod m = N_i + β with N_i an arithmetic progression mod m and β constant: its labels are N_i or N_i + 1 (the
"lift", when N_i/m ≥ 1 − β).

**Extractions of subsequences, in order, and what each fixes.**

| | extraction | compactness used | fixed afterwards |
|---|---|---|---|
| E1 | limits of u/m, v/m; weak order of the exponents | [0,1]²; finitely many orders | the list of long segments, and for each the integer combination of a³, a²c, ac², c³ (resp. a², ac, c²) that is its X |
| E2 | each long linear block: g = gcd(step, m) | g ≤ m/(length − o(m)) is bounded, because the labels have period m/g (contradiction C0 otherwise) | g; block truncated to one period; then injective |
| E3 | long end with digit x: gcd(x³, m) | divides gcd(x², m)² | its value |
| E4 | a cube coefficient X with bounded gcd: **fixed** (qX ≡ τ mod m for fixed q > 0, τ) **or free** (dist(jX, mℤ) → ∞ for every fixed j ≠ 0) | pigeonhole on (j, remainder); exhaustive | q, τ (τ ≠ 0 because the gcd is bounded) |
| E5 | a linear block: inverse t of step/g mod m/g: **fixed** (jt = h + Jm, h ≠ 0) or **free**; limits of β, length/period, t/m, {tB/m}; B mod g | same; [0,1] | j, h, J; the cuts of the block |
| E6 | (both runs long) gcd(X₁, m), gcd(X₇, m): constant or → ∞ | pigeonhole | which mixed piece has bounded gcd (at least one has: d₁ divides V²(27U − 8V), d₇ divides U²(27V − 8U)) |
| E7 | one modulus R (multiple of every g and every j of E5); m mod R; for each quadratic cube block the classes of k mod 2qR and the limits C_s of their constants mod R | finite; ℝ/Rℤ | R; the limit density of each block |

**Dichotomies.** D1: one run of length o(m) / both long. D2 (per long cube coefficient): gcd(X, m) bounded /
unbounded. D3 (bounded gcd): fixed / free. D4 (fixed): τ = 0 (then m | qX: the segment is q linear blocks) /
τ ≠ 0 (a "quadratic block"). D5 (per linear block): inverse fixed / free.

**Where each branch ends.**

- C0. A long linear block with unbounded g repeats its labels with period m/g: Θ(m) repeats.
- C1 ("Consequence", §4). A long cube segment with bounded gcd and **free** X: its digits are, in the limit,
  uniform over (residue mod R) × (digit/m) for every R and independent of the address of any linear block; so a
  fixed positive proportion of them lie in the image of one long square block: Θ(m) repeats. Used for each long
  end, and for one mixed middle segment.
- The unbounded branch of D2 is **not** treated analytically. It is removed by algebra (§5): the two ends give
  q·a³ ≡ U, q·c³ ≡ V with UV ≠ 0; one mixed coefficient has bounded gcd, so by C1 it is fixed; then a·c² and a²·c
  are fixed (no division mod m), so every cube coefficient is fixed, and a fixed coefficient has τ = 0 (linear
  blocks) or gcd | τ. With one run of length o(m) the long coefficients are x³, −2x³, x³.
- C2 (§6). Every long block is now linear or quadratic with fixed τ ≠ 0. On the circle of length R with
  coordinate z = r − y (r the residue of the label mod R, y = label/m): each quadratic block has a **continuous**
  density (7) (a unit box convolved with the law of the carry, which is uniform on an interval of length
  |τ|·α/q > 0); each linear block is, off finitely many cuts, either all-or-nothing (inverse fixed) or present at
  a constant rate independent of the cube digits (inverse free); in both cases the cube digits of a cell hit it
  at the same rate as the labels of the cell do (9). Near-permutation on a cut-free interval J gives
  Q + ρ|J| = |J| and ρ·Q = 0, so the quadratic mass Q of J is 0 or |J|. The total quadratic density is continuous
  with total mass strictly between 0 and R (the squares are linear; the long cube end is quadratic), so it takes
  a value strictly between 0 and 1 on an interval. Contradiction.

## 3. Findings

### ERROR

None found.

### GAP (true as far as I can see; not proved in the text; my argument given)

**G1. §3, "Joint laws" and the three lines before (7): the joint law of (class of k, k/m, w, ℓ, Y) in the fixed
case.** The text proves that e(h·F/(Rm) + j·tF/m) averages to zero on each class of k mod T = 2qR and each
subinterval, and then asserts the independence of (ℓ, Y) from w. What is needed and true: on a class s,
w = C_{m,s} − (τ/q)(k + 1)/m (mod R) **exactly**, with C_{m,s} constant on the class (I re-derived it:
(k + 1)·P_m/q is constant mod R on the class because T·P_m/q = 2R·P_m, and P(k + T) − P(k) = −T(W − (k + 1)X) + X·T(T + 1)/2 ∈ Rℤ); so w is a function of
(s, k/m) up to o(1) once C_{m,s} converges. For a continuous test function of (w, {F/(Rm)}, {tF/m}) cut the
position interval into pieces on which w moves by less than ε, apply the criterion on each piece and class, and
let ε → 0. The second difference of the phase on a class is (h + jRt)·T²X/(Rm) plus an integer, exactly, because F
is exactly quadratic in k on a segment; its denominator tends to infinity for (h, j) ≠ (0, 0) as the text says
(for j = 0 from the bounded gcd alone, for j ≠ 0 from the freeness of t). The bound (6) is uniform in the start
and in the linear coefficient, which is what a moving sequence needs. Tested: §6.

**G2. §4, the scope of (9): "for every linear block" must include the linear blocks that come from cube
segments with τ = 0**, each class of k mod q separately, with its own g, inverse and cuts; and the common R of §6
must be a multiple of every such g and j. The text says this in one clause ("for finitely many linear blocks
choose one such R"). It matters: in my test the product law fails visibly when R is not a multiple of a block's g
(square block with g = 9 at R = 12: 0.044 observed against 0.067; cube linear block with g = 54 at R = 72: 0.273
against 0.136) and holds when it is (0.044/0.043; 0.273/0.271). Note that the step of a linear cube block depends
on the run length (for a = 2, c = 3 it is 27v mod m), not only on the digits; the proof does not need its form.
(In that test word g = 54, so the block has period m/54 = 6,144 against a length of 26,542 and repeats its
labels: contradiction C0 seen on a real word.)

**G3. §§1–2 and §6, the count Q + ρ|J| = |J|.** It needs that all but o(m) positions lie in blocks of the two
collections. That is true after §5, but the text never lists the cases: the junction margins (O(1)); the
zero phases (labels 0 or m only, so o(m)); segments of length o(m); the padded leading zeros (≤ 3); and the fact
that *every* long cube segment has been classified, which is exactly the closure of §5. I checked each.

**G4. Statement level.** δ and B are obtained by contradiction; nothing in the text bounds them, and the text
says so. See §7 for what an explicit version needs.

### SLIP

- S1. Letters reused: P(k) (the binomial sum), P_m (in (3)) and P = 3qr (§5); T (class modulus) and T = qK + 2rV
  (§5); q for the relation of one coefficient and for the common multiplier of a³, c³; B for the threshold and for
  the base of a progression; "m" inside m·ℓ in (7) means m mod R.
- S2. §3 states the fixed-case law of w with −(τ/q)·k/m; exactly it is −(τ/q)(k + 1)/m plus constants (harmless).
- S3. §4 defines "free" for t against the modulus m although t is defined mod m/g; harmless (the second
  difference of the phase is unchanged modulo one by t → t + m/g, because g | R | T), but it should be said.
- S4. §2 "All square blocks are linear" silently uses β = {X/m} (X can exceed m).

## 4. The attack on the limits (the six questions of the brief)

**(a) Is each limit taken of a well-defined object, with compactness that exists? Are the arithmetic case splits
exhaustive?** Yes. The quantities that are not compact are: g of a linear block (bounded by the period argument,
C0); gcd(X, m) (D2: bounded, or unbounded; the unbounded branch is closed by the algebra of §5, which I
re-derived: c⁶(27a³ − 8c³) = X₁·c⁴(9a² + 6ac + 4c²), 27U = 8V and 27V = 8U force U = V = 0; P·ac² ≡ T and
P²V·a²c ≡ qT²); the relation of X and of each inverse t to m (D3, D5: "some fixed j has bounded distance
infinitely often" against "for every j the distance tends to infinity"; this is exhaustive, and both properties
survive further subsequences); R (chosen last, a fixed integer). An "intermediate gcd" (gcd(X, m) → ∞ with
m/gcd(X, m) → ∞) would be neither fixed nor covered by §3; §5 shows it does not occur on a long segment. Checked
on m = 2^i·3^j by hand: a³ ≡ 8, c³ ≡ 27 forces m | 108·(3a − 2c), so X₁ = c²(3a − 2c) has τ = 0 with a bounded q;
it is not an intermediate gcd.

**(b) Joint laws or marginals?** The proof needs exactly three joint statements and proves each from joint
characters: (i) (residue mod R, y) for a quadratic block: through {F/(Rm)} = (ℓ + Y)/R and w, G1; (ii) the same
jointly with the address {t·d/m} of one linear block with free inverse: characters (h, j), plus the exact
identity (5); (iii) for a linear block with fixed inverse nothing joint is needed: membership is a function of
the cell. It never uses a joint law of two blocks, of a block and its neighbour, or of two addresses: the final
count uses only sums of one-block quantities. So the flagged worry does not bite.

**(c) Weyl for a moving sequence.** Only weak convergence of the empirical laws on fixed cells is used, so each
fixed frequency separately is enough, with no rate; the needed uniformity (in the starting point, the length and
the linear coefficient) is in (6). No statement about a fixed sequence is applied to a moving one.

**(d) Stability under o(m) edits.** All later statements are about limits of counts divided by m on fixed cells
with boundary of measure zero, so they are stable. No arc of vanishing length is used: arcs of fixed-inverse
blocks have fixed positive length (slope h/j ≠ 0, λ > 0); cuts are removed with fixed neighbourhoods, then the
neighbourhoods shrink after the limit.

**(e) What the continuity is and where it could break.** Proved: for a cube segment with gcd(X, m) bounded and
qX ≡ τ ≠ 0, the density in z is a finite average of unit boxes convolved with a uniform law on an interval of
length |τ|α/q, hence continuous on the whole circle, seams included. *Degenerate coefficient modulo a large
divisor:* excluded by §5 (it would be an intermediate gcd). A partial degeneracy of a *linear* block modulo a
large divisor does not matter: its g is bounded, so its inverse is a unit, and the phase (h + jRt)T²X/(Rm) has
unbounded denominator unless t is fixed. *Negligible run:* the long coefficients are x³, −2x³, x³ (re-derived by
grouping exponents), all quadratic. *Coincident junctions:* coefficients merge; nothing changes. *Seam:* the
formula is continuous at integer z; in the data the density at the top of class r continues at the bottom of
class r − 1 (§6). *Atom of the carry:* the carry has an atom only when τ = 0, and those segments are linear
blocks, not in f; in the free case the carry is uniform.

**(f) The Lean endgame.** `obstruction` needs: f a finite sum of strips (the fixed-case formula; yes), Q
consistent with f, 0 < Q(0, R) < R (quadratic mass: the cube end of the long run, α ≥ 1/10; linear mass: the
squares, 2/5), and on a subinterval of every interval the five limits of `LocalLaw` (quadratic mass; linear
count ρ·length; hits ρ·mass; sum = length; hits → 0). These are what (9) and near-permutation give. Strictly
intermediate mass holds in every branch.

## 5. The trace on the slow classes

Notation of the proof: a linear block with inverse free is spread at rate λ = length/period over a unit
interval of the z-circle (its coset mod g, shifted by the lift); a quadratic block with qX ≡ τ is a trapezoid:
box of length 1 convolved with an interval of length |τ|·α/q.

**m = 3P, digits of 𝒦₃ (x³ ≡ ±9 mod 3m, gcd(x², m) = 3).** Branch: ends fixed with q = 1, τ = ±9. Circle of
length 3. The cube end of length αm has support of length 1 + 9α; its own square end sits on a unit interval
(inverse free: it is ±x/3 mod P, and x is not a bounded fraction mod P). The product law gives **no** collision
inside the end as long as the two supports are disjoint, which is possible exactly for α ≤ 1/9: the proof's own
law reproduces the 0.11·m of the class, it does not contradict it. Measured (m = 30,531, low end of length
0.080·m): cube end against its square end 0 hits, product law 0. Where the deficit comes from: for a generic
pair X₁ = c²(3a − 2c) ≡ 9(3ζ − 2) mod P, ζ a primitive cube root of unity, is **free** (a relation jX₁ ≡ τ would
make P divide the positive definite form τ² + 63jτ + 1539j²), so branch C1: the middle segment is spread over all
three cosets and hits every square block at its rate (measured 0.388 of the segment against 0.4). This is the
middle theorem of `XII8` (a). For a + c = m everything is fixed (the nine cube coefficients are
(−1, 5, −7, −10, −2, 10, −2, −5, 1)·a³ for u = 0.6L) and the proof goes to C2: total cube density between 0.30
and 0.93 on every cell, never 0 or 1; measured cube-against-square repeats 0.248·m (m = 30,531) and 0.240·m
(m = 300,171); deficits 0.35·b and 0.39·b.

**m = 9P, 𝒦₉ (2x³ ≡ ±27 mod 9m, g = 9).** q = 2, τ = ±27; classes of k mod 36; the two parities are two
trapezoids half a circle apart, each of support 1 + 13.5α on a circle of length 9. The square end has period
m/9, so the proof's C0 gives u ≤ m/9 + o(m) (the fact used in Corollary 4 of `XII8`); at α = 1/9 the cube end
occupies 5 of 9, the square end 1: again no collision is claimed inside the end. Deficit: generic pairs by C1, a + c = m by C2
(measured 0.34·b at m = 30,087; product law 0.2354·m against 0.2345·m observed).

**m = 8M, a = 2, c = m − 2 (the pair our certificate cannot decide, `XII8` (c)).** All fixed: cube coefficients
8·(−1, 5, −7, −10, −2, 10, −2, −5, 1). Measured at m = 30,152: the cube end of c (length 0.08·m) has **0 hits on all
five square blocks**, and the product law predicts 0 on all five: the coset separation is fully visible to the
cells (r mod 8, y). The deficit is produced elsewhere, as C2 says: deficit between 0.41·b and 0.51·b over the
splits at m = 3,032, 30,152 and 300,008, no decay.

**Prime m.** Every R is coprime to m, so the average over ℓ in (7) makes every quadratic block uniform: f is the
constant (quadratic length)/m, strictly between 0 and 1, and C2 applies on every cell. The repeats are at least
(quadratic mass)·(linear mass)·m = 0.24·m when no cube coefficient vanishes. Measured (m = 331,777, a = 2, c = 3,
where X₁ = 0 and that segment is a linear block): 0.2506·m against 0.2504·m. Consistent with our theorem for prime
m (an end of positive proportion always collides).

**m = 2^i·3^j.** No new branch: the factorisation enters only through gcds and fixed relations. Coefficients with
τ = 0 occur (a = 2, c = 3: X₁ = 0) and are linear blocks; measured at m = 2¹²·3⁴ for (5, 7), (2, 3) and the
repdigit (5, 5): laws (7) and (9) hold; repeats 0.2380/0.2380, 0.2829/0.2825, 0.2414/0.2399 (observed/product
law, in units of m).

**a = c.** A repdigit with fictitious junctions; long coefficients x³, −2x³, x³; C1 on the end, then C2.

**Conclusion of the trace.** The mechanism does not "prove" a collision inside an end that is collision-free; on
the contrary its laws give exactly zero there. In the slow classes it gets the deficit from the middle (free
mixed coefficient) or from the ramps of the trapezoids (all fixed), in agreement with `XII8`.

## 6. My own experiments (exact digits from the big integers n², n³; `B/refB_exact.py`)

1. **Formula (1)**, re-derived and coded by me, against real digits: 1,748,166 positions of nine words (m from
   30,087 to 331,777), margins p + 1 above each junction: 0 mismatches, 0 zero phases.
2. **Law (7)** (`B.out`, `B2.out`): for each cube segment, the cell masses predicted from the exact carry
   w = F mod R alone (ℓ and Y uniform and independent) against the real digits, cells (r mod R) × 10 bins of y.
   L¹ distance 0.016–0.043 at m = 300,171 (noise scale 0.029–0.050), 0.055–0.107 at m = 30,531 (noise 0.09–0.16);
   same quality for R ∤ m (R = 6, m ≡ 3; R = 12, m prime), for q = 2 (𝒦₉), for m = 2¹²·3⁴. For a segment with X = 0
   the law fails (0.44), as it must: that segment is linear. Seam: at m = 300,171 the density at the top of class
   r and the bottom of class r − 1: 0.76/0.82, 0.38/0.39, 0.66/0.59 (bins of width 0.1, slopes present).
3. **Law (9)** (`B.out`, `B2.out`, `B3.out`): hits of each quadratic cube segment in the image of each linear
   block against Σ ρ̂·Q̂ over cells. Totals (observed / product law, units of m): 0.2484/0.2482, 0.2325/0.2339,
   0.2716/0.2723, 0.2345/0.2354, 0.2404/0.2394, 0.2380/0.2377, 0.2829/0.2825, 0.2506/0.2504, 0.2414/0.2399.
   Sensitivity: with R not a multiple of a block's g the same statistic is off by a factor 1.5–3 (G2).
4. **Deficits of class words** (`A.out`): 𝒦₃, 𝒦₈ (with a = 2, c = m − 2), 𝒦₉, pairs a + c = m and generic, at
   m ≈ 3·10³, 3·10⁴, 3·10⁵, eleven splits (every split at 3·10³, every 100th at 3·10⁴): the smallest deficit found is
   0.30·b; no decrease with m.
5. **Exhaustive minimum over all two-run words** (`C0.out`, `C.out`): (b − D)/b ≥ 0.167, 0.200, 0.200, 0.233,
   0.244, 0.245 for b = 30, 50, 80, 120, 160, 200. For b = 200 (m = 199 prime) the minimum 49 = 0.245·b is the
   value 0.24 that the product law gives for prime m (cubes of density 3/5 against squares of mass 2/5).

These do not prove the theorem (they cannot reach the hypothetical sequence), but they show that the two laws
are facts about real words and not artefacts of a synthetic test, and that nothing near-nice exists in the
families where our own methods are weakest.

## 7. The least secure step, and an explicit version

Least secure, in the sense of most compressed: **(9), second line, for a quadratic block with fixed X against a
linear block with free inverse** (§3 "Joint laws" + §4 first bullet). It is the one place where a
two-frequency quadratic sum, the identity (5) and a moving constant are combined, in about ten lines. I
re-derived it (G1) and it holds on real words.

An explicit δ, B would need: (i) heights instead of "fixed/free": each of the ≤ 4 monomials and each inverse is
either fixed at height ≤ H or has no relation up to height H′; (ii) (6) then gives character averages
≤ C/√H′ + 2H′/N, to be fed into an Erdős–Turán–Koksma inequality on the 2- and 3-torus for cells of size ε;
(iii) the endgame made quantitative: f is Lipschitz with constant ≲ 20Rq (each block ≤ 2Rq/|τ| + 2α), its mean
is between 1/10 and 3/5, so an interval of length ≳ 1/(400Rq) has 1/20 ≤ f ≤ 13/20; there either the linear rate
is ≥ 0.175 and the product law gives repeats, or labels are missing, so the deficit is ≳ 10⁻⁵/(R²q) (my rough
count); (iv) R is the
lcm of the g and of the j of the fixed inverses, so δ depends on the heights of the fixed quantities, while the
errors of the free ones must be below δ: this is not circular only after a pigeonhole over a chain of scales
H₁ < H₂ = H₁^C < … with one more level than there are quantities (about fifteen, my estimate). The resulting B is
of the order H₁^(C^15): explicit, and far beyond any computation. An effective threshold of useful size cannot come out
of this proof without a different treatment of the fixed/free dichotomy.

## 8. What I re-derived, what I only read, what I did not check

- **Re-derived on paper:** the phase formulas F₂, F₃ and (1); (2); the carry identities (4), (5); the exact form
  of w on a class and the second differences; the use of (6); (7) and its continuity, R | m and R ∤ m; the
  membership test (8), both inverse cases; (9); C1; the coefficients X₁, X₇, the three coefficients for a
  negligible run, the nine for a + c = m; the divisibilities and the transfer of §5; the counting of §6.
- **Tested numerically with my own code:** (1), (7), (9), deficits (§6).
- **Only read:** the four Lean files (statements match their use; `obstruction` is conditional on the limit
  hypotheses, as the notes say; not compiled by me); `NOTES.md`; the two Python programs (not run).
- **Not checked:** that the Lean files compile and the axiom lists; the contribution's regression counts and its
  table of `measure.py`; the comparison with the upstream Lean statement of conjecture 12; any numerical value
  of δ or B (none is claimed); a fully written ε-version of G1 (I give the argument, not the page).
