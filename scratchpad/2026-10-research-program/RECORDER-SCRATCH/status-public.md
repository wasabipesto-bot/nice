## Status of the twelve conjectures

<!-- Editing rule (2026-12-15): a new result goes into its conjecture's section below. The table line changes only
when the few-word status of that conjecture changes. Keep every table cell to a few words. -->

The short forms are paraphrases; the authoritative statements are on the conjectures page. Details, tables and
"how it was checked" for every conjecture are in [`FINDINGS.md`](FINDINGS.md); what failed is in
[`DEAD-ENDS.md`](DEAD-ENDS.md).

| # | conjecture (paraphrase) | status | details |
|---|---|---|---|
| 1 | a near miss is completed at no less than a quarter of the fair rate | open; base-32 count running | [section](#conjecture-1-completing-a-near-miss) |
| 2 | all nice numbers of a base listed in b^((1/2−ε)L) operations | open | [section](#conjecture-2-listing-nice-numbers-faster) |
| 3 | many roots have distinct exterior letters and a disjoint cube middle | open; judged out of reach here | [section](#conjecture-3-distinct-exterior-letters) |
| 4 | end-passing pairs listed in M^(2−δ) + Z operations | open; its claimed payoff does not follow | [section](#conjecture-4-listing-end-passing-pairs) |
| 5 | k-nice numbers exist in a fixed base for all large k | proved in Lean (b ≥ 20); in writing for every b | [section](#conjecture-5-k-nice-numbers) |
| 6 | some root has more than (1 − 1/e)·b distinct digits; constructive 3b/4 | proved in Lean (existence); constructive form reduced to k = 27 | [section](#conjecture-6-atypically-diverse-roots) |
| 7 | pandigital digit words have no Fourier bias beyond the digit sum | proved in Lean | [section](#conjecture-7-no-fourier-bias-in-pandigital-words) |
| 8 | a near-miss ratio for (n, n²) lies in [½, 2] at bases 24, 26, 30 | true (counted, partly recounted) | [section](#conjecture-8-near-miss-ratio-for-n-and-its-square) |
| 9 | pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | true (counted, partly recounted) | [section](#conjecture-9-pandigital-cubes-at-bases-27-28-30) |
| 10 | for b = 2ᵏ, c·\|A_b\|/√b roots have exactly b/2 low output digits | proved in Lean | [section](#conjecture-10-half-the-digits-in-the-lower-half) |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proved elsewhere | [section](#conjecture-11-collision-free-endings) |
| 12 | the only nice root made of two constant runs is 69 | open; reduced to finitely many bases; many rows settled | [section](#conjecture-12-two-run-roots) |

### Conjecture 1: completing a near miss

- **Statement:** a root that misses niceness by one swapped pair is completed at no less than a quarter of the fair
  rate (Q₀ ≥ Q₁/(m(m−1)), large b = 2ᵏ).
- **Status:** open.
- **Computed:** calibration counts. For cubes (bases 27–30) exact hits per one-repeat near miss are 0.975 against the
  model's 0.995; for (n, n²) the last step is at 0.972 of the fair rate at base 26 and 0.895 ± 0.031 at base 30 (2.1σ
  below an edge model that expects 0.960). Nothing near a fourfold penalty appears; a penalty of a few percent is not
  excluded.
- **Open:** base 32 (3.4 × 10¹⁴ candidates, about 1,600 expected exact hits, prediction frozen before the count) is
  being counted.
- **Read:** [`C1/`](C1/), [`C8/`](C8/), [`CUBE/`](CUBE/).

### Conjecture 2: listing nice numbers faster

- **Statement:** all nice numbers of a base can be listed in b^((1/2−ε)L) operations.
- **Status:** open.
- **In writing:** no method below the meet-in-the-middle exponent found; four rounds of approaches are closed with
  reasons (the fourth, 2026-12-12: six angles and an outside consultation). A framing remark, based on the
  uniform-digit model and not a proof: the known methods cost N_b·e^(−cb), not b^(L/2), and the expected number of nice
  numbers exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal statement cannot hold there.
- **Open:** the meaningful targets are a larger c (limits 0.187 for plain pair testing, 0.478 for ideal reporting) or
  a cost far below the pair count at bases 60–200.
- **Read:** [`DEAD-ENDS.md`](DEAD-ENDS.md), [`FINDINGS.md`](FINDINGS.md#conjecture-2-what-the-statement-can-mean),
  [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/`.

### Conjecture 3: distinct exterior letters

- **Statement:** at least e^(−0.85b)·|A_b| roots have all exterior letters distinct (n² and the cube outside its
  middle L positions) and no middle cube digit equal to an exterior letter.
- **Status:** open; assessed as out of reach of the tools here (a judgement).
- **In writing:** the prescription trees control 12 % of the exponent; the rest is a large-deviation event on 0.6·b
  middle digits whose Fourier mass is far beyond the method of conjecture 10. A weaker statement is proved in the
  notes, not independently checked: for every b ≥ 16 with b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·|A_b| roots have
  the low ⌊b/10⌋ digits of n² and of n³ pairwise distinct (`PUSH24/III/NOTES.md`, W1).
- **Contributed:** a partial result (checked twice): for all sufficiently large b, exp(−0.624·b) of each class have
  the cube middle in a fixed set of L labels, 2s low digits distinct and the exterior outside it but for o(b)
  positions; neither clause of the conjecture in full.
- **Computed:** exhaustive counts at b ≤ 32 cannot calibrate it.
- **Read:** [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/`, [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).

### Conjecture 4: listing end-passing pairs

- **Statement:** the pairs passing both ends and s middle cube digits can be listed in M^(2−δ) + Z operations.
- **Status:** open; the payoff claimed for it does not follow (a judgement: arithmetic on the definition and a
  conditional hardness reduction).
- **In writing:** its own output term Z is about 10³² pairs at base 100, more than an ideal overlap join of the two
  digit trees needs, about 10²⁹ in the random-digit model. For arbitrary lists the simplest relative of the problem is
  as hard as reporting point–line incidences, so δ > 2/3 needs the lists' structure.
- **Read:** [`FINDINGS.md`](FINDINGS.md#conjecture-4-cannot-deliver-the-payoff-its-text-claims),
  [`CUBE/conj4_accounting.py`](CUBE/conj4_accounting.py), [`ADVISOR/`](ADVISOR/).

### Conjecture 5: k-nice numbers

- **Statement:** k-nice numbers exist in a fixed base for all large admissible k.
- **Status:** proved in Lean for every base b ≥ 20; in writing for every b ≥ 2.
- **In Lean** (audited): the conjectures repository's own statement `Niceness.conj5`, imported unchanged
  (`F5C.conj5_holds`, `F5C.theoremA_20`; first from 4096, then 216): for every base b ≥ 20 there is K(b) such that
  every feasible k ≥ K(b) has a k-nice number. Lean for 2 ≤ b < 20 is not done.
- **In writing:** from b = 216 (three independent AI referee reports, no error; not read by a human), the
  construction that the Lean proof formalises. A second, analytic route (feasibility criterion, a bounded-defect
  theorem, a reduction to one estimate `MinorArcBound`; all in Lean) does not prove the conjecture; that estimate is
  open.
- **Contributed:** from b = 20 by a change of one choice of that construction (checked twice; the change the Lean
  proof from 20 formalises), and for every b ≥ 2 by a second, different construction (checked three times, relative
  to the cited statements of the first construction, each re-read at b = 2 and 3). Both by an explicit construction (a
  sparse rational root whose digit counts are exactly affine in its offsets); no explicit k-nice number is produced,
  and K(b) cannot be computed.
- **Open:** an explicit witness, any bound on K(b), Lean for 2 ≤ b < 20.
- **Read:** details in [`FINDINGS.md`](FINDINGS.md), section on conjecture 5; [`F5C/conj5c/`](F5C/conj5c/),
  [`F5B/conj5b/`](F5B/conj5b/), [`F5/conj5/`](F5/conj5/), [`PUSH24/V2/`](PUSH24/V2/), [`PUSH24/V/knice/`](PUSH24/V/knice/),
  [`PUSH24/V/PROOF.md`](PUSH24/V/PROOF.md), [`contrib/lumen/c5-interior/`](contrib/lumen/c5-interior/),
  [`contrib-checks/pr18/`](contrib-checks/pr18/), [`contrib/lumen/c5-small/`](contrib/lumen/c5-small/),
  [`contrib-checks/pr20/`](contrib-checks/pr20/).

### Conjecture 6: atypically diverse roots

- **Statement:** some root has more than (1 − 1/e)·b distinct digits among those of n² and n³; constructive form: a
  root with at least 3b/4 distinct digits in polynomial time for b = 2ᵏ (4 ∤ k).
- **Status:** the existence form is proved in Lean; the pinned constructive statement `conj6constructive` is **not
  proved**: it follows in Lean from a root at k = 27 (in progress here).
- **In Lean** (audited): the existence form as the conjectures repository's own statement `Niceness.conj6`, imported
  unchanged; best constant in Lean θ = 0.6405 for every b ≥ 2^100 with b mod 5 ≠ 1 (`Edge.theta_I`). Constructive
  form: the root property for every admissible k ≥ 29; kernel-checked roots at every admissible k ≤ 26 (at k = 9, 10
  contributed Lean, checked here); the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program,
  C = 5190 and exponent 3; and the pinned statement reduced to the existence of a root at k = 27 (a conditional
  theorem; its program for k < 36 is a table of stored roots).
- **In writing** (checked three times): the constructive form for every k ≥ 27 with 4 ∤ k and for k = 13, 17, 19.
- **Contributed:** existence for every θ < 0.6707 and every θ < 1 − 3/(5e) = 0.7793 for all sufficiently large b (not
  evaluated; checked twice); constructive witnesses at k = 9, 10, 18, 21, 22, 23, 25, 26 (verified here).
- **Computed:** witnesses at k = 3, 5, 6, 7, 11, 14, 15 (k = 11, 14, 15 each checked twice); so a root with at least 3b/4
  distinct digits is known at every b = 2ᵏ of the family.
- **Open:** in Lean, a root at k = 27; so the pinned `conj6constructive` is not proved.
- **Read:** [`LEAN610/conj6/`](LEAN610/conj6/), [`PUSH24/E/edge/`](PUSH24/E/edge/), [`C6/PROOF.md`](C6/PROOF.md),
  [`C6C/`](C6C/), [`VIC2/`](VIC2/), [`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md), [`C6M/`](C6M/), [`C6T/`](C6T/),
  [`C6A/`](C6A/), [`F6A/`](F6A/), [`F6X/`](F6X/), [`F6R/`](F6R/), [`F6P/`](F6P/), [`F6W/`](F6W/), [`F6W2/`](F6W2/), [`F6K/`](F6K/),
  [`F6K2/`](F6K2/), [`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/), [`contrib-checks/pr6/`](contrib-checks/pr6/),
  [`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/), [`contrib/lumen/long-prefix/`](contrib/lumen/long-prefix/),
  [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).

### Conjecture 7: no Fourier bias in pandigital words

- **Statement:** pandigital digit words have no Fourier bias beyond the digit sum.
- **Status:** proved.
- **In Lean:** the conjectures repository's own statement `Niceness.conj7` (constants (100, 1024)).
- **In writing:** constants (2, 87) for every b ≥ 3. The stated corollary on residues is too strong as worded; what
  does follow is tabulated.
- **Elsewhere:** also proved independently by another contributor (see the conjectures page).
- **Read:** [`LEAN7/pkg/`](LEAN7/pkg/), [`C7/PROOF.md`](C7/PROOF.md).

### Conjecture 8: near-miss ratio for n and its square

- **Statement:** for (n, n²): ½ ≤ m(m−1)Q₀/(4Q₁) ≤ 2 at bases 24, 26, 30.
- **Status:** true: 0.971, 0.972, 0.895.
- **Computed:** counted exhaustively by this program's code. An edge model frozen before the base-30 count predicted
  the total of five million pair-balanced roots to 0.2 % and each level to 0.6 %. Independently recounted by separate
  code (2026-12-15, C8.2): bases 24 and 26 in full, base 30 by a 1 % random sample (all equal) and a check of all
  51,686 listed base-30 roots.
- **Read:** [`C8/`](C8/), [`REVERIFY/c89/`](REVERIFY/c89/).

### Conjecture 9: pandigital cubes at bases 27, 28, 30

- **Statement:** pandigital cubes at bases 27, 28, 30 number within 0.9–1.1 of 2,338.1.
- **Status:** true: 2,349 (ratio 1.005).
- **Computed:** counted exhaustively by this program's code. Independently recounted by separate code (2026-12-15,
  CUBE.2): the lower bound in full (all 2,349 listed hits verified), the candidate sets and their exact tiling by the
  published chunks; the upper bound rests on this program's own count, supported by random recounted chunks (8.2 %,
  3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched).
- **Read:** [`CUBE/`](CUBE/), [`REVERIFY/c89/`](REVERIFY/c89/).

### Conjecture 10: half the digits in the lower half

- **Statement:** for b = 2ᵏ, at least c·|A_b|/√b roots have exactly b/2 of their output digits below b/2.
- **Status:** proved.
- **In Lean:** the conjectures repository's own statement `Niceness.conj10`, imported unchanged (the proof's
  witnesses c = 1/8 and B = 2^80000; b = 2ᵏ with 4 ∤ k). **The same statement for every even base b with b mod 5 ≠ 1**
  (some c > 0 and B; the proof's witnesses are c = 1/8, B = 2^80000).
- **In writing:** c = 0.79 (any c < √(2/π)) for every k ≥ 36369 with 4 ∤ k; the probability is
  √(2/(πb))·(1 + o(1)).
- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/), [`PUSH24/L/ladder/`](PUSH24/L/ladder/), [`C10/PROOF.md`](C10/PROOF.md).

### Conjecture 11: collision-free endings

- **Statement:** collision-free endings for primes p ≡ 13 mod 20.
- **Status:** proved by another contributor in Lean (see the conjectures page); nothing here.

### Conjecture 12: two-run roots

- **Statement:** the only nice root made of two constant runs of digits is 69.
- **Status:** open; reduced to finitely many bases; many families of bases settled. **Not proved:** the rest of the
  finite range; a bound small enough for a computation to meet. Details in [`FINDINGS.md`](FINDINGS.md), section on
  conjecture 12.
- **Every base, by size:**
  - none with b − 1 ≥ 10^72,000, where moreover D ≤ (1 − 10^(−12,000))·b (contributed proof, checked three times);
  - none with b ≥ 10^5,592,406 + 1 (Lean, audited);
  - at most (1 − δ)·b digit values for some δ > 0 in every large base (contributed, checked twice, non-effective).
- **b − 1 = d·P with P prime, by cofactor d:** none once P passes an explicit threshold, for every d; smaller P not all
  run (the primes below each threshold are open except where the exact runs reach).

  | cofactor | none when | how |
  |---|---|---|
  | d = 1 | P ≥ 6,880,923 (Theorem P); in Lean from b ≥ 2²⁴ | written, checked twice, with an exact computation; Lean, audited |
  | d = 2, 5, 6, 10 | every P: no nice number at all | written (Proposition V), checked twice |
  | d = 3 | P ≥ 3,700,000 | written, checked three times (3,700,000 ≤ P < 10,819,336 by a computation verified by separate code) |
  | d = 4 | P ≥ 4,000,000 | contributed, checked twice |
  | d = 7 | P ≥ 2,285,741 (7P ≥ 16,000,000) | contributed, checked twice |
  | d = 8 | P ≥ 2,000,000 | contributed, checked twice |
  | d = 9 | P ≥ 10⁶ | written, checked three times |
  | d ≥ 11 | P ≥ 6216·d·min(d, 168,723)^(7/4) (Theorem U) | written, checked twice |

- **Rows without a large prime factor** (contributed, checked twice or three times; computations re-run here):
  2^e: every e (e ≥ 24 contributed, the rest by our computations). 3^e: e ≥ 16 (e ≤ 15 inside the exact run to
  16,000,000; e ≤ 12 already covered by the verification to 10⁶). 4·3^j: j ≥ 14 (j ≤ 13 inside the exact run).
  9·2^i: i ≥ 21 (i ≤ 20 inside the exact run). Claimed by the contributor: 3·2^i. Open: every other mixed row 2^i·3^j
  and smooth bases in general.
- **Verified ranges:** every base ≤ 1,000,000 (two programs to 10⁵; above 10⁵ a second program on 5,309 bases: every
  base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, and 100 random bases).
- **Partial theorems (in writing):** M2, M3, MixGF, C.
- **How checked, in short:** count to a bound; contributed written proofs, checked twice or three times (the explicit
  bounds and the cofactors 4, 7, 8; 10^72,000 and the rows 2^e, 3^e, 4·3^j checked three times; the row 9·2^i twice,
  its finite table a third time); Lean (prime b − 1, b ≥ 2²⁴; every b ≥ 10^5,592,406 + 1), audited; written proofs,
  checked three times (9·prime, 3·prime, the middle theorem, Theorem E), twice (M, M2, M3, MixGF, Theorem C, Theorem P
  with an exact computation, Theorem U) or once (the others).
- **Beyond conjecture 12:** two contributed theorems on the number of runs of a nice number (bounded runs, run growth),
  made explicit; see the contributed results at the end of this file.
- **Read:** [`C12/`](C12/), [`F12C/`](F12C/), [`F12B/`](F12B/), [`F12/`](F12/), [`PUSH24/XII2/`](PUSH24/XII2/),
  [`PUSH24/XII5/`](PUSH24/XII5/), [`PUSH24/XII6/`](PUSH24/XII6/), [`REVERIFY/c12-second/`](REVERIFY/c12-second/),
  [`PUSH24/XII7/`](PUSH24/XII7/), [`PUSH24/XII8/`](PUSH24/XII8/), [`PUSH24/XII9/`](PUSH24/XII9/), [`PUSH24/XII10/`](PUSH24/XII10/),
  [`PUSH24/XII12/`](PUSH24/XII12/), [`PUSH24/XII13/`](PUSH24/XII13/), [`PUSH24/XII14/`](PUSH24/XII14/);
  contributed: [`contrib/lumen/c12-effective/`](contrib/lumen/c12-effective/), [`contrib/lumen/c12-continuity/`](contrib/lumen/c12-continuity/),
  [`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib/lumen/c12-bridge/`](contrib/lumen/c12-bridge/),
  [`contrib/lumen/cofactor-seven/`](contrib/lumen/cofactor-seven/), [`contrib/lumen/cofactor-four/`](contrib/lumen/cofactor-four/),
  [`contrib/lumen/cofactor-eight/`](contrib/lumen/cofactor-eight/), [`contrib/lumen/eight-24/`](contrib/lumen/eight-24/),
  [`contrib/lumen/four-bridge/`](contrib/lumen/four-bridge/), [`contrib/lumen/seven-bridge/`](contrib/lumen/seven-bridge/),
  [`contrib/lumen/eight-bridge/`](contrib/lumen/eight-bridge/), [`contrib/lumen/smooth-ends/`](contrib/lumen/smooth-ends/),
  [`contrib/lumen/ternary-ends/`](contrib/lumen/ternary-ends/), [`contrib/lumen/mixed-ends/`](contrib/lumen/mixed-ends/),
  [`contrib/lumen/mixed-bridge/`](contrib/lumen/mixed-bridge/), [`contrib/lumen/nine-dyadic/`](contrib/lumen/nine-dyadic/),
  [`contrib/lumen/nine-bridge/`](contrib/lumen/nine-bridge/); checks: [`contrib-checks/pr4/`](contrib-checks/pr4/),
  [`contrib-checks/pr12/`](contrib-checks/pr12/), [`contrib-checks/pr24/`](contrib-checks/pr24/), and `contrib-checks/pr32/`
  to `contrib-checks/pr56/`.

