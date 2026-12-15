# PR 46 (`contrib/lumen/smooth-ends/`, issue 45): check B (foundations and own code)

Referee B, 2026-12-15, about 14:33–15:08 UTC. Working files: `contrib-checks/pr46/B/` (ivory) and
`~/research/contrib-check-pr46-b/` (eventeo). I did not read `pr46/A/` or `CHECK-A.md`. I ran none of the contributed
scripts (`reproduce.sh`, `audit.py`, `tests.py`, `dyadic.cpp`); I read `dyadic.cpp` and scanned `Dyadic.lean`.

## Verdict

- **Written part (e ≥ 30): PROVED AS STATED, at the depth checked below.** No step failed. Every explicit inequality
  was recomputed and holds at e = 30 and at e = 31, 32, 34, 40 (`B/consts.out`); every cited lemma is used with its
  hypotheses met (XII5 Lemmas 5–9 hold for any m; the reflection of XII14 §2 uses primality only in its Step 2,
  which (3) replaces). Three steps were checked in outline plus exact instances only, not line by line (§4 sweep
  arithmetic, the cited ±1 collisions of `cofactor-eight` §4.3, the sine-weight expansion of §3): see "Not checked".
- **Computed part (24 ≤ e ≤ 29): the method is sound (read, not run); my own independent re-run covers e = 24 only in
  part** (1 ≤ x < 2,097,152 with 4 ∤ x: 1,572,864 digits, 3,145,728 ends, 1/8 of the exponent, no long end; largest
  J .00547 m, largest K .00098 m), so for 24 ≤ e ≤ 29 the record is "claimed by the contributor's computation; method
  read and sound; independently re-run for 1/8 of e = 24 and for no larger e".

**Statement that may be recorded.** For b = 2^e + 1 with e ≥ 30, every digit 1 ≤ x ≤ m − 1 (m = 2^e) has
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (J(0) = 0), so base b has no nice two-run number (written proof, checked here).
For 24 ≤ e ≤ 29 the same by the contributor's exhaustive computation (sound in design; partially re-run). Nothing is
claimed for e ≤ 23 (but see below: my exhaustive data show the end bound holds for every 9 ≤ e ≤ 22).

**Binding inequality at e = 30:** the cube-separation step of §5.3, (9² + 11²)·85³ = 124,053,250 < P = 2^27 =
134,217,728 (ratio 1.082). Next: the final positivity (H/P)(S/P)·M·√P = 1.248 with M = .063 (1.258 with my lower
bound M ≥ .063476), and 6|τ|qD² ≤ 825,355,440 < m = 1,073,741,824 (ratio 1.30) in the reflection table. All three
fail at e = 29, which is why the written part starts at 30.

## 1. Before the proof (`B/FIRST.md`)

The claim is two monotone window conditions per digit (XII2 §0 [C12]): J(x) ≥ E iff the low digits 0..E−1 of x²/m²
and of −x³/m³ are 2E distinct values; K(x) ≥ E iff the forced square digits z₂+1..E−3 and cube digits z₃+1..E−4
after the point are distinct. With E = ⌈m/10⌉ and L = ⌈b/5⌉ > 2E − 2, short ends exclude every two-run word.

## 2. My own exhaustive computation of the end bound (independent of the contribution)

Digit formulas derived from scratch: for 0 < R < Q, gcd(Q, b) = 1, digit k of the b-adic −R/Q is
⌊b·[R·b^{−(k+1)} mod Q]/Q⌋; low cube: R = x³, Q = m³; low square: x²/m² = 1 + (−(m² − x²)/m²) with the carry of the
+1; high digit j of A/Q is ⌊b·[A·b^{j−1} mod Q]/Q⌋; b^{−1} = 1 − m (+ m²) modulo m² (m³). Implementation `B/ends2.c`
(closed forms), `B/ends3.c` (same, incremental), `B/ends4.c` (+ list and sample modes).

