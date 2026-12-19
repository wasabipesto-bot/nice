# PR 102 (`contrib/lumen/progression-grid/`, working copy `ff7a761`): referee A

Written 2026-12-19, finished 06:05 UTC (`date -u` on ivory). Working files: `contrib-checks/pr102/A/`; computations on
eventeo in `~/research/contrib-check-pr102-a/`.

## Verdict

**PROVED AS STATED** (a conditional, partial result: the input table is a hypothesis, the three residual triples
stay open). I found no gap. The finite parts reproduce with my own code: the 199 rows (completeness and every margin),
the caps and remaining directions of §§3–4, and the §5 certificate (6,416 cases, none unresolved).

## Statement that may be recorded

Let 16,000,000 ≤ m = b − 1 < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m, g = gcd(m, x²) > 1, X = x³, d = gcd(m, X), with
J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉. Suppose Q·X/g = m·A + u with gcd(Q, A) = 1, t = |u| > 0, and suppose (g, d, Q, t) is
in the input table at the head of `PROOF.md` (267 quadruples, 175 triples (g, Q, t)). Then (g, Q, t) is one of the
eleven classes (3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3), or
one of (3,1,6), (4,1,6), (9,4,3). In (g; Q; |τ|) form (τ = g·u) the three residuals are (3;1;18), (4;1;24), (9;4;27).
The §5 certificate actually covers m ≤ 10⁹ (closed).

## Completeness (`A/complete.py`, `complete.out`)

My own enumeration of the table: 267 quadruples, 175 triples, all eleven present, 164 triples outside them. Taking out
the eleven, the three residuals (one quadruple in each of rows (3,3), (4,4), (4,8), (9,9), (9,27)) and the 44
quadruples that fail gcd(g, Q·step) | t leaves exactly **199 quadruples, and they are exactly the 199 rows of
`choices.txt`** (nothing missing, nothing extra, no duplicates). Counts per row match the §3 table (15/36/39/16/14/48/80
inputs; 0/9/9/0/0/10/16 by divisibility). The divisibility is sound: step | X/g holds trivially for each g (3|x gives
9 | X/3; x even gives 2 | X/4; 49 | X/7; 8 | X/8 since 4 | x; 3 | X/9), and gcd(g, Q·step) divides Q·X/g and m, hence u.
Then my ledger leaves directions in exactly seven rows: (3,3,1,9) (direction (1,3), cap 3), (4,d,3,6) ((1,1), cap 9),
(4,d,4,8) ((1,1), caps 6 and 4), (4,d,6,12) ((1,1), caps 2 and 1). These are the same caps and directions as the §4
table. (4,4,4,8) goes out by the valuation argument of §4, which I checked (d = 4 and 8 | X force v₂(m) = 2, C = X/4 is
even, so A is even). The second test clears (3,3,1,9), (6,12) and r ≥ 3 for the others. What reaches §5 is
(4,d,3,6) and (4,8,4,8) with r ∈ {1,2}, as the text says. Nothing else is set aside.

## The 199 rows in exact arithmetic (`A/ledger.py`, outputs `L1.out`, `L2.out`, `analyse.out`, `tight*.out`)

This is my own implementation of §§1–4 from the text. It uses integer fixed point at scale 2¹²⁸ with directed
rounding. π is bracketed by Machin to within 10⁻⁵⁰. |sin| uses alternating Taylor partial sums at the rounded argument.
Logarithms are exact binary-digit bounds, the k-th roots are integer roots, and the tails are as in the text. Each μ is
an interval: the lower end is rigorous, and the upper end comes from the same expression with sums truncated and
rounded down. For all 199 rows: every side condition holds, the window inequality (3) holds (least margin
2.74·10⁻⁵, which is tight by construction through a = (1−p−c)/g − 10⁻⁵), μ > 0, and μ exceeds the outside-box line bound
10/(3π³min(h,c)33²) (least excess 0.00354).

