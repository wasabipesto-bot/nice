# Referee A: pull request 90 (`spaced-lifts`), the non-unit classification from 10⁹ and the synthesis

Started 17:50 UTC, finished 18:10 UTC, 2026-12-18 (both by `date -u`). Working files: `contrib-checks/pr90/A/`
(`FIRST.md`, written before the proof was read; `arith.py`, `ledger.py`, `thresh.py`, `tightdetail.py`, `test10.py`
and their outputs `*.out`). All computation ran on eventeo in `~/research/contrib-check-pr90-a/`, one process,
`nice -n 15`, `ulimit -v 3000000`, standard library only; nothing under `/tmp` or `/dev/shm` on ivory; the
contributed programs (`first.py`, `fourier.py`, `grid.py`, `test.py`, `reproduce.sh`) were read, not run or copied.
Referee B's files were not read. Contribution at working copy `931c772`.

## Verdict

**(i) Non-unit statement: PROVED AS STATED** (from m ≥ 10⁹, with 5 ∤ m and m ≢ 2 mod 4), subject to the cited
inputs XII15 Lemmas A, B, C, E, F, G, H, Corollary A and Ranks §1 (the rank lemma, recorded with C12.54), which are
used in their stated forms. I found no gap. The whole finite calculation was re-done in my own code in directed
exact arithmetic and reproduces every table of the text, with every decisive comparison on the right side.
The tightest analytic line is §3 at g = 3 (cost/margin ≤ 0.90296); the whole chain of my recomputation closes
down to m ≈ 8.64·10⁸. Some (12) steps of the grid are very thin ((val/μ)² ≤ 0.999652) but not load-bearing.

**(ii) Synthesis: the logic is correct as a conditional statement.** With PR 88's unit statement (m ≥ 10⁹, every
unit digit has J, K < ⌈m/10⌉, using PR 84 for 2 ≤ H ≤ 24, where 84's size condition m ≥ 2048(H² + 2)² ≤ 684,204,032
holds at m ≥ 10⁹) and (i), the hypothesis of C12.59 holds for every m with 10⁹ ≤ m < 9·10¹², 5 ∤ m,
m ≢ 2 (mod 4); C12.59 then excludes nice two-run numbers there, C12.55 does for m ≥ 9·10¹², and XII14 Proposition V
for 5 | m or m ≡ 2 (mod 4). PRs 84 and 88 are not vouched for here.

## Recordable statements

1. *(Non-unit, PR 90.)* Let m = b − 1 ≥ 10⁹ with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, g = gcd(m, x²) > 1. If
   J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, then Q·x³ = g·m·A + τ with integers Q ≥ 1, A, τ, gcd(A, Q) = 1, and
   (g, Q, |τ|/g) one of (3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3), (9,2,6),
   (9,3,3) — the eleven classes of XII15 (S⁺)/C12.54(b), in (g; Q; |τ|) notation (3;1;9), (4;1;8), (4;1;16),
   (4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54), (9;3;27).
2. *(Synthesis, conditional.)* IF PR 88's unit theorem holds as stated (m ≥ 10⁹, gcd(x, m) = 1 ⇒ J(x), K(x) <
   ⌈m/10⌉; it uses PR 84 for x = ±1 + j·m/H, 2 ≤ H ≤ 24, inside 84's stated range) THEN there is no nice two-run
   number for any base with m = b − 1 ≥ 10⁹. Inputs: statement 1 (this report); PR 88 and through it PR 84 (under
   check by other referees, not proved here); C12.59 (its own range 16,000,000 < m < 9·10¹², with its recorded
   inputs); C12.55 (m ≥ 9·10¹²); XII14 Proposition V (5 | m or m ≡ 2 mod 4); [C12]. Every input is used in its
   stated form and range; 10⁹ > 16,000,000.

## What I recomputed (directed exact arithmetic; ppm = millionths)

