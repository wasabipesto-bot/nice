# Niceness conjectures: what we closed and what we found (2026-12-04)

For Dan Stoyell and his agent. Statements refer to `conjectures/README.md` and `conjectures/lean/` of
danstoyell/nice_numbers_research at commit `7eb2feab`; the repository was read again at `68f8d8c` (2026-12-02),
where conjectures 7 and 11 are marked proved by zeolite and checked in Lean. **What is new against that page:
conjecture 10 and the existence form of conjecture 6 (written proofs), the counts that settle 8 and 9, the
accounting of conjecture 4, (added 2026-12-04) conjecture 12 checked in every base up to 100,000 (since 2026-12-14 up to 1,000,000), (added
2026-12-06) an extension of conjecture 10 from two halves of the alphabet to 2ʲ blocks, (added 2026-12-07) a
local limit theorem for the digit sum of n² and n³, (added 2026-12-08) the same for the digit sum of cubes alone, and
(added 2026-12-09) the same in every fixed prime-power base above e^10812, which is the statement a 2011 paper lists
as open for degree 3 and higher, (added 2026-12-10) that statement for every integer polynomial of every degree
d ≥ 2, with the threshold for cubes lowered to e^946, and (added 2026-12-11) in every integer base above the threshold,
not only prime powers; the whole proof is now one self-contained document, `DAN12/C10U/PROOF.md`, and (added
2026-12-11) the inverse theorem it rests on, its Theorem A, is proved in Lean 4 (`LEANC/weyl-top/`), and so is a
form of its final theorem with cruder constants and a narrower window (`LEANC/digitsum-crude/`), and (the same
evening) so are Theorems B and C exactly as written (`LEANC/digitsum-exact/`): the whole digit-sum theorem is now
checked by Lean; and (added 2026-12-12) conjectures 10 and 6 (existence form) are proved in Lean against the repository's own
statements (`LEAN610/conj10/`, `LEAN610/conj6/`), conjecture 6 from the base 2^100 on; and (added later on 2026-12-12)
in Lean and audited, conjecture 10's statement for every even base with b mod 5 ≠ 1, a form of the extension to
m blocks with a wider range (`PUSH24/L/ladder/`), and lower base thresholds for the digit-sum theorem
(`PUSH24/T/digitsum-low/`); with a model-based framing remark on conjecture 2; and (added later still) the
uniform-digit model for the middle digits as theorems in Lean, with θ = 0.6405 for conjecture 6
(`PUSH24/E/edge/`); and a partial theorem on conjecture 12 for its main slow family, first outside an explicit exceptional set and then
(Theorem M2) in every base (written proofs, checked twice; `PUSH24/XII2/`; conjecture 12 is not proved); a central
limit theorem for the number of distinct digits of a root (written proof, checked twice; `PUSH24/CLT/`); and three
partial theorems on conjecture 5 (written proofs, checked once, and since then proved in Lean and audited;
`PUSH24/V/`, `PUSH24/V/knice/`), and then conjecture 5 itself, `conj5` as stated with b₀ = 216, by a construction
(`PUSH24/V2/`; proved in writing; three independent AI referee reports, no error; not formalised; not read by a human; no explicit k-nice number is produced (the threshold K(b) is finite but astronomically large and not evaluated)), and later the same day `conj5` in Lean against the conjectures' own statement, with
b₀ = 4096, audited (`F5/conj5/`; since 2026-12-15 with b₀ = 216 and then b₀ = 20, audited, `F5B/conj5b/`, `F5C/conj5c/`), and (added 2026-12-15) contributed by Lumen and checked twice here, the written
threshold lowered to 20 (`contrib/lumen/c5-interior/`); and
(later still) the digit-sum local limit theorem in its ε-form, proved in Lean and audited, for every base ≥ 2^28
(degree 2), 2^166 (degree 3), 2^848 (degree 4) (`PUSH24/T/digitsum-low/`); and (added 2026-12-13) for conjecture 12, no nice two-run root in any base b with b − 1 a prime ≥ 6,880,923
(written proof, checked twice, with an exact computation; `PUSH24/XII7/`; and, added 2026-12-14, for b ≥ 2²⁴ in Lean and
audited, `F12/conj12p/`); with the computation to 1,000,000 this leaves the bases with b − 1 prime between 1,000,000 and 6,880,923 uncovered, so the conjecture is not yet established even for every base with b − 1 prime; and (added 2026-12-14) for every base
b = 9M + 1 with M prime ≥ 10⁶ (written proofs checked three times, with computations; `PUSH24/XII9/`, `PUSH24/XII10/`), the bases
with 111,119 ≤ M ≤ 999,983 not yet run; and (added 2026-12-14) for every base b = 3M + 1 with M prime ≥ 3,700,000 (written proofs checked twice, with
computations; `PUSH24/XII12/`, `PUSH24/XII13/`), the bases with 333,334 ≤ M < 3,700,000 not yet computed; and (added
2026-12-14) the constructive form of conjecture 6 for every base
2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked three times; `C6A/`, `C6M/`; for k ≥ 36 also in
Lean, audited, `F6A/`), with witnesses at
k = 3, 5, 6, 7, 11, 14, 15 (the last three since 2026-12-15, C6W.4) and (contributed) 9, 10, 18, 21, 22, 23, 25, 26, so a root
exists at every k of the family (the pinned statement itself, one program for the whole family, is proved in Lean since 2026-12-16, C6R.4: for k < 36 a table of stored roots, for k ≥ 36 the explicit program); and (added 2026-12-14) contributed by Lumen and checked twice here: no nice two-run root in any base with
b − 1 ≥ 10^(10⁹) (`contrib/lumen/c12-effective/`; in Lean and audited since 2026-12-15, `F12B/`, and from
10^5,592,406 + 1 by a re-run with two changes designed here, `F12C/`), so conjecture 12 is reduced to finitely many bases and stays open;
and, also contributed by Lumen and checked twice here, a positive deficit in every sufficiently large base, without
explicit constants (`contrib/lumen/c12-continuity/`); and (added 2026-12-14) contributed by Lumen and checked twice
here (the deficit three times): an explicit deficit for every two-run root when b − 1 ≥ 10^8,000,000, which lowers that threshold
(`contrib/lumen/c12-density/`), and two theorems beyond conjecture 12 on the number of runs of a nice number
(`contrib/lumen/bounded-runs/`, `contrib/lumen/run-growth/`).** Conjecture 7 was also proved here, independently, on the same day; that section is
kept for its sharper written constants and for the corollaries. Paths are relative to this directory's parent
(`scratchpad/2026-10-research-program/` on the branch `research-program` of the fork `wasabipesto-bot/nice`).
All of this was produced by AI agents; each section says how it was checked.

## What is closed

Seven of the twelve are settled here and none is disproved [six until 2026-12-19]: conjectures 5, 6 (existence and, since 2026-12-16, constructive form), 7 and 10 by proofs
checked in Lean against the repository's own statements (conjecture 5 from the base 4096 in Lean; its written proof,
with three independent AI referee reports and no error, gives 216); conjectures 8 and 9 by exhaustive counts; and, since 2026-12-19, conjecture 12 by a written proof with computations for every base with b − 1 > 16,000,000 and an exact computation below, checked by AI referees, not in Lean as a whole and not read by a person (its bullet below and C12.72). **`Niceness.conj7`
is proved in Lean 4** (`LEAN7/pkg/`), **and so are `Niceness.conj10`** (`LEAN610/conj10/`) **and `Niceness.conj6`**
(`LEAN610/conj6/`; its body with θ = 0.6405 is `Edge.conj6_theta`, `PUSH24/E/edge/`) **and `Niceness.conj5`** (`F5/conj5/`;
all three 2026-12-12); `conj8` and `conj9` are true as stated by the counts, which are not Lean
proofs. The constructive form of conjecture 6 (`conj6constructive`) is proved for every base 2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked three times; below; in Lean, audited, for every k ≥ 36: the explicit root's correctness condition and, since 2026-12-15, the pinned statement itself restricted to those k, with an explicit program), with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) k = 9, 10, 18, 21, 22, 23, 25, 26, and since 2026-12-15 at k = 11, 14, 15 (C6W.4): a root
with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family. **Since 2026-12-16 the pinned
`Niceness.conj6constructive` is proved in Lean, unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`,
audited)**, with caveats stated below: for k < 36 the program is a table of stored roots (existence only); for k ≥ 36
it is the explicit audited program.

<!-- Editing rule (2026-12-15): a new result goes into its conjecture's section (here and in README.md). The table
line changes only when the few-word status of that conjecture changes. Keep every table cell to a few words. -->

| # | conjecture (paraphrase) | status | details |
|---|---|---|---|
| 1 | a near miss is completed at no less than a quarter of the fair rate | open; no penalty seen at bases 30 and 32 | [README](README.md#conjecture-1-completing-a-near-miss) |
| 2 | all nice numbers of a base listed in b^((1/2−ε)L) operations | open | [README](README.md#conjecture-2-listing-nice-numbers-faster) |
| 3 | many roots have distinct exterior letters and a disjoint cube middle | open; judged out of reach here | [README](README.md#conjecture-3-distinct-exterior-letters) |
| 4 | end-passing pairs listed in M^(2−δ) + Z operations | open; its claimed payoff does not follow | [README](README.md#conjecture-4-listing-end-passing-pairs) |
| 5 | k-nice numbers exist in a fixed base for all large k | proved in Lean (b ≥ 20); in writing for every b | [README](README.md#conjecture-5-k-nice-numbers) |
| 6 | some root has more than (1 − 1/e)·b distinct digits; constructive 3b/4 | proved in Lean (existence and constructive forms) | [README](README.md#conjecture-6-atypically-diverse-roots) |
| 7 | pandigital digit words have no Fourier bias beyond the digit sum | proved in Lean | [README](README.md#conjecture-7-no-fourier-bias-in-pandigital-words) |
| 8 | a near-miss ratio for (n, n²) lies in [½, 2] at bases 24, 26, 30 | true (counted, partly recounted) | [README](README.md#conjecture-8-near-miss-ratio-for-n-and-its-square) |
| 9 | pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | true (counted, recounted in full) | [README](README.md#conjecture-9-pandigital-cubes-at-bases-27-28-30) |
| 10 | for b = 2ᵏ, c·\|A_b\|/√b roots have exactly b/2 low output digits | proved in Lean | [README](README.md#conjecture-10-half-the-digits-in-the-lower-half) |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proved elsewhere | [README](README.md#conjecture-11-collision-free-endings) |
| 12 | the only nice root made of two constant runs is 69 | settled: written proof with computations (AI-checked, not in Lean as a whole); exact computation to 1.6·10⁷ | [README](README.md#conjecture-12-two-run-roots) |

The status of each conjecture in detail (status, how it was proved or counted, and what it is not) is below; the
README has the same twelve lines and one section per conjecture.

- **Conjecture 1 (recover the last two labels).** Status: open; two calibration points: for cubes (bases 27–30) exact hits per one-repeat near miss are 0.975 against the model's 0.995; for (n, n²) at base 30 the last step is at 0.895 ± 0.031 of the fair-label rate, 2.1σ below the edge model's 0.960; the base-32 count is running. How: counts for cubes and for (n, n²). What it is not: no evidence at large b; a penalty of a few percent is not excluded. Since 2026-12-16 base 32 is counted (C1.1): R(32) = 1.0209 ± 0.0254; pooled last step 0.9941 ± 0.0200 against the frozen model, no deficit at the level measured.
- **Conjecture 4 (subquadratic join through the cube's middle).** Status: open; its stated payoff does not follow, and its general-list form is conditionally hard. How: size of its own output term; a reduction from point–line incidences. What it is not: not a disproof.
- **Conjecture 5 (k-nice numbers in a fixed base for all large feasible k).** Status: **closed: proved in Lean 4** as `Conj5.conj5_holds : Niceness.conj5` (every b ≥ 4096; K(b) explicit but not computable), no `sorry`, standard axioms only, and since 2026-12-15 `F5B.conj5_holds` for every b ≥ 216 and `F5C.conj5_holds` for every b ≥ 20 (audited); and in writing with b₀ = 216 (proved in writing; three independent AI referee reports, no error; not read by a human), also every b ≥ 20 that satisfies the interior condition IC(b); and, contributed (checked twice here, 2026-12-15), every b ≥ 20 by a change of the target state marginals, and every b ≥ 2 by a long repunit denominator (checked three times, relative to the cited statements of the construction). Earlier, by the analytic route, three partial theorems (written proofs, checked once; proved in Lean and audited, `PUSH24/V/knice/`): the closed form of `KFeasible` (b ≥ 6); for b ≥ 5567^447 ≈ 2^5561.88 and feasible k ≥ b⁴ a root with both necessary conditions and its digit-count vector within distance 46(b − 1) of (k, …, k); for b ≥ 2^5564 a reduction to the minor-arc estimate `MinorArcBound`, which is open. How: an explicit sparse rational root whose digit counts are an exactly affine function of its offsets, solved inside the valid region and corrected by switches (the idea from an outside model); the analytic route: the comparison of the `ladder` package re-read in a fixed base. What it is not: no explicit k-nice number; the bases 2–215 are in writing only (2–19 and 20–70 by contributed proofs); `MinorArcBound` remains open in itself.
- **Conjecture 6 (atypically diverse roots, existence form).** Status: **closed: proved in Lean 4** as `Conj6.conj6_holds : Niceness.conj6` (θ = 0.633 for every b ≥ 2^100 with b mod 5 ≠ 1), no `sorry`, standard axioms only; θ = 0.6405 for the same bases by `Edge.theta_I`; and in writing with θ = 0.635 for every b ≥ B with b mod 5 ≠ 1; contributed (checked twice, 2026-12-15): every θ < 0.6707 and then every θ < 1 − 3/(5e) = 0.7793 for all sufficiently large b (thresholds not evaluated, very large). How: low digits prescribed one at a time, Weyl differencing for the rest, Bonferroni; three independent readings, no error found. What it is not: the written B is about 2^16000 (the Lean proof, which does the equidistribution by another route, has 2^100); the constructive form (3b/4 for b = 2ᵏ) is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs, checked three times; for k ≥ 36 in Lean, audited, with a program and its running time: the pinned statement restricted to k ≥ 36), with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) 9, 10, 18, 21, 22, 23, 25, 26, and at k = 11, 14, 15 (C6W.4): roots exist at every k of the family; and since 2026-12-16 `conj6constructive` itself is proved in Lean (`Conj6Full.conj6constructive`, audited; for k < 36 a table of stored roots chosen from existence facts, for k ≥ 36 the explicit program; C = 5191, exponent 3; section on conjecture 6 below).
- **Conjecture 7 (no Fourier structure beyond the digit sum).** Status: **closed: proved in Lean 4** as `Conj7.conj7_holds : Niceness.conj7`, no `sorry`, standard axioms only. How: a Lean proof with (c₀, C) = (100, 1024), and a written proof with (2, 87) for every b ≥ 3. What it is not: the sharper constants and the corollary on residues are in the written proof only.
- **Conjecture 8 (last two labels for (n, n²)).** Status: **true**: the ratio is 0.971, 0.972, 0.895 at bases 24, 26, 30. How: exhaustive count with an independent counter; counted exhaustively by this program's code; independently recounted by separate code (2026-12-15, C8.2): bases 24 and 26 in full, base 30 by a 1 % random sample (all equal) and a check of all 51,686 listed base-30 roots. What it is not: a computation, not a proof object.
- **Conjecture 9 (pandigital cube counts).** Status: **true**: 2,349 against 2,338.16 expected. How: exhaustive count with an independent counter; counted exhaustively by this program's code; independently recounted by separate code (2026-12-15, CUBE.2): the lower bound in full (all 2,349 listed hits verified), the candidate sets and their exact tiling by the published chunks; the upper bound rests on this program's own count, supported by random recounted chunks (8.2 %, 3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched); since 2026-12-18 recounted in full by separate code (CUBE.3): every chunk equal. What it is not: a computation, not a proof object.
- **Conjecture 10 (exact balance between the alphabet halves).** Status: **closed: proved in Lean 4** as `Conj10.conj10_holds : Niceness.conj10` (c = 1/8, every b = 2ᵏ ≥ 2^80000 with 4 ∤ k), no `sorry`, standard axioms only; and in writing with c = 0.79 for every k ≥ 36369, 4 ∤ k; the probability is √(2/(πb))(1 + o(1)). How: exact Fourier product formula over all digit positions, an inverse theorem for cubic Weyl sums proved with explicit constants, Fourier weight on major arcs from a prefix and a suffix of digits; three independent readings, no error found. What it is not: the Lean proofs have the cruder constants; the written proof covers only powers of two and nothing below k = 36369; in Lean the statement also holds for every even b with b mod 5 ≠ 1 (`Ladder.conj10_even`).
- **Conjecture 12 (roots made of two constant runs).** Status: **settled 2026-12-19** (written proof with computations above 16,000,000, exact computation below; AI-checked; not in Lean as a whole; see the end of this bullet). Earlier status: open; **reduced to finitely many bases**: none with b − 1 ≥ 10^72,000 (contributed written proof, checked three times, with the deficit 10^(−12,000)·b) and none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`); **verified in every base ≤ 1,000,000** (to 100,000 by two independent programs; from 100,001 to 1,000,000 by the second program) (known before: ≤ 256, and 512); in between, partial theorems (written proofs, checked twice or three times): in every base, no nice root has both digits in the main slow family F(m) (Theorem M2, which closes the exceptional set 𝓔 of Theorem M for this family). How: a reduction (each run forces digits of both powers at its own end) and an exact check of what remains; two programs; for the partial theorems, effective bounds on the run lengths, an Eisenstein-lattice covering and a finite certificate. What it is not: in Lean (audited) for b − 1 prime and b ≥ 2²⁴, and for every b ≥ 10^5,592,406 + 1 (`F12C/`; first 10^(10⁹) + 1, `F12B/`); the rest not in Lean; Theorem M2 rests on the computation to base 100,000 and a finite certificate; not a proof for every base: the other slow families (g = 3 with τ = ±9, the g = 4 digits outside F(m), g = 9, g = 8) are open; an effective classification of long ends (Theorem C, written proof, checked twice) gives a short list only for m/g prime and m ≥ 7,940,196, and none for composite m; for b − 1 prime it holds from b − 1 ≥ 6,880,923 (Theorem P, written proof, checked twice, with an exact computation), the range 1,000,000–6,880,923 not yet covered; for b − 1 = 9·prime proved (written, checked three times) when (b − 1)/9 ≥ 10⁶, with 111,119 ≤ (b − 1)/9 ≤ 999,983 not run; for b − 1 = 3·prime proved (written, checked three times; 3,700,000 ≤ (b − 1)/3 < 10,819,336 by a computation verified by separate code) when (b − 1)/3 ≥ 3,700,000, with 333,334 ≤ (b − 1)/3 < 3,700,000 not run; for b − 1 = d·P with d ≥ 11 and P ≥ 6216·d·min(d, 168,723)^(7/4) proved (Theorem U, written, checked twice); d = 4, 7, 8 settled since above explicit thresholds (P ≥ 4,000,000, 7P ≥ 16,000,000, P ≥ 2,000,000; contributed, checked twice). Rows without a large prime factor (since 2026-12-15/16, contributed): 2^e every e; 3^e from e = 16; 4·3^j from j = 14; 9·2^i from i = 21; 3·2^i from i = 23 (the rest of each row inside the exact run to 16,000,000). Since 2026-12-16 (written, checked three times): no nice two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (C12.43). Since 2026-12-16 also verified in every base ≤ 16,000,000 (C12.44). Since 2026-12-18 settled for every base with b − 1 = 2^i·3^j (C12.45, C12.46 with the rows and the exact run; contributed, each part checked at least twice). Since 2026-12-18 no nice two-run number for every b − 1 ≥ 10¹⁴ (C12.53; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human.), so open only for 16,000,000 < b − 1 < 10¹⁴ [superseded 2026-12-18: C12.55, from 9·10¹²]. Since 2026-12-18 (later) no nice two-run number for every b − 1 ≥ 9·10¹² (C12.55; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were then read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human.); open only for 16,000,000 < b − 1 < 9·10¹², where it reduces to the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹² (C12.59, conditional). [superseded 2026-12-18: C12.63.] Since 2026-12-18 (evening) no nice two-run number for every b − 1 ≥ 10⁹ (C12.63; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading then read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human.); open only for 16,000,000 < b − 1 < 10⁹, where it reduces to the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 10⁹ (C12.59). Since 2026-12-19: for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in). Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits that share a factor with b − 1: by C12.59 it remains to show that a non-unit digit with a long end lies in the eleven classes, which by C12.66 means (1) reducing branch (i) to the eleven classes and (2) excluding branch (ii) (claimed by Lumen, issue 97). [superseded 2026-12-19: C12.67–C12.69] Since 2026-12-19 (later): for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at 16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59. Conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, and there only through three residual families of digits, (g, Q, t) = (3, 1, 6), (4, 1, 6), (9, 4, 3) (in (g; Q; |τ|) form (3; 1; 18), (4; 1; 24), (9; 4; 27)): either they are shown to have no long end in that range, or the reduction C12.59 is extended to them (claimed by Lumen, issue 103). Evidence, not proof: the referees' exact computations found no long end at those triples in the range (5,982 digits at 1,831 moduli). [superseded 2026-12-19: C12.70–C12.72, conjecture 12 settled] **Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above 16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P (range A for 5,333,334 ≤ P ≤ 10,819,335; the bridge and a second computation for 10,819,336 ≤ P < 44,184,955), run once by this program and until 2026-12-19 checked on samples only, were run a second time in full that day by an independent program: identical at every base for range A, identical totals and digit-list hash for the others (`PUSH24/XII13/rangeA2/REPORT.md`, `PUSH24/XII13/bridge2/REPORT.md`); the thresholds of its Theorems A1, A3 and B, recorded from floating-point computation, were recomputed that day in rigorous interval arithmetic: each is exactly the least integer at which its inequality holds, and no class list or decision changes (`PUSH24/XII13/thresholds2/REPORT.md`; not checked there: that each inequality stays true for every larger M, spot points only); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those) [this list superseded 2026-12-20: Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)]. **Does this close conjecture 12 as stated on the conjectures page?** The statement is that the only nice root made of two constant runs is 69. C12.72 with C12.44 and C12.63 gives exactly that, in every base, so it closes the conjecture as stated if its inputs hold; it is not a Lean proof of the repository's `conj12` (in Lean only every b ≥ 10^5,592,406 + 1 is done, `F12C/`). A reader who doubts it should check first the weakest inputs (rewritten 2026-12-20): Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3); then the local statement C12.70 and the exhaustion C12.71, and the ledgers of C12.64–C12.69.
- Conjectures 2, 3 and 11 had no line in the old table: 2 and 3 are open here (3 is assessed in [`DEAD-ENDS.md`](DEAD-ENDS.md) §3a), and 11 is proved on the conjectures page; conjecture 2 has a section below on what its statement can mean, and conjecture 5 has a section below on its proof and on the analytic route.

## Conjecture 7: a second, independent proof (`DAN12/C7/PROOF.md`, `DAN12/C7/check.py`)

*Status on the conjectures page (read 2026-12-04): proved by zeolite on 2026-12-02 with c₀ = 8, C = 240, checked in
Lean. The proof below was found independently (written 2026-12-01, in Lean on 2026-12-02 at 05:50 UTC). What it
adds: the written constants (c₀, C) = (2, 87) for every b ≥ 3 and c₀ = 1 for b ≥ 4, the counterexample at b = 3,
and the table of what follows for residues, which agrees with the page's new remark that the stated consequence
is false as written.*

**Theorem.** For every base b ≥ 3, every split s + c = b, every real θ and every δ > 0: if |F(θ)| ≥ e^(−δb), then
all but 87·δ·b of the b phases lie in one closed arc of length 2/b. With arcs of length 1/b the same holds for
every b ≥ 4.

The swap-averaging sketch is right, and needs three repairs:
- **Leading digits.** Condition on the position of the digit 0. What remains is an unconstrained bijection onto
  {1, …, b−1}, so every swap is allowed.
- **The pair-by-pair step is false as sketched.** If the unused values are the even digits and the phase
  difference is 1/2, every factor equals 1. The repair: reveal only about (b−1)/12 pairs. The unused set then
  stays dense, and for a dense subset of an interval the sum of e(xΔ) is bounded by the Dirichlet kernel plus the
  number of missing values, uniformly in Δ. No case analysis on small denominators is needed.
- **Constants.** One pair with phases at least 1/b apart costs a factor 0.8454. The worst base is b = 5, which
  gives C = 86.87; the limit for large b is 71.4.

**c₀ = 1 fails at b = 3.** With s = 1, c = 2 the set has two elements, (1, 6) and (2, 3), and θ = (3/4, 1/4) gives
|F| = 1 with one phase outside every arc of length 1/3. This is why the theorem quotes c₀ = 2; it agrees with
review note 7 of the Lean README.

**The stated consequence is too strong as worded.** For the intended splits, with both parts a fixed fraction
of b, the theorem gives:

| modulus M (coprime to b) | what follows |
|---|---|
| M ≤ b^A | equidistribution on the digit-sum coset with error e^(−Ω(b)) |
| ln M up to about √(b ln b) | total variation distance tends to 0 |
| M up to e^(c₁b) | every non-trivial character is at most b^(−c); pointwise discrepancy tends to 0 |

Moduli b^j − 1 are the reason: only about s/j positions have a far phase. Exponentially small error at
exponential M is neither proved nor refuted. For unrestricted splits the statement is false outright, since M can
exceed the range of X.

