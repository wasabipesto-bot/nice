# PR 64 (`four-sixteenth`, issue 63, XII16 O2): referee A

Referee A (follows the text, recomputes every table and inequality with own code, compiles the Lean file).
Contribution read at `~/projects/niceness-conjectures/contrib/lumen/four-sixteenth/` (PROOF.md, NOTES.md, bounds.py,
sweep.py, reproduce.sh, Sweep.lean; contributed programs read, not run, not copied). Working files:
`contrib-checks/pr64/A/` (FIRST.md written before reading the proof). Report written 2026-12-18 (times below read
from `date -u`).

## Verdict

**PROVED AS STATED.** Every step is either proved in the text, or a cited step of XII15/XII5 used with hypotheses
that I checked at the bar 1/16 for this class, or a finite computation that I redid with my own code. I found no
gap; two harmless slips are listed below. `Sweep.lean` compiles (exit 0, warnings as errors), standard axioms only; it
proves two local algebraic steps (§2 increment identity, §3 phase-and-rounding step), not the theorem.

## Recordable statement

Let m = b − 1 ≥ 10¹⁶ and 1 ≤ x < m with gcd(x², m) = 4 and 2x³ = 4mA + 16ε for some odd A and ε = ±1 (the class
(4; 2; 16)). Then **J(x) < m/16 + 100√m and K(x) < m/16 + 100√m**. In particular no digit of this class has an end
≥ ⌈m/10⌉ for any m ≥ 10¹⁶, with no condition on the odd part of m and any v₂(m) ≥ 2. Inputs: XII5 Lemma 1 / [X5.1],
XII15 Lemmas A–E, H, R′, Corollaries A, D and the constructions in the proofs of Propositions 2, 3, 7, used at the bar
α = 1/16 (XII15 §13.2), all re-checked here for this class at this bar; a finite table (18,848 cases) recomputed here.

## The proof, step by step (what I checked)

**§1 windows and digit forms.** The square digit S(p) = N_p + [N_p ≥ cut], N_p = [off + ps]_m, and the cube digit
C(k) are exactly XII15 Lemma A's forms (high: off = q₂ − s, cut = m − s; low: off = s − q₂ − 1, cut = s) on the
windows of XII15 Lemma B. My digit routines (`A/common.py`) agree with the definitions (b-adic recursion, long
division) on 517,750 positions (`A/controls_a.out`).

**§1.1 the two-dimensional step at the bar 1/16 (attack point 1).** What is used: XII15 Proposition 2's progression
with g = 4, Q = 2, |τ| = 16, u = 4 (the relation 2X = 4mA + 16ε is given by hypothesis and primitive as A is odd,
so pass 1 and Theorem S are not used at all; nothing at m/10 is assumed); G = 0 on the progression (Lemma A,
Corollary A, Lemma B at E′ = ⌈m/16⌉ ≤ E, Lemma H); the zero mode and (L3) from the proofs of Propositions 3/7;
Corollary D, Lemma C, Lemma D(iii), Lemma E (1 − P is the trapezoid U_{1−p, v} translated: the coefficients for
l ≠ 0 are −P̂(l)); Lemma R′. The only places where the bar enters are those listed in XII15 §13.2 (ι = α − 5/m, α₁,
arc length (E′ − 5)/M ≥ g(α − 5/m), window length E′ − 7 ≥ αm − 7, Lemma B(c): g ≤ m/(E′ − 4) holds as 4 < 16),
and each is recomputed in `A/ledger.py` (exact fractions; √ and π by rational enclosures; ζ(3/2) by a convex-tail
upper bound) — `A/ledger.out`, 49 checks, 0 failures at m = 10¹⁶:
g·t̄ = 0.7548 + 44/m; trapezoid fit w + v ≤ g(α − 5/m) (margin 10⁻⁶) and p − v ≥ g·t̄ + 2g/m (margin 2.0·10⁻⁴);
a + S₀ ≤ √(a/v) = 2.2913 (U), 2.2638 (1 − P) < 2.3; S_{1/2} < 11.11 < 12 by the text's route (10.31, 10.23 sharper);
√2(8/m)^{1/4} = 2.3784·10⁻⁴ < .00024; √m/T₂ = 6.667·10⁻⁵ < .000067; μ′ ≥ 0.029447 (text constants; 0.0316 with
my sharper sums); 2ζ(3/2)/π² ≤ 0.529378 < .5294; .5294/μ′ ≤ 17.98 < 19; Lemma R′ bound 4.50·10⁸ (text), 1.91·10⁸
(exact maximum over all (r, l, n) with r·l²n² < 361) < m, so l³ + n³ = 0, line (1, −1), r ≤ 360 and m | 4r(X − 4x).
d = gcd(X, m) = gcd(8, m) ∈ {4, 8}; Lemma D(iii) needs m ≥ 64. Every inequality is monotone in m (the trapezoids
stay admissible, the errors decrease), as in XII15 §7.
*Which hypotheses need m ≥ 10¹⁶:* at m = 9.8·10¹⁵ exactly two of the text's constants fail: √m/T₂ < .000067 and
H/N < 1/380 for R ≤ 361 (`A/ledger.out`, second run). Everything else (resultant, table, arithmetic) is far below.