Arithmetic (`arith.py`): π enclosed by Machin with alternating-series bounds (width < 10⁻²⁵); |sin πθ| bounded above
by an alternating Taylor sum to degree 29 in integer fixed point (2⁻¹⁰⁰) with directed rounding at the exact argument
(no mesh: tighter than the contributor's 1/10000 mesh); trapezoid coefficients |Û(j)| ≤ |sin πwj sin πhj|/(π²hj²)
rounded up at 2⁻⁶⁴, j ≤ 4096; every Fraction rounded outward at 2⁻⁹⁶; square and higher roots by integer roots
rounded in the safe direction; main terms and margins are lower bounds, costs upper bounds. Tails as in the text
(Σ_{j>N} j⁻² ≤ 1/N, Σ j^{−3/2} ≤ 2/√N, Σ_{k>K} k^{−5/2} ≤ (2/3)K^{−3/2}, k^{−7/2} ≤ (2/5)K^{−5/2}, ζ(3/2) ≤ 3,
ζ(7/2) ≤ 7/5, ζ(5/2) ≤ 5/3, block tails "first term + integral"), each re-derived.

### §2 (spaced lift, full window), m ≥ 10⁹  — mine vs the text's table

| g | origin | loss | common | initial (5) | final μ | D² | caps (L,N,r) |
|---|---:|---:|---:|---:|---:|---:|---|
|3|20000.000|980.810|630.537|8575.040|17216.19|44|(1,1,44),(1,2,15),(1,3,4),(1,6,1),(2,1,2)|
|4|20000.000|1491.047|587.334|11515.258|15793.27|70|(1,1,70),(1,2,16),(1,4,2),(1,5,1),(2,1,4)|
|7|20000.000|1861.421|475.086|10799.597|16103.83|72|(1,1,72),(1,2,2),(1,3,2),(2,1,4)|
|8|20000.000|2265.576|464.758|10106.760|15789.43|66|(1,1,66),(1,2,8),(2,1,4)|
|9|20000.000|2732.189|540.434|12481.490|14270.52|64|(1,1,64),(1,2,13),(2,1,4)|

Identical caps and D² to `first.py`'s stated output; the text's numbers (981, 631, 8577, 17216, …) are the same up to
its coarser rounding. Initial μ exceeds both large-direction bounds (L or N > 32) in every row. (The origin is
w·a²/g = .08·(1/2 − 10⁻⁹)² = 19999.99992 ppm; the text truncates to 19999.)

### §3 (narrow projection, unit step) — the five tight lines (worst direction is (1,1) in every row)

| g | margin λ(w − p·b) ≥ | cost ≤ | ratio ≤ | slack | text | fails below m ≈ |
|---|---:|---:|---:|---:|---|---|
|3|3305.744|2984.930|0.902953|320.8|3305 / 2986|8.64·10⁸|
|4|4407.659|3644.017|0.826747|763.6|4407 / 3645|7.21·10⁸|
|7|6281.579|4606.778|0.733379|1674.8|6281 / 4608|5.74·10⁸|
|8|7178.947|4081.387|0.568522|3097.6|7178 / 4082|3.76·10⁸|
|9|8076.315|5810.936|0.719503|2265.4|8076 / 5812|7.36·10⁸|

λ = .0333924 (g = 3, 4; box q₁ = 40, t₁ = 150). The diagonal (1,1) at g = 3, 4 uses the translate estimate (10);
maximising r over the cap: r = 42 (g = 3) and r = 70 (g = 4), as stated. "Fails below" = the least m (bisected to
0.2 %) at which my §2 + §3 (+ §4 for g = 3, 4) chain for that row still closes, recomputed with every m-dependent
quantity at that m (`thresh.py front`).

### §4 (bridge), m ≥ 10⁹

7,920 (g = 3) + 11,800 (g = 4) = **19,720** combinations (Q ≤ 40, t ≤ 150 multiple of 3 resp. 2, outside the box
Q ≤ 16, t ≤ 80, times the 5 cap directions): every one satisfies d₊g²r(L³t² + N³gQ²) < 10⁹ (largest 32,432,400 at
g = 3; 258,944,000 at g = 4). Equalities L³t² = N³gQ²: 8 and 28; least λ′ = .0384209 (g = 3, (Q,t) = (9,81),
direction (1,3)) and .0374772 (g = 4, (6,96), (1,4)) against λ = .0333924: as stated (.038420, .037477, .033393).
Remainder Q²/T₀² + 2/(π²A₁·10⁶) ≤ 5.07·10⁻⁶ < 10⁻⁵.

### §5 (progressions, 2,826 triples) — counts identical to the text's table

| g | triples | (12) empty | (11) eliminate | projection | parity | §6 | kept |
|---|---:|---:|---:|---:|---:|---:|---:|
|3|416|0|415|0|0|0|1|
|4|640|315|318|1|1|2|3|
|7|420|418|1|0|0|0|1|
|8|360|359|0|0|0|0|1|
|9|990|981|4|0|0|0|5|

Kept = exactly the eleven triples. Tightest decisions at m = 10⁹: the (11) eliminations are integer comparisons, largest left side 243,269,632 < 10⁹ ((4,16,80), direction
(1,1), r = 1); the one projection ((4,4,8)) has ratio ≤ 0.4754; the (12) steps are the thin ones: of 2,073 decisive
(12) steps, 31 have (val/μ)² > 0.98, the largest **(val/μ)² ≤ 0.999652** (direction (1,1), μ ≥ 182,357.9 ppm, test
(w,h,p,c) = (.319996, .08, .25, .12)) at the g = 4 triples (Q, 22) with Q = 1, 3, 5, 7, 9, 13, 15, then 0.999321 at
(4, Q, 42), 0.999168 at (7, 3, 7). Largest decisive value per row: g = 4 0.999652, g = 7 0.999168, g = 8 0.710509,
g = 9 0.870544 (g = 3 closes by (11) only). These thin steps are not load-bearing: had (1,1) survived with r = 1,
(11) eliminates it (e.g. d₊g²r(t² + 4Q²) ≤ 128·(22² + 4·15²) = 177,152 < 10⁹, and t² = 4Q² fails for t = 22, Q odd),
and the whole g = 4 row of my grid still closes down to m ≈ 7.09·10⁸ (below).

### §6 (the rows (4,1,6) and (4,3,6))

| Q | d | margin | cost ≤ | ratio ≤ | text | fails below m ≈ |
|---|---|---:|---:|---:|---|---|
|1|4|21250|18583.698|0.874527|21250 / 18593|7.95·10⁸|
|1|8|21250|15939.989|0.750117|21250 / 15950|5.43·10⁸|
|3|4|55000|50519.364|0.918534|55000 / 50524|8.44·10⁸|
|3|8|55000|37362.358|0.679316|55000 / 37366|4.61·10⁸|

Q = 1: largest d·16·r(36L³ + 4N³) over the surviving directions 48,222,208 (d = 4) and 23,715,840 (d = 8), never
36L³ = 4N³ — as stated. Q = 3: §5 leaves exactly {(1,1): r ≤ 1}, as stated. The checks b + 2·8·A² ≤ S (Q = 3) and
b + 64A² ≤ S (Q = 1) hold.

### The m below which each row fails (my chain, all m-dependent quantities at that m; bisection to 0.2 %)

| row | §2+§3(+§4) | §5 grid (all its triples) | §6 | the row closes from |
|---|---|---|---|---|
| g = 3 | 8.64·10⁸ | 7.18·10⁸ | — | 8.64·10⁸ |
| g = 4 | 7.21·10⁸ | 7.09·10⁸ | 8.44·10⁸ (Q = 3, d = 4); 7.95·10⁸ (Q = 1, d = 4) | 8.44·10⁸ |
| g = 7 | 5.74·10⁸ | 1.81·10⁸ | — | 5.74·10⁸ |
| g = 8 | 3.76·10⁸ | 1.46·10⁸ | — | 3.76·10⁸ |
| g = 9 | 7.36·10⁸ | 3.34·10⁸ | — | 7.36·10⁸ |

(Each figure: fails at the lower bisection point, passes at the upper; `fronttr.out`, `gridtr.out`, `six.out`. The
grid figure is the least bisected m at which every non-kept triple of the row closes, §6 excluded.) So the binding
line overall is §3 at g = 3 (ratio ≤ 0.90296 at 10⁹; fails below ≈ 8.64·10⁸), then §6 Q = 3, d = 4 (ratio ≤ 0.91854,
fails below ≈ 8.44·10⁸): the threshold 10⁹ has 14–16 % of room in m.

## The mathematics, step by step

**Spaced lift (§2, (6)–(7)).** Verified. For each k of the cube window, P(z)·Σ_b U(gRb/m)P(z + A₀ − gb) = 0:
P(z) > 0 gives 1/M < z < 1 − 1/M, so (ii) of XII15 Lemma A holds since 1/M ≥ 1/b; P(z + A₀ − gb) > 0 is (i) for the
lift t = A₀ − gb, j′ = b; U > 0 puts R·b/(m/g) in the interior of the arc I of Lemma B(d) (w + h = .099999g <
g(1/10 − 5/m)), so Lemma B(b) forbids the collision Lemma A asserts. Poisson summation in b (spacing g) gives the
frequencies ξ = jR/m + s′/g with coefficients P̂(ξ)/g, and P(z)e(ξz) on [0,1] has coefficients P̂(i − ξ) (P vanishes
near 0 and 1). Since g | X, s′X·C(k,2)/g ∈ ℤ, so every term of mode (i, j) has quadratic coefficient (i + jR)X/m
and only its linear phase depends on s′ (s′β, β = X/(gm)). **Where g is lost:** the s′ = 0 term of the constant mode
is Û(0)P̂(0)²/g = w·a²/g, whereas the whole constant mode carries weight w·Y₀. **Why the total weight is kept:**
(1/g)Σ_{ξ∈α+ℤ/g} H₀(ξ)H₀(i − ξ) is, by Poisson over ℤ/g, ∫H₀(ξ)H₀(i − ξ)dξ (the dual terms vanish because the
convolution of two tents of half-width a is supported in (−2a, 2a), 2a < 1 ≤ g|k|), independent of α and g; it is the
transform of the squared tent: Y_i = (1 − sinc 2ai)/(π²ai²), Y₀ = 2a/3, Σ_i Y_i = 1 (I redid the integral). Y_i ≤ Y/i²
with Y = 1/(2π²a²) holds with equality in the worst case (|sinc 2ai| ≤ 2/(M − 2) = 1/(2a) − 1). The loss line
(Fejér kernel D_T(s′β) ≤ (m/(2Tt₀))² ≤ (M/(2T₀t₀))² for 0 < |s′| ≤ Q₀; tail Σ_{|s′|>Q₀} H₀(s′/g)²/g ≤
2g³/(3π⁴a²Q₀³)) and (8) (line moved to the right side; denominator r/gcd(k, r) at the k-th multiple; directions with
L or N > 32 excluded since μ exceeds 2wY·3/33² and 2Y(7/5)/(π²h·33²)) are correct.

**(3), (4), (5).** (3) by the subtraction argument (Z | r(l,n)·r(i,j)·(lj − in)); (4) from |lj − in| ≤
max(L,N)(|i| + |j|) and 1/Z = e/m ≤ e₊/M; (5) is Ranks §1 (1) with B-blocks (central block diameter B, outer
blocks diameter B − 1), transposition legitimate since R is a unit modulo Z (g | e so Z | m/g). Axes are never small
(r ≥ Z/|index| > √Z/|index|), so the size condition of XII15 Lemma D(iii) is not needed.

**§3 cutoff.** Λ(A₀/g)U(V)(1 − P₁(y)) = 0 by Corollary A: with the nearest lift |u₀| < gA₁, ‖y‖ ≤ gA₁/2 + 1/b,
inside the plateau since p − c = .04g > g(A₁ + 2/M). Lemma F(i) (mass one, linear phases) keeps (2) valid; λ is Lemma
F(ii) with a₀ = A₁, δ = t₁/m, T ≥ m/20 − 3. The refined Lemma E bound b = ⌈N(w + h)⌉/N for L = 1 is valid (the
U-support of length w + h meets at most ⌈N(w + h)⌉ periods of length 1/N, each of P-integral p/N).

**Translates (10).** Verified algebraically: with s = gcd(h₀, t), A = tR/s, C = (h₀/s)u₀′: gcd(A, h₀/s) = 1 makes
gcd(rh₀/s, A + Ci) = gcd(r, A + Ci) (primes of h₀/s never divide A + Ci), gcd(r, A, C) = 1 (gcd(r, u₀′) = 1), so each
d_i is prime to C and b₀ = −zA works; in fact G_i | s·gcd(r, i − b₀), stronger than (10). `Translate.lean` proves the
common-offset construction from a Bézout witness. Brute-force test (`test10.py`): 18,000 rows (random Z ≤ 4,000 and smooth Z, R units with forced large h₀, six translates t each), 0 failures of (10) and 0 of the stronger form; in 8,737 rows C was not a unit modulo r.

**§4.** (11) re-derived (Bézout B₁² for q², R·X ≡ g·x, the sum of cubes, cancelling X at cost d, Q²X² ≡ τ² mod m).
The case split is sound: either a resonance in the small box (→ §5), or none, in which case the §2 caps hold and §3
gives a resonance (Q,t) in the big box necessarily outside the small one; (11) at q = 1 forces L³t² = N³gQ² (with
n < 0); λ′ re-derived (j ≤ 10⁶ not ≡ 0 mod Q: ‖jβ‖ ≥ .85/Q; j = iQ: ‖jβ‖ = it/m).

**§5.** Same construction as XII15 Proposition 2 with T = ⌊fm⌋ (ν/t = ρ/Q = f), α ≤ α₁ and t/(2M) ≥ t/(2m) on the
conservative side; my code asserts every admissibility condition for every test. B₁ = gcd(Q, t) = gcd(Q, m) (from
gcd(A, Q) = 1); e = gcd(m, Q²X) = gcd(m, B₁²X) ∈ [max(g, B₁), d₊B₁²]. The elimination rule (discard unless
L³t² = N³gQ² or d₊B₁²g²r(L³t² + N³gQ²) ≥ M) is (11) for either sign of n. Caps are carried across test functions
legitimately (the line and r depend on x and Q only). Lemma G divisibilities used: 3 | t (g = 3), 2 | t (4), 7 | t
(7), 8 | t (8: 64 | τ), 3 | t (9); d₊ = 3, 8, 7, 8, 27. Parity for (4,2,2): x even, 4 | m ⇒ 2x³ − 4mA ≡ 0 (mod 16) ≠ ±8;
also checked by residues mod 16.

**§6.** (13) is exactly the two ranges of XII15 Lemma C (s ≥ T: √s/T ≤ S; s < T: 1/√s + s^{3/2}/(4T²) ≤ 1/√s +
1/(4√T)); e₋ = Qd (3 | m and gcd(3, d) = 1 for Q = 3), e₊ = Q²d. The baseline-plus-excess accounting (axes to 4096
free since b + 64A² ≤ S; ranks ≥ 3 at S′ = max(S, V₃ + b); two leaders per block and sign with the positive part
[A(i² + j²)^{1/4} + b − S′]₊; block and address tails) is correct as written.

**g ≤ 10 and the residues.** Lemma B(c) gives g ≤ m/(⌈m/10⌉ − 4) < 11; 5 ∤ m removes g = 5, 10; m ≢ 2 (mod 4) removes
g = 2, 6 (v₂(g) = 1 needs v₂(m) = 1). So g ∈ {3, 4, 7, 8, 9}, as used.

## Synthesis (§8)

C12.59's hypothesis is "every digit with an end ≥ ⌈m/10⌉ lies in one of the eleven classes (in particular no unit
digit has such an end)" for 16,000,000 < m < 9·10¹², 5 ∤ m, m ≢ 2 (mod 4). For 10⁹ ≤ m < 9·10¹² in those residue
classes: unit digits by PR 88's statement (exactly "J, K < ⌈m/10⌉ for every unit, m ≥ 10⁹"); non-unit digits by
statement 1, whose relation (Q·x³ = g·m·A + τ, gcd(A, Q) = 1, the same eleven (g; Q; |τ|)) is the class membership of
C12.54(b)/XII15 (S⁺). PR 88 calls PR 84 only for x = Z + j·m/H, Z = ±1, 2 ≤ H ≤ 24 (its §4), and 84's size
condition there is at most 2048·578² = 684,204,032 < 10⁹. So the hypothesis of C12.59 is obtained in the whole range,
conditionally on 88 (and 84). PR 86 is not used. No base falls through: m ≥ 9·10¹² is C12.55, 5 | m or m ≡ 2 (mod 4)
is Proposition V at every m.