Least margin per row, my lower bound beside the contributor's printed figure (millionths):
(3,3) 4854.9 [4844]; (4,4) 2669.6 [2660]; (4,8) 9703.7 [9694]; (7,7) 12870.1 [12864]; (8,8) 57986.0 [57972];
(9,9) 37530.6 [37518]; (9,27) 67648.5 [67633].

**The least margin overall is the second test at (4,4,3,6), r = 3: in [0.0026696, 0.0038613], positive beyond
doubt.** The next ones are μ(3,3,2,3) ∈ [0.0048549, 0.0103243] and μ(4,4,1,8) ∈ [0.0075980, 0.0108575]. If the lower
bound on m (M in every formula) is lowered with the parameters kept, these three lines fail between 14·10⁶ and
15·10⁶ (at 15·10⁶ the margin is +0.00072, at 14·10⁶ it is −0.00142), between 10 and 12·10⁶, and near 12·10⁶
respectively. So the tightest line has about 7 % room in m.

## §5 certificate: my own implementation (`A/cert.c`, C with signed 128-bit integers, UBSan, on eventeo)

I first checked the mathematics. I derived H₀ | x − z, h | e·r, h ∈ {3, 9} for Q = 3 and h = 4 for Q = 4, A = QE′/(4h),
4R = 4 + BN with h | BY + c, and the window and address conditions of XII15 Lemmas A and B and Corollary A (with
z(k) = z′ there). `A/ident.py` then tested the four displayed identities (l, z(k), {4RJ/m}, the integrality of J) exactly
at 30,000 real (m, x) of the diagonal shape, together with the error bounds |δ − z³Kλ| ≤ (12j+12)/M and
|σ| ≤ (8j+18)/M and the claim that v, J mod h, V and A′ mod h³ depend on N only through N mod 4h³. No failure.

A leaf certifies, for every m with λ = 1/m ∈ [L, U]/(MS) of that residue case, one index k = εj in the window at which
z(k) ∈ (1/M, 1 − 1/M), z(k) + l ∈ (0,1) and the address is inside both arcs. Lemma A then makes D(k) equal to a square
digit that Lemma B(b) says it differs from. The cover is [⌊MS/10⁹⌋, S]: this is the only place where m ≤ 10⁹ is used.
Every residue is covered: N mod 4h³, both signs of z, every a coprime to h, every B mod h with h | BY + c, both ends.

| h | cases (mine / contributor) | leaves (mine; different split strategy) | largest j | depth | unresolved |
|---|---:|---:|---:|---:|---:|
| 3 | 72 / 72 | 309 (363) | 7678 | 9 | 0 |
| 4 | 512 / 512 | 1180 (1852) | 6651 | 6 | 0 |
| 9 | 5832 / 5832 | 9784 (12855) | 12329 | 7 | 0 |

**6,416 cases in total, 0 unresolved.**

## Other checks

`A/sec2.py` ran on 20,000 random real digits with g > 1. It confirmed B = gcd(Q,t) = gcd(Q,m), e₋ | e | e₊, the
denominator of Q²(i+jR)X/m equal to Z/gcd(Z, i+jR) with Z = m/e, and 840,000 instances of the polynomial divisibility
(5) H₀ | L³t² + g n³ Q². No failure.

I re-derived the analytic steps. Lemma C gives the costs S and 1/√r + b₀, with b₀ ≥ r^{3/2}/(4T²) for r < T and
S decreasing in m. Lemma H gives the lift bound, with τ = g·u. The constant mode is w·p. The rest:

- The exceptional line is unique, since two exceptional vectors would give r·r′·|det| < Z₀ ≤ Z.
- The scaled t_P gives α(P) ≤ 2^{t_P/2}/√Z₀ because Z ≥ Z₀ = M/e₊.
- (3) needs R to be a unit mod Z, which holds because Z | m/g. Classes beyond 2I² = 2048 are single.
- The tail is charged at the two leaders plus the rank-three term.
- In (4), the denominator at k is r/gcd(k,r).
- The L or N > 32 bound holds since ζ(5/2) ≤ 5/3. The k > 64 tails are integrals.
- §4's off-line bound follows from Z | r·r(i,j)·(Lj − ni). The projection bound is w − (1−p)⌈N(w+h)⌉/N.

