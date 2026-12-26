# PR 166 (contrib/lumen/column-fibres, NOTES.md at 6a446a07): referee B

**Verdict: PROVED AS STATED** (written proof; every step checked line by line, every constant recomputed; the cited
statements of M13–M17 are used inside their stated hypotheses, all of which are base-free). No gap, no counterexample.
Three slips, none affecting the statement (§4). All tests (§5) pass. The theorem itself is out of reach of data: at every (b, s) that can be
enumerated it is empty (§5).

**The sentence the record may state.** For integers b ≥ 2 and s ≥ 8, B = b^s, F = (3/2)^max(0, ω(b) − 2), and real
1 ≤ S ≤ 32 with B ≥ S¹²·b^(19/3): if X ⊂ [B, bB) and Y ⊂ [0, B) are sets of integers with |Y| ≥ 2 such that, for each
y ∈ Y, ⌊(xB + y)³/(bB²)⌋ mod B is constant on X (the window condition (W\*) at e = 1, any constants, no fibre
hypothesis), then |X|·|Y| ≤ (32000/S)·F·b^(1/3)·B; in particular ≤ 32000·F·b^(1/3)·B for every s ≥ 8, and
≤ 1000·F·b^(1/3)·B when B ≥ 2⁶⁰·b^(19/3). (Written proof, refereed; nothing of it is machine-checked beyond the
auxiliary Lean lemmas.)

**It must not state:** conjecture 4, (Q), (MF) in full, or anything on the actual lists (JoinPasses, the forced digits,
the length interval and the residue condition are not used: this is a bound on rectangles of the window condition
alone); anything for s < 8 or e ≠ 1; a constant uniform in ω(b) (F grows like (3/2)^ω; only F ≤ b^(1/3) holds);
optimality of 1000, 32000 or of the exponent; that it was tested on data in its own range.

## 1. Statement (attack 1)

Same object as W3/C4-Q.md §1 and W3/C4-M17.md: W(x, y) = ⌊n³/b^L⌋ mod B with n = xB + y, L = 2s + 1 (e = 1), so
b^L = bB², and the valid prefixes U/b ≤ x < U with U = b^(L−s) = bB are exactly [B, bB). n ≥ 2 is used in §1
(M < B) and §3; m is arbitrary (m ≤ 11 is trivial: mn ≤ 11B). s ≥ 8 is used exactly at: J = ⌊B/(2b²)⌋ ≥ 2 and
J ≥ B/(3b²) (needs B ≥ 6b²); 15b³ ≤ 6r (needs b^((s+1)/2) ≥ 2.5b³); bT³ ≤ B in §2 (needs B ≥ (9/16)³·b⁸: this is
the binding use, s = 7 fails for large b); B ≥ 171b except (2, 8) in §3. At S = 1 the hypothesis B ≥ b^(19/3) is
implied by s ≥ 8, so "32000·F for every s ≥ 8" is right. Emptiness: m ≤ (b − 1)B and n ≤ B, so the bound says
nothing unless (b − 1)·n > 1000·A·F·b^(1/3); at n = 2, S = 1 that needs b ≳ 2·10⁶; at b = 2 it needs s ≥ 16.

## 2. Verdicts per statement