## Gaps and slips

- No gap found.
- Thinness (not an error): some decisive (12) steps have (val/μ)² up to 0.999652; they are backed by (11), and the
  rows close well below 10⁹ in my recomputation.
- Slip: §2 table "origin 19999" is the truncation of 19999.99992.
- Slip (presentation): the text says (10) gives G_i | |t|·gcd(r, i − b₀); the proof gives the stronger
  G_i | gcd(h₀, t)·gcd(r, i − b₀).

## Lean

`Translate.lean` read in full. Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom` declaration or `opaque`; the only hits are the
two `#print axioms` lines. Compiled unmodified on eventeo (`~/research/contrib-check-pr90-a/lean/`, links to the
resolved packages, Mathlib fc4f59e = the stated pin, Lean v4.36.0, systemd scope MemoryMax=7500M MemorySwapMax=0,
14 GB available), `lake env lean -DwarningAsError=true -o build/Translate.olean src/Translate.lean`: **exit 0**; my
`Axioms.lean` (imports it): exit 0. Axioms of `translate`, `inverse`, `parity`: **[propext, Classical.choice,
Quot.sound]**.
What it proves: `inverse`/`translate`: for integers r, c, a with a three-way Bézout witness p·r + q·c + w·a = 1 and any
finite list of i, there is one b with gcd(r, a + c·i) | i − b for every i in the list (the common offset of (10),
including c not a unit mod r); `parity`: m = 4j, x = 2k ⇒ 2x³ ≠ 4mA ± 8. It does not prove (10) from Z, R, h₀ (the
reduction G_i = s·gcd(r, A + Ci) and gcd(r, A, C) = 1 is in writing, checked above), nor any Fourier estimate or
the ledger.

## Not checked

- PRs 88 and 84 themselves (other referees); C12.59, C12.55, Proposition V beyond their recorded statements.
- The cited XII15 lemmas and Ranks §1 are used as recorded (I checked that each is used in its stated form, not
  re-proved them).
- Whether each ledger line is monotone in m between the bisection points (the "fails below" figures are bisections
  of the full chain at single values of m, 0.2 % resolution; for m ≥ 10⁹ only m = 10⁹ itself was evaluated, the text's
  monotonicity reductions to M — √m/(m/20 − 3) and m/(m/20 − 3) decreasing, 1/Z ≤ e₊/M — being verified by hand).
- No in-situ test of long ends at real moduli (referee B's task).

## Rule breaches

None known.
