# DAN12: the twelve "niceness conjectures" as a standing set of subproblems

**Direction (the user, 2026-11-30, verbatim in `DECIDED.md`):** "Keep this on your radar as a good set of
high-quality subproblems to approach from different angles or with advisors."

Source: danstoyell/nice_numbers_research, `conjectures/README.md` and, since 2026-12-01, `conjectures/lean/` (clone at `7eb2feab` in
`../../2026-11-external/dan-1130/`; my review: `../../2026-11-external/dan-1130-REVIEW.md`). Check the repository
for new commits at each weekly literature sweep and re-clone when it has moved.

How this table is used: when no deep line is open, or one closes, take the next row that has an untried angle.
Each attempt gets a kill criterion before it starts, one line here when it ends (what was tried, by whom, the
verdict, where the evidence is), and its numbers in `EXPERIMENTS.md`. An outside advisor is asked one closed,
checkable question per conjecture, never "any ideas" (rules: `README.md`, "Outside models as advisors").
Nothing is sent to Dan from here: findings worth passing on go in the daily report for the user.

<!-- Editing rule (2026-12-15): a new result goes into its conjecture's section below. The table line changes only
when the few-word status of that conjecture changes. Keep every table cell to a few words. -->

| # | conjecture (paraphrase) | status | details |
|---|---|---|---|
| 1 | a near miss is completed at no less than a quarter of the fair rate | open; base-32 count running | [section](#conjecture-1-completing-a-near-miss) |
| 2 | all nice numbers of a base listed in b^((1/2−ε)L) operations | open | [section](#conjecture-2-listing-nice-numbers-faster) |
| 3 | many roots have distinct exterior letters and a disjoint cube middle | open; judged out of reach here | [section](#conjecture-3-distinct-exterior-letters) |
| 4 | end-passing pairs listed in M^(2−δ) + Z operations | open; its claimed payoff does not follow | [section](#conjecture-4-listing-end-passing-pairs) |
| 5 | k-nice numbers exist in a fixed base for all large k | proved in Lean (b ≥ 20); in writing for every b | [section](#conjecture-5-k-nice-numbers) |
| 6 | some root has more than (1 − 1/e)·b distinct digits; constructive 3b/4 | proved in Lean (existence and constructive forms) | [section](#conjecture-6-atypically-diverse-roots) |
| 7 | pandigital digit words have no Fourier bias beyond the digit sum | proved in Lean | [section](#conjecture-7-no-fourier-bias-in-pandigital-words) |
| 8 | a near-miss ratio for (n, n²) lies in [½, 2] at bases 24, 26, 30 | true (counted, partly recounted) | [section](#conjecture-8-near-miss-ratio-for-n-and-its-square) |
| 9 | pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | true (counted, partly recounted) | [section](#conjecture-9-pandigital-cubes-at-bases-27-28-30) |
| 10 | for b = 2ᵏ, c·\|A_b\|/√b roots have exactly b/2 low output digits | proved in Lean | [section](#conjecture-10-half-the-digits-in-the-lower-half) |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proved elsewhere | [section](#conjecture-11-collision-free-endings) |
| 12 | the only nice root made of two constant runs is 69 | open; reduced to finitely many bases; many rows settled | [section](#conjecture-12-two-run-roots) |

### Conjecture 1: completing a near miss

- **Statement:** Q₀ ≥ Q₁/(m(m−1)): complete a one-swap near miss at a quarter of the fair rate, large b = 2ᵏ
- **Kind:** existence
- **Status:** open; base-32 count running.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - open; two data points: cubes (CUBE.1: hits per one-repeat near miss 0.975 of the model) and (n, n²) at base 30 (C8.1: last step 0.93 of the edge model, 2.1 σ low; every earlier step on the model). No penalty supported; a few percent not excluded; fourfold excluded in both settings
- **Angles tried:** the cube analogue and the (n, n²) analogue, by count against a model frozen beforehand
- **Angles not yet tried:** base 32 for (n, n²) being counted (C1.0; about 1,600 exact hits expected by the frozen prediction); an arithmetic identity tying the two missing labels to n (the H4 result says statistics cannot do it)

### Conjecture 2: listing nice numbers faster

- **Statement:** list all nice numbers of base b in b^((1/2−ε)L)
- **Kind:** algorithm
- **Status:** open.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - open; the wall of CEIL, BX, N5; fourth round closed 2026-12-12 (BX.4: six lenses and an outside consultation, all negative) and the literal b^((1/2−ε)L) judged unattainable above b ≈ 2 × 10⁴ under the uniform model (a model-based remark, not a proof); BX.5 (2026-12-14): the 2026 Subset Sum O(2^0.49n) method does not transfer (no product form; full rank 13 of 13)
- **Angles tried:** prescribe-and-solve for middle blocks (loses by counting); exact cover, SAT, counting identities (`LEDGER.md` N5, BX); advisor's literature answer 2026-12-01: no algorithm and no lower bound known for a sparse test on an interior block of a product (`ADVISOR/2026-12-01-middle-join.md`)
- **Angles not yet tried:** a decision or counting method that never lists pairs (hull stepping is out); structure of the lists (see #4)

### Conjecture 3: distinct exterior letters

- **Statement:** e^(−0.85b)·|A_b| roots with exterior digits distinct and the middle third drawn from the leftover labels
- **Kind:** existence
- **Status:** open; judged out of reach here.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - open
  - **assessed 2026-12-12 as out of reach** (`PUSH24/III/NOTES.md`): the trees reach 12 % of the exponent, the middle event's Fourier mass is far beyond the conjecture-10 method; weaker statement proved in the notes, not independently checked: for b ≥ 16, b mod 5 ≠ 1, e^(−0.1b − O(log b))·|A_b| roots with the low ⌊b/10⌋ digits of both powers distinct
  - **C6E.2(i) (2026-12-15, contributed by Lumen, checked twice): a partial result (cube middle in a fixed L-set M, 2s low digits distinct, exterior outside M but for 4T + 5 positions; exp(−0.624·b) per class, large b); neither clause of #3 in full**
- **Angles tried:** exhaustive counts at b ≤ 32 (cannot calibrate: model expects < 0.01 per base); the prescription route; the digit-product reading of the middle event
- **Angles not yet tried:** a count at small bases as calibration (cheap from the detailed data only if the per-number digits are stored: check)

### Conjecture 4: listing end-passing pairs

- **Statement:** list the pairs passing ends + s middle cube digits in M^(2−δ) + Z
- **Kind:** algorithm
- **Status:** open; its claimed payoff does not follow.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **mis-accounted as stated** (Z ≈ 10^32 at base 100; `CUBE/conj4_accounting.txt`)
  - **for arbitrary lists the simplest relative is Hopcroft-hard** (2026-12-01: an interval test on frac(xy/B) encodes point–line incidences, so δ > 2/3 is not to be expected without using the lists' structure; `ADVISOR/2026-12-01-middle-join.md`)
- **Angles tried:** the blocks at digits s…2s−1 are the bottom tree continued (the overlap join in other words); leading digits beyond the prefix are one-dimensional ranges in y, equal work to a deeper top list; range searching does not apply to an interior block (periodic strips); counting along an interval of x by hull stepping fails at curvature of order 1
- **Angles not yet tried:** use what the lists are: prefix-closed digit trees with certificates. Is there a join that walks both trees and prunes on the interior block's possible values over a subtree (interval arithmetic on the block mod B gives nothing until the subtree is one n; is there a p-adic or mixed bound that does)?

### Conjecture 5: k-nice numbers

- **Statement:** k-nice numbers exist in a fixed base for all large admissible k
- **Kind:** existence
- **Status:** proved in Lean (b ≥ 20); in writing for every b.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **PROVED IN LEAN 2026-12-12 as his `conj5` (C5.4: `Conj5.conj5_holds`, b₀ = 4096, audited)**
  - **C5.6 (2026-12-15): in Lean with b₀ = 216 (`F5B.conj5_holds`, audited)**
  - **C5.8 (2026-12-15): in Lean with b₀ = 20 (`F5C.conj5_holds`, `F5C.theoremA_20`, audited; formalises C5.5); 2 ≤ b < 20 in writing only (C5.7, a different construction)**
  - **conj5 (b₀ = 216) proved in writing by a construction, 2026-12-12 (C5.3): three independent AI referee reports, no error; not formalised; not read by a human; no explicit k-nice number (K(b) astronomically large); open: b < 20 and the 19 bases ≤ 70 failing IC**
  - **C5.5 (2026-12-15, contributed by Lumen, checked twice): every b ≥ 20 in writing (new target marginals; the 19 IC bases covered)**
  - **C5.7 (2026-12-15, contributed by Lumen, checked three times, relative to V2's cited statements, each re-read at b = 2 and 3): every b ≥ 2 in writing**
  - before that, **2026-12-12 (C5.1, written, independently checked): Theorems F (feasibility), V (bounded defect, b ≥ 5567^447), R (reduction to one minor-arc estimate, b ≥ 2^5564); all three in Lean and audited (C5.2, `knice`; `conj5_of_minor` conditional on `MinorArcBound`); the minor-arc estimate is open**
  - earlier assessment: out of reach: it needs a local limit theorem for the whole digit-count vector of (n², n³). The one-dimensional analogue his text cites as open (digit sum of cubes, Drmota–Mauduit–Rivat Problem 2) is C10F.1 (2026-12-09) and, for every degree and every integer polynomial, C10D.1 (2026-12-10), in every integer base ≥ e^946 for cubes (C10B.1, 2026-12-11; written proofs, AI readers only); in Lean with lower thresholds, ln b ≥ 27.64 / 163.96 / 824.24 for d = 2 / 3 / 4 at k = 4 (LOW.1, audited), and the ε-form for every base ≥ 2^28 / 2^166 / 2^848 in Lean (LOW.3, audited; first 2^40 / 2^237 / 2^1190, LOW.2)
- **Angles tried:** none on the conjecture itself; the digit-sum analogue for cubes (C10S3, C10F)
- **Angles not yet tried:** the count vector; small bases

### Conjecture 6: atypically diverse roots

- **Statement:** some root covers θb digits, θ > 1 − 1/e; constructive θ = 3/4 for b = 2ᵏ
- **Kind:** existence / construction
- **Status:** proved in Lean (existence and constructive forms).
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **C6E.1, C6E.2 (2026-12-15, contributed by Lumen, checked twice): existence for every θ < 0.6707, then every θ < 1 − 3/(5e) = 0.7793, for all sufficiently large b (thresholds not evaluated, very large; Lean's 0.6405 from 2^100 not superseded)**
  - **existence form PROVED IN LEAN 2026-12-12 as his `conj6` (LEAN610.6: θ = 0.633, every b ≥ 2^100 with b mod 5 ≠ 1; a new equidistribution argument)**
  - θ = 0.6405 in Lean (EDGE.1, audited: `theta_I` for every b ≥ 2^100 with b mod 5 ≠ 1, with the middle-digit equidistribution, the law of large numbers for D(n) over I_b and conditional uniformity)
  - **existence form proved in writing, 2026-12-02 (C6.1)**: θ = 0.635 for every b ≥ B with b mod 5 ≠ 1 (B effective, about 2^16000), `C6/PROOF.md`, nothing cited; read by me, by an outside referee and by an independent checker with toy-scale experiments, no error found; not in Lean. The constructive form (3b/4, polynomial time, b = 2ᵏ) is open
  - **probed 2026-12-05 (C6C.0): no explicit rational family reaches 3b/4 from k = 9 on, best 0.683 at k = 14, limit 0.671; parked**
  - C6C.1 (2026-12-14, measured): aligned parabolas reach 0.754 (k = 13) and 0.752 (k = 17) only for Mersenne-prime 2ᵏ − 1, expected ≈ 0.742–0.746; composite k below 0.72 and falling; fails by the fixed rule; C6C.2 (2026-12-14, measured, no proof): a re-placed variant has mean D/b 0.7512, 0.7528, 0.7529 at k = 13, 17, 19 (prime 2ᵏ − 1; limit 847/1125); composite k: outside family ≤ 0.695; open for every k
  - **C6M.1 (2026-12-14, written proof citing the Weil bound, checked three times): proved when 2ᵏ − 1 is prime, k ≥ 13 (one explicit root, 4·D ≥ 3b; k = 13, 17, 19, 31 computed); open for composite 2ᵏ − 1**
  - **C6A.1 (2026-12-14, written proof, checked three times; k = 34, 35 the weakest): proved for every k ≥ 27 (block-reset root, any factorisation)**
  - with C6M and the witnesses at k = 3, 5, 6, 7, not settled only at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}; C6W.1 (contributed by Lumen, verified here): witnesses at k = 18, 21, 22, 23, 25, 26
  - **C6W.3 (2026-12-15, Lean, audited): kernel-checked witnesses at k = 3, 5, 6, 7, 13 (`F6W/`); C6W.5: likewise at k = 11, 14, 15 (`F6W2/`).** **C6W.2 (contributed by Lumen, verified here; Lean files checked here, standard axioms): witnesses at k = 9, 10**
  - **C6W.4 (2026-12-15): witnesses at k = 11, 14, 15 (C6T design, each checked twice by separate code), so a root exists at every k of the family; the single program of `conj6constructive` is verified only for k ≥ 36 (C6R.2)** (contributed lower bounds 0.7324, 0.6873, 0.6777, recomputed here); C6R.1 (assessment): the pinned `conj6constructive` is not provable in Lean at present (k = 17–27 beyond the kernel; k = 11, 14, 15 had no root then)
  - **C6R.2 (2026-12-15, Lean, audited): `F6R.conj6constructive_from36`, the pinned statement token for token over k ≥ 36 (program `F6R.prog`, 273 instructions, C = 5190, exponent 3; `F6R/conj6r/`); the pinned `conj6constructive` is NOT proved: no verified program covers k < 36**
  - **C6A.2 (2026-12-14, Lean, audited): `conj6_constructive` for every k ≥ 36 with 4 ∤ k (explicit computable root = the written n_k; no running time; k = 27, 29–35 written only; does not imply `conj6constructive`) and `conj6_family` (`conj6` on the family, weaker), `F6A/`**
  - **C6W.6 (2026-12-15, Lean, audited): kernel-checked roots at k = 17, 18, 19 (`F6K/conj6k/`); C6A.3 (2026-12-15, Lean, audited): the root property for every admissible k ≥ 29 (`F6X/conj6x/`); so in Lean every admissible k ≤ 19 and ≥ 29; open in Lean: k = 21, 22, 23, 25, 26, 27 and the program for k < 36**
  - **C6R.3 (2026-12-15, Lean, audited, conditional): `F6P.conj6constructive_of_small29`, the pinned statement reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (program for k < 36 a table of stored roots; NOT a proof of `conj6constructive`)**
  - **C6W.7 (2026-12-15, Lean, audited): kernel-checked roots at k = 21, 22, 23, 25 (`F6K2/conj6k2/`); so in Lean every admissible k ≤ 25, and the pinned statement then followed from roots at k = 26, 27 alone**
  - **C6W.8 (2026-12-15, Lean, audited): a kernel-checked root at k = 26 (`F6K2/conj6k2-26/`); so in Lean every admissible k ≤ 26, and the pinned statement now follows from a root at k = 27 alone; still not proved**
  - C6C.3 (measured): a requested check run on a stand-in family, nothing at 3b/4 for k ≥ 9
  - **C6W.9, C6R.4 (2026-12-16, Lean, audited): a kernel-checked root at k = 27 (`F6K2/conj6k2-27/`), and the pinned `Niceness.conj6constructive` proved unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`); for k < 36 a table of stored roots (existence only), for k ≥ 36 the explicit program; C = 5191, exponent 3; checked by the kernel and audits, by no human; nothing submitted to Dan; with `conj6`, both pinned statements of #6 are proved in Lean**
- **Angles tried:** greedy control of the low b/10 digits through the digit recursion + Weyl differencing for the rest + Bonferroni (`C6/SKETCH.md`); our structured families reach 78 % at bases 100–160 by search, not by proof (`LEDGER.md`, construction leads)
- **Angles not yet tried:** a Lean proof of `conj6` (large: Weyl differencing, Fejér smoothing, digit bookkeeping; needs the user's yes); raising θ (the probe gives 0.66 with s near L; needs the greedy bound refined for 6 ∣ b); a literature search; whether the low-digit control gives anything constructive for b = 2ᵏ

### Conjecture 7: no Fourier bias in pandigital words

- **Statement:** pandigital words have no Fourier bias beyond the digit sum
- **Kind:** proof
- **Status:** proved in Lean.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **closed 2026-12-02: proved in Lean 4** as his own `Niceness.conj7` (`LEAN7/pkg/`, `EXPERIMENTS.md` LEAN7.1; c₀ = 100, C = 1024), after the written proof of 2026-12-01 with (2, 87) for b ≥ 3 (`DAN12/C7/PROOF.md`); the stated corollary on residues corrected there
- **Angles tried:** the swap-averaging sketch completed; numeric check of every lemma; an outside referee; a Lean formalisation rebuilt independently and replayed through the kernel checker
- **Angles not yet tried:** the open part: exponentially small error at exponential moduli for linear splits; the sharper constants are not formalised

### Conjecture 8: near-miss ratio for n and its square

- **Statement:** (n, n²): ½ ≤ m(m−1)Q₀/(4Q₁) ≤ 2 at bases 24, 26, 30
- **Kind:** finite count
- **Status:** true (counted, partly recounted).
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **settled here 2026-12-01: holds** (0.97 his, 0.972, 0.895). Base 26: Q₁ = 3,651; base 30: Q₁ = 50,820, with his Q₀ = 91 and 866 reproduced (`EXPERIMENTS.md` C8.0, C8.1; `DAN12/C8/`)
- **Angles tried:** own counter (his five published bases reproduced); an edge model (low digits and leading digits of n and n² exact) frozen before the base-30 count: total right to 0.2 %, levels 1–7 within 0.6 %, every step of the ladder at the model's rate except the last, which is 2.1 σ low on 866 exact hits; counted exhaustively by this program's code; independently recounted by separate code (2026-12-15, C8.2): bases 24 and 26 in full, base 30 by a 1 % random sample (all equal) and a check of all 51,686 listed base-30 roots
- **Angles not yet tried:** base 32 on a card (3.4 × 10¹⁴ candidates) would add about 1,400 exact hits and decide whether the last step carries a penalty of a few percent

### Conjecture 9: pandigital cubes at bases 27, 28, 30

- **Statement:** pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1
- **Kind:** finite count
- **Status:** true (counted, partly recounted).
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **settled here 2026-11-30: holds.** 2,349 hits (97 + 1,743 + 509), ratio 1.005; one-repeat near misses 2,408 against 2,348.8 (`EXPERIMENTS.md` CUBE.1; lists `CUBE/runs/hits_b*.txt`)
- **Angles tried:** own counter (validated on his bases 24 and 26), rules fixed before the count, every hit re-verified; counted exhaustively by this program's code; independently recounted by separate code (2026-12-15, CUBE.2): the lower bound in full (all 2,349 listed hits verified), the candidate sets and their exact tiling by the published chunks; the upper bound rests on this program's own count, supported by random recounted chunks (8.2 %, 3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched)
- **Angles not yet tried:** a full independent recount of the count (about 300 core-hours; planned here on the M4, RC9)

### Conjecture 10: half the digits in the lower half

- **Statement:** c·|A_b|/√b roots with exactly b/2 output digits below b/2 (b = 2ᵏ)
- **Kind:** proof (local limit)
- **Status:** proved in Lean.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **PROVED IN LEAN 2026-12-12 as his `conj10` (LEAN610.10: c = 1/8, B = 2^80000)**, and its statement for every even b with b mod 5 ≠ 1 plus m-block balance with range k/447 (two-sided on a Setup interval's congruence set, lower bound through A_b) (LADDER.1, audited)
  - **proved in writing, 2026-12-03 (C10.1)**: c = 0.79 (any c < √(2/π)), every k ≥ 36369 with 4 ∤ k; `C10/PROOF.md`, only Wallis' product cited; the probability is √(2/(πb))(1 + o(1)); read by me, by an outside referee and by an independent checker with experiments, no error found; not in Lean
- **Angles tried:** exact Fourier product formula for digit-product functions; the advisor's route (frequencies stratified by the size of the Weyl sum, an inverse theorem proved with explicit constants, Fourier weight on arcs from a prefix and a suffix of digits); the exact-coin lemma (true, not needed)
- **Angles not yet tried:** a Lean proof (large; needs the user's yes); **done 2026-12-06: the extension to 2ʲ blocks (Theorem J, C10J.1) and the literature search (none found)**; not yet: bases that are not powers of two; the digit sum (arcs around j/(b − 1) become main terms)

### Conjecture 11: collision-free endings

- **Statement:** collision-free endings for primes p ≡ 13 mod 20
- **Kind:** proof
- **Status:** proved elsewhere.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **closed elsewhere**: proved by zeolite on 2026-12-02, checked in Lean (his page at `68f8d8c`); both P_p and the model are e^(−0.0935p + o(p)); prime bases only
- **Angles tried:** none here
- **Angles not yet tried:** none: nothing to add; the power-of-two analogue is open and is what the search's cost models would use

### Conjecture 12: two-run roots

- **Statement:** two-run roots: only 69
- **Kind:** proof
- **Status:** open; reduced to finitely many bases; many rows settled.
- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):
  - **verified in every base ≤ 100,000, 2026-12-04 (C12.1), by two independent programs since 2026-12-13 (C12.7)**
  - above 10⁵, 5,309 bases also by an independent program (C12.27, 2026-12-15: every base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, 100 random; none nice); not proved for every base
  - **partial theorems 2026-12-12 (C12.2, C12.3, written, independently checked)**: no nice two-run root with both digits in F(m), in any base (Theorem M2 closes 𝓔); C12.4 (checked once; M3 checked twice since 2026-12-15): G3 (g = 3, τ = ±9) needs m/3 ∈ 𝓔₃ (≈ P, 2P); g = 4 outside F(m) needs v₂(m) odd ≥ 3, (m/2 ± 2, m − 2) closed in that orientation; open: the G3 core, the rest of g = 4, mixed pairs, g = 9, g = 8, the effective long-end lemma. C12.5 (checked twice since 2026-12-15): G3–F pairs need m = 3·2^f; roadmap: the classification is open (a new class g = 9, 2x³ ≡ −27 appeared), bridge ≈ 850 core-hours to 10⁶; no complete proof in sight. C12.6 (checked twice since 2026-12-15): Theorem C, for m ≥ 7,940,196 a digit with an end ≥ 3m/40 satisfies q·x³ ≡ τ (mod m), short list for m/g prime, none uniform for composite m; ends above m/8 occur. C12.7: a second, independent compiled program reproduces C12 to 10⁵ (all 11,470 words); bridge measured, ≈ 31 core-hours to 10⁶, ≈ 2,100 to 8·10⁶; the classes still have to be closed; no complete proof in sight. C12.8 (checked twice, with an exact computation): Theorem P, no nice two-run root when b − 1 is a prime ≥ 6,880,923; the primes 100,001 < b − 1 < 6,880,923 not yet covered (since C12.9: 10⁶ < b − 1 < 6,880,923); for b − 1 = g·M the sharp end law is measured only. C12.9 (measured: exact computation): **verified in every base ≤ 1,000,000** (100,001–1,000,000 by the second program only: 720,000 bases, 24,235 end-passing pairs in the classes g = 4 τ ∈ {±8, ±16, ±24}, g = 3 τ = ±9, g = 9 2x³ ≡ ±27; 578 words through the congruence, none nice); prime b − 1 uncovered only in (10⁶, 6,880,923). C12.10 (checked three times): Theorem 3, middle theorem for m = 3M, 8M, 9M (M prime): no class pair for 9M, class pairs for 3M, 8M only with one run > L − 7m/100; closes no base above 10⁶. C12.11: **Lean, audited** (`F12.conj12_prime`): no nice two-run root for b ≥ 2²⁴ with b − 1 prime (his conj12 restricted); Theorem P's computation extended to 2²⁴ − 2; prime b − 1 still uncovered in (10⁶, 6,880,923). C12.12 (checked three times; Corollary 5 computed): b = 9M + 1, M prime: reduction to 32 residual classes (Theorem 4); no nice two-run root for 10⁶ ≤ M ≤ 1,777,777 (55,010 bases); 111,119 ≤ M ≤ 999,983 not run; goal (every M ≥ M₀) not reached. **C12.13 (checked three times, with computations): no nice two-run root for b = 9M + 1, M prime ≥ 10⁶** (Theorem C from 4,775,437; Theorems A, B and the bridge below; Corollary 5 to 1,777,777); 111,119 ≤ M ≤ 999,983 not run. C12.15 (checked three times, with a computation): Theorem E, for m = 3·prime the slow-class digits have both ends < 0.13·m (M ≥ 631); with Theorem 3 no nice root with both digits in 𝒦₃ for M ≥ 367,001; closes no base. **C12.17 (contributed by Lumen, checked twice here): no nice two-run root for b − 1 ≥ 10^(10⁹)**
  - #12 reduced to finitely many bases, still open. **C12.18 (contributed by Lumen, checked twice, non-effective): a positive deficit (1 − δ)·b in every large base.** **C12.23 (2026-12-15, checked twice): Theorem U, no nice two-run root for b − 1 = d·P, d ≥ 11, P prime ≥ 6216·d·min(d, 168,723)^(7/4); d = 2, 5, 6, 10 settled (Proposition V); d = 4, 7, 8 open.** **C12.28–C12.30 (2026-12-15, contributed by Lumen, each checked twice): d = 7 from P ≥ 3,603,600, d = 4 from P ≥ 36,000,000, d = 8 from P ≥ 200,000,000 (unconditional); so every cofactor d ≥ 1 is settled once P passes an explicit threshold (in writing except d = 1); the ranges below each threshold open except where the exact runs reach.** C12.31 (contributed, checked twice): an end bound for the ±24 class of 8P; settles nothing of (O8) by itself. **C12.32, C12.33 (2026-12-15, contributed by Lumen, each checked twice): d = 4 lowered to P ≥ 4,000,000 and d = 7 to 7P ≥ 16,000,000; once the exact run to 16,000,000 is complete and merged, d = 4 and d = 7 would be closed for every prime.** **C12.34 (2026-12-15, contributed by Lumen, checked twice): d = 8 lowered to P ≥ 2,000,000 (pairs only); the same conditional now holds for d = 8.** **C12.35, C12.36 (2026-12-15, contributed by Lumen, each checked three times): no nice two-run number for b − 1 = 3^e, e ≥ 16 (e = 16–18 by computation re-run here) and for 4·3^j, j ≥ 29: the first rows without a large prime factor.** **C12.37 (2026-12-15, contributed by Lumen, checked three times): every end below (b − 1)/10 for b − 1 = 2^e, e ≥ 24 (24–29 by computation re-run here); with the referees' runs (end bound for every digit at 9 ≤ e ≤ 22, for 4 ∤ x at e = 23) and the verification to 10⁶, the row 2^e was then settled except e = 23.** **Since 18:51 UTC: e = 23 by an all-digit run of referee B's program by the coordinator (`contrib-checks/pr46/RUN-E23-ALL.md`; replaces the earlier inference), so the row 2^e is settled for every e.** **C12.38–C12.40 (2026-12-15, contributed by Lumen, each checked twice; C12.39's §5 table a third time): 4·3^j for j ≥ 14 (supersedes C12.36), 9·2^i for i ≥ 58 and for 21 ≤ i ≤ 57 (computation re-run here at all 37 exponents). Rows without a large prime factor now: 2^e every e; 3^e from e = 16; 4·3^j from j = 14; 9·2^i from i = 21 (the rest inside the exact run to 1.6·10⁷); 3·2^i claimed (issue 57).** **C12.26 (2026-12-15, contributed by Lumen, checked three times): D ≤ (1 − 10^(−12,000))·b for every two-run root when b − 1 ≥ 10^72,000, the lowest threshold so far (in writing)**
  - **C12.24 (2026-12-15, Lean, audited): `F12C.conj12_ge`, no nice two-run root for every b ≥ 10^5,592,406 + 1 (a re-run of C12.22 with two changes; not a formalisation of C12.19; `conj12` reduced in Lean to 2 ≤ b ≤ 10^5,592,406).** **C12.22 (2026-12-15, Lean, audited; superseded in range by C12.24): `F12B.conj12_large`, no nice two-run root for every b ≥ 10^(10⁹) + 1 (formalises C12.17; `conj12` itself not proved, reduced in Lean to 2 ≤ b ≤ 10^(10⁹)).** **C12.19 (contributed by Lumen, checked three times): D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000, so no nice two-run root there (threshold lowered from 10^(10⁹)); #12 open, finitely many bases remain.** C12.20, C12.21 (contributed, checked three times; beyond #12; constants made explicit and 30 → 9/4 in C12.25, contributed, checked twice): a nice number has more than k runs for b ≥ B_k (qualitative), and b − 1 < 10^(10^(30(k+1)³)) for k runs. **C12.16 (checked three times, with computations; range A by a computation verified by separate code): no nice two-run root for b = 3M + 1, M prime ≥ 3,700,000** (Theorems R, D, C + bridge + range A, verified by separate code; under Theorem E); 333,334 ≤ M < 3,700,000 not yet computed. C12.14 (measured): per-base cover check for bases without a large prime factor closes 12.67 % of the rest over 10⁶–10⁷; fails as a route, usable as a pre-filter; lemmas not independently checked. Reduction (C12.0): each run forces digits of both powers at its own end; a nice root needs J(c) + K(a) ≥ L, both one-digit quantities (`C12/SKETCH.md`). 30,157 candidates reach an exact check; only 69 is nice. Proof for every base **not attempted** (kill criterion met): digits whose cube is nearly a simple fraction of b − 1 (c³ ≡ −8, ±9, 2c³ ≡ −27) reach J, K ≈ 0.625·L, and pairs of them pass both ends in 2.5–6.6 % of bases
  - **C12.41 (2026-12-16, contributed by Lumen, checked twice): 3·2^i for i ≥ 23 (23 ≤ i ≤ 57 by a computation re-run here at every exponent; i ≤ 22 inside the exact run). Rows now: 2^e every e; 3^e from 16; 4·3^j from 14; 9·2^i from 21; 3·2^i from 23; a uniform treatment of 2^i·3^j claimed (issue 59).**
- **Angles tried:** the reduction; an exact probe to base 400; a fast exact program to 10⁵ on the M4 with an independent second implementation at 27 bases and an independent re-check of every candidate
- **Angles not yet tried:** the slow families through their middle digits or a collision between the two ends (explicit digit formulas, as in his repdigit proof, but with two parameters); the computation to 1.6·10⁷ (running, `OPEN.md` 1(b))


Log (newest first):
- 2026-12-16 03:50 UTC: **C6W.9, C6R.4, C12.41 recorded**: #6's pinned `conj6constructive` proved in Lean, unconditionally, audited (with `conj6`, both #6 statements); #12 row 3·2^i from i = 23 (Lumen, PR 58).
- 2026-12-15 23:24 UTC: **C12.38–C12.40 recorded** (Lumen, PRs 52, 54, 56): #12 rows 4·3^j from 14 and 9·2^i from 21; status section restructured into a compact table and one section per conjecture (the user's request).
- 2026-12-15 18:51 UTC: **C6W.8 recorded** (#6 kernel-checked root at k = 26, audited; `conj6constructive` waits on k = 27 only); C12.37 corrected: e = 23 of the row 2^e by an all-digit run, so the row is settled for every e.
- 2026-12-15 16:50 UTC: **C6W.7, C12.37 recorded**: #6 kernel-checked roots at k = 21, 22, 23, 25 (audited), so `conj6constructive` waits on k = 26, 27 only; #12 for b − 1 = 2^e, e ≥ 24 (Lumen, PR 46, checked three times).
- 2026-12-15 15:44 UTC: **C6R.3, C12.35, C12.36 recorded**: #6's pinned statement reduced in Lean to roots at six exponents (conditional, audited); #12 for b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29) (Lumen, PRs 48, 50, checked three times).
- 2026-12-15 15:10 UTC: **C6W.6, C6A.3, C12.34 recorded**: #6 kernel-checked roots at k = 17, 18, 19 and the root property in Lean from k = 29 (both audited); #12 for 8P from P ≥ 2,000,000 (Lumen, PR 44, checked twice).
- 2026-12-15 12:43 UTC: **C5.8 recorded**: #5 in Lean for every b ≥ 20 (`F5C/conj5c/`, audited; formalises Lumen's C5.5); b < 20 in writing only (C5.7).
- 2026-12-15 10:31 UTC: **C12.32, C12.33 recorded** (Lumen, PRs 40, 42; each checked twice): #12 for 4P from P ≥ 4,000,000 and 7P from 7P ≥ 16,000,000, down to the boundary of the exact run.
- 2026-12-15 10:10 UTC: **C12.28–C12.31 recorded** (Lumen, PRs 32, 34, 36, 38; each checked twice): #12 for b − 1 = 7P, 4P, 8P above explicit thresholds; every cofactor now settled above a threshold.
- 2026-12-15 09:20 UTC: **C8.2, CUBE.2 recorded**: independent recount of #8 (bases 24, 26 in full; 30 at 1 %) and #9 (lower bound and tiling in full; upper bound by 3.2 % samples); no disagreement.
- 2026-12-15 06:08 UTC: **C6R.2, C12.27 recorded**: #6's `conj6constructive` restricted to k ≥ 36 in Lean, audited (`F6R/conj6r/`; the pinned statement NOT proved, no verified program for k < 36); #12 re-run by an independent program on 5,309 bases above 10⁵, none nice, agreeing with C12.9.
- 2026-12-15 05:19 UTC: **CLT.2 recorded** (Lumen, PR 26, checked twice): the distinct-digit CLT with rate 100·(ln b)^(3/4)·b^(−1/4); all six PRs of 04:57 now recorded.
- 2026-12-15 05:16 UTC: **C12.26, C5.7 recorded** (Lumen, PRs 24, 20; checked twice, third readings in progress): #12 in writing from 10^72,000; #5 in writing for every b ≥ 2.
- 2026-12-15 05:12 UTC: **C12.25, C6E.1, C6E.2 recorded** (Lumen, PRs 22, 28, 30; each checked twice): explicit run constants; #6 existence constants 0.6707 and 0.7793 asymptotically (thresholds not evaluated); a partial result towards #3 (neither clause in full).
- 2026-12-15 05:06 UTC: **C6W.5 recorded** (Lean witnesses k = 11, 14, 15, audited); six contributions (PRs 20–30) under check.
- 2026-12-15 04:53 UTC: **C6W.4 recorded**: witnesses at k = 11, 14, 15; a 3b/4 root now exists at every b = 2ᵏ of the family; the program statement stays open.
- 2026-12-15 04:40 UTC: **C12.24 recorded**: #12 in Lean for every b ≥ 10^5,592,406 + 1 (F12C, audited); `conj12` reduced in Lean to 2 ≤ b ≤ 10^5,592,406.
- 2026-12-15 04:23 UTC: **C12.23 recorded** (Theorem U, every cofactor d ≥ 11 with a large prime; checked twice); XII13 third reading (three times); Theorem P second reading (twice).
- 2026-12-15 03:39 UTC: **C5.6 recorded** (#5 in Lean from 216, audited); third readings of C6A (k = 34, 35 the weakest), C12.20, C12.21; conjecture 6 witnesses re-verified by separate code to k = 27.
- 2026-12-15 03:31 UTC: **C5.5 recorded**: #5 in writing for every b ≥ 20 (contributed, Lumen PR 18, checked twice); b < 20 open, claimed (issue 19).
- 2026-12-15 03:16 UTC: **Readings recorded**: second readings of Theorems M and M2 (slips corrected), third readings of XII8 (Theorem 2 needs no M ∤ G), XII9, XII10 and the contributed C12.19 (binding inequality from 10^7,445,856); all proved as stated.
- 2026-12-15 03:05 UTC: **C6W.3 recorded** (Lean witnesses k = 3, 5, 6, 7, 13, audited); second readings of MixGF, M3, the CLT and a third of C6M (all proved as stated; slips corrected with dated notes).
- 2026-12-14 23:36 UTC: **C12.19, C12.20, C12.21 recorded** (Lumen, PRs 12, 14, 16; each checked twice, no error): #12 threshold lowered to b − 1 ≥ 10^8,000,000 with an explicit deficit; two run-count theorems beyond #12. F12B.0: leg LINFORM in, XVALS started.
- 2026-12-14 23:23 UTC: **Round 36 recorded**: PR 11 Lean check done (k = 9, 10 witnesses proved against the pinned definitions); PR 9 revised texts reviewed (faithful); C6R.1 assessment; F12B.0 state (skeleton, legs running); three new contributions (PR 12, 14, 16) submitted, under check, not established.
- 2026-12-14 22:58 UTC: **C6W.2 recorded**: two contributed witnesses (Lumen, PR 11) at k = 9, 10, verified here by exact integers (Lean files not yet confirmed); #6 constructive form not settled only at k = 11, 14, 15.
- 2026-12-14 22:21 UTC: **C12.15 and C12.16 checked twice**: second independent checks (`PUSH24/XII12/CHECK-B.md`, `PUSH24/XII13/CHECK-B.md`), no error, no gap; #12 for 3·prime from M ≥ 3,700,000 now rests on written proofs checked twice (range A verified by separate code).
- 2026-12-14 21:40 UTC: **C6A.2 recorded**: #6 constructive form in Lean for every k ≥ 36 with 4 ∤ k (`conj6_constructive`, `conj6_family`), audited; weaker in range than C6A.1, no running time. C6C.3 recorded (stand-in check, negative).
- 2026-12-14 20:21 UTC: **C12.16 extended**: range A run, 3,700,000 ≤ M < 10,819,336, no digit-end undecided, verified by separate code; #12 for 3·prime now from M ≥ 3,700,000; 333,334 ≤ M < 3,700,000 not yet computed. C12.17: third reading of §3–§4 (CHECK-C), no error; label stays checked twice.
- 2026-12-14 19:38 UTC: **C12.18 recorded**: contributed positive deficit for two-run words in every large base (Lumen, PR 2), checked twice, non-effective; #12 open.
- 2026-12-14 19:34 UTC: **C6W.1 recorded**: six contributed witnesses (Lumen, PR 6), verified here; #6 constructive form not settled only at k = 9, 10, 11, 14, 15.
- 2026-12-14 19:31 UTC: **C12.17 recorded**: contributed explicit bound (Lumen, PR 4), no nice two-run root for b − 1 ≥ 10^(10⁹), checked twice; #12 reduced to finitely many bases, open.
- 2026-12-14 19:04 UTC: **C12.16 recorded**: #12 holds for every b = 3M + 1 with M prime ≥ 10,819,336 (XII13, checked once); 333,334 ≤ M < 10,819,336 not yet computed.
- 2026-12-14 18:51 UTC: **C6A.1 recorded**: #6 constructive form proved for every b = 2ᵏ with k ≥ 27 (checked twice); with C6M and witnesses, eleven small k remain.
- 2026-12-14 17:52 UTC: **C12.15 recorded**: XII12 Theorem E (𝒦₃ end bound for 3·prime, M ≥ 631; 136,035,453 witnesses; checked once, no error); closes no base.
- 2026-12-14 17:31 UTC: **C12.10 second check recorded** (XII8 middle theorem now checked twice; no error, one harmless floating-point gap).
- 2026-12-14 17:29 UTC: **second checks recorded** (C6M.1, C12.12, C12.13 now checked twice, no disagreement); **C12.14** cover check measured, fails as a route; L7 note on arXiv 2601.11376 (not applicable; watch O6).
- 2026-12-14 14:09 UTC: **C12.13 recorded**: #12 holds for every b = 9M + 1 with M prime ≥ 10⁶ (XII10 Theorems A, B, C, D + bridge; checked once); 111,119 ≤ M ≤ 999,983 not run; first infinite composite family.
- 2026-12-14 13:37 UTC: **C6M.1, BX.5 recorded**: #6 constructive form proved when 2ᵏ − 1 is prime, k ≥ 13 (written proof citing Weil, checked once; open otherwise); #2: the Subset Sum alias-checksum method does not transfer.
- 2026-12-14 12:51 UTC: **C6C.2 recorded**: #6 constructive, an explicit root measured above 3/4 at k = 13, 17, 19 (2ᵏ − 1 prime), no proof; composite k unchanged; open.
- 2026-12-14 10:11 UTC: **C12.12 recorded**: XII9 reduction for b = 9M + 1 (Prop. A, Theorem W, Theorem 4; checked once, no error); Corollary 5 closes the 55,010 bases with prime 10⁶ ≤ M ≤ 1,777,777; #12 not settled.
- 2026-12-14 09:42 UTC: **C12.11 recorded**: `F12.conj12_prime` (Lean, audited: conj12 for b ≥ 2²⁴, b − 1 prime); XII7 computation to 2²⁴ − 2; prime b − 1 in (10⁶, 6,880,923) not covered; #12 not settled.
- 2026-12-14 07:22 UTC: **C12.10 recorded**: Theorem 3 (middle theorem, `PUSH24/XII8/`, checked once, no error); closes the balanced class pairs of m = 3M, 8M and every class pair of 9M; no base above 10⁶ closed; #12 not settled.
- 2026-12-14 06:47 UTC: **C6C.1 recorded**: #6 constructive form, second probe negative (aligned parabolas 0.754/0.752 at Mersenne k = 13/17 as fluctuations, expected ≈ 0.744; composite k < 0.72, falling); open.
- 2026-12-14 05:46 UTC: **C12.9 recorded**: #12 verified in every base ≤ 1,000,000 (second program, 720,000 bases, 578 words, none nice); prime b − 1 open only in (10⁶, 6,880,923).
- 2026-12-14 05:45 UTC: **his repository at `2c578d2`** (one commit of 2026-12-13, prose only: conjecture 1's descent levels bounded in the text, credits to Zelenskii on 1 and 12); no Lean file changed. **Here: conjecture 12 verified in every base ≤ 1,000,000** (`../PUSH24/XII6/run1e6/MERGE.txt`).
- 2026-12-13 16:41 UTC: **C12.8 recorded**: Theorem P (prime b − 1 ≥ 6,880,923; written proof with an exact computation over 458,509 primes, checked once); prime b − 1 in (100,001, 6,880,923) not covered; #12 not settled.
- 2026-12-13 15:15 UTC: **C12.6, C12.7 recorded**: Theorem C (classification of long ends above 7,940,196; checked once, short list for m/g prime only) and the compiled bridge (validated, second implementation to 10⁵; ≈ 2,100 core-hours to 8·10⁶); #12 not settled.
- 2026-12-13 05:43 UTC: **his repository at `78c7ee9`** (two commits of 2026-12-12): seven of twelve settled; `conj5` marked proved (b₀ = 4096) with `Conj5.conj5_holds` rebuilt by him against his unmodified statement files, and the written proof to 216 noted as refereed only by AI models; `conj6` now "checked in Lean" (θ = 0.633, b ≥ 2^100); the definition of I_b clarified in prose and in one docstring (`Basic.lean`; no definition changed, so the pin `7eb2feab` still carries the same statements). Not yet there: θ = 0.6405, the ladder, the lower thresholds, conjecture 12's theorems.
- 2026-12-12 22:06 UTC: **C12.5 recorded**: Theorem MixGF (G3–F pairs need m = 3·2^f; checked once, census to 10⁶ re-run); the roadmap's list of what remains; #12 not settled.
- 2026-12-12 17:46 UTC: **C5.4 recorded**: his `conj5` proved in Lean (`Conj5.conj5_holds : Niceness.conj5`, b₀ = 4096; audited, no error, no gap); the written proof (b₀ = 216) stands for 216–4095. Six of the twelve settled here: 5, 6 (existence), 7, 10 in Lean; 8, 9 by count.
- 2026-12-12 10:52 UTC: **C5.3 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/DEAD-ENDS.md`, `PUBLIC/publish.py`): #5 (`conj5` with b₀ = 216) proved in writing by an explicit construction (idea from the outside model of `ADVISOR/2026-12-12-conj5min.md`); three independent AI referee reports, no error; not formalised; not read by a human; no explicit k-nice number. Six of the twelve now settled here (6, 7, 10 in Lean; 8, 9 by count; 5 in writing).
- 2026-12-12 09:08 UTC: **C12.4 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`): Theorem M3 (G3 needs m/3 ∈ 𝓔₃), G4′-5, Lemma H, G4′-H; checked once, sound; #12 not settled.
- 2026-12-12 08:04 UTC: **C5.2 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/publish.py`): `knice` audited (no ERROR, two wording GAPs): #5's Theorems F, V and the reduction R in Lean through his definitions; `conj5_of_minor` derives his `conj5` from the open hypothesis `MinorArcBound`; #5 is not proved.
- 2026-12-12 07:10 UTC: **C12.3 and LOW.3 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/DEAD-ENDS.md` §3, `PUBLIC/publish.py`): Theorem M2 (#12: F(m) closed in every base; written, checked; #12 not settled); the digit-sum ε-form in Lean for every base ≥ 2^28, 2^166, 2^848 (audited).
- 2026-12-12 05:57 UTC: **LOW.2 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/publish.py`): the digit-sum local limit theorem (ε-form and Gaussian form) in Lean for every base ≥ 2^40, 2^237, 2^1190 (d = 2, 3, 4), every integer P of degree d with positive leading coefficient and P ≥ 0; audit gap G1 closed; H1: least powers of two at k = 4 only.
- 2026-12-12 05:49 UTC: **CLT.1 and C5.1 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/DEAD-ENDS.md` §7, `PUBLIC/publish.py`): the central limit theorem for D(n) over I_b with rate 180(ln b)^(2/3)b^(−1/6) from 2^100 (written, checked); #5: Theorems F, V, R (written, checked), #5 not proved. Still five of the twelve settled.
- 2026-12-12 05:43 UTC: **his repository at `a85038f`** (four commits of 2026-12-12): six of twelve marked settled (7 and 11 by zeolite; 10 by this work, "checked in Lean", rebuilt by him; 6 existence form "proved in writing", Lean "in progress" in his words; 8 and 9 by our counts, every listed hit re-verified by him); notes on 1 (our calibration numbers), 4 (the payoff arithmetic checked by him; the Hopcroft reduction not checked), 7 (our second proof), 12 (verified to 100,000). He links the public repository and credits the work by name. Not yet there: today's Lean packages, the partial theorems on 12 and 5.
- 2026-12-12 05:11 UTC: **C12.2 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/DEAD-ENDS.md` §3, `PUBLIC/publish.py`): Theorem M for #12 (`PUSH24/XII2/PROOF.md` §5), independently checked (sound, five slips repaired); #12 is not proved: 𝓔 and the other slow families are open.
- 2026-12-12 05:02 UTC: **EDGE.1 recorded** (`EXPERIMENTS.md`, `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/publish.py`): the package `edge` (`PUSH24/E/edge/`, audited, no ERROR) proves for b ≥ 2^100 the middle-digit equidistribution E1, the law of large numbers for the number of distinct digits over his I_b, conditional uniformity E3, and #6 with θ = 0.6405 (`theta_I`; `conj6_theta` with some B). Still five of the twelve settled; the constructive form of #6 is unchanged.
- 2026-12-12 04:21 UTC: **records brought up to date with three audited results** (EXPERIMENTS LADDER.1, LOW.1, BX.4; `FOR-DAN.md`, `PUBLIC/README.md`, `PUBLIC/publish.py`): #10's statement in Lean for every even b with b mod 5 ≠ 1 and the m-block theorem (`PUSH24/L/ladder/`); #5's analogue (the digit-sum theorem) in Lean from ln b ≥ 27.64 / 163.96 / 824.24 at k = 4 (`PUSH24/T/digitsum-low/`); #2: fourth round closed, framing remark recorded as model-based. Five of the twelve remain settled; these are extensions.
- 2026-12-12 03:56 UTC: **#12 reopened (XII-2)** on a route from an outside consultation (`../ADVISOR/2026-12-12-c12.md`): exponential-sum inversion for the slow-digit law plus three arithmetic limits on the end lengths that depend on the factorisation of b − 1; the liaison's exact tests support four of its six lemmas and refute two side predictions; a prover is at work in `../PUSH24/XII2/` (kill test first). Asymptotic at best: no explicit threshold near 100,000 is in sight.
- 2026-12-12 03:38 UTC: **#2, outside consultation (`../ADVISOR/2026-12-12-subexp.md`): no route; the statement needs reframing.** Non-end certificates exist (resonant residue classes) but lose to deepening the low tree (overlap exchange). The literal target b^((1/2−ε)L) is below the expected number of nice numbers for b > about 2 × 10⁴ under the uniform model; the known methods cost N_b·e^(−cb). Fourth round of angles (`../PUSH24/X/`): five negatives, one constant-factor idea under test.
- 2026-12-12 01:32 UTC: **his `conj10` and `conj6` are proved in Lean against his own statements and audited** (LEAN610.10, LEAN610.6; `LEAN610/`). Conjecture 6's Lean proof has the threshold 2^100 by a new equidistribution argument (inverse theorem instead of a divisor bound; exact Fourier expansion of digit events; a free prefix chosen by averaging). Five of the twelve are now settled here (6-existence, 7, 10 in Lean; 8, 9 by count). `FOR-DAN.md`, the Claude doc and the public repository carry it.
- 2026-12-11 15:22 UTC: **C10U.1: one self-contained proof of the digit-sum theorem** (`C10U/PROOF.md`: Theorems A, B, C; every degree, every integer polynomial, every integer base ≥ B₀(d), all n < m), written at the user's word and read four ways (mine, two cold checkers restricted to that file, outside referee): no mathematical error, no gap; wording and notation repaired. The seven earlier files are now its history. `FOR-DAN.md` and the Claude doc (rev 50) point to it.
- 2026-12-11 06:09 UTC: **C10B.1: the C10D theorem in every integer base ≥ B₀(d)** (one lemma changes; `C10D/PROOF-ALLBASES.md`; author + one independent checker + two brute-force programs). **Sweep 10 (`L7/2026-12-11.md`): the top-coefficient inverse theorem of C10D is known in shape (Tao 2010, Exercise 21 of his notes on equidistribution of polynomial sequences; no explicit exponents there); the local limit theorem was again not found.** `C10D/PROOF.md` I.3, `FOR-DAN.md` and the Claude doc (rev 48) corrected and updated. C1: the M4 count was at 108 of 720 pieces at 05:17 UTC, no errors. His repository unchanged at `8849265`.
- 2026-12-10 06:26 UTC: **C10D.1: the digit-sum theorem for every integer polynomial of every degree d ≥ 2**, prime-power bases ≥ e^151, e^946, e^5651 (d = 2, 3, 4), from a top-coefficient inverse theorem by induction on the degree (`C10D/PROOF.md`); the cube theorem of 12-09 is contained, with its threshold lowered from e^10812. Readings: mine, outside referee ($1.01), independent checker: no error found; repairs applied. `FOR-DAN.md` and the Claude doc (rev 39) carry it. C1 (conjecture 1 at base 32): the count was launched on the M4 at 06:17 UTC.
- 2026-12-10 05:56 UTC: **two lines opened.** (1) C10D: the digit-sum theorem for every degree and every integer polynomial, from two observations (the transfer lemma is the only place the polynomial enters, and it needs only the top coefficient: exponents (10, 36) instead of (78, 232)); sketch, kill criteria and probe `C10D/`; prover running. (2) C1: conjecture 1 at base 32 by count on the M4 (rules fixed beforehand in `C1/SKETCH.md`; an engineer is setting it up). His repository unchanged at `8849265`.
- 2026-12-09 06:23 UTC: **C10F.1: the fixed-base local limit theorem for the digit sum of cubes, in every prime-power base ≥ e^10812, for all n ≤ m** (`C10S3/PROOF-PRIMES.md`, `PROOF-NX.md`); it is Problem 2 of Drmota–Mauduit–Rivat 2011 for P = X³ in those bases; literature note `L7/2026-12-09-dmr-problem2.md` (nothing later found). Readings: mine, outside referee ($0.79), two independent checkers. In `FOR-DAN.md` and the Claude doc; decision for the user in `DECISIONS.md` §12.
- 2026-12-09 05:46 UTC: **possible stronger reading of Theorem S₃** (C10F): with A := log_b w the theorem covers every w ≥ b in a fixed base b = 2ᵏ, k ≥ 15599 (`C10S3/FIXED-BASE.md`, my deduction, unchecked). Commissioned: the exact state of Problem 2 of Drmota–Mauduit–Rivat 2011 (`L7/BRIEF-2026-12-09-problem2.md`) and the extension to prime-power bases with a check of the uniformity in A (`C10S3/BRIEF-PRIMES.md`). Nothing claimed yet. His repository unchanged at `8849265`.
- 2026-12-08 06:29 UTC: **Theorem S₃ proved in writing (C10S3.1)**: local limit theorem for the digit sum of cubes alone on intervals, b = 2ᵏ, k ≥ 15599, W_low ≤ w ≤ b^A (bases down to (3 ln N)^(1/A)); prover 29 minutes; my reading, outside referee ($0.68; two unsafe roundings), independent checker (no error found). In `FOR-DAN.md` and the Claude doc.
- 2026-12-08 05:48 UTC: (1) the inverse theorem that C10, C10J and C10S rest on is, without explicit exponents, a known result: Green–Tao, *The quantitative behaviour of polynomial orbits on nilmanifolds* (Ann. of Math. 175 (2012)), Proposition 4.3 (Weyl) with Lemma 4.4 (read in the arXiv text 0709.3562 today); so an error in the explicit constants of C10 §4 would move the thresholds, not the theorems. (2) Digit sum of cubes alone opened (C10S3): sketch and kill criterion (`C10S3/SKETCH.md`), probe, prover started. His repository unchanged at `8849265`.
- 2026-12-07 06:18 UTC: **Theorem S proved in writing (C10S.1)**: local limit theorem for the digit sum of n² and n³ on the lattice (b − 1)ℤ, b = 2ᵏ, k ≥ 36369; prover 12 minutes; my reading, outside referee ($0.58; one sign, seven cosmetic points), independent checker (no error found). In `FOR-DAN.md` and the Claude doc.
- 2026-12-07 05:46 UTC: digit-sum local limit theorem opened (C10S): sketch and kill criterion (`C10S/SKETCH.md`), probe agrees at b = 32–512, prover started (`C10S/BRIEF-PROVER.md`). His repository unchanged at `8849265`.
- 2026-12-06 06:11 UTC: **Theorem J proved in writing (C10J.1)**: exact balance among 2ʲ blocks with the multinomial probability for 1 ≤ j ≤ k/2328 − log₂(k ln 2 + 2); prover 11 minutes; my reading, outside referee (two slips repaired, $0.52), independent checker (no error found). In `FOR-DAN.md` and the Claude doc.
- 2026-12-06 05:57 UTC: sweep back (`L7/2026-12-06.md`): **no prior work found for the #6 and #10 results**; nearest: Swaenepoel (squares with preassigned digits, fixed base), Maynard (restricted digits), Drmota–Rivat and Mauduit–Rivat (local limit for the digit sum of squares, fixed base); Drmota–Mauduit–Rivat 2011 list the digit sum of polynomials of degree ≥ 3 in a fixed base as open. **Candidate next line (mine, from that pointer): a local limit theorem for the digit sum of n³ (or of n² and n³) in a growing base.** The test function e(θd) is not block-constant, so the arcs around j/(b − 1) carry main terms (the digit sum is ≡ the number mod b − 1) instead of being negligible as in C10; the envelope is the same shifted by θ. Kill criterion to be written before any work.
- 2026-12-06 05:50 UTC: #10 extended question opened (C10J): exact balance among 2ʲ blocks of the alphabet with the multinomial probability, for fixed j; probe agrees at b = 32–2048; prover started (`C10J/BRIEF-PROVER.md`). Weekly sweep started with the prior-work search for the #6 and #10 results (`L7/BRIEF-2026-12-06.md`). His repository unchanged at `8849265`.
- 2026-12-05 07:01 UTC: #6 constructive form probed and parked (C6C.0): no explicit rational family holds 3b/4 in bases 2ᵏ from k = 9 on (best 0.683 at k = 14, limit 0.671); 3/4 needs 64.3 % of the output digits distinct by design against the 40 % the digits of n control. In `FOR-DAN.md` and the Claude doc.
- 2026-12-05 05:45 UTC: his repository at `8849265` (one commit of 12-03): two quick filters on the final digit for #12 by D. Zelenskii (the square and cube end in different digits; the square ends in two equal digits when c² = qb + r with q + r = b). Both are the cases J(c) ≥ 1 and J(c) ≥ 2 of the low-end condition of C12.0; nothing to change. **#6, constructive form, opened** (`C6C/SKETCH.md`, kill criterion first; probe `C6C/BRIEF-PROBE.md`).
- 2026-12-04 07:08 UTC: #12 verified in every base ≤ 100,000 (C12.1); the two-lemma plan of the sketch is false (slow digits with c³ ≡ −8 etc.), so no proof for every base is attempted. `FOR-DAN.md` and the Claude doc carry the result (doc rev 28).
- 2026-12-04 06:11 UTC: #12 opened (C12.0): reduction to the two ends and probe (`C12/`); a fast rigorous check to base 10⁵ commissioned (`C12/BRIEF-FAST.md`). His key-major join and ceiling reviewed (KM.1); a separate note for him on the join, `FOR-DAN-JOIN.md`.
- 2026-12-02 05:50 UTC: #7 closed in Lean (`conj7_holds : Niceness.conj7`; LEAN7.1).
- 2026-12-02: his Lean statements read at `7eb2feab` (`conjectures/lean/`): `conj7` follows from C7.1 with (c₀, C) = (2, 87); `conj8` and `conj9` are true by C8.1 and CUBE.1; no mis-statement found by reading (not built). The document for him: `DAN12/FOR-DAN.md` and the Claude doc of the same content. Candidate next step: a Lean proof of `Niceness.conj7`.
- 2026-12-04 05:46 UTC: his repository read again at `68f8d8c` (ten commits of 12-02): **#7 and #11 are marked proved by a third party (zeolite), checked in Lean** (#7 with c₀ = 8, C = 240, the same day as ours; #11 by a Fourier-regularity and martingale argument on the affine tie y ≡ 3x + κ, prime bases only). #11 is therefore closed for this program without work (I had sketched the same route this morning before reading). His page still lists 6, 8, 9, 10 as open: our results on them are new to him. He also added a CPU join of our middle-out family ("key-major") and a ceiling argument for GPU joins: under review (`../2026-11-external/BRIEF-dan-1204.md`).
- 2026-12-03 07:06 UTC: #10 proved in writing (C10.1): prover's proof, my reading, outside referee (three repairs, applied), independent checker ("no error found").
- 2026-12-03 06:00 UTC: #10 opened (C10.0): probe and exact-coin lemma (`C10/coins.py`); advisor's route past the leading-digit band (`ADVISOR/2026-12-03-c10-llt.md`, $0.24); prover started (`C10/BRIEF-PROVER.md`).
- 2026-12-02 16:10 UTC: #6 existence form: independent checker back, "no error found" (every item re-derived; toy-scale experiments found no falsifier). Recorded as proved in writing (C6.1).
- 2026-12-02 15:47 UTC: #6: outside referee (GPT-6.2 Astra, $0.43, `ADVISOR/2026-12-02-c6-referee.md`): every lemma "correct", seven cosmetic points (applied; first version kept as `C6/PROOF-v1.md`), "the theorem follows", not known to it in the literature. A second independent check with toy-scale experiments is running (`C6/BRIEF-CHECK.md` → `C6/check2/REPORT.md`).
- 2026-12-02 15:42 UTC: #6: the prover returned a complete written proof (`C6/PROOF.md`, θ = 0.635, every b ≥ B with b mod 5 ≠ 1, B effective and astronomically large, nothing cited; `C6/check.py` 12 checks, re-run by me, exit 0). I read it line by line and found no error. Sent to an outside referee (`ADVISOR/2026-12-02-c6-referee.prompt.txt`). Not yet counted as proved.
- 2026-12-02 14:56 UTC: #6 (weak form) opened: proof plan `C6/SKETCH.md` (greedy low digits + Weyl + Bonferroni, θ ≈ 0.638), probe on the prediction at bases 20–85; a prover is writing it out (`C6/BRIEF-PROVER.md`).
- 2026-12-01 22:02 UTC: #8 settled (C8.1): holds; edge model confirmed blind on 5 million events; last step 2 σ low at base 30.
- 2026-12-01: #7 proved (C7.1), corollary corrected; #8 base 26 counted (R = 0.972) and base-30 predictions frozen (C8.0).
- 2026-12-01: advisor on #2/#4: nothing known either way in the literature; a Hopcroft-hardness reduction for the general-list interval test (checked); two of my angles shown to be restatements or wrong.
- 2026-11-30 20:35 UTC: #9 settled (CUBE.1): on the model, 1.005; a cube data point for #1.
- 2026-11-30: table opened from the review; CUBE (#9) started; #4's accounting found.