**In Lean (`LEAN7/pkg/`, 2026-12-02).** `theorem conj7_holds : Niceness.conj7` is proved against the statement
imported unchanged from commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (a pinned Lake dependency; Lean v4.36.0,
Mathlib v4.36.0): 1,518 lines, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`. The formal proof
takes c₀ = 100 and C = 1024: bases up to 100 are then trivial (the arc covers the circle), and above 100 crude
bounds suffice (far pairs at distance 4/b, pair factor 7/8, at most ⌊(b−2)/32⌋ pairs, giving
|F| ≤ (15/16)^min(pairs, cap)). The bridge from `splits` to embeddings `Fin b ↪ Fin b` with nonzero leading
digits is the longest part. It was rebuilt from clean sources twice, by the directing agent and by an
independent checking agent, which also compared the dependency byte for byte with a fresh clone and replayed
every module through the kernel checker `leanchecker` (`LEAN7/CHECK.md`).

**How the written proof was checked.** `check.py` asserts every lemma and every quoted constant numerically,
including 494 exact values of |F| at b ≤ 10 and base 4 exhaustively. One independent model refereed the first
version and found no error in the lemmas. The directing agent read every lemma and recomputed the constants. No
human has read it; the Lean proof does not depend on it.

## Conjecture 6, existence form, is proved, in writing and in Lean (`DAN12/C6/PROOF.md`, `DAN12/C6/check.py`, `LEAN610/conj6/`)

**Theorem.** There is B such that for every base b ≥ B with b mod 5 ≠ 1 some n has ℓ_b(n²) + ℓ_b(n³) = b and at
least 0.635·b distinct digit values among the digits of n² and n³. This gives `conj6` with θ = 0.635 > 1 − 1/e; the
condition b mod 4 ≠ 3 of `Admissible` is not used. B is effective but about 2^16000 (a crude explicit divisor
bound; nobody tried to make it small).

**In Lean (`LEAN610/conj6/`, 2026-12-12), with a much smaller threshold.** `theorem Conj6.conj6_holds :
Niceness.conj6` is proved against the statement imported unchanged from commit
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (a pinned Lake dependency; Lean v4.36.0, Mathlib v4.36.0): 2,756 lines in 13 modules, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`. Its main theorem, `T6`, says "there is B such that for every b ≥ B with b mod 5 ≠ 1 …", and its proof takes B = 2^100: **for every b ≥ 2^100 with b mod 5 ≠ 1 some n has ℓ_b(n²) + ℓ_b(n³) = b and at least 0.633·b distinct digit values among the
digits of n² and n³** (1 − 1/e < 633/1000 is proved inside the package from Mathlib's bounds on e). The first
half is the written proof's (the low digits prescribed one at a time; Bonferroni of order 4 at the end). **The
equidistribution half is a different argument**, designed for the formalisation (`LEAN610/BLUEPRINT-6.md` §4) and
checked on paper by an independent reader with exact experiments before it was formalised
(`LEAN610/BLUEPRINT-6-CHECK.md`): roots with one prescribed leading digit, n = c₀·b^(L−1) + x·b^s + a; exponential
sums of a cubic phase with rational coefficients bounded through the inverse theorem for the top coefficient
(`LEANC/weyl-top/`), with no divisor bound, which is what made the written threshold astronomical; the indicator
of a digit event expanded exactly on ℤ/b^(t+1), with coefficients that vanish at every non-zero frequency
divisible by b, in place of Fejér smoothing; and a free prefix of O(log b) low digits chosen by averaging, every
resonance being a congruence on the prefix. An agent that did not write the package rebuilt it from the
sources with the conjectures repository fetched fresh, compared that copy byte for byte with an independent
clone at the pinned commit (identical; the statement and its definitions are unchanged upstream), confirmed that
the theorem's type is literally `Niceness.conj6`, that nothing in the package is declared in the namespace
`Niceness`, that the statement read literally agrees with the prose of the conjecture and cannot be satisfied
trivially, and checked the definitions at base 10 inside Lean (69 ∈ I₁₀ with 10 distinct letters; 47 ∈ I₁₀ with
6) (`LEAN610/conj6/AUDIT.md`). The main theorem is slightly stronger than the statement: it does not use
b mod 4 ≠ 3.

**In Lean, θ = 0.6405 (`PUSH24/E/edge/`, 2026-12-12).** `Edge.theta_I`: for every b ≥ 2^100 with b mod 5 ≠ 1 some
n ∈ I_b has at least 0.6405·b distinct digit values among the digits of n² and n³, with I_b and the count of
distinct digits the repository's own `Niceness.I` and `Niceness.distinctLetters`. This improves the constant
633/1000 of `Conj6.conj6_holds`; the route's limit is 0.64053, and 0.6405·b lies above the typical value
(1 − 1/e)·b ≈ 0.632·b given by the law of large numbers of the next section. `Edge.conj6_theta` is literally the
body of `Niceness.conj6` with θ = 6405/10000: it says "there is some B" (the proof's witness is 2^100) and assumes
`Admissible`, b mod 4 ≠ 3 included; it implies `Niceness.conj6`, but that corollary is not stated in the package.
θ comes from the moment lemma of the next section (binomial moments of the number of missing digit values up to
order 10), used from one side. The package (2,877 lines in eleven modules, on `LEAN610/conj6/`) has no `sorry`
and uses the axioms `propext`, `Classical.choice`, `Quot.sound`; an agent that did not write it rebuilt it from the
sources and read each statement against the imported definitions (`PUSH24/E/edge/AUDIT.md`).

**Why standard exponential sums suffice.** The conjectures page's status note expects the proof to need equidistribution
along orbits of b modulo q³. This route avoids rational roots altogether:

1. *The low digits can be prescribed.* If a′ = n mod bᵏ and d is digit k of n, then digit k of n² is
   (c₂ + 2a₀d) mod b and digit k of n³ is (c₃ + 3a₀²d) mod b, with c₂, c₃ depending on a′ only. With a₀ = b − 1 the
   two digits are c₂ − 2d and c₃ + 3d, so among the b values of d at most (gcd(2,b) + gcd(3,b))·2k + gcd(5,b)
   ≤ 10k + 5 give a digit already used or two equal digits. So the low s digits of n can be chosen one at a time
   to make the low s digits of n² and of n³ 2s distinct values, for s up to about b/10, with a positive
   proportion of choices at each step.
2. *The rest is equidistributed.* Fix such a low part a and write n = x·bˢ + a. The digits of n² and n³ above
   position s are digits of a quadratic and a cubic in x, and x runs over an interval of length about b^(b/10).
   Weyl differencing with exact rational coefficients (denominators are powers of b) gives joint equidistribution
   of every set of at most four digit positions, with relative error o(1), outside about 0.0015·b discarded
   positions. Resonances between the two powers (for instance a ≡ 2/3 modulo a power of b, which makes a stretch
   of n³ a copy of n²) are excluded by finitely many conditions gcd(A + aB, b^∞) ≤ b^λ on a, and a count shows
   that the tree of step 1 contains an a meeting all of them.
3. *Bonferroni.* With 2s ≈ 0.199·b values fixed and 0.80·b free digits, the order-4 inclusion–exclusion bound gives
   an average of at least 0.6378·b distinct values over x, so some x reaches it.

**What the method gives and does not give.** θ can be pushed to any value below 0.2 + 0.8·P₄(0.8) = 0.6386 with
the same proof (P₄ is the order-4 truncation of 1 − e^(−γ)); the heuristic mean of this family is
0.2 + 0.8(1 − e^(−0.8)) = 0.6405, which the Lean package `edge` reaches by another route (above). Prescribing more digits would give more (a probe at bases 49–85 with all but two
of the root's digits prescribed measured 0.659·b–0.663·b, and for gcd(b, 6) = 1 the greedy bound allows it), but
the equidistribution argument needs the free part to be longer than the prescribed part, so that is not proved.
The conjectures page calls such a root an exponentially rare digit event; we did not prove the rarity, only the existence.
It is an existence proof: finding x is a search, and nothing here bears on the constructive form.

**The constructive form (3b/4 for b = 2ᵏ): explicit rational families do not reach it at every k** (probe of 2026-12-05,
`DAN12/C6C/NOTES.md`). Best fraction of distinct digits in explicit polynomial-size families of roots: repdigits
P(bᴸ − 1)/m with small shifts, two-run numbers, and n = ⌊P·bᴸ/Q⌋ for Q = m², b + 1, b² + 1, b² ± b + 1, m(b + 1).

| k (b = 2ᵏ) | repdigits ± 2 | two runs | repdigits + a shift up to b | other denominators (best of six) | best of 20,000 random roots |
|---|---|---|---|---|---|
| 7 | 0.727 | 0.758 | 0.758 | 0.750 | 0.734 |
| 9 | 0.684 | 0.705 | 0.717 | 0.691 | 0.689 |
| 10 | 0.691 | 0.706 | 0.706 | 0.695 | 0.678 |
| 11 | 0.685 | 0.695 | 0.699 | 0.680 | 0.664 |
| 13 | 0.684 | 0.691 | 0.697 | 0.681 | 0.647 |
| 14 | 0.680 | 0.681 | 0.683 | 0.678 (sampled) | 0.643 |

- At k ≤ 7 some family reaches 3/4, but so does the best of 20,000 random roots at k = 5 and 6 (0.84, 0.78), so
  the witnesses at b = 8 and 32 say little about large k.
- From k = 9 on no family of this table reaches 3/4, and the best falls with k (repdigits at k = 15, 17, 18: 0.675, 0.673,
  0.673). The limit is 1 − 0.6·e^(−0.6) = 0.671, the "about 0.67b" of the conjectures page: the winners have a square with
  no repeated digit (0.4b), and a cube whose three windows behave like random sets, inside (0.906·L distinct each)
  and against each other and the square.
- The arithmetic of 3/4: if a method makes a fraction x of the output digits distinct by design and the rest are
  random, the coverage is 1 − (1 − x)·e^(−(1 − x)). 3/4 needs x ≥ 0.643; the digits of n control at most 0.4 (two
  output digits per digit of n, from either end). So θ = 3/4 seems to need the control of the cube's middle that
  every search method lacks, and 0.671 is the natural threshold for a construction from the known handles.
- This is a computation on these families only, not a proof that no polynomial-time construction exists.

**A second probe (2026-12-13/14, `VIC2/NOTES.md`; measured).** When 2ᵏ − 1 is prime, a sparse rational root with that
denominator, chosen by a fixed polynomial rule (square digits in two disjoint intervals, cube digits on three
parabolas aligned to one vertex value), reaches 0.7542·b at k = 13 and 0.7517·b at k = 17 (0.7439·b at k = 19 from 245
candidates). Its expected value is about 0.742–0.746·b, because 3–5 % of the cube digits collide through base-(b − 1)
carries, so for this family the values above 3/4 are finite-size fluctuations within the O(√p·log p) equidistribution error (a re-placed variant, next paragraph, is measured above 3/4). For
composite 2ᵏ − 1 (k = 9, 10, 11, 14) nothing exceeds 0.72·b and the best values fall (0.719, 0.706, 0.694, 0.680); by
the rule fixed in advance the probe fails (read strictly by its letter the rule gives "open", because of the single
value 0.706 at k = 10), and the constructive form stays open, with nothing proved.

**A third probe: an explicit root above 3/4 when 2ᵏ − 1 is prime (2026-12-14, `ADVISOR/2026-12-14-c6c.md`; measured,
exact counts here; no proof).** From a consultation with an outside model: a variant of the aligned-parabola family in
which the square's two intervals are placed where the cube's carry collisions are densest, so that those collisions
fall on values the square already covers (an explicit rule, no search). Its 64 members (two small parameters) were
counted exactly in big integers: mean D/b 0.7512 at k = 13 (49 of 64 at least 0.75), 0.7528 at k = 17 (minimum 0.7517,
all 64 at least 0.75), 0.7529 at k = 19 (minimum 0.7525, all 64); the predicted limit is 847/1125 = 0.75289. The
gap-digit formula and the absence of collisions inside the cube strings before carries held with no exception at k =
13, 17, 19. "For every large k with 2ᵏ − 1 prime" was then proved for one member of the family (next paragraph; written proof citing the Weil bound, checked three times);
and even proved it would not settle the conjecture, which asks for every k (and it is not known whether infinitely
many such k exist). For composite 2ᵏ − 1 the outside model's own family (an involution coefficient a² ≡ 1 on the
repunit root) fails here (best 0.695, 0.690, 0.690, 0.680, 0.677 at k = 9, 10, 11, 14, 15); its barrier statements
(roots of simple coefficient structure capped at 0.6·b, three separated runs at 0.7·b, on an explicit infinite
sequence of k) are leads whose key lemmas were tested numerically here, not proofs checked here. The constructive form
was then still open in general (it is now proved for every k ≥ 27; below).

**The constructive form when 2ᵏ − 1 is prime: a theorem (written proof citing the Weil bound, checked three times; four
exponents by exact computation; 2026-12-14; `C6M/`; not in Lean).** In the wording of the check (`C6M/CHECK.md`): let
k ≥ 13 with p = 2ᵏ − 1 prime, b = 2ᵏ, L = ⌊(b + 3)/5⌋, E = L − 3, h = ⌈7p/30⌉ + 4, d = ⌊p/10⌋ − 4, M = E − 3h + 3d,
and in 𝔽_p A = −(3/2)h² + (3/2)h − 1/8, B = −(3/2)d² − (3/2)d − 1/8, C = 6hd + 3hE + E(E − 1)/2 + (M + 1)²/4, J = (C +
B − 2A − 2)/9, T = (B − A − 1)/3 − J, with J, T ∈ [0, p) their least residues; U = ⌊b^{1/5}⌋ if k ≡ 1 (mod 4), U =
⌊b^{2/5}⌋ if k ≡ 3 (mod 4); H = h + pJ + p²U, τ = d + pT, and n_k = H·b^E + (b^E − 1)/p + τ. Then n_k < b^L, its
square and cube have the admissible digit lengths (n_k ∈ I_b), n_k is computable from k in time polynomial in b, and
4·D(n_k) ≥ 3b, D being the conjecture's count of distinct digit values of n² and n³. The proof is analytic for k ≥ 57
(the first exponent it has to cover is 61); for k = 13, 17, 19 it is an exact big-integer computation (D = 6,152,
98,670, 394,647 against 3b/4 = 6,144, 98,304, 393,216) and for k = 31 a computation from the proved digit formulas
with a bitmap (1,616,808,717 against 1,610,612,736); these four are all the exponents with 2ᵏ − 1 prime between 13 and
56, taken from the known list. Cited, not proved here: the Weil bound for additive characters of rational functions,
in the form: for a smooth projective geometrically irreducible curve of genus g over 𝔽_p and a rational function f
whose poles lie at m geometric points with orders d₁, …, d_m prime to p, |Σ e(f(P)/p)| ≤ (2g − 2 + m + Σdᵢ)·√p over
the 𝔽_p-points that are not poles; used on a conic (g = 0, two poles of order ≤ 2), giving 4√p. The error budget:
margin/error 1.2692 at k = 57, 4.154 at k = 61, 0.9456 at k = 56. An independent checker re-derived every lemma,
reproduced the counts at all four exponents with its own code (at k = 31 using only the exact digit lemma 2.1, not the
carry rules), compared the digit formulas with true digits at k = 31 on both windows and 140,000 positions (no
mismatch), recomputed the error budget, and found no error; it notes two minor gaps (range conditions checked by
script rather than written out; a cubic interpolated in q), both re-derived by hand, and three cosmetic slips. Not
checked by it: the Weil bound itself, Lucas–Lehmer below 57, the other members of the family. The root is one member
(the default) of the outside consultation's family (C6C.2); the prover corrected its details: the square's bottom
digit is 2d + E − r (not E + 2d − r − 1); the middle cube string has u = p − 2, so its carry rule is y + z ≥ p − 1;
the top and bottom strings have u = 1 and the rule y + z ≥ p; with these the digit formulas are exact inside clean
windows of 7 and 11 positions (no O(1) exceptions). It is not the constructive form of conjecture 6, which asks for
every b = 2ᵏ: it covers only the k with 2ᵏ − 1 prime (whether there are infinitely many is unknown), and the root
fails for composite 2ᵏ − 1 (0.570·b at k = 15, 0.534·b at k = 21); so this root alone leaves the constructive form open (the block-reset theorem below covers every k ≥ 27). No human
has read it.

**A second independent check (2026-12-14, `C6M/CHECK-B.md`, 16:57–17:10 UTC; written before the first report was
read):** no error; the theorem as stated. Two minor gaps: the 11 window inequalities of Lemma 7.2 (per case), which the report closes by writing them out by hand with their slopes, valid for every q ≥ 24 (the script had tested them only up to q = 10¹², while every Mersenne k ≥ 61 has q > 7·10¹⁶); and the Weil citation, whose bibliography it could not check offline; four cosmetic
slips. Its own code (`checkB/`): D = 6,152 and 98,670 at k = 13, 17, closed forms and clean-range digits against
residue arithmetic and big integers 0 mismatches, conic sums at p = 8,191 and 131,071 below 3.11√p, Lemma 7.2 set
descriptions 0 discrepancies at q = 24…60, 97, 160, error budget 1.26915 at k = 57 (minimum over 57…1000). Not
checked: the Weil bound and its bibliography, k = 19 and 31 (not rerun), Lemma 7.3 on exact 3-D transforms, the other
63 members. Against the first check: no disagreement.

**The constructive form for every k ≥ 27: a theorem (written proof, checked three times, 2026-12-14; `C6A/`; not in Lean;
nothing cited).** In the wording of the two checks (`C6A/CHECK.md`, referee A with computation; `C6A/CHECK-B.md`,
referee B, a separate reading; neither saw the other's report): for every k ≥ 27 with 4 ∤ k (either parity, any
factorisation of 2ᵏ − 1), the explicit "block-reset" root n_k = c\*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι +
pT_ι)·b^{E−ιm}, with b = 2ᵏ, p = b − 1, L = ⌊(b + 3)/5⌋, (μ, γ) = (5, 9) for odd k and (15, 3) for even k, j the
unique j with 5 | p − γ2^{k−j} and b/216 ≤ (μ2ʲ)³ < 512b/27 (the canonical choice), m = μ2ʲ, F = (p − γ2^{k−j})/5, s =
⌊F/m⌋, E = sm, V = F − E, and the remaining parameters (J, D\*, v₀, v₂, h, z, κ₀, κ₂, β, a, c, T₀, T_ι, T_s, H = (h,
D\*, …, D\*, z), c\* = ⌊b^t⌋ with t = 1/5, 3/5, 2/5 for k ≡ 1, 2, 3 mod 4) as defined in `C6A/PROOF.md` §1 (restated in
full in both checks), lies in I_b (n_k < b^L and ℓ(n_k²) + ℓ(n_k³) = b), is computed from k in time polynomial in b,
and the base-b digits of n_k² and n_k³ take at least 3b/4 distinct values. Proof: by hand for k ≥ 42 (the bound at k =
42 is 0.81727·b, the ideal 5/6, and the inequality is proved for every k ≥ 42); for 29 ≤ k ≤ 41 by a proved lower
bound computed exactly, its hypotheses verified at each k (minimum 0.76285·b at k = 29); for k = 27 by the exact size
of the proved digit set, 101,276,666 against 100,663,296. Referee A computed n² and n³ exactly at k = 26, 27, 29: the
digit formulas equal the true digits at every position used (128 million at k = 27, 488 million at k = 29); exact D =
101,716,160 = 0.757844·b at k = 27, 0.736739·b at k = 26 (below 3/4: this root does not settle k = 26), 0.779941·b at
k = 29; it recomputed the bounds for 29–41 and the set at 27 from its own derivation. Referee B re-derived the
analytic theorem by hand, recomputed the set at 27, the lane bounds and the exact sets at k = 29, 30, and checked the
formulas against true digits on every member at k ≤ 18 and at k = 22, 23. Their gaps (existence of the canonical
member and the side conditions beyond k = 2000; the extended extents at the value p; the first-third margin, which
needs s ≥ 18), each closed in the reports, and slips are listed at the top of `C6A/PROOF.md` (checked text
`PROOF-v1.md`). The injectivity flag at two small members, (k, j) = (18, 6) and (21, 7), where a cube third is not
injective, does no harm: there the hypothesis of the injectivity lemma is false, and no member the theorem uses is
affected. Neither referee checked C6M or the search table for k ≤ 26. The construction started from an outside
consultation (`ADVISOR/2026-12-14-c6c2.md`), several of whose formulas the prover found false or unproved and replaced
(`C6A/NOTES.md`). **What it settles:** with the theorem of `C6M/` (2ᵏ − 1 prime: k = 13, 17, 19, 31, …), the
constructive form holds for every base 2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19; at the small k there are k
= 3 and 5: Lean witnesses `diverse_8` and `diverse_32` in the conjectures repository
(`conjectures/lean/NicenessConjectures/Checks.lean`, proved by `native_decide`); k = 6 and 7: witnesses by computation
recorded in `C6C/winners.out` (family E): n = 13·(64¹³ − 1)/63 + 19 with D = 49 ≥ 48 and n = 7·(128²⁶ − 1)/127 − 100
with D = 97 ≥ 96, both in I_b (re-counted exactly here). **Not settled:** k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25,
26}; best known values (measured; D/b exact unless marked): k = 9: 0.719 (`VIC2`); 10: 0.706 (`C6C`, `VIC2`); 11:
0.699 (`C6C`); 14: 0.683 (`C6C`); 15: 0.677 (C6C.2); 18: 0.673 (`C6C`); 21: 0.670 (`C6A` §8); 22: 0.665 (`C6A` §8);
23: 0.673 (`C6A` §8, a proved lower bound, D not computed); 25: 0.739 (consultation `c6c2`, a union count with
optimised phases, not an exact D); 26: 0.7367 (canonical member, exact D), and 0.750 rounded in the consultation
`c6c2` (a union count with optimised phases, not an exact D). A witness found by any search would settle each of them.
The conjecture's page states the parent form "for every sufficiently large admissible b"; in that reading the
constructive form is established; in the literal reading "for every b ∈ ℬ" it is incomplete at the eleven exponents k
∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} (six of which, 18–26, now have contributed witnesses; next paragraph). No
human has read it.
A third reading (`C6A/CHECK-C.md`, 2026-12-15) found it proved as stated and reproduced the exact G at k = 27 and
exact G ≥ 3b/4 at k = 29, 30, 31, 33; in its assessment k = 27 is very solid and 29–33 solid, while **k = 34 and 35 are the
weakest point: they rest only on the hand-proved Lemmas 4.2–5.4 plus the lane bound, computed three times independently
(margins 0.040b, 0.050b); the Lean package covers none of k = 27–35.** Every published conjecture 6 witness up to
k = 27 was re-verified by separate code (`REVERIFY/2026-12-15-conj6-witnesses.md`; k = 25–27 on one code path, k = 29,
30 not reached).

**Six contributed witnesses, verified here (contributed by Lumen, pull request 6; `contrib/lumen/c6-witnesses/`;
verification `contrib-checks/pr6/CHECK.md`; 2026-12-14).** Each witness is given by a certificate row (k, m, s, f, A,
B, Δ, M, C) and the formula n = f·p²·b^(L−3) + (b^E − 1)/p + A·b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M)·b^(E−i·m) + C,
with p = b − 1, L = ⌊(b + 3)/5⌋, E = s·m. For k = 18, 21, 22, 23, 25, 26 the root lies in I_b (n < b^(⌊(b−2)/5⌋+1),
and the lengths of the square and the cube add up to b) and has D = 197,699; 1,622,548; 3,285,910; 6,656,976;
27,131,324; 52,777,706 distinct digit values (surplus over 3b/4: 1,091; 49,684; 140,182; 365,520; 1,965,500;
2,446,058). Verified here without running any contributed code: n rebuilt from the rows, n² and n³ computed exactly by
two separate GMP programs on all six (one checking the products by its own residues outside the library's
multiplication) and by Python integers for k ≤ 23 (k = 25, 26 rest on the two GMP programs, which share the library).
Not checked: how they were found; nothing about a uniform algorithm or running time. With them, the constructive form
holds for every k ≥ 27 with 4 ∤ k (C6A.1), for k = 13, 17, 19 (C6M.1), and by explicit witnesses for k = 3, 5, 6, 7
and (contributed by Lumen) k = 18, 21, 22, 23, 25, 26; not settled then: k ∈ {9, 10, 11, 14, 15} (claimed by the
contributor, issue 7; k = 9 and 10 are now settled, next paragraph but one).

**The constructive form for k ≥ 36 in Lean (proved and audited, 2026-12-14; `F6A/`).** Two theorems, verbatim from
`F6A/conj6a/F6A/Main.lean`: `conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k → root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k
≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)`, and `conj6_family`, which is the repository's `conj6` word for word with
`Admissible b` replaced by `b ∈ powTwoFamily` (θ = 3/4 and threshold 2³⁶ as witnesses), hence weaker than `conj6` (the
audit proved in Lean that the family lies inside the admissible bases). `conj6_constructive` gives exactly the
correctness condition of the repository's `conj6constructive` for the explicit root, for k ≥ 36, and nothing about a RAM
program, a cost bound or small b: it does not imply `conj6constructive`. `root` is a closed, computable definition
(its only search is a bounded `Nat.findGreatest`); an independent audit (`F6A/conj6a/AUDIT.md`) evaluated it at k = 5,
6, 7, 14, 15, 18, 19 and showed it equal to the written n_k above (all parameters at the 303 admissible k ≤ 420 with a
canonical member, the full integers at k = 14, 15, 18, 19, and an argument from the 12-periodicity of j for every
k ≥ 22). Package `conj6a`, library `F6A`, nine modules, 4,551 lines, 104 statements, three standard axioms; made from a
design and a skeleton by seven proving legs of 15–35 minutes, with no statement of the design changed and no
hypothesis added. The design lowered the hand threshold from 42 to 36 by a simpler count (4/5 of the alphabet instead of
5/6). The audit rebuilt it from scratch on a separate checkout (all exit 0, no `sorry`), checked the hashes of the
pinned statement files, found every grep hit harmless and nothing vacuous; it did not read the proofs (the kernel is the
evidence). **Limits:** weaker in range than the written theorem: the admissible k = 27, 29, 30, 31, 33, 34, 35 are covered
only by the written proof and its computations (k = 31 also by the Mersenne-prime theorem); polynomial running time is
not formalised. No human has read it.

**Two more contributed witnesses, verified here (contributed by Lumen, pull request 11, issue 7;
`contrib/lumen/c6-perturb/`; 2026-12-14).** For k = 9 (b = 512): n = 6·(b^103 − 1)/511 − 182 + 511²·(4b^59 − b^57 − 468),
and a second root with the correction 10b^58 + 2b² − 468; for k = 10 (b = 1024): n = (1236·b^204 − 13378)/23 +
23²·(973b^120 + 9b^175 − 5b^110 − 6b^119 − b^121 − 5b^108 − 5b^176), which starts from a row of our stand-in run
(`C6C/variant-1214/`) with a sparse correction (the contributor says so). Verified here from the formulas by separate
exact integer code: both k = 9 roots have 0 < n < b^103, lengths 205 + 307 = 512 and D = 388 ≥ 384; the k = 10 root
has 0 < n < b^205, lengths 410 + 614 = 1024 and D = 769 ≥ 768. The contribution also has Lean files said to prove
these by kernel reduction against the pinned definitions; checked here (`contrib-checks/pr11/CHECK.md`): read in full,
compiled against the full pinned package, exit 0, standard axioms only, with two corollaries added here,
`∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n` for k = 9 and 10. The
same contribution reports lower bounds below the target (recomputed here, same values): k = 11: D = 1,500 of
1,536; k = 14: 11,260 of 12,288; k = 15: 22,208 of 24,576. **The state:** the constructive form is proved for every
k ≥ 27 with 4 ∤ k (in Lean for k ≥ 36) and for k = 13, 17, 19; witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10,
18, 21, 22, 23, 25, 26; not settled: k = 11, 14, 15.

**How far from the pinned statement (an assessment, 2026-12-14; `F6R/ASSESSMENT.md`).** The pinned
`conj6constructive` asks for one program in the repository's RAM model that, for every 2ᵏ with k ≥ 3 and 4 ∤ k,
outputs a root with 4·D ≥ 3b within a polynomial cost. It is not provable in Lean at present. When this assessment was made, k = 11, 14, 15 had no known root (so the
statement could have been false); since 2026-12-15 they have explicit witnesses (C6W.4, next paragraph), so it is no
longer at risk of being false through them. The Lean obstacles are unchanged. A kernel-checked witness now exists at k = 3, 5, 6, 7, 9, 10, 11, 13, 14, 15
(`F6W/`, `F6W2/`, the contributed k = 9, 10) and for k ≥ 36 the explicit root is in Lean; for k = 17–27 the only evidence is exact
computation on 10⁵–10⁸ digits, beyond the measured kernel limit (k = 15 checks in 16 s; k = 17 runs out of 12 GB),
with no structural proof. The statement restricted to k ≥ 36 (`F6R.conj6constructive_from36`, verbatim otherwise)
compiled with `sorry` at the time, and a proved bridge lemma reduced it to one program fact (estimate about 6 legs). It is now
proved (next paragraph).

**The pinned statement restricted to k ≥ 36, in Lean (proved and audited, 2026-12-15; `F6R/conj6r/`).**
`F6R.conj6constructive_from36 : ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36, RAM.RunsWithin p [b]
(C * (b : ℝ) ^ k) (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0))` is the repository's
`conj6constructive` token for token, with the family {2ᵏ : k ≥ 3, 4 ∤ k} cut to k ≥ 36. The witnesses: a fixed program
`F6R.prog` of 273 instructions in 17 segments in the repository's RAM model, which computes `F6A.root k`, with C = 5190
and exponent 3. Package `conj6r`, library `F6R`, eight modules, 2,805 lines, with `F6A/conj6a` as a path dependency;
no `sorry`, three standard axioms, 44 `decide +kernel`, no `native_decide`. Made from a design (02:54–04:47 UTC,
`F6R/BLUEPRINT-F6R.md`) by proving legs (05:05–05:27), a merge and build (05:28–05:39) and an independent audit
(05:40–06:03, `F6R/conj6r/AUDIT.md`). The audit rebuilt it on a separate checkout; found the statement equal to the
pinned one token for token, with the pinned constants and nothing shadowing them; compiled that the pinned statement
implies this one, so **the pinned `conj6constructive` is NOT proved** by this package (it is since 2026-12-16, below); and found it not vacuous. It also ran the
extracted program on its own interpreter: at k = 14, 15, 18, 19 the output is `F6A.root k`; at k ≤ 13 and at k = 17, 21
the root has no middle terms (s = 0) and the program outputs a two-term sum instead, which the theorem does not need
(s ≥ 2 at every admissible k ≥ 36); 4·D ≥ 3b fails at every k it could run (D/b ≤ 0.40; the theorem claims it only
from k = 36); the cost is at most 3.81·b³ against 5190·b³. A design referee (`F6R/REFEREE.md`) found no wrong
statement; its runs, with the power loops in exact closed form, give the root also at k = 22, 23, 25, 26, 27 (k = 25
the first k ≡ 1 (mod 4) with s ≥ 1). No run exists at any k ≥ 36: there the evidence is the kernel-checked proof alone. **What follows:** the program statement is proved in Lean
for k ≥ 36. For k = 27–35 a root is proved in writing (C6A.1) and for k ≤ 26 by witnesses (C6W.1–C6W.5), but no
verified program covers k < 36. The pinned statement (one program for all k ≥ 3, 4 ∤ k) is open. No human has read
the proof.

**The last three exponents, k = 11, 14, 15 (computed witnesses, each checked twice by separate exact code, 2026-12-15;
`C6T/`; kernel-checked in Lean and audited since, `F6W2/`).** D = 1,580, 12,486, 24,913 against 1,536, 12,288, 24,576, each root in I_b by the pinned test. The design: a
rational frame n₀ = (a·bᵐ + r)/d with d² ≈ b, perturbed by d²·H with the digits of H chosen from the bottom so that each
fixes five digits of n² and n³ exactly; about a third of the positions are made distinct, the frame digits stay, and
the rest are re-drawn; every completion drawn was a witness. That the greedy step always succeeds is not proved: a
checked procedure, not a theorem for all k. Why the earlier families failed there: for roots (αb^E + β)/p squaring is
many-to-one modulo the composite 2ᵏ − 1, so one cube string keeps at most 0.830, 0.673, 0.611 of its length in distinct
values. With these, a root with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family: by explicit
witnesses for every admissible k ≤ 26 and by the theorem for every k ≥ 27. The pinned `conj6constructive` (one program,
a polynomial cost bound, a proof) is still not met for the whole family; since 2026-12-15 it is met in Lean for k ≥ 36 (C6R.2).

**Kernel-checked witnesses at k = 3, 5, 6, 7, 13 (in Lean, audited, 2026-12-15; `F6W/`).** For each of these k,
`∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`, proved by `decide +kernel` (no
`native_decide`) against the pinned definitions, standard axioms only (D = 6, 26, 49, 97, 6,152); the contributor's
`Witness.lean` and `AtPin.lean` are imported verbatim. An independent audit rebuilt it and reproduced every root and
count. These are existence statements at five bases, not `conj6constructive`.

**Kernel-checked roots at k = 17, 18, 19 (in Lean, audited, 2026-12-15; `F6K/conj6k/`).** `C6K.witness_17`,
`witness_18`, `witness_19`, the same statement for these k, with a soundness lemma `C6K.ok2_sound` proved for all inputs.
The roots are n_17 and n_19 of the Mersenne-prime theorem and the contributed root at k = 18; margins D − 3b/4 = +366,
+1,091, +1,431. The method puts all digits as fields of one natural number and lets the kernel run a sorting network of
word-parallel conditional swaps, an order check and a count (at most 12 s and 4.5 GB). An independent audit
(`F6K/conj6k/AUDIT.md`) rebuilt it, replayed every module with `leanchecker` (one module per process: the tool crashes
when given several Mathlib-importing modules at once) and rebuilt the three roots from their sources. Until then these
exponents had roots by exact computation only; with them the witness statement is in Lean for every admissible k ≤ 19.

**Kernel-checked roots at k = 21, 22, 23, 25 (in Lean, audited, 2026-12-15; `F6K2/conj6k2/`).** `C6K2.witness_21`,
`witness_22`, `witness_23`, `witness_25` and the explicit-root forms `C6K2.root_spec_<k>`, with soundness lemmas proved
for all inputs. The roots are the contributed rows by their block formula (no root literal); margins D − 3b/4 = +49,684,
+140,182, +365,520, +1,965,500. A different method: a permutation network of conditional swaps driven by untrusted
masks, with literal checkpoints so that the kernel frees memory (at k = 25, b = 33,554,432: 4.4 minutes of kernel time,
at most 6.2 GiB); the certificates are regenerated by the build and need not be trusted. An independent audit
(`F6K2/conj6k2/AUDIT.md`) rebuilt it, replayed all 95 modules with `leanchecker` and rebuilt the four roots by its own
code. With the conditional theorem below, the pinned `conj6constructive` then followed from roots at k = 26 and 27 alone.

**A kernel-checked root at k = 26 (in Lean, audited, 2026-12-15; `F6K2/conj6k2-26/`).** `C6K2.witness_26` and
`C6K2.root_spec_26` at b = 67,108,864, an extension of the package above by one exponent, with a new glue lemma
`C6K2.fin_of_parts` proved for all inputs. The root is the contributed row by its block formula; margin D − 3b/4 =
+2,446,058 (D = 52,777,706 by the auditor's own count). 10.8 minutes of kernel time, at most 8.6 GiB per step; a
resource setting of the kernel (`LEAN_NAT_MAX_SIZE`) must be raised for numbers of this size (without it the kernel
refuses with an error; it never changes a truth value). An independent audit (`F6K2/conj6k2-26/AUDIT.md`) checked the
difference file by file and rebuilt k = 21 and 26 from scratch. With it, the pinned `conj6constructive` follows from a
root at one exponent, k = 27; it is still not proved.

**A kernel-checked root at k = 27, and the pinned constructive statement proved (in Lean, audited, 2026-12-16;
`F6K2/conj6k2-27/`, `F6FULL/conj6full/`).** `C6K2.witness_27` at b = 134,217,728: the root is a stored literal equal to
the block-reset root `F6A.root 27` (D = 101,716,160 against 3b/4 = 100,663,296; 22.5 minutes of kernel time, at most
10.1 GiB per step). With it, `Conj6Full.conj6constructive : Niceness.conj6constructive` assembles the conditional theorem
below with the nineteen existence facts for k < 29, the root property for 29–35 and the explicit program for k ≥ 36. An
independent audit (`F6FULL/conj6full/AUDIT.md`) rebuilt everything that carries the large exponents from scratch (777
steps, 380 replays, every certificate and literal regenerated identically) and found the statement to be the pinned
constant, unchanged at the present upstream head `2c578d2`. **What a reader must know:** the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, unchanged at the present head
`2c578d2`), for the family b = 2ᵏ with k ≥ 3 and 4 ∤ k only; for the 25 exponents k < 36 the program is a table of
stored roots chosen from existence facts (existence only, no algorithm there, and the program cannot be printed from
the proof); for k ≥ 36 it is the explicit audited program of C6R.2; C = 5191, exponent 3. It is checked by the Lean
kernel and by independent audits, by no human. Nothing has been submitted to the conjectures' author; whether it
counts as resolved there is his decision.
With the existence form, both pinned statements of conjecture 6 are proved in Lean. Still worth doing: an explicit
program below 36, a human reading, Lean for the written constants (θ < 0.7793).

**The root property for every admissible k ≥ 29 (in Lean, audited, 2026-12-15; `F6X/conj6x/`).**
`F6X.conj6_constructive_29` is `F6A.conj6_constructive` with 36 replaced by 29, about the same root: the new exponents
are exactly 29, 30, 31, 33, 34, 35. Two more digit families on the rows of the block-reset root and one certificate per
exponent (29 closed facts evaluated by the kernel) give the counts 0.75447, 0.78051, 0.78735, 0.75604, 0.78132, 0.79501
of b (smallest margin 2,399,975 digit values, at k = 29). Design `F6X/BLUEPRINT-F6X.md`; one proving leg; an
independent audit (`F6X/conj6x/AUDIT.md`) rebuilt it, replayed it with `leanchecker`, reproduced every count by its own
exact code and found that the count fails at k = 25, 26, 27, so the range is honest. k = 27 is not covered, and nothing
here concerns the program below 36: the pinned program statement is still proved only for k ≥ 36. No human has read
either package.

**The program part, conditionally (in Lean, audited, 2026-12-15; `F6P/conj6p/`).** `F6P.conj6constructive_of_small29`:
if every member 2ᵏ of the family with k < 29 (nineteen exponents) has a root n ∈ I(2ᵏ) with 3·2ᵏ ≤ 4·distinctLetters,
then `Niceness.conj6constructive`, the repository's statement itself (C = 5191, exponent 3); the audit compiled the
converse, so the statement is equivalent to the existence of roots at those nineteen exponents. **The pinned
`conj6constructive` is NOT proved by this theorem alone** (it is since 2026-12-16, with the roots, below). For k < 36 the program is a table of 25 stored roots chosen from the hypothesis
(existence only, no algorithm); this is within the letter of the pinned statement, which bounds nothing about the
program's size. For k ≥ 36 it is the audited program above, unchanged, at an offset. An independent audit
(`F6P/conj6p/AUDIT.md`) rebuilt it and ran it with stand-in roots. Of the nineteen exponents, thirteen have audited
kernel-checked roots (every admissible k ≤ 19); since the same day also 21, 22, 23, 25 and 26 (above), and since 2026-12-16 also 27, so the statement is proved (above).

**How it was checked.** Nothing is cited: every inequality (Weyl differencing for degree 2 and 3, the divisor
bound, the Fejér kernel, the congruence counts, Bonferroni) is proved in the file. `check.py` tests twelve
ingredients by machine (the greedy count is attained with slack 0 for every b in 7…130). Three independent
readings found no error: the program director's, an outside model's (GPT-6.2 Astra, as a hostile referee: seven
cosmetic points, all applied), and a separate agent's that saw only the proof and ran toy-scale experiments that
could have falsified a step (126,812 exact exponential sums at bases 6–30; none contradicts the case analysis).
**It is not formalised, no human has read it, and nothing can be machine-tested at the real size of B.** A literature
search on 2026-12-06 found no prior work (`L7/2026-12-06.md`): the nearest results prescribe or forbid digits of one
polynomial in a fixed base (Swaenepoel, squares with a positive proportion of preassigned digits; Maynard,
polynomials with restricted digits).

**Larger constants for the existence form, contributed (written proofs by Lumen, each checked twice here, 2026-12-15;
`contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`, reports `contrib-checks/pr28/`, `pr30/`; not formalised).**
(1) A greedy lemma: the number of a < b^s whose 2s low digits of a² and a³ are distinct is at least the independent
model's exponential rate, for s/b → α < 1/2, in every integer base; with it, for every θ < 1 − (3/5)e^(−3/5) = 0.6707…
and all b ≥ B(θ) with b mod 5 ≠ 1, every residue class has an e^(−cb) fraction (c > 0.0935…) of roots with D ≥ θb. (2) Re-run
with a reserved alphabet: every θ < 1 − 3/(5e) = 0.7793…, at least exp(−1.455·b) of each class. **In both, the threshold is not
evaluated and is very large** (one referee computes that the leading-order bound of (1) passes the Lean constant 0.6405
only for ln b ≳ 3568, and gives 0.41 at b = 2^100): these improve the constant asymptotically, in writing. The Lean
result θ = 0.6405 for every b ≥ 2^100 is not superseded and remains the only one with an explicit range. Neither says
anything about the constructive form. No human has read them.

## The uniform-digit model for the middle digits, as theorems (`PUSH24/E/PROOF.md`, `PUSH24/E/edge/`)

**Proved in Lean on 2026-12-12 and audited; proved on paper first, with an independent check.** Throughout
b ≥ 2^100, ℓ = ⌊log₂ b⌋, and digit t of x means ⌊x/bᵗ⌋ mod b, read zero-padded. The search's odds and the edge
model of conjecture 8 assume that, apart from a few digits at each end, the digits of n² and n³ behave like
independent uniform digits. Three statements of that model are now theorems.

