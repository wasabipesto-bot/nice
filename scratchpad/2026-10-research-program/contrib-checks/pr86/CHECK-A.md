# PR 86 (`short-direction`, issue 85), referee A (written 2026-12-18 18:11 UTC)

Read in `~/projects/niceness-conjectures/contrib/lumen/short-direction/` at 931c772 (PROOF.md, NOTES.md, Eliminate.lean;
check.py and coefficients.py read, not run, not copied). `unit-arcs/NOTES.md` is unchanged between the cited 3daf333 and
931c772. Working files: `contrib-checks/pr86/A/` (FIRST.md written before the proof; `verify.py`, `thresh.py`, outputs).

## Verdict

**Classification: PROVED AS STATED, in two parts.** (a) Non-unit part: independent of PR 84. (b) Unit part: proved
except at the five diagonal cases g = 1, Q = t = 1, …, 5, which rest on PR 84's theorem for 2 ≤ h ≤ 50 (PR 84 is still
under check; not vouched for here). I found no gap that changes a step. The whole directed calculation, re-done in my
own exact code, gives the author's counts in every column.

**Consequence with C12.59: PROVED as a conditional statement.** What is proved is exactly the hypothesis of C12.59 for
4·10¹⁰ ≤ m < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4). The eleven triples (g, Q, t = |τ|/g) are XII15's eleven classes
(g; Q; |τ|), with the same relation QX = gmA + τ, gcd(Q, A) = 1. "No unit digit has a long end" is included.

## Recordable statements

(i) Let m = b − 1 ≥ 4·10¹⁰ and E = ⌈m/10⌉. **(a)** If 5 ∤ m, m ≢ 2 (mod 4), gcd(x, m) > 1 and J(x) ≥ E or K(x) ≥ E,
then QX = gmA + τ, gcd(Q, A) = 1, with (g, Q, |τ|/g) one of (3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8),
(9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3). This does not use PR 84. **(b)** For every unit digit x, with no condition
on m: J(x), K(x) < E. This uses PR 84 for exactly one set of digits: g = 1, Q·x³ ≡ ±Q (mod m) with Q ∈ {1, …, 5},
whose line is the negative diagonal with cap r ≤ 17, 3, 2, 2, 2. These are x = ±1 + a·m/h with h | gcd(m, rQ²),
2 ≤ h ≤ 17, 12, 18, 32, 50 respectively, gcd(a, h) = 1. PR 84's condition m ≥ 2048(h² + 2)² holds at every such h: the
largest is 12,820,488,192 at h = 50, and 4·10¹⁰ exceeds it. h = 1, that is x = 1 or m − 1, is covered by XII15 Lemma T.

(ii) Conditional on PR 84's theorem for 2 ≤ h ≤ 50, and with C12.59 for 4·10¹⁰ ≤ m < 9·10¹² and C12.55 for m ≥ 9·10¹²
(both as recorded): there is no nice two-run number in any base b with b − 1 ≥ 4·10¹⁰. Without PR 84, (i)(a) together
with C12.59 leaves exactly the unit digits of the five diagonal families.

## The directed calculation (re-done in full; `A/verify.py`, `A/first.out`, `A/grid.out`)

My code is independent and written from the text. It uses Fractions and integers only. π lies in
[3.1415926535897932384626433832795028841971 ± 10⁻⁴⁰], checked by Machin's formula. Each |sin πy| is enclosed by Taylor
polynomials in fixed point at scale 10³⁰ with directed rounding (no 1/10⁴ mesh). Tails, π, roots and rounding all go
the safe way; caps and decisions are made on integers rounded the safe way. Run on eventeo, one process, nice 15,
3 GB cap; the first pass took 5 s, the grid about 30 s.

**First pass (§3) at M = 4·10¹⁰.** Values in millionths. The margin is (w − p)λ, enclosed with the π bracket. For the
cost, the upper end is the rigorous bound; the lower end is the same formula with lower coefficients and no tails. The
last column is the least M at which the line still holds with the same trapezoids and every M-dependent term
recomputed (bisection; spot-checked above and below).

