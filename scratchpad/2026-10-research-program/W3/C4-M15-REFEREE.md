# Referee report on W3/C4-M15.md (Lemma PC0; Corollaries PC, PC′; Theorems SX, MR; Theorem M)

Brief: `W3/BRIEF-C4M15-REF.md`. Files: `W3/c4m15-ref/`. M4 folder: `w3-c4m-ref/m15`.

## 0. What I read

- `W3/BRIEF-C4M15-REF.md`: read whole.
- `W3/C4-M15.md` (223 lines): read whole.
- For §4 (the meaning):
  - `EXPERIMENTS.md`: entries C4.5, C4.6, C4.7, read in part (their headings and the lines quoted);
  - `W3/BRIEF-C4M.md`: lines 14–32;
  - `W3/C4-Q.md` §1: read in my C4-M8 job.
- Not reread, because I refereed them: `C4-M13.md` (Lemma 1, the identity) and `C4-M14.md` (Proposition A2, Corollary I,
  Theorem L).
- The director's lead `W3/BRIEF-C4M15.md` and the author's files `W3/c4m15/`: not read.
- For the final version: the author's five dated notes in `W3/C4-M15.md` (lines 81, 86, 148, 180, 218), and
  `W3/C4-M15-AUDIT.md` §0, §2 and §5 only.

**Status: final.**

**Differences and failures first.**
- **No failure anywhere**: no failing step, no failing test, no counterexample.
- **My table equals the author's entry by entry** for every prime p ≤ 101 (version A, printed constants), and the pinned
  list agrees: of the 108 pinned prime bases with e = 1 up to 3000, exactly the 60 with 193 ≤ b < 1783 are covered.
- **Three unsafe roundings**, all harmless and all repaired inside the proofs: SX cap 1 (36 for 36.011), SX cap 5 (354.6
  for 354.77) and MR's lo third entry (3.205·10⁹ for 3.20513·10⁹ with the printed U = 2594). The third is the auditor's
  find: I had called it safe by using 2593.9 instead of the printed 2594 (my slip, §7).
- One missing sentence in Lemma PC0 (blocks of one slope are disjoint); the author's added note supplies it completely.
- **One small point on the audit's repair line** (not on the author's): the audit writes "261.06, L := 613,370"; the exact
  constant is 261.0636, so (3·261.06)² = 613,370 is rounded down, below the exact 613,387.9. The author's note uses
  261.07 and 613,420, which is safe. Every needed value has room either way.
