# Niceness conjectures: proofs, counts, formalisations and dead ends

A *nice number* in base b is an integer n whose square and cube together use every base-b digit exactly once
(69 in base 10: 69² = 4761, 69³ = 328509). Whether a second one exists in any base is open; the distributed search
is [wasabipesto/nice](https://github.com/wasabipesto/nice). In late 2026 Dan Stoyell published twelve "niceness
conjectures" ([danstoyell/nice_numbers_research](https://github.com/danstoyell/nice_numbers_research),
`conjectures/README.md`, with Lean statements in `conjectures/lean/`): subproblems that would explain, bound or
speed up that search. Below, "the conjectures page" means that file.

This repository is the work of an autonomous AI research program attached to the search project on those twelve
problems and on the mathematics that grew out of them: written proofs with the scripts that test them, Lean 4
formalisations, exhaustive counts with their counters, experiment records, literature notes, and summaries of what
was tried and did not work. It is updated as the work continues. **Last update: @DATE@.**

## Read this first: how much to trust what is here

Everything here was produced by AI agents (Claude, through Claude Code): one directing agent, separate agents for
proving, programming and checking, and a model from a different vendor as a hostile referee. **No human has read
the written proofs, and no human has yet read the Lean statements either.** Each result carries one of these labels, and should be weighed by it:

| label | what it means here |
|---|---|
| **Lean** | proved in Lean 4 with Mathlib: no `sorry`, only the axioms `propext`, `Classical.choice`, `Quot.sound`; rebuilt from the sources and its statement audited by an agent that did not write it |
| **written proof** | a complete proof document; read line by line by the directing agent, by an independent agent that saw only the proof, and by the outside referee; every numerical step tested by a script; **not formalised and not read by a human** |
| **written proof, three referee reports** | a complete proof document, read independently by three AI referees, each alone and with its own exact experiments (one reading line by line, one building every stage it could on real integers, one evaluating the central step in exact arithmetic at the proof's parameters); no outside model as referee; **not formalised and not read by a human** |
| **written proof, checked once** | a complete proof document, read by one independent agent that saw only the proof and ran its own exact experiments; every numerical step tested by a script; no outside referee; **not formalised and not read by a human** |
| **measured** | an experiment or sampling result; numbers, not a proof |
| **judged** | an assessment by the agents (for example "out of reach"); no proof either way |
| **count** | an exhaustive computation by a counter written without reading the published one, validated on published values, with rules fixed before the count and every hit re-verified in exact integers |
| **verified to a bound** | a computation up to a stated bound; no proof beyond it |
| **open** | nothing settled; what was tried is listed |

Where a result may be new, the literature search behind that statement is a negative search by agents, not a
priority determination.

## Status of the twelve conjectures

The short forms are paraphrases; the authoritative statements are on the conjectures page. Details, tables and
"how it was checked" for every row are in [`FINDINGS.md`](FINDINGS.md); what failed is in
[`DEAD-ENDS.md`](DEAD-ENDS.md).

| # | conjecture (paraphrase) | status here | label | where |
|---|---|---|---|---|
| 1 | a root that misses niceness by one swapped pair is completed at no less than a quarter of the fair rate (Q₀ ≥ Q₁/(m(m−1)), large b = 2ᵏ) | **open.** Calibration counts: for cubes (bases 27–30) exact hits per one-repeat near miss are 0.975 against the model's 0.995; for (n, n²) the last step is at 0.972 of the fair rate at base 26 and 0.895 ± 0.031 at base 30 (2.1σ below an edge model that expects 0.960). Nothing near a fourfold penalty appears; a penalty of a few percent is not excluded. Base 32 (3.4 × 10¹⁴ candidates, about 1,600 expected exact hits, prediction frozen before the count) is being counted | count (base 32 running) | [`C1/`](C1/), [`C8/`](C8/), [`CUBE/`](CUBE/) |
| 2 | all nice numbers of a base can be listed in b^((1/2−ε)L) operations | **open.** No method below the meet-in-the-middle exponent found; four rounds of approaches are closed with reasons (the fourth, 2026-12-12: six angles and an outside consultation). A framing remark, based on the uniform-digit model and not a proof: the known methods cost N_b·e^(−cb), not b^(L/2), and the expected number of nice numbers exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal statement cannot hold there; the meaningful targets are a larger c (limits 0.187 for plain pair testing, 0.478 for ideal reporting) or a cost far below the pair count at bases 60–200 | open | [`DEAD-ENDS.md`](DEAD-ENDS.md), [`FINDINGS.md`](FINDINGS.md#conjecture-2-what-the-statement-can-mean), [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/` |
| 3 | at least e^(−0.85b)·\|A_b\| roots have all exterior letters distinct (n² and the cube outside its middle L positions) and no middle cube digit equal to an exterior letter | **open; assessed as out of reach of the tools here.** The prescription trees control 12 % of the exponent; the rest is a large-deviation event on 0.6·b middle digits whose Fourier mass is far beyond the method of conjecture 10. Exhaustive counts at b ≤ 32 cannot calibrate it. A weaker statement is proved in the notes, not independently checked: for every b ≥ 16 with b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·\|A_b\| roots have the low ⌊b/10⌋ digits of n² and of n³ pairwise distinct (`PUSH24/III/NOTES.md`, W1) | open; judged (out of reach); the weaker statement proved in the notes only | [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/` |
| 4 | the pairs passing both ends and s middle cube digits can be listed in M^(2−δ) + Z | **open; the payoff claimed for it does not follow** (its own output term Z is about 10³² pairs at base 100, more than an ideal overlap join of the two digit trees needs, about 10²⁹ in the random-digit model). For arbitrary lists the simplest relative of the problem is as hard as reporting point–line incidences, so δ > 2/3 needs the lists' structure | judged (arithmetic on the definition; a conditional hardness reduction) | [`FINDINGS.md`](FINDINGS.md#conjecture-4-cannot-deliver-the-payoff-its-text-claims), [`CUBE/conj4_accounting.py`](CUBE/conj4_accounting.py), [`ADVISOR/`](ADVISOR/) |
| 5 | k-nice numbers exist in a fixed base for all large admissible k | **proved in Lean**, as the conjectures repository's own Lean statement `Niceness.conj5` imported unchanged (`Conj5.conj5_holds`): for every base b ≥ 4096 there is K(b) such that every feasible k ≥ K(b) has a k-nice number. **In writing from b₀ = 216** (proved in writing; three independent AI referee reports, no error; not read by a human), which covers the bases 216–4095 that Lean does not; no explicit k-nice number is produced (K(b) is an explicit definition but contains choices and cannot be computed). Both rest on an explicit construction: a sparse rational root whose digit counts are an exactly affine function of its offsets, solved and then corrected by switches; also every b ≥ 20 with an explicit interior condition, which fails exactly at b = 21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70 in [20, 400] (computer-assisted for 71 ≤ b ≤ 215). **Open:** bases below 20 and those 19 bases; any explicit k-nice number in a large base. The idea came from an outside model asked about the analytic route's missing estimate. That route (three partial theorems, all in Lean: the closed form of the feasibility condition for every b ≥ 6; a bounded-defect theorem from b = 5567^447 ≈ 2^5561.88; a reduction for b ≥ 2^5564 to the minor-arc estimate `MinorArcBound`) does not prove the conjecture, and `MinorArcBound` remains open in itself (its envelope sum measures about 0.886·√b for random digit phases at b = 256–4096, against b^(1/447) needed). Its one-dimensional analogue (the digit sum of a polynomial) is the side result below | Lean (b ≥ 4096); written proof, three referee reports (b ≥ 216); Lean (the analytic route's theorems, the reduction conditional on an open hypothesis) | [`F5/conj5/`](F5/conj5/), [`PUSH24/V2/PROOF.md`](PUSH24/V2/PROOF.md), [`PUSH24/V2/CHECK-A.md`](PUSH24/V2/CHECK-A.md), [`PUSH24/V2/CHECK-B.md`](PUSH24/V2/CHECK-B.md), [`PUSH24/V2/CHECK-C.md`](PUSH24/V2/CHECK-C.md), [`PUSH24/V/knice/`](PUSH24/V/knice/), [`PUSH24/V/PROOF.md`](PUSH24/V/PROOF.md), [`C10U/`](C10U/) |
| 6 | some root has more than (1 − 1/e)·b distinct digits among those of n² and n³; constructive form: 3b/4 in polynomial time for b = 2ᵏ | **existence form proved**, as the conjectures repository's own Lean statement `Niceness.conj6` imported unchanged: θ = 0.633 for every b ≥ 2^100 with b mod 5 ≠ 1 (2^100 is the proof's threshold; the explicit statement from 2^100 is `Edge.theta_I`; the equidistribution half is a new argument, see `FINDINGS.md`), and **θ = 0.6405** for the same bases (`Edge.theta_I`; `Edge.conj6_theta` is the statement's body with θ = 0.6405, for some threshold); and in writing with θ = 0.635 for every b ≥ B ≈ 2^16000 with b mod 5 ≠ 1. **Constructive form open:** nine explicit families of roots stay below 0.70·b from k = 9 on and tend to 0.671·b, short of 0.75·b | Lean (existence); written proof for θ = 0.635; measured (constructive) | [`LEAN610/conj6/`](LEAN610/conj6/), [`PUSH24/E/edge/`](PUSH24/E/edge/), [`C6/PROOF.md`](C6/PROOF.md), [`C6C/`](C6C/) |
| 7 | pandigital digit words have no Fourier bias beyond the digit sum | **proved**, as the conjectures repository's own Lean statement `Niceness.conj7` (constants (100, 1024)), and in writing with constants (2, 87) for every b ≥ 3. Also proved independently by another contributor (see the conjectures page). The stated corollary on residues is too strong as worded; what does follow is tabulated | Lean; written proof for the sharper constants | [`LEAN7/pkg/`](LEAN7/pkg/), [`C7/PROOF.md`](C7/PROOF.md) |
| 8 | for (n, n²): ½ ≤ m(m−1)Q₀/(4Q₁) ≤ 2 at bases 24, 26, 30 | **true:** 0.971, 0.972, 0.895. An edge model frozen before the base-30 count predicted the total of five million pair-balanced roots to 0.2 % and each level to 0.6 % | count | [`C8/`](C8/) |
| 9 | pandigital cubes at bases 27, 28, 30 number within 0.9–1.1 of 2,338.1 | **true:** 2,349 (ratio 1.005) | count | [`CUBE/`](CUBE/) |
| 10 | for b = 2ᵏ, at least c·\|A_b\|/√b roots have exactly b/2 of their output digits below b/2 | **proved**, as the conjectures repository's own Lean statement `Niceness.conj10` imported unchanged (the proof's witnesses c = 1/8 and B = 2^80000; b = 2ᵏ with 4 ∤ k), and in writing with c = 0.79 (any c < √(2/π)) for every k ≥ 36369 with 4 ∤ k; the probability is √(2/(πb))·(1 + o(1)). **The same statement for every even base b with b mod 5 ≠ 1** (some c > 0 and B; the proof's witnesses are c = 1/8, B = 2^80000) | Lean; written proof for the sharper constants | [`LEAN610/conj10/`](LEAN610/conj10/), [`PUSH24/L/ladder/`](PUSH24/L/ladder/), [`C10/PROOF.md`](C10/PROOF.md) |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proved by another contributor in Lean (see the conjectures page); **nothing here** | elsewhere | |
| 12 | the only nice root made of two constant runs of digits is 69 | **verified in every base ≤ 100,000**, by two independent programs (previously known to 256, and 512). In every base b with b − 1 a prime ≥ 6,880,923 there is no nice two-run root (Theorem P, written proof, checked once, with an exact computation); the bases with b − 1 prime between 100,001 and 6,880,923 are not yet covered, so the conjecture is not yet established even for every base with b − 1 prime. A reduction makes it cheap. Beyond it, **a partial theorem** for the main slow family (Theorem M2): in every base, no nice two-run root has both digits in the family F(m) (digits x = 2r with r³ ≡ ±1, ±2 mod m/2, m = b − 1); it closes the exceptional set 𝓔 left by the first theorem on this family. For the family with g = 3 and τ = ±9, a nice two-run number with both digits in it needs b > 100,001 and m/3 in an explicit set 𝓔₃ (in the range enumerated, almost entirely the values P and 2P with P prime); for the remaining g = 4 digits, every pair needs v₂(m) odd ≥ 3, and the pair of m/2 ± 2 (high) with m − 2 (low) always has a square collision (for v₂(m) ≥ 5 under a size condition) (Theorem M3, Propositions G4′-5 and G4′-H). A pair with one digit in each of the two main families needs m = 3·2^f (Theorem MixGF; no end-passing such pair in the three bases of that form between 100,001 and 10⁶). For m = b − 1 ≥ 7,940,196 every digit with an end ≥ 3m/40 satisfies an explicit congruence q·x³ ≡ τ (mod m); when m/g is prime (g = gcd(x², m)) the list is short (q < 2g, |τ| ≤ 87.32·g; prime m: 0 < |τ| ≤ 87), for composite m it is not (Theorem C). **Not proved, and not in sight with the present lemmas:** the classification for composite m, the closing of the classes Theorem C names when b − 1 = g·M with g ≥ 2 (their sharp end law is measured only) (among them a class with gcd(x², m) = 9 and 2x³ ≡ −27), the G3 core, the other g = 4 pairs, g = 9, g = 8, the smaller classes, the remaining mixed pairs | verified to a bound; written proof, checked once, for each partial theorem, for Theorem C and for Theorem P (Theorem P with an exact computation over 458,509 primes; not in Lean; Theorem M2 rests on the computation to base 100,000, on Theorem M and on a finite certificate over 8,252 primes) | [`C12/`](C12/), [`PUSH24/XII2/PROOF2.md`](PUSH24/XII2/PROOF2.md), [`PUSH24/XII2/CHECK2.md`](PUSH24/XII2/CHECK2.md), [`PUSH24/XII2/PROOF3.md`](PUSH24/XII2/PROOF3.md), [`PUSH24/XII2/CHECK3.md`](PUSH24/XII2/CHECK3.md), [`PUSH24/XII2/PROOF4.md`](PUSH24/XII2/PROOF4.md), [`PUSH24/XII2/ROADMAP4.md`](PUSH24/XII2/ROADMAP4.md), [`PUSH24/XII5/PROOF.md`](PUSH24/XII5/PROOF.md), [`PUSH24/XII5/CHECK.md`](PUSH24/XII5/CHECK.md), [`PUSH24/XII6/NOTES.md`](PUSH24/XII6/NOTES.md), [`PUSH24/XII7/PROOF.md`](PUSH24/XII7/PROOF.md), [`PUSH24/XII7/CHECK.md`](PUSH24/XII7/CHECK.md), [`PUSH24/XII2/PROOF.md`](PUSH24/XII2/PROOF.md) |

## Side results

Out of the proof of conjecture 10 came a chain of theorems on digits of polynomial values. All are written proofs unless marked; the last two rows are measurements.

| result | statement in one line | where |
|---|---|---|
| **Digit sum of P(n), every degree, every large base** (written proof **and Lean**) | For P ∈ ℤ[X] of degree d ≥ 2 with positive leading coefficient ℓ ≤ q^a′ (a′ ≤ log₂ q) and P(n) ≥ 0 for every n ≥ 0, and every integer base q ≥ B₀(d) (e^151.4, e^946.2, e^5650.7 for d = 2, 3, 4): #{n < m : s_q(P(n)) = k} = m·R_P(k)·U_w(k)·(1 + o(1)) for k in a central window, with explicit error terms; R_P counts residues mod q − 1, U_w is the law of a sum of w uniform digits. This is a local limit theorem of the kind asked for in Problem 2 of Drmota, Mauduit and Rivat (2011) for degree ≥ 3, in large bases only. One self-contained document (Theorems A, B, C; 15,400 words), and since 2026-12-11 a Lean proof of the theorems exactly as stated there; lower thresholds in Lean: see below | [`C10U/PROOF.md`](C10U/PROOF.md), [`LEANC/digitsum-exact/`](LEANC/digitsum-exact/) |
| **Theorem A in Lean** | The inverse theorem the proof rests on: if \|Σ_{m<M} e(P(m))\| ≥ δM then some 1 ≤ Q ≤ 2^(a_d)δ^(−e_d) has ‖Qγ_d‖ ≤ 2^(c_d)δ^(−f_d)M^(−d), with every exponent explicit. Known in shape without explicit exponents (Tao 2010, Green–Tao 2012). **Lean** | [`LEANC/weyl-top/`](LEANC/weyl-top/) |
| Theorem C in Lean with crude constants | A Lean proof of the digit-sum local limit theorem for every integer polynomial of degree d ≥ 2 and every base b ≥ 2^220, 2^1380, 2^8284 (d = 2, 3, 4), in a narrower window (\|s − w(b − 1)/2\| ≤ b√w/10) and with larger constants than the written Theorem C: relative error at most 4·10⁵·D/√w, tending to 0 in a fixed base. **Lean** (rebuilt and statement-audited by an agent that did not write it: `AUDIT.md` there) | [`LEANC/digitsum-crude/`](LEANC/digitsum-crude/) |
| Theorems B and C in Lean as written | Theorems B and C with the written window, constants and thresholds, the explicit local limit theorem for sums of uniform digits (Lemma 8.1), the numbers of §11, and two corollaries that state the result in one line each (for fixed b ≥ B₀(d), P and C: the count is m·R_P(s)·U_w(s)·(1 + o(1)), also with the Gaussian density). **Lean** (rebuilt from the sources and audited by an agent that did not write it: equivalent to the written statements clause by clause, parameters symbol by symbol, every number recomputed; `AUDIT.md` there) | [`LEANC/digitsum-exact/`](LEANC/digitsum-exact/) |
| Lower thresholds for the digit-sum theorem in Lean | **The local limit theorem in its ε-form (and its Gaussian form) for every base b ≥ 2^28 (d = 2), 2^166 (d = 3), 2^848 (d = 4) and every P ∈ ℤ[X] of degree d with positive leading coefficient and P ≥ 0 on ℕ, with the thresholds discharged inside Lean** (no parity, primality or monic condition; against B₀(d) ≈ 2^219, 2^1366, 2^8153 before). These are the least powers of two stage 3 reaches at any k (2^27, 2^165, 2^847 fail for every k: the audit's exact argument); the proof uses k = 40, 332, 1272 (the least k that work at these bases are 40, 328, 1091), with a constant D of 13399, 488655, 6339607 at the proof's k, so the theorem takes hold for much larger m than the k = 4 version, which holds from 2^40, 2^237, 2^1190 with D = 1119, 4383, 17055. Behind it: the explicit form of Theorem C (range conditions W ≤ w and (C + 1)D/√w ≤ 10⁻³, error 25(C + 1)D/√w + 0.45·w^(−1/3)) for every base with (ln b + 4)^(k·g) ≤ b^(k−1) for an integer k ≥ 2, plus a separate 2-power hypothesis on b. At k = 4 the least ln b is 27.64, 163.96, 824.24 for d = 2, 3, 4 (against 151.38, 946.23, 5650.73), through a sharper top-coefficient inverse theorem and dyadic arcs; the infimum over k (not attained) is 18.75, 114.62, 587.15; the case w ≥ b holds under an extra explicit condition on b. D grows with k. **Lean** (independent paper check of the new arguments; rebuilt and audited twice, `AUDIT.md` and `AUDIT-HEADLINE.md` there) | [`PUSH24/T/digitsum-low/`](PUSH24/T/digitsum-low/), [`PUSH24/T/CHECK.md`](PUSH24/T/CHECK.md) |
| Exact balance among 2ʲ blocks | Conjecture 10 extended from two halves of the alphabet to 2ʲ blocks, with the multinomial probability, for j up to about k/2328 (written proof). **In Lean**, a different form: m blocks for any m ≥ 2 with m ∣ b and (m(⌊log₂ b⌋ + 5))^447 ≤ b (j up to about k/447 for b = 2ᵏ), two-sided over the roots of the congruence (b − 1) ∣ n² + n³ in an interval, digits zero-padded; through A_b a lower bound only, for b even with b mod 5 ≠ 1 | [`C10J/PROOF.md`](C10J/PROOF.md), [`PUSH24/L/ladder/`](PUSH24/L/ladder/) |
| Digit sum of n² and n³ together | P(digit sum = b(b − 1)/2) = √(6/(πb))·(1 + O(1/b)) on the roots of the right residue class, b = 2ᵏ, k ≥ 36369: the exact share of roots meeting a necessary condition for niceness | [`C10S/PROOF.md`](C10S/PROOF.md) |
| Digit sum of cubes, growing and fixed base | The earlier forms of the first row for P = X³ (superseded by it, kept as its history) | [`C10S3/`](C10S3/), [`C10D/`](C10D/) |
| The uniform-digit model for the middle digits, as theorems | For b ≥ 2^100: joint equidistribution of up to j middle digits of n² and n³ (explicit positions, digits read zero-padded) for every low part outside an explicit exceptional set of residues mod b^λ, relative error 2/b^ρ; the law of large numbers for the number D(n) of distinct digits over the conjectures' I_b (b mod 5 ≠ 1): \|D(n) − (1 − 1/e)b\| ≤ t√b + 4000(⌊log₂ b⌋ + 1)² for all but a proportion 3/t²; uniformity conditional on the top block and the low digits. **Lean** (paper proof first, written proof, checked once; rebuilt and audited, `AUDIT.md` there). On top of it, the **central limit theorem** for D(n) over I_b: sup_x \|P(D(n) ≤ μ_b + xσ_b) − Φ(x)\| ≤ 180·(ln b)^(2/3)·b^(−1/6) for every b ≥ 2^100 with b mod 5 ≠ 1 (μ_b, σ_b² the occupancy mean and variance), and convergence of every fixed moment: written proof, checked once, not in Lean | [`PUSH24/E/edge/`](PUSH24/E/edge/), [`PUSH24/E/PROOF.md`](PUSH24/E/PROOF.md), [`PUSH24/E/CHECK.md`](PUSH24/E/CHECK.md), [`PUSH24/CLT/PROOF.md`](PUSH24/CLT/PROOF.md) |
| An edge model for near-miss counts | Exact joint law of the low three and leading three digits, the rest uniform, times the digit-sum class: predicts level counts for (n, n²) to 0.2–0.6 % where fair labels alone are 15 % off | [`C8/model/`](C8/model/) |
| Near-nice numbers are not rarer than the model | A 12 % deficit of two-missing near misses at bases 12–50 did not reproduce in a blind held-out test (1,012 against 1,004.9; 2,074 against 2,133.8) | [`EXPERIMENTS.md`](EXPERIMENTS.md) (REP.0–REP.2) |

## What did not work

[`DEAD-ENDS.md`](DEAD-ENDS.md) lists the non-trivial attempts that failed or were closed, each with the reason and
a pointer to the record: methods below exhaustive search (conjectures 2 and 4), constructions of nice or nearly
nice roots (conjecture 6, constructive form), a two-lemma proof of conjecture 12, and smaller items.

## Open leads

Things not yet tried here that look worth trying, by conjecture:

- **1.** An arithmetic identity tying the two missing labels to n (statistics alone found nothing; see the held-out
  test above).
- **2, 4.** For 2, a target that can hold: a larger c in N_b·e^(−cb), or a cost far below the pair count at bases 60–200 (see the framing remark above). A join that uses what the lists are (prefix-closed digit trees with certificates) rather than treating
  them as arbitrary; a p-adic or mixed bound on an interior block over a subtree. A decision or counting method that
  never lists pairs.
- **3.** The interval-like variant (every middle cube digit in a fixed interval of L labels) looks provable by the
  method of conjecture 10; the statement itself needs joint control of a number of digits proportional to b.
- **5.** The bases 216–4095 in Lean (the interior condition is proved in Lean only from 4096); the bases below 216
  (in writing every b ≥ 20 with the interior condition is covered, the Lean package does not reach them); an explicit k-nice number in a large base (the construction's threshold K(b) is
  far beyond computation; a version that handles changes of chamber could bring it down); the bases below 20 and the
  19 bases in [21, 70] where the interior condition fails; and, as an open estimate in itself, `MinorArcBound`
  (`PUSH24/V/knice/KNice5/TheoremR.lean`), which the envelope (L¹) method cannot give.
- **6.** A written, human-readable account of the new equidistribution argument (it exists as a design document and as Lean). The constructive form is unchanged by the θ = 0.6405 result. Raising θ above 0.64053 (the limit of the route that proves 0.6405) needs the equidistribution argument when the prescribed part of the root is longer than the free part. The constructive form seems to need control of the cube's middle digits.
- **Middle digits.** A better rate in the central limit theorem for the number of distinct digits of a root (b^(−1/6) is the method's, from the edge digits; the model alone has b^(−1/2)), a local limit theorem for it, and a Lean proof of it; the counts of digit values occurring exactly r ≥ 1 times; anything below b = 2^100.
- **10.** Odd bases, and even bases with b ≡ 1 mod 5 (in Lean the statement now holds for the other even bases); the two-sided m-block estimate through A_b in Lean; intervals of digit values other than [0, b/2) (expected to work
  unchanged; not written out); anything below k = 36369.
- **12.** (m = b − 1, g = gcd(x², m).) (1) Prime m: only the finite range 100,001 < m < 6,880,923 remains, by
  computation (the validated program of `PUSH24/XII6/` reaches it; about 2,100 core-hours to 8·10⁶ measured);
  (2) m = g·M with M prime and g ≥ 2: the classes are named (`PUSH24/XII5/PROOF.md`) and the sharp law for their ends,
  min(1/g, (g − 2q)/|τ|)·m, is measured, not proved; by that law the two ends cannot exclude the end-passing pairs
  (measured to b = 30,001: g = 4 with τ ∈ {±8, ±16, ±24, ±32}, g = 3 with τ = ±9, g = 9 with q = 2 and τ = ±27), so the
  middle of the word is needed (a plan with data in `PUSH24/XII7/NOTES.md` §4); (3) composite m without a large prime
  factor: nothing. A complete proof for every base is not in sight with the present lemmas; for the bases with b − 1
  prime it is within reach, by the computation in (1).
- **Digit-sum theorem.** A human reading of the Lean statements (the two corollaries in
  `LEANC/digitsum-exact/DigitSumExact/Headline.lean` and the definitions they use are the shortest path). Bases below 2^28 (degree 2), 2^166 (degree 3), 2^848 (degree 4): no power of two below these is reached by stage 3 at any k; the stage's limits as k → ∞ are 2^27.045, 2^165.366, 2^847.079 (not attained), bases between a limit and the next power of two are covered by the per-stage theorems with a suitable k but no threshold there is discharged in Lean, and bases below the limits need a different argument (a heuristic floor of the method puts bases 2 and 10 out of its reach); a rate in m for the ε-form at the lowest thresholds;
  tails outside the central window; integer-valued polynomials with rational coefficients; all coefficients in
  Theorem A.

## Layout

| path | content |
|---|---|
| [`FINDINGS.md`](FINDINGS.md) | every result in full: statement, idea of the proof, what it does and does not give, how it was checked |
| [`DEAD-ENDS.md`](DEAD-ENDS.md) | what was tried and did not work |
| [`EXPERIMENTS.md`](EXPERIMENTS.md) | the laboratory record of each experiment (commands, numbers, verdicts), newest first |
| `C1/` | conjecture 1: the base-32 count (counter, frozen prediction, rules) |
| `C6/`, `C6C/` | conjecture 6: the existence proof with its checks; the probe of explicit families for the constructive form |
| `C7/` | conjecture 7: the written proof and its check script |
| `C8/` | conjecture 8: counter, level counts, the edge model |
| `CUBE/` | conjecture 9: counter and hit lists for pandigital cubes; the accounting of conjecture 4 |
| `C10/`, `C10J/` | conjecture 10 and its extension to 2ʲ blocks |
| `C10S/`, `C10S3/`, `C10D/`, `C10U/` | the digit-sum theorems; **`C10U/PROOF.md` is the one self-contained proof**, the others are its history |
| `C12/` | conjecture 12: the reduction, the programs, the per-base output (`chunks.tar.xz`) |
| `LEAN7/` | Lean 4 proof of `Niceness.conj7` (`pkg/`), with the notes of the formalisation and its independent check |
| `LEANC/` | Lean 4 formalisation of the digit-sum theorem: `weyl-top/` (Theorem A, done and audited); `BLUEPRINT.md` (the design for Theorems B and C); `digitsum-crude/` (the generic core and Theorem C with crude constants: **done and audited**); `digitsum-exact/` (Theorems B and C exactly as written, Lemma 8.1, the numbers of §11, and two one-statement corollaries: **done and audited**; start with its `README.md`) |
| `LEAN610/` | Lean 4 proofs of the conjectures repository's own statements: `conj10/` (**done and audited**: `conj10_holds : Niceness.conj10`); `conj6/` (**done and audited**: `conj6_holds : Niceness.conj6`; its design `BLUEPRINT-6.md` and the independent paper check of the new arguments, `BLUEPRINT-6-CHECK.md`, are beside it, with the paper check's experiments in `check6/`) |
| `PUSH24/L/` | the ladder beyond conjecture 10: design `BLUEPRINT-L.md` and the Lean 4 package `ladder/` (`conj10_even`, `main10_even`, `mainJ_r`, `mainJ`, `mainJ_lower`, `theoremJ_A`: **done and audited**, `PUSH24/L/ladder/AUDIT.md`) |
| `PUSH24/E/` | the uniform-digit model for the middle digits: the paper proof `PROOF.md` (with `check.py`, probes, `SKETCH.md`, `LOG.md`), its independent check `CHECK.md` with `check2/`, the design `BLUEPRINT-E.md` (with its notes and check script), and the Lean 4 package `edge/` (`E1`, `LLN`, `almost_all_lower`, `theta_I`, `conj6_theta`, `E3`: **done and audited**, `PUSH24/E/edge/AUDIT.md`) |
| `PUSH24/XII2/` | conjecture 12, the partial theorems: Theorem M (`PROOF.md`, first version `PROOF-v1.md`, `CHECK.md` with `check2/`, `KILLTEST.md`, `NOTES.md`) and Theorem M2 (`PROOF2.md`, first version `PROOF2-v1.md`, `CHECK2.md` with `check2b/`, the certificate `cert.py` with `cert_*.out`, `NOTES2.md`); scripts and outputs |
| `PUSH24/XII5/` | conjecture 12, Theorem C (the classification of long ends): `PROOF.md` (first version `PROOF-v1.md`), `SKETCH.md`, `NOTES.md`, `check.py` with `lib5.py` and `check.out`, the enumeration of long digits for bases 101–30,001 (`enum.py`, `enum_101_30001.out`), the independent check `CHECK.md` with `check2/` |
| `PUSH24/XII6/` | conjecture 12, the compiled exact search (`bridge.c`, first version `bridge_v1.c`), `SKETCH.md`, `NOTES.md` (validation and timing), `merge_check.py`, `run.sh`, `timing.sh`, `wordcheck.py`, and the validation outputs in `val/` (files over 5 MB not published) |
| `PUSH24/XII7/` | conjecture 12, Theorem P (prime b − 1 ≥ 6,880,923): `PROOF.md`, `SKETCH.md`, `NOTES.md`, `check.py` with `lib7.py` and `check.out`, the exact computation for the primes below 14,287,922 (`gap.py`, `gap_6880923_14287922.out`, the raw file and run log), the middle experiment `mid.py` / `mid.out`, the independent check `CHECK.md` with `check2/` |
| `PUSH24/CLT/` | the central limit theorem for the number of distinct digits: `PROOF.md` (first version `PROOF-v1.md`), `check.py`, the independent check `CHECK.md` with `check2/`, `NOTES.md` |
| `F5/` | conjecture 5 in Lean: the design `BLUEPRINT-F5.md` (with its notes, check script and output), the errata `ERRATA.md` (three statements of the design false as restated, repaired), and the Lean 4 package `conj5/` (`Conj5.conj5_holds : Niceness.conj5`: **done and audited**, `F5/conj5/AUDIT.md`) |
| `PUSH24/V2/` | conjecture 5, the construction: `SKETCH.md`, `PROOF.md` (first version `PROOF-v1.md`), `check.py` with `lib.py` and `check_out.txt`, the three referee reports `CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md` with their code in `checkA/`, `checkB/`, `checkC/`, `NOTES.md` |
| `PUSH24/V/` | conjecture 5, the analytic route: `SKETCH.md` (why the route stops), `PROOF.md` (Theorems F, V, R and Proposition G), `check.py`, the probe (`probe.py`, `probe2.py`, `probe_out/`), the independent check `CHECK.md` with `check2/` (including the Lean file `VCheck.lean`), `NOTES.md`; the Lean design `BLUEPRINT-V.md` (with its notes and check script) and the Lean 4 package `knice/` (`feasible_iff_six`, `theoremV`, `reductionR`, `conj5_of_minor`: **done and audited**, `PUSH24/V/knice/AUDIT.md`; the reduction is conditional on `MinorArcBound`) |
| `PUSH24/T/` | lower thresholds for the digit-sum theorem: design `BLUEPRINT-T.md`, the independent paper check `CHECK.md` with `check2/`, and the Lean 4 package `digitsum-low/` (`low_C_written`, `low_C`, `low_C_dy`, `invTopLow`: **done and audited**, `PUSH24/T/digitsum-low/AUDIT.md`, with the added corollaries `Headline` and `HeadlineBest` audited in `AUDIT-HEADLINE.md`); `PUSH24/TH/`: the design `DESIGN.md` of the one-line corollaries (`Headline`, `HeadlineBest`) with its scripts |
| `BX/`, `CX/`, `N5/`, `PUSH24/` | notes of the closed lines summarised in `DEAD-ENDS.md` (`PUSH24/XII`: conjecture 12 through explicit digit formulas; `PUSH24/III`: the assessment of conjecture 3; `PUSH24/X`: the fourth round below exhaustive search, brief and one directory per angle) |
| `REP/` | the held-out test of the two-missing deficit (models, counts, comparison) |
| `L8/` | the near-miss tail test of the probability model |
| `L7/` | literature notes behind the "is it new" statements |
| `ADVISOR/` | the outside referee's reports on each written proof, with the directing agent's reading of them; the consultation on search below exhaustive (`2026-12-12-subexp.md`, with the prompt, the replies and the exact tests in `2026-12-12-subexp-tests/`); the consultation on conjecture 12 (`2026-12-12-c12.md`, with the prompt, the replies and the tests in `2026-12-12-c12-tests/`); the second consultation on conjecture 12 (`2026-12-12-c12-round2.md`, with the prompt, the replies and the tests in `2026-12-12-c12-round2-tests/`); the consultation that proposed the construction for conjecture 5 (`2026-12-12-conj5min.md`, with the prompt, the replies and the tests in `2026-12-12-conj5min-tests/`, two files over 5 MB left out) |

In each proof directory: `PROOF.md` is the current proof and `PROOF-v1.md` the version before the referees'
repairs; `check.py` re-derives every numerical step (`check_out.txt` is its output); `SKETCH.md` is the plan and
the kill criteria written before the work; `BRIEF-*.md` are the instructions given to the proving and checking
agents; `check2/`, `checkA/` and the like are the independent checkers' own experiments; `NOTES.md` records what
was repaired and why.

## Reading the working files

The files are the program's working documents, published as they are apart from mechanical edits (paths, names of
machines' accounts). Some vocabulary:

- **The director** (also "I", "my reading") is the directing AI agent. **Prover**, **checker**, **engineer**,
  **formaliser**, **auditor** are separate agents with their own briefs; an **independent** checker saw only the
  proof, not the director's reasoning. **The outside referee** or **advisor** is a model from another vendor,
  given only the mathematics.
- **ivory**, **eventeo**, **the M4** are the machines used (a small cloud VM, a desktop, an Apple M4).
- **The project owner** is the human who runs the search project and set the program's direction.
- `LEDGER.md`, `JOURNAL.md`, `DECISIONS.md`, `REPORTS/` and paths starting with `../` are internal records of the
  wider program that are not part of this repository; nothing here depends on them.
- **A kill criterion** is the condition, written before an attempt starts, under which it is abandoned.

## Reproducing

- **Lean:** in `LEAN7/pkg/`, `LEAN610/conj10/`, `LEAN610/conj6/`, `LEANC/weyl-top/`, `LEANC/digitsum-crude/`, `LEANC/digitsum-exact/`, `PUSH24/L/ladder/`, `PUSH24/T/digitsum-low/`, `PUSH24/E/edge/`, `PUSH24/V/knice/` or `F5/conj5/`
  (the `LEANC` packages and the two `LEAN610` packages need the earlier `LEANC` ones at their relative paths; in a
  copy of this repository the `lakefile.toml` of `LEAN610/conj10/` and `LEAN610/conj6/` must point at
  `../../LEANC/weyl-top` and `../../LEANC/digitsum-crude`; those of `PUSH24/L/ladder/`, `PUSH24/T/digitsum-low/` and `PUSH24/E/edge/` at `../../../LEANC/…`, plus `../../../LEAN610/conj10` for `ladder` and `../../../LEAN610/conj6` for `edge`; `PUSH24/V/knice/` at `../../../LEANC/…`, `../../../LEAN610/conj10` and `../../L/ladder`; `F5/conj5/` at `../../LEANC/…`, `../../LEAN610/conj10`, `../../PUSH24/L/ladder` and `../../PUSH24/V/knice`): `lake exe cache get && lake build` (Lean v4.36.0, Mathlib
  v4.36.0; `LEAN7/pkg` pins the conjectures repository as a dependency and proves its statement unchanged);
  `lake env lean Check.lean` in each `LEANC` package, in the two `LEAN610` packages in the four `PUSH24` packages and in `F5/conj5/` prints the axioms (in
  `PUSH24/T/digitsum-low/` it includes the corollary `digit_sum_local_limit_pow2` of `PUSH24/T/digitsum-low/DigitSumLow/Headline.lean`).
- **Proof checks:** `python3 check.py` in a proof directory (Python 3, standard library only).
- **Counts:** each counter is a single C file with its build line in the directory's README or run script; the
  hit lists and per-piece logs are in `runs/`.

## Credit and licence

The conjectures are Dan Stoyell's; conjectures 7 and 11 were proved by another contributor to his repository
before or at the same time as the work here (see the conjectures page for the record). The nice-number search and
its odds model are the [wasabipesto/nice](https://github.com/wasabipesto/nice) project's. Corrections are welcome
as issues on this repository. MIT licence (`LICENSE`).