Validation: `B/truth.py` computes J and K by exact long division with Python integers straight from the definition
(no digit formula). It reproduces 35 exact E lines of XII6 (`PUSH24/XII11/data/elines_1001_1e6.txt`, including the
smooth bases 1,153, 1,537, 2,305): 35/35 OK. The C programs reproduce `truth.py`'s exact J and K (uncapped, up to
L − 1) for **every digit of every e = 4, …, 11**: identical files (`B/val_*`).

Results (every digit 1 ≤ x < m, **including 4 | x**, both ends; `B/run_e*.out`):

| e | long ends (≥ E) | largest J < E | largest K < E |
|---|---|---|---|
| 4–8 | 21, 42, 77, 48, 14 | — | — |
| 9 | 0 | .0898 m | .0938 m |
| 10, 11 | 0 | .0654 m, .0679 m | .0762 m, .0640 m |
| 12–20 | 0 | .0627 m … .06251 m (x ≈ m/2 − 2 or 4 \| x) | .0632 m … .06250 m |
| 21 | 0 | .06250 m | .06433 m (x = 254,710 ≡ 2 mod 4) |
| 22 | 0 | .06250 m | .06250 m |
| 24, x ∈ [1, 2,097,152), 4 ∤ x (eventeo, `B/e24_chunk0.out`) | 0 | .00547 m | .00098 m |

So the end bound **holds for every 9 ≤ e ≤ 22 and fails only for e ≤ 8** (tiny bases, E ≤ 26); nothing in the
proof's hypotheses is contradicted (it needs e ≥ 30 for its constants; the computed part starts at 24). Without 4 | x
(e = 16, 18) the largest J is exactly at x = m/2 − 2 (≈ m/16) and the largest K ≈ .022 m at x = m/2 + 2: precisely
the G = 2 digits y = 2P ± 1 that §4 treats separately.

e = 30, 31 (outside any exhaustive reach): 20,000 random digits each with 4 ∤ x: no long end, largest end
.0001 m (`B/sample.out`). Special digits x = 1, 2, 3, m − 1, m − 2, m/2 ± 2, m/2 ± 6, m/4 + 2, m − 6 at e = 24, 30,
31 (`B/special.out`): all below E; J(m/2 − 2) = .0625 m (e = 24, 31), .0492 m (e = 30); K(m/2 + 2) = .0209 m.