| g | first μ ≥ | D² | margin | cost formula | rank only ≤ | fails below |
|---|---:|---:|---|---|---:|---:|
| 1 | 5531.1 | 40 | [1168.699, 1168.699] | [1071.22, **1130.23**] | 7731.4 | 3.7408·10¹⁰ |
| 3 | 6584.2 | 118 | 3506.098 | [1211.72, 1262.54] | 9615.4 | 1.2663·10¹⁰ |
| 4 | 4156.7 | 133 | 4674.798 | [1534.16, 1595.94] | 12292.4 | 2.3457·10¹⁰ |
| 7 | 6985.5 | 206 | 8180.896 | [1167.85, 1204.13] | 10488.4 | 1.0310·10¹⁰ |
| 8 | 6817.3 | 178 | 9349.595 | [1003.44, 1033.25] | 10054.1 | 9.262·10⁹ |
| 9 | 4364.6 | 141 | 10518.295 | [1405.12, 1446.32] | 13286.9 | 1.9310·10¹⁰ |

The binding line is g = 1: 1130.23 < 1168.70, a 3.3 % margin. It holds at 3.7411·10¹⁰ and fails at 3.7408·10¹⁰.
D² agrees with the author in every row. My μ is 1–2 ppm larger than the author's because I use no sine mesh.

**Grid (§4), all 14,560 triples, same order and rules, at most six iterations as in the text:**

| g | 1 | 3 | 4 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|
| outcome | line 3, elim 5957, proj 35, diag 5 | class 1, elim 1999 | line 2970, elim 26, proj 1, class 3 | line 838, elim 1, class 1 | line 719, class 1 | line 1992, elim 3, class 5 |

There are no open triples. The kept set is exactly the eleven. Every count equals the author's table. No window
condition failed (the author asserts these; I tested them and would have skipped a test that failed). The tightest
projection closure is (4, 3, 6) with cost/margin ≤ 0.774; the next is (1, 6, 6) with 0.484. The eliminations and
diagonal tests are exact integer inequalities. The grid alone still closes at M = 3.742·10¹⁰. At 3·10¹⁰ it fails at
seven g = 1 triples with Q ≥ 36, e.g. (1, 40, 40). **So the whole calculation holds from 3.7411·10¹⁰, and its
binding line is first pass g = 1.**

## The new step and the resultant, read as proofs

- **(1).** B = gcd(Q, t) = gcd(Q, m) follows from primitivity, both directions by valuations. gcd(m, Q²F) = gcd(m, B²F)
  holds valuation by valuation. g | e, B | e and e ≤ gcd(m, B²)·gcd(m, X) ≤ d₊B². So 1/Z ≤ a = d₊B²/M and
  Z ≤ m/max(g, B). Lemma G's d₊ and the step for t were re-derived (g = 4: d ≤ 8; g = 9: d ≤ 27; 8 | t for g = 8).
- **Denominators.** m/gcd(m, cy) = Z/gcd(Z, y) because gcd(m/e, c/e) = 1. R is a unit mod Z.
- **(2) and the line.** Z | r(l + nR) and Z | r(i,j)(i + jR) give (2). Two small vectors are therefore parallel. An
  axis is never small because r(i,0), r(0,j) ≥ Z/|index|. This is cleaner than XII15 Lemma D(ii), and needs no size
  condition.
- **Error terms.** The off-line bound 1/√r(i,j) ≤ D√a(√|i| + √|j|) holds for any primitive line once D² ≥ r·max(L,N)
  for the actual line. The common term charges both axes by √(a|index|) and every √r/T by √(M/max(g,B))/(fM − 1).
  This is valid for m ≥ M because √m/(fm − 1) decreases, T ≥ fm − 1 in §3 (T ≥ m/20 − 3, f = 1/20 − 2/M) and
  T = ⌊fm⌋ in §4. The rank option is Ranks §1 (1) with a replaced; its rank lemma uses only 1/Z ≤ a (checked by pr76 A,
  Lean `rankThree`/`rankFour`). Taking V₃′ − V₄′ over upper bounds is legitimate because V₄′ ≤ V₃′.