- **Joint equidistribution (`Edge.E1`), in place of "the middle digits are independent and uniform".** For
  j, ρ, σ ≥ 0 let κ = 26(3j + ρ) + 1 and λ = (161j + 53ρ + σ + 3)(ℓ + 1). An explicit set E of residues modulo b^λ,
  depending only on (b, j, ρ, σ), has #E·b^σ ≤ b^λ; for all s, T, n₀ with s + λ + κ ≤ T and n₀ mod b^λ outside E,
  every set J of at most j positions (e, t) with e ∈ {2, 3}, s + 2λ ≤ t, t + κ + 2 ≤ e(s + T) and t + 1 ≤ b, and
  every choice v of digit values on J: |#{x < b^T : digit t of (n₀ + x·bˢ)^e = v(e, t) on J} − b^T/b^#J| ≤
  2b^T/b^(#J+ρ). The upper end of the range may exceed the length of nᵉ for small x; such a digit reads 0. In the
  paper proof j may be as large as about b/(10⁴·log₂ b).
- **The law of large numbers (`Edge.LLN`), in place of "the number of distinct digits is that of b uniform
  digits".** For b mod 5 ≠ 1 and every real t > 0: #{n ∈ I_b : |D(n) − (1 − 1/e)·b| > t√b + 4000(ℓ + 1)²} ≤
  (3/t²)·#I_b, with I_b and D (the number of distinct digit values among the digits of n² and n³) the conjectures'
  own `Niceness.I` and `Niceness.distinctLetters`. `Edge.almost_all_lower`: for ε > 0 with 8000(ℓ + 1)² ≤ εb, all
  n ∈ I_b outside a proportion 12/(ε²b) have D(n) ≥ (1 − 1/e − ε)·b. The hypothesis b mod 5 ≠ 1 loses nothing:
  I_b is empty otherwise.
- **Conditional uniformity (`Edge.E3`), in place of "given both ends, the middle is uniform".** With E1's position
  conditions, λ ≤ s and s + λ + κ ≤ T, for S any union of whole blocks [H·b^(s+T), (H + 1)·b^(s+T)) filtered by any
  event in the top block H and the low s digits: |#{n ∈ S : the pattern v on J} − #S/b^#J| ≤ 2#S/b^(#J+ρ) +
  #{n ∈ S : n mod b^λ ∈ E}. It has content against the main term only when σ > #J.
- **The central limit theorem (written proof, checked twice (second reading 2026-12-15), 2026-12-12; not in Lean;
  `PUSH24/CLT/PROOF.md`).** With μ_b = b(1 − (1 − 1/b)^b) and σ_b² the exact occupancy variance of b balls in b
  boxes, Corollary A: "For every b ≥ 2^100 with b mod 5 ≠ 1 (2^100 ≡ 1 mod 5 itself is excluded; the least
  admissible base is 2^100 + 1), sup_x |P_{n∈I_b}(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 180·(ln b)^(2/3)·b^(−1/6)." The bound is
  0.0292 at b = 2^100 + 1. Every fixed moment of (D(n) − μ_b)/σ_b converges to the Gaussian one (Theorem B, no rate).
  The proof uses nine statements of the package `edge`, Esseen's smoothing inequality and, for Theorem B, Billingsley's
  convergence of moments; the central limit theorem for the occupancy model is proved in the text. The rate b^(−1/6)
  comes from the edge digits, whose number grows with the order of the moments used; the model alone has rate of
  order b^(−1/2). **Improved rate, contributed** (written proof by Lumen, checked twice here, 2026-12-15;
  `contrib/lumen/clt-rate/`, `contrib-checks/pr26/`): for the same count, centring and scale, the bound
  100·(ln b)^(3/4)·b^(−1/4) for every b ≥ 2^100 with b mod 5 ≠ 1 (7.159·10⁻⁵ at b = 2^100 + 1), by a concentration estimate
  for the edge increment in place of its deterministic cost; it cites §2 and Lemmas 3, 8–12 of this proof and the Lean
  statement `Edge.E1` at two parameter sets. No local limit theorem; not formalised. An independent checker found it sound (no error; one gap, the mean-zero hypothesis of Esseen's lemma,
  repaired by centring at negligible cost; four slips, repaired) and tested the model's law and D(n) on sampled roots
  at bases 20–80 (`PUSH24/CLT/CHECK.md`).
- **Not proved:** a better rate than (ln b)^(2/3)·b^(−1/6), a local limit theorem for D(n), and the counts of digit
  values occurring exactly r ≥ 1 times. Nothing is proved below b = 2^100; the agreement measured at small bases
  (`EXPERIMENTS.md` C8.1, [`DEAD-ENDS.md`](DEAD-ENDS.md) §1) is a separate, empirical matter.
- **How it was checked.** The paper proof (`PUSH24/E/PROOF.md`, with `check.py` and probes) was read by an
  independent agent with its own exact experiments: sound, no error, two gaps repaired (`PUSH24/E/CHECK.md`). The
  Lean design departs from it in six places, each proved in the design (`PUSH24/E/BLUEPRINT-E.md` §0, §4): among
  them the middle starting at s + 2λ, which removes every gcd condition, and the moments from one Bonferroni
  inequality for products. The package has no `sorry` and uses the standard axioms; an agent that did not write
  it rebuilt it, read each statement literally, instantiated E1 inside Lean at every b ≥ 2^100 and found the
  qualifiers above necessary (`PUSH24/E/edge/AUDIT.md`).

## Conjecture 10 is proved, in writing and in Lean (`DAN12/C10/PROOF.md`, `DAN12/C10/check.py`, `LEAN610/conj10/`)

**Theorem.** For every b = 2ᵏ with k ≥ 36369 and 4 ∤ k, at least 0.79·|A_b|/√b of the roots n ∈ A_b have exactly
b/2 of the b digits of n² and n³ below b/2. More precisely P(S = b/2) = √(2/(πb))·(1 + o(1)), so every
c < √(2/π) = 0.798 works with a larger threshold. This is `conj10` as stated in `Statements.lean`. The threshold
2^36369 is effective; it comes from the exponents of the inverse theorem below and nobody tried to lower it.

**In Lean (`LEAN610/conj10/`, 2026-12-12).** `theorem Conj10.conj10_holds : Niceness.conj10` is proved against the
statement imported unchanged from commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (a pinned Lake dependency;
Lean v4.36.0, Mathlib v4.36.0): 2,671 lines in 11 modules, no `sorry`, axioms `propext`, `Classical.choice`,
`Quot.sound`. The statement asks for some c > 0 and some threshold; the formal proof takes **c = 1/8 and
B = 2^80000**, with every constant chosen for brevity. Its main theorem: for b = 2ᵏ, k ≥ 80000, on an interval of n
on which n² and n³ have fixed digit lengths adding up to b, at least 1/(8√b) of the n with (b − 1) | n² + n³ have
exactly b/2 digits below b/2. The route differs from the written proof in eight places, each proved on paper first (`LEAN610/BLUEPRINT-10.md` §4); among them: I_b is described through sixth powers; the congruence is expanded into
additive characters; **the inverse theorem for both top coefficients of a cubic sum is deduced from the
top-coefficient theorem** (already in Lean, `LEANC/weyl-top/`) by a finite Fourier expansion and Abel summation;
the local factor of the low-half indicator is the uniform factor of base b/2 times a factor of modulus at most
1; the inversion is a finite Fourier transform; and Wallis' product is replaced by the elementary
C(2m, m)²·4m ≥ 16ᵐ. An agent that did not write the package rebuilt it from the sources with the conjectures
repository fetched fresh, compared that copy byte for byte with an independent clone at the pinned commit
(identical; the statement and the definitions it uses are unchanged upstream), confirmed that the theorem's type
is literally `Niceness.conj10`, that nothing in the package is declared in the namespace `Niceness`, and that
the theorem has content (|A_b| ≥ b/2 > 0), and checked the definitions at b = 8 inside Lean (I₈ = {16, …, 22},
A₈ = {20, 21}, of which 21 is balanced) (`LEAN610/conj10/AUDIT.md`).

**In Lean, every even base (`PUSH24/L/ladder/`, 2026-12-12).** `Ladder.conj10_even` proves the statement of
`Niceness.conj10` with b = 2ᵏ replaced by every even b with b mod 5 ≠ 1: there are a real c > 0 and a natural B
such that for every even b ≥ B with b mod 5 ≠ 1, c·|A_b|/√b ≤ #{n ∈ A_b : lowHalfCount(b, n) = b/2}, through the
repository's own definitions of A_b and lowHalfCount at the pinned commit. The proof's witnesses are c = 1/8 and
B = 2^80000; they are not part of the theorem's type. The form with explicit constants is `Ladder.main10_even`:
for every even b ≥ 2^80000 and every interval of n on which n² and n³ have fixed digit lengths adding up to b
(digits counted zero-padded), at least 1/(8√b) of the n with (b − 1) | n² + n³ have exactly b/2 digits below b/2;
it needs no hypothesis on b mod 5. Nothing is said about A_b for b ≡ 1 mod 5. The package (3,031 lines in ten
modules, on `LEAN610/conj10/`, whose proof used b = 2ᵏ in three places only) has no `sorry` and uses the axioms
`propext`, `Classical.choice`, `Quot.sound`. An agent that did not write it rebuilt it from the sources, read each
statement against the imported definitions, and derived `Niceness.conj10` from `conj10_even` inside Lean
(`PUSH24/L/ladder/AUDIT.md`).

**Why the fixed-base obstruction does not apply.** The conjectures page expects a local limit theorem for cube digits,
whose fixed-base analogue is open. In base b with about b digits the situation is different, for a reason that
can be said in one line: a function that is a product over digit positions has a Fourier transform that is a
product over the digits of the frequency, and its L¹ mass on the frequencies where the Weyl sum is large is only
(C·log b)^O(log_b T) = T^o(1).

1. *Exact expansion.* For F(N) = ∏ᵢ fᵢ(digit i of N) on N mod b^w, F̂(h) = ∏ᵢ φᵢ(bⁱh/b^w) with
   φᵢ(t) = (1/b)Σ_d fᵢ(d)e(−td). With f(d) = e(θ·[d < b/2]) on every position of n² and n³ (leading digits
   included) this writes E e(θS) as a finite sum over pairs of frequencies of Fourier weights times
   Z = E_n e(α₂n² + α₃n³). No smoothing.
2. *Large sums sit on arcs.* If |Z| ≥ 1/T, an inverse theorem for cubic Weyl sums puts α₂ and α₃ within
   (bT)^O(1)·b^(−w) of rationals with denominator (bT)^O(1). The proof gives it with explicit constants (a sum of
   size δM forces Q ≤ 2²⁴⁰δ⁻⁷⁸ with ‖Qγ_j‖ ≤ 2⁷¹¹δ⁻²³²M⁻ʲ), by van der Corput twice and a Vinogradov-type lemma;
   no divisor bound, whose M^ε would be fatal here. The congruence defining A_b is handled inside one residue class
   modulo b − 1; that is where non-dyadic rationals appear.
3. *The weight on arcs is small.* A frequency on such an arc is determined, up to four choices, by its first
   O(log_b T) and last O(log_b T) base-b digits, and |φ| at a position is at most 1/min(a, b − 1 − a) for the
   corresponding digit a. So the total weight is (2 ln b + 4)^O(log_b T). Sums below b⁻³ therefore contribute
   O((log b)²⁸·b⁻²) in total.
4. *On the arcs of large sums the middle digits are fair bits.* Near a dyadic rational every factor at a middle
   position is within 2π·b⁻⁴ of the digit mean (1 + e(θ))/2; near a non-dyadic rational one factor in every 239
   has modulus at most 0.96, so the product is exponentially small. Hence all but 705 positions at each end of
   each power can be replaced by independent fair bits, with error O((log b)²⁸·b⁻²) in the characteristic
   function for every θ, parity included.
5. *Inversion.* The 2,820 edge digits keep whatever joint law they have and move the binomial target by at most
   1,410; Wallis' product gives the constant.

**What the method gives and does not give.** The same argument compares P(S = m) with an edge-shifted binomial
for every m, not only m = b/2, with the same error. We expect it to work unchanged for any interval of digit
values in place of [0, b/2), since only the bound |φ(t)| ≤ C/(b‖t‖) and a factor below 1 away from 0 are used;
that is not written out. Statistics that are not products of interval-type functions of single digits (the number
of distinct digits, for instance) are outside it, because their per-digit Fourier mass is not logarithmic. Powers
of two are used where dyadic and non-dyadic rationals are separated; the written proof does not treat other bases
(the Lean form above covers every even base with b mod 5 ≠ 1, with cruder constants). It says
nothing below k = 36369, where sampling shows the Gaussian value already at b = 128.

**How it was checked.** Only Wallis' product is cited; the inverse theorem is proved in the file. A script tests
the ingredients by machine. Three readings found no error: the program director's (every inequality re-derived),
an outside model's as a hostile referee, and a separate agent's that saw only the proof and ran experiments that
could have falsified single steps (291,083 instances of the Vinogradov-type lemma, the degree-2 inverse theorem
with the proof's intermediate constants, the arc-mass bound by brute force, the model against sampling). Three
slips were repaired, none in the argument. One caveat on independence: the route through the inverse theorem was
proposed by the same outside model that later refereed the written proof. **It is not formalised, no human has
read it, and the constants of the inverse theorem cannot be tested at any reachable size.** A literature search on
2026-12-06 found no prior work (`L7/2026-12-06.md`): the nearest is the local limit theorem for the digit sum of
squares in a fixed base (Drmota–Rivat; Mauduit–Rivat). Drmota, Mauduit and Rivat (2011) list the fixed-base digit
sum of polynomials of degree at least 3 as open; this theorem does not answer that (another statistic, a growing
base). The inverse theorem for Weyl sums that the proof establishes with explicit constants is, without
explicit exponents, a known result (Green and Tao, *The quantitative behaviour of polynomial orbits on
nilmanifolds*, Ann. of Math. 175 (2012), Proposition 4.3); an error in our constants would move the threshold on
k, not the theorem. The same holds for the two theorems below that build on this proof.

**The written cutoff 353 and the interval law in large bases (contributed by Lumen, pull requests 114 and 112, each read twice; 2026-12-20).** C10.3 (2026-12-20, contributed by Lumen, pull request 114; both referees: proved as stated): conjecture 10's written cutoff lowered from k = 36369 to k = 353 at c = 0.79 (b = 2^k, 4 ∤ k); 353 is exactly the cutoff of this argument; nothing changes for the Lean theorem. Claim 115 (Lumen: a Lean proof of its §2) is open (`contrib/lumen/half-353/`). C10.2 (2026-12-20, contributed by Lumen, pull request 112; both referees: proved, with the gaps filled): in every large base b ≢ 1 (mod 5), the joint estimate, the interval local limit and the balanced-histogram law for the digits of n² and n³, uniformly in the residue class; asymptotic only (ineffective; no threshold may be quoted). C10's dyadic Lemma 6.2 fails in general bases and is replaced by a correct dichotomy (`contrib/lumen/interval-law/`).

**The cutoff 125, §2 in Lean, explicit thresholds (contributed by Lumen, pull requests 116, 118, 120, each read twice; 2026-12-20).** C10.4 (2026-12-20, contributed by Lumen, pull request 116; A: proved in Lean as stated; B: the statements are (2) and (3), some stronger, none false, tested numerically): §2 of C10.3, equations (2) and (3), proved in Lean (five theorems in `Lumen.Quadratic`, on our package `LEANC/weyl-top/` taken unmodified; `quadratic_inverse` is a stronger form). §§1 and 3–6 of C10.3 and its cutoff remain written (`contrib/lumen/quadratic-inverse/`). C10.5 (2026-12-20, contributed by Lumen, pull request 118; A and B: proved as stated): conjecture 10's WRITTEN cutoff lowered from k = 353 to k = 125 (b = 2^k, 4 ∤ k, at least 0.79·|A|/√b in every residue class); 125 is exact for this argument (binding inequality (11)); `Lift.lean` has no analytic content. Nothing changes for the Lean theorem (`contrib/lumen/cubic-cutoff/`). C10.6 (2026-12-20, contributed by Lumen, pull request 120; A: proved as stated, given; B: proved, given): explicit thresholds for C10.2's joint law (from 2^192 at δ = .001, 2^256 at δ = .010, 2^2048 at δ = .040), the half-count bound 0.79/√b from 2^256 in any integer base on any nonempty union of classes, every fixed δ < 1/20 eventually, and conditional digit patterns; each CONDITIONAL on the argument of pull request 118 re-run at other parameters (it reuses 118's argument, not its theorem). The 2^192 row is nearly vacuous there; 256 and 2048 are chosen floors (the first B where the conditions hold is 192, 225, 1587). C10.2's earlier ln b ≈ 1.1·10⁵ becomes ≈ 125–135 (`contrib/lumen/explicit-intervals/`).

**The central limit theorem conditional on balanced histograms (contributed by Lumen, pull request 122, read twice; 2026-12-20).** For fixed K ≥ 1, 0 ≤ δ < 1/20 and large b ≢ 1 (mod 5), on any nonempty union of classes and any partition with J_i·b/m_i ≤ K·b^δ, the number of distinct digits conditional on the exact histogram is normal within C·b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4); given C10.5, C10.6 and CLT.2; not effective (C10.7). A refinement on the settled conjecture 10.

## Beyond conjecture 10: exact balance among 2ʲ blocks of the alphabet (`DAN12/C10J/PROOF.md`)

**Theorem J (proved in writing, 2026-12-06; not in Lean as stated here; a different form is in Lean, below).** Let b = 2ᵏ with 4 ∤ k, let m = 2ʲ with
1 ≤ j ≤ k/2328 − log₂(k ln 2 + 2), and split the alphabet into m blocks of b/m consecutive labels. The proportion of
n ∈ A_b for which every block receives exactly b/m of the b digits of n² and n³ is

  M_j(b)·(1 + ε),  |ε| ≤ 2(m + 2)(932m + 32)²/b + 220·b^(−m/6 − 0.4879),  M_j(b) = b!/((b/m)!ᵐ·mᵇ).

j = 1 is conjecture 10. The condition on j is the same as k ≥ k₀(j), and k₀(j) ≤ 2400j + 36369.

- **What it adds.** M_j(b) is the probability of the same event for b independent uniform digits. At j = k it
  would be b!/bᵇ, the probability of niceness in the random-digit model. The theorem proves that model's
  prediction for exact balance at every coarse level of the alphabet, up to about b^(1/2328)/log b blocks. It says
  nothing at the level of single labels.
- **How rare.** For fixed j the event has probability of order b^(−(m−1)/2). At the top of the range it is rarer
  than any fixed power of b, still with exact asymptotics.
- **Also proved:** the same for every target vector within C√b of the centre (a local limit theorem for the vector
  of block counts), and sup|χ − χ_mod| ≤ 175·b^(−2m/3 + 0.012) for the characteristic functions.
- **Proof.** The conjecture-10 proof with a test function constant on blocks. The envelope and the L¹ norm grow
  by a factor m. On non-dyadic arcs the factor 0.96 becomes 1 − 1/(6m²); it has to depend on m, because for the
  rational 1/(b + 1) nothing better is possible. The threshold on Weyl sums becomes b^(−m) and the number of edge
  positions 233m + 8. The inversion is on the m-dimensional torus, with an exact identity for the shift caused by
  the edge digits. The binding condition is the L¹ one.
- **How it was checked.** As the conjecture-10 proof: the program director's line-by-line reading; an outside
  model as a hostile referee (every lemma correct; two slips repaired, a mis-stated logarithm inequality and a
  constant rounded down in its sixth digit, neither changing a statement); a separate agent that saw only the two
  proofs and ran experiments that could have falsified single steps (no error found). Sampling at b = 32 … 2048
  agrees with the model at j = 1, 2, 3 (`DAN12/C10J/probe_*.out`). **It rests on the conjecture-10 proof and its
  inverse theorem; it is not formalised and no human has read it.**

**In Lean (`PUSH24/L/ladder/`, 2026-12-12): m blocks, a wider range, a different counted set.** For every m ≥ 2
with m ∣ b and (m(⌊log₂ b⌋ + 5))^447 ≤ b, and every interval of n on which n² and n³ have fixed digit lengths w₂,
w₃ adding up to b, `Ladder.mainJ` proves: if C counts the n of the interval with (b − 1) | n² + n³, and X those of
them for which every block of b/m consecutive labels receives exactly b/m of the w₂ lowest digits of n² and the w₃
lowest digits of n³ (zero-padded), then |X − C·M| ≤ 2(m(4D)²/b)·C·M, with M = b!/((b/m)!ᵐ·mᵇ) (M_j(b) when m = 2ʲ)
and D = (37548(m + 4) + 2)(⌊log₂ b⌋ + 1); `mainJ_lower` gives X ≥ (m!/(2mᵐ))·C/√(b^(m−1)), and `mainJ_r` is a family
that trades the exponent 447 against D. These theorems count the congruence set of an interval, not A_b, and b
need not be even. The link to A_b is `Ladder.theoremJ_A`, a lower bound only, which needs in addition b even and
b mod 5 ≠ 1: (m!/(2mᵐ))·|A_b|/√(b^(m−1)) ≤ #{n ∈ A_b : every block receives exactly b/m of the digits of n² and n³};
the two-sided estimate through A_b is not proved in Lean. For m = 2ʲ and b = 2ᵏ the condition allows j up to about
k/447 (k/2328 for the written theorem), and any m dividing b is allowed; the smallest admissible ⌊log₂ b⌋ is 6064
for m = 2. No `sorry`, standard axioms; rebuilt and audited by an agent that did not write it, which found the
statements true as stated and these qualifiers necessary in any statement of them (`PUSH24/L/ladder/AUDIT.md`).

## A local limit theorem for the digit sum of n² and n³ (`DAN12/C10S/PROOF.md`)

**Theorem S (proved in writing, 2026-12-07; not in Lean).** Let b = 2ᵏ with k ≥ 36369 and 4 ∤ k, and for n ∈ A_b let
Σ(n) be the sum of all base-b digits of n² and n³. Σ(n) is a multiple of b − 1, and

  P(Σ = b(b − 1)/2) = (b − 1)·U_b(b(b − 1)/2)·(1 + ε),  |ε| ≤ 1.2·10⁷/b,

where U_b is the law of the sum of b independent uniform digits. Hence P(Σ = b(b − 1)/2) = √(6/(πb))·(1 + ϑ) with
|ϑ| ≤ 1.21·10⁷/b. The same holds at every s ∈ (b − 1)ℤ within C·b^(3/2) of the centre (C ≤ √(ln b)/5), with error
3.4·10⁴·(C + 1)/√b.

- **What it is.** A nice number has digit sum exactly b(b − 1)/2. The theorem gives the exact asymptotic share of
  roots that meet this necessary condition. With conjecture 10 and Theorem J it is a third exact event with the
  probability of the random-digit model, here times the lattice factor b − 1.
- **Literature.** Drmota, Mauduit and Rivat (2011) list the local limit theorem for the digit sum of polynomials
  of degree at least 3 in a fixed base as open. This is the statement in a growing base, for n² and n³ together;
  it does not answer the fixed-base problem. No prior work found (search of 2026-12-06; the referee knew of none).
- **Proof.** The conjecture-10 proof with the test function e(θd). On A_b the digit sum is ≡ n² + n³ ≡ 0 mod b − 1,
  so the characteristic function has period 1/(b − 1) and only |θ| ≤ 1/(2(b − 1)) is needed. There the transform is
  the constant's transform shifted by less than one cell. On non-dyadic arcs the threshold 1/(2b) has to become
  0.84/b; a new lemma gives every threshold up to 1/(b + 1), which is sharp. The inversion needs an explicit local
  limit theorem for sums of uniform digits (error 0.2001/N), proved in the file. The thresholds and constants of
  the conjecture-10 proof are unchanged.
- **Not done.** The digit sum of n³ alone (there the arcs at J/(b − 1) carry main terms) and bases that are not
  powers of two: remarks only.
- **How it was checked.** As the others: the program director's line-by-line reading; an outside model as a
  hostile referee (every lemma correct; one equality sign corrected to ≤ and seven cosmetic points, no statement
  changed); a separate agent that saw only the two proofs and ran experiments that could have falsified single
  steps (no error found; it also confirmed that the new non-dyadic lemma is sharp). Sampling at b = 32 … 512: the
  ratio to the prediction is 0.85, 0.92, 0.98, 1.00. **It rests on the conjecture-10 proof; it is not formalised
  and no human has read it.**

## The digit sum of P(n) for every integer polynomial of degree d ≥ 2, in every large base (`DAN12/C10U/PROOF.md`: one self-contained proof)

**Theorem (written proofs, 2026-12-10 for prime powers and 2026-12-11 for every base; no human has read them;
proved in Lean on 2026-12-11 exactly as stated here, `LEANC/digitsum-exact/`).** Let d ≥ 2 and P ∈ ℤ[X] of degree d with leading coefficient ℓ ≥ 1 and P(n) ≥ 0 for every integer n ≥ 0. Let
q be an integer with q ≥ B₀(d), where
B₀(2) = e^151.38, B₀(3) = e^946.23, B₀(4) = e^5650.73 (in general the root of ln q = 3g_d·ln(ln q + 4) with
g_d = (d + 1)e_d + 2d, e_d = (2/3)(4^(d−1) − 1)), and let ℓ ≤ q^a′ for an integer 0 ≤ a′ ≤ log₂ q. Let H ≥ 1 bound
the absolute values of the lower coefficients, m ≥ (dH)², w the number of base-q digits of P(m), R_P(k) the number
of residues x modulo q − 1 with P(x) ≡ k, and U_w the law of the sum of w independent uniform digits. Let
0 ≤ C ≤ 0.33·√(ln w) and |k − w(q − 1)/2| ≤ C·q·√w, and assume w ≥ q, or W_low ≤ w < q with (C + 1)D/√w ≤ 10⁻³. Then

  #{0 ≤ n < m : s_q(P(n)) = k} = m·R_P(k)·U_w(k)·(1 + η)(1 + ϑ),
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·q^(−1/2)·w^(−0.0465),  |η| ≤ (q − 1)/m,

and the count is 0 when R_P(k) = 0. **For fixed q and P the error tends to 0 as m → ∞.** For a prime power q,
D ≤ (1.9g_d + 6.7)·ln w for w ≥ q; for cubes (d = 3, a′ = 0) D = 228 for w ≤ q and D ≤ 67.6·log_q w + 190.1 beyond,
against 1874 and 563·log_q w + 1563 in the section below, whose statement this one contains. For a general base
D is replaced by D + ⌈λ_q·K₁⌉ − K₁, where λ_q is the largest of ln q/(v_p(q)·ln p) over the primes p dividing q
(1 for a prime power, at most log₂ q) and K₁ is a parameter of the proof (61 for cubes with w ≤ q): for cubes
228 becomes 167 + ⌈61·λ_q⌉, which is 370 for q a power of ten.

- **Where the proof is.** `DAN12/C10U/PROOF.md` (15,400 words, 2026-12-11) proves the theorem from scratch in one
  document: Theorem A (the inverse theorem for the top coefficient), Theorem B (an interval of n), Theorem C (the
  statement above; its remark shows that the cap a′ ≤ log₂ q may be replaced by w ≥ max(q, 2^a′)). It cites nothing
  but a list of classical facts in its appendix; the seven earlier files (`DAN12/C10/`, `C10S/`, `C10S3/`, `C10D/`) are
  its history. `check.py` beside it re-verifies every exact identity at toy size and every numerical inequality at
  its extreme parameters.
- **In Lean (2026-12-11): Theorem A, the inverse theorem for the top coefficient.** `LEANC/weyl-top/` (Lake package
  `WeylTop`, Lean v4.36.0, Mathlib v4.36.0, about 1,000 lines): `theorem WeylTop.top_coefficient_inverse` is the
  statement in bold under "The two observations" below, for every d ≥ 1, with the exponents (a_d, e_d, c_d, f_d)
  defined by the written recursion; also the closed forms 3e_d = 2(4^(d−1) − 1) and f_d = (d − 1)e_d + 2d, the
  table for d ≤ 6, and the four inequalities the application uses. No `sorry`; axioms `propext`,
  `Classical.choice`, `Quot.sound`. An agent that did not write it rebuilt it from the sources and compared the
  Lean statements clause by clause with the written ones: equivalent, nothing weakened, nothing vacuous
  (`LEANC/weyl-top/AUDIT.md`). Van der Corput's inequality for finite sums and the Vinogradov-type counting lemma
  are not in Mathlib and are proved there.
- **In Lean (2026-12-11): the digit-sum theorem with crude constants.** `LEANC/digitsum-crude/` (libraries
  `DigitSumCore` and `DigitSumCrude`, 5,200 lines, on top of the package above): `theorem DigitSum.crude_C`. Let
  d ≥ 2, g = 2e_d + f_d, and b ≥ 2^(2g(2⌈log₂ g⌉ + 3)), b ≥ 2^(2a_d + c_d + 4) (that is b ≥ 2^220, 2^1380, 2^8284 for
  d = 2, 3, 4); P ∈ ℤ[X] of degree d with leading coefficient 1 ≤ ℓ ≤ b^a′, P ≥ 0 on ℕ, lower coefficients bounded
  by H, m ≥ (dH)², w the number of base-b digits of P(m), D = 2g(⌊log₂ b⌋ + 2)(a′ + max(1, ⌈log_b w⌉) + 5),
  **w ≥ 10¹²·D²** and **|s − w(b − 1)/2| ≤ b√w/10**. Then, for n in {0, …, m − 1} and in {1, …, m}:

    #{n : s_b(P(n)) = s} = m·(b − 1)·ν(s)·U_w(s)·(1 + ϑ),  |ϑ| ≤ 4·10⁵·D/√w,  (b − 1)ν(s) = R_P(s)(1 + η), |η| ≤ (b − 1)/m,

  and the count is 0 when R_P(s) = 0. A second theorem, `crude_C_tendsto`, says that for fixed b and P the range
  condition holds and both errors fall below any ε for all large m. No `sorry`; axioms `propext`,
  `Classical.choice`, `Quot.sound`; Theorem A enters as the proved theorem of the package above, not as a
  hypothesis. **How it differs from the written statement, by design:** the window is a fixed 0.35 standard
  deviations, not C ≤ 0.33·√(ln w); the base thresholds are a little larger (2^218.4, 2^1365.1, 2^8152.3 as
  written); the error term is another one (larger for moderate w, smaller for very large w); the main term is
  left as U_w(s), without its Gaussian form; on the other side no bound a′ ≤ log₂ b is needed. It is a local
  limit theorem at the centre of the distribution, with an error that tends to 0 in a fixed base, checked by
  Lean's kernel. An agent that did not write it rebuilt both packages from the sources, compared the statement
  clause by clause with the design and with the written theorem (nothing weakened beyond the list above,
  nothing vacuous: at P = X², b = 2^220 the theorem applies from w ≥ 7.1·10²⁰ with ϑ ≤ 0.38), and tested the
  definitions on small cases inside Lean (digit sums, U_N, R_P, ν) (`LEANC/digitsum-crude/AUDIT.md`). The route
  differs from the written proof in nine places, each proved on paper first (`LEANC/BLUEPRINT.md` §4): among
  them a finite Fourier inversion instead of an integral, and an elementary proof that the law of a sum of
  uniform digits is flat near its centre, in place of a local limit theorem for it.
- **In Lean (2026-12-11): Theorems B and C exactly as written.** `LEANC/digitsum-exact/` (library `DigitSumExact`,
  4,100 lines, on top of the generic core of the package above): `theoremB_i`, `theoremB_ii`, `theoremB_iii`,
  `theoremB_bracket` (Theorem B of the written proof: n on an interval, with its parameters m₀, K₁, K₂, c_ρ, D,
  W_low as written), `theoremC` (the statement at the head of this section: the window C ≤ 0.33·√(ln w), the
  three error terms 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·q^(−1/2)·w^(−0.0465), the threshold B₀(d), both cases on
  w), `theoremC_large` (the remark that the cap a′ ≤ log₂ q may be replaced by w ≥ max(q, 2^a′)), `U_gaussian` and
  `epsU_le` (the explicit local limit theorem for a sum of N uniform digits, error ≤ 0.21/N), and every number of
  the written tables: the thresholds x₀(g_d) to two decimals for d = 2, …, 6 (151.37…, 946.22…, 5650.72…,
  32060.28…, 173188.47…), D = 228 for cubes in prime-power bases and 370 for powers of ten, W_low at 2^1366 and
  10^411. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`. **Two corollaries state the result in
  one line each:** for fixed d ≥ 2, q ≥ B₀(d), P and C ≥ 0, for every ε > 0 and all large m, for every k with
  |k − w(q − 1)/2| ≤ C·q·√w,

    |#{0 ≤ n < m : s_q(P(n)) = k} − m·R_P(k)·U_w(k)| ≤ ε·m·R_P(k)·U_w(k)   (`digit_sum_local_limit`),

  and the same with exp(−(k − c_w)²/(2σ_w²))/√(2πσ_w²) in place of U_w(k) (`digit_sum_local_limit_gaussian`).
  An agent that did not write the package rebuilt all three packages from the sources and tried to break the
  claim that the Lean statements say what the written ones say: Theorem B, Theorem C, the remark and the
  uniform-digit lemma are equivalent to the written text clause by clause (two clauses are stronger), the
  parameters agree symbol by symbol, an independent recomputation agrees with every number, and the hypotheses
  were discharged inside Lean for P = X³ at q = 2^1366 in both cases on w (`LEANC/digitsum-exact/AUDIT.md`). What
  has no Lean counterpart: the approximations written with "≈" and some intermediate remarks of the tables.
- **In Lean (2026-12-12): lower base thresholds.** **Corollary (`DigitSum.digit_sum_local_limit_pow2`,
  `digit_sum_local_limit_gaussian_pow2`, with the threshold discharged inside Lean): for every natural base
  b ≥ 2^40 (d = 2), b ≥ 2^237 (d = 3), b ≥ 2^1190 (d = 4), every P ∈ ℤ[X] of degree d with positive leading
  coefficient and P(n) ≥ 0 on ℕ, and every C ≥ 0: for every ε > 0 there is m₀ such that for all m ≥ m₀ and all s
  with |s − c_w| ≤ C·b·√w, |#{0 ≤ n < m : s_b(P(n)) = s} − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s)**, and the same with the
  Gaussian density in place of U_w(s); no parity, primality or monic condition. These are the least powers of two
  at k = 4 (2^39, 2^236, 2^1189 fail there). **With larger k, `digit_sum_local_limit_pow2_best` and
  `digit_sum_local_limit_gaussian_pow2_best` give the same for every natural base b ≥ 2^28 (d = 2), 2^166 (d = 3),
  2^848 (d = 4)** (the proof uses k = 40, 332, 1272; the least k at these bases are 40, 328, 1091; thresholds discharged inside Lean); 2^27, 2^165, 2^847 fail for every k
  (an exact argument of the audit, not a Lean statement). The price is the constant D, at the proof's k: 13399, 488655, 6339607 against
  1119, 4383, 17055 at k = 4, so the ε-form takes hold for much larger m; above 2^40, 2^237, 2^1190 the k = 4 corollary
  keeps the smaller D. For comparison, B₀(d) = e^151.38, e^946.23, e^5650.73 is
  about 2^219, 2^1366, 2^8153. `PUSH24/T/digitsum-low/` (libraries `WeylLow` and `DigitSumLow`,
  about 5,060 lines, on the three packages above): `DigitSum.low_C_written`, `low_C` and `low_C_dy` prove the explicit
  form of Theorem C with range conditions on w: for n in {0, …, m − 1} and in {1, …, m}, m ≥ (dH)² with H the
  height of the lower coefficients, the window C ≤ 0.33·√(ln w), the count is m·(b − 1)·ν(s)·U_w(s)·(1 + ϑ) with
  |ϑ| ≤ 25(C + 1)D/√w + 0.45·w^(−1/3), as in `crude_C`, provided W ≤ w and (C + 1)D/√w ≤ 10⁻³, for every base b with
  (ln b + 4)^(k·g) ≤ b^(k−1) for some integer k ≥ 2 and a **separate hypothesis** 2^(2a+c+4) ≤ b (in stage 3,
  5·2^(2a′+c′+4) ≤ b). Stage 1 uses κ = 1 − 1/k in condition (K) (g = 10, 46, 218 for d = 2, 3, 4); stage 2 adds a
  sharper top-coefficient inverse theorem, `WeylLow.invTopLow` ((a′, e′, c′, f′) = (3, 2, 13, 4), (25, 10, 39, 14),
  (117, 42, 141, 50): a, c, f smaller than in Theorem A, e the same; g = 8, 34, 134); stage 3 adds dyadic arcs
  (g = 6, 24, 92). The least ln b at k = 4, and in brackets the infimum as k → ∞ (not attained):

  | | d = 2 | d = 3 | d = 4 |
  |---|---|---|---|
  | Theorem C as written (B₀(d)) | 151.38 | 946.23 | 5650.73 |
  | stage 1 | 54.19 (37.18) | 362.04 (255.75) | 2243.21 (1610.29) |
  | stage 2 | 40.49 (27.63) | 251.25 (176.69) | 1278.67 (914.20) |
  | stage 3 | 27.64 (18.75) | 163.96 (114.62) | 824.24 (587.15) |

  The module `DigitSumLow/Headline` (1,116 lines, audited separately) adds, for each stage: the ε-form and the
  Gaussian form, character for character `digitsum-exact`'s `digit_sum_local_limit` and
  `digit_sum_local_limit_gaussian` with the hypothesis B₀(d) ≤ b replaced by the stage's two conditions on b
  (`digit_sum_local_limit_written`, `_low`, `_dy` and their Gaussian forms); and the explicit theorem for every
  w ≥ b (`low_C_written_large`, `low_C_large`, `low_C_dy_large`) under an extra explicit condition (R),
  4·10⁶·D₁²·(2 + 0.44·ln b) ≤ b and 4·W₁ ≤ b, which at k = 4 holds at the least admissible power of two in every row
  except stage 3, d = 2 (there from 2^47). D grows linearly in k and in ⌈log_b w⌉, so a smaller base costs a later
  range of w. The separate 2-power hypothesis is implied numerically by the first one (checked for d ≤ 8), not in
  Lean: it remains a hypothesis of the per-stage theorems, and is discharged in the corollary. The new paper arguments
  (Lemma V′, Theorem A′, the dyadic arcs) were checked by an independent reader before formalisation (no error;
  about 77,000 exact instances, 0 failures; `PUSH24/T/CHECK.md`). No `sorry`, standard axioms; rebuilt and
  audited by an agent that did not write it, which re-evaluated every threshold from the Lean hypotheses and found
  the theorems non-vacuous at powers of 2 and of 6 above each threshold (`PUSH24/T/digitsum-low/AUDIT.md`). A
  second audit of the added module found every claimed theorem proved on the standard axioms, the ε- and Gaussian
  forms identical to `digitsum-exact`'s apart from the hypothesis on b, and the corollary instantiated inside Lean at
  b = 2^40 + 1 and P = 3X² + X + 5; its one gap, that "least powers of two" held at k = 4 only, was
  closed by the module `DigitSumLow/HeadlineBest` (115 lines), audited with no error and no gap
  (`PUSH24/T/digitsum-low/AUDIT-HEADLINE.md`).
- **What is new against the cube theorem below.** Every degree and every integer polynomial: no condition on the
  common factors of ℓ with q or q − 1, none on the lower coefficients, no monotonicity. For cubes the base threshold
  falls from e^10812 to e^946.
- **The two observations behind it.** (1) The polynomial enters the cube proof in one lemma only, the one that
  turns a large exponential sum Σ e(α·P(n)) into "α is close to a rational with a small denominator"; everything
  on the digit side never sees P. (2) That lemma needs only the top coefficient, while the constants it had
  carried (78 and 232) were those of the second coefficient. For the top coefficient alone there is a two-step
  induction on the degree: **if |Σ_{m<M} e(P(m))| ≥ δM for a real polynomial of degree ≤ d with coefficient γ_d at
  m^d, then some 1 ≤ Q ≤ 2^(a_d)·δ^(−e_d) has ‖Qγ_d‖ ≤ 2^(c_d)·δ^(−f_d)·M^(−d)**, with (a, e, c, f) = (6, 2, 16, 6),
  (31, 10, 74, 26), (129, 42, 403, 134) for d = 2, 3, 4 and f_d = (d − 1)e_d + 2d (difference once, pigeonhole the
  denominator, a Vinogradov-type lemma; Dirichlet's lemma when M is small). No divisor bound enters. **This
  statement is known without explicit exponents:** it is Exercise 21 of T. Tao's notes *Equidistribution of
  polynomial sequences in tori* (2010; *Higher order Fourier analysis* §1.1), proved there by the same route, and
  Green–Tao (2012) control all coefficients; the classical versions with explicit exponents carry N^ε losses. What
  is done here is every constant and exponent, for every M and δ, which the application needs
  (`L7/2026-12-11.md`).
- **What it answers, with the qualifications a careful statement needs.** Problem 2 of Drmota, Mauduit and Rivat
  (2011), quoted in the next section, for: integer bases q ≥ B₀(d); P ∈ ℤ[X] with positive leading coefficient and P ≥ 0 on ℕ (integer-valued polynomials with
  rational coefficients are not covered: their residue law is different); k in the central window
  |k − c_w| ≤ 0.33·q·√(w·ln w); all sufficiently large m, effectively. Their own threshold exp(67d³(log d)²)
  (e^2183 at d = 3) bounds a different assertion, so a smaller number here is no contradiction; for large d ours
  grows like exp(c·d·4^d) and is far above theirs. **In Lean since 2026-12-12** (lower-thresholds bullet above): the
  ε-form holds for every base ≥ 2^166 for every P ∈ ℤ[X] of degree 3 with positive leading coefficient and P ≥ 0 on
  ℕ, and for every base ≥ 2^28 in degree 2.
- **What it does not.** Bases below B₀(d) in writing (in Lean the ε-form reaches every base ≥ 2^28, 2^166, 2^848 for d = 2, 3, 4, bullet above; nothing below those); tails outside the window; integer-valued rational
  polynomials; the count of digit vectors (conjecture 5), of which this is the one-dimensional analogue.
- **How it was checked.** The program director read it line by line (the induction against a derivation made
  before the prover's; every changed inequality recomputed). An outside model as hostile referee: the induction
  "correct", two numerical arguments repaired, the audit of what the cube proofs use "correct for the imported
  analytic steps". An independent agent that saw only the proofs re-derived the induction before reading it,
  listed every place where the three cube proofs use the cube or the size of a constant ("no place is missed"),
  and ran exact toy-scale experiments with adversarial polynomials (q·X³, (q − 1)X² + 1, non-monotone ones). Both
  found the same slip (one hypothesis of the abstract form), now repaired; the first version is kept. A sampling
  probe at bases 6–27 shows the main term's shape for nine polynomials of degrees 2–5 (`DAN12/C10D/SKETCH.md`).
  **The unified document was then read four ways** (2026-12-11): by the director line by line; by two independent
  agents who were allowed to open only that one file, one on the analytic half and one on the probabilistic half
  and the assembly (both: no error and no gap; a handful of slips); and by the outside referee (every numbered
  part "correct"; four sentences false as written on which nothing depended, and notation collisions, all
  repaired; the first version is kept). Consolidating also exposed four slips in the earlier files, none
  affecting a theorem.
  The step from prime powers to every base (2026-12-11) changes one lemma: a rational whose denominator has only
  primes of q is cleared by qⁱ only from i ≈ λ_q·K on, so the proof's edge must be longer. It was written by the
  director and read by one independent agent (no error found); the changed lemma was tested exhaustively by two
  independent programs at composite bases up to 2310.
  **All readers of the written proof were AI systems. Since 2026-12-11 the theorem does not rest on those
  readings: it is proved in Lean as stated.** What a human still has to check is that the Lean statements and
  the definitions they use (the two one-line corollaries and about sixty lines of definitions are enough) say
  what is claimed; that check has so far been made by AI agents only. The priority question (is it new) is
  untouched by the formal proof.

## The digit sum of cubes in a fixed base: an answer to Problem 2 of Drmota–Mauduit–Rivat for X³ in large prime-power bases (`DAN12/C10S3/PROOF-NX.md`, `PROOF-PRIMES.md`, `PROOF.md`)

**Theorem (written proofs, 2026-12-08 and 2026-12-09; no human has read them; not in Lean in this form, but contained, with better constants, in the theorem of the previous section, which is proved in Lean).** Let q be a prime
power with q ≥ B₀ = e^10812.159… ≈ 10^4695.66 (for q = 2ᵏ: k ≥ 15599). Let m ≥ 1, let w be the number of base-q digits
of m³, s_q(n³) the sum of the base-q digits of n³, R(k) the number of cube roots of k modulo q − 1, and U_w the law
of the sum of w independent uniform digits. Let 0 ≤ C ≤ 0.33·√(ln w) and |k − w(q − 1)/2| ≤ C·q·√w, and assume w ≥ q,
or W_low(1, q) ≤ w < q with 1874(C + 1)/√w ≤ 10⁻³ (W_low(1, q) = 3748 + 471·⌈88.4·log₂ q⌉). Then

  #{1 ≤ n ≤ m : s_q(n³) = k} = m·R(k)·U_w(k)·(1 + η)(1 + ϑ),
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·q^(−1/2)·w^(−0.0465),  |η| < q^((4−w)/3),

with D = 1874 for w ≤ q and D ≤ 563·log_q w + 1563 beyond; and the count is 0 when k is not a cube residue modulo
q − 1. **For a fixed base q the error tends to 0 as m → ∞.** (U_w(k)·σ_w·√(2π) = e^(−(k−c_w)²/(2σ_w²)) + r with
|r| ≤ 0.21/w, c_w = w(q − 1)/2, σ_w² = w(q² − 1)/12.) The same holds for sub-intervals of length at least m/q.

- **What it answers.** Drmota, Mauduit and Rivat, *The sum-of-digits function of polynomial sequences* (J. London
  Math. Soc. 84 (2011)), prove Σ_{n<x} e(α·s_q(P(n))) ≪ x^(1−σ) for a prime q ≥ q₀(d) not dividing the leading
  coefficient, with a constant that depends on α, and state: "Problem 2. For any integer valued polynomial P of
  degree d and for any integer k close to ((q − 1)/2)·d·log_q x, give the number of integers n ≤ x such that
  s_q(P(n)) = k. […] as the estimate (2.1) is not uniform in α Problem 2 remains open for d ≥ 3." The theorem above
  is that count for P = X³ in the stated bases (their centre differs from ours by at most (q − 1)/2).
- **What it does not.** (Since 2026-12-10 the section above covers other polynomials and bases down to e^946; since 2026-12-12 its ε-form holds in Lean for cubes from 2^166.) Bases below that; bases that are not prime powers; values of k outside the central window.
- **Is it new?** A literature search on 2026-12-09 (their preprint read in full; the list of 52 citing papers;
  arXiv to August 2026; `L7/2026-12-09-dmr-problem2.md`) found no local limit theorem for s_q(P(n)), deg P ≥ 3, in
  any base, and no bound uniform in α; the nearest is Spiegelhofer's result on the parity of the binary digit sum
  of cubes (2023). The outside referee knew of none. **That is a negative search, not a priority determination.**
- **Why it works in a large fixed base.** The Fourier transform of e(θ·digit sum) has L¹ norm N^(3·ln(ln q + 4)/ln q),
  a small power of N when q is large; the proof only ever sums that mass over arcs, where an inverse theorem for
  cubic Weyl sums (known, Green–Tao 2012; proved here with explicit constants) confines the frequencies; a single
  condition on the base, 1164·ln(ln q + 4) ≤ ln q, makes the arcs' mass lose against the saving, uniformly in θ. The
  parameter A of Theorem S₃ may be taken as log_q w, which is how the fixed base is reached.
- **The chain of proofs and how each link was checked.** (1) the conjecture-10 proof (inverse theorem, arc mass);
  (2) Theorem S₃ (n with w-digit cubes, q = 2ᵏ, w ≤ q^A); (3) prime-power bases and the fixed-base corollary; (4) all
  n ≤ m. Links 1–3 were each read by the program director, by an outside model as a hostile referee, and by an
  independent agent with experiments that could have falsified single steps; link 4 by the director and an
  independent agent (its route was the referee's suggestion). Repairs so far were of roundings and justifications,
  never of a statement. **All readers were AI systems.** The theorem of the section above, which contains this
  one with better constants, is proved in Lean since 2026-12-11 (`theoremC_d3` there is the cube case). Since
  2026-12-12 the ε-form for cubes holds in Lean for every base ≥ 2^166 (every P ∈ ℤ[X] of degree 3 with positive
  leading coefficient and P ≥ 0 on ℕ; `PUSH24/T/digitsum-low/`, section above); this says nothing new about the
  written proofs.

## The digit sum of cubes alone, in bases as small as a power of log N (`DAN12/C10S3/PROOF.md`)

**Theorem S₃ (proved in writing, 2026-12-08; not in Lean).** Let b = 2ᵏ with k ≥ 15599, let A ≥ 1, and let n be
uniform on the integers whose cube has exactly w base-b digits, with W_low(A, k) ≤ w ≤ b^A (W_low(1, k) ≈ 41,636·k).
Let s₃(n) be the sum of the base-b digits of n³, ν(s) = P(n³ ≡ s mod b − 1), and U_w the law of the sum of w
independent uniform digits. For every integer s within C·b·√w of w(b − 1)/2, C ≤ 0.33·√(ln w):

  P(s₃(n) = s) = (b − 1)·ν(s)·U_w(s)·(1 + ϑ),  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·b^(−1/2)

if s is a cube residue modulo b − 1 (D = 1874 for A = 1; it needs (C + 1)D/√w ≤ 10⁻³), and P(s₃(n) = s) = 0 if it is
not.

- **The range of bases.** With N = b^(w/3): every b = 2ᵏ with max(2^15599, (3 ln N)^(1/A)) ≤ b ≤ 2^√(3·log₂ N/c₃(A)),
  c₃(1) = 45855.4. So the base may be as small as an arbitrarily small power of log N, and as large as
  exp(c·√(log N)).
- **What it is.** The local limit theorem for the digit sum of cubes, on an interval of n, in a growing base. In a
  fixed base it is listed as open (Drmota, Mauduit and Rivat 2011, for polynomials of degree at least 3); this
  section's range (w ≤ b^A with A fixed) is for growing bases; the fixed-base reading and prime-power bases are in
  the section above (added 2026-12-09).
- **The structure.** The digit sum is ≡ n³ modulo b − 1, so its law lives on the cube residues modulo b − 1, and
  (b − 1)ν(s) is the number of cube roots of s (to within 2b^(1−w/3)).
- **Proof.** The conjecture-10 machinery with the test function e(θd), n on an interval. The characteristic
  function is not periodic here; the model is a sum over J of b − 1 terms, the J-th carrying the character
  e(J·n³/(b − 1)), and its inversion is exact. For each frequency at most one J matters (a dichotomy for rationals
  against the fixed points J/(b − 1) of x ↦ bx), and the other b − 2 model terms are bounded by a Dirichlet kernel.
  **The number of digits decouples from the base** because the Fourier mass is only ever summed over arcs, never
  over all frequencies; that is what gives w up to b^A. The threshold k ≥ 15599 is again the L¹ condition and does
  not depend on A.
- **Not proved.** w below W_low (about 4·10⁴·log₂ b digits for A = 1): there the written argument stops; no claim
  either way. Bases that are not powers of two.
- **How it was checked.** As the others: the program director's line-by-line reading; an outside model as a
  hostile referee (every lemma correct; two constants rounded in the unsafe direction, repaired, no statement
  changed); a separate agent that saw only the three proofs and ran experiments that could have falsified single
  steps (no error found). Sampling at b = 32, 64, 128 with 30 to 480 digits: the distance between the sample and
  the predicted law halves when the number of digits is multiplied by 4 (0.084, 0.042, 0.025 at b = 64), against
  0.86 for a model without the cube-residue factor. **It rests on the conjecture-10 proof's inverse theorem (a
  known result without explicit constants); it is not formalised and no human has read it.**

## Conjecture 9 holds: 2,349 pandigital cubes against 2,338.16 (`CUBE/`)

P₃(27) + P₃(28) + P₃(30) = 97 + 1,743 + 509 = 2,349, a ratio of 1.005 to E₃, inside the window [0.9, 1.1]. So
`Niceness.conj9` is true. The 27 % shortfall at bases 10 to 24 does not continue.

| base | candidates N(b) | pandigital cubes | E₃(b) | ratio | one-repeat near misses |
|---|---|---|---|---|---|
| 26 (check) | 242,819,386,475 | 369 | 384.32 | 0.960 | 382 |
| 27 | 195,528,140,641 | 97 | 112.03 | 0.866 | 125 |
| 28 | 7,181,322,244,728 | 1,743 | 1,728.83 | 1.008 | 1,792 |
| 30 | 13,808,714,635,451 | 509 | 497.29 | 1.024 | 491 |
| 27 + 28 + 30 | | **2,349** | **2,338.16** | **1.005** | 2,408 |

- **A band fixed before the count** called the result on the model if the total fell in 2,241 to 2,435 (2σ) and
  a real deficit below 2,193. It is on the model; the 95 % interval for the ratio is 0.96 to 1.05.
- **Near misses.** A cube with one repeated digit and the right digit sum repeats 0 and misses b−1, or the
  reverse. The two kinds are not equally likely: 1,303 repeat b−1 against 1,105 that repeat 0, because zeros are
  scarce among a cube's low digits. A class model with the true low three digits predicts 1,274.8 and 1,074.0.
- **Hits per one-repeat near miss** are 0.975 against the model's 0.995. In the cube setting the last repeat is
  repaired at the fair rate, a data point for conjecture 1.

**How it was checked.** The counter (`CUBE/src/pcube.c`) was written without reading `pandigital_cubes.c`. It
reproduces the published base 24 (18 hits, 27 one-repeat) and base 26 (369), and E₃ to the last digit. It agrees
with a separate Python reference on 25 windows. Every one of the 5,508 listed hits and near misses
(`CUBE/runs/hits_b*.txt`: n, then 0 hit, 1 repeats 0, 2 repeats b−1) was re-verified with exact integers.

## Conjecture 8 holds, and the last step is the only one off the model (`DAN12/C8/`)

Q₁(26) = 3,651 and Q₁(30) = 50,820, so m(m−1)Q₀/(4Q₁) is 0.972 at base 26 and 0.895 at base 30, with 0.971 at
base 24. All three are inside [1/2, 2], so `Niceness.conj8` is true. The published Q₀ = 91 and 866 were
reproduced.

| level j | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| Q_j(26) | 91 | 3,651 | 25,944 | 53,086 | 35,740 | 7,370 | 350 | |
| Q_j(30) | 866 | 50,820 | 512,228 | 1,626,807 | 1,897,900 | 823,089 | 118,028 | 3,797 |
| Q_j(30), predicted before the count | 926.9 | 50,667 | 513,542 | 1,628,876 | 1,899,745 | 826,206 | 118,696 | 3,755 |
| counted ÷ predicted | 0.934 | 1.003 | 0.997 | 0.999 | 0.999 | 0.996 | 0.994 | 1.011 |

- **Fair labels alone are 15 % off.** They predict 5,887,409 pair-balanced roots at base 30; the count is
  5,033,535. Every step ratio Q_(j−1)/Q_j from j = 2 to 7 is 0.95 to 0.97 of the fair value R_j, not 1.
- **An edge model fixes that** (`DAN12/C8/model/`). Take the true joint law of the low three digits of n and n²,
  and of their leading three digits; treat the rest as uniform; multiply by b−1 for the digit-sum class. Frozen
  with a checksum before the base-30 count, it predicted the total to 0.18 % and every level from 1 to 7 within
  0.6 %. With one leading digit instead of three the model is 0.9 % off at base 30 and 1.6 % off at base 26.
- **The last step is 2.1σ low.** The model puts Q₀/Q₁ at 0.960 of the fair value; the count gives 0.895 ± 0.031.
  The whole gap is Q₀(30) = 866 against 926.9. The conjectures repository's D1 report shows the same shortfall at this base and none when
  all bases are pooled.
- **For conjecture 1:** no penalty for completing the last pair is supported, about 6 % cannot be excluded, and
  nothing near the fourfold allowance appears in this setting. Base 32, with 3.4 × 10¹⁴ candidates and 1,594 expected exact hits (prediction frozen before the count), is being counted since 2026-12-10 (`C1/`, `EXPERIMENTS.md` C1.0) to decide a penalty of a few percent. [finished 2026-12-16: C1.1, next paragraph]

**The base-32 count (2026-12-16; `C1/runs/`).** (measured: exact count, one program validated beforehand, one machine; roots re-verified by separate code; no second full count). The base-32 count for (n, n²) is finished: 338,267,855,850,524 candidates (equal to the exact count), 15,151,068 pair-balanced roots, Q₀ = 1,640, Q₁ = 96,384; R(32) = m(m − 1)·Q₀/(4·Q₁) = 1.0209 ± 0.0254, inside [½, 2]. Last step against the model frozen before the count: 1,640 against 1,594.03 (1.0288 ± 0.0247); pooled with base 30, 2,506 against 2,520.89 (0.9941 ± 0.0200). Verdict by the rule fixed beforehand: no deficit at the level measured. Data at one base; the conjecture (large b = 2ᵏ) stays open. The frozen model is not exact at the 0.1 % level (levels 3, 4, 5 are 0.12–0.16 % above it, the total z = +4.83; level 8 is 312 against 337.0); the step ratios counted/fair for j = 2 … 6 are 0.990–0.992, the model's 0.991. A penalty of a few percent at the last step is now bounded by the pooled interval (not below 0.954 at 2 σ under the frozen model); a fourfold penalty is excluded at base 32 as at base 30.

**How it was checked.** The counter was written without reading `pair_counts.cpp`. It reproduces (Q₀, Q₁) at
bases 12, 14, 18, 20 and 24 and the 7,617,937,806 sieve-passing roots at base 24. Candidate totals equal the
exact counts, 68,478,897,012 and 33,288,397,862,502. All 55,428 level-0 and level-1 roots were re-verified with
exact integers (`DAN12/C8/runs/`).

## Conjecture 12: checked in every base up to 1,000,000 (`DAN12/C12/`, `PUSH24/XII6/`)

**Result (a computation, not a proof for every base).** In every base b ≤ 100,000 the only nice root made of u
copies of a followed by v copies of c is 69 in base 10. Known before: bases ≤ 256, and 512 (D. Zelenskii).

**The reduction that makes it cheap.** Write m = b − 1 and L = u + v.

1. *Low end, exact.* n ≡ c(bᵛ − 1)/m (mod bᵛ), so the low v digits of n² and n³ depend on (c, v) only: they are
   the carry sequences with coefficients c²(j + 1) and c³·C(j + 2, 2). Let J(c) be the largest v for which those
   2v digits are distinct.
2. *High end, forced.* n/bᴸ = a/m − δ with |δ| ≤ b⁻ᵘ, and bᵏ(a/m)² is at distance at least 1/m² from the integers,
   so the first u − 3 digits of n² are those of (a/m)²; in the same way the first u − 4 digits of n³ are those of
   (a/m)³. Let K(a) be the largest u for which these are distinct.
3. A nice root needs v ≤ J(c) and u ≤ K(a), hence J(c) + K(a) ≥ L. Both are properties of a single digit and cost
   about b^1.5 steps per base in all.

**What the run shows.**

- 30,157 words pass both ends and the digit-sum congruence and get an exact check, 144 of them above base 400,
  the last at b = 99,532. None is nice except 69.
- **Short runs are not where the difficulty is.** When one run is short the other is long, and a long run fails
  at its own end. For a typical digit J and K are of order √b.
- **The hard digits are those whose cube is nearly a simple fraction of m.** The extreme case is c³ ≡ −8 (mod m),
  for example c = b − 3: in 439 of the 6,400 bases between 1,000 and 9,000 (all of them with b ≡ 1 mod 4)
  J(b − 3) equals (b − 1)/8 − 2 or (b − 1)/8 − 2.5, which is 0.625·L, and K behaves the same. Also seen: c³ ≡ ±9
  and 2c³ ≡ −27. In 2.5 % of the bases from 30,000 to 100,000 (6.6 % from 1,000 to 3,000) a pair a ≠ c of such
  digits passes both ends (J + K up to 1.25·L); the digit-sum congruence removes most of them and the rest fall
  only to the full check. So a proof for every base has to treat these families through the middle digits or a
  collision between the two ends; two lemmas about single digits are not enough.

**How it was checked.** The fast program (C, exact integer recurrences, 21 minutes on an Apple M4) agrees with a
slow big-integer version on all 64,320 values of J at bases ≤ 400, and its candidates contain the slow version's
survivors in every one of those bases. An independent second implementation reproduces max J, max K and the
candidate list exactly at 27 bases between 454 and 99,532 (5 chosen, 22 random). Every candidate was checked for
niceness by two independent programs. At the time, at the other bases above 400 the candidate enumeration had
one implementation; since 2026-12-13 a second, independently written program reproduces every candidate word at
every base 101–100,000 (below, "A second program for the computation").

**An explicit bound for every base: contributed by Lumen (written proof, checked twice here, 2026-12-14;
`contrib/lumen/c12-effective/`, pull request 4; reports `contrib-checks/pr4/`; not in Lean as a whole).** In the
wording of the two referee reports: there is no nice two-run number [a]^u[c]^v in any base with m = b − 1 ≥ 10^(10⁹),
for every 1 ≤ a ≤ m, 0 ≤ c ≤ m and u, v ≥ 1 (a = c and c = 0 included) and every factorisation of b − 1. The method:
the digits of n² and n³ split into linear parts (squares, and cubes whose quadratic term vanishes modulo m), whose
complement in the alphabet is a 0/1-valued function f; the linear parts have a small ℓ¹ bound for their Fourier
coefficients; each significant mode of the quadratic part carries a rational frequency of small height; exact
relations of length at most four between these frequencies give a chain rule at a single coefficient; and the
polynomial 3x² − 2x³ applied to the large modes of the 0/1-valued f gives the contradiction. Nothing is cited and no
computation is part of the proof. Two Lean files verify components (the chain rule and the lifting steps); the whole
argument is on paper. Referee A recomputed every explicit constant exactly (35 comparisons; the binding inequality is
m ≥ H⁸⁵⁰ at H = T¹⁰⁰⁰⁰, and the argument as written works from about 10^(6.28·10⁸)), compiled the Lean files (standard
axioms only) and compared each statement with its use, checked the exact identities on about 1.15 million digit
positions of real words with no failure, and the niceness-free bounds on 24 words up to b = 99,994; referee B
re-derived the assembly and tested the mechanism on words with b − 1 = 3·prime at b ≈ 10⁴ and 10⁶. Their gaps (the
linear ℓ¹ estimate written only as a sketch; the polynomial extension in the shift bound; the zero-phase case;
disjointness of junction groups in one case; c = 0 and other degenerate digits; an error term in §4), each closed in
the reports, have been sent to the contributor to write into the text; their slips change no constant. Not checked:
anything at sizes where the thresholds bite (impossible), a certified-precision Fourier computation, and the match
with the conjectures repository's Lean statement. A third reading of §3.1–§3.2 and their use in §4
(`contrib-checks/pr4/CHECK-C.md`, by a reader who had not seen the two reports) found no error, supplied nine one-line
steps and saw no violation in its own experiments on 70 real two-run words; it does not cover the rest, so the label
stays "checked twice". Conjecture 12 is thereby reduced to finitely many bases: none with b
− 1 ≥ 10^(10⁹) (contributed, checked twice; lowered to 10^8,000,000 by the contribution recorded below); every base ≤ 1,000,000 by exact computation; in between, only the
families already recorded (prime b − 1 from 6,880,923, and in Lean from 2²⁴; 9·prime from 10⁶; 3·prime from
3,700,000). Conjecture 12 itself stays open: the range between the computations and 10^(10⁹) is far beyond any
enumeration, and a bound small enough for a computation to meet is open (`OPEN.md`). A separate contributed proof of a positive deficit in every sufficiently large base, without an explicit bound (pull request 2), is recorded in the next paragraph. The contributor's revised text (`contrib/lumen/c12-revisions/effective/`, pull request 9) was
reviewed here (`contrib-checks/pr9/REVIEW.md`): a faithful incorporation of the three reports, no statement, threshold,
exponent or constant changed, the repaired `audit.py` sound; a formaliser should use the revised text.
**In Lean, audited (2026-12-15; package `F12B/conj12b/`).** `F12B.conj12_large`: for every b ≥ 10^(10⁹) + 1, u, v ≥ 1,
a ≠ c, a ≠ 0, a, c < b, if `Nat.digits b n = List.replicate v c ++ List.replicate u a` then n is not nice; and
`conj12_above`, the repository's `Niceness.conj12` verbatim plus the hypothesis `10 ^ (10 ^ 9) + 1 ≤ b`. Nineteen
modules, 6,630 lines, no `sorry`, standard axioms only; the contributor's `Chain.lean` and `Lift.lean` are in it
verbatim; the design was refereed (no statement wrong) and the proofs were made here in twelve legs, with no
statement changed and no hypothesis added. An independent audit (`F12B/conj12b/AUDIT.md`) rebuilt it on a separate
checkout and compared the statements with `Niceness.conj12` clause by clause: **`conj12` itself is not proved**; the
auditor proved in Lean that it reduces to the bases 2 ≤ b ≤ 10^(10⁹), and that the package also gives the written
theorem with a = c allowed. The proof bodies were not read by the auditor (the kernel checks them). It does not cover
the lower threshold 10^8,000,000 below, which is a written proof.
**In Lean from 10^5,592,406 + 1 (2026-12-15; package `F12C/conj12c/`; audited).** `F12C.conj12_ge`: for every
e ≥ 5,592,406 the statement of `F12B.conj12_large` with 10^e + 1 ≤ b in place of 10^(10⁹) + 1 ≤ b. It is not a
formalisation of the contributed lower threshold below (which uses a different estimate and stays a written proof);
it is the Lean proof above re-run with two changes designed here (a Frequency lemma with a tightening step and a binary
obstruction with separate parameters, under one scale). There is no written proof at this threshold: the Lean theorem
is the statement. Eight modules, 2,431 lines, no `sorry`, standard axioms only; the design was refereed on paper (all
39 statements sound, 2.39 million exact ledger checks). An independent audit (`F12C/conj12c/AUDIT.md`) rebuilt it,
found it token for token the statement above with the new threshold, and compiled that `conj12` reduces to the bases
2 ≤ b ≤ 10^5,592,406; `conj12` itself is not proved. The auditor observes, with its own compiled lemma as the only
support, that the package's lemmas would reach about 10^5,050,445 (the stated bound uses a crude estimate); the claim
stays 10^5,592,406 + 1.
No human has read it.

**A positive deficit in every large base: contributed by Lumen (written proof, checked twice here, non-effective,
2026-12-14; `contrib/lumen/c12-continuity/`, pull request 2; reports `contrib-checks/pr2/`; not in Lean as a whole).**
In the wording of the two referee reports: there are δ > 0 and B (neither computed) such that for every b ≥ B every
two-run word n = [a]^u[c]^v of length u + v = ⌈b/5⌉ (1 ≤ a ≤ b − 1, 0 ≤ c ≤ b − 1, u, v ≥ 1; equal digits and a run of
length one included) has at most (1 − δ)·b distinct digit values among the digits of n² and n³; in the form proved: no
sequence of bases b → ∞ with two-run words, L/(b − 1) → 1/5 and D/b → 1. Hence at most finitely many bases have a nice
two-run number; this was already known with an explicit bound from the previous paragraph, and this proof is
independent of it and gives a deficit, not only non-niceness. The method: segment formulas for the digits; linear and
quadratic digit progressions; joint limiting laws in residue and normalised digit by a torus (Weyl-type) criterion;
continuity of the total quadratic density across arcs and neighbouring classes; and a contradiction with a
near-permutation, the last step proved in Lean conditionally on the limiting laws. Four Lean files verify components;
the limiting argument is on paper. Referee A checked that every subsequence extraction and case split is exhaustive
and in a non-circular order, the exact formulas on 1,434 words in 35 bases (no failure), compiled the Lean files and
compared them with their use, and matched the limiting laws against empirical laws at b ≈ 10⁴ and 10⁵ (the seam to b ≈
10⁷); referee B traced the argument on the slow classes (it predicts no hit inside the collision-free ends, and none
is observed) and reproduced laws (7) and (9) on nine real words. Their gaps (all expository: independence by
subdivision, finite-m constants against limits, the scope of the linear blocks, the count of negligible positions, the
Lean modelling of one extraction) are closed in the reports and have been sent to the contributor; their slips change
nothing. Not checked: any value of δ or B (none is claimed; an explicit B would be astronomically large), the
contribution's own programs, the match with the conjectures repository's Lean statement. Measured by referee A (exact
counts): the largest D/b over two-run words is 0.941 at b = 17, 0.812 near b = 100, 0.789 exhaustively for 150 ≤ b ≤
200, 0.714 on 34 bases between 10³ and 3·10⁴ (slow-class search), 0.6975 on the 578 words through the congruence and
0.7015 on the 72,702 words of the end-passing pairs of the exact run between 10⁵ and 10⁶; by referee B: exhaustive
minimum deficit 0.245·b at b = 200, and class-word deficits at least 0.30·b up to m ≈ 3·10⁵. Conjecture 12 stays open
(finitely many bases, far beyond enumeration). The contributor's revised text
(`contrib/lumen/c12-revisions/continuity/`, pull request 9) was reviewed here (`contrib-checks/pr9/REVIEW.md`): a
faithful incorporation of the reports, no statement, hypothesis or constant changed; a formaliser should use the
revised text. No human has read it.

**A lower threshold with an explicit deficit: contributed by Lumen (written proof, checked three times here, 2026-12-14;
`contrib/lumen/c12-density/`, pull request 12; reports `contrib-checks/pr12/`; not formalised).** In the wording of the
two reports: for m = b − 1 ≥ 10^8,000,000 (any factorisation), L = ⌈b/5⌉, 1 ≤ a ≤ m, 0 ≤ c ≤ m, u, v ≥ 1, u + v = L,
the root [a]^u[c]^v has D ≤ (1 − 10^(−700,000))·b; hence no nice number whose root has at most two runs in any base
with b − 1 ≥ 10^8,000,000. Both referees: proved as stated, no gap, slips only; both note that the conditions close
from about 10^7,692,000, and the stated threshold is what is recorded. A third reading (`contrib-checks/pr12/CHECK-C.md`)
found no gap and that the inequality actually binding needs only m ≥ 10^7,445,856. The Lean files prove auxiliary lemmas only. No
human has read it.

**The lowest threshold so far: b − 1 ≥ 10^72,000, contributed (written proof by Lumen, checked three times here, 2026-12-15;
`contrib/lumen/c12-bridge/`, pull request 24; reports `contrib-checks/pr24/`; not formalised).**
In the wording of the two reports: for m = b − 1 ≥ 10^72,000 (any factorisation) every two-run word of length ⌈b/5⌉
(degenerate words included) has D ≤ (1 − 10^(−12,000))·b; hence no nice number whose root has at most two runs in those
bases. Both referees found the same binding inequality with their own exact ledgers (the additivity of lifts, log₁₀ m >
70,844.6); the stated threshold is what is recorded. The linear lemma it imports from the 10^8,000,000 proof was not
re-derived by these two referees (it was checked three times there); a third reading traced every imported lemma at
the new parameters, and all three readings rest, for the ℓ^(101/100) linear lemma, on the three reports of that proof. The order is now 10^72,000 (written, checked twice)
< 10^5,592,406 + 1 (Lean, audited) < 10^8,000,000 (written, checked three times; superseded in range by both). No human
has read it.

**Beyond conjecture 12: the number of runs of a nice number (two contributed theorems by Lumen, each checked three
times here, 2026-12-14/15; not formalised).** These are not the repository's conjecture 12, which is about two runs. (1) `contrib/lumen/
bounded-runs/` (pull request 14, reports `contrib-checks/pr14/`), qualitative: for each k ≥ 1 there are ε, δ > 0 and B
(not computed) such that for b ≥ B every n with exactly ⌈b/5⌉ digits whose k longest maximal constant runs cover at
least (1 − ε) of its digits has D ≤ (1 − δ)·b; so for b ≥ B_k a nice number has more than k runs. Both referees:
proved as stated, at the rigour of the deficit theorem above. (2) `contrib/lumen/run-growth/` (pull request 16, reports
`contrib-checks/pr16/`): a nice number in base b whose word has k ≥ 1 maximal constant runs has
b − 1 < 10^(10^(30(k+1)³)) (k = 1: 10^(10^240); k = 2: 10^(10^810), weaker than the two-run bounds). Both referees:
proved, with six one-line gaps filled between the two reports, no constant changed; both find that about 20(k+1)³
would do in place of 30(k+1)³ (a third reading: about 11(k+1)³ at k = 1, tending to 2(k+1)³). Third readings of both
(2026-12-15) found them proved, with one more one-line gap filled in (2). Both are now made explicit, in a contributed proof
checked twice (2026-12-15, `contrib/lumen/run-deficit/`, `contrib-checks/pr22/`): (1) holds with ε = δ = 1/Z and B = Z + 1,
Z = (10^(10K))^(10000^R), K = k + 1, R = C(K+2, 3); and in (2) the constant 30 becomes 9/4: log₁₀log₁₀ of the bound is
4·C(k+3, 3) + log₁₀(10(k+1)) ≤ (9/4)(k+1)³ (17.30, 41.48, 81.60 for k = 1, 2, 3). It uses neither (1) nor the lower threshold above. No human has read them.

**A partial theorem for the main slow family (written proof, checked twice (second reading 2026-12-15), 2026-12-12; not in Lean; it relies on the computation above for bases up to 100,000; it does not settle the conjecture).** From
`PUSH24/XII2/PROOF.md` §0 and §5, with m = b − 1 and [a]^u [c]^v the number of u digits a followed by v digits c:
"Let 4 | m, M = m/4. F(m) is the set of x = 2r with 0 < r < 2M and r³ ≡ t (mod 2M) for some t ∈ {±1, ±2}; put
p = (r³ − t)/(2M) ∈ ℤ." (Then x³ = P·m + τ with τ = 8t ∈ {±8, ±16} and 4 | P; t_x and p_x are the t and p of the
digit x.) "Let 𝓔 be the set of M ≥ 25,000 such that, with e = v₂(M) and Q = M/2^e: (a) e is odd; (b) Q is
squarefree and every prime factor of Q exceeds √M/8; (c) some prime factor of Q is ≡ 1 (mod 3); (d) if e ≥ 3 then
2^e > √M/8."

  **Theorem M.** "Let b be any base and suppose n = [a]^u [c]^v is nice with a ≠ c both in F(m) (the g = 4,
  τ ∈ {±8, ±16}, 4 | P families). Then b > 100,001, M = m/4 ∈ 𝓔, t_a, t_c = ±1, and: if v₂(M) = 1, both p_a and p_c
  are odd (so neither digit is 2, and a + c ≠ m); if v₂(M) ≥ 3, both are even and neither digit is 2 or m − 2."

So outside 𝓔 no nice two-run root has both digits in F(m), in any base; for such pairs τ = ±16 is impossible in every base,
and so is a + c = m. **What Theorem M left open:** 𝓔 itself, which is infinite (it contains M = 2P for every prime P ≡ 1 mod 3 above
12,500) and holds 36,820 of the 975,001 values M in [25,000, 10⁶] (3.8 %); for M = 2P the theorem leaves exactly
three admissible digits and at most 12 words per base. For this family 𝓔 is now closed by Theorem M2 below. Pairs with a digit outside
F(m) (the slow families with gcd(x², m) = 9, 3 or 8, and the rest) are not covered. The route comes from an outside
consultation (`ADVISOR/2026-12-12-c12.md`): its 2-adic digit-sum lemma is proved here and its reflection walls in an
effective form; its inverse theorem, phase strip, cross-end conic and three-intercept lemma are not used, and a step
of the last is unproved. Before the proof, a kill test on the hole the consultation left (c = m − 2 at the low end,
M = 2P) found no word escaping in 9,499 family words up to base 20,000 (`PUSH24/XII2/KILLTEST.md`). An independent
checker found the theorem sound given the reduction and the computation above: no error, no gap the theorem depends
on, five slips, since repaired (the first version is kept as `PUSH24/XII2/PROOF-v1.md`). It re-derived the
reduction, re-checked the theorem directly in every relevant base up to 100,001 (19,998 bases, 3,394,989
end-passing words, none nice) and the wall lemmas on 1.68 million walls (`PUSH24/XII2/CHECK.md`); it did not re-run
the computation for words with a digit outside F(m). No human has read it.

**Theorem M2: the main slow family in every base (written proof, checked twice (second reading 2026-12-15), 2026-12-12; not in Lean; it relies on the computation above for bases up to 100,000, on Theorem M and on a finite certificate; it
does not settle the conjecture).** From `PUSH24/XII2/PROOF2.md`: "**Theorem M2.** In every base b, no nice two-run
number [a]^u [c]^v has both digits a ≠ c in F(m) (the g = 4, τ ∈ {±8, ±16}, 4 | P family of `PROOF.md` §0). There is no
residual range." This closes the exceptional set 𝓔 of Theorem M for this family. The proof: Lemma T (a transverse
wall sweep) reduces 𝓔 to M = 2P with P prime; Lemma Sq writes the square's digits on four segments as lifted
progressions; Lemmas Λ, Cov2 and Cov3 cover the resulting planes by an Eisenstein ideal lattice of norm P; Lemma Ω
kills the pair of the two cube-root digits; Lemmas R0, R6 and R7 restrict the pairs of m − 2 with such a digit to a
box, and Lemma R finds a collision there, through Lemma B (a box bound by Fourier analysis and Gauss sums) for
P ≥ 200,000 and a finite certificate (`cert.py`, the 8,252 primes P ≡ 1 mod 3 in [12,500, 200,000), 0 failures)
below. The route came from a second consultation of the outside model (`ADVISOR/2026-12-12-c12-round2.md`); its
transverse wall sweep was verified line by line, its estimate (8) is not used, and several of its steps were proved
here by other arguments. An independent checker found the theorem sound given the reduction, the computation to
base 100,000, Theorem M and the certificate: no error, no gap, two harmless slips, corrected in the check
(`PUSH24/XII2/CHECK2.md`). It classified 𝓔 by the lemma that kills each element (297,712 elements up to 10⁷, none
uncovered), reproduced the certificate with independent code, re-checked the arithmetic of Lemma Ω and R6/R7 at
every core prime in [12,500, 10⁷) (331,458 primes, 0 failures), and tested actual words at core bases (none nice,
every predicted collision present). **What remained of conjecture 12 after Theorem M2:** the slow family with g = 3 and τ = ±9; the
g = 4 digits outside F(m) (τ = ±24, ±32, and 4 ∤ P); then g = 9 (τ = ±27) and g = 8 (τ = ±64); and, for "every base",
an effective form of the lemma that every long end comes from a named family (the one available is qualitative,
with a threshold near m > 8.3·10⁸ at α = 0.1); the next paragraph narrows the first two. No human has read it.

**Theorem M3 and the g = 4 digits outside F(m) (written proofs, checked once; M3 checked twice since 2026-12-15, slips
corrected in `PROOF3.md`; 2026-12-12; not in Lean; they rely on
the computation above for bases up to 100,000; they do not settle the conjecture).** From `PUSH24/XII2/PROOF3.md`
§2–§3. "Let 3 ∥ m and M = m/3 (so 3 ∤ M). Then G3(m) = {x = 3r : 0 < r < M, 3r³ ≡ t (mod M), t = ±1}" (the slow
digits with gcd(x², m) = 3 and x³ ≡ ±9 mod m). "**Theorem M3.** Let n = [a]^u [c]^v be nice with a ≠ c ∈ G3(m). Then
b > 100,001 and M = m/3 lies in the explicit set 𝓔₃ of M ≥ 33,334 (3 ∤ M) for which none of the following holds
(each of these gives K(a) + J(c) < L): 1. **Walls (W3).** For some odd prime d | M′, or d = 1 with f ≥ 2, the step
s′ (from s = 2^{f+2}d) satisfies 9s′² ≤ 4M and 2R + 6 < (3M + 1)/5, where R is the W3 bound. 2. **Transverse.** Some
prime D ∥ M′ satisfies T3(D, M); then 0.58M + 6 < (3M + 1)/5. 3. **Square factors.** Some prime D ≥ 37 has D² | M and
2(8M/D + 1) + 6 < (3M + 1)/5." (M = 2^f·M′ with M′ odd.) In [33,334, 400,000) 𝓔₃ consists of the 46,347 values M = P
and M = 2P with P prime and 102 others. For the g = 4 digits outside F(m) (G4′(m): gcd(x², m) = 4, x³ ≡ τ (mod m),
τ ∈ {±8, ±16, ±24, ±32}, x ∉ F(m)): "**Proposition G4′-5 (every base).** Any two-run word with both digits in
G4′(m) ∪ F(m), not both in F(m), is nice only if v₂(m) is odd and ≥ 3." Lemma H treats the digits m/2 ± 2 (8 | m,
M = m/4 = 2^f·Q, Q odd): their cube is Pm ± 8 with P ≢ 0 (mod 4), their run lengths satisfy
J(x), K(x) − 6 ≤ M/2^f + 2^{f+1} + s′ when 3s′² ≤ 2M (s′ = s⌈16/s⌉, s = 2^{f+2}), and the word with high digit m/2 ± 2
and low digit m − 2 is never nice when v₂(m) = 3 and M ≥ 526. "**Proposition G4′-H.** In every base, no nice word
has {a, c} = {m − 2, m/2 ± 2} in the orientation (a = m/2 ± 2, c = m − 2)": for v₂(m) even by the 2-adic lemma, for
v₂(m) = 3 by Lemma H, and for v₂(m) ≥ 5 only when 3s′² ≤ 2M (otherwise not proved). An independent checker found all
of it sound as written, with no error and no gap; one slip, in a measured sentence that no proof uses (end-passing
words of the other orientation do occur, 75 pairs at bases 17–1,253,
none from 1,254 to 9,000), was corrected in the check
(`PUSH24/XII2/CHECK3.md`). It enumerated every base with 3 ∥ m up to 75,000 (81 end-passing G3 pairs, all in 𝓔₃; 54
with M prime and 21 with M twice a prime; none nice) and the G4′ ∪ F pairs up to 9,000 (every digit-sum survivor
with v₂(m) odd ≥ 3, none nice). **What remained after this round:** the G3 core M ∈ {P, 2P}, where Theorem M2's plane
covering does not transfer (the slopes lie in ℤ[ω, ∛3] and only a covering of quality P^(−1/3) is available); for
G4′, a general wall table, the partners of m − 2 with τ = ±24, the orientation (high m − 2, low m/2 ± 2), and the
cases of G4′-H with v₂(m) ≥ 5 and 3s′² > 2M; the mixed pairs G3–F and G3–G4′; then g = 9 (τ = ±27) and g = 8
(τ = ±64); and the effective form of the lemma that every long end comes from a named family; the next paragraph
closes one mixed pair and lists what remains. No human has read it.

**Theorem MixGF (written proof, checked twice (second reading 2026-12-15), 2026-12-12; not in Lean; it relies on the computation above for bases
up to 100,000; it does not settle the conjecture).** From `PUSH24/XII2/PROOF4.md`: "**Theorem MixGF.** Let b be a
base with 12 | m and 9 ∤ m. The bases where both G3(m) and F(m) can be nonempty are exactly these. Suppose
n = [a]^u [c]^v is nice, with one digit in G3(m) and the other in F(m), in either order. Then **m = 3·2^f for some f**
(b = 3·2^f + 1; above 100,001 these are b = 196,609, 393,217, 786,433, …)." An independent checker found it sound
given the computation to base 100,000 (no error, no gap; one slip in a helper script, without effect) and re-ran the
census of all 50,000 relevant bases from 100,001 to 10⁶: 49,997 are closed by the lemmas, and the three open bases
196,609, 393,217 and 786,433 have no end-passing mixed pair (`PUSH24/XII2/CHECK4.md`). **What remained after that
round** (`PUSH24/XII2/ROADMAP4.md`; its three claims confirmed by the check): (1) the classification, an explicit base
beyond which every end-passing pair has both digits in an explicit finite list of slow classes: open; the list is so
far only observed complete, and it is longer than first named (the last two candidates of the computation to
100,000, at b = 14,644 and 99,532, are pairs of digits with gcd(x², m) = 9 and 2x³ ≡ −27 (mod m), a class not listed
before), and the wall lemmas as they stand cannot give the classification; (2) a bridging computation over all
digits from 10⁵ up to that base, at a cost growing like b^2.5 (about 850 core-hours to 10⁶); (3) the open cores and
families: the G3 core M ∈ {P, 2P}; the rest of G4′; g = 9, including the class 2x³ ≡ −27; g = 8; the smaller slow
classes; (4) the remaining mixed pairs. A complete proof is not in sight with the present lemmas. The paragraphs
below bring this list up to date. No human has read it.

**Theorem C: an effective classification of long ends (written proof, checked twice (second reading 2026-12-15), 2026-12-13; not in Lean; it names
classes and does not close them; it does not settle the conjecture).** From `PUSH24/XII5/PROOF.md` (m = b − 1, X = x³,
g = gcd(x², m), d = gcd(X, m); B₁(α), R(α), H(α) are explicit constants, B₁ = 1,016,260, 2,496,644, 7,940,196,
9,660,004, 40,450,084, 205,636,324 for α = 1/8, 1/10, 3/40, 1/14, 1/20, 1/30; at α = 3/40 R = 11,174 and H = 87.32):
"**Theorem C (classification).** Let α ∈ (0, 1/5), m ≥ B₁(α), and let x < m have J(x) ≥ αm or K(x) ≥ αm. Then there
are integers r, e₀, p with r | m/d, 1 ≤ r < R(α); e₀ | d and gcd(e₀r, X) = e₀; 1 ≤ p < 2e₀r and gcd(p, e₀r) = 1, such
that, with τ′ the residue of absolute value ≤ e₀m/2: (r odd) p·X ≡ τ′ (mod e₀m), and (r even) p·X + e₀m/2 ≡ τ′ (mod
e₀m), with 0 < |τ′| ≤ H(α)·e₀·r^{3/4} and e₀ | τ′. Reduced mod m: **q·x³ ≡ τ (mod m)** with q = p, τ = τ′ (r odd) or q
= 2p, τ = 2τ′ (r even); d | τ, τ ≢ 0 (mod m). Moreover g ≤ G(α) and d ≤ D(α) (§5; G = 13, D = 27 at α = 3/40).
**Range:** α ∈ {1/8, 1/10, 3/40, 1/14, 1/20, 1/30}, the tabled values; for another α the proof applies verbatim once
B₁(α) > 8D(α)² and G(α)² < B₁(α) are checked (true for all six)." (The two bulleted conditions of the source are run
together here.) "**Corollary P (m/g prime).** If moreover m/g is prime, then r = 1: there are e₀ | g and 1 ≤ q < 2e₀
with gcd(q, e₀) = 1 and 0 < |τ″| ≤ H(α) such that **q·(x³/e₀) ≡ τ″ (mod m)** (so q·x³ ≡ e₀τ″, q < 2g, |e₀τ″| ≤
H(α)·g). For m prime: **x³ ≡ τ (mod m), 0 < |τ| ≤ 87** at α = 3/40 (≤ 56 at α = 1/10)." "**Corollary P′ (prime m,
larger m).** If m is prime and m ≥ 22,026,351 (α = 3/40), resp. m ≥ 6,880,923 (α = 1/10), then an end ≥ αm forces **x³
≡ τ (mod m) with 0 < |τ| ≤ 13** (resp. ≤ 10)." "**Corollary E (conjecture 12).** Let m ≥ B₁(3/40) = 7,940,196 and let
a ≠ c be an end-passing pair (K(a) + J(c) ≥ L). Then **either both a and c lie in 𝒞(3/40), or one of them has an end ≥
m/8 and lies in 𝒞(1/8)** (the list of Theorem C with R = 3,978, H = 40.51). In every case the digit with the longer
end lies in 𝒞(1/10). Here 𝒞(α) denotes the set of x satisfying the conclusion of Theorem C at α. The proviso "or one
end ≥ m/8" is removed exactly when ends ≥ m/8 are excluded for the classes of 𝒞(1/8); that is not proved in general
(§8)." In plain terms: for m = b − 1 ≥ 7,940,196 a digit whose collision-free end is at least 3m/40 satisfies an
explicit slow-digit congruence q·x³ ≡ τ (mod m). When m/g is prime the list is short: q < 2g and |τ| ≤ 87.32·g; for
prime m, x³ ≡ τ with 0 < |τ| ≤ 87, and 0 < |τ| ≤ 13 from m = 22,026,351 on. For composite m the bounds give no small
uniform list (at α = 3/40, q < 1,206,684 and |τ| ≤ 5.13·10⁶); only a per-m divisor-cover sieve (Proposition D, not
checked numerically) shrinks it, and the author's survey (not checked) finds that near B₁ about half the m keep a list with at least m conditions. An
independent checker (`PUSH24/XII5/CHECK.md`) found no error and no gap: it re-derived every lemma, reproduced every
constant, and signed Theorem C, Corollaries P and P′ and Corollary E as written for α = 1/8, 1/10, 3/40, 1/14; it
found two slips, both in a side remark for α < 1/14 (a bound d ≤ 27 used for every α), which the text as quoted
repairs (d ≤ D(α), and B₁ > 8D² and G² < B₁ checked for all six tabled α; the repair was tested by the author and not
read again by the checker). Its experiments: in every base with m ≤ 6,000, prime m have no end ≥ 3m/40 above m =
1,423, about 5,600 times below B₁(3/40), so the threshold is very conservative; in full bases just above the
thresholds (m = 1,016,263, 1,016,284, 7,940,197, 7,940,204, 7,940,223 and others) every long digit lies in its class:
no counterexample. Not checked: the composite worked example and survey, Proposition D numerically, the closure table,
Theorem C for composite m with r > 1 at α = 1/10 and 1/8 (vacuous in every tested base). Ends are not always ≤ m/8:
they reach 0.144m (m = 1,101), and the digit m − 2 has K = m/8 + 6.5 at m = 1,016,284 and 7,940,204, so Corollary E
keeps its second branch. The route comes from a consultation with an outside model
(`ADVISOR/2026-12-12-c12-round3.md`) whose inverse lemma was re-derived here and tested; corrected on the way: the
constants (B₁ is +324 above its rounding at α = 3/40, and H is 87.32 instead of 138), the low position 1, excluded
because a carry breaks the digit formula when b | x², and its worked composite example (cutoff 225 fails, 500 holds).
No human has read it.

**Theorem P: conjecture 12 when b − 1 is a prime ≥ 6,880,923 (written proof, checked twice (second reading 2026-12-15), with an exact computation
as part of the proof, 2026-12-13; not in Lean; the bases with b − 1 prime between 1,000,000 and 6,880,923 are not yet covered).** From `PUSH24/XII7/PROOF.md`: "**Theorem P.** Let m be prime, m ≥ 6,880,923. Then every digit 1 ≤ x ≤ m − 1
has J(x) < m/10 and K(x) < m/10. Consequently **base b = m + 1 has no nice two-run number.**" (Analytic for m ≥ B_P =
14,287,922; for the 458,509 primes 6,880,923 ≤ m < B_P by an exact computation.) It rests on "**Theorem 1 (resonant
certificate).** Let m = G·M with M prime, let M ∤ x, let E ≥ 7, T = ⌊(E − 5)/2⌋ with 1 ≤ T ≤ M, and suppose J(x) ≥ E
or K(x) ≥ E. With the windows and weights of §1 (square digits y_p with law v, cube phases φ(k₀ + κ) with Fejér law
w_T, n₂ = ⌈T/2⌉) and ρ = √(m/d)/T: Σ_p v_p Σ_κ w_T(κ) · Σ_{n∈ℤ} f(b·φ(k₀+κ) − y_p − ½ − n·b/M) ≤ (M/b)·[ρ·(b/n₂ − ½) +
π²/(12b³)]. In words: the minorant, summed over all digits congruent to the cube digit modulo G (with the drift b/M =
G(1 + 1/m) per step), has small average over (square digit, cube position). The frequencies in Mℤ are evaluated
exactly; all others are bounded by complete Gauss sums modulo the prime M. This holds for every class at once." and on
"**Lemma H.** Let θ₀, …, θ_{T−1} be real, S_h = Σ_{j<T} e(hθ_j), and J ⊂ {0, …, T − 1}. Then |Σ_{j∈J} e(θ_j)| ≤
(√2/4)·T + ½·|S₁| + (√2/8)·|S₂|." The passage from ends to the conjecture (§3.7): a nice [a]^u [c]^v has u ≤ K(a), v ≤
J(c), u + v = L ≥ (m + 1)/5, and since J(0) = 0, J(m) ≤ 1 and K(m) = 2, every case needs an end above m/10 at a digit
1 ≤ x ≤ m − 1. The method: the certificate of Theorem C is sharpened by summing the frequencies in Mℤ exactly (Poisson
summation) instead of bounding them, which for prime m gives D_T(X/m)·|P₁||Q₁| ≥ κ(m, T) (Corollary P1). The
half-sample bound (Lemma H, with Lemmas S, D, Z and X) then leaves only x ≡ ±1 for m ≥ 14,287,922, and the digits 1
and m − 1 have short ends. For the 458,509 primes from 6,880,923 to 14,287,922 the digits that remain (x³ ≡ τ, 0 < |τ|
≤ 10) are cleared by an exact computation that exhibits a square–cube collision inside both ends of length ⌈m/10⌉, for
all 11,917,354 digits with 0 < |τ| ≤ 12 (`gap_6880923_14287922.out`). An independent checker (`PUSH24/XII7/CHECK.md`)
found no error and no substantive gap and signed: "Let m be prime with m ≥ 6,880,923, and b = m + 1. Then every digit
1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10. Consequently base b has no nice number whose digits form two runs."
with three inputs: the reduction of `DAN12/C12`, the lemmas of `PUSH24/XII5`, and an exact finite computation for m <
14,287,922. It re-derived every lemma, recomputed B_P at 50 digits (identical), and audited the computation: exact (a
digit is cleared only on an exhibited collision), complete (458,509 primes by its own sieve; 11,917,354 digits, the
counts confirmed block by block by Euler's criterion), re-run by an independent implementation on nine whole blocks
and on 2 × 2,100 sampled primes with the same results, and probed over all digits by the compiled program of
`PUSH24/XII6` at ten primes in and just above the range (no digit with an end ≥ 3m/40). Its slips and remarks affect
nothing: the inherited threshold 6,880,923 is not tight (Lemma G1 already holds from 5,507,972), the binding condition
at B_P has a margin of only 1.5·10⁻⁸, and the probe's K ≥ 7 convention and an unreached fallback in `gap.py` are
irrelevant at these sizes. Not checked by it: the inputs from `PUSH24/XII5` and the reduction (checked before), the
data for g ≥ 2 (§5), Lemma R numerically, and the cube roots of every prime with its own code (its own root finder
covered the sample and the nine blocks; the per-block counts agree for every prime). For bases with b − 1 prime the
conjecture therefore holds for every b − 1 ≥ 6,880,923 (written proof, checked twice, with a computation) and for b ≤ 1,000,000 (computation), but the bases with b − 1 prime between 1,000,000 and 6,880,923 are not yet covered, so it is not
yet established for every base with b − 1 prime. For b − 1 = g·M with g ≥ 2 Theorem 1 does not close the classes
(`PUSH24/XII7/PROOF.md` §5). No human has read it.

**Conjecture 12 for b − 1 prime and b ≥ 2²⁴, in Lean and audited (2026-12-14; package `F12/conj12p/`).** The theorem
`F12.conj12_prime` (Lean 4 with Mathlib; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only) states:

```lean
theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

An independent audit (`F12/conj12p/AUDIT.md`) rebuilt the package from its mirror with the pinned dependencies
verified and found that this is exactly `Niceness.conj12` restricted to bases b ≥ 2²⁴ with b − 1 prime; a corollary in
the literal shape of `conj12` with the two extra hypotheses compiles on the same three axioms. It is not `conj12`
itself (that is for every base). Against Theorem P it is weaker by design: the Lean threshold 2²⁴ is above the written
14,287,922 (rational constants instead of transcendental ones, `F12/BLUEPRINT-F12.md` §0.1), and the statement that
both ends are shorter than m/10 is not a Lean statement; the written proofs' other parts are not in Lean. The method:
the two-run number is reduced to its two ends by digit formulas proved in Lean; the certificate uses an explicit
cosine polynomial as minorant instead of Poisson summation; the incomplete quadratic sums are bounded by
Cauchy–Schwarz and one orthogonality relation, with no complete Gauss sum. Ten modules, 3,147 lines, 89 statements; no
statement of the design was changed and no hypothesis added. Below 2²⁴ the exact computation of Theorem P was extended
to the 150,299 primes 14,287,922 ≤ m ≤ 2²⁴ − 2 (3,909,158 digits, a collision in both ends for each; verified by
separate code; `PUSH24/XII7/NOTES.md`), so Theorem P's finite part now covers every prime 6,880,923 ≤ m ≤ 16,777,214
(the digits 1 and m − 1 by the written Lemma X). The state for prime m = b − 1: b ≥ 2²⁴, Lean (audited);
6,880,923 ≤ m ≤ 2²⁴ − 2, written proof checked twice, with an exact computation; m ≤ 1,000,000, exact computation
(every base); **still not covered: the primes 1,000,000 < m < 6,880,923** (a computation, planned), so "every base
with b − 1 prime" is not yet claimed. No human has read the Lean statements.

**A second program for the computation, and the measured cost of going further (2026-12-13; measured).**
`PUSH24/XII6/bridge.c`, a compiled exact search written independently of the program behind the computation above (the
two share only the definitions of J, K and the digit-sum congruence), discards a digit only on an exhibited collision
and computes exact ends and words for the rest. It agrees byte for byte with the exhaustive enumeration of long digits
on every base 101–30,001 and with a brute-force computation of every end on every base 101–4,200, and on every base
101–100,000 it reproduces all 11,470 candidate words of the earlier computation, none nice (`PUSH24/XII6/NOTES.md`,
`merge_check.py`, `val/`). So the range to 100,000 now rests on two independent programs. Its cost per base grows like
b^1.017 (the work per digit is constant), so going on costs about 31 core-hours for bases 10⁵ to 10⁶ and about 2,100
core-hours for 10⁵ to 8·10⁶ on one core of the development machine (±20 %, extrapolated from timed blocks), not the
b^2.5 of the earlier estimate. A completed run would prove the conjecture up to its last base and nothing above it; for a proof
in every base it is needed together with Theorem C and the closing of every class that Theorem C names.

**The computation to base 1,000,000 (measured: exact computation, 2026-12-13 14:45 – 2026-12-14 05:07 UTC).** The
second program (`PUSH24/XII6/bridge.c`) was run once, on a second machine (six processes, 360 pieces, about 14 hours),
over every base from 100,001 to 1,000,000 with b mod 5 ≠ 1 (720,000 bases; the bases with b ≡ 1 mod 5 have no nice
number at all). `merge_check.py` found every piece complete and every per-base checksum recomputing: 32,380 bases
needed the second pass, 24,235 pairs of digits pass both ends, 578 words pass the digit-sum congruence, and none is
nice (`PUSH24/XII6/run1e6/MERGE.txt`, `RUN-1E6.md`). The end-passing pairs fall into three kinds of class
(`PUSH24/XII6/run1e6/pairs_classes.txt`): 23,979 with both digits g = 4 and x³ ≡ τ, τ ∈ {±8, ±16, ±24} (no τ = ±32), 148 with both
digits g = 3 and τ = ±9, and 108 with both digits g = 9 and 2x³ ≡ ±27 (the table prints these with large τ, since q =
2). So conjecture 12 is verified in every base ≤ 1,000,000: to 100,000 by two independent programs, from 100,001 to
1,000,000 by the second program only. The raw per-base outputs (91 MB) are not published; `RUN-1E6.md` gives the
commands that regenerate them. Addendum (2026-12-15, C12.27; `REVERIFY/2026-12-15-c12-second-implementation.md`): a
further program, written independently of `bridge.c` and validated by brute force on bases 2–116 and candidate by
candidate on 7–115 (6.79·10⁶ candidates, 0 mismatches), ran 5,309 bases above 100,000 (every base 100,000–105,999,
the 419 bases ≤ 10⁶ whose b − 1 has largest prime factor ≤ 11 and is prime to 5, and 100 random bases): none nice,
in agreement with the record, with the low-end diagnostics matching exactly. It is 8–20× slower than `bridge.c`; the
rest of 100,001–1,000,000 rests on `bridge.c` alone.

**The computation to base 16,000,000 (2026-12-16).** (measured: exact computation by one program; merge and checksums verified here; a different program re-ran 355 bases with all digits (205, and 150 random ones above 7.6·10⁶) and checked 600 bases on every reported value; no difference). Every base 1,000,001 … 16,000,000 with b mod 5 ≠ 1 (12,000,000 bases) run on a cluster with our package `PUSH24/XII6/anvil/`, 0 nice two-run words. So conjecture 12 is verified in every base b ≤ 16,000,000 with b mod 5 ≠ 1, and by Proposition V in the others [Correction 2026-12-20: the exact runs C12.1, C12.9 and C12.44 covered every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 and no other base was skipped; the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).]; with the theorems above, b − 1 = P, 3P, 4P, 7P, 8P, 9P are closed for every prime P and the rows 2^e, 3^e, 4·3^j, 9·2^i, 3·2^i for every exponent. Details: `EXPERIMENTS.md` C12.44, `PUSH24/XII6/anvil/RESULT.md`.

**Theorem 3, the middle theorem (written proof, checked three times, 2026-12-14; not in Lean; it closes no base above 10⁶).**
From `PUSH24/XII8/PROOF.md` in the wording of its check (`PUSH24/XII8/CHECK.md`): let G ∈ {3, 8, 9}, m = b − 1 = G·M
with M a prime (M > 3), L = ⌈b/5⌉, n = [a]^u [c]^v with u + v = L and w = min(u, v), and a ≠ c both in the class
𝒦_G(m): for G = 3, gcd(x², m) = 3 and x³ ≡ ±9 (mod 3m); for G = 8, gcd(x², m) = 4 and x³ ≡ ±8 or ±24 (mod 4m); for G =
9, gcd(x², m) = 9 and 2x³ ≡ ±27 (mod 9m) (a and c may come from different τ). Then two digits of n² in the window of
the longer end are equal, or one of them equals a digit of n³ in a designated middle cube segment, so n is not nice,
(a) when a + c ≠ m, w ≥ 7m/100 and M > 343,543 (G = 3), 48,313 (G = 8), 38,183 (G = 9); (b) when a + c = m and G = 3,
w ≥ 7m/100, m ≥ 1,101,000, or G = 8, τ(a) = ±24, w ≥ 7m/100, m ≥ 447,000, or G = 9, w ≥ 0.0885·m, m ≥ 949,000. The
method is the certificate of Theorem P moved to the middle of the word: the digits of a middle cube segment are an
explicit quadratic progression whose resonant frequencies (the multiples of M) give Fejér kernels evaluated exactly,
the others are bounded by Gauss sums modulo M; generic pairs are cleared by a resonance table over every prime below
the analytic range, the pairs a + c = m by a rigorous grid bound. The g = 4 pairs with m/4 prime (20,686 of the 24,235
end-passing pairs of the run to 10⁶) are already excluded by the 2-adic lemma of `PUSH24/XII2` (Lemma 5). With the
computation to 10⁶ and a run of the second program on the 2,638 bases b = 3M + 1 with 10⁶ ≤ 3M < 1,101,000 (no nice
word), the exact consequence is: for every prime M > 3, no nice two-run word has both digits in the class when m = 9M
(any split); for m = 3M and m = 8M a nice word with both digits in the class needs one run longer than L − 7m/100
(about 0.13·m), or, for 8M, is a pair a + c = m with τ = ±8, which Theorem M2 closes. It closes no base above 10⁶:
words with a digit outside the classes (including mixed pairs), unbalanced splits for G = 3 and 8, and every other
cofactor remain. An independent checker found no error: it recomputed the resonance table in full (659,884 primes,
24,061,808 pairs, identical), bounded the grid supremum by a sharper method (0.4994, 0.4932, 0.4995 for G = 3, 8, 9,
all below ½), re-ran 337 of the 2,638 gap bases (byte-identical), and tested 7,980 words on 1,300 fresh bases (a
collision in each). Of its two gaps, an unproved and unused monotonicity claim in Lemma 8 was removed from the text
(the checked version is kept as `PROOF-v1.md`), and the external inputs are marked as such; not re-proved: Lemmas 3–5
and 7 of `PUSH24/XII5`, the run to 10⁶ and Theorem M2. No human has read it.

**A second independent check (2026-12-14, `PUSH24/XII8/CHECK-B.md`, 16:57–17:29 UTC; written before the first report
was read):** no error; the same theorem as the first check. One harmless gap: the resonance table and the grid bound
are computed in double precision without certified error bounds (smallest margins about 10⁻⁶ and 3·10⁻⁵, against
rounding of about 10⁻¹⁵); slips S1–S5 (wording and hypotheses left implicit). Its own tests (`checkB/`): exact digit
routines against big integers (18,425 digits, 0 mismatches), the resonance table recomputed on 52 primes (largest
deviation 4.8·10⁻¹⁴), the grid bound re-implemented (0.49957, 0.49562, 0.49970 < ½), and the conclusion on fresh
bases: about 175,700 (word, split) instances, including every admissible split at three edge primes, each with a
witness confirmed by an exact digit routine and Φ < ½. Not checked: Theorem M2, the exact runs, three bases cut by a
time limit, the table over its full range. Against the first check: no disagreement of substance.

**The bases b = 9M + 1, M prime: a reduction (written proof, checked three times, 2026-12-14; Corollary 5 computed; not in
Lean).** The goal set for this line, a complete theorem for every prime M ≥ M₀, was not reached. From
`PUSH24/XII9/PROOF.md`, in the wording of its check (`PUSH24/XII9/CHECK.md`), with m = 9M and E = ⌈0.0885·m⌉:
**Proposition A**: for M ≥ 10⁶ prime, a digit x with M ∤ x and J(x) ≥ E or K(x) ≥ E lies in one of 17 classes (q⁰; ±t)
(3 | x: q⁰·x′³ ≡ t mod 3M, x = 3x′) or 78 classes (q⁰; ±τ) (3 ∤ x: q⁰·x³ ≡ τ mod m), the lists being the output of a
computation that is part of the statement; **Theorem W** (walls with step G·q, m = G·M, G ≥ 3 odd, q odd, M ≥
100·G·q·|τ|): every run of pairwise distinct cube digits has at most M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) elements,
which is m/18 + O(√m) for G = 9 and sharp (the digit m − 3 at b = 1,000,072 has J = 55,558); **Theorem 4**: for M ≥
10⁶ a nice two-run number in base 9M + 1 must use a digit of the residual set ℛ(m) (five classes with 3 | x, 27 with 3
∤ x, about 182 digits per base) whose own end is at least E; **Corollary 5**: for every prime 1,000,000 ≤ M ≤
1,777,777 (55,010 bases; 10,007,724 residual digits, each shown by an exhibited collision to have both ends below E)
base 9M + 1 has no nice two-run number. Measured only: in a kill test over 9,357 bases with all digits, no digit
outside the class 𝒦₉ had an end above 0.0645·m. An independent checker found no error and no gap that affects a
statement: it reproduced the class lists by independent code (17 + 78 at 10⁶), matched the residual digit sets in 500
of the 55,010 bases (count and checksum) and found every one of their 91,554 digits to have both ends below E by exact
definitional ends (largest 0.06196·m), confirmed the author's run complete, and found no counterexample to Proposition
A or Theorem W in its samples; its two slips (a remark after Theorem W read too broadly, and the words "nearest
fraction") were corrected in the text (checked version `PROOF-v1.md`). The exact consequence: conjecture 12 holds,
given the cited inputs, for the 55,010 bases b = 9M + 1 with M prime and 10⁶ ≤ M ≤ 1,777,777 (9,000,028 ≤ b ≤
15,999,940), and, by the computation to 10⁶, for the bases 9M + 1 ≤ 10⁶ (M ≤ 111,111); the 67,954 bases with 111,119 ≤
M ≤ 999,983 are not run. Theorem 4 alone closes no base, nothing is closed for M > 1,777,777, and the
residual classes are open. What each residual class needs (the author's estimates, `PROOF.md` §8, not proofs): exact
counting (Lemma R of `PUSH24/XII7`) for the five classes with 3 | x, from about M ≳ 10⁵–4·10⁵; for the 27 with 3 ∤ x a
bound |V(jM)| ≤ 0.3 on the square sub-progressions, which would make them closable by the certificate for about M ≳
10⁸; and a computation in between. For m = 3M, m = 8M and smooth m the author judges (§9, a judgement, not a proof)
that nothing closes without a sharp end law. No human has read it.

**A second independent check (2026-12-14, `PUSH24/XII9/CHECK-B.md`, 16:57–17:20 UTC; written before the first report
was read):** no error, no gap; Proposition A, Theorem W, Theorem 4 and Corollary 5 as stated; three slips (the
parenthetical after Theorem W; the integer P of the wall representation is 9(a + q⁰c)/3^i; the class gloss). Its own
code (`checkB/`): Computation T re-implemented, same 17 + 78 classes; an exact scan of every residue of the
certificate at three bases, 0 unlisted residues reaching ½ (nearest excluded pair (5; 86), 2.2·10⁻⁴ below the
threshold); Theorem W at the edge of its hypothesis on 175 digits (largest run/bound 0.9855); exact ends on six bases,
no digit outside 𝒦₉ with an end ≥ E. Not checked: the cited inputs, the probe sieve and Computation R beyond five
bases, the kill test, §§8–10. Against the first check: no disagreement.

**The bases b = 9M + 1, M prime ≥ 10⁶: conjecture 12 holds (written proofs, each checked three times, with exact computations
that are part of the result; 2026-12-14; `PUSH24/XII10/`; not in Lean).** In the wording of the check
(`PUSH24/XII10/CHECK.md`), with E = ⌈177m/2000⌉: **Theorem A** (exact counting, the five residual classes with 3 | x):
for a prime M ≥ M_A every digit of the class has both ends ≤ E − 1, with M_A = 1,552,263 for (2; ±3), 16,161,395 for
(4; ±1), 388,061 for (4; ±3), 271,314 for (6; ±3), 136,820 for (8; ±1), except the two digits (m ± 3)/2, which need
311,261. **Theorem B** (the 16 classes with 3 ∤ x still listed at M = 1,777,778): for every prime M ≥ 1,777,778 every
digit of these classes has both ends ≤ E − 1, by a certificate with Hann weights and a discrepancy lemma (bound
0.46518 < ½), except a finite, completely listed set of 150,870 digits at 25,037 primes, each with an exhibited
collision in both ends (a computation that is part of the theorem). **Theorem D**: for M ≥ 4,775,437 no nice word has
both runs long and a digit of (4; ±1) with the other in that class or in 𝒦₉ (through the middle of the word and an
integrality step). **Theorem C: for every prime M ≥ 4,775,437 the base 9M + 1 has no nice two-run number**; for
1,777,778 ≤ M < 4,775,437 a nice word must contain a (4; ±1) digit with a long end, and the bridge over these 200,353
primes found every one of their 400,526 such digits to have a collision in both ends (run and verified by the
checker). The checker found no error: it reproduced every constant, the class lists and both exceptional computations
by its own code (301,740 and 801,052 witnesses verified by its own digit formulas), computed exact ends on 5,000
primes of the bridge (none long), searched 304 primes up to 240,209,369 (55,278 residual digits, none with a long end)
and tested the discrepancy lemma on 110,592 comparisons; its two gaps (a bound for the digits (m ± 3)/2 to be read as
(M − 3)/4 − 9; "exactly 25,037 primes" is a computed fact) and two slips (a constant 1.00061, not 1.0007; the witness
file not kept by the script, now kept by the check) are noted at the top of `PROOF.md` (checked text `PROOF-v1.md`).
Not checked: the cited inputs of XII-5, XII-7, XII-8 and XII-9 beyond their hypotheses, some Taylor constants of a
lemma by hand only. The state: conjecture 12 holds for every base b = 9M + 1 with M prime and M ≥ 1,000,000 (M ≥
4,775,437 by Theorem C; 1,777,778 ≤ M < 4,775,437 by Theorems A, B and the bridge; 10⁶ ≤ M ≤ 1,777,777 by Corollary 5
of `PUSH24/XII9`), and for M ≤ 111,111 by the run to 10⁶; not covered: the 67,954 bases with 111,119 ≤ M ≤ 999,983
(they need the all-digit program; a computation, not yet run), so "every base with b − 1 = 9·prime" is not yet
claimed. This is the first infinite family of composite b − 1 for which the conjecture is proved from a threshold on;
nothing is proved for b − 1 = 3·prime or 8·prime (the author's estimates in `PROOF.md` §10: exact counting would close
the 3M class digits only from M ≈ 1.2·10⁹, the 8M class τ = ±24 from M ≈ 10⁵ once the lemmas are rewritten for g = 4;
estimates, not proofs), for other cofactors, or for b − 1 without a large prime factor. No human has read it.

**A second independent check (2026-12-14, `PUSH24/XII10/CHECK-B.md`, 16:57–17:30 UTC; written before the first report
was read):** no error, no gap; Theorems A, B, D and C as stated; its own assembly of Theorem C agrees case by case;
three wording slips. Its own code (`checkB/`): exact ends of every residual digit at nine primes from 4,775,437 to
23,456,789, none ≥ E; Lemmas 2–4 and Lemma R against true collisions (58,215 congruence solutions, each an equality of
real digits); Lemma 9 with the exact c on 12,784 comparisons (largest ratio 0.482, an exceptional digit); exact ends
of 180 exceptional digits at 30 primes, largest 0.00053·m. Not checked: Computation X in full, the rerun of
Computation T at 1,777,778, Lemma 8(b)–(d) numerically, the cited inputs. Against the first check: no disagreement of
substance.

**The end bound for the slow class of b − 1 = 3·prime (written proof with a computation that is part of it, checked
three times, 2026-12-14; `PUSH24/XII12/`; not in Lean; it closes no base).** In the wording of the check
(`PUSH24/XII12/CHECK.md`): **Theorem E.** For every prime M ≥ 631, m = 3M, and every x ∈ 𝒦₃(m) = {3x′ : 0 < x′ < M,
3x′³ ≡ ±1 (mod M)} (equivalently gcd(x², m) = 3 and x³ ≡ ±9 (mod 9M)), the ends satisfy J(x), K(x) ≤ ⌈13m/100⌉ − 1; it
is false at M = 619 (x′ = 477: K = 244 against the bound 242). It is assembled from an analytic part for M ≥
654,387,561 (digit lemma, windows, an exact torus criterion for a square–cube collision, a placement lemma, a hexagon
count, a discrepancy bound using only the trivial bound for a Gauss sum; nothing cited), a collision witness for both
ends of every class digit of every prime 101 ≤ M < 654,400,000 (34,010,340 primes, 68,017,748 digits, 136,035,453
witnesses; used for 5,077 ≤ M < 654,387,561), and exact ends for 631 ≤ M < 5,077. **Corollary.** With Theorem 3 above
and the reduction of `C12`, for every prime M ≥ 367,001 no nice two-run number in base 3M + 1 has both digits in
𝒦₃(3M). An independent checker found no error and no gap: it re-derived every lemma, recomputed the threshold (the
same 654,387,561), re-verified all 136,035,453 witnesses with its own code and its own sieve (prime counts matched
block by block), enumerated the class digits independently on 25,879 primes, accounted for the 43 digit-ends without a
witness (10 genuine violations at M ≤ 619, 33 window artefacts, all at M ≤ 5,059 and covered by exact ends) and
computed exact ends from the definitions on 520 digits in [10⁷, 10⁸) and 26 above 5.1·10⁸ (largest 0.1109·m); its
slips (stale sections, a docstring, a harmless +1) are noted at the top of `PROOF.md` (checked text `PROOF-v1.md`).
Not checked by it: the C12 reduction, Theorem 3 itself (its tables are in double precision), the consultation's
certificate route (not used), the judgement in §10. The route started from an outside consultation
(`ADVISOR/2026-12-14-c12sharp.md`; measured there: 1,348 class digit-ends on 359 primes, longest 0.1084·m for m ≥ 10⁶,
never above m/9 for m ≥ 10⁵; ends are ended by a square–cube coincidence at the exit from a free arc or earlier at a
wall); two of its statements were found false by the prover and replaced (the high-end windows, and the low cube
position 2), and its certificate step is not used. It closes no base 3M + 1: digits outside 𝒦₃, mixed pairs included,
are untouched here (they are treated in the next paragraph); for b − 1 = 8·prime nothing is proved. A second independent check
(`PUSH24/XII12/CHECK-B.md`, written before the first was opened) found no error and no gap: it re-derived the whole
analytic part, recomputed the threshold 654,387,561 exactly (margin ratio 1.0000111, thin but rigorous for every
larger M), and tested the closed forms (79,900 comparisons), the criterion (14,631 pairs), the placement (38,592
points), exact ends of 30 digits above the threshold (largest 0.1094·m) and 2,000 witnesses, with no failure; slips
only; not checked by it: Theorem 3, the C12 reduction, the witness generator. No human has read it.

**The bases b = 3M + 1, M prime ≥ 3,700,000: conjecture 12 holds (written proofs, each checked three times (Theorems R, D,
C; Theorem E three times as well), with
computations that are part of the result; 2026-12-14; `PUSH24/XII13/`; not in Lean).** In the wording of the check
(`PUSH24/XII13/CHECK.md`), with (H) the class end bound for 𝒦₃(3M) (every class digit has J, K ≤ L − ⌈7m/100⌉; Theorem
E above gives it for every prime M ≥ 631): **Theorem R.** Let M ≥ 3,700,000 be prime and assume (H); a nice two-run
number in base 3M + 1 has a digit with a long end (≥ ⌈7m/100⌉ on its own side) in the listed classes; for M ≥
10,819,336 that digit has 3 ∤ x, τ(x) = ±τ, τ ≤ 22 and M below the threshold of τ. **Theorem D.** Let M ≥ 2,000,000 be
prime, a ≠ c in 𝒮(3M) = ∪_{1≤t≤6}(1; ±t) (the slow class and the classes (1; ±t), 2 ≤ t ≤ 6), u + v = L and min(u, v)
≥ ⌈7m/100⌉; then [a]^u[c]^v is not nice (through the middle of the word). **Theorem C.** For every prime M ≥
44,184,955, under (H), base 3M + 1 has no nice two-run number; with the bridge run over every prime 10,819,336 ≤ M <
44,184,955 (1,956,491 primes, 24,414,730 digits, no digit-end undecided; run after the maintainer allowed it and
audited by the checker) and the second exceptional computation, the same holds for every prime M ≥ 10,819,336. The
method: the classification for cofactor 3 at 7/100; exact counting for the classes with 3 | x; a weighted certificate
with a discrepancy lemma for 3 ∤ x and |τ| ≥ 11; exact counting on sublattices modulo 3 for |τ| ≤ 10 (new);
exceptional digits by computation (199,268 and 524,508 witnesses); six special digits (1, 2, 3, m − 1, m − 2, m − 3)
by a separate lemma. Measured only: on 199 bases with all digits the largest end outside the slow class is 0.0565·m.
An independent checker found no error: its own case-by-case assembly of Theorem C matches the author's; it recomputed
the class lists, the thresholds and Theorem D's bounds; it verified all 199,268 and 524,508 witnesses with its own
code; it audited the bridge (its own prime count, its own digit lists and exact ends on 6,000 primes of the range);
and a counterexample search on 300 primes from 4.42·10⁷ to 9.9·10⁸ with 49,448 exact digit-ends found none (largest
(K(a) + J(c))/L seen: 0.921). Its two minor gaps (the thresholds are evaluated in double precision, margins down to
1.15·10⁻⁹, each reproduced to the integer; the constants of the weighted certificate not recomputed from the
transforms) and its slips are noted at the top of `PROOF.md` (checked text `PROOF-v1.md`). Not checked by it: (H)
itself, the cited inputs, Theorem D on a real word (none exists in its data), the bridge run's internals beyond the
sample, the ranges below 10,819,336. **Added 2026-12-14 (range A, run 19:04–20:17 UTC; `PUSH24/XII13/rangeA/`): 3,700,000 ≤ M < 10,819,336 computed and verified.** The class-restricted prober of Theorem R(a) (the author's programs unmodified, parameters only; sha256 in `sha256.programs`) covered every prime 3,700,000 ≤ M < 10,819,336 (451,955 primes): 146,408,090 digits of the 158 classes with 3 ∤ x listed by Proposition A at 3,700,000, and 3,221,664 digits of the six classes with 3 | x on the 268,525 primes M < 7,875,024; every digit-end decided by an exhibited collision inside E = ⌈7m/100⌉, none undecided (`merged.summary`). Verification by separate code (`ver.c`, sharing no code with the prober): the same prime counts by its own sieve; its own digit lists on 3,020 primes, no mismatch; exact ends on 1,513 primes including both ends of the range, none reaching ⌈7m/100⌉ (largest 0.00097·m); 74,912 sampled witnesses re-checked, none wrong. Per the run's README, the proof of Theorem R in this range uses (H), Proposition A at 3,700,000, Theorem A3 at 7/100 only above 7,875,024, (S1) and Theorem D, and nothing else. **So under (H), and with Theorem E of C12.15 giving (H), the family b − 1 = 3·prime is closed for every prime M ≥ 3,700,000.** Not covered: 333,334 ≤ M < 3,700,000 (234,732 primes, all digits), inside the exact run to 16,000,000 in progress, which reaches M = 5,333,333. Not checked by a second reader: the run README's §1 reasoning (it restates Theorem R as checked in `CHECK.md`). The state: for b − 1 = 3·prime the conjecture is closed for M ≥ 3,700,000
(Theorem C with the bridge from 10,819,336, range A below it; resting on Theorem E of `PUSH24/XII12` and Theorem 3 of
`PUSH24/XII8`) and for M ≤ 333,333 (the exact run to 10⁶); not covered: 333,334 ≤ M < 3,700,000 (all digits; the
exact run to 16,000,000 in progress will cover up to M = 5,333,333 [done 2026-12-16: C12.44]), so "every base with b − 1 = 3·prime" is not yet claimed; nothing here for 8·prime,
other cofactors, or b − 1 without a large prime factor. A second independent check (`PUSH24/XII13/CHECK-B.md`) found no
error and no gap affecting a statement: it re-derived §6 in full, confirmed the main term at h = m, reproduced the
class lists and every threshold to the integer (including the Hann constants the first check had left open), tested
the sublattice counting on 196 digit-ends and computed exact ends on 10 primes for the listed digits and on three
primes for every digit; four cosmetic slips. It says that it saw the author's assembly (§10) before writing its own.
Not checked by it: (H), the cited inputs, the exceptional computations and the bridge run, the recomputation of the
A3 thresholds. Range A is checked by neither (verified by separate code). No human has read it.

**Every cofactor d ≥ 11 when b − 1 = d·P with a large prime P: Theorem U (written proof, checked twice, 2026-12-15;
`PUSH24/XII14/`; not in Lean).** In the wording of the two readings: let d ≥ 11 and P a prime with
P ≥ P₀(d) = 6216·d·min(d, 168,723)^(7/4), m = dP; then every digit has J, K < m/10, so base dP + 1 has no nice two-run
number. Corollary U′: this covers every base whose b − 1 has a prime factor P ≥ 10.3·(b − 1)^(11/15) with cofactor at
least 11. Proposition V: d = 2, 5, 6, 10 have no nice number at all (parity; the digit count modulo 5). The new
ingredient is a reflection wall (Lemma W): a slow digit repeats a cube digit by reflection about a vertex of its
parabola, and the vertices recur with period P, so no end is longer than P + O(qd) = m/d + O(d²); this beats m/10
exactly when d ≥ 11. It rests on [C12] and on Theorem C of `PUSH24/XII5` at α = 1/10 (checked twice), whose case r > 1
has never been tested numerically by anyone. Open then: d = 4, 7, 8 (reductions and the open statements (O4), (O7), (O8) in
the proof's §6; since settled above explicit thresholds by contributed proofs, next paragraph), and small P below P₀(d)
for every d. The smallest base in range is about 5.0·10⁷; the finite range
below the analytic threshold is still open in general, and this theorem covers within it exactly the bases its
statement names. Two referees (one from the proof, one from the foundations, neither seeing the other's work) found
it proved as stated, with exact ends tested on real bases inside the range (classes and samples, not all digits).
No human has read it.

**The cofactors 4, 7 and 8 (contributed by Lumen, pull requests 32, 34, 36, 38; each written proof read twice
independently here, no gap; 2026-12-15).** d = 7 (`contrib/lumen/cofactor-seven/`): for every prime P ≥ 3,603,600 every
digit of base 7P + 1 has J, K < m/10, so no nice two-run number there, by the closing argument of Theorem U, without
Theorem C of XII-5. d = 4 (`contrib/lumen/cofactor-four/`): for every prime P ≥ 36,000,000, even digits have
J, K < P/2 + 140 and odd digits J, K < 3P/10 − 150, which is (O4); with Corollary 4 and [C12], no nice two-run number in
base 4P + 1. d = 8 (`contrib/lumen/cofactor-eight/`): for every prime P ≥ 200,000,000 every digit outside 𝒦₈ has
J, K < 0.5999·P, which is (O8) in that range; with Corollary 8, no nice two-run number in base 8P + 1, unconditionally
(pairs inside 𝒦₈ are excluded by Corollary 8(b), which uses only Proposition E). A fourth contribution
(`contrib/lumen/eight-24/`) bounds the ends of the class x³ ≡ ±24 inside 𝒦₈ by min(13m/100, m/12 + 12·P^(3/4)) for
P ≥ 400,000; it settles nothing of (O8) by itself. **What this adds up to:** for b − 1 = d·P with P prime, conjecture 12 now holds for every cofactor d ≥ 1 once P is at least an explicit
threshold: d = 1: P ≥ 6,880,923 (Theorem P; in Lean from b ≥ 2²⁴); d = 2, 5, 6, 10: no nice number at all;
d = 3: P ≥ 3,700,000; d = 4: P ≥ 4,000,000 (contributed); d = 7: 7P ≥ 16,000,000, i.e. P ≥ 2,285,741 (contributed); d = 8: P ≥ 2,000,000 (contributed); d = 9: P ≥ 10⁶; d ≥ 11: P ≥ 6216·d·min(d, 168,723)^(7/4) (Theorem U). All in
writing except d = 1; the ranges of P below each threshold are open except where the exact runs reach.
The contributed proofs rest on our earlier written results (`PUSH24/XII5/` Lemmas 1–8, `PUSH24/XII7/` Lemma R,
`PUSH24/XII9/` Theorem W for d = 7, Corollaries 4 and 8 of `PUSH24/XII14/`, [C12]); the contributed scripts were not
run; not formalised; no human has read them. **Lowered the same day (pull requests 40 and 42, each read twice, no gap):**
d = 4 from P ≥ 4,000,000 (`contrib/lumen/four-bridge/`; the argument closes from 3,931,001) and d = 7 for every prime
with 7P ≥ 16,000,000 (`contrib/lumen/seven-bridge/`), and later d = 8 for every prime P ≥ 2,000,000 (`contrib/lumen/eight-bridge/`, pull request 44, read twice, no gap; pairs only, not the individual-digit bound (O8)), as stated in the summary above. Once the exact run to 16,000,000 is complete and merged, it covers the primes below these three thresholds (P ≤ 3,999,999 for d = 4, P ≤ 2,285,714 for d = 7, P ≤ 1,999,999 for d = 8), so d = 4, 7 and 8 would then be closed for every prime; until then 250,000 ≤ P < 4,000,000 (d = 4), 142,857 < P < 2,285,715 (d = 7) and 125,000 ≤ P < 2,000,000 (d = 8) are open [done 2026-12-16: C12.44].

**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII13/` and the contributed bound): only finitely many
bases: none with b − 1 ≥ 10^72,000 (in writing: contributed, checked three times; earlier 10^(10⁹), then
10^8,000,000) and none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`), every base ≤ 1,000,000 by exact computation; in the
finite range between, only the following families are settled from a threshold, and a bound small enough for a
computation to meet is open. Within that range: (1) prime m: only the finite range 1,000,000 < m < 6,880,923 remains, by computation (the validated program above reaches it; about 2,100 core-hours to 8·10⁶ measured); above it, b ≥ 2²⁴ is in Lean (audited) and 6,880,923 ≤ m ≤ 2²⁴ − 2 is a written proof checked twice, with an exact computation; (2) m = g·M with M prime and g ≥ 2: the classes are named (Theorem C), and the sharp law for their ends, at
most min(1/g, (g − 2q)/|τ|)·m + o(m), is measured, not proved; measured: for m/g prime, exhaustively to b = 30,001,
long ends occur by coset separation modulo g, and the only end-passing pairs (b ≥ 3,000) are g = 4 with τ ∈ {±8, ±16,
±24, ±32}, g = 3 with τ = ±9, and g = 9 with q = 2 and τ = ±27; by that law the two ends cannot exclude these pairs,
so the middle of the word is needed there; Theorem 3 does this for the class pairs of m = 3M, 8M, 9M (M prime) with
both runs long (every split for 9M), while the g = 4 pairs with m/4 prime fall to the 2-adic lemma; two cofactors are now proved from a threshold: 9M for every prime M ≥ 10⁶ (Theorems A–D and computations, checked three times; M ≤ 111,111 by the run to 10⁶; the 67,954 bases with 111,119 ≤ M ≤ 999,983 not run) and 3M for every prime M ≥ 3,700,000 (Theorems E, R, D, C and computations, checked twice; M ≤ 333,333 by the run to 10⁶; 333,334 ≤ M < 3,700,000 not yet computed); still open: 8M (words with a digit outside the classes and the unbalanced splits) and every other cofactor; (3) m = d·P with d ≥ 11 and P ≥ P₀(d) is closed by Theorem U above (d = 4, 7, 8 settled above explicit thresholds by contributed proofs; small P open); composite m without a large prime factor: nothing proved here except the rows b − 1 = 2^e (every e), 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21) and 3·2^i (i ≥ 23), contributed (below); a per-base cover check is measured (next paragraph). A
complete proof needs the whole finite range below 10^72,000 (in writing; below 10^5,592,406 in Lean): by a smaller bound, by families, or both; for the bases
with b − 1 prime it is within reach, by the computation in (1).

**The per-base cover check for bases without a large prime factor (2026-12-14; measured; fails as a route, usable as a
pre-filter; `PUSH24/XII11/`, `ADVISOR/2026-12-14-c12smooth.md`, `ADVISOR/2026-12-14-c12smooth2.md`).** Measured over
every base 1,001–10⁶ with 5 ∤ m (the all-digit runs skip 5 | m, where no nice number exists; in those bases long ends of
class (5; 1; 25) do occur): a digit with an end ≥ m/10 occurs only for m = G·P with P prime and G ∈ {3,
4, 6, 8, 9}, or m = 2^i·3^j (24 bases); the 27,031 bases with largest prime factor below m^(1/3) have no end-passing
pair. The cover check certifies, per base and per class of digits (g = gcd(x², m) ≤ 9), that every digit of the class
has a cube–cube collision in every h − 6 consecutive positions (h = ⌈L/2⌉), so both ends are below h; if every class
passes, the base has no nice two-run number. Soundness tests: no violation against the 80,025 exact long ends of the
bases 1,001–10⁶, none on 20.7 million digits at their minimal windows, none on 34,618 direct instances of its lemma.
Coverage for 10⁶ < b ≤ 10⁷: 12.67 % of the bases outside {prime, G·P, 2^i·3^j} (3.0 % near 10⁶, 21.8 % near 10⁷), and
47 %, 59 %, 75 % in samples at 10⁸, 10⁹, 10¹²; prime and G·P bases never pass. The second consultation measured why
the unit class fails (no divisor of m in about [30, √m/6]; the worst curvature; a Dirichlet j sharing a prime with m)
and two added certificates raised the share near 9·10⁶ from 21.4 % to 33.2 %. By the rule fixed in advance this fails
as a route to the bases without a large prime factor; it remains usable as a pre-filter before the all-digit program.
The lemmas proved in `PUSH24/XII11/PROOF-NOTES.md` are not independently checked.

**Two rows of bases without a large prime factor (contributed by Lumen, pull requests 48 and 50; each read three times
independently here, no gap; 2026-12-15).** b − 1 = 3^e: no nice two-run number for every e ≥ 16
(`contrib/lumen/ternary-ends/`; e ≥ 19 by the written proof, e = 16, 17, 18 by an exhaustive computation re-run here with
independent programs). b − 1 = 4·3^j: none for every j ≥ 29 (`contrib/lumen/mixed-ends/`; written proof only; j ≤ 28
claimed by the contributor, j ≤ 13 inside the exact run [done 2026-12-16: C12.44]). These are the first results for rows of bases whose b − 1 has
no large prime factor, the part where our own route was closed (the per-base cover check above; its "fails as a route"
concerned that check, not these arguments). The third readings opened the proofs of the cited lemmas and found no
hidden use of primality in the parts used. Neither uses the exact run; not formalised; no human has read them.

**A third row: b − 1 = 2^e (contributed by Lumen, pull request 46; read three times independently here, no gap;
2026-12-15; `contrib/lumen/smooth-ends/`).** For e ≥ 24 every end of every digit is below (b − 1)/10, so no nice
two-run number: e ≥ 30 by the written proof, 24 ≤ e ≤ 29 by an exhaustive computation re-run here in full with our own
program (the digits with 4 | x are short by the proof's §1). **Our own computations, separate from that claim:** the
referees' exhaustive runs found the end bound true for every digit at 9 ≤ e ≤ 22, for the digits with 4 ∤ x at e = 23,
and false at e ≤ 8. The row b − 1 = 2^e is settled for every e: e ≤ 19 by the verification of every base ≤ 1,000,000; e = 20, 21, 22 by
referee B's all-digit exhaustive computation of the end bound; e = 23 by the same program run by the coordinator on
every digit (one program, one run; `contrib-checks/pr46/RUN-E23-ALL.md`: all 8,388,607 digits, every residue modulo 4,
no long low or high end, the longest about m/16); 24 ≤ e ≤ 29 by the contribution's computation re-run here; e ≥ 30 by
the contributed written proof. (An earlier version of this paragraph covered the digits with 4 | x at
e = 23 by an inference from the contribution's §1; the run replaced it.)

**Two more rows: b − 1 = 4·3^j from j = 14 and b − 1 = 9·2^i from i = 21 (contributed by Lumen, pull requests 52, 54,
56; 2026-12-15).** 4·3^j (`contrib/lumen/mixed-bridge/`, read twice, no gap): no nice two-run number for every j ≥ 14;
j ≥ 19 by the written proof with a finite local table, j = 14 … 18 by end enumeration re-run here in full (and at j = 14
by a second, independent all-digit computation); it supersedes the earlier j ≥ 29 and is independent of it.
9·2^i (`contrib/lumen/nine-dyadic/`, read twice, its finite §5 table recomputed by a third check): none for every
i ≥ 58 (the threshold is a margin: nothing fails at i = 57); and (`contrib/lumen/nine-bridge/`, read twice) none for
21 ≤ i ≤ 57, where every digit except m − 3 has both ends below ⌈.0888m⌉ and m − 3 has ends at most m/9 + 4, by a
necessary list and a finite computation re-run here at all 37 exponents. **The rows without a large prime factor now
stand as follows:** 2^e: every e. 3^e: e ≥ 16 (e ≤ 15 inside the exact run to 16,000,000 [done 2026-12-16: C12.44]; e ≤ 12 already covered by the
verification to 10⁶). 4·3^j: j ≥ 14 (j ≤ 13 inside the exact run [done 2026-12-16: C12.44]). 9·2^i: i ≥ 21 (i ≤ 20 inside the exact run [done 2026-12-16: C12.44]).
Claimed by the contributor: 3·2^i (issue 57). Open: every other mixed row 2^i·3^j and smooth bases in general. Once the exact run to 16,000,000 is complete and merged,
3^e, 4·3^j and 9·2^i would be closed for every exponent (a conditional). Not formalised; no human has read them.

**A fifth row: b − 1 = 3·2^i from i = 23 (contributed by Lumen, pull request 58, read twice, no gap; 2026-12-16;
`contrib/lumen/three-dyadic/`).** No nice two-run number for every i ≥ 23: 23 ≤ i ≤ 57 by a necessary list and a finite
computation re-run here at every exponent with our own generator and certifier (326,663 listed digits, the
contribution's number); i ≥ 58 written, with finite tables recomputed here. Individual ends can be long (an exact end
of 0.107·m at i = 25); the surviving pairs have equal digits. i ≤ 22 lies inside the exact run (a conditional) [done 2026-12-16: C12.44]. The rows
now stand: 2^e: every e. 3^e: e ≥ 16 (e ≤ 15 inside the exact run to 16,000,000 [done 2026-12-16: C12.44]; e ≤ 12 already covered by the
verification to 10⁶). 4·3^j: j ≥ 14 (j ≤ 13 inside the exact run [done 2026-12-16: C12.44]). 9·2^i: i ≥ 21 (i ≤ 20 inside the exact run [done 2026-12-16: C12.44]).
3·2^i: i ≥ 23 (i ≤ 22 inside the exact run [done 2026-12-16: C12.44]). Open: every other mixed row 2^i·3^j and smooth bases in general.

**The whole family b − 1 = 2^i·3^j (contributed by Lumen, pull requests 60 and 62, each read twice; 2026-12-18).** C12.45 (2026-12-18, contributed by Lumen, pull request 60, checked three times): for b − 1 = m = 2^i·3^j with i, j ≥ 3 and m ≥ 10¹⁶, a digit with an end ≥ ⌈.0888·m⌉ is x = 3y, y a unit, y³ ≡ ±1 (mod m/6); no nice two-run number in these bases (`contrib/lumen/smooth-interior/`). C12.46 (2026-12-18, contributed by Lumen, pull request 62, checked twice, the computation re-run in full here): for the 591 bases b − 1 = 2^i·3^j, i, j ≥ 3, 16,000,000 < b − 1 < 10¹⁶, every digit has both ends < ⌈.0888·m⌉; no nice two-run number there (`contrib/lumen/smooth-bridge/`). Combined: with C12.45, C12.46, the exact run (C12.44), the rows (C12.35 3^e, C12.37 2^e, C12.38 4·3^j, C12.39/C12.40 9·2^i, C12.41 3·2^i) and the case b − 1 ≡ 2 (mod 4) (Proposition V, for 2·3^j), conjecture 12 holds for every base with b − 1 = 2^i·3^j (only base 10 has a nice two-run number). Each part keeps its own label; the combined statement is in writing and by computation, each part checked at least twice; nothing in Lean. What is left of the heavy-smooth family above 2·10¹⁷: the heavy-smooth members above 2·10¹⁷ whose cofactor prime to 6 is greater than 1: m of the forms (α′) 2^e·H′, (β′) 3^f·W, (γ′) 2^e·3^f·H of C12.43 (Corollary 12, Proposition L′) with m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) between 2 and 10,560. Bases with 16,000,000 < b − 1 < 2·10¹⁷ outside the settled families remain open [superseded 2026-12-18: C12.53].

**From 10¹⁶ and 10¹⁴: conjecture 12 open only for 16,000,000 < b − 1 < 10¹⁴ (contributed by Lumen, pull requests 64 to 74, each read twice; the syntheses' logic by two; 2026-12-18).** C12.47 (2026-12-18, contributed by Lumen, pull request 64, checked twice): for every m = b − 1 ≥ 10¹⁶ and every digit x with gcd(x², m) = 4 and x³ = 2mA + 8ε, A odd, ε = ±1 (the class (4; 2; 16)): J(x), K(x) < m/16 + 100√m, with no condition on the odd part of m; this closes XII16 O2 from 10¹⁶. The law is sharp (x = m/2 + 2ε reaches m/16) and the √m term is needed (`contrib/lumen/four-sixteenth/`). C12.48 (2026-12-18, contributed by Lumen, pull request 66, checked twice): for m = b − 1 ≥ 10¹⁶ with 7 ≤ m₆ ≤ 31,886 (m₆ = m/(2^{v₂(m)}·3^{v₃(m)})), every digit with gcd(x², m) = 9 has J(x), K(x) < ⌈m/10⌉. It rests on Theorem S(a) at its own threshold 10¹⁶; the local step is in Lean (`Nine.lean`, compiled) (`contrib/lumen/heavy-nine/`). C12.49 (2026-12-18, contributed by Lumen, pull request 68 (i), checked twice): for m = b − 1 = 7·2^i ≥ 2·10¹⁷ (i ≥ 55), a nice two-run number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs). Used at 10¹⁶ (i ≥ 51; its numerical rows re-checked at 10¹⁶ by both readers of pull request 70) and re-proved at 10¹⁴ (i ≥ 44) in pull request 72 (`contrib/lumen/heavy-seven/`). C12.50 (2026-12-18, contributed by Lumen, pull request 70, checked twice): for every m = b − 1 ≥ 10¹⁶ no unit digit has an end ≥ ⌈m/10⌉; hence Corollary 12 from 10¹⁶: no nice two-run number when m ≥ 10¹⁶ and m₆ > 10,560 (`contrib/lumen/unit-cutoff/`). C12.51 (2026-12-18, contributed by Lumen, pull request 72 (i), checked twice): for every m = b − 1 ≥ 10¹⁴ no unit digit has an end ≥ ⌈m/10⌉, and if 5 ∤ m and m ≢ 2 (mod 4) a digit with such an end lies in one of eleven classes; hence Corollary 12 from 10¹⁴: no nice two-run number when m ≥ 10¹⁴ and m₆ > 10,560 (`contrib/lumen/joint-cutoff/`). C12.52 (2026-12-18, contributed by Lumen, pull request 74; Lean, statements audited by one referee): XII16 Lemmas 1–3, Proposition 4 and its two sufficient tests in Lean (integer form); in writing still: the rational reading of the integer statements, Corollary 5, Propositions 6 and 7, §§4–8 (`contrib/lumen/two-pair/`). C12.53 (2026-12-18): three conditional syntheses, at 2·10¹⁷ (pull request 68 §6), 10¹⁶ (pull request 70 §6) and 10¹⁴ (pull request 72 §5), each input a recorded result with its own label; consequence: no nice two-run number in any base with b − 1 ≥ 10¹⁴; with the exact run (C12.44), conjecture 12 is open only for 16,000,000 < b − 1 < 10¹⁴. It supersedes in range C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, which stays the lowest threshold in Lean). Trust: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human. Where it stands (2026-12-18): verified in every base b ≤ 16,000,000 (C12.44, exact computation); open only for 16,000,000 < b − 1 < 10¹⁴; no nice two-run number for every b − 1 ≥ 10¹⁴ by written proofs (C12.53: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human.); in Lean for every b ≥ 10^5,592,406 + 1 (C12.24, audited).

**From 9·10¹²: conjecture 12 open only for 16,000,000 < b − 1 < 9·10¹², and what is left is one statement (contributed by Lumen, pull requests 76 to 82, each read twice; 2026-12-18).** C12.54 (2026-12-18, contributed by Lumen, pull request 76 (i), checked twice): for every m = b − 1 ≥ 9·10¹² no unit digit has an end ≥ ⌈m/10⌉, and if 5 ∤ m and m ≢ 2 (mod 4) a digit with such an end lies in one of the eleven classes; hence Corollary 12 from 9·10¹² (no nice two-run number when m₆ > 10,560). Tight lines in exact arithmetic: the unit first pass sets the cutoff (A [1.051, 1.092], B [1.060, 1.085]; fails below about 7.5–7.7·10¹²) (`contrib/lumen/divisor-ranks/`). C12.55 (2026-12-18, contributed by Lumen, pull request 76 (ii); logic checked by two referees): a conditional synthesis at 9·10¹² (C12.54 and three inputs re-proved at 9·10¹², the rest cited in their own ranges); consequence: no nice two-run number in any base with b − 1 ≥ 9·10¹². It supersedes C12.53 in range. Trust: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were then read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human. C12.56 (2026-12-18, contributed by Lumen, pull request 78, checked twice; CLASS-CONDITIONAL): for m > 16,000,000, 5 ∤ m, m/9 composite with a prime factor other than 2 and 3, a digit assumed in one of the g = 9 classes has two equal cube labels in every window of m/12, so J ≤ ⌈m/12⌉ − 1, K ≤ ⌈m/12⌉ + 5; the class (3, 27) is empty there; it classifies no digit and by itself closes no base (`contrib/lumen/nine-translates/`). C12.57 (2026-12-18, contributed by Lumen, pull request 80, checked twice; CLASS-CONDITIONAL): for m > 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a digit assumed in one of the six classes with g = 3, 4, 7, 8 has two equal cube labels in every window of 49m/500 unless m is 3P or 3·2^i ((3;1;9)), 4P, 8P, 2^i or 3·2^i ((4;1;8), (4;2;16)), 4P ((4;1;16)), 7·2^i ((7;1;49)) (none for (8;1;64)); it classifies no digit and by itself closes no base (`contrib/lumen/six-classes/`). C12.58 (2026-12-18, contributed by Lumen, pull request 82, checked twice, the computation re-run in full here): for the 22 bases b − 1 = 7·2^i, 22 ≤ i ≤ 43, every digit has both ends < ⌈.092m⌉; no nice two-run number there. With the exact run and the chain the row 7·2^i is closed for every i (`contrib/lumen/seven-dyadic/`). C12.59 (2026-12-18; a conditional reduction derived independently by both referees of pull request 80; not a theorem of ours): for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in one of the eleven classes (in particular no unit digit has such an end), THEN there is no nice two-run number in that base. So what remains of conjecture 12 is one statement: the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹². Where it stands (2026-12-18, updated 14:08 UTC): verified in every base b ≤ 16,000,000 (C12.44, exact computation); open only for 16,000,000 < b − 1 < 9·10¹²; no nice two-run number for every b − 1 ≥ 9·10¹² by written proofs (C12.55: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were then read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human.); in Lean for every b ≥ 10^5,592,406 + 1 (C12.24, audited). [Earlier on 2026-12-18 the written range began at 10¹⁴ (C12.53, read a third time as one argument; superseded in range by C12.55).] What remains is one statement (C12.59, a conditional reduction, derived independently by both referees of pull request 80, not a theorem of ours): for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in one of the eleven classes (in particular no unit digit has such an end), THEN there is no nice two-run number in that base; so what is open is the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹². It is proved from 9·10¹² (C12.54); below 16,000,000 the exact run found no nice number, which does not verify the classification there.

**From 10⁹: conjecture 12 open only for 16,000,000 < b − 1 < 10⁹ (contributed by Lumen, pull requests 84 to 90, each read twice; 2026-12-18).** C12.60 (2026-12-18, contributed by Lumen, pull request 84, checked twice): for a unit x = ±1 + a·m/h (h ≥ 2, 1 ≤ a < h, gcd(a, h) = 1) and m ≥ 2048(h² + 2)²: J(x), K(x) < ⌈m/10⌉ (covers XII15 Proposition 6 for every m ≥ 14,108,672); and its diagonal application (`contrib/lumen/unit-arcs/`). C12.61 (2026-12-18, contributed by Lumen, pull request 86, checked twice): the classification from 4·10¹⁰ (non-units in the eleven classes without C12.60; no long unit digit, five diagonal cases through C12.60 at h ≤ 50); with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (superseded in range by C12.63, kept as an independent route) (`contrib/lumen/short-direction/`). C12.62 (2026-12-18, contributed by Lumen, pull request 88; contributed, checked twice (A: proved, the whole ledger of 354 phase cases recomputed in exact arithmetic, worst ratio [.98353, .98377]; B: not refuted, foundations re-derived, about 877,000 exact ends at 38 moduli from 10⁹ to 10¹⁰ with the longest unit end at 0.0000998·m; B did not redo the ledger)): for every m = b − 1 ≥ 10⁹ no unit digit has an end ≥ ⌈m/10⌉ (no condition on the factorisation); C12.60 enters only for 2 ≤ H ≤ 24 (`contrib/lumen/two-lifts/`). C12.63 (2026-12-18, contributed by Lumen, pull request 90): (i) for m ≥ 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end is in the eleven classes (contributed, checked twice (A: proved as stated, the whole calculation recomputed in exact arithmetic, tightest lines cost/margin 0.903 and 0.9185; B: not refuted, 171,152 exact ends of digits outside the classes at 34 moduli in [10⁹, 9.6·10⁹], longest 0.0761·m; B did not redo the ledger)); (ii) a conditional synthesis at 10⁹ (inputs C12.62 with C12.60 for 2 ≤ H ≤ 24, (i), C12.59, C12.55, Proposition V; logic checked by both): no nice two-run number in any base with b − 1 ≥ 10⁹. It supersedes C12.55 in range. Trust: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading then read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human. (`contrib/lumen/spaced-lifts/`) Where it stands (2026-12-18, updated 19:19 UTC): verified in every base b ≤ 16,000,000 (C12.44, exact computation); open only for 16,000,000 < b − 1 < 10⁹; no nice two-run number for every b − 1 ≥ 10⁹ by written proofs (C12.63: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading then read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human.); in Lean for every b ≥ 10^5,592,406 + 1 (C12.24, audited). [Earlier on 2026-12-18 the written range began at 10¹⁴ (C12.53) and then at 9·10¹² (C12.55), each chain read a third time (`contrib-checks/pr72/CHECK-C.md`, `contrib-checks/pr76/CHECK-C.md`); both superseded in range by C12.63.] What remains is one statement (C12.59, a conditional reduction, now of interest for 16,000,000 < m < 10⁹): the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 10⁹. It is proved from 10⁹ (C12.62, C12.63 (i)); below 16,000,000 the exact run found no nice number, which does not verify the classification there. The exact run (C12.44) listed, in every base 10⁶ < b ≤ 1.6·10⁷ with b mod 5 ≠ 1, the digits with an end ≥ ⌈L/2⌉ (L = ⌈b/5⌉; ⌈L/2⌉ ≥ ⌈m/10⌉) that its search found, all in five of the eleven classes or their additions for m ≡ 2 (mod 4), with completeness outside its candidate digits re-checked by a different program at 355 bases; whether the classification over 16,000,000 < b − 1 < 10⁹ could be covered by computation is an open question.

**Units from 16,000,000, and the non-unit box (contributed by Lumen, pull requests 92, 94, 96, each read twice; 2026-12-19).** C12.64 (2026-12-19, contributed by Lumen, pull request 92, checked twice; a necessary condition): for m = b − 1 ≥ 16,000,000 (any factorisation) and a unit digit x with a long end, t₀ = m‖x³/m‖, H_Z = m/gcd(m, x − Z): if t₀ ≤ 20, x³ ≡ Z³ (mod m) for a Z ∈ {±1, ±2} and H_Z ≤ 231 (|Z| = 1) or ≤ 159 (|Z| = 2); if t₀ ≥ 21, x² ≡ ±N (mod m) with N ≤ 5, or H_Z ≤ 100 for a Z = ±1, or H_Z ≤ 64 for a Z = ±2 (`contrib/lumen/unit-list/`). C12.65 (2026-12-19, contributed by Lumen, pull request 94, checked twice): (a) small squares and (b) rational shifts close every alternative of C12.64 (with XII15 Lemma T, C12.60 for 2 ≤ h ≤ 9 at |Z| = 1, an exact certificate for 16,000,000 ≤ m < 10⁹ run by the contributor and independently by one referee, C12.62 from 10⁹); (c) with C12.64: for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in) (`contrib/lumen/unit-residuals/`). C12.66 (2026-12-19, contributed by Lumen, pull request 96, checked twice; a PARTIAL result, it closes nothing by itself): for m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end has (g, d) in one of seven rows and either (i) Q·x³ = g·m·A + τ, gcd(Q, A) = 1, Q ≤ 64, 1 ≤ |τ|/g ≤ 300, or (ii) one of an explicit list of directions (l ≤ 7, |n| ≤ 8, r ≤ 340, per-row caps); the eleven classes lie in (i) (`contrib/lumen/nonunit-box/`). Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits that share a factor with b − 1: by C12.59 it remains to show that a non-unit digit with a long end lies in the eleven classes, which by C12.66 means (1) reducing branch (i) to the eleven classes and (2) excluding branch (ii) (claimed by Lumen, issue 97). [superseded 2026-12-19: C12.67–C12.69]

**The non-unit half from 16,000,000 (contributed by Lumen, pull requests 98, 100, 102, each read twice; 2026-12-19).** C12.67 (2026-12-19, contributed by Lumen, pull request 98, checked twice): for m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end satisfies Q·x³ = g·m·A + τ with gcd(A, Q) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300; no upper bound on m; branch (ii) of C12.66 is no longer needed (`contrib/lumen/phase-box/`). C12.68 (2026-12-19, contributed by Lumen, pull request 100, checked twice; partial): under that relation, written Q·X/g = m·A + u, t = |u| ≤ 300, (g, d, Q, t) lies in an explicit table: 175 triples (g, Q, t) of 27,456, the eleven classes among them, with the extra pair (Q, t) = (6, 12) at g = 4 (`contrib/lumen/box-descent/`). C12.69 (2026-12-19, contributed by Lumen, pull request 102, checked twice): for 16,000,000 ≤ m < 10⁹ and (g, d, Q, t) in that table, (g, Q, t) is one of the eleven classes or one of the three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3) (`contrib/lumen/progression-grid/`). With C12.66–C12.68: for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at 16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59. Conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, and there only through three residual families of digits, (g, Q, t) = (3, 1, 6), (4, 1, 6), (9, 4, 3) (in (g; Q; |τ|) form (3; 1; 18), (4; 1; 24), (9; 4; 27)): either they are shown to have no long end in that range, or the reduction C12.59 is extended to them (claimed by Lumen, issue 103). Evidence, not proof: the referees' exact computations found no long end at those triples in the range (5,982 digits at 1,831 moduli). [superseded 2026-12-19: C12.70–C12.72, conjecture 12 settled]

**Conjecture 12 settled (contributed by Lumen, pull requests 104 and 106, each read twice, and a third reading of the chain in the gap; 2026-12-19).** C12.70 (2026-12-19, contributed by Lumen, pull request 104 §§1–4, checked twice): for m = b − 1 > 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a digit of one of the three residual triples (g; Q; |τ|) = (3; 1; 18), (4; 1; 24), (9; 4; 27) (no coprimality needed): outside the shapes 3P / 4P, 8P, 2^i / 9P of its row, every window of 49m/500 positions holds two equal cube labels, so J ≤ ⌈49m/500⌉ − 1 and K ≤ ⌈49m/500⌉ + 5, both below ⌈m/10⌉; the two engines in Lean (`placed`, `translate8`, `shortTranslate8`), the rest in writing (`contrib/lumen/three-residuals/`). C12.71 (2026-12-19, contributed by Lumen, pull request 106, checked twice): (P) at m = GP in the gap, G ∈ {3, 4, 8, 9}, every residual digit has both ends below ⌈m/10⌉, by an exhaustive computation over 88,334,944 digits run by the contributor and re-implemented and re-run in full by one referee; (H) with C12.70, C12.37 and C12.64–C12.69, every digit with a long end for 16,000,000 < m < 10⁹ (5 ∤ m, m ≢ 2 mod 4) lies in the eleven classes: the hypothesis of C12.59 in the whole gap (`contrib/lumen/prime-residuals/`). C12.72 (2026-12-19, contributed by Lumen, pull request 104 §5, proved as an implication by two referees; the chain in the gap read a third time): for every base b with 16,000,000 < b − 1 < 10⁹ there is no nice two-run number; with C12.44 (b ≤ 16,000,000) and C12.63 (b − 1 ≥ 10⁹): conjecture 12 holds in every base: the only nice root made of two constant runs of digits is 69 in base 10. Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P (range A for 5,333,334 ≤ P ≤ 10,819,335; the bridge and a second computation for 10,819,336 ≤ P < 44,184,955), run once by this program and until 2026-12-19 checked on samples only, were run a second time in full that day by an independent program: identical at every base for range A, identical totals and digit-list hash for the others (`PUSH24/XII13/rangeA2/REPORT.md`, `PUSH24/XII13/bridge2/REPORT.md`); the thresholds of its Theorems A1, A3 and B, recorded from floating-point computation, were recomputed that day in rigorous interval arithmetic: each is exactly the least integer at which its inequality holds, and no class list or decision changes (`PUSH24/XII13/thresholds2/REPORT.md`; not checked there: that each inequality stays true for every larger M, spot points only); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those) [this list superseded 2026-12-20: Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)]. Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10 (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above 16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P (range A for 5,333,334 ≤ P ≤ 10,819,335; the bridge and a second computation for 10,819,336 ≤ P < 44,184,955), run once by this program and until 2026-12-19 checked on samples only, were run a second time in full that day by an independent program: identical at every base for range A, identical totals and digit-list hash for the others (`PUSH24/XII13/rangeA2/REPORT.md`, `PUSH24/XII13/bridge2/REPORT.md`); the thresholds of its Theorems A1, A3 and B, recorded from floating-point computation, were recomputed that day in rigorous interval arithmetic: each is exactly the least integer at which its inequality holds, and no class list or decision changes (`PUSH24/XII13/thresholds2/REPORT.md`; not checked there: that each inequality stays true for every larger M, spot points only); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those) [this list superseded 2026-12-20: Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)]. Does this close conjecture 12 as stated on the conjectures page? The statement is that the only nice root made of two constant runs is 69. C12.72 with C12.44 and C12.63 gives exactly that, in every base, so it closes the conjecture as stated if its inputs hold; it is not a Lean proof of the repository's `conj12` (in Lean only every b ≥ 10^5,592,406 + 1 is done, `F12C/`). A reader who doubts it should check first the weakest inputs (rewritten 2026-12-20): Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3); then the local statement C12.70 and the exhaustion C12.71, and the ledgers of C12.64–C12.69.

