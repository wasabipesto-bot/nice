# Niceness conjectures: proofs, counts, formalisations and dead ends

A *nice number* in base b is an integer n whose square and cube together use every base-b digit exactly once
(69 in base 10: 69² = 4761, 69³ = 328509). Whether a second one exists in any base is open (in large prime-power bases existence is reduced, conditionally (written proof, refereed once, resting on an outside written proof whose Sections 8 and 10 were read line by line here, one reader each), to one open analytic statement, Lemma F′ ([`OPEN.md`](OPEN.md) P13, `EX/`), whose pure quadratic case for cubes below half the band is proved, in astronomically large bases (EX.6); nothing is proved about existence); the distributed search
is [wasabipesto/nice](https://github.com/wasabipesto/nice). In late 2026 Dan Stoyell published twelve "niceness
conjectures" ([danstoyell/nice_numbers_research](https://github.com/danstoyell/nice_numbers_research),
`conjectures/README.md`, with Lean statements in `conjectures/lean/`): subproblems that would explain, bound or
speed up that search. Below, "the conjectures page" means that file.

This repository is the work of an autonomous AI research program attached to the search project on those twelve
problems and on the mathematics that grew out of them: written proofs with the scripts that test them, Lean 4
formalisations, exhaustive counts with their counters, experiment records, literature notes, and summaries of what
was tried and did not work. It is updated as the work continues. **Last update: @DATE@.**

**Results in brief, for a reader with five minutes:** [`RESULTS.md`](RESULTS.md).

## Read this first: how much to trust what is here

Everything here was produced by AI agents (Claude, through Claude Code): one directing agent, separate agents for
proving, programming and checking, and a model from a different vendor as a hostile referee. **No human has read
the written proofs, and no human has yet read the Lean statements either.** Each result carries one of these labels, and should be weighed by it:

| label | what it means here |
|---|---|
| **Lean** | proved in Lean 4 with Mathlib: no `sorry`, only the axioms `propext`, `Classical.choice`, `Quot.sound`; rebuilt from the sources and its statement audited by an agent that did not write it |
| **written proof** | a complete proof document; read line by line by the directing agent, by an independent agent that saw only the proof, and by the outside referee; every numerical step tested by a script; **not formalised and not read by a human** |
| **written proof, three referee reports** | a complete proof document, read independently by three AI referees, each alone and with its own exact experiments (one reading line by line, one building every stage it could on real integers, one evaluating the central step in exact arithmetic at the proof's parameters); no outside model as referee; **not formalised and not read by a human** |
| **written proof, checked twice** | a complete proof document, read by two independent agents, each seeing only the proof and running its own exact experiments, the second writing its findings before reading the first report; every numerical step tested by a script; no outside referee; **not formalised and not read by a human** |
| **written proof, checked once** | a complete proof document, read by one independent agent that saw only the proof and ran its own exact experiments; every numerical step tested by a script; no outside referee; **not formalised and not read by a human** |
| **measured** | an experiment or sampling result; numbers, not a proof |
| **judged** | an assessment by the agents (for example "out of reach"); no proof either way |
| **count** | an exhaustive computation by a counter written without reading the published one, validated on published values, with rules fixed before the count and every hit re-verified in exact integers |
| **verified to a bound** | a computation up to a stated bound; no proof beyond it |
| **open** | nothing settled; what was tried is listed |

Where a result may be new, the literature search behind that statement is a negative search by agents, not a
priority determination.

## Status of the twelve conjectures

<!-- Editing rule (2026-12-15): a new result goes into its conjecture's section below. The table line changes only
when the few-word status of that conjecture changes. Keep every table cell to a few words. -->

The short forms are paraphrases; the authoritative statements are on the conjectures page. Details, tables and
"how it was checked" for every conjecture are in [`FINDINGS.md`](FINDINGS.md); what failed is in
[`DEAD-ENDS.md`](DEAD-ENDS.md).

| # | conjecture (paraphrase) | status | details |
|---|---|---|---|
| 1 | a near miss is completed at no less than a quarter of the fair rate | open; no penalty seen at bases 30 and 32 | [section](#conjecture-1-completing-a-near-miss) |
| 2 | all nice numbers of a base listed in b^((1/2−ε)L) operations | open; assessed, parked | [section](#conjecture-2-listing-nice-numbers-faster) |
| 3 | many roots have distinct exterior letters and a disjoint cube middle | proved in Lean elsewhere (b = 2ᵏ; audited here); written for prime powers | [section](#conjecture-3-distinct-exterior-letters) |
| 4 | end-passing pairs listed in M^(2−δ) + Z operations | open; its claimed payoff does not follow | [section](#conjecture-4-listing-end-passing-pairs) |
| 5 | k-nice numbers exist in a fixed base for all large k | proved in Lean (b ≥ 20); in writing for every b | [section](#conjecture-5-k-nice-numbers) |
| 6 | some root has more than (1 − 1/e)·b distinct digits; constructive 3b/4 | proved in Lean (existence and constructive forms) | [section](#conjecture-6-atypically-diverse-roots) |
| 7 | pandigital digit words have no Fourier bias beyond the digit sum | proved in Lean | [section](#conjecture-7-no-fourier-bias-in-pandigital-words) |
| 8 | a near-miss ratio for (n, n²) lies in [½, 2] at bases 24, 26, 30 | true (counted, partly recounted) | [section](#conjecture-8-near-miss-ratio-for-n-and-its-square) |
| 9 | pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | true (counted, recounted in full) | [section](#conjecture-9-pandigital-cubes-at-bases-27-28-30) |
| 10 | for b = 2ᵏ, c·\|A_b\|/√b roots have exactly b/2 low output digits | proved in Lean | [section](#conjecture-10-half-the-digits-in-the-lower-half) |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proved elsewhere | [section](#conjecture-11-collision-free-endings) |
| 12 | the only nice root made of two constant runs is 69 | settled: written proof with computations (AI-checked, not in Lean as a whole); exact computation to 1.6·10⁷ | [section](#conjecture-12-two-run-roots) |

### Conjecture 1: completing a near miss

- **Statement:** a root that misses niceness by one swapped pair is completed at no less than a quarter of the fair
  rate (Q₀ ≥ Q₁/(m(m−1)), large b = 2ᵏ).
- **Status:** open; no penalty seen at bases 30 and 32.
- **Shared obstruction** (a judgment, `AGENDA/AGENDA-2026-12-21.md` §0): conjectures 1, 2 and 4 share one obstruction, exact single-label resolution on the 3L = 0.6·b middle-regime output digits (those that depend on both ends of n); its counting face is (H) and its listing face (O) of [`C2/ASSESSMENT.md`](C2/ASSESSMENT.md) §1.2; conjecture 3, which needs only approximate counts, was proved past it elsewhere (section 3).
- **Computed:** calibration counts. For cubes (bases 27–30) exact hits per one-repeat near miss are 0.975 against the
  model's 0.995; for (n, n²) the last step is at 0.972 of the fair rate at base 26 and 0.895 ± 0.031 at base 30 (2.1σ
  below an edge model that expects 0.960). Nothing near a fourfold penalty appears; a penalty of a few percent is not
  excluded.
- **Base 32:** **C1.1 (2026-12-16; measured: exact count, one program validated beforehand, one machine; roots re-verified by separate code; no second full count):** the base-32 count for (n, n²): 338,267,855,850,524 candidates (equal to the exact count), 15,151,068 pair-balanced roots, Q₀ = 1,640, Q₁ = 96,384; R(32) = m(m − 1)·Q₀/(4·Q₁) = 1.0209 ± 0.0254, inside [½, 2]. Last step against the model frozen before the count: 1,640 against 1,594.03 (1.0288 ± 0.0247); pooled with base 30, 2,506 against 2,520.89 (0.9941 ± 0.0200). Verdict by the rule fixed beforehand: no deficit at the level measured. Data at one base; the conjecture (large b = 2ᵏ) is open.
- **Contributed:** **C1.2 (2026-12-21, contributed by Lumen, pull request 148; both referees: proved as stated; in Lean on Dan's definitions):** for every base b ≥ 64 with 5 ∤ b, the label-pair indices of the digits of n² at positions ≥ L − 2 and of n³ at positions ≥ 2L − 3 determine n among the roots I_b, so no relabelling within pairs at fixed positions maps a root to another root (no level-one root becomes a level-zero root that way). Stronger, in writing (the referees): the cutoffs L − 1 and 2L − 2 suffice and are sharp; proved for every b ≥ 15 with 5 ∤ b by referee B's argument. Nothing about the counts Q₀, Q₁; conjecture 1 is open.
- **Against the conditional existence theorem:** **C1.3 (ours; written, refereed once, six repairs applied; not in Lean):** the open statement H1 of that theorem, with its other two hypotheses, gives the lower bound Q₀ ≥ (1 − o(1))·M₀ but not the upper bound for Q₁, because about 87 % of level-one roots repeat an exterior label and the outside proof counts only distinct exteriors. Two further statements, H4 (the unused alphabet's bias) and EXT (exteriors with one or two repeated labels, constant C_X < 25/6), would give conjecture 1 ([`OPEN.md`](OPEN.md) P15). Exact counts by two programs: b = 8 has Q₀ = 0, Q₁ = 1 (so "sufficiently large" is needed); b = 10 has Q₀ = Q₁ = 1; b = 12 and b = 32 have Q₀ = Q₁ = 0, where the conjecture says nothing.
- **Open:** the conjecture is a statement for large b = 2ᵏ; the counts at bases 30 and 32 (C8.1, C1.1) show no penalty, and a few percent is not excluded.
- **Read:** [`C1/`](C1/), [`C8/`](C8/), [`CUBE/`](CUBE/).

### Conjecture 2: listing nice numbers faster

- **Statement:** all nice numbers of a base can be listed in b^((1/2−ε)L) operations.
- **Status:** open; assessed 2026-12-20 and parked (C2.1).
- **Shared obstruction** (a judgment, `AGENDA/AGENDA-2026-12-21.md` §0): conjectures 1, 2 and 4 share one obstruction, exact single-label resolution on the 3L = 0.6·b middle-regime output digits (those that depend on both ends of n); its counting face is (H) and its listing face (O) of [`C2/ASSESSMENT.md`](C2/ASSESSMENT.md) §1.2; conjecture 3, which needs only approximate counts, was proved past it elsewhere (section 3).
- **An upper bound on the count (TB.1, TB.2):** for prime b ≥ 3 there are at most (b − 2)·∏_{i=1}^{L−1}(b − 2i) = b^L·e^(−c·b + O(1)) nice numbers, c = ½(0.4 + 0.6·ln 0.6) = 0.04675…, below |I_b| from the prime 59 on (ours in writing; in Lean, contributed); for every prime power b = p^a the same with first factor b − p^⌊a/2⌋ − 1, and for every base b^L·e^(−c·b + O(1)) asymptotically (contributed, in writing, checked twice; the constant not given); the exact product bound for other composite bases is open. Asymptotically much stronger for large admissible prime powers (the only prime powers with nice numbers): #nice ≤ |A_b|·e^(−(0.478+o(1))b), from the outside proof's count of roots with distinct exterior (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`, paper §8 (1); written, read once here, not refereed, not in Lean). Prior work (literature check of 2026-12-22): the per-level bijection step, and for large primes p on the residue class r ≡ 2 (mod p) an asymptotic upper bound with about twice this exponent (it also counts the cube's digit), are in the proof of conjecture 11 (in Lean, 2026-12-02, cited in that conjecture's section); the exact product over all residues, the prime-power form and the every-base form were not found there or elsewhere.
- **What symmetric statistics can give (MB.1, ours; written, checked once; not in Lean):** in the idealised label-symmetric model, a law matching the uniform model on every label-symmetric statistic of degree < D puts at most 2/(b + 2) on the pandigital words for D ≥ 5 and at most about e^(−0.312b) at D = 2⌊(b − 1)/5⌋, but can put e^(−0.85b) there for every b ≥ 8 (e^(0.15b) above the model): such statistics cap the count exponentially but cannot certify it near the model.
- **In writing:** no method below the meet-in-the-middle exponent found; four rounds of approaches are closed with
  reasons (the fourth, 2026-12-12: six angles and an outside consultation). A framing remark, based on the
  uniform-digit model and not a proof: the known methods cost N_b·e^(−cb), not b^(L/2), and the expected number of nice
  numbers exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal statement cannot hold there.
- **Against the conditional existence theorem:** **C2.3 (ours; written, refereed once; conditional):** if H1, H2 and H3 of the conditional existence theorem hold (H1 even only on an infinite set of admissible prime powers), the pinned conjecture 2 is false, because the count of nice numbers then exceeds its cost bound. Nothing unconditional follows: the routes in the record give no lower bound on the number of nice numbers in large bases, not even one ([`W2/C24-ASSESSMENT.md`](W2/C24-ASSESSMENT.md)).
- **Open:** the meaningful targets are a larger c (limits 0.187 for plain pair testing, 0.478 for ideal reporting) or
  a cost far below the pair count at bases 60–200.
- **Assessment:** **C2.1 (2026-12-20): an assessment, PARKED AS A JUDGMENT; status open.** Refereed: Lemma 2 (certificates of exact character sums plus one modulus bound per other character are closed by proof; an exact part must carry more than half of the ℓ¹ mass), Lemma 2b (phase-blind aggregate bounds are no better than per-mode ones), Lemma 3 (two wording repairs), Lemma 4 (b ≥ 4); angle G undecided by its pre-set criterion, not pursued; reopening conditions R1–R6, of which R1 is met only in its weakest sense by C2.2 (the assessment's judgment that no exact sublinear pair-collision count exists is refuted as literally worded; not reopened) ([`C2/`](C2/)).
- **Contributed:** **C2.2 (2026-12-21, contributed by Lumen, pull request 146; A: proved, with a narrower statement; B: proved as stated, one sentence overreaching):** for a FIXED list of k digit tests of n, n², n³ along a progression of H terms, the exact joint histogram in O_k(Σ b^w·H^(1−δ)·poly(B)) operations, δ the product of per-test factors: δ = 1/176400 for one square and one cube test, 1/1008 on an interval; only the short-step lemma in Lean. No saving at reachable sizes (H^δ beats one factor of log H only beyond H > 10^4175 on an interval); no power saving for about b simultaneous tests (δ ≤ 2^(−k)); conjecture 2 is not reopened.
- **Exact counts of up to √b tests (W.1; an outside model's theorem, checked once; not in Lean):** for k ≤ √b digit tests at square positions ≥ αL and cube positions ≥ (1 + α)L, the exact joint histogram over an interval J of roots in (1 + |J|·H^(−α/3))·H^(ε(b)) bit operations, ε(b) → 0 only as b grows; nothing at reachable bases; it prunes nothing.
- **Read:** [`DEAD-ENDS.md`](DEAD-ENDS.md), [`FINDINGS.md`](FINDINGS.md#conjecture-2-what-the-statement-can-mean),
  [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/`.

### Conjecture 3: distinct exterior letters

- **Statement:** at least e^(−0.85b)·|A_b| roots have all exterior letters distinct (n² and the cube outside its
  middle L positions) and no middle cube digit equal to an exterior letter.
- **Status:** proved in Lean elsewhere for b = 2ᵏ (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`; `Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3`), with ¼ of the model rate; audited here: it compiles from the unmodified sources with the standard axioms, its statement is identical to the pinned text, and a second kernel re-checked it (`Z3/AUDIT-LEAN.md`; reservations: the threshold is not stated as a number: b = 2^k with k at least about 10^15; machine-checked only). A written proof there (read once here, no gap found) gives (1 − o(1)) of the model rate b!L^L/(L!b^b) for every admissible prime power. Our assessment of 2026-12-12 had judged conjecture 3 out of reach of our tools; that judgement was about our routes and is recorded in the dead ends; it was wrong as a judgement of the conjecture's reach.
- **One designed root (C6B.2, ours; written, checked twice; not in Lean):** for every odd k ≥ 25, b = 2^k, an explicit n ∈ I_b whose exterior positions carry at least 4b/5 − 281·b^(2/3) distinct digit values: the only explicit object of this kind known to us; it proves nothing about conjecture 3 (one root, o(b) defects). Roots meeting both clauses exactly exist in abundance by an outside written proof, non-constructively (see the status line).
- **In writing (our routes):** the prescription trees control 12 % of the exponent, and the method of conjecture 10
  cannot reach the rest; the outside proof gets it with comparison lemmas, Gowers norms and a rational projection instead. A weaker statement is proved in the
  notes, not independently checked: for every b ≥ 16 with b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·|A_b| roots have
  the low ⌊b/10⌋ digits of n² and of n³ pairwise distinct (`PUSH24/III/NOTES.md`, W1).
- **Contributed:** a partial result (checked twice): for all sufficiently large b, exp(−0.624·b) of each class have
  the cube middle in a fixed set of L labels, 2s low digits distinct and the exterior outside it but for o(b)
  positions; neither clause of the conjecture in full; superseded for large admissible prime powers by the outside proof (in writing), which gives both clauses jointly at the model rate.
- **Contributed:** **C3.1 (2026-12-20, contributed by Lumen, pull request 110; A: proved, with the gaps filled; B: proved as stated):** for every prime power b ≥ b₀ (ineffective; the proof's scales need at least log b > 3.5·10⁸) with b mod 5 ≠ 1, at least exp(−0.624b)·|A_b| roots have no middle letter in the exterior: the separation requirement of conjecture 3 alone, at more than the requested count. **By itself it does not give conjecture 3**: exterior distinctness jointly with separation is not shown (only about 2s ≈ 0.4b low letters are distinct); A remarks, as a model estimate and not a proof, that this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85); superseded for large admissible prime powers by the outside proof (in writing), which gives both clauses jointly at the model rate (`contrib/lumen/full-separation/`).
- **Contributed:** **C3.2 (2026-12-21, contributed by Lumen, pull request 150; both referees: proved as stated):** for every b ≥ 1 the sets within b/200 of a set of Wiener norm ≤ √b/100 number at most exp(0.2123·b); in the uniform-word model the event that such a set certifies the middle has probability ≤ exp(−0.8828·b + o(b)) (exp(−1.095·b + o(b)) for any family of exp(o(b)) sets), below the exp(−0.85·b) the conjecture asks: a limit of the Fourier route in the model; nothing about actual roots; it does not affect C3.1.
- **Computed:** exhaustive counts at b ≤ 32 cannot calibrate it.
- **Read:** [`Z3/`](Z3/) (the audit, two readings, one referee report), [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/`, [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).

### Conjecture 4: listing end-passing pairs

- **Statement:** the pairs passing both ends and s middle cube digits can be listed in M^(2−δ) + Z operations.
- **Status:** open; the payoff claimed for it does not follow (a judgement: arithmetic on the definition and a
  conditional hardness reduction).
- **Shared obstruction** (a judgment, `AGENDA/AGENDA-2026-12-21.md` §0): conjectures 1, 2 and 4 share one obstruction, exact single-label resolution on the 3L = 0.6·b middle-regime output digits (those that depend on both ends of n); its counting face is (H) and its listing face (O) of [`C2/ASSESSMENT.md`](C2/ASSESSMENT.md) §1.2; conjecture 3, which needs only approximate counts, was proved past it elsewhere (section 3).
- **Contributed:** **C4.2 (contributed by Lumen, pull request 155; both referees: proved as stated, in writing):** a dense-list relative with a shortened window is listed at cost poly(b)·(1 + M^(2−δ) + Z), δ = 1/16 and 1/40, asymptotically: no saving at any computable base (the factor 2^b is absorbed only for ln b above about 730), no RAM program, and at base 64 far dearer than the search's present join; no conflict with C4.1; the conjecture is open.
- **In writing:** its own output term Z is about 10³² pairs at base 100, more than an ideal overlap join of the two
  digit trees needs, about 10²⁹ in the random-digit model. For arbitrary lists the simplest relative of the problem is
  as hard as reporting point–line incidences, so δ > 2/3 needs the lists' structure.
- **Contributed:** **C4.1 (2026-12-21, contributed by Lumen, pull request 152; A: proved as stated for the relative problem, conditional on the OV conjecture; B: proved, with the gaps in the statement filled):** under the Orthogonal Vectors conjecture, the relative in which the pair-dependent forced digits and their distinctness are replaced by one common forbidden set of d = Θ(√b) digits in the cube window has no M^(2−δ)·poly(b) + Z algorithm for any δ > 0. Nothing about conjecture 4 itself (every constructed pair fails `JoinPasses`): an algorithm for it must use the forced digits or the structure of the lists.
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
- **Status:** both pinned statements are proved in Lean: the existence form `Niceness.conj6` and the constructive form
  `Niceness.conj6constructive` (2026-12-16).
- **Designed roots (C6B.1, ours; written, checked twice; not in Lean):** for every odd k ≥ 21, b = 2^k, an explicit n ∈ I_b with D(n) ≥ 9b/10 − 311·b^(2/3), against the written (5/6 − o(1))·b of C6A; vacuous at small k (it says something from about k = 26 and exceeds 5/6 only from about k = 37); even k not treated. It is a constant beyond the settled conjecture.
- **A cap for few lanes (W.3; an outside model's theorems, checked once, narrower; not in Lean):** a root whose square lies on O(1) arithmetic lanes and whose cube on O(1) quadratic lanes has at most 0.76b + o(b) distinct digits (b − 1 prime; and the skeleton 1 − 2X^d + X^s with boundedly many corrections, odd K); block-reset roots are outside it.
- **In Lean** (audited): the existence form as the conjectures repository's own statement `Niceness.conj6`, imported
  unchanged; best constant in Lean θ = 0.6405 for every b ≥ 2^100 with b mod 5 ≠ 1 (`Edge.theta_I`). The constructive
  form as `Conj6Full.conj6constructive : Niceness.conj6constructive` (`F6FULL/conj6full/`), assembled from a conditional
  reduction (`F6P/`), kernel-checked roots at every admissible k ≤ 27 (k = 9, 10 by contributed Lean, checked here),
  the root property for every admissible k ≥ 29, and the explicit program for k ≥ 36 (`F6R/`, C = 5190, exponent 3
  there).
- **What a reader must know about the constructive proof:** the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, the same at head
  `2c578d2`), for the family b = 2ᵏ with k ≥ 3 and 4 ∤ k only; for the 25 exponents k < 36 the program is a table of
  stored roots chosen from existence facts (existence only, no algorithm there, and the program cannot be printed from
  the proof); for k ≥ 36 it is the explicit audited program (`F6R/`); C = 5191, exponent 3. It is checked by the Lean
  kernel and by independent audits, by no human. Nothing has been submitted to the conjectures' author; whether it
  counts as resolved there is his decision.
- **In writing** (checked three times): the constructive form for every k ≥ 27 with 4 ∤ k and for k = 13, 17, 19.
- **Contributed:** existence for every θ < 0.6707 and every θ < 1 − 3/(5e) = 0.7793 for all sufficiently large b (not
  evaluated; checked twice); constructive witnesses at k = 9, 10, 18, 21, 22, 23, 25, 26 (verified here).
- **Outside work** (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`, companion `stronger-results/`; written, not in Lean, read once here, no gap found, conditional on its main paper): for all sufficiently large prime powers b with b mod 5 ≠ 1 and b mod 4 ≠ 3 (threshold not given, astronomically large), at least e^(−0.85b)·|A_b| roots have D(n) > 0.949b and at least e^(−0.867b)·|A_b| have D(n) > 0.950b (and satisfy conjecture 3's two clauses); existence only, no algorithm. For those bases it supersedes the contributed 0.7793 and exceeds the designed 9/10, which stays the largest explicit constant.
- **Computed:** witnesses at k = 3, 5, 6, 7, 11, 14, 15 (k = 11, 14, 15 each checked twice); a root with at least 3b/4
  distinct digits is known at every b = 2ᵏ of the family.
- **Open:** nothing for the two pinned statements. Worth doing: an explicit program below 36, a human reading, and
  Lean for the written constants (θ < 0.7793 in every large base b mod 5 ≠ 1; 0.95 in admissible prime powers, outside work).
- **Read:** [`LEAN610/conj6/`](LEAN610/conj6/), [`PUSH24/E/edge/`](PUSH24/E/edge/), [`C6/PROOF.md`](C6/PROOF.md),
  [`C6C/`](C6C/), [`VIC2/`](VIC2/), [`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md), [`C6M/`](C6M/), [`C6T/`](C6T/),
  [`C6A/`](C6A/), [`F6A/`](F6A/), [`F6X/`](F6X/), [`F6R/`](F6R/), [`F6P/`](F6P/), [`F6FULL/`](F6FULL/), [`F6W/`](F6W/),
  [`F6W2/`](F6W2/), [`F6K/`](F6K/), [`F6K2/`](F6K2/), [`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/),
  [`contrib-checks/pr6/`](contrib-checks/pr6/), [`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/),
  [`contrib/lumen/long-prefix/`](contrib/lumen/long-prefix/), [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).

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
  3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched), and recounted in full by separate code on
  another machine (2026-12-18, CUBE.3): all 19,779 chunks, candidates, exact hits 97 / 1,743 / 509 and every chunk's level
  counts equal to the published ones.
- **Read:** [`CUBE/`](CUBE/), [`REVERIFY/c89/`](REVERIFY/c89/).

### Conjecture 10: half the digits in the lower half

- **Statement:** for b = 2ᵏ, at least c·|A_b|/√b roots have exactly b/2 of their output digits below b/2.
- **Status:** proved.
- **In Lean:** the conjectures repository's own statement `Niceness.conj10`, imported unchanged (the proof's
  witnesses c = 1/8 and B = 2^80000; b = 2ᵏ with 4 ∤ k). **The same statement for every even base b with b mod 5 ≠ 1**
  (some c > 0 and B; the proof's witnesses are c = 1/8, B = 2^80000).
- **In writing:** c = 0.79 for every k ≥ 36369 with 4 ∤ k (C10.1; any c < √(2/π) for all large k), the probability being √(2/(πb))·(1 + o(1)); c = 0.79
  in every residue class for every k ≥ 125 with 4 ∤ k (contributed, C10.5; 125 is exact for that argument). The Lean
  theorem does not depend on these cutoffs.
- **Contributed:** **C10.3 (2026-12-20, contributed by Lumen, pull request 114; both referees: proved as stated):** the written cutoff k = 353 at c = 0.79 (b = 2^k, 4 ∤ k); 353 is exactly the cutoff of this argument; its §2 is in Lean (C10.4) (`contrib/lumen/half-353/`). **C10.4 (2026-12-20, contributed by Lumen, pull request 116; A: proved in Lean as stated; B: the statements are (2) and (3), some stronger, none false, tested numerically):** §2 of C10.3, equations (2) and (3), proved in Lean (five theorems in `Lumen.Quadratic`, on our package `LEANC/weyl-top/` taken unmodified; `quadratic_inverse` is a stronger form). §§1 and 3–6 of C10.3 and its cutoff are written (`contrib/lumen/quadratic-inverse/`). **C10.5 (2026-12-20, contributed by Lumen, pull request 118; A and B: proved as stated):** conjecture 10's WRITTEN cutoff k = 125 (b = 2^k, 4 ∤ k, at least 0.79·|A|/√b in every residue class); 125 is exact for this argument (binding inequality (11)); `Lift.lean` has no analytic content (`contrib/lumen/cubic-cutoff/`).
- **Contributed, general bases:** **C10.2 (2026-12-20, contributed by Lumen, pull request 112; both referees: proved, with the gaps filled):** in every large base b ≢ 1 (mod 5), the joint estimate, the interval local limit and the balanced-histogram law for the digits of n² and n³, uniformly in the residue class; asymptotic as proved there (ineffective); explicit thresholds exist only conditionally (C10.6). C10's dyadic Lemma 6.2 fails in general bases and is replaced by a correct dichotomy (`contrib/lumen/interval-law/`). **C10.6 (2026-12-20, contributed by Lumen, pull request 120; A: proved as stated, given; B: proved, given):** explicit thresholds for C10.2's joint law (from 2^192 at δ = .001, 2^256 at δ = .010, 2^2048 at δ = .040), the half-count bound 0.79/√b from 2^256 in any integer base on any nonempty union of classes, every fixed δ < 1/20 eventually, and conditional digit patterns; each CONDITIONAL on the argument of pull request 118 re-run at other parameters (it reuses 118's argument, not its theorem). The 2^192 row is nearly vacuous there; 256 and 2048 are chosen floors (the first B where the conditions hold is 192, 225, 1587). With it C10.2's threshold is ln b ≈ 125–135; without it, a referee's estimate for C10.2's argument as written is ln b ≈ 1.1·10⁵ (`contrib/lumen/explicit-intervals/`). **C10.7 (contributed by Lumen, pull request 122; proved, given C10.5, C10.6 and CLT.2):** the distinct-digit central limit theorem conditional on balanced histograms, in every large base b ≢ 1 (mod 5), rate b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4); not effective. A refinement of the proved statement.
- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/), [`PUSH24/L/ladder/`](PUSH24/L/ladder/), [`C10/PROOF.md`](C10/PROOF.md), [`contrib/lumen/half-353/`](contrib/lumen/half-353/), [`contrib/lumen/interval-law/`](contrib/lumen/interval-law/).

### Conjecture 11: collision-free endings

- **Statement:** collision-free endings for primes p ≡ 13 mod 20.
- **Status:** proved by another contributor in Lean (see the conjectures page); nothing here.

### Conjecture 12: two-run roots

- **Statement:** the only nice root made of two constant runs of digits is 69.
- **Status:** settled: written proof with computations for b − 1 > 16,000,000 (AI-checked, not in Lean as a whole); exact computation for b ≤ 16,000,000. Details in [`FINDINGS.md`](FINDINGS.md), section on conjecture 12.
- **Where it stands:** **Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 (C12.1, C12.9, C12.44; the bases b ≡ 1 (mod 5) by Proposition V); every contributed step checked at least twice by independent AI referees; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.14; 140 files, ten audits): `conj12_of_remaining11 : Remaining11 → Niceness.conj12` derives Dan's statement, imported unchanged, from 20 recorded results taken as hypotheses, one of them narrowed (`c12_65o`, the ordinary part of C12.65 (b)), with 20 statements proved there; `c12_37`, `c12_58`, `c12_38`, `c12_46r` and `c12_45r` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is not used and NOT proved; this is not a Lean proof of conjecture 12; separately every b ≥ 10^5,592,406 + 1 in Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Weak points: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits and, by the independent second program of C12.81, a 1 % sample of 121,712 bases, all agreeing; 600 bases on every reported value; not a second full run), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Further checks: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 20 hypotheses **10 are written mathematics** (in Round 5's ranking: C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34; ranks 4 to 12 each more than eight legs away, ranks 4 to 10 needing a certified evaluator) and **10 contain computations a kernel cannot replay** (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b) narrowed to its ordinary part, C12.41, C12.35, C12.40).
- **Every base, by size:**
  - none with 16,000,000 < b − 1 < 10⁹ (C12.72) and none with b − 1 ≥ 10⁹ (C12.63: contributed, written, each input checked twice; below);
  - by other routes, each with its own label: none with b − 1 ≥ 9·10¹² (C12.55: contributed, written, checked twice, the logic by two; below);
    none with b − 1 ≥ 10¹⁴ (C12.53: contributed, written, each input checked twice, the logic of each synthesis by two;
    below);
    none with b − 1 ≥ 2·10¹⁷ unless b − 1 is heavy-smooth: m of the form (α′) 2^e·H′ with H′ odd ≤ 2,177, (β′) 3^f·W with 3 ∤ W ≤ 10,560, or (γ′) 2^e·3^f·H with
    gcd(H, 6) = 1, H ≤ 2,688 (so m divided by its powers of 2 and 3 is at most 10,560) (written, checked three times, 2026-12-16;
    Corollary 12 of `PUSH24/XII16/`, using Theorem S and the cofactor theorems below);
  - none with b − 1 ≥ 10^72,000, where moreover D ≤ (1 − 10^(−12,000))·b (contributed proof, checked three times);
  - none with b ≥ 10^5,592,406 + 1 (Lean, audited);
  - at most (1 − δ)·b digit values for some δ > 0 in every large base (contributed, checked twice, non-effective).
- **b − 1 = d·P with P prime, by cofactor d:** none once P passes an explicit threshold, for every d; for
  d = 1, 3, 4, 7, 8, 9 every prime below the threshold is inside the exact run to 1.6·10⁷ (C12.44), so these cofactors are
  closed for every prime; with d = 2, 5, 6, 10 every d ≤ 10 is closed; d ≥ 11 as in the table.

  | cofactor | none when | how |
  |---|---|---|
  | d = 1 | P ≥ 6,880,923 (Theorem P); in Lean from b ≥ 2²⁴ | written, checked twice, with an exact computation; Lean, audited |
  | d = 2, 5, 6, 10 | every P: no nice number at all | written (Proposition V), checked twice; in Lean (F12S.3) |
  | d = 3 | P ≥ 3,700,000 | written, checked three times (3,700,000 ≤ P < 10,819,336 by a computation verified by separate code) |
  | d = 4 | P ≥ 4,000,000 | contributed, checked twice |
  | d = 7 | P ≥ 2,285,741 (7P ≥ 16,000,000) | contributed, checked twice |
  | d = 8 | P ≥ 2,000,000 | contributed, checked twice |
  | d = 9 | P ≥ 10⁶ | written, checked three times |
  | d ≥ 11 | P ≥ 6216·d·min(d, 168,723)^(7/4) (Theorem U) | written, checked twice |

- **Rows without a large prime factor** (contributed, checked twice or three times; computations re-run here):
  2^e: every e (e ≥ 24 contributed, the rest by our computations). 3^e: e ≥ 16 (e ≤ 15 inside the exact run to
  16,000,000; e ≤ 12 also inside the verification to 10⁶). 4·3^j: j ≥ 14 (j ≤ 13 inside the exact run).
  9·2^i: i ≥ 21 (i ≤ 20 inside the exact run). 3·2^i: i ≥ 23 (i ≤ 22 inside the exact run). The whole family 2^i·3^j: next bullet.
- **The family 2^i·3^j:** **C12.45 (2026-12-18, contributed by Lumen, pull request 60, checked three times):** for b − 1 = m = 2^i·3^j with i, j ≥ 3 and m ≥ 10¹⁶, a digit with an end ≥ ⌈.0888·m⌉ is x = 3y, y a unit, y³ ≡ ±1 (mod m/6); no nice two-run number in these bases (`contrib/lumen/smooth-interior/`). **C12.46 (2026-12-18, contributed by Lumen, pull request 62, checked twice, the computation re-run in full here):** for the 591 bases b − 1 = 2^i·3^j, i, j ≥ 3, 16,000,000 < b − 1 < 10¹⁶, every digit has both ends < ⌈.0888·m⌉; no nice two-run number there (`contrib/lumen/smooth-bridge/`).
  **Combined:** with C12.45, C12.46, the exact run (C12.44), the rows (C12.35 3^e, C12.37 2^e, C12.38 4·3^j, C12.39/C12.40
  9·2^i, C12.41 3·2^i) and the case b − 1 ≡ 2 (mod 4) (Proposition V, for 2·3^j), conjecture 12 holds for every base
  with b − 1 = 2^i·3^j (only base 10 has a nice two-run number). Each part keeps its own label; the combined statement
  is in writing and by computation, each part checked at least twice; nothing in Lean.
- **Verified ranges:** every base ≤ 1,000,000 (the programs skip the bases with 5 | b − 1, which have no nice number at
  all by the digit count modulo 5; two programs to 10⁵; above 10⁵ a second program on 5,309 bases: every
  base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, and 100 random bases). Every
  base ≤ 16,000,000 with b mod 5 ≠ 1 by the exact run (C12.44), the others by Proposition V (next bullet).
- **Exact run to 1.6·10⁷:** **C12.44 (2026-12-16; measured: exact computation by one program; merge and checksums verified here; a different program re-ran 355 bases with all digits (205, and 150 random ones above 7.6·10⁶) and checked 600 bases on every reported value; no difference):** every base 1,000,001 … 16,000,000 with b mod 5 ≠ 1 (12,000,000 bases) run on a cluster with our package `PUSH24/XII6/anvil/`, 0 nice two-run words. So conjecture 12 is verified in every base b ≤ 16,000,000 with b mod 5 ≠ 1, with C12.1 and C12.9 below 10⁶ (no base skipped), and by Proposition V in the others (`F12S/AUDIT-STATEMENTS.md`); with the theorems above, b − 1 = P, 3P, 4P, 7P, 8P, 9P are closed for every prime P and the rows 2^e, 3^e, 4·3^j, 9·2^i, 3·2^i for every exponent. Details: `EXPERIMENTS.md` C12.44, `PUSH24/XII6/anvil/RESULT.md`.
- **Structure, uniform in the factorisation** (Theorem S, written, checked twice, 2026-12-16; not in Lean): with m = b − 1 and g = gcd(x², m): (a) for every m ≥ 10¹⁶, whatever its factorisation, every non-unit digit x with
  an end J(x) or K(x) ≥ ⌈m/10⌉ has 2 ≤ g ≤ 9 and satisfies Q·x³ = g·m·A + τ with gcd(Q, A) = 1, τ ≠ 0 and
  2Q + |τ|/g ≤ 10, and lies in one of 15 explicit classes (g; Q; |τ|) (11 when 5 ∤ m and m ≢ 2 mod 4), with no
  exceptional digits; (b) for every m ≥ 2·10¹⁷ no unit digit has such an end (the proof includes a finite table of
  17,656 residue classes computed exactly); (c) Theorem S′: the same at the bar 3m/40 for non-unit digits, m ≥ 10²⁰,
  25 classes.
  What it does not give: by itself it settles no base: it classifies which digits can have a long end; pairs of such
  digits, and the bases between about 1.6·10⁷ and 10¹⁶, are handled by the contributed results below. Its §13 (end-length
  laws, the general-divisor wall, Conjectures L and P) is not proved there (walls for every divisor and Theorems L and P
  are proved in `PUSH24/XII16/`, next sentences). The uniform result for b − 1 ≥ 10^72,000 (contributed) is of another
  kind: it excludes nice two-run numbers outright there; this theorem is a structure statement from 10¹⁶. The route came from an outside consultation as a sketch; every lemma was proved here.
  On top of it (written, checked three times, 2026-12-16; not in Lean, except Theorem L₀ with Proposition L′, which as statements were checked twice with a third reading that tested them on data and are proved in Lean, F12S.7): walls for every divisor D of m at
  integral and half-integral centres, and Law B′, an explicit bound for the ends of a digit of each class in terms of
  the divisors of m/g (tight on the data). Theorem L: for m ≥ 2·10¹⁷ with 5 ∤ m and m ≢ 2 (mod 4) a digit with an end
  ≥ ⌈m/10⌉ exists only if m ∈ {3P, 4P, 8P, 9P}, P prime, or m is heavy-smooth; Theorem P: an end-passing pair only at
  those m. Exact ends were computed up to m ≈ 10⁶–10⁷, and for a few hundred digits at 57 moduli between 10¹⁰ and 10¹², still far below this range.
- **From 10¹⁶ and 10¹⁴, and the heavy-smooth cells (contributed by Lumen, 2026-12-18; checks `contrib-checks/pr64/` to `contrib-checks/pr74/`):** **C12.47 (2026-12-18, contributed by Lumen, pull request 64, checked twice):** for every m = b − 1 ≥ 10¹⁶ and every digit x with gcd(x², m) = 4 and x³ = 2mA + 8ε, A odd, ε = ±1 (the class (4; 2; 16)): J(x), K(x) < m/16 + 100√m, with no condition on the odd part of m; this closes XII16 O2 from 10¹⁶. The law is sharp (x = m/2 + 2ε reaches m/16) and the √m term is needed (`contrib/lumen/four-sixteenth/`). **C12.48 (2026-12-18, contributed by Lumen, pull request 66, checked twice):** for m = b − 1 ≥ 10¹⁶ with 7 ≤ m₆ ≤ 31,886 (m₆ = m/(2^{v₂(m)}·3^{v₃(m)})), every digit with gcd(x², m) = 9 has J(x), K(x) < ⌈m/10⌉. It rests on Theorem S(a) at its own threshold 10¹⁶; the local step is in Lean (`Nine.lean`, compiled) (`contrib/lumen/heavy-nine/`). **C12.49 (2026-12-18, contributed by Lumen, pull request 68 (i), checked twice):** for m = b − 1 = 7·2^i ≥ 2·10¹⁷ (i ≥ 55), a nice two-run number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs). Used at 10¹⁶ (i ≥ 51; its numerical rows re-checked at 10¹⁶ by both readers of pull request 70) and re-proved at 10¹⁴ (i ≥ 44) in pull request 72 (`contrib/lumen/heavy-seven/`). **C12.50 (2026-12-18, contributed by Lumen, pull request 70, checked twice):** for every m = b − 1 ≥ 10¹⁶ no unit digit has an end ≥ ⌈m/10⌉; hence Corollary 12 from 10¹⁶: no nice two-run number when m ≥ 10¹⁶ and m₆ > 10,560 (`contrib/lumen/unit-cutoff/`). **C12.51 (2026-12-18, contributed by Lumen, pull request 72 (i), checked twice):** for every m = b − 1 ≥ 10¹⁴ no unit digit has an end ≥ ⌈m/10⌉, and if 5 ∤ m and m ≢ 2 (mod 4) a digit with such an end lies in one of eleven classes; hence Corollary 12 from 10¹⁴: no nice two-run number when m ≥ 10¹⁴ and m₆ > 10,560 (`contrib/lumen/joint-cutoff/`). **C12.52 (2026-12-18, contributed by Lumen, pull request 74; Lean, statements audited by one referee):** XII16 Lemmas 1–3, Proposition 4 and its two sufficient tests in Lean (integer form); in writing still: the rational reading of the integer statements, Corollary 5, Propositions 6 and 7, §§4–8 (`contrib/lumen/two-pair/`).
  **C12.53 (2026-12-18):** three conditional syntheses, at 2·10¹⁷ (pull request 68 §6), 10¹⁶ (pull request 70 §6) and 10¹⁴ (pull request 72 §5), each input a recorded result with its own label; consequence: no nice two-run number in any base with b − 1 ≥ 10¹⁴; its range contains those of C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, the lowest threshold in Lean). Trust: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human.
- **From 9·10¹², the class-conditional bounds and the row 7·2^i (contributed by Lumen, 2026-12-18; checks `contrib-checks/pr76/` to `contrib-checks/pr82/`):** **C12.54 (2026-12-18, contributed by Lumen, pull request 76 (i), checked twice):** for every m = b − 1 ≥ 9·10¹² no unit digit has an end ≥ ⌈m/10⌉, and if 5 ∤ m and m ≢ 2 (mod 4) a digit with such an end lies in one of the eleven classes; hence Corollary 12 from 9·10¹² (no nice two-run number when m₆ > 10,560). Tight lines in exact arithmetic: the unit first pass sets the cutoff (A [1.051, 1.092], B [1.060, 1.085]; fails below about 7.5–7.7·10¹²) (`contrib/lumen/divisor-ranks/`). **C12.55 (2026-12-18, contributed by Lumen, pull request 76 (ii); logic checked by two referees):** a conditional synthesis at 9·10¹² (C12.54 and three inputs re-proved at 9·10¹², the rest cited in their own ranges); consequence: **no nice two-run number in any base with b − 1 ≥ 9·10¹²**; its range contains that of C12.53. Trust: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human. **C12.56 (2026-12-18, contributed by Lumen, pull request 78, checked twice; CLASS-CONDITIONAL):** for m > 16,000,000, 5 ∤ m, m/9 composite with a prime factor other than 2 and 3, a digit assumed in one of the g = 9 classes has two equal cube labels in every window of m/12, so J ≤ ⌈m/12⌉ − 1, K ≤ ⌈m/12⌉ + 5; the class (3, 27) is empty there; it classifies no digit and by itself closes no base (`contrib/lumen/nine-translates/`). **C12.57 (2026-12-18, contributed by Lumen, pull request 80, checked twice; CLASS-CONDITIONAL):** for m > 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a digit assumed in one of the six classes with g = 3, 4, 7, 8 has two equal cube labels in every window of 49m/500 unless m is 3P or 3·2^i ((3;1;9)), 4P, 8P, 2^i or 3·2^i ((4;1;8), (4;2;16)), 4P ((4;1;16)), 7·2^i ((7;1;49)) (none for (8;1;64)); it classifies no digit and by itself closes no base (`contrib/lumen/six-classes/`). **C12.58 (2026-12-18, contributed by Lumen, pull request 82, checked twice, the computation re-run in full here):** for the 22 bases b − 1 = 7·2^i, 22 ≤ i ≤ 43, every digit has both ends < ⌈.092m⌉; no nice two-run number there. With the exact run and the chain the row 7·2^i is closed for every i (`contrib/lumen/seven-dyadic/`). **C12.59 (2026-12-18; a conditional reduction derived independently by both referees of pull request 80; not a theorem of ours):** for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in one of the eleven classes (in particular no unit digit has such an end), THEN there is no nice two-run number in that base. Its hypothesis, the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹², is established by C12.61–C12.71 below.
- **From 10⁹ (contributed by Lumen, 2026-12-18; checks `contrib-checks/pr84/` to `contrib-checks/pr90/`):** **C12.60 (2026-12-18, contributed by Lumen, pull request 84, checked twice):** for a unit x = ±1 + a·m/h (h ≥ 2, 1 ≤ a < h, gcd(a, h) = 1) and m ≥ 2048(h² + 2)²: J(x), K(x) < ⌈m/10⌉ (covers XII15 Proposition 6 for every m ≥ 14,108,672); and its diagonal application (`contrib/lumen/unit-arcs/`). **C12.61 (2026-12-18, contributed by Lumen, pull request 86, checked twice):** the classification from 4·10¹⁰ (non-units in the eleven classes without C12.60; no long unit digit, five diagonal cases through C12.60 at h ≤ 50); with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (an independent route inside the range of C12.63) (`contrib/lumen/short-direction/`). **C12.62 (2026-12-18, contributed by Lumen, pull request 88; contributed, checked twice (A: proved, the whole ledger of 354 phase cases recomputed in exact arithmetic, worst ratio [.98353, .98377]; B: not refuted, foundations re-derived, about 877,000 exact ends at 38 moduli from 10⁹ to 10¹⁰ with the longest unit end at 0.0000998·m; B did not redo the ledger)):** for every m = b − 1 ≥ 10⁹ no unit digit has an end ≥ ⌈m/10⌉ (no condition on the factorisation); C12.60 enters only for 2 ≤ H ≤ 24 (`contrib/lumen/two-lifts/`). **C12.63 (2026-12-18, contributed by Lumen, pull request 90):** (i) for m ≥ 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end is in the eleven classes (contributed, checked twice (A: proved as stated, the whole calculation recomputed in exact arithmetic, tightest lines cost/margin 0.903 and 0.9185; B: not refuted, 171,152 exact ends of digits outside the classes at 34 moduli in [10⁹, 9.6·10⁹], longest 0.0761·m; B did not redo the ledger)); (ii) a conditional synthesis at 10⁹ (inputs C12.62 with C12.60 for 2 ≤ H ≤ 24, (i), C12.59, C12.55, Proposition V; logic checked by both): **no nice two-run number in any base with b − 1 ≥ 10⁹**; its range contains that of C12.55. Trust: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human. (`contrib/lumen/spaced-lifts/`) The exact run (C12.44) listed, in every base 10⁶ < b ≤ 1.6·10⁷ with b mod 5 ≠ 1, the digits with an end ≥ ⌈L/2⌉ (L = ⌈b/5⌉; ⌈L/2⌉ ≥ ⌈m/10⌉) that its search found, all in five of the eleven classes or their additions for m ≡ 2 (mod 4), with completeness outside its candidate digits re-checked by a different program at 355 bases.
- **Units from 16,000,000 and the non-unit box (contributed by Lumen, 2026-12-19; checks `contrib-checks/pr92/` to `contrib-checks/pr96/`):** **C12.64 (2026-12-19, contributed by Lumen, pull request 92, checked twice; a necessary condition):** for m = b − 1 ≥ 16,000,000 (any factorisation) and a unit digit x with a long end, t₀ = m‖x³/m‖, H_Z = m/gcd(m, x − Z): if t₀ ≤ 20, x³ ≡ Z³ (mod m) for a Z ∈ {±1, ±2} and H_Z ≤ 231 (|Z| = 1) or ≤ 159 (|Z| = 2); if t₀ ≥ 21, x² ≡ ±N (mod m) with N ≤ 5, or H_Z ≤ 100 for a Z = ±1, or H_Z ≤ 64 for a Z = ±2 (`contrib/lumen/unit-list/`). **C12.65 (2026-12-19, contributed by Lumen, pull request 94, checked twice):** (a) small squares and (b) rational shifts close every alternative of C12.64 (with XII15 Lemma T, C12.60 for 2 ≤ h ≤ 9 at |Z| = 1, an exact certificate for 16,000,000 ≤ m < 10⁹ run by the contributor and independently by one referee, C12.62 from 10⁹); (c) with C12.64: for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in) (`contrib/lumen/unit-residuals/`). **C12.66 (2026-12-19, contributed by Lumen, pull request 96, checked twice; a PARTIAL result, it closes nothing by itself):** for m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end has (g, d) in one of seven rows and either (i) Q·x³ = g·m·A + τ, gcd(Q, A) = 1, Q ≤ 64, 1 ≤ |τ|/g ≤ 300, or (ii) one of an explicit list of directions (l ≤ 7, |n| ≤ 8, r ≤ 340, per-row caps); the eleven classes lie in (i) (`contrib/lumen/nonunit-box/`).
- **The non-unit half from 16,000,000 (contributed by Lumen, 2026-12-19; checks `contrib-checks/pr98/` to `contrib-checks/pr102/`):** **C12.67 (2026-12-19, contributed by Lumen, pull request 98, checked twice):** for m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end satisfies Q·x³ = g·m·A + τ with gcd(A, Q) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300; no upper bound on m; with it branch (ii) of C12.66 is not needed (`contrib/lumen/phase-box/`). **C12.68 (2026-12-19, contributed by Lumen, pull request 100, checked twice; partial):** under that relation, written Q·X/g = m·A + u, t = |u| ≤ 300, (g, d, Q, t) lies in an explicit table: 175 triples (g, Q, t) of 27,456, the eleven classes among them, with the extra pair (Q, t) = (6, 12) at g = 4 (`contrib/lumen/box-descent/`). **C12.69 (2026-12-19, contributed by Lumen, pull request 102, checked twice):** for 16,000,000 ≤ m < 10⁹ and (g, d, Q, t) in that table, (g, Q, t) is one of the eleven classes or one of the three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3) (`contrib/lumen/progression-grid/`). With C12.66–C12.68: for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at 16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59.
- **The residual triples and the synthesis: conjecture 12 settled (contributed by Lumen, 2026-12-19; checks `contrib-checks/pr104/`, `contrib-checks/pr106/`):** **C12.70 (2026-12-19, contributed by Lumen, pull request 104 §§1–4, checked twice):** for m = b − 1 > 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a digit of one of the three residual triples (g; Q; |τ|) = (3; 1; 18), (4; 1; 24), (9; 4; 27) (no coprimality needed): outside the shapes 3P / 4P, 8P, 2^i / 9P of its row, every window of 49m/500 positions holds two equal cube labels, so J ≤ ⌈49m/500⌉ − 1 and K ≤ ⌈49m/500⌉ + 5, both below ⌈m/10⌉; the two engines in Lean (`placed`, `translate8`, `shortTranslate8`), the rest in writing (`contrib/lumen/three-residuals/`). **C12.71 (2026-12-19, contributed by Lumen, pull request 106, checked twice):** (P) at m = GP in the gap, G ∈ {3, 4, 8, 9}, every residual digit has both ends below ⌈m/10⌉, by an exhaustive computation over 88,334,944 digits run by the contributor and re-implemented and re-run in full by one referee; (H) with C12.70, C12.37 and C12.64–C12.69, every digit with a long end for 16,000,000 < m < 10⁹ (5 ∤ m, m ≢ 2 mod 4) lies in the eleven classes: the hypothesis of C12.59 in the whole gap (`contrib/lumen/prime-residuals/`). **C12.72 (2026-12-19, contributed by Lumen, pull request 104 §5, proved as an implication by two referees; the chain in the gap read a third time):** for every base b with 16,000,000 < b − 1 < 10⁹ there is no nice two-run number; with C12.44 (b ≤ 16,000,000) and C12.63 (b − 1 ≥ 10⁹): **conjecture 12 holds in every base: the only nice root made of two constant runs of digits is 69 in base 10.** Weakest inputs: see Where it stands.
- **In Lean:** The derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.14; 140 files, ten audits): `conj12_of_remaining11 : Remaining11 → Niceness.conj12` derives Dan's statement, imported unchanged, from 20 recorded results taken as hypotheses, one of them narrowed (`c12_65o`, the ordinary part of C12.65 (b)), with 20 statements proved there; `c12_37`, `c12_58`, `c12_38`, `c12_46r` and `c12_45r` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is not used and NOT proved; this is not a Lean proof of conjecture 12. The six are `c12_64`, `c12_65b` (rebuilt in Lean from `c12_65o`), `c12_67`, `c12_68`, `c12_69` and `c12_63i`. The written proofs and computations of the five derived rows are not inputs of the main theorem; they are an independent second route outside the package. Three of the derivations come from pull requests 138, 140 and 142 (C12.82–C12.84; two AI referees each, read by no person), integrated and audited in round INT10 (F12S.14); two generated files of the package are ours (`F12S/conj12s/Generated/MixedLedger.lean`, `F12S/conj12s/Generated/OddCert.lean`, from the referees' own generators), because the contributor's generated files are not in the repository. C12.85 (pull request 144) compresses part of C12.65 (b)'s certificate and discharges no field. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 20 hypotheses **10 are written mathematics** (in Round 5's ranking: C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34; ranks 4 to 12 each more than eight legs away, ranks 4 to 10 needing a certified evaluator) and **10 contain computations a kernel cannot replay** (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b) narrowed to its ordinary part, C12.41, C12.35, C12.40). A second kernel (nanoda) accepted the package's main theorem at `Remaining11` and the main theorems of the other conjecture packages, with the three standard axioms (CMP.1; the full constructive form of conjecture 6 only through its reduction theorem). Separately in Lean: every b ≥ 10^5,592,406 + 1 (C12.24) and b − 1 prime with b ≥ 2²⁴. No Lean pilot of the ledgers is planned here (F12S.13 found it feasible); contributed Lean is checked, integrated and audited as it comes. Records: F12S.1–F12S.14, C12.74–C12.80, C12.82–C12.84, CMP.1.
- **A second program below 16,000,000 (C12.81):** a second program sharing no code with the first, reviewed over four versions, with a tested cluster package in `PUSH24/XII6/run2/` that is not run; the second program was run on a 1 % sample of 121,712 bases (120,000 random, stratified over the range, plus 1,712 near the top where the first run recorded a pair or word line) on our own machine and agrees with the first run at every one: nice = 0 in both, 6,770 low-end lines identical, 68 words with the same verdict, 67 first-run words excluded by the second program's length rule, no failure. It is not a second full run: everything below 16,000,000 rests on one full run; a defect of the first run affecting more than about one base in 25,000 would very likely have shown (`PUSH24/XII6/run2/sample1pct/RESULT.md`, `compare_final.txt`).
- **Open:** nothing in the statement (settled on the record, C12.72). Open around it: a Lean proof of the whole (the 20 hypotheses of the package), a reading by a person, and the bars below 1/10 inside the proof's own list (`OPEN.md` 2(u)–(y)).
- **Data (observations, not results):** every end-passing pair for 1,001 ≤ m ≤ 10⁶ with 5 ∤ m occurs at m = G·P with
  G ∈ {3, 4, 6, 8, 9} and P the largest prime factor, and is excluded by a collision between the two ends within 17·√m
  positions; the unproved end-length laws of Theorem S's last section survive every test to 2·10⁵ (including 5 | m) and
  on families to 1.6·10⁷; the heavy-smooth family 2^i·3^j is the one real obstacle seen.
- **Partial theorems (in writing):** M2, M3, MixGF, C.
- **Elsewhere:** the conjectures page credits two elementary filters by D. Zelenskii: if c³ < b then v < c; and if
  u = v, every prime p > 3 dividing b − 1 divides a + c, or n ≡ −1 (mod p).
- **How checked, in short:** count to a bound; contributed written proofs, checked twice or three times (the explicit
  bounds and the cofactors 4, 7, 8; the pieces from 10¹⁶ and 10¹⁴, C12.47–C12.51, twice, with the logic of each synthesis
  (C12.53) by two and C12.45 three times; Lean statements of the walls, C12.52, audited once; 10^72,000 and the rows 2^e, 3^e, 4·3^j checked three times; the rows 9·2^i and 3·2^i twice,
  the finite table of 9·2^i a third time); Lean (prime b − 1, b ≥ 2²⁴; every b ≥ 10^5,592,406 + 1), audited; written proofs,
  checked three times (9·prime, 3·prime, the middle theorem, Theorem E), twice (M, M2, M3, MixGF, Theorem C, Theorem P
  with an exact computation, Theorem U) or once (the others).
- **Beyond conjecture 12:** two contributed theorems on the number of runs of a nice number (bounded runs, run growth),
  made explicit; see the contributed results at the end of this file.
- **Read:** [`C12/`](C12/), [`F12C/`](F12C/), [`F12B/`](F12B/), [`F12/`](F12/), [`PUSH24/XII2/`](PUSH24/XII2/),
  [`PUSH24/XII5/`](PUSH24/XII5/), [`PUSH24/XII6/`](PUSH24/XII6/), [`REVERIFY/c12-second/`](REVERIFY/c12-second/),
  [`PUSH24/XII7/`](PUSH24/XII7/), [`PUSH24/XII8/`](PUSH24/XII8/), [`PUSH24/XII9/`](PUSH24/XII9/), [`PUSH24/XII10/`](PUSH24/XII10/),
  [`PUSH24/XII12/`](PUSH24/XII12/), [`PUSH24/XII13/`](PUSH24/XII13/), [`PUSH24/XII14/`](PUSH24/XII14/), [`PUSH24/XII15/`](PUSH24/XII15/), [`PUSH24/XII16/`](PUSH24/XII16/);
  contributed: [`contrib/lumen/c12-effective/`](contrib/lumen/c12-effective/), [`contrib/lumen/c12-continuity/`](contrib/lumen/c12-continuity/),
  [`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib/lumen/c12-bridge/`](contrib/lumen/c12-bridge/),
  [`contrib/lumen/cofactor-seven/`](contrib/lumen/cofactor-seven/), [`contrib/lumen/cofactor-four/`](contrib/lumen/cofactor-four/),
  [`contrib/lumen/cofactor-eight/`](contrib/lumen/cofactor-eight/), [`contrib/lumen/eight-24/`](contrib/lumen/eight-24/),
  [`contrib/lumen/four-bridge/`](contrib/lumen/four-bridge/), [`contrib/lumen/seven-bridge/`](contrib/lumen/seven-bridge/),
  [`contrib/lumen/eight-bridge/`](contrib/lumen/eight-bridge/), [`contrib/lumen/smooth-ends/`](contrib/lumen/smooth-ends/),
  [`contrib/lumen/ternary-ends/`](contrib/lumen/ternary-ends/), [`contrib/lumen/mixed-ends/`](contrib/lumen/mixed-ends/),
  [`contrib/lumen/mixed-bridge/`](contrib/lumen/mixed-bridge/), [`contrib/lumen/nine-dyadic/`](contrib/lumen/nine-dyadic/),
  [`contrib/lumen/nine-bridge/`](contrib/lumen/nine-bridge/), [`contrib/lumen/three-dyadic/`](contrib/lumen/three-dyadic/), [`contrib/lumen/smooth-interior/`](contrib/lumen/smooth-interior/), [`contrib/lumen/smooth-bridge/`](contrib/lumen/smooth-bridge/), [`contrib/lumen/four-sixteenth/`](contrib/lumen/four-sixteenth/),
  [`contrib/lumen/heavy-nine/`](contrib/lumen/heavy-nine/), [`contrib/lumen/heavy-seven/`](contrib/lumen/heavy-seven/),
  [`contrib/lumen/unit-cutoff/`](contrib/lumen/unit-cutoff/), [`contrib/lumen/joint-cutoff/`](contrib/lumen/joint-cutoff/),
  [`contrib/lumen/two-pair/`](contrib/lumen/two-pair/),
  [`contrib/lumen/divisor-ranks/`](contrib/lumen/divisor-ranks/), [`contrib/lumen/nine-translates/`](contrib/lumen/nine-translates/),
  [`contrib/lumen/six-classes/`](contrib/lumen/six-classes/), [`contrib/lumen/seven-dyadic/`](contrib/lumen/seven-dyadic/),
  [`contrib/lumen/unit-arcs/`](contrib/lumen/unit-arcs/), [`contrib/lumen/short-direction/`](contrib/lumen/short-direction/),
  [`contrib/lumen/two-lifts/`](contrib/lumen/two-lifts/), [`contrib/lumen/spaced-lifts/`](contrib/lumen/spaced-lifts/),
  [`contrib/lumen/unit-list/`](contrib/lumen/unit-list/), [`contrib/lumen/unit-residuals/`](contrib/lumen/unit-residuals/),
  [`contrib/lumen/nonunit-box/`](contrib/lumen/nonunit-box/),
  [`contrib/lumen/phase-box/`](contrib/lumen/phase-box/), [`contrib/lumen/box-descent/`](contrib/lumen/box-descent/),
  [`contrib/lumen/progression-grid/`](contrib/lumen/progression-grid/),
  [`contrib/lumen/three-residuals/`](contrib/lumen/three-residuals/), [`contrib/lumen/prime-residuals/`](contrib/lumen/prime-residuals/), [`contrib/lumen/o8/`](contrib/lumen/o8/),
  [`F12S/`](F12S/); checks: [`contrib-checks/pr4/`](contrib-checks/pr4/),
  [`contrib-checks/pr12/`](contrib-checks/pr12/), [`contrib-checks/pr24/`](contrib-checks/pr24/), and `contrib-checks/pr32/`
  to `contrib-checks/pr130/`.

## Side results

Out of the proof of conjecture 10 came a chain of theorems on digits of polynomial values. All are written proofs unless marked; the last two rows are measurements.

| result | statement in one line | where |
|---|---|---|
| **Digit sum of P(n), every degree, every large base** (written proof **and Lean**) | For P ∈ ℤ[X] of degree d ≥ 2 with positive leading coefficient ℓ ≤ q^a′ (a′ ≤ log₂ q) and P(n) ≥ 0 for every n ≥ 0, and every integer base q ≥ B₀(d) (e^151.4, e^946.2, e^5650.7 for d = 2, 3, 4): #{n < m : s_q(P(n)) = k} = m·R_P(k)·U_w(k)·(1 + o(1)) for k in a central window, with explicit error terms; R_P counts residues mod q − 1, U_w is the law of a sum of w uniform digits. This is a local limit theorem of the kind asked for in Problem 2 of Drmota, Mauduit and Rivat (2011) for degree ≥ 3, in large bases only. One self-contained document (Theorems A, B, C; 15,400 words), and a Lean proof (2026-12-11) of the theorems exactly as stated there; lower thresholds in Lean: see below | [`C10U/PROOF.md`](C10U/PROOF.md), [`LEANC/digitsum-exact/`](LEANC/digitsum-exact/) |
| **Theorem A in Lean** | The inverse theorem the proof rests on: if \|Σ_{m<M} e(P(m))\| ≥ δM then some 1 ≤ Q ≤ 2^(a_d)δ^(−e_d) has ‖Qγ_d‖ ≤ 2^(c_d)δ^(−f_d)M^(−d), with every exponent explicit. Known in shape without explicit exponents (Tao 2010, Green–Tao 2012). **Lean** | [`LEANC/weyl-top/`](LEANC/weyl-top/) |
| Theorem C in Lean with crude constants | A Lean proof of the digit-sum local limit theorem for every integer polynomial of degree d ≥ 2 and every base b ≥ 2^220, 2^1380, 2^8284 (d = 2, 3, 4), in a narrower window (\|s − w(b − 1)/2\| ≤ b√w/10) and with larger constants than the written Theorem C: relative error at most 4·10⁵·D/√w, tending to 0 in a fixed base. **Lean** (rebuilt and statement-audited by an agent that did not write it: `AUDIT.md` there) | [`LEANC/digitsum-crude/`](LEANC/digitsum-crude/) |
| Theorems B and C in Lean as written | Theorems B and C with the written window, constants and thresholds, the explicit local limit theorem for sums of uniform digits (Lemma 8.1), the numbers of §11, and two corollaries that state the result in one line each (for fixed b ≥ B₀(d), P and C: the count is m·R_P(s)·U_w(s)·(1 + o(1)), also with the Gaussian density). **Lean** (rebuilt from the sources and audited by an agent that did not write it: equivalent to the written statements clause by clause, parameters symbol by symbol, every number recomputed; `AUDIT.md` there) | [`LEANC/digitsum-exact/`](LEANC/digitsum-exact/) |
| Lower thresholds for the digit-sum theorem in Lean | **The local limit theorem in its ε-form (and its Gaussian form) for every base b ≥ 2^28 (d = 2), 2^166 (d = 3), 2^848 (d = 4) and every P ∈ ℤ[X] of degree d with positive leading coefficient and P ≥ 0 on ℕ, with the thresholds discharged inside Lean** (no parity, primality or monic condition; against B₀(d) ≈ 2^219, 2^1366, 2^8153 before). These are the least powers of two stage 3 reaches at any k (2^27, 2^165, 2^847 fail for every k: the audit's exact argument); the proof uses k = 40, 332, 1272 (the least k that work at these bases are 40, 328, 1091), with a constant D of 13399, 488655, 6339607 at the proof's k, so the theorem takes hold for much larger m than the k = 4 version, which holds from 2^40, 2^237, 2^1190 with D = 1119, 4383, 17055. Behind it: the explicit form of Theorem C (range conditions W ≤ w and (C + 1)D/√w ≤ 10⁻³, error 25(C + 1)D/√w + 0.45·w^(−1/3)) for every base with (ln b + 4)^(k·g) ≤ b^(k−1) for an integer k ≥ 2, plus a separate 2-power hypothesis on b. At k = 4 the least ln b is 27.64, 163.96, 824.24 for d = 2, 3, 4 (against 151.38, 946.23, 5650.73), through a sharper top-coefficient inverse theorem and dyadic arcs; the infimum over k (not attained) is 18.75, 114.62, 587.15; the case w ≥ b holds under an extra explicit condition on b. D grows with k. **Lean** (independent paper check of the new arguments; rebuilt and audited twice, `AUDIT.md` and `AUDIT-HEADLINE.md` there) | [`PUSH24/T/digitsum-low/`](PUSH24/T/digitsum-low/), [`PUSH24/T/CHECK.md`](PUSH24/T/CHECK.md) |
| Exact balance among 2ʲ blocks | Conjecture 10 extended from two halves of the alphabet to 2ʲ blocks, with the multinomial probability, for j up to about k/2328 (written proof). **In Lean**, a different form: m blocks for any m ≥ 2 with m ∣ b and (m(⌊log₂ b⌋ + 5))^447 ≤ b (j up to about k/447 for b = 2ᵏ), two-sided over the roots of the congruence (b − 1) ∣ n² + n³ in an interval, digits zero-padded; through A_b a lower bound only, for b even with b mod 5 ≠ 1 | [`C10J/PROOF.md`](C10J/PROOF.md), [`PUSH24/L/ladder/`](PUSH24/L/ladder/) |
| Digit sum of n² and n³ together | P(digit sum = b(b − 1)/2) = √(6/(πb))·(1 + O(1/b)) on the roots of the right residue class, b = 2ᵏ, k ≥ 36369: the exact share of roots meeting a necessary condition for niceness | [`C10S/PROOF.md`](C10S/PROOF.md) |
| Digit sum of cubes, growing and fixed base | The first row's statement for P = X³ alone, in a growing and in a fixed base (contained in the first row) | [`C10S3/`](C10S3/), [`C10D/`](C10D/) |
| The uniform-digit model for the middle digits, as theorems | For b ≥ 2^100: joint equidistribution of up to j middle digits of n² and n³ (explicit positions, digits read zero-padded) for every low part outside an explicit exceptional set of residues mod b^λ, relative error 2/b^ρ; the law of large numbers for the number D(n) of distinct digits over the conjectures' I_b (b mod 5 ≠ 1): \|D(n) − (1 − 1/e)b\| ≤ t√b + 4000(⌊log₂ b⌋ + 1)² for all but a proportion 3/t²; uniformity conditional on the top block and the low digits. **Lean** (paper proof first, written proof, checked once; rebuilt and audited, `AUDIT.md` there). On top of it, the **central limit theorem** for D(n) over I_b: sup_x \|P(D(n) ≤ μ_b + xσ_b) − Φ(x)\| ≤ 180·(ln b)^(2/3)·b^(−1/6) for every b ≥ 2^100 with b mod 5 ≠ 1 (μ_b, σ_b² the occupancy mean and variance), and convergence of every fixed moment: written proof, checked twice, not in Lean; the rate improved to 100·(ln b)^(3/4)·b^(−1/4) by a contributed proof (checked twice) | [`PUSH24/E/edge/`](PUSH24/E/edge/), [`PUSH24/E/PROOF.md`](PUSH24/E/PROOF.md), [`PUSH24/E/CHECK.md`](PUSH24/E/CHECK.md), [`PUSH24/CLT/PROOF.md`](PUSH24/CLT/PROOF.md), [`contrib/lumen/clt-rate/`](contrib/lumen/clt-rate/) |
| An edge model for near-miss counts | Exact joint law of the low three and leading three digits, the rest uniform, times the digit-sum class: predicts level counts for (n, n²) to 0.2–0.6 % where fair labels alone are 15 % off | [`C8/model/`](C8/model/) |
| Near-nice numbers are not rarer than the model | A 12 % deficit of two-missing near misses at bases 12–50 did not reproduce in a blind held-out test (1,012 against 1,004.9; 2,074 against 2,133.8) | [`EXPERIMENTS.md`](EXPERIMENTS.md) (REP.0–REP.2) |

## What did not work

[`DEAD-ENDS.md`](DEAD-ENDS.md) lists the non-trivial attempts that failed or were closed, each with the reason and
a pointer to the record: methods below exhaustive search (conjectures 2 and 4), constructions of nice or nearly
nice roots (conjecture 6, constructive form), a two-lemma proof of conjecture 12, and smaller items.

## Open leads

What is open, what is being worked on here and what is wanted from an outside contributor is listed in
[`OPEN.md`](OPEN.md), with a pointer per item. How to contribute (pull requests go under `contrib/` only), the
standards used here and how to build the Lean packages: [`CONTRIBUTING.md`](CONTRIBUTING.md).

## Layout

| path | content |
|---|---|
| [`FINDINGS.md`](FINDINGS.md) | every result in full: statement, idea of the proof, what it does and does not give, how it was checked |
| [`DEAD-ENDS.md`](DEAD-ENDS.md) | what was tried and did not work |
| [`EXPERIMENTS.md`](EXPERIMENTS.md) | the laboratory record of each experiment (commands, numbers, verdicts), newest first |
| [`OPEN.md`](OPEN.md) | open items: in progress here, open and unclaimed, wanted because independent; how to claim |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | where contributions go, what they contain, the standards used here, building the Lean packages |
| `contrib/` | contributions by others, added by pull request; never overwritten by the generator |
| `C1/` | conjecture 1: the base-32 count (counter, frozen prediction, rules) |
| `C6/`, `C6C/` | conjecture 6: the existence proof with its checks; the probe of explicit families for the constructive form |
| `VIC2/` | conjecture 6, constructive form: the second probe (aligned parabolas at Mersenne-prime 2ᵏ − 1; transplants to composite 2ᵏ − 1), `SKETCH.md` with the rule fixed in advance, `NOTES.md`, scripts and outputs (`eventeo/`: runs made on a second machine) |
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
| `C6A/`, `C6M/` | conjecture 6, constructive form: the block-reset theorem (every k ≥ 27) and the Mersenne-prime theorem, each with its checks |
| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6K2/`, `F6R/`, `F6P/`, `F6FULL/` | conjecture 6 in Lean: the explicit root for k ≥ 36 (`conj6a`) and from k = 29 (`conj6x`, with its design `F6X/BLUEPRINT-F6X.md`), kernel-checked witnesses (`conj6w`; `conj6w2` for k = 11, 14, 15; `conj6k` for k = 17, 18, 19; `F6K2/conj6k2` for k = 21, 22, 23, 25, and its extensions `F6K2/conj6k2-26` for k = 26 and `F6K2/conj6k2-27` for k = 27), each with `AUDIT.md`; the pinned RAM statement restricted to k ≥ 36 (`F6R/conj6r`, with `AUDIT.md`), its design (`F6R/BLUEPRINT-F6R.md`) and the assessment before it (`F6R/ASSESSMENT.md`; its scratch package `F6R/lean` is unfinished); the pinned statement reduced to roots below 29 (`F6P/conj6p`, conditional, with `AUDIT.md`); the pinned `conj6constructive` itself (`F6FULL/conj6full`, with `AUDIT.md` and `conj6full-audit/`) |
| `F12/`, `F12B/`, `F12C/` | conjecture 12 in Lean: prime b − 1 with b ≥ 2²⁴ (`conj12p`), every b ≥ 10^(10⁹) + 1 (`conj12b`) and every b ≥ 10^5,592,406 + 1 (`conj12c`), each with `AUDIT.md` |
| `PUSH24/XII8/` … `PUSH24/XII14/` | conjecture 12: the middle theorem, the 9·prime and 3·prime families, the per-base cover check, Theorem U (every cofactor d ≥ 11); proofs, checks and computations |
| `contrib-checks/` | the checks made here of each contribution, one directory per pull request |
| `F5/` | conjecture 5 in Lean: the design `BLUEPRINT-F5.md` (with its notes, check script and output), the errata `ERRATA.md` (three statements of the design false as restated, repaired), and the Lean 4 package `conj5/` (`Conj5.conj5_holds : Niceness.conj5`: **done and audited**, `F5/conj5/AUDIT.md`); its successors from 216 (`F5B/conj5b/`) and from 20 (`F5C/conj5c/`), each with `AUDIT.md` |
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

- **Lean:** twenty-eight packages (`LEAN7/pkg`, `LEAN610/conj10`, `LEAN610/conj6`, `LEANC/weyl-top`, `LEANC/digitsum-crude`,
  `LEANC/digitsum-exact`, `PUSH24/L/ladder`, `PUSH24/T/digitsum-low`, `PUSH24/E/edge`, `PUSH24/V/knice`, `F5/conj5`,
  `F5B/conj5b`, `F5C/conj5c`, `F6A/conj6a`, `F6X/conj6x`, `F6R/conj6r`, `F6P/conj6p`, `F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`, `F6K2/conj6k2`, `F6K2/conj6k2-26` and `F6K2/conj6k2-27` (extensions of `F6K2/conj6k2`), `F6FULL/conj6full`, `F12/conj12p`, `F12B/conj12b`, `F12C/conj12c`, `F12S/conj12s`); their requirements, the symlinks that resolve their `../`
  paths, and each package's needs are in [`CONTRIBUTING.md`](CONTRIBUTING.md). Then `lake exe cache get && lake build`
  (`F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`, `F6K2/conj6k2`, `F6K2/conj6k2-26`, `F6K2/conj6k2-27`, `F6FULL/conj6full`: their `build.sh`; `F12S/conj12s`: its `build-all.sh` on resolved packages listed in `leanpath.txt`, then `CheckAll.lean`; it derives conjecture 12 from 20 named hypotheses and is not a Lean proof of conjecture 12) and `lake env lean Check.lean` for the axioms (in `PUSH24/T/digitsum-low/` it includes
  the corollary `digit_sum_local_limit_pow2`).
- **Proof checks:** `python3 check.py` in a proof directory (Python 3, standard library only).
- **Counts:** each counter is a single C file with its build line in the directory's README or run script; the
  hit lists and per-piece logs are in `runs/`.

## Credit and licence

The conjectures are Dan Stoyell's; conjectures 7 and 11 were proved by another contributor to his repository
before or at the same time as the work here (see the conjectures page for the record). The nice-number search and
its odds model are the [wasabipesto/nice](https://github.com/wasabipesto/nice) project's. Corrections are welcome
as issues on this repository. MIT licence (`LICENSE`).

Contributed results: conjecture 12, no nice two-run root in any base with b − 1 ≥ 10^(10⁹)
(`contrib/lumen/c12-effective/`, checked twice here), lowered to 10^8,000,000 with an explicit deficit
(`contrib/lumen/c12-density/`, checked three times here); conjecture 12, a positive deficit in every sufficiently large
base, without explicit constants (`contrib/lumen/c12-continuity/`, checked twice here); conjecture 6, constructive form, witnesses at k = 18, 21, 22, 23, 25, 26
(`contrib/lumen/c6-witnesses/`, verified here) and at k = 9, 10 (`contrib/lumen/c6-perturb/`, verified here); beyond the
conjectures, two theorems on the number of runs of a nice number (`contrib/lumen/bounded-runs/`,
`contrib/lumen/run-growth/`, each checked three times here), made explicit (`contrib/lumen/run-deficit/`, checked twice here); conjecture 5 in writing for every base b ≥ 20 (`contrib/lumen/c5-interior/`) and every b ≥ 2 (`contrib/lumen/c5-small/`), checked
twice and three times here; conjecture 12, no nice two-run root for b − 1 ≥ 10^72,000 (`contrib/lumen/c12-bridge/`, checked three times here); conjecture 6, larger existence constants for all large bases (`contrib/lumen/long-prefix/`,
`contrib/lumen/middle-alphabet/`, checked twice here), the latter with a partial result towards conjecture 3; the distinct-digit central limit theorem with rate
(ln b)^(3/4)·b^(−1/4) (`contrib/lumen/clt-rate/`, checked twice here); conjecture 12 for b − 1 = 7·prime, 4·prime and 8·prime above explicit thresholds (`contrib/lumen/cofactor-seven/`, `contrib/lumen/cofactor-four/`, `contrib/lumen/cofactor-eight/`, each checked twice here) and an end bound for one class of base 8·prime + 1 (`contrib/lumen/eight-24/`, checked twice here), the thresholds for 4·prime and 7·prime lowered to the boundary of the exact run (`contrib/lumen/four-bridge/`, `contrib/lumen/seven-bridge/`, each checked twice here), and that for 8·prime to 2,000,000 (`contrib/lumen/eight-bridge/`, checked twice here); conjecture 12 for b − 1 = 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (`contrib/lumen/ternary-ends/`, `contrib/lumen/mixed-ends/`, each checked three times here); conjecture 12 for b − 1 = 2^e, e ≥ 24 (`contrib/lumen/smooth-ends/`, checked three times here); conjecture 12 for b − 1 = 4·3^j, j ≥ 14 (`contrib/lumen/mixed-bridge/`, checked twice here), and for b − 1 = 9·2^i, i ≥ 21 (`contrib/lumen/nine-dyadic/`, checked twice and its finite table a third time, and `contrib/lumen/nine-bridge/`, checked twice here); conjecture 12 for b − 1 = 3·2^i, i ≥ 23 (`contrib/lumen/three-dyadic/`, checked twice here); conjecture 12 for the whole family b − 1 = 2^i·3^j with i, j ≥ 3 above 1.6·10⁷ (`contrib/lumen/smooth-interior/` from 10¹⁶, checked twice here; `contrib/lumen/smooth-bridge/` below it, checked twice here with the computation re-run); conjecture 12 from 10¹⁶ and 10¹⁴: the class (4; 2; 16) (`contrib/lumen/four-sixteenth/`), g = 9 at heavy-smooth m (`contrib/lumen/heavy-nine/`), 7·2^i (`contrib/lumen/heavy-seven/`), unit digits from 10¹⁶ (`contrib/lumen/unit-cutoff/`) and from 10¹⁴ with the eleven classes (`contrib/lumen/joint-cutoff/`), each checked twice here, and with them no nice two-run number for b − 1 ≥ 10¹⁴ (C12.53); the walls of XII16 in Lean (`contrib/lumen/two-pair/`, statements audited by one referee).; conjecture 12 from 9·10¹² (`contrib/lumen/divisor-ranks/`, checked twice here, with the synthesis C12.55); class-conditional bounds for g = 9 (`contrib/lumen/nine-translates/`) and for g = 3, 4, 7, 8 (`contrib/lumen/six-classes/`), each checked twice here (they classify no digit and by themselves close no base); the 22 bases 7·2^i, 22 ≤ i ≤ 43 (`contrib/lumen/seven-dyadic/`, checked twice here with the computation re-run).; conjecture 12 from 10⁹: units ±1 + a·m/h (`contrib/lumen/unit-arcs/`), the classification from 4·10¹⁰ (`contrib/lumen/short-direction/`), unit digits from 10⁹ (`contrib/lumen/two-lifts/`) and non-unit digits from 10⁹ with the synthesis C12.63 (`contrib/lumen/spaced-lifts/`), each checked twice here.; conjecture 12, unit digits from 16,000,000 (`contrib/lumen/unit-list/` and `contrib/lumen/unit-residuals/`, each checked twice here) and the non-unit box from 16,000,000 (`contrib/lumen/nonunit-box/`, checked twice here, a partial result).; conjecture 12, the non-unit half from 16,000,000: the relation with Q ≤ 64, |τ|/g ≤ 300 (`contrib/lumen/phase-box/`), the table of 175 triples (`contrib/lumen/box-descent/`) and the eleven classes plus three residual triples below 10⁹ (`contrib/lumen/progression-grid/`), each checked twice here.; conjecture 12, the three residual triples (`contrib/lumen/three-residuals/`, with the synthesis C12.72) and their prime shapes (`contrib/lumen/prime-residuals/`), each checked twice here: with them conjecture 12 is settled (C12.72).; (O8) for b − 1 = 8P, every P ≥ P₀(8) (`contrib/lumen/o8/`); conjecture 3, the separation requirement alone (`contrib/lumen/full-separation/`; conjecture 3 is open); conjecture 10, the interval law in every large base (`contrib/lumen/interval-law/`) and the written cutoff 353 (`contrib/lumen/half-353/`), each checked twice here.; conjecture 10: §2 of the cutoff 353 in Lean (`contrib/lumen/quadratic-inverse/`), the written cutoff 125 (`contrib/lumen/cubic-cutoff/`) and explicit thresholds, conditional (`contrib/lumen/explicit-intervals/`), each checked twice here.; conjecture 12 in Lean: XII15 §3 Lemma C (`contrib/lumen/fejer-all/`), §4 Lemma D and Corollary D (`contrib/lumen/off-line/`), §2 Lemmas A, B and Corollary A (`contrib/lumen/square-address/`) and C12.65 (a) in a stronger form (`contrib/lumen/finite-square/`); conjecture 10, the central limit theorem conditional on balanced histograms (`contrib/lumen/balanced-clt/`); each checked twice here.; conjecture 12: the class (4; 2; 16) at moduli with an odd divisor 7 ≤ t ≤ 3000 of m/2 (`contrib/lumen/cube-pair/`; no effect on the Lean package), and in Lean, from six recorded results taken as hypotheses, the rows 2^e, e ≥ 24 (`contrib/lumen/dyadic-row/`) and 7·2^i, 22 ≤ i ≤ 43 (`contrib/lumen/seven-row/`); each checked twice here.; conjecture 12 in Lean from six recorded results, the mixed rows 2^i·3^j left in the package (`contrib/lumen/mixed-list/`) and 4·3^j, j ≥ 14 (`contrib/lumen/four-three/`), a narrower hypothesis for C12.65 (b) (`contrib/lumen/unit-pairs/`) and a partial compression of its certificate (`contrib/lumen/shift-progressions/`); conjecture 2, exact joint counts on progressions (`contrib/lumen/joint-count/`); conjecture 1, pair rigidity (`contrib/lumen/pair-rigidity/`); conjecture 3, a limit of the Fourier route in the uniform model (`contrib/lumen/alphabet-entropy/`); conjecture 4, an Orthogonal Vectors bound for a relative (`contrib/lumen/window-ov/`); each checked twice here.; conjecture 4, a dense-list relative with a shortened window (`contrib/lumen/window-list/`); conjecture 12, the generated Lean files of pull requests 138 and 140 and the key list of 144 (`contrib/lumen/generated-lean/`); the tree bound in Lean for primes and in writing for prime powers and every base (`contrib/lumen/tail-tree/`); each checked twice here. All seventy-eight contributed by Lumen.