Compatibility with C12.14 / XII11: the E-line file has 46 lines with m = 2^i·3^j and end ≥ ⌈m/10⌉, at 24 bases, all
with j ≥ 1; none with m a power of two (my own scan; the contributor's statement is confirmed). My exhaustive runs
agree: no dyadic base 2^e + 1, 10 ≤ e ≤ 19, has a long end.

## 3. The written proof, step by step

**§1.** Windows: low cube positions −E..−1 and high 2..E−5 match XII5 Lemma 2 / [C12] (z₃ ≤ 2); square positions
2..E−3. 4 | x gives g ≥ 16 and square period m/g ≤ m/16 < E − 4 distinct positions: short. Classes left: x odd
(g, d) = (1, 1), x ≡ 2 mod 4 (4, 8). Correct.

**(1), (2).** XII5 Lemmas 3–8 hold for any m (checked: no primality anywhere in Lemmas 4–8). For m = 2^e: r > 1 forces
ℓ = dr with e₀ = d (2-adic valuation of X below e), p odd, θ = ‖pY/m + 1/2‖ (η = 1/2, r even): correct. T ≥ .04999m
holds for m ≥ 3·10⁵; 2b/T = 40.000002 at e = 30.

**§2.1 reflection.** I re-derived it against XII14 Lemma W: with c = k₁ + qD the centre, E₁(k₁) = τ(2c − 1) + 2ζ, and
Steps 1, 3–6 of Lemma W use only m = D·(m/D), qD ≥ 4, 6|τ|qD² ≤ m and m ≥ 5. Primality enters only Step 2 (existence
of one residue class), which is replaced by the hypothesis that the solutions of (3) form a progression of step
≤ m/16 and the window has length ≥ step + 4qD. Both table rows: after dividing by 2 (resp. 8) the condition is
u(2c − 1) + A ≡ 0 modulo m/8 (resp. m/(8D)), solvable because u, A are odd, with c determined modulo m/16 (resp.
m/(16D)) since u is invertible. Exact: 6|τ|qD² ≤ 823,944,576 (d = 1) and 825,355,440 (d = 8) < 2^30; 4qD + m/16 ≤
67,125,244 < E − 6. The reflection is sound with no primality.

**§2.2 first pass.** mθ ≤ 4,077 < 4,200; θ < .001 is implied first (2θ ≤ r^{3/4}/(.1T)). Lemma 9 applies with
D = 2^19 | m/d; for a power of two "r ≤ 2^19" is exactly "r | 2^19", so the nested subgroup is the whole small-r
range (this is where the power of two helps). Mass: 5.535 (g = 1), 7.625 (g = 4) < 7.66. B_T(512) = .044194 < .0442,
B_T(2^20) = .000977 < .001, total .37867 < .38. r = 1: |jY|_m ≤ 76.1 < 77. Reduction to (4): gcd(j, a) divides t₀;
the 2-part of the multiplier is ≤ 8 and divides d and t₀; t odd; gcd(q, A) = gcd(q, t) = 1: all verified.
λ ∤ j: ‖jY/m‖ ≥ .0083326 > .008, D_T ≤ 5.5·10⁻¹³. (5): j = iλ gives ‖jY/m‖ = id|t|/(Gm) exactly; 1/(πT/m) = 6.366
≤ 6.4; Σ_{i≤15} i⁻² = 1.5804; |t| ≥ 25 gives .4881 < .5, so |t| ≤ 23. G = 4 reduces to row 2 of the table with
A/4 odd: correct.

**§2.3 second pass.** For G ≠ 4 the 2-part of the reduced denominator of pA/(dq) is d/G ≠ 2, so it is never an odd
half; distance ≥ 1/(8q) (numerator pA − 4q(2k+1) a nonzero integer for d = 8; ≥ 1/(2q) for d = 1). With r ≤ 2^17,
p < 2^21: θ ≥ .00534 ≥ 1/(16q) at q = 15, |t| = 23; |U| ≤ 9.6·10⁻⁵ < .002; B_T(2^18) = .001953 < .002; cost
.0802 < .081, so r = 1 must carry > .419. The 2W table: my exact values at j/8·m/b are .99841 .98754 .95954 .90915
.83454 .73754 .62341 .50000 .37659 .26246 .16546 .09085 .04046 .01246 .00159, all ≤ the listed bounds.
d = 1: |t| = 9 gives .253 (|t| = 7 gives .4188, also below .419, so |t| ≤ 7 is safe, even generous). G = 1: .3206;
G = 2, q = 3: .091; q = 1, |t| ≥ 3: .2973; G = 8: q ≥ 11 leaves one active j with 2W ≤ .166; |t| ≥ 13: .4809 < .5.
The case list is complete: G ∈ {1, 2, 4, 8} for d = 8; d = 1 → §3; G = 2 → q = 1, |t| = 1 → §4; G = 8 with
(q, |t|) = (1, 1) → x = 2; the rest → (7).

**§3 (x odd).** ν³ = i³t² exactly (180³ + 35³·49 < m); t² a cube gives |t| = 1; cubing permutes odd residues mod 2^e;
x = 1 or m − 1. The named collisions verified exactly for every e = 24, …, 40 (`B/special.py`, `special_py.out`):
x = 1: D(−3) = y₅ (low), D(2) = y₂ (high); x = m − 1: D(3) = D(4) (high), and at the low end the stated j
(≤ ⌈2√m⌉), D(−j−1)/m ∈ (.039, .051) (observed .0498–.0500) and y_p = D(−j−1) at p = D(−j−1) − 3 ≤ E − 3.
Sine weight: Σ_i |c(i − v)| ≤ 1.27316 (= 4/π at v = 0) and Σ_i |c((m/b)(i − v))| ≤ 1.27316 < 1.282 (grid of v);
tail Σ_{|i|>35} |c(i)| = .00896 ≤ .32(35⁻² + 1/35) = .00940; V(0) > .6256, |V(m)| < .2232, right side .1665 < .31.
The Fourier expansion of sin(πz)e((h/b)z) on [0, 1) and the periodisation Σ_k W(z + k) = 1 (Poisson with f(n) = 0,
n ≠ 0) are correct; Σ_{r₀} D_T(r₀x²/m) = m/T for x odd.

**§4.** Rounding rule (6): re-derived; the quantity (1 + 1/m)(4z + B′) − y_p equals [z − σ]_N/N + d₀ + B′/(4N) ∈
[0, 1). x = 2: y³ ≡ ±1 and 0 < y < m/2 give y = 1; D(−2) = y₅ = 24 and D(2) = y₃ = 8 verified exactly for e = 24…40.
G = 2: y = 2P + ε (forced); B = 2P + 2ε, s = 4, y² ≡ 1 (mod N), h = 4P² + 6Pε + 3, both (c, ρ, σ) triples and
Y/(8P²) = P + 3ε/2 + 3/(4P) + ε/(8P²): all re-derived. (6 + 4√P)/P = .000345 < .003. The sweep's conclusion
(a cube digit on k = η(j + 4i), j ∈ {3, 4}, i ≤ √P, equals a square digit at 2 ≤ p ≤ E − 3) verified exactly for
both ε and both ends at every e = 24, …, 36 (`B/sweep.py`, `sweep.out`, own AP inversion, each hit re-checked against
the digit itself).

**§5.** (7) inherits gcd(q, h) = 1 from (4). Phase identity: d(n) as stated follows from qY/P = 8h + t/P. The grid of
spacing 4/q (gcd(2h, q) = 1), the continuous gain |t|(.8P − 7 − 2qH)/(2qP) and the rounding |t|/P give the |d(0)|
bound; over all admissible (q, |t|) the largest d⁺ − d⁻ is .854000 < .856 (row q = 1, |t| = 3), and the arc (8) has
length N(1 − .854) − 8 = 39,191,548 > 4R = 34,896,608 at e = 30. Lifting z by N exactly when z < σ satisfies (6).
Parity split p = p₀ + 2l and Z(n) ≡ U_l (mod P) ⟺ u_p = [Q(n)]_N: correct. 4S + 1 ≤ E − 3.
(9): A₂ = Yq² and A₁ = Yq(2k₀ − 1) + 2h both odd, so Q(n) has fixed parity and Z(n) = A₂C(n, 2) + ((A₁ + A₂)/2)n
+ const is integral. Lemma 7's |c_t| = r^{−1/2} holds for every r (its proof is valid for powers of two with η = 1/2;
no Gauss-sum degeneracy enters because the expansion is in the shifted frequencies (t + 1/2)/r, whose individual
coefficients all have modulus r^{−1/2}); r ≥ H: H√r; r < H: r^{−1/2}·r² = r^{3/2} < H√P. **This is the answer to the
small-denominator question: it is handled, and correctly.** §5.3: the error term H√P·SR re-derived (both triangle
transforms sum to PR, PS by orthogonality, y odd). M ≥ .063476 > .063. The cube step: q²ν³ = t²i³ in ℤ since
(81 + 121)·85³ < P; then |t|/q a rational cube, with gcd(q, t) = 1 forcing q = |t| = 1, excluded: correct; this is
the binding inequality (ratio 1.082 at e = 30). Final: 1.248 > 1.