| # | statement (NOTES line) | verdict |
|---|---|---|
| 1a | Y in one class mod M, 1 ≤ M < B (62) | proved as stated |
| 1b | selector: gcd(bB, Σ c_p u_(y_p)) = G exactly, Σ c_p ≤ b² (67–77) | proved as stated |
| 1c | weighted phase within b²/B of a fixed phase, quadratic denominator exactly q, linear coefficient arbitrary (79–88) | proved as stated |
| 1d | the Fejér/trapezoid count and |T_h| bound with arbitrary linear coefficient (90–102) | proved (M16 Steps 1–3, base-free, checked) |
| 1e | Σ_{h≤j} √(g_h gcd(h,q)) ≤ jΓ, Γ = √2 Π(1 + p^(−1/2)) ≤ 4F (103–108) | proved as stated |
| 1f | the averaged bound and the constants 15b³, 20F r²/√q, 18r, 6r, 24r, 32F, 4096F² (109–121) | proved as stated |
| 2a | m > 48FtB ⇒ m ≥ 64r, Q ≤ q < t⁴/2, ab ≤ 3Q (129–133) | proved as stated |
| 2b | progression step: ≤ 2 (used 3) grid points, m/Q ≤ 3(1 + bB/(QD)), D ≤ 6bB/m < t²/8 (135–146) | proved as stated |
| 2c | T | 6QaD, T ≤ (9/16)t⁷, bT³ ≤ B (148–153) | proved as stated |
| 2d | (Tx+U)³, (Tx+V)³ fixed mod bT³ on X (155–161) | proved as stated |
| 2e | local count ≤ 3p^(2j) per prime; CRT: ≤ 3^ω (V−U)² classes mod bT², each ≤ 2B/T² (165–191) | proved as stated |
| 2f | 2·3^ω ≤ 48Ft (193–197) | proved as stated |
| 3a | many prefixes: M ≥ A²B/(1024t), M² ≥ 4bB/3, X3 ⇒ m ≤ 3 + 3Q′/B, m(n−2) ≤ 37H, total ≤ 133H (208–230) | proved as stated |
| 3b | exceptions B < 171b, r < 16FS²t⁴ (234–240) | proved as stated (conclusion of the first left implicit, §4 slip 3) |
| 3c | z, L, U₀; mL^j ≤ 64FrS^(2j)t^(4j); 2L ≤ U₀ (242–252) | proved as stated |
| 3d | PC″ case ≤ 946H (254–265) | proved, after slip 1 (M = 1 uses Corollary PC) |
| 3e | cluster case, A2, ≤ 576H (267–281) | proved as stated |
| T | the theorem | **proved as stated** |

## 3. The decisive steps, against my first attempt (FIRST.md written before reading §1–§3)

**(i) Selector.** My attempt had the same weights and the same valuation argument. The text's argument ("modulo p every
other weight vanishes and c_p is a unit", applied to u_(y_p)/G) is complete: G | each term; for p | q the p-term is
p-free after division by G and the others are divisible by p; for p | b with p ∤ q, v_p(G) = v_p(bB) is the cap, so
the gcd with bB cannot exceed it. It is about u_y = 3(y − y₀), so the factor 3 is inside G and needs no case (p = 3 | b
included). It does NOT repeat M17's slip (gcd(3δ, bB) = θ_b·gcd_b(δ)): here G is the true gcd with bB, caps included,
and q = bB/G is an integer by definition. The tolerance is Σc_p/B ≤ (ω/2)·b/B < b²/B: the direction is safe
(strict, and b²/B ≤ 1/(2J) by J ≤ B/(2b²)). The Fejér step needs only ‖θ‖ ≤ 1/(2J); M16 Step 3 bounds T_h through
ŵ at the shifted grid β + k/q′ for ANY real β (the completion uses only that e(ax²/q′) has period q′ and
gcd(a, q′) = 1), so an arbitrary linear coefficient is covered — my attempt had the same completion with a log; the
trapezoid weight removes it.

**My expected weak point was wrong.** I expected (1) alone not to bound mn when q is large (n ≲ 3q/b against
m ≲ bB/√q). The text does not use n ≤ B/M against (1a); it uses (1b) m² ≤ 4096F²r²M only to make M large when m is
large, and then the column-side lattice bound (X3) on a consecutive triple, or (for m ≤ 2H) the pair count PC″ in the
class modulo M and the cluster bound A2. That route is sound.