**§1.2 arithmetic shape (attack point 2).** Derived line by line: y³ − ε = (y − ε)(y² + εy + 1) = MA with y² + εy + 1
and A odd gives v₂(y − ε) = v₂(M), so R, h odd; m | 4r(X − 4x) = 32r(y³ − y) ≡ −32r(y − ε) (mod m) gives R | 8r,
R | r, R ≤ 359; 0 < h < 2R; RA = h(h²P² + 3εhP + 3); R | y² + εy + 1, so every prime of R is 3 or ≡ 1 (mod 3) and
9 ∤ R (no R = 5, 9); R = 3 forces 3 | P. Brute force over every class digit for every 4 | m ≤ 16,000 (25,678 digits,
all R that occur, both parities of P, i.e. v₂(m) = 2 and higher): every identity of §1.2 and §4 holds, including
s = 4(w₀P + 1), q₂ = (h(hP + 2ε) − w₀)/R, |q₂ − m(h/2R)²| ≤ 5, gcd(s/4, R) = 1 (`A/controls_b.out`). Nontrivial cube
roots on the odd part need no separate treatment: R is defined from y − ε, and a digit with y ≢ ε modulo a large
prime of M has R ≥ that prime, which the Fourier step excludes.

**§2 the sweep.** Rederived: F(k) ≡ U(k) + {f} + δ(k) (mod m) with the text's U, f, δ; |δ| < 9/N; the lift
increments 8ελH(k − κm) + 4ελH(λH − 1) + 12λhR (8Hκ ∈ ℤ, 2AH = m h²(hP + 3ε) + 12hR); sign ε, magnitude in
[8iH², 9HN); span ≥ 4(N − H)(N − 2H) > m; positions inside the cube window (uses the end ≥ m/16 + 100√m only through
λk < m/16 + 3H + N ≤ E − 5); U constant mod 4R along the progression (4R | m, 4R | 2AH, period 2R in k). In my own
certificates (below) I did not use U at all: I used the closed-form lift F(k₀) + iΔ₀ + 4εH²i(i − 1) of F mod m
(second difference X·H² ≡ 8εH² mod m) and asserted at every evaluated point that it agrees with F(k) mod m.

**§3 two equal cube digits, R = 3 and R ≥ 13.** T | H, 2T | m (3 | P at R = 3), k₀ solvable as T is odd; the
polynomial part changes by 2d(2ε(2k + d − 1) + A) ≡ 0 (mod m); the phase shift 8εdb/m² has |·| ≤ 4b/(9m) < .45;
the phase window [.47, .53] (error ≤ .0235 + 9/N + 2/m); both positions in the window (|k| + m/18 ≤ E − 5). The list
of R: 58 admissible odd R ∈ [3, 361] besides 7 (`A/pairs16.out`). Real moduli: every admissible R, h ∈ {1, 2R − 1}
plus random h (all h for R ≤ 13), both ε, both ends, at m ≈ 10¹⁶ and m ≈ 10²²: 2,680 + 2,680 cases, each an explicit
pair k, k + d in the window with equal cube digits computed from the definition; 0 failures; largest
|{(b/m)F(k)} − 1/2| = 0.0089 at 10¹⁶ (`A/pairs16.out`, `A/pairs22_c1.out`).

**§4 square–cube matches, R = 1 and 7 (attack point 3).** Rederived start = {(w₀/R)(p₀ − λ) + λ(h/2R)²}, |η| ≤ 10/m,
cut₀, the advance 4R per R positions (Rs ≡ 4R mod m), the inset (4(R + 4) + 10)/m; the reduction to P mod 8R³
(w₀, B, s, A mod 4R and ⌊f⌋ mod 4R, {f} invariant: checked algebraically and numerically: the criterion is identical
at P and P + 8R³·10²³/(…)). Table recomputed with my own code (`A/table.py`): R = 1: 32 cases, all pass, 8 need the
1/4 + .01 trial arc, least best intersection exactly .01; R = 7: 18,816 cases, all pass with width 1/4, least best
intersection 0.0612 (> .01) (`A/table1.out`, `A/table7.out`). Why this covers every m: the criterion depends only on
(R, h, ε, P mod 8R³, λ) and the error terms (≤ 9H/N + 9/N + O(1/m), resp. 18/N against a margin 180/N at R = 1) are
uniform for m ≥ 10¹⁶; the leftmost-400/N argument at R = 1 is correct (the actual arc is [start, start + 1/4 + 400/N]
up to 12/m, because the last square position is ≥ E − R − 2). Independently, for every one of the 18,848 cases at two
real moduli (m ≈ 10¹⁶ and ≈ 10²¹, residue class fixed) my sweep found an explicit k in the cube window and p ∈ [2, E − 3]
with C(k) = S(p), both digits computed from the definitions: 0 failures. The R = 1 certificates at 10¹⁶ use square
positions above m/16 (e.g. p = 6.250051·10¹⁴ at m ≈ 10¹⁶): the allowance 100√m is really used.