**Use of C12.66's proof.** These enter in changed form: NB §2 (2) (the chord on the clipped convex cost), NB §3 (3)
(the joint prime-power bill with θ), and NB §4 (uniqueness of the exceptional line, the block tail with the rank-three
lemma, and the line inequality, here in the cruder form (4) with full 1/√r payment). The changes are I = J = 32
instead of 64, Z = m/e and Z₀ = M/e₊ instead of m/d and M/d, trapezoid y in place of the tent, and S, b₀ from the
progression length T = ⌊fm⌋. `pr96/CHECK-A.md` and `CHECK-B.md` covered them at NB's parameters only. I checked them
afresh in this form, both the derivations listed above and the arithmetic in my ledger. The rank-three lemma
(`divisor-ranks` §1) is used as stated there, and I did not re-derive it.

**The three residuals** are named in the statement; nothing is hidden. For them the window condition (3) is the
obstacle. For (3,1,6) it forces p + c + 36f < 0.4, and similarly for (4,1,6) and (9,4,3), which agrees with the
contributor's note. I did not search parameters for them.

## Interfaces and chain

- 100's output table against 102's input table: identical row by row (steps, all seven bound lists), including
  (Q,t) = (6,12) at g = 4 for both d.
- 98's (1) QX = gmA + τ, 1 ≤ |τ|/g ≤ 300, gcd(A,Q) = 1 against 100's QX/g = mA + u: the same relation with u = τ/g,
  which is an integer since g | X, and the same coprimality.
- 102's eleven classes equal C12.63's list after t = |τ|/g.
- 102's upper limit m < 10⁹ meets C12.63, which starts at 10⁹; the certificate even includes 10⁹.

**Chain sentence (conditional):** IF the claims of PR 98 (which itself uses the statement and proof of C12.66), PR 100
and PR 102 hold, THEN for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), and every digit x
(1 ≤ x < m) with g = gcd(m, x²) > 1 and J(x) or K(x) ≥ ⌈m/10⌉, there are integers Q, A, τ with Q·x³ = g·m·A + τ,
gcd(A, Q) = 1, and (g; Q; |τ|) one of the eleven classes of C12.63 or one of (3;1;18), (4;1;24), (9;4;27). The chain
goes 98 gives (Q, A, τ) with Q ≤ 64 and 1 ≤ |τ|/g ≤ 300, then 100 puts (g, d, Q, |τ|/g) in the table, then 102. This
is not yet the hypothesis of C12.59: the three residual triples are open (issue 103).

## Lean

`Grid.lean` (49 lines, read in full). The scan finds only `#print axioms` (4 hits) and none of the forbidden forms. I
compiled it on eventeo against Mathlib at `fc4f59e` (the contributor's pin) with `-DwarningAsError=true`, in a
systemd scope (MemoryMax 7500M): **exit 0**. `#print axioms` (also from my own `Ax.lean`) gives propext,
Classical.choice and Quot.sound for `step`, `recover`, `expansion` and `adjust`. These are auxiliary algebra only:
e | gQt, H₀ | x − z, the substitution expansions and h | BY + c, each matching its use in §§2 and 5. The theorem and
the finite computations are outside Lean.

## Not checked

- XII15 Lemmas A, B, C, G, H and Corollary A, and SL §5 and (9). I read them and checked that each use matches the stated
  form, but did not re-prove them.
- The rank-three lemma.
- Parameter searches for the three residual triples.
- Controls on real long ends (B's part).
- The contributed `grid.py` and `shifts.cpp`: read, not run.

## Rule breaches

None that I know of. One `ssh` call mixed `ps` output into a tar stream and failed harmlessly. Nothing was written
under `/tmp`. At most two processes ran on eventeo at a time. Nothing of mine is left running on ivory or eventeo: the
ledger PIDs 2930 and 2932 have exited, and `ps` was checked at 06:04 UTC.