**(ii) Two columns.** I had the progression step (Bohr condition along residues mod Q) but not the rigidity. The text's
key point, which I checked: once m > 48FtB, D (the reduced denominator of aσ/B) is < t²/8 and Q < t⁴/2, which forces
the lcd T of y/B, y′/B to be < (9/16)t⁷, so bT³ ≤ B (s ≥ 8); then P_y(x) = (Tx + U)³/(bT³) is a point of the grid
(1/(bT³))ℤ, and a half-open interval of length 1/B ≥ 1/(bT³) holds at most one such point, so each cube is fixed
modulo bT³. The cube count per prime: the column with the smaller valuation at one solution (w ≤ j = v_p(V − U));
zero target: p^(E − ⌈E/3⌉) = p^⌊2E/3⌋ ≤ p^(2w) ≤ p^(2j) since 3w ≥ E; otherwise valuation exactly w, at most three
unit cube roots modulo p^(E−3w) (one at p = 2 and p ≡ 2 mod 3, three at p ≡ 1 mod 3 and at p = 3), p^(2w) lifts.
Product over p | b divides (V − U)², and (V − U)/T = δ/B < 1, so m ≤ 2·3^ω·B·(δ/B)² < 2·3^ω·B. The factor 3^ω is
paid against F·t (2/p^(1/3) per further prime; 5 and 7 together 1.22 < 2). The answer to "where does F come in":
in §1 through Γ ≤ 4F and in §2 through 3^ω ≤ (const)·F·t; both are paid.

**Recomputed arithmetic** (all by hand, and the scalar ones again in T5): (π²/4)·W/J ≤ (π²/4)·6b²(b−1) < 14.81b³;
(π²/4)·4F·2N/√q ≤ 2π²F r²/√q = 19.74F r²/√q; (π²/4)·π²√2 r³/(4N) ≤ π⁴√2 r/8 = 17.22r (N ≥ r²/2); 15b³ ≤ 6r ⇔
b^((s−5)/2) ≥ 2.5; absorption 20/(1 − 3/8) = 32; 1024·3 ≤ 4096; (32/48)² = 4/9 < 1/2; 18·(1/4)·(1/8) = 9/16;
(9/16)³ < 1; A⁴B ≥ 32⁴S⁸t¹⁹ and 32⁴ = 1024²; w′/Λ′ = 2h/(kB) < 2; (12·4096)^(1/3) = 36.6 ≤ 37 with F^(2/3) ≤ F;
5·(8·4096)^(1/3) = 160; 262·64/32 = 524; 131·2 = 262; 160 + 524 + 262 = 946; 256 + 48 + 256 = 560 ≤ 576; 3^(7/3) = 12.98;
b = 2, s = 8: mn ≤ 256² = 65,536 ≤ 1000·2^(1/3)·256 = 322,540.

## 4. Gaps and slips

No gap. Slips, in order:
1. Line 257–260: PC″ (M17 §5) is stated for M ≥ 2; the text applies it for 1 ≤ M ≤ B. At M = 1 Corollary PC (M15)
   gives 2.29(d/b)^(1/3)B^(1/3) + 262√(bB/d) + 123, below the quoted form. No change.
2. Line 145: "m ≥ 6Q from B ≥ t²⁴" — m ≥ 6Q follows already from m > 48FtB, Q < t⁴/2 and B ≥ b/16. Harmless.
3. Line 236: the exception b = 2, s = 8 ends at "m ≤ 256" without the conclusion; it is mn ≤ 65,536 ≤ 322,540·A.
   (Also line 226: 12B²/M where 8B²/M follows; harmless.)

## 5. Tests (own programs from the definition; M4, nice 19, one process at a time)

Files: `B/t1_selector.py`, `B/t4_local.py`, `B/t5_scalar.py`, `B/win.c` (+ `B/run1.sh`, `B/run2.sh`); written
from the definition before reading check.py (read afterwards, not run). W(x, y) is computed with exact 128-bit
integers. Every claim below is tested with a mutant of its constant, to see that the test can fail.

- **T0 (b = 2, s = 8, 9; b = 30, s = 2 sampled, before run 1):** all pairs at (2, 8) (32,640) and (2, 9) (130,816):
  P2, P3, P4, (1) 0 failures; P3 mutant (modulus p·bT³) fails on 168 of 168 classes; S3 mutant 73 of 74; P2 mutant
  (≤ 1 class) 0 at b = 2 (cannot bite there) but 1,040 at (30, 2). (1) worst ratio to the pre-absorbed bound 0.020
  (pair maxima), 0.057 (arc counts): the constants of (1) are far from binding at reachable sizes.