**Attack point 4.** The proof assumes only an end ≥ E = ⌈m/16 + 100√m⌉ (Fourier step on the first ⌈m/16⌉ positions,
sweeps on positions < m/16 + 3H + N, squares up to E − 3). Nothing of length m/10 is assumed.

**Attack point 5, controls (exact J, K from the [C12] definitions, own code, cross-checked against naive
implementations on 27,538 digits, `A/controls_naive.out`).** Every class digit (CRT, checked against brute force) at
m = 1,000,108, 10,000,036, 100,000,036 (4P), 100,000,232 (8P), 100,000,144 (16P), 100,000,012 (4·7·P),
100,000,108 (4·13·P), 100,018,828 (4·7·13·P), 2²³, 2²⁷, 2²⁰·7·13, 2²²·3·7, 9·2²², 1,000,000,468 (4P)
(`A/controls_c.out`, `A/controls_c2.out`): all ends < m/16 + 100√m. **The law is sharp and the √m allowance is
needed in order:** ends just above m/16 occur — K = m/16 + 4.8 (m = 10,000,036), J = m/16 + 5.8 (100,000,036),
J = m/16 + 11 (2²³), J = m/16 + 7 (2²⁷), and **K = m/16 + 13,156.5 = m/16 + 1.32√m at m = 8·12,500,029, x = 50,000,114**
(an R = 1 digit). So XII16 O2's data remark "ends ≤ m/16 at 4P, 8P" is not exact; the excess observed is ≤ 1.32√m,
far inside 100√m. The data far below 10¹⁶ are controls only.
At m = 1,000,000,468 (4P) the R = 1 digit x = 500,000,236 has J = m/16 + 5.8, K = m/16 + 4.8; all other class
digits there have ends < 7·10⁴.

## Slips (harmless)

1. §1.1/§1.2: "r ≤ 361", "R ≤ 361": from √r·|ln| < 19 one gets r ≤ 360 and, R odd dividing r, R ≤ 359. The text's
   constants use 361, which is only more conservative.
2. §1.1 "(L3) … √r|ln| ≤ .5294/μ′": correct; note it uses |P̂(l)| for the complement 1 − P (equal to the trapezoid
   U_{1−p, v}'s coefficient up to sign), which the text says.

No gap. Not checked: the cited XII15 lemmas themselves (relied on as checked by its readings; I re-verified only that
they are used with their hypotheses at the bar 1/16 for this class).

## Lean (`Sweep.lean`)

Scan for the brief's list: the only hits are the two lines `#print axioms sweep` / `#print axioms pair` (benign);
no `sorry`, `axiom` declaration, `native_decide`, `IO`, `unsafe`, etc. Compiled on eventeo in
`~/research/contrib-check-pr64-a/lean/` (links to the resolved packages of `contrib-check-pr46-a`, Mathlib
`fc4f59e5…` = the contribution's pin, Lean v4.36.0), systemd scope MemoryMax 7500M, swap 0, 14 GB available:
`lake env lean -DwarningAsError=true -o build/Sweep.olean src/Sweep.lean` exit 0; my `AxCheck.lean` (`#check`,
`#print axioms` of sweep, difference, floor_eq, pair) exit 0: each depends on [propext, Classical.choice, Quot.sound].

What it states: `sweep`: for all integers with m = 4RP and RA = h(h²P² + 3εhP + 3), core(k + 2R²t) − core(k)
= εR²t(16k − jm) + 4εd(d − 1) + 12hRt + m·(t h²(hP + 3ε) + εR²tj) (core = 4εk(k − 1) + 2Ak): the §2 increment of
the lift, as a polynomial identity (stronger than needed: no ε = ±1, t = ±1 assumed; the multiple of m is integral
when j = 16κ ∈ ℤ). `pair`: with raw(k) = (m + 1)X(m²k(k − 1) + 2mk + 2) = 2m³·(b/m)F(k), X = 2mA + 8ε,
2Td = ms, 2ε(2k + d − 1) + A = Tu, the fractional part of raw(k)/(2m³) in [.47, .53] and |16ε(m + 1)md| ≤ .45·2m³:
⌊raw(k + d)/2m³⌋ mod (m + 1) = ⌊raw(k)/2m³⌋ mod (m + 1), i.e. C(k + d) = C(k) (Int `/`, `%` are Euclidean, = floor and
residue for the positive divisor). This is exactly the rounding step of §3. Not in Lean: the Fourier step, §1.2,
the sweep's reaching the target (3), window membership, §4 and the table.

## Rule breaches of my own

None known. All computation on eventeo in `~/research/contrib-check-pr64-a/` (one process at a time, nice 15,
`ulimit -v 3000000`; two runs detached with PID files); on ivory only few-second niced checks under
`contrib-checks/pr64/A/`. One slip of mine: the first detached launch wrote its PID file to `~` on eventeo (the
`cd` was inside the backgrounded command); I moved it into my directory.