## 4. The computed part (`dyadic.cpp`, read only)

Method: for each x with 4 ∤ x and each end, walk the cube positions of the window (low −1..−E, high 2..E−5), invert
the square progression (skip the missing label s resp. m − s; N = y − [y > σ′]; p ≡ (N − offset)/g·(s/g)⁻¹ modulo
m/g, g = 1 or 4; accept the least p if 2 ≤ p ≤ E − 3), or accept a repeated cube digit among positions ≥ 513.
Each acceptance is a genuine collision inside the end's window, so the certificate is sound; requiring all 3m/2
ends to be accepted makes it exhaustive. Arithmetic: the state recursion R ← R(1 + v), Δ ← Δ + Xm² is exact because
v² ≡ m² (mod m³) and R ≡ X (mod m); `1-m+m*m`, `(m+1)*(m+1)`, `m*m-m` are 64-bit and exact for e ≤ 29; masking after
128-bit wrap is valid; bR < 2^117. Five Newton steps from 1 give 32 correct bits ≥ e − 2 (and are asserted). I found
no defect. The contributor's counts (25,165,824 ends at e = 24) match 3m/2. I did not run it (brief).

The computed part does not use the exact run b − 1 ≤ 16,000,000 (2^24 = 16,777,216 lies above it), as stated.