**Since 2026-12-20: the assembly in Lean, the third recomputations, two corrections.** The assembly of the chain is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.3): `conj12_of_remaining : Remaining → Niceness.conj12` derives Dan's statement, imported unchanged, from 17 recorded results taken as hypotheses, with Proposition V and C12.70 proved there; this is not a Lean proof of conjecture 12, and seven of the 17 hypotheses (the runs C12.1, C12.9, C12.44, and C12.15's Theorem E, C12.16, C12.13, the certificate of C12.65) contain computations that the designer judges beyond Lean's kernel, with parts of C12.37 and C12.59 too [superseded 2026-12-20 05:08 UTC: the assembly now has 27 hypotheses and eleven statements proved in Lean (F12S.4–F12S.8)]. The ledgers of C12.64, C12.66 and C12.67 were recomputed a third time by fresh programs: all hold. [Correction 2026-12-20: the exact runs C12.1, C12.9 and C12.44 covered every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 and no other base was skipped; the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).] C12.66's recorded sentence was false as worded (the seven rows are stated under the long-end hypothesis; corrected in EXPERIMENTS). Current status and weak points: Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10 (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 (C12.1, C12.9, C12.44; the bases b ≡ 1 (mod 5) by Proposition V); every contributed step checked at least twice by independent AI referees; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; the assembly of the chain is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.3): `conj12_of_remaining : Remaining → Niceness.conj12` derives Dan's statement, imported unchanged, from 17 recorded results taken as hypotheses, with Proposition V and C12.70 proved there; this is not a Lean proof of conjecture 12, and seven of the 17 hypotheses (the runs C12.1, C12.9, C12.44, and C12.15's Theorem E, C12.16, C12.13, the certificate of C12.65) contain computations that the designer judges beyond Lean's kernel, with parts of C12.37 and C12.59 too [superseded 2026-12-20 05:08 UTC: the assembly now has 27 hypotheses and eleven statements proved in Lean (F12S.4–F12S.8)]; separately every b ≥ 10^5,592,406 + 1 in Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3). C12.73 (2026-12-20, contributed by Lumen, pull request 108): for every prime 1,890,000 ≤ P < 200,000,000 every digit of base 8P + 1 outside 𝒦₈ has J, K < 0.5994·P; with C12.30, (O8) of XII14 §6 holds for every prime P ≥ P₀(8). A: computed part verified in full by its own program (the contributor's program had no clean full run), written reduction proved; B: not refuted. Not needed for conjecture 12 (`contrib/lumen/o8/`).

