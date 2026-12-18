# PR 60 (`smooth-interior`), third reading: the analytic inputs (referee C, 2026-12-18, written 05:36 UTC)

Scope as assigned (ASSIGNMENTS-2026-12-18, last section): (1) the XII15 projection inequalities at the bar .0888,
(2) the ledger in rigorous arithmetic, (3) the unit argument through XII5 Lemma 9, (4) the size hypotheses of the
XII16 reflections. Not redone: §1 case table, §4 certificates, brute force, §5, Lean. Contribution read at
`~/projects/niceness-conjectures/contrib/lumen/smooth-interior/` (`bounds.py` read, not run, not copied).
Working files: `contrib-checks/pr60/C/` (FIRST.md, ledger_c.py, units_c.py, twores_c.py); runs on the M4 in
`~/claude/contrib-check-pr60-c/` (outputs `ledger_262144.out`, `units.out`, `twores.out` there), one niced process at
a time, all finished.

## Verdict

**SOUND AS USED.** Each of the four analytic inputs is proved in the cited text or in the contribution for the
parameters at which it is used. Every ledger line holds at m = 10¹⁶ in my own rigorous interval arithmetic, and the
monotonicity in m holds, so it holds for every larger m. I found no gap that needs filling and no slip that changes
anything.

**Consequence for the recordable statement of PR 60:** nothing changes. The analytic part supports, for
m = 2^i·3^j, i, j ≥ 3, m ≥ 10¹⁶, E = ⌈.0888m⌉: a digit with an end ≥ E satisfies Q·x³ = g(mA + t),
gcd(Q, A) = 1, with g ∈ {1, 4, 8, 9}. The range is Q ≤ 248, |t| ≤ 900 for g = 1 and Q ≤ 80, |t| ≤ 400 otherwise.
Every rectangle of §2.3 is excluded, and the reflection tests of §3 apply. The rest of the chain (§1 table, §3
arithmetic, §4, §5) is outside this reading and rests on reports A and B.

## 1. The XII15 statements invoked, and the bar