- **T1 selector** (statement 1a–1b): exhaustive pairs and triples where B ≤ 160, else 20,000 random sets of 2–6
  columns, plus 20,000 structured sets (differences p^e·small, e up to the cap v_p(bB) + 1) at (b, s) = (2, 1), (2, 3),
  (3, 2), (4, 2), (6, 2), (6, 3), (10, 2), (12, 2), (12, 3), (18, 2), (30, 1), (30, 2), (36, 2), (210, 1), (210, 2),
  (2310, 1), (30030, 1). Mutants: all weights 1; weights b/p; G computed without the factor 3.
- **T4 local counts** (2e): fibres of z ↦ z³ mod p^k for p ∈ {2, 3, 5, 7, 13} (zero target exactly p^(k−⌈k/3⌉),
  others ≤ 3p^(2w)); the two-offset count ≤ 3p^(2j) for p ∈ {2, 3, 5, 7, 13}, v_p(b) ∈ {1, 2}, l ∈ {0, 1}, unit
  part of T 1 or 2/3, every U < min(p^E, 60), every V − U ≤ min(p^(E+1), 200); the CRT count ≤ 3^ω (V − U)² mod bT²
  at (b, T) = (6, 1), (6, 2), (6, 3), (6, 6), (10, 1), (12, 1), (12, 2), (30, 1). Mutants: p^(2j); 3p^(2j−1); no 3^ω.