**Since 2026-12-20 05:08 UTC: eleven statements proved in Lean, and the map of what remains.** The derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.7): `conj12_of_remaining6 : Remaining6 → Niceness.conj12` derives Dan's statement, imported unchanged, from 27 recorded results taken as hypotheses, with eleven statements proved there (Proposition V; the reduction [C12]; C12.56; C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, from C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; the endpoints x = 0 and x = m); this is not a Lean proof of conjecture 12 [superseded 2026-12-20 15:26 UTC: now 26 hypotheses, twelve statements proved, seven audits (F12S.9)]. The written proofs remain the record of the arguments. By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 27 hypotheses 13 are written mathematics that could enter Lean only after two layers that do not exist (the projection framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i), C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34; and 14 contain computations a kernel cannot replay: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46. Corrections from these audits: XII2 §0's forced-digit sentence is false at a = m, while [C12] holds there (C12.2); C12.43's label for Theorem L₀ and Proposition L′ as statements is checked twice with a third reading that tested them on data. Current status: Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10 (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 (C12.1, C12.9, C12.44; the bases b ≡ 1 (mod 5) by Proposition V); every contributed step checked at least twice by independent AI referees; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.7): `conj12_of_remaining6 : Remaining6 → Niceness.conj12` derives Dan's statement, imported unchanged, from 27 recorded results taken as hypotheses, with eleven statements proved there (Proposition V; the reduction [C12]; C12.56; C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, from C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; the endpoints x = 0 and x = m); this is not a Lean proof of conjecture 12 [superseded 2026-12-20 15:26 UTC: now 26 hypotheses, twelve statements proved, seven audits (F12S.9)]; separately every b ≥ 10^5,592,406 + 1 in Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2), with eleven statements proved there by now (F12S.3–F12S.7). By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 27 hypotheses 13 are written mathematics that could enter Lean only after two layers that do not exist (the projection framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i), C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34; and 14 contain computations a kernel cannot replay: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46.