Invoked (contribution §§2.2–2.3): Lemma A / Corollary A (the forbidden arc), Lemma B(a), (b), (d) (windows, address
arc), Lemma C, Lemma D(iii)–(iv), Corollary D, the trapezoid norms of §5 (B₀, B₁, the tails), Lemma E (projection
≥ w − p), Lemma F(ii) (pass 1 only), Lemma H, Proposition 1 ((L1), at g = 4, 8, 9 with Q₁ = 80, κ = 400, a₀ = .026,
β = .012, γ = .009) and Proposition 2 ((L2), 20 rectangles, with t̄ replaced by the rectangle-wise t̄′ that the
proposition explicitly allows). The contribution also relies on §13.2 ("1/10 enters only at the arc, the window,
the drift").

I read the proofs of Lemma A, B, C, D, E, F, H and Propositions 1, 2. The bar enters in exactly four places:
- Lemma B(d): the arc has length (E − 5)g/m ≥ g(α − 5/m).
- T = ⌊(E − 5)/2⌋ ≥ αm/2 − 3.
- Proposition 2: (k₂ − k₁)/m ≥ (E − 7)/m − 2ρ ≥ α − 2ρ − 9/m = α₁.
- Lemma B(c): g ≤ m/(E − 4). This is used in Proposition 1 only to get a₀g < 1. Here g ≤ 9 and a₀g ≤ .234.

Lemmas A, C–F and H contain no bar. So §13.2's claim is correct, and both propositions hold at α = .0888 with
ι = α − 5/m, α₁ = α − 2ρ − 9/m and E = ⌈αm⌉.

I re-derived how the contribution instantiates the propositions, and each step is what the general statement gives:
- **The U trapezoid.** It uses a fixed ι = .088799 < α − 5/M, so its support gι is shorter than the arc and can be
  placed inside it.
- **The P plateau.** P is enlarged by 2g/M in place of 2g/m. Its half-plateau g·t̄/2 + g/M ≥ |t|/2 + 1/b is what
  Corollary A needs, because g/M ≥ 1/M > 1/b.
- **Pass 1.** T ≥ s₀m with s₀ = .04439 needs (αm − 6)/2 ≥ s₀m, which holds for m ≥ 3·10⁵. Then
  e₁ = m/(κT) ≤ 1/(κs₀), and Λ₋ decreases in e₁.
- **Pass 2.** The rectangle bounds go in the safe direction: (1 − a₁U)₊/(2Q) ≤ (1 − a₁U₋)₊/(2Q₋),
  U/(2m) ≤ U₊/(2M), a₁(M) ≤ α₁(m), and T₂(m) ≥ ⌊M·min(ν/U₊, ρ/Q₊)⌋. The √Q factor is taken at Q₊.
- **Admissibility, checked exactly in my code:**
  - 0 < width ≤ integral, and support < 1, for both trapezoids;
  - g·t̄′ < 1;
  - m ≥ Q₊²·max(d, g⁴/d), with d = 1, 8, 8, 27 for g = 1, 4, 8, 9 (these values of d are forced by the shapes);
  - m > dQ₁;
  - 2ρ < α − 7/M, so the progression stays in the window.
- **Monotonicity in m.** The trapezoids fixed at M stay admissible for m ≥ M, because t̄ decreases and ι is fixed.
  Both error terms decrease in m. Λ₋ does not depend on m.

**The instance the contribution uses is exactly what the re-derivation gives. There is no gap.**

## 2. The ledger, rigorously (`ledger_c.py`, own code; `ledger_262144.out`)

Method:
- All scalars are exact Fractions. π is bracketed to 10⁻⁴⁹.
- S₀ and S_{1/2} are partial sums of N = 262,144 terms. They are evaluated in integer fixed point (2⁶⁴) with
  directed rounding.
- sin(πx) is enclosed by alternating Taylor sums after an exact integer reduction of x to [0, 1/2].
- The tails are those of XII15 §5 (2/(π²βN) and 4/(π²β⌊√N⌋)).
- A margin is reported as [LHS_lo − RHS_hi, LHS_hi − RHS_lo]. The left end is the rigorous margin.

Result: **all 23 projection lines hold at m = 10¹⁶** (3 of pass 1, 20 of pass 2). The text's ledger has 23 lines;
report A's "26" presumably adds the three unit lines of §3 below. Selected margins:

| line | LHS | RHS ∈ | margin ∈ | LHS/RHS_hi |
|---|---|---|---|---|
| P1 g=4 | .0039869 | [.0022065, .0022192] | [1.768e-3, 1.780e-3] | 1.80 |
| P1 g=8 | .0079737 | [.0014328, .0014389] | [6.535e-3, 6.541e-3] | 5.54 |
| P1 g=9 | .0089704 | [.0017543, .0017615] | [7.209e-3, 7.216e-3] | 5.09 |
| P2 g=1 Q80–248 U1–900 | .0423448 | [.033205, .033457] | [8.888e-3, 9.140e-3] | 1.27 |
| P2 g=1 Q16–39 U1–900 | .0313035 | [.023179, .023361] | [7.942e-3, 8.124e-3] | 1.34 |
| **P2 g=4 Q3–5 U6–11 (binding)** | **.0178782** | **[.015619, .015790]** | **[2.0886e-3, 2.2589e-3]** | **1.132** |

The other 17 lines have LHS/RHS_hi ≥ 1.71. The contribution's printed bounds are all consistent with mine:
- pass 1 errors ≤ 2274, 1465 and 1793 millionths, against my upper bounds 2219, 1439 and 1762;
- the binding line, ≤ .016566 at 4,096 terms, against my ≤ .015790.

**No line is within rounding of failing.** The least relative margin is 13 %. The interval widths come from the
series tails, not from rounding, and are ≤ 2.6·10⁻⁴.

**From which m the binding line fails** (`units.out`; the same rule of choice re-applied at each M, 65,536 terms):
- 7·10¹⁵: holds rigorously;
- 6·10¹⁵: undecided;
- 5·10¹⁵: fails rigorously.

So the threshold is about 6.2·10¹⁵, which agrees with report A.

## 3. Units: XII5 Lemma 9 with two residues (§2.1)

I read XII5 Lemmas 2–9 with their proofs.

**What changes.** The contribution changes only the constant c_g of Lemma 9, from 3 to 2, for g = d = 1. Every other
hypothesis stays: D | m/d (here D = gcd(m, 2²⁰3¹²) | m), k = D, n = m/D, N_k = 1 + ⌊(T − 1)/D⌋.

**Why the count of 2 is right.** Fix i. The differences Δ = a_i − a_i′ lie in [a_i − m + 1, a_i], which has length
m − 1. A term of the Poisson sum can be positive only if some integer v has |Δ + vD + vD/m| < 1/2. Then |vD| < m, so
Δ + vD ∈ {0, ±1}.
- +1 needs vD/m ∈ (−3/2, −1/2), hence Δ > m/2 + 1.
- −1 needs Δ < −m/2 − 1.
- Both cannot occur in one interval of length m − 1.

So at most two residues of Δ modulo D occur. Since s is a unit, each residue fixes i′ modulo D. The same argument
applies to the b_j.

**What the sum covers.** It runs over every h with n | h. This set is exactly {h : r_h | D}, so it includes the
imprimitive h. Nothing depends on i = 3; the 2-part of D is then 8.

**Exact test** (`twores.out`): 12 moduli m = 2^i3^j ≤ 5,832, 4 units each (including s = 1), block and random index
sets, every divisor D, 2,496 (x, set, D) rows.
- The number of classes per i is at most 2.
- Two classes are actually needed 25,789 times, so the bound 2 is not vacuous.
- The pair count is never above n₂·2N_D.
- The Fourier form of the bound held in 1,440 cases (largest ratio 0.597).

**The inequalities, exact** (`units.out`):
- 2b/T ≤ 45.0552 < 45.1.
- M(D) ≤ 4(1 + D/T)b/m − 1/2 = 3.50502 < 3.51.
- B_T(2²⁰) ≤ .000977 and √m/T ≤ 2.3·10⁻⁷, both < .001.
- B_T(62) ≤ .1270001 < .128 ≤ B_T(61), so r ≤ 61.
- 3.51·.128 + .001·45.1 + 8/b³ = .49438 < 1/2.
- θ < 6.9·10⁻¹³; sin(πθ)/θ ≥ 3.14158 on [0, .001]; mθ ≤ 437.5 < 450.
- Hence Q ≤ 242 ≤ 248 and |t| < 900.

**What pays for 10¹⁶ at the lower bar.** For m = 2^i3^j, every divisor r < 2²⁰ of m divides D. This is what removes
the many mid-size denominators of a general m. With the original c = 3 the argument still closes, but only at
γ ≈ .0826, giving r < 147, Q ≲ 584 and |t| ≲ 2,100. The pass-2 rectangles for g = 1 would then have to be extended,
which I did not run. The improvement shrinks the box; it is not the only thing that saves the case.

## 4. Reflections: XII16 Corollary 5(a), (d)

XII16 Corollary 5 was read with its proof. The contribution uses (a) with qD ≥ 3 and the pairs ±qD, ±2qD, or (d)
with qD odd ≥ 3 and the pairs ±qD/2, ±3qD/2. **The false form (qD = 2 with the pairs qD, 2qD) is never used.**

Each use, with its size hypothesis at the residual box (Q ≤ 15, |t| ≤ 11):

| use | form | q, D, qD | relation (τ, ζ) | wall solvable, step | size hypothesis: left side / m |
|---|---|---|---|---|---|
| e = 1, q odd | 5(d) | q = Q ≤ 15, D = 27, qD odd ≥ 27 | (t, A) | t a unit, step m/27 | 27·11·407 ≈ 1.2·10⁵ |
| q ≡ 2 (mod 4), A even, halved | 5(d) | Q odd, D = 27 | (e³t/2, e³A/2) | t/2 a unit, step ≤ m/27 | ≤ 27·44·407 ≈ 4.8·10⁵ |
| q ≡ 2 (mod 4), A odd | 5(a) | q ≤ 30, D = 3, qD ≥ 6 | (e³t, e³A) | gcd(2t, m/3) = 4 \| t − 2A, step ≤ m/12 | ≤ 3·3·88·92 ≈ 7.3·10⁴ |
| g = 8 (i = 3) | 5(a) | q = Q ≤ 15, D = 24, qD ≥ 24 | (8t, 8A) | 2t a unit mod 3^(j−1), step m/24 | ≤ 3·24·88·362 ≈ 2.3·10⁶ |

All are far below 10¹⁶. Even the contribution's generous bounds (q ≤ 1280, |τ| ≤ 24,300, D ≤ 27) give
6|τ|qD² ≈ 1.4·10¹¹.

**Placement in the window.** m/12 + 4qD ≤ E − 6. This holds with room .0055m at 10¹⁶. It puts one centre with all its
positions in the high window [2, E − 5] or in the low window [−E, −1].

**The relation.** The relation used is qX = e³(qy³), with τ = e³t and ζ = e³A. The cube–cube distinctness it
contradicts is part of the definition of both ends.

## Against the earlier reports (read after the above)

- **A** (double precision): binding line g = 4, Q 3–5, U 6–11 with error ≤ .015804 and margin .00207 (13 %). My
  rigorous RHS ∈ [.015619, .015790] and margin ∈ [.002089, .002259] agree, and my upper end is slightly better
  because I sum more terms. A has the line failing below about 10^15.85 ≈ 7·10¹⁵. My rule-of-choice test gives
  "holds at 7·10¹⁵, fails at 5·10¹⁵, ≈ 6.2·10¹⁵". This is consistent: A's grid step brackets it. A's next lines
  (g = 1, Q 80–248: 26 %; Q 16–39: 34 %) match mine (27 %, 34 %).
- **B**: binding line, right side ≤ .015853. This is consistent.
- Both took the cited XII15 propositions at the new bar, Lemma 9 and Corollary 5 as given. Points (1)–(4) above
  close that.

## Not checked

The §1 case table, §3 arithmetic and finite reduction, §4 interval certificates and periodicity, §5, Lean. XII15
Lemma B(c) at the lower bar is used only as g ≤ 11, which is not mine. XII5 Lemmas 3–6 and 7–8 were read, not
re-tested; they are generic in m and were tested in their own files.

## Rule compliance

Nothing was written under /tmp or /dev/shm on ivory. All computation ran on the M4, one niced process at a time,
inside `~/claude/contrib-check-pr60-c/`. No contributed program was run. Nothing of mine is left running.