- **The wide lift is not used as a projection (new step).** With the cutoff, E_T G = 0, the origin term is
  ≥ w(1 − p)λ, and the line modes at k(l, n) have denominator r/gcd(k, r). Their √r/T parts are already in the common
  term, and Lemma F(i) gives absolute coefficient sum 1 for Λ times the lift factor. Hence μ ≤ S(L,N)/√r, which is (5).
  The tails of S were checked: Σ_{k>64} k^(−7/2) ≤ (2/5)·64^(−5/2), and the bound 10/(3π³min(h,c)65²) for
  max(L,N) ≥ 65 via ζ(5/2) ≤ 5/3. The update r ≤ ⌊(S/μ)²⌋ keeps the actual line. Caps may be carried between tests at
  the same q, because the line depends only on q and the digit. No cap passes between q = 1 and q = Q.
- **First pass → resonance.** Lemma F(ii) with Q₁ = 40, δ = 150/m and e₁ ≤ M/(150(M/20 − 3)). The plateau condition
  is p − c > g(a₀ + 2/M), which gives ‖y‖ < (p − c)/2. The support is w + h < g(.1 − 5/M). Then Q ≤ 40, 1 ≤ t ≤ 150,
  with τ ≠ 0 because m/d > 40, and g | τ after reduction.
- **§4.** This is XII15 Prop. 2 with ρ = Qf, ν = tf and T = ⌊fm⌋. The trimmed length is ≥ αm because 9m/M ≥ 7. The
  bracket dominates t̄ termwise (α ≤ α₁ and t/(2M) ≥ t/(2m)), and g·bracket + 2g/M < p − c gives the plateau and
  |u₀| < 1.
- **(6).** I derived it by hand: m | rB²(l + nR)X, then RX ≡ gx, then the sum-of-cubes cofactor, then cancel X
  (gcd(X/d, m/d) = 1), then multiply by Q² and use QX ≡ τ. The discard rule d₊B²g²R₀(L³t² + N³gQ²) < M ≤ m·d₊/d is
  correct for both relative signs. In the diagonal rule the positive sign gives 2R₀Q⁴ < M. The negative sign gives
  Z | r(1 − R), so m | rQ²(x² − 1); together with m | Q(x³ − ε₀) this gives x ≡ ε₀ (mod m/gcd(m, rQ²)), and
  h₀ | gcd(m, rQ²) with a coprime to h₀. This is exactly PR 84's hypothesis.
- **Synthesis (§6).** [C12] makes one end long. For units the classification needs no congruence condition. The
  g-list {1, 3, 4, 7, 8, 9} is the congruence-restricted one. C12.59 covers [4·10¹⁰, 9·10¹²) and C12.55 the range
  above. Nothing falls between.

Slips: none that matter. "Lemma H places a centre within Q/2" is as in XII15. The author's "first μ" column is rounded
down, as stated.

## Lean (`Eliminate.lean`)

The scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom` and `opaque` found only the three `#print axioms` lines.

The compile ran on eventeo in `~/research/contrib-check-pr86-a/lean/`, with links like pr46-a and mathlib at
fc4f59e5 (the pin). It used a systemd scope with MemoryMax=7500M and MemorySwapMax=0, under flock, with 14 GB
available. `Eliminate.lean` exited with code 0, and so did my `AxCheck.lean`. `eliminate`, `compress` and
`determinant` depend on [propext, Classical.choice, Quot.sound].

What they prove:
- `eliminate`: from m = dz, x³ = dX′, X′I ≡ 1 (mod z), m | rB²(l + nR)x³, Rx² ≡ g (mod m) and Qx³ = gmA + gt, it
  follows that z | rB²g²(l³t² + n³gQ²). This is (6) after the input m | rB²(l + nR)X, which is derived in the text.
- `compress`: Bézout and primitivity give B | m and (m | Q²F ↔ m | B²F).
- `determinant`: this is (2).

No Fourier, digit or numerical step is in Lean.

## Not checked

- PR 84 itself.
- XII15 Lemmas A–H and T, and the Ranks rank lemma. I used them as stated in their readings, and checked each use
  against its hypotheses.
- C12.59 and C12.55 inputs.
- Brute-force digit tests (referee B's job).
- A grid run with iteration to a fixed point instead of six iterations. It is not needed, since nothing is open.

Rule breaches: none. Nothing was written under /tmp. Ivory was used only for reading and writing. Nothing of mine is
left running on ivory or eventeo (checked 18:10 UTC). I did not write into PLAN-2026-12-13.md, as the assignment says.