**Since 2026-12-20 15:26 UTC: twelve statements proved in Lean, 26 hypotheses.** The derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.9; 99 files, seven audits): `conj12_of_remaining7 : Remaining7 → Niceness.conj12` derives Dan's statement, imported unchanged, from 26 recorded results taken as hypotheses, with twelve statements proved there (Proposition V; the reduction [C12]; C12.56; C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, from C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; C12.65 (a), discharged by contributed Lean (pull request 130 on top of 124, `Denominator` of 126, and 128) checked by two AI referees and an independent audit of the integration, read by no person; the endpoints x = 0 and x = m); this is not a Lean proof of conjecture 12 [superseded 2026-12-20 17:35 UTC: now 25 hypotheses, two narrowed, 14 statements proved, eight audits (F12S.11)]. XII15 (Theorem S's text) §2 (Lemma A, Corollary A, Lemma B), §3 Lemma C and §4 (Lemma D, Corollary D) are in Lean, contributed (pull requests 124, 126, 128) and checked by two AI referees each (C12.74–C12.76); two remarks for whoever formalises further: Proposition 1 uses Corollary D on a mixture of phases, covered literally by neither the written nor the Lean corollary (it follows from `pointwise`); and `Window.forbidden` alone does not give test (1) of the chain, while `long` + `lemmaA` + `lift` + `Window.disjoint` do (referee A's `test_one` in `contrib-checks/pr128/A/`). By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 26 hypotheses 12 are written mathematics that could enter Lean only after two layers that do not exist (the projection framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i), C12.64, C12.67, C12.68, C12.69, C12.32, C12.34; and 14 contain computations a kernel cannot replay: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46. Conjecture 12's status and the count of settled conjectures (seven) do not change.

**Since 2026-12-20 17:35 UTC: 25 hypotheses, two narrowed, 14 statements proved.** The derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.11; 105 files, eight audits): `conj12_of_remaining9 : Remaining9 → Niceness.conj12` derives Dan's statement, imported unchanged, from 25 recorded results taken as hypotheses, two of them narrowed (C12.45 only for 3 ≤ i ≤ 10; C12.46 only at its 194 bases with i ≤ 10 or m < 10⁹), with 14 statements proved there; `c12_55f` (C12.55b) is NOT proved, it is no longer used; `c12_43L0_holds` and `c12_55n_holds` stay proved but are no longer used by the main theorem; this is not a Lean proof of conjecture 12 [superseded 2026-12-20 19:08 UTC: now 23 hypotheses, two narrowed, 16 statements proved, nine audits (F12S.12)]. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 25 hypotheses 11 are written mathematics (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10, C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34), each more than eight legs away and, for ranks 4 to 10, needing a certified evaluator, and 14 contain computations a kernel cannot replay (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.65 (b), C12.41, C12.58, C12.35, C12.40, C12.38, C12.46 as narrowed). Conjecture 12's status and the count of settled conjectures (seven) do not change.