- My own constants in step (6) are 3.87 and 3 (the author's 4.79 and 3.4 are valid).

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Lemma PC0 | Proved after the author's note (line 81) adds the disjointness of blocks of one slope; the note is complete. |
| Corollary PC | Proved as stated; 171, 2.29, 262, 123 all safe. |
| Corollary PC′ | Proved as stated; 4.58, 262, 131 safe; μ = 0 is PC. |
| Theorem SX | Proved after repair (unrounded PC constants inside the proof); statement and seven caps unchanged. |
| Theorem MR | Proved after repair (2592 and 613,420 inside the proof); statement, lo and hi unchanged; n ≤ 1 trivial. |
| Theorem M | Proved: the three ranges of m cover everything when M_SX ≥ lo and hi ≥ T₀; n ≤ 2 and n ≤ 1 handled. |
| The table and "193 ≤ b < 1783, 60 of 108" | Reproduced exactly by my own program (§3). |
| [C] tests of PC0 and PC | 0 failures (§3). |

## 2. The proofs, step by step

### Lemma PC0, step by step, with my own constants

**(1) Consecutive triples.**
- The weights (g′, −(g + g′), g) annihilate 1 and y, and give gg′(g + g′) on y². This is the identity of C4-M13 with m = 1,
  α = g, β = g′.
- So Σw·f = a·gg′(g + g′) exactly, and M_i = Σw·n ∈ ℤ.
- |Σw(f − n)| < (g′ + (g + g′) + g)δ = 2(g + g′)δ. **Right.**

**(2) Non-flat triples are few.**
- **The sign:** if g + g′ ≤ 1/(4δ), then |a·gg′(g + g′) − M_i| < 1/2 and a·gg′(g + g′) > 0, so M_i > −1/2. Hence M_i ≥ 0, and
  a non-flat triple has M_i ≥ 1.
- Then a·gg′(g + g′) > 1 − 1/2, and with gg′ ≤ (g + g′)²/4, g + g′ > (2/a)^(1/3).
- A span above 1/(4δ) is > W₀ directly.
- The spans of the n − 2 consecutive triples sum to (y_n + y_(n−1)) − (y₂ + y₁) ≤ 2N.
- Hence #non-flat < 2N/W₀ ≤ 2N((a/2)^(1/3) + 4δ) = 2^(2/3)Na^(1/3) + 8Nδ. **Right.**

**(3) Flat runs are collinear blocks.**
- M_i = 0 says the three lattice points (y, n_y) are collinear. Consecutive flat triples share two points, hence one line.
- The slope is rational, u/q in lowest terms, and q | Δy because uΔy/q ∈ ℤ.
- n − 2 = #non-flat + Σ(ℓ − 2), because the n − 2 triples are partitioned. **Right.**
- **On "distinct blocks are disjoint":** two blocks can share an endpoint (index j + 2), but only blocks of **different**
  slopes.
  - If two blocks shared a point and had the same slope, they would lie on one line. The triple between them would then be
    collinear, so flat, and the two would be one block.
  - Blocks of one slope are therefore pairwise disjoint. The author's Σℓ ≤ Σ_slopes P(q) in step (7) is right.
  - It deserves this one sentence. The author's note at line 81 now gives it: maximal runs overlap in at most one point;
    two of one slope sharing a point would lie on one line and make the middle triple flat; distinct parallel lines are
    disjoint since n_y is unique; blocks on one line are index-disjoint. **The added argument is complete.**
  - The note at line 86 (2.449 is 2√1.5 = 2.4495 rounded down; the sum 4.7823√D/q + 6δD/q + 3.375 stays below the printed
    P(q)) is right. The note at line 218 (a 10⁻¹² tolerance in hi ≥ T₀) does not affect my table, which uses no such
    tolerance and agrees.

**(4) Block length.**
- For the first, any middle and the last point of a block, the three lattice points are collinear. So the combination of
  step (1) for this non-consecutive triple, with gaps g₁, g₂, is 0.
- Step (1) holds for any three points, consecutive or not, with the same error 2(g₁ + g₂)δ. Hence a·g₁g₂(g₁ + g₂) <
  2(g₁ + g₂)δ, i.e. **g₁g₂ < D. Right.**
- min(g₁, g₂) < D/max ≤ 2D/σ. Points q apart: within 2D/σ of an end there are ≤ 2D/(σq) + 1 points on each side.
- So ℓ ≤ min(σ/q + 1, 4D/(σq) + 2) ≤ 2 + 2√D/q. A block (ℓ ≥ 3) has q ≤ 2√D. **Right.**

**(5) Few slopes.**
- |φ| < δ at block points, and the mean value theorem between consecutive block points (gap ≥ q) gives |f′(ξ) − u/q| < 2δ/q.
- Distinct slopes: |u₁/q₁ − u₂/q₂| ≥ 1/(q₁q₂). So |f′(ξ₁) − f′(ξ₂)| ≥ (1 − 2δq₁ − 2δq₂)/(q₁q₂) ≥ 1/(2q₁q₂) when
  4δ(q₁ + q₂) ≤ 1, which 8δQ₀ = 16δ√D ≤ 1 gives. **This is the only use of the hypothesis. Right.**
- |ξ₁ − ξ₂| ≥ 1/(4aQ₀²) = 1/(32δ), and the ξ lie in I, so the number of slopes is ≤ 32Nδ + 1. **Right.**

**(6) Points on lines of one slope.**
- c ∈ (1/q)ℤ, and the residue of y mod q is fixed by c. t = c − g\* ranges over one coset of (1/q)ℤ.
- t < −δ: nothing.
- −δ ≤ t ≤ 2δ: the count of coset points is ≤ 3δq + 1 ≤ 3/8 + 1, since δq ≤ 2δ√D ≤ 1/8. **So at most one value of t.** Its
  points lie in |y − y\*| < √(3δ/a) = √(1.5D): ≤ 2√1.5·√D/q + 1 = 2.449√D/q + 1.
- t > 2δ: two intervals, each of length (2δ/a)/(√((t + δ)/a) + √((t − δ)/a)) < (2δ/a)/((1 + 2^(−1/2))√(t/a)) = 1.172δ/√(at).
  The author's √2·δ/√(at) is right and looser.
- A block's ≥ 3 points have two on one side, q apart, so that interval is longer than q. Hence t < 2δ²/(aq²) = δD/q², and
  there are at most δD/q + 1 such t. t₁ > 2δ and t_j > (j − 1)/q. **Right.**
- The sum: j = 1 gives 2·√2δ/(q√(2aδ)) = √(2D)/q. For j ≥ 2, Σ 2√2δ/(q√(a(j − 1)/q)) ≤ 4√2δ√(J − 1)/√(aq) ≤ 4δD/q. Plus
  2 per line, ≤ 2δD/q + 2. **Right.**
- **The constants.** The author multiplies the small-t bound by 11/8 instead of using "at most one value", which gives
  √2 + (11/8)·2.449 = 4.78 → **4.79**, and 2 + 11/8 = 3.375 → **3.4**. Both are valid.
- **My own constants: P(q) ≤ (√2 + √6)√D/q + 6δD/q + 3 = 3.87√D/q + 6δD/q + 3**, since the small-t range has one line.

**(7)** n ≤ 2 + #non-flat + Σ(ℓ − 2), and Σ_blocks(ℓ − 2) ≤ Σ_slopes(points on lines of that slope) ≤ (32Nδ + 1)·max_q P(q)
(q ≥ 1). Every block point is counted, on its own slope. **Right.**

**Lemma PC0 is proved.** My constants give |S| ≤ 2 + 2^(2/3)Na^(1/3) + 8Nδ + (32Nδ + 1)(3.87√D + 6δD + 3).

### Corollaries PC and PC′

**Corollary PC.**
- Lemma 1 (a) of C4-M13 gives ‖G(y)/B‖ < 1/B, where G(y)/B has y²-coefficient 3dB/(bB³) = 3d/(bB²) = a.
- With δ = 1/B and N = B: D = 2bB/(3d), δD = 2b/(3d), Nδ = 1, Na^(1/3) = (3d/b)^(1/3)B^(1/3).
- 16δ√D ≤ 1 ⇔ 512b/(3dB) ≤ 1 ⇔ dB ≥ 170.67b, so 171 is right.
- The exact form: 10 + 2^(2/3)(3d/b)^(1/3)B^(1/3) + 33(4.79√(2bB/(3d)) + 4b/d + 3.4). **Right.**
- The rounding:
  - 12^(1/3) = 2.2894 → 2.29;
  - 33·4.79·√(2/3) = 129.06, plus 132b/d ≤ 132√(bB/d) (b ≤ dB): 261.1 → 262;
  - 10 + 112.2 = 122.2 → 123.
  - All in the safe direction. **Right.**

**Corollary PC′.**
- y = y₀ + p^μz gives a′ = ap^(2μ), D′ = D/p^(2μ) (so the hypothesis carries over), and N′ ≤ B/p^μ.
- 8N′δ ≤ 16, and 32N′δ + 1 ≤ 33 when 1/p^μ + 1/B ≤ 1 (μ ≥ 1).
- 2.29(1 + p^μ/B) ≤ 4.58. 33·3.92 = 129.4, and 132b/(dp^(2μ)) ≤ 132√(bB/d)p^(−μ) (b ≤ dBp^(2μ)): 261.4 → 262.
  18 + 112.2 = 130.2 → 131.
- μ = 0 is Corollary PC, with better constants. **Right.**
- No primality is used, and every s is allowed.

### Theorem SX: every cap recomputed

τ = Kb^(1/3)B/m, U = bτ³/(27·2.29³·B), L = 786²·bB/τ², 786 = 3·262.

| cap | what it gives | exact value from PC's printed constants | printed | direction |
|---|---|---|---|---|
| 1 | bB/U ≤ m/4 | K^(3/2)√(bB)/√(4·27·2.29³) = …/**36.013** | /36 | **unsafe** (cap 0.04 % too large) |
| 2 | 2L ≤ U | (2·786²·27·2.29³)^(1/5) = **52.546** | /52.55 | safe |
| 3 | 123 ≤ τ/3 | 369 | /369 | exact |
| 4 | m·4L ≤ Kb^(1/3)B/4 | (16·786²)^(1/3) = **214.612** | /214.7 | safe |
| 5 | m·3L³/(4b) ≤ Kb^(1/3)B/4 | (3·786⁶)^(1/7) = **354.78** | /354.6 | **unsafe** (cap 0.05 % too large; 354.6⁷ is 0.33 % below 3·786⁶) |
| 6 | m(8b/3 + 2) ≤ Kb^(1/3)B/4 | exact | exact | exact |
| 7 | L ≤ B/2 | √(2·786²) = 1111.57 | /1111.6 | safe |

- Also U's 324.2: 6.87³ = 324.243. At d = U the first term is 0.33335τ with 2.29, a hair above τ/3. With the true
  coefficient 2.2894 it is 0.33326τ < τ/3. Harmless.
- **Two roundings in the unsafe direction (caps 1 and 5), not one.** Both are harmless for the conclusion:
  - cap 1: at the cap, bB/U ≤ 1.0006·m/4. The number of clusters is < 1.0006m/4 + 1, so a cluster with ≥ 3 prefixes still
    exists for m ≥ 12 (2·#clusters < 0.5003m + 2 ≤ m).
  - cap 5: the cubic term is ≤ 1.0033·Kb^(1/3)B/4, and the sum of the three A2 terms is ≤ 0.7508·Kb^(1/3)B.
- **The repair (final).** My interim proposal (36 → 36.02, 354.6 → 354.8) is superseded by the author's note at line 148:
  keep every printed cap and use the unrounded constants of PC inside the proof, 12^(1/3) (so U := bτ³/(324B)) and 261.07
  ≥ 261.0636 (so L := 613,420·bB/τ²). My bc run (`chk.bc`, `runD.out`) gives the needed values: cap 1 **36** exactly,
  cap 2 **52.465**, cap 3 **366.6**, cap 4 **214.105**, cap 5 **353.694**, cap 7 **1107.63**, against the printed 36,
  52.55, 369, 214.7, 354.6, 1111.6. **Every printed cap is implied.**
- My proposal would also have changed the table: version C of my thresholds program (caps /36.013 and /354.78) loses
  one s at the upper end for p = 61 (324), p = 83 (300) and p = 89 (295); the upper end is set by the first cap. Under the
  repair, cap 1 needs exactly 36, so the printed table stands.
- **The cluster argument:**
  - walking from the first prefix of a cluster, the first prefix at distance ≥ L is at distance < 2L, so a cluster of
    diameter ≥ L has a difference in [L, 2L) ⊆ [L, U];
  - clusters are > U apart, so there are < (b − 1)B/U + 1 of them;
  - a cluster of ≥ 3 prefixes gives a consecutive triple of span σ < L ≤ B/2. A2 applies with P ≤ σ, ΠP ≤ σ³/4 and Π ≥ 1,
    which gives 4L + 3L³/(4b) + 8b/3 + 2;
  - m ≤ 11 gives 11B ≤ Kb^(1/3)B.
  - **Right.**
- **No primality and no fibre are used. Proved** (with the two cosmetic constants).

### Theorem MR: every entry recomputed

- **Corollary I** (m ≥ (π²/2)A₀; prime p, s ≥ 2): Y lies in one class mod p^μ with p^μ ≥ B/(pc_pL²) = m²/(pc_pB) = P₀.
- **The bounds used:** p^(−μ/3) ≤ P₀^(−1/3) and p^(−μ) ≤ 1/P₀. If P₀ < 1, both hold because p^(−μ) ≤ 1 < 1/P₀.
- **U** = K³pB/(27·4.58³·c_pm) = K³pB/(2593.9c_pm). The printed 2594 is safe for U itself, but see entry 3.
- **L** = 786²c_p²p^(7/3)B/(K²m²), exact. 131 ≤ τ/3 ⇔ m ≤ Kp^(1/3)B/393, exact.
- **lo:**
  - entry 3 (2L ≤ U): **corrected.** My interim "2·786²·2593.9 = 3.2050·10⁹ (safe)" used 2593.9, not the U the proof
    prints. With the printed 2594 the entry needs 2·617796·2594 = 3.20513·10⁹ (bc), so the printed 3.205·10⁹ is unsafe by
    1.00004. **The auditor is right about the text as printed.** Repaired by the author's note at line 180;
  - entry 4: 16·786² = 9.8847·10⁶ → 9.885·10⁶ (safe);
  - entry 5: 3·786⁶ = 7.0738·10¹⁷ → 7.074·10¹⁷ (safe);
  - entry 6: 1111.57 → 1111.6 (safe);
  - entry 2: 12.
- **hi:** T₀, Kp^(1/3)B/393 and Kp^(1/3)B/(4(8p/3 + 2)). **Right.**
- **Clusters:** fewer than pB/U + 1 = 2594c_pm/K³ + 1 ≤ m/4 + 1 when K³ ≥ 10376c_p. **Right.**
- If μ = 0, Corollary PC applies with smaller constants. PC′ needs dB ≥ 171p, true since B ≥ 171p.
- **The repair (author's note, line 180), checked by bc:** with 2·12^(1/3), (3·2·12^(1/3))³ = 2592 exactly, U :=
  K³pB/(2592c_pm), and L := 613,420·c_p²p^(7/3)B/(K²m²). Needed against printed: lo third 3.17997·10⁹ vs 3.205·10⁹;
  fourth 9.8147·10⁶ vs 9.885·10⁶; fifth 6.9246·10¹⁷ vs 7.074·10¹⁷; sixth 1107.63 vs 1111.6; hi second 3·130.2 = 390.6 vs
  393; clusters need K³ ≥ 4·2592c_p = 10368c_p vs the printed 10376c_p. **Every printed entry is implied.**
- Corollary I needs |Y| ≥ 2; for n ≤ 1, mn ≤ m ≤ hi ≤ Kp^(1/3)B/393 (the author's note (ii)). Right.
- **Proved after repair, statement unchanged.**

### Theorem M

- **The ranges of m:**
  - m ≤ M_SX: SX.
  - M_SX < m < T₀: needs lo ≤ M_SX (so every such m is ≥ lo) and T₀ ≤ hi (so it is ≤ hi). The table is defined by both
    checks. If hi < T₀, the m in (hi, T₀) would not be covered; the program excludes such s.
  - m ≥ T₀: Theorem L (s ≥ 2, any fibres).
    - For n ≥ 3, |X||Y| ≤ 2|X| + 17.3p^(1/3)B ≤ 77.3p^(1/3)B, using S2's |X| ≤ 30B, which needs n ≥ 2.
    - For n ≤ 2, mn ≤ 2m ≤ 60B.
    - For n ≤ 1, mn ≤ (p − 1)B ≤ 1000p^(1/3)B for every p with p^(2/3) ≤ 1000, i.e. p ≤ 31,622, which covers the table's
      p ≤ 101.
  - **The three ranges cover every m.**
  - The other hypotheses: B ≥ 171p (SX and MR), K³ ≥ 10376c_p (true at K = 1000 for every p), K ≥ 11.
- **"Each covered set of s is an interval"** is a statement about the computed table. My own program checks it (§3).
- **"Not (MF)"** is right. The constant is 1000, and the range of s is bounded on both sides for each p.
- **Proved, given the thresholds**, which are a computation (§3).

## 3. Tests

My programs, my own, run on the M4:
- **`thr.c`:** the thresholds of Theorem M in logarithms, with (A) the author's printed constants and (C) safe-rounded
  constants. It lists the covered s per prime p ≤ 101 as intervals, the pinned prime bases with e = 1 up to 3000 (L =
  ⌊(b + 3)/5⌋ odd, s = ⌊L/2⌋, from `W3/C4-Q.md` §1), and M_SX at the small sets where B ≥ 171b.
- **`pc0.c`:** Lemma PC0 on exact rational quadratics (random; structured with a vertex on an integer and a rational
  slope; near the boundary 16δ√D = 1), with the intermediate claims (2), (4), (5), (6) instrumented, and two mutants.
- **`pcc.c`:** Corollary PC at every pair with dB ≥ 171b, with a mutant.

**Thresholds (runA, `thr.c`).** Version A (printed constants) equals the author's table entry by entry for every
prime p ≤ 101: 2: 85..≥2018; 3: 58..≥1273; 5: 43..≥868; 7: 37..≥718; 11: 32..≥582; 13: 30..≥544; 17: 28..≥493;
19: 27..471; 23: 26..438; 29: 25..404; 31: 25..395; 37: 24..374; 41: 23..362; 43: 23..357; 47: 23..348; 53: 22..337;
59: 22..327; 61: 22..325; 67: 22..317; 71: 21..312; 73: 21..310; 79: 21..304; 83: 21..301; 89: 21..296; 97: 20..290;
101: 20..287. Every covered set is one interval. Version C (caps /36.013, /354.78) differs only at p = 61 (to 324),
83 (to 300) and 89 (to 295); moot under the repair (§2).
- Pinned prime bases with e = 1, b ≤ 3000: 108; covered 60, all b with 193 ≤ b < 1783 (the last is 1753), in both
  versions. Not covered: 23, 43, 53, 73, 83, 103, 113, 163, 173 and every b ≥ 1783.
- At the small sets with B ≥ 171b, M_SX at K = 11, 100, 1000 is below K·b^(1/3) (e.g. (5,5): 302.3 against 1710), so SX
  is weaker than the trivial bound there.

**Lemma PC0 (runA, `pc0.c`, exact rationals, 3000 cases per mode, 0 skipped, 0 failures of the lemma or of the
intermediate claims (2), (4), (5), (6)):**

| mode | largest \|S\|/bound | (2) | (5) | (6) | longest block | most slopes | mutant (L−) fails | mutant (5−) fails |
|---|---|---|---|---|---|---|---|---|
| random | 0.0116 | 0.0997 | 0.0032 | 0.373 | 7 | 139 | 0 | 0 |
| structured | 0.0254 | 0.139 | 0.765 | 0.366 | 259 | 23 | 160 | 0 |
| boundary | 0.0277 | 0.160 | 0.474 | 0.360 | 259 | 11 | 181 | 0 |

The mutant (L−) (the lemma without the block term) fails where blocks are long; the mutant (5−) ("8Nδ + 1" slopes) fails
nowhere: **no failing mutant of step (5) is in reach.**

**Corollary PC (runB, `pcc.c`, every pair with dB ≥ 171b; 0 failures of the exact and the rounded forms):**

| set (b,s) | pairs | largest ratio exact / rounded | largest c | half-shape mutant fails |
|---|---|---|---|---|
| (7,2) | 36,315 | 0.0267 / 0.0179 | 8 | 139 |
| (13,2) | 2,029,105 | 0.0452 / 0.0312 | 15 | 83 |
| (5,3) | 121,771 | 0.0354 / 0.0235 | 12 | 10 |
| (2,8) | 32,385 | 0.0204 / 0.0128 | 10 | 2 |
| (30,1) | 244,650 | 0.0248 / 0.0168 | 7 | 1,788 |
| (61,1) | 6,088,305 | 0.0415 / 0.0275 | 13 | 2,227 |
| (7,3) | 2,110,485 | 0.0318 / 0.0223 | 18 | 20 |
| (24,2) | 87,655,420 | 0.0866 / 0.0632 | 36 | 3,132 |

**Repair arithmetic (runD, `chk.bc`, bc at 40 digits):** the values quoted in §2.

## 4. What Theorem M means inside the line

**What the size bound was wanted for**, from the line's own files:
- **`W3/BRIEF-C4M.md` lines 21–26.**
  - (M) = (T′_carry) asks for "the same bound [|X||Y| ≤ C·b^(s+e/3)], with some absolute constant, for (W\*) rectangles
    with both sides at least 2 that contain a carry".
  - And: "If (M) is false, a large explicit family would reopen the sampling route of C4.5 towards a conditional refutation
    of conjecture 4; if it is true, the hole is closed for every rectangle on which the reduction applies."
- **`EXPERIMENTS.md` C4.5** (Report 4, Proposition T).
  - The bound |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s+e/3) is the input of a trade-off. Under **two modelling assumptions, both [J]**,
    that trade-off rules out the sampling statement on every separated family.
  - This is a conditional verdict about one route to a conditional refutation, not about conjecture 4 itself.
- **C4.6** (heading, line 993): the bound for every congruence rectangle "closes the hole of C4.5's second reading for the
  congruence".
- **C4.7** (lines 922–926): Corollary P\* puts the reduction on every (W\*) rectangle, and "what stays open is the bound for
  rectangles that contain a carry ((T′_carry), equivalent to (M))".
- At e = 0, (M) was settled at every base in C4.10.

**What Theorem M adds, and what it does not.**
- At a pinned prime base with e = 1 and 193 ≤ b < 1783 (60 bases), Theorem M gives (M) with constant 1000. There Proposition
  T's trade-off, and with it C4.5's conditional verdict under its two [J] assumptions, extends to every rectangle on which
  the reduction applies.
- **The constant 1000 against the earlier 4·3^(2/3) (or the 30 aimed at) changes nothing qualitative**: in the trade-off
  it costs log_b(1000) ≤ 1.32 digits at b ≥ 193, an O(1) inside the "2s − O(1)" of C4.5.
- **But Theorem M covers a finite set of pinned bases.** The verdict of C4.5 is a statement as b grows (the sampler
  density 2^(−Θ(b))). For every pinned prime base b ≥ 1783 with e = 1, Theorem M says nothing, and neither does it for
  composite bases at e = 1.
- So within the line, Theorem M does not close the hole for large b. It closes it at 60 pinned bases, which carries no
  asymptotic consequence.
- None of the files claims anything about conjecture 4 from (M) alone, and neither do I.

## 5. My opinions

**(i) Is the two-sided restriction in s real?** *My opinion: no, both ends are artefacts of the proof.*
- **The lower end** (s from about 20 to 85) comes from the cluster branch.
  - Proposition A2's cubic term 3L³/(4b) and the requirement 2L ≤ U force B ≳ b^6.4. L is set by the second term of
    (PC), 262√(bB/d), against τ/3.
  - Three things would lower it: a sharper bound for a triple of small span (Lemma Y3's first, lattice form instead of
    A2's expanded form, or Proposition A1-type bounds on progressions); better constants in (PC) (the data show the shape
    with constant ≈ 1 against 262); or a larger K.
  - Nothing in the data suggests a real obstruction at small s: the profile has no two-fibre rectangle above 0.32·B·b^(1/3).
- **The upper end** (ln(pB) ≈ 1300) is the √(ln pB) of Theorem S2's Weyl error. It enters through Corollary I's threshold
  (π²/2)A₀, which eventually exceeds SX's K^(3/2)√(pB)/36.
  - A log-free complete-sum bound in Lemma W2 (Lemma Q's ln q′ comes from the harmonic sum over residues; a large-sieve or
    Kloosterman-type average over h might remove it) would remove it.
  - So would any argument covering m ∈ (K^(3/2)√(pB)/36, (π²/2)A₀) without Corollary I.

**(ii) The next statement to aim at.** *My opinion.*
- At the pinned parameters (s ≈ b/10) the lower end is harmless from b = 193 on. **The single obstruction to (M) at every
  pinned prime base with e = 1 is the upper, logarithmic end.**
- So I would aim at: **Theorem S2 without the logarithm**, i.e. |X| ≤ C(N_x/√q + √N_x) for two columns. Or directly: every
  two-fibre-or-not rectangle with m between K^(3/2)√(pB)/36 and (π²/2)A₀ has mn ≤ C·p^(1/3)B.
- Either would give (M) at e = 1 for every pinned prime base b ≥ 193 with one absolute constant, the first infinite family
  at e = 1.
- Composite bases at e = 1 would remain, where Theorem S2 itself is missing (the t = 3 family of C4-M10 shows the main term
  can be of order b^s there).

## 6. What the record may state

- Lemma PC0 (elementary, by second differences) and Corollaries PC and PC′ are proved at every base and every s; the
  constants are safe.
- Theorems SX and MR are proved after the author's repair inside the proofs (unrounded PC constants); every printed cap
  and lo/hi entry is implied, and the statements are unchanged.
- Theorem M is proved, and its table is reproduced exactly by an independent program.
- **The sentence:** *at a prime base p and e = 1, for the block lengths s of the table of `W3/C4-M15.md` §5 (for example
  85 ≤ s ≤ 2018 at p = 2 and 20 ≤ s ≤ 290 at p = 97; at the pinned prime bases with e = 1, exactly the 60 with
  193 ≤ b < 1783), every (W\*) rectangle has |X||Y| ≤ 1000·p^(s+1/3).*
- It must not state (MF), anything at composite bases or for s outside the table, or anything about conjecture 4.

## 7. Not covered; slips; what runs

**Slips.** In my interim report I called lo's third entry of Theorem MR safe, using U at 2593.9 instead of the printed
2594; the auditor's correction is right (§2).

**What runs (at 22:56:04 UTC): nothing.**
- runA and runB were looked at once, at 22:53:36 UTC, after both due times; runD (bc, PID 65346, in `w3-c4m-ref/`
  directly) was started at 22:55:47 after a busy count of 0 in its own call and looked at once at 22:55:54.
- At 22:56:04 UTC no PID in `runA.pids`, `runB.pids` or `runD.pids` was alive on the M4.
- Every program was started through `perl exec`, so its PID is its own. Nothing was copied to the M4 from outside the
  program directory, and nothing was computed on ivory.