- **win.c** at (2, 10), (2, 11), (2, 12) all pairs (s ≥ 8, the theorem's range); (3, 8) 200,000 random + structured
  pairs; (6, 2), (6, 3), (10, 2), (12, 2), (210, 1), (4, 4), (3, 5) all pairs; (10, 3), (12, 3) 100,000 sampled;
  (30, 2) 20,000 sampled and the M17 set {4, 548, 629}. Per joint class of every tested pair: P2 (2b: the values
  (x div Q) mod D within one residue mod Q take ≤ 2 values), P3 (2d: both cubes constant mod bT³ when bT³ ≤ B),
  per pair P4 (2e: m ≤ 3^ω (V − U)²⌈N/(bT²)⌉), P1 ((1) for the pair: pre-absorbed form when J ≥ 2, (1a) when
  15b³ ≤ 6r, (1b) always), the arc count (max over θ of #{x : phase within b²/B of θ}) against the pre-absorbed form;
  S3 (one column: (T_y x + U_y)³ constant mod bT_y³ on each class whenever bT_y³ ≤ B); random and structured sets
  of 3–5 columns: selector, the combined phase Σc_p(P_(y_p) − P_(y₀)) on each joint class within an arc < 2Σc_p/B
  (exact, mod bB³), (1) with the set's q and M, and the X3 consequence m ≤ 3 + 3Q′/B for consecutive triples with
  h₁h₂ ≥ 4bB/3 (§3a). Mutant for the combined arc: < 2/B.
- **T5** (2f, 1e, F ≤ t and the numerical constants): every base 2 ≤ b ≤ 10⁶; mutants Γ ≤ 3.5F, 2·3^ω ≤ 8Ft, F ≤ t/2.

**Results (run 1, 05:56:37–06:03:11 UTC; collected 06:16 UTC; copies in `B/out/`). No failure anywhere; no
verdict changed.**
- **T1:** 0 failures in 1,129,000 sets over the 17 bases listed (exhaustive pairs+triples at (2,1), (2,3), (3,2),
  (4,2), (6,2), (10,2), (12,2), (30,1); random+structured elsewhere). Mutants bite where they should: weights 1 fail at
  every composite base (e.g. 377,931 of 517,490 at (12,2)); weights b/p fail only where p² | b (4, 12, 18, 36); G without
  the 3 fails at every b with 3 | b (e.g. all 12,872 at (3,2)), never otherwise.
- **T4:** cube fibres for p ∈ {2,3,5,7,13}, k ≤ 7: 0 violations (zero target exactly p^(k−⌈k/3⌉)). Two-offset local
  counts: 0 failures in about 200,000 cases. **3p^(2j) is attained** (worst ratio 1.000 at p = 3), and the mutant without
  the 3 fails at p = 3, 7, 13 (e.g. 8,920 of 12,000). The mutant 3p^(2j−1) fails at p = 3, 5, 7. The CRT count mod bT² is
  ≤ 3^ω (V−U)² in all 1,344 cases; the mutant without 3^ω fails at (6,3) 13 times and at (6,6) 20 times.
- **win.c, all pairs, s ≥ 8:** (2,10) 523,776 pairs, (2,11) 2,096,128 pairs, (2,12) 8,386,560 pairs (9.1 M joint
  classes). Results:
  - P2, P3, P4, (1a), (1b) and the arc test: 0 failures.
  - The P3 mutant fails on 2,984 of 2,984 classes.
  - The worst ratio to the pre-absorbed form of (1) is 0.020, and 0.035–0.050 for the arc counts.
  - At (2,12), 256 sets with 482 X3 triples: 0 failures.
- **(3,8)**, 208,184 sampled+structured pairs: 0 failures. The P2 mutant fails 245 times. The P4 bound is attained
  (ratio 1.000), and its mutant without 3^ω fails.
- **Composite and small-s controls** (6,2), (6,3), (10,2), (10,3), (12,2), (12,3), (210,1), (4,4), (3,5): 0 failures
  in every test. Mutants fail as follows:
  - The P2 mutant fails at 6, 10 and 210, the last 14,887 times.
  - The combined-arc mutant (2/B) fails at every ω ≥ 2 base, e.g. 77,459 times at (210,1).
  - The arc-count mutant (÷8) fails at (10,3) 928 times and at (12,3) 732 times. So the constants of (1) are within a
    factor of about 6 of the data there (worst 0.17).
- **(30,2) set {4, 548, 629}:** G = 3, q = 9000, M = 1, Σc_p = 31, gcd(bB, a) = 3 (selector exact), largest joint
  class m = 2. Both inequalities of (1) hold (m ≤ 12,482; m² = 4 ≤ 2.5·10⁸), but the derivation of (1) does not apply
  there (s = 2, J = 0). Over 31,152 sampled pairs and 230 sets at (30,2): 0 failures; the combined-arc mutant fails 569
  times.
- **T5** (run 2, 06:17 UTC): every base 2 ≤ b ≤ 10⁶ satisfies Γ ≤ 4F (worst 0.952), 2·3^ω ≤ 48Ft (worst 0.252) and
  F ≤ t (worst 0.794). The mutants fail at 351, 35 and 6 bases. All 20 numerical constants check, and b⁷ < 171 only
  at b = 2. Nothing of mine is still running (PIDs 73429, 74002 have ended).

## 6. What data cannot reach

The theorem (empty at every enumerable (b, s), §1); (2) (empty for b ≤ 332, since (b − 1) ≤ 48b^(1/3) there); the
assembly §3 (its cases start at m > 2H or use m ≥ 12 with M² ≥ 4bB/3, far above enumerable sizes); the exponential-sum
constants of (1) can only be tested loosely (worst ratios below). The cited M13–M17 statements were not retested
beyond the X3 consequence (they are tested in their own reports).

## 7. Coverage, rules

Read whole: TOOLS/IVORY-RULES.md, contrib-checks/BRIEF-CHECK.md, ASSIGNMENTS-2026-12-26b.md, NOTES.md (318 lines);
after my programs were written, check.py and Fibres.lean (read, not run or compiled; their analysis is referee A's).
Read in part: ASSIGNMENTS-2026-12-26.md lines 9–33 only; W3/C4-Q.md §1; W3/C4-M13.md §1–§2 (Lemma 1, Identities 1–2,
Lemmas Y3, X3: base-free); W3/C4-M14.md §1 (A1–A3); W3/C4-M15.md §1 (PC0, PC, PC′); W3/C4-M16.md §1 (Steps 1–4,
recomputed: the grid sum W + π²q′²/(4R) uses Σ_{j≥1}(j − 1/2)^(−2) = π²/2); W3/C4-M17.md §1, §4, §5 (PC″).
Not read: reproduce.sh, the M15/M17 audits, EXPERIMENTS.md, OPEN.md, any file of referees A or C. Lean not compiled
by me; no contributed script run. No plan file written (today's rules). The uses of M13–M17 were checked for
hypotheses only as far as the statements quoted above (base-free as stated there); the full reading of that chain is
referee C's.