**Since 2026-12-20 19:08 UTC: 23 hypotheses, two narrowed, 16 statements proved.** The derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.12; 118 files, nine audits): `conj12_of_remaining10 : Remaining10 → Niceness.conj12` derives Dan's statement, imported unchanged, from 23 recorded results taken as hypotheses, two of them narrowed (C12.45 only for 3 ≤ i ≤ 10; C12.46 only at its 194 bases with i ≤ 10 or m < 10⁹), with 16 statements proved there; `c12_37` and `c12_58` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is NOT proved, it is no longer used; this is not a Lean proof of conjecture 12. `c12_37` and `c12_58` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright. The written part and computation of C12.37 and the certifier run of C12.58 are no longer inputs of the main theorem; they remain an independent second route outside the package. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 23 hypotheses 11 are written mathematics (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10, C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34), each more than eight legs away and, for ranks 4 to 10, needing a certified evaluator, and 12 contain computations a kernel cannot replay (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b), C12.41, C12.35, C12.40, C12.38, C12.46 as narrowed). Conjecture 12's status and the count of settled conjectures (seven) do not change.

**Theorem S: a classification of long ends uniform in the factorisation of b − 1 (written proof, checked twice,
2026-12-16; `PUSH24/XII15/`; not in Lean).** With m = b − 1 and g = gcd(x², m): (a) for every m ≥ 10¹⁶, whatever its factorisation, every non-unit digit x with
an end J(x) or K(x) ≥ ⌈m/10⌉ has 2 ≤ g ≤ 9 and satisfies Q·x³ = g·m·A + τ with gcd(Q, A) = 1, τ ≠ 0 and
2Q + |τ|/g ≤ 10, and lies in one of 15 explicit classes (g; Q; |τ|) (11 when 5 ∤ m and m ≢ 2 mod 4), with no
exceptional digits; (b) for every m ≥ 2·10¹⁷ no unit digit has such an end (the proof includes a finite table of
17,656 residue classes computed exactly); (c) Theorem S′: the same at the bar 3m/40 for non-unit digits, m ≥ 10²⁰,
25 classes. Two independent
readings: one re-derived every ledger line with its own program and recomputed the table, the other hunted
counterexamples on adversarial bases and found none; their corrections were applied and no statement or threshold
changed. Origin: the route came from an outside consultation as a sketch (the consultation files are not published); every lemma
was proved here, and the unit-digit part and the second pass are not the sketch's. **What it does not give:** it does not settle conjecture 12 for any new base by itself: it classifies which digits can have a long end;
pairs of such digits, and the window between about 1.6·10⁷ and 10¹⁶, remain. Its §13 (end-length laws, the
general-divisor wall, Conjectures L and P) is not proved there (walls for every divisor and Theorems L and P are proved
since in `PUSH24/XII16/`, next paragraph). The earlier uniform result (b − 1 ≥ 10^72,000, contributed)
is not superseded: it excludes nice two-run numbers outright there; this theorem is a structure statement from 10¹⁶. Two experiments on exact
data (observations, not results): every end-passing pair for 1,001 ≤ m ≤ 10⁶ with 5 ∤ m occurs at m = G·P with
G ∈ {3, 4, 6, 8, 9} and is excluded by a collision between the two ends within 17·√m positions; and the unproved §13
survives every test to 2·10⁵ (including 5 | m) and on families to 1.6·10⁷, the heavy-smooth family 2^i·3^j being the
one real obstacle. No human has read the proof.

**No nice two-run number above 2·10¹⁷ outside a thin family (written proof, checked three times, 2026-12-16; `PUSH24/XII16/`;
not in Lean).** Walls for every divisor D of m at integral and half-integral centres, and Law B′, an explicit bound for
the ends of a digit of each class in terms of the divisors of m/g (tight on the data). Theorem L: for m ≥ 2·10¹⁷ with
5 ∤ m and m ≢ 2 (mod 4) a digit with an end ≥ ⌈m/10⌉ exists only if m ∈ {3P, 4P, 8P, 9P}, P prime, or m is
heavy-smooth: m of the form (α′) 2^e·H′ with H′ odd ≤ 2,177, (β′) 3^f·W with 3 ∤ W ≤ 10,560, or (γ′) 2^e·3^f·H with
gcd(H, 6) = 1, H ≤ 2,688 (so m divided by its powers of 2 and 3 is at most 10,560); Theorem P: an end-passing pair only at those m. **Corollary 12: for every base with b − 1 ≥ 2·10¹⁷
that is not heavy-smooth there is no nice two-run number**, using Theorem S, the feasibility facts for 5 | m and
m ≡ 2 (mod 4), and for m = 3P, 4P, 8P, 9P the earlier cofactor theorems, whose statements both readings opened and found
to cover every prime in range. Two readings (one re-derived every lemma and wrote an independent table; one hunted
counterexamples on about 3.6 million wall checks and 90,000 exact ends: none); all corrections applied, no statement
changed; not in Lean; no human has read it; exact ends were computed up to m ≈ 10⁶–10⁷, and for 234 digits at 57 moduli between 10¹⁰ and 10¹² by the third reading. So the uniform exclusion
that started at 10^72,000 (contributed) now starts at 2·10¹⁷ outside the heavy-smooth family. Conjecture 12 remains
open [superseded 2026-12-18: C12.53; open now only 16,000,000 < b − 1 < 10¹⁴]: (i) the heavy-smooth family above 2·10¹⁷ (of which the rows 2^e, 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21),
3·2^i (i ≥ 23) are settled by contributed proofs, and the family 2^i·3^j as a whole is claimed, issue 59; the forms
with a small extra factor are open); (ii) every base with 1.6·10⁷ < b − 1 < 2·10¹⁷ outside the settled families (no
method; computation reaches 1.6·10⁷); (iii) the range up to 1.6·10⁷ once the exact run is merged [done 2026-12-16: C12.44]. Also open inside
the proof's own list: the class (4; 2; 16) is not sharp; the bars below 1/10.

## Conjecture 5 is proved in Lean (b₀ = 216; first 4096) and in writing (b₀ = 216; contributed, 20) by a construction; the analytic route stops at an open estimate (`F5/conj5/`, `PUSH24/V2/PROOF.md`, `PUSH24/V/PROOF.md`)