## 5. Lean (`Dyadic.lean`, scan only, not compiled by me)

Scan for the listed tokens: the only hits are the two lines `#print axioms reflection` and `#print axioms shift`
(the word "axiom" inside `#print axioms`); no `sorry`, `native_decide`, `axiom` declarations, `extern`,
`implemented_by`, `#eval`, `IO`, `macro`, `elab`, `opaque`. Content: `reflection` is the integer rounding
statement of §2.1 for exact labels `(raw / 2m³) % (m+1)` given the cleared centre identity and the size
inequalities as hypotheses; `shift` is the one-line parity identity of §5.2. They prove auxiliary lemmas, not the
theorem.

## Gaps and slips

No gap. Slips (none affects the result):
1. §2.3 "θ ≥ (1/8 − p|t|/m)/q ≥ 1/(16q) using p < 16·2^17": correct only because "2 ≤ r < 2^18" means r ≤ 2^17;
   at r = 2^18 it would fail at e = 30 (p|t|/m up to .0898 > 1/16). The text is right; worth a word.
2. §2.3, d = 1: the bound |t| ≤ 7 is generous (|t| = 7 already gives .4188 < .419), harmless.
3. §2.2: "for some j this is ≥ .007, since 2W ≤ 1" is right (.12/15 = .008), but the natural bound is via the table
   (≥ .0184 for d = 8).
4. The claim of a written proof for e ≥ 30 uses floating "3.14" sine bounds throughout; all were rechecked with exact
   π and hold with room.

## Not checked

- The §4 sweep arithmetic line by line (successive differences 32i + 24 … 32i + 58, the span exceeding N, the arcs
  [.54, .59] and [.10, .14]): checked only by its conclusion on exact data, e = 24 … 36, both signs and ends.
- `cofactor-eight` §4.3 and `four-bridge` were not read; their uses here were checked on exact instances (e = 24 … 40)
  and, for the sine weight, by recomputing every constant.
- The computed part: not run (brief); my own exhaustive re-run covers e = 24 only for x < 2,097,152 (4 ∤ x): no long
  end. e = 25 … 29 not re-run; e = 23 not run (my eventeo process was stopped before it). The full e = 24 at the
  measured rate (12.3 min per eighth) would have needed about 100 minutes on eventeo under its present load;
  the run was stopped at 15:07 UTC to keep to the budget. The digits m/2 ± 2, 1, 2, m − 1 at e = 24 were run
  separately (`B/special.out`).

## Rule breaches

None known. ivory: single small C compiles and niced runs ≤ 175 s each (e = 22 the longest); nothing under /tmp.
eventeo: one niced process in `~/research/contrib-check-pr46-b/` (PID 1142870 and children), hold file
`~/research/keep-up.contrib-check-pr46-b`; both stopped/removed at 15:07 UTC (checked: no process left).