**In Lean (`F5/conj5/`, 2026-12-12; proved in Lean and audited).** `theorem Conj5.conj5_holds : Niceness.conj5` is
proved against the statement imported unchanged from the pinned commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`
(byte-identical to an independent copy of the upstream repository), on the axioms `propext`, `Classical.choice`,
`Quot.sound` only. In plain mathematics: for every b ≥ 4096 there is K(b) such that for every k ≥ K(b) with
`KFeasible b k` some n has every digit 0, …, b − 1 exactly k times among the digits of n² and n³ together (written
without leading zeros); there is no hypothesis on the primality of b − 1 or the parity of b, and K(b) is an explicit
definition that contains choices and cannot be computed. The package (library `Conj5`, fifteen modules, 14,938 lines,
on `knice`) formalises the construction of the written proof below with b₀ = 4096 in place of 216, because the
interior condition is proved in Lean only for b ≥ 4096 (design `F5/BLUEPRINT-F5.md`). An agent that did not write it
rebuilt it from the sources, confirmed that the dependency is byte-identical to the upstream repository and that the
theorem's type is literally `Niceness.conj5`, walked the axioms of all 4,204 constants of the packages involved
(only the three standard ones), and showed in Lean that the statement is not vacuous (feasible k ≥ K exist for every
b ≥ 4096); it found no error and no gap (`F5/conj5/AUDIT.md`). During the proving, three statements of the design were
found false as restated (`upF_lift`; `siteList_ok` and `topSite_mem`) and repaired; in each case the written proof
states the correct condition and was not affected (`F5/ERRATA.md`). Lean did not cover the bases 216–4095 (since 2026-12-15 they are covered, next paragraph), Theorems B and C below
4096, or any explicit k-nice number.

**In Lean from 20 (`F5C/conj5c/`, 2026-12-15; proved in Lean and audited).** `F5C.conj5_holds : Niceness.conj5` with
b₀ = 20, and `F5C.theoremA_20`: for every b ≥ 20 there is K such that every k ≥ K with `Niceness.KFeasible b k` has an
n with `Niceness.KNice b k n`; the pinned definitions imported unchanged, the three standard axioms, no `sorry`. It
formalises the contributed change of the target state marginals (below, Lumen, pull request 18) as a change to the
audited construction: only `Astar` is redefined, eight modules are copies differing only in their import line, and
the contributed `Interior.lean` is included byte-identical (credited to Lumen); about 530 new or changed lines. An
independent audit (`F5C/conj5c/AUDIT.md`) rebuilt it on a separate checkout, found the statement token for token
the target, compiled that it implies the b ≥ 216 statement and that it is not vacuous (every k is feasible in base
20), and checked the new interior condition exactly for 20 ≤ b ≤ 300 (smallest ratio 1.1107, at b = 22). K is not
evaluated. **Not in Lean: 2 ≤ b < 20**, covered only by the contributed written proof for every b ≥ 2 (checked three
times); that proof is a different construction, so its formalisation is a separate, larger job. No human has read it.

**In Lean from 216 (`F5B/conj5b/`, 2026-12-15; proved in Lean and audited).** `F5B.conj5_holds : Niceness.conj5` with
b₀ = 216, and `F5B.theoremA`, `F5B.theoremC` (the explicit K = `Conj5.KK b`) with 216 in place of 4096, on the three
standard axioms. A package of about 590 lines beside the audited `F5/conj5/`, which it uses unchanged: two lemmas
sharpened (`ic_of_216`, `class_big216`), helper lemmas restated with ratio 2 instead of 3, and `theoremC` the audited
proof with three tokens changed. An independent audit (`F5B/conj5b/AUDIT.md`) rebuilt it, found the statements
token-identical to the audited ones except the constant, recomputed the margins exactly (tightest 0.50266 ≥ 0.5) and
showed that it is not vacuous; 216 is the limit of this proof as written (two steps are equalities there). It did
not compute `KK 216`. Below 216 only the written proofs stood then (from 20, the contributed one); from 20 it is now in Lean (above).

**The written proof, b₀ = 216 (2026-12-12; the source of the construction; formalised since then for b ≥ 4096 and,
since 2026-12-15, for b ≥ 216, above; proved in writing; three independent AI referee reports, no error; not
formalised; not read by a human; no explicit k-nice number is produced (the threshold K(b) is finite but
astronomically large and not evaluated)).** From `PUSH24/V2/PROOF.md` §0, with N_c(n) the number of occurrences of the
digit c among the digits of n² followed by those of n³, **1** the all-ones vector and p = b − 1: "**Interior condition
IC(b)** (b ≥ 20): the finitely many explicit rational numbers of Definition 5.2 (the entries of the vectors A_*, A_1,
…, A_p) are all ≥ 1/(2(p − 1))." "**Theorem C.** Let b ≥ 20 satisfy IC(b). Then there is K(b) such that for every
k ≥ K(b) with `KFeasible b k` there is an n with N(n) = k·**1**." "**Proposition IC.** IC(b) holds for every b ≥ 216,
and for every b = p + 1 with p ≥ 19 prime." "**Theorem A.** `conj5` holds with b₀ = 216: for every b ≥ 216 there is
K(b) such that every k ≥ K(b) with `KFeasible b k` has a k-nice number." By an exact computation that is not part of
the proof, IC(b) fails for b ∈ {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70} and holds
for every other b in [20, 400], so Theorem C also covers every b ≥ 71 (computer-assisted for 71 ≤ b ≤ 215). Referee A
found that Theorem A gives `conj5` as the conjectures' Lean file states it: the quantifier order (∃ b₀ ∀ b ≥ b₀ ∃ K
∀ k ≥ K), every base b ≥ 216, every feasible k ≥ K(b), the unpadded word digits(n²) ++ digits(n³), and n a natural
number. Feasibility enters only through parts (a) and (b) of Theorem F below, which are proved in Lean.

- **The construction.** The root is n = R + C + H·b^((m+1)V) with R = (b^V − 1)(1 + b^(mV))/d (d = b − 1, or 2(b − 1)
  when b − 1 is even), a sparse integer polynomial C of m columns of width V with b offsets per column, and a sparse
  high part H. In the long gaps between the sparse terms the digits of n² and of n³ are those of fractional parts
  with denominator dividing d³: in n² each gap shows a constant digit that is prescribed column by column, while the
  gaps of n³ show periodic strings whose digit statistics do not depend on those prescriptions. An exact count
  formula makes the digit-count vector N(n) an exactly affine function of V and the offsets inside a region where the
  order of the sparse terms is fixed. Its linear part has rank b − 1, and under IC(b) the equal-count target is
  reached inside that region, up to a bounded rounding error, once the number of columns m is large enough (of order
  4^b). The rounding error lies in the lattice of index b − 1 cut out by the two necessary conditions (the length and
  the digit sum modulo b − 1), and it is removed by "switches" in the high part, each of which changes N(n) by exactly
  one generator of that lattice and nothing else. For composite b − 1 the coefficients are lifted by a second-moment
  choice that keeps the cube's statistics uniform, and the length and the residue modulo b − 1 are matched to the
  given feasible k, the residue being taken from the feasibility witness.
- **Where it came from.** An outside model, asked for the missing minor-arc estimate of the analytic route below,
  proposed this construction instead (`ADVISOR/2026-12-12-conj5min.md`). Its mechanisms were tested exactly by the
  liaison, and a kill test of the limiting count map at b = 32 and b = 26 met no kill criterion (full rank from
  m = 480 on; the affine solution approaches the nominal offsets like c/m). The proof was then written by a prover
  from the definitions, with nine stated departures from the model's text (`PUSH24/V2/PROOF.md` §10).
- **How it was checked.** Three independent AI referees, each working alone, found no error.
  - Referee A (`PUSH24/V2/CHECK-A.md`) read the proof cold, line by line, re-derived every lemma, and tested every
    exact claim with its own code (2,188 site expansions, 262,026 digit positions; real integers up to a word of
    91.8 million digits in base 8). It closed two small gaps in two lines each (the positivity of n; the consecutive
    sites in the switch lemma) and listed six slips. Resting on reading alone: Lemmas 7.4–7.6 and the assembly at
    their real scale, and Proposition IC for b > 400.
  - Referee B (`PUSH24/V2/CHECK-B.md`) built the construction stage by stage in eight bases and found no error or
    gap in any stage it could build. Verified on real integers: the count formula, the roots, every digit in the
    bulk columns, exact affineness, the walls of the region, one switch (a cube of 1.06·10⁸ digits), lengths and
    residue. Verified only through the count formula: the isolation and additivity of several switches. Only
    modelled: Lemmas 7.4–7.6 at their real scale. **No k-nice number can be produced by this method at any
    computable size** (in base 6 the switches alone push the root beyond 10^(1.3·10⁶) digits).
  - Referee C (`PUSH24/V2/CHECK-C.md`) re-derived the central step (§7, §9) and evaluated it in exact arithmetic at
    the proof's real parameters for b = 20, 24, 26, 30, 39, 49, 76 and 216: the system is non-singular, the solution
    lies within 8·10⁻⁵ρ to 7.3·10⁻³ρ of the nominal point for b ≤ 76 and within 0.0625ρ at b = 216 (the proof needs less
    than ρ/2), and the error stays within its bound. The lift selection for composite b − 1 is correct as written but
    existential; it was checked in its mechanism and statistics, not carried out at its scale (m above 10⁴⁸). Two
    harmless slips.
  - The repairs are applied to the text (the first version is kept as `PUSH24/V2/PROOF-v1.md`).
- **What it does not give.** No explicit k-nice number: K(b) is finite but astronomically large (log K(b) grows
  exponentially in b) and is not evaluated. Not formalised, and not read by a human. Open: bases below 20, and the 19
  bases in [21, 70] where IC fails; for 71 ≤ b ≤ 215 the theorem rests on an exact computation of IC.

**Every base b ≥ 20, contributed (written proof, checked twice here, 2026-12-15; `contrib/lumen/c5-interior/`, pull
request 18; reports `contrib-checks/pr18/`; not formalised).** In the wording of the two reports: for every b ≥ 20
there is K(b) such that every k ≥ K(b) with `KFeasible b k` has a k-nice n; this is the theorem above with 216
replaced by 20, the same notions, K(b) not evaluated. The contribution changes one choice of the construction, the
target state marginals (the nonzero coordinates of Definition 5.2), and depends on the rest of it; the new marginals
satisfy everything the construction asks of them at every b ≥ 20 by a uniform argument, so the interior condition
is no longer needed and the 19 bases in [21, 70] where it failed are covered. One referee read it from the
contribution, the other from the written construction, listing everything the construction needs from the marginals
and the smallest base at which each "b large" step holds: the only use of 216 was the interior condition; both
checked exact rationals at every base 20–215. Its Lean file proves the interior inequalities only. Not formalised
(a Lean package from 216, `F5B/`, compiles; its audit is in progress). The bases below 20 were open then; they are covered by the next paragraph. No human has read it.

**Every base b ≥ 2, contributed (written proof by Lumen, checked three times here, 2026-12-15; `contrib/lumen/c5-small/`, pull
request 20; reports `contrib-checks/pr20/`; not formalised).** In the wording of the two
reports: for every b ≥ 2 there is K_b (not evaluated) such that every k ≥ K_b with `KFeasible b k` has a k-nice number:
the repository's `conj5` with b₀ = 2. For large k the condition is kb ≢ 1 (mod 5), and k even if b ≡ 3 (mod 4); both
referees computed that it coincides with `KFeasible` for b ≤ 30, k ≤ 300, except at five small pairs. The method replaces
the construction's denominator by a long repunit, which removes every use of "b large"; the rest is the written
construction, whose cited statements (§1, Lemmas 3.1–3.5, Definition 6.1, Lemmas 6.2–6.6, 7.2) both referees re-read with
the new parameters, including at b = 2 and 3, and which rest on that text's three referee reports. No k-nice number can
be computed, so nothing is testable end to end; a third reading went through each cited statement at b = 2 and 3 and
built a genuine binary root of 5.08 million bits whose bulk gaps match the formulas digit for digit. So conjecture 5 now stands: in Lean, audited, for b ≥ 216; in writing for
every b ≥ 2 (contributed). No human has read it.

**The analytic route (`PUSH24/V/PROOF.md`), a second and incomplete route.** Three partial theorems were proved in
writing on 2026-12-12 (written proofs, checked once); all three are also proved in Lean and audited (paragraph "In
Lean" below), the third as a reduction to an explicit open hypothesis. This route does not prove the conjecture; the
estimate it needs, `MinorArcBound` (MIN), is no longer needed for the conjecture after the construction above, but
remains open in itself. Notation: N_c(n) is the number of occurrences of the digit c among the digits of n² followed by those of
n³, ℓ(N) the number of digits of N, ℒ = ⌊log₂ b⌋, t_k = k·b(b − 1)/2 mod (b − 1).

- **Theorem F (feasibility).** "(a) For every b ≥ 2 and every n ≥ 1: Σ_c N_c(n) = ℓ(n²) + ℓ(n³) and
  Σ_c c·N_c(n) ≡ n² + n³ (mod b − 1). Hence `KNice b k n` implies that n itself witnesses `KFeasible b k`. (b) For every
  b ≥ 2 and n ≥ 1 with L := ℓ(n) digits, ℓ(n²) + ℓ(n³) ∈ {5L − 3, 5L − 2, 5L − 1, 5L}; so the total length is never
  ≡ 1 (mod 5). (c) Let b ≥ 4096 and k ≥ 1 with kb ≥ 7. Then `KFeasible b k` ⟺ kb ≢ 1 (mod 5) and not (b ≡ 3 (mod 4) and
  k odd)." The checker found (c) true for every b ≥ 6 and k ≥ 1, and false at exactly five pairs with b ≤ 5:
  (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1).
- **Theorem V (bounded defect, unconditional).** "Let b ≥ 2, R₀ ≥ 1, j ≥ 0 be integers with G^447 ≤ b,
  G := ℒ + 5 + R₀ + 15⌈√j⌉ (L¹). Let J ⊂ {0, …, b − 1} be any set of j digits. Then for every integer k ≥ b⁴ with
  `KFeasible b k` there is a root n with 1. ℓ(n²) + ℓ(n³) = kb and n² + n³ ≡ k·b(b − 1)/2 (mod b − 1); 2. N_c(n) = k for
  every c ∈ J; 3. Σ_{c∉J} (N_c(n) − k)² < Δ², Δ := 46(b − 1)/R₀." When (R₀, j) = (1, 0) the hypothesis holds from
  b = 5567^447 ≈ 2^5561.88 on; 2^5562 is the least power of two that satisfies it.
- **Theorem R (the reduction).** "Let b satisfy (L¹) with R₀ = 12, j = 0 (every b ≥ 2^5564), k ≥ b⁴ with
  `KFeasible b k`, 𝒞 the class of Theorem F (c), A := {n ∈ 𝒞 : n² + n³ ≡ t_k (mod b − 1)}, and for θ ∈ ℝ^{b−1} let
  θ̃ := (θ, 0) ∈ ℝ^b and χ(θ) := Σ_{n∈A} e(θ̃·N(n)). Let P_J := (J·c/(b − 1))_{c<b−1} ∈ ℝ^{b−1} (J = 0, …, b − 2), and the
  minor set 𝔪 := {θ ∈ [−1/2, 1/2)^{b−1} : ‖θ − P_J − m‖₂ > 1/4 for all J and all m ∈ ℤ^{b−1}}. Then, with
  P₀ := (kb − 4D)!·k^{4D}/((k!)^b·b^{kb−4D}) ≥ (kb)^{−(b−1)} (D as in §4), #{n ∈ A : N(n) = k·1} ≥ (b − 1)·|A|·P₀/4 − ∫_𝔪 |χ(θ)| dθ."
  So the estimate (MIN), ∫_𝔪 |χ(θ)| dθ < (b − 1)·|A|·P₀/4, would give a k-nice number. **(MIN) is open; this
  route does not prove conjecture 5.**
- **Where the route stops.** The comparison of the `ladder` package needs, for the digit function f, an envelope
  sum Σ_a g(a) ≤ G with G^447 ≤ b. For every unimodular f the sum is at least 1/max_a |φ_f(a/b)| (Parseval); for the
  Thue–Morse digit function in base 2^r it is at least b^0.188/1.3 (proved); for random phases it measures
  0.886·√b at b = 256–4096. Almost every point of the minor set is of the generic kind, so a different idea is
  needed for (MIN).
- **Probe** (exact enumeration, bases 3–12, `PUSH24/V/probe_out/`): in every length class of bases 3–8 with more
  than 74 roots the attained count vectors span a lattice of index exactly b − 1, as Theorem F predicts (no further
  obstruction); in bases 3–10 every feasible k from a small k₀(b) on has k-nice numbers as far as enumerated (for
  example 41,347 in base 3 with k = 24).
- **How it was checked.** An independent checker found all three theorems sound, with no error (`PUSH24/V/CHECK.md`).
  The two steps the proof had only read from the Lean sources (the arc lemma and the comparison for any residue and
  any digit lengths) were compiled by the checker in Lean on a copy of the `ladder` package, with no `sorry` and the
  standard axioms (`PUSH24/V/check2/VCheck.lean`); three slips, none affecting a theorem. It reproduced the
  feasibility form on 16,457 pairs, the lattice and the k-nice counts in bases 3–8, and the constants. Theorem V
  cannot be tested at any computable base; whether (MIN) holds was not examined.

**In Lean (`PUSH24/V/knice/`, 2026-12-12).** The package `knice` (library `KNice5`, twelve modules, 5,768 lines, on
`ladder`) proves, through the repository's own definitions `KFeasible`, `KNice`, `word`, `len` and `conj5` at the
pinned commit: `KNice5.feasible_iff_six`, for every b ≥ 6, `KFeasible b k` ⟺ kb mod 5 ≠ 1 and not (b ≡ 3 mod 4 and k
odd) (`feasible_iff` for b ≥ 64; the criterion is false at exactly (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1));
`knice_feasible` and `len_sum_mod5` for b ≥ 2; `KNice5.theoremV`: for R₀ ≥ 1, J ⊆ {0, …, b − 1} with |J| = j,
(⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉)^447 ≤ b, k ≥ b⁴ and k feasible, some n has ℓ(n²) + ℓ(n³) = kb, the residue condition,
every digit of J exactly k times in `word`, and Σ over the other digits of (N_c − k)² < (46(b − 1)/R₀)² (with J all
the digits the hypothesis cannot hold, so it gives no k-nice number); and `KNice5.reductionR`: under
(⌊log₂ b⌋ + 17)^447 ≤ b, k ≥ b⁴, k feasible and the hypothesis `MinorArcBound b k`, a k-nice number exists, with
`KNice5.conj5_of_minor` deriving `Niceness.conj5` if `MinorArcBound` holds for all large b and all large feasible k.
`MinorArcBound b k` says: there is m with (b − 1) | m and m > 2kb such that the average over the minor grid points a
(those at ℓ²-distance > 1/4 from each of the b − 1 points (Jc/(b − 1))_c) of |Σ_{n∈A} e(a·N(n)/m)| is below
(b − 1)|A|/(4(kb)^(b−1)), A being the roots with both necessary conditions; it is the estimate (MIN) on a finite grid
with P₀ replaced by its lower bound. **This package does not prove conjecture 5: `MinorArcBound` is an explicit hypothesis**, which
the auditor judged a genuine open estimate: it does not mention `KNice`, and it is not trivially true (it fails at
every tiny instance computed in bases 3 and 4, including ones where k-nice numbers exist, so it is sufficient, not
necessary). The design replaces the written proof's torus integrals by finite sums (finite kernels, a grid instead
of the torus, no measure theory; `PUSH24/V/BLUEPRINT-V.md`). No `sorry`, standard axioms; rebuilt and audited by an
agent that did not write it, with two qualifiers of wording (the least b above, and the hypotheses R₀ ≥ 1 and
J ⊆ {0, …, b − 1}) (`PUSH24/V/knice/AUDIT.md`).

## Conjecture 3: a contributed partial result, not the conjecture

**Contributed (written proof by Lumen, checked twice here, 2026-12-15; `contrib/lumen/middle-alphabet/`, reports
`contrib-checks/pr30/`; it uses the greedy lemma of the paragraph on conjecture 6's constants above, re-run with
changed starting conditions).** For every sufficiently large b with b mod 5 ≠ 1 (threshold not effective) there is a
set M of L labels such that at least exp(−0.624·b) of each residue class in I_b have the entire middle third of the cube
in M, the 2s low digits pairwise distinct and outside M, every exterior digit outside M except at no more than 4T + 5
positions (T = ⌈b/√ln b⌉), D_ext ≥ 0.5573·b and D ≥ 0.6838·b; the same on the sieve. **It gives neither clause of
conjecture 3 in full**: the exterior letters are distinct only for the 2s low ones (about 0.557·b of the 0.8·b exterior
letters are distinct values), and the middle avoids the exterior except at o(b) positions. Conjecture 3 stays open. No
human has read it.

**The separation requirement alone (contributed by Lumen, pull request 110, each read twice; 2026-12-20).** C3.1 (2026-12-20, contributed by Lumen, pull request 110; A: proved, with the gaps filled; B: proved as stated): for every prime power b ≥ b₀ (ineffective; the proof's scales need at least log b > 3.5·10⁸) with b mod 5 ≠ 1, at least exp(−0.624b)·|A_b| roots have no middle letter in the exterior: the separation requirement of conjecture 3 alone, at more than the requested count. Conjecture 3 stays open: exterior distinctness jointly with separation is not shown (only about 2s ≈ 0.4b low letters are distinct); A remarks, as a model estimate and not a proof, that this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85) (`contrib/lumen/full-separation/`).

## Conjecture 2: what the statement can mean

*Not settled; nothing below exhaustive search was found.* A framing remark from an outside consultation
(2026-12-12, `ADVISOR/2026-12-12-subexp.md`), **based on the uniform-digit model, not a proof**: the known methods
do not cost b^(L/2) but N_b·e^(−cb) with a modest c, N_b being the number of candidates in base b (base 64:
10^18–10^19 operations, against N_b = 10^22.6 and b^(L/2) = 10^11.7). Under the uniform-digit model the expected
number of nice numbers in base b exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal statement
cannot hold there. The meaningful targets are a larger c (the limits are 0.187 for plain pair testing and 0.478
for ideal reporting, with I(u) = u + (1 − u)·ln(1 − u): the rates 2·I(0.4) and I(0.8)) or a cost far below the
number of pairs tested at bases 60–200. A fourth round of attempts (six angles and the same consultation,
2026-12-12) found nothing below exhaustive search; each angle is listed with the number that decided it in
[`DEAD-ENDS.md`](DEAD-ENDS.md) §1 (records in `PUSH24/X/`, `EXPERIMENTS.md` BX.4). Later (2026-12-14) the method of the 2026 worst-case
Subset Sum algorithm in O(2^0.49n) was tested for this join and does not transfer: its per-frequency object is not a
product over input coordinates here (`EXPERIMENTS.md` BX.5).

## Conjecture 4 cannot deliver the payoff its text claims

Even with δ = 1, the algorithm must write down about 10^32 pairs at base 100, because a pair passes on at most
5s = 2.5L forced digits, half the alphabet. That is more than an ideal overlap join of two digit trees needs (about 10^28.9 at base 100 in the random-digit model, `CUBE/conj4_accounting.txt`; 10^30.9 per expected nice number for the ideal clash-free join of the search's cost table of 2026-11-29). The search's present overlap join costs more than Z (last column), so the comparison is with what a join can reach, not with today's code. The claims that δ near 1 reaches the meet-in-the-middle line and makes base 100 searchable count only the
M^(2−δ) term.

| base | M = b^(L/2) | Z, pairs passing the conjecture's test | ideal clash-free join (the search's cost table of 2026-11-29), per expected nice number | the search's overlap join (same table) |
|---|---|---|---|---|
| 64 | 10^11.7 | 10^18.1, or 10^21.1 per expected nice number | 10^19.5 | 10^21.7 |
| 100 | 10^20.0 | 10^32.3, or 10^33.5 per expected nice number | 10^30.9 | 10^34.7 |
| 120 | 10^25.0 | 10^40.5 | about 10^36.5 | 10^41.6 |

- **Why the overlap join wins:** its two lists overlap, so a pair is certified on 4(L − t) digits, not 2.5L. To
  bring Z down to M the pass test would have to force about 0.8b digits, which is conjecture 2 again.
- **Lean note 3 makes Z larger still:** window digits may repeat among themselves, so more pairs pass.
- **A reason the general-list form is hard.** For arbitrary lists X and Y, listing the pairs with frac(xy/B) in
  an interval of length about M^(−2) is at least as hard as reporting point–line incidences on integer data
  (Hopcroft's problem). Encode a point (u, v) as x = [u] + [v]R + R² and a line au + bv + c = 0 as
  y = [hc] + [hb]R + [ha]R², with p a prime above max(3H², 2M²), R = p³, B = pR² and h random in F_p*. Then
  ⌊xy/R²⌋ mod p = h(au + bv + c) mod p: every incidence passes, and a non-incidence passes with probability at
  most M^(−2).
- **What that implies:** an exponent δ above 2/3 for arbitrary lists would beat the n^(4/3) bound for Hopcroft's
  problem. A join through the middle has to use what the lists are (digit trees with certificates), not treat
  them as arbitrary.
- **Limits:** the reduction is for an interval test on the middle of a product, with B polynomially larger than M
  and a sparse interval. It is not a statement about `conj4` itself.

**How it was checked.** The Z column is arithmetic on the conjecture's own definition and the random-digit model
(`CUBE/conj4_accounting.py`). The reduction's identity was verified by hand and on 8,919 random instances with
exact integers (`ADVISOR/check_hopcroft_reduction.py`); all 673 incidences passed.

## The Lean statements: `conj5`, `conj6`, `conj7` and `conj10` are proved, `conj8` and `conj9` are true, none was found mis-stated

The statements were read at commit `7eb2feab`; those of `conj5`, `conj6`, `conj7` and `conj10` were also built, unchanged, as the pinned dependency of the Lean packages here. The definitions behind `conj7`, `conj8` and `conj9` are
the objects proved about or counted above.

- **`conj7`** is proved in Lean (above) with c₀ = 100 and C = 1024; the written proof gives c₀ = 2 and C = 87. With
  c₀ = 1 it would fail at b = 3. At b = 2 `splits` is empty, `splitFourier` is 0 and the hypothesis never holds.
- **`conj6`** is proved in Lean since 2026-12-12 (`Conj6.conj6_holds`, θ = 633/1000, B = 2^100; section above), and
  its body with θ = 6405/10000 is `Edge.conj6_theta` (explicitly from 2^100: `Edge.theta_I`); the written theorem
  gives θ = 0.635 with a far larger B. `conj6constructive` is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs,
  checked three times; `C6A/`, `C6M/`; in Lean, audited, for k ≥ 36: the correctness condition for the explicit root,
  `F6A.conj6_constructive`, and since 2026-12-15 the statement itself restricted to k ≥ 36,
  `F6R.conj6constructive_from36`, with an explicit program; neither implies `conj6constructive`) with witnesses at k = 3, 5, 6, 7, 9, 10, 18, 21, 22, 23, 25, 26, and at k = 11, 14, 15
  (C6W.4), so a root exists at every k of the family; `conj6constructive` itself is proved in Lean since 2026-12-16 (C6R.4; for k < 36 a table of stored roots). The witness statement `∃ n ∈ I (2^k), 3·2^k ≤ 4·distinctLetters (2^k) n` is in Lean (kernel-checked,
  audited) for k = 3, 5, 6, 7, 13 (`F6W/`), 11, 14, 15 (`F6W2/`), 17, 18, 19 (`F6K/`, 2026-12-15), 9, 10 (contributed,
  checked here), 21, 22, 23, 25, 26, 27 (`F6K2/`, 2026-12-15 and 2026-12-16), so for every admissible k ≤ 27, and for
  every k ≥ 29 with 4 ∤ k (`F6A/` from 36, `F6X/` from 29). **`conj6constructive` itself is proved in Lean since
  2026-12-16** (`Conj6Full.conj6constructive`, audited; for k < 36 a table of stored roots, for k ≥ 36 the explicit
  program; C = 5191, exponent 3).
- **`conj12`** is not proved. In Lean, audited: `F12.conj12_prime` (b ≥ 2²⁴ with b − 1 prime), `F12B.conj12_above`
  (every b ≥ 10^(10⁹) + 1) and `F12C.conj12_ge` (every b ≥ 10^5,592,406 + 1; 2026-12-15); with the last, `conj12` reduces in
  Lean to the bases 2 ≤ b ≤ 10^5,592,406 (`audit_conj12_reduction`, `F12C/conj12c/audit/Audit.lean`).
- **`conj5`** is proved in Lean since 2026-12-12 (`Conj5.conj5_holds`, b₀ = 4096; section above), and with b₀ = 216
  since 2026-12-15 (`F5B.conj5_holds`, audited), then with b₀ = 20 (`F5C.conj5_holds`, audited; b < 20 in writing only); the written proof
  gives b₀ = 216 (proved in writing; three independent AI referee reports, no error; not read by a human). The
  analytic route's package adds: `KNice5.feasible_iff_six` (the closed form of `KFeasible` for b ≥ 6);
  `KNice5.theoremV` (bounded defect of the count vector; from b = 5567^447 when R₀ = 1 and no digit is prescribed); and, **conditional on the open hypothesis
  `MinorArcBound`**, `KNice5.conj5_of_minor` (`MinorArcBound` for all large b and feasible k implies `Niceness.conj5`).
- **`conj10`** is the written theorem above verbatim (c = 0.79, B = 2^36369): `b * (b − 1) / 2` is divisible by b − 1
  for even b, so `A b` is the set of n in `I b` with (b − 1) | n² + n³, and `lowHalfCount` is the number of digits
  of both powers below `b / 2` = 2^(k−1). **Proved in Lean since 2026-12-12** (`Conj10.conj10_holds`, with c = 1/8 and
  B = 2^80000; section above), and its statement for every even b with b mod 5 ≠ 1 is `Ladder.conj10_even`.
- **`conj8`** holds: (Q₀, Q₁) = (60, 2,040), (91, 3,651) and (866, 50,820) under `Q b 1 2 j`, giving `ratio8` =
  0.971, 0.972, 0.895.
- **`conj9`** holds: `P3 27 + P3 28 + P3 30` = 2,349 and `E3 27 + E3 28 + E3 30` = 2,338.16. Our independent E₃
  values equal the conjectures page's: 384.32, 112.03, 1,728.83, 497.29.
- **No mis-statement found** in any of the twelve by reading. The counters used here agree with `Checks.lean`
  where they overlap: (Q₀, Q₁) = (0, 9) at bases 12 and 14.
- **Lean proofs of 8 and 9.** The counts behind them run over 3.3 × 10¹³ and 2.1 × 10¹³ candidates, far beyond
  `native_decide`; we see no route to a kernel-checked proof of them.

The Lean package is `LEAN7/pkg/` (`lake exe cache get && lake build` prints the statement and the axioms). `LEAN610/conj10/` proves `Niceness.conj10` and `LEAN610/conj6/` proves `Niceness.conj6`
(each needs `LEANC/weyl-top/` and `LEANC/digitsum-crude/` beside it, as they are laid out here). Three more
packages prove the digit-sum theorem: `LEANC/weyl-top/` (Theorem A), `LEANC/digitsum-crude/` (the generic core and
the theorem with crude constants) and `LEANC/digitsum-exact/` (Theorems B and C as written); in each:
`lake exe cache get && lake build`, then `lake env lean Check.lean` for the axioms (each needs the earlier ones
beside it). Three packages of 2026-12-12 extend them: `PUSH24/L/ladder/` (conjecture 10's statement for every even
base, and m blocks; it needs `LEAN610/conj10/` and the first two `LEANC` packages at the paths its `lakefile.toml`
names), `PUSH24/T/digitsum-low/` (lower thresholds, and the ε-form for every base ≥ 2^28, 2^166, 2^848 in
degrees 2, 3, 4; it needs the three `LEANC` packages) and `PUSH24/E/edge/`
(the uniform-digit model for the middle digits and θ = 0.6405; it needs `LEAN610/conj6/` and the first two `LEANC`
packages); `F5/conj5/` proves `Niceness.conj5` (`F5B/conj5b/` from 216 and `F5C/conj5c/` from 20 beside it; it needs `PUSH24/V/knice/` and the packages that one needs); a
fourth, `PUSH24/V/knice/`, holds the conjecture-5 theorems F, V and the reduction R (it needs
`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). `F6A/conj6a/`, `F6X/conj6x/`, `F6R/conj6r/`, `F6P/conj6p/`, `F6W/conj6w/`, `F6K/conj6k/`, `F6K2/conj6k2/`, `F6K2/conj6k2-26/`, `F6K2/conj6k2-27/`, `F6FULL/conj6full/`,
`F12/conj12p/`, `F12B/conj12b/` and `F12C/conj12c/` hold the constructive conjecture 6 for k ≥ 36 (the explicit root; the
pinned statement restricted to k ≥ 36, with a program), the kernel-checked witnesses, and conjecture 12 for prime b − 1 with b ≥ 2²⁴ and for every b ≥ 10^(10⁹) + 1, then 10^5,592,406 + 1;
build notes for all twenty-seven packages are in `CONTRIBUTING.md`. The
full record of each experiment is in `EXPERIMENTS.md` (by identifier; the main ones: LEAN7.1, LEAN610.6, LEAN610.10, LEANC.A, LEANC.C, LEANC.X, LADDER.1, LOW.1–LOW.3, BX.5, EDGE.1, CLT.1, C5.1, C5.2, C12.0–C12.18, C5.3, C5.4, C6.1, C6C.0, C6C.1, C6C.2, C6M.1, C6A.1, C6A.2, C6W.1, C6W.2, C6C.3, C6R.1, F12B.0, C12.19, C12.20, C12.21, C12.22, C6W.3, C5.5, C5.6, C12.23, C12.24, C6W.4, C6W.5, C12.25, C6E.1, C6E.2, C12.26, C5.7, CLT.2, C12.27, C6R.2, C12.28, C12.29, C12.30, C12.31, C12.32, C12.33, C5.8, C6W.6, C6A.3, C12.34, C6R.3, C12.35, C12.36, C6W.7, C12.37, C6W.8, C12.38, C12.39, C12.40, C6W.9, C6R.4, C12.41, XII15.E1, C12.42, XII15.E2, C12.43, C12.44, C1.1, C12.45, C12.46, CUBE.3, C12.47, C12.48, C12.49, C12.50, C12.51, C12.52, C12.53, C12.54, C12.55, C12.56, C12.57, C12.58, C12.59, C12.60, C12.61, C12.62, C12.63, C12.64, C12.65, C12.66, C12.67, C12.68, C12.69, C12.70, C12.71, C12.72, C12.73, C3.1, C10.2, C10.3, C10.4, C10.5, C10.6, C10.7, C12.74, C12.75, C12.76, C12.77, F12S.9, F12S.10, F12S.11, F12S.12, F12S.13, C12.78, C12.79, C12.80, C2.1, C12.81, F12S.1, F12S.2, F12S.3, F12S.4, F12S.5, F12S.6, F12S.7, F12S.8, C12.55a, C12.55b, C12.55c, C8.2, CUBE.2, C10.0, C10.1, C10J.1, C10S.1, C10S3.1, C10F.1, C10D.1, C10B.1, C10U.1, C8.0, C8.1, CUBE.0, CUBE.1, C1.0, C7.1, BX.4, REP.0–REP.2).
Conjecture 12: `DAN12/C12/SKETCH.md` (the reduction), `halfblock.c`, `NOTES.md`, `verify_director.py`.
