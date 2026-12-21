# Experiments

One section per experiment, newest first. Each records: lead id, date, box (Vast id
and GPU, or host), commit(s) under test, exact commands, raw data path, the table,
and the one-line conclusion. Benchmark claims follow PROPOSAL.md §5: same box,
interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.

## F12S.14 Conjecture 12 in Lean, round INT10: `c12_38`, `c12_46r`, `c12_45r` derived from six other hypotheses and `c12_65b` narrowed to `c12_65o` (`conj12_of_remaining11`, 20 hypotheses, one narrowed); 20 statements proved; 140 files; the tenth audit. This is not a Lean proof of conjecture 12. (2026-12-21 06:01–07:15 UTC; eventeo; `F12S/conj12s/NOTES-INT10.md`, `AUDIT-INT10.md`, `README.md`, `build-all.log`)

- **What it is:** the Lean files of pull requests 138 (`mixed-list`, C12.82), 140 (`four-three`, C12.83) and 142
  (`unit-pairs`, C12.84), copied unmodified into `Lumen/`. `Remaining11` = `Remaining10` without `c12_38`, `c12_46r`,
  `c12_45r`, and with `c12_65b` replaced in place by the weaker `c12_65o : Lumen.UnitPairs.Ordinary` (the field with
  its two enlarged ranges removed): 20 fields, 10 written and 10 others (the designers' grouping). `c12_38`, `c12_46r`
  and `c12_45r` are DERIVED in Lean from the six other hypotheses `c12_64`, `c12_65b` (rebuilt from `c12_65o`),
  `c12_67`, `c12_68`, `c12_69`, `c12_63i`, which remain hypotheses; they are not proved outright.
- **Two generated files are ours:** `F12S/conj12s/Generated/MixedLedger.lean` and `F12S/conj12s/Generated/OddCert.lean`, from the referees' own
  generators (referee A of 138 and of 140), which reproduce them byte for byte; the contributor's generated files are
  not in the repository, and the request to add them stays open. The ledger file takes about 135 s to compile and
  9.4 GiB.
- **Build:** full rebuild from empty, 140 of 140 files, no `sorry`, 54 of 54 axiom lines exactly [propext,
  Classical.choice, Quot.sound] (integrator 06:05:53–06:43:18 UTC; the auditor's own rebuild 06:45:50–07:04:45 UTC).
- **Audit verdict (verbatim):** "**NO DEFECT FOUND** — in the Lean, in the copies, in the two generated files, in the
  build script and wrapper, in the record-level dependency of the six fields, or in `README.md`. Remarks (§10) are not
  defects."
- **Why a missing case cannot pass the generated files (the auditor's words):** for the ledger, "a d that the `if` chain
  misses gets `[]`, and a missing r gets `getD … (0,0,0,0)`, which fails `hit` for an in-range digit, so
  `decide +kernel` fails. A missing base fails `interval_cases`"; "So coverage of every base and every digit is forced by
  Lean, and the generator carries no logical weight." For the certificates: "The statements are universal in t, so a fit
  that holds only at the sample points cannot compile"; "No case can be missing."
- **Circularity:** none in Lean (no derivation cone contains a consumer of the five row types, nor `Remaining*`,
  `Inputs`, `Rows`, `In59`, `smooth_big`); none found in the record, field by field: only C12.63 (ii), its §8, rests on
  C12.45–46 (through C12.55), and that part is not the field `c12_63i`.
- **Remarks (§10, not defects), among them:** trust moves, it does not grow (R4: the old proofs remain a second route;
  `c12_65o` is strictly weaker than `c12_65b`; `Remaining11` adds no hypothesis); a wording slip in the doc comment of
  `c12_65o` (R2); `Lumen.Mixed.c12_46` proves the full old field at all 591 bases while the package keeps `smooth_big`
  for i ≥ 11, m ≥ 10⁹ (R5); C12.63 (ii) must not be used as a hypothesis with these derivations (R7). The README's
  status wording (R1) was brought up to date after the report, at 07:15 UTC.
- **Not covered:** the truth of the 20 hypotheses; a line-by-line reading of the six proofs (about 3,000 lines); the
  mathematics of the contributed Lean beyond its compiling with standard axioms and its statements; the contributed
  generators (not run); the earlier audited files; Mathlib and the kernel (no independent replay in this audit).
- This is not a Lean proof of conjecture 12. Ten audits now.

## CMP.1 A second kernel for our Lean proofs: replay with lean4export and nanoda (a verification log) (2026-12-21 05:24–06:36 UTC; eventeo; `TOOLS/CMP/REPORT.md`, recorded by the director from the replay agent's returned text; helper scripts in `TOOLS/CMP/`; exports on eventeo only)

- **Tools:** lean4export `cd26dd8cde59` and nanoda `7aa17cf6d5ac`, built on eventeo after their sources were read;
  nanoda run with exactly the three axioms permitted.
- **Accepted, each with exactly `propext`, `Classical.choice`, `Quot.sound`:** `F12S.conj12_of_remaining10` (the conjecture
  12 package as it stood before INT10; a derivation from hypotheses, not a Lean proof of conjecture 12); the `LEANC`
  packages, including the two headline corollaries; `conj10`; `conj6` (existence); `conj5` (F5 and F5B); `conj7`;
  `conj12p`, `conj12b`, `conj12c`.
- **Not replayed:** the full `Conj6Full.conj6constructive` (52.6 GB of compiled files); its reduction theorem was replayed
  and accepted.
- **Statements:** on every shared declaration, identical with Dan's pinned file. A negative control (one literal of a
  `decide +kernel` certificate changed) was rejected.
- **Comparator:** `leanprover/comparator` was not built; the toolchain's own `lake comparator` accepted the nine
  conjecture theorems on exports.
- **Trust:** one agent; the harness declined its write of the report, which the director wrote from its returned text.

## C4.1 Conjecture 4, a conditional lower bound for a relative: Orthogonal Vectors reduces to listing pairs that avoid one common forbidden set in the cube window (contributed by Lumen; PROVED for the relative, conditional on the OV conjecture; nothing about conjecture 4 itself) (2026-12-21; pull request 152, `contrib/lumen/window-ov/`; checks `contrib-checks/pr152/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement (for the relative problem, stated precisely by the referees):** the modified problem keeps Dan's lists
  (`JoinInput`), the cube window and A_b, but replaces the pair-dependent forced digits and their distinctness (`Nodup`)
  by avoidance of one common forbidden set S of d digits. For every d ≥ 1 there are b = Θ(d²) and injective maps
  u ↦ x(u), v ↦ y(v) on {0,1}^d giving legal lists with every n in A_b, such that a pair is listed iff ⟨u, v⟩ = 0. So,
  under the Orthogonal Vectors conjecture, the modified problem has no poly(b)·(1 + M^(2−δ) + Z) algorithm for any δ > 0.
- **Referees:** A: "PROVED AS STATED — for the relative problem, once stated precisely, and conditional on OVC"
  (every pair for d = 1 to 6 checked in exact arithmetic against the pinned definitions). B: "PROVED, WITH THE GAPS
  FILLED" (the gaps are in the statement of the modified problem and of the cost model, not in the mathematics; every
  pair for d = 1 to 5 and 200 random pairs at d = 8 reproduced).
- **What it does not say:** every constructed pair fails `JoinPasses` (through the dropped distinctness), so neither an
  algorithm nor a lower bound for conjecture 4 follows; an algorithm for conjecture 4 must use the forced digits or the
  structure of the lists. Stronger (any δ) and closer to conjecture 4 than the recorded Hopcroft relative (δ > 2/3).

## C3.2 Conjecture 3, a limit of the Fourier route in the uniform-word model: few sets are near a set of small Wiener norm (exp(0.2123·b)), and certifying the middle by one of them has probability at most exp(−0.8828·b + o(b)) (contributed by Lumen; PROVED AS STATED by both; nothing about actual roots) (2026-12-21; pull request 150, `contrib/lumen/alphabet-entropy/`; checks `contrib-checks/pr150/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement 1 (code bound, every b ≥ 1):** the sets T ⊆ ℤ/b within b/200 of some S with A(S) = Σ_j |Ŝ(j)| ≤ √b/100
  number at most exp(0.2123·b); with K(b) = o(√b) and r(b) = o(b), exp(o(b)).
- **Statement 2 (uniform-word model):** with b independent uniform letters, b − L exterior and L = ⌊(b + 3)/5⌋ middle, the
  probability that the exterior letters are distinct and some such T contains every middle letter and no exterior letter
  is at most exp(−0.8828·b + o(b)), and exp(−1.095·b + o(b)) for any family of exp(o(b)) sets; both are below the
  exp(−0.85·b) conjecture 3 asks.
- **Referees:** A and B: both statements "PROVED AS STATED" (B: the constant 0.2123 can be lowered to 0.2003, and the
  method gives −0.911 or −0.924 with sharpenings).
- **What it is:** a statement about one method in a model: nothing about actual roots; C3.1 is unchanged; conjecture 3
  stays open.

## C1.2 Conjecture 1, pair rigidity: the label-pair record of the top digits of n² and n³ determines the root (`rigid`, `diameter`, `family`; contributed by Lumen; PROVED AS STATED, in Lean on Dan's definitions) (2026-12-21; pull request 148, `contrib/lumen/pair-rigidity/`; checks `contrib-checks/pr148/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement:** for every base b ≥ 64 with 5 ∤ b, L = ⌊(b + 3)/5⌋, and x, y in I_b (Dan's `I b`): if ⌊dig_i(x²)/2⌋ =
  ⌊dig_i(y²)/2⌋ for every i ≥ L − 2 and ⌊dig_i(x³)/2⌋ = ⌊dig_i(y³)/2⌋ for every i ≥ 2L − 3, then x = y (`rigid`); with both
  cutoffs raised by r, |x − y| < b^r (`diameter`); `family` is `rigid` on A_b for b = 2^k (k ≥ 3, 4 ∤ k), b ≥ 64.
- **Consequence:** no relabelling within label pairs at fixed positions maps a root to another root; in particular no
  level-one root of conjecture 1 becomes a level-zero root that way (A made it a two-line Lean corollary).
- **Referees:** A: "PROVED AS STATED (in Lean; compiled here, standard axioms only)". B: "PROVED AS STATED" (by an
  own, slightly sharper proof). Their strengthenings, in writing, not in Lean: the cutoffs L − 1 and 2L − 2 suffice, and
  raising either by one more fails at many bases (A); it holds for every b with 5 ∤ b in everything checked (every b ≤ 24
  exhaustively) and is proved for every b ≥ 15 by B's argument.
- **What it does not say:** nothing about the counts Q₀ and Q₁ or their ratio, nor about switchings that move letters
  between positions or pairs; conjecture 1 stays open.

## C2.2 Conjecture 2, exact joint counts of a fixed number of digit tests along a progression in H^(1−δ) (contributed by Lumen; written, the short-step lemma in Lean; PROVED, with a narrower statement; does not reopen conjecture 2) (2026-12-21; pull request 146, `contrib/lumen/joint-count/`; checks `contrib-checks/pr146/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement (A's, with the cost model named):** on a deterministic RAM with O(B)-bit words in the logarithmic cost
  model, for every b ≥ 2, a, s ≥ 0, H ≥ 1 and a FIXED list of k tests (e_i, p_i, w_i), 1 ≤ e_i ≤ 3, the exact histogram of
  (⌊n^{e_i}/b^{p_i}⌋ mod b^{w_i})_i over n = a + sj, 0 ≤ j < H, is computed in O_k(Σ_i b^{w_i}·H^(1−δ)·poly(B))
  operations, δ the product over the tests of 1/2, 1/42, 1/4200 (degree 1, 2, 3). For one square and one cube test
  δ = 1/176400, and δ = 1/1008 for s = 1 (an interval); this includes the collision count of a square digit and a cube
  digit. Exact and unconditional. Only the short-step lemma (§2) is in Lean.
- **Referees:** A: "PROVED, WITH A NARROWER STATEMENT" (the statement must name the cost model and say that the saving
  multiplies per test, so it is a fixed power only for a fixed number of tests). B: "PROVED AS STATED", with one sentence
  of NOTES §1 overreaching: a saving "as b grows" exists only when L > 1/δ (L ≥ 176401, or L ≥ 1009 on an interval).
- **Size:** no saving is visible at reachable sizes: H^δ beats even one factor of log H only when H > 10^4175 (interval)
  or H > 10^1161867 (general).
- **For conjecture 2 (C2.1):** it refutes, as literally worded, the assessment's judgment that no exact sublinear
  pair-collision count exists, and meets reopening condition R1 only in that weakest sense. Conjecture 2 is not
  reopened: a decision needs about b simultaneous tests, and with k tests δ ≤ 2^(−k).

## C12.85 Conjecture 12, a partial compression of the ordinary certificate of C12.65 (b) by shift progressions (contributed by Lumen; written and computed, partial; Lean only for the step identities; no field discharged) (2026-12-21; pull request 144, `contrib/lumen/shift-progressions/`; checks `contrib-checks/pr144/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement (B's):** for 16,000,000 ≤ m < 10⁹, a unit digit x, Z ∈ {±1, ±2} with h = m/gcd(m, x − Z) in the ordinary
  caps (|Z| = 1: 10 ≤ h ≤ 100; |Z| = 2: 2 ≤ h ≤ 64) and h ∤ x + Z: if the key (h, |Z|, sA mod h, sB mod h, gcd(e, h))
  passes the covering in both directions, neither end of x is long.
- **Referees:** A: "PROVED, WITH THE GAPS FILLED BELOW, as a partial and conditional result" (no gap changes a constant;
  the accounting reproduced exactly: 57,471 keys, 58,557,904 rows in keys; on 100 random keys A's own implementation
  accepts 78, against the claimed rate 79.0 %). B: the written reduction "PROVED AS STATED"; the computation
  "CONFIRMED IN KIND" by an own exact program, which accepts 45,526 keys against the claimed 45,382.
- **Limits:** the list of accepted keys (`passed.txt`) is not in the repository, so membership was not checked key by
  key; about 12,000 keys (12,089 claimed) fail and stay with the original certificate. Lean proves only the step
  identities and two integer arc lemmas. No field of the package is discharged. This is not a Lean proof of conjecture 12.

## C12.84 Conjecture 12, units with cube-root congruences have no long end for 65 ≤ H ≤ 231 (|Z| = 1) or 65 ≤ H ≤ 159 (|Z| = 2) (`Lumen.UnitPairs.wide`, `no_long`; contributed by Lumen; PROVED IN LEAN AS STATED); the field `c12_65b` follows from the narrower `Ordinary` (2026-12-21; pull request 142, `contrib/lumen/unit-pairs/`; checks `contrib-checks/pr142/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement:** for every m ≥ 16,000,000, 1 ≤ x < m with gcd(x, m) = 1, Z ∈ {±1, ±2} with m | x³ − Z³ and
  H = m/gcd(m, x − Z): if 65 ≤ H ≤ 231 (|Z| = 1) or 65 ≤ H ≤ 159 (|Z| = 2), neither end of x in base m + 1 is long. No
  upper bound on m; no use of C12.62, C12.64 or any field of the package. In Lean: `Ordinary → Remaining10.c12_65b`,
  where `Ordinary` is the field with its two cube-congruence disjuncts deleted and nothing else changed (so the
  coverage of C12.65 (b) by the two parts is checked in Lean).
- **Referees:** A: "PROVED AS STATED (in Lean)" (compiled against the full package unmodified, standard axioms; the
  derived type is syntactically the field's). B: "PROVED AS STATED" (as mathematics; 2.69 million ends on real moduli
  and 230,400 with random X: the four-pair lemma never failed).
- **Use:** integrated into the Lean package and audited in round INT10 (F12S.14; `Remaining11`, 20 hypotheses). This is not a Lean proof of conjecture 12.

## C12.83 Conjecture 12, the row b − 1 = 4·3^j, j ≥ 14, in Lean from six recorded results (`Lumen.FourThree.c12_38`; contributed by Lumen; PROVED IN LEAN, given the six; one qualification) (2026-12-21; pull request 140, `contrib/lumen/four-three/`; checks `contrib-checks/pr140/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement:** for every j ≥ 14 and m = 4·3^j, no digit of base m + 1 has an end ≥ ⌈m/10⌉, so base 4·3^j + 1 has no
  nice two-run number, provided C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹) hold as typed in the package. Exactly the type of the field `c12_38`; standard
  axioms; its cone contains no `c12_38` other than itself, no conclusion of pull request 138, no `c12_70_holds`, no
  `smooth_big`.
- **Referees:** A: "PROVED AS STATED (in Lean, assuming the six field types), with one qualification on what was
  compiled". B: "PROVED, WITH THE GAP FILLED": the reduction to 24 digits is complete; no long end among all 19,131,875
  digits at j = 14; the 24 listed digits short at j = 14 to 19 exactly and by certified repeats up to j = 300.
- **Qualification:** the generated `OddCert.lean` (made by the contributed `odd.py`, which referees do not run) is not in
  the pull request. Both referees filled it independently: A compiled the contribution on top of an `OddCert.lean` from
  its own generator; B proved twelve own certificates for every j ≥ 14 by exact polynomial inequalities. The contributor's
  own file was not compiled; the contributor was asked to add the generated files.
- **Use:** integrated into the Lean package and audited in round INT10 (F12S.14; `Remaining11`, 20 hypotheses). This is not a Lean proof of conjecture 12.

## C12.82 Conjecture 12, the mixed rows 2^i·3^j left in the package: `c12_46r`, `c12_45r` (and `c12_46`) in Lean from six recorded results (`Lumen.Mixed`; contributed by Lumen; PROVED IN LEAN, given the six; one qualification) (2026-12-21; pull request 138, `contrib/lumen/mixed-list/`; checks `contrib-checks/pr138/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)

- **Statement:** provided C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹) hold as typed in the package: no nice two-run number at the 591 bases m = 2^i·3^j,
  i, j ≥ 3, 16,000,000 < m < 10¹⁶ (`c12_46`; the narrowed field `c12_46r` adds a hypothesis that the proof does not use),
  and for 3 ≤ i ≤ 10, j ≥ 3, m ≥ 10¹⁶ (`c12_45r`). Exactly the types of the two narrowed fields; cone clean.
- **Referees:** A: "PROVED AS STATED (in Lean, given the six field types)", with one qualification. B: "PROVED AS STATED
  (conditional on the six fields), as far as B can judge without compiling": the reduction is complete, and B's own exact
  digits give a certified repeat at both ends for every candidate digit at all 591 bases and in a sample of the upper row.
- **Qualification:** the finite part imports a generated `MixedLedger.lean` that is not in the pull request (made by the
  contributed `generate.py`, which referees do not run). A compiled the ten contributed files unmodified on top of a
  ledger from its own certificate finder, every certificate checked by `decide +kernel`; the contributor's ledger was not
  compiled; the contributor was asked to add the generated files.
- **Against the record:** C12.45 and C12.46 state more (digit-level end bounds); this gives the no-nice conclusions only.
- **Use:** integrated into the Lean package and audited in round INT10 (F12S.14; `Remaining11`, 20 hypotheses). This is not a Lean proof of conjecture 12.

## C12.81 Conjecture 12, PREPARATION of a second run of the exact computation 1,000,001 ≤ b ≤ 16,000,000 (b mod 5 ≠ 1) with an independent program: program `c12x.c` version 4 reviewed and a cluster package built and tested; NOT RUN (2026-12-20 14:53–21:40 UTC; the M4 and eventeo; `PUSH24/XII6/run2/`: `DESIGN.md`, `IMPLEMENTATION.md`, `REVIEW.md`, `REVIEW-V2.md`, `REVIEW-V3.md` (with "Version 4"), `PUSH24/XII6/run2/anvil2/README.md`, `PUSH24/XII6/run2/anvil2/NOTES.md`)

- **Status: prepared; NOT RUN.** Nothing was submitted to the cluster; whether it runs is the user's decision. Nothing about
  conjecture 12 changes: below 16,000,000 the record still rests on the one run of C12.44.
- **Why:** everything below 16,000,000 rests on one run of one program (`bridge.c`, C12.44). The design's finding about that
  run: `bridge.c` uses no classification theorem (Theorem L is not used); the completeness of its sieve rests on the
  correctness of the digit closed forms and of the inversion, and on the pigeonhole step max(K(a), J(c)) ≥ ⌈L/2⌉.
- **The program:** `c12x.c` version 4, sha256 `c8bb3af4e0a403f7b5dbbc15ae545b6a499a452e64b4f10a9c4012be14f22326`: the
  independent implementation of 2026-12-15 (`REVERIFY/c12-second/`) lifted to 128 bits, with a linear-time sieve and a
  linear-time exact word check through the repunit identity n = c·R_v + a·b^v·R_u. No line of code in common with
  `bridge.c` or its package. **Caveat (the design's own):** the sieve was written by an author who had read `bridge.c`,
  so it is independent in code, not in authorship; every digit's closed forms are checked against definitional digits
  at run time.
- **Review** (one reviewer who had not read the first program), over four versions:

  | version | change | reviewer's verdict |
  |---|---|---|
  | v1 | — | fit to run after one change: the word check was quadratic (about 26 h per word near the top on the M4; the packager found it independently, about 56 h on eventeo) |
  | v2 | linear word check | fit to run as it is |
  | v3 | every word's digit strings checked modulo 2⁶¹ − 1 and 2⁶¹ − 31 | fit to run; no defect |
  | v4 | every digit < b | fit to run |

  The reviewer proved every step of the chain from the definition (every discard rule and closed form), checked the
  integer ranges at b ≤ 16,000,000, ran fault injection (mutants), and wrote an own brute force: every two-run word in
  bases 2 to 300 (611,953,325 words; the only nice one is 69 in base 10), and exact ends and survivor sets at every base
  101 to 10,000 and ten larger bases (0 mismatching bases).
- **Certified at run time for each word that reaches the word check (the reviewer's words):** "The two strings consist of
  digits in [0, b)"; their lengths are ≤ 2L and ≤ 3L with non-zero top digits; they agree with n² and n³ modulo
  p₁p₂ ≈ 2¹²², "unless a wrong value agrees with the true one modulo both primes", "a coincidence of probability about
  2⁻¹²² per word". **Not certified at run time:** "that the word is the intended one (enumeration, L, the cuts); that
  discarded digits and words were rightly discarded (the sieve, LOW/HIGH/AM); the verdict logic itself". These rest on
  the proofs, the closed-form self-checks and the tests.
- **Agreement with the first run:** at 320 word-bearing bases, 213 words in both runs with the same verdict, 163 first-run
  words excluded by this program's length rule (confirmed by exact lengths), none only in the new program; 309 further
  bases compared line by line by `compare12.py`: the runs agree. ASan and UBSan builds: no report.
- **The package** `PUSH24/XII6/run2/anvil2/` (package version 2; tarball sha256
  `9b459be3dc2744c4fbb1eb0b5366b55ba624ddebbed2a2da7899ad3b8b7f0451`; 21,000 blocks with its own block rule and merge;
  `compare12.py` for the base-by-base comparison with the first run; the allocation is a placeholder):

  | tested | how |
  |---|---|
  | with program v4 | end to end in a Rocky Linux 8 container with Python 3.6 (setup, checksums, audit, reduced calibration, a miniature run with killed workers, a time limit and the merge); sanitizers on eventeo |
  | only with earlier program versions | the seven refusal paths and the halt on a failing block; the gcc 8.5 build; `compare12.py` on its 309 bases |
  | not testable from here | the scheduler, the cluster's filesystem, compiler and Python, 128 workers at once, a full production block |

- **Cost:** about 7,000 core-hours (4,900 to 9,400) by the package's model. The first program's own calibration on the
  cluster came to 8,504; this program measured 0.965 times the first on the same x86 machine. The calibration job refuses
  above 10,000.

## F12S.12 Conjecture 12 in Lean, round INT9: `c12_37` and `c12_58` derived from six other hypotheses (`conj12_of_remaining10`, 23 hypotheses, two of them narrowed); 16 statements proved; 118 files; the ninth audit. This is not a Lean proof of conjecture 12. (2026-12-20 18:21–19:02 UTC; eventeo; `F12S/conj12s/NOTES-INT9.md`, `AUDIT-INT9.md`, `README.md`, `build-all.log`)

- **What it is:** the eleven Lean files of pull requests 134 (`dyadic-row`, C12.79) and 136 (`seven-row`, C12.80) copied
  byte-identical into `Lumen/` (11 of 11 identical by `cmp`). `F12S/conj12s/F12S/C37C58.lean`: `c12_37_of_six` and `c12_58_of_six`,
  each the contributed theorem (`Lumen.Dyadic.c12_37`, `Lumen.Seven.c12_58`) applied to the six fields `c12_64`, `c12_65b`,
  `c12_67`, `c12_68`, `c12_69`, `c12_63i`. `F12S/conj12s/F12S/Remaining10.lean`: `Remaining10` = `Remaining9` without the fields
  `c12_37` and `c12_58` (23 fields); `remaining9_of_remaining10`, `remaining10_of_remaining9`;
  `conj12_of_remaining10`. 23 named hypotheses, two of them narrowed (`c12_45r`, `c12_46r`, as in F12S.11): 11 written,
  12 others (the designers' grouping; both removed fields were in the "others" group).
- **Exact wording:** `c12_37` and `c12_58` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright. The written part and computation of C12.37 and the certifier run of C12.58 are no longer inputs of the main theorem; they remain an independent second route outside the package. The six are C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹); they are unchanged and still hypotheses.
- **Build:** full rebuild from empty, 118 of 118 files exit 0, no `sorry`, 41 of 41 axiom lines exactly [propext,
  Classical.choice, Quot.sound] (integrator 18:25:33–18:40:31 UTC; the auditor's own rebuild from empty also 118 of 118).
- **Audit verdict (verbatim):** "**NO DEFECT IN THE LEAN, IN THE COPIES OR IN THE RECORD-LEVEL DEPENDENCY. ONE WORDING DEFECT IN `README.md`.** Remarks (§9) are not defects."
  The auditor found `Remaining10`'s 23 fields Expr-identical to those of `Remaining9`, the two derivations' binders and
  conclusions Expr-identical to the six fields and to `c12_37`, `c12_58`, and checked circularity at the Lean level (no
  constant in the cones of the two derivations takes either type as a hypothesis) and at the record level (none found for
  any of the six: each recorded proof is stated for every m in its range and none cites C12.37 or C12.58; C12.63 (ii)
  does rest on C12.55 and so on C12.37 at 2^i, but only part (i) is a field: remark R5). The wording defect: the README
  sentence about C12.58 said more than is derived (C12.58's bar .092m is not derived; the Lean gives no end ≥ ⌈m/10⌉
  and the field). Remark R2: the trust of `conj12_of_remaining10` does not grow (the six were already hypotheses); the
  old proofs remain a second route. The defect and two remarks were corrected by the director in
  `F12S/conj12s/int-tools/gen_readme10.py`; README regenerated 19:02 UTC. Not covered: the truth of the 23 hypotheses; a line-by-line
  reading of the six proofs (about 2,700 lines), so an unnamed use of the two rows inside an argument is not excluded by
  the auditor; the earlier audited files; the kernel and Mathlib.
- **Integrator's deviations (`NOTES-INT9.md` §7):** `CheckAll` also prints `remaining10_of_remaining9` (41 lines rather
  than 40); `F12S/conj12s/int-tools/CheckInt9.lean` is a tool outside the build list. None in the Lean.
- This is not a Lean proof of conjecture 12. Nine audits now.

## C2.1 Conjecture 2, an assessment before any fifth round: PARKED AS A JUDGMENT; the status stays open (2026-12-20 18:12–18:49 UTC; `DAN12/C2/ASSESSMENT.md` (amended 18:43 UTC), `DAN12/C2/CHECK-LEMMA2.md`, `DAN12/C2/CHECK-AMENDMENT.md`, `DAN12/C2/G/PLAN.md`, `DAN12/C2/G/RESULTS.md`, `DAN12/C2/check/`)

- **What it is:** an assessment by one assessor; the problem was not attempted. One independent referee wrote two reports
  (`CHECK-LEMMA2.md`: Lemmas 2 and 3; `CHECK-AMENDMENT.md`: Lemma 2b, Lemma 4, angle G). Where they differ, the
  referee's strength is recorded here: `CHECK-AMENDMENT.md` §1 lists the sentences of the assessment that still say more
  than is shown.
- **Verdict: PARKED AS A JUDGMENT** (no method in hand that escapes the classes below; it does not need angle G closed).
  One judgment of the assessment is refuted as literally worded: an exact sublinear pair-collision count does exist for a
  fixed number of digit tests along a progression (C2.2, pull request 146: H^(1−δ) up to factors, δ = 1/176400 for one
  square and one cube test, 1/1008 on an interval). This meets reopening condition R1 only in its weakest sense, and
  conjecture 2 is not reopened: a decision needs about b simultaneous tests, and with k tests δ ≤ 2^(−k).
- **Lemma 2 (referee: PROVED AS STATED):** for any finite abelian group and any map of the candidates into it, a
  certificate made of exact values of the character sums on a set of characters plus ONE upper bound on the modulus of
  each other character sum has value at least the count it bounds on the annihilator of that set; with no exact part
  it is at least 1. It closes only those certificates. With an exact part it gives necessary conditions, and what blocks
  is the mass condition (the exact part must carry more than half of the ℓ¹ mass), not the view. That evaluating half
  the mass costs as much as the trees is a judgment; the measurement behind it (X4.3: 10³–10⁹ sums per candidate) is
  for the square-only event on a few subtrees at bases 12–20 and did not measure the half-mass condition.
- **Lemma 2b (referee: PROVED AS STATED,** with the reading "valid for every vector with those moduli"**):** a remainder
  bound blind to the phases of the coefficients, or of the sums, is no better than the per-mode one. The assessment's
  sentence after it goes further than the lemma.
- **Lemma 3 (referee: PROVED, with two wording repairs):** 0 ≤ r < b^k; the fibre clause holds only for k ≤ p < f.
- **Lemma 4 (referee: PROVED, narrower by one hypothesis):** in the uniform model a smoothed count (a majorant of the
  event that is a sum of functions of at most d positions, 2 ≤ d ≤ b) has average at least (b − 1)(b − 2)/b^d; the
  corollary "at least 1" needs b ≥ 4 (it fails at b = 3).
- **Angle G (aggregate or phase-sensitive error bounds), in the referee's wording:** undecided by its pre-set criterion
  (K2, K3 hold; K1 fails only at bases 12–14, where the certificates interpolate fewer candidates than weights; no
  survival clause met). In the two measured families of smoothed counts the value is a fixed share of the set and the
  order needed grows with the base (bases 12–29, measured); phase-blind aggregate bounds are no better than per-mode
  ones (Lemma 2b); smoothed counts of order ≤ L + 1 fail in the uniform model (Lemma 4, b ≥ 4). The general class is
  open with no candidate method. Not pursued. **The file times cannot confirm that the criterion was written before the
  results** (`DAN12/C2/G/PLAN.md` was last written 4 ms after `DAN12/C2/G/RESULTS.md`); that rests on the assessor's statement alone.
- **The new tools** (Theorem S, the conjecture 10 laws, conjectures 5 and 6), by the assessment: they give nothing for
  listing (they bound sizes or assert uniformity; a judgment). The practical question, a constant factor of 2 at bases
  60 to 100: no (the measured ceilings of the pairing are ×1.99 for a free and perfect skip test, ×1.18 for the best
  exact variant, ×1.36 with free auxiliary data: CEIL.1, BX.2a). Lemma 1 (a model statement, not a proof): above
  b ≈ 2.2·10⁴ the literal statement fails under the uniform model.
- **Reopening conditions (§5):** R1, an exact evaluation in |P|^(1−δ) operations of a non-trivial digit-product sum along
  squares, or of a pair-collision count for (n², n³) (met only in its weakest sense, for a fixed number of tests: C2.2); R2, an algorithm or lower bound for listing pairs under a sparse
  test on an interior block of a product (watch items O3, O5); R3, a new exact necessary condition readable from a
  partial view that passes the overlap-exchange benchmark; R4, a local law at single labels with an explicit error;
  R5, a measured structural gain of ×1.3 or more on the pairing; R6, a valid upper bound for the count within a factor
  1/μ of the model by an argument using the phases of coefficients and sums together, not a smoothed count of bounded
  order.
- **Trust:** one assessor, one referee. The referee recomputed angle G's two sets at base 12 in exact arithmetic and V_CS
  at base 29; not checked: the confirmation numbers at bases 28 and 29 and the rest of `DAN12/C2/G/RESULTS.md`, the ridge
  minimisation of `DAN12/C2/G/gcert.c`, angle C. The referee's runs on eventeo, the experiment on the M4.

## F12S.13 Conjecture 12 in Lean, layer I: can the kernel check the sinc/π ledgers? A feasibility study with a proof of concept (an assessment, not a result about conjecture 12) (2026-12-20 16:33–17:34 UTC; eventeo; `F12S/DESIGN-LAYER-I.md`; its Lean files are not published)

- **The answer in short (the designer's):** GO against its two kill criteria. The rows can be checked by the kernel through
  a checker on natural numbers whose soundness is proved once ("if the function returns `true` on (L, N, r, u₀), the
  row's real-number inequality holds"); each row is closed by `decide +kernel`; only the standard axioms [propext,
  Classical.choice, Quot.sound]; no `native_decide`, no `sorry`.
- **Done:** five real rows of the C12.62 ledger proved (the smallest-margin case at 1.6 % room, and four of other kinds),
  25 to 29 s of wall time per compile and about 8.3 to 8.6 GB peak each.
- **Not done:** a C12.55s row (field `c12_55s`) is not proved: its statement compiles and the kernel evaluated its
  computational core in 73.5 s (12.6 GB), but the soundness theorem for its error bound was not written.
- **Kernel time per ledger, extrapolated:** times per row are measured for `c12_62` and `c12_55s` and otherwise scaled;
  the row sizes of `c12_63i`, `c12_67`, `c12_68`, `c12_69`, `c12_39` were not measured. Estimates: `c12_62` 1 to 2.5 h;
  `c12_64` about 1.7 h; `c12_63i` 50 to 75 h; `c12_67` 11 to 30 h; `c12_68` about 180 to 480 single-core hours.
  Proof-producing arithmetic (`norm_num` per row) is a no-go for these ledgers (137 ms per sine enclosure, about 40 min
  per row).
- **Legs (the designer's estimate):** about 5 to the 354 cases of `c12_62`, 7 to 8 for its whole ledger, against a kill
  threshold of 15.
- **What it does not do:** the evaluator alone discharges no hypothesis; the analytic layers that reduce a field to its
  rows stay separate work.
- **Trust:** a study by one designer; its Lean compiled on eventeo; not refereed. Whether to build on it is with the user. This is not a Lean proof of conjecture 12.

## C12.80 Conjecture 12, the row b − 1 = 7·2^i, 22 ≤ i ≤ 43, in Lean from six recorded results (`Lumen.Seven.c12_58`; contributed by Lumen; PROVED IN LEAN, given the six) (2026-12-20; pull request 136, `contrib/lumen/seven-row/`; checks `contrib-checks/pr136/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-20d.md`)

- **Statement:** for every i with 22 ≤ i ≤ 43, base 7·2^i + 1 has no nice two-run number, and no digit has an end
  ≥ ⌈m/10⌉, provided C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹) hold as typed in the package. `Lumen.Seven.c12_58` applied to the six projections has
  exactly the type of the field `c12_58`; its cone contains none of `c12_58`, `c12_55s`, `c12_55f`, `In55`,
  `c12_70_holds`; it does not use pull request 134's conclusion.
- **Referees:** A: "PROVED AS STATED (in Lean, assuming the six field types)" (compiled against the full package
  unmodified, standard axioms; 44 `decide +kernel` certificates; 308 certificates (44 × 7) recounted). B: "PROVED AS
  STATED" (as mathematics): the digit list, derived three ways (own derivation before reading the proof, a literal
  application of the six statements at i = 22 to 26 and 28, and the ledger), equals the certified one, 308 digits;
  every one of the 616 certified repeats recomputed; largest exact end among those computed 0.089733·m.
- **Weaker than the recorded C12.58:** the derived statement uses the bar m/10, not C12.58's 0.092·m, and is conditional
  on the six; it gives exactly the field, which does not need the 0.092 bound.
- **Use:** in the package as `c12_58_of_six` (F12S.12). This is not a Lean proof of conjecture 12.
## C12.79 Conjecture 12, the row b − 1 = 2^e, e ≥ 24, in Lean from six recorded results (`Lumen.Dyadic.c12_37`; contributed by Lumen; PROVED IN LEAN, given the six) (2026-12-20; pull request 134, `contrib/lumen/dyadic-row/`; checks `contrib-checks/pr134/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-20d.md`)

- **Statement:** for every e ≥ 24 and m = 2^e, no digit 0 ≤ x ≤ m has an end ≥ ⌈m/10⌉, so base 2^e + 1 has no nice
  two-run number, provided C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹) hold as typed in the package. `Lumen.Dyadic.c12_37` applied to the six projections
  has exactly the type of the field `c12_37`; cone clean.
- **Referees:** A: "PROVED AS STATED (in Lean, conditional on the six fields)" (compiled against the full package
  unmodified, standard axioms). B: "PROVED AS STATED (conditionally on the six fields, as claimed)": the reduction is
  complete, read from the foundations. Both recomputed the eight rows of the table and the twelve kernel-checked
  witnesses (24 ≤ e ≤ 29). B also checked ALL 16,777,215 digits at e = 24: none long (so base 2²⁴ + 1 is settled
  without the six fields).
- **Same statement as the recorded C12.37; its support changes** (from a written proof for e ≥ 30 and an exhaustive
  computation for 24 ≤ e ≤ 29 to a Lean derivation from six other hypotheses; the old proof remains a second route).
- **Use:** in the package as `c12_37_of_six` (F12S.12). This is not a Lean proof of conjecture 12.
## C12.78 Conjecture 12, the class (4; 2; 16) at moduli with an odd divisor t ≥ 7 of m/2: no long end (`Lumen.CubePair.no_long`, `fours`, `shape`; contributed by Lumen; PROVED IN LEAN AS STATED); no effect on the package (2026-12-20; pull request 132, `contrib/lumen/cube-pair/`; checks `contrib-checks/pr132/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-20d.md`)

- **Statement (`no_long`):** for naturals m, x, t, an integer A and ε = ±1: if 1 ≤ x < m, x³ = 2mA + 8ε, t is odd,
  t ≥ 7, 2t ∣ m and m ≥ 10⁶·t², then neither end of x in base m + 1 reaches ⌈m/10⌉. No condition on A, admissibility or
  gcd(x², m). The Lean statement's hypothesis m ≥ 16,000,000 is redundant (10⁶·t² ≥ 4.9·10⁷).
- **`fours`:** the class (4; 2; 16) has no long digit at m ≥ 9·10¹² when m has an odd t with 7 ≤ t ≤ 3000 and 2t ∣ m (at
  t = 3000 the cutoff is exactly 10⁶·t² = 9·10¹²). **`shape`:** at m = 4RP with R odd, R ≤ 3000, R ≠ 5 (and 3 ∣ P if
  R = 3), a long end forces R = 1. The binding margin is 1/100 + 1/9 < 1/8 (room 7/1800).
- **Referees:** A: "PROVED AS STATED (in Lean, against our full package, unmodified)". B: "PROVED AS STATED (as
  mathematics)": every root at 28 moduli satisfying the hypothesis tested exactly, no long end; the size hypothesis is
  needed in kind (long ends at m = 4P and 8P with t = P, at every modulus tried), but its constant is far from sharp.
- **No effect on the package:** A proved in Lean (`checkA132_disjoint`) that for m ≥ 9·10¹² no such t exists at
  m = 4P, 8P, 2^i, 3·2^i, the four shapes to which `c12_55f_of_shapes` reduces the field `c12_55f`; `fours` gives the
  field only at moduli with such a t. `c12_55f` stays NOT proved and unused (F12S.11). This is not a Lean proof of conjecture 12.
## F12S.11 Conjecture 12 in Lean, round INT8: `c12_55f` bypassed (`conj12_of_remaining8`, 25 hypotheses) and `c12_45`, `c12_46` narrowed (`conj12_of_remaining9`, 25 hypotheses, two narrowed); 14 statements proved; 105 files; the eighth audit. This is not a Lean proof of conjecture 12. (2026-12-20 16:33–17:32 UTC; eventeo; `F12S/conj12s/NOTES-INT8.md`, `NOTES-SMOOTH.md`, `AUDIT-INT8.md`, `README.md`, `build-all.log`)

- **What it is:** `F12S/conj12s/F12S/C55/Assembly2.lean`: `c12_55_holds'`, C12.55's statement from `c12_57_holds`, `c12_56_holds` and the
  rows, without `c12_55f`. `F12S/conj12s/F12S/Remaining8.lean`: `Remaining8` = `Remaining7` minus `c12_55f` (25 fields),
  `conj12_of_remaining8`; `c12_55f_of_shapes` (the field follows from its restriction to m = 4P, 8P, 2^i, 3·2^i);
  `f62_of_units`. `F12S/conj12s/F12S/Smooth/Leaves.lean`, `Big.lean`: `smooth_big`, no nice two-run number at m = 2^i·3^j ≥ 10⁹ with
  i ≥ 11, j ≥ 3, given `c12_62`, `c12_63i` and the proved `c12_0`. `F12S/conj12s/F12S/Remaining9.lean`: `Remaining9`, with `c12_45`,
  `c12_46` replaced by the weaker `c12_45r` (3 ≤ i ≤ 10 only) and `c12_46r` (only its bases with i ≤ 10 or m < 10⁹: 194 of
  591, counted again by the auditor); `conj12_of_remaining9`; both maps between `Remaining8` and `Remaining9` compile.
- **Exact wording:** `c12_55f` is NOT proved; it is no longer used. `c12_43L0_holds` and `c12_55n_holds` stay proved but are no
  longer used by the main theorem.
- **Build:** full rebuild from empty, 105 of 105 files, 32 of 32 axiom lines exactly [propext, Classical.choice, Quot.sound]
  (integrator 16:38:36–16:53:22 UTC; the auditor's own rebuild also 105 of 105).
- **Audit verdict (verbatim):** "**NO DEFECT IN THE LEAN. ONE WORDING DEFECT IN `README.md`.** Remarks (§10) are not defects."
  The auditor confirmed by a cone search that `c12_55f`, `In55`, `c12_43L0_holds` and `c12_55n_holds` are outside the
  dependency cone of both new main theorems (the same search finds them under `conj12_of_remaining7`); that each narrowed
  field is the full one with one extra hypothesis; that the three proof copies in `Remaining9.lean` (forced by a
  circularity through `In59`) differ from their originals only in where `c12_0` comes from. The wording defect (a stale
  row of the README's ranking) and two remarks on wording were corrected by the director in `F12S/conj12s/int-tools/gen_readme9.py`;
  README regenerated 17:32 UTC. Not covered: whether the 25 hypotheses are true; the earlier audited files; the kernel and
  Mathlib.
- This is not a Lean proof of conjecture 12. Eight audits now.

## F12S.10 Conjecture 12 in Lean: the round-5 design (an assessment, not a result) — what the finite method of C12.77 reaches, two reductions that need no new mathematics (B0, B1), three leads, and what still needs certified numerics (2026-12-20; `F12S/DESIGN-ROUND5.md`, sketches under `F12S/sketch/`)

- **The answer in short (the designer's):** (a) the finite method of `finite-square` (C12.77) reaches none of the other eleven
  written hypotheses: it tests one progression of square labels and loses a factor 1.57 in m, while the remaining ledgers
  have 1.07 to 1.6 of room and each tests an address arc or a pair of digits; (b) `c12_55f` is not needed for the derivation
  (B0; since C12.57 and C12.56 are Lean theorems); (c) `c12_45` follows for i ≥ 11, and 397 of the 591 bases of `c12_46`,
  from engines already in the package (B1); (d) `c12_62` would follow from `c12_64`, `c12_65b` and `c12_65a_holds`
  (`f62_of_units`; cosmetic, deliberately not taken); (e) ranks 4 to 12 need about 5 to 19 legs each and, for ranks 4 to
  10, a certified evaluator (Part 4 is the requirement list); (f) no wrong or missing step found in the written proofs it
  read in full; no ledger recomputed.
- **Facts from exact computation:** at m = 9·2^i (i = 7, 8, 9) the digit m − 3 has both ends about m/9, so that row cannot be
  closed digit by digit (confirming `nine-dyadic`'s sentence); `c12_55s` is used only from i = 44 (`c12_58` covers
  22 ≤ i ≤ 43).
- **Three leads** (not blueprints): L1, an engine for many small walls (would finish `c12_45r`, the part of `c12_46r` above
  10⁹ and the written part of `c12_38`); L2, `c12_55f` at the shape 2^i would give the written part of C12.37 from e = 44;
  L3, walls for the table of C12.68 (at least 15 legs).
- **Part 4, certified numerics:** enclosures of π, sin/sinc and roots at rational arguments; sums of up to 8,192 terms with
  tails; block maxima; exact integer certificates; rows per field from 7 (`c12_55s`) to 43,456 (`c12_68`); smallest
  margins 1.6 % (`c12_62`), 2.5 % (`c12_64`), 1.56·10⁻⁵ absolute (`c12_68`).
- **Trust:** a design and assessment by one designer; B0 and B1 entered the package in F12S.11 and were audited there.

## F12S.9 Conjecture 12 in Lean, round INT7: the hypothesis C12.65 (a) discharged by contributed Lean (`c12_65a_holds`), giving `conj12_of_remaining7 : Remaining7 → Niceness.conj12` with 26 hypotheses and twelve statements proved; 30 byte-identical copies; 99 files; the seventh audit. This is not a Lean proof of conjecture 12. (2026-12-20 14:49–15:24 UTC; eventeo; `F12S/conj12s/NOTES-INT7.md`, `F12S/conj12s/AUDIT-INT7.md`, `F12S/conj12s/README.md`, `F12S/conj12s/build-all.log`)

- **What it is:** `F12S.c12_65a_holds` is filled by the bare contributed constant `Lumen.FiniteSquare.c12_65a` (pull
  request 130, C12.77, on top of 124, `Denominator` of 126, and 128); `Remaining7` has 26 fields (`Remaining6`'s 27 minus
  `c12_65a`). 30 byte-identical copies: 20 contributed files into `Lumen/` and 10 of our own (`WeylTop/` from
  `LEANC/weyl-top/`, `F12/{Defs,Digits,Forms,Expsum}` from `F12/conj12p/`), with `Lumen/SHA256SUMS` and `DEPS-SHA256SUMS`.
  Full rebuild from empty: 99 of 99 files, 21 of 21 axiom lines exactly [propext, Classical.choice, Quot.sound]
  (integrator 14:49:45–15:01:41 UTC; the auditor's own rebuild 15:08:16–15:20:13 UTC).
- **Audit verdict (verbatim):** "**NO DEFECT IN THE LEAN OR IN THE COPIES. ONE WORDING DEFECT IN `README.md`.** Remarks in §7
  are not defects." The wording defect (the README said "two referees" without saying AI referees, read by no person) was
  corrected by the director in `F12S/conj12s/int-tools/gen_readme7.py` and the README regenerated (15:23 UTC). Remarks: the build calls
  bare `lean`, so `autoImplicit` is not set to false as the lakefile says (the statements checked are unaffected);
  `CheckAll.lean`'s doc comment still says "seven forms".
- **The map** (the README, from the designer's assessment): of the 26, 12 need the two layers and 14 are computations.
- This is not a Lean proof of conjecture 12. Seven audits now (AUDIT, AUDIT-DISCHARGE, AUDIT-NEXT, AUDIT-C0-C57, AUDIT-C55, AUDIT-C43, AUDIT-INT7).

## C12.77 Conjecture 12, units with a small square: `small_square` (m ≥ 16·10⁶, unit x, 1 ≤ |d| ≤ 10, x² ≡ d (mod m), t₀ ≥ 20 ⟹ no long end), stronger than C12.65 (a), proved in Lean and filling the package's `c12_65a`: a contributed proof (Lumen, pull request 130), checked twice here (2026-12-20; `contrib/lumen/finite-square/`, `contrib-checks/pr130/`)

- **Statement** (A): for m ≥ 16,000,000 and 1 ≤ x < m with gcd(x, m) = 1, an integer d with 1 ≤ |d| ≤ 10 and x² ≡ d (mod m),
  and t₀ = min(x³ mod m, m − x³ mod m) ≥ 20: neither end of x is long in base m + 1 (J(x), K(x) < ⌈m/10⌉, the package's
  conventions). `c12_65a` is the case |d| ≤ 5, t₀ ≥ 21; its type is exactly the package's field (equal by `rfl`).
- **Referee A** (`CHECK-A.md`): PROVED IN LEAN, AND `c12_65a` FILLS THE FIELD IN THE FULL PACKAGE: 31 files against our
  unmodified sources and the full package, exit 0, standard axioms; `{ R with c12_65a := Lumen.FiniteSquare.c12_65a }`
  typechecks. Margins exact: the upper side 100267/17,000,000 (33/17,000,000 below 59/10000); the lower side
  ≥ 47799761/8000019500, smallest at m = 16,000,039.
- **Referee B** (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED (gcd(d, m) = 1 used but unstated; Lemma C only cited, re-derived
  by B through Gauss sums); slips listed. Remark: t₀² ≡ d³ (mod m), so below t₀ = 4000 only x ≡ ±1, ±2, ±3 occur. The two
  sides cross near m ≈ 1.55·10⁷. 445 real pairs, no long end (longest 4.23·10⁻⁴·m).
- **Trust:** Lean, compiled against the package and audited at integration (F12S.9); two AI referees; read by no person.
  Contributed by Lumen.

## C12.76 XII15 §2 in Lean: Lemma A, Corollary A and Lemma B (a)–(d), on the package's own definitions: a contributed Lean proof (Lumen, pull request 128), checked twice here (2026-12-20; `contrib/lumen/square-address/`, `contrib-checks/pr128/`)

- **What it is:** `Address`, `Labels`, `Windows`, `Arc`, compiled against the full package `F12S/conj12s/` on its own
  `F12S.Long`, `JGe`, `KGe`, `LowOK`, `HighOK`, `Niceness.dig`: Lemma A (stronger), Corollary A (stronger), Lemma B (a)–(d)
  (`long` weaker in one respect: an existential cube window; `high`, `low` give the exact ones).
- **Referees:** A: PROVED IN LEAN, WITH REMARKS (exit 0, standard axioms). B: every statement holds, nothing refuted; exact
  tests on every digit of every base 3 … 3000 (4,495,501 digits) and 1.43·10⁹ in-situ instances of Lemma A, 0 failures.
- **Remarks (both):** `Window.forbidden` alone does NOT give test (1) of `unit-residuals` (a counterexample in both
  reports; the written Corollary A has the same loss; the chain cites Lemma A); `long` + `lemmaA` + `lift` +
  `Window.disjoint` do: referee A's `test_one` (`contrib-checks/pr128/A/`) proves (1) against the full package. The low
  square formula needs κ ≥ 2 (at κ = 1 it fails exactly when b | x²), as in XII15.
- **Trust:** Lean, compiled and statement-audited by two AI referees; read by no person. Contributed by Lumen.

## C12.75 XII15 §4 in Lean: Lemma D (i)–(iv) and Corollary D: a contributed Lean proof (Lumen, pull request 126), checked twice here (2026-12-20; `contrib/lumen/off-line/`, `contrib-checks/pr126/`)

- **What it is:** Lemma D (i)–(iv) exact or stronger; Corollary D with the summability of Σ|c(v)||v|^(1/2) added (it holds in
  every use, ≤ B₁; without it the written right side is +∞).
- **Referees:** A: PROVED IN LEAN WITH REMARKS (on 124 and our `LEANC/weyl-top/`, `F12/conj12p/`, unmodified; standard
  axioms). B: every statement holds, each XII15 §4 as written or stronger; 102,504 exact instances (m ≤ 10⁷), 0 failures.
- **Remark (A):** Proposition 1 uses the corollary on a convex mixture of phases (Lemma F (i)); neither the written nor the
  Lean corollary covers that literally; `pointwise` and `finite_bound` give it in a few lines.
- **Trust:** Lean, compiled and statement-audited by two AI referees; read by no person. Contributed by Lumen.

## C12.74 XII15 §3 Lemma C in Lean (`lemmaC`, `rho_le`): a contributed Lean proof (Lumen, pull request 124), checked twice here (2026-12-20; `contrib/lumen/fejer-all/`, `contrib-checks/pr124/`)

- **What it is:** `lemmaC` is XII15 §3 Lemma C exactly (any r, T ≥ 1, any centre, any β, γ); `rho_le` its last sentence
  (ϱ_T(r) ≤ 1/√r + √r/T). Proof in Lean by energy and Cauchy–Schwarz.
- **Referees:** A: PROVED IN LEAN AS STATED (against our unmodified `LEANC/weyl-top/` and `F12/conj12p`, standard axioms).
  B: `lemmaC` is exactly Lemma C as written; the Lean proof read as mathematics; about 1.46 million evaluations, no
  violation, the bound attained at T = r. Not covered: the Gauss expansion.
- **Trust:** Lean, compiled and statement-audited by two AI referees; read by no person. Contributed by Lumen.

## C10.7 The distinct-digit central limit theorem conditional on balanced histograms, in every large base b ≢ 1 (mod 5): a contributed written proof (Lumen, pull request 122), checked twice here; a refinement on the settled conjecture 10 (2026-12-20; `contrib/lumen/balanced-clt/`, `contrib-checks/pr122/`)

- **Statement** (the referees'): for fixed K ≥ 1, 0 ≤ δ < 1/20, large b ≢ 1 (mod 5), the root uniform on any nonempty union
  of classes mod b − 1 (the sieve included), any partition with J_i·b/m_i ≤ K·b^δ and E the exact histogram event: Pr(E) > 0
  and the conditional distribution function of (D − ab)/√(vb) is within C·b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4) of
  normal. Not effective: the threshold is not computed (doubly exponential with the constants as written: B, log log b
  beyond about 1.5·10⁹·K²).
- **Conditional:** GIVEN pull request 118 §§2–5 as re-run in 120 §§2–3 (C10.5, C10.6) and the recorded CLT lemmas (CLT.2).
  The high scale uses 120's method beyond the range its referees checked (U ≤ b^(2/5)); the new §1 replaces each use,
  every one checked by both referees.
- **Referees:** A: PROVED AS STATED, GIVEN; B: PROVED, GIVEN, WITH THE SLIPS. Slips: d_L is of order t³/l (not t²/l);
  c_K = 1/(2304K²) unstated; (5b)^j should be (4b)^j; "Hoeffding" is bounded differences. None changes the statement.
- **Trust:** an asymptotic written proof by an outside contributor, read twice here, conditional as said. No status changes.
  Contributed by Lumen.

## C10.6 Explicit thresholds for C10.2 and three further statements, each conditional on the argument of pull request 118 re-run at other parameters: a contributed written proof (Lumen, pull request 120), checked twice here (2026-12-20; `contrib/lumen/explicit-intervals/`, `contrib-checks/pr120/`)

- **Statements** (A, "PROVED AS STATED, GIVEN" the inputs [118-§3], [118-§4], [118-§5] re-run at the exponents of 120,
  not vouched for there; B, "PROVED, GIVEN the named inputs from #118"): (J) the joint law (2) with explicit tests, with
  m = 45, γ = .047: δ = .001 from b ≥ 2^192, δ = .010 from 2^256, δ = .040 from 2^2048; (H) from b ≥ 2^256, on any nonempty
  union of residue classes of the length interval, in any integer base: an interval of ⌊b/2⌋ or ⌈b/2⌉ labels occurs exactly
  ⌊b/2⌋ times with probability ≥ .79/√b; for every fixed δ < 1/20, (2) for all large b; (C) the conditional law (3), up to
  ⌊b^.39⌋ prescribed interior digits, given (2).
- **Conditional, exactly as the referees say:** it reuses 118's argument (§3 initial block, lifting and assembly; §4 the
  coverage table; §5 (9)) re-run at other exponents, not 118's theorem; 120 replaces every base-specific item by its own.
- **The thresholds** (B): the δ = .001 row is nearly vacuous at its endpoint (at b = 2^192, b^δ = 1.14: every edge partition
  is a single interval, no two-part partition or half interval is eligible); 256 and 2048 are valid but chosen floors (the
  first B where the conditions hold is 192, 225 and 1587); the useful explicit statement is (H), through δ = .010.
- **What C10.2's earlier figure becomes** (A): C10.2 as written needed ln b ≈ 1.1·10⁵ (G ≤ b^(1/900)); with 118's coverage
  table the slope is 21, so γ ≈ 1/21 suffices, which brings ln b down to ≈ 125–135 (B ≈ 178–192 at δ = .001).
- **Trust:** a written proof by an outside contributor, read twice here, conditional on 118's argument; Lean only for
  `Relative.lean` (compiled by A). Contributed by Lumen.
- **Since** (2026-12-20 15:26 UTC): used by C10.7 (the CLT conditional on balanced histograms), whose high scale goes beyond
  the range checked here (U ≤ b^(2/5)), replaced there by its §1.

## C10.5 Conjecture 10's written cutoff lowered from k = 353 to k = 125 at c = 0.79: a contributed written proof (Lumen, pull request 118), checked twice here; nothing changes for the Lean theorem (2026-12-20; `contrib/lumen/cubic-cutoff/`, `contrib-checks/pr118/`)

- **Statement** (B): for every b = 2^k with k ≥ 125 and 4 ∤ k, on any residue class of the length interval,
  |P(S = b/2) − P(S_mod = b/2)| < 2b⁻², hence √b·P(S = b/2) > 0.79 in every class, and so on the sieve.
- **Referees:** A: PROVED AS STATED; every margin at k = 125 in exact arithmetic; the binding inequality (11),
  G^21.05 ≤ b, gives G^21.05/b ≈ 0.7412 at k = 125 and fails at every k ≤ 124: **125 is exactly the cutoff of this
  argument**; four conservative slips; `Lift.lean` compiled (no analytic content). B: PROVED AS STATED; §§2–6 re-derived;
  margin at 125 is 0.30 in ln b.
- **Trust:** a written proof by an outside contributor, read twice here; Lean only for the lifting identity. The Lean
  theorem `Conj10.conj10_holds` and its witnesses are unchanged. Contributed by Lumen.

## C10.4 §2 of C10.3 (equations (2) and (3)) proved in Lean: five theorems in `Lumen.Quadratic` on our `LEANC/weyl-top/` taken unmodified (Lumen, pull request 116), checked twice here (2026-12-20; `contrib/lumen/quadratic-inverse/`, `contrib-checks/pr116/`)

- **What it is:** `spacing` (equation (2), with zero tolerance also allowed), `leading`, `linear_transfer`,
  `quadratic_inverse` (a stronger form of (3): M ≥ 512/d⁴, B-numerator 3104) and `c10_3_eq3` (equation (3) exactly).
- **Referees:** A: PROVED IN LEAN AS STATED; all four files compiled against `WeylTop.Basic` and `WeylTop.VanDerCorput`
  unmodified, standard axioms only. B: the five statements are (2) and (3) of C10.3 §2, some stronger; none refuted in about
  18 million parameter cases (and 46 billion (n, q) pairs for `linear_transfer`).
- **What remains written:** §§1 and 3–6 of C10.3 and its cutoff.
- **Trust:** Lean, compiled and statement-audited by two referees. Contributed by Lumen.

## F12S.8 Conjecture 12 in Lean: the map of what remains after F12S.7 (the designer's assessment, not a result) (2026-12-20 04:09–04:15 UTC; `F12S/DESIGN-ROUND4.md` Part 1)

- **What it is:** for each hypothesis left, a judgment of what discharging it in Lean would take. It is an assessment by
  one designer, not a result. Two layers recur that do not exist in Lean: **(F)** the projection framework of XII15
  (Lemmas A–H: exponential sums of the labels, Fejér/tent kernels, the address/arc tests) as Lean theorems with explicit
  constants; **(I)** certified interval evaluation of the ledgers (sin, π and sinc sums with explicit tails).
- **Written mathematics needing (F) and (I) (13):** `c12_55f` (C12.55b), `c12_55s` (C12.55c), `c12_45`, `c12_39`, `c12_62`,
  `c12_63i`, `c12_64`, `c12_65a`, `c12_67`, `c12_68`, `c12_69` (its certificate alone is kernel-sized, its margins are not),
  `c12_32` (plus XII5's classification), `c12_34`.
- **Computations a kernel cannot replay (14), with what is trusted instead, in the table's words:** `c12_65b`: the
  certificate, run by the contributor and re-implemented and run by referee A of pr94; `c12_1`: two programs (C12.1, C12.7);
  `c12_9`: one program; 5,309 bases re-run by a second (C12.27); `c12_44`: one run, merged and checksummed; 355 bases re-run
  by a different program; `c12_15E`: `wit.c`/`wver.c`/`merge.py` run (the analytic part LATER F, I); `c12_16`: range A and
  the bridge, each run twice in full by independent programs (the written part LATER); `c12_13`: the bridge run and re-run
  in full (the written part LATER); `c12_37`: exhaustive runs by the contributor and our own program (e ≥ 30 LATER);
  `c12_41`: certifier run by two referees' programs; `c12_58`: full re-run by referee A's own certifier; `c12_35`: re-runs by
  independent programs (e ≥ 19 LATER); `c12_40`: re-run at all 37 exponents; `c12_38`: NEVER for j = 14–18, which the gap
  needs (j ≥ 19 LATER (F, I)); `c12_46`: full re-run.
- **The designer's conclusion:** the layers F and I are the decisive investment; F is "several days of legs, and unknown".
  (Written before `c12_43L0` was discharged, which it judged the one field to do now.)
- This is not a Lean proof of conjecture 12.

## F12S.7 Conjecture 12 in Lean: XII16 Theorem L₀ with Proposition L′ proved (`c12_43L0_holds`, about 1,500 lines, five provers), giving `conj12_of_remaining6 : Remaining6 → Niceness.conj12` with 27 hypotheses; audited CLEAN. This is not a Lean proof of conjecture 12. (2026-12-20 04:15–05:06 UTC; eventeo; `F12S/DESIGN-ROUND4.md` Part 2, `F12S/conj12s/F12S/C43/`, `F12S/conj12s/NOTES-C43.md`, `F12S/conj12s/AUDIT-C43.md`, `F12S/conj12s-audit6/`)

- **What it is:** `F12S.C43.c12_43L0_holds` (C12.43's wall part: for m ≥ 1.02·10¹⁰, an admissible base, a long digit in one
  of the eleven classes lies in the table of Theorem L₀ with Proposition L′'s constants), in `F12S/conj12s/F12S/C43/` (Final 45,
  ClassesA 245, ClassesB 397, StepsS1 297, ExclI 265, ExclH 145, Engines 80 lines); `Remaining6` has 27 fields.
- **Audit verdict (verbatim):** "**CLEAN.** `conj12_of_remaining6 : Remaining6 → Niceness.conj12` with the standard
  axioms, and `c12_43L0_holds` is exactly its discharged field, proved by a sound re-derivation of XII16 §6. The remarks in
  §7 are about dead lemmas, probes and notes; none is a defect."
- **What the audit says of the route:** a sound re-derivation of XII16 §6 (Steps 0–5 with Proposition L′'s table) with the
  engines' constants, the same table for the same range; two exclusion lemmas of the blueprint were too narrow, and general
  forms, which are XII16 Lemma 8(c) and B′(iv) as written, were proved beside them (the frozen statements unchanged).
- **The whole package** (`build-all.sh`): rebuilt from empty, 67 of 67 files exit 0, no `sorry`; `CheckAll`: 18 of 18
  axiom lines exactly [propext, Classical.choice, Quot.sound] (`build-all.log`, 05:01 UTC).
- This is not a Lean proof of conjecture 12. Its 27 hypotheses are recorded results taken as true; F12S.8 maps them.

## F12S.6 Conjecture 12 in Lean: the level above 9·10¹² — C12.55's statement proved (`c12_55_holds`), and its g = 9 re-proof (`c12_55n_holds`); `Remaining4` (29 fields), `Remaining5` (28); the integration files; audited CLEAN WITH REMARKS. This is not a Lean proof of conjecture 12. (2026-12-20 03:59–04:52 UTC; eventeo; `F12S/DESIGN-C55.md`, `F12S/AUDIT-STATEMENTS-C55.md`, `F12S/conj12s/F12S/C55/`, `NOTES-C55.md`, `NOTES-C55n.md`, `NOTES-INT.md`, `F12S/conj12s/AUDIT-C55.md`, `F12S/conj12s-audit5/`)

- **What it is:** `F12S.C55.c12_55_holds` (Assembly 113, Table 227, Smooth 105, Defs 90 lines). In the auditor's words:
  "It is C12.55's statement, proved in Lean from C12.62 and C12.63 (i) (from 10⁹) in place of C12.54 (a), (b), with the
  other inputs as recorded (C12.43 L₀ + L′, C12.39, C12.45, the three re-proofs recorded inside C12.55, the rows and
  cofactor theorems, Proposition V, [C12]). It is not a formalisation of pull request 76's synthesis as written." And
  `F12S.C55.N.c12_55n_holds` (C12.55a, from the contributed `nine` of `Hit.lean`; C55n 156 lines, `Lumen/Hit.lean` 266).
  The integration files: `build-all.sh` (the whole package rebuilds from empty), `CheckAll.lean`, `Lumen/SHA256SUMS`.
- **Statements audit** (`AUDIT-STATEMENTS-C55.md`): "No defect. No field is stronger than or different from its record."
  It proposed record entries for the three re-proofs inside C12.55 (now C12.55a–c) and the trust label of Theorem L₀ with
  Proposition L′ (now under C12.43).
- **Audit verdict (verbatim):** "**CLEAN WITH REMARKS.** None of the remarks is a defect in a Lean statement or proof. They
  concern doc comments and the README (§6)."
- This is not a Lean proof of conjecture 12.

## F12S.5 Conjecture 12 in Lean: the reduction [C12] (`c12_0_holds`) and C12.57 (`c12_57_holds`) proved; `Remaining3` (24 fields); audited CLEAN WITH REMARKS. This is not a Lean proof of conjecture 12. (2026-12-20 03:38–04:18 UTC; eventeo; `F12S/DESIGN-C57.md`, `F12S/conj12s/F12S/Next/C0.lean`, `F12S/conj12s/F12S/C57/`, `NOTES-C0.md`, `NOTES-C57.md`, `F12S/conj12s/AUDIT-C0-C57.md`, `F12S/conj12s-audit4/`)

- **What it is:** `F12S.Next.c12_0_holds` (XII2 §0 [C12], for every b ≥ 3: a nice two-run word has u + v = L, v ≤ J(c),
  u ≤ K(a); `C0.lean`, 511 lines; the case a = m, where XII2's forced-digit sentence fails, closed separately) and
  `F12S.C57.c12_57_holds` (C12.57, the six classes with g = 3, 4, 7, 8; Final 45, Cases37 264, Cases48 279, Engines 207
  lines, with the contributed `Lumen/Short.lean`, 213).
- **Audit verdict (verbatim):** "**CLEAN WITH REMARKS.** The remarks are about scope and the probes; none is a defect."
- This is not a Lean proof of conjecture 12.

## F12S.4 Conjecture 12 in Lean: the next level — the assemblies C12.59 and C12.63 proved (`c12_59_holds`, `c12_63_holds`) from twelve more primitive hypotheses, and C12.56 proved (`c12_56_holds`); `Remaining2` (27 fields); audited CLEAN. This is not a Lean proof of conjecture 12. (2026-12-20 03:35–04:01 UTC; eventeo; `F12S/DESIGN-NEXT.md`, `F12S/AUDIT-STATEMENTS-NEXT.md`, `F12S/conj12s/F12S/Next/`, `NOTES-NEXT.md`, `NOTES-C56.md`, `F12S/conj12s/AUDIT-NEXT.md`, `F12S/conj12s-audit3/`)

- **What it is:** `F12S.Next.c12_59_holds` (Assembly59 95, Shapes59 176, Fields 62, Defs 36 lines) and
  `F12S.Next.c12_63_holds` (Assembly63, 33 lines): the two hypotheses of F12S.3 that were assemblies, now proved from
  twelve more primitive ones; `F12S.Next.C56.c12_56_holds` (C12.56 from the contributed `nine_translates`; C56 161 lines
  with `Lumen/Large.lean` 190 and `Lumen/Combine.lean` 47).
- **Statements audit** (`AUDIT-STATEMENTS-NEXT.md`): "No defect. No field is stronger than or different from its record."
  It found XII2 §0's forced-digit sentence false at a = m (a correction under C12.2).
- **Audit verdict (verbatim):** "**CLEAN.** `F12S.conj12_of_remaining2 : F12S.Remaining2 → Niceness.conj12` depends on
  exactly `propext`, `Classical.choice` and `Quot.sound`."
- This is not a Lean proof of conjecture 12.

## C12.55c Conjecture 12, b − 1 = 7·2^i, i ≥ 41: a nice two-run number has no run ≥ m/10 of a digit with gcd(x², m) = 7 (the re-proof §5.3 of C12.55; a statement about pairs) (recorded inside C12.55, now with an entry of its own, 2026-12-20; `contrib/lumen/divisor-ranks/` §5.3, `contrib-checks/pr76/`, `F12S/AUDIT-STATEMENTS-C55.md` §3)

- **Statement** (the statements audit's wording): For m = 7·2^i, i ≥ 41, no nice two-run number [a]^u[c]^v in base m + 1 has a run of length ≥ m/10 whose digit x has gcd(x², m) = 7 (a statement about pairs). All seven numerical rows and the span conditions were checked at 9·10¹² by pr76 A, B and C (tightest row β, Q ≥ 4: ratio ≥ 1.04 at 9·10¹², ≥ 1.30 at 7·2⁴¹, where it is used). C12.49 §§1–5 are cited as checked under C12.49; pr76 C re-derived the partner gcds, parity and the sign step.
- **Trust:** as C12.55 (contributed by Lumen, pull request 76; checked by pr76 A, B and C as said). Not in Lean (a hypothesis `c12_55s` of the package).

## C12.55b Conjecture 12, the class (4; 2; 16) with A odd has no end ≥ ⌈m/10⌉ from 9·10¹² (the re-proof §5.2 of C12.55) (recorded inside C12.55, now with an entry of its own, 2026-12-20; `contrib/lumen/divisor-ranks/` §5.2, `contrib-checks/pr76/`, `F12S/AUDIT-STATEMENTS-C55.md` §3)

- **Statement** (the statements audit's wording): For every m ≥ 9·10¹², a digit 1 ≤ x < m with gcd(x², m) = 4 and 2x³ = 4mA ± 16, A odd, has J(x), K(x) < ⌈m/10⌉. The zero-mode test (r ≤ 21) and every size use of C12.47's sweep at N = 3·10⁶ were checked in exact arithmetic by pr76 A, B and C (tightest 9·98/N = 2.94·10⁻⁴ < 3·10⁻⁴). C12.47 §§1.2–4 and its §4.1 table are cited as checked under C12.47; pr76 C re-derived §1.2.
- **Trust:** as C12.55 (contributed by Lumen, pull request 76; checked by pr76 A, B and C as said). Not in Lean (a hypothesis `c12_55f` of the package).
- **Since** (2026-12-20 17:35 UTC): NOT proved in Lean; no longer used by the Lean derivation (F12S.11). What is left of it: m = 4P, 8P, 2^i, 3·2^i (`c12_55f_of_shapes`); at 2^i it would give the written part of C12.37 from e = 44 (lead L2).

## C12.55a Conjecture 12, g = 9 at 7 ≤ m₆ ≤ 10,560 from 9·10¹²: two equal cube digits in every window of m/20 (the re-proof §5.1 of C12.55) (recorded inside C12.55, now with an entry of its own, 2026-12-20; `contrib/lumen/divisor-ranks/` §5.1, `contrib-checks/pr76/`, `F12S/AUDIT-STATEMENTS-C55.md` §3)

- **Statement** (the statements audit's wording): For m = b − 1 ≥ 9·10¹² with m₆ = H, 7 ≤ H ≤ 10,560, every digit x with gcd(x², m) = 9 in one of the five g = 9 relations Q·x³ = 9mA ± 27 or ± 54 (no coprimality needed) has two equal cube digits Z(l) = Z(l + 2R), R = m/(9H), in every window of m/20 positions, hence no end ≥ ⌈m/10⌉. In Lean as `Hit.lean` `nine` (compiled by pr76 A, standard axioms). Its hypotheses at the use (R ≥ 7,000H ⟺ m ≥ 63,000H², true to H = 11,952) were checked in exact arithmetic by pr76 A, B and C.
- **Trust:** as C12.55 (contributed by Lumen, pull request 76; checked by pr76 A, B and C as said). Since 2026-12-20 also `c12_55n_holds`, proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/C55/C55n.lean`), audited (F12S.6); the written proof remains the record of the argument.

## F12S.3 Conjecture 12 in Lean: two of the 19 hypotheses of the assembly discharged, Proposition V (`propV_holds`) and the three residual triples (`c12_70_holds`), giving `conj12_of_remaining : Remaining → Niceness.conj12` with 17 hypotheses; audited CLEAN. This is not a Lean proof of conjecture 12 (2026-12-20 02:59–03:33 UTC; eventeo; `F12S/DESIGN-DISCHARGE.md`, `F12S/conj12s/`, `F12S/conj12s/AUDIT-DISCHARGE.md`, `F12S/conj12s-audit2/`)

- **What it is:** `F12S.propV_holds : ∀ b n, 2 ≤ b → 5 ∣ b − 1 ∨ (b − 1) % 4 = 2 → ¬Niceness.Nice b n` (Proposition V, XII14
  §5, `F12S/conj12s/F12S/PropV.lean`, 161 lines, `NOTES-V.md`) and `F12S.C70.c12_70_holds` (C12.70's local statement in its ends form,
  from the contributed engines of pull request 104, `placed`, `translate8`, `shortTranslate8`, copied byte-identically into
  `F12S/conj12s/Lumen/`, with a bridge and the shape exhaustion proved here, `NOTES-C70.md`); hence
  `F12S.conj12_of_remaining : F12S.Remaining → Niceness.conj12`, where `Remaining` is the 17 other fields of `Inputs`.
- **Audit** (`AUDIT-DISCHARGE.md`, an independent auditor): **CLEAN**. Standard axioms only (`propext`,
  `Classical.choice`, `Quot.sound`); each discharged theorem's type is Expr-equal to its field, and each of the 17 fields of
  `Remaining` is Expr-equal to the field of the same name; rebuilt from sha256-identical sources. Remarks: the synthesis of
  104 §5 is not in this discharge; each copied contributed file keeps its contributor's header line (byte identity).
- **Not a Lean proof of conjecture 12:** the 17 remaining hypotheses are recorded results taken as true. By the designer's
  inventory (`F12S/DESIGN.md` §5), seven of them contain computations judged beyond Lean's kernel (`c12_1`, `c12_9`,
  `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_65b`), and `c12_37` and `c12_59` contain such parts too.
- **Trust:** Lean, audited (statements and discharges); the hypotheses carry the labels of their records.

## F12S.2 Conjecture 12 in Lean as an ASSEMBLY: `conj12_of_inputs : Inputs → Niceness.conj12`, from 19 hypotheses, one per recorded result; Dan's statement imported byte-identically; audited CLEAN WITH REMARKS. This is not a Lean proof of conjecture 12 (2026-12-20 02:41–03:07 UTC; eventeo; `F12S/conj12s/`, `F12S/conj12s/AUDIT.md`, `F12S/conj12s-audit/`)

- **What it is:** the package `F12S/conj12s/` proves `F12S.conj12_of_inputs : F12S.Inputs → Niceness.conj12`, where `Inputs`
  is 19 hypotheses, each the statement of one recorded result (Proposition V, C12.1, C12.9, C12.44, C12.15 Theorem E,
  C12.16, C12.13, C12.32, C12.34, C12.37, C12.64, C12.65 (a) and (b), C12.67, C12.68, C12.69, C12.70, C12.59, C12.63) and
  `Niceness.conj12` is Dan's declaration compiled from files sha256-identical to his repository's. The joints between the
  records (ranges, conversions, the endpoints x = 0 and x = m) are proved in Lean (`NOTES-X.md`, `NOTES-Y.md`).
- **Audit** (`AUDIT.md`, an independent auditor who wrote none of it): **CLEAN WITH REMARKS**. Axioms `propext`,
  `Classical.choice`, `Quot.sound` only; no `sorry`; all 19 fields used, each where its hypotheses hold. Remarks (none
  affects soundness): `c12_70` takes Q : ℕ (weaker, harmless); `c12_59`'s premise covers x = 0, m, paid for by the proved
  `endpoints`; the K(m) convention has no effect; two deprecation warnings.
- **Statement audit** (`F12S/AUDIT-STATEMENTS.md`): no field is stronger than its record; eleven state their record exactly,
  seven are weaker in a harmless way; no field vacuous. Two corrections to the record came out of it: C12.66's wording
  (corrected under C12.66) and the bases of the runs below 16,000,000 (notes under C12.1, C12.9, C12.44).
- **Not a Lean proof of conjecture 12:** the 19 records are hypotheses, none proved in Lean here; two were discharged
  afterwards (F12S.3).
- **Trust:** Lean, audited; the hypotheses carry the labels of their records.

## F12S.1 Conjecture 12 in Lean: the design of the assembly and an independent audit of its statements (2026-12-20 02:23–02:50 UTC; eventeo and the M4; `F12S/DESIGN.md`, `F12S/AUDIT-STATEMENTS.md`, `F12S/audit-z/`)

- **Design** (`DESIGN.md`, one designer): every recorded result on the path of C12.72 written as a Lean hypothesis against
  its record, the definitions type-checked, a case tree followed for every kind of base; no misfit on the path. Findings:
  C12.66's recorded sentence is false as worded; the runs below 16,000,000 covered only b mod 5 ≠ 1 (Proposition V(i) supplies
  b ≡ 1 mod 5); the K(m) convention. Inventory (§5): about seven of the 19 fields contain computations beyond Lean's kernel;
  in reach: the package, `propV`, `c12_70`, possibly `c12_65a`.
- **Statement audit** (`AUDIT-STATEMENTS.md`, an independent auditor, no proofs read): no defect; C12.66's wording confirmed
  false (counterexample m = 16,000,017 = 11·1,454,547, x = 11: g = d = 11, in no row) with a corrected sentence; all three
  runs below 16,000,000 covered exactly the bases b mod 5 ≠ 1 (from b = 2) and abut; a citation to fix in `c12_59`'s doc
  comment.
- **Trust:** design and audit documents; the Lean follows in F12S.2 and F12S.3.

## C12.73 Conjecture 12, b − 1 = 8P: (O8) of XII14 §6 for every prime 1,890,000 ≤ P < 200,000,000 (every digit outside 𝒦₈ has J, K < 0.5994·P), hence with C12.30 for every P ≥ P₀(8): a contributed written reduction with an exhaustive computation (Lumen, pull request 108), checked twice here, the computation verified in full here (2026-12-20; `contrib/lumen/o8/`, `contrib-checks/pr108/`)

- **Statement** (A): for every prime P with 1,890,000 ≤ P < 200,000,000, m = 8P, b = m + 1, every digit x outside
  𝒦₈ = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)} has J(x), K(x) < 0.5994·P (J only for x = 0). Since
  0.5994·P < L − P − 1029 and P₀(8) ≈ 1,892,381 > 1,890,000, this is (O8) for P₀(8) ≤ P < 2·10⁸; with C12.30, (O8) holds for
  every prime P ≥ P₀(8). Not needed for conjecture 12 (C12.72 does not use it).
- **Referee A** (`CHECK-A.md`): computed part VERIFIED IN FULL by an independent program (own C program, 128-bit): every
  prime of the range (10,937,599 primes), 229,692,487 ordinary instances plus 21,875,198 §4 digits, a square/cube collision
  inside the windows at both ends of every instance (503,135,370 certificates, each re-verified by a separate exact formula),
  0 without a certificate; every count of the contributor's table reproduced. This is the clean full run that the
  contribution lacked. Written reduction (§§1–4): PROVED, WITH THE REMARKS (no gap; the §2.1 sums checked in floating point
  only).
- **Referee B** (`CHECK-B.md`): NOT REFUTED (the reduction re-derived; the full finite run not re-run by B); 13 primes
  sampled: longest end outside 𝒦₈ 0.50376·P (the §4 digit 4P − 2), the ten rows at most 0.4765·P; inside 𝒦₈ ends reach P.
- **Not checked:** the E8/B8/XII5 machinery (cited); a rigorous proof of the §2.1 closed-form sums; the contributed programs.
- **Trust:** a written reduction by an outside contributor, read twice here, with one exhaustive computation by a
  referee's own program; Lean for the reflection criterion and the hit arithmetic only. Contributed by Lumen.

## C3.1 Conjecture 3, the separation requirement alone at more than the requested count, for prime powers b ≥ b₀ (ineffective), b mod 5 ≠ 1: a contributed written proof (Lumen, pull request 110), checked twice here; conjecture 3 stays open (2026-12-20; `contrib/lumen/full-separation/`, `contrib-checks/pr110/`)

- **Statement** (the referees'): there is b₀ (not evaluated, ineffective; the proof's scales need at least log b > 3.5·10⁸)
  such that for every prime power b ≥ b₀ with b mod 5 ≠ 1, with L = ⌊(b+3)/5⌋, T = ⌈b/√log b⌉, s = L − 1 − T, there is an
  L-set M of labels, the same for every class, such that in every residue class r mod b − 1 at least
  exp(−0.624b)·#{n ∈ I_b : n ≡ r} roots have every middle cube digit in M, every other ordinary digit outside M, the low s
  digits of n² and n³ 2s-distinct, ≥ 0.5573b distinct exterior labels and ≥ 0.6838b in all. Hence for b = 2^k, 4 ∤ k, large:
  #{n ∈ A_b : no middle letter occurs in the exterior} ≥ exp(−0.624b)|A_b| > exp(−0.85b)|A_b|.
- **What it shows and what not:** the second conjunct of conjecture 3 (separation) alone, on the right sieve and family.
  **Conjecture 3 stays open**: the joint statement (the b − L exterior letters pairwise distinct AND separated) is not
  shown; counts of the two conjuncts separately do not combine. A's remark, a model estimate and not a proof: with M fixed
  the distinct exterior must be a permutation of the complement, model cost 1.300 > 0.85, so this route does not reach the
  joint statement; conjecture 3 needs the freedom in M.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (a wording slip in §5.2; the relative-error structure sound).
  **Referee B** (`CHECK-B.md`): PROVED AS STATED, conditional only on the cited G (pull request 28) and MA (pull request 30)
  in the forms their referees confirmed. Not checked: G and MA themselves; the contributed `check.js`.
- **Trust:** an asymptotic written proof by an outside contributor, read twice here; no Lean. Contributed by Lumen.

## C10.3 Conjecture 10's written cutoff lowered from k = 36369 to k = 353 at c = 0.79: a contributed written proof (Lumen, pull request 114), checked twice here; nothing changes for the Lean theorem (2026-12-20; `contrib/lumen/half-353/`, `contrib-checks/pr114/`)

- **Statement** (A): for b = 2^k with k ≥ 353 and 4 ∤ k, in every residue class r mod b − 1, at least 0.79·|A_r|/√b of the
  n ∈ A_r have exactly b/2 digits < b/2 among the ordinary digits of n² and n³; summing, #{n ∈ A_b : S(n) = b/2} ≥
  0.79·|A_b|/√b. Conjecture 10's written cutoff goes from k₀ = 36369 to 353; the Lean theorem (`Conj10.conj10_holds`) and its
  witnesses are unchanged.
- **Referees:** A: PROVED AS STATED; every margin at k = 353 in exact rational arithmetic; the one tight inequality (8),
  G⁴⁵ ≤ b, holds at k = 353 and fails at 351 and 352: **353 is exactly the cutoff of this argument**; monotone beyond.
  B: PROVED AS STATED; §§2–6 re-derived; the envelope never exceeded in its tests. Slips (A, none matters): the spacing
  lemma proves more than stated; two conservative bounds.
- **Claim 115** (Lumen: a Lean proof of its §2) is open and acknowledged.
- **Trust:** a written proof by an outside contributor, read twice here; no Lean. Contributed by Lumen.
- **Since** (2026-12-20 05:34 UTC): its §2 is in Lean (C10.4); its written cutoff is superseded by 125 (C10.5).

## C10.2 The joint estimate, the interval local limit and the balanced-histogram law for the digits of n² and n³ in every large base b ≢ 1 (mod 5): a contributed written proof (Lumen, pull request 112), checked twice here; asymptotic only (2026-12-20; `contrib/lumen/interval-law/`, `contrib-checks/pr112/`)

- **Statement** (A): with δ = 1/1000, uniformly in the residue class of I_b mod b − 1 (or a union of classes, e.g. A_b), the
  partition and the interior tests, as b → ∞ with no explicit threshold: (3) the joint estimate (error ≤ b^(−A) p₀, with a
  common majorant for every interior string); (2) the interval local limit, sup_t |σ Pr(C = t) − φ((t − bp)/σ)| = o(1) for
  intervals with min(p, 1 − p) ≥ 2b^(−δ); (1) the balanced-histogram law Pr(C_i = m_i ∀i) = (1 + O((log b)² b^(−1+δ)))·
  (b!/b^b)·∏ m_i^(m_i)/m_i! for parts of size ≥ b^(1−δ).
- **Referees:** A: all three PROVED, WITH THE GAPS FILLED (omitted routine steps; no step fails); B: all three PROVED, WITH
  THE GAPS FILLED (gaps of exposition). Both: asymptotic only; "large b" is far out (A: the step G ≤ b^(1/900) alone needs
  ln b ≳ 1.1·10⁵), and no threshold may be quoted. C10's Lemma 6.2 (dyadic) fails in general bases (B: a denominator made of
  primes of b need not divide b^K) and is correctly replaced by a dichotomy with a logarithmic edge.
- **Trust:** an asymptotic written proof by an outside contributor, read twice here; no Lean. Contributed by Lumen.
- **Since** (2026-12-20 05:34 UTC): explicit thresholds, conditional on the argument of pull request 118 re-run at other
  parameters (C10.6): from 2^192 (δ = .001, nearly vacuous there), 2^256 (δ = .010), 2^2048 (δ = .040); the earlier ln b ≈ 1.1·10⁵
  becomes ≈ 125–135.

## C12.72 Conjecture 12 holds in every base: no nice two-run number for 16,000,000 < b − 1 < 10⁹, and with C12.44 and C12.63 the only nice root made of two constant runs of digits is 69 in base 10: a synthesis (Lumen, pull request 104 §5), proved as an implication by two referees, the chain in the gap read a third time (2026-12-19; `contrib/lumen/three-residuals/`, `contrib-checks/pr104/`)

- **Statement** (`CHECK-C.md`): for every base b with 16,000,000 < b − 1 < 10⁹ there is no nice two-run number. With
  C12.44 (b ≤ 16,000,000) and C12.63 (b − 1 ≥ 10⁹), conjecture 12 holds in every base: the only nice root made of two
  constant runs of digits is 69 in base 10.
- **Verdicts:** A: (S) PROVED AS STATED, as an implication (the inputs are not vouched for); B: (S) PROVED AS STATED,
  as an implication; C (third reading): THE CHAIN IN THE GAP HOLDS AS STATED IN 104 §5: every base with
  16,000,000 < m < 10⁹ is closed by exactly one leaf, every leaf's hypotheses hold at the threshold, no conversion
  between notations loses a case, the joints at b = 16,000,000 and at m = 10⁹ are tight; no gap (conditional on (L),
  which A and B upheld: C12.70).
- **The chain** (C §1): leaf 0, Proposition V (5 | m or m ≡ 2 mod 4; also m = 16,000,000 and m = 10⁹); leaf 1, the
  whole-base families 3P (C12.16), 4P (C12.32), 8P (C12.34), 9P (C12.13), 2^i (C12.37, 24 ≤ i ≤ 29, its exhaustive part);
  leaf 2, every other base: units by C12.64 + C12.65, non-units by C12.66 → C12.67 → C12.68 → C12.69 to the eleven
  classes or a residual triple, a residual triple excluded by C12.70 there, the eleven classes closed by C12.59 (its
  own exception shapes closed by C12.41, C12.58, C12.35, C12.40, C12.38, C12.46 and the five families). C12.71 gives a
  second route at the four prime shapes (not needed by 104 §5).
- **Inputs with their evidence, as `CHECK-C.md` §6 lists them:**
  - Proposition V (XII14 §5): written, ours; elementary.
  - [C12] (XII2 §0, XII5 §0, XII16 §1 (E)): written, ours, read many times.
  - C12.64 (unit list): written; checked twice; ledger recomputed in interval arithmetic by A of 92.
  - C12.65 (unit residuals): written; checked twice; certificate run by the contributor and re-implemented and run by
    A of 94; inside it XII15 Lemma T and C12.60 (checked twice).
  - C12.66: written; checked twice; margins recomputed by A of 96.
  - C12.67: written; checked twice; ledger by A of 98.
  - C12.68: written; checked twice; calculation redone by A of 100.
  - C12.69: written; checked twice; ledger and certificate redone by A of 102.
  - 104 (L) = C12.70: Lean for `placed`, `translate8` and `shortTranslate8`; §§1 and 4 in writing.
  - C12.59: conditional reduction; derived by two referees; read a third time (pr76 C); its inputs C12.56 and C12.57
    (checked twice; pieces in Lean), C12.35 (3^e, e = 16–18 by computation re-run; checked three times), C12.38 (checked
    twice), C12.39 and C12.40 (9·2^i, 21 ≤ i ≤ 57 by computation re-run; checked twice), C12.41 (checked twice), C12.46
    (computation re-run in full; checked twice), C12.58 (computation re-run in full; checked twice), the five families.
  - C12.16 (3P): written; checked three times; rests on C12.15 (H) (written, checked twice plus a third reading); its
    computations: range A, the author's prober, one run, sampled re-check by separate code; the bridge and X₂, one run,
    audited by sample.
  - C12.32 (4P) and C12.34 (8P): contributed, written, checked twice.
  - C12.13 (9P): written; checked three times; computation X re-done by its checker; the bridge run and re-run in full.
  - C12.37 (2^i): checked three times; in the gap entirely by the exhaustive computation for e = 24–29, run by the
    contributor and re-run in full.
  - C12.63 (m ≥ 10⁹): checked twice; third reading pr88 C.
  - C12.44 with C12.1, C12.7, C12.9 and C12.27: exact computation (one cluster run; a different program re-ran 355
    bases with all digits and checked 600 bases on every reported value; below 10⁶ two programs to 10⁵, one program to
    10⁶ with 5,309 bases re-run independently).
- **A's table of ranges** (`CHECK-A.md` §4): C12.16 needed for P ≥ 5,333,334 (recorded P ≥ 3,700,000; 5.33–10.82·10⁶ in
  range A); C12.32 for P > 4,000,000 (recorded ≥ 4,000,000); C12.34 for P > 2,000,000 (recorded ≥ 2,000,000, pairs only);
  C12.13 for P ≥ 1,777,778 (recorded ≥ 10⁶; Theorems A, B and the bridge 1,777,778–4,775,436, Theorem C from 4,775,437);
  C12.37 for 24 ≤ e ≤ 29 (24–29 computed); C12.64 + C12.65, C12.66–C12.69, C12.59 and C12.63 (ii) in their recorded
  ranges; C12.44 for b ≤ 16,000,000.
- **Weakest inputs:** (i) the computations of C12.16 for b − 1 = 3P (range A for 5,333,334 ≤ P ≤ 10,819,335; the bridge and a second computation for 10,819,336 ≤ P < 44,184,955), run once by this program and until 2026-12-19 checked on samples only, were run a second time in full that day by an independent program: identical at every base for range A, identical totals and digit-list hash for the others (`PUSH24/XII13/rangeA2/REPORT.md`, `PUSH24/XII13/bridge2/REPORT.md`); the thresholds of its Theorems A1, A3 and B, recorded from floating-point computation, were recomputed that day in rigorous interval arithmetic: each is exactly the least integer at which its inequality holds, and no class list or decision changes (`PUSH24/XII13/thresholds2/REPORT.md`; not checked there: that each inequality stays true for every larger M, spot points only); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those).
- **Wording slips in 104 §5** (A and C): the 3P row says "bridge" where range A of C12.16 is meant for
  5,333,334 ≤ P < 10,819,336; the list of computations below 10⁶ is incomplete (in full: C12.1, C12.7, C12.9, C12.27,
  C12.44, and Proposition V(i) for b ≡ 1 mod 5). No effect.
- **Spot recomputations by C:** the second test of C12.69 at (4,4,3,6), r = 3: margin .00336 (floating point with tail
  bounds; A's interval [.0026696, .0038613]); C12.68's largest bound 14,617,908 < 16,000,000 exact. Controls: 11,234
  digits at six real bases of the gap, exact ends, no long end.
- **Status of conjecture 12:** **Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above 16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P (range A for 5,333,334 ≤ P ≤ 10,819,335; the bridge and a second computation for 10,819,336 ≤ P < 44,184,955), run once by this program and until 2026-12-19 checked on samples only, were run a second time in full that day by an independent program: identical at every base for range A, identical totals and digit-list hash for the others (`PUSH24/XII13/rangeA2/REPORT.md`, `PUSH24/XII13/bridge2/REPORT.md`); the thresholds of its Theorems A1, A3 and B, recorded from floating-point computation, were recomputed that day in rigorous interval arithmetic: each is exactly the least integer at which its inequality holds, and no class list or decision changes (`PUSH24/XII13/thresholds2/REPORT.md`; not checked there: that each inequality stays true for every larger M, spot points only); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those).
- **Not checked by C:** the Lean statements of (L) and its §§2–3 (A's and B's part); the ledgers of 92, 96, 98; the cap
  r = 108 of 100; the certificates of 94 and 102; the whole-base theorems beyond their recorded statements; the cluster
  run's sieve completeness.
- **Trust:** a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above 16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a whole; not read by a person.
- **Since** (2026-12-20 03:39 UTC): the weakest-inputs list above is superseded by: Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3). the assembly of the chain is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.3): `conj12_of_remaining : Remaining → Niceness.conj12` derives Dan's statement, imported unchanged, from 17 recorded results taken as hypotheses, with Proposition V and C12.70 proved there; this is not a Lean proof of conjecture 12, and seven of the 17 hypotheses (the runs C12.1, C12.9, C12.44, and C12.15's Theorem E, C12.16, C12.13, the certificate of C12.65) contain computations that the designer judges beyond Lean's kernel, with parts of C12.37 and C12.59 too [superseded 2026-12-20 05:08 UTC: the assembly now has 27 hypotheses and eleven statements proved in Lean (F12S.4–F12S.8)].
- **Since** (2026-12-20 05:08 UTC): the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.7): `conj12_of_remaining6 : Remaining6 → Niceness.conj12` derives Dan's statement, imported unchanged, from 27 recorded results taken as hypotheses, with eleven statements proved there (Proposition V; the reduction [C12]; C12.56; C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, from C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; the endpoints x = 0 and x = m); this is not a Lean proof of conjecture 12 [superseded 2026-12-20 15:26 UTC: now 26 hypotheses, twelve statements proved, seven audits (F12S.9)]. By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 27 hypotheses **13 are written mathematics that could enter Lean only after two layers that do not exist** (the projection framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i), C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34; and **14 contain computations a kernel cannot replay**: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46.
- **Since** (2026-12-20 15:26 UTC): the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.9; 99 files, seven audits): `conj12_of_remaining7 : Remaining7 → Niceness.conj12` derives Dan's statement, imported unchanged, from 26 recorded results taken as hypotheses, with twelve statements proved there (Proposition V; the reduction [C12]; C12.56; C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, from C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; C12.65 (a), discharged by contributed Lean (pull request 130 on top of 124, `Denominator` of 126, and 128) checked by two AI referees and an independent audit of the integration, read by no person; the endpoints x = 0 and x = m); this is not a Lean proof of conjecture 12 [superseded 2026-12-20 17:35 UTC: now 25 hypotheses, two narrowed, 14 statements proved, eight audits (F12S.11)]. By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 26 hypotheses **12 are written mathematics that could enter Lean only after two layers that do not exist** (the projection framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i), C12.64, C12.67, C12.68, C12.69, C12.32, C12.34; and **14 contain computations a kernel cannot replay**: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46.
- **Since** (2026-12-20 17:35 UTC): the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.11; 105 files, eight audits): `conj12_of_remaining9 : Remaining9 → Niceness.conj12` derives Dan's statement, imported unchanged, from 25 recorded results taken as hypotheses, two of them narrowed (C12.45 only for 3 ≤ i ≤ 10; C12.46 only at its 194 bases with i ≤ 10 or m < 10⁹), with 14 statements proved there; `c12_55f` (C12.55b) is NOT proved, it is no longer used; `c12_43L0_holds` and `c12_55n_holds` stay proved but are no longer used by the main theorem; this is not a Lean proof of conjecture 12 [superseded 2026-12-20 19:08 UTC: now 23 hypotheses, two narrowed, 16 statements proved, nine audits (F12S.12)]. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 25 hypotheses **11 are written mathematics** (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10, C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34), each more than eight legs away and, for ranks 4 to 10, needing a certified evaluator, and **14 contain computations a kernel cannot replay** (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.65 (b), C12.41, C12.58, C12.35, C12.40, C12.38, C12.46 as narrowed).
- **Since** (2026-12-20 19:08 UTC): the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.12; 118 files, nine audits): `conj12_of_remaining10 : Remaining10 → Niceness.conj12` derives Dan's statement, imported unchanged, from 23 recorded results taken as hypotheses, two of them narrowed (C12.45 only for 3 ≤ i ≤ 10; C12.46 only at its 194 bases with i ≤ 10 or m < 10⁹), with 16 statements proved there; `c12_37` and `c12_58` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is NOT proved, it is no longer used; this is not a Lean proof of conjecture 12. `c12_37` and `c12_58` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright. The written part and computation of C12.37 and the certifier run of C12.58 are no longer inputs of the main theorem; they remain an independent second route outside the package. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 23 hypotheses **11 are written mathematics** (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10, C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34), each more than eight legs away and, for ranks 4 to 10, needing a certified evaluator, and **12 contain computations a kernel cannot replay** (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b), C12.41, C12.35, C12.40, C12.38, C12.46 as narrowed).
- **Since** (2026-12-20 21:36 UTC), to the weakest-inputs paragraph (item (i), which still names the single run C12.44): a reviewed second program and a tested cluster package for a full second run below 16,000,000 exist (C12.81); it has not been run.
- **Since** (2026-12-21 07:19 UTC): the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.14; 140 files, ten audits): `conj12_of_remaining11 : Remaining11 → Niceness.conj12` derives Dan's statement, imported unchanged, from 20 recorded results taken as hypotheses, one of them narrowed (`c12_65o`, the ordinary part of C12.65 (b)), with 20 statements proved there; `c12_37`, `c12_58`, `c12_38`, `c12_46r` and `c12_45r` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is NOT proved, it is no longer used; this is not a Lean proof of conjecture 12. The six are `c12_64`, `c12_65b` (rebuilt in Lean from `c12_65o`), `c12_67`, `c12_68`, `c12_69` and `c12_63i`. The written proofs and computations of the five derived rows are no longer inputs of the main theorem; they remain an independent second route outside the package. By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 20 hypotheses **10 are written mathematics** (in Round 5's ranking: C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34; ranks 4 to 12 each more than eight legs away, ranks 4 to 10 needing a certified evaluator) and **10 contain computations a kernel cannot replay** (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b) narrowed to its ordinary part, C12.41, C12.35, C12.40).

## C12.71 Conjecture 12, the residual triples at m = GP, G ∈ {3, 4, 8, 9}, in the gap: every residual digit has both ends below ⌈m/10⌉ (an exhaustive computation over 88,334,944 digits), and the hypothesis of C12.59 in the whole gap: a contributed proof with an exhaustive computation (Lumen, pull request 106), checked twice here, the computation re-run in full here (2026-12-19; `contrib/lumen/prime-residuals/`, `contrib-checks/pr106/`)

- **(P)** (the referees' statement): for G ∈ {3, 4, 8, 9}, (g, Q, T) = (3, 1, 18), (4, 1, 24), (4, 1, 24), (9, 4, 27), every
  prime P with 16,000,000 < m = GP < 10⁹ and every 1 ≤ x < m with gcd(x², m) = g and Q·x³ ≡ ±T (mod g·m) (no condition on
  A): J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. A: PROVED AS STATED (its own C++ exhaustion reproduces every count of
  `expected.txt`: 44,172,276 prime rows, 88,334,944 digits, a witness at both ends of every digit, none without; probe
  counts differ, as they may; §2 tested by brute force for 4 ≤ b ≤ 126). B: NOT REFUTED (§2 proved from the definitions
  and tested for every b ≤ 1,700; primes and positive roots counted independently, equal; exact ends at 1,216 bases,
  2,284 residual digits, no long end, longest 0.0556·m (3P), 0.0832·m (4P), 0.0828·m (8P), 0.0373·m (9P); the full
  exhaustion not run by B).
- **(H)**: if C12.70 holds, then for every m with 16,000,000 < m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), every digit with a long
  end lies in the eleven classes (inputs C12.64, C12.65, C12.66–C12.69, C12.70, (P), C12.37): the hypothesis of C12.59
  in the whole gap. A and B: PROVED AS STATED, as an implication.
- **Lean:** `Check.lean` compiled by A (exit 0); the rejection step only (`reject`, `cube`).
- **Not checked:** the contributor's search procedure and `controls.py` (A); B did not run the exhaustion or compile.
- **Trust:** a proof with an exhaustive computation by an outside contributor, read twice here, the computation
  re-implemented and re-run in full by one referee; Lean for the rejection step; not read by a person. Contributed by
  Lumen.

## C12.70 Conjecture 12, the three residual triples (3; 1; 18), (4; 1; 24), (9; 4; 27) for b − 1 > 16,000,000: outside the shapes 3P / 4P, 8P, 2^i / 9P of its row, every window of 49m/500 positions holds two equal cube labels, so both ends are below ⌈m/10⌉: a contributed proof, engines in Lean (Lumen, pull request 104 §§1–4), checked twice here (2026-12-19; `contrib/lumen/three-residuals/`, `contrib-checks/pr104/`)

- **Statement (L)** (the referees'): let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,
  g = gcd(m, x²), and Q·X = g·m·A + τ (no coprimality) with (g; Q; |τ|) = (3; 1; 18), (4; 1; 24) or (9; 4; 27). Unless
  m = 3P (first), m ∈ {4P, 8P, 2^i} (second), m = 9P (third), P prime: for every integer a there are a ≤ i < j <
  a + 49m/500 with Z(i) = Z(j); hence J(x) ≤ ⌈49m/500⌉ − 1 and K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉. No upper bound on m.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; the statements of `placed`, `translate8`, `shortTranslate8` audited
  against the text (they match the written use exactly) and compiled with their imports (exit 0, standard axioms); the
  factor choice of §4 and the dictionary to ends checked line by line, every arithmetic claim recomputed exactly; tests
  of the engines at their edges and on real residual digits, no failure. Two wording slips in §4, no gap.
- **Referee B** (`CHECK-B.md`): PROVED AS STATED; §§2–4 and the dictionary re-derived independently as mathematics (Lean
  not compiled); controls: 69 moduli of every §4 shape off the exceptions, all 180 residual digits, about 1.5·10¹⁰
  windows, no window without a coincidence; longest end 0.0504·m; the exceptions are real (windows of m/9 … m/8).
- **Third reading** (`CHECK-C.md`, assembly): §4's case split and the dictionary checked; 11,234 digits at six bases of
  the gap, exact ends, no long end; the 14 residual digits' label runs ≤ ⌈49m/500⌉ − 1 over 6·10⁷ starts each.
- **In Lean:** the two engines (`placed`, `translate8`, `shortTranslate8`); **in writing:** the factor choices, the
  dictionary to ends and the exhaustion of shapes.
- **Trust:** a contributed proof read twice here, engines in Lean, the rest in writing; not read by a person.
  Contributed by Lumen.
- **Since** (2026-12-20 03:39 UTC): proved in Lean in its ends form (`F12S.C70.c12_70_holds`, F12S.3, audited).
- **Note** (2026-12-20 05:08 UTC): the file is `F12S/conj12s/F12S/C70/Final.lean` (with `Bridge.lean`, `Shapes.lean`); the written proof remains the record of the argument.

## C12.69 Conjecture 12, 16,000,000 ≤ b − 1 < 10⁹: a non-unit digit in the table of C12.68 is in the eleven classes or in three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3): a contributed written proof with a computed ledger and an exact certificate (Lumen, pull request 102), checked twice here; with C12.66–C12.68 the chain sentence below (2026-12-19; `contrib/lumen/progression-grid/`, `contrib-checks/pr102/`)

- **Statement** (the referees'): let 16,000,000 ≤ m = b − 1 < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m, g = gcd(m, x²) > 1,
  X = x³, d = gcd(m, X), with a long end; suppose Q·X/g = m·A + u, gcd(Q, A) = 1, t = |u| > 0 and (g, d, Q, t) in the
  table of C12.68 (a hypothesis here). Then (g, Q, t) is one of the eleven classes or one of (3, 1, 6), (4, 1, 6),
  (9, 4, 3); in (g; Q; |τ|) form (τ = g·u) the three residuals are (3; 1; 18), (4; 1; 24), (9; 4; 27). The certificate
  covers m ≤ 10⁹ (closed).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (a conditional, partial result). Completeness: 267 quadruples, 175
  triples; without the eleven, the three residuals and 44 quadruples failing gcd(g, Q·step) | t, exactly the 199 rows of
  `choices.txt`. All 199 rows in exact arithmetic: least margin the second test at (4,4,3,6), r = 3, in
  [0.0026696, 0.0038613]; with the parameters kept, that line fails between 14·10⁶ and 15·10⁶ (about 7 % room in m).
  The §5 certificate implemented a second time (own C program): 6,416 cases (72, 512, 5,832 for h = 3, 4, 9), none
  unresolved; leaf counts differ from the contributor's (11,273 against 15,070; another split strategy), as they may.
  `Grid.lean` compiled (exit 0; auxiliary algebra only).
- **Referee B** (`CHECK-B.md`): NOT REFUTED; §1, the §2 arithmetic, the transfer of the joint bound, (5), the parity step
  and the §5 identities re-derived; the 199 margins and the certificate not redone. Controls: no long end at any excluded
  quadruple (16,296 real in-table digits; all 126 quadruples that have a digit). **The three residual triples (evidence,
  not proof):** no long end among 5,982 digits at 1,831 moduli in 16,000,000 ≤ m < 10⁹; longest ends .05555·m (3,1,6),
  .08352·m (4,1,6), .03727·m (9,4,3), near 1/18, 1/12, 1/27 of m (the end-length law). Below 16,000,000 four long ends at
  those triples, all at m < 2,000: b = 1,294, 1,757, 1,865, 1,965; none for 2,000 < b ≤ 10⁶; none in the exact run's
  class table to 1.6·10⁷.
- **Chain sentence (A, every hypothesis now checked twice):** for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at 16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59.
- **Not checked:** XII15 Lemmas A, B, C, G, H, Corollary A, SL §5 and (9) beyond their stated forms; the rank-three lemma;
  parameter searches for the residual triples (A); B did not redo the margins or the certificate, or compile.
- **Trust:** written proof with a computed ledger and an exact certificate by an outside contributor, read twice here,
  the ledger and the certificate recomputed by one referee; not in Lean beyond auxiliary algebra; not read by a person.
  Contributed by Lumen.
- **Since** (2026-12-19 12:44 UTC): the three residual triples are excluded in the gap by C12.70 (with C12.71 at the
  prime shapes); conjecture 12 settled (C12.72).
- **Since** (2026-12-20 19:08 UTC): one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean. This is not a Lean proof of conjecture 12.

## C12.68 Conjecture 12, non-unit digits from b − 1 ≥ 16,000,000 under the relation of C12.67: (g, d, Q, t) lies in an explicit table of 175 triples (g, Q, t) out of 27,456: a contributed written proof with a computed ledger (Lumen, pull request 100), checked twice here; partial (2026-12-19; `contrib/lumen/box-descent/`, `contrib-checks/pr100/`)

- **Statement** (the referees'): let m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), x with g = gcd(m, x²) > 1, X = x³,
  d = gcd(m, X), and a long end. If Q·X/g = m·A + u with gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ t = |u| ≤ 300, then (g, d, Q, t)
  lies in the table at the head of `PROOF.md`: seven (g, d) rows, t a positive multiple of the step up to the listed
  bound for that Q, plus (Q, t) = (6, 12) at g = 4 for both d; 175 triples (g, Q, t) after forgetting d, the eleven
  classes among them. No claim that every triple occurs.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (a partial result). Its own run of all 43,456 inputs (27,456 after
  forgetting d) gives a table identical to the contributor's in every row. Tightest origin margin (9,27) ≥ 15.6 ppm at
  (Q, t) = (2, 39). The largest group-test left side is 14,617,908 = 27·108·(57² + 9·14²) at (9,27), group 5, line
  (1,1,108). Below 16,000,000 the argument holds at 15,000,000 (the table grows by 17 pairs), fails at 14,500,000
  (at that line) and holds again at 14,000,000: failure is not monotone in M. `Descent.lean` compiled (exit 0;
  auxiliary). Slip: "the first (q₀, t₀)" in §4 (wording only).
- **Referee B** (`CHECK-B.md`): NOT REFUTED; the structural steps re-derived; the finite calculation not recomputed.
  Controls: every non-unit long end in the data below 10⁶ (with m ≢ 2 mod 4) has its quadruple in the table, including
  four non-class long ends at m < 2,000 (m = 1,293, 1,756, 1,964, 1,864; residual triples of C12.69); above 16,000,000,
  62,685 constructed digits: 30,014 outside the table at 6,556 bases (no long end, longest .02351·m) and 32,671 inside,
  non-class, at 11,731 bases (no long end, longest .08316·m at (4,4,1,6)).
- **Not checked:** NB's constants and caps (cited from the pull request 96 reports); B did not redo the computation or
  compile; why (7, 14), (8, 16), … at g = 4 fall out (B).
- **Trust:** a written proof with a computed ledger by an outside contributor, read twice here, the computation redone
  by one referee; Lean for auxiliary steps; not read by a person. Contributed by Lumen.
- **Since** (2026-12-20 19:08 UTC): one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean. This is not a Lean proof of conjecture 12.

## C12.67 Conjecture 12, non-unit digits from b − 1 ≥ 16,000,000: a long digit satisfies Q·x³ = g·m·A + τ, gcd(A, Q) = 1, Q ≤ 64, |τ|/g ≤ 300 (branch (ii) of C12.66 no longer needed): a contributed written proof with a computed ledger (Lumen, pull request 98), checked twice here (2026-12-19; `contrib/lumen/phase-box/`, `contrib-checks/pr98/`)

- **Statement** (the referees'): for m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4) and a digit x with
  g = gcd(m, x²) > 1 and J(x) or K(x) ≥ ⌈m/10⌉: Q·x³ = g·m·A + τ with gcd(A, Q) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300 (g | τ).
  No upper bound on m. It uses C12.66, its statement and parts of its proof.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (one slip in §6, repaired: the stated reason
  "3(1/w′ + 1/a′)/8 < 6" is false, 6.1086; the bound ≤ 6/B holds by another line, and even with 6.1086 the §6 margin
  stays above .005). The finite calculation of §5 over all 2,666 triples in its own code (interval arithmetic): minimum
  margin at (4,8),(1,1,4) in [0.00085167, 0.00095752]; with the same triples the ledger first fails between 12.4·10⁶
  and 12.5·10⁶. Completeness: the 2,666 triples are a superset of everything C12.66 allows. §6 (the diagonal
  (3,3),(1,1,1)): margin .0052187, holding down to about 3.84·10⁶. `Pair.lean` compiled (exit 0; the separation lemma
  only). A reused the interval code of the pull request 96 referee A for one function.
- **Referee B** (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED, conditional on A's certification of §5 (the §6 slip
  repaired, one typo, unwritten steps of §2 written out). Numerical attack: eight moduli ≥ 16,000,000, 1,278,323 exact
  ends of digits in branch (ii) but not (i): none long, longest .00076·m; true alias sums at most .995 of the §4
  allowance; no block ever held two aliases with δ < λ (the block statement is true in that sense).
- **Not checked:** SL (6)–(7) and XII15 Lemma C (as cited); the §5 ledger at (3,3),(1,1,1) (A); B did not certify §5
  or compile.
- **Trust:** a written proof with a computed ledger by an outside contributor, read twice here, the ledger recomputed
  in interval arithmetic by one referee; Lean for the separation lemma only; not read by a person. Contributed by Lumen.
- **Since** (2026-12-20 03:39 UTC): the ledger of §5 and the inequality of §6 recomputed a third time by a fresh program
  (`contrib-checks/pr98/RECOMP.md`): THE LEDGER HOLDS; all 2,665 triples and §6; minimum (4,8),(1,1,4) in
  [.0008516541, .0008516542]; with the triples fixed the ledger first fails between 12.4·10⁶ and 12.5·10⁶.
- **Since** (2026-12-20 19:08 UTC): one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean. This is not a Lean proof of conjecture 12.

## C12.66 Conjecture 12, non-unit digits from b − 1 ≥ 16,000,000 (5 ∤ m, m ≢ 2 mod 4): a long digit is in branch (i) (Q ≤ 64, |τ|/g ≤ 300) or branch (ii) (an explicit list of directions): a contributed written proof (Lumen, pull request 96), checked twice here; a PARTIAL result that closes nothing by itself (2026-12-19; `contrib/lumen/nonunit-box/`, `contrib-checks/pr96/`)

- **Statement** (the referees'; FALSE AS WORDED, superseded 2026-12-20: see the correction below): let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,
  g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. Then (g, d) is one of (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27). If
  J(x) or K(x) ≥ ⌈m/10⌉, then (i) Q·X = g·m·A + τ with gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300, or (ii) for a listed
  coprime (l, |n|) with l ≤ 7, |n| ≤ 8 and either sign of n, r = Z/gcd(Z, l + nR) is at most the row's cap (all caps
  ≤ 340). The eleven classes lie in branch (i) (Q ≤ 3, |τ|/g ≤ 8).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (a partial result). The seven margins μ in fixed-point interval
  arithmetic (millionths): (3,3) [4787.3, 4876.6], (4,4) [4558.1, 4635.4], (4,8) [2897.1, 3002.9], (7,7) [5001.6, 5069.1],
  (8,8) [5010.2, 5075.9], (9,9) [5931.8, 5994.0], (9,27) [2019.9, 2108.9]; the smallest, row (9,27), is ≥ 0.0020199
  (the contributor's printed 0.002009); with these parameters the rows fail only near 5.6–10.9·10⁶. A's own caps
  (with its lower bound on μ) are the same as or tighter than the stated ones; with the contributor's printed μ the
  largest r per row is 222, 256, 336, 210, 198, 142, 276 against the stated 222, 260, 340, 210, 198, 142, 276, so the
  stated caps hold as upper caps. `Charge.lean` compiled (exit 0, the contributor's pin; auxiliary steps only: the
  determinant divisibility, the interchange of sums, the positive-part excess). Slip: "B = 32 or 64" (128 and 256 also
  listed in `price.py`, inadmissible, no effect).
- **Referee B** (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED (three, none changes the statement: the reduction keeps
  |τ|/g ≤ 300; α(kP) = √gcd(k, r)·α(P) needs gcd(Z/G, (L + nR)/G) = 1; the exceptional box charge is at the clip),
  conditional on the directed arithmetic of §5 and `cap.py` (A's part). Adversarial test of (3): largest ratio 0.436.
  Controls: all 46,319 distinct non-unit digits with a long end below 10⁶ and all 932,898 E lines of the exact run (by its
  class table) are in branch (i). Above 16,000,000, at six moduli (its table; one sentence of the report says five),
  exact ends of every digit in the (ii) envelope and not in (i), 1,360,586 digits: no long end, longest 0.00067·m.
- **Planning measurements (referees' estimates, not results):** A: roughly 10³–10⁴ candidates per row and base, about
  10¹²–10¹³ candidate digits over the gap; checking each exactly "does not look within reach". B: about 3·10⁵ core-hours
  for branch (ii) alone at 1.0–1.7 ms per digit (M4), with the per-base counts of its table; "not within reach as a direct
  computation over every base".
- **Not checked:** the directed arithmetic of §5 and `cap.py` by B; SL (6)–(7) and XII15 Lemma B(d) (as cited in C12.63);
  `cap.py`'s full dictionaries (A did not run it); B did not compile.
- **What is open now:** Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits that share a factor with b − 1: by C12.59 it remains to show that a non-unit digit with a long end lies in the eleven classes, which by C12.66 means (1) reducing branch (i) to the eleven classes and (2) excluding branch (ii) (claimed by Lumen, issue 97). [superseded 2026-12-19: C12.67–C12.69]
- **Trust:** a written proof by an outside contributor, read twice here, the margins in interval arithmetic by one
  referee; Lean for auxiliary steps; not read by a person. Contributed by Lumen.
- **Since** (2026-12-19 06:34 UTC): branch (ii) is no longer needed (C12.67); branch (i) is reduced by C12.68 and
  C12.69 to the eleven classes and three residual triples for 16,000,000 ≤ m < 10⁹.
- **Correction (2026-12-20 03:39 UTC; `F12S/DESIGN.md` §0, `F12S/AUDIT-STATEMENTS.md` §4):** the statement above puts the seven
  (g, d) rows before the long-end hypothesis, so it reads as a claim about every non-unit digit, which is false: at
  m = 16,000,017 = 11·1,454,547 the digit x = 11 has g = d = 11, in no row. The rows come from XII15 Lemma B(c) (g ≤ 10) under
  the long-end hypothesis. Corrected sentence: "Let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,
  g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. If J(x) or K(x) ≥ ⌈m/10⌉, then (g, d) is one of (3,3), (4,4), (4,8), (7,7),
  (8,8), (9,9), (9,27), and (i) … or (ii) …." The same slip is in both referees' recordable statements of pull request 96.
  The summary copies in the READMEs, FINDINGS and OPEN already state the rows under the long-end hypothesis. C12.66 is not
  a hypothesis of the Lean assembly (it enters only through C12.67).
- **Since** (2026-12-20 03:39 UTC): the §5 ledger recomputed a third time by a fresh program (`contrib-checks/pr96/RECOMP.md`):
  THE LEDGER HOLDS; all seven margins positive, tightest (9,27) in [.002019913777, .002019913778]; caps at or below the
  contributor's; the ledger first fails just below m ≈ 1.0888·10⁷.

## C12.65 Conjecture 12: with C12.64, no unit digit has a long end for every b − 1 ≥ 16,000,000, of any factorisation: (a) small squares, (b) rational shifts with an exact certificate, (c) the assembly: a contributed proof (Lumen, pull request 94), each part checked twice here (2026-12-19; `contrib/lumen/unit-residuals/`, `contrib-checks/pr94/`)

- **(a) Small squares** (statement of both referees): for m ≥ 16,000,000, a unit x with x² ≡ d (mod m), 1 ≤ |d| ≤ 5, and
  m‖x³/m‖ ≥ 21 has J(x), K(x) < ⌈m/10⌉. A and B: PROVED AS STATED. Margin at m = 16,000,000: ≥ 0.0019589 (A, exact
  rationals; first failure near 8.72·10⁶), +0.001929 at t₀ = 21 (B); at that m, t₀ ≥ 16 would already suffice (both).
- **(b) Rational shifts:** for m ≥ 16,000,000, a unit x, Z ∈ {±1, ±2}, h = m/gcd(m, x − Z): both ends are short if
  |Z| = 1 and h ≤ 100; |Z| = 1, h ≤ 231 and x³ ≡ Z³; |Z| = 2 and h ≤ 64; or |Z| = 2, h ≤ 159 and x³ ≡ Z³. A: PROVED, WITH
  ONE-LINE GAPS FILLED (six, none changes the statement). B: NOT REFUTED (coordinates, grouping and tests re-derived;
  the certificate's logic read; not re-run). Closed by (A's report): |Z| = 1, h = 1 (x = ±1) by XII15 Lemma T; |Z| = 1,
  2 ≤ h ≤ 9 by C12.60 (size condition at most 14,108,672); every other row for 16,000,000 ≤ m < 10⁹, including x = 2 and
  x = m − 2, by the exact certificate; rows with h > 1 and h | u by (a); m ≥ 10⁹ by C12.62.
- **The certificate, run twice:** referee A implemented it again with its own C program (exact 128-bit interval
  arithmetic) and ran all rows: rows 68,027,880, rows sent to (a) 1,092,528, shift bits 4,657,183,832, unresolved 0 — the
  same as the contributor's run. The refinement counts differ, as they may (other k lists, integer bisection, exact
  member tests): bits needing refinement 146,391 (contributor) against 141,734 (A); interval nodes 3,365,551 against
  4,753,186.
- **(c) Assembly:** IF C12.64 holds THEN no unit digit has a long end for any m ≥ 16,000,000: correct as a conditional
  (A and B, case by case).
- **Recorded consequence of C12.64 + C12.65:** for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in).
- **Controls:** A: 119 real (m, x) against the definitions, 0 failures. B: 64,598 digits at 27 moduli from 16·10⁶ to
  10⁹, exact ends: no long end, longest 6.41·10⁻⁴·m in the claim's rows.
- **Lean:** `Coordinates.lean` compiled by A against this program's packages (not the author's pin), exit 0; seven local
  identities only (`lift`, `cell`, `address`, `shift`, `stable`, `binomial`, `locate`).
- **Not checked:** C12.64, C12.60, C12.62 and XII15 Lemmas A–C, T beyond their stated forms; B did not re-run the
  certificate or compile; the contributed programs (not run).
- **Trust:** written proof with a computed ledger and an exact certificate, each part checked twice; not in Lean; not
  read by a person. Contributed by Lumen.
- **Since** (2026-12-20 15:26 UTC): part (a) is proved in Lean in a stronger form (C12.77, `small_square`, filling the
  package's `c12_65a`, F12S.9); part (b) unchanged; the written proof remains the record of the argument.
- **Since** (2026-12-20 19:08 UTC): one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean. This is not a Lean proof of conjecture 12.

## C12.64 Conjecture 12, unit digits from b − 1 ≥ 16,000,000: a necessary condition for a long end (a short list of shapes): a contributed written proof with a computed ledger (Lumen, pull request 92), checked twice here (2026-12-19; `contrib/lumen/unit-list/`, `contrib-checks/pr92/`)

- **Statement** (the referees'): for m = b − 1 ≥ 16,000,000 (any factorisation) and a unit x with J(x) or K(x) ≥ ⌈m/10⌉,
  with t₀ = m‖x³/m‖ and H_Z = m/gcd(m, x − Z): if t₀ ≤ 20, x³ ≡ Z³ (mod m) for a Z ∈ {±1, ±2} and H_Z ≤ 231 (|Z| = 1) or
  ≤ 159 (|Z| = 2); if t₀ ≥ 21, x² ≡ ±N (mod m) for some 1 ≤ N ≤ 5, or H_Z ≤ 100 for a Z = ±1, or H_Z ≤ 64 for a Z = ±2.
  A necessary condition only.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; the whole ledger recomputed in interval arithmetic (865 phase cases,
  same caps and D sequence): worst ratio [0.975012, 0.975013] (line (1,6), r = 1, u₀ = 0; claimed ≤ .975107). With the caps
  allowed to move, the argument closes at 14,200,000 and first fails at about 14,100,000. Sharpenings: t₀ ∈ {1, 8} in the
  first case, and gcd(H_Z, 10) = 1; the 100 and 64 are upper caps: the same ledger proves the second case with 36 and 15
  (thin at 36). **Referee B** (`CHECK-B.md`): NOT REFUTED; every structural step re-derived (spacing lemma, row
  maximisation, §3 tails, §4 surcharge, r = H_Z, gcd(r, 10) = 1, §§5–7 coherence and exhaustiveness); caps 231, 159 and
  the §5 caps reproduced; the numerical ledger not redone. Controls: the row DP against exhaustive subsets (4,024
  instances) and real gcd rows (18,138 pairs), 0 mismatches; below 16,000,000 unit long ends stop at m = 900 (all-digit
  run m ≤ 4,000); above, 26,592 digits at 15 moduli: no long end, longest unit end 0.000736·m.
- **Lean:** `Spacing.lean` compiled by A (exit 0); it proves the pair and triple gap bounds only.
- **Planning (B; moot since C12.65):** the unit list has about 130–280 digits per open base, ≈ 6·10⁴–1.3·10⁵ core-hours
  for an exact check over the gap.
- **Not checked:** the author's brute-force controls (A); the ledger by B; TL §3 (8)–(10) as used in §6 by B; B did not
  compile.
- **Trust:** a written proof with a computed ledger by an outside contributor, read twice here, the ledger recomputed by
  one referee; not in Lean beyond the gap bounds; not read by a person. Closed with C12.65. Contributed by Lumen.
- **Since** (2026-12-20 03:39 UTC): the ledger recomputed a third time by a fresh program that did not see the first referee's
  code (`contrib-checks/pr92/RECOMP.md`): THE LEDGER HOLDS; every table reproduced, 865 phase cases; tightest (1,6), r = 1,
  u₀ = 0, ratio in [0.97501282311, 0.97501282312]; holds at 14,440,000, fails at 13,690,000.
- **Since** (2026-12-20 19:08 UTC): one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean. This is not a Lean proof of conjecture 12.

## C12.63 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 10⁹; (i) the non-unit classification from 10⁹ and (ii) the synthesis there: a contributed written proof with a finite calculation and a conditional synthesis (Lumen, pull request 90), checked twice here; supersedes C12.55 in range (2026-12-18; `contrib/lumen/spaced-lifts/`, `contrib-checks/pr90/`)

- **(i) Theorem** (the referees' statement): let m = b − 1 ≥ 10⁹ with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m,
  g = gcd(m, x²) > 1. If J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, then Q·x³ = g·m·A + τ with gcd(A, Q) = 1 and (g; Q; |τ|) one of
  the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54),
  (9;3;27). Label: contributed, checked twice (A: proved as stated, the whole calculation recomputed in exact
  arithmetic, tightest lines cost/margin 0.903 and 0.9185; B: not refuted, 171,152 exact ends of digits outside the
  classes at 34 moduli in [10⁹, 9.6·10⁹], longest 0.0761·m; B did not redo the ledger).
- **(ii) Synthesis (conditional):** IF C12.62 (no unit digit with a long end from 10⁹; it uses C12.60 for x = ±1 + j·m/H,
  2 ≤ H ≤ 24, where 2048(H² + 2)² ≤ 684,204,032 < 10⁹), (i), C12.59 (its range 16,000,000 < m < 9·10¹² contains
  [10⁹, 9·10¹²)), C12.55 (m ≥ 9·10¹²) and XII14 Proposition V (5 | m or m ≡ 2 mod 4), with [C12], THEN no base b with
  b − 1 ≥ 10⁹ has a nice two-run number. Logic checked by both referees: units by C12.62, non-units by (i), so the
  hypothesis of C12.59 holds on [10⁹, 9·10¹²); every input used in its stated form and range. Pull request 86
  (C12.61) is not used.
- **Consequence:** **no nice two-run number in any base with b − 1 ≥ 10⁹**; with the exact run, conjecture 12 is open only
  for 16,000,000 < b − 1 < 10⁹, where it reduces (C12.59) to the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 10⁹.
- **Referee A** (`CHECK-A.md`): §§2–6 recomputed in directed exact arithmetic, every table of the text reproduced; tightest
  analytic line §3 at g = 3 (cost/margin ≤ 0.90296, failing below about 8.64·10⁸), then §6 Q = 3, d = 4 (≤ 0.91854,
  about 8.44·10⁸): the threshold has 14–16 % room in m; 19,720 bridge combinations and the 2,826-triple grid reproduced
  (kept: exactly the eleven); some grid steps are thin ((val/μ)² ≤ 0.999652) but not load-bearing (backed by (11));
  `Translate.lean` compiled (exit 0). Slips: "origin 19999" truncates 19999.99992; (10) is stated weaker than proved.
  **Referee B** (`CHECK-B.md`): the spaced lift, Lemma G divisibilities, (11), the g = 3 bridge, (10) re-derived; the
  ledger of §§2–6 taken from A. Warning (not a gap): the row (4,1,6) reaches 0.0761·m above 10⁹ and 0.0836·m at
  1.44·10⁷ (the law (g − 2Q)/|τ| = 0.0833), so the bar is about 17 % above it; the g = 4 caps are only in `first.py`'s
  output (B re-derived the g = 3 bridge only).
- **Not checked:** C12.60 and C12.62 by these referees; XII15 lemmas and Ranks §1 beyond their stated forms; monotonicity
  between bisection points (A); B's samples are not exhaustive; contributed programs (not run).
- **Supersedes in range:** C12.55 (9·10¹²), which stays as recorded (read a third time at 9·10¹²), and C12.61 (4·10¹⁰).
- **Trust:** contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading then read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human.
- **Since** (2026-12-20 05:08 UTC): the assembly (ii) is proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/Next/Assembly63.lean`), audited (F12S.4); the written proof remains the record of the argument, from its inputs taken as hypotheses.
- **Since** (2026-12-20 19:08 UTC): part (i) is one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean. This is not a Lean proof of conjecture 12. Part (ii) rests on C12.55 and so on C12.37 at 2^i (audit INT9, remark R5); only part (i) is a field.

## C12.62 Conjecture 12: from b − 1 ≥ 10⁹ no unit digit has an end ≥ ⌈m/10⌉, for every factorisation of m: a contributed written proof with a finite ledger (Lumen, pull request 88), checked twice here (2026-12-18; `contrib/lumen/two-lifts/`, `contrib-checks/pr88/`)

- **Theorem** (the referees' statement): for every m = b − 1 ≥ 10⁹, with no condition on the factorisation of m (5 | m
  allowed), every digit x with gcd(x, m) = 1 has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. C12.60 enters only for
  x = ±1 + j·m/H, 2 ≤ H ≤ 24, H | m, gcd(j, H) = 1 (its size condition is at most 684,204,032 < 10⁹); x ≡ ±1 with H = 1
  is XII15 Lemma T; x ≡ ±2 mod m/H with H ≤ 8 is closed inside (§4).
- **Label:** contributed, checked twice (A: proved, the whole ledger of 354 phase cases recomputed in exact arithmetic,
  worst ratio [.98353, .98377]; B: not refuted, foundations re-derived, about 877,000 exact ends at 38 moduli from 10⁹ to
  10¹⁰ with the longest unit end at 0.0000998·m; B did not redo the ledger).
- **Referee A** (`CHECK-A.md`): the two-tent test, the periodization, the shift identity, the §2 cost terms re-derived;
  the four §2 direction rounds recomputed (caps identical to the text); all 354 phase cases and the eight ±2 progression
  bounds in outward-rounded interval arithmetic: every case passes, worst (1, 1) row [0.98353, 0.98377] (the author's
  looser .989243); the ledger fails below m ≈ 6.25·10⁸, and the §2 caps change below about 9·10⁸; `Alias.lean` compiled
  (exit 0; against the program's v4.36.0 packages, not the author's pin). **Referee B** (`CHECK-B.md`): the two-tent test,
  (2), the shift identity, the ten directions (floating point) and the (8) bound re-derived; exhaustive below: every unit
  of every m from 8 to 20,000, unit long ends only up to m = 900; samples at 24 moduli from 10⁷ to 9·10⁸ (longest unit end
  0.00088·m) and at 38 moduli from 10⁹ to 10¹⁰ (longest 0.0000998·m). A control, not a proof.
- **Two gaps to fill in the text (both true):** (1) §4's "m | s₂H²(4i + j)": combining the congruences by multiplying
  gives only s₂Q²H; the stated H² holds by the lcm argument (lcm(s₂Q², H) divides s₂·Q·H ≤ s₂H² since Q | H; s₂H for
  Q = 1) (B), equivalently by a valuation argument using 4R ≡ 1 mod m/H, m/H odd, tested on 299,464 cases (A).
  (2) "(9) ⇒ t² ≥ Δ" for both signs of n needs one line: the other branch is empty because Δ > 0 is required (B; A
  agrees).
- **Not checked:** C12.60 itself; XII15 lemmas and Ranks §1 beyond their hypotheses; B did not redo the ledger (the 354
  cases, the eight ±2 bounds, the constants in (5), §5's tails) and did not compile; contributed scripts (not run).
- **Trust:** a written proof with a finite ledger by an outside contributor, read twice here; the ledger recomputed in
  exact arithmetic by one referee; Lean for three algebraic identities; no human has read it. A third reading with a
  second exact recomputation started 2026-12-18 19:18 UTC (`contrib-checks/pr88/CHECK-C.md` when in). Contributed by
  Lumen.
- **Since** (2026-12-19 01:55 UTC): extended down to 16,000,000 by C12.64 with C12.65.

## C12.61 Conjecture 12: the classification from b − 1 ≥ 4·10¹⁰ (non-units in the eleven classes without C12.60; no long unit digit, five diagonal cases through C12.60): a contributed written proof (Lumen, pull request 86), checked twice here; with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (superseded in range by C12.63, kept as an independent route) (2026-12-18; `contrib/lumen/short-direction/`, `contrib-checks/pr86/`)

- **Theorem** (the referees' statement): let m = b − 1 ≥ 4·10¹⁰. (a) If 5 ∤ m, m ≢ 2 (mod 4), gcd(x, m) > 1 and an end
  of x is ≥ ⌈m/10⌉, then x is in one of the eleven classes; this does not use C12.60. (b) For every unit digit x (no
  condition on m) J(x), K(x) < ⌈m/10⌉; this uses C12.60 for exactly the five diagonal families g = 1, Q·x³ ≡ ±Q (mod m),
  Q ∈ {1, …, 5}: x = ±1 + a·m/h, 2 ≤ h ≤ 50 (the largest size condition 12,820,488,192 at h = 50 < 4·10¹⁰).
  (ii) With C12.59 (4·10¹⁰ ≤ m < 9·10¹²) and C12.55 (m ≥ 9·10¹²): no nice two-run number for b − 1 ≥ 4·10¹⁰.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED, in two parts (the unit part through C12.60 at the five diagonal
  cases); the whole directed calculation re-done in exact code, the author's counts in every column; binding line first
  pass g = 1 (3.3 % margin), holding down to about 3.74·10¹⁰; `Eliminate.lean` compiled (exit 0). **Referee B**
  (`CHECK-B.md`): PROVED, with one dependency (C12.60); its own first pass and grid: exactly the eleven kept; binding line
  g = 1, margin/cost ≥ 1.0439, holding down to about 3.67·10¹⁰.
- **Slips/differences:** B's diagonal caps R₀ = 16, 2, 2, 2, 2 against the author's (and A's) 17, 3, 2, 2, 2; B's D² at
  g = 3 is 117 against 118. No effect.
- **Not checked:** C12.60 itself (by these referees); XII15 lemmas and the rank lemma beyond their readings; B did not
  compile; the direction bound cannot be tested on real long ends at these sizes.
- **Trust:** a written proof by an outside contributor, read twice here, the calculation recomputed in exact arithmetic by
  one referee and independently by the other; Lean for three algebraic lemmas; no human has read it. Superseded in
  range by C12.63; kept as an independent route from 4·10¹⁰. Contributed by Lumen.

## C12.60 Conjecture 12: units x = ±1 + a·m/h (h ≥ 2) have no end ≥ ⌈m/10⌉ from m ≥ 2048(h² + 2)², which covers XII15 Proposition 6 for every m ≥ 14,108,672; and the diagonal application: a contributed written proof (Lumen, pull request 84), checked twice here (2026-12-18; `contrib/lumen/unit-arcs/`, `contrib-checks/pr84/`)

- **Theorem** (the referees' statement): let h ≥ 2, m = b − 1 = hN ≥ 2048(h² + 2)², 1 ≤ a < h, gcd(a, h) = 1, Z = ±1,
  x = Z + aN with gcd(x, m) = 1. Then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉; at each end a cube digit at some k with
  |k| ≤ √(2m) + 3h² + 1 equals a square digit of the window. At h ∈ {2, 3, 9} this covers XII15 Proposition 6 (stated
  from 10¹²) for every m ≥ 14,108,672. **Diagonal application:** if x is a unit with m | Q(x³ − Z) and m | rQ²(x² − 1),
  then h = m/gcd(m, x − Z) divides gcd(m, rQ²); either x ∈ {1, m − 1} (Lemma T) or x has the form above, so no long end
  once m ≥ 2048(B² + 2)² for any B ≥ rQ². Cited: XII15 Lemmas A, B (g = 1) and T.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; §§1–3 and the diagonal checked line by line and in exact arithmetic for
  every h ≤ 300 (worst margin of the size chain 1.31·10⁻⁴ at h = 300; the chain first holds at 0.96–0.99 of the bound);
  the construction executed for 1,172 units with every cube–square collision present; 581,636 diagonal cases; `Arcs.lean`
  compiled (exit 0; local lemmas only). Slips: one-line omissions (gcd(m, Q) | D; a closed side and spacing ≤ 1/2).
  **Referee B** (`CHECK-B.md`): PROVED AS STATED; every step re-derived by hand; its own construction checked on 944,640
  ends; 109,064 ends at h = 2…40 above the bound, no long end (longest 0.0039·m); below the bound long ends only at
  m ≤ 480 (h ≤ 6); the proof's construction first fails at 0.07–0.25 of the bound. Largest h allowed: 9 at 1.6·10⁷, 26 at
  10⁹, 66 at 4·10¹⁰, 148 at 10¹², 257 at 9·10¹².
- **Not checked:** XII15 Lemmas A, B, T beyond their statements; the caps of `divisor-ranks` (A checked only rQ² ≤ 45);
  B did not compile; the sweep and the application are in writing only.
- **Trust:** a written proof by an outside contributor, read twice here; Lean for the selection and period steps only;
  no human has read it. Used by C12.61 (h ≤ 50) and C12.62 (h ≤ 24). Contributed by Lumen.

## C12.59 Conjecture 12: what is left is one statement, the classification of long ends for 16,000,000 < b − 1 < 9·10¹²: a conditional reduction, derived independently by both referees of pull request 80 (not a theorem of ours) (2026-12-18; `contrib-checks/pr80/CHECK-A.md`, `CHECK-B.md`)

- **Statement (conditional):** for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in one of the eleven classes (in particular no unit digit has such an end), THEN there is no nice two-run number in that base.
- **Inputs:** [C12] (XII2 §0: a nice two-run word [a]^u[c]^v has u + v = ⌈b/5⌉, so one run, hence one end, is
  ≥ ⌈m/10⌉); the class-conditional bounds C12.56 (g = 9) and C12.57 (g = 3, 4, 7, 8) outside their exception shapes; at
  the exception shapes the recorded whole-base results; XII14 Proposition V for 5 | m and m ≡ 2 (mod 4).
- **The exception shapes, each threshold checked against m > 16,000,000:**
  - 3P: C12.16 needs P ≥ 3,700,000; m > 16,000,000 gives P > 5,333,333. Covered.
  - 4P: C12.32 needs P ≥ 4,000,000; m > 16,000,000 gives P > 4,000,000. Covered.
  - 8P: C12.34 needs P ≥ 2,000,000; m > 16,000,000 gives P > 2,000,000. Covered.
  - 9P (excluded from C12.56): C12.13 needs P ≥ 10⁶; m > 16,000,000 gives P > 1,777,777. Covered.
  - 2^e: C12.37 needs e ≥ 24; 2^23 = 8,388,608 < 16,000,000 < 2^24. Covered.
  - 3·2^i: C12.41 needs i ≥ 23; 3·2^22 = 12,582,912 < 16,000,000 < 3·2^23. Covered.
  - m/9 = 2^i·3^j (excluded from C12.56): m = 3^e (C12.35, e ≥ 16; 3^15 = 14,348,907 < 16,000,000), 9·2^i (C12.39 +
    C12.40, i ≥ 21; 9·2^20 = 9,437,184 < 16,000,000), 4·3^j (C12.38, j ≥ 14; 4·3^13 = 6,377,292 < 16,000,000),
    2^i·3^j with i, j ≥ 3 (C12.46 below 10¹⁶, C12.45 above), 2·3^j (Proposition V). Covered.
  - 7·2^i: i ≥ 22 since 7·2^21 = 14,680,064 is inside the exact run (C12.44); 22 ≤ i ≤ 43 by C12.58; i ≥ 44 by the chain
    (C12.53; i ≥ 41 by C12.55). 7·2^40 = 7.70·10¹² < 9·10¹² ≤ 7·2^41, so the range needs only i ≤ 40. Covered.
  No threshold leaves a base of 16,000,000 < m < 9·10¹² out.
- **So what remains of conjecture 12 is one statement:** the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹². It is proved from 9·10¹² (C12.54, and from 10¹⁴ by
  C12.51); below 16,000,000 the exact run found no nice number, which does not verify the classification there.
- **What it is not:** it covers only long digits in the listed classes; a long unit digit, or a long digit outside the
  eleven classes, below 9·10¹² is exactly what is not known.
- **Trust:** a conditional statement whose inputs are recorded results with their own labels; the reduction itself was
  derived by two referees independently; no human has read it.
- **Since** (2026-12-18 19:19 UTC): unchanged; with C12.62 and C12.63 (i) its range of interest is now 16,000,000 < m < 10⁹.
  The exact run (C12.44) listed, in every base 10⁶ < b ≤ 1.6·10⁷ with b mod 5 ≠ 1, the digits with an end ≥ ⌈L/2⌉ (L = ⌈b/5⌉; ⌈L/2⌉ ≥ ⌈m/10⌉) that its search found, all in five of the eleven classes or their additions for m ≡ 2 (mod 4), with completeness outside its candidate digits re-checked by a different program at 355 bases; whether the classification over 16,000,000 < b − 1 < 10⁹ could be covered by computation is an open question.
- **Since** (2026-12-19 01:55 UTC): the unit half of its hypothesis holds for every m ≥ 16,000,000 (C12.64 with C12.65);
  what remains is the non-unit half, reduced by C12.66 to its branches (i) and (ii).
- **Since** (2026-12-19 06:34 UTC): for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at 16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59; what is open is the three residual triples (issue 103).
- **Since** (2026-12-19 12:44 UTC): its hypothesis holds in the whole gap (C12.71 (H)); conjecture 12 settled (C12.72).
- **Since** (2026-12-20 05:08 UTC): the assembly is proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/Next/Assembly59.lean`), audited (F12S.4); the written proof remains the record of the argument, from its inputs taken as hypotheses.

## C12.58 Conjecture 12, the 22 bases b − 1 = 7·2^i, 22 ≤ i ≤ 43: every digit has both ends < ⌈.092m⌉, so no nice two-run number; with the exact run and the chain the row 7·2^i is closed for every i: a contributed proof with a finite computation (Lumen, pull request 82), checked twice here, the computation re-run in full here (2026-12-18; `contrib/lumen/seven-dyadic/`, `contrib-checks/pr82/`)

- **Theorem** (the referees' statement): for m = b − 1 = 7·2^i, 22 ≤ i ≤ 43, every digit has J(x), K(x) < L′ = ⌈.092m⌉,
  and < E = ⌈.09m⌉ except possibly the low end of x = 122,067,316,497 at i = 36; so no nice two-run number in these
  bases (2(L′ − 1) < ⌈b/5⌉ at all 22 exponents). It assumes no classification and uses no pending pull request.
- **Coverage of the row:** i ≤ 21 inside the exact run (7·2^21 + 1 = 14,680,065 ≤ 16,000,000; C12.44); 22 ≤ i ≤ 43 here;
  i ≥ 44 by C12.53 (7·2^43 = 6.16·10¹³ < 10¹⁴ ≤ 7·2^44). So the row 7·2^i has no nice two-run number for every i.
- **The i = 36 end** (m = 481,036,337,152, x = 7·17,438,188,071, x³ ≡ 49 mod m): below L′; the contribution's witness
  gives ≤ 0.091503m (A, recomputed exactly); B's exhaustive scan finds the first square–cube collision earlier, so the end
  is < 0.091216·m. Whether it is below ⌈.09m⌉ is open (no exhaustive cube–cube search) and immaterial to the claim.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; the necessary list re-derived, every constant recomputed exactly at all
  22 exponents (thinnest §2 margin: d = 7 cost .486464 against ½, 2.7 %); the finite computation re-run in full with its
  own generator and certifier: 428,420 digits, all 856,840 ends certified, exactly one above E (the i = 36 end); brute
  force at i = 7–13 (controls); `Wall.lean`, `Spacing.lean` compiled. **Referee B** (`CHECK-B.md`): PROVED AS STATED;
  brute force over every digit at i = 22 and i = 23 (no end reaches E) and at every i ≤ 21; its own list (same counts)
  and a certifier over a superset (5,982 digits per exponent) at every i = 24–43: only the i = 36 low end left.
- **B's caution (recorded):** the family x = 7y with 49y³ ≡ ±7 (mod m) has ends near .09m along the row (0.0955 at
  i = 16, 0.0999 at i = 18, 0.0970 at i = 20, 0.0897 at i = 22, at i = 36 as above); the 22 exponents happen to fall below
  L′. This is a finite check, not a pattern that extends.
- **Slips:** the contribution's i = 36 witness is not the first collision (B); counts of witness types depend on the
  search (A).
- **Not checked:** XII5 Lemmas 3–9, XII16 Lemmas 1–2 and Corollary 5(b) themselves (cited, hypotheses checked); the exact
  length of the i = 36 end; the contributed programs (not run); B did not compile.
- **Trust:** a proof by an outside contributor with a finite computation, read twice independently here, the computation
  re-run in full here by separate code and two exponents by brute force; Lean for local wall steps only; no human has read
  it. Contributed by Lumen.
- **Since** (2026-12-20 19:08 UTC): a WEAKER statement (bar m/10, not 0.092·m) is derived in Lean from six other recorded results taken as hypotheses (C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹)) by the contributed `Lumen.Seven.c12_58` (pull request 136, C12.80); it gives exactly the field `c12_58`, which is DERIVED in the package, not proved outright (F12S.12). This entry's certifier run is no longer an input of the main theorem and remains an independent second route; its sharper bar 0.092·m is not derived.

## C12.57 Conjecture 12, CLASS-CONDITIONAL: for b − 1 > 16,000,000 (5 ∤ m, m ≢ 2 mod 4) a digit assumed in one of the six classes with g = 3, 4, 7, 8 has two equal cube labels in every window of 49m/500, outside an exception table: a contributed proof (Lumen, pull request 80), checked twice here; it classifies no digit and by itself closes no base (2026-12-18; `contrib/lumen/six-classes/`, `contrib-checks/pr80/`)

- **Theorem** (the referees' statement): let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), and let x be a digit with
  g = gcd(x², m) and Q·x³ = g·m·A ± T, (g; Q; T) one of (3;1;9), (4;1;8), (4;2;16), (4;1;16), (7;1;49), (8;1;64). Then
  every window [a, a + 49m/500), a ∈ ℤ, contains two equal cube labels, so J(x) ≤ ⌈49m/500⌉ − 1 and
  K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉, except at these shapes (P prime):

  | class | exceptions |
  |---|---|
  | (3;1;9) | 3P, 3·2^i |
  | (4;1;8), (4;2;16) | 4P, 8P, 2^i, 3·2^i |
  | (4;1;16) | 4P |
  | (7;1;49) | 7·2^i |
  | (8;1;64) | none |

- **CLASS-CONDITIONAL:** it bounds digits assumed to lie in these classes; it classifies no digit and by itself closes no base. Against XII16 Theorem L: 3·2^i is added
  to (4;1;8) (a weaker claim); for (4;2;16) the family 2^e·H, H ≤ 21,510, is cut down to 2^i and 3·2^i (new, by
  `small_four` and the walls).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (class-conditional); the zero-residue chain, the divisor choice for every
  m, the placement and the end dictionary checked in writing (tightest width .0963m < .098m); 42 moduli up to 1.8·10¹³
  replayed, 0 failures; brute force shows the exceptions are real; `Short.lean`, `Scaled.lean` compiled (`scaled`: the
  wall step; `small_four`: the whole case 4·2^e·H, 7 ≤ H ≤ 255). Slips: a bound stated for g = 7 used for g = 3; c = 17
  where only c = 9 occurs. **Referee B** (`CHECK-B.md`): PROVED AS STATED (class-conditional), as far as B checked it;
  every size inequality recomputed; 507 digits at 82 moduli, about 5.65·10¹⁰ window starts: no window without a
  collision outside the exceptions (tightest 12P at m/12 + 7); the exceptions reach the bar. Slip: NOTES cites C12.46
  where the rows C12.37 and C12.41 are meant.
- **Not checked:** all window starts at real sizes (period 2m²); nothing scanned above 5.4·10⁸ (B); XII16 Lemma 1 and
  `Wall.lean` not re-derived (B); B did not compile; the contributed programs (not run).
- **Derived by both referees:** the reduction C12.59.
- **Trust:** a class-conditional proof by an outside contributor, read twice independently here; Lean for the wall step
  and one sub-case; no human has read it. Contributed by Lumen.
- **Since** (2026-12-20 05:08 UTC): proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/C57/`), audited (F12S.5); the written proof remains the record of the argument.
- **Since** (2026-12-20 17:35 UTC): its Lean proof now also closes the class (4; 2; 16) above 9·10¹² in the derivation, replacing C12.55b there (F12S.11).

## C12.56 Conjecture 12, CLASS-CONDITIONAL: for b − 1 > 16,000,000 (5 ∤ m, m/9 composite with a prime factor other than 2 and 3) a digit assumed in one of the g = 9 classes has two equal cube labels in every window of m/12: a contributed proof, collision step in Lean (Lumen, pull request 78), checked twice here; it classifies no digit and by itself closes no base (2026-12-18; `contrib/lumen/nine-translates/`, `contrib-checks/pr78/`)

- **Theorem** (the referees' statement): let m = b − 1 > 16,000,000 with 5 ∤ m, 9 | m, and m/9 composite with a prime
  factor other than 2 and 3; let x have gcd(x², m) = 9 and Q·x³ = 9mA ± T with (Q, T) a g = 9 class ((1,27), (1,54),
  (2,27), (2,54); (3,27) is empty here, mod 81, both referees). Then for every integer a there are a ≤ i < j < a + m/12
  with Z(i) = Z(j), so J(x) ≤ ⌈m/12⌉ − 1 and K(x) ≤ ⌈m/12⌉ + 5, both < ⌈m/10⌉. Excluded: m = 9P and m/9 = 2^i·3^j.
- **CLASS-CONDITIONAL:** it bounds digits assumed to lie in a class; it classifies no digit and by itself closes no base.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; `nine_translates` compiled with its dependencies (exit 0, standard
  axioms), the label equals XII16's Z at every integer position, the written divisor choice gives a certificate for every m
  in the claim (tightest size margin 0.12 % at m just above 1.6·10⁷); 20 moduli to 10⁹, no window without a collision.
  Slips (wording only): the H-prime-to-6 certificate is not named; H is not identified in one sentence. **Referee B**
  (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED: the large- and small-cofactor branches derived independently; the branch
  7 ≤ H ≤ 60 was not derived by B (it rests on A's Lean compile and B's tests); 616 tasks on 79 moduli, 1.72·10¹¹ window
  starts, no window without a collision (tightest 2P, run/W = 2/3).
- **Not checked:** the proofs inside Lean were not re-derived (the compile carries them); XII5 Lemma 1(c) / XII16 (E) not
  re-read; the contributed programs (not run).
- **Used by:** the reduction C12.59.
- **Trust:** a class-conditional proof by an outside contributor, read twice independently here; the collision step in
  Lean (compiled here), the divisor choice and the end dictionary in writing; no human has read it. Contributed by Lumen.
- **Since** (2026-12-20 05:08 UTC): proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/Next/C56.lean`, from the contributed `nine_translates`), audited (F12S.4); the written proof remains the record of the argument.
- **Since** (2026-12-20 17:35 UTC): its Lean proof is one of the inputs of `c12_55_holds'` (F12S.11).

## C12.55 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 9·10¹²: a conditional synthesis (Lumen, pull request 76 (ii)), the logic checked by two referees; supersedes C12.53 in range (2026-12-18; `contrib/lumen/divisor-ranks/`, `contrib-checks/pr76/`)

- **Statement (conditional):** IF the inputs below hold, THEN no base b with b − 1 ≥ 9·10¹² has a nice two-run number.
  **Re-proved at 9·10¹²:** C12.54 (unit digits, the eleven classes, Corollary 12 for m₆ > 10,560); the g = 9 collision for
  7 ≤ m₆ ≤ 10,560 with R ≥ 7,000·H (`Hit.lean`, `nine`; 9·7,000·10,560² = 7,025,356,800,000 < 9·10¹²); the class
  (4; 2; 16) at the bar ⌈m/10⌉ (C12.47 §§1.2–4 with §1.1 replaced by a zero-mode test, r ≤ 21); the row 7·2^i for i ≥ 41
  (C12.49's argument with new rows; 7·2^40 = 7.70·10¹² < 9·10¹² ≤ 7·2^41). **Cited in their own ranges:** XII14
  Proposition V; XII16 Theorem L₀ with its table and Proposition L′ (from 1.02·10¹⁰), [C3], [C4], [C8], [C9] (P ≥ m/9 ≥
  10¹²); XII15 Lemma T and Proposition 6 (from 10¹²); the rows C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38
  (4·3^j, j ≥ 14), C12.39 + C12.40 (9·2^i, i ≥ 21), C12.41 (3·2^i, i ≥ 23); C12.46 (2^i·3^j, i, j ≥ 3,
  1.6·10⁷ < m < 10¹⁶) and C12.45 (m ≥ 10¹⁶).
- **Logic checked by two referees:** every open (class, shape) cell left by Theorem L₀'s table and Proposition L′ at
  m ≥ 9·10¹² lands in exactly one input, used in its stated range or re-proved at 9·10¹² (`CHECK-A.md`: "the LOGIC IS
  CORRECT"; `CHECK-B.md`: "PROVED AS A CONDITIONAL STATEMENT").
- **Consequence:** no nice two-run number in any base with b − 1 ≥ 9·10¹²; with the exact run, conjecture 12 is open only
  for 16,000,000 < b − 1 < 9·10¹² (and there it reduces to one statement, C12.59).
- **The re-proofs, numerically:** §5.1 (A: the condition holds up to H = 11,952); §5.2 (zero mode .12075 against cost
  ≤ .00723; the tightest size check 9·98/N = 0.000294 < .0003); §5.3 (all seven rows; the β row, Q ≥ 4, is the tightest:
  A ratio [1.0397, 1.0468], failing below about 8.2·10¹²; B ≥ 1.0423 at 9·10¹² and ≥ 1.302 at 7·2^41; it is used only at
  m = 7·2^i ≥ 1.54·10¹³).
- **Not checked:** the threshold-free algebra of C12.47 §§1.2–4 and C12.49 §§1–5 (cited as read there); C12.47's §4.1
  table (B); the cited rows and cofactor theorems; no exact digit controls near 9·10¹².
- **Supersedes in range:** C12.53 (10¹⁴), which stays as recorded.
- **Trust:** contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were then read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human.
- **Since** (2026-12-18 19:19 UTC): superseded in range by C12.63 (from 10⁹); this entry stays as recorded (read a third
  time at 9·10¹², `contrib-checks/pr76/CHECK-C.md`).
- **Since** (2026-12-20 05:08 UTC): the three re-proofs have entries of their own (C12.55a–c). C12.55's STATEMENT is proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/C55/Assembly.lean`), audited (F12S.6), from C12.62 and C12.63 (i) in place of C12.54 (a), (b), with the other inputs as recorded; not a formalisation of the recorded synthesis as written; the written proof remains the record of the argument.
- **Since** (2026-12-20 17:35 UTC): its §5.2 with C12.47 (C12.55b) is no longer an input of the Lean derivation: C12.55's statement is proved in Lean without it (`c12_55_holds'`, F12S.11) from C12.57 and C12.56 and the rows; the written chain is unchanged.
- **Since** (2026-12-20 19:08 UTC): pull request 132 (C12.78) proves in Lean that the class (4; 2; 16) has no long digit at m ≥ 9·10¹² when m/2 has an odd divisor 7 ≤ t ≤ 3000; none of the four shapes m = 4P, 8P, 2^i, 3·2^i left of C12.55b's field has one, so C12.55b stays NOT proved in Lean and unused there. This is not a Lean proof of conjecture 12.

## C12.54 Conjecture 12: from b − 1 ≥ 9·10¹² no unit digit has a long end, a long digit lies in the eleven classes (5 ∤ m, m ≢ 2 mod 4), and Corollary 12 holds for m₆ > 10,560: a contributed written proof (Lumen, pull request 76 (i)), checked twice here, the tight inequalities in exact arithmetic by both (2026-12-18; `contrib/lumen/divisor-ranks/`, `contrib-checks/pr76/`)

- **Theorem** (the referees' statement): for every m = b − 1 ≥ 9·10¹²: (a) no digit x with gcd(x, m) = 1 has J(x) or
  K(x) ≥ ⌈m/10⌉; (b) if 5 ∤ m and m ≢ 2 (mod 4), a digit with an end ≥ ⌈m/10⌉ satisfies Q·x³ = g·m·A + τ, gcd(Q, A) = 1,
  with (g; Q; |τ|) one of (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27),
  (9;2;54), (9;3;27); (c) hence XII16 Corollary 12 from 9·10¹² (no nice two-run number when m₆ > 10,560; with L₀, L′
  from 1.02·10¹⁰, Proposition V, [C3], [C4], [C8], [C9] at P ≥ m/9 ≥ 10¹²). Cited in their own ranges: XII15 Lemmas A–H,
  Corollaries A, D, R′, Lemma T, Proposition 5′'s algebra, Proposition 6 (from 10¹²).
- **New ingredient:** a rank lemma for three and four divisors in a block (`Ranks.lean`: `rankThree`, `rankFour`),
  giving a weighted estimate (1) for the off-line modes.
- **Tight margins in exact arithmetic** (ratio margin/cost as an interval):

  | line | A | B | fails below about |
  |---|---|---|---|
  | unit diagonal Q = 1, r = 5 | [1.01628, 1.01748] | [1.01719, 1.01745] | 2.83·10¹² (A), 2.69·10¹² (B) |
  | unit first pass, g = 1 (sets the cutoff) | [1.051, 1.092] | [1.060, 1.085] | 7.71·10¹² (A), 7.49·10¹² (B) |
  | unit (Q, t) = (4, 4) | [1.116, 1.178] | [1.134, 1.163] | 6.70·10¹² (A), 6.43·10¹² (B) |

  The (4, 4) row's plateau slack is 10⁻⁶ (both).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; every ledger line recomputed in exact rational arithmetic with rigorous
  tails (60+ rows pass); the rank lemma and formula (1) derived independently; 279,778 windows attacked, no violation;
  `Ranks.lean`, `Hit.lean` compiled (exit 0, standard axioms). Slips: §6's tail factor looser than needed. **Referee B**
  (`CHECK-B.md`): PROVED AS STATED; the rank lemma proved independently and tested on 1.54·10⁹ sets; unit lines and
  diagonal in directed-rounding arithmetic (N = 20,000 + rigorous tails). Slip: the Q = 2 diagonal cap is 6, not 7.
- **Not checked:** XII15/XII16 lemmas beyond their hypotheses; `test.py` (not run); B did not compile; no digit-level
  controls near 9·10¹².
- **Trust:** a written proof by an outside contributor, read twice independently here, the tight inequalities in exact
  arithmetic by both; Lean for the rank lemma (and `Hit.lean` for C12.55) only; no human has read it. Its §5 is C12.55.
  Contributed by Lumen.
- **Since** (2026-12-18 19:19 UTC): superseded in range by C12.62 (units) and C12.63 (i) (non-units), from 10⁹.

## C12.53 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 10¹⁴; with the exact run, open only for 16,000,000 < b − 1 < 10¹⁴: three conditional syntheses (Lumen, pull requests 68 §6, 70 §6, 72 §5), each input recorded with its own label, the logic of each checked by two referees (2026-12-18; `contrib/lumen/heavy-seven/`, `contrib/lumen/unit-cutoff/`, `contrib/lumen/joint-cutoff/`, `contrib-checks/pr68/`, `pr70/`, `pr72/`)

- **(S1) At 2·10¹⁷** (pull request 68 §6). IF XII14 Proposition V (5 | m or m ≡ 2 mod 4: no nice number; written, checked
  twice); XII15 Theorem S(a) from 10¹⁶ and (b) from 2·10¹⁷ (C12.42, written, checked twice); XII16 Theorem L, its table,
  Proposition L′ and Corollary 12 with [C3], [C4], [C8], [C9] at m ≥ 2·10¹⁷ (C12.43, written, checked three times; the
  cofactor theorems with their own labels); the rows C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38 (4·3^j, j ≥ 14),
  C12.39 + C12.40 (9·2^i, i ≥ 21), C12.41 (3·2^i, i ≥ 23) (contributed, checked twice or three times); C12.45 (2^i·3^j,
  i, j ≥ 3, m ≥ 10¹⁶; contributed, checked three times); C12.47 ((4; 2; 16) from 10¹⁶; contributed, checked twice);
  C12.48 (g = 9, 7 ≤ m₆ ≤ 31,886, from 10¹⁶; contributed, checked twice); C12.49 (7·2^i ≥ 2·10¹⁷; contributed, checked
  twice) — THEN no base b with b − 1 ≥ 2·10¹⁷ has a nice two-run number. logic checked by two referees: every open cell of Theorem L's table lands in exactly one input, used in its stated form and range (`pr68/CHECK-A.md`, `CHECK-B.md`).
  Every input is used in its stated form and range.
- **(S2) At 10¹⁶** (pull request 70 §6). IF C12.50 (unit digits from 10¹⁶, and Corollary 12 from 10¹⁶ for m₆ > 10,560;
  contributed, checked twice; with S(a) from 10¹⁶, V, XII16 L₀ from 1.02·10¹⁰, L′, [C3], [C4], [C8], [C9] with
  P ≥ m/9 > 1.1·10¹⁵); the five rows as in (S1); C12.45; C12.47; C12.48; and C12.49 **extended to m = 7·2^i ≥ 10¹⁶
  (i ≥ 51)** — THEN no base b with b − 1 ≥ 10¹⁶ has a nice two-run number. logic checked by two referees: every open cell of Theorem L's table lands in exactly one input, used in its stated form and range, except the one extended use: C12.49
  at 10¹⁶ is NOT its stated range (2·10¹⁷); both referees of pull request 70 recomputed its seven numerical rows at 10¹⁶
  (all hold; left/cost 3.10–15.92 in B's run) and its other size uses, and found no other size use; its algebra is
  unchanged (`pr70/CHECK-A.md`, `CHECK-B.md`).
- **(S3) At 10¹⁴** (pull request 72 §5). IF C12.51 (i) (unit digits from 10¹⁴, the eleven classes, Corollary 12 from 10¹⁴
  for m₆ > 10,560; contributed, checked twice; with XII16 L₀, L′ (from 1.02·10¹⁰), V, [C3], [C4], [C8], [C9] (P ≥ m/9 ≥
  1.1·10¹³), XII15 Proposition 6 (from 10¹²) and Lemma T, at their own thresholds); the five rows as in (S1) (thresholds
  below 5·10⁷); C12.46 (2^i·3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶; contributed, checked twice, computation re-run) and C12.45
  (m ≥ 10¹⁶) for the family 2^i·3^j; C12.47 §§1.2–4 **with its §1.1 replaced** by pull request 72's zero-mode test at the
  bar .1 (giving the line ±(1, −1) and m | 4r(X − 4x); every size use of §§2–4 re-checked at N = √m ≥ 10⁷); C12.48's Lean
  theorem `nine` (size-free) **with its size hypothesis** R = m/(9H) ≥ 50,000·H checked at 10¹⁴ for 7 ≤ H ≤ 10,560 (its
  written passage citing S(a) at 10¹⁶ replaced by C12.51 (i)(b)); C12.49 **re-proved at 10¹⁴** (i ≥ 44) with pull request
  72's error bound and new progression lengths (all rows re-checked) — THEN no base b with b − 1 ≥ 10¹⁴ has a nice two-run
  number. logic checked by two referees: every open cell of Theorem L's table lands in exactly one input, used in its stated form and range; the extended or re-proved uses are the three named in bold, each re-checked by both referees of pull
  request 72 (`pr72/CHECK-A.md`, `CHECK-B.md`).
- **Consequence:** no nice two-run number in any base with b − 1 ≥ 10¹⁴; with the exact run (C12.44), conjecture 12 is open only for 16,000,000 < b − 1 < 10¹⁴.
- **Supersedes in range:** C12.43 (2·10¹⁷ outside the heavy-smooth family), C12.26 (10^72,000) and C12.24 (10^5,592,406,
  which stays the lowest threshold IN LEAN). (S1) and (S2) are kept: they use fewer extended inputs.
- **Not checked by these referees:** the inputs themselves (each has its own entry and readings); XII15 and XII16 lemmas
  beyond their readings; no interval arithmetic for the 10¹⁴ ledgers (floating point with rigorous tails; least margin
  ratio 1.26–1.28); exact ends near 10¹⁴ (out of reach).
- **Trust:** contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human.
- **Since** (2026-12-18): superseded in range by C12.55 (from 9·10¹², contributed, logic checked by two); this entry stays
  as recorded.

## C12.52 Conjecture 12: XII16 Lemmas 1–3, Proposition 4 and its two sufficient tests in Lean (integer form): contributed (Lumen, pull request 74); Lean, statements audited by one referee (2026-12-18; `contrib/lumen/two-pair/`, `contrib-checks/pr74/`)

- **Statement** (referee A): in Lean (Mathlib v4.36.0, `fc4f59e`; axioms ⊆ {propext, Classical.choice, Quot.sound}): for
  all integers with m > 0, m = D·N, q·X = m·ζ + τ, τ(s − 1) + 2ζ = N·t, and the wall parity (s even, or s odd, qD odd and
  t even): Lemma 1 (`pair`, `pair_raw`, `indices`) for every j ≡ s (mod 2); Lemma 2 (`miss`) for any integer drift,
  without jε < 1; Lemma 3 (`left_difference`) as an exact integer identity before reduction mod 1, with the parity claims
  (`even_halfTerm`); Proposition 4 (`criterion`) for all i, j ≥ 0 of the parity of s, without j₁ < j₂ and without
  j₂ε < 1; the two tests (`even_far`: H even and ‖Ω‖ ≥ pε; `double_far`: ‖2Ω‖ ≥ 2pε). The digit is ⌊b·P/T⌋ mod b with
  Euclidean division, T = 2m³, and equals Z(k) of XII16 §1 for every integer k (`digit_eq` plus the written step
  φ = (P mod T)/T).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED in Lean, and the Lean statements are the statements of XII16 Lemmas 1, 2,
  3, Proposition 4 and its two tests, read through the dictionary of `NOTES.md` (checked line by line and tested): every
  Lean hypothesis is implied by the paper's, every Lean conclusion implies the paper's. Scan clean; `Wall.lean` compiled
  (exit 0, warnings as errors); independent exact tests (dictionary 17,784 cases; Lemma 1 113,310; walls 56,655;
  Proposition 4 at 3,061 applying instances; `two_misses` exhaustively, 4.37 M cases), 0 failures; the XII16 §0 example
  reproduced. Slip (harmless): NOTES says nine printed axiom lists (ten with `pair_raw`).
- **In writing only:** the rational reading of the integer statements (the dictionary, one line each); Corollary 5, the
  "data form fails" analysis, Propositions 6 and 7, §§4–8; the identification Z(k) ↔ cube digits ([X5.1], cited).
- **Not checked:** Lemma W of XII-14 as a special case (not stated in Lean); non-vacuity in Lean (tested numerically
  only); `test.py` not run. One referee only.
- **Trust:** Lean, statements audited by one referee. Contributed by Lumen.

## C12.51 Conjecture 12: from b − 1 ≥ 10¹⁴ no unit digit has a long end, a long digit lies in the eleven classes (5 ∤ m, m ≢ 2 mod 4), and Corollary 12 holds for m₆ > 10,560: a contributed written proof (Lumen, pull request 72 (i)), checked twice here (2026-12-18; `contrib/lumen/joint-cutoff/`, `contrib-checks/pr72/`)

- **Theorem** (the referees' statement): let m = b − 1 ≥ 10¹⁴ and 1 ≤ x ≤ m − 1. (a) If gcd(x, m) = 1 then J(x),
  K(x) < ⌈m/10⌉ (no condition on m). (b) If 5 ∤ m, m ≢ 2 (mod 4) and J(x) or K(x) ≥ ⌈m/10⌉, then Q·x³ = g·m·A + τ,
  gcd(Q, A) = 1, g = gcd(x², m), with (g; Q; |τ|) one of the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16),
  (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54), (9;3;27). (c) Hence XII16 Corollary 12 for every m ≥ 10¹⁴
  with m₆ > 10,560 (through XII16 Theorem L₀ from 1.02·10¹⁰, Proposition L′, XII14 V, [C3], [C4], [C8], [C9] with
  P ≥ m/9 > 1.1·10¹³). It does not use Theorem S below its thresholds: both passes are re-run at 10¹⁴; it cites XII15
  Lemmas A–H, R′, the proofs of Propositions 1–3, 5′, 7, and Lemma T and Proposition 6 at their own thresholds.
- **New ingredient:** a reduced modulus Z = m/gcd(m, Q²X) with the block lemma of pull request 70 (all but two l per
  block of 100 cost 10·(dQ²/m)^{1/3}); `Reduced.lean` proves the reduced-denominator criterion, the gcd factor and the
  axis bound.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; all 45 ledger lines at 10¹⁴ hold; binding line unit pass 2,
  (Q, t) = (4, 4), ratio 1.267, failing below m ≈ 5.57·10¹³ (5.46·10¹³ with 40,000 terms); exact tests on 14,760
  (m, x, Q), 0 failures; `Reduced.lean` compiled (exit 0, standard axioms). Slips: the diagonal cap is 9, not 10, with
  40,000 terms; §5's R ≤ 22, H ≤ 968: in fact R ≤ 21. **Referee B** (`CHECK-B.md`): PROVED AS STATED; its own ledger
  (N = 200,000), at least 27 % slack on every cost; binding Q = t = 4 fails below ≈ 5.4·10¹³; exact controls on 243,780
  cases, 0 failures. Slips: §5's "r ≤ 22" is loose (r ≤ 4 with exact gcd weights, so R ∈ {1, 3}); §1's "Q ≤ 80" (the
  passes use 60).
- **Not checked:** XII15/XII16 lemmas themselves (their readings); `bounds.py`, `test.py` (not run); B did not compile;
  interval arithmetic (both ledgers floating point with rigorous tails); exact ends near 10¹⁴.
- **Trust:** a written proof by an outside contributor, read twice independently here; Lean for three algebraic lemmas
  only; no human has read it. Its §5 (the synthesis at 10¹⁴) is C12.53 (S3). Contributed by Lumen.

## C12.50 Conjecture 12: from b − 1 ≥ 10¹⁶ no unit digit has a long end, and Corollary 12 holds from 10¹⁶ for m₆ > 10,560: a contributed written proof (Lumen, pull request 70 (i) and §5), checked twice here (2026-12-18; `contrib/lumen/unit-cutoff/`, `contrib-checks/pr70/`)

- **Theorem** (the referees' statement): (1) for every m = b − 1 ≥ 10¹⁶ and every x with 1 ≤ x < m, gcd(x, m) = 1:
  J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (XII15 Theorem S(b) with 2·10¹⁷ replaced by 10¹⁶). (2) Corollary 12 from 10¹⁶: every
  base with m ≥ 10¹⁶ and m₆ > 10,560 has no nice two-run number (inputs: (1), XII15 Theorem S(a) from 10¹⁶, XII14
  Proposition V, XII16 Theorem L₀ (from 1.02·10¹⁰), Proposition L′, [C3], [C4], [C8], [C9] with P ≥ m/9 > 1.1·10¹⁵).
- **New ingredient:** a three-divisor block lemma (no three gcds > L·m^{1/3} in a block of L), replacing Corollary D's
  off-line estimate in XII15 Proposition 1's first pass; `Block.lean` (`triple`, `block`, `diagonal`).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (both); ledger recomputed in integer fixed point with upward rounding
  at 10¹⁶ (every line holds); smallest relative margin the diagonal exclusion Q = 1, r = 5 (3.6 %, independent of m);
  binding m-dependent line Q 8–15, least m ≈ 7·10¹⁵; block lemma tested (112,500 translates, 4,000 CRT constructions,
  200,000 triples: never three; the divisibility is sharp); `Block.lean` compiled (exit 0). Slips: `bounds.py` tails
  coarse but rigorous; NOTES' axiom list for `diagonal` is a superset. **Referee B** (`CHECK-B.md`): (1) PROVED AS
  STATED, §5 PROVED; the lemma tested exhaustively for m ≤ 40 and on every cyclic window for m ≤ 2,000 (19,974,680
  windows): never three; its ledger (floating point) holds; pass 1 alone would hold down to ≈ 2.0·10¹⁴. Remarks: a loose
  bound in §2; XII16's "> 2·10¹⁶" becomes "> 1.1·10¹⁵" at 10¹⁶, harmless.
- **Not checked:** XII15 Proposition 6 / Lemma U and its 17,656-class table (cited); interval evaluation (B floating
  point); B did not compile.
- **Trust:** a written proof by an outside contributor, read twice independently here; Lean for the block lemma and two
  identities only; no human has read it. Extended to 10¹⁴ by C12.51. Its §6 (the synthesis at 10¹⁶) is C12.53 (S2).
  Contributed by Lumen.

## C12.49 Conjecture 12, b − 1 = 7·2^i ≥ 2·10¹⁷: a nice two-run number has no run ≥ m/10 of a digit with gcd(x², m) = 7: a contributed written proof (Lumen, pull request 68 (i)), checked twice here (2026-12-18; `contrib/lumen/heavy-seven/`, `contrib-checks/pr68/`)

- **Theorem** (the referees' statement): let m = b − 1 = 7·2^i ≥ 2·10¹⁷ (i ≥ 55). If n = [a]^u[c]^v (a ≠ c) is a nice
  two-run number in base b, then neither run has length ≥ m/10 with a digit x such that gcd(x², m) = 7 (a statement
  about pairs, not single digits). On the way: a digit with gcd(x², m) = 7 and an end ≥ ⌈.085m⌉ has x³ ≡ ±49 (mod 7m)
  (exactly two such digits, summing to m), and no such digit has an end ≥ ⌈.115m⌉. Inputs: [C12], [X5.1], XII15 Lemmas
  A–F, H and the proofs of Propositions 1, 2 (re-run with d = 7 and an external cube), XII8 Lemmas 1, 3; not Theorem S,
  not any pending pull request.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (four unstated verifications, none changes the statement:
  the external cube in Lemma A; the axis bound gcd(RX, m) = 7; Lemma B for a run; the span constants); all seven ledger
  rows recomputed; exact digit tests (177,084 checks at i = 8–10; 33,552 addresses at i = 55–128, all equal);
  `Seven.lean` compiled (the §4 algebra and the circuit lemma only). **Referee B** (`CHECK-B.md`): PROVED AS STATED (two
  harmless slips: a plateau condition stronger than needed; a crude error column); all rows recomputed; 2,700 digit
  comparisons and 34,782 predicted collisions at i = 55–100, all equal; exact ends at i = 6–13: longest .0915m, none
  ≥ .115m.
- **Extended forms used by the syntheses (C12.53):** at 10¹⁶ (m = 7·2^i ≥ 10¹⁶, i ≥ 51), used by pull request 70: not
  its stated range; it rests on its seven numerical rows and size facts re-evaluated at 10¹⁶ by both referees of pull
  request 70 (all hold), its algebra unchanged. At 10¹⁴ (i ≥ 44), used by pull request 72: re-proved there with 72's
  error bound and new progression lengths; all rows re-checked by both referees of pull request 72 (A: lowest ratio 1.32).
- **Not checked:** XII15's lemmas themselves (their readings); `bounds.py`, `test.py` (not run); B did not compile.
- **Trust:** a written proof by an outside contributor, read twice independently here; Lean for the algebra and the
  circuit lemma only; no human has read it. Its §6 (the synthesis at 2·10¹⁷) is C12.53 (S1). Contributed by Lumen.
- **Since** (2026-12-18): with C12.58 (22 ≤ i ≤ 43) and the exact run, the row 7·2^i has no nice two-run number for
  every i.

## C12.48 Conjecture 12, digits with gcd(x², m) = 9 when 7 ≤ m₆ ≤ 31,886: no end ≥ ⌈m/10⌉ for b − 1 ≥ 10¹⁶: a contributed proof, local step in Lean (Lumen, pull request 66), checked twice here (2026-12-18; `contrib/lumen/heavy-nine/`, `contrib-checks/pr66/`)

- **Theorem** (the referees' statement): let m = b − 1 ≥ 10¹⁶ and H = m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) with 7 ≤ H ≤ 31,886
  (no condition on 5 | m or m mod 4). Every digit x with gcd(x², m) = 9 has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. Conditional
  only on XII15 Theorem S(a) (at its own threshold 10¹⁶ and bar ⌈m/10⌉) and XII16 §1 (E) / [X5.1]. Shape: S(a) puts a
  long-end digit in one of the five g = 9 classes; three are impossible by congruences; for the two survivors (1; 27),
  (2; 54) the Lean theorem `Lumen.HeavyNine.nine` gives a collision Z(l) = Z(l + 2R) within every ⌈m/20⌉ consecutive
  cube positions, so J ≤ ⌈m/20⌉ − 1, K ≤ ⌈m/20⌉ + 5. The local part needs only R = m/(9H) ≥ 50,000·H, i.e.
  m ≥ 450,000·H² (A); H ≤ (m/450,000)^{1/2}, 149,071 at m = 10¹⁶ (B).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; statement audit of `nine` (Euclidean division, each hypothesis case by
  case); `Nine.lean` compiled (propext, Classical.choice, Quot.sound); 504/504 collisions confirmed by independent digits
  at 12 moduli (seven ≥ 10¹⁶); a class-digit search found exactly the two surviving classes. No gap. **Referee B**
  (`CHECK-B.md`): PROVED AS STATED, re-derived by its own route; slips of presentation only.
- **Not checked:** Theorem S(a) itself (two readings) and nothing below 10¹⁶; `check.py`, `reproduce.sh` (not run); the
  remark on XII16 O1 (B); B did not compile.
- **Trust:** a proof by an outside contributor, read twice independently here; the local step in Lean (compiled here),
  the reduction to it in writing; rests on Theorem S(a) (written, checked twice); no human has read it. Contributed by
  Lumen.

## C12.47 Conjecture 12, the class (4; 2; 16): for b − 1 ≥ 10¹⁶ its ends are < m/16 + 100√m (closes XII16 O2 from 10¹⁶): a contributed written proof with a finite table (Lumen, pull request 64), checked twice here (2026-12-18; `contrib/lumen/four-sixteenth/`, `contrib-checks/pr64/`)

- **Theorem** (the referees' statement): for every m = b − 1 ≥ 10¹⁶ and every digit 1 ≤ x < m with gcd(x², m) = 4 and
  x³ = 2mA + 8ε (equivalently 2x³ = 4mA + 16ε), A odd, ε = ±1: J(x) < m/16 + 100√m and K(x) < m/16 + 100√m. No condition
  on the odd part of m, on v₂(m) ≥ 2 or on 5 | m. Hence no digit of this class has an end ≥ ⌈m/10⌉ from 10¹⁶; this removes
  (4; 2; 16) from Theorem L's table (XII16 O2).
- **Sharpness** (B's controls): x = m/2 + 2ε is always a class digit and reaches m/16; the √m term is needed (at
  m = 2,400,000,712 = 8P, K = m/16 + 1.715√m); the largest (end − m/16)/√m over every class digit for m = 4M,
  3 ≤ M ≤ 25,000 is 2.335; the constant 100 is not sharp.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; 49 ledger checks in exact fractions at 10¹⁶, 0 failures; the
  18,848-case table recomputed; brute force over every class digit for every 4 | m ≤ 16,000 (25,678 digits); `Sweep.lean`
  compiled (two local algebraic steps, not the theorem). At m = 9.8·10¹⁵ two of the text's constants fail. Slips: r ≤ 361
  and R ≤ 361 where r ≤ 360, R ≤ 359 (only more conservative); a remark on (L3). **Referee B** (`CHECK-B.md`): PROVED AS
  STATED (on the analytic side, given XII15's lemmas as checked in their readings); its own ledger; 103,309 exact pairs
  for §3, 0 failures; exact ends of 189,424 class digits and at 16 moduli up to 2.5·10⁹; the threshold 10¹⁶ is bound by
  the sweep (H/N < 1/380: m ≥ 9.8·10¹⁵), not by the Fourier step. Remarks: the true bounds are smaller than r ≤ 361,
  H ≤ 260,642 (B: r ≤ 300).
- **Not checked:** B did not recompute the R = 1, 7 interval table (A did); `sweep.py`'s extra bisection tests (read,
  not run); XII15 beyond the lemmas named; B did not compile.
- **Correction to XII16:** its §8 O2 remark "ends ≤ m/16 at 4P, 8P" is not exact; a dated note points here
  (`PUSH24/XII16/PROOF.md` §8).
- **Trust:** a written proof with a finite table by an outside contributor, read twice independently here, the table
  recomputed here; Lean for two local steps only; no human has read it. Contributed by Lumen.

## CUBE.3 Conjecture 9: the full independent recount; every chunk of the cube counts at bases 27, 28, 30 recounted by separate code, all equal (2026-12-16 18:44 → 2026-12-17 about 16:15 UTC; the M4, collected and compared on eventeo 2026-12-18; `REVERIFY/RC9-LAUNCH.md`, `REVERIFY/c89/rc9/collected/`)

- **What:** every one of the 19,779 chunks of the published conjecture 9 count (183 at base 27, 6,696 at 28, 12,900 at
  30) recounted on the M4 by the verifier's own code (`REVERIFY/c89/cube.c`, not the program behind the published
  counts), six low-priority processes for about 21 hours.
- **Validation before the launch:** 31 chunks eventeo had recounted (identical apart from the CPU field), 30 published
  chunks with the full build (levels and hit lists equal), and 16 diagnostic windows (all lines identical).
- **Result** (`collected/compare_rc9.out`, last line EQUAL): chunks 183 / 6,696 / 12,900 all present; candidates
  195,528,140,641 / 7,181,322,244,728 / 13,808,714,635,451 equal to the published totals; exact hits 97 / 1,743 / 509
  equal; every chunk's level counts equal; disagreements 0. Collected by the coordinator on 2026-12-18 (sha256 of
  19,878 files equal; the comparison run on eventeo). Raw outputs: one archive `collected/rc9-1216.tar.gz` (1.4 MB,
  sha256 beside it).
- **So** the item "not checked: a full independent recount" of CUBE.2 is done: conjecture 9's count is recounted in full
  by separate code. Conjecture 8 at base 30 stays at its 1 % sample (C8.2).
- **Trust:** measured: exact count by this program's code, recounted in full by separate code on another machine; equal.

## C12.46 Conjecture 12, the 591 bases b − 1 = 2^i·3^j with i, j ≥ 3 and 16,000,000 < b − 1 < 10¹⁶: no nice two-run number: a contributed proof with a finite computation (Lumen, pull request 62), checked twice here, the computation re-run in full here; with C12.45 the whole family 2^i·3^j is settled (2026-12-18; `contrib/lumen/smooth-bridge/`, `contrib-checks/pr62/`)

- **Theorem** (the referees' statement): for the 591 bases b − 1 = m = 2^i·3^j, i, j ≥ 3, 16,000,000 < m < 10¹⁶ (from
  17,006,112 = 2⁵·3¹² to 9,882,774,340,543,152 = 2⁴·3³¹), every digit has both ends < E = ⌈.0888·m⌉; so there is no nice
  two-run number there. It does not use pull request 60, the exact run or the five rows.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED. A full re-run with its own lists: 228,153,294 digits (units
  198,280,230, e = 2 28,807,020, e = 3 1,066,044), both ends of every one certified, none uncertified; its unit list
  (its own weights) is smaller than the contribution's (271,708,482) and it finds ten direct bases against the
  contribution's eleven; all 4,156 cube–cube certificates and 34,711 sampled square–cube certificates replayed in Python
  big integers; brute-force completeness at all 97 members below 1.6·10⁷ and at the 21 smallest in-range bases (no long
  end); `Adjust.lean` compiled (the §2.2 step only). **Referee B** (`CHECK-B.md`): PROVED AS STATED; its own enumeration
  reproduces the contribution's three counts (units 271,708,482, e = 2 28,807,020, e = 3 1,066,044, total 301,581,546)
  and the eleven direct bases; its own certifier at 19 bases plus a 300,000-digit sample at a 20th; brute force at the
  four smallest affordable members (no digit with an end ≥ E).
- **Combined:** with C12.45, C12.46, the exact run (C12.44), the rows (C12.35 3^e, C12.37 2^e, C12.38 4·3^j, C12.39/C12.40
  9·2^i, C12.41 3·2^i) and the case b − 1 ≡ 2 (mod 4) (Proposition V, for 2·3^j), conjecture 12 holds for every base
  with b − 1 = 2^i·3^j (only base 10 has a nice two-run number). Each part keeps its own label; the combined statement
  is in writing and by computation, each part checked at least twice; nothing in Lean. What is left of the
  heavy-smooth family above 2·10¹⁷: the heavy-smooth members above 2·10¹⁷ whose cofactor prime to 6 is greater than 1: m of the forms (α′) 2^e·H′,
  (β′) 3^f·W, (γ′) 2^e·3^f·H of C12.43 (Corollary 12, Proposition L′) with m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) between 2 and
  10,560. Bases with 16,000,000 < b − 1 < 2·10¹⁷ outside the settled
  families remain open [superseded 2026-12-18: C12.53].
- **Trust:** a proof by an outside contributor with a finite computation, read twice independently here, the
  computation re-run in full here by separate code; not formalised (the Lean file proves one auxiliary step); no human
  has read it. Contributed by Lumen.
- **Since** (2026-12-20 17:35 UTC): in Lean for its bases with i ≥ 11 at m ≥ 10⁹ (`smooth_big`, F12S.11), given C12.62 and C12.63 (i); a hypothesis of the package only at its 194 bases with i ≤ 10 or m < 10⁹ (`c12_46r`).

## C12.45 Conjecture 12, b − 1 = 2^i·3^j with i, j ≥ 3 and b − 1 ≥ 10¹⁶: no nice two-run number: a contributed written proof (Lumen, pull request 60), checked three times here (2026-12-18; `contrib/lumen/smooth-interior/`, `contrib-checks/pr60/`)

- **Theorem** (the referees' statement): for b − 1 = m = 2^i·3^j with i, j ≥ 3 and m ≥ 10¹⁶, E = ⌈.0888·m⌉: a digit with an
  end ≥ E is x = 3y with y a unit and y³ ≡ ±1 (mod m/6) (at most 12 digits per base); base b has no nice two-run number.
  It uses neither the exact run nor pull request 58.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (three small slips: a monotonicity claim in §2.1 replaced by
  a direct bound; Q ≤ 243 rather than 248; an unexplained "q ≤ 1280"; plus the cited mixed-square period re-derived);
  all 26 ledger lines recomputed (binding: pass 2, g = 4, margin 13 %; with these parameters the ledger fails below about
  7·10¹⁵); all 6,564 interval certificates recomputed exactly; brute force on all 62 members ≤ 2·10⁶; direct tests at 41
  real members ≥ 10¹⁶; `Local.lean` compiled (auxiliary lemmas only). **Referee B** (`CHECK-B.md`): PROVED AS STATED
  (two cosmetic slips); its own ledger; brute force on all 72 members 216 ≤ m ≤ 2,985,984; the §4 conclusion tested at
  41 members ≥ 10¹⁶.
- **What neither checked:** the cited lemmas of XII5, XII15 and XII16 themselves (used as their readings state them);
  the XII15 propositions at the bar .0888 (taken from §13.2 and its readings); the ledger is in floating point (double
  precision with a safety factor), not interval arithmetic. A third reading of exactly these analytic inputs was
  started at 05:25 UTC (`contrib-checks/pr60/CHECK-C.md` when in) [done 2026-12-18: next bullet].
- **Third reading** (`CHECK-C.md`, 2026-12-18 05:36 UTC; the analytic inputs only): SOUND AS USED. The XII15
  projection inequalities at the bar .0888 (the bar enters in exactly four places, each re-derived), the ledger in
  rigorous interval arithmetic (all 23 projection lines hold at 10¹⁶; binding line pass 2, g = 4, Q 3–5, U 6–11, margin
  in [2.0886·10⁻³, 2.2589·10⁻³], 13 %; it fails near 6.2·10¹⁵), the unit argument through XII5 Lemma 9 with two
  residues (tested exactly), and the size hypotheses of the XII16 reflections (the false form of Corollary 5 is never
  used). Not redone: §1 case table, §4 certificates, brute force, §5, Lean.
- **Trust:** a written proof by an outside contributor, read twice independently here and its analytic inputs a third
  time, no gap that changes the statement; not formalised (the Lean file proves auxiliary lemmas only); no human has
  read it. Contributed by Lumen.
- **Since** (2026-12-20 17:35 UTC): in Lean for i ≥ 11 at m ≥ 10⁹ (`smooth_big`, F12S.11), given C12.62 and C12.63 (i); a hypothesis of the package only for 3 ≤ i ≤ 10 (`c12_45r`).

## C1.1 Conjecture 1 at base 32: the count is finished; R(32) = 1.0209 ± 0.0254, inside [½, 2]; the last step shows no deficit at the level measured (verdict by the rule fixed beforehand) (2026-12-10 → 2026-12-16 17:31 UTC; the M4, collected on eventeo and ivory; `DAN12/C1/`, `DAN12/C1/runs/`)

- **The count** (`runs/sum_b32.txt`): 720 pieces, all ended rc = 0; 315,360 chunks; candidates 338,267,855,850,524,
  **equal to the exact count**; error files clean; every copied file equal by sha256; all 98,024 listed level-0/1 roots
  re-verified with Python integers (`runs/roots_b32.txt`). It ran on the M4 from 2026-12-10 to 2026-12-16 17:31 UTC
  (about 6.5 days at low priority; no cost recorded).
- **Levels against the model frozen before the count** (`runs/compare_b32.out`; v3, the primary model):

  | level j | counted Q_j | v3 prediction | ratio | z |
  |---|---|---|---|---|
  | 0 | 1,640 | 1,594.0 | 1.0288 | +1.15 |
  | 1 | 96,384 | 96,475.4 | 0.9991 | −0.29 |
  | 2 | 1,107,415 | 1,107,102.5 | 1.0003 | +0.30 |
  | 3 | 4,102,348 | 4,095,791.1 | 1.0016 | +3.24 |
  | 4 | 5,819,959 | 5,812,261.0 | 1.0013 | +3.19 |
  | 5 | 3,289,234 | 3,285,128.8 | 1.0012 | +2.26 |
  | 6 | 690,631 | 690,897.9 | 0.9996 | −0.32 |
  | 7 | 43,145 | 42,710.5 | 1.0102 | +2.10 |
  | 8 | 312 | 337.0 | 0.9258 | −1.36 |
  | total | 15,151,068 | 15,132,298 | 1.0012 | +4.83 |

- **R(32)** = m(m − 1)·Q₀/(4·Q₁) = 1.0209 ± 0.0254 (1 σ), m = 16: inside the band [½, 2], about four times the quarter
  of the conjecture's inequality; the frozen model says 0.9914.
- **Last step** (level 0 hits against v3): base 32 alone H = 1,640, E = 1,594.03, ratio 1.0288, σ 0.0247; base 30 was
  866 against 926.86 (0.9343, σ 0.0340); pooled H = 2,506, E = 2,520.89, ratio 0.9941, σ 0.0200, 2 σ interval
  [0.9541, 1.0340]. **Verdict by rule 3 of `C1/SKETCH.md`: no deficit at the level measured.** Base 30's shortfall
  is not reproduced at base 32 (1.15 σ high).
- **The frozen model is not exact at the 0.1 % level:** levels 3, 4, 5 are 0.12–0.16 % above v3 (z = +3.24, +3.19,
  +2.26), the total is z = +4.83 above v3; level 8 has 312 against 337.0 (z = −1.36). The step ratios counted/fair for
  j = 2 … 6 are 0.990–0.992; the model's are 0.991.
- **What it establishes and what not:** data at one base, the first power of two with enough hits; the conjecture is
  a statement for large b = 2ᵏ and stays open. A penalty of "a few percent" at the last step is now bounded by the
  pooled interval (not below 0.954 at 2 σ under the frozen model); a fourfold penalty is excluded at base 32 as it was
  at base 30.
- **Collection** (`runs/COLLECT-2026-12-16.md`): the collection script stopped at its time limit during the file copy,
  and the same steps were done by hand with a compressed copy (every file equal by sha256) and the summaries computed
  on eventeo with the frozen-prediction checksums checked. The 1,440 raw log and error files are kept in one archive,
  which is not published.
- **Trust:** measured (exact count, one program validated beforehand as in C1.0, one machine; roots re-verified by
  separate code; no second full count).

## C12.44 Conjecture 12 verified in every base b ≤ 16,000,000 with b mod 5 ≠ 1 (b ≡ 1 mod 5: Proposition V): the exact run over 1,000,001 … 16,000,000 on a cluster, merged and verified here; with the recorded theorems, b − 1 = P, 3P, 4P, 7P, 8P, 9P closed for every prime and the five power rows for every exponent (2026-12-16, merge and sample 12:28–14:58 UTC; a cluster and eventeo; `PUSH24/XII6/anvil/`, `PUSH24/XII6/anvil/RESULT.md`, `PUSH24/XII6/anvil/result/`)

- **What:** the exact run of the compiled search (`PUSH24/XII6/bridge.c`, the program of C12.7 and C12.9) for every base
  1,000,001 … 16,000,000 with b mod 5 ≠ 1 (12,000,000 bases, 20,400 blocks), run by the user on a cluster with our
  package `PUSH24/XII6/anvil/`, merged and verified by our `merge.py` on eventeo: **VERIFIED**, every block complete,
  every base present exactly once and in order, every per-base checksum recomputing, 0 errors. Totals: pass-2 bases
  432,019; lines for a digit with an end ≥ ⌈L/2⌉ 932,898; end-passing pairs 320,829; words with u + v = L enumerated
  50,266,556,499; words through the digit-sum congruence 7,522; **nice two-run words: 0**. Every job reported its
  built program's self-test (15 reference bases byte-identical).
- **Trust:** measured: exact computation by one program; merge and checksums verified here; a different program
  (`PUSH24/XII15/exp1/c12pairs.c` with three additions) re-ran 205 bases with all digits, checked 600 bases (300 random
  over the whole range) on every reported value and on the slow-coset candidates, and checked all 208 pairs at the
  sampled bases split by split; no difference. **Limits** (RESULT.md §6): completeness on digits outside the slow-coset
  candidates was checked by a different program only at the 205 bases, and the random bases among them only up to
  7.6·10⁶; the 7,522 congruence words were not re-derived; the hash of the built program is not in the logs (the job
  script stops on a mismatch, and every job went on); no proof was re-read.
- **Consequences**, each resting on this computation together with the named theorem under its own existing label:
  1. Conjecture 12 is verified in every base b ≤ 16,000,000 (with C12.1, C12.9, and the fact that b ≡ 1 (mod 5) has no
     nice number at all).
  2. b − 1 = P: closed for every prime (Theorem P, C12.8, written, checked twice, with an exact computation, from
     m ≥ 6,880,923; in Lean from b ≥ 2²⁴, C12.11): every prime m ≤ 15,999,999 is in the run; what rests on the written
     Theorem P alone is now 16,000,000 ≤ m ≤ 16,777,214.
  3. b − 1 = 3P: closed for every prime (C12.16, written, checked three times, from P ≥ 3,700,000; largest prime below
     3,699,961, base 11,099,884).
  4. b − 1 = 4P: closed for every prime (C12.32, contributed, checked twice, from P ≥ 4,000,000; the run reaches exactly
     P ≤ 3,999,999).
  5. b − 1 = 7P: closed for every prime (C12.33, contributed, checked twice, from 7P ≥ 16,000,000; the run reaches
     exactly P ≤ 2,285,714; no prime in 2,285,712 … 2,285,740).
  6. b − 1 = 8P: closed for every prime (C12.34, contributed, checked twice, from P ≥ 2,000,000, pairs only; the run
     reaches exactly P ≤ 1,999,999); (O8) itself is no longer needed for conjecture 12.
  7. b − 1 = 9P: closed for every prime (C12.13, written, checked three times, from P ≥ 10⁶; the 67,954 bases with
     111,119 ≤ P ≤ 999,983 are in the run).
  With Proposition V (d = 2, 5, 6, 10: no nice number at all), every cofactor d ≤ 10 is now closed for every prime;
  d ≥ 11 stays as in C12.23 (Theorem U from P ≥ P₀(d); small P below P₀(d) open).
  8. The five power rows are closed for every exponent: 2^e (e = 20 … 23 in the run; e ≥ 24 C12.37), 3^e (e = 13, 14, 15
     in the run; e ≥ 16 C12.35), 4·3^j (j = 12, 13 in the run; j ≥ 14 C12.38), 9·2^i (i = 17 … 20 in the run; i ≥ 21
     C12.39, C12.40), 3·2^i (i = 19 … 22 in the run; i ≥ 23 C12.41); none of the 17 members in the run has b ≡ 1
     (mod 5), and all 17 were also checked with all digits by the independent program.
- **Statistics (data only):** all 320,829 end-passing pairs occur at m = G·P with G ∈ {3, 4, 6, 8, 9} and P the largest
  prime factor, 0 exceptions (extends XII15.E1 from 10⁶ to 1.6·10⁷): G = 4: 274,189 pairs at 144,468 bases; G = 8:
  44,118 at 37,119; G = 9: 1,247 at 1,123; G = 3: 1,108 at 985; G = 6: 167 at 161. By class: both digits g = 4 with
  |τ| ∈ {8, 16, 24}: 318,307 (no |τ| = 32); both g = 3, |τ| = 9: 1,275; both g = 9 with 2x³ ≡ ±27: 1,247; no pair mixes
  classes. The 932,898 long ends lie in five classes, (4; 1; 8) 874,739, (3; 1; 9) 24,074, (4; 1; 16) 21,786, (9; 2; 27)
  12,279, (9; 1; 27) 20, all inside Theorem L's table (with L⁺'s additions); a consistency check only, since the table
  is stated for m ≥ 2·10¹⁷.
- **What stays open for conjecture 12:** (i) bases with 16,000,000 < b − 1 < 2·10¹⁷ outside the settled families and
  rows; (ii) the heavy-smooth family above 2·10¹⁷ outside the settled rows (the family 2^i·3^j as a whole claimed,
  issue 59). The prime-m run on eventeo (`xii6prime`) is now a cross-machine check only.
   **Done 2026-12-17 05:45 UTC (coordinator):** the prime-m run finished (400 of 400 blocks); `merge.py` on eventeo: VERIFIED, 390,565
   bases (b − 1 prime, 10⁶ < b − 1 < 6,880,923), no digit with an end ≥ L/2, 0 nice two-run words
   (`PUSH24/XII6/runprime/MERGE.txt`). Cross-machine check (`PUSH24/XII6/runprime/crosscheck.py`, on eventeo): the
   output lines of all 390,565 bases are byte-identical in the eventeo run and in the cluster run
   (`PUSH24/XII6/runprime/CROSSCHECK.txt`: identical 390,565, different 0, missing 0). Same program on both
   machines: this checks the machines and the run machinery, not the program. A random all-digit sample by the
   different program (`c12pairs_e`, 150 random bases in 7,600,001 … 16,000,000, seed 20261217) was started on
   eventeo at 05:44 UTC to close the gap named in the limits above; result at the next cycle.
   **Note (2026-12-18 05:25 UTC, updated 06:04 UTC):** 146 of the 150 random bases in 7,600,001 … 16,000,000 compared
   with the cluster run by `compare_full.py` at 05:54 UTC, 0 differences; four still running; the final count will be
   added by the coordinator.
   **Final (2026-12-18 08:46 UTC, coordinator):** all 150 random bases finished (2026-12-17 05:44 → 2026-12-18 06:51 UTC on eventeo,
   122.1 core-hours, five processes); `compare_full.py` against the cluster run: 150 compared, 0 differences (the same E
   lines, the same pairs, the run's S line with nice = 0, bad = 0; five of the bases have long ends, one has an
   end-passing pair). Files: `PUSH24/XII6/anvil/result/random150_bases.txt`, `random150_compare_final.txt`,
   `random150_times.txt`. With this, random bases with the full all-digit treatment by the different program cover the
   whole range 1,000,001 … 16,000,000 (7 up to 7.6·10⁶ in sample (A), 150 above); the trust label of C12.44 is unchanged.
- **Cost:** cluster core-hours not recorded here; eventeo about 6.2 CPU-hours for the all-digit sample plus the merge.
- **Since** (2026-12-19 12:44 UTC): one of the two pillars of C12.72 (conjecture 12 settled); it is a named weak input
  there (one cluster run with partial re-runs).
- **Correction** (2026-12-20 03:39 UTC): [Correction 2026-12-20: the exact runs C12.1, C12.9 and C12.44 covered every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 and no other base was skipped; the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).]
- **Since** (2026-12-20 21:36 UTC): a second run of this computation with an independent program is PREPARED, not run (C12.81, `PUSH24/XII6/run2/`: program `c12x.c` v4 reviewed over four versions, cluster package tested in a container); whether it runs is with the user. This entry is still the only full run.

## C12.43 Conjecture 12: no nice two-run number for every base with b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (Corollary 12), with the walls for every divisor, Law B′, Theorem L and Theorem P (written, checked three times) (2026-12-16 05:39–09:08 UTC; ivory and eventeo; `PUSH24/XII16/`)

- **Results** (`PUSH24/XII16/PROOF.md`, m = b − 1): walls for every divisor D of m at integral and half-integral centres
  (Proposition 4, Corollary 5 (a)–(e), Proposition 6) and **Law B′** (Theorem B′): an explicit upper bound for the ends
  of a digit of a class (g; Q; |τ|) in terms of the divisors of m/g; tight on the data (largest ratio 0.99999).
  **Theorem L:** for m ≥ 2·10¹⁷ with 5 ∤ m and m ≢ 2 (mod 4), a digit with an end ≥ ⌈m/10⌉ exists only if
  m ∈ {3P, 4P, 8P, 9P}, P prime, or m is heavy-smooth: m of the form (α′) 2^e·H′ with H′ odd ≤ 2,177, (β′) 3^f·W with 3 ∤ W ≤ 10,560, or (γ′) 2^e·3^f·H with
  gcd(H, 6) = 1, H ≤ 2,688 (so m divided by its powers of 2 and 3 is at most 10,560); with a table class by class; Theorem L⁺ without the congruences;
  Theorem L₀ (the wall part from m ≥ 1.02·10¹⁰ without Theorem S); Proposition M; **Theorem P** (an end-passing pair only
  at those m).
- **Corollary 12: for every base with b − 1 ≥ 2·10¹⁷ that is not heavy-smooth there is no nice two-run number.** It uses
  C12.42 (Theorem S (a), (b)), the feasibility facts for 5 | m and m ≡ 2 (mod 4) (Proposition V), and for m = 3P, 4P,
  8P, 9P the earlier cofactor theorems (C12.16 with C12.15, C12.32, C12.34, C12.13), whose statements both readings
  opened and found to cover every prime in range with no further hypothesis.
- **Readings:** reading A (`READING-A.md`, written by the coordinator from the referee's returned text: the harness
  refused the referee's own write; scripts in `readA/`) re-derived every lemma and the ledger and wrote an independent
  table; reading B (`READING-B.md`, `readB/`) attacked the case split and hunted counterexamples on about 3.6 million
  wall checks and 90,000 exact ends: none. All their corrections were applied (revision of 07:37; list at the end of
  `PROOF.md`, checks in `rev1216/`); no statement changed. **A third reading (`PUSH24/XII16/READING-C.md`, 2026-12-16, finished 09:08 UTC) agrees: Corollary 12 proved as stated, no gap.** It did what the first two had not: it opened the proofs of the cited results (Theorem S (a), (b); the feasibility facts for 5 | m and m ≡ 2 mod 4; the cofactor theorems for 3P, 4P, 8P, 9P; [C12] and XII5 Lemma 1) and found each citation sound for every prime P ≥ 2.2·10¹⁶ (no cited proof assumes P below some size or rests on a computation over a limited range at this size; it did not referee those proofs again), and it computed exact ends with its own program for 234 class digits at 57 moduli between 1.02·10¹⁰ and 10¹² (G·P for G = 3, 4, 7, 8, 9, 12; composite and balanced cofactors; moduli just above and below the heavy-smooth cut-offs; 5 | m): no violation of Theorem B′ (tight to an additive 9–17 at G·P), three long ends, all in Theorem L's table (3P, 4P, 8P). The referee reported that a shell read of the earlier readings was refused by the harness and that it then read them with the file tool, at the end, as its brief allowed.
- **What it means:** the uniform exclusion that started at b − 1 ≥ 10^72,000 (contributed, C12.26) now starts at
  2·10¹⁷ outside the heavy-smooth family. Conjecture 12 remains OPEN: (i) the heavy-smooth family above 2·10¹⁷ (of which the rows 2^e, 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21),
  3·2^i (i ≥ 23) are settled by contributed proofs, and the family 2^i·3^j as a whole is claimed, issue 59; the forms
  with a small extra factor are open); (ii) every base with 1.6·10⁷ < b − 1 < 2·10¹⁷ outside the settled families (no
  method; computation reaches 1.6·10⁷); (iii) the range up to 1.6·10⁷ once the exact run is merged. Also open inside
  the proof's own list: the class (4; 2; 16) is not sharp; the bars below 1/10.
- **Trust:** written proof, checked twice; not in Lean; no human has read it; the cited earlier theorems were not
  re-proved by these readings (each was checked when recorded); exact ends were computed up to m ≈ 10⁶–10⁷ by the first two readings and for 234 digits at 10¹⁰–10¹² by the third, far
  below the theorem's range.
- **Since** (2026-12-18): superseded in range by C12.53 (no nice two-run number for every b − 1 ≥ 10¹⁴; contributed,
  each input checked twice, the logic of each synthesis by two).
- **Correction (2026-12-20 05:08 UTC; `F12S/AUDIT-STATEMENTS-C55.md` §0):** for Theorem L₀ and Proposition L′ as statements the
  label is "checked twice (XII16 readings A, B), with a third reading that tested them on data" (the third reading certified
  Corollary 12 and tested the table with the L′ constants on exact ends at 1.02·10¹⁰–10¹²); "three times" in the title holds
  for Corollary 12. Since 2026-12-20: Theorem L₀ with Proposition L′ (the wall part) is proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/C43/`), audited (F12S.7); the written proof remains the record of the argument.

## XII15.E2 Conjecture 12: the unproved §13 of Theorem S's text tested on exact data (an experiment, not a result) (2026-12-16 04:02–05:36 UTC; eventeo; `PUSH24/XII15/exp2/`)

- **Data:** every base to 2·10⁵ including 5 | m (a copy of the bridge with the 5 | m skip removed, validated against
  exact big-integer ends), the long-end data to 10⁶ (5 ∤ m), families to 1.6·10⁷ (`RESULT.md` has the table of ranges).
- **Observations:** no kill. Conjecture L holds from m = 784 (bases with a long end are 3P, 4P, 8P, 9P or 2^i·3^j);
  Conjecture P holds (largest exception m = 768); the general-divisor wall holds at every tested centre, also with the
  weaker hypothesis q·D ≥ 2 (FALSE, see the correction below); a second family of walls at half-integral centres appears in the data ([W-D½], not
  proved); Law B′ is tight in seven classes. Of the four open items, G = 7 and the balanced semiprime cofactor look
  like artefacts; the heavy-smooth family (2^i·3^j) is the one real obstacle.
- **What it is not:** observations on exact data; nothing here is proved.
- **Correction** (2026-12-16): the finding "[W-D] holds with the weaker hypothesis q·D ≥ 2" is FALSE for the pairs
  c ∓ qD, c ∓ 2qD: 135 counterexamples among 310,755 walls for b ≤ 2,200, the first at b = 70, x = 7, q = 2, τ = −4,
  D = 1, c = 3 (confirmed by both readings of C12.43 from the digits). The correct statements are Corollary 5 (a)–(e) of
  `PUSH24/XII16/PROOF.md` (C12.43).

## C12.42 Conjecture 12: Theorem S, a classification of long ends uniform in the factorisation of b − 1 (written, checked twice; it settles no new base by itself) (2026-12-16 01:39–04:07 UTC; ivory and eventeo; `PUSH24/XII15/`)

- **Theorem S** (`PUSH24/XII15/PROOF.md` §0) with m = b − 1 and g = gcd(x², m): (a) for every m ≥ 10¹⁶, whatever its factorisation, every non-unit digit x with
  an end J(x) or K(x) ≥ ⌈m/10⌉ has 2 ≤ g ≤ 9 and satisfies Q·x³ = g·m·A + τ with gcd(Q, A) = 1, τ ≠ 0 and
  2Q + |τ|/g ≤ 10, and lies in one of 15 explicit classes (g; Q; |τ|) (11 when 5 ∤ m and m ≢ 2 mod 4), with no
  exceptional digits; (b) for every m ≥ 2·10¹⁷ no unit digit has such an end (the proof includes a finite table of
  17,656 residue classes computed exactly); (c) Theorem S′: the same at the bar 3m/40 for non-unit digits, m ≥ 10²⁰,
  25 classes.
- **Readings:** reading A (`READING-A.md`, written by the coordinator from the referee's returned text: the harness
  refused the referee's own write; scripts in `readA/`) re-derived every ledger line with its own program and recomputed
  the table: (a), (b), (c) PROVED AS STATED, no gap. Reading B (`READING-B.md`, `readB/`) hunted counterexamples on
  adversarial bases and found none, and recomputed the table. The readings' corrections were applied (revision of
  04:07; list at the end of `PROOF.md` and in `rev1216/`); two requested corrections were declined with reasons; no
  statement or threshold changed.
- **Origin:** the route came from an outside consultation as a sketch (the consultation files are not published); every lemma
  was proved here, and the unit-digit part and the second pass are not the sketch's.
- **What it does not give:** it does not settle conjecture 12 for any new base by itself: it classifies which digits can have a long end;
  pairs of such digits, and the window between about 1.6·10⁷ and 10¹⁶, remain. Its §13 (end-length laws, the
  general-divisor wall, Conjectures L and P) is NOT proved. The earlier uniform result (b − 1 ≥ 10^72,000, contributed)
  is not superseded: it excludes nice two-run numbers outright there; this theorem is a structure statement from 10¹⁶.
- **Trust:** written proof, checked twice; not in Lean; no human has read it.
- **Since** (2026-12-20 15:26 UTC): XII15 (Theorem S's text) §2 (Lemma A, Corollary A, Lemma B), §3 Lemma C and §4 (Lemma D, Corollary D) are in Lean, contributed (pull requests 124, 126, 128) and checked by two AI referees each (C12.74–C12.76); two remarks for whoever formalises further: Proposition 1 uses Corollary D on a mixture of phases, covered literally by neither the written nor the Lean corollary (it follows from `pointwise`); and `Window.forbidden` alone does not give test (1) of the chain, while `long` + `lemmaA` + `lift` + `Window.disjoint` do (referee A's `test_one` in `contrib-checks/pr128/A/`).

## XII15.E1 Conjecture 12: every end-passing pair for 1,001 ≤ m ≤ 10⁶ with 5 ∤ m, and how it is excluded (an experiment, not a result) (2026-12-16 01:49–02:37 UTC; eventeo; `PUSH24/XII15/exp1/`)

- **Data:** 28,301 end-passing ordered pairs in 16,053 bases (5 ∤ m; the pair lists are the bridge's, every end
  recomputed by own code with 0 disagreements; exhaustive own run to b = 20,000).
- **Observations:** every pair occurs at m = G·P with G ∈ {3, 4, 6, 8, 9} and P the largest prime factor; above
  m = 31,622 exactly 12 classes, all same-prime; every split is excluded by a collision between the two ends within
  17·√m positions. The consultation's cross-end gap test is uninformative on real data (it fires only at m ≤ 1,432) and
  is dropped.
- **What it is not:** observations on exact data; nothing here is proved.

## C6R.4 Conjecture 6, constructive form: the pinned `Niceness.conj6constructive` is proved in Lean, unconditionally: `Conj6Full.conj6constructive`, audited (2026-12-15 21:01 – 2026-12-16 03:46 UTC; ivory and eventeo; `F6FULL/`)

- **Statement:** `Conj6Full.conj6constructive : Niceness.conj6constructive`, the pinned constant itself. In ordinary
  mathematics (the audit's quotable summary): there are a program p of the pinned log-cost RAM model and naturals C, e
  such that for every b = 2^k with k ≥ 3 and 4 ∤ k, p started on input [b] halts with total cost at most C·b^e and
  leaves in cell 0 a number n with n < b^(⌊(b−2)/5⌋+1), ℓ_b(n²) + ℓ_b(n³) = b, and at least 3b/4 distinct digit values
  among the base-b digits of n² and n³. Axioms `propext`, `Classical.choice`, `Quot.sound` only.
- **How:** package `F6FULL/conj6full` (2026-12-15 21:01–23:07 UTC): a case split over k < 29 handing each case to an
  existing, separately built theorem, and the conditional theorem `F6P.conj6constructive_of_small29` (C6R.3). The
  nineteen existence facts k = 3 … 27: C6W.3, C6W.5, the contributed Lean for 9 and 10, C6W.6, C6W.7, C6W.8, C6W.9;
  29–35 from C6A.3; k ≥ 36 from C6R.2. No new mathematics.
- **Audit** (`F6FULL/conj6full/AUDIT.md`, evidence `F6FULL/conj6full-audit/`; PASSED 2026-12-16 03:46 UTC, work from
  23:20): a full independent rebuild of the whole `C6K2` library (777 steps, every exit 0, 380 `leanchecker` replays,
  one module per process) and of the three small witness packages, then the assembly against those builds (`Main`,
  `Check`, `leanchecker Conj6Full.Main`: exit 0); every generated certificate, pack, root file and literal regenerated
  identically; the statement is the pinned constant, unchanged at the present upstream head `2c578d2`. **Not checked by
  it:** the kernel's GMP arithmetic (on numbers up to 3,758,096,384 bits); conj6a, conj6r, conj6x, conj6p and the
  conjectures library were used as built after source-hash checks (replayed in their own audits); the contributed
  `Witness.lean`/`AtPin.lean` certificate method; D recomputed exactly only at k = 27.
- **What a reader must know:** the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, unchanged at the present head
  `2c578d2`), for the family b = 2ᵏ with k ≥ 3 and 4 ∤ k only; for the 25 exponents k < 36 the program is a table of
  stored roots chosen from existence facts (existence only, no algorithm there, and the program cannot be printed from
  the proof); for k ≥ 36 it is the explicit audited program of C6R.2; C = 5191, exponent 3. It is checked by the Lean
  kernel and by independent audits, by no human. Nothing has been submitted to the conjectures' author; whether it
  counts as resolved there is his decision.
- **With the existence form** (`Niceness.conj6`, LEAN610.6): both pinned statements of conjecture 6 are now proved in
  Lean.
- **Trust:** Lean, audited once; no human has checked it.

## C6W.9 Conjecture 6, constructive form: a kernel-checked root at k = 27 (b = 134,217,728) against the pinned definitions, in Lean and audited (made 2026-12-15 17:45–20:59 UTC, audited with C6R.4, PASSED 2026-12-16 03:46 UTC; ivory and eventeo; `F6K2/conj6k2-27/`)

- **Statements** (`F6K2/conj6k2-27/`, library `C6K2`, an extension of `conj6k2-26`): `C6K2.witness_27 : ∃ n ∈
  Niceness.I (2^27), 3 * 2^27 ≤ 4 * Niceness.distinctLetters (2^27) n` and `C6K2.root_spec_27`. The root is a stored
  literal equal to the block-reset root `F6A.root 27` (the auditor's own construction equals it byte for byte);
  D = 101,716,160 against 3b/4 = 100,663,296.
- **Measured:** 22.5 minutes of kernel time, at most 10.1 GiB per step, about 53 GB of build products for the unified
  build of all six large exponents (`F6K2/conj6k2-27/NOTES.md`, `DIFF-FROM-26.md`); `LEAN_NAT_MAX_SIZE` raised as for
  k = 26.
- **Audit:** in `F6FULL/conj6full/AUDIT.md` (part A): the mirror matches its 1,454-line hash list; the difference from
  conj6k2-26 verified against `DIFF-FROM-26.md`; the whole library rebuilt and replayed (see C6R.4).
- **Trust:** Lean, audited once.

## C12.41 Conjecture 12, b − 1 = 3·2^i: no nice two-run number for every i ≥ 23: a contributed proof (Lumen, pull request 58), checked twice here (2026-12-16; `contrib/lumen/three-dyadic/`, `contrib-checks/pr58/`)

- **Theorem** (the referees' statement): for every i ≥ 23, base b = 3·2^i + 1 has no nice two-run number. With
  E = ⌈.084m⌉, E′ = ⌈.116m⌉: no digit has an end ≥ E′, and a digit with an end ≥ E is of the form 3A with A odd and
  9A³ ≡ ±3 (mod m) (or, for i ≥ 58, in the d = 3 table); the surviving high-end and low-end digits are equal, so they
  form no pair. Individual ends can be long: a digit with an exact end of 0.107·m exists at i = 25.
- **How:** 23 ≤ i ≤ 57 by a necessary list plus a finite computation, re-run here at every exponent with our own
  generator and certifier (referee A: 326,663 listed digits, the contribution's number, 653,326 ends all certified;
  referee B: its own generator with the same sizes, and exact end lengths at i = 23, 24); i ≥ 58 written, with finite
  tables, all recomputed here.
- **What follows (a conditional):** i ≤ 22 lies inside the exact run to 16,000,000; once that run is complete and
  merged, the row would be closed for every i.
- **Referee A** (`CHECK-A.md`) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap.
- **Not published:** referee B's raw outputs `contrib-checks/pr58/B/e23.out`, `e24.out` (3.0 and 3.1 MB), over the size
  limit; the program that regenerates them is published beside them.
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap, with the finite
  computation re-run here at every exponent; the contributed scripts were not run; not formalised; no human has read
  it. It rests on our earlier written results it cites ([C12], XII2 §0, XII5 Lemmas). Contributed by Lumen.

## C12.40 Conjecture 12, b − 1 = 9·2^i: no nice two-run number for 21 ≤ i ≤ 57 (a necessary list plus a finite computation re-run here at all 37 exponents); with C12.39 the row 9·2^i is settled for every i ≥ 21: a contributed proof (Lumen, pull request 56), checked twice here (2026-12-15; `contrib/lumen/nine-bridge/`, `contrib-checks/pr56/`)

- **Theorem** (the referees' statement): for b = 9·2^i + 1 with 21 ≤ i ≤ 57 and E = ⌈.0888m⌉, every digit
  1 ≤ x ≤ m − 1 other than m − 3 has J(x) < E and K(x) < E, while J(m − 3), K(m − 3) ≤ m/9 + 4 (square periodicity);
  hence base b has no nice two-run number. The necessary list (§§1–3) is proved for every i ≥ 21; the exclusion of its
  members is a finite computation.
- **The computation, re-run here at all 37 exponents** (`contrib-checks/pr56/RUNS-ALL-EXPONENTS.md`, written by the
  coordinator from the outputs): referee A's program at i = 21, 26, 27, 30, 44, 57, the coordinator with the same
  program at the other 31; referee B's own, independent generator and certifier at i = 21, 30, 44, 57 with the same
  counts. 2,717,574 digits disposed of, the contribution's number. Ten ends at i = 24, 25, 26 for which this search
  stopped early have exact lengths under 0.0002·m (computed with referee B's exact-ends program).
- **With C12.39:** the row b − 1 = 9·2^i is settled for every i ≥ 21; i ≤ 20 lies inside the exact run
  (9·2^20 = 9,437,184), so once that run is complete and merged the row would be closed for every i (a conditional).
- **Referee A** (`CHECK-A.md`) and **referee B** (`CHECK-B.md`): PROVED AS STATED (necessary list and computation), no
  gap; slips only.
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap, with the finite computation re-run here at every exponent; the contributed
  scripts were not run; not formalised; no human has read it. It rests on our earlier written results it cites
  ([C12], XII5 Lemmas, XII2 §0, and the methods of the earlier rows). Contributed by Lumen.

## C12.39 Conjecture 12, b − 1 = 9·2^i: no nice two-run number for every i ≥ 58: a contributed written proof (Lumen, pull request 54), checked twice here and a third check of its finite ingredient (2026-12-15; `contrib/lumen/nine-dyadic/`, `contrib-checks/pr54/`)

- **Theorem** (the referees' statement): for b = 9·2^i + 1 with i ≥ 58 and E = ⌈.0888m⌉: no digit x with gcd(x, 6) = 1,
  or with x ≡ 2 (mod 4) and 3 ∤ x, has an end ≥ E; every digit with an end ≥ E is an odd multiple of three, with end
  ≤ m/9 + 4; consequently base b has no nice two-run number (the argument also excludes the one-run case).
- **The threshold is a margin:** the referees find nothing failing at i = 57; the first written conditions fail at
  i = 56 (the §3 even-r integer test at d = 8: 0.2997, 0.5993, 1.199 of its bound at i = 58, 57, 56 in referee A's
  table) and i = 55 (the §5 hitting condition); referee B: none of the analytic inequalities is binding at 58, the
  tightest being §5 (ratio 2.73) and the d = 8 integer test (3.34).
- **Readings:** referees A and B: PROVED AS STATED (A: with §5 not reproduced; B: three parts checked by their
  conclusions on exact data). **Referee C** (`CHECK-C.md`) recomputed the one finite ingredient the two had only
  tested by its conclusion, the 1,296 interval certificates of §5 and the period-6 argument: PROVED AS STATED; every
  recorded statistic matches; the period-6 argument checked directly at every exponent up to 300.
- **Not published:** referee B's raw files `contrib-checks/pr54/B/c_14.txt` … `c_17.txt` (2.1, 4.3, 8.8 and 18.4 MB), over
  the size limit; the scripts that regenerate them are published beside them.
- **Trust:** a written proof by an outside contributor, read twice (and its §5 a third time) independently here, no gap; the contributed
  scripts were not run; not formalised; no human has read it. It rests on our earlier written results it cites
  ([C12], XII5 Lemmas, XII2 §0, and §5.3 of the contribution for b − 1 = 2^e, checked under C12.37). Contributed by Lumen.

## C12.38 Conjecture 12, b − 1 = 4·3^j: no nice two-run number for every j ≥ 14 (supersedes C12.36's j ≥ 29): a contributed proof (Lumen, pull request 52), checked twice here (2026-12-15; `contrib/lumen/mixed-bridge/`, `contrib-checks/pr52/`)

- **Theorem** (the referees' statement): for every j ≥ 14 and b = 4·3^j + 1 there is no nice two-run number. j ≥ 19 by
  the written proof with a finite local table (110 pairs (q, |t|), 176 residues mod 6561; recomputed twice, equal to the
  Lean bit set); j = 14 … 18 by end enumeration (every digit with gcd(x², m) ∈ {1, 4} at both ends, odd x with 3 ‖ x at
  its high end; square periods for the rest), re-run here in full with our own program
  (`contrib-checks/pr52/RUNS-J14-J18.md`, written by the coordinator from the outputs: two windows at j = 18 needed a
  larger table and were re-run with it, both certified) and at j = 14 also by referee B's independent all-digit
  computation (max J + max K = 2,629,687 < L = 3,826,376). It uses neither the exact run nor pull request 50, and is
  independent of C12.36.
- **Binding inequality at j = 19** (referee B): the short test on the grid relation for d = 27,
  7.1·27·2699·430·16 = 3.5597·10⁹ ≤ 4·3^19 (ratio 0.7657); at j = 18 several written conditions fail.
- **What follows (a conditional):** j ≤ 13 lies inside the exact run to 16,000,000; once that run is complete and merged,
  the row 4·3^j would be closed for every j.
- **Referee A** (`CHECK-A.md`) and **referee B** (`CHECK-B.md`): PROVED AS STATED (written and computed parts), no gap.
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap, with the computation for 14 ≤ j ≤ 18 re-run here in full; the contributed
  scripts were not run; not formalised; no human has read it. It rests on our earlier written results it cites
  ([C12] of XII2 §0, XII5 Lemmas 1–9, XII8 Lemmas 1–3, and an adaptation of XII14 §2 re-derived in the text). Contributed by Lumen.

## C6W.8 Conjecture 6, constructive form: a kernel-checked root at k = 26 (b = 67,108,864) against the pinned definitions, in Lean and audited; the pinned `conj6constructive` now follows (C6R.3) from a root at k = 27 alone; it is still not proved (2026-12-15, audit passed 18:49 UTC; ivory and eventeo; `F6K2/conj6k2-26/`)

- **Statements** (`F6K2/conj6k2-26/`, library `C6K2`, an extension of the audited `F6K2/conj6k2` by one exponent):
  `C6K2.witness_26 : ∃ n ∈ Niceness.I (2^26), 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) n` and `C6K2.root_spec_26`; a
  new glue lemma `C6K2.fin_of_parts` (the final check is done in three kernel declarations), proved for all inputs.
  Axioms `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`.
- **Root:** the contributed row of C6W.1 by its block formula; margin D − 3b/4 = +2,446,058 (the auditor's own exact
  count: D = 52,777,706).
- **Measured:** 10.8 minutes of kernel time, at most 8.6 GiB per step, 8.6 GB of build products. A resource setting of
  the kernel (`LEAN_NAT_MAX_SIZE`) must be raised for numbers of this size; the audit shows that without it the kernel
  refuses with an error; it never changes a truth value.
- **Audit** (`F6K2/conj6k2-26/AUDIT.md`, evidence `F6K2/conj6k2-26-audit/`; PASSED): an audit of the difference from
  `F6K2/conj6k2` (`DIFF-FROM-25.md`, verified file by file) plus a full rebuild of k = 21 and 26 from an empty build
  directory on a separate checkout (41 + 160 steps, 78 of them `leanchecker` replays, one module per process; every
  exit 0); the auditor's own exact computation of the root (bit length 348,966,088) and the kernel's bit length and
  residues agree. It proves one more existence statement, not `conj6constructive`.
- **Consequence:** with C6R.3 and C6W.7, the pinned `conj6constructive` now follows in Lean from a root at one
  exponent, k = 27; it is still not proved.
- **Trust:** Lean, audited once.
- **Since** (2026-12-16): k = 27 (C6W.9) and the pinned `conj6constructive` itself (C6R.4).

## C6W.7 Conjecture 6, constructive form: kernel-checked roots at k = 21, 22, 23, 25 against the pinned definitions, in Lean and audited; the pinned `conj6constructive` now follows (C6R.3) from roots at k = 26 and 27 alone; it is still not proved (2026-12-15, audit passed 16:46 UTC; ivory and eventeo; `F6K2/`)

- **Statements** (`F6K2/conj6k2/`, library `C6K2`): `C6K2.witness_21`, `witness_22`, `witness_23`, `witness_25 : ∃ n ∈
  Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`, and the explicit-root forms `C6K2.root_spec_<k>`;
  the soundness lemmas `C6K2.chain_sound`, `chain_sound'` are proved for all inputs. Axioms `propext`,
  `Classical.choice`, `Quot.sound` only; no `sorry`.
- **Roots:** the contributed rows of C6W.1 by their block formula (no root literal in the package); margins
  D − 3b/4 = +49,684, +140,182, +365,520, +1,965,500.
- **Method** (differs from C6W.6's): a permutation network of conditional swaps driven by untrusted masks (2k − 1
  stages), with literal checkpoints between declarations so that the kernel frees memory. At k = 25 (b = 33,554,432):
  4.4 minutes of kernel time, at most 6.2 GiB, 2.7 GB of build products. Certificates and checkpoints are regenerated
  by the build, not stored, and need not be trusted: the soundness lemmas make every accepted certificate correct
  (the audit, `AUDIT.md`, "Certificates regenerated deterministically").
- **Audit** (`F6K2/conj6k2/AUDIT.md`, evidence `F6K2/conj6k2-audit/`; PASSED): rebuilt from an empty build directory on
  a separate checkout with the package's own `build.sh` (95 + 103 steps, every exit 0); `leanchecker` passes on each of
  the 95 modules, one per process; the auditor's own exact computation rebuilds each root from the contributed row
  and gives membership in I_b and the four margins; the Lean roots equal those integers. It proves four existence
  statements, not `conj6constructive`, and nothing at k = 26.
- **Consequence:** with C6R.3, the pinned `conj6constructive` now follows in Lean from roots at two exponents,
  k = 26 and k = 27; it is still not proved.
- **Trust:** Lean, audited once.
- **Since** (2026-12-15): the root at k = 26 is kernel-checked (C6W.8); the statement now waits on k = 27 only.

## C12.37 Conjecture 12, b − 1 = 2^e: every end below (b − 1)/10 for every e ≥ 24, so no nice two-run number (e ≥ 30 written, 24 ≤ e ≤ 29 by exhaustive computation re-run here): a contributed proof (Lumen, pull request 46), checked three times here (2026-12-15; `contrib/lumen/smooth-ends/`, `contrib-checks/pr46/`)

- **Theorem** (the referees' statement): for b = 2^e + 1 with e ≥ 24, every digit 1 ≤ x ≤ m − 1 (m = 2^e) has both ends
  below ⌈m/10⌉, so base b has no nice two-run number. e ≥ 30 by the written proof; 24 ≤ e ≤ 29 by an exhaustive check of
  the digits with 4 ∤ x (the digits with 4 | x are short by §1), re-run here in full with our own program
  (`contrib-checks/pr46/RUNS-E26-E29.md`; referee A's report for e = 24, 25). It does not use the exact run.
- **Binding inequality:** (9² + 11²)·85³ = 124,053,250 < 2^27 (ratio 1.08 at e = 30); three conditions fail at e = 29.
- **Lean:** the contributed `Dyadic.lean` compiled here (`contrib-checks/pr46/LEAN-COMPILE.md`): two auxiliary lemmas,
  not the theorem.
- **New in kind:** with C12.35 and C12.36, a third row of bases whose b − 1 has no large prime factor (C12.14 concerned
  the per-base cover check, not these arguments).
- **Readings:** referees A, B and C: PROVED AS STATED for the written part, no gap.
- **Our own computations, separate from the contribution's claim:** the referees' exhaustive runs found the end bound
  true for every digit at 9 ≤ e ≤ 22 (referee B: all digits; the third reader: all digits to e = 21) and for the digits
  with 4 ∤ x at e = 23 (referee A, the third reader), and false at e ≤ 8 (long ends exist at e = 7 and 8; referees A, B,
  C). Together with the published verification of every base ≤ 1,000,000 (which covers e ≤ 19), the referees' exhaustive
  runs on every digit at 20 ≤ e ≤ 22 (referee B) and the contribution for e ≥ 24, the row b − 1 = 2^e is settled for every
  e except e = 23 (b = 8,388,609, inside the exact run in progress), where the end bound is checked by computation only
  for the digits with 4 ∤ x. For the digits with 4 | x the contribution's §1 gives a short end by a step that does not
  depend on e beyond the window lemma (the square period m/16 is shorter than the window; confirmed in `CHECK-A.md` §1,
  `CHECK-B.md` §3 and `CHECK-C.md` (Lemma 2); the computed part at 24 ≤ e ≤ 29 relies on the same step), and
  m/16 < ⌈m/10⌉ − 4 holds at e = 23; read with that step, e = 23 is settled too. No report states it at e = 23
  explicitly, so this last inference is ours and has not been read by a referee.
- **Trust:** a written proof by an outside contributor, read three times independently here, no gap, with an
  exhaustive computation for 24 ≤ e ≤ 29 re-run here in full; the contributed scripts were not run; not formalised (the
  contributed Lean file proves auxiliary lemmas only); no human has read it. It rests on our earlier written results
  it cites (XII5 Lemmas, XII2 §0). Contributed by Lumen.
- **Addendum** (18:51 UTC, 2026-12-15): the inference above about e = 23 (the digits with 4 | x by the contribution's §1) is
  replaced by a computation. The coordinator ran referee B's program (`contrib-checks/pr46/B/ends3.c`, unchanged) on every
  digit at e = 23 (`contrib-checks/pr46/RUN-E23-ALL.md`: all 8,388,607 digits, every residue modulo 4, no long low or high
  end, the longest about m/16; one program, one run). So the row b − 1 = 2^e is settled for every e: e ≤ 19 by the verification of every base ≤ 1,000,000; e = 20, 21, 22 by
  referee B's all-digit exhaustive computation of the end bound; e = 23 by the same program run by the coordinator on
  every digit (one program, one run; `contrib-checks/pr46/RUN-E23-ALL.md`: all 8,388,607 digits, every residue modulo 4,
  no long low or high end, the longest about m/16); 24 ≤ e ≤ 29 by the contribution's computation re-run here; e ≥ 30 by
  the contributed written proof.
- **Since** (2026-12-20 19:08 UTC): the same statement is derived in Lean from six other recorded results taken as hypotheses (C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹)) by the contributed `Lumen.Dyadic.c12_37` (pull request 134, C12.79); in the package it is DERIVED, not proved outright (F12S.12). The support changes; this entry's written part and computation are no longer inputs of the main theorem and remain an independent second route. Referee B of 134 checked all 16,777,215 digits at e = 24: none long.

## C6R.3 Conjecture 6, constructive form as pinned: the program part as a CONDITIONAL theorem, in Lean and audited; `conj6constructive` is equivalent to roots at nineteen exponents k < 29; the pinned `conj6constructive` is NOT proved (2026-12-15, audit passed 15:39 UTC; ivory and eventeo; `F6P/`)

- **Statements** (`F6P/conj6p/`, library `F6P`, on top of `F6R/conj6r` and `F6X/conj6x`):
  `F6P.conj6constructive_of_small`: if every member 2ᵏ of the pinned family with k < 36 (25 exponents) has a root
  n ∈ I(2ᵏ) with 3·2ᵏ ≤ 4·distinctLetters(2ᵏ, n), then `Niceness.conj6constructive`; `F6P.conj6constructive_of_small29`:
  the same with k < 29 (nineteen exponents; 29–35 discharged by C6A.3). The conclusion is the pinned constant itself.
  The audit also compiled the converse, so `conj6constructive` is **equivalent** to the existence of roots at those
  nineteen exponents. Axioms `propext`, `Classical.choice`, `Quot.sound`; no `sorry`. C = 5191, exponent 3.
- **The program** (the audit's wording): `progP (storedRoot h)`, a table of 25 stored numbers in front of F6R's audited
  program, which is unchanged and relocated to offset 203. For k < 36 the stored numbers are chosen from the
  hypothesis, so the program is a table of 25 stored roots, not a computation of them: existence only, no algorithm.
  This is within the letter of the pinned statement, which bounds nothing about the program's size. For k ≥ 36 it is
  the audited program of C6R.2, unchanged.
- **Package:** four modules (Dispatch, Main, Small29, Probe), 501 lines; build head `96963fd` (from the prover's
  log, as the audit reports it; the package's own `NOTES.md` left its build table and git head as placeholders and
  is not published).
- **Audit** (`F6P/conj6p/AUDIT.md`, evidence `F6P/conj6p-audit/`; PASSED): rebuilt on a separate checkout from an
  empty build directory, one module at a time; every module, `Check.lean` and `leanchecker` (one module per process)
  exit 0; no `sorry`; the statements are kernel-identical to the auditor's own transcriptions; conj6r, conj6x and
  conj6a not rebuilt or edited; the auditor's own interpreter ran the program with stand-in roots of the largest
  admissible size. **Not checked:** the proofs line by line (the kernel is the evidence); no run with any real root for
  k < 36; no run at any k ≥ 36.
- **What is left for the unconditional theorem:** of the nineteen exponents, thirteen have audited kernel-checked roots
  (every admissible k ≤ 19; k = 9, 10 by contributed Lean checked here); six are open in Lean: 21, 22, 23, 25, 26, 27.
- **Trust:** Lean, audited once; a conditional theorem, not `conj6constructive`; no human has read it.
- **Since** (2026-12-15): roots at k = 21, 22, 23, 25 are kernel-checked (C6W.7); the statement now waits on k = 26, 27
  only.
- **Since** (2026-12-16): the root at k = 27 is kernel-checked (C6W.9) and the pinned statement is proved
  unconditionally (C6R.4).

## C12.36 Conjecture 12, b − 1 = 4·3^j: no nice two-run number for every j ≥ 29: a contributed written proof (Lumen, pull request 50), checked three times here (2026-12-15; `contrib/lumen/mixed-ends/`, `contrib-checks/pr50/`)

- **Theorem** (the referees' statement): for every j ≥ 29 and b = 4·3^j + 1 there is no nice two-run number
  [a]^u[c]^v. Written proof only; nothing for j ≤ 28 (claimed by the contributor, issue 51; j ≤ 13 lies inside the
  exact run to 16,000,000); nothing for other rows 2^i·3^j. It does not use the exact run.
- **Binding inequality:** 7.1·36²·2592·B·1.1·10⁷ ≈ 2.62·10¹⁴ ≤ m; margin 4.6 % at j = 29; fails at j = 28.
- **New in kind:** with C12.35, the first results on conjecture 12 for rows of bases whose b − 1 has no large prime factor, the part where our own
  route was closed (C12.14; that entry's "fails as a route" concerned the per-base cover check, not these arguments).
- **Readings:** referees A, B and C: PROVED AS STATED, no gap; the third readings opened the proofs of the cited lemmas (XII5 Lemmas 1–9, XII8 Lemmas 1–3, XII14 §2, XII2 §0) and
  found no hidden use of primality in the parts used (XII8 Lemma 3(c) and XII14 §2 Step 2 need a prime; neither is
  used, the second is replaced correctly).
- **Trust:** a written proof by an outside contributor, read three times independently here, no gap; the contributed
  scripts were not run; not formalised; no human has read it. It rests on our earlier written results it cites (XII5,
  XII8, XII14 §2, XII2 §0, as above). Contributed by Lumen.
- **Superseded in range** (2026-12-15): by C12.38 (j ≥ 14), an independent proof.

## C12.35 Conjecture 12, b − 1 = 3^e: no nice two-run number for every e ≥ 16 (e ≥ 19 written, e = 16, 17, 18 by exhaustive computation re-run here): a contributed proof (Lumen, pull request 48), checked three times here (2026-12-15; `contrib/lumen/ternary-ends/`, `contrib-checks/pr48/`)

- **Theorem** (the referees' statement): if b − 1 = 3^e with e ≥ 16, base b has no nice two-run number. e ≥ 19 by the
  written proof; e = 16, 17, 18 by an exhaustive check (every unit has both ends below ⌈0.0888m⌉, every digit with
  v₃ = 1 its high end; square periods for the rest), re-run here with independent programs: e = 16 by two programs,
  e = 17 and e = 18 by one (`contrib-checks/pr48/RUNS-E17-E18.md`: at e = 18, 4 of 602,654,094 windows needed a
  larger search cap and were re-run with it; all certified). Not a short-end claim: a digit divisible by 3 exactly once
  can have a long low end (up to m/9 + 1). Nothing for e ≤ 15 (inside the exact run). It does not use the exact run.
- **Binding inequality:** 7.1·27·16·54.01·6900 ≈ 1.143·10⁹ < 3^19 (margin 1.7 %); fails at e = 18.
- **New in kind:** with C12.36, the first results on conjecture 12 for rows of bases whose b − 1 has no large prime factor, the part where our own
  route was closed (C12.14; that entry's "fails as a route" concerned the per-base cover check, not these arguments).
- **Readings:** referees A, B and C (C on the written part, e ≥ 19): PROVED AS STATED, no gap; the third readings opened the proofs of the cited lemmas (XII5 Lemmas 1–9, XII8 Lemmas 1–3, XII14 §2, XII2 §0) and
  found no hidden use of primality in the parts used (XII8 Lemma 3(c) and XII14 §2 Step 2 need a prime; neither is
  used, the second is replaced correctly).
- **Trust:** a written proof by an outside contributor, read three times independently here, no gap, with an
  exhaustive computation for e = 16, 17, 18 re-run here by independent programs (e = 17, 18 by one program each); the
  contributed scripts were not run; not formalised; no human has read it. It rests on our earlier written results it
  cites (as above). Contributed by Lumen.

## C6A.3 Conjecture 6, constructive form: the root property for every admissible k ≥ 29 (was 36), in Lean and audited: `F6X.conj6_constructive_29`; new exponents exactly 29, 30, 31, 33, 34, 35 (2026-12-15 13:38–15:05 UTC; ivory and eventeo; `F6X/`)

- **Statement** (`F6X/conj6x/F6X/Main.lean`): `F6X.conj6_constructive_29 : ∀ k : ℕ, 29 ≤ k → ¬ 4 ∣ k → F6A.root k ∈
  Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k)`: the audited `F6A.conj6_constructive`
  (C6A.2) with the literal 36 replaced by 29 and nothing else (kernel `Expr` equality), about the same `F6A.root`.
- **How:** two more digit families on the rows of the block-reset root, and one certificate per exponent whose 29 closed
  facts the kernel evaluates (`decide +kernel`). Proved counts 0.75447, 0.78051, 0.78735, 0.75604, 0.78132, 0.79501 of b
  at k = 29, 30, 31, 33, 34, 35; the smallest margin is at k = 29: 2,399,975 digit values.
- **Package** `F6X/conj6x` (library `F6X`, six modules, 784 lines, on top of `F6A/conj6a` as a path dependency); axioms
  `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`. Design 13:38–14:26 UTC (`F6X/BLUEPRINT-F6X.md`, with its
  notes), one proving leg to 14:40 (eleven statements, none changed), audit to 15:05.
- **Audit** (`F6X/conj6x/AUDIT.md`, evidence `F6X/conj6x-audit/`; PASSED): rebuilt from an empty build directory on a
  separate checkout, every exit 0, no `sorry`; `leanchecker` replays each of the six modules; `F6A/conj6a` unchanged
  and not rebuilt. Strictly stronger than `F6A.conj6_constructive`, weaker than the written theorem (k = 27 not
  covered). The auditor's own exact computation reproduces every certified count; at k = 18, 19, 22, 23 the two new
  families give true digits of the cube; the count fails at k = 25, 26, 27, so the range is honest. **Not checked:** the
  proofs line by line (kernel, `leanchecker` and the axiom lists are the evidence); no true-digit comparison at
  k = 29–35.
- **What it is not:** k = 27 is not covered; it says nothing about the program below 36 (C6R.2 is unchanged: the
  pinned program statement is proved only for k ≥ 36); it does not prove `conj6constructive`.
- **Trust:** Lean, audited once; no human has read it.

## C12.34 Conjecture 12, b − 1 = 8·P: no nice two-run number for every prime P ≥ 2,000,000; lowers C12.30's 200,000,000 to the boundary of the exact run: a contributed written proof (Lumen, pull request 44), checked twice here (2026-12-15; `contrib/lumen/eight-bridge/`, `contrib-checks/pr44/`)

- **Theorem** (the referees' statement): for every prime P ≥ 2,000,000 (so P ≥ 2,000,003) and b = 8P + 1 there is no
  nice two-run number. Pairs only: the individual-digit bound (O8) is not claimed for 2·10⁶ ≤ P < 2·10⁸. It does not use
  the exact run.
- **What follows (a conditional):** the exact run to 16,000,000 covers exactly P ≤ 1,999,999 for d = 8; once it is
  complete and merged, cofactor eight is closed for every prime. Until then 125,000 ≤ P < 2,000,000 is open.
- **Binding inequality** (referee A): 99³ + 6³·69² = 1,998,675 < P (closes from P = 1,998,676; margin 1,328 at
  2,000,003). Referee B names the end error of §2 as the first of its checked items to fail (about P = 1,969,554).
- **Referee A** (`CHECK-A.md`; the contributed `Pair.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED,
  no gap; expository or cosmetic slips only.
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap; the contributed scripts
  were not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests
  on the checked contributions and our earlier written results it cites (the text of pull request 36 (C12.30), the
  ±24 class bound of pull request 38 (C12.31), Lemmas 7–8 of `PUSH24/XII5/`, Corollary 8 of `PUSH24/XII14/`, §0 and
  Lemma 5 of `PUSH24/XII2/`, Theorem 2 of `PUSH24/XII8/`). Contributed by Lumen.

## C6W.6 Conjecture 6, constructive form: kernel-checked roots at k = 17, 18, 19 against the pinned definitions, in Lean and audited (2026-12-15, audit passed 13:15 UTC; ivory and eventeo; `F6K/`)

- **Statements** (`F6K/conj6k/`, library `C6K`): `C6K.witness_17`, `C6K.witness_18`, `C6K.witness_19 : ∃ n ∈ Niceness.I
  (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`; the soundness lemma `C6K.ok2_sound` is proved for all
  inputs. Axioms `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`, no `native_decide`.
- **Roots:** the C6M roots n_17 and n_19 (C6M.1) and the contributed row of C6W.1 for k = 18; margins D − 3b/4 = +366,
  +1,091, +1,431.
- **Method:** all digits as fields of one natural number, a sorting network of word-parallel conditional swaps, an
  order check and a count, evaluated by the kernel; at most 12 s and 4.5 GB per exponent.
- **Audit** (`F6K/conj6k/AUDIT.md`, evidence `F6K/conj6k/audit/`; PASSED): rebuilt from an empty build directory on a
  separate checkout with the package's own `build.sh`, every step exit 0; `leanchecker` passes on each of the 12 modules,
  one module per process; the auditor's own exact computation, building each root from its source definition, gives
  membership in I_b and the three margins, and the Lean roots equal those integers. **Limits as the audit states them:**
  three existence statements, not `conj6constructive`; `leanchecker` crashes when given several Mathlib-importing
  modules in one process (each module passes alone); the field calculus is trusted to the kernel, not re-proved by hand.
- **State:** until today these three exponents had roots by exact computation only. With C6W.3, C6W.5 and the
  contributed k = 9, 10, the witness statement is now in Lean for every admissible k ≤ 19.
- **Trust:** Lean, audited once.

## C5.8 Conjecture 5 in Lean for every base b ≥ 20, audited: `F5C.conj5_holds : Niceness.conj5` with b₀ = 20 and `F5C.theoremA_20`; it formalises the contributed C5.5 (2026-12-15 12:01–12:40 UTC; eventeo and ivory; `F5C/conj5c/`)

- **Statements** (`F5C/conj5c/F5C/Final.lean`): `F5C.theoremA_20 : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
  Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n`; `F5C.conj5_holds : Niceness.conj5 := ⟨20, F5C.theoremA_20⟩`;
  `F5C.theoremC_20` (b ≥ 20, k ≥ `Conj5.KK b`, feasible ⇒ a k-nice n). The pinned statement and definitions are imported
  unchanged (rev `7eb2feab`). Axioms `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`. K is not evaluated.
- **In ordinary mathematics** (the audit's wording): for every integer base b ≥ 20 there is K such that for every
  k ≥ K, if some n has ℓ_b(n²) + ℓ_b(n³) = kb and n² + n³ ≡ k·b(b−1)/2 (mod b − 1), then some n has every digit
  0, …, b−1 exactly k times among the base-b digits of n² followed by those of n³.
- **What it formalises:** the contributed written proof C5.5 (Lumen, pull request 18: changed target state marginals,
  no interior condition), as a change to the audited construction (C5.4, C5.6): only `Astar` is redefined (with a
  helper `Ystar`); eight modules are copies of the earlier package differing only in their import line; the
  contributed file `Interior.lean` is included byte-identical (credited to Lumen); new modules `IC20`, `Classes20`,
  `Final`. About 530 new or changed lines; one proving leg, 12:01–12:20 UTC (`F5C/conj5c/NOTES.md`).
- **Audit** (`F5C/conj5c/AUDIT.md`, PASSED, 12:20–12:40 UTC): rebuilt on a separate checkout, every exit 0, no log
  mentions `sorry`; dependencies byte-identical to their audited mirrors and not rebuilt; `theoremA_20` is the target
  statement token for token and equivalent to the written theorem (the positive-n form compiled); it implies the
  b ≥ 216 statement of C5.6 (compiled); not vacuous: every k is feasible in base 20, so the theorem gives k-nice numbers
  in base 20 for unboundedly many k (compiled); the eight copied modules differ only in the import line;
  `Interior.lean` is sha256-identical to the contributed file. The auditor's own exact check of the new interior
  condition for 20 ≤ b ≤ 300: it holds at every base, smallest ratio 1.1107 at b = 22 (the old design fails at exactly
  the 19 bases named in pull request 18). **Not checked:** the proofs of the forked lemmas (kernel only); `Conj5.KK b`
  (not evaluated); the dependencies were not re-audited (byte identity only).
- **What follows:** conjecture 5 is in Lean for every b ≥ 20 (first from 4096, C5.4; then 216, C5.6). **The bases
  2 ≤ b < 20 are covered only by the contributed written proof C5.7 (checked three times), not in Lean**; that proof is
  a different construction, so its formalisation is a separate, larger job.
- **Trust:** Lean, audited once; no human has read it.

## C12.33 Conjecture 12, b − 1 = 7·P: no nice two-run number for every prime P with 7P ≥ 16,000,000 (P ≥ 2,285,741); lowers C12.28's threshold to the boundary of the exact run: a contributed written proof (Lumen, pull request 42), checked twice here (2026-12-15, checks to 10:24 UTC; `contrib/lumen/seven-bridge/`, `contrib-checks/pr42/`)

- **Theorem** (the referees' statement): for every prime P with 7P ≥ 16,000,000 (P ≥ 2,285,715; the smallest is
  2,285,741), m = 7P, b = 7P + 1: every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < m/10; hence no nice two-run number in base
  7P + 1, by the closing argument of Theorem U (S7 §5; Corollary 7 not needed). It settles (O7) for these P; no class is
  left out.
- **What follows (a conditional):** the exact run to 16,000,000 covers exactly P ≤ 2,285,714 for d = 7; once it is
  complete and merged, cofactor seven is closed for every prime. Until then 142,857 < P < 2,285,715 is open.
- **Binding inequalities:** √m/T < .005001 (.0049999855 at the smallest prime, relative margin 2·10⁻⁴); next the
  Lemma R count, 1.0130 against 1 + 8/√P = 1.0053.
- **Referee A** (`CHECK-A.md`; `Margin.lean` compiled) and **referee B** (`CHECK-B.md`, from S7 at the new size):
  PROVED AS STATED, no gap; two cosmetic slips each.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,
  with the contributed Lean file (floor facts and the count inequality) compiled; one from the earlier text and its foundations), no gap; the contributed scripts were not run; not
  formalised (the contributed Lean file proves auxiliary facts only); no human has read it. It rests on our earlier
  written results: the inputs of pull request 32 (C12.28): [C12], Lemmas 1–8 of `PUSH24/XII5/`, Theorem W of `PUSH24/XII9/`, Lemma R of `PUSH24/XII7/`; and its text S7 as checked there. Contributed by Lumen.

## C12.32 Conjecture 12, b − 1 = 4·P: no nice two-run number for every prime P ≥ 4,000,000; lowers C12.29's threshold from 36,000,000: a contributed written proof (Lumen, pull request 40), checked twice here (2026-12-15, checks to 10:25 UTC; `contrib/lumen/four-bridge/`, `contrib-checks/pr40/`)

- **Theorem** (the referees' statement): for every prime P ≥ 4,000,000, m = 4P, b = 4P + 1: every digit 1 ≤ x ≤ m − 1 has
  J(x), K(x) < P/2 + 140 if x is even and J(x), K(x) < 3P/10 − 150 if x is odd. With Corollary 4 of `PUSH24/XII14/` and
  [C12], no nice two-run number in base 4P + 1 for every prime P ≥ 4,000,000; this settles (O4) there. The exact run is
  not a premise.
- **Binding inequality:** 49·35³ + 5³·121² = 3,931,000 < P (the argument closes from 3,931,001; the claim recorded is
  4,000,000). New: a parity saving in the Fourier mass for odd digits, the median step with the W weights kept, and
  sharper Fourier masses.
- **Open for d = 4:** primes 250,000 ≤ P < 4,000,000, until the exact run to 1.6·10⁷ is complete (it covers exactly
  P ≤ 3,999,999).
- **Referee A** (`CHECK-A.md`; `Bridge.lean` compiled) and **referee B** (`CHECK-B.md`, from the text of pull request 34
  and its foundations; Lean not compiled, by assignment): PROVED AS STATED, no gap; expository slips. They count the
  "six intervals" slip differently (A: up to 10 pieces; B: at most 5 runs); harmless either way.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,
  with the contributed Lean file (auxiliary identities) compiled; one from the earlier text and its foundations), no gap; the contributed scripts were not run; not
  formalised (the contributed Lean file proves auxiliary facts only); no human has read it. It rests on our earlier
  written results: pull request 34's text (C12.29) as checked there, Lemmas 3–8 of `PUSH24/XII5/` and Lemma R of `PUSH24/XII7/` (cited, not re-proved), Corollary 4 of `PUSH24/XII14/` and [C12]. Contributed by Lumen.

## C12.31 Conjecture 12, b − 1 = 8·P: an end bound for the class τ = ±24 inside 𝒦₈ (P ≥ 400,000): a contributed written proof (Lumen, pull request 38), checked twice here; settles nothing of (O8) by itself (2026-12-15, checks to 10:07 UTC; `contrib/lumen/eight-24/`, `contrib-checks/pr38/`)

- **Theorem** (the referees' statement): for every prime P ≥ 400,000, m = 8P, b = m + 1, every digit 1 ≤ x ≤ m − 1 with
  gcd(x², m) = 4 and x³ ≡ ±24 (mod 4m) (at most six digits) has J(x), K(x) < min(13m/100, m/12 + 12·P^(3/4)); the
  second bound is the smaller exactly for P ≥ 1,067,427.
- **What it is:** an end bound for one class. The class lies inside 𝒦₈, and (O8) concerns digits outside 𝒦₈, so it
  proves no part of (O8); it is not needed for C12.30 (the ±24 digits are handled there by Corollary 8(a)/(b)).
- **Referee A** (`CHECK-A.md`; `Class24.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED; two slips in the
  justification of the overlap estimate (2), corrected in the reports, the margins intact when recomputed exactly.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,
  with the contributed Lean file compiled; one from `PUSH24/XII14/PROOF.md` §6), no gap; the contributed scripts were
  not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests
  on our earlier written results: [C12] and Lemmas 1–2 of `PUSH24/XII5/`. Contributed by Lumen.

## C12.30 Conjecture 12, b − 1 = 8·P: no nice two-run number for every prime P ≥ 200,000,000, unconditionally ((O8) in that range): a contributed written proof (Lumen, pull request 36), checked twice here (2026-12-15, checks to 10:07 UTC; `contrib/lumen/cofactor-eight/`, `contrib-checks/pr36/`)

- **Theorem** (the referees' statement): for every prime P ≥ 200,000,000, m = 8P, b = m + 1: every digit 1 ≤ x ≤ m − 1
  outside 𝒦₈(m) = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)} has J(x), K(x) < 0.5999·P. Since
  0.5999·P ≤ L − P − 1,029 from P ≥ 10,288,000, this is (O8) of `PUSH24/XII14/PROOF.md` §6 for P ≥ 2·10⁸.
- **Consequence:** with Corollary 8(c), no nice two-run number in base 8P + 1 for every prime P ≥ 200,000,000,
  **unconditionally** (both referees): pairs inside 𝒦₈ are excluded by Corollary 8(b), which uses only Proposition E;
  the ±24 class is not on the path.
- **Referee A** (`CHECK-A.md`; `Eight.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap;
  wording slips only.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,
  with the contributed Lean file compiled; one from `PUSH24/XII14/PROOF.md` §6), no gap; the contributed scripts were
  not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests
  on our earlier written results: Lemmas 1–8 of `PUSH24/XII5/` (not Theorem C), Lemma R of `PUSH24/XII7/` §6, and Corollary 8 of `PUSH24/XII14/` (with Proposition E, Theorem 3 of `PUSH24/XII8/`, M2 of `PUSH24/XII2/` and [C12]). Contributed by Lumen.
- **Threshold lowered** (2026-12-15): to P ≥ 2,000,000 by C12.34 (pairs; (O8) itself not claimed below 2·10⁸).
- **Since** (2026-12-20 03:39 UTC): with C12.73, (O8) holds for every prime P ≥ P₀(8).

## C12.29 Conjecture 12, b − 1 = 4·P: no nice two-run number for every prime P ≥ 36,000,000 ((O4)): a contributed written proof (Lumen, pull request 34), checked twice here (2026-12-15, checks to 10:07 UTC; `contrib/lumen/cofactor-four/`, `contrib-checks/pr34/`)

- **Theorem** (the referees' statement): for every prime P ≥ 36,000,000, m = 4P, b = 4P + 1: every digit 1 ≤ x ≤ m − 1
  has J(x), K(x) < P/2 + 140 if x is even and J(x), K(x) < 3P/10 − 150 if x is odd. This is (O4) of
  `PUSH24/XII14/PROOF.md` §6.
- **Consequence:** with Corollary 4 of `PUSH24/XII14/` (a nice two-run number of base 4P + 1 has an odd digit) and [C12],
  no nice two-run number in base 4P + 1 for every prime P ≥ 36,000,000.
- **Referee A** (`CHECK-A.md`; `Four.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap. Slips: two
  inequalities written the wrong way round (§3.2, §3.3); the weighted form of inequality (1) of XII-5 (weights with
  V(0) ≤ 1) is used but not stated there, an immediate extension to be written out; others harmless.
- **Threshold lowered** (2026-12-15): to P ≥ 4,000,000 by C12.32.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,
  with the contributed Lean file compiled; one from `PUSH24/XII14/PROOF.md` §6), no gap; the contributed scripts were
  not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests
  on our earlier written results: Lemmas 1–8 of `PUSH24/XII5/` (inequality (1) in a weighted form), Lemma R of `PUSH24/XII7/`, Corollary 4 of `PUSH24/XII14/` and [C12]. Contributed by Lumen.

## C12.28 Conjecture 12, b − 1 = 7·P: no nice two-run number for every prime P ≥ 3,603,600 (contains (O7)): a contributed written proof (Lumen, pull request 32), checked twice here (2026-12-15, checks to 10:07 UTC; `contrib/lumen/cofactor-seven/`, `contrib-checks/pr32/`)

- **Theorem** (the referees' statement): for every prime P ≥ 3,603,600 (the smallest is 3,603,619), m = 7P: every digit
  1 ≤ x ≤ m − 1 has J(x), K(x) < m/10; hence no nice two-run number in base 7P + 1, directly by the closing argument
  of Theorem U (`PUSH24/XII14/` §4); Corollary 7 is not needed, and so neither is Theorem C of XII-5. It contains (O7)
  and more (every digit, not only the classes).
- **Referee A** (`CHECK-A.md`; `Seven.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap; wording
  slips only. Thin margins noted: 0.004 at the threshold; |d₀| ≤ 0.639 holds by 2.5·10⁻⁴.
- **Threshold lowered** (2026-12-15): to 7P ≥ 16,000,000 by C12.33.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,
  with the contributed Lean file compiled; one from `PUSH24/XII14/PROOF.md` §6), no gap; the contributed scripts were
  not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests
  on our earlier written results: [C12], Lemmas 1–8 of `PUSH24/XII5/` (not Theorem C), Theorem W of `PUSH24/XII9/`, Lemma R of `PUSH24/XII7/` and the closing argument of Theorem U (`PUSH24/XII14/`). Contributed by Lumen.

## C8.2 Conjecture 8: an independent recount by separate code; bases 24 and 26 in full, base 30 by a 1 % sample; no disagreement (2026-12-15; eventeo; `REVERIFY/2026-12-15-conj8-9-recount.md`, `REVERIFY/c89/`)

- **Code:** written from the pinned Lean definitions without reading this program's counting code; it reproduces
  the published Q_j at bases 12 to 20.
- **Recounted in full:** base 24: 60, 2,040, 12,198, 19,780, 9,455, 1,150, 23; base 26: 91, 3,651, 25,944, 53,086,
  35,740, 7,370, 350; equal level by level, root lists equal.
- **Base 30, sampled:** 30 random chunks (1 % of the candidates), every chunk equal at every level; all 51,686
  listed base-30 roots are correct, so Q₁ ≥ 50,820. Falsifying the conjecture at base 30 would need more than 40 %
  of the level-1 roots to have been missed.
- **Not done:** base 30 beyond 1 %.
- **Trust:** counted exhaustively by this program's code; bases 24 and 26 independently recounted in full; base 30
  supported by the 1 % sample and the 40 % margin.

## CUBE.2 Conjecture 9: an independent recount by separate code; lower bound and candidate tiling in full, upper bound supported by random samples (3.2 %); no disagreement (2026-12-15, to 09:18 UTC; eventeo; `REVERIFY/2026-12-15-conj8-9-recount.md`, `REVERIFY/c89/`)

- **Code:** written from the pinned Lean definitions without reading this program's counting code; only the
  published output (per-chunk `C` lines, hit lists) was read. 9.03 core-hours over two verifiers (shared with C8.2).
- **Record:** S = 97 + 1,743 + 509 = 2,349 against ΣE₃ = 2,338.16 (N₃, β₃, E₃ agree to the last digit); the pinned
  `conj9` (bases 27, 28, 30) holds iff 2,105 ≤ S ≤ 2,571.
- **Lower bound, proved independently:** all 2,349 listed hits are pandigital cubes in range, so S ≥ 2,105.
- **Candidate sets and coverage, checked independently** (`REVERIFY/c89/tiling.py`): recomputed from the definition (base 27:
  195,528,140,641 candidates; base 28: 7,181,322,244,728; base 30: 13,808,714,635,451); the published chunk records
  tile each set exactly (183, 6,696 and 12,900 chunks; no gap, no overlap). This checks the records, not the
  computation inside each chunk.
- **Upper bound, supported by samples, not proved:** uniformly random published chunks recounted; in every one the
  hit count equals the published one and the hits equal the listed hits: base 27, 15 of 183 chunks, 8.24 % of the
  candidates, 8 = 8 hits; base 28, 213 of 6,696, 3.19 %, 45 = 45; base 30, 405 of 12,900, 3.14 %, 15 = 15; pooled
  633 chunks, 3.20 %, 68 = 68. Breaking the upper bound needs M ≥ 223 missed hits; if they were placed at random,
  the chance of seeing none in the sample is at most 0.0007 pooled (≤ 0.0008 if all in base 28, ≤ 0.0009 if all in
  base 30, ≤ 5·10⁻⁹ if all in base 27). This says nothing about an error confined to a small structured set of
  candidates that the random chunks avoid.
- **Not done:** a full independent recount (about 2 more core-hours for base 27, about 100 and 190 for bases 28
  and 30). Planned here on the M4 (plan line RC9).
- **Trust:** conjecture 9 is counted exhaustively by this program's code; the lower bound is independently proved;
  the upper bound rests on this program's own count, with the samples as support.
- **Since** (2026-12-18): the full independent recount is done (CUBE.3): every chunk equal.

## C6R.2 Conjecture 6, constructive form as pinned, restricted to k ≥ 36: `F6R.conj6constructive_from36`, in Lean and audited; the pinned `conj6constructive` is NOT proved (2026-12-15 02:50–06:03 UTC; ivory and eventeo; `F6R/`)

- **Statement** (`F6R/conj6r/F6R/Main.lean`):
  `theorem conj6constructive_from36 : ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36, RAM.RunsWithin p [b]
  (C * (b : ℝ) ^ k) (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0))`. It is the pinned
  `Niceness.conj6constructive` token for token, with `powTwoFamily` replaced by `F6R.powTwoFamilyFrom 36` =
  {2ᵏ : k ≥ 36, 4 ∤ k}.
- **Witnesses:** the program `F6R.prog` (273 instructions in 17 segments, a closed term on no axioms), C = 5190,
  exponent 3. The program computes `F6A.root k` (C6A.2), whose correctness condition the audited
  `F6A.conj6_constructive` supplies.
- **Package** `F6R/conj6r` (library `F6R`): eight modules, 2,805 lines, integration head `4fa0a79`, path dependency
  `../conj6a` (= `F6A/conj6a`); no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only; 44
  `decide +kernel`, no `native_decide`.
- **How it was made:** design 02:54–04:47 UTC (`F6R/BLUEPRINT-F6R.md`, `F6R/BLUEPRINT-F6R-NOTES.md`), proving legs
  05:05–05:27, merge of 22 hunks and build 05:28–05:39, audit 05:40–06:03.
- **Audit** (`F6R/conj6r/AUDIT.md`, passed): rebuilt module by module on a separate checkout, every exit 0, no `sorry`
  (F6A not rebuilt; its sources byte-identical to the audited mirror). The statement is the pinned one token for token
  (the auditor's own transcription type-checks against it); the pinned constants are used and nothing shadows or
  redefines them. The restricted family is a subset of `powTwoFamily`, and the auditor compiled that the pinned
  statement implies the restricted one: so **the pinned `conj6constructive` is NOT proved**; the members 2ᵏ with
  k < 36 are not covered. Not vacuous: the family is infinite, the theorem has no hypotheses, the post-condition and
  the cost bound are not degenerate.
- **The auditor's own runs** (own interpreter of the pinned machine, own transcription of `F6A.root`; eventeo,
  about 2.5 CPU-minutes): at k = 14, 15, 18, 19 the output equals `F6A.root k`; at k ≤ 13 and at k = 17, 21, s = 0
  and the output is a two-term sum, not the root (the proof needs s ≥ 1, and s ≥ 2 holds for every admissible
  k ≥ 36); 4·D ≥ 3b fails at every runnable k (D/b ≤ 0.40; the theorem claims it only for k ≥ 36); the cost is at
  most 3.81·b³ (at k = 3) against 5190·b³.
- **What follows:** the program statement is proved in Lean for k ≥ 36. For k = 27–35 a root is proved in writing
  (C6A.1) and for k ≤ 26 by witnesses (C6W.1–C6W.5), but no verified program covers k < 36. The pinned statement (one
  program for all k ≥ 3, 4 ∤ k) is open. C6R.1 stands except that its sentence about the three missing roots is
  overtaken by C6W.4.
- **Trust:** Lean, audited once; the design refereed once (no wrong statement). Runs whose output equals the root
  exist at k = 14, 15, 18, 19 (auditor and referee, literal execution) and at k = 22, 23, 25, 26, 27 (referee, power
  loops by their exact closed form). **No run exists at any k ≥ 36**; there the evidence is the kernel-checked proof
  alone.
- **Addendum** (2026-12-15, design referee, `F6R/REFEREE.md`, code and outputs in `F6R/referee/`; finished about
  06:11 UTC): no statement of `F6R/BLUEPRINT-F6R.md` is wrong; every group sound as stated (the machine read
  literally against the pinned `Machine.lean`, the compiler and loop cost, the width rules, the seventeen fact lists
  including adversarial random memories with 0 failures, the cost sum 5173 + 17 = 5190, the sizes for 36 ≤ k ≤ 400,
  the final reduction). Its own interpreter (the three power loops replaced by their exact closed form with exact
  cost, equal to literal execution for k ≤ 19) gives output = `F6A.root k` at k = 14, 15, 18, 19, 22, 23, 26, 27 and,
  the first run at an exponent k ≡ 1 (mod 4) with s ≥ 1, at k = 25 (cost 1.130·10¹⁵ = 0.0402·k·b²); at k = 5, 9, 13,
  17, 21 and every k ≤ 11, s = 0 and the output differs from the root, as the auditor found; on inputs outside the
  family the program always halts. Not checked: any full run at k ≥ 29 (k = 29 would take about 17 hours). Slips,
  none changing a statement: `root_eq_hsum` carries a hypothesis 1 ≤ s it does not need (harmless in the proved
  Lean statement); `fst_fConsts` is a tautology (harmless); the blueprint's §0 lists too few k with s = 0 (s = 0 for
  every k ≤ 11 and k = 13, 17, 21); a test running loop 7 at k ≥ 38, k ≡ 2 (mod 4) will not finish. The last two
  have a dated note in the blueprint; no Lean file was edited.
- **Since** (2026-12-15): the pinned statement is reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (C6R.3, a conditional
  theorem; the program for k < 36 is a table of stored roots).
- **Since** (2026-12-16): the pinned `conj6constructive` is proved for the whole family (C6R.4), with this
  program for k ≥ 36 and a table of stored roots below.

## C12.27 Conjecture 12: a second, independent exact search above b = 10⁵, run on 5,309 bases; no nice two-run number there, in agreement with the published record (2026-12-15 02:57–05:50 UTC; eventeo; `REVERIFY/2026-12-15-c12-second-implementation.md`, `REVERIFY/c12-second/`)

- **What it is:** an implementation of the conjecture 12 search independent of `PUSH24/XII6/bridge.c` (the only
  program above 10⁵ so far): `c12.c` (search) and `brute.c` (plain brute force), written from the pinned definitions
  only; `PUSH24/XII6/` was not opened until the program, its validation and all production runs were finished.
  Discard rules, each a proved statement: LOW (the b-adic low digits of c²/m² and −c³/m³), HIGH (the top digits of
  a²/m², a³/m³ with a proved precision margin, and the length rule), AM (a = m); survivors through the digit-sum
  congruence and an exact check of n², n³.
- **Validation:** identical to plain brute force (no filter) on every base 2–116 (both find only 69 in base 10);
  every candidate's discard reason checked digit by digit against exact n², n³ on every base 7–115 with candidates
  (88 bases, 6.79·10⁶ candidates, 0 mismatches); stratified samples on every base 116–2,000 (682,800 candidates,
  0 mismatches); b = 100,000 and 100,003 with exact roots; sanitizer builds clean.
- **Run** (measured: exact computation, run once; about 2.3 eventeo core-hours): every base 2–2,000 and 5,309 bases
  above 100,000: every base 100,000–105,999 (4,800 with a possible root length; b ≡ 1 mod 5 has none), all 419
  bases b ∈ (10⁵, 10⁶] whose b − 1 has largest prime factor ≤ 11 and is prime to 5 (164 with b − 1 7-smooth, 255 with
  largest prime factor 11), and 100 random b ∈ (10⁵, 10⁶] (b ≢ 1 mod 5).
- **Result:** no nice two-run number in any base covered, except 69 in base 10. All 5,309 bases are in the C12.9 run,
  which reports none nice there; the low-end diagnostics match exactly where the definitions coincide (1,580 of the
  1,582 common (b, c) in 101–2,000; the other two are the published program's cap at L − 1; equal at five large
  block bases); the high-end diagnostics are different quantities, not comparable value by value. No disagreement
  with the published record was found.
- **Cost:** 8–20× slower than `bridge.c` (about b^1.5 per base against about b); the whole range 10⁵–10⁶ would take
  about 1,500 eventeo core-hours with it, so it is a spot-check program.
- **What follows:** above 10⁵, these 5,309 bases now rest on two independent programs; the rest of 100,001–1,000,000
  rests on `bridge.c` alone (C12.9).
- **Trust:** measured (exact computation, run once), validated as above; the comparison with the record was made
  after the runs.

## CLT.2 The central limit theorem for the number of distinct digits with rate (ln b)^(3/4)·b^(−1/4): a contributed written proof (Lumen, pull request 26), checked twice here (2026-12-15, checks to 05:19 UTC; `contrib/lumen/clt-rate/`, `contrib-checks/pr26/`)

- **Theorem** (the referees' recordable statement): for every b ≥ 2^100 with b mod 5 ≠ 1, n uniform on I_b and D the number
  of distinct digits of n² and n³, with the same centring μ_b = b(1 − (1 − 1/b)^b) and scale σ_b (the (b, b) occupancy
  variance) as CLT.1's Corollary A: sup_x |P(D ≤ μ_b + xσ_b) − Φ(x)| ≤ 100·(ln b)^(3/4)·b^(−1/4) (7.159·10⁻⁵ at
  b = 2^100 + 1). CLT.1 had 180·(ln b)^(2/3)·b^(−1/6). With (1 − 1/e)b and c₀b in place of μ_b, σ_b: add 1.3/√b.
- It cites CLT.1's §2 and Lemmas 3, 8–12 (checked twice) and the Lean statement `Edge.E1` at two parameter sets (every
  hypothesis checked against the Lean statement). No local limit theorem and no rare-event conclusion.
- **Referee A** (`CHECK-A.md`, from the text; `Transfer.lean` compiled: it proves the one expansion step (5) ⇒ (6)) and
  **referee B** (`CHECK-B.md`, from the foundations; the proof's own terms total 85.3·u at b = 2^100 + 1, a 15 % margin):
  PROVED AS STATED.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations); the contributed scripts were not run; not formalised (the contributed `Transfer.lean` compiles
  and proves one step); no human has read it. Contributed by Lumen.

## C12.26 Conjecture 12: D ≤ (1 − 10^(−12,000))·b for every two-run root when b − 1 ≥ 10^72,000; so no nice two-run number there, the lowest threshold so far (in writing): a contributed written proof (Lumen, pull request 24), checked three times here (2026-12-15, checks to 05:11 UTC; `contrib/lumen/c12-bridge/`, `contrib-checks/pr24/`)

- **Theorem** (the referees' recordable statement): let m = b − 1 ≥ 10^72,000 (any factorisation), L = ⌈b/5⌉, and
  n = [a]^u[c]^v with u, v ≥ 1, u + v = L, 1 ≤ a ≤ m, 0 ≤ c ≤ m (a = c, c = 0, c = m, a = m and a run of length one all
  allowed). Then the digits of n² and n³ together take at most (1 − 10^(−12,000))·b distinct values; hence no nice number
  in these bases has a root with at most two runs.
- **Referee A** (`CHECK-A.md`, from the text) and **referee B** (`CHECK-B.md`, from the foundations): PROVED AS STATED, no
  gap; slips only. Both found the same binding inequality with their own exact ledgers: the additivity of lifts in §4,
  log₁₀ m > 70,844.6 (a margin of about 1,155 decades at the threshold); the stated threshold 10^72,000 is what is recorded.
- **Not checked:** the linear lemma imported from C12.19 was not re-derived by these two referees (it was checked three
  times there); the third reading (below) traced the imports.
- **Order of the thresholds for "no nice two-run number":** 10^72,000 (C12.26, written, checked three times) < 10^5,592,406 + 1 (C12.24, Lean, audited) < 10^8,000,000 (C12.19, written, checked three times; superseded in
  range by both). Conjecture 12's finite range is therefore the bases up to 10^72,000 in writing and up to 10^5,592,406 in
  Lean.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations), and a third time; the contributed scripts were not run; not formalised; no human has
  read it. Contributed by Lumen.
- **Third reading** (2026-12-15, `contrib-checks/pr24/CHECK-C.md`, 05:22 UTC): PROVED AS STATED; every lemma imported from
  `c12-density` traced and its hypotheses met at the new parameters; no step needs the old constants; the same binding
  inequality (least threshold m > 4·10^70,844). All three referees share one thing none re-derived: the ℓ^(101/100) linear
  lemma, which rests on the three reports of pull request 12. Label: checked three times.
- **Since** (2026-12-18): superseded in range by C12.53 (b − 1 ≥ 10¹⁴, written, contributed); the deficit statement here
  is not superseded.

## C5.7 Conjecture 5 in every base b ≥ 2, in writing: a contributed written proof (Lumen, pull request 20), checked three times here, relative to the cited statements of `PUSH24/V2`, each re-read at b = 2 and 3 (2026-12-15, checks to 05:12 UTC; `contrib/lumen/c5-small/`, `contrib-checks/pr20/`)

- **Theorem** (the referees' recordable statement): for every integer b ≥ 2 there is K_b (not evaluated) such that every
  k ≥ K_b with the pinned `KFeasible b k` has an n ≥ 1 with `KNice b k n`: the pinned `conj5` with b₀ = 2. For k ≥ K_b this
  is: kb ≢ 1 (mod 5), and k even if b ≡ 3 (mod 4). Both referees computed that this criterion and `KFeasible` coincide for
  b = 2…30, k ≤ 300, except at the five small pairs (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1) (criterion true, not
  feasible), all below K_b. What is new: the bases 2 to 19 (b ≥ 20: C5.5; Lean: b ≥ 216, C5.6).
- **The method** (from the reports): V2's denominator d ∈ {p, 2p} replaced by a long repunit d = (b^L − 1)/p, which removes
  every use of "b large" in V2; the rest of V2's construction is re-used.
- **Referee A** (`CHECK-A.md`, from the text) and **referee B** (`CHECK-B.md`, from the foundations): PROVED AS STATED,
  **relative to the statements of `PUSH24/V2/PROOF.md` it cites** (§1, Lemmas 3.1–3.5, Definition 6.1, Lemmas 6.2–6.6, 7.2),
  which both re-read with the new parameters, including at b = 2 and 3, and which rest on that text's three referee reports.
  The §6 table recomputed exactly for all 18 bases by both. No k-nice number can be computed, so nothing is testable end
  to end; the third reading (below) went through each cited lemma's proof at b = 2 and 3.
- **State of conjecture 5:** Lean, audited, for b ≥ 216 (C5.6); in writing for every b ≥ 2 (contributed: b ≥ 20 by C5.5,
  2 ≤ b ≤ 19 by C5.7, each checked twice). Open: an explicit k-nice number, any bound on K_b, Lean below 216.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations), and a third time; the contributed scripts were not run; not formalised; no human has
  read it. Contributed by Lumen.
- **Third reading** (2026-12-15, `contrib-checks/pr20/CHECK-C.md`, 05:24 UTC): PROVED AS STATED; each cited statement of
  `PUSH24/V2/PROOF.md` gone through line by line at b = 2 and 3 with the new parameters: all valid from b ≥ 2; no rescue
  argument needed. The theorem has content at b = 2 (feasible k: k ≢ 3 mod 5 with k ≥ 6, and k = 1) and b = 3 (even k with
  k ≢ 2 mod 5). The referee built a genuine binary root of 5.08 million bits: 33 square and 60 cube bulk gaps match the
  formulas digit for digit. It found one harmless slip in our `PUSH24/V2/PROOF.md` (Lemma 1.2), corrected there with a
  dated note. Label: checked three times, relative to the cited statements of the construction, each re-read at b = 2
  and 3.


## C6E.2 Conjecture 6, existence form, for every θ < 1 − 3/(5e) = 0.779272… in all sufficiently large bases (threshold not evaluated), and a partial result towards conjecture 3: a contributed written proof (Lumen, pull request 30), checked twice here (2026-12-15, checks 04:59–05:10 UTC; `contrib/lumen/middle-alphabet/`, `contrib-checks/pr30/`)

- **(ii) Conjecture 6, existence form** (the referees' recordable statement): for every θ < 1 − 3/(5e) = 0.7792723…, for all
  sufficiently large b with b mod 5 ≠ 1 (the threshold is not evaluated and is very large), at least exp(−1.455·b) of
  each residue class modulo b − 1 in I_b have D ≥ θb. No algorithm; it says nothing about the constructive form.
- **(i) Towards conjecture 3** (the referees' statement): for every sufficiently large b with b mod 5 ≠ 1 (B not
  effective) there is an L-label set M such that at least exp(−0.624·b) of each residue class in I_b have the entire cube
  middle in M, the 2s low digits pairwise distinct and outside M, every exterior digit outside M except at a fixed set
  of at most 4T + 5 positions (T = ⌈b/√ln b⌉), D_ext ≥ 0.5573·b and D ≥ 0.6838·b; the same on the sieve A_b when nonempty.
  **It gives neither clause of conjecture 3 in full:** exterior distinctness only for the 2s low letters (D_ext ≈ 0.557·b
  of 0.8·b), and "middle avoids the exterior" except at up to 4T + 5 = o(b) exterior positions.
- **Dependence:** it uses C6E.1's greedy lemma (G), not as stated but its proof (§§1–5) re-run with changed starting
  conditions (initial available set a fixed label set U of size ⌊ub⌋, 2/5 < u < 1; initial Fourier error ε₂; lower
  density (u − 2/5)/2; the comparison function started at D·b^(−1/3) + ε₂). Both referees of this pull request checked
  every point where the initial state enters G; the second referee of pull request 28 confirmed that G's §§2–5 use the
  initial state only through those conditions (it did not check this pull request's §1).
- **Referee A** (`CHECK-A.md`, from the text; Lean `Grid.lean` compiled) and **referee B** (`CHECK-B.md`, from the
  foundations; derived the optimum 1 − 3/(5e) and the exponents 0.623144, 1.454920 before reading §5): PROVED AS STATED,
  conditional on G in the form above (G itself: C6E.1, checked twice); constants recomputed to 40–60 digits.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations); the contributed scripts were not run; not formalised (the contributed Lean files compile and
  prove auxiliary lemmas only); no human has read it. Contributed by Lumen.

## C6E.1 Conjecture 6, existence form, for every θ < 1 − (3/5)e^(−3/5) = 0.6707130… in all sufficiently large bases (threshold not evaluated, very large), with a long distinct low prefix; and the greedy lemma (G): a contributed written proof (Lumen, pull request 28), checked twice here (2026-12-15, checks 05:00–05:05 UTC; `contrib/lumen/long-prefix/`, `contrib-checks/pr28/`)

- **(G)** (the referees' statement): for every α ∈ (0, 1/2) and s = s(b) with s/b → α, in every integer base b, the number
  of a < b^s (already inside a ≡ b − 1 mod b²) whose 2s low digits of a² and a³ (zero padded) are pairwise distinct is at
  least b^s·exp(b(∫₀^(2α) ln(1 − x) dx − o(1))): the independent model's exponential rate, from below; the o(1) is not
  evaluated.
- **Theorem:** for every θ < θ* = 1 − (3/5)e^(−3/5) = 0.6707130… and c > c* = 2/5 + (3/5)ln(3/5) = 0.0935046…, for all
  b ≥ B(θ, c) with b mod 5 ≠ 1, every residue class modulo b − 1 has at least an e^(−cb) fraction of its I_b-roots with
  D ≥ θb and the 2s lowest output digits distinct (s = L − 1 − ⌈b/√ln b⌉). **The threshold B is not evaluated and is very
  large** (s > 0 only once ln b > 25; referee B computes that even the leading-order bound exceeds the Lean constant
  0.6405 only for ln b ≳ 3568, and gives 0.41 at b = 2^100): an asymptotic improvement of the constant in the existence
  form of conjecture 6, in writing. The Lean result (θ = 0.6405 for every b ≥ 2^100, `Edge.theta_I`) is not superseded and
  remains the only one with an explicit range.
- It cites two of our estimates (`DAN12/C10U`, Theorem A at d = 2 and Lemma 1.2) in their written forms (both referees
  checked the quotations).
- **Referee A** (`CHECK-A.md`; Lean `Prefix.lean`, `Lines.lean` compiled) and **referee B** (`CHECK-B.md`, from the
  foundations): PROVED AS STATED, both parts; slips presentational.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations); the contributed scripts were not run; not formalised (the contributed Lean files compile and
  prove auxiliary lemmas only); no human has read it. Contributed by Lumen.

## C12.25 Explicit constants for the bounded-runs theorem and a smaller run-growth bound: a contributed written proof (Lumen, pull request 22), checked twice here (2026-12-15, checks 05:00–05:07 UTC; `contrib/lumen/run-deficit/`, `contrib-checks/pr22/`)

- **Theorem** (the referees' statement): let k ≥ 1, K = k + 1, R = C(K+2, 3), Z = (10^(10K))^(10000^R). For every b ≥ Z + 1,
  every base-b root of length ⌈b/5⌉ whose digits are covered up to a fraction 1/Z by at most k constant intervals (the
  other digits arbitrary) has D ≤ (1 − 1/Z)·b. So C12.20 holds with ε = δ = 1/Z and B = Z + 1.
- **Corollary:** a nice number with at most k runs has b − 1 < Z, with log₁₀log₁₀ Z = 4·C(k+3, 3) + log₁₀(10(k+1)) ≤
  (9/4)(k+1)³ (asymptotic to (2/3)(k+1)³): 17.30, 41.48, 81.60 for k = 1, 2, 3 (C12.21 had 240, 810, 1,920). This
  replaces the constant 30 of C12.21 by 9/4. At k = 2 it is much weaker than the Lean two-run threshold 10^5,592,406 + 1.
- **Referee A** (`CHECK-A.md`; Lean compiled) and **referee B** (`CHECK-B.md`, from the foundations): PROVED AS STATED,
  no gap; slips only. They give slightly different bookkeeping coefficients for the §2 budget (A: 32 + 17R; B: 32 + 21R;
  the text 32 + 20R): unreconciled and harmless, all far below the budget H^(−9990).
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations); the contributed scripts were not run; not formalised (the contributed Lean files compile and
  prove auxiliary lemmas only); no human has read it. Contributed by Lumen.

## C6W.5 Conjecture 6, constructive form: kernel-checked witnesses at k = 11, 14, 15 against the pinned definitions, in Lean and audited (2026-12-15, audit passed 05:04 UTC; ivory and eventeo; `F6W2/`)

- **Statements** (`F6W2/conj6w2/`): `F6W.witness_11`, `F6W.witness_14`, `F6W.witness_15 : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤
  4 * Niceness.distinctLetters (2^k) n`. The roots are those of C6W.4, each a single hexadecimal literal; D = 1,580,
  12,486, 24,913. Concrete checks by `decide +kernel`, no `native_decide`; axioms `propext`, `Classical.choice`,
  `Quot.sound` only. The contributor Lumen's `Witness.lean` and `AtPin.lean` are imported verbatim, with credit.
- **Build:** compile 9 s, 21 s, 33 s with peak memory 6.6, 7.2, 8.3 GB, most of it the loaded Mathlib (the kernel check
  itself adds about 0, 0.6 and 1.7 GB).
- **Audit** (`F6W2/conj6w2/AUDIT.md`, passed): rebuilt on a separate checkout; the literals equal `C6T/witness_k<k>.txt`;
  membership and D reproduced by the auditor's own exact code; the contributed files byte-identical. **Not checked:**
  the kernel's own big-number arithmetic.
- **What it is not:** existence statements at three bases; not `conj6constructive`.
- **State:** the witness statement is in Lean for k ∈ {3, 5, 6, 7, 9, 10, 11, 13, 14, 15} (9, 10 contributed, checked here;
  the rest audited) and every k ≥ 36 with 4 ∤ k. **Not in Lean:** k = 17, 18, 19, 21, 22, 23, 25, 26 (witnesses verified
  by exact computation only; the kernel runs out of memory at that size) and k = 27, 29, 30, 31, 33, 34, 35 (written
  theorem only).
- **Trust:** Lean, audited once.

## C6W.4 Conjecture 6, constructive form: explicit witnesses at k = 11, 14, 15, the three exponents that had none; a root with at least 3b/4 distinct digits is now known at every b = 2ᵏ of the family (2026-12-15 03:11–04:51 UTC; ivory and eventeo; `C6T/`)

- **The witnesses** (`C6T/witness_k11.txt`, `witness_k14.txt`, `witness_k15.txt`, one hexadecimal line each): D = 1,580
  (need 1,536), 12,486 (need 12,288), 24,913 (need 24,576); D/b = 0.7715, 0.7621, 0.7603. Each root is in I_b by the
  literal pinned test (n < b^((b−2)/5+1); lengths 410, 3,277, 6,554 digits; len(n²) + len(n³) = b: 819 + 1,229,
  6,554 + 9,830, 13,107 + 19,661).
- **Verified twice by separate exact code:** the finder's own separate script `C6T/verify.py` (shares no code with the
  generator; `witness_k<k>.verify.txt`: WITNESS=YES), and the director's independent script (2026-12-15 04:51 UTC,
  Python integers): the same D and the same membership.
- **The design** (`C6T/NOTES.md` §2, "D1"): a rational frame n₀ = (a·bᵐ + r)/d with d² ≈ b, then n = n₀ + d²·H with
  H = Σ_(t<h) x_t·bᵗ chosen digit by digit from the bottom: by two exact identities, each digit x_t fixes exactly five
  digits (positions t and m + t of n², and t, m + t, 2m + t of n³) as affine functions of x_t mod b, as long as
  3h + 7 < m (h ≈ m/3). About b/3 positions are thus made pairwise distinct; the 0.4·b frame digits stay untouched;
  0.27·b volatile digits are re-drawn over completions of the last two digits of H. Every completion drawn at k = 11,
  14, 15 was a witness. The same code gives D = 396, 781, 6,252 at k = 9, 10, 13 (calibration). Frames:
  (447·b^409 + 1159)/35, (54493·b^3276 + 10768)/107, (5383·b^6553 − 17730)/137.
- **Not proved:** that the bottom-up step always finds five new digits (a union bound covers a used fraction below 1/5;
  the runs need up to 0.68, and it held at every step at k = 11, 13, 14, 15). D1 is a checked procedure with explicit,
  verified outputs, not a theorem for all k; its model limit is about 0.7537·b, a thin margin over 3/4.
- **Why these exponents resisted** (the notes' exact computation, `C6T/collide.py` → `collide.out`): for roots
  (αb^E + β)/p the cube strings are K + aX² mod p, and with 2ᵏ − 1 = 23·89, 3·43·127, 7·31·151 one string keeps at most
  0.830, 0.673, 0.611 of its length in distinct values (squaring is 2^ω-to-one mod p). Ceilings of the earlier families
  (notes §5): aligned parabolas (C6M type) 0.706·b at k = 14 and 0.671·b at k = 15, provably; at k = 11 best measured
  0.694·b; block reset (C6A) 0.37·b, 0.62·b, 0.57·b measured at k = 11, 14, 15; a rational frame alone about 0.70·b; frame
  plus single-monomial moves scored by D (the contribution's method and C6S) stalled at 1,521 of 1,536 at k = 11.
- **What follows, exactly:** with C6W.1–C6W.3, C6M.1 and C6A.1, a root with at least 3b/4 distinct digits is now known
  at every b = 2ᵏ with k ≥ 3 and 4 ∤ k: by explicit witnesses for every admissible k ≤ 26 (k = 3, 5 (`Checks.lean` of the conjectures repository; kernel-checked here, F6W), 6, 7 (`C6C/winners.out`; kernel-checked, F6W), 9, 10 (contributed, C6W.2), 11, 14, 15 (C6W.4), 13, 17, 19 (C6M.1; 13 kernel-checked, F6W), 18, 21, 22, 23, 25, 26 (contributed, C6W.1)), and by the written
  theorem C6A.1 for every k ≥ 27 (in Lean for k ≥ 36). The existence of the roots is complete.
- **What is still not done:** the pinned `conj6constructive` asks for ONE program with a polynomial cost bound, and a
  proof; no such program is written for the whole family (a Lean design for the family cut at k ≥ 36 is in progress,
  `F6R/`; the assessment C6R.1 finds no Lean route for the full statement at k = 17–27). The program statement stays
  open in that sense.
- **Trust:** computed witnesses, each checked twice by separate exact code; the design's identities proved in the notes,
  its greedy step not proved; not in Lean (kernel witnesses at k = 11, 14, 15 are in progress here).

## C12.24 Conjecture 12 for every base b ≥ 10^5,592,406 + 1, in Lean and audited (`F12C.conj12_ge`); supersedes C12.22's 10^(10⁹) + 1; `Niceness.conj12` itself is not proved (2026-12-15 02:50–04:38 UTC; ivory and eventeo; `F12C/`)

```lean
theorem conj12_ge (e : ℕ) (he : 5592406 ≤ e) : ∀ b n u v a c : ℕ, 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

and `conj12_large'` (its instance at 10^8,000,000 + 1) and `conj12_above'` (the pinned `Niceness.conj12` with the added
hypothesis 10^8,000,000 + 1 ≤ b).

- **The package:** `F12C/conj12c/` (library `F12C`), eight modules, 2,431 lines, integration head `58e83dc`; path
  dependencies `conj12b` (C12.22), `conj12p`, `weyl-top`; every module exit 0, no `sorry`; axioms `propext`,
  `Classical.choice`, `Quot.sound` only.
- **What it is, exactly:** NOT a formalisation of the contributed lower-threshold proof C12.19 (which uses a uniform
  ℓ^(101/100) estimate, stays a written proof checked three times, and remains the only source of the explicit deficit
  D ≤ (1 − 10^(−700,000))·b). It is the Lean proof of the contributed explicit bound (C12.22; mathematics by the
  contributor Lumen, pull requests 4 and 9) re-run with two changes designed here: a Frequency lemma `freq_lf` (run at
  A₁ = 48ΛA with a tightening step) and a binary obstruction with separate parameters (`BinP`,
  `binary_obstruction_p`); one scale Λ, with `Large b` meaning Λ(b − 1) ≥ 2²⁴; the ledger's largest requirement is
  Λ^440,287 ≤ m. **There is no written proof at this threshold: the Lean theorem is the statement.**
- **How it was made:** design 02:50–03:41 UTC (`F12C/BLUEPRINT-F12C.md`, with notes and `ledger_check.py`); a referee on
  paper 03:50–04:01 (`F12C/REFEREE.md`: all 39 statements sound, the threshold confirmed, 2.39 million exact ledger
  checks); four proving legs 03:50–04:06 (no statement or constant changed); merge and full build 04:07–04:20; audit
  04:21–04:38.
- **The audit** (`F12C/conj12c/AUDIT.md`, passed; evidence `audit/`): rebuilt on a separate checkout (mirror = integration
  head byte for byte); `conj12_ge` is `F12B.conj12_large` token for token with `∀ e, 5592406 ≤ e` and `10 ^ e` in place of
  `10 ^ 10 ^ 9`; it implies `F12B.conj12_large` (compiled); it is `Niceness.conj12` with one added hypothesis, so
  **`Niceness.conj12` is NOT proved**; compiled reduction: conjecture 12 for 2 ≤ b ≤ 10^5,592,406 implies it
  (`audit_conj12_reduction`); hypotheses satisfiable (an instance in Lean), the case split exhaustive, `BinP` not
  contradictory apart from the conclusion; the big numeral is never evaluated. **Not checked:** the proof bodies were not
  read line by line (the kernel checks them).
- **The auditor's observation (not a claim of the package):** `Large b` is exactly b − 1 ≥ 2^(2²⁴ − 1), about
  10^5,050,445; the stated bound 5,592,406 comes from the crude estimate Λ ≥ 3e in `large_of_pow`. The auditor compiled
  its own lemma `audit_core_exact` (no nice two-run root for b ≥ 2^(2²⁴ − 1) + 1) in `F12C/conj12c/audit/Audit.lean`; that
  file is its only support. The public claim stays 10^5,592,406 + 1.
- **State of conjecture 12:** in Lean, audited, for every b ≥ 10^5,592,406 + 1 (C12.24); in writing, with an explicit
  deficit, for b − 1 ≥ 10^8,000,000 (C12.19); the families and computations below as before; open in between.
- **Trust:** Lean, audited once. No human has read it.
- **Since** (2026-12-18): superseded in range by C12.53 (b − 1 ≥ 10¹⁴, in writing); this stays the lowest threshold in
  Lean.

## C12.23 Conjecture 12 for b − 1 = d·P with every cofactor d ≥ 11 and P a prime ≥ P₀(d): Theorem U, written and checked twice; d = 2, 5, 6, 10 settled outright (Proposition V); d = 4, 7, 8 open (2026-12-15 02:50–04:20 UTC; ivory and eventeo; `PUSH24/XII14/`)

- **Theorem U** (the referees' recordable statement): let d ≥ 11 be an integer and P a prime with
  P ≥ P₀(d) = 6216·d·min(d, 168,723)^(7/4), m = dP, b = m + 1. Then every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < m/10,
  so base b has no nice two-run number. **Corollary U′:** conjecture 12 holds in every base whose b − 1 has a prime factor
  P ≥ 10.3·(b − 1)^(11/15) with cofactor (b − 1)/P ≥ 11. The smallest base in range is m = 11·P with P the first prime
  ≥ P₀(11) ≈ 4.543·10⁶, m ≈ 4.9973·10⁷.
- **Proposition V:** if 5 | m or m ≡ 2 (mod 4), base m + 1 has no nice number at all (digit count modulo 5; parity); so
  the cofactors d = 2, 5, 6, 10 are settled for every odd prime P.
- **Open:** d = 4, 7, 8 (the wall sits at m/d > m/10); the reductions proved for them (Corollaries 4, 7, 8) and the open
  statements (O4), (O7), (O8) are in `PROOF.md` §6. For d = 1 and d = 3 the earlier lines hold from their own thresholds
  and their finite ranges wait on the exact runs in progress. Small P below P₀(d) is open for every d.
- **New ingredients:** Lemma W (a reflection wall: the vertices of a slow digit's parabola recur with period P, so every
  end is ≤ P + O(qd)) and Proposition E (end bound for every cofactor d ≥ 4). Cited: [C12], and Theorem C of
  `PUSH24/XII5` at α = 1/10 (checked twice), with the new step e₀·r | d.
- **Referee A** (`CHECK-A.md`, reading from the proof; the referee's returned text, recorded by the director) and
  **referee B** (`CHECK-B.md`, reading from the foundations; the same): PROVED AS STATED, no gap; neither saw the other's
  work. Both re-derived Lemma W and the constant chase to P₀; both tested exact ends on real bases inside the range
  (the classes of Theorem C, the multiples of P and samples, not all digits; B: m = 49,972,901, 69,253,572, 203,686,064,
  largest ends 0.0495m, 0.0625m, 0.0625m); B tested Lemma W on 21 bases and 144 constructed wall points with 0 failures
  (control runs with the hypothesis broken do fail). One slip (B): §0's summary omitted the open finite ranges of d = 1,
  3; corrected in `PROOF.md` with a dated note. Scripts in `checkA/`, `checkB/`.
- **Trust:** a written proof made here, read twice independently (two referees, one from the proof, one from the
  foundations, neither saw the other's work), no error; not formalised; no human has read it; conditional on [C12] and
  on Theorem C of XII-5, **whose case r > 1 has never been tested numerically by anyone** (it is vacuous in all data).
- **Addendum** (2026-12-15, C12.28–C12.30 and, updated 10:31 UTC, C12.32, C12.33; contributed by Lumen, each checked twice): d = 4, 7, 8 are no longer open
  above explicit thresholds. With them, for b − 1 = d·P with P prime, conjecture 12 now holds for every cofactor d ≥ 1 once P is at least an explicit
  threshold: d = 1: P ≥ 6,880,923 (Theorem P; in Lean from b ≥ 2²⁴); d = 2, 5, 6, 10: no nice number at all;
  d = 3: P ≥ 3,700,000; d = 4: P ≥ 4,000,000 (contributed); d = 7: 7P ≥ 16,000,000, i.e. P ≥ 2,285,741 (contributed); d = 8: P ≥ 2,000,000 (contributed); d = 9: P ≥ 10⁶; d ≥ 11: P ≥ 6216·d·min(d, 168,723)^(7/4) (Theorem U). All in
  writing except d = 1; the ranges of P below each threshold are open except where the exact runs reach. Once the exact run to 16,000,000 is complete and merged, it covers the primes below these three thresholds (P ≤ 3,999,999 for d = 4, P ≤ 2,285,714 for d = 7, P ≤ 1,999,999 for d = 8), so d = 4, 7 and 8 would then be closed for every prime; until then 250,000 ≤ P < 4,000,000 (d = 4), 142,857 < P < 2,285,715 (d = 7) and 125,000 ≤ P < 2,000,000 (d = 8) are open.
- **Since** (2026-12-20 03:39 UTC): Proposition V is proved in Lean (`F12S.propV_holds`, F12S.3, audited).

## C5.6 Conjecture 5 in Lean with the explicit threshold 216 (was 4096): `F5B.conj5_holds : Niceness.conj5`, audited (2026-12-15, audit passed 03:37 UTC; ivory and eventeo; `F5B/conj5b/`)

- **Statements** (`F5B/conj5b/NOTES.md`): `F5B.theoremA : ∀ b, 216 ≤ b → ∃ K, ∀ k, K ≤ k → KFeasible b k → ∃ n, KNice b k n`;
  `F5B.theoremC` (the explicit K: `216 ≤ b → Conj5.KK b ≤ k → KFeasible b k → ∃ n, KNice b k n`);
  `F5B.conj5_holds : Niceness.conj5` (with b₀ = 216). Axioms `propext`, `Classical.choice`, `Quot.sound` only.
- **The package:** `F5B/conj5b/`, about 590 lines, beside the audited `F5/conj5/`, which is untouched (a path
  dependency, byte-identical to the audited mirror). Two lemmas sharpened (`ic_of_216`, `class_big216`); helper
  lemmas restated with ratio 2 instead of 3; `theoremC` is the audited proof with three tokens changed.
- **Audit** (`F5B/conj5b/AUDIT.md`, passed): rebuilt on a separate checkout; the pinned statement files and the path
  dependencies hash-identical to the references and the audited mirrors; the statements token-identical to the
  audited ones except the constant (and the new statement implies the old, compiled); not vacuous (`KFeasible 216 k`
  for every k ≢ 1 mod 5); the margins recomputed exactly (tightest 0.50266 ≥ 0.5). 216 is the limit of this proof as
  written (two steps are equalities at 216). **Observation only, not claimed:** the auditor notes that the chain would
  close from about 206 with constants chosen per base. **Not checked by the auditor:** `KK 216` not computed; `conj5f`
  and `knice` not re-audited (their sources are byte-identical to the audited mirrors).
- **State of conjecture 5:** Lean, audited, for every b ≥ 216 (C5.6; C5.4 had 4096); in writing for every b ≥ 20 (C5.5,
  contributed, checked twice); open below 20 (claimed, issue 19). No explicit k-nice number.
- **Trust:** Lean, audited once.

## C5.5 Conjecture 5 for every base b ≥ 20 in writing: a contributed change of the target state marginals of `PUSH24/V2` removes the interior condition; checked twice here (2026-12-15, checks 03:10–03:29 UTC; `contrib/lumen/c5-interior/`, `contrib-checks/pr18/`)

- **Theorem** (the referees' recordable statement): for every integer b ≥ 20 there is K(b) such that every k ≥ K(b)
  with `KFeasible b k` has an n ≥ 1 with N(n) = k·**1** (`KNice b k n`). It is `PUSH24/V2`'s Theorem A with 216
  replaced by 20: the same `KNice`, the same `KFeasible`, every feasible k ≥ K(b); K(b) not evaluated (it differs from
  V2's). So the 19 bases in [21, 70] where V2's interior condition IC(b) fails are covered; the bases below 20 stay open
  (claimed, issue 19).
- **What changed:** only the p − 1 nonzero coordinates of the target state marginals (V2's Definition 5.2); Q, Ā, X, ε, w,
  the offsets, the box and the rest of V2's construction are V2's own. The new marginals satisfy every property V2's
  argument asks of its marginals at every b ≥ 20 by a uniform hand argument (no finite check needed).
- **Referee A** (`CHECK-A.md`, from the contribution): PROVED AS STATED (relative to V2); the complete table of V2's uses of
  Definition 5.2 checked section by section; every size condition of V2 other than IC, with the smallest base at which it
  holds (exact, `contrib-checks/pr18/A/thresholds.py`): b ≥ 216 is used nowhere in V2 except Proposition IC, and 20 is binding (Lemma 8.1's
  written line and the contribution's (p − 1)Q ≥ 3/2); exact rationals at every b ∈ [20, 215] (and light mode above):
  every claim holds, smallest (p − 1)·entry ≈ 0.5554 at b = 22. `Interior.lean` compiled (by the first agent in the role;
  exit 0, standard axioms): it proves the interior inequalities only. **Referee B** (`CHECK-B.md`, from V2): PROVED AS
  STATED (relative to V2's written proof); the complete list of what V2 needs from the marginals (P1–P7) and of every
  "b large" step of V2 with its smallest valid base (`contrib-checks/pr18/B/v2facts.py`); exact checks at every b ∈ [20, 215], no failure.
  Neither found a gap; neither ran a contributed script.
- **The two lists of smallest bases differ on two lemmas**, both far below 20 either way, so harmless: Lemmas 2.7, 2.9:
  A records the stated hypothesis b ≥ 7 (digit b − 6 ≥ 1); B the smallest base at which the conclusion holds, b ≥ 6.
  Lemma 5.1: A gives p ≥ 8 for (a) and every p ≥ 2 for (b), reading (b) as the inequalities used (1 − 3z ≥ ε₀,
  z < 2t₁, the separation); B gives (a) from p ≥ 8 and, for (b), p ≥ 16 for the written intermediate step "3z ≤ 0.82"
  (the separation for every p). The difference is between a stated or written step and its conclusion, not a
  disagreement about the mathematics.
- **Each referee role was restarted once:** the reports are by the second agents, who could use their predecessors'
  partial notes in the same role (each re-verified what it kept).
- **Trust:** a written proof by an outside contributor that modifies one choice (the target state marginals) of the
  written construction `PUSH24/V2/PROOF.md` and depends on the rest of it (V2: three AI referee reports, not
  formalised); read twice independently here (one referee from the contribution, one from V2: the complete list of
  what V2 needs from the marginals, and the smallest base at which each "b large" step of V2 holds; the only use of 216
  was the interior condition); exact rationals at every base 20–215; `Interior.lean` compiles and proves the interior
  inequalities only; the contributed scripts were not run; not formalised (Lean: b ≥ 4096, audited, C5.4; a Lean
  package from 216, `F5B/`, compiles, audit in progress); no human has read it. Contributed by Lumen.
- **Extended** (2026-12-15): C5.7 (contributed, checked twice) covers the bases 2 to 19 in writing.


## C6W.3 Conjecture 6, constructive form: kernel-checked witnesses at k = 3, 5, 6, 7, 13 against the pinned definitions, in Lean and audited (2026-12-15, audit passed 03:02 UTC; ivory and eventeo; `F6W/`)

- **Statements** (`F6W/conj6w/`, one per base): `F6W.witness_k : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 *
  Niceness.distinctLetters (2^k) n` for k = 3, 5, 6, 7, 13; D = 6, 26, 49, 97, 6,152. Concrete checks by
  `decide +kernel`, no `native_decide`; axioms `propext`, `Classical.choice`, `Quot.sound` only. The contributor
  Lumen's `Witness.lean` and `AtPin.lean` (C6W.2) are imported verbatim, with credit.
- **Audit** (`F6W/conj6w/AUDIT.md`, passed 03:02 UTC): rebuilt on a separate checkout, every exit 0, no `sorry`; the
  pinned statement files and the contributed files hash-identical to the references; each root, its membership in I_b
  and its D reproduced by the auditor's own exact code.
- **What it is not:** five existence statements at five bases; not `conj6constructive` (no program, no cost bound).
- **State:** with C6W.2 (k = 9, 10) and C6A.2 (every k ≥ 36 with 4 ∤ k), the witness statement is in Lean for
  k ∈ {3, 5, 6, 7, 9, 10, 13} and every k ≥ 36 with 4 ∤ k.
- **Trust:** Lean, audited once.

## C12.22 Conjecture 12 for every base b ≥ 10^(10⁹) + 1, in Lean and audited: `F12B.conj12_large` (formalises the contributed explicit bound C12.17); `Niceness.conj12` itself is not proved (2026-12-14 21:43 – 2026-12-15 01:26 UTC; ivory and eventeo; `F12B/`)

```lean
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

and `conj12_above`, the pinned `Niceness.conj12` verbatim plus the one hypothesis `10 ^ (10 ^ 9) + 1 ≤ b`.

- **The package:** `F12B/conj12b/` (library `F12B`), 19 modules, 6,630 lines, integration head `83a5840`; every module
  exit 0, no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Lean v4.36.0, Mathlib v4.36.0, the
  conjectures repository pinned at `7eb2feab`, and the finished packages `LEANC/weyl-top` and `F12/conj12p` by path.
- **What it is:** a Lean proof of the contributed explicit bound C12.17. The mathematics is the contributor Lumen's
  (pull request 4, revised in pull request 9, read with the three referee reports of `contrib-checks/pr4/`); the
  contributor's `Chain.lean` and `Lift.lean` are in the package verbatim (one added credit line each). The Lean design
  (`F12B/BLUEPRINT-F12B.md`, constants re-derived, every statement compiled and tested on exact data first) was
  refereed (`F12B/REFEREE.md`, 23:39 UTC: all 47 statements in scope sound as stated, no statement wrong; two proof-route
  corrections). Proofs made here in twelve legs, 2026-12-14 23:17 to 2026-12-15 01:00 UTC; no statement of the design
  changed, no hypothesis added. Only `set_option maxHeartbeats` in two places (an elaboration limit).
- **The audit** (`F12B/conj12b/AUDIT.md`, 2026-12-15 01:03–01:26 UTC, evidence `audit/`): passed. Rebuilt on a separate
  checkout from the mirror (= integration head byte for byte), every exit 0; pinned statement files hash-identical
  to the reference copies; path dependencies byte-identical to the audited `LEANC/weyl-top/` and `F12/conj12p/`;
  keyword scan with only harmless hits; 1,030 constants, none outside `F12B` and `Lumen`. Statement audit against
  `Niceness.conj12` clause by clause: **`Niceness.conj12` is NOT proved**; the package proves it for b ≥ 10^(10⁹) + 1,
  and the auditor's `audit_conj12_reduction` (in `F12B/conj12b/audit/Audit.lean`, compiled, standard axioms) reduces conjecture 12
  to the bases 2 ≤ b ≤ 10^(10⁹). `core` also covers a = c, so the full written theorem holds in Lean
  (`audit_written_theorem`). Not vacuous: an instance of the hypotheses at b = 10^(10⁹) + 1 (`audit_instance`); 69 in
  base 10 is consistent (below the threshold). The numeral `10 ^ (10 ^ 9)` is never evaluated. **Not checked:** the
  proof bodies were not read by the auditor (the kernel checks them); `BinData`'s fields compatible on paper only.
- **What it is not:** it does not cover the lower threshold of C12.19 (b − 1 ≥ 10^8,000,000), which stays a written
  proof checked three times (open item `OPEN.md` 2(j)).
- **Trust:** Lean, audited once. No human has read it.
- **Superseded in range** (2026-12-15): C12.24 proves the same statement in Lean from 10^5,592,406 + 1.

## C12.21 Run growth: a nice number with k maximal constant runs has b − 1 < 10^(10^(30(k+1)³)): a contributed written proof (Lumen, pull request 16), checked twice here (2026-12-14, checks 23:20–23:33 UTC; `contrib/lumen/run-growth/`, `contrib-checks/pr16/`)

- **Theorem** (the referees' recordable statement): let b ≥ 2 and n nice in base b (the digits of n² and n³ together
  use each of 0, …, b − 1 exactly once). If the base-b word of n has k ≥ 1 maximal constant runs, then
  b − 1 < 10^(10^(30(k+1)³)). No hypothesis on the factorisation of b − 1. k = 1 (a repdigit): 10^(10^240); k = 2:
  10^(10^810), weaker than C12.19 (and than C12.17).
- **Referee A** (`CHECK-A.md`, 23:20–23:30 UTC): PROVED, WITH THE GAPS FILLED (three one-line omissions, filled in the
  report); no error; 42 explicit inequalities close with wide margins; the digit model and the anchor hold exactly on
  about 75,000 positions in 2,700 multi-run words; `Growth.lean` compiled (three local lemmas: `gap`, `isolate`,
  `projection`; standard axioms). **Referee B** (`CHECK-B.md`, 23:21–23:33 UTC): PROVED, WITH THE GAPS FILLED (four
  one-line justifications); every step of §§2–6 re-derived; exact tests with 0 failures. Six distinct gaps between the
  two reports, none changing a constant; slips only otherwise.
- **Independence:** uses no statement of C12.19 or C12.20 (verified by both); it re-proves what it takes from the
  revised text of C12.17.
- **Slack:** both referees find the constant 30 has room: about 20(k+1)³ suffices (the proof needs
  ⌊log₁₀log₁₀(b − 1)⌋ ≥ about 20K³ + 4 + log₁₀(4z), K = k + 1). The stated constant is what is recorded.
- **Not checked:** the analytic estimates that cannot be computed (checked by hand, the same steps as in pr4);
  `Chain.lean` not recompiled here. Not formalised as a whole.
- **Trust:** a written proof by an outside contributor, read twice independently here; the contributed scripts were not
  run; not formalised (the Lean files prove auxiliary lemmas only); no human has read it. Contributed by Lumen.
- **Third reading** (2026-12-15, `contrib-checks/pr16/CHECK-C.md`): proved, with the gaps filled (one new one-line gap:
  c ≥ Â(0) needs A and B disjoint); its own count of entries is about K³/2 against 5K³ + 1 scale intervals; the constant
  could fall to about 11K³ at k = 1 (K = k + 1) and tends to 2K³. Label: checked three times.

- **Superseded by C12.25** (2026-12-15): the constant 30 replaced by 9/4 (contributed, checked twice).


## C12.20 Bounded runs: roots of length ⌈b/5⌉ mostly covered by k runs have a positive deficit; a nice number has more than k runs in every large base: a contributed written proof (Lumen, pull request 14), qualitative, checked twice here (2026-12-14, checks 23:20–23:28 UTC; `contrib/lumen/bounded-runs/`, `contrib-checks/pr14/`)

- **A statement beyond conjecture 12** (the contributor asked for its own line).
- **Theorem** (the referees' recordable statement): for each k ≥ 1 there are ε, δ > 0 and B (not computed, not
  effective) such that for every base b ≥ B and every n with exactly ⌈b/5⌉ base-b digits whose k longest maximal
  constant runs cover at least (1 − ε) of its digits (the other digits arbitrary, prefix and suffix included), the
  square and cube of n together use at most (1 − δ)·b digit values. **Consequence:** for b ≥ B_k a nice number has
  more than k runs, and at least ε_k·L of its digits lie outside its k longest runs (vacuous for b ≡ 1 mod 5, where
  no root is nice).
- **Referee A** (`CHECK-A.md`, from 23:20 UTC) and **referee B** (`CHECK-B.md`, 23:21–23:28 UTC): PROVED AS STATED,
  at the level of rigour of C12.18 (a qualitative, non-effective outline); the new steps (arbitrary prefix and many
  junctions, three block types, the background marginal, the endgame with a background) re-derived; no gap needing a
  new argument; minor slips. Exact tests (A: 44,054 model positions, every disagreement at zero phase with digit 0 or
  m; B: 53,710 gap positions of 200 random k-run words, and the top-gap identity on 300 gaps). Lean:
  `Continuity.lean`, `Projection.lean` compile (A; standard axioms), auxiliary lemmas only.
- **Not checked:** the empirical-limit and Weyl/Stone–Weierstrass passages beyond finite diagnostics (inherited from
  C12.18, already accepted). No constants.
- **Trust:** a written proof by an outside contributor, read twice independently here; the contributed scripts were not
  run; not formalised (the Lean files prove auxiliary lemmas only); no human has read it. Contributed by Lumen.
- **Third reading** (2026-12-15, `contrib-checks/pr14/CHECK-C.md`): proved as stated; the quantifier order sound; every
  convergence mode justified; three presentational slips. Label: checked three times.

- **Made explicit in C12.25** (2026-12-15): ε = δ = 1/Z, B = Z + 1 (contributed, checked twice).


## C12.19 Conjecture 12: an explicit deficit D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000; so no nice two-run number there (a lower threshold than C12.17): a contributed written proof (Lumen, pull request 12), checked three times here (2026-12-14, checks 23:20–23:35 UTC; `contrib/lumen/c12-density/`, `contrib-checks/pr12/`)

- **Theorem** (the referees' recordable statement): let m = b − 1 ≥ 10^8,000,000 (any factorisation), L = ⌈b/5⌉,
  1 ≤ a ≤ m, 0 ≤ c ≤ m (a = c and c = 0 allowed), u, v ≥ 1, u + v = L. Then D([a]^u[c]^v) ≤ (1 − 10^(−700,000))·b.
  **Corollary** (confirmed by both referees): no nice number whose root has at most two runs in any base with
  b − 1 ≥ 10^8,000,000 (niceness forces the root length ⌈b/5⌉ and D = b). This lowers the threshold of C12.17 from
  10^(10⁹) to 10^8,000,000.
- **Referee A** (`CHECK-A.md`, 23:20–23:33 UTC) and **referee B** (`CHECK-B.md`, 23:20–23:35 UTC): PROVED AS STATED,
  no gap; slips only (four for A), none changing a constant or the threshold. B: an exact exponent ledger of 82 checks.
  Both note that the conditions of the text close from about 10^7,692,000 (binding: H^300 ≤ m with H = T^2564); the
  stated threshold is what is recorded.
- **Lean:** `Density.lean`, `Chain.lean`, `Lift.lean` compile (A; 13 theorems on standard axioms); auxiliary lemmas
  only, no Lean statement of the theorem.
- **Not checked:** the large-m regime numerically (out of reach; the written argument was checked line by line).
- **Trust:** a written proof by an outside contributor, read three times independently here; the contributed scripts were not
  run; not formalised (the Lean files prove auxiliary lemmas only); no human has read it. Contributed by Lumen.
- **Third reading** (2026-12-15, `contrib-checks/pr12/CHECK-C.md`): proved as stated, no gap; two slips that touch no
  constant. Ledger finding: the binding inequality actually used is A^12 ≤ m with A = H^24.2, so the proof needs
  m ≥ 10^7,445,856 (not the declared H^300 = 10^7,692,000), and a direct bound on the §3 discards would give about
  10^6,205,000. The stated threshold 10^8,000,000 is what is recorded. Label: checked three times.

- **Superseded in range** (2026-12-15): by C12.24 (Lean, from 10^5,592,406 + 1) and C12.26 (written, from 10^72,000, with the
  larger deficit 10^(−12,000)·b).


## F12B.0 Conjecture 12 for every base b ≥ 10^(10⁹) + 1 in Lean: design and skeleton (state entry of 2026-12-14 23:17 UTC; superseded)

- The design, skeleton and legs recorded here as work in progress were finished and audited: see **C12.22**.

## C6R.1 Conjecture 6, constructive form as pinned (`conj6constructive`): an assessment of how far a Lean proof is (an assessment, not a result) (2026-12-14 22:57–23:20 UTC; ivory and eventeo; `F6R/`)

- **The pinned statement** (`Machine.lean`, `Statements.lean` at `7eb2feab`): one fixed program in the repository's
  logarithmic-cost RAM model and naturals C, k such that for **every** b = 2ᵏ', k' ≥ 3, 4 ∤ k', the program halts on
  [b] within cost C·b^k with cell 0 in I_b and 4·distinctLetters ≥ 3b.
- **Verdict** (`F6R/ASSESSMENT.md`): not provable in Lean at present. Mathematically, k = 11, 14, 15 have no known
  root; if one of them has none, the pinned statement is **false**. Even with the three roots, the band k = 17–27
  has only computed evidence (10⁵–10⁸ digits), which the kernel cannot check, and no structural proof (C6A starts at
  k = 27, where the proof is an exact union of about 10⁸ values; C6M is analytic only from k = 57).
- **By exponent** (the assessment's table, condensed): k = 3, 5: witnesses in the conjectures repository by
  `native_decide`; a kernel proof is trivial. 6, 7, 13: computed roots; kernel feasible (13 in about 5 s at the
  measured size). 9, 10: kernel proofs contributed (PR 11; confirmed here, C6W.2). 11, 14, 15: no root; kernel
  feasible once one exists. 17, 18, 19, 21, 22, 23, 25, 26, 27: computed roots, no feasible Lean route. 29–34:
  structural, the full 5/6 packing, about 5 legs. 35: one closed evaluation with the F6A lemmas. ≥ 36: proved in Lean
  for the explicit root (C6A.2), without a program.
- **Measured kernel limit** (eventeo, one process, 12 GB): a digit count of the required size checks in 2, 5, 8, 16 s
  at k = 11, 13, 14, 15; at k = 17 it runs out of memory (12 GB) after 17 s.
- **The restricted statement** `F6R.conj6constructive_from36` (the pinned statement verbatim over {2ᵏ : k ≥ 36, 4 ∤ k},
  `F6R/lean/Restricted.lean`) compiles with `sorry` against the pinned definitions; a proved bridge lemma
  (`runsWithin_of_spec`) reduces it to one program fact (a run of a fixed program on [2ᵏ] that outputs `F6A.root k`
  within a polynomial cost) plus a real inequality. Estimate: about 6 legs (5–9) for the program and its proof
  (framework, routines, parameters, Horner loop, assembly). **Not started.**
- **Trust:** an assessment with measured kernel limits; nothing proved beyond the two small lemmas in
  `Restricted.lean`.
- **Since** (2026-12-15): the restricted statement is proved in Lean and audited (C6R.2); the sentence on the three
  missing roots k = 11, 14, 15 is overtaken by C6W.4 (roots known). The rest stands.

## C6W.2 Conjecture 6, constructive form: two more contributed witnesses (k = 9, 10), verified here; best known lower bounds at k = 11, 14, 15 (2026-12-14, verified 22:55 UTC; `contrib/lumen/c6-perturb/`)

- **The witnesses** (contributed by Lumen, pull request 11, issue 7; the notes in `contrib/lumen/c6-perturb/`), b = 2ᵏ:
  - k = 9, b = 512: n = 6·(b^103 − 1)/511 − 182 + 511²·(4b^59 − b^57 − 468), and a second root with the correction
    10b^58 + 2b² − 468 in place of 4b^59 − b^57 − 468;
  - k = 10, b = 1024: n = (1236·b^204 − 13378)/23 + 23²·(973b^120 + 9b^175 − 5b^110 − 6b^119 − b^121 − 5b^108 − 5b^176).
    It starts from the row `C6C/variant-1214/out/k10_F.json` of the stand-in run C6C.3, with a sparse correction (the
    contributor says so).
- **Verified here** by the director directly from the formulas with separate exact integer code (22:55 UTC): both
  k = 9 roots have 0 < n < b^103, lengths 205 + 307 = 512 and D = 388 ≥ 384; the k = 10 root has 0 < n < b^205,
  lengths 410 + 614 = 1024 and D = 769 ≥ 768. No contributed code was run for this.
- **Lean** (checked here 23:03–23:08 UTC, `contrib-checks/pr11/CHECK.md`): `Witness.lean` and `AtPin.lean` read in
  full and compiled on eventeo against the full pinned package `7eb2feab…`, exit 0, axioms `propext`,
  `Classical.choice`, `Quot.sound` only (no `native_decide`; `decide +kernel`); two corollaries added here compile:
  `∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n` for k = 9 and k = 10. The reviewer's own
  counts: k = 11: 1,500 of 1,536; k = 14: 11,260 of 12,288; k = 15: 22,208 of 24,576 (all three below 3b/4).
- **Lower bounds, below target** (reported by the contribution; recomputed here, same values): k = 11: D = 1,500
  of 1,536 (0.7324·b); k = 14: 11,260 of 12,288 (0.6873·b); k = 15: 22,208 of 24,576 (0.6777·b). They are lower bounds
  on the best D, not evidence that 3b/4 is out of reach.
- **State:** the constructive form is proved for every k ≥ 27 with 4 ∤ k (in Lean for k ≥ 36) and for k = 13, 17, 19;
  witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26; **not settled: k = 11, 14, 15.**
- **Trust:** contributed witnesses, verified here by exact computation and, for k = 9, 10, proved in Lean against the
  pinned definitions (checked here). Nothing about a uniform algorithm or running time. Contributed by Lumen.
- **Re-verification** (2026-12-15, `REVERIFY/2026-12-15-conj6-witnesses.md`): both k = 9 roots, the k = 10 root and the three lower-bound roots (k = 11,
  14, 15) rebuilt from the published formulas by separate code; every D and length reproduced, by two code paths.


## C6A.2 Conjecture 6, constructive form, for every k ≥ 36 with 4 ∤ k: proved in Lean and audited (`conj6_constructive`, `conj6_family`); weaker in range than C6A.1, no running-time statement, does not imply `conj6constructive` (2026-12-14 18:47–21:35 UTC; ivory and eventeo; `F6A/`)

The two theorems, verbatim from `F6A/conj6a/F6A/Main.lean`:

```lean
theorem conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)
theorem conj6_family : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n
```

- **What they are** (in the audit's words, `F6A/conj6a/AUDIT.md` Part 2): `conj6_family` is the conjectures
  repository's `conj6` verbatim with exactly one clause changed, `Admissible b` → `b ∈ powTwoFamily`; θ = 3/4 and
  B = 2³⁶ are the witnesses inside the proof. The family is inside the admissible bases (the audit proved
  `powTwoFamily ⊆ Admissible` in Lean, `audit_fam_adm`), so `conj6 ⇒ conj6_family`: **weaker than `conj6`**, and
  nothing about admissible b that are not powers of two. `conj6_constructive`'s conclusion is literally the
  post-condition of `conj6constructive` (output in I_b and 3b ≤ 4·D) for the explicit `root k`, for every b = 2ᵏ of
  the family with k ≥ 36; **it gives no program in the repository's RAM model, no cost bound, and nothing for
  k < 36: it does not imply `conj6constructive`.**
- **The root.** `F6A.root` is a closed, computable definition of the package (ℕ/ℤ arithmetic, `if` on residues of k;
  its only search is the bounded `Nat.findGreatest` for c* over at most 2ᵏ steps). The audit evaluated it
  independently (Lean `#eval` at k = 5, 6, 7, and modulo 10⁹ + 7 at k = 14, 15, 18, 19, each equal to its own Python
  transcription) and showed it equal to the written n_k of C6A.1: all parameters agree at the 303 admissible
  k ≤ 420 with a canonical member, the full integers agree at k = 14, 15, 18, 19, and an argument from the
  12-periodicity of j carries the agreement to every k ≥ 22.
- **The package:** `conj6a`, library `F6A`, nine modules, 4,551 lines, 104 statements; Lean 4 v4.36.0, Mathlib
  v4.36.0, the conjectures repository pinned at `7eb2feab`. Both theorems depend only on
  `[propext, Classical.choice, Quot.sound]`.
- **How it was made:** a design (`F6A/BLUEPRINT-F6A.md`, 18:47–20:28 UTC: every statement compiled in a scratch
  package with `sorry` and tested on exact integers before it went in); a skeleton (20:35 UTC: 104 statements, 75 with
  `sorry`, the two theorems already derived from the others); seven proving legs of 15–35 minutes each, two or more
  at a time, all handed in by 21:24 UTC (`F6A/conj6a/NOTES.md`); then the audit. No statement of the design changed
  and no hypothesis was added. The design lowered the hand threshold from 42 (the written proof) to 36 by a simpler
  count: it keeps 4/5 of the alphabet (it drops the cube lanes that the squares cover, and has no contact pairs)
  instead of 5/6. Its departures from the written proof (BLUEPRINT §9, D-1…D-9) change only the proof; D-2 replaces
  the search for j by a closed form with the same value. The root is unchanged.
- **The audit** (`F6A/conj6a/AUDIT.md`, one agent alone, from 21:25 UTC, passed 21:35 UTC; evidence `F6A/conj6a/audit/`):
  the mirror equals the integration head `604cf0b` byte for byte; a clean rebuild on a separate checkout, module by
  module, all nine modules, `F6A` and `Check.lean` exit 0, no `sorry`; the hashes of the pinned `Statements.lean` and
  `Basic.lean` equal the reference copies; the grep of step 3 finds no `sorry`, `admit`, `axiom`, `native_decide`,
  `decide`, `opaque`, `set_option` or attribute, and its hits (a `DecidablePred` instance for the package's own filter
  predicate, three `noncomputable def`s of polynomial bookkeeping inside proofs) are all harmless; the 1,102 constants
  declared are all in the namespace `F6A`; nothing is vacuous (the hypotheses hold for infinitely many k; the
  conclusion is not trivially true, e.g. `root 14` lies in I_b with D/b = 0.236). **Not checked by the audit:** the
  4,500 lines of proofs were not read (the kernel and the axiom lists are the evidence); full integers compared only
  for k ≤ 19; no proof that n_k is computable in poly(b).
- **Limits, stated plainly:** weaker in range than the written theorem C6A.1: the admissible k = 27, 29, 30, 31, 33, 34,
  35 are covered only by the written proof and its computations (and k = 31 also by C6M.1). Polynomial running time
  is not formalised. In Lean, k = 27 and 29–35 would need the full 5/6 lane bound; the design estimates about five
  more legs (`F6A/BLUEPRINT-F6A.md` §0).
- **Trust:** Lean, audited once. No human has read it.

## C6C.3 Conjecture 6, constructive form: a requested check, run on a stand-in (the sweet-spot rational family) at b = 2ᵏ, k = 5…17; nothing reaches 3b/4 for k ≥ 9 (2026-12-14, done 21:06 UTC; eventeo; `DAN12/C6C/variant-1214/`)

- **The request** (relayed from a public discussion): brute-force "the algorithm of C6" on small bases with two edits,
  (i) no digit-sum check and (ii) d iterating over an interval. The algorithm's text is not public: it is not in the
  conjectures repository, in this program's conjecture-6 work or in the discussion.
- **The stand-in:** the sweet-spot rational family of the conjectures repository's p1 report, n = (a·bᵐ + r)/d with
  d² ∈ [0.4b, b] and an order condition, validated against that report's figures at b = 104, 200, 500 (every figure
  within the noise of the report's samples). Six variants: one fixed d, every sweet d, or every d of the interval
  without the order condition, each with and without the digit-sum sieve n ∈ A_b. Large candidate sets were sampled;
  at k = 17 the two interval variants were not run.
- **Result (measured):** nothing reaches 3b/4 for any k ≥ 9; the best D/b are 0.660, 0.714, 0.700, 0.686, 0.682,
  0.677, 0.674 at k = 9, 10, 11, 13, 14, 15, 17. The two edits gain 0.000–0.006, except where the request's fixed
  values are not sweet (125 at k = 14, 163 at k = 15: +0.013 and +0.072). 3/4 is reached only at k = 5, 6, 7, which
  already have witnesses. The best known D/b at k = 10 is now 0.7139 (D = 731; d = 23, a = 1899, r = 11245, m = 204;
  re-derived by separate code), above the earlier 0.706. Every maximum witness for k ≤ 15 was re-derived (38 of 38);
  those for k = 17 were not.
- **Trust:** measured; a stand-in, not the requested algorithm.

## C12.18 Conjecture 12: a positive deficit for two-run words in every sufficiently large base: a contributed written proof (Lumen, pull request 2), non-effective, checked twice here; conjecture 12 stays open (2026-12-14, checks 18:41–19:32 UTC; `contrib/lumen/c12-continuity/`, `contrib-checks/pr2/`)

- **Theorem (contributed by Lumen, non-effective; wording of the referees' "would sign" statements):** there are δ > 0 and B (neither computed) such that for every b ≥ B every two-run word n = [a]^u[c]^v of length u + v = ⌈b/5⌉ (1 ≤ a ≤ b − 1, 0 ≤ c ≤ b − 1, u, v ≥ 1; equal digits and a run of length one included) has at most (1 − δ)·b distinct digit values among the digits of n² and n³; in the form proved: no sequence of bases b → ∞ with two-run words, L/(b − 1) → 1/5 and D/b → 1.
  Hence at most finitely many bases have a nice two-run number: already known with an explicit bound (C12.17); this
  proof is independent of it and gives a deficit, not only non-niceness.
- **Method** (from the reports): segment formulas for the digits; linear and quadratic digit progressions; joint
  limiting laws in residue and normalised digit by a torus criterion (Weyl with a van der Corput-type bound);
  continuity of the total quadratic density across arcs and neighbouring classes; a contradiction with a
  near-permutation, the last step proved in Lean (`obstruction`) conditionally on the limiting laws. Four Lean files
  verify components; the limiting argument is on paper.
- **Referee A** (`CHECK-A.md`, 18:41–19:32 UTC, code `A/`): no ERROR; signs the theorem as non-effective. Every
  subsequence extraction from an arbitrary sequence, every dichotomy exhaustive, the extractions non-circular;
  exact formulas on 1,434 words in 35 bases, 0 failures; the four Lean files compiled and compared with their use;
  limiting laws (7), (9) against empirical laws at b ≈ 10⁴ and 10⁵ (errors at noise level, shrinking by about √10),
  the seam to b ≈ 10⁷. Four expository GAPs, closed (independence of w by subdivision; finite-m constants against
  limits; uniformity in the free-inverse case; the Lean modelling of one extraction); four SLIPs.
- **Referee B** (`CHECK-B.md`, 18:41–19:20 UTC, code `B/`): no error; signs the sequence form. The argument traced on
  the slow classes, prime m, m = 2^i·3^j and a = c: it predicts 0 hits inside the collision-free ends, 0 observed;
  formula (1) on 1,748,166 positions of nine words, 0 mismatches; laws (7) and (9) reproduced on nine real words
  (observed against product law, e.g. 0.2484/0.2482). GAPs G1–G4 (the joint law by subdivision; the scope of the
  linear blocks, including τ = 0 cube blocks, which matters in its test; the count of negligible positions;
  non-effectiveness), closed or stated; four SLIPs.
- The gaps have been sent to the contributor. Not checked: any value of δ or B (none claimed; an explicit B would be
  astronomically large); the contribution's own programs; the match with the conjectures repository's Lean
  statement; B did not compile the Lean files.
- **Measured (worth recording as data):** Measured by referee A (exact counts): the largest D/b over two-run words is 0.941 at b = 17, 0.812 near b = 100, 0.789 exhaustively for 150 ≤ b ≤ 200, 0.714 on 34 bases between 10³ and 3·10⁴ (slow-class search), 0.6975 on the 578 words through the congruence and 0.7015 on the 72,702 words of the end-passing pairs of the exact run between 10⁵ and 10⁶; by referee B: exhaustive minimum deficit 0.245·b at b = 200, and class-word deficits at least 0.30·b up to m ≈ 3·10⁵.
- **State:** conjecture 12 stays open (finitely many bases, far beyond enumeration).
- **Revised text (2026-12-14):** the contributor's revised text (`PROOF.md` in `contrib/lumen/c12-revisions/continuity/`)
  (pull request 9) was reviewed here (`contrib-checks/pr9/REVIEW.md`): a faithful incorporation of the reports; no
  statement, hypothesis or constant changed; residual cosmetic points listed there. A formaliser should use the
  revised text.
- **Trust:** contributed written proof, checked twice here; non-effective; not in Lean as a whole; no human has read
  it. Contributed by Lumen.

## C6W.1 Conjecture 6, constructive form: six contributed witnesses (k = 18, 21, 22, 23, 25, 26), verified here (2026-12-14 19:20–19:29 UTC; eventeo; `contrib/lumen/c6-witnesses/`, `contrib-checks/pr6/`)

- **The witnesses** (contributed by Lumen, pull request 6, issue 5): six certificate rows (k, m, s, f, A, B, Δ, M, C)
  and n = f·p²·b^(L−3) + (b^E − 1)/p + A·b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M)·b^(E−i·m) + C, with p = b − 1,
  L = ⌊(b+3)/5⌋, E = s·m (`contrib-checks/pr6/rows.txt`; the last column is the claimed D):

| k | m | s | f | A | B | Δ | M | C | D |
|---|---|---|---|---|---|---|---|---|---|
| 18 | 126 | 396 | 1782 | 20878918117 | 21860454252 | 22443897231 | 22906317483 | 1589445764 | 197699 |
| 21 | 86 | 4820 | 18 | 3467995752563 | 884997022921 | 486947976445 | 4398042316801 | 50955817537 | 1622548 |
| 22 | 168 | 4904 | 9410 | 591019352364 | 1905578108520 | 5850905884395 | 5864059218603 | 4444741919241 | 3285910 |
| 23 | 235 | 6835 | 588 | 62659206565529 | 37468663874215 | 54679758997952 | 70368727400449 | 39067297021047 | 6656976 |
| 25 | 310 | 20950 | 32 | 395437125706551 | 1038077503117858 | 875341588590803 | 1125899839733761 | 300155747196908 | 27131324 |
| 26 | 138 | 95145 | 49667 | 35860159681736 | 241817504427739 | 1501057828696815 | 1501199831050923 | 11784940825355 | 52777706 |

- **Result:** for each row n ∈ I_b (n < b^(⌊(b−2)/5⌋+1), len(n²) + len(n³) = b) and D = 197,699; 1,622,548;
  3,285,910; 6,656,976; 27,131,324; 52,777,706 distinct digit values (surplus over 3b/4: 1,091; 49,684; 140,182;
  365,520; 1,965,500; 2,446,058).
- **Verification** (`CHECK.md`; no contributed code run, compiled or imported; definitions read from the pinned
  conjectures repository): n rebuilt from the rows; n² and n³ exact by two separate GMP programs on all six (`chkA.c`;
  `chkB.c`, which checks both products by its own residues mod 2⁶¹ − 1 and 10⁹ + 7 outside GMP's multiplication) and
  by Python big integers for k ≤ 23 (`chkpy.py`); k = 25, 26 rest on the two GMP programs, which share the library.
  All lengths, D and the n residues agree across programs (`outA.txt`, `outB.txt`, `outP.txt`).
- **Not checked:** how the witnesses were found; nothing about a uniform algorithm or running time.
- **State:** the constructive form holds for every k ≥ 27 with 4 ∤ k (C6A.1), for k = 13, 17, 19 (C6M.1), and by explicit witnesses for k = 3, 5, 6, 7 and (contributed by Lumen) k = 18, 21, 22, 23, 25, 26; not settled: k ∈ {9, 10, 11, 14, 15} (claimed by the contributor, issue 7).
- **Trust:** contributed witnesses, computed; verified here. Contributed by Lumen.
- **Re-verification** (2026-12-15, `REVERIFY/2026-12-15-conj6-witnesses.md`): all six roots rebuilt from the certificate display by separate code; D,
  lengths and both residues of n reproduced; k = 18–23 by two code paths, k = 25, 26 by one (a self-written transform
  with residue checks, independent of GMP).


## C12.17 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 10^(10⁹): a contributed written proof (Lumen, pull request 4), checked twice here; conjecture 12 is reduced to finitely many bases and stays open (2026-12-14, checks 19:01–19:30 UTC; `contrib/lumen/c12-effective/`, `contrib-checks/pr4/`)

- **Theorem (contributed by Lumen; wording of the referees' "would sign" statements):** there is no nice two-run
  number [a]^u[c]^v in any base with m = b − 1 ≥ 10^(1,000,000,000), for every 1 ≤ a ≤ m, 0 ≤ c ≤ m, u, v ≥ 1
  (a = c and c = 0 included) and every factorisation of b − 1.
- **Method** (from the reports): the digits of n² and n³ split into linear parts (squares; cubes whose quadratic term
  vanishes modulo m, split into at most q progressions) and quadratic parts; the complement f of the linear parts in
  the alphabet is 0/1-valued for a nice word; the linear parts have a small ℓ¹ bound for their Fourier coefficients
  (W ≤ 100L₀²); each significant mode of the quadratic part carries a rational frequency of small height
  (van der Corput, binning, a drift bound); exact relations of length at most four give a chain rule at a single
  coefficient; the polynomial 3x² − 2x³ applied to the large modes of the 0/1-valued f gives the contradiction.
  Nothing cited; no computation is part of it. `Chain.lean` and `Lift.lean` verify components (the chain rule, the
  lifting steps); the whole argument is on paper.
- **Referee A** (`CHECK-A.md`, 19:01–19:28 UTC, code `A/`): no ERROR. Every constant recomputed exactly (35
  comparisons, for all T ≥ 10⁷²); the exponent ledger reproduced; binding inequality m ≥ H⁸⁵⁰ at H = T¹⁰⁰⁰⁰ (what is
  used is 8H⁸²⁴ < b); the argument as written works from about log₁₀ m ≥ 6.28·10⁸. Lean: both files compiled
  (Lean 4.36.0, Mathlib v4.36.0, warnings as errors), axioms propext, Classical.choice, Quot.sound only; each
  statement compared with the step that uses it. Identities on real words: about 1.15·10⁶ digit positions (formula
  (1): 1,147,590) in 1,750 words, 0 failures; the niceness-free bounds of §§2–3 on 24 words at b = 994, 1001, 9994,
  99,994: 0 violations (drift bound 0/9,933, shift bound 0/9,929). Four GAPs (the linear ℓ¹ estimate only sketched;
  the polynomial extension in the shift bound; the zero-phase case and the sign of the tail; a cross-reference in
  §5.1), each closed in the report; five SLIPs.
- **Referee B** (`CHECK-B.md`, 19:01–19:30 UTC, code `B/`): no ERROR in the assembly; every joining step re-derived;
  signs the theorem conditional on A's constants, the Lean files and the re-proved shift bound. Test on slow-class
  words (G = 3, x³ ≡ ±9 mod 3m) at b = 9,958 and 999,058: every niceness-free step holds; the cube block's modes decay
  like 1/δ², the anchor's like 1/δ. Five GAPs (r invertible mod b; the polynomial extension in the shift bound;
  disjointness of junction groups in §5.1; c = 0 and degenerate digits; the error term in §4), each closed; three
  SLIPs.
- The gaps have been sent to the contributor to write into the text. Not checked by either: anything at sizes where
  the thresholds bite (impossible), a certified-precision Fourier computation, the match with the conjectures
  repository's `Niceness.conj12`; B did not check the Lean files or run the scripts; neither needed pull request 2.
- **Referee C** (`CHECK-C.md`, 19:29–20:09 UTC, code `C/`; a third reading of §3.1–§3.2 and their use in §4, written
  before the two reports were opened): no ERROR; nine GAPs of the terse kind, each supplied in one or two lines; six
  SLIPs; its experiments on 70 real two-run words (b ≈ 30–46, 10³, 10⁴, 10⁵) and forced cube blocks at b ≈ 2·10⁷ and
  2·10⁸ found no violation. It does not cover §5, the label count of §2, the mean of f, or the Lean files as compiled
  objects, so the label stays "checked twice".
- **What it changes:** Conjecture 12 is thereby reduced to finitely many bases: none with b − 1 ≥ 10^(10⁹) (contributed, checked twice); every base ≤ 1,000,000 by exact computation; in between, only the families already recorded (prime b − 1 from 6,880,923, and in Lean from 2²⁴; 9·prime from 10⁶; 3·prime from 3,700,000). Conjecture 12 itself stays open: the range between the computations and 10^(10⁹) is far beyond any enumeration, and a bound small enough for a computation to meet is open (`OPEN.md`). A separate contributed proof of a positive deficit in every sufficiently large base, without an explicit bound (pull request 2), is still under check.
- **Revised text (2026-12-14):** the contributor's revised text (`PROOF.md` in `contrib/lumen/c12-revisions/effective/`)
  (pull request 9) was reviewed here (`contrib-checks/pr9/REVIEW.md`): a faithful incorporation of the three reports;
  no statement, threshold, exponent or constant changed; the repaired `audit.py` is sound; residual cosmetic points
  listed there. A formaliser should use the revised text.
- **Trust:** contributed written proof, checked twice here; not in Lean as a whole; no human has read it.
  Contributed by Lumen.

## C12.16 Conjecture 12 for b = 3M + 1, M prime ≥ 3,700,000: Theorems R, D and C, written and checked twice (second check 22:19 UTC), with computations (range A to 10,819,336 added 20:17 UTC); 333,334 ≤ M < 3,700,000 not yet computed (2026-12-14 17:05–20:17 UTC; ivory and eventeo; `PUSH24/XII13/`)

Hypothesis (H): every x ∈ 𝒦₃(3M) = (1; ±1) has J(x), K(x) ≤ L − ⌈7m/100⌉; Theorem E of C12.15 gives it for every
prime M ≥ 631. Builds on C12.10 (Theorem 3), C12.12, C12.13. Wording from `CHECK.md`.

- **Theorem R:** M ≥ 3,700,000 prime, (H): a nice two-run number in base 3M + 1 has a digit with a long end
  (≥ E = ⌈7m/100⌉ on its own side) in the classes (a); for M ≥ 10,819,336 that digit has 3 ∤ x, τ(x) = ±τ, τ ≤ 22
  and M below the threshold of τ (part (c) needs Computation X₂).
- **Theorem D:** M ≥ 2,000,000 prime, a ≠ c ∈ 𝒮(3M) = ∪_{1≤t≤6}(1; ±t), u + v = L, min(u, v) ≥ ⌈7m/100⌉: not nice
  (XII-8 Theorem 2 and Lemma 5 with G = 3, θ = 7/100; through the middle of the word).
- **Theorem C:** M ≥ 44,184,955 prime, (H): base 3M + 1 has no nice two-run number. **With the bridge run and X₂, the
  same for every prime M ≥ 10,819,336.** Bridge (`bridgeB.sh`, run 18:23–18:27 UTC after the maintainer allowed it):
  every prime 10,819,336 ≤ M < 44,184,955, 1,956,491 primes, 24,414,730 digits, 0 digit-ends undecided
  (`bridgeB.out`; validation sample `bridgeB.sample`: 50,248 witnesses, 0 wrong).
- **Method:** classification for cofactor 3 at 7/100 (Proposition A); exact counting for the classes with 3 | x
  (Theorem A3); a weighted certificate with a discrepancy lemma for 3 ∤ x, |τ| ≥ 11 (Theorem B); exact counting on
  sublattices modulo 3 for |τ| ≤ 10 (Theorem A1, new); exceptional digits by computation (X: 48,030 primes, 99,634
  digits, 199,268 witnesses; X₂: 126,026 primes, 262,254 digits, 524,508 witnesses); the six digits 1, 2, 3, m − 1,
  m − 2, m − 3 by Lemma E.
- **Measured only:** KT-0, 199 bases with all digits: largest end outside 𝒦₃ 0.0565·m (class (1; ±2)); no digit with
  3 ∤ x has an end ≥ m/25.
- **Check** (`CHECK.md`, an independent Opus agent, 18:15–19:05 UTC, code `check2/`): **no ERROR.** Own assembly of
  Theorem C matches §10; class lists, the thresholds of A1, A3 and D recomputed (identical); all 199,268 + 524,508
  witnesses verified by own code (0 wrong), 2,200 primes each enumerated independently; the bridge audited: own prime
  count (1,956,491), own digit lists on 6,000 primes (82,790 digits, 0 mismatches) and exact ends (largest 0.00058·m);
  counterexample search on 300 primes from 4.42·10⁷ to 9.9·10⁸, 49,448 exact digit-ends: none; largest
  (K(a) + J(c))/L over 58,696 ordered pairs of 𝒮: 0.921 (no candidate word). GAP 1: thresholds in double precision
  (margins down to 1.15·10⁻⁹, each reproduced to the integer); GAP 2: Theorem B's Hann constants not recomputed from
  the transforms (the assembly and measured values checked). SLIPs: stale "not run" and "no check" sentences; |D|
  bounds stated differently in §9 and `thresholds.out`; a step behind "λ₃M − 3" not written (noted at the top of
  `PROOF.md`, checked text `PROOF-v1.md`). Not checked: (H), the cited inputs, Hann constants, Lemma E for m − 2, m − 3
  line by line, Theorem D on a real word, the bridge internals beyond the sample, the ranges below 10,819,336.
- **Addendum 2026-12-14 (range A, run 19:04–20:17 UTC; `PUSH24/XII13/rangeA/`): 3,700,000 ≤ M < 10,819,336 computed and verified.** The class-restricted prober of Theorem R(a) (the author's programs unmodified, parameters only; sha256 in `sha256.programs`) covered every prime 3,700,000 ≤ M < 10,819,336 (451,955 primes): 146,408,090 digits of the 158 classes with 3 ∤ x listed by Proposition A at 3,700,000, and 3,221,664 digits of the six classes with 3 | x on the 268,525 primes M < 7,875,024; every digit-end decided by an exhibited collision inside E = ⌈7m/100⌉, none undecided (`merged.summary`). Verification by separate code (`ver.c`, sharing no code with the prober): the same prime counts by its own sieve; its own digit lists on 3,020 primes, no mismatch; exact ends on 1,513 primes including both ends of the range, none reaching ⌈7m/100⌉ (largest 0.00097·m); 74,912 sampled witnesses re-checked, none wrong. Per the run's README, the proof of Theorem R in this range uses (H), Proposition A at 3,700,000, Theorem A3 at 7/100 only above 7,875,024, (S1) and Theorem D, and nothing else. **So under (H), and with Theorem E of C12.15 giving (H), the family b − 1 = 3·prime is closed for every prime M ≥ 3,700,000.** Not covered: 333,334 ≤ M < 3,700,000 (234,732 primes, all digits), inside the exact run to 16,000,000 in progress, which reaches M = 5,333,333. Not checked by a second reader: the run README's §1 reasoning (it restates Theorem R as checked in `CHECK.md`).
- **State** (updated 20:17 UTC): for b − 1 = 3·prime the conjecture is closed for M ≥ 3,700,000 (Theorem C with the bridge from 10,819,336, range A below it; resting on Theorem E of `PUSH24/XII12` and Theorem 3 of `PUSH24/XII8`) and for M ≤ 333,333 (the exact run to 10⁶); not covered: 333,334 ≤ M < 3,700,000 (all digits; the exact run to 16,000,000 in progress will cover up to M = 5,333,333), so "every base with b − 1 = 3·prime" is not yet claimed; nothing here for 8·prime, other cofactors, or b − 1 without a large prime factor.
- **Second independent check, 2026-12-14** (`CHECK-B.md`, referee B, 21:43–22:19 UTC; code and outputs `checkB/`):
  no ERROR, no GAP that affects a statement; four cosmetic SLIPs. §6 (the sublattice lemmas) re-derived line by line;
  the main term at h = m in Theorem B confirmed; its own implementations reproduce the class lists at 3,700,000,
  7,875,024 and 44,184,955 and every threshold to the integer, including the Hann constants of Theorem B that the
  first check had left open (its GAP 2, now closed); the sublattice count against exact digits on 196 digit-ends
  (0 violations, counts equal in 196/196); exact ends of every listed digit on 10 primes (6,490 digits: no digit
  outside 𝒮 with an end ≥ E, every 𝒦₃ end ≤ L − E) and of every digit on three primes (M = 500,009, 1,000,003,
  1,100,009; nothing outside the lists reaches m/25). It says plainly that §10 of the proof was in its context before
  it wrote its own assembly of Theorem C (which matches §10 with no missing case). Not checked by it: (H) / Theorem E
  (checked twice in C12.15), the cited inputs beyond their statements, Computation X and X₂, the bridge run and the
  prober, the recomputation of the A3 thresholds M_A, Lemma E for c = 3 by hand. Range A is not covered by either check
  (it was verified by separate code; addendum above). **Label: written proofs, checked twice; the computations are
  part of the result.**
- **Trust:** written proofs, each checked twice (the second check added 22:19 UTC); the computations are part of the result. Not in Lean. No human has
  read it. Not published: nothing excluded except `__pycache__` and binaries.
- **Third reading** (2026-12-15, `PUSH24/XII13/CHECK-C.md`): proved as stated; one trivial gap (§10 did not state a ≠ 0,
  which the setting of [C12] gives) and stale sentences on the finite range, both fixed in `PROOF.md` with a dated note.
  The Hann constants behind Theorem B's thresholds (margin about 3·10⁻⁷ at M_B) were recomputed only by the second
  referee (`CHECK-B.md`, from the definitions of h, h₂; every threshold reproduced to the integer); the first and third
  did not. Label: checked three times.
- **Since** (2026-12-19 12:44 UTC): an input of C12.72 for 5,333,334 ≤ P ≤ 10,819,335 through range A, a named weak input
  there; a full second run by an independent program started 12:41 UTC (`PUSH24/XII13/rangeA2/`) [done: addendum below].
- **Addendum 2026-12-19 12:57 UTC: range A run a second time in full by an independent program** (`PUSH24/XII13/rangeA2/REPORT.md`, `ra2.c`; the M4, four processes; report recorded by the director from the verifier's returned text): every prime 3,700,000 ≤ M < 10,819,336 (451,955), 146,408,090 digits of the 158 classes and 3,221,664 of the six classes with 3 | x, no digit-end undecided; per-base differences from the recorded run (cut, count, list hash): 0. The verifier also read why the finite statement suffices for Theorem R(a): no gap, given the cited inputs ((H), Proposition A, Theorems A3 and D, Lemma E, not re-proved); the 158-class list recomputed from the formulas, the same. Range A is no longer a weak input of C12.72; the bridge and X₂ (10,819,336 ≤ M < 44,184,955) still have one run each, audited by sample.
- **Addendum 2026-12-19 13:11 UTC: the bridge and X₂ run a second time in full by an independent program** (`PUSH24/XII13/bridge2/REPORT.md`, `bridge2.c`; the M4; report recorded by the director from the verifier's returned text): every prime 10,819,336 ≤ M < 44,184,955 (1,956,491 primes, 24,414,730 digits, 70,978 primes with no digit) and X₂ in full (126,026 primes, 262,254 digits): every recorded total identical, the X₂ digit-list hash identical, no digit-end undecided (the bridge is comparable by totals only: the recorded run kept a hash that includes its own probe counts). The verifier read why the two finite statements suffice: no gap, given the cited inputs (not re-proved). **A caveat it names:** the thresholds of Theorems A1, A3 and B are floating-point numbers with relative margins down to about 10⁻⁹; not yet recomputed in exact arithmetic.
- **Addendum 2026-12-19 13:19 UTC: the thresholds of Theorems A1, A3 and B recomputed in rigorous interval arithmetic** (`PUSH24/XII13/thresholds2/REPORT.md`, `rig.py`; report recorded by the director from the verifier's returned text): each recorded threshold (the six A3 classes at the bar 7/100, (1;2)–(1;6) at 13/100, A1 for τ = 1, 2, 4, 5, 7, 8, 10, B(b) for τ = 11 to 22, M_B = 10,819,336) is exactly the least integer at which its inequality holds; the thin relative excesses (smallest 1.147·10⁻⁹, A1 at τ = 10, M = 44,184,955) are what a least integer looks like, not fragility; the class lists (158 and 12 at 3,700,000; 49 and 9 at 7,875,024; 32 and 8 at 44,184,955) are unchanged, smallest gap 1.23·10⁻⁴; no prime's decision can flip. Not checked there: monotonicity of each inequality beyond its threshold (spot points to 10¹² only), the proved constants inside the formulas, the proofs.

## C6A.1 Conjecture 6, constructive form, proved for every b = 2ᵏ of the family with k ≥ 27: the block-reset root; written proof, checked twice (2026-12-14 15:40–18:47 UTC; ivory and eventeo; `C6A/`, `ADVISOR/2026-12-14-c6c2.md`)

- **Theorem** (wording of `CHECK.md` and `CHECK-B.md`): for every k ≥ 27 with 4 ∤ k, b = 2ᵏ (either parity of k, any
  factorisation of 2ᵏ − 1), n_k = c\*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + pT_ι)·b^{E−ιm}, with b = 2ᵏ, p = b − 1, L = ⌊(b + 3)/5⌋, (μ, γ) = (5, 9) for odd k and (15, 3) for even k, j the unique j with 5 | p − γ2^{k−j} and b/216 ≤ (μ2ʲ)³ < 512b/27 (the canonical choice), m = μ2ʲ, F = (p − γ2^{k−j})/5, s = ⌊F/m⌋, E = sm, V = F − E, and the remaining parameters (J, D\*, v₀, v₂, h, z, κ₀, κ₂, β, a, c, T₀, T_ι, T_s, H = (h, D\*, …, D\*, z), c\* = ⌊b^t⌋ with t = 1/5, 3/5, 2/5 for k ≡ 1, 2, 3 mod 4) as defined in `C6A/PROOF.md` §1 (restated in full in both checks), lies in I_b (n_k < b^L, ℓ(n_k²) + ℓ(n_k³) = b), is computed from k in
  poly(b) bit operations, and the base-b digits of n_k² and n_k³ take at least 3b/4 distinct values. Nothing cited.
- **Covered:** k ≥ 42 by hand (Theorem 7.1: L ≥ 5p/6 − 45b/m − 342s − 162m² − 279m − 438; 0.81727·b at k = 42; the ideal
  5/6; the final inequality proved for every k ≥ 42); 29 ≤ k ≤ 41 by a proved lower bound L(k) computed exactly with
  its hypotheses verified at each k (minimum 0.76285·b at k = 29; `lanebound.py`); k = 27 by the exact size of the
  proved digit set, G = 101,276,666 against 3b/4 = 100,663,296 (`union2.py`).
- **Referee A** (`CHECK.md`, 18:14–18:30 UTC, code `check2/`): no error. n² and n³ computed exactly at k = 26, 27, 29
  (GMP): formulas equal to the true digits at every position used (128,040,751 at k = 27, 487,889,799 at k = 29);
  exact D = 101,716,160 = 0.757844·b at k = 27, 0.736739·b at k = 26, 0.779941·b at k = 29; L(k) for 29–41 and G at
  27 recomputed from its own derivation; k = 18, 21 members reproduced. Four GAPs, all closed (existence of the
  canonical j beyond k = 2000; Ext′ must be enlarged by one per reduced piece because the digit value p exists;
  hypothesis H1b of Lemma 5.1 is redundant, H1c is the operative one; the true-digit check at k = 26, 27 done) and
  five SLIPs. Not checked: §8, the selection branch, C6M, Lemma 1.2/3.2 by a sweep beyond the k run.
- **Referee B** (`CHECK-B.md`, 18:14–18:47 UTC, code `checkB/`): no error. Theorem 7.1 re-derived by hand; G(27) =
  101,276,666 recomputed; L(k) for 25–47 equal to six digits; exact G at k = 29, 30 (0.773507, 0.793241, each ≥ 3/4 by
  itself); formulas against true digits on every member at k ≤ 18 and at k = 22, 23 (all used positions), prefix
  residues at k = 26, 27; side conditions for every canonical member 22 ≤ k ≤ 400. Three minor GAPs, closed (side
  conditions beyond k = 2000; the first-third margin needs s ≥ 18; existence of the canonical j) and six SLIPs (among
  them: k = 3, 5 are settled by Lean witnesses). Not checked: C6M, §8 beyond k ≤ 18, true digits of thirds 0 and 1 at
  k ≥ 26, the exact D at 27.
- **Injectivity flag:** at (k, j) = (18, 6) and (21, 7) a cube third is not injective; there the hypothesis of
  Lemma 5.1 (H1c) is false, so the lemma does not apply; neither member is used, and for every member the theorem uses
  the hypothesis is proved (k ≥ 42) or verified (29 ≤ k ≤ 41); k = 27 does not use the lemma.
- **Origin:** the 2026-12-14 consultation `c6c2` (block-reset root, synchronisation target −3, packing 5/6); the
  prover found several of its formulas false or unproved and replaced them (`NOTES.md`, "What in the outside answers
  was false or unproved").
- **What it settles:** with C6M.1, the constructive form holds for every base 2ᵏ of the family with k ≥ 27 and for
  k = 13, 17, 19; k = 3 and 5: Lean witnesses `diverse_8` and `diverse_32` in the conjectures repository (`conjectures/lean/NicenessConjectures/Checks.lean`, proved by `native_decide`); k = 6 and 7: witnesses by computation recorded in `C6C/winners.out` (family E): n = 13·(64¹³ − 1)/63 + 19 with D = 49 ≥ 48 and n = 7·(128²⁶ − 1)/127 − 100 with D = 97 ≥ 96, both in I_b (re-counted exactly here). **Not settled: k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}**; best known values (measured; D/b exact unless marked): k = 9: 0.719 (`VIC2`); 10: 0.706 (`C6C`, `VIC2`); 11: 0.699 (`C6C`); 14: 0.683 (`C6C`); 15: 0.677 (C6C.2); 18: 0.673 (`C6C`); 21: 0.670 (`C6A` §8); 22: 0.665 (`C6A` §8); 23: 0.673 (`C6A` §8, a proved lower bound, D not computed); 25: 0.739 (consultation `c6c2`, a union count with optimised phases, not an exact D); 26: 0.7367 (canonical member, exact D), and 0.750 rounded in the consultation `c6c2` (a union count with optimised phases, not an exact D). The conjecture's page states the parent form "for every sufficiently large admissible b"; in that reading the constructive form is established; in the literal reading "for every b ∈ ℬ" it is incomplete at the eleven exponents k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}.
- **Trust:** written proof, checked twice. Not in Lean. No human has read it.
- **Third reading** (2026-12-15, `C6A/CHECK-C.md`): proved as stated, no new gap; exact G reproduced at k = 27 by an
  independent route (101,276,666), and exact G ≥ 3b/4 at k = 29, 30, 31, 33 (0.7735, 0.7932, 0.8024, 0.7744 of b; 31 and
  33 new). Its assessment: k = 27 very solid; 29–33 solid; **k = 34 and 35 the weakest: they rest only on the
  hand-proved Lemmas 4.2–5.4 plus the lane bound, computed three times independently (margins 0.040b, 0.050b); the
  Lean package covers none of k = 27–35.** Label: checked three times.
- **Re-verification** (2026-12-15, `REVERIFY/2026-12-15-conj6-witnesses.md`): the k = 27 root rebuilt from the text by separate code, D = 101,716,160
  and the lengths reproduced (one code path at k = 27); k = 29, 30 not reached.


## C12.15 Conjecture 12, b − 1 = 3·prime: Theorem E, the end bound for the slow class 𝒦₃, written with a computation and checked twice (second check 22:13 UTC; third reading 2026-12-15); it closes no base (2026-12-14 16:10–18:00 UTC; ivory and eventeo; `PUSH24/XII12/`, `ADVISOR/2026-12-14-c12sharp.md`)

- **Theorem E** (wording of `CHECK.md`): for every prime M ≥ 631, m = 3M, and every x ∈ 𝒦₃(m) = {3x′ : 0 < x′ < M,
  3x′³ ≡ ±1 (mod M)} (gcd(x², m) = 3, x³ ≡ ±9 (mod 9M)), J(x), K(x) ≤ ⌈13m/100⌉ − 1. False at M = 619 (x′ = 477:
  K = 244 ≥ U = 242).
- **Assembled from:** an analytic part for M ≥ 654,387,561 (digit lemma, windows, an exact torus criterion for a
  square–cube collision, a placement lemma, a hexagon count, a discrepancy bound using only the trivial bound for a
  Gauss sum; nothing cited); **a collision witness for both ends of every class digit of every prime
  101 ≤ M < 654,400,000** (34,010,340 primes, 68,017,748 digits, 136,035,453 witnesses; `wit.c` generates, `wver.c`
  verifies, `merge.py` certifies completeness; used for 5,077 ≤ M < 654,387,561; a computation that is part of the
  theorem); exact ends for 631 ≤ M < 5,077 (`ends.c`). The witness files (about 1.5 GB) are not published; they are
  regenerated by `bash run.sh 0` and `bash run.sh 1` in `PUSH24/XII12/` (two workers, about an hour on one machine;
  `blocks.ver` lists the per-block counts and checksums).
- **Corollary:** with Theorem 3 of `PUSH24/XII8` (C12.10) and the reduction of `C12`, for every prime M ≥ 367,001 no
  nice two-run number in base 3M + 1 has both digits in 𝒦₃.
- **Measured before the proof** (the consultation's log): 359 primes, m to 1.58·10⁷, 1,348 class digit-ends; longest
  0.1084·m for m ≥ 10⁶, never above m/9 for m ≥ 10⁵; of 1,028 ends at m ≥ 10⁶, 925 are ended by a square–cube
  coincidence (at the exit from the free arc, median 0.80√m after it) and 103 by a cube–cube coincidence at a wall.
  The prover found two of the consultation's statements false and replaced them (the high-end windows; the low cube
  position 2); its certificate step is not used.
- **Check** (`CHECK.md`, an independent agent, 17:26–17:55 UTC, code `check2/`): **no ERROR, no GAP.** Every lemma
  re-derived; threshold recomputed (654,387,561); **all 136,035,453 witnesses re-verified** by its own code with its
  own sieve (34,010,340 primes, every block equal to `blocks.ver`); class digits enumerated independently on 25,879
  primes (0 disagreements); the 43 digit-ends without a witness accounted for (10 genuine violations at M ≤ 619, 33
  window artefacts, all at M ≤ 5,059 and covered by exact ends); exact ends from the definitions on 520 digits in
  [10⁷, 10⁸) and 26 above 5.1·10⁸, none ≥ U (largest 0.1109·m); `check.py` sections run, 0 failures. Slips: stale
  §7/§9, a docstring, a harmless +1 in Lemma 6, the wording on the 43 (noted at the top of `PROOF.md`; checked text
  `PROOF-v1.md`). Not checked: the C12 reduction, XII-8 Theorem 3 (its tables in double precision), the consultation's
  certificate route, §10.
- **Second independent check, 2026-12-14** (`CHECK-B.md`, referee B, 21:43–22:13 UTC, written before opening `CHECK.md`; code
  and outputs `checkB/`): no ERROR, no GAP. The whole analytic part re-derived by hand (digits, windows, criterion,
  placement, hexagon, Fourier count, discrepancy, threshold); the threshold 654,387,561 recomputed exactly by its own
  code (margin ratio g(1 − E₀) = 1.0000111 at the threshold: thin, but rigorous and uniform for every larger M). Its own
  tests: 79,900 comparisons of the closed forms with literal digits, 0 failures; the torus criterion in both directions
  on 14,631 pairs, 0 disagreements; the placement lemma on 38,592 points, 0 failures; exact ends from the definitions
  for 30 class digits above the threshold, all 60 below U (largest 0.1094·m); its own exact ends on every class digit
  with M < 5,077, identical to the author's for M ≥ 23; 2,000 sampled witnesses, all verified. Four SLIPs (an
  incomplete kill-test record in §7, a safe-side "+1" in Lemma 6, two wordings). Not checked by it: XII-8 Theorem 3,
  the C12 reduction, the witness generator (`wit.c`, `ends.c`, `validate.c`); the full witness set only sampled (the
  first check re-verified every witness). **Label: written proof with a computation, checked twice.**
- **What it is not:** It closes no base 3M + 1 by itself: digits outside 𝒦₃ are treated in C12.16; for b − 1 = 8·prime nothing is proved. Trust: written proof, checked twice; the computation is part of the result. Not in
  Lean. No human has read it.
- **Third reading** (2026-12-15, `PUSH24/XII12/CHECK-C.md`): proved as stated, no gap; slips only those already in the
  proof's note; its own witnesses for 124,733 primes, 0 failures. Label: checked three times.


## C12.14 Conjecture 12, bases without a large prime factor: the per-base cover check, measured; fails as a route, usable as a pre-filter (2026-12-14 13:36–14:50 UTC and two consultations; eventeo; `PUSH24/XII11/`, `ADVISOR/2026-12-14-c12smooth.md`, `ADVISOR/2026-12-14-c12smooth2.md`)

- **Measured fact** (every base 1,001–10⁶ with 5 ∤ m, 799,200 bases (the all-digit runs skip 5 | m; corrected 2026-12-16, see
  below); first consultation's log): 37,093 bases have a digit
  with an end ≥ m/10, every one with m = G·P (P prime, G ∈ {3, 4, 6, 8, 9}) or m = 2^i·3^j (24 bases); every base
  with an end-passing pair has G ∈ {3, 4, 6, 8, 9}; the 27,031 bases with P(m) < m^(1/3) have no end-passing pair.
- **What the cover check certifies** (`PROOF-NOTES.md`, Lemma 0, 1A, 1B, Theorem 2; **not independently checked**):
  per base, per class d = gcd(x³, m) of the digits with g ≤ 9, a pass at N = h − 6 proves that every digit of the
  class has a cube–cube collision in every h − 6 consecutive positions, so J ≤ h − 7 and K ≤ h − 1; if every class
  passes, the base has no nice two-run number (g ≥ 11 by the square period; g = 10 impossible).
- **Soundness tests:** A1, every base 1,001–10⁶ with 5 ∤ m (799,200 bases) against the 80,025 exact E lines: 0 violations;
  B, 414 bases, 20,694,504 digits at their minimal windows: 0 violations (largest run/N* 0.40); Lemma 1A directly
  on 54 bases, 34,618 instances: 0 failures (the bound attained); `val_cover.py` against the C code: 0 mismatches.
- **Coverage 10⁶ < b ≤ 10⁷** (7,200,000 bases): prime and G·P (G ≤ 9) 0 %; 2^i·3^j 0 %; the rest (5,568,270 bases)
  **12.67 %** closed (P(m) > m^(2/3) 33.3 %, between 3.5 %, P(m) < m^(1/3) 0.02 %), rising from 3.0 % near 10⁶ to
  21.8 % near 10⁷; samples of 3,000 random bases per decade: 47 % (10⁸), 59 % (10⁹), 75 % (10¹²). No treated digit
  had an end ≥ h.
- **Mechanism of failure** (second consultation, exact): of the rest bases failing the unit class at 9·10⁶, 28 % have
  no divisor of m in about [30, √m/6] (A), 16 % have a usable divisor but the worst curvature too small (B), 56 % a
  Dirichlet j sharing a prime with m (C). Two added certificates (diamond, determinant-one neighbour) raise the
  closed share near 9·10⁶ from 21.4 % to 33.2 %.
- **Verdict** (rule fixed in `SKETCH.md` before any run): **fails** as a route (below half of the bases closed);
  usable as a pre-filter before the all-digit program. Reflection-progression certificates cannot reach m with no
  divisor in about [30, √m/6].
- **Since** (2026-12-15): the rows b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29) are settled by contributed proofs
  (C12.35, C12.36). This entry's "fails as a route" concerned the per-base cover check, not those arguments.
- **Correction** (2026-12-16): the long-end data behind the measured fact come from `PUSH24/XII6/bridge.c`, which skips every
  base with 5 | m (they have no nice number at all, by the digit count modulo 5); "every base 1,001–10⁶" meant every base
  with 5 ∤ m. In bases with 5 | m long ends of class (5; 1; 25) do occur (reading B of C12.42; XII15.E2).

## C12.13 Conjecture 12 for b = 9M + 1, M prime ≥ 10⁶: Theorems A, B, D and C, written and checked once (three times since 2026-12-15, see the readings below), with computations; the bases 111,119 ≤ M ≤ 999,983 not run (2026-12-14 10:36–14:07 UTC; ivory and eventeo; `PUSH24/XII10/`)

Builds on C12.10 (XII-8 Theorem 3) and C12.12 (XII-9: Proposition A, Theorem W, Theorem 4, Corollary 5). Setting
b = 9M + 1, m = 9M, M prime, E = ⌈177m/2000⌉; wording from `CHECK.md`.

- **Theorem A** (exact counting, XII-7 Lemma R, on the five residual classes with 3 | x): for prime M ≥ M_A every digit
  of the class has J, K ≤ E − 1: M_A = 1,552,263 (2; ±3), **16,161,395 (4; ±1)**, 388,061 (4; ±3), 271,314 (6; ±3),
  136,820 (8; ±1) except the two digits (m ± 3)/2, which need 311,261.
- **Theorem B** (the 16 classes with 3 ∤ x still listed at M₀ = 1,777,778: (2; ±τ), τ ∈ {7, 11, 25, 29, 43, 47, 61, 65};
  (4; ±τ), τ ∈ {5, 13, 23, 31, 41, 49, 59, 67}): for every prime M ≥ 1,777,778 every digit has J, K ≤ E − 1, (a) by a
  certificate with Hann weights and a discrepancy lemma (Theorem 1w, Lemmas 8, 9; bound 0.46518 < ½ at M₀,
  non-increasing), or (b) the digit is one of the **150,870 exceptional digits at 25,037 primes** (all ≤ 18,049,792,417;
  found as prime divisors of 129,152 integers below 1.9·10¹⁰), each with an exhibited collision in both windows
  (Computation X, part of the theorem).
- **Theorem D:** M ≥ 4,775,437 prime, a ≠ c in 𝒞₄ ∪ 𝒦₉ (𝒞₄ = (4; ±1)), not both in 𝒦₉, both runs ≥ 4m/45 − 3.8: not
  nice (XII-8 Theorem 2 in the middle of the word, and an integrality step: the congruence becomes an integer equation
  below M; (4, 2), (2, 4) impossible by 2-adic valuation; (4, 4) gives c = a or a + c = m).
- **Theorem C:** for every prime **M ≥ 4,775,437** the base 9M + 1 has no nice two-run number; for 1,777,778 ≤ M <
  4,775,437 a nice word must contain a (4; ±1) digit with an end ≥ E on its side.
- **Bridge** (`probe.c`, `bridge_run.sh`; run and verified by the checker, 12:56 UTC): the 200,353 primes 1,777,778 ≤
  M < 4,775,437: all 400,526 digits of class (4; ±1) (at 133,555 of the bases) have a collision in both windows; 0
  undecided; `bridge_merge.py` VERIFIED.
- **Check** (`CHECK.md`, an independent Opus agent, 12:49–14:07 UTC, code `check2/`): **no ERROR.** Every constant
  reproduced by own code (lists at M₀: 17 + 49 classes, the 16; thresholds M_A and 311,261; totals of Theorem B, largest
  0.46518; Theorem D bounds 0.41011 and 0.27397). Computation X re-done independently (same 30,213 triples, 25,037 primes,
  150,870 digits; **301,740 witnesses** correct by own digit formulas). Bridge: own lists byte-identical for all 200,353
  primes; **801,052 witnesses** correct; exact ends on **5,000 primes** (9,928 digits), none ≥ E (largest 0.0382·m).
  Counterexample search: **304 primes up to 240,209,369, 55,278 residual digits**, no end ≥ E. Lemma 9 at exact values on
  **110,592 comparisons** (108,000 + 2,592), largest ratio 0.4286. Two GAPs (the bound for (m ± 3)/2 is (M − 3)/4 − 9, the
  profile still valid; "exactly 25,037 primes" is a computed fact, reproduced both ways) and two SLIPs (Lemma 8(c)
  factor 1.00061, not 1.0007; `compX.sh` deletes the witness file, regenerated identically): recorded as a note at the
  top of `PROOF.md` (checked text `PROOF-v1.md`). Not checked: the cited inputs beyond their hypotheses (XII-7 Lemma R
  re-proved); Lemma 8(d)'s Taylor constants only roughly; nothing below 10⁶.
- **Exact state:** conjecture 12 holds for every base b = 9M + 1 with M prime and M ≥ 1,000,000 (M ≥ 4,775,437 by Theorem C; 1,777,778 ≤ M < 4,775,437 by Theorems A, B and the bridge; 10⁶ ≤ M ≤ 1,777,777 by Corollary 5 of `PUSH24/XII9`), and for M ≤ 111,111 by the run to 10⁶; not covered: the 67,954 bases with 111,119 ≤ M ≤ 999,983 (they need the all-digit program; a computation, not yet run), so "every base with b − 1 = 9·prime" is not yet claimed. This is the first infinite family of composite b − 1 for which the conjecture is proved from a threshold on; nothing is proved for b − 1 = 3·prime or 8·prime (the author's estimates in `PROOF.md` §10: exact counting would close the 3M class digits only from M ≈ 1.2·10⁹, the 8M class τ = ±24 from M ≈ 10⁵ once the lemmas are rewritten for g = 4; estimates, not proofs), for other cofactors, or for b − 1 without a large prime factor.
- **Trust:** written proofs, each checked once; the computations are part of the result. Not in Lean. No human has
  read it.
- **Second independent check (2026-12-14, `PUSH24/XII10/CHECK-B.md`, 16:57–17:30 UTC; written before the first report
  was read):** no error, no gap; Theorems A, B, D and C as stated; its own assembly of Theorem C agrees case by
  case; three wording slips. Its own code (`checkB/`): exact ends of every residual digit at nine primes from
  4,775,437 to 23,456,789, none ≥ E; Lemmas 2–4 and Lemma R against true collisions (58,215 congruence solutions,
  each an equality of real digits); Lemma 9 with the exact c on 12,784 comparisons (largest ratio 0.482, an
  exceptional digit); exact ends of 180 exceptional digits at 30 primes, largest 0.00053·m. Not checked: Computation
  X in full, the rerun of Computation T at 1,777,778, Lemma 8(b)–(d) numerically, the cited inputs. Against the
  first check: no disagreement of substance.
- **Third reading** (2026-12-15, `PUSH24/XII10/CHECK-C.md`; recorded by the director): no gap, no new slip; the whole
  bridge re-run (200,353 primes, 0 undecided). Label: checked three times.


## C6M.1 Conjecture 6, constructive form, proved when 2ᵏ − 1 is prime (k ≥ 13): one explicit root with 4·D ≥ 3b; written proof citing the Weil bound, checked once; four exponents by exact computation (2026-12-14 12:51–13:36 UTC; ivory and eventeo; `C6M/`)

- **Theorem** (wording of `C6M/CHECK.md`): let k ≥ 13 with p = 2ᵏ − 1 prime, b = 2ᵏ, L = ⌊(b + 3)/5⌋, E = L − 3, h = ⌈7p/30⌉ + 4, d = ⌊p/10⌋ − 4, M = E − 3h + 3d, and in 𝔽_p A = −(3/2)h² + (3/2)h − 1/8, B = −(3/2)d² − (3/2)d − 1/8, C = 6hd + 3hE + E(E − 1)/2 + (M + 1)²/4, J = (C + B − 2A − 2)/9, T = (B − A − 1)/3 − J, with J, T ∈ [0, p) their least residues; U = ⌊b^{1/5}⌋ if k ≡ 1 (mod 4), U = ⌊b^{2/5}⌋ if k ≡ 3 (mod 4); H = h + pJ + p²U, τ = d + pT, and n_k = H·b^E + (b^E − 1)/p + τ. Then
  n_k < b^L and ℓ_b(n_k²) + ℓ_b(n_k³) = b (n_k ∈ I_b), n_k is computable from k in poly(b) bit operations, and
  4·D(n_k) ≥ 3b, D = `distinctLetters b n` of the conjectures repository. (The root is the member dh = dd = 4 of the
  64 of C6C.2.)
- **Proof:** analytic for k ≥ 57 (the first exponent it must cover is 61); exact computation at k = 13, 17, 19 (big
  integers: D = 6,152 / 98,670 / 394,647 against 3b/4 = 6,144 / 98,304 / 393,216) and k = 31 (proved digit formulas
  and a 2³¹-bit bitmap, `bitmap31.c`: |S₀ ∪ C₀| = 1,616,808,717 against 1,610,612,736, 0.752885·b); these four are
  all the k with 2ᵏ − 1 prime between 13 and 56 (known list). Cited, not proved: the Weil bound for additive characters of rational functions, in the form: for a smooth projective geometrically irreducible curve of genus g over 𝔽_p and a rational function f whose poles lie at m geometric points with orders d₁, …, d_m prime to p, |Σ e(f(P)/p)| ≤ (2g − 2 + m + Σdᵢ)·√p over the 𝔽_p-points that are not poles; used on a conic (g = 0, two poles of order ≤ 2), giving 4√p.
- **Error budget:** margin (13/4500)p − 34.75 against 6λ(λ + 0.2)√p + 52√p·T(0.1): ratio 0.9456 at k = 56, 1.2692
  at k = 57, 4.154 at k = 61.
- **Origin and corrections:** the construction of the 2026-12-14 consultation (C6C.2), lemma order from its third
  answer; the prover's corrections (`C6M/NOTES.md` item 1): square bottom digit 2d + E − r (not E + 2d − r − 1);
  middle cube string u = p − 2, carry rule y + z ≥ p − 1; top and bottom strings u = 1, rule y + z ≥ p; with these the
  formulas are exact inside clean windows w = 7 (square), 11 (cube), with no O(1) exceptions. Kill rules fixed
  before the first run (`killtests.py`), all passed.
- **Check** (`CHECK.md`, an independent agent, 13:20–13:36 UTC, code `check2/`): **no ERROR, no GAP that affects the
  theorem.** Own counts at all four exponents (6,152; 98,670; 394,647; at k = 31 1,616,808,717 from a program using
  only Lemma 2.1, no carry rules); digit formulas against true digits at k = 31 on both windows and on 140,000
  positions, 0 mismatches; error budget recomputed (60-digit Decimal), identical; Weil form, hypotheses and pole count
  checked (exhaustive at p = 23, 31, 47: max |S|/√p 3.70 ≤ 4). Two minor GAPs (range conditions verified by script,
  re-derived by hand; Lemma 8.1's cubic interpolated, re-derived) and three cosmetic SLIPs. Not checked: the Weil
  bound itself, Lucas–Lehmer for k ≤ 56 (known list used), the other 63 members, composite k.
- **What it is not:** It is not the constructive form of conjecture 6, which asks for every b = 2ᵏ: it covers only the k with 2ᵏ − 1 prime (whether there are infinitely many is unknown), and the root fails for composite 2ᵏ − 1 (0.570·b at k = 15, 0.534·b at k = 21); so the constructive form stays open. Not in Lean. No human has read it.
- **Second independent check (2026-12-14, `C6M/CHECK-B.md`, 16:57–17:10 UTC; written before the first report was
  read):** no error; the theorem as stated. Two minor gaps: the 11 window inequalities of Lemma 7.2 (per case), which the report closes by writing them out by hand with their slopes, valid for every q ≥ 24 (the script had tested them only up to q = 10¹², while every Mersenne k ≥ 61 has q > 7·10¹⁶); and the Weil citation, whose bibliography it could not check offline; four
  cosmetic slips. Its own code (`checkB/`): D = 6,152 and 98,670 at k = 13, 17, closed forms and clean-range digits
  against residue arithmetic and big integers 0 mismatches, conic sums at p = 8,191 and 131,071 below 3.11√p, Lemma
  7.2 set descriptions 0 discrepancies at q = 24…60, 97, 160, error budget 1.26915 at k = 57 (minimum over 57…1000).
  Not checked: the Weil bound and its bibliography, k = 19 and 31 (not rerun), Lemma 7.3 on exact 3-D transforms,
  the other 63 members. Against the first check: no disagreement.
- **Third reading** (2026-12-15, `C6M/CHECK-C.md`; the referee's returned text, recorded by the director; no comparison with
  the earlier reports): proved as stated; one slip (the decimal 0.22233 of π/(4(6 − π²/4)), corrected in `PROOF.md`).
  Label: checked three times.

- **Re-verification** (2026-12-15, `REVERIFY/2026-12-15-conj6-witnesses.md`): the roots at k = 13, 17, 19 rebuilt from the formula by separate code; D =
  6,152, 98,670, 394,647 reproduced exactly, by two code paths.


## BX.5 Conjecture 2: the method of the worst-case Subset Sum algorithm in O(2^0.49n) does not transfer to the search's join (2026-12-14 12:30–12:54 UTC; ivory and eventeo; `ADVISOR/2026-12-14-conj2alias.md`)

- **What the method needs** (read from the 2026 preprint): the solutions are the fibre over a known target of a
  homomorphism from a product domain, so each frequency of the modular checksum is a product over input coordinates
  (computable without lists), large frequencies are a near-neighbour relation between two lists, aliases are
  failures of an integer equation (R1–R5 in the log).
- **Our join:** the only exact known-target identity is over the output (digit counts all odd ⇔ nice; 2^b
  frequencies, no aliases); its per-frequency object has no product form over the digits of n (carries).
- **Kill test** (exact ranks mod 2³¹ − 1, `k1_gen.py`, `k1_rank.c`): the per-frequency parity character is **full rank
  across the split in 13 of 13 (base, split) pairs, bases 12–25** (b = 25, s = 3: 411 of 411, 90 % of the energy in
  357), as flat as an i.i.d. matrix; one-digit tests have rank exactly b^(p+1−s)/gcd(e, b) until full; the Subset Sum
  shape on the same index sets has rank P′ as it must.
- **The outside answer's two statements as tested here** (one turn, $0.581): (1) a planted-cube-collision lemma
  giving that every histogram checksum into an abelian group factors through the digit sum mod b − 1 or has separation
  rank b^Ω(L): the identity verified on 200 of 200 cases and the Hankel rank formula on 14 of 14; asymptotic only,
  vacuous at bases 60–200; (2) the rectangle-defect lattice has full rank b − 1 and index 1 (even b) or 2 (odd b):
  verified at 6 bases, 12 graphs. Its loophole (a full-rank kernel can still be cheap per frequency) is correct.
- **The loophole, priced:** even a free per-frequency oracle needs min(2^b, 16·N) evaluations: no gain at b = 64,
  at most ×160 at b = 100; a gain would need an exact near-polylog evaluation of digital functions along cubes (open).
- **Verdict:** dead for conjecture 2; no surviving lead.

## C6C.2 Conjecture 6, constructive form: an explicit root measured above 3/4 when 2ᵏ − 1 is prime (k = 13, 17, 19); no proof; composite 2ᵏ − 1 unchanged (2026-12-14 12:30–12:48 UTC; ivory and eventeo; `ADVISOR/2026-12-14-c6c.md`)

- **Consultation:** an outside model, three turns, $1.998 (`ADVISOR/2026-12-14-c6c.md`, prompt, answers
  `.astra63-{1,2,3}.txt`; tests `ADVISOR/2026-12-14-c6c-tests/` t0–t7). Every number below is an exact big-integer
  count from the log's test tables, not from the answers.
- **Measured (prime 2ᵏ − 1):** a variant of the aligned-parabola family of C6C.1 that places the square's two
  intervals where the cube's carry collisions are densest, so that those collisions fall on values the square
  already covers (explicit rule, no search; 64 members, parameters dh, dd ∈ 2…9; `t1_positive.py`): mean D/b
  0.75121 at k = 13 (49/64 ≥ 0.75, min 0.74878, max 0.75488), 0.75281 at k = 17 (min 0.75166, 64/64), 0.75288 at
  k = 19 (min 0.75250, 64/64); predicted limit 847/1125 = 0.75289; covariance of square and cube sets −0.00791,
  −0.00837, −0.00843 as predicted (−0.00796). Every member's root lies in I_b; two digit routines agree (k = 13, 17).
  `t7_lemmas.py`: the gap-digit formula held on 1,606 / 26,182 / 104,825 positions per gap at k = 13 / 17 / 19 with 0
  mismatches, and the three cube strings had 0 repeats before carries (4,818 / 78,546 / 314,475 values). The same
  formula at other k: 0.620 (k = 5), 0.671 (7), 0.655 (9), 0.649 (11), 0.568 (15).
- **No proof:** "for every large k with 2ᵏ − 1 prime" is a lead (the conic equidistribution step is the delicate
  one; the advisor's k₀ about 80 with loose constants), being written up for an independent check (since proved for one member, the default root, every k ≥ 13: C6M.1). Even proved, it
  would not settle the conjecture (every k is required; whether infinitely many such k exist is not known).
- **Composite 2ᵏ − 1:** the outside model's involution-staircase family (n = H·b^E + a·R_E + t, a² ≡ 1 mod 2ᵏ − 1,
  its code; `t5_involution.py`, 22 (k, d, a) × 64) fails: pre-carry injectivity 0.85–0.96 (random-map value 0.906),
  best D/b 0.695, 0.690, 0.690, 0.680, 0.677 at k = 9, 10, 11, 14, 15. Its barrier statements (roots of simple
  coefficient structure capped at 0.6·b; three separated runs at 0.7·b; along an explicit infinite sequence of k)
  are leads whose key lemmas were tested numerically here (Lemma 3: 1,924 exact cases; Frobenius lemma: about 3,000
  random cases, 0 violations), not proofs checked here.
- **Correction to C6C.1:** the aligned-parabola family's expected value stays below 3/4 (its hits above are
  fluctuations), but the re-placed variant is measured above 3/4 at every prime case tested. The constructive form
  remains open for every k.

## C12.12 Conjecture 12, bases b = 9M + 1 (M prime): a reduction (Proposition A, Theorem W, Theorem 4), written and checked once, and Corollary 5 computed for 10⁶ ≤ M ≤ 1,777,777; the goal (every prime M ≥ M₀) was not reached (2026-12-14 07:23–10:08 UTC; ivory and eventeo; `PUSH24/XII9/`)

- **Goal set:** a complete theorem for every base 9M + 1 with M prime ≥ M₀. **Not reached.**
- **Proposition A** (classification at α = 0.0885 for m = 9M, M ≥ 10⁶): a digit x with M ∤ x and an end ≥ E =
  ⌈0.0885·m⌉ lies in one of 17 classes (q⁰; ±t) (3 | x) or 78 classes (q⁰; ±τ) (3 ∤ x); the lists (`tables.py` →
  `tables.out`, Computation T) are part of the statement.
- **Theorem W** (walls with step G·q, G ≥ 3 odd, q odd, M ≥ 100·G·q·|τ|): runs of pairwise distinct cube digits have
  at most M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) elements, i.e. m/18 + O(√m) for G = 9; sharp: digit m − 3 at
  b = 1,000,072 has J = 55,558.
- **Theorem 4** (reduction): for M ≥ 10⁶ a nice two-run number in base 9M + 1 contains a digit of the residual set
  ℛ(m) — five classes with 3 | x, (2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1), and 27 with 3 ∤ x — whose own end
  (on its side) is ≥ ⌈0.0885·m⌉. Rests on Proposition A, XII8 Theorem 3 for class pairs, XII5/XII7 lemmas.
- **Corollary 5** (computed: Computation R, probe sieve of XII6 `bridge.c`, `rd/`): the 55,010 bases with
  10⁶ ≤ M ≤ 1,777,777 (9,000,028 ≤ b ≤ 15,999,940): 10,007,724 residual digits, every end below ⌈0.0885·m⌉, so no
  nice two-run number there (given the cited inputs).
- **Kill test** (measured; rule fixed in `SKETCH.md`): 9,357 bases 9M + 1 with all digits (every base with
  10⁵ < b ≤ 10⁶ and 158 bases up to 1.58·10⁷): largest end of a digit outside 𝒦₉ 0.0645·m (class (2; ±3)).
- **Check** (`CHECK.md`, an independent Opus agent, 08:39–10:08 UTC, code `check2/`): **no ERROR**, no GAP that
  affects a statement. Computation T reproduced by independent code (17 + 78 classes at 10⁶; 14 + 22 at 10⁸).
  Computation R: author's run complete (55,010 S lines = exactly the primes 1,000,003…1,777,771; cut, und = 0,
  long = 0 in each); 500 bases re-done by own code: residual sets equal (count and checksum, 500/500, 91,554 digits),
  exact ends all below E (largest 0.06196·m). Lemmas 2–6 stress-tested (629, 1,411, 199,955 cases, 0 violations).
  Counterexample search: 300 bases, 1,826,094 near-class and 6,000,000 random digits, none outside the lists with an
  end ≥ E; Theorem W on 16 configurations (7,772 digits), largest ratio to the bound 0.99783, no violation. **Two
  SLIPs**, both corrected in `PROOF.md` (checked version `PROOF-v1.md`): the remark after Theorem W read literally
  includes (5; ±1), (7; ±1) (which cannot occur for m = 9M); "nearest fraction" in the words for a class. Not
  checked: the cited inputs; the probe sieve beyond the 500 bases; Proposition A on all digits of any base; §§8–10.
- **Exact consequence:** conjecture 12 holds, given the cited inputs, for the 55,010 bases b = 9M + 1 with M prime and 10⁶ ≤ M ≤ 1,777,777 (9,000,028 ≤ b ≤ 15,999,940), and, by the computation to 10⁶, for the bases 9M + 1 ≤ 10⁶ (M ≤ 111,111); the 67,954 bases with 111,119 ≤ M ≤ 999,983 are not run. Theorem 4 alone closes no base, nothing is closed for M > 1,777,777, and the residual classes are open.
- **What the residual classes need** (author's estimates, `PROOF.md` §8, not proofs): 3 | x: exact counting
  (XII7 Lemma R), thresholds M ≳ 10⁵–4·10⁵; 3 ∤ x: |V(jM)| ≤ 0.3 for 9 ∤ j ("Lemma V", not written), closable by the
  certificate for M ≳ 10⁸; between, the probe sieve (a 128-bit version would reach M ≤ 4.7·10⁸). For 3M, 8M and
  smooth m (§9): a judgement, not a proof, that nothing closes without a sharp end law.
- **Verdict.** Written proof, checked once; Corollary 5 computed. Conjecture 12 is not settled.
- **Second independent check (2026-12-14, `PUSH24/XII9/CHECK-B.md`, 16:57–17:20 UTC; written before the first report
  was read):** no error, no gap; Proposition A, Theorem W, Theorem 4 and Corollary 5 as stated; three slips (the
  parenthetical after Theorem W; the integer P of the wall representation is 9(a + q⁰c)/3^i; the class gloss). Its
  own code (`checkB/`): Computation T re-implemented, same 17 + 78 classes; an exact scan of every residue of the
  certificate at three bases, 0 unlisted residues reaching ½ (nearest excluded pair (5; 86), 2.2·10⁻⁴ below the
  threshold); Theorem W at the edge of its hypothesis on 175 digits (largest run/bound 0.9855); exact ends on six
  bases, no digit outside 𝒦₉ with an end ≥ E. Not checked: the cited inputs, the probe sieve and Computation R
  beyond five bases, the kill test, §§8–10. Against the first check: no disagreement.
- **Third reading** (2026-12-15, `PUSH24/XII9/CHECK-C.md`; recorded by the director): Theorem W, Proposition A,
  Theorem 4 and Corollary 5 hold as stated; no gap, no slip; Computation T recomputed. Label: checked three times.


## C12.11 Conjecture 12 for b − 1 prime and b ≥ 2²⁴ proved in Lean 4 and audited (`F12.conj12_prime`); Theorem P's exact computation extended to 2²⁴ − 2 (2026-12-14 06:56–09:40 UTC; ivory and eventeo; `F12/`, `PUSH24/XII7/`)

**Part 1: Lean.**

```lean
theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

- **What it is** (`F12/conj12p/AUDIT.md`, comparison (i)): exactly `Niceness.conj12` restricted to bases b ≥ 2²⁴
  with b − 1 prime; a corollary in the literal shape of `conj12` with the two extra hypotheses
  (`audit_conj12_large_prime`) compiles. Axioms `propext`, `Classical.choice`, `Quot.sound`; the statement mentions
  only Lean core, Mathlib (`Nat.Prime`, `Nat.digits`) and his `Niceness.Nice`. Package `conj12p`, library `F12`, ten
  modules (Defs, Digits, Forms, Bridge, Trig, Split, Expsum, Cert, Endgame, Main), 3,147 lines (mirror), 89
  statements.
- **Method:** the two-run number is reduced to its two ends by digit formulas proved in Lean (no C12 input); the
  certificate uses an explicit cosine polynomial (`Psi`, closed form by telescoping) as minorant instead of Poisson
  summation; the Fejér-weighted incomplete quadratic sums are bounded by Cauchy–Schwarz and one orthogonality
  relation, with no complete Gauss sum (`F12/BLUEPRINT-F12.md` §6, departures D-1 to D-10).
- **How it was made** (PLAN State lines): line opened 06:56 UTC; design `BLUEPRINT-F12.md` done 08:28 (no kill
  criterion met; `blueprint_check.py`: 29 groups, 0 failures), accepted 08:37; skeleton (89 statements, 82 with
  `sorry`) 08:37; six legs (BRIDGE, CERT, EXPSUM, TRIG, DIGITS, ENDGAME) handed in 08:53–09:23, 14–30 minutes each;
  all in 09:25 (integration `ab57825`); audit 09:24–09:40. No statement of the design changed, no hypothesis added.
- **Audit** (an independent Opus agent; evidence `F12/conj12p/audit/`): **passes.** Mirror = `ab57825` byte for
  byte (15 files, sha256 in `F12/conj12p/audit/mirror-sha256.txt`); rebuilt on a separate checkout, every module exit 0, no
  `sorry`; pinned dependencies verified (conjectures repository at `7eb2feab…`, clean; `Basic.lean`,
  `Statements.lean` byte-identical to the reference copies); forbidden-token hits all harmless (one `by decide` on
  a closed fact, `autoImplicit = false`, three `noncomputable def`s); 835 constants, none outside `F12.`; no package
  definition enters the statement. Nothing vacuous: hypotheses satisfiable at b = 16,777,260 by an n that passes
  the length and digit-sum conditions. Comparisons: (i) conj12 restricted, as above; (ii) the literal reading;
  (iii) against Theorem P **weaker** by design (threshold 2²⁴ against 14,287,922; the ends statement "J, K < m/10"
  is not stated in Lean; the consequence is equivalent on the common range). Not checked: the written proofs, the
  range 6,880,923 ≤ m < 2²⁴ − 1 outside Lean, the claim that a ≠ c is unused, whether nice numbers exist at all in
  bases ≥ 2²⁴.
- **Limits:** not his `conj12` (that is for every base); Lean threshold 2²⁴, above the written 14,287,922 by design;
  "both ends shorter than m/10" is not a Lean statement; the written proofs' other parts are not in Lean.

**Part 2: the exact computation of `PUSH24/XII7` §4 extended to 2²⁴ − 2** (`PUSH24/XII7/NOTES.md`, last section;
08:39–08:48 UTC on eventeo): `gap.py` on the 150,299 primes 14,287,922 ≤ m ≤ 2²⁴ − 2 (two halves, 323 s and 337 s):
3,909,158 digits (x³ ≡ τ, 1 ≤ |τ| ≤ 12, x ∉ {1, m − 1}), a collision in both ends for each, none undecided
(`gap_14287922_16777214.out`). Verified by separate code (`ext24/`): own sieve (150,299 primes, first 14,287,961,
last 16,777,213), per-block prime and digit counts exact; `ends.c` (direct division) agrees with the probe on all
6,682 digits of the primes 1,000–3,000 and finds a collision in both ends for 200 random (m, x) of the new range,
each re-checked by closed forms, 0 failures. So Theorem P's finite part covers every prime 6,880,923 ≤ m ≤
16,777,214; the digits 1 and m − 1 there rest on the written Lemma X.

**State for prime m = b − 1:** b ≥ 2²⁴: Lean, audited. 6,880,923 ≤ m ≤ 2²⁴ − 2: written proof checked once, with an
exact computation. m ≤ 1,000,000: exact computation (every base). **Still not covered: the primes 1,000,000 < m <
6,880,923** (a computation, planned). "Every base with b − 1 prime" is not yet claimed.

## C12.10 Conjecture 12: Theorem 3, the middle theorem for m = G·M (G ∈ {3, 8, 9}, M prime), written and checked once (twice since 2026-12-14 17:29 UTC); it closes no base above 10⁶ (2026-12-14 05:44–07:20 UTC; ivory and eventeo; `PUSH24/XII8/`)

- **Statement** (`PROOF.md`, wording of `CHECK.md`): m = b − 1 = G·M, M prime (M > 3), n = [a]^u [c]^v, u + v = L,
  w = min(u, v), a ≠ c in 𝒦_G(m): G = 3: gcd(x², m) = 3, x³ ≡ ±9 (mod 3m); G = 8: gcd(x², m) = 4, x³ ≡ ±8 or ±24
  (mod 4m); G = 9: gcd(x², m) = 9, 2x³ ≡ ±27 (mod 9m). Not nice (a square digit of the longer end repeats or meets a
  digit of a designated middle cube segment) when (a) a + c ≠ m, w ≥ 7m/100, M > 343,543 / 48,313 / 38,183
  (G = 3 / 8 / 9); (b) a + c = m and G = 3, w ≥ 7m/100, m ≥ 1,101,000; G = 8, τ(a) = ±24, w ≥ 7m/100, m ≥ 447,000;
  G = 9, w ≥ 0.0885·m, m ≥ 949,000. (G = 4 is proved the same way and is redundant.) Not covered: G = 8, a + c = m,
  τ = ±8 (F–F, Theorem M2).
- **Method:** XII7's certificate moved to the middle of the word: middle cube segments are quadratic phases
  (Lemmas 1–3) whose resonant frequencies jM give exact Fejér kernels |U(jM)| = D_T(jX/(Gm)), the rest Gauss sums
  modulo M with d = G (Corollary 4′); generic pairs by Lemma A above 121,024 / 5,903,326 / 725,355 and a resonance
  table (`restab.c`) over every prime below; a + c = m by a rigorous grid supremum (`thresh.py`, Lemma 8).
- **Finding:** the g = 4 end-passing pairs with m/4 prime (20,686 of 24,235 in C12.9) have both digits even and
  v₂(m) = 2, so XII2 Lemma 5 (2-adic) already excludes them; the live g = 4 bases are m = 8M.
- **Finite range:** the unmodified XII6 `bridge` on every b = 3M + 1 with 10⁶ ≤ 3M < 1,101,000 (2,638 bases):
  12 end-passing pairs, 3 words through the congruence, none nice (`gapG3.*.out`, not published: raw per-base output;
  regenerated by `gap_run.sh` from the base lists `gapG3.*.txt`).
- **Exact consequence:** for every prime M > 3, no nice two-run word has both digits in the class when m = 9M (any split); for m = 3M and m = 8M a nice word with both digits in the class needs one run longer than L − 7m/100 (about 0.13·m), or, for 8M, is a pair a + c = m with τ = ±8, which Theorem M2 closes. It closes no base above 10⁶: words with a digit outside the classes (including mixed pairs), unbalanced splits for G = 3 and 8, and every other cofactor remain.
- **Check** (`CHECK.md`, an independent Opus agent, 06:49–07:19 UTC, code `check2/`): **no ERROR**. Resonance table
  recomputed in full by own code: 659,884 primes, 24,061,808 pairs, identical. Grid supremum by a sharper rigorous
  bound: 0.4994 / 0.4932 / 0.4995 (all < ½). Class completeness by brute force on 3,039 primes. 337 of the 2,638
  gap bases re-run: byte-identical. Direct test on 1,300 fresh bases, 7,980 words in scope: Φ < ½ and a collision
  in each. Two GAPs: Lemma 8's "nonincreasing in m₀" unproved (unused; removed from `PROOF.md` at 07:20 UTC,
  checked version kept as `PROOF-v1.md`); the external inputs (marked correctly in the text). Four SLIPs, none
  affecting the statement. Not re-proved: XII5 Lemmas 3–5 and 7, the run to 10⁶, Theorem M2.
- **Verdict.** Written proof, checked once. It closes the balanced class pairs (all class pairs for G = 9) and no
  base above 10⁶. Conjecture 12 is not settled.
- **Second independent check (2026-12-14, `PUSH24/XII8/CHECK-B.md`, 16:57–17:29 UTC; written before the first report
  was read):** no error; the same theorem as the first check. One harmless gap: the resonance table and the grid
  bound are computed in double precision without certified error bounds (smallest margins about 10⁻⁶ and 3·10⁻⁵,
  against rounding of about 10⁻¹⁵); slips S1–S5 (wording and hypotheses left implicit). Its own tests (`checkB/`):
  exact digit routines against big integers (18,425 digits, 0 mismatches), the resonance table recomputed on 52
  primes (largest deviation 4.8·10⁻¹⁴), the grid bound re-implemented (0.49957, 0.49562, 0.49970 < ½), and the
  conclusion on fresh bases: about 175,700 (word, split) instances, including every admissible split at three edge
  primes, each with a witness confirmed by an exact digit routine and Φ < ½. Not checked: Theorem M2, the exact
  runs, three bases cut by a time limit, the table over its full range. Against the first check: no disagreement of
  substance.
- **Third reading** (2026-12-15, `PUSH24/XII8/CHECK-C.md`): proved as stated, no new gap; one new slip (Lemma 7 needs
  M > 5; harmless, noted at the top of `PROOF.md`). It also finds that **Theorem 2 holds for any cofactor G ≥ 1 and
  does not need M ∤ G**, correcting both earlier reports (ℓ = m/gcd(h, m) has M | ℓ for any v_M(m) ≥ 1; d = G whenever
  G | X and M ∤ X). Label: checked three times.


## C6C.1 Conjecture 6, constructive form at b = 2ᵏ: aligned parabolas reach 3/4 only for Mersenne-prime 2ᵏ − 1, and only as fluctuations; fails by the fixed rule (2026-12-13 16:15–17:19 and 2026-12-14 05:47–06:45 UTC; ivory and eventeo; `VIC2/`)

- **Question and rule** (`SKETCH.md`, fixed in advance): a family with a stated polynomial rule giving ≥ 0.75·b
  distinct digit values of n², n³ (n ∈ I_b) at every k in 9…14 with 4 ∤ k "works"; no family above 0.70·b at
  k = 10–12 with a flat or falling trend "fails"; anything else "open". All counts exact (big integers).
- **Families** (`NOTES.md` §1–6): G0 hill-climb, G2 constant runs, G3 small cube coefficient, and the "parab"
  family (G4–G9): for prime p = 2ᵏ − 1, n = H·b^E + (b^E − 1)/p + t, E = L − 2, t (mod p²) solved so the three cube
  gap strings (parabolas) share one vertex value; square digits form two intervals, cube strings separated by
  residues against non-residues (p ≡ 7 mod 8).
- **Best D/b per k** (§7): k = 5 0.7500, 7 0.7344, 9 0.7188, 10 0.7061, 11 0.6943, 12 none (I_b empty), **13
  0.7542**, 14 0.6796, **17 0.7517**, 19 0.7439 (245 candidates). Parab screen means 0.650–0.655 (sd 0.06); square-ok
  means 0.734–0.737.
- **Why it does not extend** (measured, with a heuristic): cube digits lose λ ≈ 0.039–0.06 (typical 0.048) to
  carry collisions (conic points X²/2 + Y² = ±1, X² − X′² = ±2), so D/b ≈ 0.742–0.746 in mean; 3/4 in mean needs
  λ ≤ 0.028, and carry-aware placement (round 4) does not lower λ below ≈ 0.04. Winners sit 0.008–0.012·b below the
  independent S∩C count, inside the O(√p·log p) Weil/Weyl error. Composite p (k = 9, 10, 11, 14): squaring is
  2^ω-to-one and the residue separation is lost; cube strings lose 10–33 %; transplant 0.626–0.699, below the
  one-run baseline.
- **Verdict** (§8): **fails** (composite k: 0.719, 0.706, 0.694, 0.680, falling; read strictly by its letter the
  rule gives "open" because of one value 0.706 at k = 10, from the December repdigit-type family). Nothing proved;
  `conj6constructive` stays open. A proof for Mersenne k would need a count of the cube carry collisions with
  λ ≤ 0.028, or an S∩C deficit ≈ 0.01·b that the Weil bound excludes asymptotically.

## C12.9 Conjecture 12 verified in every base ≤ 1,000,000: the second program run over 100,001–1,000,000 (2026-12-13 14:45 – 2026-12-14 05:07 UTC; a second machine; `PUSH24/XII6/run1e6/`, `PUSH24/XII6/RUN-1E6.md`)

- **Run** (measured: exact computation): `bridge.c` (XII6, validated in C12.7), every base b ∈ [100,001, 1,000,001)
  with b mod 5 ≠ 1 (720,000 bases; b ≡ 1 mod 5 has no nice number at all), 360 cost-balanced pieces on six processes,
  about 14 hours (`pieces.txt`, `piece.sh`, `driver.sh`); all 360 pieces rc = 0.
- **Verification** (`merge_check.py 100001 1000001`, `PUSH24/XII6/run1e6/MERGE.txt`, exit 0): every piece ends with its `DONE`
  line, one `S` line per base, every FNV-1a checksum recomputes. **Bases 720,000; pass-2 bases 32,380; end-passing
  pairs 24,235; words through the congruence 578 (`words.txt`, all "not"); NICE words: 0; VERIFIED.**
- **Classes of the end-passing pairs** (`PUSH24/XII6/run1e6/pairs_classes.txt`, CLS4 convention; q = 2 classes printed with large τ):
  23,979 pairs with both digits g = 4, τ ∈ {±8, ±16, ±24} (largest cells (−8, −8) 6,900, (8, −8) 3,778, (−8, 8)
  3,629; no τ = ±32); 148 with both digits g = 3, τ = ±9; 108 with both digits g = 9, 2x³ ≡ ±27 (q = 2, singletons and
  pairs in the table). Nothing else.
- **Not published:** the 360 raw per-base files `b_*.out` (91 MB) and `progress.txt`; `RUN-1E6.md` has the commands
  that regenerate them. `pairs.txt` (0.8 MB) is published.
- **Verdict.** Conjecture 12 holds in every base ≤ 1,000,000: to 100,000 by two independent programs (C12.1, C12.7),
  from 100,001 to 1,000,000 by the second program only, run once. For prime b − 1 the uncovered range is now
  1,000,000 < b − 1 < 6,880,923 (Theorem P above it).
- **Addendum** (2026-12-15, C12.27): an independent program ran 5,309 of these bases (every base 100,000–105,999,
  the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, 100 random bases): none nice, in agreement with this run.
  The rest of 100,001–1,000,000 rests on this run alone.
- **Correction** (2026-12-20 03:39 UTC): the run covered every base 100,002 … 1,000,000 with b mod 5 ≠ 1 (720,000 bases); the bases
  b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).

## C12.8 Conjecture 12: Theorem P, no nice two-run root in any base with b − 1 a prime ≥ 6,880,923, written with an exact computation and checked once (twice since 2026-12-15, second check below); the primes 100,001 < b − 1 < 6,880,923 are not covered (2026-12-13 14:47–16:41 UTC; ivory; `PUSH24/XII7/`)

- **Theorem P** (`PROOF.md`; `check.py` exit 0, 46 s): for prime m ≥ 6,880,923 every digit 1 ≤ x ≤ m − 1 has
  J(x), K(x) < m/10, so base m + 1 has no nice two-run number (§3.7 handles the digits 0 and m). Analytic for
  m ≥ B_P = 14,287,922: Theorem 1 (the XII5 certificate with the frequencies in Mℤ summed exactly by Poisson
  summation, m = G·M), Corollary P1 (prime m: D_T(X/m)·|P₁||Q₁| ≥ κ(m, T)), Lemma H (half-sample bound), Lemmas S,
  D, Z (x ≡ ±1), X (digits 1, m − 1: J ≤ 1, K = 7).
- **Computation G2** (`gap.py`, `lib7.probe_fast`; `gap_6880923_14287922.out`): every prime 6,880,923 ≤ m <
  14,287,922 (458,509) and every digit with x³ ≡ τ, 1 ≤ |τ| ≤ 12, x ∉ {1, m − 1} (11,917,354): a square–cube collision
  exhibited inside both windows of length ⌈m/10⌉; none undecided; at most 6,762 cube positions for one digit.
  Lemma G1 (= XII5's Corollary P′ at α = 1/10) leaves |τ| ≤ 10.
- **Measured, not proved** (`SKETCH.md`, `check.out` M; exhaustive to b = 30,001): for m/g prime, long ends occur by
  coset separation modulo g, the end stays below min(1/g, (g − 2q)/|τ|)·m + 0.0144·m for b ≥ 10⁴, and the
  end-passing pairs (b ≥ 3,000) are 1,301 with g = 4, τ ∈ {±8, ±16, ±24, ±32}, 14 with (g; q; τ) = (3; 1; ±9), 3 with
  (9; 2; ±27). The middle of the word (`mid.py`, NOTES §4): a plan with data, not proved. Lemma R proved, not applied.
- **Check** (`CHECK.md`, an independent Opus agent, 16:26–16:41 UTC, code `check2/`): **no ERROR, no substantive
  GAP**; Theorem 1, P1, H, S, V, D, Z, X, Theorem P (analytic and computational part) and §3.7 hold; B_P recomputed at
  50 digits (identical; (C3) binds with margin 1.5·10⁻⁸, fails at B_P − 1); monotonicity on 19,197 grid points, 0
  violations. Computation: exact; complete (own sieve: 458,509 primes; 371 contiguous blocks; 11,917,354 digits
  confirmed by Euler's criterion for every block); independent re-implementation (own digit forms, Cantor–Zassenhaus
  roots) line by line on nine whole blocks and on 2 × (2,000 + 100) primes, 108,882 digits, 0 undecided; XII6's
  `bridge.c` at ten primes in and just above the range: no digit with an end ≥ 3m/40. Slips and remarks, none
  affecting the result: Lemma G1 already holds from 5,507,972; B_P's margin is tiny; the probe's K ≥ 7 convention;
  an unreached fallback in `gap.py`. Not checked: the XII5 inputs and [C12] (checked before), §5 and the g ≥ 2 data,
  Lemma R numerically, cube roots of every prime by its own code.
- **Verdict.** For b − 1 prime: conjecture 12 holds for b − 1 ≥ 6,880,923 (written proof, checked once, with an
  exact computation) and for b ≤ 100,000 (C12); the primes 100,001 < b − 1 < 6,880,923 are not covered, so it is
  not established for every base with b − 1 prime. For b − 1 = g·M (g ≥ 2) the classes are named, the sharp end law
  is measured only; composite b − 1 without a large prime factor: nothing. Conjecture 12 is not settled.
- **Second reading** (2026-12-15, `PUSH24/XII7/CHECK-B.md`; the referee's returned text, recorded by the director):
  Theorem 1, Corollary P1 and Theorem P proved as stated; no gap, no slip. Label: checked twice.


## C12.7 Conjecture 12: a second, compiled program for the computation, validated, and the measured cost of the bridge (2026-12-13 14:07–14:45 UTC; ivory; `PUSH24/XII6/`)

- **Program** (`bridge.c`, one file, `cc -O2`, libc only; `NOTES.md`, `SKETCH.md`): per base, pass 1 sieves every
  digit at cut ⌈L/2⌉ on both ends, discarding a digit only on an exhibited collision (square–cube via the inverse of
  the square progression, or square–square by its period); survivors get exact ends from the definitional
  recurrences (`__int128`); pass 2 re-sieves the other side at L − (largest end) when needed (5–9 % of bases); every
  end-passing pair, every word through the digit-sum congruence and an exact full-digit check of n², n³.
  `merge_check.py` recomputes every checksum.
- **Validation** (`val/`; every comparison byte for byte): closed-form digits vs definitional recurrences, 0
  mismatches in 2.7·10⁷ values (bases to 2²⁵); sieve soundness, 0 false discards (every digit of every base 101–3,000
  at four cuts, and sample bases to 199,999); `E` lines vs XII5's exhaustive enumeration, every base 101–30,001,
  identical (34,811 lines); production run vs brute force (exact ends of every digit), every base 101–4,200 and 9
  sample bases, identical; words vs C12's CAND lines: every base 101–100,000, **all 11,470 words identical, none
  nice**; word check vs Python big integers, 298 random words, 0 mismatches. The two programs share only the
  definitions of J, K and the congruence: **the range to 100,000 now rests on two independent implementations.**
  Addendum (2026-12-15, C12.27): a further independent implementation, validated by brute force on bases 2–116 and
  candidate by candidate on 7–115, agrees with `bridge.c` on 5,309 bases above 10⁵ (none nice; low-end diagnostics
  identical where defined alike).
- **Timing** (development host, AMD EPYC-Rome 2.5 GHz, shared, one thread): per-base cost k·b with k = 2.82, 2.87,
  3.03·10⁻⁷ s at 10⁵, 10⁶, 8·10⁶ (contiguous blocks): **exponent 1.017 per base**, constant work per digit (≈ 1/α
  probes). **Estimate: about 31 core-hours for 10⁵…10⁶, about 2,100 for 10⁵…8·10⁶ (2,040 to B₁ = 7,940,196 from
  10⁶), ±20 %, extrapolated from timed blocks**; an M4-class core is about 3× faster (earlier measurement, not
  re-measured). Optimisations 2.1–2.6× over the first version (`bridge_v1.c`).
- **Verdict.** A second, validated implementation of the C12 search; the bridge to 8·10⁶ is affordable. It proves
  nothing above the bases it has run; for every base it is needed with C12.6 and the closing of every named class.

## C12.6 Conjecture 12: Theorem C, an effective classification of long ends, written and checked once; conjecture 12 is not settled (2026-12-12 19:33 UTC – 2026-12-13 14:49 UTC; ivory; `PUSH24/XII5/`, `ADVISOR/2026-12-12-c12-round3.md`)

- **Consultation** (`ADVISOR/2026-12-12-c12-round3.md`): an outside model, two turns, $1.55: an inverse lemma
  (median split, minorant sinc²(2z)/(1 − 4z²), Gauss expansion) with threshold ≈ 7.95·10⁶ at α = 3/40; its parts
  tested (`ADVISOR/2026-12-12-c12-round3-tests/`); its worked composite example wrong as stated (cutoff 225 fails,
  500 holds). Its conclusion: no version of the method reaches 10⁶ without a saving against √m/T for prime m.
- **Theorem C** (`PUSH24/XII5/PROOF.md`, written; `check.py` exit 0): for α ∈ {1/8, 1/10, 3/40, 1/14, 1/20, 1/30}
  and m ≥ B₁(α) (1,016,260; 2,496,644; **7,940,196**; 9,660,004; 40,450,084; 205,636,324), a digit with J or K ≥ αm
  satisfies q·x³ ≡ τ (mod m), with r | m/d, r < R(α), q < 2e₀r (or 4e₀r), 0 < |τ| ≤ H(α)·e₀·r^{3/4} (doubled for
  even r), d | τ, τ ≢ 0 (mod m); at 3/40 R = 11,174, H = 87.32. **Corollary P** (m/g prime): r = 1, q < 2g,
  |τ| ≤ H·g; prime m: x³ ≡ τ, 0 < |τ| ≤ 87. **Corollary P′**: prime m ≥ 22,026,351: |τ| ≤ 13 (α = 3/40); prime
  m ≥ 6,880,923: |τ| ≤ 10 (α = 1/10). **Corollary E**: for m ≥ 7,940,196 an end-passing pair has both digits in
  𝒞(3/40), or one digit with an end ≥ m/8 in 𝒞(1/8); the longer end's digit is in 𝒞(1/10). **Composite m:** no
  small uniform list (q < 1,206,684, |τ| ≤ 5.13·10⁶ at 3/40); Proposition D is a per-m divisor-cover sieve.
  Changes against the consultation: low position 1 excluded (a carry when b | x²); H by arcsin (87.3, not 138);
  B₁ with a monotonicity proof (+324 at 3/40); composite example corrected.
- **Enumeration** (`enum_101_30001.out`, every digit with an end ≥ ⌈3m/40⌉, every base 101–30,001): 34,811 digits;
  the strict r = 1 form fails last at m = 1,685; no prime m with such an end from 3,000 to 30,000; **ends above m/8
  occur** (0.144m at m = 1,101, 0.131m at 3,678, 0.1257m at 10,072 for x = m − 2), so the roadmap's "every end is at
  most m/8" is false at these sizes.
- **Check** (`PUSH24/XII5/CHECK.md`, an independent Opus agent, 2026-12-13 14:07–14:47 UTC, code `check2/`): **no
  ERROR, no GAP**; Theorem C, Corollaries P, P′, E signed as written for α ∈ {1/8, 1/10, 3/40, 1/14}; **two SLIPs**,
  both for α < 1/14 (d ≤ 27 cited for every α; at 1/20 and 1/30 "τ ≢ 0 (mod m)" was not proved in the even-r case).
  Repaired after the check in `PROOF.md` (v1 kept as `PROOF-v1.md`): d ≤ D(α), τ ≢ 0 from m > 8d², range stated as
  the six tabled α with B₁ > 8D² and G² < B₁ checked (author's test H4; the repair not re-read by the checker).
  Experiments: every constant reproduced (B₁, R, H for all six α; P′ thresholds); 1,835,377 digits vs the digit
  formulas, 0 mismatches; enumeration m = 100…6,000 identical to the author's (30,806 rows); prime m have no end ≥
  3m/40 above m = 1,423 (≈ 5,600× below B₁(3/40)); full bases m = 100,003, 1,016,263, 1,016,284, 7,940,197,
  7,940,204, 7,940,223 and others: no counterexample (x = m − 2 has K = m/8 + 6.5 at 1,016,284 and 7,940,204). Not
  checked: §7's composite example and survey, Proposition D numerically, §8's closure table, Theorem C for composite
  m with r > 1 at α = 1/10, 1/8 (vacuous in every tested base), no base between 10⁵ and 10⁶ except 100,003, none above
  8·10⁶.
- **Verdict.** Above 7,940,196 the long ends are classified; the list is short for m/g prime and not for composite m.
  The classes are named, not closed (only F–F, G3–G3 outside its core and G3–F outside m = 3·2^f are). Conjecture 12
  is not settled; a complete proof is not in sight with the present lemmas.
- **Second reading** (2026-12-15, `PUSH24/XII5/CHECK-B.md`; the referee's returned text, recorded by the director):
  Theorem C and Corollaries P, P′, E proved, with the gaps filled (the P′ monotonicity step needs 2M̄ > 1 + 2/b);
  slips: H(1/14), H(1/20) tabled rounded down (now 93.97, 160.61; no corollary uses them), Lemma 2 cosmetic at
  E = 7, 8. Corrected in `PROOF.md` with a dated note. Label: checked twice.


## C12.5 Conjecture 12, round four: Theorem MixGF (mixed pairs G3–F) checked once, and a roadmap; conjecture 12 is not settled (2026-12-12 19:04–19:25 UTC; ivory; `PUSH24/XII2/PROOF4.md`, `ROADMAP4.md`)

- **Theorem MixGF** (`PUSH24/XII2/PROOF4.md`, `check4.py` exit 0): with 12 | m and 9 ∤ m, a nice two-run word with one
  digit in G3(m) and the other in F(m), in either order, needs m = 3·2^f (above 100,001: b = 196,609, 393,217,
  786,433, …). Rests on Lemma F3 (walls of F digits when 3 | m), G3W, T3, Q3 and the C12 computation.
- **Roadmap** (`PUSH24/XII2/ROADMAP4.md`): a complete proof on this route needs the reduction (proved), the computation
  to 10⁵ (done), a classification of long ends into an explicit finite list of slow classes beyond an explicit base
  (open; the list is only observed complete; the C12 candidates at b = 14,644 and 99,532 are pairs with
  gcd(x², m) = 9 and 2x³ ≡ −27, a class not listed before; the wall lemmas cannot give the classification), each
  family closed, and a bridging computation (cost about b^2.5: about 850 core-hours to 10⁶).
- **Check** (`PUSH24/XII2/CHECK4.md`, an independent agent, 19:12–19:25 UTC, code `check4b/`): Theorem MixGF **sound
  given the C12 computation; no ERROR, no GAP; one SLIP** in a helper script (`lib4.py` cites Lemma W rows for t = ±2
  F digits, not proved there; the census with Lemma F3 alone closes the same bases). Census re-run on all 50,000
  bases 100,001 < b ≤ 10⁶ with 12 | m, 9 ∤ m: 49,997 closed, 3 open (196,609, 393,217, 786,433), with no end-passing
  mixed pair there (largest end 0.0998m, 0.107m, 0.028m against L = 0.2m). The roadmap's three claims confirmed:
  (i) the q = 2, g = 9 class at 14,644 and 99,532 (the only end-passing pairs above 10⁴ in eight sampled bases, both
  outside the named families; pairs searched among the 300 digits with the largest J per base); (ii) the wall method
  as it stands cannot give the classification (an assessment of the tools, not an impossibility theorem); (iii) the
  cost scaling b^1.5 per base, b^2.5 in all. Not checked: G3W(c) and T3 by experiment; mixed pairs above 1,253 by
  actual words except at the three open bases; pairs outside the 300 largest-J digits.
- **Verdict.** One mixed pair closed outside m = 3·2^f. Not in Lean. Conjecture 12 is not settled; a complete proof is
  not in sight with the present lemmas.
- **Second reading** (2026-12-15, `PUSH24/XII2/READING-B-M4.md`; the referee's returned text, recorded by the director;
  no comparison with `CHECK4.md`): MixGF proved as stated, no gap; one slip (the step w ≤ 6.001/H needs M₃ ≥ 2,000;
  corrected in `PROOF4.md`, nothing downstream changes). Label: checked twice.


## C5.4 Conjecture 5 proved in Lean 4 against the conjectures' own statement and audited: `Conj5.conj5_holds : Niceness.conj5`, b₀ = 4096 (2026-12-12 12:47–17:45 UTC; eventeo; `F5/`)

- **What** (in the audit's words, `F5/conj5/AUDIT.md`). `theorem Conj5.conj5_holds : Niceness.conj5`, the statement
  imported unchanged from the pinned dependency `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (byte-identical to an
  independent clone of the upstream repository), on `propext`, `Classical.choice`, `Quot.sound` only. In plain
  mathematics: for every b ≥ 4096 there is K(b) such that for every k ≥ K(b) with `KFeasible b k` some n has every digit
  0, …, b − 1 exactly k times in the base-b digits of n² and n³ together (no leading zeros, concatenated). No hypothesis
  on the primality of b − 1 or the parity of b. K(b) = `KK b` is an explicit definition containing `Classical.epsilon`
  choices: definite, not computable. `conj5_holds = ⟨4096, theoremA⟩`. Package `conj5` (library `Conj5`, 15 modules,
  14,938 lines, on `knice`).
- **b₀.** 4096 in Lean (the interior condition IC(b) is proved in Lean only for b ≥ 4096, by a crude chain), 216 in the
  written proof of C5.3. The range 216–4095, Theorem B and Theorem C below 4096 are in writing only.
- **Design** `F5/BLUEPRINT-F5.md` (one designer, 12:47–13:46 UTC; `blueprintF5_check.py` 66 checks, 246,808
  instances, 0 failures; every statement compiles in a scratch package): nothing in the written proof found false;
  departures: zero-coefficient sites in the count formula, the switch lemma as a local criterion by summation by
  parts, the root as a multivariate polynomial, IC from b ≥ 4096. Skeleton S0 13:53 UTC (14 modules, 93 `sorry`).
- **Legs** (13, on eventeo, 14:12–17:30 UTC): ARITH (14:12), COSETS (14:20), HIGH (14:23), DESIGN (14:24), SITES
  (14:29), STRINGS (14:51), MACRO (15:05, 6 of 7; `upF_lift` false as restated), FIX1 (15:15, erratum E1 applied),
  SWITCH (15:31, new module `SwitchAux`), COMPARE and SOLVE+MAIN (15:47), FORMAL (16:21), EXPAND (16:51, erratum E2),
  AFFINE (17:30: no `sorry` left; integration head `e9cebd4`).
- **Errata** (`F5/ERRATA.md`): three statements of the design false as restated and repaired: E1 `upF_lift` (an
  unbounded lift with a truncated natural difference; now with the hypothesis `hL`); E2 `siteList_ok` and
  `topSite_mem` (the separation allowed equal sums of distinct offset multisets, and A_top = 0; `RootOk` now carries the
  chamber, `topSite_mem` assumes 1 ≤ A_top). In each case the written proof states the correct condition; the errors
  were in the formal restatement only.
- **Audit** (a fresh Opus agent, build 17:31–17:40, report 17:45 UTC; evidence `F5/conj5/audit/`): the theorem's type is
  literally `Niceness.conj5` through the upstream definitions; the dependency byte-identical to an independent clone;
  mirror = integration head by sha256; build exit 0, 18,342 jobs, 0 `sorry`; `Check.lean` 79 lines, standard axioms;
  an own axiom walk over all 4,204 package constants reaches exactly the three standard axioms; no forbidden construct
  (three `irreducible_def`, compiler auxiliaries: harmless); not vacuous (`KFeasible b (10j)` for every b ≥ 4096, hence
  k-nice numbers for arbitrarily large k; `¬ KFeasible 4096 1`); the errata's repairs checked in the package. **No ERROR,
  no GAP.** Not checked: the kernel, toolchain and Mathlib (trusted); whether the upstream Lean statement is the
  intended mathematics; the written proof and the blueprint.
- **Verdict.** Conjecture 5 is proved in Lean against the conjectures' own statement, with b₀ = 4096. No explicit
  k-nice number.

## C5.3 Conjecture 5 proved in writing by an explicit construction (`conj5` with b₀ = 216); three independent AI referee reports, no error; not formalised; not read by a human; no explicit k-nice number (2026-12-12 05:22–10:47 UTC; ivory; `PUSH24/V2/`, `ADVISOR/2026-12-12-conj5min.md`)

- **Label:** proved in writing; three independent AI referee reports, no error; not formalised; not read by a human;
  no explicit k-nice number is produced (the threshold K(b) is finite but astronomically large and not evaluated).
- **Consultation** (an outside model, two turns, 05:22–06:08 UTC, $1.76 printed plus one aborted call of unknown
  cost, at most about $0.75; tests `ADVISOR/2026-12-12-conj5min-tests/`). Asked for the minor-arc estimate (MIN) of
  C5.1, it proposed instead an explicit sparse rational root with prescribed square digits in periodic gaps, an
  exactly affine count map, and switches that correct the rounding (turn 1: prime b − 1; turn 2: every large base by
  lifted coefficients, an isolation certificate, a recipe for b = 32 with m = 6·10¹⁶ and more than 10²⁸ switches).
  Tested exactly: the orbit identity, the lattice of index b − 1, affineness in an offset, the column digits in
  interior columns, single switches at adequate separation, the lifted-column lemma on real roots in bases 10 and 7
  (120/120). Corrected: the interior condition holds for prime b − 1 ≥ 19, not only ≥ 101. On (MIN) itself: no
  estimate.
- **Kill test, Reduction B** (06:21–07:41 UTC, plan written before any run): the exact limiting count map at b = 32
  (prime branch) has full rank 31 for m ≥ 480 (rank drops at m = 60, 240 from coarse state strings); the affine
  solution approaches the nominal offsets like c/m (c ≈ 1,000–2,300) and enters the global valid region at
  m ≈ 5·10⁵; composite branch b = 26 full rank at m = 480–1,920; validated against real roots in base 8. **No kill
  criterion met.**
- **Proof** (`PUSH24/V2/PROOF.md`, one prover, 07:43–09:06 UTC; `check.py` 13/13 exact tests, never used as steps):
  Theorem C (every b ≥ 20 with the interior condition IC(b): there is K(b) such that every feasible k ≥ K(b) has a
  k-nice number), Proposition IC (b ≥ 216 by hand; b − 1 prime ≥ 19), Theorem A (`conj5` with b₀ = 216), Theorem B
  (b − 1 prime ≥ 19). IC fails exactly for b ∈ {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58,
  64, 70} in [20, 400] (exact computation, not part of the proof), so b ≥ 71 is covered computer-assisted. Feasibility
  enters only through Theorem F (a), (b) of C5.1, proved in Lean (C5.2). Nine stated departures from the model's text.
- **Referee A** (`PUSH24/V2/CHECK-A.md`, 09:07–10:10 UTC, code `checkA/`): cold line-by-line reading, every lemma
  re-derived; **sound, no error**; two small gaps closed in two lines (positivity of n; consecutive sites in Lemma
  6.6); six slips. Would sign `conj5` with b₀ = 216 as the Lean file states it (quantifier order, every base ≥ 216,
  every feasible k, the unpadded word, n ∈ ℕ). Experiments: the count formula on 2,188 site expansions (262,026
  positions); structured roots on real integers in nine bases (up to 830,478 digits); one and two switches on real
  integers (a word of 91.8 million digits); IC exact for 20 ≤ b ≤ 400 (smallest margin 1.040 at b = 76 on
  [71, 400]). Not checked: Lemmas 7.4–7.6 and §9 at their real scale (reading only), IC for b > 400 by experiment,
  more than four switches, real integers with more than three offsets.
- **Referee B** (`PUSH24/V2/CHECK-B.md`, 09:07–10:29 UTC, code `checkB/`): built the construction stage by stage in
  eight bases; **no error, no gap in any stage it could build**. Real integers: count formula, roots (cubes up to
  4.3·10⁷ digits), bulk digits (3,579 square gaps, 13,851 cube gaps), affineness, chamber walls, one switch (cube
  1.06·10⁸ digits), lengths and residue; count formula only: one to four switches with Definition 6.1 literally;
  modelled only: Lemmas 7.4–7.6 at scale (at small m the solution is far outside the region, as the proof says).
  **No k-nice number can be produced by this method at any computable size** (base 6: about 3.6·10⁵ switches,
  log₁₀ T > 1.3·10⁶). Not checked: §§7–9 at real scale, Definition 6.1 on real integers, b = 20 for switches.
- **Referee C** (`PUSH24/V2/CHECK-C.md`, 10:28–10:47 UTC, code `checkC/`): §7 and §9 re-derived and evaluated in
  exact arithmetic at the proof's real m for b = 20, 24, 26, 30, 39, 49, 76, 216: non-singular; |t* − t⁰|∞/ρ between
  8.0·10⁻⁵ and 7.3·10⁻³ for b ≤ 76 and ≤ 0.0625 at b = 216 (needed < 1/2); ‖F − F^id‖₁ within the bound; the lift
  selection for composite b − 1 correct as written (mechanism exact, statistics by Monte Carlo, not instantiated at
  m ≈ 10⁴⁸⁺). **No error, no gap; two harmless slips** (§9 imposes the composite threshold for prime b − 1 too; §10's
  size estimate too small by a factor of order 10³·p², unused). Not checked: the boundary columns at real m (bounded
  as unknowns), the lift choice at scale, b = 216 by exact inversion, everything outside §7/§9.
- The repairs are applied to the text (the first version is kept as `PUSH24/V2/PROOF-v1.md`).
- **Verdict.** Conjecture 5 as stated (b₀ = 216) holds by a written proof that three independent AI referees found
  free of error. Not formalised; not read by a human; no explicit k-nice number. Open: bases below 20 and the 19
  failing bases ≤ 70; a Lean formalisation; an explicit witness; `MinorArcBound` in itself.

## C12.4 Conjecture 12, round three: Theorem M3 for the family G3 (g = 3, τ = ±9) and the g = 4 digits outside F(m), proved in writing and checked once; conjecture 12 is not settled (2026-12-12 08:15–09:06 UTC; ivory; `PUSH24/XII2/PROOF3.md`)

- **What** (`PUSH24/XII2/PROOF3.md` §1–§3; `check3.py` exit 0). Reflection walls for any τ (Lemmas P_τ, S_τ, E′_τ,
  W_τ); for G3(m) = {x = 3r : 0 < r < M, 3r³ ≡ ±1 (mod M)}, 3 ∥ m, M = m/3: the wall table G3W, run bounds W3,
  transverse walls T3, square factors Q3, and **Theorem M3**: a nice two-run word with both digits in G3 needs
  b > 100,001 and M ∈ 𝓔₃, the explicit set of M ≥ 33,334 where none of W3, T3, Q3 applies (in [33,334, 400,000):
  the 46,347 values P and 2P with P prime, and 102 others). For G4′ (gcd(x², m) = 4, x³ ≡ ±8, ±16, ±24, ±32, x ∉ F(m)):
  **G4′-5**, a pair in G4′ ∪ F not inside F needs v₂(m) odd ≥ 3; **Lemma H** (the digits m/2 ± 2); **G4′-H**, no nice
  word with high digit m/2 ± 2 and low digit m − 2, for v₂(m) even, for v₂(m) = 3 (M ≥ 526; C12 below), and for
  v₂(m) ≥ 5 when 3s′² ≤ 2M. Kill test (`KILLTEST3.md`): every base with 3 ∥ m to 60,000 (66 end-passing G3 pairs,
  all in 𝓔₃), G4′ and F to 30,000; no nice word.
- **Check** (`PUSH24/XII2/CHECK3.md`, an independent agent, 08:55–09:06 UTC, code `check3b/`): **all sound as written,
  no ERROR, no GAP; one SLIP in a measured sentence no proof uses** ("no end-passing word of the orientation (high
  m − 2, low m/2 ± 2) to b = 30,000": there are 75 such pairs at bases 17–1,253, none from 1,254 to 9,000), corrected
  in the check. Experiments: the run bounds against windows of distinct cube digits (worst ratio 0.9998, 0 failures);
  every base with 3 ∥ m to 75,000 (81 end-passing G3 pairs, all in 𝓔₃: 54 with M prime, 21 with M = 2·prime, the
  rest small; 0 nice); the 𝓔₃ census to 400,000 reproduced; G4′ ∪ F pairs to 9,000 (every digit-sum survivor with
  v₂(m) odd ≥ 3; 0 nice); Lemma H(d) on 2,867 words. Not checked: T3's window statement directly, Q3 by experiment,
  G3 beyond 75,000, G4′ beyond 9,000, the mixed G3–F sketch.
- **Verdict.** Open: the G3 core M ∈ {P, 2P} (the plane covering of Theorem M2 does not transfer: the slopes lie in
  ℤ[ω, ∛3], with only a P^(−1/3) covering); for G4′ a general wall table, the partners of m − 2 with τ = ±24, the other
  orientation, G4′-H with v₂(m) ≥ 5 and 3s′² > 2M; the mixed pairs G3–F, G3–G4′; g = 9 and g = 8; the effective
  long-end lemma. Not in Lean.
- **Second reading of Theorem M3** (2026-12-15, `PUSH24/XII2/READING-B-M3.md`): proved as stated, no gap; three slips,
  corrected in `PROOF3.md` with a dated note (the measured count 66 is right; `check3.out` double-counts two pairs from
  overlapping output files). Label for M3: checked twice; the G4′ part of this entry stays checked once.


## C5.2 Conjecture 5: Theorems F, V and the reduction R proved in Lean 4 and audited; conjecture 5 is not proved (2026-12-12 05:40–08:02 UTC; eventeo; `PUSH24/V/knice/`)

- **What** (in the audit's words, `PUSH24/V/knice/AUDIT.md` §3). Package `knice` (library `KNice5`, twelve modules,
  5,768 lines, on `ladder`), through the imported `KNice`, `KFeasible`, `word`, `len`, `conj5` at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`:
  - **`feasible_iff`** (b ≥ 64) and **`feasible_iff_six`** (b ≥ 6): `KFeasible b k` ⟺ kb mod 5 ≠ 1 and not (b mod 4 = 3
    and k odd), every k. **`knice_feasible`**, **`len_sum_mod5`** for b ≥ 2. The criterion is false at exactly
    (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1) (the audit's test on 6,169 pairs).
  - **`theoremV`:** for R₀ ≥ 1, J ⊆ {0, …, b − 1} with #J = j, (⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉)^447 ≤ b, b⁴ ≤ k and k
    feasible: some n has ℓ(n²) + ℓ(n³) = kb, n² + n³ ≡ k·b(b − 1)/2 (mod b − 1), N_c(n) = k for c ∈ J, and
    Σ_{c∉J}(N_c(n) − k)² < (46(b − 1)/R₀)². `theoremV_all` (J all digits) is vacuous (proved in the audit).
  - **`reductionR`:** under (⌊log₂ b⌋ + 17)^447 ≤ b, b⁴ ≤ k, k feasible and **`MinorArcBound b k`**, a k-nice number
    exists. **`conj5_of_minor`:** if `MinorArcBound b k` holds for all large b and all large feasible k, then
    `Niceness.conj5`. No constant of the environment has type `Niceness.conj5`.
  - **`MinorArcBound b k`:** there is m with (b − 1) | m and m > 2kb such that m^−(b−1)·Σ over the minor grid points a
    of |Σ_{n∈A} e(a·N(n)/m)| < (b − 1)|A|/(4(kb)^(b−1)); A = the roots with both necessary conditions, a minor = at
    ℓ²-distance > 1/4 from each of the b − 1 points (Jc/(b − 1))_c. The written (MIN) on a grid, with P₀ replaced by
    (kb)^−(b−1) (so slightly stronger).
- **Design** `PUSH24/V/BLUEPRINT-V.md` (from 05:40 UTC; check script 127,642 checks, 0 failed): no measure theory;
  finite kernels (a `TrigRep` comparison, a Jackson-type kernel with exact Parseval moments); Theorem R on a grid
  (ℤ/m)^(b−1) instead of the torus; Theorem F with an explicit residue for b ≥ 64. Legs on eventeo: P `ParamsV`, L
  `LocF` (to 07:08), K `Kernel`, `Jackson` (to 07:18), V `TheoremV` (to 07:39), R `Arcs`, `TheoremR` (to 07:40,
  integration head `81d175f`).
- **Audit** (a fresh agent, build 07:41–07:44, report 08:02 UTC; evidence `PUSH24/V/knice/audit/`): mirror = head by
  sha256; build exit 0, 18,353 jobs, no `sorry`; standard axioms for every listed theorem; no forbidden construct
  (one `irreducible_def`, small `decide`, decidability instances: harmless); nothing declared in `Niceness` except
  two auto-generated equation lemmas. Non-vacuity in Lean: the hypothesis of `theoremV` at b = 2^5562 with a
  feasible k = 2b⁴ and the instance with J = ∅. `MinorArcBound`: does not mention `KNice`; fails at every tiny
  instance computed (b = 3, 4, k ≤ 8; left/right 66–930), including ones with k-nice numbers, so it is sufficient,
  not necessary; judged a genuine open estimate. **No ERROR; two GAPs of wording:** the least b for `theoremV` with
  (R₀, j) = (1, 0) is 5567^447 ≈ 2^5561.88 (2^5562 is the least power of two); `theoremV` also assumes R₀ ≥ 1 and
  J ⊆ {0, …, b − 1}.
- **Verdict.** In Lean: the feasibility criterion, the bounded-defect theorem, and the reduction of `conj5` to the
  explicit hypothesis `MinorArcBound`, which is open. **Conjecture 5 is not proved.**

## LOW.3 The digit-sum local limit theorem in its ε-form for every base ≥ 2^28, 2^166, 2^848 (d = 2, 3, 4), thresholds discharged in Lean, audited; gap H1 of LOW.2 closed (2026-12-12 06:21–06:29 UTC; eventeo; `PUSH24/T/digitsum-low/DigitSumLow/HeadlineBest.lean`)

- **What** (`PUSH24/T/digitsum-low/AUDIT-HEADLINE.md`, section "HeadlineBest (gap H1)"; design `PUSH24/TH/DESIGN.md`
  §H1). Module `DigitSumLow/HeadlineBest` (115 lines; integration head `2e09b73`; nothing else changed).
  `dy_kbest`: for (d = 2, b ≥ 2^28), (d = 3, b ≥ 2^166), (d = 4, b ≥ 2^848) there is k ≥ 2 with (K_k) at stage 3, and the
  separate condition holds. `digit_sum_local_limit_pow2_best`, `digit_sum_local_limit_gaussian_pow2_best`: the ε-form
  and the Gaussian form for every natural b above the bound, every P ∈ ℤ[X] of degree d with positive leading
  coefficient and P ≥ 0 on ℕ, every C ≥ 0; conclusion types identical to LOW.2's corollaries.
- **Audit** (the same auditor, 06:21–06:29 UTC): the diff against `78ea8f6` is three files; mirror = head by sha256;
  build exit 0, 18,350 jobs; standard axioms; no forbidden construct; the numerals discharged by `norm_num` and
  `linarith` from `Real.log_two_lt_d9`; non-vacuity in Lean at b = 2^28 + 1, 3·2^166, 2^848 + 7 and the full ε-form at
  b = 2^28 + 1, P = 3X² + X + 5. Exact evaluation: 2^28, 2^166, 2^848 meet stage 3 at k = 40, 332, 1272; 2^27, 2^165,
  2^847 fail for every k ≥ 2 (limits 2^27.045, 2^165.366, 2^847.079; the auditor's argument, not a Lean statement);
  D₁ = 13399, 488655, 6339607 against 1119, 4383, 17055 at k = 4. **No ERROR, no GAP**; REMARKs: k is existential in
  `dy_kbest`; the minimality is not a Lean statement; with larger D the ε-form takes hold much later (no rate shows it).
- **Verdict.** In Lean the ε-form and the Gaussian form hold for every base ≥ 2^28, 2^166, 2^848 (degrees 2, 3, 4), the
  least powers of two stage 3 can reach at any k.

## C12.3 Conjecture 12: Theorem M2, the main slow family F(m) in every base, proved in writing and independently checked; conjecture 12 is not settled (2026-12-12 05:08–07:10 UTC; ivory; `PUSH24/XII2/PROOF2.md`, `ADVISOR/2026-12-12-c12-round2.md`)

- **Second consultation** (the outside model, three turns, 05:08–05:50 UTC, $2.02; tests
  `ADVISOR/2026-12-12-c12-round2-tests/`): a transverse wall sweep that leaves only M = 2P in 𝓔 (checked line by line;
  T1: 348 bases, 2,072 digits, identity 0 failures); a square-plane method by Eisenstein lattices; the elimination of
  the ω–ω pair and of the R1 pairs through a box bound and a finite certificate (T4: 8,252 primes, 0 failures). For
  g = 9: Lemma 9A supported to b = 400,000; **"3 and m − 3 are dead" refuted** (J(m − 3) = M − 2, K(m − 3) = M + 3 at
  b = 9·2^s + 1, s = 11 … 15, including 147,457 and 294,913); its replacement Lemma 9B **withdrawn by the model
  itself**. The census of true long ends corrected round 1's count: g = 3 with τ = ±9 (up to 0.13m) and the g = 4
  digits outside F(m) are the real remaining families.
- **Theorem M2** (`PUSH24/XII2/PROOF2.md`, 06:14 UTC; `check2.py` exit 0): "In every base b, no nice two-run number
  [a]^u [c]^v has both digits a ≠ c in F(m) (the g = 4, τ ∈ {±8, ±16}, 4 | P family of `PROOF.md` §0). There is no
  residual range." Lemmas: T (transverse wall sweep) and Corollary T (𝓔 ⇒ M = 2P); Sq (square segments as lifted
  progressions); Λ, Cov2, Cov3 (Eisenstein-lattice covering); Ω (the ω–ω pair); R0, R6, R7 (m − 2 with an ω-digit);
  B (box bound, Fourier and Gauss sums, P ≥ 200,000); B′ (`cert.py`, the 8,252 primes P ≡ 1 mod 3 in [12,500, 200,000),
  0 failures, 5.4 s); R (R1 impossible). Rests on the C12 reduction and computation to 100,000 and on Theorem M.
- **Check** (`PUSH24/XII2/CHECK2.md`, an independent agent, 06:25–07:10 UTC, experiments `PUSH24/XII2/check2b/`):
  **sound; no ERROR, no GAP; two harmless SLIPs** (a cell-coordinate margin, 0.003 rather than 0.005; a range [2, M − 3]
  where [1, M − 2] suffices), corrected in the check. Classification of 𝓔 by killing lemma, M ∈ [25,000, 10⁷]: 297,712
  elements, 0 uncovered (Lemma T 124,258; Ω + R with the certificate 8,252; Ω + R with Lemma B 165,202). An independent
  certificate (8,252 primes, 0 failures, worst gap 0.2869M against ≈ 0.288M; full-set gaps 28× inside); Ω and R6/R7
  arithmetic at every core prime in [12,500, 10⁷) (331,458, 0 failures); 362,400 covering tests; Lemma T on 40 (D, H)
  cases; actual words at core bases (0 nice; every predicted collision present). Not checked: C12's computation
  beyond the family words; its own code on all of [200,000, 10⁶) (Lemma B covers it); words above 23,677; Lemma T's
  window statement for M > 30,000.
- **Verdict.** No nice two-run root has both digits in F(m), in any base; 𝓔 of Theorem M is closed for this family.
  Open: g = 3 with τ = ±9; the g = 4 digits outside F(m) (τ = ±24, ±32, 4 ∤ P); g = 9 and g = 8; and an effective form
  of the lemma that every long end comes from a named family. Not in Lean.
- **Second reading** (2026-12-15, `PUSH24/XII2/READING-B-M2.md`; recorded by the director): Theorem M2 proved as stated,
  no gap; five numeric slips, each checked against its inequality (margins far larger) and corrected in `PROOF2.md`
  with a dated note. Label: checked twice.


## LOW.2 The digit-sum local limit theorem in its ε-form for every base ≥ 2^40, 2^237, 2^1190 (d = 2, 3, 4), threshold discharged in Lean, audited; gap G1 of LOW.1 closed (2026-12-12 05:15–05:58 UTC; eventeo; `PUSH24/T/digitsum-low/DigitSumLow/Headline.lean`, `PUSH24/TH/`)

- **What** (in the audit's words, `PUSH24/T/digitsum-low/AUDIT-HEADLINE.md` §4). Module `DigitSumLow/Headline` (1,116
  lines, design `PUSH24/TH/DESIGN.md`) added to `digitsum-low`; nothing audited before was changed.
  1. **ε-forms** `digit_sum_local_limit_written`, `_low`, `_dy`: character for character `digitsum-exact`'s
     `digit_sum_local_limit`, with B₀(d) ≤ b replaced by the stage's (K_k), (ln b + 4)^(k·g) ≤ b^(k−1), and its separate
     2-power condition: for d ≥ 2, k ≥ 2, every P ∈ ℤ[X] of degree d with positive leading coefficient and P ≥ 0 on ℕ,
     every C ≥ 0: for every ε > 0 there is m₀ such that for all m ≥ m₀ and all s with |s − c_w| ≤ C·b·√w,
     |count − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s).
  2. **Gaussian forms** `digit_sum_local_limit_gaussian_*`: the same with exp(−(s − c_w)²/(2σ_w²))/√(2πσ_w²).
  3. **w ≥ b** `low_C_written_large`, `low_C_large`, `low_C_dy_large`: Theorem T of the stage for every w ≥ b under an
     extra condition (R), 4·10⁶·D₁²·(2 + 0.44·ln b) ≤ b and 4·W₁ ≤ b; at k = 4 (R) holds at the least admissible power of
     two in every row except stage 3, d = 2 (there from 2^47).
  4. **Corollary** `digit_sum_local_limit_pow2`, `_gaussian_pow2` (with `dy_k4`): the ε-form and the Gaussian form
     for every natural b ≥ 2^40 (d = 2), 2^237 (d = 3), 2^1190 (d = 4) and every such P; no parity, primality or
     monic condition; the thresholds are discharged inside Lean (stage 3 at k = 4). 2^39, 2^236, 2^1189 fail (K_4).
     For comparison B₀(d) = e^151.38, e^946.23, e^5650.73, about 2^219, 2^1366, 2^8153.
- **How.** Design `PUSH24/TH/DESIGN.md` and one leg (TH, 05:15–05:43 UTC, `PUSH24/T/digitsum-low/NOTES.md` "TH"); integration head `78ea8f6`.
- **Audit TH** (a fresh agent, build 05:45–05:49, report 05:58 UTC; working files
  `PUSH24/T/digitsum-low/audit-headline/`): the diff against the audited head `667bc6d` is three files
  (`Check.lean`, `DigitSumLow.lean`, the new module); mirror = integration head by sha256; build exit 0, 18,348 jobs,
  no Mathlib file compiled; 29 statements on the three standard axioms; the ε- and Gaussian forms accepted by Lean
  as the exact package's types; the corollary instantiated in Lean at b = 2^40 + 1, P = 3X² + X + 5, C = 1/2,
  ε = 1/100; the thresholds re-checked with exact integers (margins 0.30, 1.11, 2.26 bits). One `set_option`
  outside the allowed list (`exponentiation.threshold 4000` on `dy_k4`), harmless. **No ERROR; one GAP, H1:** "least
  powers of two" holds at k = 4 only; with larger k `digit_sum_local_limit_dy` gives bases from 2^28 (k = 40), 2^166
  (k = 328), 2^848 (k = 1091), not discharged in Lean (closed by LOW.3: 2^28, 2^166, 2^848 discharged in Lean). REMARKs: C = 0 may leave the window empty; (R) is an extra
  hypothesis, not exact's unconditional case w ≥ b; LOW.1's G1 is closed and G2 is discharged in the corollary.
- **Verdict.** In Lean, the digit-sum local limit theorem (ε-form and Gaussian form) holds for every base ≥ 2^40,
  2^237, 2^1190 in degrees 2, 3, 4, for every integer polynomial of that degree with positive leading coefficient and
  non-negative on ℕ.

## CLT.1 A central limit theorem for the number of distinct output digits of a root, with an explicit Kolmogorov rate, proved in writing and independently checked; not in Lean (2026-12-12 05:26–05:46 UTC; ivory; `PUSH24/CLT/`)

- **What** (`PUSH24/CLT/PROOF.md`, repaired version; first version `PROOF-v1.md`). D(n) = `Niceness.distinctLetters b n`,
  I_b = `Niceness.I b`, μ_b = b(1 − (1 − 1/b)^b), σ_b² the exact occupancy variance of b balls in b boxes.
  **Corollary A:** for every b ≥ 2^100 with b mod 5 ≠ 1 (2^100 itself is excluded; the least admissible base is
  2^100 + 1), sup_x |P_{n∈I_b}(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 180·(ln b)^(2/3)·b^(−1/6) (0.0292 at b = 2^100 + 1, where
  the computed bound of Theorem A is 0.0289). Theorem A: the same with free parameters under six explicit
  hypotheses. Corollary A′: with (1 − 1/e)b and c₀b, c₀ = e⁻¹(1 − 2e⁻¹), at an extra 1.3/√b; |σ_b² − c₀b| ≤ 0.7.
  **Theorem B:** every fixed moment of (D − μ_b)/σ_b converges to the Gaussian one (no rate).
- **Inputs.** Nine statements of the audited Lean package `edge` (`binom_moment`, `card_excE_le`, `card_I_ge`,
  `card_partial_le`, `card_block_fibres`, `block_mod`, `card_midE`, `distinct_vs_missing`, `mu_near`) and its
  definitions; Esseen's smoothing inequality (Feller II §XVI.3 Lemma 2); for Theorem B, convergence of moments under
  uniform integrability (Billingsley). The occupancy central limit theorem is proved in the text (real zeros by a
  Rolle induction, so the occupied count is a sum of independent Bernoullis). Nothing from the unformalised paper
  proof of line E is used.
- **Why b^(−1/6).** The edge digits: η = b − g ≈ 3.4·10⁴·Ω²(ln b)² positions, balanced against Esseen's 3/Ω. The model
  alone has rate of order b^(−1/2) (measured 0.202/σ_b, a lattice effect).
- **Check** (`PUSH24/CLT/CHECK.md`, an independent agent, 05:29–05:41 UTC, experiments `PUSH24/CLT/check2/`): **sound;
  no ERROR; one GAP** (Esseen's lemma was cited without its mean-zero hypothesis; repaired by centring, an extra
  term (2Ω/π + 0.4)·10e·b^(1−ρ)/σ_g below 2^(−10⁵), the constant 180 survives) **and four SLIPs** (0.0325 for 0.0292;
  the coefficient 2.42 not sharp; "≈ 0.64/σ" for 0.202/σ in the notes; a derivative bound tested on part of its range),
  all repaired 05:46 UTC. The nine Lean statements matched hypothesis by hypothesis; the six hypotheses of Theorem A
  evaluated at b = 2^k + {0, 1, 2}, k from 100 to 3000 (ratio 178.18 to 177.26 against 180). Experiments: real zeros
  and the Bernoulli law to b = 120; the model's Kolmogorov distance 0.0829 … 0.0065 at b = 60 … 10⁴ (0.202/σ_b); D on
  10⁵ uniform roots at every admissible b = 20–80: the mean 0.02–0.26 below μ_b, variance ratio 1.11 → 1.00 (an O(1)
  edge shift; the rate cannot be tested at such b). Not checked: Feller's and Billingsley's exact wording; the Lean
  proofs themselves (taken from the audit); real zeros numerically beyond b = 120.
- **Verdict.** The central limit theorem for D(n) over I_b holds from b = 2^100 with the rate (ln b)^(2/3)·b^(−1/6),
  proved in writing and checked, not in Lean. Open: a better rate, a local limit theorem for D, the counts of values
  occurring exactly r ≥ 1 times.
- **Second reading** (2026-12-15, `PUSH24/CLT/CHECK-B.md`): proved as stated, no gap; one harmless slip (Lemma 12's
  coefficient 2.42 could be 1.02; already said in the text, kept). Label: checked twice.

- **Rate improved by CLT.2** (2026-12-15, contributed, checked twice): 100·(ln b)^(3/4)·b^(−1/4) for the same statement.


## C5.1 Conjecture 5: three partial theorems and the exact gap; the conjecture is not proved (2026-12-12 04:20–05:38 UTC; ivory, eventeo; `PUSH24/V/`)

- **What** (`PUSH24/V/PROOF.md` §0; N_c(n) the occurrences of the digit c in the digits of n² followed by n³;
  ℒ = ⌊log₂ b⌋; t_k = k·b(b − 1)/2 mod (b − 1)):
  - **Theorem F** (feasibility): for b ≥ 2, n ≥ 1, Σ_c N_c(n) = ℓ(n²) + ℓ(n³) and Σ_c c·N_c(n) ≡ n² + n³ (mod b − 1);
    ℓ(n²) + ℓ(n³) ∈ {5L − 3, …, 5L}; for b ≥ 4096, `KFeasible b k` ⟺ kb ≢ 1 (mod 5) and not (b ≡ 3 (mod 4) and k odd).
    The check: true for every b ≥ 6 and k ≥ 1; false at exactly (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1).
  - **Theorem V** (unconditional): with G := ℒ + 5 + R₀ + 15⌈√j⌉ and G^447 ≤ b (every b ≥ 2^5562 for R₀ = 1, j = 0), for
    every j-set J of digits and every feasible k ≥ b⁴ some root n satisfies both necessary conditions, N_c(n) = k for
    c ∈ J, and Σ_{c∉J}(N_c(n) − k)² < (46(b − 1)/R₀)².
  - **Theorem R** (conditional): for b ≥ 2^5564 and feasible k ≥ b⁴, #{n ∈ A : N(n) = k·1} ≥ (b − 1)|A|P₀/4 −
    ∫_𝔪 |χ(θ)| dθ over the minor set 𝔪; so the minor-arc estimate (MIN), ∫_𝔪 |χ| < (b − 1)|A|P₀/4, implies a k-nice
    number. **(MIN) is open; conjecture 5 is not proved.**
  - **Proposition G** (why the L¹ method stops): the comparison needs an envelope sum Σ_a g(a) ≤ G with G^447 ≤ b;
    Σ_a g(a) ≥ 1/max_a |φ_f(a/b)| for every unimodular f; for the Thue–Morse digit function in b = 2^r it is
    ≥ b^0.188/1.3 [P]; for random phases it is 0.886·√b, b = 256–4096 [M].
- **Probe** (exact enumeration, bases 3–12, `probe_out/`): the attained count vectors span a lattice of index exactly
  b − 1 in every length class of bases 3–8 with more than 74 roots (187 classes; no extra obstruction); k-nice
  numbers exist for every feasible k from a small k₀(b) on as far as enumerated in bases 3–10 (e.g. b = 3, k = 24:
  41,347); at the centre the counts are 0.73–0.92 of the naive model.
- **Check** (`PUSH24/V/CHECK.md`, an independent agent, 05:13–05:38 UTC, files `PUSH24/V/check2/`): all three theorems
  **sound, no ERROR**; the two steps the proof had only read from the Lean sources (Lemma 2.3, and Lemma 2.2 with
  Corollary 2.5 for a residue r and any lengths) were compiled by the checker in Lean on a clone of `ladder`
  (`PUSH24/V/check2/VCheck.lean`, no `sorry`, standard axioms); no open GAP; three SLIPs, none affecting a theorem (b^0.188/1.3
  where §9 proves /1.14; b ≥ 4096 weaker than needed; a remark on base 2 in the notes). Experiments: Theorem F against
  the definition on 11,960 + 4,497 pairs; the lattice and k-nice data reproduced in bases 3–8; the envelope bound on
  55 digit functions; constants L* = 5562 … 5582 reproduced. Not checked: the audited Lean packages' proofs; §§4–8
  beyond paper (Theorem V cannot be tested at any computable base); whether (MIN) holds.
- **Verdict.** Proved in writing and checked, not in Lean as a whole: the closed form of `KFeasible`, a bounded-defect
  form of conjecture 5 for b ≥ 2^5562, and its reduction for b ≥ 2^5564 to one minor-arc estimate, which is open. (Superseded the same day by C5.2: all three are in Lean and audited, Theorem R as a reduction to the open hypothesis `MinorArcBound`.)

## C12.2 Conjecture 12: a partial theorem for the main slow family beyond base 100,000 (Theorem M), proved in writing and independently checked; the exceptional set 𝓔 and the other slow families stay open (2026-12-12 03:16–05:09 UTC; ivory; `PUSH24/XII2/`, `ADVISOR/2026-12-12-c12.md`)

- **Consultation** (an outside model, three turns, 03:16–03:56 UTC, $2.39; `ADVISOR/2026-12-12-c12.md`, tests
  `ADVISOR/2026-12-12-c12-tests/`). Lemma 1 (an inverse theorem: a long collision-free end forces q·x³ ≡ τ of bounded
  height) read line by line, no error, not effective (m > 8.3·10⁸ at α = 0.1); Lemma 2 (phase strip, asymptotic):
  empirically sharp to b = 10⁵; Lemma 3 (reflection walls): all 2,365 runs ≥ 0.075·m at bases 1,000–18,000 have
  M = m/4 prime (1,667) or twice a prime (698); Lemma 4 (cross-end conic): explains the one exceptional base 693 among
  190 triples; Lemma 5 (2-adic digit sum): proved, 0 violations in 1,681 candidates; Lemma 6 (three intercepts): all
  31,475 words tested collide, but its Step 2 is an unproved equidistribution claim. **Refuted on the way:** the
  run-end timing prediction (331 of 3,168 long runs miss it as specified) and the resonance scores with j ≤ 16 (they
  do not separate at m/g ≤ 750).
- **Kill test** (`PUSH24/XII2/KILLTEST.md`, 04:12 UTC) on the hole the consultation left, c = m − 2 at the low end with
  M = 2P: 9,499 family words to base 20,000, each with at least 21 values shared between the mirrored middle square
  segments and the forced low digits; 3,883 words with every high digit a to base 6,000, none without a shared value.
  The factorisation rule and the b = 693 conic were reproduced with independent code. Passed.
- **Theorem M** (`PUSH24/XII2/PROOF.md` §5, 04:21 UTC; repaired 05:09 UTC, first version `PROOF-v1.md`; `check.py`
  exit 0). With m = b − 1, 4 | m, M = m/4: F(m) = {x = 2r : 0 < r < 2M, r³ ≡ t (mod 2M) for some t ∈ {±1, ±2}},
  p = (r³ − t)/(2M); 𝓔 = the M ≥ 25,000 with e = v₂(M) odd, Q = M/2^e squarefree with every prime factor > √M/8, some
  prime factor of Q ≡ 1 (mod 3), and 2^e > √M/8 if e ≥ 3. If n = [a]^u[c]^v is nice with a ≠ c both in F(m), then
  b > 100,001, M ∈ 𝓔, t_a, t_c = ±1, and: if v₂(M) = 1, p_a and p_c are odd (neither digit is 2, a + c ≠ m); if
  v₂(M) ≥ 3, both are even and neither digit is 2 or m − 2. Corollary: for M = 2P, exactly three admissible digits and
  at most 12 words per base. Uses the C12 reduction and the C12 computation to base 100,000 (C12.0, C12.1).
- **Check** (`PUSH24/XII2/CHECK.md`, an independent agent, 04:30–05:05 UTC, experiments `PUSH24/XII2/check2/`): sound
  given the two C12 inputs; **no ERROR, no GAP the theorem depends on, five SLIPs** (C12's range is b ≤ 100,000, and
  b = 100,001 ≡ 1 mod 5 has no nice number; the written reason for case 3's inequality, which holds for M ≥ 2,527;
  Lemma 8's tail bounds; the prose on composite Q; labels in `check.py`), all repaired with no change of statement.
  Theorem M does not use the consultation's Lemmas 1, 2, 4, 6. Experiments: the theorem directly in every base
  b ≡ 1 mod 4, b mod 5 ≠ 1, 11 ≤ b ≤ 100,001 (19,998 bases: 170,164 family digits, 3,609 end-passing pairs,
  3,394,989 words, 117 pass the digit sum, 0 nice); the wall lemmas on 1,682,042 walls (0 failures; with step D
  instead of 2D, 308,116 of 617,874 fail); Lemma W on 93,503 window tests (0 failures); the density of 𝓔 by an
  independent sieve: 36,820 of 975,001 values M in [25,000, 10⁶] (3.78 %), 19,997 of them M = 2P. Not checked: the
  C12 computation for words with a digit outside F(m), the consultation's unused lemmas, the density-0 argument for
  𝓔 (stated without proof).
- **Verdict.** For pairs with both digits in F(m), conjecture 12 holds in every base outside 𝓔; it is not settled.
  Open: 𝓔 (infinite; for M = 2P three digits and at most 12 words per base remain, needing a middle-segment or
  cross-end argument), and the slow families with gcd(x², m) = 9, 3, 8 and the rest. Not in Lean; no human has read it. (Superseded by C12.3: 𝓔 is closed for this family by Theorem M2.)
- **Second reading** (2026-12-15, `PUSH24/XII2/READING-B-M.md`; the referee's returned text, recorded by the director):
  Theorem M proved as stated, no gap; four minor slips, corrected in `PROOF.md` with a dated note. Label: checked twice.
- **Correction (2026-12-20 05:08 UTC; `F12S/AUDIT-STATEMENTS-NEXT.md` §2, `F12S/conj12s/AUDIT-C0-C57.md`):** XII2 §0's reduction [C12]
  says the forced high digits are digits of n², n³; that sentence is false at the digit a = m ((a/m)² = 1). [C12] itself
  still holds there: a nice word with a = m has u ≤ 2 (`DAN12/C12/SKETCH.md`), so u ≤ K(a) by the convention K ≥ 7. The
  Lean proof `c12_0_holds` closes that case separately. Note: `PUSH24/XII2/CORRECTION-2026-12-20.md`. [C12] is now
  proved in Lean in `F12S/conj12s/` (`F12S/conj12s/F12S/Next/C0.lean`), audited (F12S.5); the written proof remains the record of the argument.

## EDGE.1 The uniform-digit model for the middle digits as theorems: joint equidistribution (E1), the law of large numbers for the number of distinct digits over I_b, θ = 0.6405, conditional uniformity (E3), proved in Lean 4 and audited (2026-12-12 02:24–04:58 UTC; ivory, eventeo; `PUSH24/E/`)

- **What** (in the audit's words, `PUSH24/E/edge/AUDIT.md` §4; b ≥ 2^100 throughout, ℓ = ⌊log₂ b⌋, "digit t of x"
  = ⌊x/bᵗ⌋ mod b, zero-padded). Package `edge` (library `Edge`, 2,877 lines in eleven modules) on `conj6`,
  `weyl-top`, `digitsum-crude` and the conjectures repository pinned at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`:
  - **`E1`, `card_excE_le`:** for all j, ρ, σ put κ = 26(3j + ρ) + 1, λ = (161j + 53ρ + σ + 3)(ℓ + 1); an explicit
    set excE of residues mod b^λ, depending only on (b, j, ρ, σ), has #excE·b^σ ≤ b^λ; for all s, T, n₀ with
    s + λ + κ ≤ T and n₀ mod b^λ ∉ excE, every set J of at most j positions (e, t) with e ∈ {2, 3}, s + 2λ ≤ t,
    t + κ + 2 ≤ e(s + T), t + 1 ≤ b (GAP 3: this exact range, digits zero-padded), and every v < b on J:
    |#{x < b^T : digit t of (n₀ + x·bˢ)^e = v(e, t) on J} − b^T/b^#J| ≤ 2b^T/b^(#J+ρ). s ≥ λ is not assumed;
    `E1_block` is the block form.
  - **`LLN`:** for b mod 5 ≠ 1 and every real t > 0, #{n ∈ I_b : |D(n) − (1 − 1/e)b| > t√b + 4000(ℓ + 1)²} ≤
    (3/t²)·#I_b, with I_b = `Niceness.I b` and D = `Niceness.distinctLetters b` imported from the conjectures
    repository. **`almost_all_lower`:** for b mod 5 ≠ 1, ε > 0 **and 8000(ℓ + 1)² ≤ εb** (GAP 1),
    #{n ∈ I_b : D(n) < (1 − 1/e − ε)b} ≤ 12/(ε²b)·#I_b. Behind them, on every fibre: `fibre_lln`, `fibre_var`.
  - **θ:** `theta_I`: for every b ≥ 2^100 with b mod 5 ≠ 1 some n ∈ I_b has D(n) ≥ 0.6405·b. `theta_holds` and
    `conj6_theta` say "there is some B" (GAP 2: 2^100 is the proof's witness there); `conj6_theta` assumes the
    conjectures' `Admissible` (b mod 5 ≠ 1 and b mod 4 ≠ 3) and is literally the body of `Niceness.conj6` with
    θ = 6405/10000 (it implies `Niceness.conj6`; that corollary is not stated in the package). This improves the
    constant 633/1000 of `Conj6.conj6_holds`; the method's limit is 0.64053.
  - **`E3`:** with E1's position conditions, λ ≤ s and s + λ + κ ≤ T, for S a union of whole blocks
    [H·b^(s+T), (H + 1)·b^(s+T)) filtered by any event in (⌊n/b^(s+T)⌋, n mod bˢ):
    |#{n ∈ S : pattern v on J} − #S/b^#J| ≤ 2#S/b^(#J+ρ) + #{n ∈ S : n mod b^λ ∈ excE} (content only when σ > #J).
  - Not in the package: the central limit theorem (the paper proof reduces it to the uniform model, not proved),
    and the counts of values occurring exactly r ≥ 1 times. (The central limit theorem was then proved in writing, not in Lean: CLT.1.)
- **Paper proof and check.** `PUSH24/E/PROOF.md` (a prover, 02:24–02:40 UTC; `check.py` exit 0, probes):
  E1 with j up to about b/(10⁴·log₂ b), factorial moments, the law of large numbers, E3. Independent check
  `PUSH24/E/CHECK.md` (02:33–02:55 UTC, experiments `PUSH24/E/check2/`): all three sound, no ERROR, two GAPs with
  repairs (lemmas of the conjecture-6 design used outside their stated setting, which their proofs allow; the
  variance step needs Efron–Stein, 3/t² for 2/t²).
- **How.** Design `PUSH24/E/BLUEPRINT-E.md` (one Fable designer, from 03:00, back 04:05 UTC; check script
  509,834 checks, 0 failed; E1 and the fibre law already compiled in a scratch package). Departures from the paper
  proof, each proved in the design: the middle starts at s + 2λ (no gcd, λ a quarter of the paper's); moments from
  one Bonferroni inequality for products (gives every binomial moment of the missing-value count, not the counts
  of values occurring r ≥ 1 times); the variance by μ₂ ≤ μ² instead of Efron–Stein; roots through I_b's
  order-convexity, not the four shapes; θ from the moment lemma with K = j = 10; E1 for every fibre. Assembly E-M0
  (04:05–04:16; 39 proved, 18 `sorry`); legs on eventeo: EA = M1 `Roots` (to 04:28) then M4 `LLN` (to 04:52), EB =
  M2 `Theta`, M3 `E3`, `binom_moment`, `E1_block` (04:18–04:37).
- **Audit** (a fresh Opus agent, build 04:54–04:56, report 04:58 UTC; `PUSH24/E/edge/AUDIT.md`, evidence `audit/`):
  rebuild from the mirror (sha256 of all 17 tracked files equal to the integration head `2edca0a`; pinned clone
  clean, dependencies untouched), exit 0, 18,330 jobs, no `sorry`; 29 `#print axioms` lines and 17 more of its own,
  standard axioms only; `decide` not used; one auto-generated equation lemma `Niceness.len.eq_1` (states the
  imported definition); E1 instantiated in Lean at every b ≥ 2^100 (j = ρ = σ = 1, a residue outside excE produced
  from `card_excE_le`); I_b non-empty (`card_I_ge`); b = 2^100 + 1 satisfies every hypothesis of `LLN` and
  `theta_I`. **Every claimed theorem proved; no ERROR; three GAPs of wording** (above).
- **Verdict.** The uniform-digit model for the middle digits of roots holds as theorems for b ≥ 2^100: joint
  equidistribution outside an explicit exceptional set of low parts, the law of large numbers for the number of
  distinct digits over the conjectures' I_b, and conditional uniformity on whole blocks; and the existence form of
  conjecture 6 with θ = 0.6405 for every b ≥ 2^100 with b mod 5 ≠ 1.

## LOW.1 Lower base thresholds for the digit-sum theorem in three stages, proved in Lean 4 and audited: ln b ≥ 27.64, 163.96, 824.24 for d = 2, 3, 4 at k = 4, against 151.38, 946.23, 5650.73 (2026-12-12 02:12–04:15 UTC; eventeo; `PUSH24/T/digitsum-low/`)

- **What** (in the audit's words, `PUSH24/T/digitsum-low/AUDIT.md` §4). Package `digitsum-low` (libraries
  `WeylLow`, `DigitSumLow`; 11 modules, 3,815 lines, 3,861 with the roots and `Check.lean`) on `weyl-top`,
  `digitsum-crude` and `digitsum-exact`. Three final statements, each the explicit Theorem C of `digitsum-exact` in
  case (β) form: for d ≥ 2, an integer k ≥ 2 and b with **(ln b + 4)^(k·g) ≤ b^(k−1)** and a separate 2-power
  hypothesis; P ∈ ℤ[X] of degree d, leading coefficient 0 < ℓ ≤ b^a′, P ≥ 0 on ℕ; m ≥ (dH)² with H the height of
  the lower coefficients; m₁ ∈ {0, 1}; w the number of digits of P(m), A = max(1, ⌈log_b w⌉); **W ≤ w**;
  0 ≤ C ≤ 0.33√(ln w), |s − w(b − 1)/2| ≤ C·b·√w and **(C + 1)D/√w ≤ 10⁻³**: N_s = m(b − 1)ν·U_w(s)(1 + ϑ) with
  |ϑ| ≤ 25(C + 1)D/√w + 0.45·w^(−1/3), (b − 1)ν = R_P(s)(1 + η), |η| ≤ (b − 1)/m, and N_s = 0 when R_P(s) = 0.
  - **Stage 1, `low_C_written`:** κ = 1 − 1/k in condition (K), the written exponents of Theorem A; g = 10, 46, 218;
    separate hypothesis 2^(2a_d + c_d + 4) ≤ b (2^32, 2^140, 2^665).
  - **Stage 2, `low_C`:** a sharper top-coefficient inverse theorem, `invTopLow` (Theorem A′, with `vinogradov2`
    = Lemma V′ and `invTop_two`): (a′, e′, c′, f′) = (3, 2, 13, 4), (25, 10, 39, 14), (117, 42, 141, 50) for d = 2, 3, 4
    against the written (6, 2, 16, 6), (31, 10, 74, 26), (129, 42, 403, 134): a, c, f smaller, e the same (the
    comparison is not a Lean statement); g = 8, 34, 134; separate 2^23, 2^93, 2^379.
  - **Stage 3, `low_C_dy`:** dyadic arcs; g = e′ + f′ = 6, 24, 92; separate 5·2^(2a′ + c′ + 4) ≤ b.
- **Thresholds** (least ln b allowed by the first hypothesis; claimed = evaluated by the audit from the Lean
  hypotheses, `PUSH24/T/digitsum-low/audit/numbers.py`, every entry to two decimals), at k = 4 and, in brackets, the infimum as k → ∞
  (not attained):

  | stage | d = 2 | d = 3 | d = 4 |
  |---|---|---|---|
  | packages of 2026-12-11 (B₀(d)) | 151.38 | 946.23 | 5650.73 |
  | S1 | 54.19 (37.18) | 362.04 (255.75) | 2243.21 (1610.29) |
  | S2 | 40.49 (27.63) | 251.25 (176.69) | 1278.67 (914.20) |
  | S3 | 27.64 (18.75) | 163.96 (114.62) | 824.24 (587.15) |

- **How.** Design `PUSH24/T/BLUEPRINT-T.md` (one Fable designer, 42 minutes, back 02:54 UTC; kill criterion, a gain
  under ×1.5 in ln B₀, not met). Independent paper check `PUSH24/T/CHECK.md` (one Opus reader, 02:54–03:20 UTC,
  scripts `PUSH24/T/check2/`): all three stages sound, no ERROR; 76,901 adversarial instances of Lemma V′, 230
  sums for Theorem A′₂, 432 parameter sets at bases that are not powers of 2, 0 failures; one slip that matters
  (the blueprint's tables rounded to nearest, so never into Lean unrounded) and two thin justifications
  supplied. Skeleton T0 (03:04–03:15, 57 theorems, 50 `sorry`); eight Opus legs on eventeo, up to six at once: T1
  `Params` (03:16–03:26), T23 `Flat`, `Main` (03:17–03:24), W1 `Vinogradov2` (03:22–03:31), D2 `Dyadic/Big`,
  `Generic` (to 03:32), D1 `Dyadic/Level` (03:26–03:35), W2 `Quadratic` (to 03:36), W3 `Expo2`, `Main`
  (03:33–03:41), D3 `Dyadic/Main` (03:36–03:48). **No statement or definition was changed by any leg.**
- **Audit TA** (a fresh agent, 03:49–04:15 UTC; `PUSH24/T/digitsum-low/AUDIT.md`, evidence `audit/`): rebuild from
  the mirror (sha256 equal to the integration head `667bc6d`; dependencies identical to the audited mirrors),
  exit 0, 18,340 jobs, nothing of Mathlib compiled; 13 statements on the three standard axioms; no forbidden
  construct; the definitions read from `#print` and the D rows recomputed (316 and 1119 also in Lean); all nine
  thresholds re-evaluated; non-vacuous for P = X^d at the least power of 2 and of 6 above each threshold
  (|ϑ| ≤ 0.025; for example stage 2, d = 2, b = 2^59 from w ≈ 1.1·10¹¹). **No ERROR; two GAPs:** **G1**, the
  theorems are the explicit form only: the range of w is the two hypotheses W ≤ w and (C + 1)D/√w ≤ 10⁻³ (D grows
  linearly in k and in A); there is no case "w ≥ b suffices", no ∀ε∃m₀ and no tendsto statement in Lean (the
  asymptotic theorem follows on paper for fixed b, P, C, not in Lean). **G2**, the thresholds are the k = 4 values;
  the least ln b decreases strictly in k with an infimum that is not attained, and D ∝ k, so a smaller base costs
  a later range of w; the separate 2-power hypothesis is implied numerically by the first for every k ≥ 2 and
  d ≤ 8, but not in Lean: the theorems carry it. (G1 closed by LOW.2; the separate hypothesis is discharged in the corollaries of LOW.2 and LOW.3.)
- **Verdict.** In Lean, the explicit local limit theorem for the digit sum of P(n) now holds from ln b ≥ 27.64,
  163.96, 824.24 (d = 2, 3, 4, k = 4), with the range conditions and the separate hypothesis as above; squares in
  base 2^64 are covered (stage 2 at k = 4). [J] Bases 2 and 10 stay out of reach of the method (the design's heuristic floor, BLUEPRINT-T §1.8).

## BX.4 Below exhaustive, round 4: six lenses and an outside consultation, all closed (2026-12-12 02:32–03:54 UTC; ivory; `PUSH24/X/BRIEF.md`, `PUSH24/X/X1` … `X6b`, `ADVISOR/2026-12-12-subexp.md`)

- **Set-up.** One explorer per lens, each obliged to end with an exact probe or a proof of failure against
  `PUBLIC/DEAD-ENDS.md`, with tools the earlier rounds lacked (the exact finite Fourier expansion of a digit
  event, the inverse theorem for cubic sums with explicit exponents, the prescribable low digits). Bar for a
  structural gain: ×1.3.
- **X1, lattices** [M]: fails. A lattice call finds a planted root only when the prescribed block is about 3u
  digits (squares) or 5–6u (cubes) for u unknown digits; 232 of 232 pairs tested lose, by ×1.3–11
  (`PUSH24/X/X1/NOTES.md`).
- **X2, the two ends together** [P/M]: fails. Every batch test on the bilinear structure is one digit tree
  deepened by k levels; ×1.000 against the best-shaped overlap join at bases 10–25 (`PUSH24/X/X2/NOTES.md`).
- **X3, carries as a finite machine** [P/M]: fails. Beyond a tree node only the next digit's coset of
  gcd(2a₀, b) or gcd(3a₀², b) is known; it removes 1.8 % and 0.7 % of pairs at bases 64 and 65 in a model
  (`PUSH24/X/X3/NOTES.md`).
- **X4, counting without visiting with the exact expansion** [P/M]: fails. No main-term-plus-sizes bound can
  certify an empty subtree; an exact truncation needs 10³–10⁹ times more frequencies than the subtree has points
  (`PUSH24/X/X4/NOTES.md`).
- **X5, where the odds are** [M]: fails. Production's fields at bases 64 and 65 differ by at most about 1 %;
  reordering by leading digits gives ×1.01–1.02 on a first pass for +7.7 % on the whole base
  (`PUSH24/X/X5/NOTES.md`).
- **X6 and X6b, top certificates on root cells** [M]: sound and outside the view model, but fails by the rule fixed
  beforehand: the best hybrid order keeps ×1.136 fewer words on 25 whole base-64 slices against the ×1.15 line;
  without reordering ×1.077 (a small optimisation, not a structural gain) (`PUSH24/X/X6/NOTES.md`,
  `PUSH24/X/X6b/NOTES.md`).
- **Outside consultation** (an outside model, two turns, $1.69; `ADVISOR/2026-12-12-subexp.md`, tests
  `ADVISOR/2026-12-12-subexp-tests/`) [P/M]: resonant progressions and denominator indexes; its lemmas verified
  exactly, then closed by its own overlap-exchange argument: k extra certified digits per low entry compete with
  b^⌈k/2⌉ (deepening the low tree), not with the completions avoided; cheap runs only on a cone of 123 of
  1.15·10⁶ low residues at base 40. Kept as the benchmark for future certificate ideas.
- **Framing of conjecture 2** (from the consultation; a model-based remark, not a proof): the known methods cost
  N_b·e^(−cb), not b^(L/2) (base 64: 10^18–10^19 against N = 10^22.6 and b^(L/2) = 10^11.7); under the uniform-digit
  model the expected number of nice numbers exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal
  statement cannot hold there; meaningful targets are a larger c (limits 0.187 for plain pair testing, 0.478 for
  ideal reporting, I(u) = u + (1 − u)ln(1 − u)) or a cost far below the pair count at bases 60–200.
- **Verdict.** Line X closed: six lenses and the consultation, seven rows in `PUBLIC/DEAD-ENDS.md` §1. Nothing
  below exhaustive search; a negative for these approaches as tried, not a theorem about all methods.

## LADDER.1 Conjecture 10's statement for every even base, and exact balance among m blocks of the alphabet, proved in Lean 4 and audited (2026-12-12 02:19–03:53 UTC; eventeo; `PUSH24/L/ladder/`)

- **What** (in the audit's words, `PUSH24/L/ladder/AUDIT.md` §3). Package `ladder` (library `Ladder`, 3,031 lines
  in ten modules) on `conj10`, `weyl-top`, `digitsum-crude` and the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`:
  - **`conj10_even`:** there are a real c > 0 and a natural B such that for every natural b with 2 ∣ b, b mod 5 ≠ 1,
    b ≥ B: c·|A_b|/√b ≤ #{n ∈ A_b : lowHalfCount(b, n) = b/2}, through the imported `Niceness.A` and
    `Niceness.lowHalfCount`. c = 1/8 and B = 2^80000 are the proof's witnesses, not in the theorem's type (GAP 1);
    the explicit form is **`main10_even`**: for b ≥ 2^80000, 2 ∣ b and any `Setup b w₂ w₃ N₁ M`,
    #{t < M : Cong}/(8√b) ≤ #{t < M : Cong ∧ Scnt = b/2} (zero-padded digits, no b mod 5 hypothesis). The audit
    derived `Niceness.conj10` from `conj10_even` in Lean in four lines.
  - **`mainJ_r`, `mainJ`, `mainJ_lower`:** for m ≥ 2, m ∣ b, (m(⌊log₂ b⌋ + 5))^447 ≤ b and a `Setup` interval, with
    C = #{t < M : (b − 1) ∣ n² + n³}, X the number of those t for which every block c < m of b/m consecutive
    labels receives exactly b/m of the w₂ lowest digits of n² and the w₃ lowest of n³ (zero-padded),
    P = b!/((b/m)!^m·m^b) and D = (37548(m + 4) + 2)(⌊log₂ b⌋ + 1): |X − C·P| ≤ 2(m(4D)²/b)·C·P, and
    C·(m!/(2m^m))/√(b^(m−1)) ≤ X. C and X count the congruence set of an interval, not A_b, and b need not be even
    (GAP 2); the stated D is `mainJ_r` at r = 446 (`mainJ_r`: 1 ≤ r ≤ 446, D = (84(m + 4)(r + 1) + 2)(⌊log₂ b⌋ + 1)
    under (m(⌊log₂ b⌋ + 5))^(446(r+1)) ≤ b^r; GAP 4).
  - **`theoremJ_A`:** for m ≥ 2, m ∣ b, 2 ∣ b, b mod 5 ≠ 1, (m(⌊log₂ b⌋ + 5))^447 ≤ b:
    (m!/(2m^m))·|A_b|/√(b^(m−1)) ≤ #{n ∈ A_b : every block receives exactly b/m of the digits of n² and n³}. The
    lower bound only, through A_b; it needs b even (GAP 3).
- **Range.** (m(⌊log₂ b⌋ + 5))^447 ≤ b allows m = 2ʲ up to j ≈ k/447 at b = 2ᵏ, against k/2328 in the written
  Theorem J (C10J.1), and any m dividing b; the smallest admissible ⌊log₂ b⌋ is 6064 (m = 2), 6356 (m = 3), 6562
  (m = 4). Two arguments compiled in the design give the wider range: any κ < 1 in the level sum, and the cube's
  arc from the top coefficient alone.
- **How.** Design `PUSH24/L/BLUEPRINT-L.md` (one Fable designer, 67 minutes, back 03:19 UTC; scratch package with
  36 lemmas proved; the third rung, the digit sum in this frame, left out: about 550 more lines for a weaker error
  than the written one). Skeleton S0 (03:19–03:27; ten modules, 52 `sorry`); six Opus legs on eventeo: M1 `Even`
  (03:28–03:36), M6 `ParamsJ` (to 03:39), M2 `ExpandL`, `Blocks` (to 03:42), M3 `CompareL` (to 03:44), M7 `MainJ`
  (to 03:46), M5 `CountJ` (to 03:48). **No statement was changed by any leg.**
- **Audit** (a fresh Opus agent, build 03:49–03:50, report 03:53 UTC; `PUSH24/L/ladder/AUDIT.md`, evidence
  `audit/`): rebuild from the mirror (sha256 of all 16 tracked files equal to the integration head `563008a`;
  pinned clone clean), exit 0, 18,350 jobs, only the `Ladder` targets built; 66 `#print axioms` lines, standard
  axioms only; no forbidden construct; nothing declared in `Niceness`; non-vacuous: (m, b) = (2, 2^6101),
  (3, 3·2^6400), (4, 2^6701) satisfy every hypothesis (`decide +kernel`), and the hypotheses force the relative
  error 2m(4D)²/b ≤ 1/2. **Every claimed theorem proved; no ERROR; four GAPs of wording** (above).
- **Verdict.** Conjecture 10's statement holds in Lean for every even base with b mod 5 ≠ 1 (not only b = 2ᵏ).
  Exact balance among m blocks is proved in Lean two-sided over the congruence set of an interval, and as a lower
  bound over A_b, with a wider range of m than the written Theorem J. Not proved: the two-sided estimate through
  A_b; anything about A_b for b ≡ 1 mod 5.

## LEAN610.6 The conjectures repository's own `conj6` (existence form) proved in Lean 4 and audited, from the base 2^100 on (2026-12-11 22:46 – 2026-12-12 01:35 UTC; eventeo; `LEAN610/conj6/`)

- **What.** `theorem Conj6.conj6_holds : Niceness.conj6`, his statement imported unchanged from
  danstoyell/nice_numbers_research at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`: ∃ θ > 1 − e⁻¹, ∃ B, ∀ b ≥ B
  admissible, ∃ n ∈ I_b with θ·b ≤ distinctLetters b n. Proved through `T6`: **B = 2^100, θ = 633/1000, every b ≥ B
  with b mod 5 ≠ 1** (b mod 4 ≠ 3 is not used). Package `conj6`: 2,756 lines, 13 modules (`Bridge`, `Params`, `Lead`,
  `Digits`, `LinCong`, `Greedy`, `Fourier`, `ExpSum`, `Phase`, `Resonance`, `Equi`, `Bonferroni`, `Main`), on
  `WeylTop` and a few lemmas of `DigitSumCore`.
- **The mathematics is new in its second half.** The design (`LEAN610/BLUEPRINT-6.md`, 16,900 words, one Fable
  designer continuing a first designer's drafts, 66 minutes) keeps the written proof's greedy low digits and
  Bonferroni of order 4 and replaces the equidistribution (written: Weyl differencing, an explicit divisor
  bound, Fejér smoothing, a window ladder, a finite list of resonances against a greedy tree) by: D1 roots with
  one leading digit; D2 exponential sums of a cubic phase with rational coefficients through `WeylTop.invTop`
  (a large sum forces 1 ≤ Q ≤ 2^68·δ^−22 clearing the denominators; no divisor bound, hence B = 2^100 against
  about 2^16000); D3 the exact finite Fourier expansion of a digit event on ℤ/b^(t+1), weights of ℓ¹ norm ≤ b²
  vanishing at non-zero frequencies divisible by b; D4 a free prefix of λ = 800(⌊log₂ b⌋ + 1) digits chosen by
  averaging, resonances as congruences modulo b^λ. The method gives 0.6386·b − O(log b); `numerics` proves 0.637; the final statement uses θ = 633/1000, with room.
- **Checked on paper before any proving** (an independent Opus reader, 10 minutes, no Lean;
  `LEAN610/BLUEPRINT-6-CHECK.md`, experiments `LEAN610/check6/`): the four departures sound; four one-line
  reasons supplied (J1–J4); exact experiments that could have failed: lengths for every b ≤ 6000; 776 greedy
  completions (b divisible by 2, 3, 5, 6, 30 included); the Fourier facts for b ≤ 12; the resonance statements
  on 548,010 frequency vectors; the final bound at 128 bases from 2^100 to 2^1000.
- **How.** Skeleton S0 (11 minutes: 21 definitions, 66 statements, 43 open, the bridge `conj6_of_T6` already
  proved); seven Opus legs, two at a time: S1 `ExpSum` (12 min), S2 `Fourier` (9), S4 `Digits`, `LinCong`,
  `Greedy` (10), S3 `Phase` (12), S5 `Resonance`, `Equi` (14), S6 `Lead`, `Bonferroni`, `Params` (14), S7 `Main`
  (15). About 2.4 million subagent tokens with the design and the paper check. **No statement of the skeleton
  was changed by any runner**; the three internal statements of the final assembly that the skeleton's runner
  had to write himself were proved as they stood; the assembly found no proved module too weak. My checks
  after every hand-back and at the end: no `sorry` in code, no forbidden construct, nothing in his namespace,
  his package at the pinned commit with a clean status, `#print axioms conj6_holds`: the three standard ones.
- **Audit A6** (a fresh Opus agent, 19 minutes; `LEAN610/conj6/AUDIT.md`, evidence `LEAN610/conj6/audit/`): rebuild
  with his repository fetched fresh; byte-for-byte identity with an independent clone; unchanged upstream; the
  theorem's stored type is his constant; the proof term is `conj6_of_T6 T6_holds`; 191 `Niceness.*` constants
  all from his modules; his statement agrees with his prose and is not trivially satisfiable; `theta_ok` from
  Mathlib's `exp_one_lt_d9`; toy checks in Lean at base 10. The audit's checklist was met.
- **Verdict.** The existence form of conjecture 6 is closed in the sense of its author's repository, and the
  theorem itself is stronger than the written one in its threshold (2^100 for about 2^16000) at θ = 0.633 for
  0.635. **The new equidistribution argument has no human-readable write-up beyond the design document**; it
  has been checked by one AI reader on paper and by Lean's kernel. With LEAN610.10 both packages are done.

## LEAN610.10 The conjectures repository's own `conj10` proved in Lean 4 and audited (2026-12-11 22:46 – 2026-12-12 00:22 UTC; eventeo; `LEAN610/conj10/`)

- **What.** `theorem Conj10.conj10_holds : Niceness.conj10`, his statement imported unchanged from
  danstoyell/nice_numbers_research at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (a pinned Lake dependency):
  ∃ c > 0, ∃ B, ∀ b = 2ᵏ (k ≥ 3, 4 ∤ k), b ≥ B: c·|A_b|/√b ≤ #{n ∈ A_b : exactly b/2 digits of n², n³ below b/2}.
  Proved with c = 1/8, B = 2^80000. Package `conj10`: 2,671 lines, 11 modules (`Basic`, `Bridge`, `Weyl2`, `Local`,
  `Expand`, `Transfer`, `Compare`, `Invert`, `Binom`, `Params`, `Main`), on `WeylTop` and `DigitSumCore`.
- **How.** The design `LEAN610/BLUEPRINT-10.md` (24,600 words, one Fable designer, 40 minutes, after a first
  designer was cut off by a session authentication failure; `conj10_holds` compiled from the main theorem and
  the bridge already in the design's scratch package); skeleton S0 (10 minutes; 24 definitions, 92 statements,
  76 open); six Opus legs, two at a time: T1 `Weyl2` (11 min: `invTwo : InvTwo 257 84 707 232`, both top
  coefficients of a cubic Weyl sum from `invTop` by a finite Fourier expansion and Abel summation), T5 `Compare`
  (12), T3 `Local`, `Expand` (11), T2 `Basic`, `Bridge` (7), T4 `Transfer`, `Invert`, `Binom` (11), T6 `Params`,
  `Main` (11). About 1.9 million subagent tokens with the design. **No statement of the skeleton was changed by
  any runner; no bridge lemma was false.** My checks after every hand-back, and at the end on eventeo: 0 `sorry`,
  no forbidden construct, nothing in his namespace, his package at the pinned commit with a clean status,
  `#print axioms`: the three standard ones.
- **Audit A10** (a fresh Opus agent, 10 minutes; `LEAN610/conj10/AUDIT.md`, evidence `LEAN610/conj10/audit/`):
  rebuild from the mirrors with his repository fetched fresh; `diff -r` of Lake's copy against an independent
  clone at the pinned commit: identical; upstream `Statements.lean` and `Basic.lean` unchanged at HEAD
  `8849265`; the theorem's stored type is literally `Niceness.conj10`; all 227 `Niceness.*` constants come from
  his modules; his statement agrees with his prose; content: |A_b| ≥ b/2 > 0 (`card_cong_lower`); toy checks at
  b = 8 in Lean (I₈ = {16..22}, A₈ = {20, 21}, balanced: {21}). The audit's checklist was met.
- **Departures from the written proof** (`DAN12/C10/PROOF.md`), each proved on paper in the design first: I_b
  through sixth powers; the congruence by additive characters modulo b − 1; the two-coefficient inverse theorem
  from Theorem A; the low-half local factor through base b/2; dyadic rationals through the core's b-smooth
  dichotomy; natural-number levels; inversion on ℤ/(b + 1); C(2m, m)²·4m ≥ 16ᵐ instead of Wallis.
- **Verdict.** Conjecture 10 is closed in the sense of its author's repository: his Lean statement is proved.
  Second of the twelve proved here against his own statement (after `conj7`). Noted, not pursued
  (`LEAN610/IDEAS.md`): the same proof would cover every even base with b mod 5 ≠ 1; B = 2^60000 with one sharper lemma. (Done the same day: LADDER.1, `Ladder.conj10_even`.)

## LEANC.X Theorems B and C exactly as written proved in Lean 4 and audited: the whole digit-sum theorem is machine-checked (2026-12-11 18:43–20:50 UTC; eventeo; `LEANC/digitsum-exact/`)

- **What.** Lake package `digitsum-exact` (library `DigitSumExact`, 15 modules, 4,107 lines) on the generic core
  of `digitsum-crude` and on `weyl-top`: `theoremB_i`, `theoremB_ii`, `theoremB_iii`, `theoremB_bracket` (§0.3);
  `theoremC`, `theoremC'` (any H), `theoremC_large` (the Remark), `theoremC_tendsto`, `theoremC_gaussian` (§0.4);
  `U_gaussian`, `epsU_le` (Lemma 8.1, with interval integrals and the Gaussian Fourier transform);
  `Threshold` (x₀, B₀), `Lambda` (λ_b), `Params` (the eight standing inequalities, `exact_coreHyp`), `Eadd`,
  `Edge` (§9.3), `Range` (§10.2); `Numbers` (§11: 19 statements, the thresholds for d = 2…6 to two decimals,
  the parameter tables, D = 228 and 370, W_low at 2^1366 and 10^411, the least powers, `theoremC_d3`); and my
  addition `Headline`: `digit_sum_local_limit` and `digit_sum_local_limit_gaussian` (for fixed b ≥ B₀(d), P, C:
  |count − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s) for all large m and all s with |s − c_w| ≤ C·b·√w; and with the
  Gaussian density).
- **How.** Skeleton X0 (14 minutes: 17 definitions, 67 statements, with a clause-by-clause comparison of the final
  statements against §0.3, §0.4), then six Opus legs in linked clones, two at a time: X1 the local limit theorem
  (29 minutes; the design's riskiest module), X2 thresholds, λ_b, parameters, error bound (23), X3 edge average
  and Theorem B (38), X4 range and Theorem C (33), X5 the numbers (22; every one certified by `norm_num` with
  rational bounds, the module compiles in ten seconds), X7 the headline corollaries and the README (10). About
  1.8 million subagent tokens. **No statement of the skeleton was changed by any runner**; every written
  inequality of Lemma 7.4, §9.3, §9.4, §10.2 is true in Lean as written; no number of §11 was found wrong.
  My checks: `sorry` counts and forbidden constructs after every hand-back; at the end 0 `sorry`,
  `lake env lean Check.lean` with the three standard axioms for 31 statements; the compiled `theoremC` and
  `digit_sum_local_limit` read against the written statement and my own.
- **Audit X6** (a fresh Opus agent, 21 minutes, 288k tokens; `LEANC/digitsum-exact/AUDIT.md`, artifacts in
  `LEANC/digitsum-exact/audit/`): rebuild of the three packages from the mirrors, exit 0; 34 statements on the
  standard axioms; Theorem B, Theorem C, the Remark and Lemma 8.1 equivalent to the written text clause by
  clause (the η clause of Theorem C, `theoremC_gaussian`, `theoremC_tendsto` stronger); `params` against §0.3
  symbol by symbol: no discrepancy; every number recomputed in Python: agreement; hypotheses of `theoremC`
  discharged in Lean for P = X³, b = 2^1366 in both cases; headline statements true and non-trivial, with one
  caveat for the reader (an empty window at C = 0 when w(b − 1) is odd). No Lean counterpart: the "≈"
  approximations, x₀ beyond two decimals, some intermediate remarks of §11.
- **Verdict.** The exact package meets its definition of done; with it Theorem A, Theorem C with cruder numbers, and Theorems B and C as written are all in Lean. Total: about 10,300 lines of Lean in three packages (1,000 + 5,200 + 4,100), one design document
  of 20,000 words, 21 agent legs (1 Fable, 20 Opus), about 5.5 million subagent tokens.
- **What this changes.** The digit-sum theorem of `DAN12/C10U/PROOF.md` no longer rests on AI readings of a long
  written proof. Left for a human: to read the Lean statements and the definitions they use, and the question
  of priority.

## LEANC.C The digit-sum theorem with crude constants proved in Lean 4 and audited: the generic core and `crude_C` (2026-12-11 17:13–19:13 UTC; eventeo; `LEANC/digitsum-crude/`)

- **What.** Lake package `digitsum-crude` on top of `weyl-top` (Lean v4.36.0, Mathlib v4.36.0), 5,202 lines:
  library `DigitSumCore` (15 modules: the product formula for digit-product functions, the local factor φ with
  ρ = 24/25 and τ = 1/(b + 1) for b ≥ 10, the envelope, arc mass, the transfer from Theorem A, the dichotomy for
  rationals with b-smooth denominators, the law U_N, the model and its exact inversion on ℤ/(w(b − 1) + 1), the
  comparison, the generic Theorem B: `core_main`, `core_B`, `core_rel` under a structure `CoreHyp` of
  inequalities between naturals, with Theorem A as the hypothesis `InvTop d a e c f`) and library `DigitSumCrude`
  (symmetry, unimodality, moments, maximum and flatness of U_N by finite sums only; the crude parameters;
  `crude_C`; `crude_C_tendsto`).
- **Statement of `crude_C`.** d ≥ 2, g = 2e_d + f_d, b ≥ 2^(2g(2⌈log₂ g⌉ + 3)) and b ≥ 2^(2a_d + c_d + 4) (2^220, 2^1380,
  2^8284 for d = 2, 3, 4), P ∈ ℤ[X] of degree d, 1 ≤ ℓ ≤ b^a′, P ≥ 0 on ℕ, |γ_i| ≤ H, m ≥ (dH)², w = digits of P(m),
  D = 2g(⌊log₂ b⌋ + 2)(a′ + max(1, ⌈log_b w⌉) + 5), w ≥ 10¹²D², 25(2s − w(b − 1))² ≤ b²w: the count over
  {m₁, …, m₁ + m − 1}, m₁ ≤ 1, equals m(b − 1)ν(s)U_w(s)(1 + ϑ) with |ϑ| ≤ 4·10⁵·D/√w; (b − 1)ν = R_P(1 + η),
  |η| ≤ (b − 1)/m; count 0 when R_P(s) = 0.
- **How.** A relay on eventeo, each runner in its own clone with the Mathlib directory linked: the design
  (`LEANC/BLUEPRINT.md`, one Fable agent, 72 minutes, 560k tokens); skeleton C0 (13 minutes: 42 definitions,
  111 statements, 99 `sorry`); then eight Opus legs, two at a time: C1 `Compare`, `Generic` (27 min), U1 the four
  uniform-sum modules (27), C2 `Dist`, `Fourier`, `Arc` (12), C3 `Uniform`, `Model` (17), C4 `Phi`, `Envelope`
  (19), C5a `Basic`, `Residue`, `PolySize` (14), C5b `Smooth`, `Transfer` (11), C6–C8 `Params`, `Main` (33).
  About 2.0 million subagent tokens for the proofs, 0.56 million for the design. Every hand-back checked by me
  on eventeo (`sorry` counts, forbidden constructs, at the end `lake env lean Check.lean`: the three standard
  axioms for ten statements).
- **What the relay found in the design.** Two statements false as printed (a missing range clause in
  `chiJ_expansion`, `chiMod_coeff`) and five missing positivity hypotheses, all caught by the skeleton's runner;
  after that **no statement was changed by any runner**: the structure `CoreHyp` and every interface held. The
  nine departures from the written proof (D1–D9) went through as written or by shorter routes (the arc lemma
  with constant 1; the envelope sum without parity cases).
- **Audit C9** (a fresh Opus agent, 9 minutes, 197k tokens; `LEANC/digitsum-crude/AUDIT.md`, artifacts in
  `LEANC/digitsum-crude/audit/`): rebuild of both packages from the mirrors in its own root, exit 0, no Mathlib
  file compiled; axioms standard; `crude_C` and `Dcr` character for character the blueprint's Appendix B;
  against the written Theorem C: weaker by design (window b√w/10; thresholds; w ≥ 10¹²D²; D; no Gaussian form),
  not comparable in the error term (smaller than the written one once w > 2.3·10⁶² at d = 2, b = 2^220),
  stronger in needing no a′ ≤ log₂ b; nothing vacuous (P = X², b = 2^220: g = 10, D = 26,640, w ≥ 7.1·10²⁰,
  ϑ ≤ 0.38); toy checks compiled in Lean (`dsum`, `U 2 2 1 = 1/2`, `U 3 2 2 = 1/3`, `RP 4 X² 1 = 2`,
  `RP 11 X² 3 = 0`, `nu`); thresholds recomputed.
- **Verdict.** The crude package meets its definition of done. My estimate was two to four weeks; it took two
  hours from the design's arrival. What a human now has to trust for this theorem: Lean's kernel and Mathlib,
  and that the Lean statement and its definitions (about forty lines) say what is claimed.
- **Opportunities noted by the runners** (`LEANC/IDEAS.md`, unverified, for the research cycle): a lower base
  threshold at the price of a larger D (the exponent κ of condition (K)); the comparison needs only b ≥ 10;
  W_low about four times smaller; Lemma 10.1 from m ≥ max(2H + 1, H(d − 1)²); the elementary flatness bound
  works for any window below one standard deviation.

## LEANC.A Theorem A (the inverse theorem for the top coefficient, explicit exponents) proved in Lean 4 and audited (2026-12-11 16:03–16:44 UTC; eventeo; `LEANC/weyl-top/`)

- **What.** Lake package `WeylTop` (Lean v4.36.0, Mathlib v4.36.0): `WeylTop.top_coefficient_inverse` (d ≥ 1, real
  coefficients γ₀…γ_d, M ≥ 1, 0 < δ ≤ 1: |Σ_{m<M} e(P(m))| ≥ δM ⟹ ∃ 1 ≤ Q ≤ 2^(a_d)δ^(−e_d), ‖Qγ_d‖ ≤
  2^(c_d)δ^(−f_d)M^(−d)), with `expo` the recursion of `DAN12/C10U/PROOF.md` §0.2; `expE_closed`, `expF_closed`,
  `expo_table` (d ≤ 6, by `decide`), `expo_props` (g_d ≥ 10, f_d ≥ e_d, f_d ≥ d, e_d + f_d ≥ 8 for d ≥ 2).
  Modules: Basic 187, Expo 187, VanDerCorput 127, Vinogradov 120, Main 353 lines.
- **How.** One Opus formaliser (brief `LEANC/BRIEF-A.md`): 33 minutes, 271k tokens, nine local commits (skeleton
  with `sorry`s at 16:09; Lemmas 1.1–1.4 at 16:17; the induction at 16:28; Lemma 1.5 at 16:33). My check of the
  hand-back on eventeo: no forbidden word in any source; `lake env lean Check.lean` prints
  `[propext, Classical.choice, Quot.sound]` for the five statements; the main statement is the brief's.
- **Audit** (a fresh Opus agent, brief `LEANC/BRIEF-AUDIT.md`, 10 minutes, 144k tokens; `LEANC/weyl-top/AUDIT.md`,
  logs `LEANC/weyl-top/audit/`): rebuild of the mirror in its own checkout, exit 0, "Build completed successfully
  (18262 jobs)", no Mathlib file compiled; axioms as above; `expo` = the written recursion for every d ≥ 1 (proof
  by induction; Python agreement for d ≤ 40); every difference from the written statement equivalent (Q ∈ ℕ;
  γ : ℕ → ℝ; `δ⁻¹ ^ n` = (δ⁻¹)ⁿ; `distInt x = |x − round x|`); content at d = 2: γ₂ = 1/4, M = 4000, δ = 0.7 gives
  |S| = 2828.4 ≥ 2800, bound 0.0348 with Q ≤ 130, so 4 | Q (re-derived by me by hand).
- **Routes that differ from the written proof** (statements unchanged): d = 1 by the chord bound |e(x) − 1| ≥ 4‖x‖;
  f_{d−1} ≥ d − 1 from the recursion directly; Lemma 1.2 allows ε = 0. **Not proved:** the side remarks of
  Lemma 1.5 (which entry of each maximum is largest; closed form of g_d; monotonicity).
- **Opportunities noted** (`LEANC/IDEAS.md`): δ ≤ 1 is redundant in Theorem A; the d = 1 case has a factor 2 of
  slack that integer exponents cannot carry. Neither changes a threshold (for cubes the threshold is set by
  x₀(g), not by 2^(2a+c+4)).
- **Verdict.** Package A meets its definition of done. My estimate was one to two days; it took under an hour
  including the audit. Theorem A needed no analysis outside Mathlib's elementary library; the two packages for
  Theorems B and C do (a local limit theorem, product formulas, many numerical inequalities), so I do not scale
  their estimates by this ratio yet.

## C10U.1 One self-contained proof of the digit-sum theorem: written, read four ways, repaired (2026-12-11 14:45–15:22 UTC; ivory; `DAN12/C10U/`)

- **Why.** To have one self-contained proof and statement. The theorem was proved across seven files in layers of "used unchanged" and "replaced"
  (34,000 words). Done-criteria fixed first: `C10U/SKETCH.md`.
- **What exists.** `C10U/PROOF.md` (15,400 words; first version `PROOF-v1.md`): **Theorem A** (inverse theorem for
  the top coefficient of an exponential sum with a polynomial phase, explicit exponents, every degree),
  **Theorem B** (the local limit theorem for s_b(P(n)) on an interval of n), **Theorem C** (the final statement:
  for d ≥ 2, every integer b ≥ B₀(d), every P ∈ ℤ[X] of degree d with leading coefficient ℓ ≥ 1 and P ≥ 0 on ℕ, all
  0 ≤ n < m: the count of n with s_b(P(n)) = s is m·R_P(s)·U_w(s)·(1 + η)(1 + ϑ) in the central window, with explicit
  ϑ, η → 0; a remark gives the range w ≥ max(b, 2^a′) for any leading coefficient). Nothing is cited but classical
  facts (A0)–(A10) of its appendix. `check.py` (exit 0, 34 s) re-verifies every exact identity at toy size, the
  exponent arithmetic of Theorem A for d ≤ 6, every numerical inequality at extreme parameters, B₀(d) and the
  tables. No mathematics was added and no constant re-tuned.
- **Who did what.** Prover: one Opus agent, 21 minutes, 430k tokens, from my brief (statements fixed by me;
  `BRIEF-PROVER.md`). **Readings of the unified text:** (1) mine, every section line by line, every constant of
  §§1–11 recomputed: no error found; I passed one wrong decimal (15·ln 13.62) and four sentences that were false
  as written. (2) Cold checker A (Opus, 5 minutes, allowed to open only `PROOF.md`; analytic half, §§1–7): **no
  error and no gap**; own experiments (`checkA/`: Theorem A's arithmetic to d = 7, the arc lemma by brute force
  over 2,025 cases, the dichotomy at twelve bases, every rounded constant two digits further). (3) Cold checker B
  (Opus, 5 minutes, same rule; §§7–11 and the assembly): **no error and no gap in Theorems B and C**; three slips;
  own experiments (`checkB/`: exact U_N against the Gaussian at seven bases, the edge average on 400 instances,
  part (ii) in 60-digit decimals, the range grid, the lemma on m₀(P) over 136,440 cases). (4) Outside referee
  GPT-6.2 Astra, $1.01 (`ADVISOR/2026-12-11-c10u-referee.md`): all seven parts "correct"; "no missing specialist
  estimate or unverified substantive lemma hypothesis"; four sentences false as written on which nothing
  depends; notation collisions; a sharper remark (the cap on the leading coefficient can be replaced by
  w ≥ max(b, 2^a′)); a more careful description of the 2011 paper.
- **Slips the consolidation exposed in the sources** (none changes a theorem): `C10D/PROOF.md` used
  b²/(b² − 1) ≤ 1 + 10⁻¹⁰⁰ without a reason (true since ln b > 151) and took "x₀(g) ≥ 151" from a table for d ≤ 6
  (now proved for every g ≥ 10); a value I had inserted on 12-10 was rounded the wrong way (1.0234 for 1.0233…);
  `C10/PROOF.md` counted two rationals in an arc that holds one.
- **Repairs applied by me** (first version kept; script re-run, exit 0): the false sentences (the sum of a product
  envelope; the centred one-digit identity at non-zero integers; "=" for "≤"; the sign of a derivative below 7);
  the parameter 17Y renamed c_ρ; "b-smooth" defined for integers; laws on integer points; prerequisites (A0);
  bracketed test labels declared evidence, not premises; §0.6 quotes the 2011 problem and says what that paper
  proves; the remark with the explicit range; rounded values restated as inequalities.
- **Done-criteria** (`SKETCH.md`): (a) my reading, (b) two cold checkers, (c) outside referee, (d) repairs with
  the first version kept and the checks re-run: all met. Rule 3 (an error in a source that changes the theorem):
  did not occur.
- **What it still is not.** Read by a human; formalised; a statement below B₀(d), outside the window, or for
  integer-valued polynomials with rational coefficients. The constants of Theorem A cannot be tested at
  reachable sizes; its proof is two pages and was read by four readers.
- **Cost.** Subagents: three Opus (prover, two checkers). Outside model $1.01 (December $7.43 of $10).

## C10B.1 The digit-sum theorem in every integer base above the threshold, not only prime powers (2026-12-11 05:43–06:09 UTC; ivory; `DAN12/C10D/PROOF-ALLBASES.md`)

- **What was established (written, not in Lean).** Theorem S_P and Corollary S_P of C10D.1 hold for every integer
  base b ≥ B₀(d) (e^151.38, e^946.23, e^5650.73 for d = 2, 3, 4) with the same statement, except that the number of
  edge positions D becomes D_b = D + ⌈λ_b·K₁⌉ − K₁, λ_b = max over primes p | b of ln b/(v_p(b)·ln p) (1 for a prime
  power, log₂ b exactly when b ≡ 2 mod 4). At d = 3 (a′ = 0, A = 1): D_b = 167 + ⌈61λ_b⌉: 228 for prime powers, 370
  for powers of ten. The clean condition "w ≥ b" still suffices; for fixed b, D_b = O_b(ln w).
- **Why it is short.** `C10S3/PROOF-PRIMES.md` §1 had already audited every lemma for "any integer b"; the prime
  power is used in one lemma only, the dichotomy for a rational r of denominator ≤ b^K against the points J/(b − 1)
  (SP Lemma 6.3ᵖ). Its general form (Lemma 6.3^b): if r − J/(b − 1) has only primes of b in its denominator, bⁱr
  reaches J/(b − 1) modulo 1 from i ≥ λ_bK on (instead of K); otherwise ‖bⁱr − J/(b − 1)‖ ≥ b^(−K−1) for every i, with
  the same recurrence; at most one J is of the first kind (gcd(b, b − 1) = 1). Only the first index moves, so the
  middle positions must start at D_b ≥ λ_bK₁; every other inequality is monotone in D.
- **Kill criteria** (`C10D/SKETCH-ALLBASES.md`, written first). K1 (no other use of the prime power): passed, by
  the checker's audit and SP §1. K2 (the lemma by brute force at composite bases): passed twice
  (`C10D/check_allbases.py`: every reduced r and every J at 17 (b, K) pairs, strided at 4 more, 600,000 pairs,
  61 s; the checker's own program: 14 pairs exhaustively and bases up to 2310, up to 37 million pairs a run; no
  violation; the stabilisation index equals max_p ⌈⌊K·log_p b⌋/v_p(b)⌉ ≤ ⌈λ_bK⌉). K3 ("w ≥ b" survives): passed
  (the chain of §3; grid `[§C]`, margins ln(λ/10⁻³) ≤ −56, ln(W_low,b/w) ≤ −134).
- **Readings.** Written by me (the first proof in this line not written by a prover agent). One independent Opus
  checker that saw only the proofs (16 minutes, `C10D/check5/`): **"no error found"**; the audit of every step that
  uses arithmetic of the base; every constant of §3 recomputed; exact identities and the edge-aware model at
  bases 6, 10, 12, 15; three wording slips (O_b(ln w) for fixed b, not O((ln w)²); the worst-case number is a value
  at the threshold, not a bound; equality λ_b = log₂ b iff b ≡ 2 mod 4), repaired by me (`PROOF-ALLBASES-v1.md`
  kept). My brief asked the checker to prove the lemma before reading it, which it could not do since the lemma
  is in the file it had to read first; it derived the exact index independently instead. **No outside referee** (the extension is two pages and its one lemma is elementary).
- **What it is not.** A statement below B₀(d); a result any human has read; anything for the search.

## L7.10 Literature sweep #10, 2026-12-06 to 2026-12-11: the inverse theorem's statement is in Tao's notes; nothing found for the local limit theorem (2026-12-11 05:46–05:58 UTC; one Opus agent, 10 minutes; `L7/BRIEF-2026-12-11.md`, `L7/2026-12-11.md`)

- **Statement A (the top-coefficient inverse theorem of C10D, Part I): known in shape.** T. Tao, *254B Notes 1:
  Equidistribution of polynomial sequences in tori* (2010; *Higher order Fourier analysis* §1.1): Lemma 10 (the
  Vinogradov lemma), **Exercise 21 (the top coefficient only: a non-zero k ≪ δ^(−O(1)) with ‖k·α_s‖ ≪ δ^(−O(1))/N^s)**,
  Lemma 11 (all coefficients); the route is ours. I read the page myself (the three statements and the sentence
  "The above exercise only controls the top degree coefficient…"): confirmed. Explicit, ε-free exponents for every
  degree were not found; the classical explicit inverse theorems (Baker 1982, corrected 1992; Baker–Chen–
  Shparlinski 2024; Hu, arXiv:2609.02478) have exponent about d with N^ε losses and δ above a power of N.
  A Lean statement of the same theorem with unspecified constants was merged into TauCetiProject/TauCetiRoadmap on
  2026-12-01 (pull request 3267; verified by me through the GitHub API).
- **Statement B (the local limit theorem of C10D, Part II): not found**, for any degree ≥ 3, in any base; nothing
  from 2025–2026. For squares no written theorem over ℤ with a quotable main term was found (only a claim that the
  methods permit it, and Morgenbesser 2010 for ℤ[i], not read), so there is no published main term to compare with.
- **A lead, not verified:** the 2011 paper's own "q large" hypothesis may come from the same mechanism as ours (the
  L¹ norm of the digit function's Fourier transform is q^(o(λ))); to be read in the paper before any description
  of where our mechanism comes from.
- **Not read this week:** every source that is a PDF only (Green–Tao 2012, the Drmota–Mauduit–Rivat papers,
  Baker–Chen–Shparlinski). The agent's attempt to extract PDF text with `uv run --with pypdf` was declined by the
  harness; it stopped, and I have not tried another route.
- **Listings:** arXiv math.NT (195), cs.DS (137), cs.CC (89) for the week: nothing on digits of polynomial values
  or on joins. Mesa 26.3.2 (2026-12-09) fixes an RDNA4 code-generation bug: "aco/sched_vopd: fix
  independence checks. We must ignore potential byte offsets." (commit `1346a1a` on the 26.3 branch, read by me from
  the branch's log; Cc: mesa-stable, no Fixes tag, so every earlier stable version has it, 26.1.6 included); found
  through wrong results in an unrelated workload on an R9700. Our device tests passed on the RX 9070 XT at 26.1.6
  on 2026-12-03, so nothing suggests our kernels are affected. Dan's repository unchanged at `8849265`.
- **What changed here because of it:** Part I is now described as the explicit-constant version of a known
  statement, in `C10D/PROOF.md` (I.3), `DAN12/FOR-DAN.md`, and the Claude doc (rev 41).

## C1.0 Conjecture 1 at base 32: counter adapted and validated, prediction frozen, count launched on the M4 (2026-12-10 05:55–06:28 UTC; one Sonnet engineer, 33 minutes; `DAN12/C1/`)

- **What runs.** The pair-balanced level counts Q_j(32) for (n, n²): 338,267,855,850,524 candidates
  (n from 1,125,899,906,842,624 to 6,369,051,672,525,772, 11 + 21 digits, n ≡ 0 or 30 mod 31), in 720 restartable
  pieces, six processes at low priority on the M4, in a run directory there. Launched
  2026-12-10T06:17:55Z; after ten minutes 7.93 × 10⁸ candidates/s (7.6 ns per candidate per process), no error
  line; expected finish about 2026-12-15 05:00 UTC. Collect with `bash DAN12/C1/src/collect32.sh` (it deletes
  nothing on the M4); it has been tested on synthetic input only.
- **The counter** (`C1/src/pairs.c`, from C8's): sixteen 4-bit fields fill the 64-bit word. The argument the
  counter relies on (no field above 14 on the counted path) holds; the side argument of C8's README (a total
  below 2⁶⁴) does not hold at sixteen fields and is not relied on: every counted verdict is redone exactly
  (`C1/NOTES.md`). Base 16 has no candidates at all (no length split), so it cannot serve as a check.
- **Validation before the count** (`C1/README.md`, `C1/runs/`): bases 12, 14, 18, 20 in full against the Python
  reference, equal; base 24 in full (7,617,937,806 candidates) identical to C8's log line for line; base 32, five
  windows of 2.7 × 10⁸ candidates with every candidate through the exact path, on ivory and on the M4: no
  MISMATCH, equal checksums and histograms; one window of 2.1 × 10⁶ candidates against pure Python, equal. Not
  exercised at base 32: a root of level 0 or 1 (none fell in a window; same code as at bases 24–30).
- **Prediction frozen at 2026-12-10T06:17:20Z**, 35 s before the launch (`C1/model/pred_v3_b32.txt`, hashes in
  `pred_done_b32.txt`): Q₀ = 1,594.03, Q₁ = 96,475.39, m(m − 1)Q₀/(4Q₁) = 0.9914; total pair-balanced 15,132,298.
  My brief named `edge_model3.py` as the frozen model; that file was written after the base-30 count. The engineer
  froze the right one (`edge_model2.py 32 3`, the run behind base 30's prediction); the other gives the same
  numbers at the same setting (`model/check_model3_b32.txt`, checked by me). Rule 1 of `C1/SKETCH.md` corrected.
- **Verdict rules** (fixed before the count, `C1/SKETCH.md`): pooled last step over bases 30 and 32: deficit if
  ≤ 1 − 3σ, none at the level measured if within 2σ of 1. Nothing is known yet.

## C10D.1 The digit-sum local limit theorem for every degree and every integer polynomial; the cube threshold at e^946 (2026-12-10 05:50–06:26 UTC; ivory; `DAN12/C10D/`)

- **What was established (written, not in Lean).** `C10D/PROOF.md`. Part I, **Proposition W_d**: if
  |Σ_{0≤m<M} e(P(m))| ≥ δM for a real polynomial of degree ≤ d with coefficient γ_d at m^d (any M ≥ 1, 0 < δ ≤ 1), some
  1 ≤ Q ≤ 2^(a_d)·δ^(−e_d) has ‖Qγ_d‖ ≤ 2^(c_d)·δ^(−f_d)·M^(−d); (a, e, c, f) = (6, 2, 16, 6), (31, 10, 74, 26),
  (129, 42, 403, 134), (518, 170, 2087, 690) for d = 2…5; e_d = (2/3)(4^(d−1) − 1), f_d = (d − 1)e_d + 2d. Part II,
  **Theorem S_P and its Corollary**: for d ≥ 2, P ∈ ℤ[X] of degree d, leading coefficient 1 ≤ ℓ ≤ b^a′ (a′ ≤ log₂ b),
  P ≥ 0 on ℕ, prime power b ≥ B₀(d) = e^151.38, e^946.23, e^5650.73 (d = 2, 3, 4), m ≥ (dH)², w the digit length of
  P(m): #{0 ≤ n < m : s_b(P(n)) = s} = m·R_P(s)·U_w(s)·(1 + η)(1 + ϑ) in the window |s − c_w| ≤ C·b·√w,
  C ≤ 0.33√(ln w), with |ϑ| ≤ 25(C + 1)D/√w + 0.43w^(−1/3) + 1.48b^(−1/2)w^(−0.0465), |η| ≤ (b − 1)/m, for w ≥ b (or
  W_low ≤ w < b and (C + 1)D/√w ≤ 10⁻³); 0 when R_P(s) = 0. At d = 3, a′ = 0: D = 228 (was 1874) for w ≤ b,
  ≤ 67.6·log_b w + 190.1 beyond; W_low(1, b) = 456 + 63⌈88.77·log₂ b⌉. It contains C10F.1's statement.
- **Whose idea.** Mine, this morning, from re-reading S3 §4 and §7 and C10 §4: (1) the polynomial enters the cube
  proof only through the transfer lemma; (2) that lemma uses only the top coefficient, while the constants 78 and
  232 it quoted are those of the second coefficient (Step 4 of C10 Proposition 4.5); Steps 1–2 give an induction
  on the degree for the top coefficient (`C10D/SKETCH.md`, with kill criteria K1–K4; my recursion
  `C10D/director_w.py`: f = 8, 36, 176, thresholds e^190, e^1190, e^6895). The prover's: Dirichlet's lemma in the
  small-M case, which lowers f_d by e_d (thresholds e^151, e^946, e^5651); the parameter τ₁ that keeps the edge
  mass under control for large leading coefficients; the lemma m₀(P) = (dH)². Two numbers in my sketch were
  mis-evaluated (e^152, e^6600 for my own recursion) and are corrected there with a note.
- **Probe before the prover** (`C10D/probe.py`, `probe_1.out`–`probe_3.out`; 400,000 random n per case): no
  off-lattice value in any case; with E edge digits kept at each end and the middle uniform, the total-variation
  distance from the sample falls toward the sampling noise as E grows for nine (base, P) cases, degrees 2–5,
  bases 6–27, non-monic and composite included (table in `SKETCH.md`); one row measured nothing (an interval of
  4,915 integers) and is marked so.
- **Readings.** Prover: one Opus agent, 18 minutes, 304k tokens. **Mine:** Part I line by line against my own
  derivation (every exponent, both hypotheses of Lemma 4.1, the table to d = 4 by hand); every changed inequality
  of Part II recomputed (parameters at d = 2, 3, 4; items 1–7; E_small, E_big; §8.4 at D ≥ 60; (iii); m₀(P); the
  Corollary's chain); my own list of every place where S3, SP, NX use a numerical size: no error found. **I did
  compute the logarithmic derivative in II.7, saw that it is negative only from x > 5, and did not record that
  the text said "x ≥ 4"**: the referee did. **Outside referee** GPT-6.2 Astra, $1.01
  (`ADVISOR/2026-12-10-c10d-referee.md`): Part I "correct"; Part II correct with two numerical arguments to
  repair (D ≥ 60 was only true for the table's exponents, the abstract input allowed D = 54; the derivative
  claim); the audit "correct for the imported analytic steps", with S3 §8.5's two base-dependent facts to
  re-justify; the corollary's cap a′ ≤ log₂ b made explicit; a qualified answer to the 2011 problem (prime-power
  bases, ℤ[X], the central window, effective). **Independent checker** (one Opus agent that saw only the proofs,
  7 minutes, `C10D/check2/`): **"no error found"**; re-derived the induction before reading it (same recursion);
  Table I to d = 7 in exact integers; the audit list ("no place is missed"); the same D = 54 slip; adversarial
  polynomials (bX³, (b − 1)X² + 1, non-monotone); exact identities at bases 3–9 to 6·10⁻¹³; exact laws over 10⁵
  values. (It wrote one scratch file with a shell heredoc instead of the file tool and said so.)
- **Repairs applied by me** (`PROOF-v1.md` kept): Input W requires e + f ≥ 8; r from the exact bound; S3 §8.5's
  two facts re-justified; "decreasing for x > 5"; "degree at most d"; the table's rounding directions
  (1.14·10¹² → 1.141·10¹²; W_low 7,634,859 at the exact threshold, 7,634,922 at the rounded one); a remark for
  leading coefficients above b^⌊log₂ b⌋; II.8's grid ratios marked as observations. `check.py` re-run by me before
  and after: exit 0.
- **Kill criteria.** K1 (induction closes): passed. K2 (no lower coefficient, coprimality or monotonicity
  needed): passed, confirmed by both outside readings. K3 (agreement with `C10S3/PROOF-NX.md` at P = X³): passed
  (same statement, smaller constants). K4 (probe): passed before the prover started.
- **What it is not.** Read by any human; in Lean; a statement about bases below e^151 (d = 2), e^946 (d = 3) or
  about bases that are not prime powers; about integer-valued polynomials with rational coefficients; about the
  tails; anything that changes the search.
- **Cost.** Subagents: one Opus prover, one Opus checker; outside model $1.01 (December $6.42 of $10).

## C10F.1 The digit sum of cubes in a fixed base, prime-power bases, and all n ≤ m (2026-12-09 05:42–06:23 UTC; ivory; `DAN12/C10S3/`)

- **What was established (written, not in Lean).** (1) `PROOF-PRIMES.md`: Theorem S₃ holds for every prime power
  b = pʲ ≥ B₀ = e^10812.159… = 2^15598.648… (same parameters and constants; "dyadic" becomes "denominator a power of p";
  odd-b versions of three local lemmas). (2) Corollary F: with A := max(1, log_b w) it is a local limit theorem in a
  **fixed** base: |ϑ| ≤ 25(C + 1)D/√w + 0.43w^(−1/3) + 1.48b^(−1/2)w^(−0.0465), D ≤ 563·log_b w + 1563 for w ≥ b; for
  W_low(1, b) ≤ w < b it needs 1874(C + 1)/√w ≤ 10⁻³ as well. (3) `PROOF-NX.md`: the same for n uniform on {1, …, m} (w the
  number of digits of m³; cubes padded with leading zeros; the transfer lemma loses b^κ₀, κ₀ = 1, absorbed by the
  existing slack in D) and for sub-intervals of length ≥ m/b: #{n ≤ m : s₃(n) = s} = m(b − 1)ν_m(s)U_w(s)(1 + ϑ),
  (b − 1)ν_m(s) = R(s)(1 + η), |η| < b^((4−w)/3).
- **Whose idea.** Mine: that Theorem S₃, stated for every real A with a base threshold free of A, already covers a
  fixed base when A = log_b w (`C10S3/FIXED-BASE.md`, with its kill criterion; I had reported the opposite on
  12-08), and that prime bases are what the literature's setting needs. The prover's: the audit and the odd-b
  lemmas, and one correction to my note (the case w < b). The outside referee's: the route to n ≤ m by padding.
- **Literature (`L7/2026-12-09-dmr-problem2.md`, one Opus agent, 4 minutes; their preprint read in full).** Drmota,
  Mauduit, Rivat 2011: Theorem for primes q ≥ q₀(d) (q₀(3) ≤ e^2183 by their Remark 1), constant depending on α;
  Problem 2 (the number of n ≤ x with s_q(P(n)) = k near the mean) "remains open for d ≥ 3"; nothing later found
  (52 citing papers; arXiv to 2026-08; nearest: Spiegelhofer 2023, parity of the binary digit sum of cubes). A
  negative search, not a priority determination.
- **Readings.** `PROOF-PRIMES.md` (one Opus prover, 17 minutes): mine, line by line, constants recomputed with
  their direction: no error; outside referee GPT-6.2 Astra, $0.79 (`ADVISOR/2026-12-09-c10f-referee.md`): both
  claims correct, "no hidden deterioration" in A, two justifications repaired (the reason for (iii); a mis-stated
  logarithmic derivative, which I had not checked); independent checker (`C10S3/check3/`): **"no error found"** on
  both claims, with the list of every place where A enters; experiments: the dichotomy lemma on 9.9·10⁶ (r, J)
  pairs for prime powers up to 343 (threshold sharp), the odd-b envelope in exact rationals, |φ₁| ≤ 0.8270 for
  every b from 64 to 5000, Lemma U* at odd b, Corollary F's arithmetic at 80 digits for 968 values of A up to
  10⁶, and the exact law in the fixed bases 7 and 8 (TV 0.129 → 0.048 for w = 9 → 27 at b = 7) and by sampling at
  b = 127 (0.052, 0.026, 0.0155 at w = 30, 120, 480; 0.857 without the cube-residue factor). `PROOF-NX.md` (one
  Opus prover, 8 minutes): mine, line by line: no error; independent checker (`C10S3/check4/`): **"no error
  found"**, two cosmetic points; padded identities exact to 2·10⁻¹³ on 14 intervals; the length condition in exact
  integers on 10,246 cases (κ₀ = 3 would fail, 4 is needed for sub-intervals); every parameter margin at 60
  digits (least: 0, as stated, then 0.155); TV on [1, m] decreasing in w at b = 7, 8, 67. No outside referee for
  this file (its route was the referee's).
- **Repairs applied by me** (`PROOF-PRIMES.md`, `PROOF-NX.md`; the provers' texts kept as `…-v1.md`): two
  justifications and five cosmetic points; check scripts re-run, exit 0. No statement changed.
- **Limits.** P = X³ only; prime powers ≥ e^10812; the central window C ≤ 0.33√(ln w); rests on the chain C10 → S₃ →
  primes → n ≤ m, every link read only by AI systems. Not formalised; no human has read any of it.

## C10S3.1 Theorem S₃: a local limit theorem for the digit sum of cubes when w ≤ b^A (2026-12-08 05:42–06:29 UTC; ivory; `DAN12/C10S3/`)

- **Statement proved (in writing, not in Lean).** b = 2ᵏ, k ≥ 15599; A ≥ 1; n uniform on 𝓘_w = {n : b^(w−1) ≤ n³ < b^w};
  W_low(A, k) ≤ w ≤ b^A with W_low = 2D + (K₁ + 2)⌈c₁k⌉ (A = 1: D = 1874, K₁ = 469, c₁ = 88.4, W_low ≈ 41,636·k).
  |P(s₃ = s) − (b−1)ν(s)U_w(s)| ≤ ε·(b−1)ν(s)U_w(s) + 2b^(−1.2A−3/2); for |s − w(b−1)/2| ≤ C·b√w, C ≤ 0.33√(ln w),
  (C+1)D/√w ≤ 10⁻³: ε ≤ 25(C+1)D/√w + 0.43w^(−1/3), and on cube residues the additive error is ≤ 1.48b^(−1/2) of the
  main term; P = 0 off the cube residues. Corollary: every base b = 2ᵏ with
  max(2^15599, (3 ln N)^(1/A)) ≤ b ≤ 2^√(3 log₂ N/c₃(A)), N = b^(w/3), c₃(1) = 45855.4.
- **Whose idea.** Mine: the statement (cubes alone, an interval, the lattice factor (b−1)ν(s)), the remark that the
  number of digits decouples from the base because the L¹ mass is only summed over arcs (hence w ≤ b^A and bases
  down to (log N)^ε), the J-models carrying e(J·n³/(b−1)) (`C10S3/SKETCH.md`, kill criterion first). The prover's,
  and better than my sketch: one global model Σ_J χ_J at every θ with an exact inversion (no windows, no counting
  lemma), the Dirichlet-kernel bound for the b − 2 unselected model terms, a uniform-in-b local limit theorem for
  uniform digit sums (Lemma U*), and the honest lower end W_low ≍ A²·log b instead of my constant w₀(A).
- **Probe before the proof (`C10S3/probe.py`; 2–4×10⁵ sampled n; total-variation distance between the sample and
  (b−1)ν(s)·Gaussian; no sample off the lattice):**

| b | w | TV to the model | sampling noise (rough) | TV to the model without the cube-residue factor | mean − centre |
|---|---|---|---|---|---|
| 64 | 30 | 0.084 | 0.008 | 0.857 | −21 |
| 64 | 120 | 0.042 | 0.012 | 0.857 | −21 |
| 64 | 480 | 0.025 | 0.024 | 0.857 | −21 |
| 128 | 60 | 0.050 | 0.022 | 0.662 | −35 |
| 128 | 240 | 0.034 | 0.043 | 0.662 | −34 |
| 32 | 200 | 0.031 | 0.015 | 0.646 | −10 |

  (Cube residues: 9 of 63, 43 of 127, 11 of 31.) **My slip:** the first five long runs hung in my integer
  cube-root routine (a linear search from a float estimate); stopped by PID, routine replaced by an exact Newton
  iteration and tested, runs repeated; the table is from the repeat.
- **The proof (`C10S3/PROOF.md`, one Opus prover, 29 minutes, about 5,400 words; cites C10 and C10S by lemma).**
- **Readings.** (1) Mine, line by line, every lemma and every number of §7–§9 re-derived: no error in substance;
  I passed two unsafe roundings. (2) Outside referee, GPT-6.2 Astra, $0.68
  (`ADVISOR/2026-12-08-c10s3-referee.md`): every item correct; two repairable roundings (ln(1/0.96) rounded up;
  a bound on w^(−0.3466) used for w^(−0.3465999)); the commentary on the gap to be softened; "Theorem S₃ follows";
  not known to it in the literature. (3) Independent checker (one Opus agent that read only the three proofs;
  `C10S3/BRIEF-CHECK.md`; scripts and outputs in `C10S3/check2/`; its hand-back is the report): **"no error
  found"**. Its experiments: the model and inversion identities exactly at toy size (errors ≤ 3·10⁻¹¹); the
  envelope by brute force (max ratio 1.000, reached only where the envelope is 1); the arc-mass lemma with random
  and adversarial position-dependent envelopes (15 cases, at most 2 strings per prefix); the dichotomy
  exhaustively and by sampling over about 2.3·10⁷ windows (0 violations; raising τ by 10⁻⁶ does fail);
  |φ₁(j/(b−1))| = 1/b exactly; Lemma U* against exact laws with N from 4 to 400 and b up to 2¹⁵ (max error 0.751
  of the bound); sampling (TV 0.086 → 0.043 at b = 64); the parameters at eight values of A and four of k
  (Φ(15598) = −0.401, Φ(15599) = +0.218).
- **Repairs applied by me at 06:29 UTC** (`PROOF.md`; the prover's text is `PROOF-v1.md`): the two roundings,
  c₃(1) = 45855.4, the commentary of §10, four clarifications; `check.py` re-run under a time limit, exit 0. No
  statement changed.
- **Limits.** Powers of two only; astronomically large bases and lengths (N ≥ 2^(1.4·10⁴·k²)); w ≥ W_low; rests on
  the inverse theorem of C10 (known in the literature without explicit constants: Green–Tao 2012, Proposition
  4.3, read today). Does not answer the fixed-base problem. Not formalised; no human has read it.
- **Harness.** The prover's first run of its check script hung (its own slow cube root); the harness declined its
  `pkill`. The process (PID 1202619 on ivory, one core at nice 19, writing nothing) was not stopped by the agent or
  by me; it outlived the 30-minute limit the prover expected and was gone by 06:42 UTC, about 40 minutes after
  it started, when the agent's session ended. The final `check.py` runs in seconds.

## C10S.1 Theorem S: a local limit theorem for the digit sum of n² and n³ in base 2ᵏ (2026-12-07 05:42–06:18 UTC; ivory; `DAN12/C10S/`)

- **Statement proved (in writing, not in Lean).** b = 2ᵏ, k ≥ 36369, 4 ∤ k; Σ(n) = sum of the base-b digits of n² and
  n³, a multiple of b − 1 on A_b. |P(Σ = b(b−1)/2)/((b−1)U_b(b(b−1)/2)) − 1| ≤ 1.2·10⁷/b, U_b the law of the sum of b
  independent uniform digits; √(6/(πb))(1 − 1/b)(1 − 0.21/b) ≤ (b−1)U_b(centre) ≤ √(6/(πb))(1 + 0.21/b) for every
  even b ≥ 64. Off-centre: every s ∈ (b−1)ℤ with |s − b(b−1)/2| ≤ C·b^(3/2), C ≤ √(ln b)/5, error
  3.4·10⁴(C + 1)/√b. Comparison on the window |θ| ≤ 1/(2(b−1)): sup|χ − χ_mod| ≤ 376·b^(−1.987).
- **Whose idea.** Mine, from the literature sweep's pointer (Drmota–Mauduit–Rivat 2011 list the fixed-base digit
  sum of degree ≥ 3 as open): the statement on the lattice (b − 1)ℤ, the reduction to the window by periodicity
  (which makes the arcs at J/(b − 1) negligible instead of main terms), the threshold 0.84/b for non-dyadic arcs,
  the comparison of the two edge averages (`C10S/SKETCH.md`, kill criterion first). The prover's: one envelope
  for the true and the model factor, the sharp form of the non-dyadic lemma (every τ ≤ 1/(b + 1)), the explicit
  local limit theorem for uniform digit sums by the ζ-series of log(sin πz/πz).
- **Probe before the proof (`C10S/probe.py`; 10⁶ sampled roots of A_b at b ≤ 128, 2×10⁵ at 512; every sampled Σ on
  the lattice):**

| b | P(Σ = b(b−1)/2) | √(6(b−1)/(πb(b+1))) | ratio | mean of Σ − centre, in units of b − 1 |
|---|---|---|---|---|
| 32 | 0.19985 | 0.23678 | 0.844 ± 0.002 | −0.94 |
| 64 | 0.15648 | 0.17007 | 0.920 ± 0.002 | −0.87 |
| 128 | 0.11817 | 0.12120 | 0.975 ± 0.003 | −0.64 |
| 512 | 0.06100 | 0.06096 | 1.001 ± 0.009 | −0.81 |

- **The proof (`C10S/PROOF.md`, one Opus prover, 12 minutes, about 4,500 words; cites the conjecture-10 proof by
  lemma and standard facts).** C10's k₀, D = 705, K₁, K₂, T = b³ unchanged.
- **Readings.** (1) Mine, line by line, every inequality re-derived as written: no error; I found two of the
  textual slips. (2) Outside referee, GPT-6.2 Astra, $0.58 (`ADVISOR/2026-12-07-c10s-referee.md`): every item
  correct; one repairable ("=" for "≤" in Lemma U (e)) and seven cosmetic points; "Theorem S follows"; no prior
  growing-base theorem known to it, nor a fixed-base one for cubes. (3) Independent checker (one Opus agent that
  read only the two proofs; `C10S/BRIEF-CHECK.md`, scripts and outputs in `C10S/check2/`; its hand-back is the
  report): **"no error found"**. Its experiments: envelope by brute force at b = 64 … 4096 (largest ratio 0.999);
  the non-dyadic lemma exhaustively for eleven (b, K) and by sampling: the minimum over r of the window maximum is
  never below 1/(b + 1) and equals it at r = 1/(b + 1), so the lemma is sharp; bounds on D(θ) for b up to 2²⁰;
  Lemma U and the edge-average bound against exact big-integer distributions (N·max error 0.141–0.156 against
  0.2001; largest |R − 1|/bound 0.745); the centre value at b = 64, 128, 256; sampling (0.914, 0.974, 0.999); the
  arithmetic at k = 36369.
- **Repairs applied by me at 06:18 UTC** (`PROOF.md`; the prover's text is `PROOF-v1.md`): the equality sign and six
  cosmetic corrections; `check.py` re-run, exit 0. No statement changed.
- **Limits.** Rests on the conjecture-10 proof. Astronomically large bases. The sum over both powers only (the
  digit sum of n³ alone and bases other than powers of two are remarks). Does not answer the fixed-base problem.
  Not formalised; no human has read it.

## C10J.1 Theorem J: exact balance among 2ʲ blocks of the alphabet, an extension of conjecture 10 (2026-12-06 05:45–06:11 UTC; ivory; `DAN12/C10J/`)

- **Statement proved (in writing, not in Lean).** b = 2ᵏ, 4 ∤ k, m = 2ʲ, 1 ≤ j ≤ k/2328 − log₂(k ln 2 + 2) (equivalently
  k ≥ k₀(j), k₀(j) ≤ 2400j + 36369). The proportion of n ∈ A_b whose b digits of n² and n³ fall exactly b/m into each
  of the m blocks of b/m consecutive labels is M_j(b)(1 + ε), M_j(b) = b!/((b/m)!ᵐmᵇ),
  |ε| ≤ 2(m + 2)(932m + 32)²/b + 220·b^(−m/6−0.4879). Also: the same for every target within C√b of the centre, and
  sup|χ − χ_mod| ≤ 175·b^(−2m/3+28/2328). j = 1 is conjecture 10.
- **Whose idea.** Mine: the statement (a ladder of levels with niceness at j = k and the odds model's b!/bᵇ as
  M_k), and the reading of which lemmas of the conjecture-10 proof carry over (`C10J/SKETCH.md`, kill criterion
  first). The prover's: ρ_j = 1 − 1/(6m²) uniform in the angles (my worry about that step did not arise), the
  exact product identity for the edge shift, the constants.
- **Probe before the proof (`C10J/probe.py`, 10⁶ sampled roots of A_b at b ≤ 128, 2×10⁵ at 512, 4×10⁴ at 2048):**

| b | P(balance)/M₁ | P(balance)/M₂ | Pearson statistic at j = 3: mean (model 7), variance (model ≈ 13.9) |
|---|---|---|---|
| 32 | 0.937 ± 0.003 | 0.921 ± 0.013 | 7.51, 17.98 |
| 64 | 0.970 ± 0.003 | 0.950 ± 0.022 | 7.16, 14.63 |
| 128 | 1.002 ± 0.004 | 1.025 ± 0.038 | 7.04, 14.11 |
| 512 | 0.998 ± 0.012 | 0.92 ± 0.23 (16 hits) | 7.01, 14.02 |
| 2048 | 0.994 ± 0.038 | (too rare to sample) | 7.00, 14.14 |

  The lowest block receives about one digit more than its share at every base (an edge effect); departures
  shrink with b. Kill criterion (a) not triggered.
- **The proof (`C10J/PROOF.md`, one Opus prover, 11 minutes, about 3,500 words; cites the conjecture-10 proof by
  lemma and Robbins' Stirling bounds).** Envelope and L¹ norm grow by m; non-dyadic arcs with ρ_j = 1 − 1/(6m²);
  threshold T₀ = bᵐ, edge D = 233m + 8; inversion on the m-torus; the binding condition is κ = 776 ln G/ln b ≤ 1/3
  with G = m(ln b + 2).
- **Readings.** (1) Mine, line by line, every inequality of the new lemmas, §7, §8 and §9 re-derived: no error
  found, **but I missed a mis-stated inequality** (below). (2) Outside referee, GPT-6.2 Astra, $0.52
  (`ADVISOR/2026-12-06-c10j-referee.md`): every item correct, two repairable slips (Lemma 8.1′ states
  −y − y² ≤ log(1 + y), false at y = −1/2; the meant y − y² ≤ log(1 + y) gives the same bound; and 1.25331 is
  √(π/2) rounded down), three cosmetic points; "Theorem J follows, no change to its range or constants". (3)
  Independent checker (one Opus agent that read only the two proofs; `C10J/BRIEF-CHECK.md`, scripts and outputs in
  `C10J/check2/`): **"no error found"**, three cosmetic points; experiments: envelope and ρ_j by brute force up to
  m = 4096 (the aligned angles attain the supremum, (1 − sup)·m² ∈ [0.1776, 0.1828] ≥ 1/6), arc mass at b = 8, 16,
  the edge-shift and off-centre lemmas on 6,000 exact cases each (worst ratio to the bound 0.908), §9's
  arithmetic for j = 1 … 30, sampling at b = 64, 128 (0.975 ± 0.032, 0.976 ± 0.054). It did not catch the two
  slips the referee found. Its report file could not be written (the harness declined the write; not worked
  around); this entry is the record of its verdict.
- **Repairs applied by me at 06:11 UTC** (`PROOF.md`; the prover's text is `PROOF-v1.md`): the two slips and the
  cosmetic rewordings; `check.py` re-run, exit 0. No statement changed.
- **Limits.** Rests on the conjecture-10 proof (its inverse theorem's constants cannot be tested at any
  reachable size). Bases are astronomically large (k ≥ 36369). Nothing at the level of single labels: the range
  of j stops at k/2328. Not formalised; no human has read it.
- **Harness note.** The prover reported one declined shell edit of its own proof file and then made the edit
  with the editing tool; only its four deliverables changed (checked by file times).

## C6C.0 Conjecture 6 of DAN12, constructive form: no explicit rational family holds 3b/4 in bases 2ᵏ (2026-12-05 05:46–07:01 UTC; ivory; `DAN12/C6C/`)

- **Question.** His `conj6constructive`: a poly(b) program that outputs, for every b = 2ᵏ (4 ∤ k), a root with at
  least 3b/4 distinct digits among n² and n³. Equivalent: some fixed polynomial-size explicit family has such a
  member in every such base. Kill criterion written first (`C6C/SKETCH.md`): pursued only if some family reaches
  0.75b at every k in {5, 6, 7, 9, 10, 11, 13, 14} and is still ≥ 0.76 at k = 13 and 14.
- **Method.** One Opus engineer on `C6C/BRIEF-PROBE.md`: `probe.py` with a C digit helper; families A (repdigits
  P(bᴸ − 1)/m + e, |e| ≤ 2), B (two runs), C (denominator m²), D0–D4 (denominators b + 1, b² + 1, b² ± b + 1,
  m(b + 1)), E (the engineer's own: repdigits + t, |t| ≤ b), R (20,000 random roots). Every root of each family
  except C and D at k = 14 (200,000 sampled) and B at k ≥ 9 (pairs from the 60 best repdigits). Sizes up to
  1.7×10⁷ (E, k = 14). Outputs `out/`, `report.out`, `winners.out`, `conj_*.out`; summary `NOTES.md`.

Best fraction of distinct digits:

| k (b = 2ᵏ) | repdigits ± 2 | two runs | repdigits + a shift up to b | other denominators (best of six) | best of 20,000 random roots |
|---|---|---|---|---|---|
| 7 | 0.727 | 0.758 | 0.758 | 0.750 | 0.734 |
| 9 | 0.684 | 0.705 | 0.717 | 0.691 | 0.689 |
| 10 | 0.691 | 0.706 | 0.706 | 0.695 | 0.678 |
| 11 | 0.685 | 0.695 | 0.699 | 0.680 | 0.664 |
| 13 | 0.684 | 0.691 | 0.697 | 0.681 | 0.647 |
| 14 | 0.680 | 0.681 | 0.683 | 0.678 (sampled) | 0.643 |

- **Verdict: negative; the kill criterion is met and the line is parked.** From k = 9 on no family reaches 0.75
  (best 0.717, E at k = 9); at k = 13 and 14 the best is 0.697 and 0.683. On bases not used to form the model
  (k = 15, 17, 18) the best repdigit is 0.675, 0.673, 0.673.
- **Why.** The winners share one feature: a square with no repeated digit (both windows distinct and disjoint,
  0.4b; 496 of the 2,590 repdigit roots at k = 14). Their cube windows are random-like: 0.90–0.91·L distinct inside
  each (random: 0.906), pairwise intersections ≈ L²/b, no member with pairwise disjoint cube windows at any k. That
  gives 0.4 + 0.6(1 − e^(−0.6)) = 0.671 plus O(√b) from selection. P/m, P² mod m and P³ mod m of the winners show
  no pattern.
- **The arithmetic of 3/4 (mine).** With a fraction x of the output digits distinct by design and the rest
  random, coverage is 1 − (1 − x)e^(−(1 − x)): 3/4 needs x ≥ 0.643 against the 0.4 that the digits of n control.
  The constructive form at θ = 3/4 therefore sits behind the same wall as the search (BX): control of the cube's
  middle.
- **Checks.** The engineer's: coverage and windows against a plain digit loop on 200 roots per base, the root
  filter on 50 per base, 0 mismatches; witnesses n = 20 (b = 8, 6 digits) and n = 2,047,783,347 (b = 32, 24
  digits). **Mine (`C6C/verify_director.py`, plain big integers):** both witnesses; the k = 14 repdigit winner
  (P = 200, e = −1) has 11,143 distinct digits; family A at k = 13 recomputed whole: 100 roots, best 5,607
  (0.684). All equal to the probe's.
- **Not verified:** families other than these; the O(√b) term is empirical. Incidents the engineer reported: four
  processes for about 5 s (the limit was three); two runs killed by the harness's 30-minute limit and re-run.

## C12.1 Conjecture 12 of DAN12: no nice two-run root in any base ≤ 100,000 (2026-12-04 06:11–07:08 UTC; ivory and the Apple M4; `DAN12/C12/`)

- **Result (a computation, not a proof for every base).** In every base b ≤ 100,000 the only nice root made of u
  copies of a followed by v copies of c is 69 in base 10. Known before: bases ≤ 256, and 512.
- **How.** One Opus engineer on `C12/BRIEF-FAST.md`: `halfblock.c` computes J(c) and K(a) of C12.0's reduction by
  exact integer recurrences (no big integers), lists every (a, c, u) with u ≤ K(a), v = L − u ≤ J(c) that passes
  the digit-sum congruence, and `exact.py` checks those with big integers. Run: `run.sh`, 100 chunks, 20 min 52 s
  on the M4 with 8 threads (9,970 CPU-seconds); outputs `chunks/`, `all_cands.txt`, `NOTES.md`.
- **Counts.** 30,157 candidates reach the exact check (30,013 at bases ≤ 400, 144 above, the last at b = 99,532);
  only (b, a, c, u, v) = (10, 6, 9, 1, 1) is nice.

| b | max J/L | max K/L | max (max J + max K)/L | max of max J/√(b ln b) |
|---|---|---|---|---|
| 10–99 | 0.950 | 0.950 | 1.900 | 0.90 |
| 100–999 | 0.967 | 0.970 | 1.913 | 1.45 |
| 1,000–9,999 | 0.719 | 0.657 | 1.294 | 4.11 |
| 10,000–100,000 | 0.625 | 0.628 | 1.253 | 11.65 |

- **My sketch was wrong in its plan** (the engineer's finding, confirmed by me): J(c) < L/2 fails. Digits whose
  cube is nearly a simple fraction of m = b − 1 are slow: c³ ≡ −8 (c = b − 3 in 439 of the 6,400 bases between
  1,000 and 9,000, all with b ≡ 1 mod 4: J = (b − 1)/8 − 2 or − 2.5, my own count), c³ ≡ ±9, 2c³ ≡ −27. Bases in
  which some pair a ≠ c passes both ends: 105 of 1,600 (1,000–2,999), 251 of 5,600, 507 of 16,000, 1,388 of 56,001
  (30,000–100,000). The median of max J/√(b ln b) stays near 0.9.
- **Checks.** The engineer's: all 64,320 J(c) at bases ≤ 400 equal the big-integer probe's; the probe's 456
  survivors are inside the candidate lists in every base ≤ 400; forced digits confirmed on 279 real words; J and K
  against big-integer versions at 8 large bases. **Mine, with my own code (`verify_director.py`, outputs
  `verify_p1.out`, `verify_p2*.out`):** every one of the 30,157 candidates re-checked for niceness (only 69); max
  J, max K, their positions and the candidate list recomputed from the definitions at 27 bases between 454 and
  99,532 (5 chosen for having candidates, 22 random), all equal to the run's.
- **Not verified:** at the other bases above 400 the enumeration has one implementation (validated as above). The
  engineer wrote two scratch files outside `C12/` by mistake and deleted them.
- **Conclusion.** The kill criterion of the sketch is met for the proof (the extreme digits are not
  small-denominator fractions of m, and pairs of them pass both ends): **no proof for every base is attempted.**
  What stands: the reduction, and the conjecture in every base ≤ 100,000. Reaching 10⁶ would cost about 110 hours
  of the M4 (cost ∝ B^2.5) and is not planned.
- **Correction** (2026-12-20 03:39 UTC): "every base ≤ 100,000" is what the run plus Proposition V give: the run covered every base
  2 ≤ b ≤ 100,000 with b mod 5 ≠ 1 (80,000 bases); the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).

## C12.0 Conjecture 12 of DAN12 (two-run roots): a reduction to the two ends, and a probe (2026-12-04 05:58–06:11 UTC; ivory; `DAN12/C12/`)

- **Statement.** Dan Stoyell's conjecture 12: a root whose base-b digits are u copies of a followed by v copies of c
  is nice only for 69 in base 10. Before today: repdigits excluded in every base (his proof), two-run roots brute
  forced in bases ≤ 256 and 512 (D. Zelenskii).
- **Reduction (mine, proved in `C12/SKETCH.md`).** The low v digits of n² and n³ depend on (c, v) only; the first
  u − 3 digits of n² and u − 4 of n³ are those of (a/m)² and (a/m)³, m = b − 1. With J(c) and K(a) the longest
  runs whose own digits are distinct, a nice root needs J(c) + K(a) ≥ L = ⌈b/5⌉. Each is a property of one digit.
  His page expects "short runs are the real work"; the reduction says there is no short-run problem, because a
  short run leaves the other one long.
- **Probe (`C12/probe.py`, exact big integers; kill criterion in its header, written before the first run).**
  Filters that never lose a nice root: digit-sum congruence, low end, high end forced on the interval of n,
  disjointness of the two; survivors fully checked. Commands: `python3 -I probe.py $(seq 10 400)` and
  `… 500 512 600 640 700 800 900 1000 1024`; outputs `probe_10_400.out`, `probe_big.out`.

| bases | bases with a possible length | words surviving the four filters | nice |
|---|---|---|---|
| 10–49 | 32 | 333 | 69 (base 10) |
| 50–99 | 40 | 102 | none |
| 100–149 | 40 | 18 (last base with any: 148) | none |
| 150–400 | 201 | 0 | none |
| 500, 512, 600, 640, 700, 800, 900 | 7 | 0 | none |

- max over c of J(c): 17 of L = 20 at base 100, 34 of 50 at 250, 50 of 100 at 500, 54 of 160 at 800: the size of
  the largest of b first-collision times of random sequences, √(b ln b/2)·(1.1–1.3).
- **Conclusion.** The kill criterion asked for a bounded number of surviving families; there are none from base
  150 on, so the line is opened. What a proof for every base needs is two one-digit lemmas (J(c) < L/2 and
  K(a) ≤ L/2 for b ≥ B₀) and a computation below B₀; my rough count puts an explicit B₀ at 10⁶–10⁸. A rigorous fast
  version without big integers went to base 10⁵ the same morning (C12.1, which also corrects the plan: the two
  lemmas are false). Not a proof of the conjecture.

## KM.1 Dan's key-major join and GPU ceiling against the middle-out join (2026-12-04 05:46–05:55 UTC; review, nothing measured; `../2026-11-external/dan-1204-REVIEW.md`)

- One Opus reviewer on `../2026-11-external/BRIEF-dan-1204.md`; his repository read at `68f8d8c` with `git show`
  only, nothing built or run. I checked the conversions it rests on: 17.63 s per 2⁵⁷ field × 63/8 = 0.963 fs per
  admissible n; his 6.31×10¹⁴ n/s on an M4 at base 62 = 48.3 fs per admissible n; ours 234.2 s per field = 12.8 fs.
- **Same design, found independently:** key digits 4–8, digit-8 parent sharing, affine last bottom digit, class
  pairing. His shape (9, 9); ours (9, 10), which his frontier ranks best (19× against 12×, realistic) and his port
  cannot form.
- **Counts agree:** base 62, shape (9, 10): pairs per admissible n 4.18e-3 (his sampling) against 3.9e-3 (ours,
  exact); survivors 3.78e-6 against 3.3e-6.
- **Under his ceiling:** his realistic cost model on our counts gives 0.47 fs per admissible n at base 64; measured
  0.963 (×2.04). The gap is lane occupancy (60.5 %), closed in the ledger (CEIL, CW, PS, SIG). His ×55 holds in
  order of magnitude, not as a bound (one byte per pair is a design assumption; his baseline is a wall-clock day).
- **Our ×4.79 fits his 3–15× estimate** (his own model with our measured AND share gives ×5.5).
- **One idea not priced here before:** four-Russians tables over tops, children probing: lead 4R, parked the same
  day by arithmetic (`LEDGER.md`).
- **For the maintainer:** two incompatible work-unit proposals for one base are possible while neither side knows
  of the other (`DECISIONS.md` §11).

## C10.1 Conjecture 10 of DAN12: a written proof, c = 0.79 (2026-12-03 05:45–07:15 UTC; ivory; `DAN12/C10/`)

- **Statement proved (in writing, not in Lean).** For every b = 2ᵏ with k ≥ 36369 and 4 ∤ k, at least 0.79·|A_b|/√b
  of the roots n ∈ A_b have exactly b/2 of the b digits of n² and n³ below b/2; in fact the probability is
  √(2/(πb))·(1 + o(1)). This is Dan Stoyell's `conj10` (his `Statements.lean` at `7eb2feab`) with c = 0.79 and
  B = 2^36369; any c < √(2/π) works with a larger B. B is effective and astronomically large.
- **Whose idea.** Mine: the setting, the exact Fourier product formula for digit-product functions, the remark that
  their L¹ norm is X^o(1) in a growing base, and the obstacle (the leading digits). **The route past the obstacle
  is the outside advisor's** (GPT-6.2 Astra, `ADVISOR/2026-12-03-c10-llt.md`): stratify frequencies by the size of
  the exponential sum; an inverse theorem for Weyl sums puts the large ones on arcs around rationals; the Fourier
  weight on those arcs depends only on a prefix and a suffix of the frequency's digits. The exact-coin lemma of
  C10.0 and my recursion over scales are not used.
- **The proof (`C10/PROOF.md`, one Opus prover, 31 minutes, about 5,500 words; only Wallis' product is cited).**
  The inverse theorem for cubic sums is proved in the text with explicit constants (van der Corput twice and a
  Vinogradov-type lemma, no divisor bound): a sum of size δM forces Q ≤ 2²⁴⁰δ⁻⁷⁸ with ‖Qγ_j‖ ≤ 2⁷¹¹δ⁻²³²M⁻ʲ. The
  congruence defining A_b is handled by passing to one residue class modulo b − 1, which is where non-dyadic
  rationals appear. On arcs of sums above b⁻³, all but 705 digit positions at each end of each power behave as
  independent fair bits: near a dyadic rational every middle factor is within 2πb⁻⁴ of the digit mean, near a
  non-dyadic one a factor in every 239 has modulus at most 0.96. The characteristic functions of S and of the model
  differ by O((log b)²⁸·b⁻²) for every θ; Fourier inversion and Wallis give the bound.
- **Checks.** (1) The prover's `check.py` (DFT formula, envelope, ρ, Lemma 4.1 at random, the degree-2 inverse
  theorem at M = 20000, arc mass by brute force, the transfer inequalities, the conditions for B, sampling at
  b = 32…512), re-run by me before and after the repairs, exit 0. (2) My line-by-line reading: every inequality of
  §§3–8 re-derived, no error. (3) Outside referee, GPT-6.2 Astra ($0.38; the proposer of the route, so independent
  of the write-up only): every lemma "correct"; three repairable points (integer lengths; a false monotonicity
  claim in the section on B, with a direct argument in its place; a wrong remark on an error's order); "the theorem
  follows with the stated threshold". (4) An independent Opus checker that read only the proof
  (`C10/BRIEF-CHECK.md`, scripts and outputs in `C10/check2/`): every item re-derived, the same two slips found,
  "no error found"; experiments: Lemma 4.1 on 291,083 instances (worst ratio 0.125), the degree-2 inverse theorem
  with the proof's intermediate constants (worst ratio 10⁻⁴), arc mass on 704 brute-force cases (worst ratio
  0.0625), the model's characteristic function against sampling at b = 64…512 (within noise; a deviation at
  b = 32, outside what the proof covers), the transfer on 72 frequencies in exact rationals; the threshold
  k = 36369 recomputed independently. Its written report was declined by the harness as a file and came back as
  text; its findings are here and its scripts are in `check2/`. (5) The three repairs applied by me; the first
  version is `PROOF-v1.md`; I recomputed the threshold's margin with 50 digits (k ln 2 − 2328 ln G_b = 1.0536 at
  36369, −0.2046 at 36367). A second outside referee from another lab (Gemini 4 Carbon) returned nothing ($0.86).
- **What it is not.** Not formalised; not read by a human; the constants of the inverse theorem cannot be tested at
  any reachable size (only their pieces); nothing is proved below k = 36369; the literature has not been searched
  beyond the referee's "not known to me".
- **Conclusion.** Conjecture 10 is proved in writing with three readings and no error found. Kill criterion not
  met. Spend: two Opus agents; $1.48 on the key for this conjecture ($0.24 + $0.38 useful, $0.86 wasted).

## C10.0 Conjecture 10 of DAN12 opened: the local probability is the Gaussian one; an exact lemma for the lower digits (2026-12-03 05:45–06:05 UTC; ivory; `DAN12/C10/`)

- **Question.** Dan Stoyell's `conj10`: for b = 2ᵏ, at least c·|A_b|/√b roots have exactly b/2 of the digits of n²
  and n³ below b/2. A local limit lower bound; his note says it needs a local limit theorem for cube digits.
- **Probe** (`python3 -I coins.py`, output `coins.out`; roots of A_b sampled uniformly, 200,000 at b ≤ 128 and
  40,000 at b = 512, seed 7): P(S = b/2)·√(πb/2) = 0.939, 0.949, 0.995, 0.997 at b = 32, 64, 128, 512; variance of
  S over b/4 = 0.986, 1.005, 0.988, 0.993; mean of S minus b/2 = +1.04, +0.94, +0.58, +0.81. (b = 8 is degenerate:
  0.499 against 0.282.) So the conjecture holds numerically with c → √(2/π) = 0.798.
- **Exact lemma** (same script, exhaustive over all odd n < bᵐ at (b, m) = (8, 2…4), (16, 2…3), (32, 2…3),
  (64, 2): every pattern of the 2(m − 1) bits occurs equally often): for odd n the top bits of digits 1…m−1 of n²
  and of n³ are independent fair bits, exactly; from the digit recursion of the conjecture-6 proof.
- **Obstacle and lead.** My Weyl-sum treatment controls every position except a band of leading digits of each
  power; a recursion over scales did not close. The outside advisor (GPT-6.2 Astra, $0.24,
  `ADVISOR/2026-12-03-c10-llt.md`) proposed stratifying frequencies by the size of the exponential sum and using
  an inverse theorem for Weyl sums; I checked its steps and found no hole. A prover is writing it out
  (`BRIEF-PROVER.md`). Kill criterion: `SKETCH.md`, last section.
- **Conclusion so far:** nothing proved; a numerical confirmation, one exact lemma, one lead.

## C6.1 Conjecture 6 of DAN12, existence form: a written proof, θ = 0.635 (2026-12-02 14:40–16:10 UTC; ivory; `DAN12/C6/`)

- **Statement proved (in writing, not in Lean).** There is B such that every base b ≥ B with b mod 5 ≠ 1 has a
  natural number n with ℓ_b(n²) + ℓ_b(n³) = b whose digits of n² and n³ together take at least 0.635·b distinct
  values (a random root: (1 − 1/e)b = 0.6321b). This implies Dan Stoyell's `conj6` (his `Statements.lean` at
  `7eb2feab`), without the condition b mod 4 ≠ 3. B is effective and astronomically large (about 2^16000, from a
  crude divisor bound; an estimate). His constructive form (`conj6constructive`: 3b/4 in polynomial time for
  b = 2ᵏ) is not addressed.
- **The idea (mine, `C6/SKETCH.md`).** Write n = x·bˢ + a. Digit k of n² and of n³ depends on digit k of n through
  (c₂ + 2a₀d) and (c₃ + 3a₀²d) mod b, so with a₀ = b − 1 the low s ≈ b/10 digits of n can be chosen one at a time
  to make the low s digits of n² and n³ 2s ≈ b/5 distinct values (at least b − 10k − 5 choices at step k). For
  such an a that also avoids finitely many resonances, the other 0.8b digits are jointly equidistributed, in
  every set of at most four positions, as x runs over the b^(0.1b) values with n ∈ I_b; order-4 Bonferroni then
  gives an average of 0.6378b distinct values.
- **The proof (`C6/PROOF.md`, one Opus prover, 42 minutes, about 6,500 words; nothing cited).** Weyl differencing
  for degree 2 and 3 with exact rational leading coefficients; digit events as boxes with Fejér smoothing; a
  ladder of window scales so that close positions are grouped; resonances excluded as gcd(A + aB, b^∞) ≤ b^λ
  over an a-independent list, counted against the greedy tree (no free prefix needed); three cases by the
  denominators of the cubic, quadratic and linear coefficients. s = 0.0995b, δ = 10⁻³, about 0.0015b positions
  discarded.
- **Checks.** (1) Probe before the proof (`probe.py`, `probe.out`): mean distinct 0.638b–0.649b at bases 20–64 with
  s = ⌊L/2⌋ and 0.659b–0.663b with s = L − 2, on the formula; random roots 0.633b–0.635b. (2) The prover's
  `check.py`, 12 checks, re-run by me, exit 0 (the greedy count is attained with slack 0 for every b in 7…130).
  (3) My own line-by-line reading: no error. (4) Outside referee, GPT-6.2 Astra ($0.43,
  `ADVISOR/2026-12-02-c6-referee.md`): every lemma "correct", seven cosmetic points (applied; first version
  `PROOF-v1.md`), "the theorem follows", not known to it in the literature. (5) An independent Opus checker that
  read only the proof (`C6/BRIEF-CHECK.md`, scripts and outputs in `C6/check2/`): every item re-derived, "no
  error found"; experiments at toy scale that could have falsified a step: 28,658 exact exponential sums at
  bases 6, 7, 10, 12, 15, 30 (every large one at a discarded position or where the toy range is too short);
  98,154 sums over all low parts looking for a resonance the conditions miss (none); joint digit frequencies of
  pairs and triples (biases only at edge positions; one unexplained excess, z ≈ 6, in 2 of 76 interior triples at
  base 12, at a toy range); the violator count of the genericity lemma by brute force (always below the bound);
  the mean on the good set against the order-4 bound at bases 20–100 (at or above it, within 0.003b at bases 20
  and 23). Its written report exists only in the session's transcript: the harness declined the file write to the
  subagent and I did not write it in its place.
- **What it is not.** Not formalised; not read by a human; the literature has not been searched beyond the
  referee's "not known to me"; nothing at the real parameters can be tested by machine.
- **Conclusion.** The existence form of conjecture 6 is proved in writing with three independent readings and no
  error found. Kill criterion not met (only Weyl-type bounds were needed; the referee found nothing to repair).
  Spend: two Opus agents, $0.43 on the key.

## LEAN7.1 Conjecture 7 of DAN12 proved in Lean 4: `Conj7.conj7_holds : Niceness.conj7`, his statement imported unchanged (2026-12-02 03:46–05:50 UTC; eventeo; `LEAN7/pkg/`, `LEAN7/CHECK.md`)

- **What is proved.** Dan Stoyell's `Niceness.conj7` as defined in `conjectures/lean/NicenessConjectures/Statements.lean`
  at commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (a pinned Lake git dependency; Lean v4.36.0, Mathlib
  v4.36.0), with witnesses c₀ = 100 and C = 1024. For b ≤ 100 the arc covers the circle and the claim is trivial;
  for b ≥ 101 the proof bounds ‖F‖ by (15/16)^(min(far pairs, ⌊(b−2)/32⌋)).
- **How it differs from the written proof** (`DAN12/C7/PROOF.md`, constants (2, 87)): large c₀, so no small bases
  and no main-lobe analysis (the geometric sum is at most b/8 at distance 4/b); the pair factor 7/8 from
  |1 + z|/2 ≤ 3/4 + Re z/4, without Cauchy–Schwarz; finite sums over embeddings `Fin b ↪ Fin b` peeled coordinate
  by coordinate instead of conditional expectations; the bridge from his `splits` to embeddings with nonzero
  leading digits is 286 lines.
- **One formaliser, one run** (56 minutes; 1,518 lines in six files). **Checks:** (1) my clean rebuild from the
  mirrored sources in a fresh directory: `Build completed successfully (18273 jobs)`, `Conj7.conj7_holds :
  Niceness.conj7`, axioms `[propext, Classical.choice, Quot.sound]`; dependency at the pinned commit, clean, its
  three imported files with the sha256 of my clone; no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`,
  `implemented_by`, `extern`, `opaque`, macro or notation. (2) An independent agent (`LEAN7/CHECK.md`): its own
  build; byte comparison of the whole `conjectures/lean` tree with its own fresh clone; `#print` of his
  definitions from Lean; `#print axioms` on 17 lemmas; the kernel replayer `leanchecker` on every module of
  Conj7 and of his package (exit 0); a reading of `Main.lean` for vacuity (none: the constants are fixed and the
  bound is real above base 100). Not completed: `leanchecker --fresh`, which also replays Mathlib (50-minute
  timeout).
- **Status of the conjecture:** closed in its author's own terms (his README: settling conjecture N means
  proving `conjN` or its negation). The first of the twelve.

## C8.1 Base 30 of the (n, n²) level counts against predictions frozen beforehand: the edge model holds for 5 million events to 0.2 %; the last step sits 2σ low on 866 exact hits (2026-12-01 05:54–22:02 UTC; the M4; `DAN12/C8/runs/`, `DAN12/C8/model/compare_b30.py`)

- **Complete:** 33,288,397,862,502 candidates, equal to the exact count; 60 ranges tile the base, every chunk
  present, no error line; logs equal file by file to the M4's; all 51,686 level-0 and level-1 roots re-verified
  with Python integers (`runs/roots_b30.txt`); **Q₀(30) = 866, the published count.** The M4 directory is removed.
  The run took 15.9 h (estimate 12.7 h).
- **Counts against the prediction frozen at 06:46 UTC** (`model/pred_v3_b30.txt`, sha256 `e94636e0…264da7`, checked
  before the logs were opened):

| level j | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | all |
|---|---|---|---|---|---|---|---|---|---|
| counted Q_j(30) | 866 | 50,820 | 512,228 | 1,626,807 | 1,897,900 | 823,089 | 118,028 | 3,797 | 5,033,535 |
| frozen model (3 leading digits) | 926.9 | 50,666.5 | 513,542 | 1,628,876 | 1,899,745 | 826,206 | 118,696 | 3,754.9 | 5,042,414 |
| counted ÷ model | 0.934 | 1.003 | 0.997 | 0.999 | 0.999 | 0.996 | 0.994 | 1.011 | 0.9982 |
| z | −2.0 | +0.7 | −1.8 | −1.6 | −1.3 | −3.4 | −1.9 | +0.7 | −3.9 |
| counted ÷ fair labels | 0.696 | 0.778 | 0.805 | 0.836 | 0.867 | 0.896 | 0.925 | 0.972 | 0.855 |

  The other frozen versions: one leading digit 0.9910 of the total, two 0.9919. The tilt seen at base 26 (low
  levels under, high levels over) did not appear.
- **The step ratios, as a fraction of the fair-label value** R_j = 4j²/((m−2j+1)(m−2j+2)):

| step | Q₀/Q₁ | Q₁/Q₂ | Q₂/Q₃ | Q₃/Q₄ | Q₄/Q₅ | Q₅/Q₆ | Q₆/Q₇ |
|---|---|---|---|---|---|---|---|
| counted | **0.895 ± 0.031** | 0.967 ± 0.005 | 0.962 ± 0.002 | 0.964 ± 0.001 | 0.968 ± 0.001 | 0.969 ± 0.003 | 0.952 ± 0.016 |
| frozen model | 0.960 | 0.962 | 0.963 | 0.965 | 0.966 | 0.967 | 0.968 |

- **Reading by the rules written before the count.** His window ½ ≤ R ≤ 2: holds at 24, 26 and 30 (0.97, 0.972,
  0.895). My morning rule against R = 1: base 30 is below 0.90, "a penalty"; that rule ignored edge effects,
  which the frozen model puts at 0.960. The edge rule (band 0.892–1.028): **inside, by 0.003**; R is 2.1 σ under
  the model. The whole gap is the exact-hit count: 866 against 926.9 (2.0 σ), Q₁ being right to 0.3 %.
  Dan's own models put base 30 at 925–950 and noted the same −2.2 σ; pooled over all his bases (1,930 exact hits)
  the exact count is 0.99 of the model. Over the even bases 18–30 alone: 1,036 against 1,096.7, 0.945 (−1.8 σ).
  **So: no penalty for completing the last pair is supported; one of about 6 % cannot be excluded from these
  data; one anywhere near the fourfold allowance of his conjecture 1 is excluded.**
- **After the count, labelled as such:** a fourth exact low digit (`model/edge_model3.py`) moves every level by
  −0.2 to −0.3 %; applied to the frozen model it gives a total of 5,033,319 against 5,033,535 counted (z = +0.1)
  and every level from 1 to 7 within 1.3 σ; the exact hits stay at 0.937 (−1.9 σ). The fourth digit does not
  explain them.
- **What it is worth.** For (n, n²) the random-label picture with exact edges (three or four low digits and three
  leading digits of both numbers) predicts five million near-miss events of every level to a tenth of a percent,
  blind. Every step of the level ladder with statistical power is at the model's rate. The only step that
  matters for his conjecture 1, the last, has 866 events at this base and is 2 σ low. More exact hits would
  need base 32 (3.4 × 10¹⁴ candidates: a card job of about a day, not proposed today).
- **Independent recount** (2026-12-15, final: C8.2): bases 24 and 26 recounted in full by separate code written from
  the pinned definitions, equal level by level; base 30 by a 1 % sample, equal; no disagreement.


## C7.1 Conjecture 7 of DAN12 proved: pandigital digit words have no Fourier bias beyond the digit sum, with explicit constants; its stated corollary corrected (2026-12-01 05:47–06:50 UTC; one Opus agent, one outside referee, my own reading; `DAN12/C7/PROOF.md`)

- **Theorem (as proved).** For every base b ≥ 3, every split s + c = b, every real θ = (θ₁, θ₂) and every δ > 0:
  if the normalised sum F(θ) over all pandigital pairs (X, Y) of e(θ₁X + θ₂Y) has |F(θ)| ≥ e^(−δb), then all but
  87·δ·b of the b phases θ₁bᵖ, θ₂b^q lie in one closed arc of length 2/b. With arcs of length 1/b the same holds
  for b ≥ 4 (and fails at b = 3 by a two-element example). This is the conjecture as stated, with (c₀, C) = (2, 87).
- **How the author's sketch was completed.** (1) Condition on the position of the digit 0: what remains is an
  unconstrained bijection onto {1, …, b−1}, so the two leading positions cause no trouble. (2) The swap identity
  is exact. (3) Reveal only about (b−1)/12 pairs: the unused digits then stay dense, and for a dense subset of an
  interval the sum Σ e(xΔ) is bounded by the Dirichlet kernel plus the number of missing digits, uniformly in Δ.
  For a sparse set of unused digits the step is false (all even digits at Δ = ½), which is where the sketch had
  its hole. (4) A maximal matching of pairs with phases at least 1/b apart has at least K/2 pairs.
- **Checks.** `DAN12/C7/check.py` (standard library; every lemma and every quoted constant asserted; 494 exact
  values of |F| at b ≤ 10; base 4 exhaustively over 175,674 cases): exit 0 for the agent and in my re-run
  (`check_rerun.txt`). I read Lemmas 1–6, Theorem 1, the corollary, the base-4 proposition and the final theorem
  line by line and recomputed the constant (largest value 86.87, at b = 5; limit 71.4). An outside referee
  (`ADVISOR/2026-12-01-c7-referee.md`) found no error in the lemmas or the theorem of the first version; its
  repairable points (constants rounded the wrong way, small bases, the residue section) are done in version 2,
  whose new parts I checked myself. Not done: a reading by a human mathematician.
- **The stated corollary is not right as worded.** "(X mod M, Y mod M) is equidistributed for every M coprime to
  b up to e^(c₁b)" fails outright when X has few digits (M larger than X's range), which its author does not
  mean; for the intended splits (both parts a fixed fraction of b) the theorem gives: every non-trivial
  character at most b^(−c) for M up to e^(c₁b); total variation tending to 0 only for ln M up to about
  √(b ln b); error e^(−Ω(b)) for M ≤ b^A. Moduli b^j − 1 are why: only about s/j positions have a far phase.
  Exponentially small error at exponential M is neither proved nor refuted.
- **What it is worth.** A proved structural fact about the target set (the first of the twelve to be proved),
  and a corrected statement of what it implies. It does not bear on the search, and by Dan's own H4 result no
  statement about the target set alone can prove existence.

## C8.0 The (n, n²) level counts: base 26 counted, and three predictions for base 30 frozen before its count exists (2026-12-01 05:47–06:46 UTC; ivory, the M4; `DAN12/C8/`)

- **What is counted** (conjecture 8 of DAN12): for even b = 2m, roots n with ℓ(n) + ℓ(n²) = b and the digit-sum
  condition, whose digits of n and n² put exactly two digits in each label pair (0,1), (2,3), …; level j = number
  of pairs holding the even label twice. Q₀ = every digit once.
- **Counter** (`DAN12/C8/src/`, written by an agent that was barred from the other author's code; details and
  the overflow argument in `DAN12/C8/README.md`): reproduces the published (Q₀, Q₁) at bases 12, 14, 18, 20, 24
  and the published 7,617,937,806 candidates at base 24; equals a Python reference on 27 windows per build.
- **Base 26, complete** (68,478,897,012 candidates; all 3,742 level-0/1 roots re-verified):

| level j | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| counted Q_j(26) | 91 | 3,651 | 25,944 | 53,086 | 35,740 | 7,370 | 350 |
| fair labels (all digits uniform) | 112.2 | 4,374.0 | 30,070.9 | 60,141.8 | 39,468.0 | 7,893.6 | 328.9 |
| edge model, 1 leading digit | 93.8 | 3,745.5 | 26,373.9 | 54,022.5 | 36,303.7 | 7,433.4 | 317.0 |
| edge model, 3 leading digits | 92.4 | 3,682.8 | 25,889.7 | 52,951.4 | 35,535.9 | 7,267.3 | 309.6 |
| counted ÷ 3-digit model | 0.985 | 0.991 | 1.002 | 1.003 | 1.006 | 1.014 | 1.131 |

  His ratio R = m(m−1)Q₀/(4Q₁) = **0.972** at base 26 (window ½–2; my band 0.79–1.21): at the fair rate.
- **Edge model** (`DAN12/C8/model/edge_model.py`, `edge_model2.py`; mine, written while the base-30 count ran):
  true joint law of the low three digits of n and n², true joint law of the leading k digits of both, the rest
  uniform, times b − 1 for the digit-sum class. Fair labels overshoot the base-26 total by 12 %; one leading
  digit by 1.6 % (5.7 σ); two by −0.13 %; three by −0.40 % (1.4 σ). The leading digits of n² are polynomial
  expressions in the leading digits of n, so each further digit moves the total a little.
- **Frozen for base 30 at 06:46 UTC** (count due about 19:00 UTC; nobody has looked at its level counts):

| file | sha256 | Q₀ | Q₁ | total | R |
|---|---|---|---|---|---|
| `pred_v1_b30.txt` (1 leading digit) | `62ef8083…a0bf40` | 931.1 | 50,959 | 5,079,500 | 0.9593 |
| `pred_v2_b30.txt` (2) | `5b23fa20…b27ab9` | 931.4 | 50,959 | 5,074,496 | 0.9596 |
| `pred_v3_b30.txt` (3, **primary**) | `e94636e0…264da7` | 926.9 | 50,667 | 5,042,414 | 0.9604 |

  **Reading rules added before the count** (the morning's rule against R = 1 stands beside them): "no arithmetic
  penalty for the last two labels beyond edge effects" if |R − 0.960| ≤ 2σ with σ = 0.034 (0.892–1.028); the
  per-level ratios counted ÷ model are reported with the base-26 tilt (low levels slightly under, high levels
  over) as the expectation, no threshold. Known already: the published Q₀(30) = 866 is 6.6 % under the model's
  926.9 (2.0 σ).

## CUBE.1 Pandigital cubes at bases 27, 28, 30: 2,349 against 2,338 expected (1.005); exact events of cubes follow the odds model; CUBE closed (2026-11-30 12:49–20:35 UTC; ivory and the M4; `CUBE/runs/`, `CUBE/src/compare.py`)

- **Complete:** every candidate of each base counted once (candidate totals equal N(b) exactly; the 60 M4 ranges
  tile base 30's range with every chunk present; no error line; 70 million exact rechecks, none disagreeing with
  the carried digits). All 5,508 listed numbers (hits and one-repeat near misses, bases 26–30) re-verified with
  Python integers (`CUBE/src/verify_hits.py`); lists in `CUBE/runs/hits_b*.txt` (n, kind: 0 hit, 1 repeats 0,
  2 repeats b − 1).

| base | candidates | exact hits | expected E₃ | ratio (z) | one-repeat near misses | expected (class model) | ratio (z) |
|---|---|---|---|---|---|---|---|
| 26 (the check; his count 369) | 242,819,386,475 | 369 | 384.32 | 0.960 (−0.78) | 382 | 385.6 | 0.991 (−0.18) |
| 27 | 195,528,140,641 | 97 | 112.03 | 0.866 (−1.42) | 125 | 116.6 | 1.072 (+0.78) |
| 28 | 7,181,322,244,728 | 1,743 | 1,728.83 | 1.008 (+0.34) | 1,792 | 1,733.3 | 1.034 (+1.41) |
| 30 | 13,808,714,635,451 | 509 | 497.29 | 1.024 (+0.52) | 491 | 498.9 | 0.984 (−0.36) |
| **27 + 28 + 30** | 2.12 × 10¹³ | **2,349** | **2,338.16** | **1.005 (+0.22)** | 2,408 | 2,348.8 | 1.025 (+1.22) |
| 26–30 | | 2,718 | 2,722.48 | 0.998 (−0.09) | 2,790 | 2,734.3 | 1.020 (+1.06) |

- **By the rules fixed at 12:52 UTC: on the model** (the band was 2,241–2,435; a deficit would have been below
  2,193). His conjecture 9 (2,105–2,571) holds. 95 % interval for the ratio of exact hits to the model:
  0.96–1.05. Hits and near misses together, bases 26–30: 5,508 against 5,456.8 (1.009, +0.69σ).
- **The one-repeat expectation was computed after the count** (the README promised no threshold for it): the
  same model made exact for the class (true distribution of the low three digits of a cube, other digits uniform
  with a nonzero leading digit). It explains the split the crude count gets wrong: "two of b − 1, no 0" outnumbers
  "two 0s, no b − 1" (1,303 against 1,105 at 27 + 28 + 30; model 1,274.8 and 1,074.0), because zeros are scarce
  among a cube's low digits.
- **What it settles.** The 27 % shortfall he saw at bases 10–24 (76 against 104.8) does not continue: with
  enough events the exact count sits on the model. For the odds: the step "every digit exactly once has the
  random-digit probability" is now tested on exact events that involve every digit of a cube, to ±4 %; with
  REP.2 (near misses of n²‖n³ within 1–3 %) no correction to the published odds is supported. Not tested, and
  not testable by counting: exact events of the joint word n²‖n³.
- **A number for his conjecture 1** (complete a one-swap near miss at the fair rate), in the cube setting: hits
  per one-repeat near miss are 2,349/2,408 = 0.975 against the model's 0.995: the last repeat is repaired at the
  fair rate, with no arithmetic penalty visible at the 3 % level.
- **Cost:** 7.6 h of ivory's four cores and 4.2 h of six M4 cores; nothing rented. The M4 directory is removed.
- **Independent recount** (2026-12-15, final: CUBE.2): every listed hit verified by separate code and the candidate
  tiling checked; the upper bound supported by random samples (3.2 % of the candidates, every hit matched), not
  recounted in full; no disagreement.


## CUBE.0 Pandigital cubes at bases 27, 28, 30: an exact-event test of the odds model, rules fixed before the count (2026-11-30 12:39–13:00 UTC; ivory and the M4; `CUBE/README.md`)

- **Question.** Does "every digit exactly once" happen as often as the random-digit model says, for an event
  that involves every digit of a cube? Taken from conjecture 9 of Dan Stoyell's list
  (`../2026-11-external/dan-1130-REVIEW.md`); his counts at bases 10–24 are 27 % low (76 against 104.8), base 26
  is 369 against 384.3; bases 27, 28, 30 were open.
- **Expectation,** recomputed independently (`CUBE/src/bounds.py`), equal to his: E₃ = 112.03 + 1,728.83 +
  497.29 = 2,338.15 over 2.1 × 10¹³ candidates; σ = 48.4.
- **Rules, written at 12:52 UTC with no count of these bases in existence:** on the model if 2,241 ≤ S ≤ 2,435;
  a real deficit if S < 2,193; his conjecture's window is 2,105–2,571; the one-repeat near misses T are a second
  sample without a threshold. My expectation: on the model.
- **Counter** `CUBE/src/pcube.c` (new; his was not read): third differences in radix b¹², branch-free digit
  triples, exact 192-bit recheck of everything that survives 24 low digits. **Checked:** base 24 in full gives
  18 hits and 27 one-repeat near misses, equal to his; 25 windows across bases 24–30 equal a Python reference
  on candidate counts, a checksum of every carried limb, and the distinct-digit histogram
  (`CUBE/runs/diagcheck.txt`); the M4 build repeats base 24 and the base-30 windows.
- **Base 26 in full (13:03 UTC, the last check): 369 exact hits over 242,819,386,475 candidates, equal to his
  published count;** and 382 one-repeat near misses (161 repeat 0, 221 repeat 25), which he had not counted:
  0.994 of the 384.3 the crude model gives them. All 751 listed numbers re-verified with Python integers
  (`CUBE/src/verify_hits.py`).
- **Runs started** 12:49 UTC (ivory: bases 26, 27, 28, about 7.5 h) and 12:50 UTC (M4: base 30, about 4 h). Result
  in CUBE.1.

## REP.2 The held-out test, run blind: no deficit in either neighbouring length class (1.007 and 0.972 where 0.88 was the question); REP closed (2026-11-30 05:46–06:25 UTC; modeller and counter as two agents blind to each other, the director compares; `REP/BRIEF-MODEL.md`, `REP/BRIEF-COUNT.md`, `REP/model/` (NOTES, `predictions.csv`, `FROZEN.txt`, `TEST.md`, `POSTHOC.md`), `REP/count/` (NOTES, `counts.csv`, `ranges.csv`, `extreme.csv`, sources), `REP/compare.py`, `REP/compare.out`)

- **Design.** The n whose n²‖n³ has b − 1 or b + 1 digits had never been counted; the odds model applies to them
  unchanged. Cells are (missing symbols, excess copies); the anomaly is (2, 2) at length b. The modeller
  generalised the model (low three digits exact × digit-sum class × leading digit), reproduced the known class
  to 1.0001–1.0005, and froze `predictions.csv` at 05:48:49 UTC (sha256 `94e72ef2…ace47`, recorded in the journal
  before any count existed) with the rules in `TEST.md`. The counter enumerated all 298,742,292,181 n of bases
  12–36 (C with 128-bit integers against an independent Python count on every n of bases 10–20 and on windows of
  10⁷ n at larger bases; two machines agree on three whole classes; 69 found at base 10; the known class equals
  the published counts except for the one n per base of the stored ranges' known off-by-one). I re-checked 400
  of its listed extreme numbers with Python integers: all right.

| cell (missing, excess) | length | observed | frozen expectation | ratio | reading by the rule fixed beforehand |
|---|---|---|---|---|---|
| gate: (4, 3), (5, 4) | b − 1 | 26,905; 467,208 | 26,938.6; 468,516.5 | 0.999; 0.997 | within 2 %: the model transfers |
| gate: (3, 4), (4, 5) | b + 1 | 58,606; 1,050,212 | 59,253.3; 1,058,054.9 | 0.989; 0.993 | within 2 % |
| **A = (3, 2)**, two excess copies | b − 1 | **1,012** | 1,004.9 | **1.007** [0.945–1.069] | **no deficit** (3.8 σ above 0.88) |
| **B = (2, 3)**, two missing symbols | b + 1 | **2,074** | 2,133.8 | **0.972** [0.930–1.014] | **no deficit** (3.9 σ above 0.88; 1.2 σ below 1) |
| (2, 1) | b − 1 | 22 | 22.9 | 0.96 | too thin to decide |
| (1, 2) | b + 1 | 44 | 46.5 | 0.95 | too thin |
| (1, 0) all distinct; (0, 1) one repeat | | 0; 0 | 0.25; 0.49 | | |

- **Verdict by the declared table: "neither".** Neither "two missing symbols" nor "two excess copies" carries a
  12 % deficit into the neighbouring classes; a transferable deficit above about 6–7 % is excluded.
- By base group B is 0.915 [0.84–0.99] at bases 12–24 (525 against 573.7) and 0.993 at 25–36; A is 1.003 and
  1.008. The model itself runs about 1 % high at length b + 1 (0.989–0.993 in cells of 59,000 to 12 million).
- **The original anomaly with selection allowed for** (`POSTHOC.md`): 0.88 at 582 expected, as the most extreme of
  the 30 bins that were inspected, has p = 0.068 two-sided (0.033 for deficits only; 0.0035 for the bin alone).
- **REP closed by its stop rule:** both mechanisms proposed were killed by exact computation (REP.0, REP.1),
  and a fresh statistic fixed beforehand shows no deficit. The two-missing deficit at exact length b is a
  fluctuation or something that exists only at length b and that nobody has been able to name. **What would
  reopen it:** new exhaustive data at length b (more of base 50, or a base beyond), or a mechanism specific to
  the pandigital length with a prediction for the existing 512.
- **For the odds model:** the forecasting choice this supports is no extra tail correction beyond the
  leading-digit factor (×0.98). That is a choice, not a measurement: the neighbouring cells bound a deficit that
  travels with two missing symbols or two excess copies; they do not constrain a correction that acts only on
  exact permutations (zero seen against 0.05 expected says nothing either way). The pessimistic reading (×0.67, a
  deficit compounding toward zero missing digits) stays a sensitivity scenario with no support from the new
  data. The published model is the maintainer's; no change is made.
- The outside advisor's closing view (turn 3, `ADVISOR/2026-11-30-fresh-eyes.md`): no mechanism known to it
  singles out the cell at exact length b; close the line without claiming noise was proved.

## DOC.3 The design document and map describe `90d58d81`, with the soundness checks of 2026-11-29 (2026-11-30 05:46–06:00 UTC, writer agent, ivory, documents only; `DOC/BRIEF-3.md`, `DOC/NOTES-3.md`; `../2026-11-midout-design/`)

- `tools/check_refs.py` at `DOC_HEAD = 90d58d81`: **92 references, 0 bad** (run by me; 47 of 90 were stale line
  numbers); 77 inline references remapped by diff; the map rendered in the Playwright container: 38 nodes, no
  bad panel, no script error.
- §4 has a short block per new check: the transposes' bit count and what it misses; the final check compared
  with the host on the sampled slice (probe and gated modes) and what stays outside (the hits variant's own
  compile, the write of a found number); base 65's two fixes; which group counters are telemetry. §7 lists the
  new tests (twelve in the diff) and the brute force at bases 64 and 65; §8 the costs and the dropped SPIR-V
  store; §9 is true as of today, the 64-lane list included.
- Listed, not resolved: the route's comment says a group of 128 leaves ×7 on the largest counter (my estimate
  of 11-28) where the audit measured ×8.5 (×4.2 at 256): the comment is to be corrected the next time the
  branch is touched. 885 lines (855 before). The static overview image is unchanged.

## REP.1 The split of the digit sum between the two powers changes nothing (exact); a held-out test sized (2026-11-30 04:35–04:55 UTC, the director; `REP/two_sum.py`, `REP/two_sum_large.txt`, `REP/exposure.py`; `ADVISOR/2026-11-30-fresh-eyes.md` turn 2)

- **Outside hypothesis 2** (each power's digit sum is fixed by n: n² mod b − 1 and n³ mod b − 1; the model
  conditions only on their total). Exact count by a dynamic programme over the symbols with a defect budget
  (missing symbols, extra copies), tracking the square's part sum and the cube's part sum; sanity: it counts
  exactly b! permutations. **Ratio of the two-sum prediction to the total-sum prediction, averaged over n mod
  b − 1, at 0 to 3 missing digits: 1.0000 at every base tested from 12 to 50** (18 bases; the only departures are
  at base 13: 0.988 at zero missing, 1.0008 at one). Killed.
- So both mechanisms proposed from outside are dead by exact computation, and the first look at the listed
  numbers shows no skew. What is left is a fluctuation, or something no one has named.
- **REP.2, the held-out test, sized.** The n whose n²‖n³ has b − 1 or b + 1 digits have never been enumerated.
  Cells are (missing symbols, excess copies); the anomaly is (2, 2). Expected events under uniform digits,
  bases 12–36, 3.0e11 n in all: (3, 2) 1,196 and (2, 1) 29 at length b − 1; (2, 3) 2,503 and (1, 2) 56 at
  length b + 1. Two transfer rules, declared before any count: a deficit that follows two missing symbols
  predicts 0.88 at (2, 3); one that follows two excess copies predicts 0.88 at (3, 2). Either is a 4–6 σ
  effect at these exposures; neither appearing bounds a transferable deficit at about ±6 % and leaves "specific
  to length b, or noise". About four core-hours.

## REP.0 The two-missing deficit, day zero: no skew by power in the 454 listed numbers; the first outside hypothesis killed by an existing table (2026-11-30 04:15–04:50 UTC, the director; `L8/data/notable.csv`, `L8/data/models.csv`; `ADVISOR/2026-11-30-fresh-eyes.md`)

The anomaly (L8.1): pooled over bases 12–50, numbers with exactly two missing digits are 512 against 582 expected
(0.88 [0.81–0.96]); three to six missing fit at 0.994–0.999 (not exactly 1: five missing is 14.7 σ low at ratio
0.998).

- **The 454 listed numbers (bases 22–50):** 433 have two doubled digits and 21 one tripled digit (4.6 %; uniform
  digits give 4/(3(b − 3)), about 4 %). Of the 866 doubled pairs, 16.1 % lie within n², 34.8 % within n³ and
  49.2 % across the two; position counts alone give 15.5, 35.1 and 49.4 %. Nothing points at one power or at
  the pairing of the two.
- **Outside hypothesis 1 (GPT-6.2 Astra): the fourth low digits of n² and n³ move on a line as the fourth digit
  of n varies.** Already in the tables: with four low digits exact the model expects 598.3 at two missing
  against 598.6 with three (0.998–1.000 in each base group), and nothing moves at three missing. Killed.
- The contrast between bases where a nice number is possible (0.846, 356 numbers) and where none is (0.971, 156)
  is 1.4 σ: not evidence that the cause is tied to the residue classes.
- Next, REP.1: an exact model with each power's own digit sum and no independence assumed between structure
  and digit sum; then the noise protocol (a statistic fixed beforehand; a simulated maximum-residual p-value).

## AUD.4 Brute force at base 64 and base 65 themselves: the CPU reference keeps every n it must, and equals an independent re-derivation n for n on 14,575 survivors (2026-11-29 08:40–12:31 UTC, independent checker, ivory CPU only; `AUD2/BRIEF-BRUTE.md`, `AUD2/BRUTE.md`, `AUD2/brute/`; harness on fork `aud/mo-brute-real` ffb8fad9, one example file, `cpu.rs` unchanged)

Until today the CPU reference had been compared with brute force only on whole small bases (10–25); the audit
(AUD.2 §4) names "a defect shared by the device and the reference that shows only at the real bases" as a class
nothing sees.

- **The test:** on an interval of about 10^9 consecutive n, an independent implementation (a C program with
  exact base-b digit arithmetic and a Python one on Python integers; no repository code; the two agree on 8
  whole windows and on every n either kept) computes B = the admissible n whose exact lowest 10 digits of n²
  and of n³ and highest 10 digits of each are all distinct. Every digit the join certifies is a true digit, and
  it certifies at most 10 low and 9–10 high digits of each power (bounds with file and line in `BRUTE.md` §1),
  so a sound join must keep all of B; with 12 low digits the same holds against the prefiltered list.
- **16 intervals, 1.80e10 n:** base 64: first, last, five seeded draws (one of them empty), the survivor-bearing
  intervals nearest each end; base 65: first, last, three seeded draws, the two nearest the ends.

| | intervals with survivors | n in B (10 low, 10 high) | survivors compared | prefiltered compared | missing |
|---|---|---|---|---|---|
| base 64 | 6 of 9 | 508 | 12,384 | 341 | **0** |
| base 65 | 5 of 7 | 108 | 2,191 | 67 | **0** |

- **Stronger than asked:** the checker also re-derived the shape's own predicate (each block's exact
  certificate from the definition) and got **exactly the reference's sets, both directions**: 14,575 survivors
  and 408 prefiltered n, no difference.
- |B| / |S| is 0.031–0.089 against 0.030–0.073 predicted by uniform digits: B is neither empty nor everything.
- **Not covered:** the first and last intervals of both bases are empty on both sides, provably (the leading
  digits repeat there: n² starts 1 0 0 at base 64's start, n³ at base 65's), so a clipped top never kept an n;
  the device paths (they are compared with the reference elsewhere); the final check (no nice n exists in
  these intervals); whether the shape's definition is itself sound beyond "certified digits are true digits".

## AUD.3 The audit's four gaps closed on a fork branch: the final check and the transposes are under checks, base 65's nice-number read and sampled comparison fixed; +1.15 % through CUDA for the transpose count (2026-11-29 08:15–11:05 UTC, engineer; eventeo's RTX 3060 and GTX 1060, the M4, the fork's CI; `AUD2/BRIEF-FIXES.md`, `AUD2/FIXES-NOTES.md`, `AUD2/runs-fixes/`; fork `dev/mo-aud2-fixes` a5e44146 = nine commits on the audit's test branch 561d97a7)

| item | change | the audit's reproduction, after |
|---|---|---|
| B1 (base 65) | the field's nice numbers are read before the sampled slice runs again | base-10 field: `[69]` with the sampled check off and on; in the CI-sized tier |
| B4 (base 65) | the sampled slice's field-run count compares checked as well as survivors | the field-only fault is loud on both paths |
| C1 | the dead group-wide word removed; a comment says which per-unit words are telemetry, with margins | the wrap tests assert: a wrapped telemetry word passes, a wrapped survivors word fails |
| B2 (both) | in the sampled slice's rerun the final check runs in probe mode and every entry is compared with the host (base 64: the n it rebuilt; base 65: its distinct-digit count) | the wrong-input fault is loud through the field path ("the final check rebuilt 338490 of 338490 entries as another n") |
| B3 (both) | each round's transposes are counted: the lanes' column bits must equal 20 per child taken (2k at other shapes); an error word, loud at the group read | one spurious bit is loud with the sampled check off, also when it hits 1 slice in 64 |
| C2 | an empty top mask fails the tops' rows law instead of being padded with digit 64 (unreachable at base 64) | no test |

- **Verified on the final tree:** the full device set and the eight new tests through CUDA and Vulkan (RTX
  3060); the brute-force test of bases 10–25 on the GTX 1060 through both; the CI tier and the new tests through
  Metal (M4); counts of field 77777 at both bases equal to B65.10's with the sampled check on and off;
  `just lint` clean (eventeo); fork CI on `a5e44146` green (device parity 46247559497, full matrix 46247562059).
  One CUDA run of the tier beside other tests ran out of card memory; alone it passes.
- **Cost, RTX 3060, the timed field t 77777, 128 slices per group:** the transpose count alone, base 64: +1.15 %
  through CUDA (59.52 → 60.20 s), −1.2 % through Vulkan (59.57 → 58.86 s). The whole series against the head
  before it: base 64 −0.5 % CUDA, −0.8 % Vulkan; base 65 +1.0 % CUDA, +0.1 % Vulkan.
- **My decision on the count:** it is 0.15 points over the line I set (1.0 % on either runtime) on CUDA and
  free through Vulkan, the runtime of the card that carries most of the search. It closes the one data
  hand-over inside the join that only the sample saw. Kept.
- **The sampled check's cost with B2:** the sampled slice's rerun takes 0.2 s longer per base-64 field and
  **2.4 s longer per base-65 field (about 2.5 %)**, measured in one-field processes, so the probe variant's
  one-time compile and the host's comparison of 527,000 entries are not separated. To be measured over
  several fields and reduced (AUD.5).
- **Left uncovered, stated by the engineer:** the probe variant is another compile of the check kernel than
  the one that judges a field's entries, and at base 64 it shows the rebuilt n, not the digit test; a dropped
  nice write is not exercised; a bit moved to a wrong column with the count kept (the weighted sum that
  would see it is estimated at another 1–3 % on CUDA and was not built). Nothing has run at 64 lanes.
- Merge: `dev/mo-merge-1129` 9be59c95 (the fixes merged onto `e3bc4300`), fork CI started 11:00 UTC; an
  independent review (`AUD2/BRIEF-REVIEW.md`) runs before `dev/mo-mode` moves.
- **Independent review, 11:05–11:20 UTC** (`AUD2/REVIEW.md`; read-only): **"merge with one fix"; no soundness
  defect in any of the six changes.** By reading: the field path still launches every batch's check exactly
  once (a skipped one fails the existing "checked exactly once" account); the transpose count has no false
  failure on partly filled chunks, empty classes, wraps or 64-lane planes; the new comparisons cannot be
  satisfied by the defects they are for.
  - *Must-fix:* B2's host comparison at base 65 (527,000 big-integer digit counts on one thread while the card
    waits: the 2.4 s). Compute them on the sampled check's CPU thread, which finishes long before the card.
  - *Should-fix:* no test runs B2's comparison where the range's clipped ends are in play; nothing has run at
    64 lanes; **a pre-existing shape of the SPIR-V store-merge trap in the wide kernel** (`gpu_wide.rs:416–418`:
    two atomic stores of one value in one block, the initial common-digit masks). I read it: the second mask is
    only ever ANDed, so an uninitialised start can remove skips, not add false ones: safe, possibly slower
    through Vulkan at base 65.
  - *Notes:* the transpose count reads the registers before they are stored, so a wrong store position is
    still sampled-check only; the evidence that the sampled check used to be the only guard now lives only in
    the audit's files.
  - *On the production variant's digit test:* it cannot be tested at start-up (only a real nice number makes
    it write); the cheapest cover is the existing gated mode of production's check on the sampled slice, per
    field, compared word for word with the host.
- **After the review, 11:18–13:20 UTC** (the same engineer; `AUD2/FIXES-NOTES.md` "After the review"; branch
  head `ed701d6d`; fork CI on it green: 46260095051, 46260097415):
  - *The must-fix:* the host's digit counts are computed on the sampled check's CPU thread and looked up in
    the rerun; every entry is still compared. Cost of the check comparison per field, fields 2–3 of
    three-field processes on the RTX 3060: base 65 +0.13 s (0.13 %) through CUDA and +0.15 s (0.16 %) through
    Vulkan (it was +2.0 s); base 64 +0.13 s (0.22 %) and +0.16 s (0.26 %), the gated mode included. A one-time
    0.4–0.5 s per process for the extra kernel variants.
  - *The gated mode at base 64 (the review's suggestion, done):* the sampled slice's rerun also runs
    production's existing gated check mode and compares every entry's distinct-digit count, gate and digit
    mask with a host model. So the digit test of production's check source is compared on about 340,000 real
    entries per field; `check_kernel` unchanged. Still another compile than the hits variant, whose final
    select and write stay outside.
  - *Clipped ends:* a new test runs all 1,976 slices of the small-base shapes with f0 ≥ 1 through the rerun's
    comparison on a production join: passes on CUDA, Vulkan and Metal. No entry ever comes back clipped.
  - **The store-merge trap was live in base 65's kernel:** the SPIR-V module at `a5e44146` has 7 atomic stores
    and no initial store into the second common-digit mask; after the split, 8. Every base-65 instance's
    first round through Vulkan/SPIR-V ran with that mask uninitialised. Safe by construction (the mask is
    only ANDed: it can lose skips, not add them); the kept-chunk counts of field 77777 are identical before
    and after, so no skip was lost there. No other place in either file has the shape. Open PR #278 (the CI
    check that SPIR-V keeps every atomic operation) is the check that catches this class.
  - Full device set and all new tests on CUDA and Vulkan (RTX 3060), brute force on the GTX 1060, the tier
    and nine new tests on Metal (M4); counts of field 77777 unchanged at both bases; `just lint` clean.
  - Five intermediate commits (`364776b1`..`8b34cd68`) do not compile (pushed before a compile check; fixed by
    `ed701d6d`). They stay in the fork branch's history; pull requests are cut as fresh commits.
- **Merged for CI:** `dev/mo-merge-1129` `90d58d81` = `ed701d6d` merged onto `e3bc4300`; production's
  `cubecl_join.rs` untouched; fork CI 46267203179 and 46267205747 green (14:54 UTC). **Merged:
  `dev/mo-mode` fast-forwarded e3bc4300 → 90d58d81.**
- eventeo today (audit, fixes, follow-up): 1.30 kWh.

## AUD.2 Second independent soundness audit of the middle-out join, at `23823929`: no way found to lose a candidate with every check passing; four gaps reproduced on a card (2026-11-29 05:46–08:15 UTC, auditor, ivory and eventeo's RTX 3060 through Vulkan and CUDA; `AUD2/BRIEF.md`, `AUD2/AUDIT.md`, `AUD2/runs/`; tests on fork `aud/mo-soundness-2` 561d97a7)

The first whole-path audit was MO.4 (2026-11-18); eleven days of changes since.

| finding | path | what it is | evidence | what sees it today |
|---|---|---|---|---|
| **B1** | base 65 | the field's nice numbers are read after the sampled slice is run again, so a nice number in the sampled slice is reported twice (`gpu_wide.rs:4473–4478`; base 64 reads first) | base-10 field: `[69, 69]` with the sampled check on, both runtimes | nothing in the library; the development server answers 422 and the client stops. I verified the order in the code |
| **B2** | both | the final check kernel is compared with nothing: a wrong input to it (or a wrong rebuild of n) passes every count and the sampled check, which stops at the prefiltered list | an injected wrong input: the field path returns Ok with clean counts on both paths and runtimes; the check in probe mode against the host sees it at once (5,413 of 5,413 and 505,534 of 527,041 entries differ) | nothing in production; probe-mode tests in CI (never at 64 lanes) |
| **B3** | both | the phase-2 ballot transposes have no count: one spurious bit per round loses 0.023 % of survivors with every account passing | confined to 1 slice in 64: 16 of 16 field runs passed every check | the sampled check only. A cheap count exists: a chunk's columns hold exactly 20 · (valid rows) bits |
| **B4** | base 65 | the sampled slice's field-run counts are compared by survivors only (base 64: survivors and checked) | a field-run-only prefilter fault: 35,031 checked n dropped, Ok | nothing (base 64 is loud on the same fault) |

- **Counters at 128 slices per group (my claim verified, with corrections):** the per-unit `flat` is the
  largest word that is read: 507.7M in a real group of 128 at base 64 (8.5× under 2^32; about 4.2× at 256), and
  it enters no account; nor do `children`, `chunks`, `kept` (a wrap of each passes everything and changes only
  telemetry; shown by injection). A wrapped `survivors` word is loud. A group-wide word `C_LSLOTS` already wraps
  and is read by nothing (dead). No capacity has under 1.76× margin; all are loud past the cap.
- **Parity at the route's group size:** 420 slices' counts through the field path at 128 slices per group
  (280 at base 64, 140 at base 65; six seeds; Vulkan and CUDA) equal the CPU reference; 27 slices n for n;
  every group of 128 equals its slices run one per group.
- **The sampled check in numbers:** a defect touching 1 slice in 10^5 has a 7 % chance of never being seen
  in all of base 64; 1 in 10^6, 77 %. For a defect the check can see, at most about one field's share of the
  base's odds is lost before it fires. What it cannot see at all: B2, B4, B1's duplicate, and anything shared
  by the device and the Rust CPU reference.
- **Never run at 64 lanes** (the RX 9070 XT last ran `66305ada` on 11-25): on base 64, four new counts (each
  loud if wrong) and the group of 128, no data-path line; on base 65, two new data paths (`wanc`, the compact
  tops list). The check's probe test and the fault tests with the split emulation have never run or been
  compiled at 64 lanes. The list a run on that card must cover before production is the audit's §6.
- **The client path re-read at this head:** the mode review's conclusions hold; a failure in a later group of
  a 128-slice field returns an error before any submission.
- eventeo 05:56–08:12 UTC. Fixes: AUD.3 (`AUD2/BRIEF-FIXES.md`), the same day.

## DOC.2 The design document and map describe the branch head of 2026-11-28 (`23823929`); the odds statements corrected throughout (2026-11-29 05:46–06:00 UTC, writer agent, ivory, documents only; `DOC/BRIEF-2.md`, `DOC/NOTES-2.md`; `../2026-11-midout-design/`)

- `tools/check_refs.py` (now at `DOC_HEAD = 23823929`): **90 references, 0 bad** (53 of 89 were stale line
  numbers at the start; one added, `route.rs:25`, the group size). The 108 inline references the checker does
  not read were mapped by diff and printed; I spot-checked five against the code.
- The "since the commit this text describes" paragraph is gone; its content sits in §2, §4, §5, §6.9, §6.12,
  §7 and §9. §8 has rows for the RTX 3060 at the current code, the group-size measurement and the GTX 1060;
  the parked four-chunk layout is two sentences in §6.13.
- §9 now says: no 64-lane hardware has run code added after 2026-11-25; 128 against 256 slices per group is
  unmeasured on the RX 9070 XT; a base-64 field does not fit 3 GB through Vulkan.
- **Odds:** the two paragraphs corrected by hand (§1, §8) kept; one leftover found and fixed (§9 still counted
  the withdrawn base-order question among the server proposal's). Nothing in the text or map now says base 65
  is the larger share or should run first.
- Listed, not resolved (in the notes): the per-lane counts' cost (under 0.2 % measured 11-27, +0.3–0.4 % at
  base 64 on 11-28; the document quotes the later), base 64's peak memory on the 3080 against the 3060.
- Not done: the static overview image still says "local coordinator". The map rendered afterwards by me in the
  Playwright container (`tools/shot_map.cjs`): 38 nodes, no bad panel, no script error.
- 855 lines (825 before).

## B65.10 Production's route synchronises every 128 slices instead of 16: fork `dev/mo-group` `23823929`; groups 128 and 256 measured at both bases and on the 3 GB card (2026-11-28 11:23–11:56 UTC, the director; eventeo; `B65/scripts/runs_group2.sh`, `runs_1060.sh`, `B65/runs/group2/`; build `hk1-bench-spv` / `hk1-bench-cuda` = `6abf5743`)

Same cells as B65.8 (RTX 3060 through Vulkan/SPIR-V, the timed field after a warm-up, six busy loops for "busy"),
with a group-16 pair in the same session. fs per admissible n; counts equal in every cell.

| slices per group | base 64 quiet | base 64 busy | base 65 quiet | base 65 busy | card memory |
|---|---|---|---|---|---|
| 16 | 3.2221 (B65.8: 3.2621, 3.2774) | 3.4308 (3.4216) | (B65.8: 5.7653, 5.7712) | (5.9444) | 3,752 / 6,379 MiB |
| 64 (B65.8) | 3.2557 | 3.3197 | 5.7579 | 5.8224 | 3,764 / 6,391 |
| **128** | 3.2491 | **3.2902** | 5.7479 | **5.7720** | 3,770 / 6,397 |
| 256 | (B65.8: 3.2586) | (3.2716) | 5.7615 | 5.7630 | 3,770 / 6,397 |

- **Under a busy host the time falls with every step:** base 64 3.42–3.43 → 3.32 → 3.29 → 3.27; base 65 5.94 →
  5.82 → 5.77 → 5.76. Against a quiet host (3.22–3.28 and 5.75–5.77 over the two sessions) the loss is 4.6–6.5 %
  at 16, about 2 % at 64, 1.3 % at 128 and 0.4 % at 256 for base 64; 3.1 %, 1.1 %, 0.4 % and 0.0 % for base 65.
- **Quiet host:** no difference that exceeds the 0.9 % spread between sessions.
- **GTX 1060 3 GB through CUDA** (one field each): group 16 8.976 fs, group 256 9.144 fs (the second run on a
  warmer card; one run each, so no conclusion on speed), 2,751 MiB at both: the larger group fits. **Through
  Vulkan the bench's allocation fails at start on this card at any group size** ("Memory page 0 doesn't exist",
  loud, 2,822 MiB): a base-64 field does not fit 3 GB through wgpu with today's capacities. Noted, not pursued:
  no 3 GB card runs the search through Vulkan.
- **The change:** `GROUP` 16 → 128 in `common/src/midout/route.rs`, one commit on `dev/mo-group`. 128 and not
  the drivers' limit of 256: a group's per-unit counters are u32 and the largest (the pairs before the keep
  mask, a telemetry count) is within a factor 3.5 of wrapping at 256, a factor 7 at 128; I give up 0.2–0.6 %
  under heavy load on this card for the margin. Which of 128 and 256 is right for the RX 9070 XT, whose
  slices are 3.3 times shorter, is for a demoux window to say (an argument of the bench).
- Fork CI on `23823929`: device parity 46141878365 and the full matrix 46141880493 green (13:38 UTC).
  **Merged: `dev/mo-mode` fast-forwarded to `23823929`.**

## B65.9 The ACO study's layout (V5) on the RTX 3060: exact at 32 lanes, and 4–14 % slower there; parked (2026-11-28 10:05–11:24 UTC, the director; eventeo; `B65/scripts/v5/`, `B65/runs/v5-ab/`, `B65/runs/v5-tests/`; `exp/mo-wide-aco` `a4fb3543` against its base `f503a13c`)

Two alternating rounds, the timed field t 77777 after a warm-up field, fs per admissible n; counts equal in all
16 runs (base 64: 48,216,914,309 survivors / 1,384,731,444 checked; base 65: 69,601,522,205 / 2,222,575,676).

| RTX 3060 | base `f503a13c` | V5 `a4fb3543` | change |
|---|---|---|---|
| Vulkan/SPIR-V, base 64 narrow | 3.2224, 3.2803 | 3.7439, 3.6908 | **+14.3 %** |
| Vulkan/SPIR-V, base 65 wide | 5.8243, 5.8231 | 6.0607, 6.0533 | +4.0 % |
| CUDA, base 64 narrow | 3.3405, 3.3444 | 3.6834, 3.7339 | **+11.0 %** |
| CUDA, base 65 wide | 6.1183, 6.1165 | 6.7109, 6.6575 | +9.3 % |

- **Exact at 32 lanes:** every device test passes through CUDA and through Vulkan (card tier 8 of 8, wide and
  narrow slices against the CPU with and without sharing, both fault tests, both sharing tests, the forced
  64-lane compile). The 64-lane transpose with its rotated stores has still run nowhere.
- **By the rule written beforehand:** slower by more than 2 % at base 64 on this card, so it cannot be the
  common path. As a 64-lane-only variant its bar on the RX 9070 XT is ×1.05 of a base-64 field, and its own
  model promises about 3 % of a base-64 field and 5 % of a base-65 field there (−6 % and −10 % of one phase).
  **Parked** on the scratch branch. Not asked for demoux time on its own; if a window has minutes to spare,
  one timed pair at 64 lanes settles it.
- **What the card says about the model:** on NVIDIA the cost is not where ACO's count puts it for RDNA4 (the
  card draws 10–18 W less under V5: the lanes wait more). The model was built for another card and I do not
  read this as evidence about the RX 9070 XT either way.

## B65.8 The loss under a busy host is the pause between groups of slices: group 256 removes it at base 64 (4.6 % → 0.1–0.4 %), group 64 removes about two thirds at both bases; no code (2026-11-28 09:34–10:05 UTC, the director's script run by the hooks engineer; eventeo's RTX 3060 through Vulkan/SPIR-V; `B65/AHEAD-DESIGN.md`, `B65/scripts/runs_group.sh`, `B65/runs/group/`; build `hk1-bench-spv` = `6abf5743`)

Each cell: a warm-up field then the timed field (base 64: t 77777 on the narrow path, `--threads 5 --no-cpu-check`;
base 65: t 77777 on the wide path), the benches' `--group` argument only; "busy" = six shell loops on the six
cores. fs per admissible n of the timed field; counts equal in every cell.

| slices per group | base 64 quiet | base 64 busy | loss | base 65 quiet | base 65 busy | loss | card memory |
|---|---|---|---|---|---|---|---|
| 16 (today's default) | 3.2621, 3.2774 (first and last cell) | 3.4216 | **+4.6 %** | 5.7653, 5.7712 | 5.9444 | **+3.1 %** | 3,752 / 6,379 MiB |
| 64 | 3.2557 | 3.3197 | +2.0 % (+1.5 % against group 16 quiet) | 5.7579 | 5.8224 | +1.1 % (+0.9 %) | 3,764 / 6,391 |
| 256 | 3.2586 | 3.2716 | **+0.4 % (+0.1 %)** | not run | not run | | 3,770 |

- **Rule written beforehand** (group 64 recovers at least half of the loss at base 64 → the pause is the cause):
  met. Group 64 recovers 58–67 % at base 64 and 63–69 % at base 65; group 256 recovers 91–99 % at base 64.
- **Quiet host:** no measurable change (−0.2 to −0.4 %, inside the 0.5 % between the two group-16 cells).
- **Memory:** +12 to +18 MiB. My worry that a larger group keeps every slice's lists alive was wrong.
- **Consistent with the runtime's source** (`B65/AHEAD-DESIGN.md`): at group 256 the host's time in `sync` and
  reads falls from 55.5 s to 14.1 s per field; the rest of its waiting is the runtime's throttle after 512 launches.
- **Consequence:** the look-ahead design is not needed: one constant gets over 90 % of it. Production's route
  uses `GROUP = 16` (`common/src/midout/route.rs`, "the benches' default"). The drivers accept up to 256; the
  limit is the per-unit u32 counters of a group (the largest observed count wraps after about 900 slices, so
  256 leaves ×3.5 and 128 leaves ×7). Next (B65.10): groups 128 and 256 at both bases and on the 3 GB card,
  then the constant on the dev branch.
- **For the RX 9070 XT:** its slices are 3.3 times shorter, so the same pause is 3.3 times the share. This is
  the likely cause of the 6–10 % it lost with the desktop in use on 2026-11-25 (WIN3.1), and a ten-minute
  check there needs no new code (`--group 256` on the bench).

## B65.6 The five split-fault hooks compiled out of production kernels; `dev/mo-mode` → `87620a18`; the wide expansion's lookups killed on Vulkan (2026-11-28 05:46–10:06 UTC, engineer; eventeo, the M4, the fork's CI; `B65/BRIEF-HOOKS.md`, `B65/HOOKS-NOTES.md`, `B65/runs/hooks/`; fork `dev/mo-hooks` 6abf5743 + 87620a18)

- **Step 1.** The fault emulation of the seven kernels that carried it (`wide_kernel`, `wanc`, `wtops5`,
  `wexpand`; `g2_kernel`, `anc8`, `expand_kernel`) is a comptime value `emul`, false from the constructor in
  every production path, set only by tests (`set_split_emulation`, crate-private); `set_fault` panics on a
  split fault without it. The per-lane counts stay in production's kernels.
- **What the fault tests prove now:** the host's checks fire on the kernels built with the emulation;
  production's kernels are the same source with those blocks compiled out. Evidence that the two builds agree:
  equal counts without a fault (asserted in the fault and sharing tests, slice by slice over 128–130 slices,
  and the sampled slice against the CPU n for n); on the M4's WGSL the two builds differ only by the emulation
  blocks (structure, names abstracted). I read both drivers' diffs: the code outside the blocks is the code
  before the hooks, and the independent counts are taken before the emulation zeroes anything.

| RTX 3060, fs per admissible n | before the hooks `73bc0065` | with hooks `f503a13c` | compiled out `6abf5743` | out against before |
|---|---|---|---|---|
| CUDA, base 65 | 6.0135 | 6.1069, 6.1125 | 6.0190, 6.0214 | +0.1 % |
| Vulkan, base 65 | 5.7653, 5.7563 | 5.8196, 5.8171 | 5.7588, 5.7587 | −0.04 % |
| CUDA, base 64 narrow (9 runs) | 3.2797 | 3.3411, 3.3325 | 3.2939 | +0.4 % |
| Vulkan, base 64 narrow (9 runs) | 3.2556 | 3.2741, 3.2661 | 3.2647 | +0.3 % |

  The 0.3 % line is met at base 65 and on Vulkan at base 64, and missed by 0.1 % through CUDA at base 64: what
  is left is the per-lane counts (which stay) and noise.
- **Tests on `6abf5743`:** the full device set through CUDA and Vulkan (RTX 3060), brute force on the GTX 1060
  through both, the M4 through Metal incl. a base-65 field with the sampled check; counts equal to
  yesterday's; fault messages unchanged. Fork CI on `87620a18` (a clippy attribute on top): device parity
  46115059232 and the full matrix 46115061293 green; the lint step now covers both variants (71 shaders, 0
  flagged). **Merged: `dev/mo-mode` fast-forwarded to `87620a18` (10:08 UTC).**
- **Step 2, the wide expansion's lookups** (one 16-byte context per top slot; the prefilter's fixed
  super-digits once per record): exact on all three runtimes incl. brute force; base 65 −2.3 % through CUDA
  (the expansion itself 4.40 → 3.85 ms per slice), **−0.26 % through Vulkan, 0 on Metal: under the 1.5 % line,
  not pushed** (patch `B65/scripts/hooks/step2-v1.patch`). The SPIR-V and WGSL compilers already hoist what
  NVRTC recomputes. Available for the CUDA fleet alone if ever wanted.
- **Deviation:** the engineer's two commits carry the trailer of the model that wrote them (Opus), not the
  one the brief named. They are pushed, so they stay as they are.
- eventeo 05:52–09:34: 0.82 kWh.

## B65.7 The main kernels' word loop under the RX 9070 XT's compiler, offline: a layout that reads each probe's digits once for four chunks removes 21 % (base 65) and 17 % (base 64) of the loop's modelled cycles; not yet run on any card (2026-11-28 05:46–07:10 UTC, engineer, ivory offline; `B65/BRIEF-ACO.md`, `B65/ACO-RESULTS.md`, `B65/aco/`; fork scratch branch `exp/mo-wide-aco`, V5 for both kernels = `a4fb3543`)

Mesa 26.0.8 RADV/ACO for GFX1201 on the drm-shim (container `g2mesa`); instruction counts are measured compiler
output, cycles are the model of `G2/port/model_rdna4.py` plus a bank-conflict model of the engineer's own.

| kernel, plane width 64 | word loop per wave-iteration: VALU / SALU / LDS ops | slots | model bound per slot | registers / shared memory / waves |
|---|---|---|---|---|
| `wide_kernel` b65, head `f503a13c` | 189 / 54 / 41 | 128 | 2.953 (VALU-bound; LDS at 87 %) | 120 / 21,504 B / 12 |
| `wide_kernel` b65, V5 | 297 / 73 / 75 | 256 | **2.328 (−21 %; LDS-bound, 3.4 % above the reads' floor)** | unchanged |
| `g2_kernel` b64, head | 169 / 51 / 39 | 128 | 2.641 | 120 / 21,504 B / 12 |
| `g2_kernel` b64, V5 | 278 / 65 / 71 | 256 | **2.203 (−17 %)** | unchanged |

- **V5:** one list entry per lane covering four chunks (lane t takes chunks (t % 16) ^ 4k), so a probe's digits
  are read, extracted and turned into a row address once for four chunks; slices stored digit-major so a
  16-lane group still reads 16 distinct bank pairs; the plane-width-64 transpose stores rotated over the four
  tasks' chunks. Same words, masks and set of records; the records' order in a slab changes. With the work it
  adds outside the loop, one round's transpose-and-pairing phases model at −10 % (base 65) and −6 % (base 64),
  using base 64's list length for both (base 65's was not counted).
- **Rejected on the way:** two or four chunks per lane in today's layout (VALU −24 to −41 % per slot) turn the
  conflict-free reads into digit-dependent bank conflicts (×1.9–2.1 in the model) in a loop already at 87–92 %
  of its shared-memory bound.
- **Wide against narrow, the 20 VALU:** 10 digit extraction (digits 16–17 split over the words' top nibbles),
  6 the 18th digit's address and ORs, 4 the record's first word. Two-word masks, digits 64..b and the pad row
  cost nothing in this loop.
- **Yesterday's count and fault hook cost nothing in this loop** (wide 187 → 189 VALU, narrow 171 → 169).
- **Checked:** lavapipe parity (8-lane planes) for V2–V6 wide at b40 and b65, V1 and V5 narrow on two slices;
  both fault tests on V5. **Not checked anywhere: the 64-lane transpose with its rotated stores** (only an AMD
  card runs 64-lane planes), and no timing on any card.
- **My reading of the base-64 diff** (`git diff f503a13c a4fb3543 -- common/src/midout/gpu.rs`): the lane map
  covers each (entry, chunk) once, the record fields and slots are as before, the rotated stores write the
  same rows under the same guard; I found no fault. The model has been wrong on this card's shared memory
  before (CW, PS: predicted gains that measured slower), so I take the 21 % and 17 % as a reason to measure,
  not as a result.
- **Verdict:** kill line not met (three ideas without 8 % of the modelled loop). Next: B65.9, the variant on
  eventeo's NVIDIA cards (exactness at 32 lanes through CUDA and Vulkan; whether it is neutral or better
  there); then the RX 9070 XT when a window is granted.

## YIELD.2 Correction of YIELD.1: with the residue factor of the published odds model, base 64 holds 73 % of the reachable odds and base 65 27 %, not the reverse (2026-11-28, the director; `YIELD/yield2.py`, `yield2.txt`)

**What was wrong.** YIELD.1 (2026-11-26) priced each base with E_b = N_b · b!/b^b, taken from my own
`CX/ecount.py`, whose comment says the residue filter "leaves the total expectation unchanged". That is false,
and the project's published model has had it right since September
(`../2026-08-cost-probability/METHODOLOGY.md` §2): λ_b = N_b · b!/b^b · R_b · α_{b,3}/P₆. A pandigital string
has a fixed digit sum, so conditioning on the digit-sum congruence multiplies the odds of an admissible n by
b − 1, and R_b/(b − 1) of the range is admissible: the net factor is R_b, the number of admissible residues
(a base with R_b = 0 has no nice number at all, which the formula without R_b cannot say). R is 8 at base 64
and 1 at base 65. Found by re-deriving the model while writing today's notes; my memory notes of October had
the right total (0.19 % for the rest of b60 to b65) and I did not check YIELD.1 against them.

**The corrected table** (λ from the published model's own code, `build.lam`):

| base | R/(b−1) | admissible n | λ (published model) | YIELD.1's E (no R) | λ per admissible n (b64 = 1) | days of the RX 9070 XT |
|---|---|---|---|---|---|---|
| 62 | 2/61 | 3.13e20 | 4.25e-4 | 2.24e-4 | 7.7 | 4 (at 1.0 fs) |
| **64** | **8/63** | 4.80e21 | **8.51e-4** | 1.22e-4 | **1** | 56 (at 1.0 fs) |
| 65 | 1/64 | 4.34e21 | 3.17e-4 | 3.32e-4 | 0.41 | 152 (at 3.02 fs) |
| 68 | 2/67 | 8.26e22 | 3.10e-4 | 1.68e-4 | 0.021 | 2,900 (at 3 fs) |
| 69 | 2/68 | 2.01e23 | 2.94e-4 | 1.54e-4 | 0.008 | 7,000 |
| 70 | 4/69 | 2.98e24 | 1.55e-3 | 4.29e-4 | 0.003 | 103,000 |

- **Bases 64 and 65 together: λ = 1.17e-3; base 64 is 72.9 % of it in 27 % of the machine time, base 65 is
  27.1 % in 73 %.** YIELD.1 had the two odds shares the wrong way round; its time shares stand.
- **Per day of a card base 64 yields 7.3 times what base 65 does on the RX 9070 XT** (1.53e-5 against 2.09e-6
  a day; 1.0 and 3.02 fs per admissible n) **and 4.5 times on the RTX 3060 through CUDA** (3.28 and 6.12 fs).
  YIELD.1's "the two bases tie per day" and "on CUDA cards base 65 is the better buy, ×1.5" are both wrong.
- **Base 64 goes first on every card; there is no question of order.** The question I added to the server
  proposal (`G2/PROPOSAL-B.md` §9 item 8) is withdrawn.
- **What stands:** bases 64 and 65 are the whole realistic horizon (base 68 costs 19 times more per unit of
  odds than base 65 and 47 times more than base 64); base 65 is 73 % of the time to finish both, so a percent
  gained on its path still shortens the whole run 2.7 times as much as a percent on base 64's.
- **What changes in priorities:** a percent on base 64's path buys 2.7 times the odds per day that a percent on
  base 65's does, and base 64 runs first. The open item on base 64's path is the 6–10 % it lost on the
  RX 9070 XT while the desktop was in use (WIN3.1); the group-size sweep (B65.8) and any demoux window go to
  base 64 first. The three days of work on base 65's path (B65.1–B65.7) keep their measured gains (about 11 %
  of 152 days) but were ranked above base 64's by a wrong number.
- The running total of λ from base 58 passes 1 between bases 110 and 120 under the published model
  (`CX/NOTES.md` says 125–128 under the formula without R).

## B65.5 Every list appended by ballot or plane scan in the middle-out kernels now has a count its lanes keep apart from the ballot; the review's fixes; base-65 gains merged (2026-11-27 09:07–12:03 UTC, engineer, eventeo, the M4, the fork's CI; `B65/BRIEF-FIXES.md`, `B65/FIXES-NOTES.md`, `B65/runs/fixes/`; fork `dev/mo-wide-b65b` f503a13c = merge 73bc0065 of `dev/mo-wide-b65` into c16d48e9 plus 7 commits; fast-forwarded into `dev/mo-mode` by me at 12:10 UTC; 0.59 kWh)

- **The audit** (table in the notes): appends whose only count came from the ballot or plane scan itself:
  wide `wtops5` (the review's finding), `wanc`, `whist`, the main kernel's slab appends, `wexpand`; **and their
  narrow twins on base 64's path: `anc8`, `hist2`, `g2_kernel`'s slab appends, `expand_kernel`.** Each now
  keeps a per-lane count in shared memory that the host compares with the list's own count. Already
  independent: `wtops1` (scan of per-lane segment counts), the main kernels' child lists. Not appends: narrow
  `tops5` (plain atomics; the review's suspicion did not hold). **Left as it was:** the main kernels' phase-2
  ballot transposes are data, not appends; a lane lost there changes survivor sets and is covered by the
  sampled check only.
- **Faults:** five new ones that model a split plane (`F_T5_SPLIT`, `F_ANC_SPLIT`, `F_EXP_SPLIT`, `F_SLAB_SPLIT`,
  and `F_DROP_PARENT` now failing on the per-lane count); for three of them the old counts would have passed.
  Every existing fault message byte-identical on every runtime.
- **The review's findings:** the compact list's own count read back; the shared parents against brute force n
  for n and through the field path, clipped range ends included (empty lists made legal: base 13 has two);
  `F_ANC_DROP`, a wrong shared list with consistent counts, caught by the sampled check's field-run comparison
  on all three runtimes; the forced-width-64 compile path and the lint's dump cover `wanc` and the per-width
  `wtops1`; a failed list allocation fails the field loudly.
- **Tests on f503a13c:** all wide and narrow tests through CUDA and Vulkan/SPIR-V (RTX 3060; brute force on the
  GTX 1060), the wide tests and brute force through Metal (M4); counts of base-65 fields 13731 and 77777 and
  base-64 fields equal to all earlier runs. Fork CI: device parity 45979920949 (lavapipe WGSL and SPIR-V, lint
  step 63 shaders 0 flagged, Metal) and the full matrix 45979925310 green.
- **Cost:** +1.5 % of a field through CUDA (base 65 22.55 → 22.88 ms per slice; base 64 narrow +1.3 to 2.0 %),
  +0.8 % through Vulkan. **The counts themselves cost under 0.2 %: the same head without the five split
  faults' emulation code times equal to before. The 1.5 % is the fault hooks in the main kernel's slab loop.**
  Follow-up: compile those hooks out of production kernels (a full test round on three runtimes).
- **Two failures on the way, both loud:** two atomic stores of one value in one block (the CubeCL SPIR-V
  merge trap again: every slice failed on lavapipe's SPIR-V run; cleared in separate blocks now); a fault that
  never reached `wtops5` because its list is cached per group (first Metal run; `set_fault` drops the cache).
- **Net at base 65 on the RTX 3060 against the morning's head:** CUDA 6.43 → 6.12 fs (−4.8 %), Vulkan 6.20 →
  5.81 (−6.3 %), with the hooks' 1.5 % still to come back.

## B65.4 Base 65 on the wide path: parents shared across a slice digit (−1.1 ms per slice) and a compact tops list (−0.35 to −0.65 ms): the field 6.3 % faster through CUDA, 7.2 % through Vulkan; the tops stage is compute-bound, not launch-bound (2026-11-27 05:48–08:53 UTC, engineer, eventeo's RTX 3060; `B65/BRIEF-LEVERS.md`, `B65/LEVERS-RESULTS.md`, `B65/runs/levers/`; fork `dev/mo-wide-b65` 8f8ab3c1, 19be987c, a7ea3890 on 0b6e22e1; 0.556 kWh)

| RTX 3060, base 65, field 77777, two alternating rounds | baseline 0b6e22e1 | a7ea3890 |
|---|---|---|
| CUDA: whole field, fs per admissible n | 6.427, 6.424 | **6.017, 6.023 (−6.3 %)** |
| CUDA: tops / parents, ms per slice | 2.57 / 2.83 | 2.22 / 1.73 |
| Vulkan/SPIR-V: whole field | 6.201, 6.202 | **5.751, 5.758 (−7.2 %)** |
| Vulkan/SPIR-V: tops / parents | 3.04 / 2.82 | 2.39 / 1.80 |
| CUDA: base 64 through the wide path | 3.596 | 3.413 (−5.1 %) |

- **My premise about the tops stage was wrong.** I had read "the same 2.6 ms on a 3080 and on the 3060" as a
  stage that does not scale with the card (too few threads or launch latency). Measured split at base 65:
  `wtops1` 1.04 ms (compute-bound: the certificate arithmetic of 2.84M valid-parent prefixes, card 98 % busy),
  `wtops2` 1.04 ms (bound by five scattered writes per top), `wtdigz` 0.31, host 0.12, `wtops5` 0.05. Capping the
  grids only hurt (2.35–2.96 ms); no serial step. The 11-19 "same time on a 3080" was first code and is not
  reproduced as a latency bound. The change: a compact list of certified tops and one 32-byte record per top
  (2.57 → 2.22 ms CUDA, 3.04 → 2.39 Vulkan): above the 2.0 ms kill line on CUDA, so the step stopped. A fast path
  for `wtops1` (5 limbs instead of 7) was exact and slower: dropped. The next step there needs profiler counters
  (`ncu` is admin-only on eventeo).
- **Parents:** the narrow path's sharing ported (`wanc_kernel`, the field driver, fault `F_SKIP_ANC`, test
  `wide_field_parent_sharing_is_exact_and_loud`): 2.83 → 1.73 ms per slice. Memory at base 65: 65 lists at 3/8
  of 10.9M roots = 1.06 GB; peak 4.9 → 5.9 GB (CUDA). A whole base-65 field does not fit the 3 GB GTX 1060
  before or after (fails loudly), so the sharing excludes no card that could run it.
- **Exactness:** counts of both base-65 fields and the base-64 field equal 2026-11-26's; the wide tier, slice
  (now also comparing the tops themselves with the CPU reference's), fault and sharing tests pass through CUDA
  and Vulkan/SPIR-V; brute force on small bases through CUDA and (on the GTX 1060) Vulkan. Fault messages
  identical except one account word under `F_SKIP_TOPS` (the old `wtops2` placed stale flags of the previous
  slice; the new list is empty there). `just lint` passes on a7ea3890.
- **The wide expansion's extra 29 % per record** (note): it looks up each record's top through dependent loads,
  divides by a runtime value and recomputes per-top values per bit; closing it is about a day and worth at
  most 4 % of the field.
- **Not merged yet:** independent review commissioned (`B65/BRIEF-REVIEW.md`) and the tests run through Metal
  on the M4 first; the lint's dump must gain the new kernel when the branch is merged with `dev/mo-mode` c16d48e9.
- eventeo off at 08:52:31; plug at standby.

## LINT.1 The middle-out kernels under the WGSL lint for the old Apple division defect: 28 kernels dumped at widths 32 and 64, nothing flagged; CI now fails if one drops out (2026-11-27 05:48–07:35 UTC, engineer, mayalaran and the fork's CI; `LINT/BRIEF.md`, `LINT/NOTES.md`; fork `dev/mo-lint` c16d48e9, 6 commits on 0b6e22e1, fast-forwarded into `dev/mo-mode` by me at 07:36 UTC)

- **Dump:** two tests (`midout::gpu::tests::wgsl_dump_for_lint`, `midout::gpu_wide::tests::wgsl_dump_for_lint`)
  compile narrow base 64 (16 kernels and production's check) and wide base 65 (12 kernels) at the device's plane
  width and at forced widths 32 and 64, both prefilter forms, shared and unshared parents, tops on the device and
  on the host. **The lint flags nothing in them; no kernel changed.** That the lint can see them: a scratch build
  with the old miscompiled form put back into `hist2` was flagged at both widths.
- **CI:** `scripts/wgsl-lint.py` reads a kernel's base from a `b:` field too, takes comptime values in
  `--require` (`G2Kernel:w=64`) and has `--require-present` for kernels with no constant division; the lavapipe
  job's lint step runs the three dump tests with 21 new `--require` and 17 `--require-present` entries. Nothing
  weakened (diff of the script read by me). Fork CI on c16d48e9: device parity 45949807997 (58 shaders, 0
  flagged, nothing missing) and the full matrix 45949810962 (16 of 16) pass. On the M4: tier (b) 8 of 8, the
  client's 22 tests, the dump and lint clean.
- **Not covered:** plane width 16, the test-only probe modes, the bench-only `pf2=false`, the wide path at base 64
  and at 66–70, and anything after the WGSL (naga's MSL, CubeCL's own MSL compiler).
- **Development server:** `/status` has a `disagreed` count (accepted checks that differ from their canon); the
  end-to-end test checks 0 after a clean run and 1 on a state with a disagreeing check.
- **Upstream code, found on the way:** on any target other than x86-64 `cargo clippy -- -D warnings` fails on
  main fdbe07d3 (`unused_self` at `cpu_join.rs:986`, `unused_mut` at `:2093`: both used only on the AVX paths).
  A one-commit fix is on the fork branch `pr/macos-clippy-cpu-join` (ebba000e; clippy clean on the M4, fork CI
  45949549267 green). Independent review (`LINT/REVIEW-CLIPPY.md`): open as is; no other site of the
  pattern found by reading the 26 `target_arch` sites. I re-ran the recipe's workspace clippy on the M4 with
  fresh target directories: main fails with exactly the two errors, the fix passes (my first comparison shared
  one target directory and reported main as clean in 0 s: the stale-artifact trap again). The recipe's third
  command (`cubecl-spirv`) cannot build on macOS at all (`cubecl-wgpu`'s build script wants the Vulkan SDK).
  **Opened as #279 on 2026-11-27.**

## DOC.1 The design document and map re-based on `dev/mo-mode` 0b6e22e1 (2026-11-27 05:47–05:58 UTC, technical writer, documents only; `DOC/BRIEF.md`, `DOC/NOTES.md`; `../2026-11-midout-design/DESIGN.md` 790 → 810 lines, `interactive/midout-map.html`)

- `tools/check_refs.py` now reads the `mo-mode` worktree: **89 references, 0 bad** (14 bad at the start, all in
  the client and coordinator nodes). **All 21 inline `gpu_wide.rs:N` references in the map's wide notes had been
  wrong since `66305ada`** (the checker never read that text); fixed and checked by script
  (`tools/print_inline_refs.py`). Two wide notes saying the sampled check was "off by default at 65" were stale.
- DESIGN.md: header and §10 at the new head; §6.11 rewritten for the mode, the development server, the review
  and the runs on real cards (the hidden-flag text is gone); §7 with the client's tests and the CI matrix; §8
  with the RTX 3060 base-65 rows; §9 made true (no real server, the proposal's open points, base 65 on the RX
  9070 XT unconfirmed, Metal a warning, the lint gap); §1 says base 65 is about 73 % of what is within reach.
- Disagreements the writer listed instead of resolving (`DOC/NOTES.md`): base 65 under load 14.62 fs (B65.1) and
  14.25 fs (B65.3) are two heads; "the HTTP does not hold the card" rests on 61 s against 59 s, so the document
  quotes the numbers only. Read and spot-checked by me; three references to retired decision numbers replaced.
- Not done: the static overview image still says "local coordinator" (not regenerated); screenshots not re-taken.

## B65.3 The wide driver's result reads batched: base 65 through Vulkan under a busy host goes from 14.25 to 6.35 fs; 3 % faster quiet; exact and every fault as loud as before (2026-11-26 08:03–09:19 UTC, the same engineer, eventeo's RTX 3060; `B65/BRIEF-READS.md`, `B65/READS-RESULTS.md`, `B65/runs/reads-*`; fork `dev/mo-wide-reads` 457ad99a, 0b6e22e1 on `dev/mo-mode` 4fff25e7, fast-forwarded into `dev/mo-mode` by me at 09:20 UTC; 0.254 kWh)

- **Change:** `common/src/midout/gpu_wide.rs` only, +45 −12, no kernel change: `finish_group` collects the
  group's `cnt` and each ticket's `scount`, `ran`, `tstat`, `stat`, `est` and each slice's `acc`, `l5n`, reads
  them with one `read_async` (the narrow path's shape), then runs the same checks in the same order with the
  same error texts. Read by me before merging: collection and consumption orders agree; only a slice's first
  ticket carries the per-slice buffers.
- **Base 65, field 77777, fs per admissible n, counts equal to the morning's:**

| runtime, host | before | after |
|---|---|---|
| **Vulkan/SPIR-V, six busy threads** | **14.25** | **6.35** (×2.24; +2.6 % over its own quiet run) |
| Vulkan/SPIR-V, quiet | 6.381 | 6.191, 6.172 (−3.1 %); the card ≥ 90 % busy in 99 % of samples (77 % before) |
| CUDA, quiet / six busy | | −0.5 % / −2.5 % |
| base 64 through the wide path, CUDA | 3.591 | 3.566 |

  The kill criterion (more than 30 % still lost under load) is far from met: the serial reads were the mechanism.
- **Tests on the card, at the branch point and at the change, through CUDA, Vulkan/WGSL and Vulkan/SPIR-V:** the
  wide ordinary tier, `wide_slices_equal_cpu`, `wide_faults_are_loud` pass; all six fault messages byte-identical
  to the branch point's on every runtime; the narrow tests once through CUDA. `just lint` passes on 0b6e22e1.
- **The next step, written up and not built:** queueing group k + 1 before the reads of group k. Worth at most
  0.6 % quiet and about 3 % under load on the wide path, 4.9 % on the narrow path under load; needs `sync()`
  out of `finish_group`, an error path that waits for the queued group (the join is reused), and two groups of
  buffers alive at once (to be checked on the 3 GB card). Not small and safe: left.
- **To confirm on the RX 9070 XT:** that base 65 holds about 3 fs there with the desktop in use (the 11-25 run
  was 4.8–4.9 fs). A few Vulkan processes segfault at exit after printing their results (not investigated).
- eventeo off at 09:18:18; the plug at standby.

## MODE.3 The client-mode branch through the whole CI matrix; Metal as a warning and the real client on the M4; the review's findings fixed (2026-11-26 05:50–09:04 UTC, engineer, mayalaran and the fork's CI; `MODE2/BRIEF-FIX.md`, `MODE2/FIX-NOTES.md`, `MODE2/qemu-probe/`, `MODE2/m4-runs/`; fork `dev/mo-mode` f61cf79e → 4fff25e7, 21 commits)

- **CI:** the fork's full matrix on 4fff25e7 passes all 16 jobs (run 45777405453: i686, armv7, arm-musl, aarch64,
  both macOS jobs among them) and the device-parity run passes on lavapipe and Metal (45777409152).
  - `coord::tests::b65_padded` sampled with a `usize` step that does not fit 32 bits: now u128.
  - The ordinary-claim refusal is tested as a plain function (no socket); the 404 test keeps its socket and
    skips, with the reason, where the 32-bit container refuses `bind`.
  - **The kills under emulation (aarch64, armv7, arm-musl): qemu-user keeps the memory of every guest thread
    that ever ran** (229 KiB per thread on the aarch64 image, 665 KiB on armv7, measured with a probe in the CI's
    own images), and `cpu::tests::threaded_slice_join_equals_single_threaded` started 231,506 threads (2.3 s and
    9 MB natively, about 53 GB under emulation). Not a library defect. The test now runs 4 slices per base;
    the every-slice form moved to the card tier.
- **Metal:** the refusal is a warning at start (checked on an M4 under macOS 27.2 through WGSL; other Apple
  GPUs, older macOS and CubeCL's MSL compiler not checked; the per-field sampled check stays on). **A gap found
  on the way: the project's WGSL lint for the Apple division defect does not dump the middle-out kernels**
  (they were linted once by hand on 2026-11-19); read by eye today, none has the miscompiled form; adding them
  to the lint's dump is open.
- **The real client on the M4:** plain `nice_client midout --api-base http://127.0.0.1:8471 --repeat` (the
  macOS GPU feature set) fell back from CUDA to Metal and searched three base-64 fields in 235.4, 236.9 and
  234.6 s; all `canon`; audit exit 0. A SIGTERM during a submission in flight: the client finished it
  (`already_recorded`) and exited within 1 s; audit clean.
- **Review findings (MODE.2):** A1, A2, B1–B7, C1–C4, C6 fixed, one commit each with a test or an M4 run
  (table in the notes §4). Submissions are retried for an hour (the claim's lifetime); claims keep
  `--api-max-retries`. Open: C5 (a question for the proposal), a disagreement count in the development
  server's `/status`, the refusal of a software renderer (it arrives with upstream #277).
- Two regressions of the fixes themselves, caught by the matrix and fixed: tokio's signal support broke the
  client tests on i686 (now a small flag-setting handler); two end-to-end tests timed out on the macOS runners
  waiting for the development server (it no longer does a reverse DNS lookup at start).
- Noted, not changed: clippy on macOS fails in `common/src/cpu_join.rs` (existing code on a path only
  aarch64-apple compiles; CI's lint runs on Linux).

## B65.1 Base 65 on an RTX 3060: the head is faster than the trunk on both runtimes; host CPU load through Vulkan more than halves the wide path's speed (thousands of small blocking reads), which matches the slow run on the RX 9070 XT; stage profile (2026-11-26 05:49–08:00 UTC, engineer, eventeo; `B65/BRIEF.md`, `B65/RESULTS.md`, `B65/runs/`, `B65/scripts/`; head `f61cf79e`, trunk `66259bb0`; 0.545 kWh)

All: field 77777 after a warm-up field, sampled check off, fs per admissible n, counts equal in every run and
equal to the RX 9070 XT's of 2026-11-25.

| base 65, wide path | trunk `66259bb0` | head `f61cf79e` | head / trunk |
|---|---|---|---|
| CUDA | 6.98, 7.12 | 6.30, 6.44 | 0.903 |
| Vulkan, direct SPIR-V | 7.33, 7.25 | 6.32, 6.36 | 0.869 |
| Vulkan, WGSL | — | 6.56 | — |

- **Not a regression:** the head is 10–13 % faster than the trunk through CUDA and through Vulkan. No bisection.
- **Host load (six busy loops, every core of the FX-6300):**

| path, runtime | quiet | 6 busy threads | card under load |
|---|---|---|---|
| base 65 wide, CUDA | 6.36 | 6.57 (+3.4 %) | 97 % busy, 162 W |
| base 64 narrow, CUDA | 3.24 | 3.31 (+2.2 %) | 98 %, 159 W |
| **base 65 wide, Vulkan/SPIR-V** | 6.34 | **14.62 (×2.31)** | **24 % busy, 87 W** |
| base 64 narrow, Vulkan/SPIR-V | 3.19 | 3.34 (+4.9 %) | 92 %, 154 W |
| base 65 wide, Vulkan, every kernel but no result reads (`MIDOUT_STOP=5`) | 6.106 | 6.108 (+0.0 %) | |

  Also: 3 busy threads +2.7 %; busy threads at nice 19 still ×1.38; groups of 64 slices instead of 16 still
  ×2.18. Quiet, the reads and the check cost 3.7 % through Vulkan and 0.6 % through CUDA.
- **Mechanism [read in the code; the per-read wait inferred from timings, not traced]:** both drivers queue 16
  slices, sync, read the accounts, then queue the next group. The narrow `finish_group` reads a group's small
  buffers in one `read_async` (about 260 reads per field); the wide one calls `read_one` once per buffer (7 per
  slice, about 29,600 per base-65 field) with the card idle. Through cubecl-wgpu every read hands off to a poll
  thread and back; under contention that is about 4.4 ms per read (131 s per field). Through CUDA a read is a
  copy on the calling thread. **The same pattern as the RX 9070 XT on 2026-11-25** (wide 3.02 → 4.8–4.9 fs,
  narrow −6 to −10 %, the owner's desktop in use; time outside device waits 1.6 → 7.8 s, sync+reads 46 → 68 s):
  the likely explanation there, not tested on that card. The code is shared by trunk and head, so what differed
  between 11-19 and 11-25 was the host's load.
- **Stage profile at the head, base 65 through CUDA, ms per slice (share):** tops 2.57 (10.8 %), parents 2.82
  (11.9 %), main kernel 13.87 (58.3 %), expansion 4.40 (18.5 %), check and reads 0.15 (0.6 %); total 23.81 ms =
  6.37 fs. Base 64 narrow: 0.38 / 0.90 / 11.22 / 2.00 / 0.12 = 14.62 ms (3.27 fs); base 64 through the wide path
  16.14 ms (+10.4 %: parents 1.58 against 0.90, expansion 2.58 against 2.00). No stage is host-bound through
  CUDA; tops and parents run below the card's power cap (latency-bound), the main kernel and the expansion at it.
- **Ranked gains for base 65:** (1) batch the wide driver's reads (host code): up to 3 % quiet through Vulkan,
  and it removes the ×1.4–2.3 loss on a loaded host → built the same day (B65.3); (2) the main kernel (58 %);
  (3) the wide expansion to the narrow one's cost per record (about 4 %); (4) the shared depth-8 parent lists
  ported to the wide path (about 5 %); (5) tops queued several slices at a time (up to 10 %, more on bigger
  cards); then, for both paths, queueing the next group before reading the last.
- Both SPIR-V binaries sometimes segfault at exit after printing their results (rc 139); not investigated.
- eventeo off at 08:00:28, plug at 2.1 W.

## MODE.2 Independent review of the `midout` client mode and its development server: sound to build on; two findings that could let a wrong record through (a fault-test build pointed at a real server; an audit that passes a disagreeing check), seven robustness items (2026-11-26 05:48–06:00 UTC, reviewer, read-only; `MODE2/BRIEF-REVIEW.md`, `MODE2/REVIEW.md`; commits `66305ada..f61cf79e` of `dev/mo-mode`)

- **Holds (checked):** claim and result cannot cross (one thread, one local claim); the stop rule on every
  returning path; a retry resends identical bytes; no non-200 is treated as success; big integers exact; the
  claim is checked before work; the development server's eight checks in the proposal's order and no
  acknowledgement before the record is fsynced; its coordinate arithmetic equals the Rust; the other modes are
  unchanged.
- **Rank A:** (A1) with the refusal of the production address gone, a `midout-fault` build with the `sample`
  fault could submit a field with dropped survivors to any server that serves the endpoint (the sampled check
  sees one slice in 4,096); fix: fault builds refuse a non-loopback address. (A2) `midout_audit.py` exits OK
  when a check disagrees with its canon and lists only the canons' nice numbers; fix: a disagreement is a
  problem, and every accepted submission's numbers are listed.
- **Rank B:** a panic on the loop's own thread drops the submission in flight (B1); **`--gpu-backend auto` tries
  CUDA only and panics on a machine without it, so the README's command would die on the RX 9070 XT and the M4
  (B2)**; an 8.5-minute server outage stops every client and loses each one's last searched field (B3); a reply
  lost mid-body is not retried (B4); SIGTERM drops the submission in flight (B5); the development server
  counts telemetry bytes more strictly than the client (B6); two sources of flaky end-to-end tests (B7).
- **Not covered by any test:** the panic hook, a claim refused mid-run, a change of base, submit retries
  running out.
- All findings went to the engineer fixing the branch the same hour (`MODE2/FIX-NOTES.md` when done).

## YIELD.1 Expected nice numbers per unit of search work by base, under the middle-out join: base 65 is three times the buy base 64 is, and after it nothing is within reach (2026-11-26, the director; `YIELD/yield.py`, `yield.txt`)

**CORRECTED 2026-11-28 by YIELD.2 (above): the model below leaves out the residue factor R_b. The E column, the
"three times the buy", "73 % of the reachable probability", "tie per day" and "better buy on CUDA" statements are
wrong; the ranges, admissible counts, days, and "nothing after base 65 is within reach" stand.**

Uniform model (as `CX/ecount.py`: E_b = N_b · b!/b^b; the residue filter moves candidates between classes, not
the total), exact ranges, R_b = residues mod b − 1 that a nice number can have, work = admissible n =
N_b · R_b/(b − 1).

| base | R/(b−1) | n in range | admissible n | E(nice) | E per admissible n (b64 = 1) | days at 1.0 fs | days at 3.0 fs |
|---|---|---|---|---|---|---|---|
| 62 | 2/61 | 9.54e21 | 3.13e20 | 2.24e-4 | 28 | 4 | 11 |
| 64 | 8/63 | 3.78e22 | 4.80e21 | 1.22e-4 | 1 | 56 | 167 |
| **65** | **1/64** | 2.78e23 | 4.34e21 | **3.32e-4** | **3.01** | 50 | 151 |
| 68 | 2/67 | 2.77e24 | 8.26e22 | 1.68e-4 | 0.08 | 956 | 2,869 |
| 69 | 2/68 | 6.84e24 | 2.01e23 | 1.54e-4 | 0.03 | 2,330 | 6,989 |
| 70 | 4/69 | 5.14e25 | 2.98e24 | 4.29e-4 | 0.006 | 34,464 | — |

(Bases 63 and 67 have no admissible residue; 61 and 66 have no range.)

- **Base 65 has the same admissible work as base 64 and 2.7 times its expected count**: its range is 7.4 times
  larger but only one residue class in 64 is admissible (x²(x + 1) ≡ 32 mod 64 has the single root x = 31).
- At measured speeds on the RX 9070 XT (base 64 0.99–1.06 fs; base 65 3.02 fs on 2026-11-19) the two bases
  tie in yield per day (2.1e-6 and 2.2e-6), and base 65 takes 150 days against 56: **73 % of the reachable
  probability (4.5e-4 in all, before the measured ×0.7–0.85 correction of BX.2) and 73 % of the remaining time
  are base 65.** A given ratio gained on the wide path is worth 2.7 times the same ratio on the narrow path.
- After base 65 the next base costs 12 times more per unit of probability (base 68: 2.6 card-years of the
  RX 9070 XT at 1 fs, which the wide path does not reach). **The search's realistic horizon under this join is
  bases 64 and 65.**
- What it changes: the wide path (4,713 lines, fewer rounds of tuning: no parent sharing, a costlier prefilter,
  13.4M top prefixes per slice against 2.1M) is where optimisation is worth most; the slow run of 2026-11-25
  on the RX 9070 XT (LEDGER W65) matters; the order of the two bases is free today and tips to base 65 first
  with any gain on the wide path.

## OWN.1 First session on the two machines now under primary lease: the middle-out join is exact on an RTX 3060, a GTX 1060 3 GB and an Apple M4 (its first run on Metal); ×4.1 and ×3.9 against production's join; the real `midout` client searched real base-64 fields (2026-11-26 02:29–03:35 UTC, the director; `EVENTEO/` and `MAYALARAN/` (scripts, `runs/`, logs); `dev/mo-mode` f61cf79e built on each machine)

The user, 2026-11-26: "You now have primary lease on mayalaran and eventeo." eventeo is an FX-6300 with an
RTX 3060 12 GB and a GTX 1060 3 GB (CUDA 12.4, driver 550), kept off and woken over the LAN; mayalaran is the
Apple M4. Both were set up for the program today (`README.md`, "Machines").

| machine, device | exactness | middle-out, base 64, warm | production's join (v3.4.8 code in the same test binary) | ratio |
|---|---|---|---|---|
| eventeo, **RTX 3060** (CUDA, W 32) | tier (b) 8 tests; two slices n for n; faults; parent sharing; wide b40 and b65; wide faults: **all pass** | **3.231 fs** per admissible n (10 warm fields in two rounds, 3.206–3.239; 3.222 without the sampled check); card 98 % busy, 157 W, 1,828 MHz | bracket fields 254.45 s and 287.37 s (×2.801 and ×2.862 of the RX 9070 XT's 90.83 s and 100.41 s) → base 13.33 fs [scaled from the 9070 XT's base mean 4.707 fs] | **×4.12** |
| eventeo, **GTX 1060 3 GB** (CUDA) | one whole field with the sampled check: equal | 8.774 fs (one field, 160.6 s); fits in 3 GB | not measured | — |
| mayalaran, **Apple M4** (Metal through wgpu, WGSL, W 32) | the same six test groups: **all pass** (the join's first run on Apple hardware) | **12.94 fs** (one warm field after a warm-up, 236.9 s) | bracket field 968.92 s (×10.667) → base 50.2 fs [one field, scaled] | **×3.88** |

- Counts are identical across the three devices and equal the RX 9070 XT's of 2026-11-25 (field 77777:
  48,216,914,309 survivors, 1,384,731,444 checked; production's two fields 2,760,283,689,784 / 168,384,458,372
  and 3,092,989,872,066 / 191,683,594,021).
- **The real client mode on a card (the item open since MODE.1):** `nice_client midout --api-base
  http://127.0.0.1:8471 --repeat` on the RTX 3060 against `scripts/midout_coordinator.py`, six base-64 fields:
  6 claimed, 6 accepted as canon, none refused, `midout_audit.py` "every field of the work list searched, one
  canon each", 366 s in all (61 s a field against 59 s in the bench: the HTTP does not hold the card).
- The sampled CPU check never made the host wait, even on the FX-6300 (0.25–0.5 s host wait per field; a
  slice's CPU thread 9.2 s on that machine).
- **Builds:** eventeo cold 225 s (test binary with the card tier), 318 s (the three examples, LTO), 378 s (the
  client); mayalaran 76 s and 96 s. Both replace rented build boxes for this work.
- **Wall power on eventeo's smart plug** (Prometheus, averaged over whole runs): production's join 250–265 W,
  the middle-out join 272–278 W (five host threads), the GTX 1060 alone 217 W; standby 2 W; the hour's work
  0.21 kWh ($0.04). The figure in eventeo's cost table (187 W for the 3060 on nice-only) is a benchmark average;
  **a sustained base-64 client would draw about 265 W: $0.047 an hour, 1.17× the buy model's hurdle, not 0.83×.**
- **Operations checked:** wake over the LAN from ivory twice (ssh up after 42 s both times); shutdown through a
  guarded helper (`off_if_idle.sh`: stays up if the owner is logged in or anything runs), ssh gone in 4 s, plug
  at standby within 30 s; the network card stayed armed after my shutdown (second wake).
- **Vulkan on eventeo's NVIDIA cards: diagnosed and working (03:51–03:58 UTC, after the owner installed
  `strace` and `vulkan-tools`).** With no display attached NVIDIA's Vulkan driver initialises through EGL;
  Debian's `libegl-nvidia0` and its glvnd vendor file are not installed, so glvnd finds only Mesa's EGL and
  the driver returns NULL (strace: it lists `/usr/share/glvnd/egl_vendor.d`, loads Mesa, never opens
  `/dev/nvidia*`). Without root: the package unpacked under `~/research/vk` and a hand-written vendor file
  named by `__EGL_VENDOR_LIBRARY_FILENAMES` (`scripts/env_vulkan.sh`, which refuses a version mismatch).
  Result: `vulkaninfo` lists both cards; **the middle-out tier (b) passes on `NVIDIA GeForce RTX 3060 (Vulkan,
  wgpu<wgsl>)` and whole base-64 fields run at 3.30 fs per admissible n (60.3 s) against 3.23 through CUDA**,
  sampled check equal (`EVENTEO/runs/r2-vulkan/`). So the WGSL/Vulkan path can now be tested on NVIDIA
  hardware at home.
- **What this changes:** (1) the Metal question of the design document is answered on real hardware, so the
  client's refusal of Metal can be reconsidered; (2) base-64 numbers now exist for four device families
  (RDNA4 ×4.5–4.8, Ampere ×4.1 twice, Apple ×3.9, Pascal runs); (3) card work no longer needs a rental unless
  it needs more than 12 GB, a faster card, or several boxes at once.

## MODE.1 The `midout` client mode against the proposed endpoints: built, end to end against a development server; no real field through it on a card yet (2026-11-25 06:00–08:18 UTC, engineer, ivory and the fork's CI; `G2/MODE-BRIEF.md`, `G2/MODE-NOTES.md`, `G2/mode/`; fork branch `dev/mo-mode` f61cf79e, 9 commits on `dev/mo-clean` 66305ada, 17 files, +2,974 −716)

- **The mode:** `nice_client midout` in `--help` beside `detailed` and `niceonly`; the hidden
  `--midout-coordinator` flag removed; `GET /claim/midout` and `POST /submit/midout` over `--api-base` in the
  shapes of `G2/PROPOSAL-B.md` §3 (serde tests read the proposal's two examples verbatim). A claim 404 is one
  error ("this server does not offer middle-out fields"); 409 and 422 stop the client with the server's message;
  `already_recorded` is success; 5xx and network errors retried; under `--repeat` a 204 waits (1 s doubling to
  256 s). No variant added to the shared `SearchMode`, **no server-side file changed** (a client-only `ClientMode`
  maps the two old modes; where they merge later is in the notes §1). Options table in the notes §1 (`--validate`,
  `--benchmark*`, `--gpu-backend cuda/hip`, a build without CubeCL: refused with a sentence; `--prefetch-*`
  ignored with a warning).
- **The card does not wait on HTTP:** the next field is claimed during the search (one held ahead), the
  previous submission finishes in the background (one in flight); after a failed search, failed accounts, a
  recorded panic or a refused submission nothing more is submitted and the exit is non-zero; a submission in
  flight at exit is finished or reported.
- **Tests:** 17 client tests incl. the real loop (generic over the search, CPU reference on bases 10 and 20)
  against the real coordinator script on 127.0.0.1: a 30-field run with the audit exiting 0, a lost reply
  (`already_recorded`), 409, 422, a failed search, a server without the endpoint. Tier (a) 285 + 41 pass on
  ivory; tier (b) on lavapipe (WGSL and SPIR-V) and Metal green in the fork's CI twice (e8240ebb, bbbb4c7e);
  `just lint` green in the fork's CI on bbbb4c7e. The real binary on lavapipe: device init, refusals, 404, 204.
- **The development server** (`scripts/midout_coordinator.py`, 473 lines changed): the two paths, the proposal's eight
  checks, expiring claims, the three reply statuses; its port of the coordinate arithmetic equals the Rust on
  2,514 fields incl. padded edges. **The fault harness, adapted (`G2/mode/harness/`), found one real defect:
  after a restart the coordinator trusted a record it had read but never fsynced and answered
  `already_recorded`, so a power cut after that reply lost an acknowledged record (seed 1545); fixed in
  a38c9f4d (both state files fsynced after reading), with a reproduction.** After the fix: `run_all` passes;
  1,500 ordinary randomized runs 0 failures; 300 stress runs 1 failure (seed 50081: the harness expects a
  reset where it got an empty read after a 413; passes on rerun; path unchanged from 66305ada). Four
  deliberately broken coordinators all caught.
- **Examples** (`midout_bench`, `midout_wide_bench`, `midout_fields`): `--help`, units explained, bad input
  refused with reasons; **`midout_bench --tops-only` timed the wrong slices under the default coordinate
  (4, 8, 5); fixed** (it took `t<<12 | i`, right only under (4, 9, 6)).
- **Found in the old route while moving it:** `--gpu-wgpu-device` was ignored; the sampled check's threads
  could not be set; any 4xx stopped the client incl. the resubmission after a lost reply.
- **Not done / to check:** no base-64 field through the new binary on a card; **the middle-out branch had
  never been through the full CI matrix, and three tests fail there on `dev/mo-clean` too** (fork run
  45569796574): `coord::tests::b65_padded` overflows `usize` on 32-bit targets (test code, coord.rs:547);
  `client_api_async::tests::ordinary_claims_refuse_a_coordinate_field` needs a loopback bind that the i686
  emulator lacks; `cpu::tests::threaded_slice_join_equals_single_threaded` is killed under the aarch64
  emulator. The full matrix finished at about 08:50 UTC on bbbb4c7e (fork run 45570638702; the head f61cf79e is one test-only commit later and has no run): the i686, armv7, arm-musl and aarch64 jobs fail, every other job passes.
- **Thirteen questions for the proposal** (notes §6); the seven that change the wire are now
  `G2/PROPOSAL-B.md` §9 with recommendations and defaults.

## WIN3.1 Third window on the RX 9070 XT: the cleaned branch is exact at 64 lanes and ×4.5 at base 64; wider words are slower on this card (dropped); base 65 ran off the operating point (2026-11-25 03:48–05:53 UTC, engineer, under the user's 4-hour lease; `G2/WINDOW3-BRIEF.md`, `G2/WINDOW3-RESULTS.md`, `G2/window_1125/`; `dev/mo-clean` 66305ada, `exp/mo-word-width` b3967fb5)

- **Exactness at 64 lanes, cleaned head (never run on this card before): everything passes.** Seven narrow
  slices n for n against the CPU reference with and without the shared parent lists; the parent-sharing test
  (128 slices); narrow and wide fault tests (every fault loud); wide parity at bases 40 and 65; whole field
  77777 under (4, 8, 5) and (4, 9, 6) with the sampled check equal. Every count equals 2026-11-19's.
- **Base 64, whole fields, warm:** 1.030 / 1.004 / 1.107 / 1.063 / 1.099 fs per admissible n over five rounds of
  five fields at 2.85–2.93 GHz and 299–303 W; production's join in the same binary and session 4.794 fs
  (four bracket fields, 3.10–3.13 GHz, 304 W). **×4.51 on the median, range ×4.33–4.78**; the first two rounds
  (the 2026-11-19 protocol) ×4.71 against ×4.79 then. The branch slowed by 6–10 % in rounds 3–5 at the same
  clock while production's fields moved by −0.4 % and +1.2 %; the maintainer's desktop was in use throughout
  (load about 3) and is a candidate, not a proven cause.
- **Word width (lead CW; rule: width 128's word loop at least ×1.35 faster, or dropped): ×0.73.** Width 64
  0.0954 ps per pair (1.52 ms), width 128 0.131 ps (2.10 ms), width 256 0.142 ps; all at the power cap, 24 of
  24 instances exact (the first run of that SPIR-V path on a real Vulkan card). The width-64 loop is faster
  than both models of CW.1 predicted for this card (issue-bound 2.27 ms; LDS-bound 1.56 ms). **Dropped.**
- **Base 65: no result.** 4.78–4.89 fs with the card at 1.53 GHz and 112 W (2026-11-19, trunk 66259bb0:
  3.02 fs at 3.08 GHz and 300 W). The wide path at base 64 in one process with the narrow path also ran at
  1.51 GHz (3.2–3.3 fs against 1.06 narrow): the low clock follows the wide path, not the base. The sampled
  check never made the host wait (0.0 s; CPU slice 8.2–8.4 s on 4 threads). Cause open (LEDGER W65).
  **A clue from the logs (same command and field 77777 on both days):** time outside the device waits 7.8 s
  per field today against 1.6 s on 11-19, device waits 68.6 s against 46.2 s. On the RTX 3080 box the time
  outside device waits was 9.7 s before the 11-20 changes and 11.9 s after (`build5l/raw/m4`,
  `build9w/raw/five_d`), so the code added about 2 s on a slow host; that does not explain 6 s on this
  faster one. The card waits on the host five times longer per field than on 11-19 and runs at half clock,
  which on this card is what bursty load does. Whether the host was slower (the desktop in use) or the wide
  driver does more on the host is what a trunk-against-head run would decide. A follow-up to do that inside
  the lease was refused by the session's tooling before anything ran, and was not retried.
- **Stage profile:** not obtained (the bench cannot hold the card loaded while isolating a stage; cumulative
  stops ran off the operating point except the last two). Whole slice 5.056 ms at the operating point.
- **Client route (spare):** the real client against the coordinator as changed on 2026-11-24, 12 fields at
  127.0.0.1: 12 accepted, `midout_audit.py` exit 0, card at 2.84 GHz and 303 W.
- **Machine:** production client not running at the start; `/opt/nice` untouched; two process slips caught
  before any card work (dash rejects `kill -- -PGID`: the first watchdog could not have killed; replaced at
  03:50); cleanup proved at 05:53:41.

## CX.2 Structured candidates across bases 17–329: periodic n make squares with no repeated digit, the cube never follows; no family comes within 20 % of nice above base 60 (2026-11-25 03:50–06:00 UTC, the director; `CX/families/fam.py`, `out_a.txt`, `out_b.txt`, `out_c.txt` (bases 281–400 still running at 329 when this was written))

**Question.** Round 2 of "below exhaustive" judged, without measuring, that algebraically structured n cannot be
nice. Do structured n come closer than random n at the bases where nice numbers are expected to exist?

**Method.** For every base 17–329 with a range (b ≢ 3 mod 4), four families inside the range, each compared with
random n of the same range (3,000 draws for mean and sd; the best of as many random draws as the family has
members, up to 20,000): `rat` n = ⌊P·b^K/Q⌋ + c for Q among b∓1 and their powers, b²±1, b²±b+1 and 2…40 (n with
periodic digits); `lin` n with digits α·i + β mod b; `sq` and `cb` the roots of squares and cubes whose digits
are α·i + β. The score is the number of distinct digits among the b digits of n² and n³ (nice = b). 751
(base, family) rows.

| family | rows | mean (family best − best of equally many random n) | largest excess over the expected random best | smallest missing fraction, bases ≥ 60 |
|---|---|---|---|---|
| rat | 188 | **+2.06** digits (178 rows with equal counts) | **+13.1** (base 290: 220 of 290) | 0.200 (base 60) |
| lin | 188 | +0.35 | +5.3 (base 134: 104 of 134) | — |
| sq | 188 | +0.61 | +4.5 | 0.237 (base 173) |
| cb | 187 | +0.83 | +3.0 | — |

Random n miss 36.6–36.7 % of the digits on average at every base (e⁻¹ = 36.8 %). **No member of any family at
any base misses fewer than 17.5 % (base 40); above base 60 the best is 20 %, and 21.9 % in bases 100–160 where
a nice number is expected.** No member within 3 digits of nice anywhere (`near={}` on every row).

**The one real effect, explained.** The `rat` outliers are n with periodic digits (base 290: period 5; base 305:
46, 281, 164, 70, 117, 93, 258, 23, 140, 234, 187, 211, …). Their **squares have no repeated digit at all (122
distinct of 122 at base 305; 114 of 116 at base 290)**, an event of probability 10⁻¹² for a random number.
Reason: for n ≈ P·b^K/Q with Q | b^p − 1, the top and bottom halves of n² are expansions of rationals with
denominator Q², whose digits in base b^p are arithmetic progressions; the three thirds of n³ are expansions with
denominator Q³, quadratic progressions. So the b output digits fall into five windows (two for the square,
three for the cube), each with nearly distinct digits inside. The cube shows it too (150 distinct of 183 at
base 305 against 138 for random digits; the five-window model predicts 149).
**But the five windows overlap each other like independent random sets.** In the Poisson count a family whose
outputs split into c internally distinct classes gains a factor e^(b/(2c)) per member over a random n
(c = 5: e^(0.1·b), 10⁶ at base 140, against the 10⁵⁹ needed), and a family with period p has about b^p
members while its classes shrink to b/(5p) digits, so the gain per member falls as the family grows. The
measured best follows the model: missing 0.8⁵ = 32.8 % on average for a five-window member against 36.8 %,
and the best of 17,000 members reaches 24 %.

**The best case worked by hand [model, not measured separately].** Q = b + 1 (n with two alternating digits):
every pair of output digits is (t − 1, b − t) for a residue t mod b + 1, so n is nice exactly when the b/2
residues used form a set with one member of each pair {t, −t}. The square's residues are −P²·j (two
arithmetic windows, which can be placed), the cube's are P³·j(j − 1)/2 (three quadratic windows that wrap
round the modulus b/100 times or more, which cannot). Counting the pair relations that remain gives odds of
about e^(−0.2·b) per member, against e^(−b) for a random n, **but the family has about 2b members per base**:
expected count 2b·e^(−0.2b), 10⁻¹⁰ at base 140. Larger Q lose the linkage between a block's digits (the
exponent returns to the random one) faster than they add members. The measured family included all of these
(every P for Q ≤ 400).

**Verdict.** The judgement of round 2 (§4) is now measured: structure buys distinctness inside each algebraic
window and nothing between windows; the best structured n at the bases that matter are 22–24 % from nice.
Nothing here is a route to a second nice number. The exact statement that would have to fail for one to
exist in such a family (five windows of digits of rationals with denominators Q² and Q³ partition the digit
set) is a finite question per (b, Q) and is not pursued: the count of members is short of the odds by more
than 10²⁰ at every base checked.

## MO.5 Accounts that prove the work ran (step 3A): every fault the audit showed silent is now loud; cost +2.5 % (2026-11-19 01:25–03:06 UTC, engineer; `G2/BUILD-BRIEF-3A.md`, `G2/BUILD-NOTES.md` §1 and §10, `G2/build3a/`; trunk `dev/middle-out-join` 91ac0761 → c0ad3f4a (merge of dev/mo-audit 7a9fd414, then 197c1e94, a7d3099a, 46c99784, c0ad3f4a; on the fork); box 61286074, RTX 3080 at 240 W)

- **Now loud** [M, test `accounts_faults_are_loud`, on CUDA (two slice sets) and lavapipe at 8 lanes through
  SPIR-V]: dropped main kernel ("main-kernel job instances done: 0, want 8064"); dropped tops ("tops1 valid
  parents examined: 0, want 405593"); a dropped probe ("probes run = 8 x tops: 1906740, want 1910856"); a
  dropped parent ("parents certified (hist2) = listed"); an over-strict prefilter through the sampled CPU check
  (checked 337,845 against 338,191). Everything that was loud before still is.
- **The two reproductions** [M]: a failed device allocation (in-process with 9,216 MiB filled, and a helper
  process holding 7,680 MiB): both slices now fail with "expansion ran 0 of 4096 cubes"; `MIDOUT_STOP` in the
  environment: ignored by the library (the slice gives its full 11,768,560 survivors), and a timing stop set
  through the bench-only call makes `search_field` refuse.
- **Still visible only to the sampled check:** a kernel that does all its work but computes wrongly (a wrong
  certificate, `parent()` mask, child mask, common-mask skip, segment table, or prefilter). Visible to nothing:
  a defect the CPU reference shares; the 64-lane paths (never run on the library path).
- **Cost** [M, one session]: ten fields 1.6505 fs before (the evening's 1.647 repeated) → 1.6911 fs with the
  accounts (+2.5 %, ×3.91 against main's 6.615) and 1.6980 fs with the sampled CPU check as well (+2.9 %,
  ×3.90); survivors and checked equal field for field. Per slice 7.714 → 7.891 ms. The sampled check uses one
  host core for about 27 of a field's 30.6 s and never made the host wait. A first version cost 0.55 ms per
  slice (checks at the kernel's end); once per job before the rounds fixed it.
- **Guards in:** 16-bit class index, 20-bit top index, bounded child list, plane check in the preparation,
  slice count from the device, nice numbers checked to lie in the field, groups capped at 256, MAXPOP's proof
  written at the constant.
- **Left from the audit:** a panic hook that aborts after a runtime-thread panic (belongs to the client route);
  reading back large buffers at start (the accounts catch that failure at the first group); the 64-lane parity
  run; lavapipe at 16 lanes; tops accounts on the host-tops path; the wide kernels.
- **Other checks** [M]: a 100-slice subset of the sweep equal; parity on 5 slices, host-tops path, a part
  slice, probe mode, lavapipe on 2 slices; production's 214 tests; fmt and clippy clean.
- **Conclusion:** end to end ×3.9 on the RTX 3080 with execution proven per stage and one slice per field
  recomputed on the CPU.

## COORD.1 The local coordinator under injected failures: nine defects, four of them able to record an unsearched field; fixed; 4,950 randomized runs clean (2026-11-24 05:50–07:33 UTC, engineer, ivory only, Python only; `COORD/BRIEF.md`, `COORD/RESULTS.md`, `COORD/harness/` (`run_all.sh`); `dev/mo-clean` eb9ef776 → 66305ada (9 fix commits and `scripts/midout_audit.py`), on the fork)

- **Invariants written first** (`COORD/RESULTS.md` §1): files S1–S7 (readable after a kill, a torn last line is
  "never acknowledged"; fsync before the acknowledging reply; memory never ahead of disk; restart rebuilds
  exactly the disk; claim ids never reused; one coordinator per directory; a changed work list refused), HTTP
  H1–H6, end of run E1–E2 (every field accepted exactly once or open; accepted fields cover the work list).
- **Defects in the script as first written** [M, each with a smallest reproduction]: critical (could record an
  unsearched field): no fsync before a reply, so a claim id could be reused for another field after a power
  loss (b69a2771); a second coordinator started on the same state directory (249701e2); a body describing
  another field accepted under any known claim id (9dee6006); records named fields by index only, so a changed
  work list reinterpreted them (69112d8c). High: a failed write had already changed memory (d1736d2e).
  Medium: a torn last line made every later start fail (ccdc000d); a full log disk cost replies to records
  already on disk (9b358676). Low: malformed or oversized bodies got no reply (de863575); start-up memory about
  2.3 GB at 262,144 fields, now 156 MB (66305ada).
- **After the fixes** [M]: 0 failures in 4,950 randomized runs, each also checked by the audit tool (3,000 +
  1,500 ordinary: kills, partial loss of unsynced bytes, torn writes, full disk, changed work lists, a second
  coordinator, clients that die, duplicate, submit late, cross claims or send junk; 300 stress runs with 16–32
  clients and reissue after 0.01–0.08 s; 150 in a per-commit table where the original fails 140); truncation of
  each state file at every byte of its last record (881 offsets); a 262,144-field scale test.
- **Client side, by reading** (`client/src/midout_route.rs`; nothing built): with the fixed coordinator no
  failure records an unsearched field; a searched field's result is lost (search repeated) on any refused
  submission, on a coordinator down for more than about 9 minutes, and claims are never retried. Four changes
  proposed with file and line (`COORD/RESULTS.md` §5), not made.
- **Not tested:** real power loss, a remote coordinator, the real client, clock jumps, days-long runs, I/O
  errors other than a full disk. `just lint` not run (it builds Rust); the repository has no Python lint.

## LEAN.6 A proved coverage check for a coordinator's record; each nice number reported once (2026-11-24 05:50–07:15 UTC, proof engineer, the fork's CI only; `LEAN-MO/BRIEF-COVERAGE.md`, `LEAN-MO/COVERAGE-NOTES.md`; fork `lean/midout` 05747baa → a37347c3 (CI run 45344607920, green))

- **`Coord.coversB`** [M: `lake build --wfail` in CI; 246 theorems, standard axioms only, no `sorry`]: sorts the
  fields, requires whole quanta, walks them without a gap from lo to vEnd (overlaps allowed); `coversB_sound`,
  `coversB_complete`, `coversB_iff` (equivalent to whole quanta and `Covers`); `no_nice_of_coversB` and, on the
  checker's own inputs, `no_nice_of_certOk`.
- **`lake exe coverage BASE K0 K1 Q0 fields.txt`** with `scripts/coverage_fields.py` (accepted submissions
  only; format read from `dev/mo-clean` eb9ef776): exits 0 only if the coordinate is accepted, the fields
  cover the range and every field reports no nice number. Base 64 (4, 8, 5), 262,144 fields: 2.6 s in all
  (the decision 0.2–0.4 s). 2,368 test checks on 113 small coordinates (gaps at the start, middle, end; fields
  off the grid; duplicates; unsorted). A mutant that forgets the last gap fails its proof (scratch branch).
- **Once** [M]: `searchField_nice_nodup`, `searchField_count_eq_one`: a nice number of a whole-quanta field
  appears exactly once in the outcome (the audit's open note).
- **What a "yes" means:** if each listed field's search really returned what is recorded, the base has no nice
  number. Not checked: that the searches ran or ran correctly, or that the file is the coordinator's record.
- Tested on synthetic coordinator records only (no real run exists).

## LEAN.7 Scope for a Lean model of the GPU path's algorithmic differences (2026-11-24, read-only; `LEAN-MO/BRIEF-DEVICE-SCOPE.md`, `LEAN-MO/DEVICE-SCOPE.md`)

- Fourteen differences at base 64 (G1 top hierarchy … G14 sampled slice) and seven more on the wide path, each
  with code location, the object it computes and a proposed statement; about 1,500–2,500 Lean lines for base
  64; the result would be `deviceSearchField = searchField` for a model of what each stage is meant to compute.
- **Silent if wrong** [by reading]: the final check (G12: the sampled slice compares the list before the
  check); the shared parent lists (G4: seen only through two counts, the sampled slice is rerun unshared); the
  prefilter's limb forms in rare carry cases (G11); the top hierarchy (G1); a wrong child-list position
  (G7/G8: one survivor swapped for another with every count equal); the top's digit layout (G3). A defect
  confined to one slice is seen by the sampled check with probability 1/4,096 per field.
- **Two device items independent of any proof:** compare the final check's verdicts with `unique_digits` on the
  sampled slice; G3 has no handling for a top with an empty digit mask (none occurs at base 64 by hand
  arithmetic: to become a lemma).
- Recommended first: G1, then G4 with key independence, then G7 + G8.

## LEAN.5 Independent audit of the Lean proof, and its corrections applied: the whole-base theorem (2026-11-23 07:25–09:30 UTC; auditor `LEAN-MO/REVIEW-BRIEF.md` → `LEAN-MO/REVIEW.md`; then the author, `LEAN-MO/STEP2-NOTES-B.md` "After the audit"; fork `lean/midout` 5eb715f3 → 05747baa (CI run 45145903363, green); box 62104162, 3.72 h in all today, about $0.38)

- **Audit verdict: accurate with stated corrections** [M, the auditor's own runs]: `IsNice` is the intended
  property (brute force over the ranges of bases 3–22 in Lean and in Python gives only 69 at base 10;
  `niceOf 10 = [69]` by the kernel); the hypotheses are satisfiable at bases 64 and 65 with (4, 8, 5) and
  (4, 10) and every production coordinate is accepted (kernel evaluation); the conformance runs `searchField`
  itself; standard axioms only, no `sorry`, `native_decide`, `extern`, `implemented_by` or `unsafe` in either
  project; the pinned dependency is 4cdaa47f; `leanchecker` passes on every module. 17 mutants of the model:
  none passes both the proofs and the conformance.
- **Findings:** A1 soundness's "is nice" half was true by construction (`finalCheck` defined as `IsNice`), and
  a check that also accepts 70 passed all tables; A2 end-to-end tables only at bases 10–25; B1 the theorems
  were per field and assumed the model accepts the field (a model refusing every coordinate's last field still
  proved them); B2 "every base" is 3–128 and the Rust's refusals are not modelled; B3 the run form is linked
  by the permutation lemma only; B4 a broken proof under mutation is not always dependence; C1 "once" unproved.
- **Applied** [M: `lake build --wfail`; 208 theorems, standard axioms only; conformance 102,603 comparisons all
  equal; `leanchecker` on all 19 modules and `--fresh` on `WholeBase`]:
  - `WholeBase.lean`: the model accepts exactly the whole-quanta fields (`fieldDigits_isSome_iff`,
    `searchField_isSome_iff`); `isNice_iff_mem_fields` (for whole-quanta fields covering [lo, vEnd), n is nice
    iff some field's search returns it); **`no_nice_of_searched_withDigits`: if `Coord.withDigits b k0 k1 q0 =
    some c`, the fields cover the range and every field's search returns an outcome with no nice number, then
    no n is nice in base b**; the single-field and quantum-by-quantum tilings proved as instances.
  - The final check is now the Lean mirror of the Rust's `unique_digits`, proved equivalent to `IsNice`
    (`finalCheck_iff`), with a table of 21,077 verdicts and counts at 12 bases.
  - Whole slices in run order at bases 30 (6 slices), 40 (6) and 50 (1 slice of shape (4, 10), 380 survivors).
  - README rewritten to the audited wording.
- **Left:** a real base-64 slice through the model did not finish in 45 minutes (the Rust takes 24 s; several
  hours estimated; the generator and comparison modes are committed, the table is not); "each number once";
  exact survivor sets; nothing about the Rust, the kernels or a run.

## LEAN.4 The end-to-end theorem: the model's search returns exactly the nice numbers of a field (2026-11-23 06:50–07:20 UTC, the bottoms-half engineer on the merged branch; `LEAN-MO/STEP2-NOTES-B.md` "The end-to-end theorem"; fork `lean/midout` 75ac981d → 5eb715f3 (CI run 45127427003, green, 8 min); `lean-midout/NiceMidOut/EndToEnd.lean`, `lean-midout/README.md`)

- **Completeness** [M: `lake build --wfail`; 191 theorems on `propext`, `Classical.choice`, `Quot.sound` only; no
  `sorry`, no `native_decide`]: `searchField_complete`: for a valid coordinate c, a shape that fits it and a
  field with `c.fieldDigits vs vz = some (t0, t1)`, there is an outcome o with `searchField c sh vs vz = some o`
  and every n with `IsNice c.b n` and `vs ≤ c.vOfN n < vs + vz` is in `o.nice`. `sliceRun_complete` carries it
  to the run form the fixtures test. A form taking `Coord.withDigits … = some c` instead of validity exists.
- **Soundness** [M]: `searchField_sound`: every n in `o.nice` is nice and has v(n) in the field.
- **Not proved:** that a number appears only once in the result; exact survivor sets; the bit-sliced word; the
  seven work counters; anything about the Rust, the kernels or a run.
- **No extra hypothesis was needed** at the range's ends, at clipped tops or at the prefilter's exemption; one
  edge (base 3's empty range) handled inside the proof.
- **Second checker** [M]: the toolchain's `leanchecker` exits 0 on each of the 18 project modules with
  declarations and on `--fresh NiceMidOut.EndToEnd` (a replay from scratch including the earlier library,
  Mathlib and core; 13 minutes).
- **Conformance at the head** [M]: 81,484 comparisons with the Rust tables, all equal.
- **Next:** an independent audit of the statements and definitions (LEAN.5), started 07:25 UTC.

## LEAN.3 The join's lemmas proved in two halves and merged (2026-11-23 05:55–06:50 UTC, two proof engineers at once; `LEAN-MO/BRIEF-STEP2.md`, `LEAN-MO/STEP2-NOTES-T.md`, `STEP2-NOTES-B.md`; fork branches `lean/midout-tops` 38a7d77f (CI run 45125119602, green) and `lean/midout-bottoms` 55a09ef0 (run 45124449585, green), both from 4934b0ca; merged by me into `lean/midout` 75ac981d; box 62104162, 24 cores)

- **Half T** [M: `lake build --wfail`, conformance, axiom check: 138 theorems, standard axioms only, no `sorry`]:
  every nice n of the range has a top in `unitTops` with lead n / b^k, the prefix interval clipped to the
  range, and n inside it (`mem_unitTops_of_isNice`); `mhi` is the certificate at its cap and lies in the mask
  (`topCertSplit_mhi`); for any n in a top's interval the mask's digits are digits of n², n³ at positions ≥ k
  (`highDigit_of_mem_unitTops`); a step-for-step copy of the Rust scan equals the model's certificate
  (`topCertScan_eq`); a nice n's top is among the probes of its class and unit exactly as often as in the
  unit's list (`mem_probesOf_of_isNice`, `count_probesOf_of_isNice`); range and digit lengths
  (`mem_range_of_isNice`, `Coord.le_numDigits_pow`); residue classes (`mod_mem_roots_of_isNice`); the final
  check is the definition (`finalCheck_iff`).
- **Half B** [M: the same checks, 128 theorems]: a slice's parent list is exactly the residues with the slice's
  digits that the bottom certificate accepts, with that mask, without repeats (`mem_parents_iff`,
  `parents_nodup`); a nice n's parent and child are in the lists with masks `lowSet b n (k−1)` and
  `lowSet b n k` (`mkParent_mem_parents_of_isNice`, `mem_kidsOf_of_isNice`); the child's two new digits are the
  affine expressions (`childMask_digits`); a nice n's top and child masks are disjoint and the pair survives
  the run form through the chunk skip (`pairSurv_of_isNice`, `mem_probeSurv_of_isNice`); every nice n passes
  the prefilter, with the exemption proved and shown necessary (`midPrefilter_of_isNice`,
  `bare_rule_rejects_69`: without it 69 is rejected at base 10, k = 3).
- **Findings:** none. Every lemma held for the model as written; no disagreement with the Rust on any
  reachable input; no change proposed to a shared definition. Two unreachable edges noted (a shape with
  kmid < kpos; an empty range).
- **Not proved:** the bit-sliced word and partial-chunk mask (the model states their meaning; fixtures test
  them); MAXPOP 17 (device only); exactness of survivor sets (optional L11).
- **Same day:** the end-to-end theorem on the merged branch (LEAN.4 when back).

## L7.7 Literature sweep #7, 2026-11-15 to 2026-11-23 (Sonnet, extended search mode; `L7/BRIEF-2026-11-23.md`, `L7/2026-11-23.md`)

- Nothing on digits of squares or cubes, pandigital powers, restricted digits, or orthogonal vectors that bears
  on the search (sixth null); one theory item to skim (arXiv 2610.10446, subset sum via partial match).
- Status of the proof claims, as reported: Alpöge's Lean formalisation of RH/GRH compiles and is accepted by
  several independent checkers (a page kept by A. Sutherland), unrefereed, no readable proof; Masullo's
  manuscript has reported gaps; the October quasi-RH and Landau–Siegel results have independent write-ups, no
  refutation, no journal acceptance.
- For the Lean work here: an axiom audit plus an independent checker is the cheap trust package; Lean v4.36
  improves bit-vector automation. Platform: no CubeCL 0.12 final; Mesa 26.3.1 ACO fixes, nothing RDNA4-compute.

## ST.0 Field-wide launches for the stages around the kernel: at most ×1.04–1.05 on a slice; dropped by arithmetic (2026-11-23, the director; derived from MO.13–MO.15's measurements on the RX 9070 XT and `G2/BUILD-NOTES.md` §12.3)

- **Inputs** [M unless marked]: slice 4.312 ms on the RX 9070 XT (2026-11-19); main kernel 3.09–3.35 ms by the
  model that predicted the slice within 3 % [P] (the stop measurement of 2.607 ms is too low by what the tops
  and parents stops over-read); so the stages around it are 0.96–1.22 ms (22–28 %): parents about 0.5,
  expansion 0.356, tops 0.12–0.24 [P], check and done 0.112. A queued launch costs 7–9 µs, a synced one
  0.12 ms (one per 16 slices); about 14 launches per slice.
- **What one launch per field (or per 64 slices) per stage could save** [D]: launches 0.10–0.13 ms, small
  uploads 0.02–0.05 ms, sync 0.008 ms. A parent order shared by the 64 slices of a list would save the sort
  (about 0.1 ms) and cost 4.2–7.0 % more kept words in the kernel (0.13–0.22 ms; counted in G2.9): no gain.
- **Verdict:** at most 0.15–0.2 ms of 4.31, ×1.04–1.05, under the ×1.08 set in advance: dropped without
  building. The tops and parents numbers on that card were taken with the card idling; a profile at the
  operating point (DECISIONS D17) is the only thing that could reopen it.

## LEAN.2 Bridge proofs in Lean; two Rust tests that close gaps the Lean comparison exposed (2026-11-22 06:50–07:42 UTC, the same proof engineer; `LEAN-MO/STEP1-NOTES.md` "After step 1"; fork `lean/midout` f25f988a → 4934b0ca (CI run 44996514840, green, 8 min); `dev/mo-clean` 10ddbf17 → eb9ef776 (one test-only commit, +168 lines in `cpu.rs`); box 61919150, 1.95 h in all, about $0.13)

- **Proved** [M: `lake build --wfail`, axiom check; 83 theorems in all, standard axioms only, no `sorry`]:
  `baseRangeC_eq` for every base (the computable range equals the earlier library's), every coordinate the
  constructor accepts is valid, and `sliceRun_surv_perm`: the survivor list of the form that runs is a
  permutation of `sliceSurvivors` (the run form was first rewritten as plain list functions; conformance rerun:
  81,484 checks equal). Counters proved: `survivors`, `checked`, `parents` (`tops_tested`, `tops` by
  definition); the other seven are tested by the fixtures only.
- **Two Rust tests on `dev/mo-clean`** [M, no fixture file; 0.04 s release, 0.13 s debug]:
  `deep_shape_tops_equal_their_definition` ((4, 16) tops through `unit_tops` against the certificate from the
  interval's two ends; 358 tops, 200 certify position k + 1) and
  `prefilter_exemption_boundary_equals_full_digits` (n around b^j at six bases and every k against the full
  digits of n², n³). Kill evidence in a scratch copy: M21 (the prefilter exemption edited on both sides) is
  killed only by the new prefilter test; the listed M04 (inside `top_cert_split`) was already killed by an
  existing test (**my message to the user and LEAN.1 said the Rust missed it: wrong**); what the Rust missed is
  the same error at the caller (`unit_tops` passing k + 1), which only the new deep-shape test kills. **Mutants
  alive on the branch now: 2 of 27 (M17, M26), both changing only work counters.**
- **Checks at eb9ef776** [M]: `just lint` clean; midout tests 13.5 s release, 53.2 s debug; production's
  workspace suite and the gpu host tests (295 passed, 72 ignored) pass.
- **Design directory:** 88 map references, 0 bad at eb9ef776 (the tests were appended after every referenced
  line); prose of DESIGN.md §7, §8, §10 updated by me. The Lean fixtures regenerated from eb9ef776 are
  byte-identical to the committed ones.

## LEAN.1 The middle-out reference as a Lean model: 81,484 comparisons with the Rust all equal; the coordinate lemmas proved (2026-11-22 05:50–06:48 UTC, proof engineer; `LEAN-MO/BRIEF-STEP1.md`, `LEAN-MO/STEP1-NOTES.md`; fork branch `lean/midout` f25f988a (4 commits on 10ddbf17), directory `lean-midout/`, 1,698 lines; CI run 44994398962 on the fork, 11 min; box 61919150, 23 CPUs)

- **Dependency** [M]: Lake takes the earlier library as a git dependency with `subDir = "proofs"` at 4cdaa47f
  (Lean v4.33.1, Mathlib 0df444a3 through its manifest); nothing copied.
- **Model** [by reading]: `Coord.lean`, `Join.lean` mirror `coord.rs`, `cpu.rs`, `arith.rs` (v and its inverse,
  quanta, slices, roots, top certificates, unit tops, parents, child masks, prefilter with its exemption, final
  check, one slice's join, `searchField`). Two forms of the join: `sliceSurvivors` (for theorems) and
  `sliceRun` (runs as the Rust does, same order, 12 counters). Not modelled: `mm`, `U384`, mask width.
- **Fixtures** [M, 3.6 MB, fixed seeds, checksummed; CI regenerates them from the Rust and compares]: every
  slice of the 11 small bases and 17 shapes the Rust tests run (9,411 slices, 20,058 survivors in order with
  counters); roots and ranges for bases 3–128; base-64/65 samples (v, fields, 3,000 top certificates, unit
  tops, parents and child masks, two real (4, 10) slices of about 1.04M parents, 4,000 prefilter verdicts).
- **Conformance** [M]: 81,484 checks, all equal; no disagreement between the model and the Rust at any point.
- **Mutants of the model** [M, on the box]: caught: the prefilter-exemption mutant (the Rust's M21, which
  survives every Rust test), a missing e2 ≠ e3 check, a missing `mhi`, a strict top interval, reversed key
  ties; `mhi` at k + 1 passed until a deep (4, 16) tops table was added (corrected in LEAN.2: the Rust's own
  M04 was already caught by a Rust test; the caller-side form was not).
- **Proved** [M: `lake build --wfail`, axiom check; 48 theorems, no `sorry`, no added axiom, no
  `native_decide`]: v is one to one on the range and inverted by its inverse; the quantum index of v(n) is n's
  digits [q0, k1); a field holds exactly the n with its field digits; the slices of a value are exactly the
  pips with those digits, so a field is a whole number of slices; every n lies in exactly one quantum.
  Statements about the model, not the Rust.
- **Side finding:** `get_base_range_u128(3)` panics (empty range), so `Coord::with_digits(3, …)` panics where
  its doc promises an error; no field exists at base 3.
- **Same day, continuing on the box:** the bridge proofs (`baseRangeC = baseRange`; `sliceRun` a permutation of
  `sliceSurvivors`) and two Rust tests on `dev/mo-clean` that kill M04 and M21 (LEAN.2 when back).

## BX.3 Below exhaustive, round 3: the attempted lower bound and its three exits (2026-11-22 05:45–06:10 UTC, the director; `BX/ROUND3.md`)

- **The numbers at base 64** [M / P]: 1.7·10^19 pair tests made; 1.3·10^16 pairs survive (37 certified digits
  distinct; measured 11.77M per slice); about 1.2·10^9 n have 52 distinct digits when both ends are read to full
  depth (uniform model); 1.2·10^-4 nice numbers expected.
- **The argument** [P + M]: output digit p of n² is a function of n² mod b^(p+1) or of n² to relative precision
  b^(p − len), so every certificate is a union of bottom-tree or top-tree nodes; the middle is uniform given
  the ends (BX.1); hence every method is a choice of tree nodes to examine, the view model whose optimum BX.1
  computed (flat join within ×1.03–1.11 at production weights, an ideal pairing on the floor). Not a theorem
  for all methods.
- **Exits:** (1) a certificate that is not a tree node: excluded [P]; (2) less than one unit per pair:
  constants (CEIL.1, CW.1, PS.1); (3) counting without visiting: number of nice n = Σ_S (−1)^(b−|S|)·#{n : n²,
  n³ use only digits in S} (Ryser), equivalently the digit histogram's Fourier transform vanishes off zero; both
  need 2^64 exact restricted-digit counts cancelling from 10^22, and the balance conditions prune nothing that
  distinctness of the certified digits does not [P].
- **Status:** nothing below exhaustive; no round 4 planned for its own sake.

## PS.1 Sharing shared-memory loads between neighbouring probes in the pairing kernel: every sharing kernel is slower than today's loop; dropped (2026-11-22 05:50–06:35 UTC, engineer; `PS/BRIEF.md`, `PS/RESULTS.md`, `PS/raw/`, `PS/box/`; scratch branch `exp/mo-word-width` 6f7559d1 → b3967fb5, on the fork; box 61919190, RTX 3080 at 350 W, 0.86 h, about $0.10)

- **Counts** [exact, three real base-64 slices; loads per (probe, lane) visit of 17: summed / in lockstep on a
  32-lane warp / on a 64-lane wave]: today 17.00 / 17.02 / 17.07; probes ordered by digit frequency with one
  saved partial OR 14.15 / 15.11 / 16.10; a stack of three 13.74 / 14.58 / 15.39; an unbounded trie 13.61 /
  14.48 / 14.99. Consecutive listed probes share only 2.6 leading digits on average, and a 64-lane plane holds
  2 (CUDA) or 4 (RDNA) independent probe streams. Ceiling at zero overhead: ×1.07 (3080) and ×1.04–1.05
  (RX 9070 XT) for one saved OR; ×1.10–1.12 for an unbounded stack.
- **RTX 3080** [M, 15 × 20 launches per variant, shuffled, clock 1,830–1,990 MHz, no throttling; today's loop
  0.157 ps per pair, 2.51 ms per slice]: best sharing kernel ×0.78 on the word loop (main kernel ×0.85); blocks
  of four ×0.72; any level ×0.50; prefix stack ×0.69. **Turning the sharing off inside the same kernels changes
  their time by at most 1.5 %**: the loads saved are not what limits the loop; the control structure that skips
  them costs far more than it saves. Phase 3b's share of the main kernel re-measured: 0.592–0.607.
- **RX 9070 XT, offline** [M compile, P times]: VALU cycles per wave-iteration rise from 173 to 245–403; the
  loop stays issue-bound under both card models (the shared-memory bound is 1.43–1.62 ms against 2.5–4.1 ms):
  main kernel ×0.46–0.77.
- **Exactness** [M]: every variant, slice and pass equal to the dump on all 4,032 job instances; 15 variants
  exact on lavapipe.
- **Verdict by the rule (under ×1.08 by both → dropped): dropped.** It also corrects an inference of CW.1: the
  3080's word loop is not simply bound by shared-memory bandwidth (17 % fewer loads moved its time by 1.5 %).
- **Where this leaves the pairing kernel:** three independent attempts this week (orders and skip tests,
  CEIL.1; wider words, CW.1; shared loads, PS.1) each failed to beat the present loop on the RTX 3080; one
  question remains open only because it needs the RX 9070 XT (width 128 there).

## CW.1 Wider words per lane in the pairing kernel: ×1.09 on an RTX 3080 (under the bar); ×1.10–1.16 or ×1.27–1.34 predicted for the RX 9070 XT depending on its shared-memory bandwidth (2026-11-21 06:00–06:56 UTC, engineer; `CW/BRIEF.md`, `CW/RESULTS.md`, `CW/raw/`, `CW/box/`; scratch branch `exp/mo-word-width` 6f7559d1 on 10ddbf17, on the fork; box 61761289, RTX 3080 at 320 W, 0.99 h, about $0.12)

- **Microbenchmark** [M]: the kernel's word loop (phase 3b) alone, on dumps of three real base-64 slices, at 64,
  128 and 256 children per lane word; every variant's non-zero words and survivor bits equal the dump's for all
  4,032 job instances of every slice; the dump equals the CPU reference's counters; the width-64 kernel's
  generated loop matches `g2_kernel`'s (ACO 173 VALU cycles and 39 LDS operations per wave-iteration against
  171 / 39).
- **RTX 3080** [M, 15 × 20 launches per (slice, variant), shuffled, clock logged 1,595–1,606 MHz]: ps per pair
  0.187 (64), 0.161 (128), 0.166 (256, with a swizzle; 2-way bank conflict without it: ×1.6 slower than 64);
  phase 3b 2.99 → 2.58 ms per slice (×1.17). Phase 3b is 0.59–0.61 of the main kernel there (ablation bit in
  `g2_kernel`, whole fields, in cycles because the card throttled at 92 °C): **whole main kernel ×1.09**.
  Width 128 stops at 78 % of the card's shared-memory peak (width 64 runs at 66 %) although its instruction
  count per pair falls by 30–45 %.
- **RX 9070 XT, offline** [M compile, P times]: width 128: 122 VALU cycles and 37 LDS operations per
  wave-iteration, 120 registers, 12 waves per SIMD, no spills. Phase 3b per slice: 2.27 ms (64) → 1.60 by the
  issue-bound model that predicted the slice within 3 % (**main kernel ×1.27–1.34**), → 1.92 with an LDS limit of
  128 B per clock per CU added (**×1.10–1.16**). Which holds is not knowable offline.
- **Verdict by the rule (under ×1.15 by both → dropped):** not dropped by the letter (one measure passes), judged
  ×1.10–1.16 by the engineer. **Parked until one run of the microbenchmark on the RX 9070 XT** (ready: SPIR-V
  build, exact on lavapipe): if width 128's phase 3b is not at least ×1.35 faster than width 64's there, drop.
- **Side findings:** a wide record must stay a 16-byte record per non-zero 64-bit half (whole wide records add
  about 0.3 ms of memory writes on the RX 9070 XT); the kernel's word loop is bound by shared-memory bandwidth on
  the 3080, which makes sharing loads between probes (CEIL.1, ×1.13–1.17) the better-founded kernel lever.

## BX.2 Below exhaustive, round 2: the target stated (control 90 % of the outputs, not 40 %), the window lemma, structured families (2026-11-21 05:45–06:30 UTC, the director; `BX/ROUND2.md`, `BX/round2/window.py`, `window.out`)

- **Where nice numbers are** [P, uniform model]: log10 of the expected count per base: 64: −3.9; 70: −3.4; 100:
  −2.1; 130: −0.1; 140: +0.7; 150: +1.5; 200: +6.7. A second nice number is expected near bases 130–150 (n of
  26–30 digits), far beyond any exhaustive search.
- **What a method must control** [P]: with a fraction u of the outputs left to chance a trial succeeds with
  probability (ub)!/b^(ub); at base 140: 10^54 trials at u = 0.60, 10^19 at u = 0.10, 10^11 at u = 0.05. The join
  family with ends that share s positions (each list grows by b^(s/2)) balances at about 10^44 operations at base
  140 and 10^65 at base 200 (the same crude model gives 10^16 surviving pairs for base 64's middle-out shape;
  measured 1.3·10^16).
- **Window lemma** [P; M]: a change of n by δ·b^i leaves n², n³ unchanged below position i and above i + L + 1,
  i + 2L + 1: it scrambles 60 % of the outputs wherever i is. Measured share of outputs unchanged by a one-digit
  change: 0.371, 0.380, 0.388, 0.390 at bases 60, 100, 150, 200, flat across the digit's position (40 random n
  per base, every digit position).
- **Structured families** [P]: n = [x][0^m][y] (blocks of n² abut) is the best sparse family: 8/15 of the
  outputs controlled, u = 0.47; it has b^(2b/15) members, so it is expected to hold a nice number only for
  b > 1,808. Closed forms with provably distinct digits (ramps, cyclic numbers) are too few and lead to
  "a ramp is a perfect square" equations without solutions in the cases worked [J].
- **Status:** nothing below exhaustive. Two of the three ideas I had named as not excluded fell the same
  morning, on paper [P]: the affine middle digits for a fixed bottom are the bottom tree continued (the digit
  at position k + j depends on A only through n mod b^(k+j+1)), and no description of n other than an end
  certifies a digit (a factorisation refines an end). So the design space is "two trees met at chosen depths",
  which `N5/REVIEW.md` bounds.
- **The uniform model at large bases** [M, `BX/round2/sample.py`, 100,000–400,000 random n per base]: equal
  pairs among the b output digits exceed the uniform expectation by +0.307 (b62), +0.380 (b64), +0.283 (b100),
  +0.163 (b140), +0.182 (b200), standard errors 0.009–0.032: a bounded excess that does not grow with the base
  (the last digit alone gives +0.05 to +0.17). Nice numbers are rarer than uniform by a constant ×0.7–0.85 [J,
  Poisson heuristic]; no bias in our favour. Left for round 3: a written attempt at a lower bound for any exact
  method.

## MO.17 The wide path: the sampled CPU check on threads and on at base 65; the wide expansion a third cheaper; the wide main kernel at 12 waves for the RX 9070 XT (offline) (step 9W; 2026-11-20 06:05–10:29 UTC, engineer; `G2/BUILD-BRIEF-9W.md`, `G2/WIDE2-NOTES.md`, `G2/build9w/`; `dev/mo-clean` c2152084 → 10ddbf17 (1d4d6920, 64cf6c24, 85185fef, 10ddbf17; on the fork); box 61587396 on m11295, RTX 3080 at 240 W, 4.5 h)

- **A, the sampled check** [M]: `cpu::slice_join_threads` (std threads; `nice_common` has no rayon) gives the
  identical result, survivor order included (argued; tested on every slice of bases 20, 24, 25 at 2, 3, 7, 64
  threads and on real slices b65 717171717 and b64 712012851). CPU slice, b65 / b64, on a 5-CPU quota: 1 thread
  105.9 / 29.5 s; 2: 58.1 / 18.8; 3: 40.4 / 13.2; 4: 33.4 / 10.7; 5: 24.0 / 6.8; 16: 27.0 / 14.3 (single runs on a
  shared host). Default: usable CPUs − 1, capped at 4. During real fields: 29–35 s per b65 slice against a
  57 s field (0.51–0.61), host waited 0.0 s. Device time with the threads beside it: b64 −0.09 % (5 pairs), b65
  +0.72 % (+2.4 % with the check's device rerun of about 1 s). The route now runs the check at base 65.
- **B, the wide expansion** [M by ablation, field 77777]: 3.45 ms per slice before = prefilter arithmetic 1.88,
  per-bit work and writes 0.83 (writes 0.04), record reads 0.54, top walk 0.11, slab walk 0.09. **My statement
  of 11-19 that it was "not the prefilter" was wrong**: the no-prefilter run writes 16.5M survivors instead of
  0.5M and happens to cost the same. Fix: two records per lane in one loop, the digit test as one mask:
  2.01 ms by interleaved stops, 2.33 ms by the quiet whole-field difference (the after-split by part is judged,
  not re-ablated). Exact on b30/40/50/65 slices incl. both range ends, b64 forced wide, 17 small-base shapes,
  the wide fault test.
- **C + D, the wide main kernel's memory** [M offline: SPIR-V from the box, RADV/ACO for GFX1201 in the `g2mesa`
  container on ivory]: probe digits 16–17 moved into spare bits of the four digit words; shared memory 23,680 →
  21,376 B, VGPRs 192 → 120, **waves per SIMD 8 → 12**, no spills. C alone made the 3080 bimodal (3 of 5
  processes about 16 % slower in the main kernel, counts equal; cause not proven, placement of the shared arrays
  suspected); D restores two arrays to 32 words and the 3080 is fast in 5 of 5 fields.
- **Timings** [M, RTX 3080 at 240 W, five warm fields, alternating with c2152084, one session]: **base 65 3.290
  against 3.655 fs per admissible n (−10.0 %)**; base 64 1.769 against 1.807 (−2.1 %, device time equal: the old
  single-threaded check made the host wait on 2 of 5 fields on this box). Counts equal in every run. (This box
  reads about 5 % slower than the 11-19 box: 3.655 here for the head that measured 3.468 there.)
- **Prediction for the RX 9070 XT** [J]: base 65 2.4–3.0 fs, central 2.7 (3.02 warm on 11-19): ×2.4–3.0 of base
  64 there instead of ×3.1. Not run on the card.
- **Tiers** [M]: at every commit `just lint` + three clippy sets, production's suite, ordinary tests, device
  tests on lavapipe through both compilers, the card tier. (C's suite and tier runs predate a comment and a
  `112` → `0x70` respelling of the same value; its lint and card tier ran on the final file.)
- **Design directory:** 14 of 88 map references and 20 inline references remapped to 10ddbf17 by the engineer;
  prose updated by me the same morning.
- **Left:** run the 12-wave kernel and the new expansion on the RX 9070 XT; the check's device rerun (~1 s per
  b65 field); bases 68–70 keep a fifth probe array.

## CEIL.1 The pairing of the middle-out join is within ×1.2 of the best any order or skip test can do; the magnitude-of-L idea loses; only the width of a lane's word is left (2026-11-20 06:05–09:20 UTC, engineer + the director's note; `CEIL/BRIEF.md`, `CEIL/NOTES.md`, `CEIL/RESULTS.md`, `CEIL/raw/`, `CEIL/box/`; scratch branch `exp/mo-ceiling` 52120649 on c2152084, on the fork; box 61586715, 20 threads, CPU only, 3.2 h)

- **Instrument** [M]: the CPU reference's own tops, children and classes, re-sorted per variant; on all 12 slices
  (10 at base 64, 2 at base 65) and in every pass its walk equals `cpu::slice_join` field for field (slice
  712012851: 33,705,647 children, 250,486,772 flat visits, 123,163,397 kept (0.4917), 10,929,765 records,
  11,768,560 survivors, 337,904 checked). The lane model reproduces the card's 60.5 % busy lanes (0.6050) with
  the kernel's real rounds of 16 chunks: a probe costs the 16 lanes of a round if any of its chunks keeps it.
- **What a sort key can buy** [M, 8 slices]: kept fraction 1.00, 0.738, 0.593, 0.518, **0.492**, 0.488, 0.488
  for a key of 0, 2, 4, 6, **8 (today)**, 10, 12 bits; lexicographic on the full mask 0.459; greedy clustering
  0.406. Lane slots do not move: lexicographic ×1.0045, greedy ×0.83 (worse). Busy lanes are a property of the
  round, not of the key.
- **The magnitude of L (the new idea)** [M, 8 slices; my prior in `CEIL/NOTES.md` §4 was ×1.0–1.25]: with a
  job's children sorted by L, self-collision of the top's extended certificate kills 0.506 of visits without
  reading a child (prior 0.47–0.55), 2.37 extended digits per visit; but the common masks become empty (0.0003),
  so kept is 0.494 against 0.492 today, and each kept slot ORs 18.7 digits: **work ×0.893 of today's (worse)**.
  Hybrids (j leading bits of L, then the key): best j = 1, ×0.923. Records ÷6.8, survivors ÷7.3 (only the
  expansion, 8 % of a slice, would feel it).
- **Exactness of the extended tests** [M + P]: 1,095,468,692 survivors discarded by the variants (32.8M of them
  passing the prefilter) all taken through brute force on the full digits of n², n³: 0 nice, 0 claim failures;
  monotonicity proof in `CEIL/RESULTS.md`.
- **From the bottom's side** [M]: 0.538 of (child, top digit 10) pairs are dead by the child's own digits
  (prior 0.54); records ×0.48, no visit skipped, one more OR per slot: ×0.94 or less.
- **Sharing ORs between consecutive probes** [M counts, J lane model]: ×1.26 in summed ORs, ×1.13–1.17 once a
  wave pays its slowest stream (×1.16–1.20 by the table's two wave widths).
- **Bounds** [M]: 91.1 % of kept visits produce a zero word; a free and perfect skip test would give ×1.99 at
  base 64 (×1.66 at base 65): the ceiling of the whole skip family in this lane layout.
- **Base 65** [M, 2 slices, all jobs]: today's skip is weaker (kept 0.615, busy 0.711); L order ×1.14, hybrid
  j = 5 ×1.19, with probe sharing ×1.35–1.39 in counted work. The per-(top, cell) certificates it needs cost
  about three times what they save when priced from the tops stage's measured time [J].
- **Verdict by the rule written in advance (×1.3):** **closed.** Best exact variant at base 64 ×1.18 (probe
  sharing with a lexicographic order); at base 65 nothing net of its decision data.
- **Left open, not a count:** chunks of 128 or 256 children halve or quarter the lane slots at the same bytes
  (kept 0.552 / 0.626, busy 0.678 / 0.767): ×1.0 if a slot is bound by shared-memory bandwidth, up to ×2.0 /
  ×3.9 if by instructions; a two-part model from the kernel benchmark gives ×1.33 / ×1.6 [J]. One
  microbenchmark of the word phase on a card decides it.
- **Mutants** [M]: the 27 mutants of the CPU reference rerun on `dev/mo-clean` c2152084: 24 killed (one after a
  quoting fix in the list), 3 survive, the same three as on the cut branch (two change only work counters, one
  edits an exemption no test base reaches).

## SE.2 Independent review of the stride empty-table fix: ready with fixes, nothing must-fix in the code (2026-11-19 20:10–20:35 UTC, independent reviewer; `G2/STRIDE-EMPTY-REVIEW-BRIEF.md`, `G2/STRIDE-EMPTY-REVIEW.md`; branch `pr/stride-empty-residues` 3701a353; box 61490977, own clone)

- **Soundness** [P and M by the reviewer]: the parity argument for b ≡ 3 mod 4 re-derived; the guard fires only on
  an empty table, so it can only turn a panic into an empty result; for bases 3–128 the only empty tables are 4,
  5 and the b ≡ 3 mod 4 bases; brute force over whole ranges finds no nice number at 4, 5, 7, 15, 19, 23, 27
  (control: base 10 gives 69).
- **Paths** [by reading, and 30 client runs against a local stub, all exit 0]: production lookups go only through
  `walk_masked`; the lookups in the GPU files are in test modules; every `--gpu-backend` value goes through
  `begin_niceonly`. **At bases 4 and 5 `--gpu` falls back to the CPU walk (`gpu_route.rs:154–158`) and so
  panicked on main too** (toy bases).
- **Findings:** S1, the test's base-43 field is id 30000, which the MSD filter rejects whole (0 ranges kept; no
  panic without the guard): use 60991418181959–60992418181959 (id 49999), which does panic. S2, wording names
  only b ≡ 3 mod 4; bases 4 and 5 are covered too. Notes: fields of 1e13 or more at bases with a join never
  reached the walk; the changelog line is long; six of the 20 test bases never reach the walk.
- **CI forms in the reviewer's own clone** [M]: `just lint` rc 0; workspace release suite 208 + 24 pass;
  `nice_common --features gpu --lib` 262 pass. The test takes 7.2–7.8 s in debug, 0.65 s in release.
- **Applied 20:43 UTC** [M, the author, same box]: `pr/stride-empty-residues` 3701a353 → **82108efb** (one more
  commit, on the fork): the base-43 field is its own test on 60991418181959–60992418181959 (alone, with the guard
  removed in a scratch copy: the index-out-of-bounds panic, rc 101; with it: pass); bases 4 and 5 named in the
  `# Panics` doc and the changelog line; the changelog line shortened. At the head: `just lint` clean; workspace
  release suite passes (nice_common lib 209, client 24); `nice_common --features gpu --lib` 263 pass; the tests
  take 0.81 s + 0.02 s in release, 7.0 s + 0.16 s in debug. Description: `G2/STRIDE-EMPTY-PR-BODY.md` (244
  words). Not opened: DECISIONS D16.

## SE.1 Production's stride table at bases with no valid residue: a CPU nice-only claim panics; `--validate` does not; no such field exists in production (2026-11-19 19:00–20:10 UTC, engineer on box 61490977, then the director's read-only API check; `G2/CARRYBACK-NOTES.md` §6 and §7, `G2/build8b/raw/runs/g/`, `runs/g2/`; fix branch `pr/stride-empty-residues` 3701a353 on upstream main 974d7194, on the fork, no PR)

- **In the library** [M, upstream main 974d7194]: `StrideTable::new(base, k)` is empty at bases 4, 5, 7 and every
  base ≡ 3 mod 4 with a range (15, 19, 23, 27, 35, 39, 43, 47, 55, 59, 63, 67, …, 95), at k = 1, 2, 3; its first
  use panics at `stride_filter.rs:165`, "index out of bounds: the len is 0 but the index is 0". For b ≡ 3 mod 4:
  n²(n+1) is even, the required residue (b−1)/2 mod (b−1) is odd and b−1 is even, so no residue passes [P].
  `process_range_niceonly` panics only where the MSD filter keeps part of the field (base 43: 26 of 32 windows of
  1e9 n).
- **Through the real client against a local stub serving four real rows** [M; rows read by me from the public
  data API: ids 25000 (base 42), 30000, 40000, 49999 (base 43), each 1e9 n, check level 3]:
  - `niceonly --validate`: **refused before any request** on CPU, CUDA and lavapipe ("Configuration not
    supported: Validation && Niceonly", `client/src/main.rs:1732`). **The engineer's first "yes, probably" and my
    message to the user at about 19:50 UTC that it "may crash about half the time" were wrong.**
  - `detailed --validate` on 30000: runs, no panic.
  - the same rows as `niceonly` claims, CPU: 25000, 30000, 40000 exit 0 with no numbers (the MSD filter rejects
    30000 and 40000 whole); **49999: exit 101, nothing submitted, the panic above**.
  - CUDA and wgpu: fine on all four (`begin_niceonly` answers residue-empty bases through
    `residue_empty_result`).
- **Reach in production** [M, public data API, `/bases`]: the residue-empty bases in the database are 15, 19, 23,
  27, 35, 39, 43, 47, all fully checked (`checked_niceonly` = `range_size`, `minimum_cl` ≥ 2); none above 50
  exists (55, 59 were never inserted). So no check-level-0 field of such a base exists and **no production
  client can hit this today**; it would take inserting such a base (the insert script does not refuse one).
- **Fix** [M]: `walk_masked` returns no numbers for a table without residues before its first lookup; test
  `residue_empty_bases_search_to_nothing` (20 bases at k = 3 and the real field 30000) fails without the guard
  and passes with it; `just lint` clean; production's suite passes (workspace; `--features gpu --lib` 262); the
  fixed client exits 0 with an empty submission on all four claims. Independent review: SE.2 (below, when
  back).

## MO.16 The review's fixes carried back into `dev/mo-clean`; Metal refusal; panic hook first; kernels and speed unchanged (2026-11-19 18:00–19:36 UTC, engineer; `G2/BUILD-BRIEF-8B.md`, `G2/CARRYBACK-NOTES.md`, `G2/build8b/`; `dev/mo-clean` 5a048669 → c2152084 (bb9b12c0, a82ad9db, 07a7c60e, c2152084; on the fork); box 61490977 on m11295, RTX 3080 at 240 W)

- **What changed** [by reading the diff]: `coord.rs`, `cpu.rs`, `arith.rs`, `mask.rs` are the cut branches' files
  plus what the rest of the branch needs (the older coordinate (4, 9, 6) as "also known" at 64/65 via `is_known`;
  coordinates of 65 and 68–70; `Mask::low64`, `Shape::label`, the staged box-only test); `coord_digits_known`
  is gone (`coord_digits` is the default per base). `Coord` fields private with getters everywhere. Four stale
  comments fixed. The client route refuses a device whose name says Metal (`is_metal`, unit-tested on names;
  **not run on a Mac**). The panic hook is installed before the device context.
- **Verification at c2152084** [M, one session, `G2/CARRYBACK-NOTES.md` §4]: `just lint` and three extra clippy
  sets clean; production's suite passes (workspace; `--features gpu` 292; client 27); ordinary tests 279 pass
  (124 s release, 1,142 s debug, of which the middle-out tests are 11 s / 54 s); device tests on lavapipe 8/8
  through WGSL (182 s) and 8/8 through SPIR-V (188 s); on CUDA: slice parity n for n on two slices (counts equal
  to 5a048669's), both prefilter limb forms, both fault tests, parent sharing, wide parity at base 65 and the
  wide fault test, all pass.
- **Kernels unchanged** [M]: the normalised generated CUDA source of all 15 narrow and 14 wide kernels is
  identical between 5a048669 and c2152084.
- **Timing** [M, five warm base-64 fields, alternating field by field, 19:22–19:29 UTC]: 5a048669 1.7187,
  c2152084 1.7162 fs per admissible n (−0.15 %, inside drift); survivors, checked and nice equal field for field;
  10 of 10 sampled CPU checks equal. The box read 5.6 % slower than the morning's box for the byte-identical
  reference binary (same machine id; not investigated): compare heads with each other only.
- **Not done:** the mutants were not rerun on this branch; nothing on the RX 9070 XT or Metal.
- **Process deviation:** the subject of bb9b12c0 says "brought up to their reviewed form" (names a review); not
  amended.

## MO.15 Review of the first two pull requests, its fixes, and the branches as they will be opened (2026-11-19 16:10–17:30 UTC, independent reviewer, then the author, then the director; `G2/PR12-REVIEW-BRIEF.md`, `G2/PR12-REVIEW.md`, `G2/PR12-NOTES.md` §6, `G2/PR1-BODY.md`, `G2/PR2-BODY.md`, `G2/build7p/raw/` (incl. `mut_after/`); box 61441981, destroyed 17:28 after 5.29 h)

- **Verdicts: both "merge with fixes".** PR 1's code needed nothing (bijection, coverage, overflow margins and every
  figure checked by algebra and by the reviewer's own runs); its description had one false sentence (re-cutting
  fields "without searching anything again": a re-cut field is not a union of finished fields) and two overstated
  ones. PR 2's reference is correct as far as tested: its nice numbers equal production's `process_range_niceonly`
  on whole bases 10–29 (base 10 gives [69]); `roots` equals `get_residue_filter` for bases 3–128; the base-64
  prefilter equals full digits on 200k random n; all 11.8M + 11.7M survivors of two real base-64 slices re-check
  true [M, the reviewer's runs].
- **Mutation testing** [M]: 27 mutants; 9 survived the author's tests, among them one that silently drops nice
  numbers (the top certificate's upper part taking position k + 1; only base 10 has a nice number and its
  prefilter is exempt). After three independent tests were added (the top certificate against its definition
  including f0 = 0 shapes; `roots` against production's residue filter; the base-64 prefilter against full
  digits on 100,000 random n): 3 survive, two that change only work counts and one that edits an exemption no
  test base reaches.
- **Other fixes applied:** `Coord`'s values private behind getters; the whole-base test split per base and the
  join run once per base (the midout tests now take 11.3 s in release and 55.2 s in debug, under libtest's
  60-second warning); the `Counts` fields documented and marked untested; descriptions corrected.
- **At the reviewed heads** [M]: `just lint` clean; CI's workspace test command passes (nice_common lib 213 and
  230 passed); `nice_common --features gpu --lib` passes (267 and 284).
- **Branches to open** (made by me with `git commit-tree`, one commit each, trees identical to the reviewed heads
  a695951e and 47222239, so every result above carries over; the development history had an intermediate merge
  that did not compile): **`pr/midout-field-coordinate` c6d9164a** (566 insertions) on upstream 974d7194 and
  **`pr/midout-cpu-ref` da7f25c3** (+1,312 / −3) on top of it; both on the fork; not opened.
- **To do before opening:** shorten the two descriptions (871 and 1,393 words: too long for this maintainer),
  fill PR 1's number into PR 2's.
- **To carry back to `dev/mo-clean`:** the getters across the device, route, wire and client code; the new
  tests; the per-base split; the `Counts` docs (`PR12-NOTES.md` §6).
- **Noted, outside these PRs** [reviewer, not verified by me]: production's `StrideTable` panics at
  `stride_filter.rs:165` for bases 15, 19, 23 and 27 (an empty residue list).

## MO.14 The first two pull requests cut from the cleaned tree (step 7P; 2026-11-19 15:05–16:00 UTC, engineer; `G2/BUILD-BRIEF-7P.md`, `G2/PR12-NOTES.md`, `G2/PR1-BODY.md`, `G2/PR2-BODY.md`, `G2/build7p/`; branches on the fork, not opened: `pr/midout-coordinate` cf27bc89 (on upstream 974d7194), `pr/midout-cpu-reference` 06d55495 (stacked); box 61441981)

- **PR 1, the field coordinate** (520 lines: `midout/coord.rs` 502 of which 213 are tests, `mod.rs` 17, one `pub mod`
  line): six CPU tests, 0.18 s in release. Only the coordinate that fixes digits 5–7.
- **PR 2, the CPU reference** (1,157 lines: `cpu.rs` 941 of which 183 tests, `arith.rs` 138, `mask.rs` 65): the ten
  midout tests take 13.3 s in release (CI's form) and 66–67 s in debug (`just test`), mostly base 25.
- **Both heads** [M, on the box]: `just lint`'s three commands clean; CI's workspace test command passes (nice_common
  lib 213 and 217); the `gpu` feature's lib tests pass (267 and 271). No features, dependencies, ignored tests,
  dead-code allowances or changelog line.
- **A test gap in the cleaned tree, found and fixed** [M]: the brute-force test counted `checked` with the
  reference's own prefilter, so a wrong prefilter rule passed it (shown: a prefilter that ignores the top's
  digits passes on the pre-fix head). A direct recomputation from the full digits of n² and n³ now fails that
  fault. Two other one-line faults fail before and after.
- **Changes against the cleaned tree to carry back** (`PR12-NOTES.md` §2): the coordinate module's docs still gave
  the old definition's formula (rewritten); `coord_digits_known` → `coord_digits`; ten module-wide lint allowances
  replaced by two narrow ones; the box-only staged test, `Shape::label` and `Mask::low64` left out.
- **Review:** an independent reviewer started 16:10 UTC (`G2/PR12-REVIEW-BRIEF.md`, the same box, to 17:40): the
  diffs read cold, the reference against production's CPU search and by mutation, the descriptions.

## MO.13 The branch cleaned for review: seven must-fix items done; exactness and speed unchanged (step 6C; 2026-11-19 12:15–14:52 UTC, engineer; `G2/BUILD-BRIEF-6C.md`, `G2/CLEAN-NOTES.md`, `G2/build6c/`; branch `dev/mo-clean` 5a048669, 14 commits on the trunk's 66259bb0, on the fork; box 61441981, RTX 3080 at 240 W)

- **M3** (prototype switches out of the narrow main kernel): eight fixed comptime switches, their dead branches and
  an unused argument removed; the launch passes only the plane width and the fill. Byte identity cannot be shown on
  CubeCL 0.10 (two runs of one binary give different SPIR-V and IR; two builds give different CUDA declaration order
  and shared-memory placement [M]); the proof is CubeCL's CUDA source compared after normalising exactly those
  things: the main kernel differs by three dead selects, one repeated comparison and eight zero or copy
  assignments, every other kernel is identical; plus parity, fault tests and timing.
- **M4** a stage table (what each stage proves, what the host compares it with) and the data layouts in both device
  modules. **M5** every reference to notes, step labels, dates, machines and prototype flags replaced or removed
  (the grep is empty). **M6** part-field, timing and stop functions behind a feature `midout-bench`; host-tops
  options crate-private; the route accepts bases 64 and 65 only. **M7** the client flag hidden from `--help`.
- **M1** three test tiers, documented in the module docs: ordinary CPU tests; eight device tests named
  `cubecl_midout_*` that CI's lavapipe jobs select; card-only and long tests behind a feature `midout-box-tests`;
  nothing writes to fixed paths. Found on the way: an ordinary test of the trunk (`audit_coord_slices_partition`)
  assumed the old coordinate and failed: CI would have gone red; fixed.
- **M2** the device tier passes on lavapipe through WGSL (naga) as well as SPIR-V: nothing failed. The prefilter
  form is now an explicit rule (32-bit limbs on CUDA, 24-bit elsewhere), which changes what WGSL, Metal and HIP
  would run; CI tests both forms. Production's Apple lint over all 27 midout kernels found one of the known
  miscompile patterns (`u32(pip>>32) % 63` in the preparation): fixed, the lint reports 0. Metal itself not run.
- **Should items:** seven of nine done (among them the production constants now shared, not copied).
- **At the head** [M]: `just lint` and the new feature sets clean; production's CI test commands pass; 265 ordinary
  tests; the device tier on lavapipe in 3.7 min (WGSL) and 3.1 min (SPIR-V) and on CUDA; the card tier on CUDA
  (two whole slices n for n, both prefilter forms, the fault tests, sharing with faults, base-65 parity and
  faults). **Timing** [M, eight alternating runs in two blocks]: 1.6269 fs at the head against 1.6242 at the
  trunk (+0.17 %, inside the 0.4 % drift between blocks); per-stage times equal; every count equal (80 of 80
  sampled checks).
- **Not verified:** the cleaned head at 64 lanes on the RX 9070 XT (the lease measured the trunk before the
  cleanup); Metal.

## MO.12 The library path on the RX 9070 XT: exact at 64 lanes; ×4.79 against main end to end; the client route run there (2026-11-19 13:55–14:29 UTC, director, demoux under the user's 2-hour lease (35 minutes used); `G2/WINDOW-PLAN-2.md`, `G2/build4s/window_1119/` (go.out, 45 logs and samples, `route/` with the coordinator's records and the client log); builds on demoux from the bundle: trunk 66259bb0 with `--features cubecl-spirv`; Mesa 26.1.6 RADV; production client stopped by the user and never touched)

- **Exact at 64 lanes** [M]: "the device path ran at W 64"; seven narrow slices in three processes (four through
  the shared depth-8 lists), device tops = host tops and n-for-n parity against the CPU reference; the wide path at
  b40 and b65; the fault test; one whole field under the old coordinate with the sampled CPU check: all pass.
- **Whole base-64 fields, pipelined, five fields per run after a warm-up** [M]: 0.9953, 1.0054, 0.9714 fs per
  admissible n at 2,82–2,88 GHz and 303 W (about 210 busy samples each); survivors and checked equal field for
  field across runs.
- **Main in the same session** [M]: field 2 in 91.60 s and field 6 in 101.92 s (11-18: 90.83, 100.41), at
  3,12–3,14 GHz and 304 W: base mean 4.707 × 1.0118 = 4.762 fs.
- **Ratio: ×4.79 (median of three runs; best run ×4.90)**; the offline model had said ×4.87 (band ×4.54–5.25).
  Outcome T1 of the plan.
- **Stage profile, field 77777, ms per slice by cumulative stops** [M, the first two off the operating point]:
  tops 0.759 and parents 0.476 (both measured with the card at about 1.55 GHz and 90 W, since those stages alone
  do not load it: not comparable with the model's 0.12–0.24 and 0.31–0.35); main kernel 2.607 (model 3.09–3.35);
  expansion 0.356 (model 0.43–0.56); check and the rest 0.112; whole slice 4.312 ms (model 4.01–4.64).
- **Sampled CPU check** [M]: slice equal; an 18.45 s field with the CPU thread busy 9.22 s; the host never waited.
- **Wide path, base 65** [M, two fields including the warm-up]: 3.117 fs per admissible n, about ×3.2 of base 64
  on this card (×2.17 on the RTX 3080): the wide kernels are untuned for this card (shared memory over the
  12-wave threshold, MO.7).
- **The client route on the card** [M]: `nice_client` built with `cubecl-spirv`, a local coordinator on
  127.0.0.1 with twelve base-64 fields under (4, 8, 5): all twelve claimed, searched and accepted, 17.92–18.61 s
  each (median 18.16 s = 0.992 fs per admissible n), exit 0. For the seven fields the benchmark also ran, the
  route's survivors and checked equal the benchmark's; field 77777's (48,216,914,309 and 1,384,731,444) equal
  the RTX 3080's of MO.9: the counters are device-independent across CUDA at 32 lanes and RADV at 64. I read the
  route's code before running it there: it checks the address against the production domain and sends every
  request to the coordinator's address only.
- **Conclusion:** on the card that does 86 % of the search the middle-out join is exact and ×4.79 faster than
  v3.4.8's join at base 64, end to end, tops and checks included, and it runs as a client against a local
  coordinator. Base 64 on that card alone: 4.83e21 admissible n × 0.99 fs ≈ 55 days against ≈ 266 at main's
  4.76 fs [D].

## SRA.5 PR #270 merged; its tests on the RX 9070 XT; a test of #263 that forces a form production never uses there (2026-11-19 14:01–14:28 UTC, director, same lease; `G2/build4s/window_1119/p_pr270.log`, `p_qtest.log`; fix branch `pr/queue-test-plane-width` fd33d84d on upstream 974d7194, local, not yet reviewed or pushed)

- **The user merged #270 at about 14:00 UTC** (upstream 974d7194) before the tests on a Vulkan card had run.
- **On the card** [M]: `cubecl_dropped_launches_fail_the_field` (the new test) passes on all three stride paths
  including the plane-scoped queue: the new count works at 64 lanes. `cubecl_queues_check_every_survivor_on_
  partly_filled_planes` (from #263, 2026-11-15) **fails**: all 16 runs that force the ballot form fail the queue
  account loudly ("checked −38 … −10,145 fewer survivors than they queued"), and all 16 scan-form runs are
  exact (30,449 of 30,449).
- **Cause** [read]: production picks the ballot form only where a plane fits one ballot word
  (`ballot_append(plane_size_max) = plane_size_max <= 32`, `cubecl_join.rs:195`); on this card (64 lanes) it
  takes the scan form. The test (mine, in #263) forces both forms on every wgpu device. A defect of the test,
  present since 11-15, never seen because the test had only run on lavapipe (8 lanes) and CUDA (32). Production's
  stride path on the card is the scan form, which passes; the failure mode of the forced ballot is loud.
- **Fix** (12 lines, test only): run the ballot form only where `ballot_append` allows. With it, on the card:
  32 runs, 0 wrong; both tests pass. To be reviewed, then opened as a small PR.

## MO.11 A maintainability read and a pull-request plan for the branch (2026-11-19 11:57–12:07 UTC, independent reviewer, ivory, read-only; `G2/PRPLAN-BRIEF.md`, `G2/MAINTAINABILITY.md`, `G2/PR-PLAN.md`)

- **Size, corrected:** `git diff --shortstat origin/main...HEAD` at 66259bb0 is **13,300 insertions in 20 files, 49
  commits** (I had been saying 6,500 to 7,000): the wide path is 4,516 of them and tests about 2,800.
- **Must fix before any pull request** (file and line in `MAINTAINABILITY.md` §1): (M1) CI would fail or time out:
  its lavapipe and Metal jobs run every ignored test in nice_common, and the branch adds 17 written for a CUDA
  box (two need staged data that is not in the repo, one writes to /root, several run whole fields, one exceeds
  lavapipe's binding limit); (M2) the kernels never ran through WGSL (naga) or Metal, the compilers CI uses, and
  CI's SPIR-V step filters on a name no midout test has; the prefilter form is chosen by the runtime's name;
  (M3) the narrow main kernel carries 10 comptime switches and about 15 dead branches from the prototype, launched
  with bare literals; (M4) the data layouts are written down nowhere and the module docs are stale; (M5) 56
  references to notes outside the repository and about 40 step labels; (M6) public functions that can return
  something that is not a whole, checked field; (M7) the client flag shows in every release build's `--help`.
- **Fine as it is:** no test switch can reach a release build; the edits to production files add behaviour
  without changing any (two private constants are copied and could drift). 27 % of the wide file is verbatim
  copy of the narrow one and 19 host functions exist twice: one generic kernel in CubeCL 0.10 is judged a trap,
  a shared host driver worth doing later.
- **Proposed series** (`PR-PLAN.md`): 1 the field coordinate (CPU, ≈ 530 lines); 2 the exact CPU reference
  against brute force (≈ 1,090); 3 device tops (≈ 1,000); 4 one slice on the device with accounts (≈ 3,050);
  5 a whole field and the sampled CPU check (≈ 700); 6 parent sharing (≈ 450); then, each needing the
  maintainer's yes: 7–10 a bench example, the claim guard, the client route and flag, the coordinator script
  (≈ 2,000); 11–12 the wide path (≈ 4,650). Stop points after 2 and after 5 or 6. Built as fresh commits from a
  cleaned final tree, the branch kept as the archive. A first series without the wide path, the old coordinate,
  the host-tops path, the timing functions and most of the audit harness is about 5,500 code and 1,400 test
  lines.
- **Seven questions for the maintainer** (in the report).
- **Acted on:** step 6C (cleanup on `dev/mo-clean`, `G2/BUILD-BRIEF-6C.md`) started the same hour.

## MO.10 The 64-lane pre-flight repeated at the new head; card memory; predicted ×4.87 (2026-11-19 10:50–11:56 UTC, the offline engineer resumed, ivory only; `G2/BUILD-NOTES.md` §14, `G2/build4s/preflight_h5l.md`, `G2/WINDOW-PLAN-2.md` (top section), `G2/build4s/window/`, `G2/build4s/window_dryrun2/`; trunk e09ad7b0 → 66259bb0 (one test-only commit), on the fork)

- **Pre-flight** [M, static]: every kernel of both paths compiled for 64 lanes, validated and run through ACO for
  GFX1201. The new `anc8_kernel`: 48 VGPRs, 32 waves, 148 VALU cycles, plane check present, the ballot's second
  word handled at 64 lanes: about 0.002 ms per slice. The wide expansion with the base-b² prefilter: 1,193 → 771
  cycles in the prefilter loop, 60 → 48 VGPRs, 24 → 32 waves. Everything else within 2 % of the earlier listing.
  Nothing found that would stop a window; nothing needed fixing.
- **Card memory per join** [D from buffer sizes; peak estimated at the 1.93× the 3080 showed]: b64 with sharing:
  2.56 GB of buffers (870 MB the shared lists), peak ≈ 4.9 GB; b65 wide: 4.30 GB, peak ≈ 8.3 GB. Both fit a
  10 GB and a 16 GB card beside production's 2 GiB budget. Untested: the largest single buffer (the b65 child
  list, 1.1 GB) has never gone through wgpu / RADV; a refusal would be loud.
- **Model** [P]: parents 0.48–0.52 → 0.31–0.35 ms per slice; slice 4.01–4.64 ms = 0.97 fs per admissible n:
  **×4.87 against the card's main, band ×4.54–5.25**; the main kernel binds (74 %).
- **Window plan** (22 minutes, 24 with PR #270's tests as an optional step 0 from their own binary): exactness
  on seven slices (four through the shared lists, three unshared under (4, 8, 5)), the wide path alone
  afterwards, one whole field under the old coordinate with the sampled CPU check; timing on the same field
  indices under the new coordinate; outcomes T1 ≥ ×4.54, T2 ×4.0–4.54, T3 < ×4.0. Dry run on lavapipe: every
  step rc 0; PR #270's two tests pass there. Not exercised in the dry run: sharing inside a whole bench field.

## MO.9 Fields that fix digits 5–7, parents shared across digit 8, the wide prefilter in base b²: ×4.09 on the RTX 3080 (step 5L; 2026-11-19 08:40–10:40 UTC, engineer; `G2/BUILD-BRIEF-5L.md`, `G2/BUILD-NOTES.md` §1 and §13, `G2/BUILD-NOTES-CLIENT.md` §11, `G2/build5l/`; trunk cc0a9e04 → e09ad7b0, seven commits, on the fork; box 61386517, RTX 3080 at 240 W, destroyed 10:45 after 4.99 h)

- **The coordinate (4, 8, 5)** (default at bases 64 and 65 since 4925122a; (4, 9, 6) still supported, and the
  default at 68–70): a base-64 field fixes digits 5–7 of n, still a bit permutation, still 262,144 fields of 2^57,
  4,096 slices of the (4, 10) join each; digits 4 and 8 free inside a field. **Exact** [M]: all 4,096 slices of
  (4, 8, 5) field 77777 equal the same slices run inside the 64 (4, 9, 6) fields that hold them (48,216,914,309
  survivors, 1,384,731,444 checked in total); at base 65, 195 slices of field 13731 likewise and the whole field
  through the production path; coordinate tests (bit permutation, padded form, whole slices); three slices
  against the CPU reference number for number; the client route claimed and submitted four fields in both
  coordinates, counts equal to the library's.
- **Parent preparation shared across digit 8** (on by default since 7e682f05): 64 depth-8 lists per field,
  covering 20.3 % of the roots (FS.1 counted 21.9 %); each slice's parent pass runs over its list; 870 MB of card
  memory. Every count equal with and without it; the new fault switch `F_SKIP_ANC` is loud and the old ones stay
  loud; checked number for number against the CPU reference on CUDA (4 slices) and on lavapipe at 8 lanes.
  **Worth** [M, 240 W, one session]: parents 0.728 → 0.525 ms per slice, slice 7.766 → 7.568 ms; ten fields
  1.6706 → 1.6189 fs per admissible n (−3.1 %; FS.1 derived ≈ 3 %): **×4.09 against main's 6.615**.
- **The wide prefilter in base b²** [M]: exact by brute force (17 shapes) and on b30–b65 slices on CUDA and
  lavapipe; saves only 0.31 of the 3.61 ms base-65 expansion (3.565 → 3.498 fs). A run with no prefilter at all
  gives 3.64 ms: **MO.6's "the prefilter adds 2.6 ms to the wide expansion" was wrong**; the cost is elsewhere in
  that kernel and wants a probe build before more code.
- **Base 65 against base 64 at the head** [M, one session]: 3.468 / 1.600 fs = ×2.17 (MO.6: ×2.08 against a
  slower base 64): 0.48 card-years for base 65 on this capped card.
- **Head state** [M]: GPU tests, fmt, four clippy sets, production's suite (221 passed), client tests (24, 26).
- **Not built:** parent sharing on the wide path (estimated −0.4 ms per b65 slice); (4, 8, 5) at bases 68–70; a
  whole shared field on lavapipe (one slice ran there). **Not yet through the 64-lane pre-flight** (the offline
  engineer is re-running it at this head).

## MO.8 A client route against a local coordinator: 26 fields end to end, every guard tested; the trunk exact on CUDA at ×3.94 (step 4F; 2026-11-19 05:50–08:28 UTC, engineer; `G2/BUILD-BRIEF-4F.md`, `G2/BUILD-NOTES-CLIENT.md`, `G2/build4f/`; branch `dev/mo-client` cc0a9e04 (six commits on 4abfab5c and a merge of the trunk's 9b790647), fast-forwarded into the trunk by me at 08:30 and pushed; box 61386517, RTX 3080 at 240 W)

- **What runs** [M]: a local coordinator (`scripts/midout_coordinator.py`, standard library, 127.0.0.1, state in
  files, resumable) served 24 base-64 fields spread over the base and two base-65 fields; one client process
  (`nice_client niceonly --midout-coordinator URL --repeat`) claimed, searched and submitted all 26. All recorded
  results equal the library's own for the same fields (survivors, checked, slices, nice numbers); all 24 sampled
  base-64 slices equal the CPU reference. Three rounds (two wire forms, then after the merge), all equal.
- **Wire:** production's claim and submit format plus one addition: the claim names its coordinate,
  `"coordinate": "midout:K0,K1,Q0"` (`midout:4,9,6` at base 64 today); the client builds its coordinate from it
  and refuses one its device path was not built for (`midout:4,8,5` is refused today, by test).
- **Guards, each with a test and a negative run that exits non-zero with nothing submitted** [M]: the production
  API refused by name (three spellings); every ordinary route (nice-only GPU and CPU, detailed CPU and GPU)
  refuses a field marked as coordinate-space; misaligned field, wrong size, unknown coordinate refused; failed
  accounts (main kernel dropped); failed sampled CPU check (prefilter fault); a runtime-thread panic (hook);
  a memory hog holding 7.5 GB; the coordinator never hands a field out twice (also across a restart), rejects a
  submission whose route is not `midout` and a second submission for a field.
- **The route's cost** [M, same session]: 1.6935 fs per admissible n through the client against the library's
  1.6914 (×1.001; the other round ×0.9999); + 2 s once when the route switches from base 64 to base 65.
- **Default client unchanged** [M]: common suite 217 passed, client suite 24 / 26; fmt and clippy clean on three
  feature sets; on the stub the trunk's client and this branch's give equal submissions on five routes. The route
  touches production files additively: `client/src/main.rs` (+24), `common/src/client_api_async.rs` (+52/−2: the
  refusal at the ordinary claim).
- **The trunk's 4S changes on CUDA** [M]: exact (slice parity on 5 slices, `accounts_faults_are_loud` with
  yesterday's account values to the unit, wide parity at bases 30–65, the wide fault test, probe, stop-variable
  and in-process OOM tests). Ten-field base-64 timing: 1.672 fs without the sampled check (yesterday 1.691),
  1.681 with it: **×3.94 against main's 6.615**; every field's counts identical to yesterday's.
- **Not done:** several clients on one coordinator; a coordinator on another machine; long runs; the route on
  Vulkan; bases 68–70; the sampled check at base 65 (off: its CPU slice is too slow); no overlap between fields
  (the client claims the next field only after submitting the last); the panic hook is installed after the
  device context is created.

## MO.7 The library path prepared offline for the RX 9070 XT: clean at 64 lanes as far as can be told; predicted ×4.69 (step 4S; 2026-11-19 05:50–07:55 UTC, engineer, ivory only; `G2/BUILD-BRIEF-4S.md`, `G2/BUILD-NOTES.md` §12, `G2/WINDOW-PLAN-2.md`, `G2/build4s/` (SPIR-V and ACO listings, `preflight_*.md`, `model_4s.py`, exactness logs, the window driver and its dry run, a bundle); trunk 4abfab5c → 9b790647, seven commits, on the fork)

- **Pre-flight at 64 lanes** [M, static]: every library kernel compiled for plane width 64 without a device
  (`MIDOUT_FORCE_W=64` through a test-only `with_width`), run through `spirv-val` and through ACO for GFX1201
  (Mesa 26.0.8 RADV on drm-shim): 14 narrow kernels including production's check, 12 of 13 wide kernels at b65.
  No spills, no scratch, all wave64 except the 32-thread done kernels; the main kernel has the tuned prototype's
  shape (120 VGPRs, 21,504 B shared memory, 12 waves). `spirv-val` passes with two features RADV has, except
  for a duplicate ArrayStride decoration CubeCL emits in `scatter3` / `wscatter`, which lavapipe and RADV's
  front end accept. Code reading found no plane-width or lane-0 assumption that 8 or 32 lanes would have hidden.
  The wide kernel's ballot rows have never run at 64 anywhere. The one risk only the card can settle: RADV
  choosing wave32 (the plane checks and accounts would catch it).
- **Model** [P]: slice 4.17–4.80 ms, 1.00 fs per admissible n, **×4.69 against the card's main (4.707 fs), band
  ×4.38–5.04**; the main kernel binds (3.09–3.35 ms, 72 %), then preparation 0.48–0.52, expansion 0.43–0.56,
  tops 0.12–0.24, check 0.04–0.08. The same model gave ×4.32 before this step's changes.
- **Changes**, each exact first on lavapipe at 8 lanes (two-slice parity n for n and the fault test) [M counts]:
  `scatter3`'s children count in 32-bit operations (1,317 → 956 VALU cycles); the expansion's prefilter in one
  loop over both records of a take (4.55 → 3.68 rounds per take); on the SPIR-V path one-hot digits by 64-bit
  shifts and the prefilter in 24-bit limbs (290 → 197 cycles per round); CUDA keeps its measured form. Also a
  defect fixed: a `cubecl-spirv`-only test build did not compile. New `search_field_part` / `time_field_part`
  and `--slices K` for dry runs; `search_field` and `FieldOutcome` unchanged.
- **Checks at the head** [M]: lavapipe parity on six narrow slices, the fault test, wide parity at b40 and b65
  and the wide fault test; production's 214 tests; fmt and clippy clean. **None of the changes has run on
  CUDA** (the client-route engineer runs the device tests and the ten-field timing at the merged head today).
  Release builds on ivory needed LTO off (fat LTO was OOM-killed on 7 GB).
- **Window plan** (`WINDOW-PLAN-2.md`; driver dry-run end to end on lavapipe): build beforehand; exactness at 64
  lanes first (six b64 slices, the wide path at b65, the fault test; about 4 minutes; any failure stops it);
  two rounds of five whole b64 fields around main's bracket fields 2 and 6 in one session, the stage profile
  and the sampled check's cost; about 20 of 45 minutes; stop line ×4.0.
- **Not done** (about 1 % each or needing the card first): four records per lane in the expansion; tops in
  32-bit limbs; u16 child lists; the wide kernel's shared memory (3 KB over the 12-wave threshold).

## SRA.4 The hand-written CUDA backend under an allocation failure: no false empty found (2026-11-19 05:47–07:20 UTC, engineer; `SRA/HC-BRIEF.md`, `SRA/HC-RESULTS.md`, `SRA/raw/hc/`; box 61386568, RTX 3080 20 GB at 220 W, driver 580.126.09, destroyed after the run; clients v3.4.5 (auto backend) and upstream main 71eb5fc (`--gpu-backend cuda`, `NICE_JOIN_ROUTE=stride`), local stub only, production hosts blocked and proven)

- **Code** [read, v3.4.5 and main]: every device call ends in `?` (context creation, NVRTC and module load,
  residue upload, per-field buffers, descriptor uploads, `cuLaunchKernel`, event syncs, readbacks); errors from
  `begin_field` and `launch` go to the dispatcher's `first_error`, the next field's end takes it and the field
  fails; `wait` synchronises the end event, which also returns faults from inside a kernel; any `Err` exits 1.
  An all-zero result cannot be told from a kernel that did not run (the count starts at 0), so the protection
  is that CUDA reports each failure and the client propagates it.
- **Card** [M, 88 runs]: the four base-54 1e13 fields of the census with the most work left, and a base-10
  control containing 69; memory squeezed before start at many sizes, a few seconds in, between fields, and by a
  greedy hog that takes whatever the client frees. **No false empty:** base-54 results equal the healthy runs;
  all of about 228,000 control fields returned `[69]`. Allocations can only fail at three points (the process
  keeps about 256 MiB in cudarc's pool from its first allocation): context creation; the first nice-only
  allocation (255 MiB free fails, 256 works); on main, a later plan upload for a new base. Each was reached and
  each ended in exit 1 with nothing false submitted.
- **Not covered:** allocation failures inside a field once the pool exists (could not be provoked); failures
  that are not allocations (launch errors, kernel faults, Xid, resets: the code propagates them; not producible
  without code changes); one card and driver.
- **Also:** when v3.4.5's auto selection cannot create the CUDA context it moves on at info level to CubeCL on
  wgpu; such runs would be labelled `cubecl`, so the census's 15,046 `cuda` rows did run this backend.
- **Conclusion:** the 15,046 stride submissions on the hand-written backend are not exposed to the failure that
  PR #270 fixes. With SRA.3, the defect has no known effect on any production result. Still unmeasured: the
  wgpu runtime under memory pressure on a real card (by the code, the failed launch surfaces at the next sync).

## FS.1 The field structure attacked: not shown wrong; fix digits 5–7 instead of 6–8 (≈ 3 %); fields can be re-cut without redoing search (2026-11-19 05:45–06:13 UTC, independent reviewer, ivory CPU; `G2/FS-BRIEF.md`, `G2/fs/REVIEW.md`, `G2/fs/proto/` (prototype copy with a `levels` command), `G2/fs/code/`, `G2/fs/raw/`)

- **Question (the user's, 2026-11-18):** does the new field structure tie the project to one implementation or
  block later optimisations ("a hill climb to a local optimum")?
- **Proven (by the definitions):** (1) any join that splits n into a top part and a bottom part sees every digit
  of n on one side, so a field defined by fixing digits of n is a list-level filter for today's overlap join and
  for every middle-out variant; (2) any field whose fixed digits lie in 4–8 is a union of whole slices, so shape,
  kernel, chunking, pairing and mask width stay free, and **fields can be re-cut later without redoing any
  search** (only the server's rows change).
- **What a field can influence at all** [M stage times, D]: tops and parent preparation: 13 % of a slice at b64,
  23 % at b65; so no grouping of the same work beats another by more than ×1.15 (b64) / ×1.30 (b65); the kernel
  (71 %) costs the same under every definition.
- **The one real loss found:** slices that differ only in digit 8 could share their parents' preparation, and
  fields fixing 6–8 scatter them over 64 fields. **Fields fixing 5–7** (coordinate (4, 8, 5), the same 262,144
  fields of 2^57 at b64, still a bit permutation) leave digits 4 and 8 free: tops share across digit 4 (built),
  parents across digit 8. Exact counts: the per-slice root pass falls to 21.9 % (b64) / 22.4 % (b65) of its
  size against 76.8 % / 77.1 % for the best that 6–8 allows [M]. Price ≈ 3 % net at b64, 3–4 % at b65 [D/G; no
  card measurement]. Memory 0.48 / 0.59 GB of root indices.
- **Alternatives priced** [M counts, D costs]: the k = 9 shape has ×1.9–2.0 the pairs and kept words; contiguous
  n fields break even with today's main only at ≥ 1/18 of the base; leading-range × middle rectangles lose about
  15 % per halving; keys on low digits, residues or classes rebuild one side per field; coarser fields (fix 7–8)
  make a b65 field 62 minutes on a 3080 (past the one-hour claim); finer (fix 5–8) means 16.8M fields; hashed
  slices lose neighbour sharing; a three-way join with the middle enumerated is this structure; one parent
  order shared by 64 slices costs +4.2–7.0 % kept words [M].
- **Corrections to the engineers' permits / forbids list** (`BUILD-NOTES.md` §2): parents are shared across
  digit 8, not digit 4; "forbids k ≤ 9 / f0 ≥ 7" is overstated (+0.15 fs for (4, 9)); today's join *can* search
  such a field by restricting its tops, at about ×1.9 without its leading-digit prune; changing the coordinate
  after fields exist costs bookkeeping, not compute.
- **What would falsify it:** a search method that is not a prefix–suffix join (BX found none: negative evidence,
  not proof); fields forced down to ≲ 64 slices (for example for CPU clients); a card measurement showing
  preparation sharing worth much more than derived.
- **Not done:** no card measurement of the depth-8 sharing; no trunk run with (4, 8, 5); whether a shape that
  varies across the base pays (unpriced); CPU clients.
- **Conclusion:** the commitment is weaker than feared: within the top/bottom family it is reversible in compute
  terms and bounded at ×1.15–1.30 in what it can cost. Adopt 5–7 unless a card measurement says otherwise; the
  coordinate stays a per-field parameter on the wire (told to the client-route engineer the same hour).

## MO.6 One trunk: the wide kernels merged and brought level; base 65 is ×2.08 of base 64 (step 3W; 2026-11-19 03:15–04:48 UTC, engineer; `G2/BUILD-BRIEF-3W.md`, `G2/BUILD-NOTES.md` §1 and §11, `G2/build3w/`; trunk `dev/middle-out-join` c0ad3f4a → 4abfab5c (merge 23ce3cf6 of dev/mo-wide, f246d9fd accounts and guards on the wide path, 4abfab5c top hierarchy and prefilter on the wide path; on the fork); box 61286074, RTX 3080 at 240 W, destroyed 04:50 after 12.1 h)

- **State of the head** [M]: fmt and clippy clean (default and GPU features); production's 214 tests pass; the
  trunk's fault and parity tests and the wide exactness tests pass. No side branch was needed.
- **Exact** [M]: against brute force on whole bases 10–25 in 17 shapes (survivors, listed n = checked; the
  device's check finds 69 at base 10); against the CPU reference n for n with every count at b30, b40, b50, b64
  forced wide, and b65 slices 717171717, 532260419 (the range start's clipped top) and 1160290624 (the last
  slice); whole survivor sets with the prefilter off; lavapipe at 8 lanes through SPIR-V at b40 and b65.
- **Wide faults now loud, by test** (b65, b64 forced wide, lavapipe b40) [M]: through the accounts: dropped main
  kernel, dropped tops, dropped probe, dropped parent, a failed device allocation (8,192 MiB filled), a stop
  variable in the environment (ignored); through the sampled CPU check only, as designed: a wrong parent (a new
  switch) and an over-strict prefilter.
- **The number** [M, one session, warm fields, sampled check off, 240 W]: base 64 narrow 1.710 fs per admissible
  n; base 65 wide 3.561 fs: **×2.08 of base 64** (MO.3: ×2.04 on an uncapped card before the accounts);
  0.49 card-years for all of base 65 on this card.
- **Where the wide path stands against the trunk's narrow one:** the accounts cost it about +9 % (×2.26 before
  the speed port); the top hierarchy saves about 1 ms per slice and the prefilter about 1.8 ms of check, but the
  prefilter's digit-by-digit wide arithmetic adds about 2.6 ms to the expansion (3.71 of a 13.8 ms slice), so
  the port won back only 7.8 %. The sampled CPU check does not fit at b65 (a CPU slice takes 93 s against a
  56 s field): off by default there.
- **Not done:** the cheaper expansion on the wide path (little to gain with one root); the staged-prototype
  test (its slice went with the wide branch's box); bases 68–70 (b68 does not fit a 10 GB card).
- **Next for the wide path** [E]: the prefilter's arithmetic reusing each record's fixed high part or 32-bit
  limbs: about 2.9 fs at b65, roughly ×1.7 of b64; then the children's `% b` tests; a multithreaded CPU
  reference so the sampled check fits.

## SRA.3 Census: which production submissions ran the exposed path (2026-11-19 03:15–03:40 UTC, director, ivory, read-only API; `SRA/census/` (`probe.py`, `census.py`, `census.log`, `state.json`, `rows.jsonl`, `followup.py`, `analyze.py`, `msd_check.py` and their outputs))

- **Method:** every nice-only submission since 2026-08-28 (the day v3.4.0, the first release with CubeCL's stride
  kernel, was tagged): submission ids 245,600,000–297,600,000 in 520 primary-key ranges of 100k, two requests per
  range 0.25 s apart, 682 s in all, no retry or error. Request 1 counted version, backend and route of every
  nice-only row; request 2 stored the rows with an explicit non-join route or with the CubeCL CUDA backend and
  no route field, with their field's base and size.
- **984,248 nice-only submissions** [M]:

  | client | backend | route | submissions |
  |---|---|---|---|
  | 3.3.0 – 3.4.5 | none (CPU) | none | 142,904 |
  | 3.4.2 – 3.4.5 | cubecl (wgpu) | none (stride) | 360,041 |
  | 3.4.2 – 3.4.5 | cuda (hand-written) | none (stride) | 15,046 |
  | **3.4.3** | **cubecl-cuda** | **none (stride)** | **451** |
  | 3.4.5 (pre-release builds) | cubecl (wgpu) | join | 150,310 |
  | 3.4.6 | none (CPU) | none / join | 1,901 / 226 |
  | 3.4.6 | cubecl (wgpu) / cuda | join | 121,836 / 62,837 |
  | 3.4.7, 3.4.8 and their dev builds | cubecl (wgpu) | join | 105,354 |
  | 3.4.7, 3.4.8 | cubecl-cuda | join | 23,342 |

- **Since v3.4.6 no GPU submission took the stride route**: every GPU row from 3.4.6 on reads `route: join`
  (0 rows with any other route value in the whole scan).
- **The exposed combination (nice-only, CubeCL's stride kernel, CUDA runtime) occurs in exactly 451
  submissions**: v3.4.3, user `vast-pipeline-test`, 2026-09-03 14:30–14:54 (−04:00), base-54 fields of 1e13,
  339 on an RTX 4090 and 112 on an RTX 3060, none disqualified.
- **All 451 fields had already been searched on the CPU** [M]: each has exactly one other nice-only submission,
  from v3.2.15 (`vast-test`, 450 fields) or v3.2.14 (1 field). No field rests on the exposed runs alone.
- **No sign that any of the 451 dropped its launches** [M + exact arithmetic]: 30 of them returned in under 15 %
  of their card's median processing time; for every field I computed the share that survives the leading-digit
  test (binary splitting to 4,096 pieces, exact integers). The 30 fast runs are the fields with at most 7.7 %
  surviving (27 of them 0), and time rises with the share bin by bin (minimum time over median: 0.17, 0.30,
  0.47, 0.61, 0.69, 0.88, 1.00 for shares 0.1–0.2 … 0.7–0.8). A run that dropped its launches would be fast
  with a large share; there is none (smallest share among the 421 normal runs: 0.059).
- **Not examined** (different runtimes, mechanism not shown there): the 15,046 stride submissions on the
  hand-written CUDA backend (v3.4.2–v3.4.5) and the 360,041 on wgpu (v3.4.2–v3.4.5, almost all the RX 9070 XT).
- **Conclusion:** the defect PR #270 fixes has no known effect on production's results. It was reachable by
  default only from v3.4.7 on and only for stride-routed fields, and no such field was ever submitted.

## SRA.2 Review of the stride fix, its fixes, and PR #270 (2026-11-19 01:30–03:10 UTC, independent reviewer then the author; `SRA/REVIEW-BRIEF.md`, `SRA/REVIEW.md`, `SRA/raw/review/`, `SRA/RESULTS.md` "After review", `SRA/PR-BODY.md`; branch `pr/stride-ran-account` 0f3a4542 + changelog link 05f18331; https://github.com/wasabipesto/nice/pull/270; box 61303619, destroyed 03:10 after 8.2 h)

- **Verdict: merge with fixes; no defect found in the code.** The reviewer ran everything on its own clones:
  `just lint`, clippy with cubecl-cuda, the suite in CI's form (231) and `-p "*"` (278), the gpu unit tests
  (261), the Metal `cargo check`, CUDA stride and detailed device tests, lavapipe WGSL (41) and SPIR-V (32), the
  WGSL lint; and with the host check removed the new test fails on CUDA, WGSL and SPIR-V. Read and confirmed:
  every reader and writer of the 4-word count buffer, the single reader every consumer goes through, barrier
  legality on all three kernel paths, the detailed path's histogram check, the test switch only in test builds.
- **Must-fix (description):** (M1) the plane-scoped queue path, which Vulkan GPUs take by default with SPIR-V,
  has run with the new count on CUDA only; lavapipe cannot stand in (its plane path already mis-runs on main:
  72 of 30,449 survivors accepted as Ok, which the new count turns into "0 of 2 cubes"); the description now
  says so, names the two tests to run on a Vulkan card before merging and the consequence if it were wrong
  (stride fields would stop with an error, not be lost). (M2) Metal: only the PR's macOS CI job.
- **Should-fix, applied:** (S1) the regression test launched one cube per launch and could not tell per-cube
  from per-launch counting; it now launches two halves of 9 cubes, asserts 18, and fails for a kernel that
  counts once per launch ("finished 2 of 18"); (S2) "same launch counts per field" removed (they vary run to
  run in both builds; results identical). Description cut by a third.
- **PR #270 opened 03:08 UTC** by me, body from `SRA/PR-BODY.md` (checked for forbidden references), changelog
  line linked in a follow-up commit. Not yet verified: CI on the PR; the two tests on a real Vulkan card.

## SRA.1 The stride path proves its cubes ran: the three false-empty reproductions now end in an error (2026-11-18 23:25 – 2026-11-19 01:26 UTC, engineer; `SRA/BRIEF.md`, `SRA/RESULTS.md`, `SRA/PR-BODY.md`, `SRA/raw/`; branch `pr/stride-ran-account` 7cf0c40d, 3940f8a9 on upstream be9cc923, on the fork, no PR yet; box 61303619, RTX 3080 20 GB)

- **Change:** `common/src/cubecl_backend.rs` (+78/−5 outside tests, tests +84), `CHANGELOG.md` (one sentence).
  Kernel: a helper at the very end of `niceonly_kernel`, after all three of its paths, waits for the cube and
  unit 0 adds 1 to a fourth word of the field's count buffer (the join's `cube_done` rule). Host: the run sums
  the cubes it launches; `read_niceonly_hits` fails the field unless the kernel's count matches (mod 2^32)
  before the queue account and the hits are read: "the device did not run every launch: its kernels finished X
  of Y cubes". A test-only switch counts a launch without running it. No flag, no retry.
- **Detailed path** [read + tests]: no gap: every candidate adds 1 to one histogram bin and the host already
  requires the total to equal the range size; the browser runner has the same check.
- **On the card** [M]: the three cases that submitted `[]` on v3.4.8 (b64 1e13 forced stride with 400 and
  520 MiB left; b62 5e12 by production's own routing with 290 MiB left) now exit 1 with "finished 0 of 277,280 /
  282,373 / 200,319 cubes" and submit nothing. Healthy runs give v3.4.8's results and launch counts; about 5,900
  base-10 filler fields each found 69.
- **Timings** [M, three interleaved rounds of three fields, medians]: b62 2.05 → 2.14 s (inside the 0.44 s
  round-to-round spread); b64 forced stride 7.80 → 7.77 s; device wait per field unchanged.
- **Tests** [M]: `just lint` passes; whole suite passes; lavapipe with both compilers (41 WGSL, 32 SPIR-V
  tests); the new regression test passes on CUDA, WGSL and SPIR-V and fails on all three with the host check
  removed. One join test fails on a 5.26 GB allocation when run after the others in one process on this card,
  on main as well. Metal: compiles; never generated or run.
- **Review:** independent reviewer started 01:30 UTC (`SRA/REVIEW-BRIEF.md`, hard stop 03:15); the PR opens after
  its fixes.

## MO.4 Independent soundness audit of the trunk: 1,073 slices equal the CPU reference; every host account is satisfied by all zeros (2026-11-18 22:05 – 2026-11-19 01:20 UTC, auditor; `G2/BUILD-BRIEF-3S.md`, `G2/AUDIT-MO.md`, `G2/audit1/` (logs, sweep JSON); branch `dev/mo-audit` dbbbc043, c00c018e on 91ac0761, on the fork; trunk unchanged; box 61286074, RTX 3080, CUDA)

- **Parity sweep** [M]: 1,073 real base-64 slices (1,000 seeded across the base, 49 extremes from a tops scan of
  16,384 slices, 24 from the base's first and last fields): tops, prefiltered lists n for n (361.7M entries),
  whole survivor sets with the prefilter off (12.59G survivors) and every count equal to the CPU reference. The
  first and last fields also ran whole with every account passing; the group path equals single slices; slice 0
  genuinely has no survivors.
- **Class 1, a candidate or count lost silently** [M, reproduced]: (1.1) a failed device allocation on CUDA:
  tops 0 and survivors 0, or tops run but the main kernel does not (a 2.59 GB pool page refused) and children,
  survivors and checked are 0; `Ok`, all accounts pass, `nice()` gives `Ok([])`; (1.2) `MIDOUT_STOP` left in the
  environment: `search_field` returns `Ok` in 5 s with survivors 0; (1.3) by fault injection, each passing the
  accounts with lower counts: main kernel dropped, tops kernel dropped, one probe per job dropped (−0.21 % of
  survivors), 1 parent in 997 dropped, a prefilter that rejects 1 in 1,024 too many.
- **Why:** the accounts are conservation laws on the records → list → check plumbing; every counter starts at
  zero and all zeros satisfy every one of them. Nothing asks for positive evidence that a stage ran
  (`AUDIT-MO.md` §4.1 lists the evidence each stage should return).
- **Class 2, lost but loud** [M]: probes past 2·PMAX, popcount past MAXPOP, a lost record, a stale slab count,
  the slab and list caps, a dropped check.
- **Class 3, robustness:** the 16-bit pending parent index is unchecked (largest class seen 17,060: ×3.8
  margin); the top index rides in 20 bits, safe only by the tops cap; the child-list write has no per-batch
  bound; MAXPOP 17 has no margin but 17 is a proven maximum at base 64 only; the slice count compares a host
  counter with itself; reported nice numbers are not checked to lie in the field.
- **Class 4, test gaps:** 64 lanes has never run on the library path; SPIR-V has two slices on lavapipe; the
  base-64 oracle is the CPU reference, not brute force.
- **Clean:** the coordinate layer (a new test shows the slices of all fields at base 64 and padded base 65
  partition the slice keys; 200k n per base including both range ends land in the right field, slice and
  lead); neither known SPIR-V defect shape occurs in the kernels.
- **Conclusion:** correct kernels on a healthy card lose nothing in 1,073 slices, and a kernel that does not
  run is invisible. Step 3A (started 01:25 UTC, `G2/BUILD-BRIEF-3A.md`) adds execution accounts, conservation
  laws and a sampled CPU check, with the audit's fault switches as acceptance tests.

## SRA.0 Production's v3.4.8 client can submit an unsearched field as empty after a CUDA allocation failure, on the stride route only (2026-11-18 22:52–23:30 UTC, engineer; `G2/build2e/ALLOC-FAILURE.md`, `G2/build2e/raw/alloc/` (memory-hog program `hog.cu`, harness `arun.sh`, one directory per run); box 61303619, RTX 3080 20 GB; client 8c267de5 = tag v3.4.8, features `gpu,cubecl-cuda`, local stub only, production hosts blocked and proven)

- **Setup:** a CUDA program holds all but N MiB of the card before the client starts or a few seconds in.
- **Stride route, false empties** [M]: (1) a base-62 field of 5e12, which production routes to the stride path
  itself (below the join's 1e13 minimum), with 290 MiB left: two allocations fail, 50 launches do nothing, the
  client submits `nice_numbers: []` with no error (device wait 0.09 s against 0.64 s; I read the SUBMIT line and
  the 50 panics in `runs/nat_hog290_qn62/` myself); (2), (3) forced-stride base-64 1e13 fields with 400 and
  520 MiB left: 78 and 89 launches dropped, both submitted empty. At other memory points the host panics on an
  unwrapped error and submits nothing.
- **Join route, caught** [M]: with 800–7,800 MiB left the client warns that kernels finished [0,0,0,0] cubes,
  shrinks its layout and submits correct counts; with 330 or 450 MiB left it exits with an error and submits
  nothing; a failure after the buffers exist changes nothing (buffers are reused).
- **Mechanism in CubeCL 0.10.0** [read, file and line]: the allocation panics at
  `cubecl-cuda/src/compute/server.rs:124` (`reserve(size).unwrap()`); `cubecl-common/src/device/handle/
  channel.rs:466, 480` catches it, logs "Task failed" and drops the task, the caller keeping a handle to memory
  that does not exist; every later launch binding it panics at `cubecl-runtime/src/stream/event.rs:268` →
  `cubecl-cuda/src/compute/stream.rs:101` and never runs; on CUDA that is never recorded as a stream error, so
  `sync()` and production's fences return Ok. On wgpu a launch that cannot bind is recorded and the next sync
  fails with `ServerUnhealthy` (seen on lavapipe; production's client on wgpu under memory pressure not
  measured).
- **What catches it:** the join's `ensure_ran` (`cubecl_join.rs:4400` at v3.4.8) compares cubes finished with
  cubes launched. The stride path's `queue_complete` (`cubecl_backend.rs:3202`) passes at 0 − 0, `wait` (`:3301`)
  reads only the hit count.
- **Exposure:** the stride route serves nice-only fields under 1e13 and bases outside 40–64; today's base-62
  fields are 1e17 and take the join. Nothing in a submission marks a false run. **Whether any past submission
  was produced this way is not known**; the condition needs the card's memory nearly exhausted at allocation.
- **Also seen:** with 150–230 MiB left the CUDA context cannot be created and the client switches without an
  error to wgpu on llvmpipe (CPU): results correct, speed useless (a b64 1e16 field unfinished after 240 s).
- **Next:** a fix branch `pr/stride-ran-account` (SRA.1, started 23:25 UTC): the stride path proves its cubes
  ran, as the join does; the detailed path checked for the same gap. A census of which past submissions took
  the stride route on CUDA goes to the next cycle.

## MO.3 Masks wider than 64 bits: base 65 exact on a GPU at 3.48 fs per admissible n; base 68 exact on two slices at 2.13 fs (2026-11-18 19:00–22:50 UTC, engineer; `G2/BUILD-BRIEF-2E.md`, `G2/BUILD-NOTES-WIDE.md`, `G2/build2e/raw/`, `G2/build2e/box/`; branch `dev/mo-wide` a8a76315 (4 commits on 7ba982c7, on the fork); box 61303619, RTX 3080 20 GB at a 320 W limit, one session)

- **Design:** a second file `common/src/midout/gpu_wide.rs` (two-word masks, digits by division, 7-bit digit
  fields, more slice rows, the padded coordinate, jobs split into up to 12 parts of 576 probes, its own full
  check: production's check holds digits in one 64-bit mask and refuses bases above 64). `gpu.rs` untouched, so
  base 64 pays nothing and tonight's trunk merges without conflict. (b, f0, k) are compile-time values, so the
  wide code also runs at small bases and at base 64 against the references there.
- **Exact at base 65** [M], on CUDA at 32 lanes and on lavapipe at 8 (SPIR-V): the device equals the u128 CPU
  reference on 5 real slices including both range ends and the slice where the range start clips a top (survivor
  sets n for n, every count, the check's distinct-digit count for every survivor); equals the staged prototype
  slice 717171717 unit by unit; every slice of 17 whole small bases (10–25) equals brute force and the device's
  own check finds 69 at base 10. Base 64 through the wide path equals day one's counts; 15 whole b64 field runs
  give the narrow path's survivors. Production's 214 tests pass; fmt and clippy clean.
- **Numbers** [M, whole fields, end to end, one session, 303–320 W]:

  | run | fs per admissible n | card-years on one RTX 3080 |
  |---|---|---|
  | base 64, narrow path | 1.709 | 0.26 |
  | base 64, wide path forced | 1.772 (+3.7 %) | |
  | base 65 (5 warm fields) | **3.484** (3.473–3.490) | **0.48** (study: 0.34–0.58) |
  | base 68 (one warm field) | 2.129 (2.187 cold) | 5.6 (study: 3.5–5.4) |

  Base 65 costs ×2.04 base 64's per admissible n (the study predicted ×2.5); its kept fraction is 0.615, the
  study's number exactly. Where base 65's time goes: tops 0.69 fs, main kernel 1.70, check with no prefilter
  0.54, expansion 0.30, parents 0.27. This branch predates tonight's trunk work (prefilter, top hierarchy).
- **Base 68:** exact on two slices of about 143M survivors each, including the range-start slice. Will not
  launch on Vulkan yet (the tops grid has 348k cubes in x, over the usual 65,535 limit: needs a 2D grid). Bases
  69 and 70 have not run; base 70's (4, 11) shape needs a 64-bit slice value.
- **Defects found and fixed on the way** [M]: (1) tops clipped by the range ends paired with every child, so n
  just outside the range came out as survivors (base 20: 58,862 below the start 58,945), caught by brute force;
  (2) a top with no certified digit read one entry past the common-mask table and lost survivors when a launch
  held enough jobs (base 20 slice 6 lost 10 of 37): cannot happen at base 64 or above, where tops always
  certify digits; the narrow kernel would write 64 into a 6-bit field there (matters only if it is ever run at
  small bases).
- **A soundness finding beyond this branch** [M, `build2e/raw/m2_oom_failed/`]: with another process holding
  13.8 GB of the card, CubeCL's CUDA server failed an allocation and **every later launch silently did nothing**;
  the narrow and wide paths then reported whole b64 fields as "survivors 0 = checked 0" and passed their
  accounts. The wide path now counts job instances that ran and requires the number queued. The trunk's narrow
  path lacks that account. **Whether production's client can report a false empty field this way was not
  checked: under test since 22:55 UTC (`G2/build2e/ALLOC-FAILURE.md` when done).**
- **Conclusion:** the join runs exactly above base 64 on a GPU, at a cost close to the CPU study's prediction.
  Merging with the trunk needs tonight's `gpu.rs` changes ported by hand to the wide kernels, and a prefilter
  with a second mask word.

## MO.2 The cost around the kernel (pieces B, A, C): ×4.02 against main on the RTX 3080; the ×4.4 target missed (2026-11-18 19:05–22:15 UTC, engineer; `G2/BUILD-BRIEF-2A.md`, `G2/BUILD-NOTES.md` §1, §6, §9, `G2/build2a/`; trunk `dev/middle-out-join` 7ba982c7 → 91ac0761 (7 commits, on the fork); box 61286074, RTX 3080 at a 240 W cap, same box session as its main run)

- **The number** [M]: the same ten base-64 fields as MO.1: **1.647 fs** per admissible n (21:31–21:36 UTC)
  against main 6.615 fs (21:42–21:57; identical to 0.1 s in all three of the day's runs on this box): **×4.02**
  (MO.1: 1.752 fs, ×3.78).
- **Per slice, field 77777, before → after in one session** [M] (at 03091f72): tops 0.47 → 0.36 ms; expansion
  0.96 → 1.11 (it now contains the prefilter); check 0.58 → 0.12; around the kernel 2.00 → 1.59; whole slice
  8.05 → 7.72 ms. Parents 0.65–0.67 and main kernel 5.40–5.46 ms unchanged.
- **What each piece gave** [M]: B (records name their top and their position in the child list: no probe walk)
  −0.07 ms; A (production's middle-digit prefilter inside the expansion, CPU mirror, `checked` now production's
  meaning; 2.87 % of survivors pass) −0.05 ms net, then −0.11 with 32-bit limbs; C (coarser level certified once
  per 64 slices, slice tops only under the 19 % of parents that are valid) −0.13; two records per lane −0.05.
  A first form of B (entries written by the main kernel) slowed the kernel by 1.2 ms and is superseded in the
  tree (it stays in history).
- **Dropped as neutral or worse** (ten variants, list in `BUILD-NOTES.md` §9).
- **Exact** [M]: CPU reference = brute force on whole bases 10–25 including `checked`; device = CPU on 5 slices
  on CUDA at every commit from C on (tops, prefiltered lists n for n, all counts) and on 2 whole slices on
  lavapipe at 8 lanes; production's check rebuilds the lists; all ten fields' survivor counts equal MO.1's;
  production's 214 tests pass; fmt and clippy clean.
- **Where the rest is:** the main kernel is 71 % of a slice (5.4 of 7.7 ms); the expansion 1.1 ms, apparently
  bound by load latency (a timing-only probe: reading the records 0.32 ms, with top and child loads 0.94, full
  1.17); parents 0.66 ms. The engineer's estimate: the expansion near its floor is worth ≈ ×4.3; ×4.4 needs the
  main kernel or the preparation as well.
- **Conclusion:** end to end the join is ×4.0 on NVIDIA at base 64 today, with exact device-independent
  counters and production's prefilter and check. The RX 9070 XT has not run the library path.

## MO.1 The middle-out join in the client library, day one: exact end to end at base 64; ×3.78 against main on an RTX 3080 (2026-11-18 16:43–18:51 UTC, lead engineer; `G2/BUILD-BRIEF-1.md`, `G2/BUILD-NOTES.md`, `G2/build1/box/`, `G2/build1/raw/`; branch `dev/middle-out-join` 7ba982c7 (7 commits on upstream be9cc923), on ivory and on the fork, no PR; box 61286074, RTX 3080 at a 240 W cap, i9-9900 with a 5.12-CPU quota)

- **What runs** [M]: `midout::gpu::search_field` on whole base-64 fields `(64, 2^75 + t·2^57, 2^57)` (digits 6–8
  fixed, 4,096 slices): tops, parents, the port's main kernel (form D), record expansion and production's
  `check_kernel`, all on the card; slices queued without waiting, one synchronisation and a full account check
  per 16 slices. Additive: `common/src/midout/` (4,300 lines), one example, one line of `lib.rs`; no route
  reaches it; production's 214 tests pass; fmt and clippy clean.
- **Exact** [M]: the CPU reference equals brute force on whole bases 10–25 (every b mod 5 class, odd bases, two
  shapes, 69 at base 10) and the staged prototype on two real b64 slices; the device equals the CPU reference on
  5 b64 slices on CUDA (tops, survivor sets n for n, every count); production's check in probe mode rebuilds
  exactly the join's survivors; two whole slices exact on lavapipe at 8 lanes through SPIR-V.
- **The number** [M, one session, both runs at the 239 W cap]: production main be9cc923, the ten b64 1e17
  fields: 840.0 s, **6.615 fs** per admissible n; middle-out 7ba982c7, ten whole fields at 0.05–0.95 of the base:
  320.6 s, **1.752 fs**. **×3.78.**
- **Per slice** [M, cumulative stops on one field]: tops 0.46 ms, parents 0.66, main kernel with child-list
  stores 5.44, expansion 0.92, check 0.57: 8.05 ms. Kernel + preparation (6.1 ms) equals the example's own
  measurement: the move into the library cost nothing.
- **What the earlier ratios got wrong (mine, G2.7–G2.11 and the reports built on them):** "tops and survivor
  checks 0.085–0.115 fs" was an assumption carried from main-type kernels and left out the step that turns the
  kernel's 10.9M records per slice into checkable n on the card. Measured: tops 0.10 + expansion 0.22 +
  unprefiltered check 0.13 = **0.45 fs**. The ×4.6 (3080) and ×4.7–5.5 (9070 XT) were kernel-plus-assumption
  numbers; the first end-to-end number is ×3.78 on the 3080, and ≈ ×4.3 is the engineer's projection for the
  9070 XT [E], not a measurement.
- **Also found:** the port's kernel was not exact on every slice: slice 318575442 has a job with 587 probes
  against the 576-probe table (1 slice in 1,024 sampled); the port counted an error and dropped the excess (no
  silent loss: the error counter fired). Fixed by a second job instance. The largest top seen has 17 digits =
  the limit; an 18-digit top stops the field with an error.
- **Other corrections to the design documents:** host-side tops cannot keep up on rented boxes (CPU quota):
  everything per slice must be on the device; the port's record format cannot be expanded on the device without
  a search (the library records job + chunk position and writes child lists in phase 1); a field that fixes only
  central digits is a multiple of H·b^6 (1.011e18 at b65), not of whole slices.
- **The interface** (`BUILD-NOTES.md` §2): a field is a range of a per-base coordinate; it permits any shape with
  f0 ≤ 6 and k ≥ 10, any key, kernel, mask width or prefilter, and work shared within a field; it forbids joins
  that need digits 6–8 to vary within one unit, anything that needs a field to be an interval of n, fields under
  2^57, and changing base 64's coordinate once fields exist. Fixing digits 6–8 or only 7–8 is the open choice.
- **Not yet:** lavapipe at 16 lanes (its 512-bit JIT crashes in the device-top and preparation kernels), the
  RX 9070 XT, masks above 64 bits on the device, a client route, a prefilter before the check.
- **Next** (`BUILD-NOTES.md` §7, ten pieces): B expansion, A prefilter, C top hierarchy (together ≈ −1.4 of
  8.05 ms per slice), E wide masks, F local coordinator and client route, D kernel items and the AMD window.

## G2.11 Pipelined over 16 distinct super-units with per-unit upload: ×5.14; the 7 % against the same-unit number is the upload in the compute queue (2026-11-18 14:37–14:58 UTC, engineer then director, demoux under the user's lease; `G2/WINDOW-RESULTS.md` "Distinct super-units", `G2/port/raw/window_1118d/` (logs, `per_unit_checks.txt`, the 16 units' meta files, scripts), `G2/port/raw/window_1118e/` (my run); head 1313018a (commits 51a386f8 `--multi LIST`, 1313018a `--no-upload`), bundle current, ivory's worktree fast-forwarded)

- **Units:** the two staged base-64 super-units plus 14 new π′, one per leading-digit band, staged on demoux by a
  new `g2proto dumptops` (2.5 s per unit; byte-identical tops for the two staged units). 238,347–239,698 tops,
  1,040,227–1,044,431 parents, 11,742,386–11,806,353 survivors per unit. Reference counts for the 14 new units
  are the binary's own CPU reference (`cpu_job`), not prototype survivor sets.
- **Protocol:** per unit the host uploads its input (1.94 MB, new buffers: CubeCL 0.10 cannot write into an
  existing one), queues its preparation and the full kernel with records; one synchronisation per 16 units;
  360 cycles (5,760 super-units) after a 5 s warm-up; per-unit counters checked at the end.
- **Exact** [M]: 9 runs × 16 units (and my run): preparation equal to the host's and counts equal to the CPU
  reference for every unit; cumulative counts equal (1 + 360) × the reference; error counters 0.
- **Timing, variant D** [M] (main base 4.707 fs + 0.085 fs; main field 6 in the same stretch 100.44 s):

  | run | ms per super-unit | fs per admissible n | ratio | clock, power |
  |---|---|---|---|---|
  | 16 distinct, upload per unit (3 runs; mine) | 3.705–3.738; 3.692 | 0.8303 median; 0.8263 | **×5.14**; ×5.17 | 2,899–2,916 MHz, 303 W, 49–50 samples ≥ 270 W |
  | one unit × 16, upload per unit | 3.699 / 3.704 | 0.8285 | ×5.15 | 2,901 MHz, 303 W |
  | 16 distinct, inputs resident (no upload) | 3.453 / 3.463 | 0.7739 | ×5.48 | 2,847–2,858 MHz, 304 W |
  | one unit × 16, no upload | 3.463 | 0.7752 | ×5.47 | 2,849 MHz, 304 W |
  | same-unit pipe as G2.10 | 3.447 / 3.449 | 0.7717 | ×5.49 | 2,843–2,845 MHz, 304 W |
  | 16 distinct, upload, variant A | 3.863 | 0.8647 | ×4.96 | 2,924 MHz, 303 W |

- **The whole 7 % is the upload, none of it cache warmth:** distinct units cost the same as one unit repeated;
  the 2 MB copy goes through the same queue ahead of the unit's kernels and costs about 0.27 ms on the card
  (about 7 GB/s; it does not overlap compute). The host spends 0.48–0.73 ms per unit on it and keeps up.
- **My reading:** a client that uploads each unit's tops from the host through the compute queue sees ×5.14. One
  that keeps the tops on the card sees ×5.48, and today's main already builds its tops on the card (the FD top
  kernel), which is how the 0.085 fs term is priced. So ×5.1 is the floor for the obvious client and ×5.5 the
  design's number; neither is a client measurement.
- **Lease:** 13:02–14:59 UTC, 2 h of the 4 granted. Workspace and watchdog removed, nothing left running, the
  production client untouched and still stopped; one ntfy sent at 14:59.

## G2.10 The port on the RX 9070 XT after the preparation fix: ×4.7 by the pre-registered protocol, ×5.5 pipelined (2026-11-18 13:36–14:37 UTC, engineer then director, demoux under the user's lease; `G2/DEMOUX-BRIEF.md`, `G2/WINDOW-RESULTS.md`, `G2/port/raw/window_1118b/` (engineer's stretch in `m/`), `G2/port/raw/window_1118c/` (my cross-check); branch `g2-cubecl-local` 4170a781 → ef54ed59, two commits made on demoux, bundle `G2/port/g2-cubecl-demoux.bundle`, ivory's worktree fast-forwarded; timed binary md5 8801a739; main = the window's binary)

- **What the 1.84 ms preparation was** [M, device timestamps per launch]: device work, not launch latency and not
  a host round trip. 62 % was the per-bucket rank sort (n² compares in one cube of 64 per bucket, 178M compares;
  34 of 16,128 buckets hold ≥ 512 parents): 1,146 of a 1,658 µs chain. Root pass 342, scatter 75, scan 46, top
  digits 18 µs.
- **What a launch costs on CubeCL / wgpu / RADV** [M]: synchronised 0.112–0.125 ms of wall clock; queued 7–9 µs
  of host time and about 1 µs on the device. CubeCL's device-timestamp span over many submissions is unusable on
  this stack (read 0.016 ms for 3.4 ms of wall clock): pipelines are timed by wall clock.
- **The fix** (default now): `--rsort 2` (a cube of 256 per bucket: rank sort from shared memory for ≤ 256
  parents, bitonic above; sort 1,146 → 301 µs), `--scan 1` (1,008 threads), `--prep3 1` (counters zeroed on the
  card, no host upload per preparation). **Preparation 0.416–0.427 ms at the operating point** (queued), inside
  the model's 0.15–0.45 ms; 0.93 ms in the synced protocol (cold card, one sync per rep).
- **Ratios** [M] (main base mean 4.707 fs from G2.7's ten fields; + 0.085 fs for tops and survivor checks):

  | protocol | variant | G2 fs per admissible n | ratio | clock, power |
  |---|---|---|---|---|
  | pre-registered (prep + full, synced per launch, 400 reps) | D | 0.9105 median of 4 (min 0.9082); mine 0.9065, 0.9090 | **×4.73** (mine ×4.74) | 2,773–2,854 MHz, 278–303 W, 7–8 busy samples (still bursts) |
  | | A | 0.9548 | ×4.53 | 2,481–2,855 MHz |
  | same with 5 s warm-up, 2,000 reps | D | 0.8866 | ×4.84 | 2,845 MHz, 303 W, 58 samples |
  | **pipelined** (3,000 super-units' prep + full kernel with records queued, one sync, buffers reused, counts checked) | D | 0.7692 median of 4 (min 0.7675); mine 0.7682, 0.7712, and 0.7709 on the second super-unit | **×5.51** | 2,846–2,852 MHz, 303–304 W, 58–60 samples ≥ 270 W |
  | | A | 0.8054 | ×5.28 | 2,866–2,872 MHz, 303 W |

- **Main's bracket** [M]: field 2 92.29 / 92.45 s (window 90.83), field 6 100.31 / 102.17 s and mine 101.44
  (window 100.41), counts identical, 3.11–3.15 GHz at 304 W: +1.2 % slower in the afternoon; with the base scaled
  to match, D is ×4.78 and ×5.57.
- **Exact** [M]: A and D on both super-units at 64 lanes after the changes (engineer); D on both again in my
  run; lavapipe on demoux at 8 lanes; every pipelined run's counts equal K times the CPU reference. Widths 16
  and 32 not re-run after the preparation change (the main kernel is unchanged).
- **The operating point under G2 is 2.85 GHz at the 304 W cap** (main reaches 3.13 GHz at the same power): the
  plan's "≥ 97 % of 3,150 MHz" cannot be met by this kernel; met on power instead. **The kernel's time does
  follow the clock**: one run stuck at 1,560 MHz and 82 W after a phase of short synced launches and took 7.04 ms
  for the full kernel instead of 3.1. G2.7's "times barely move with the clock" was too few samples per burst.
- **Components at the operating point, D, queued** [M]: prep 0.416, probes off 0.930, full without records
  2.723, full 3.033 ms per super-unit. Records cost 0.31 ms (175 MB of writes per super-unit; an 8-byte record
  would save about 0.15 ms, not built).
- **Caveats of the pipelined number:** the same super-unit 3,000 times (inputs may be cache-warm), no host upload
  of per-unit tops (≈ 1.9 MB, ≈ 0.1 ms, overlappable), records stay on the card. A distinct-unit run is in
  progress (G2.11).
- **Process notes:** the engineer's two commits carry a different co-author trailer than briefed and one lost its
  body to a quoting error (not amended; local branch only). A `--pipe 2000` run aborted on a u32 counter overflow,
  was fixed and the stretch re-run (`m_aborted/` kept).
- **Conclusion: on the card that does 86 % of the search the redesign clears its ×4.0 stop line by both
  protocols: ×4.7 as pre-registered, ×5.5 as a client would run it.**

## G2.9 The tuned port on an RTX 3080: exact at 32 lanes; ×1.11 of hand CUDA; ×4.61 against same-session main (2026-11-18 13:06–13:57 UTC, engineer; `G2/BOX3-BRIEF.md`, `G2/BENCH.md` "Tuned port on CUDA (2026-11-18, Vast 61250912, 240 W)", `G2/port/raw/cuda_box3/`; box 61250912, RTX 3080 capped at 240 W by its host, 1.04 h, ≈ $0.13; a first box, 61250182, was capped at 150 W and destroyed after 5 minutes)

- **Exact at W = 32 on hardware** [M]: head 4170a781, CUDA runtime, GPU prep on, `--tdig 0` and `--tdig 1` on both
  super-units whole, `--prep2 0` once: 5 runs, ALL CHECKS PASSED (sets, counts, records, order, class segments,
  top digits, 0 kernel errors).
- **One session, six rotated rounds, 200-launch medians** [M] (ms; end to end in fs per admissible n):

  | | prep | probes off | full | end to end, median of 6 | against main (6.619 fs; + 0.115 for tops and checks) |
  |---|---|---|---|---|---|
  | hand CUDA v10 | 0.445 | 0.671 | 4.886 | 1.1938 | ×5.06 |
  | pre-tuning port (9ff100e6) | 0.711 | 1.881 | 6.532 | 1.6210 | ×3.81 |
  | tuned A (`--tdig 0`) | 0.647 | 1.721 | 5.322 | 1.3359 | ×4.56 |
  | tuned D (`--tdig 1`) | 0.647 | 1.695 | 5.261 | 1.3217 | **×4.61** |

- **Main, same box and session** [M]: production client at 7e0113fc against the local stub, the ten b64 fields
  twice: 6.629 and 6.609 fs. Production hosts blocked and proven before each run.
- **The tuning is worth ×1.21–1.23 on CUDA; the port is now ×1.11–1.12 of v10** (was ×1.34–1.36). Stable across
  processes (no bimodality). The 240 W cap costs 7–8 % against yesterday's 300 W box on v10 and P alike.
- **G2.6's offline predictions:** end to end 1.25–1.45 fs held (1.32–1.34); ×1.1–1.3 of v10 held; `--tdig 1` no
  longer slower held (the atomic-load mechanism); full kernel 5.0–5.6 ms held; **the preparation missed**
  (0.647 ms against 0.45–0.6 predicted).
- **Remaining gap to v10:** full kernel +0.38 ms, preparation +0.20 ms.
- **Build trap** [M]: a second worktree built into the same target directory returned the first worktree's
  binary byte for byte (cargo "finished" in 0.15 s); caught by md5 before any timing. Each commit needs its own
  target directory (demoux's build of the pre-tuning binary used one, and its md5 differs).
- **Conclusion:** the portable kernel is ×4.6 against main on NVIDIA at base 64, measured, where the
  hand-written one is ×5.1.

## G2.8 G2 above base 64: the counts carry to bases 65–70; the price rests on guesses on both sides (2026-11-18 12:58–13:37 UTC, investigator, ivory CPU only; `G2/BASES-BRIEF.md`, `G2/bases/RESULTS.md`, `NOTES.md`, `proto/` (the prototype with u128 masks and 384-bit integers), `price.py`, `today_wide.py`, `indep.py`, `raw/`)

- **Question (the user's, 2026-11-18):** is G2 only useful at base 64, or at the bases after it too?
- **The widened prototype is exact** [M]: reproduces every recorded b62 / b64 count including the benchmark
  super-unit (parents 1,042,046, children 33,705,647, chunks 528,635, flat 250,486,772, kept 123,163,397,
  survivors 11,768,560); 21 whole small bases b10–b29 (every b mod 5 class, odd bases 13, 17, 25, 29) equal
  brute force through the super-unit pipeline; above 64, 8 real units (two per base) equal an independent
  Python enumeration, with masks reaching bit 64 (b65) and bit 69 (b70).
- **Counts on 6 random real super-units per base** (4 at b64), sampling error ≤ 0.2 % [M]. Shape (4, 10) stays
  right at 65, 68, 69; base 70 moves to (4, 11).
- **Priced with v10's measured unit costs at b64 and guessed width factors** (64-pair word ×1.0–1.35 above 64)
  [D/G], per admissible n on one RTX 3080, low–central–high:

  | base | admissible n vs b64 [M] | G2 fs | today's join widened, fs [D from October's CPU `exp/join-wide`] | ratio worst–central–best | card-years G2 | card-years widened today |
  |---|---|---|---|---|---|---|
  | 64 | ×1.00 | 1.23–1.24–1.34 | 6.35 [M] | ×4.7–5.1–5.2 | 0.19 | 0.97 |
  | 65 | ×0.905 | 2.5–3.1–4.2 | 19.7–22.9–37.9 | ×4.7–7.4–15 | 0.34–0.43–0.58 | 2.7–3.1–5.2 |
  | 68 | ×17.2 | 1.3–1.6–2.1 | 12.2–14.2–23.5 | ×5.9–8.8–18 | 3.5–4.2–5.4 | 32–37–62 |
  | 69 | ×42.0 | 1.1–1.3–1.7 | 9.0–10.5–17.3 | ×5.2–7.8–16 | 7.0–8.5–11 | 57–67–110 |
  | 70 | ×620.7 | 0.79–1.00–1.30 (shape (4, 11)) | 6.7–8.8–16.1 | ×5.1–8.7–20 | 74–94–123 | 630–830–1,520 |

- **Why the ratio rises above 64** [D]: today's join pays per n, and a base with few roots has few admissible n
  per n (b65 has one root of 64 classes); G2 spreads its bottoms and preparation over a leading range b times
  wider at 14 digits. Base 65's single root makes tops ×7.6 dearer per admissible n (0.6 fs, 19 % of its G2
  cost). The common-mask skip weakens above 64 (kept 0.53–0.62 against 0.49; structural).
- **Not counted:** at b68 / b69 a (class, unit) block has 3.5k–6.3k probes against v10's 576-probe shared table,
  so probe tiling is required (four-Russians tables would pay there).
- **Work unit above 64** [D]: same super-unit; the coordinate is padded (≤ 0.0002 % of the range, no more bits
  than n); fields must be integer multiples of H·b^5 (239,394,642,621,875 at b65), not powers of 2 or 10.
- **What production runs above 64 today is the stride path**, ×209–435 slower than a widened join on the CPU
  (October): against it G2 is ×1,000 or more.
- **Conclusion:** the design is not base-64-specific; the exact counts say its cost per admissible n stays
  within ×0.8–2.5 of base 64's through base 70, and no band against today's design widened falls below ×4.7.
  Nothing above 64 has run on a GPU. One run settles G2's side: v10 widened on one real b65 super-unit on a
  3080 (≤ 3.1 fs confirms the central figure; above 4.2 fs puts b65 under ×5).
- **Rule notes:** ivory's disk fell to 0.8–1.2 GB free at 13:13 UTC (another session's 5.4 GB debug build in
  `.worktrees/gpu-probe-msg`); the investigator deleted its own dumps and once rebuilt its 1 MB prototype below
  the 5 GB rule. The b65 super-unit was not staged for lack of disk (command in `bases/RESULTS.md` §6). I freed
  3.5 GB of my own afterwards (a rebuildable target directory; BX's raw samples archived to braize, checksum
  verified, list in `BX/a3-adversary/DATA-ARCHIVED.txt`).

## G2.7 The tuned port on the RX 9070 XT, first run: exact at 64 lanes; ×3.92 by the protocol, off the operating point, preparation 1.84 ms (2026-11-18 13:05–13:33 UTC, director, demoux under the user's 4-hour lease; `G2/WINDOW-PLAN.md`, `G2/port/raw/window_1118/` (go.out, 96 logs and samples); builds on demoux: g2 = 4170a781, g2_pre = 9ff100e6, main = nice_common's test binary at 7e0113fc with `gpu,cubecl-spirv`; Mesa 26.1.6 RADV)

- **Exact** [M]: variants A (both super-units), B and D (first super-unit) print ALL CHECKS PASSED (survivor
  sets, counts, GPU preparation's records and order, plane and slab errors 0): the first hardware run of the
  64-lane path. Counts equal in all 34 timing runs.
- **Main** [M]: ten base-64 1e17 fields 597.8 s (77.58, 90.83, 0.02, 97.88, 0.03, 100.41, 107.68, 0.02, 15.05,
  108.25), 4.707 fs per admissible n, at 3,107–3,142 MHz and 304 W.
- **G2 by the pre-registered formula** [M] (end to end = GPU preparation + full kernel, + 0.085 fs for tops and
  survivor checks):

  | variant | prep ms | full ms | end to end fs (median, min) | ratio |
  |---|---|---|---|---|
  | A (tuned, `--tdig 0`) | 1.83–1.92 | 3.32 | 1.156, 1.154 | ×3.79 |
  | D (tuned, `--tdig 1`) | 1.84–1.91 | 3.13–3.15 | 1.114, 1.111 | **×3.92** |
  | C (one entry per step) | 1.83–1.92 | 3.32 | 1.153 | ×3.80 |
  | B (ballot transpose) | 1.84–1.92 | 4.97 | 1.524 | ×2.93 |
  | P (pre-tuning build) | 2.37 | 4.56 | 1.550 | ×2.88 |

- **The tuning was worth ×1.36 on the card** (P against D), about what the ACO counts said for the kernel
  (4.56 → 3.13 ms); D beats A as predicted.
- **Every G2 timing run is off the operating point** [M]: 6–10 samples at ≥ 80 % busy, clock medians
  1,958–2,878 MHz against 3,150, power 148–303 W: the runs are 2–4 s bursts. **The times barely move with the
  sampled clock** (prep 1.83–1.92 ms and full 3.32 ms at 1,958 and at 2,864 MHz alike).
- **The miss against the model is the preparation**: 1.84 ms for five launches where the model said 0.15–0.45
  and a 3080 measured 0.70 before today's changes; the kernel (2.76–3.32 ms) is near the model's central
  2.9 ms. With the preparation at 0.4 ms, D would read about ×5.3 [D].
- **Reading:** below ×4.0 by the letter of the proposal's rule, on runs the plan itself says to read by their
  clock. Not a verdict yet: an engineer uses the rest of the lease on the launch cost, the preparation and a
  pipelined protocol (`G2/DEMOUX-BRIEF.md`).

## G2.6 The port tuned offline for RDNA4 and against the CUDA gap: kernel issue cost −30 % by ACO, 12 waves; nothing timed (2026-11-18 08:15–10:52 UTC, engineer, ivory only; `G2/TUNE-BRIEF.md`, `G2/TUNE-RESULTS.md`, `G2/PORT-NOTES.md`, `G2/WINDOW-PLAN.md`, `G2/port/raw/tune/` (ACO and SASS counts, exactness logs, scripts, `dircheck/` = my runs); branch `g2-cubecl-local` 9ff100e6 → 4170a781, eleven commits, never pushed; bundle current)

- **Measured, ACO for GFX1201 (Mesa 26.0.8, drm-shim), per wave-iteration** [M]: 3b step 217 → 169 VALU (−22 %),
  3a 222 → 52, phase 1 74 → 58 vcyc, transpose ≈ 131 → 40 vcyc per task, whole kernel 1,746 → 1,228 vcyc;
  shared memory 25,600 → 21,504 B and VGPRs 192 → 120, so **12 waves per SIMD instead of 8**; GPU prep one root
  pass at 229 vcyc per root instead of two at 311 + 338.
- **The changes** (one commit each): slice rows at stride 65 (address 3 VALU per digit, was 4); u16 pending slots
  with the probe list in the same words; branch-free 3b with byte offsets in the list; 3a from per-digit common
  masks; uniform plane index and 24-bit multiplies; parent records, probe words and survivor records as 16-byte
  vectors; prep in one pass; the shuffle transpose on 32-bit halves; the prep's distinctness test as a popcount.
- **Exact on lavapipe 26.0.8** [M]: every commit, both staged super-units whole, SPIR-V, W = 8 with GPU prep and
  W = 16 with host prep, fill 512 and 1024 (16-chunk rounds ran on lavapipe for the first time), survivor sets
  equal to the prototype's, counts equal to the CPU reference, 0 kernel errors. **My own runs of the final head**
  with `--tdig 1` (the variant the window now times in every round, last proven at commit 7 of 11): W = 8 GPU
  prep and W = 16 host prep on both super-units, all sets EQUAL, 11,768,560 and 11,769,950 survivors, 0 errors.
- **Not run anywhere: the tuned build's W = 32 and W = 64 paths.** The pre-tuning build ran W = 32 exactly on a
  3080; the tuned transpose is checked at W = 32 / 64 only in a CPU simulation of its definition.
- **Predicted, not timed** [P]: the issue-bound model for the card gives a kernel bound of 3.19 → 2.15 ms and a
  ratio of **×6.4 central (×4.8–8.1 over the efficiency and prep bands, ×4.4–8.7 with main's ±8 %)**; the same
  model gave ×4.5 (×3.4–5.6) before. The model sees instruction issue only and has never been checked against
  the card. On the RTX 3080: ≈ 1.25–1.45 fs against v10's 1.12 (×1.1–1.3, was ×1.34), ×4.4–5.1 against main.
- **Why the port was ×1.34 slower than hand CUDA** [M, SASS by NVRTC + ptxas for sm_86, offline]:
  1. yesterday's "bottom side 1.75 against 0.63 ms" was not like for like: nvcc removed v10's transpose and probe
     setup from its probes-off kernel as dead code (5,184 B of shared memory against 32,200 B). The honest
     comparison is the full kernel, 6.0 against 4.54 ms;
  2. **CubeCL compiles every shared atomic load to `atomicAdd(p, 0)`** (cubecl-cpp `compile_atomic_load`); 3a did
     32 of them per probe on one address, and nvcc aggregates them per warp or issues them per lane depending on
     unrelated code: aggregated at `--tdig 0`, per lane at `--tdig 1`. That is the mechanism of G2.5's unexplained
     +2.8 ms (mechanism found in the SASS of both builds; not re-timed). The tuned 3a has no atomics;
  3. three or four scalar accesses where v10 has one 128-bit access (parents, probe words, records): now vectors.
- **Dropped with reasons** (`TUNE-RESULTS.md`): four list entries per step (neutral), a uniform skip of the second
  entry, 8-chunk rounds, `v_perm` addresses, 32-bit child masks.
- **Window plan now:** build 4170a781; variant D (`--tdig 1`) in every round with its own exactness run; optional
  variant P (the pre-tuning binary) for one round to measure the tuning itself.
- **Conclusion:** the build that would be timed on the card issues about 30 % fewer instruction-cycles per unit
  and fits 12 waves; whether that becomes time is unknown until the card or a rented 3080 runs it. A 3080 run
  (W = 32 exactness and a re-time, about $0.20) is the first thing to do when credit allows.

## CX.0 Construction instead of search: where a second nice number is expected, and why it cannot be built (2026-11-18, director, no hardware; `CX/NOTES.md`, `CX/ecount.py`, `CX/ecount.txt`)

- **Computed** [uniform heuristic, range count × b!/b^b over bases with a range and a root class]: bases 11–60
  (all searched, none found) carried 0.033 expected nice numbers; b62 2.2e-4, b64 1.2e-4, b65 3.3e-4. The per-base
  expectation is lowest near base 55 and then grows without bound: the running total passes 1 between bases 125
  and 128; base 140 alone expects 4.7, base 200 about 4.5 million among 1e92 candidates. Density stays e^(−b).
- **Argued, not run** (`CX/NOTES.md`): (1) generic n has no locality (any digit change rewrites 3L + 2 of the 5L
  output digits), so local search is BX's lottery; (2) carry-free polynomial n needs s²(s + 1) = b(b − 1)/2 (only
  (3, 9) for s ≤ 2,000,000, checked) and cannot give the square 2L distinct digits; (3) rational-type n (near-repdigits, Q | b − 1)
  can give n² distinct digits by design (one arithmetic progression mod b − 1) but then n³'s digits are quadratic
  in the position and would have to equal the progression's complementary run; (4) bases to 60 are exhaustively
  searched and show no structural family.
- **Conclusion: closed by argument.** No agent was started. A verified negative it is not: nothing was measured
  beyond the table.

## NM.1 Near misses as a by-product of the nice-only search: killed on yield (2026-11-18 05:50–07:50 UTC, investigator, ivory only; `NM/RESULTS.md`, `NM/PROPOSAL.md` ("do not build"), `NM/NOTES.md`, `NM/code/`, `NM/raw/`; prototype in worktree `.worktrees/nm-near-miss`, never pushed, diff saved as `NM/raw/nm-near-miss.patch`; base main 7e0113f)

- **Question:** if the full check counted repeated digits up to a tolerance m instead of stopping at the first, how
  many numbers with ≥ b − 2 distinct digits would the rest of base 62 plus base 64 give, and at what cost?
  Kill: > 3 % of a field at m = 2, or < 30 expected numbers.
- **Why the premise was wrong (mine)** [proved; I re-derived it]: every candidate the search examines is in a root
  class, n² + n³ ≡ b(b − 1)/2 (mod b − 1), and the digit sum of n² ‖ n³ is ≡ n² + n³. With b − 1 distinct digits one
  digit x is doubled and one y missing, digit sum b(b − 1)/2 + x − y, so x ≡ y (mod b − 1): only {x, y} = {0, b − 1}.
  Among candidates the b − 1 near misses are exactly as many as the nice numbers (b! strings each): base 62's "0.4
  numbers with 61 digits" is 4.5e-4 where the search looks. At b − 2 the filter keeps ≈ R/(b − 1) (2/61 at b62,
  8/63 at b64). Nothing in the check or the join's later stages can undo this; probing all b − 1 classes costs
  ×30 (b62) / ×8 (b64) the join.
- **Exact definition and prototype** [M]: by-product(m) = {n reaching the check with ≥ b − m distinct digits}, a
  property of the field and the join's shape only. Brute force of the definition = the prototype's output on all
  20 cases (whole bases 20–30 at scaled shapes, b40 whole 1e10 fields, partitions at b44–b64, m = 1, 2, 3, 64). The
  one subtlety was the top certificate's closure (without it brute force over-counts, 1,787 vs 1,451 at b40).
- **Yield** [M + model]: repeat histogram of 2.2e9 checked survivors (30 sampled b62 / b64 1e17 runs) against the
  uniform-middle model: ratio 1.03–1.09 for 7–13 repeats, lowest seen 6. Model × residue factor × 1.08:

  | | fields | ≥ b − 1 | b − 2 | b − 3 |
  |---|---|---|---|---|
  | rest of b62 (86 %) | 82,070 | ≈ 1e-4 | 0.6–2.1 | 80–270 |
  | all of b64 | 377,800 | ≈ 4e-4 | 3.8 (2.6–4.9) | 530 (370–680) |
  | **sum** | | ≈ 5e-4 | **4.4–7.0** against the bar of 30 | 610–950 |
  | b60, finished | 162,084 | ≈ 3e-4 | 2.7 | 320 |

  Even a check that caught every root-class b − 2 number would get ≤ ≈ 21.
- **Director's check of the b62 rate** [M, `../2026-11-fresh-eyes/recent_niceonly_1116b.json`]: the study's "72.6 %
  of b62 fields check nothing, mean 1.22e10 checked per field" is a frontier artefact: 8,385 of the 12,038 fields
  in that snapshot are the instantly empty opening (leading digits of n² and n³ both 1). Beyond it 14.1 % of fields
  are empty and the mean is **3.83e10 checked per field** (4.45e10 per non-empty field; the study's own sampled runs
  over the rest of the range gave 4.15e10 ± 0.9e10). So the rest of b62 sits at the top of the study's range
  (≈ 2.0 at b − 2) and the sum is ≈ 5.8 (4.6–6.9). The verdict does not move.
- **Cost** [M, CPU, one thread, 5 rotated rounds, counters identical]: m = 2 against unmodified main ×1.046 (b60
  1e16), ×1.065 (b62 1e17), ×1.057 (b64 1e17), of which ×1.013–1.038 is the tolerance itself and the rest the
  prototype's layout. GPU [priced from counts, not timed, no kernel written]: the gate between n² and n³'s upper
  limbs passes 1.4e-3 of lanes today and 8.5e-2 at m = 2, so nearly every plane builds the whole cube: +6.5–7.7 %
  of a b62 field, +10–12 % at b64 for the straight edit; ≈ +0.6 % / +1.0 % (±50 %) with a compacted second pass.
- **Variants that widen coverage inside root classes** (tolerating a repeat in the prefilter, the AND or the
  certificates) multiply the check's or the join's load by ×2.5–11 and are capped at ×2 more yield. Dead.
- **The rest of the system** [read, lines in `NM/NOTES.md`]: nothing would mistake near misses for nice numbers and
  nothing would show them: clients hard-code `num_uniques: base` for nice-only hits, the API stores nice-only
  numbers as given, and the jobs publish a base's numbers only above 20 % detailed coverage.
- **Conclusion: KILL by the yield criterion (≈ 5–6 against 30); the CPU cost misses its bar as well.** Numbers with
  b − 3 digits would come in hundreds (610–950), which nobody asked for. Not proposed to the user as a feature.

## G2.5 The CubeCL port after its fixes: 1.499 fs, ×1.34 slower than hand CUDA; ×3.9 against main (2026-11-17 13:09–14:20 UTC, engineer; `G2/BENCH.md` "CubeCL port after fixes", `G2/PORT-NOTES.md`, `G2/WINDOW-PLAN.md`, `G2/port/raw/cuda_box2/` (incl. generated CUDA sources); box 61073296, RTX 3080 at a 300 W cap, 1.25 h, ~$0.17; port head 9ff100e, bundle current)

- **Exact at 32 lanes on real hardware with the new common masks** [M]: both super-units, survivor sets, counts, the
  GPU preparation's records, order, class segments and top digits; 0 kernel errors.
- **Final four rounds, same session, fs per admissible n** [M]: fixed port 1.4995 / 1.4991 / 1.5006 / 1.4989 (median
  1.4993); hand CUDA v10 1.1139 / 1.1214 / 1.1173 / 1.1146. **CubeCL / v10 = ×1.34** (×1.37 before the fixes).
  Components of the port: preparation 0.70 ms (from 1.03), bottom side 1.75 ms (from ≈ 2.0), full kernel 5.998 ms
  (unchanged: the bottom-side gain does not carry into the full kernel).
- **Against main** (not re-run on this box; today's two same-session values on other 3080s, 6.35 and 6.396 fs),
  with tops and survivor checks added: **×3.93–3.96** [D from M].
- **Two CubeCL / CUDA code-generation effects found** [M]: (1) the fix that precomputes the top digits once per
  super-unit made the full kernel 2.8 ms slower with identical output (8.796 against 5.998 ms on the same
  binary by a switch; cause not understood; off by default); (2) run-to-run bimodality (steps of ≈ 1.4 ms)
  came from where CubeCL places shared arrays in each build; padding every shared array to 128 bytes removes
  it.
- **Prediction for the RX 9070 XT** [D, ACO-based]: ≈ ×4.7 (×3.4–5.9); the proposal's stop line ×4.0 is inside the
  band. The window driver gained a one-round variant with the precomputed digits.
- **State of G2:** hand-written CUDA ×5.1 (two cards); the portable port ×3.9 on NVIDIA; the production card
  unmeasured; everything for a 45-minute window is staged (`G2/WINDOW-PLAN.md`, ≈ 22 minutes of runs).

## G2.4 The CubeCL port on a real card: exact at 32 lanes; ×1.37 slower than hand CUDA; main replicated (2026-11-17 10:30–12:00 UTC, engineer; `G2/BENCH.md` "CubeCL port on CUDA", `G2/PORT-NOTES.md`, `G2/port/raw/cuda_box/`; box 61056498, RTX 3080 at a 280 W cap, 1.54 h, ~$0.19; port at local branch `g2-cubecl-local` 8579db4 → bundle head 0207550)

- **Exactness at 32-lane planes on real hardware** [M]: both super-units, every unit's survivor set, the counts,
  the GPU preparation's parent order, 0 kernel errors; also with the ballot transpose and one entry per step.
- **Same box, same session, three rounds, fs per admissible n** [M]: hand CUDA v10 1.143 / 1.151 / 1.149 (this
  morning on another 3080: 1.123); CubeCL port 1.572 / 1.573 / 1.574 (**×1.37** v10; the port as first built, with
  plane scans: 2.06–2.34); main 7e0113f 6.396 (ten b64 fields, 3 empties, stub, hosts blocked).
- **Ratios against main, with tops and survivor checks (+0.115 fs) added: v10 ×5.07 (a replication of the
  morning's ×5.13 on a second card); the CubeCL port as it stands ×3.79.**
- The 64-pair word is at parity (32.5–34.4 ps against 32.9). The gap is the bottom side (1.76–1.99 ms against 0.63:
  shuffle transpose 0.80, common masks by shared `fetch_or` 0.40, probe setup 0.18, phase 1 and barriers 0.75) and
  the preparation (1.03 ms against 0.44). CubeCL lowers `plane_exclusive_sum` / `plane_sum` to shuffle loops on
  CUDA: replacing them by a ballot and population counts took the port from 2.33 to 1.57 fs. Named next fixes
  (unmeasured): common masks from the transpose's registers; one 16-byte parent record per load; a radix-sort
  preparation: worth ≈ 0.4 fs if they reach v10's numbers (→ ≈ ×5).
- CubeCL kernel timings are bimodal across processes on this box (≈ +25 % in the slow mode; stable within a
  process): the window plan now asks for four rounds, median and minimum.
- Window driver dry-run end to end against the CUDA binary.

## G2.3 The benchmark kernel ported to CubeCL: exact on lavapipe, priced for RDNA4, window plan (2026-11-17 07:43–10:25 UTC, engineer, ivory only; `G2/PORT-NOTES.md`, `G2/WINDOW-PLAN.md`, `G2/port/` (bundle `g2-cubecl-local.bundle`, head 3a3a467 on main 7e0113f, never pushed; `raw/` incl. the dry run), worktree `.worktrees/g2-cubecl` (`common/examples/g2_cubecl.rs`, ≈ 1,500 lines); also `G2/PROPOSAL.md`, `G2/proposal/NOTES.md`)

- **Port** [M on lavapipe 26.0.8 in the container `localhost/lvp26`, WGSL and direct SPIR-V compilers]: both staged
  super-units whole: every unit's survivor set equals the prototype's, counts equal the CPU reference, the GPU
  preparation's parent order equals the CPU's; plane widths 8 and 16, both transposes (shuffle and ballot);
  SPIR-V and WGSL modules have identical atomic operations in all 20 kernel variants. Not proven: the 32- and
  64-lane paths (lavapipe gives full planes only up to 16).
- **CubeCL defect found:** cubecl-spirv emits invalid SPIR-V for `loop` / `break` (wgpu reports only "Buffer
  invalid"); worked around.
- **RDNA4 pricing** [M: ACO on RADV with the amdgpu no-op shim, gfx1201; D: the prediction]: 25.6 KB of LDS per
  work group → 8 waves per SIMD (production's join: 16); the 64-pair word step 208 VALU per 128 lane slots; the
  shuffle transpose 5× cheaper than ballots; main on the card ≈ 5.1 fs per admissible n at b64 (from N22's 0.55
  field ratio and today's 3080 timing). **Predicted ratio on the RX 9070 XT: ×4.4 central (×3.3–5.6).**
- **Window plan:** ≈ 22 of 45 minutes: exactness at 64 lanes, three rotated rounds of three G2 variants, main's ten
  b64 fields; stop below ×4.0 same-session (the proposal's line). Driver dry-run end to end on lavapipe.
- **Proposal** (`G2/PROPOSAL.md`): base 64's range is [2^75, 2^76); moving n's bits 24–53 to bits 45–74 renumbers it
  one-to-one so that aligned ranges are whole super-units: 262,144 fields of 2^57 in today's `fields` table
  (≈ 23 s each on a 3080); server change = a claim gate and a submit guard (150–250 lines), or none with a private
  coordinator; backends needed: CubeCL on Vulkan and CUDA, plus the CPU version as audit reference; 15–22
  agent-days, 2–3 days of maintainer review; whole base 1,652 card-hours on a 3080 against 8,462.

## G2.2 The redesigned join on a GPU: one real b64 super-unit against same-session main (2026-11-17 05:50–07:28 UTC, engineer; `G2/BENCH.md`, `G2/bench/box_out/` (per-variant dev logs, protocol runs, client logs of main, proofs of the host block), `G2/bench/variants/` (kernels v1–v11), `G2/bench/g2bench.cu` = v10; box 61025183, RTX 3080 10 GB at a 260 W cap, 1.73 h, ~$0.21)

- **G2, super-unit π′ = 712012851 (all 64 units; 4.4679e12 admissible n), kernel v10, 3 rounds** [M]: preparation 431–433
  ps per parent (0.101 fs per admissible n); bottom side alone 18.5–19.8 ps per stored child; 17.6–17.8 ps per flat
  chunk incidence; **31.7–32.0 ps per kept 64-pair word all-in** (27.5 without the survivor append); **end to end
  1.1226–1.1240 fs per admissible n**; a second super-unit (391856203) 1.1224 fs. Plus tops 0.049 fs (B64.1's FD
  test on every top) and survivors 0.066 fs (20 ps per AND survivor + main's check) [D from measured unit costs]:
  **1.24 fs**. Power while busy 148–203 W at ≈ 1.8 GHz (main: 258 W). Kernel: 72 registers, 32.2 KB LDS per
  256-thread group, 3 blocks per SM.
- **Main 7e0113f, same box and session, cubecl-cuda, real client against the stub (production hosts blocked and
  proven), ten b64 1e17 fields at 0.05–0.95 with the 3 empties counted, 3 rounds** [M]: 6.254, 6.386, 6.402 fs per
  admissible n (mean 6.35).
- **Ratio: ×5.13 (×5.05–5.17); ×4.75 with the review's 8 % allowance for host and launch overhead.**
- **Exactness** [M]: every kernel variant reproduces all 64 units' survivor sets of both super-units (11,768,560
  and 11,769,950 n) and the CPU reference's counts exactly.
- **Against the stop numbers fixed before the run:** word 32.0 ps > 25 ps (fails); stored bottom 18.5–19.8 ps ≤ 25
  (passes); ratio between ×5 and ×6 with no named culprit that has a measured fix → **stop: the run on the RX
  9070 XT is not earned on my own initiative.**
- **Where the cost is:** the inner loop is bound by LDS issue (17 independent 8-byte slice loads per kept word; ≈ 2×
  the LDS floor); the common-mask skip's 49 % mostly does not pay on SIMT lanes (60.5 % of lane slots do work;
  full mode only 10 % faster than skip off); the staged draft cost 4.93 fs and ten variants took it to 1.12.
- **Model check:** measured 1.24 fs against the designer's 0.54 and the reviewer's 0.965 central (high 1.72):
  the word is above the reviewer's high end (21.8 central, 29.3 high; measured 32.0), the bottom side and prep
  are 2× the reviewer's central.
- Unmeasured: the RX 9070 XT (LDS-bound kernel; 32 KB LDS against production's 18.9 KiB sweet spot; RDNA4's LDS
  throughput could favour or hurt it), Metal, a CubeCL port.

## BX.2a The pairing gap on real masks: closed (2026-11-17 05:50–08:20 UTC, the adversary resumed; `BX/a3-adversary/NOTES.md` "Day 2", `BX/a3-adversary/day2/`; real super-units b64 712012851 and 400000017, b62 696365039 and 123456791, shape (4, 10))

- **The gap, per admissible n at b64** [M; b62 has the same ratios]: pairs 3.58e-3; passing pairs 2.64e-6; G2 flat
  64-pair words 5.61e-5; G2 kept words 2.76e-5 (kept fraction 0.492, reproducing the staged unit and the
  prototype's survivors exactly); words holding at least one passing pair 2.45e-6 (×11 below kept); optimally
  packed words 4.2e-7 (×65 below kept).
- **Why none of it is reachable:** 91 % of kept words hold no passing pair, and certifying such a word needs digits
  of the top that cover all 64 bottoms: 5–8 of the top's own digits in 86 % of cases (median 6), specific to the
  top. Covers that can be precomputed per chunk: the common mask skips 51 %, 2-covers add 7–9 %, 3-covers < 1.5 %.
- **Schemes** (costs: the G2 review's bands, word = 7 + 0.9 ps per digit ORed central, skip test 1 ps, child reorder
  5–60 ps): best practical = per-(class, unit) presence buckets on the 4–5 most frequent digits: ×1.14 at b64
  (×1.04–1.18), a loss at b62 (children outnumber kept words ×2.3); parent sort key only: ×1.03–1.06;
  clustering, full sorts, greedy chunk formation: within ×1.13 of G2's word count; two-sided blocking ×1.03;
  hierarchical masks cut only skip tests (9 % of the cost); early exit from a word saves nothing (11 of ≈ 16
  lookups still needed); a trie over tops needs ×1.43 fewer lookups per lane but more per 32-lane warp (CPU build
  0.5× G2's loop). **Ceiling with every auxiliary cost at zero: ×1.36 at b64.**
- Asymmetry: tops skewed only on digits 1–3 (45–54 % of tops at b64), bottoms only on residue digits; pairwise
  co-occurrence null; G2's 8-bit key already uses them. Not measurable here: binary matrix multiply on tensor
  cores (capped near ×1.25 by the per-pair zero test even if the multiply were free).
- **Verdict: kill criterion met (nothing ≥ ×1.5). The pairing line is closed; what is left is the cost of the
  64-pair word itself, i.e. the GPU benchmark.**

## T2.10 Realized gain of main 7e0113f (#259, #260) on demoux at base 62 (2026-11-17 05:45 UTC, director, public API by bounded id ranges; `../2026-11-fresh-eyes/recent_niceonly_1117.json`)

- demoux switched from 0711b16 to **7e0113f** (adds #259 the population-count prefilter test and #260 the top
  append fix) at 2026-11-16 23:05 UTC. Real base-62 fields, hours kept only if their median is within 1.25× the
  build's (all 12 + 7 hours qualified).
- 0711b16: n = 794, join median 48.4 s, 61.6 ps per survivor. 7e0113f: n = 532, median 47.4 s, 59.9 ps per survivor.
- **Realized: ×1.029 per survivor (×1.019 in median join seconds on slightly denser fields); 77.5 → 79 real fields
  per full hour.** Predicted: #259 ×1.037 at b62 (window, 3 rounds) less #260's +0.2–0.3 %.
- Since 11-15 morning on demoux: 51 → 79 new fields an hour (×1.55: the claim-queue fix ×1.27, #251 + #256 ×1.21,
  #259 ×1.03). Fleet still v3.4.7 (RTX 4060 median ≈ 299 s); no release tag. Frontier 207076982 of 207159539
  (82,557 fields left).

## T2.9 Realized gain of main 0711b16 on demoux at base 62, from telemetry (2026-11-16 20:55 UTC, director, public API by bounded id ranges; `../2026-11-fresh-eyes/recent_niceonly_1116b.json`)

- demoux switched from a7a59c1 to **0711b16** (main with #251, #256, #262, #263; before #259 and #260) at
  2026-11-16 12:52 UTC. Real base-62 fields (join `run_secs` > 1), hours kept only if their median is within
  1.25× the build's (all 25 + 9 hours qualified: no shared-card hours).
- a7a59c1, last 24 h before the switch: n = 1,557, join median 58.1 s (mean 55.2), 72.8 ps per survivor.
  0711b16: n = 634, median 48.0 s (mean 45.6), 61.8 ps per survivor.
- **Realized: ×1.21 in join seconds (median and mean), ×1.18 per survivor (the fields since the switch have ≈ 3 %
  fewer survivors); real fields per full hour 65 → 78 (×1.20).** The windows had predicted ×1.18–1.19 (#251
  ×1.12–1.13 × #256 ×1.056).
- Fleet: still v3.4.7 (8bd154b), median ≈ 305 s. No release tag yet (latest v3.4.7). Main 7e0113f CI all green.

## G2.1 A second-generation join from a clean slate: design, adversarial review, benchmark staged (2026-11-16 16:28–18:45 UTC, designer, independent reviewer; `G2/RESULTS.md`, `G2/NOTES.md`, `G2/model.py`, `G2/model2.py`, `G2/proto/` (exact CPU prototype), `G2/raw/`; `G2/REVIEW.md`, `G2/review/` (independent predicate, `model_review.py`, `order.py`); `G2/BENCH.md`, `G2/bench/` (inputs for one b64 super-unit, `g2bench.cu`, box scripts); no GPU run yet)

- **Design:** work unit = transversal super-unit π′ = digits 4–8 of n (every leading and low value); shape (f0 4,
  k 10); the depth-9 bottom parents built once per super-unit and shared by the b units of digit 9, the deepest
  digit generated in registers from two affine digits (never stored); top-driven pairing over 64-chunks of
  bottoms sorted by a key that puts the tops' frequent digits first, one AND with a chunk's common mask skipping
  42–51 % of chunks, bit-sliced or four-Russians 64-wide tests, one nonzero test per word.
- **Counts** [M, exact CPU prototype on real b62 / b64 units; reviewer re-measured 4 more units per base within
  8 %]: per admissible n at b62 / b64: pairs 3.9e-3 / 3.5e-3, flat chunk incidences 6.1e-5 / 5.5e-5, kept 3.5e-5 /
  2.7e-5, survivors 3.3e-6 / 2.6e-6 (÷75 / ÷58 against today), tops tested 2.06e-6 / 4.69e-7 if every f0 = 4 top is
  tested. At b64 the pair count equals today's pruned count: the gain there is cost per pair.
- **Soundness** [M]: 14 whole bases b10–b28 against brute force (author); the reviewer's own predicate, written
  from the definition, matches the prototype's survivor *sets* on whole bases 10, 18, 25, on one real b62 unit
  (18,944 survivors) and one real b64 unit (183,776) enumerated from scratch, and on the unit with the base's
  last clipped top.
- **Model** [D]: author ×10.1 at b62 (×4.7–17.6), ×8.3 at b64 (×5.1–13.2). **Reviewer's correction: ≈ ×5 at b64
  (×4.7 against a 4.5 fs baseline, ×5.5 against 5.3 fs; band ×2.6–9.6); b62 (4,10) ×4.5–4.9, (4,9) ×5.2–5.7.**
  Reasons: the 64-pair word costed at 12.7–14.9 ps against 17.8 ps measured for the nearest analog (N1.G1;
  ≈ 25 ps calibrated); the b64 four-Russians table amortized over 464 probes instead of ≈ 226 kept (author's
  own model then ×7.2); the b62 bottom side at ≈ 8 instructions per child and a sort ~70× cheaper than any GPU
  sort; tops and bottoms need opposite super-unit orders (+0.21–0.36 fs at b62, +0.03 at b64). Sensitivity at
  b64: word 10 ps → ×8.5; 15 → ×6.9; 20 → ×5.8; 25 → ×5.0.
- **Baseline** [M/D]: today's main ≈ 12.1–13.2 fs per admissible n at b62, 4.5–5.3 fs at b64 (base means, RTX 3080).
  A whole base ≈ 1,150 card-hours at b62 and 6,000–7,200 at b64 today.
- **Server:** needs units keyed by the shared middle digits ("all n whose digits 4–8 lie in [p0, p1)"):
  homogeneous, resumable, auditable by survivor counts, algorithm-agnostic; but no field is complete until the
  base is, every backend needs an implementation before a base can switch, and a mid-base switch is exact only
  with a frozen snapshot of completed fields. With today's 1e17 fields ≈ ×1.05 transfers.
- **Benchmark** (the reviewer's specification): one real b64 super-unit end to end on an RTX 3080 at 300 W against
  the same-session main: stop above 1.06 fs per admissible n (< ×5) or a kept word > 25 ps or a stored bottom
  > 25 ps; on to the RX 9070 XT at ≤ 0.88 fs (≥ ×6); ×10 only at ≤ 0.53 fs. **Staged, not run:** the resumed
  designer's ssh to the box was refused by the harness; inputs (π′ = 712012851, 64 units, 238,813 tops, survivor
  sets of 11,768,560 n), `g2bench.cu` with a CPU reference that reproduces every unit's survivor set (children
  7.54e-6, flat 5.61e-5, kept 2.76e-5 (0.492), survivors 2.63e-6 per admissible n) and the box scripts are on ivory.

## BX.1 Below exhaustive: three independent attacks and the director's own accounting (2026-11-16 16:28–18:45 UTC; `BX/COMMON.md`; `BX/a1-progressions/NOTES.md` (+ `code/`, `out_*`), `BX/a2-digitsets/NOTES.md` (+ `code/`), `BX/a3-adversary/NOTES.md` (+ `code/`, `data/`))

- **Question:** can any method do work that grows more slowly than the number of candidates, or find a condition
  on partial information that involves the middle output digits?
- **A1, polynomial progressions and lattices: no** [M at b20–62]. Every middle output digit behaves as a random
  function of each single digit of n (b62: 36–48 values on changing one digit; random 39); no view of up to
  L − 2 digits of n and no n mod q (q ≤ 1,500) predicts a middle digit by more than 0.04 (noise 0.02); output
  digits do not predict it either. A counting identity: any prescribe-outputs-and-solve method (any lattice, both
  progressions together, solving free) pays one call per allowed choice while each fixed digit cuts one digit of
  candidates: it loses to the tree at every node (b40 prototype 41.7 k operations per top against 29.6 k).
  **New exception to "two outputs per fixed digit": ramified slices p^j | n for b = p·q** (n/p^j mod q^c certifies
  2c outputs; ×12 fewer tree nodes per candidate in the 49 | n slice at b28); useless for finding (each digit of
  slicing gives up a factor b of the expected count for ≈ e^1.2).
- **A2, the exact cover: no** [M at b17–40 and at the real b62 shape]. Complement conditions computable per side
  reject 0 of 4,400 AND survivors (0 of 150 at b62); digit-class identities reduce to the mod b − 1 root;
  mod b + 1 splits and value bounds reject < 8 % and need n. The best possible adaptive digit tree (exact DP) is
  ×4–6 worse than the flat join; CP-SAT and CaDiCaL sit at ×1–16 of that tree with no trend and ~1e5 slower per
  node, and reveal no pruning rule. Inclusion–exclusion: truncation at level m errs by exactly Σ C(f_n − 1, m)
  over non-nice n; the full sum is 2^b terms. Representations: O(L²), no merge level. Side finding: the 2026-08
  CP-SAT model admits digit-count splits that cannot occur (results unaffected).
- **A3, measurement and adversary: no hidden structure; a lower-bound model with its optimum** [M]. Every
  candidate of bases 10–33 (≈ 7e9 n) and windows at b40–62: no residue (1,643 moduli), digit statistic, position
  feature or boosted model predicts niceness or the middle (held-out R² = shuffled control); the middle given
  the ends is uniform to 1e-4 per digit, pairwise independent (square–cube pairs included), passes an all-orders
  test, and the near-nice tail matches the product formula (0.977 ± 0.016). "View certificates" model (views =
  fixed digits of n or n mod m; a view reveals outputs constant across it; discard only on a repeat): exact
  optimum for b20–33 by a fractional cover over all prefix × suffix views: the flat join is ×1.5 → ×5.9 above
  the floor at unit weights (≈ ×1.085 per base), ×1.03 → ×1.11 at production weights by b32; **an ideal join that
  pays only for pairs passing disjointness lands on the floor.**
- **The one slack left: the pairing step, which is orthogonal vectors on digit masks.** Ideal inside a transversal
  unit: ×8–27 on the pair term (A2 I8); dual trees cost 6–10× a flat AND, block prunes ×1.0–1.2, digit keys
  ×1.3–1.5; G2's sorted-chunk skip keeps 0.45–0.58 of chunk incidences.
- **Verdict:** no method below exhaustive, with measurements behind each angle. What remains is constant-factor
  structure: G2 (≈ ×5 at b64 if the GPU costs hold) and whatever of the pairing gap a GPU can take.

## MU260.1 #260 merged up over #251's `ran` words; v3.4.7 against main at default power (2026-11-16 05:50–08:05 UTC, engineer, then director after a harness outage stopped the agent; `MU260/RESULTS.md`, `MU260/RELEASE-NUMBERS.md`, `MU260/work/` (merge-file inputs, `merge_vs_int.diff`, `p255.diff`, `p259.diff`, `interdiff.txt`), `MU260/box/logs`, `MU260/t2/`; fork `pr/top-slot-any-plane` 31ba079 = merge of ec6a43a and main 0711b16; box 60886021, RTX 3080 at 300 W, 2.27 h, ~$0.30)

- **Resolution:** `cubecl_join.rs` = main's file plus the change that took `exp/integration-1114` from 99b283a to
  8bcee21 (`git merge-file`, 0 conflicts). `STAGES` 4; #251's check words at `STAGES + 1`, `+ 2`; `TOP_ACCOUNT` =
  `STAGES + 3` (two words); `RAN_WORDS` = `STAGES + 5`; #251's test-only smallest-take word moved from
  `STAGES + 3` (a silent overlap: it merged without a conflict) to `TOP_ACCOUNT + 2` = `RAN_WORDS`; assert
  `TOP_ACCOUNT + 2 == RAN_WORDS` (I read these lines in the pushed file).
- **Mechanical checks** [M]: merge against 8bcee21: 14 hunks, all in what #255 / #259 change; applying #255's then
  #259's own diff to the merged file gives 8bcee21's file byte for byte. Main against the merge: `cubecl_join.rs`
  and one changelog line only.
- **Verification** [M]: `just lint` clean; host tests 207 (ivory, debug) and 260 (box, CI's command); CUDA: #251's
  and #260's partly-filled-warp tests, the CPU-reference suite with both PRs' fault tests on the one `ran` array
  (each fault reports its own words), the certificates test, the heavy FD comparison, dense compares at b60 1e16,
  b62 1e17 (170,247,827 / 10,384,896), b64 1e17 (697,596,881 / 43,247,716); lavapipe from Mesa 26.0.8 (26.04
  chroot) as CI: WGSL 40 passed, SPIR-V 31 passed, incl. the lane-0-out tests (552 runs, 6,492,699 tops); SPIR-V
  against WGSL atomic operations: 902 kernel variants, none missing.
- **Two totals differ from 11-14 for the same commands** (b60 dense 336,157,460 / 22,524,024 against 334,071,589 /
  22,383,910; heavy FD total 422,559,183 against 423,104,943): the 11-14 build 8bcee21 run on today's box gives
  today's numbers [M, `GI_*.log`], so it is the box, not the code; the likely input is the card's reported memory,
  which sets the first slice's extent [inferred, not shown]. Whole-field totals do not depend on slicing.
- **v3.4.7 (8bd154b) against main 0711b16, b62 1e17, RTX 3080 at 300 W (289–297 W, 1.83–1.86 GHz), 3 real fields × 2
  interleaved rounds** [M]: join 161.6 s against 49.8 s: **×3.25** (3.20–3.31); wall 163.3 against 51.6: ×3.17.
  Main's counts equal 54d0aac's exactly (6 of 6); v3.4.7 within the audit's bound (6 of 6). NiceMark nice-only GPU,
  2 rounds, API at a closed port: score 4,622 → 10,559 (×2.28); b58 msd-weak ×2.53, b58 msd-strong ×1.48, b60
  ×2.76, b62 ×2.65.
- A release from 0711b16 since v3.4.7: the GPU join ≈ ×3.2 per field; #263 and #251's host checks (a misbehaving
  device fails its field instead of submitting); no new client flags, no changed defaults; Rust 1.100.0; the GPU
  image built on ubuntu-24.04 runners (#261); #238 / #264 are server-side.

## Q1.2 Realized effect of #264 (2026-11-16, director, public API by bounded id ranges; `../2026-11-fresh-eyes/recent_niceonly_1116.json` = nice-only submissions with id in (294552514, 295551140])

- #264 merged 2026-11-15 15:06 UTC; deployed at once by the evidence below.
- Real base-62 submissions (join `run_secs` > 1) [M]: **before** (01:00–15:06 UTC, 14.1 h): 1,091, of which 253 are
  a second search of a field (23.2 %; 23.1 % of join seconds): demoux 724 new + 218 repeats, fleet 114 + 35.
  **After** (15:06 → 05:43 UTC, 14.6 h): 1,012, **0 repeats**: demoux 954 new, fleet 58 new.
- New fields per hour: demoux 51.3 → 65.2 (**×1.27**); all clients 59.4 → 69.2 (×1.16; the fleet submitted
  nothing from ≈ 15:00 to 23:00 UTC). demoux's real submissions per hour unchanged (66.8 → 65.2): the same work,
  none of it wasted.
- demoux build a7a59c1 throughout (median join 57–60 s); fleet v3.4.7 on RTX 4060 / 3060 / 3070 / V100 (medians
  320–425 s).

## Q1.1 The nice-only claim queue handed fields out twice at base 62; PR #264 (2026-11-15 09:31–10:15 UTC, engineer and independent reviewer; `Q1/RESULTS.md`, `Q1/PR-BODY.md`, `Q1/REVIEW.md`, `Q1/raw/` (`analyse.py`, `routes.py`, claims data, `test_runs_after_review.txt`), `Q1/b62_niceonly_submissions_to_0929utc.json`; fork `pr/api-niceonly-queue-stale-claims` 516444e = 6a62913 + acc615d (the review's removal of the detailed age limit) + the changelog number; scratch Postgres on ivory, no box)

- **Production, base 62, 00:58–09:29 UTC** [M, public API]: 655 real nice-only submissions on 530 fields; 125 fields
  searched twice (19 % of submissions, 18 % of join time); pairs 95 demoux twice / 24 one client then another / 6
  fleet twice; nice-only hand-outs 83–93 an hour; refills at 02:18, 03:59, 06:15, 08:33 UTC each re-claimed the 50
  fields still queued (route A) plus 6–9 handed out and unsubmitted (route B). Of 213 fields with two nice-only
  claims: 186 route A, 27 route B, none other. Detailed queues: ≈ 9,100 claims an hour, queue ages 1–20 minutes: safe
  today.
- **Mechanism** [R]: `REFILL_AMOUNT` 200 at `REFILL_THRESHOLD` 50, FIFO without an age check; a hand-out writes a
  `claims` row but the field's claim runs from the bulk claim; `CLAIM_DURATION_HOURS` 1.
- **Fix:** a refill replaces an already queued field in place (`merge`, all queues); each nice-only claim is renewed
  at hand-out (`renew_niceonly_claim`: `UPDATE fields SET last_claim_time = NOW() WHERE id = $1 AND
  last_claim_time = $2 AND check_level = 0 RETURNING *`), a field with no matching row is skipped. The detailed
  age limit of the first version was removed on review (not needed; a clock-skew risk).
- **Tests** [M]: reproduction by back-dated claims on a scratch Postgres: main-like code hands 100 fields out twice;
  merge only 50; renewal only 0; both 0. Reviewer's stress test (two queues as two API processes, 8 claimers, a
  direct claimer, claims aged 61 minutes every 15 ms): 3,600 hand-outs, 3,600 distinct fields on the branch;
  4,008 duplicates on the main-like mutant. Timestamp equality exact against Postgres 17 (also under odd time
  zones). Cost: one single-row update per nice-only claim, 0.013 ms with the repository's indexes, 0.046 ms
  with the claim indexes dropped as in production. `cargo test -p nice_api` with and without the database,
  `claim_queries`, `just lint`: pass.
- Not verified: production's index set and clock; behaviour under the real API's load (the deploy notes say what
  to watch).

## T28.1 Early audit of base 62: every instant verdict, 156 re-run comparisons, main against v3.4.7; the duplicate searches (2026-11-15 05:57–09:30 UTC, agent; `T28/RESULTS.md`, `T28/raw/` (`instant_check.py`, `instant_summary.txt`, `compare.py`, `compare.txt`, `compare_detail.jsonl`, `proof_hosts_block.txt`, queues, `box/`); duplicates: director, `Q1/b62_niceonly_submissions_to_0929utc.json`; box 60746721, RTX 3080 capped at 150 W (≈ 1.14 GHz), 3.61 h, ~$0.42)

- **Instant fields** [M]: all 8,665 base-62 fields submitted with zero survivors and zero checked (census to 09:01
  UTC) are empty by an independent big-integer check: 8,385 by leading digits 1 and 1 (x = n / 62^12 < 2^(1/3)), 263
  by another collision among the top digits the range fixes, 14 by Hall's condition at the first position where
  the range's ends differ, 3 after subdividing. The client's certificate (read from the code): per slice, a
  breadth-first pass over the top 8 of n's 13 digits (t = 10, k = 6, p = 2), `Base::cert` with cap 6. Of the 329
  fields the clients ran, none falls to a stronger field-level argument; deeper subdivision proves one empty
  (207072495; 193 survivors, 32 checked).
- **Re-runs** [M] (main 54d0aac against the stub; production hosts blocked and proven): 112 fields, **156
  comparisons, 0 mismatches**: 91 exact equalities of survivors, checked and the number list (85 demoux a7a59c1
  submissions, 6 repeats of main); 65 v3.4.7 comparisons inside the 11-12 overrun-model bound (53 fleet
  submissions, all RTX 4060; 12 v3.4.7 runs on the box; max |d| / tolerance 0.49, max overrun 3.2e-6 of a field's
  survivors). No nice number.
- **Main against v3.4.7 at b62 1e17** [M]: 5 real fields × 2 interleaved rounds on the 3080 at 150 W: v3.4.7 takes
  **×3.13** main's join seconds (geomean; 2.99–3.21), ×3.08 wall; main 75–100 s, v3.4.7 239–301 s. Derived for the
  fleet's RTX 4060s (assuming the ratio carries over): 337 s → ≈ 108 s a field.
- **Duplicate searches** [M, my own count from the API, 656 real submissions to 09:29 UTC]: 530 distinct fields;
  **126 fields searched twice = 19.2 % of real submissions, 17.9 % of join seconds**; pairs: 96 demoux–demoux, 24
  demoux–fleet, 6 fleet–fleet; gap between the two submissions median 2,282 s (p10 2,007, p90 2,536); per hour 0,
  2, 0, 25, 24, 8, 42, 0, 25; the repeats agree with the first. Mechanism read in `api/src/field_queue.rs`:
  `REFILL_AMOUNT` 200 at `REFILL_THRESHOLD` 50, FIFO, no age check, against `CLAIM_DURATION_HOURS` = 1; predicted in
  BACKLOG item 1 on 2026-10-09.
- **Estimate** [D]: 76,762 of the 86,245 fields past the processed frontier (207073292) need a real run; at 61.7
  new real fields an hour ≈ 1,245 h → **2027-01-06**; without the duplicates ≈ 2026-12-26; with the fleet on main
  as well ≈ 2026-12-23. Base 62 began at 00:57:50 UTC; 35 % of fields submitted past the boundary were instant.
  Base 60 complete (162,076 fields at check_level ≥ 1).

## N22.1 The next gain for the RX 9070 XT, found offline: the walk as a per-lane loop (2026-11-15 05:57–08:36 UTC, agent; `N22/RESULTS.md`, `N22/WINDOW-PLAN.md`, `N22/raw/` (`aco_tables.txt`, `aco_repeat.txt`, `ab_table.txt`, `shares.txt`, `topfd_blocks_b6{2,4}.txt`, `scripts/`, `box/`); fork `exp/n22-rdna4` c750605 (switches `NICE_EXP_N22` on `exp/integration-1114` 8bcee21) and `exp/n22-walk-lane-spirv` 86b7ab0 (W alone, gated to `wgpu<spirv>`, one commit); box 60746198, RTX 3080 at ≈ 285 W, 2.84 h, ~$0.32)

- **Shares on the card after the five open PRs** [D from N17.1 / N13 phase timers and each PR's on-card gain]:
  b62 1e17 ≈ 58 s: FD top 26 %, prefilter 24 %, AND 12 %, join base 8 %, walk 7 %, check 7 %, bucket 5.5 %,
  other 5 %, upload + host 5 %. b64 1e17 ≈ 93–96 s: prefilter 26 %, AND 14.5 %, FD top 13 %, check 11 %, walk
  11 %, join base 7 %, the rest 17 %.
- **ACO (Mesa 26.0.8, gfx1201 through RADV's amdgpu no-op shim; `RADV_FORCE_FAMILY` is gone in Mesa 26)** [M]:
  walk round 44 ALU instructions (33 VALU / 9 SALU / 2 LDS) on the integration build; join kernel 96 VGPRs, LDS
  15,360 B, 16 waves per SIMD; check kernel 48 VGPRs, 32 waves.
- **W, the walk over a chunk's pass bits as a per-lane loop instead of the plane vote:** 44 → 40 per round at b62
  and b64 [M, three dumps; I read `aco_tables.txt`]. Predicted on the card with N21.2's price (0.95–1.09 s per
  instruction per b64 1e17 field): **×1.040–1.048 at b64, ×1.021–1.026 at b62** [D]. W + B (b64's low digits as one
  bit field, two lines in #255's code): 38 at b64, ×1.060–1.075 [D]. W makes `exp/n21-ffs-pop` unnecessary.
  **CUDA: ×0.676 at b62, ×0.615 at b64** (3 rounds, counts identical) [M]: SPIR-V only.
- **K, the check kernel's limb products as 24-bit multiplies:** quarter-rate multiplies 240 → 64 (b62), 114 → 0
  (b64); predicted ×1.00–1.03 / ×1.00–1.04 depending on whether the check is issue-bound on the card (unknown);
  CUDA ×1.004 / ×0.979. **A, a fixed-trip AND digit loop:** −24 % of that loop's instructions, predicted
  ×1.02–1.03; CUDA ×0.897 / ×0.837 (48 → 80 registers there; 96 VGPRs unchanged on AMD).
- **Nothing reaches ×1.04 at b62:** the FD top kernel (26 %) is ≈ 880 instructions per stepped slot in a dozen
  pieces, none above half; the two cheapest fixes price at ≈ ×1.01 each. The next b62 lever must change what a
  slot computes.
- Exactness [M]: every switch equals the CPU join on CUDA at b62 and b64; lavapipe 26.0.8 (26.04 chroot) 11 / 11
  with both compilers; 256 host tests incl. an exhaustive check of K's division at bases 10–64; no atomic store
  added. `go22.sh` (window driver) dry-run end to end on the box; cargo 1.100 changed where test binaries land,
  which breaks `go13.sh`'s build step.
- **Verdict:** kill criterion not met (W ≥ ×1.04 predicted at b64). Nothing is measured on the card: a 30-minute
  window decides (b64 1e17: three rotated rounds of base / W / W+B / K; b62 1e17: one round of base / W / K / A).

## B62.1 Base 62's first hours, from telemetry (2026-11-15, director, public API by bounded id ranges; `../2026-11-fresh-eyes/recent_niceonly_1115.json` = nice-only submissions with id in (294552514, 294806748])

- 12,705 nice-only submissions since the 11-14 snapshot: demoux 10,390 (a7a59c1), fleet 2,315 (v3.4.7 8bd154b).
  Base 60's last fields (ids ≤ 207064109): demoux 2,601, fleet 1,042. Base 62 (ids ≥ 207064110; 1e17 fields;
  `range_start` of the first = 62^12 = 3226266762397899821056; last id 207159539): demoux 7,789, fleet 1,273.
- **Instant fields** (join `run_secs` ≤ 1 or absent): demoux 7,479, fleet 1,223. Explanation [D]: x = n / 62^12,
  leading digits ⌊x²⌋ and ⌊x³⌋ are both 1 for x < 2^(1/3) → 62^12 · 2^(1/3) = 4.06484e21 = field index 8,385; first
  real fields: fleet id 207072495 (index 8,385), demoux 207072501 [M]. Both 2 for x in [√2, 3^(1/3)): indices
  ≈ 13,364–14,268 [D]. Past the boundary, of 570 fields claimed so far 360 were real (310 + 50) [M]: 37 % instant.
- **Real fields** [M]: demoux n = 310, join `run_secs` median 56.2 (p10 47.2, p90 63.8, max 73.3), setup ≈ 6 s,
  slots 6, slices 14, 3,844 partitions, survivors median 7.57e11, checked 4.49e10; 61–69 real fields an hour.
  Fleet (RTX 4060, v3.4.7) n = 50: median 338.0 s (p10 285, p90 379); 10–11 an hour.
- **Estimate** [D]: frontier id 207073065 at 2026-11-15 03:59 UTC, 86,474 fields left; at 75 real fields an hour:
  30 days if 37 % stay instant, 41 days at 15 %.

## T26B.2 #263's CI failure: cubecl-opt drops same-value atomic stores in a block (2026-11-14 20:26–23:35 UTC, engineer resumed and the reviewer resumed; `T26B/CI-FAIL.md`, `T26B/REVIEW2.md`, `T26B/CUBECL-ISSUE-DRAFT.md`, `T26B/ci-fail/` (CI's log), `T26B/raw/ci/` (`dump/` modules, `box/` logs, `add_mini.py`, `stores.py`), `T26B/review2-box/` (per-tree comparison tables, modules, probe kernel); fork `pr/stride-queue-any-plane` ffcfcfc = 85fe64a + changelog number + merge of main 54d0aac + comment fix + 165192b (the fix) + a comment; boxes 60693354 and 60694347 (host m16641 refuses ssh keys; 0.19 h + 0.34 h), 60696216 (RTX 3080 host, 48 threads, Ubuntu 26.04 chroot with Mesa 26.0.8, 2.36 h, ~$0.29))

- **Symptom** [M]: CI's lavapipe job, SPIR-V step (llvmpipe LLVM 21.1.8, Mesa 26.0.8, ubuntu-26.04 runner), test
  `cubecl_queues_check_every_survivor_on_partly_filled_planes`: 7 of 32 runs stopped by the account with impossible
  values (b40 has 283 survivors: "3401", "182536111", "128849019 fewer"; "low words differ by 109 / 347"); twice in
  two CI runs. WGSL step 32 of 32, Metal passes, older Mesa (25.2.8) passed for author and reviewer.
- **Cause** [R][M]: `clear_queue_account` had unit 0 run four `store(0)` on a `SharedMemory<Atomic<u32>>` at indices
  0–3. cubecl-opt 0.10 `MergeSameExpressions` (`passes/expression_merge.rs` `check_op`, lines 111–145) replaces a
  later instruction of a basic block with a copy of an earlier one when their `operation`s are equal and operands
  immutable; `Atomic::store` keeps its target in the instruction's *output* (`cubecl-core` `atomic.rs` line 45), so
  two atomic stores of one value compare equal whatever they point at (I read both source places). The module kept
  one `OpAtomicStore` (counted in `raw/ci/dump/mini_MS.log`: 1 for four stores of 7, 4 for 7/8/9/10; WGSL 4 and 4).
  Account words 2–3 started with stale workgroup memory. Only cubecl-spirv runs the pass (cubecl-cpp: `shared_only`;
  WGSL: no cubecl-opt).
- **Class** (reviewer's probe kernel on Mesa 26.0.8, both compilers) [M]: lost in SPIR-V: several atomic stores of one
  value in one block (one array, two shared arrays, a runtime value, two global atomics, shared plus global, an
  unrolled loop). Kept: stores in separate blocks, plain stores, `fetch_add`, swap. A runtime index alone does not
  protect (argued from source, not run).
- **No survivor lost** [M]: a build that prints the account error and returns the hits anyway: 32 of 32 runs exact
  against the host mirror while the account fired (`is_ci4_1.log`). At bec91fd CI's suite failed 3 of 4 times on the
  box, once at cube 256; the test alone passed 5 of 5 (its own earlier launches leave the words at 0).
- **Exposure** [M]: atomic operations in the SPIR-V module against the WGSL module per kernel variant: main 54d0aac
  419 variants, the fix 425, `pr/top-slot-any-plane` ec6a43a 674, `pr/check-d` 1f41d64 623,
  `pr/join-prefilter-popcount-spirv` 408: **none missing**. (`pr/join-survivor-stage-512` and
  `pr/join-prefilter-shift-pow2` from source: no atomic operation added or moved.) The script flags all 16 pre-fix
  `niceonly_kernel` variants. On an RX 9070 XT the pre-fix PR could have failed stride-walk fields spuriously
  whenever workgroup memory was non-zero; no candidates lost. No RADV device was available (the module is the same
  on every device).
- **Fix** 165192b: units 0–3 clear one word each, a single store in a loop (cannot be merged; covers cubes of 1–3
  units; ordered by the first cube barrier). Verified on Mesa 26.0.8: the test 20 × 32 exact per compiler (author),
  5 × per compiler and CI's SPIR-V suite 3 × 28 of 28 (reviewer's own builds), fault tests, `just lint`; CUDA tests
  on the box's 3080. CI green on 165192b (25 pass).
- **Standing risk:** any future kernel that stores one value into two atomics in one block is silently miscompiled
  on the SPIR-V runtime (the 9070 XT); no CUDA or WGSL test shows it. Options put to the user: a rule in the kernel
  docs, a CI comparison of SPIR-V and WGSL atomic counts per kernel, the upstream report (draft ready).

## T26B.1 The stride walk's survivor queues without full-plane or lane-0 assumptions; PR #263 (2026-11-14 15:45–19:31 UTC, engineer and independent reviewer; `T26B/RESULTS.md`, `T26B/PR-BODY.md`, `T26B/REVIEW.md`, `T26B/raw/` (box logs, repro patches, host model, `ident_summary.txt`), `T26B/review-model/qmodel.py`, `T26B/review-box/`; fork `pr/stride-queue-any-plane` bf6cc8e = 85fe64a (one commit on main 41b4b40, 650 lines in `cubecl_backend.rs`) + the changelog number and a test comment; box 60665092, RTX 3080 at the host's 130 W cap, 3.78 h, ~$0.43)

- **Reproduced on main** (test-only cube size, one cube, b50 window with 30,449 survivors) [M]: RTX 3080, plane-scoped
  queue loses 1,064 / 5,072 / 2,958 survivors at cubes of 100 / 48 / 36 units; cube-scoped 1,217 / 10,152 / 3,382;
  lavapipe (both compilers) cube-scoped 1,217 / 0 / 3,382 (8-lane subgroups fill a 48-unit cube). No production launch
  does this (256-unit cubes are whole planes on CUDA, Metal, RADV). "No lane 0" and non-linear layouts cannot be
  shown on CUDA (CubeCL's lane id is `AbsolutePos % 32`): host model, main wrong in 36–100 % of launches per
  population, the fix in 0 of 12,000 (author) and 0 of 500 per population with interleaved memory operations
  (reviewer's own model; its two mutants fail almost every launch).
- **Fix:** ranks, counts and takes from the running lanes (ballot ≤ 32 lanes, one exclusive scan and one sum of a
  packed word wider); plane-scoped: each plane's lowest running lane reserves two slots per running lane once;
  cube-scoped: one atomic per plane per iteration on two alternating shared words (the serial walk over plane totals
  is gone); account = survivors queued − checked and the same for their low words, written only if non-zero, checked
  by the host in `read_niceonly_hits`.
- **Exactness** [M]: the new tests exact on CUDA (64 runs) and lavapipe (32 + 32); the reviewer's rebuilds are
  byte-identical to the author's; main + the test fails as stated (24 of 32 CUDA, 8 of 16 lavapipe per compiler);
  15 cube sizes on lavapipe 120 / 120 exact, three cubes per launch 120 / 120. **Review F1: the forced scan form on
  partly filled CUDA warps is undefined (CubeCL's CUDA scans read every lane): wrong in 24 of 60 plane-scoped runs at
  255 / 63 / 31 / 17 / 9 units, every one caught by the account; CUDA always takes the ballot form, exact at all 13
  one-cube sizes.** Review F3: on llvmpipe the account does not catch the plane-scoped queue's loss (its report
  relies on the cube barrier llvmpipe mishandles); production keeps that queue off on software rasterizers.
- **Speed, CUDA, stride walk forced, 130 W cap** [M]: 40 b54 fields of 1e13: plane-scoped 83.86 → 73.58 s (×1.14,
  median of 3; reviewer's own builds 81.4, 83.4 → 72.4, 72.4), cube-scoped 93.08 → 73.91 s (×1.26; reviewer 94.2 →
  73.6); scan form forced +0.6 % / −1.8 %; NiceMark stride-forced ×1.23 (one b58 msd-strong round of six at ×0.94,
  median ×1.02). **Under the cap main ran at 1,120–1,160 MHz and the fix at 1,380–1,415 MHz: part of the gain is
  clock; not measured at a default power limit, on a 64-lane device or on Metal.** The stride walk is the join's
  fallback in production, so this is not a search speed-up.
- Stands alone on main; with #251 / #260 only the changelog line conflicts.

## CPU2.2 The CPU skip walk as PR #262: review fixes, the real client at 42 and 8 threads, second review (2026-11-14 15:45–19:30 UTC, engineer and independent reviewer; `CPU2/PR-RESULTS.md`, `CPU2/PR-BODY.md`, `CPU2/PR-REVIEW.md`, `CPU2/raw-pr/` (`ab-summary.txt`, `nicemark-summary.txt`, box logs, scripts), `CPU2/review-pr/`; fork `pr/cpu-join-top-skip` 09f612b = 3ba5766 (one commit on main 41b4b40; same tree as `exp/cpu-top-skip-fixes` e2fe1f5) + the changelog number and two doc comments; box 60665025, 2× Xeon E5-2696 v4 container with a 42.24-CPU quota, 3.02 h, ~$0.35)

- **Real `nice_client`, main against the branch, interleaved, medians of 3 rounds** [M] (a local stand-in for the
  claim API; a measurement-only hook, identical in both, selects slices or partitions and prints the join's time):

  | work | threads | main s | branch s | speed-up | rounds |
  |---|---|---|---|---|---|
  | b62 1e17, slice 0 of 7, 3,844 partitions | 42 | 204.4 | 185.0 | **×1.105** | 1.112, 1.101, 1.103 |
  | b60 1e16, whole field | 42 | 207.2 | 191.7 | **×1.081** | 1.081, 1.079, 1.082 |
  | b62 1e17, partitions 0–1023 | 8 | 241.3 | 213.5 | ×1.130 | 1.164, 1.124, 1.148 |
  | b60 1e16, partitions 0–1023 | 8 | 262.1 | 237.5 | ×1.104 | 1.102, 1.114, 1.099 |
  | b64 1e17, slice 0 of 6 (1 round) | 42 | 816.6 | 806.3 | ×1.013 | |

  Counts identical in every run. The client keeps 75 % (b62) and 61 % (b60) of the one-thread harness's gain at 42
  threads; why was not measured.
- **Memory** [M]: peak RSS at 42 threads 360 → 706 MiB (b62), 382–389 → 745 (b60), 374 → 743 (b64): 8.5 MiB a thread;
  at 8 threads +33 MiB. After the join 196 MiB (main 242; without the free 577).
- **NiceMark CPU, 4 rounds, 42 threads** [M]: score ×1.003; scenarios ×0.993–×1.016 (bit-reversed partition order: no
  skip, no loss).
- **Second review** (`PR-REVIEW.md`): no code change needed. The broadcast free cannot run under the scratch's borrow
  (a thread takes a broadcast only when idle or blocked in a rayon call; `nice_common` does not depend on rayon;
  probe: 900 fields ending concurrently never panicked, one `rayon::join` under the borrow panicked at once); two
  fields' CPU joins never overlap in the client and a clear can only land between partitions (safe: lost skips).
  The morning's harness re-run on the final tree: run bound against big integers on 8.97 M certified evaluations, 0
  above the exact run; main against the branch byte-identical under disorderly schedules. Two more mutants of the
  carry rule fail the new test and pass five older ones. Body fixes B1 (mutant sentence), B2 (261 MiB) applied.
- **Against the bar:** ×1.105 at b62 on one slice of one field on one machine; b60 ×1.081; b64 nothing. Borderline
  for a change of this size; the body says so plainly. Opened on the user's instruction to open held PRs.
- **Process:** the engineer's NiceMark runs sent 80 `GET /ping` to the production API from the box (the benchmark's
  latency probe), against the brief. Nothing claimed or submitted. Briefs now say to point NiceMark at a closed port.

## CI1.1 The GPU image job on Ubuntu 26.04 runners; PR #261 (2026-11-14 11:25–16:30 UTC, director and a Sonnet reviewer; `CI1/PR-BODY.md`, `CI1/REVIEW.md`; fork `pr/ci-gpu-image-runner` 024cf43)

- `ubuntu-latest` gave Ubuntu 24.04 on 2026-11-13 and 26.04 (glibc 2.43) on 2026-11-14; "Build (amd64, GPU) + Push
  arch image" builds on the runner and copies into `nvidia/cuda:12.8.1-runtime-ubuntu24.04`: smoke test fails with
  `GLIBC_2.43 not found` (runs 43585489772, 43585477078 on #260). The CPU amd64 job (into Debian trixie, glibc
  2.41) passed on 26.04 only by which symbols its binary references. No other job copies a runner-built binary
  into an older image (release glibc binaries are built in `cross` containers, musl ones are static).
- Fix: both amd64 image jobs on `ubuntu-24.04`. #261's own run: both on ubuntu-24.04 images, smoke tests pass, 25
  checks green.

## T26.2 Review of the top-append fix; PR #260 (2026-11-14 10:08–10:28 UTC; `T26/REVIEW.md`, `T26/review-model/`; fork `pr/top-slot-any-plane` 9c27023 = f9a2501 + the changelog wording and number)

Independent review of f9a2501 (288 k tokens): **no defect in the code.** The reviewer's own model:
every population of an 8-lane plane exhaustively (3.95 M calls) and 80,000 random launches at
widths 8–64, including planes without lane 0, with holes, split across calls, and indices that
wrap the u32 sums: 0 wrong appends, 0 false alarms. On full planes main and the fix give the
same set of tops per group (3.36 M cases); only the order inside a group changes and nothing
reads it. Plane operations per backend re-read in CubeCL 0.10, naga 29 and cubecl-opt (the open
question about SPIR-V's uniformity marking is settled for this code). The account is computed
from the indices really written and the atomic's real return, on every production path; a
mismatch is a hard error. Cost re-derived from the raw logs (+0.23 % / +0.33 %); the
other-kernels-identical claim re-checked with the reviewer's own comparator.

Findings: the account is a count plus an index sum, so sum-preserving wrong appends pass (model:
0.6 % of the wrong launches of a 64-lane plane misreported as 32; a third word, the sum of
squares, would cut 342 undetected cases to 4): recommended, not required, listed under "Not in
this PR"; three body sentences and the changelog line overclaimed (fixed); **merge hazard with
#251:** both extend the `ran` array; if this lands first and the merge only bumps `RAN_WORDS`,
the two accounts share words and every batch fails loudly. Whichever lands second must name
every `ran` word in one place with a compile-time disjointness assert (`exp/integration-1114`
8bcee21 has the correct resolution for "#251 first"). PR #260 opened 10:28 UTC.

## T26.1 The FD top kernel's append without a lane-0 assumption; the four open PRs merged together (2026-11-14 05:46–10:07 UTC, agent; `T26/RESULTS.md`, `T26/PR-BODY.md`, `T26/raw/` (`repro/`, `model/`, `box/logs`, `box/out`, `box/ident`, `0001-top-slot-any-plane.patch`); fork `pr/top-slot-any-plane` f9a2501 (one commit on main 41b4b40) and `exp/integration-1114` (99b283a = main + #251 + #255 + #256 + #259; 8bcee21 = that + the fix); box 60601437, RTX 3080 at 260 W, 4.38 h, ~$0.49)

**Reproduction:** only `top_fd_kernel` uses `top_slot`. With a test-only switch that takes each
plane's lane 0 out of the call, main's `top_slot` on lavapipe (both compilers) goes wrong in 84
of 276 runs and loses 8.9 M of 13.0 M kept tops (b57 1e14: 110,484 kept, 36,057 counted): no
lane takes the plane's atomic, `grp_cnt` never counts the tops and they are written over other
records. On CUDA a partly filled warp is always lanes 0..r−1, so main is correct there, and a
lane 0 that sits out leaves CUDA's full-mask intrinsics undefined (the run hung). **So the loss
was shown with a test-only divergence on lavapipe, not on any production launch.** A host model
(random and exhaustive 8-lane populations) agrees.

**Fix (f9a2501):** the leader is the lowest kept lane among the lanes that run the call (ballot
form up to 32 lanes, scans over active lanes wider); one `fetch_add` per plane when its kept
tops share a group, one per kept lane when they straddle groups, as before; the number of plane
operations is unchanged. A per-batch account (tops written minus records reserved, and the same
for record indices mod 2^32) is summed per work group and checked by the host after every batch
and partition re-run (`ensure_appended`): a mismatch fails the field.

| field (RTX 3080, 260 W, interleaved, card at idle temperature before each run, counts identical) | main (median) | fix | change |
|---|---|---|---|
| b62 1e17 (3 and 4 spill-free rounds) | 67.27 s | 67.42 s | +0.23 % |
| b64 1e17 (5 rounds) | 138.03 s | 138.49 s | +0.33 % |

Exactness on the fix: the partly-filled-plane test with lane 0 out (552 runs per compiler on
lavapipe, 230 on CUDA), every CUDA and lavapipe test of `cubecl_join`, dense compares against
the CPU join at b60 1e16, b62 1e17, b64 1e17, 248 host tests, fmt and clippy under 1.100.0; the
generated CUDA and WGSL of every kernel except `top_fd_kernel` identical to main's. Not run: a
64-lane device, Metal, HIP.

**Integration of the four open PRs:** main + #251 + #255 + #256 + #259 (and the same plus the
fix) pass lint, host tests (254 / 255), every CUDA test, lavapipe with both compilers and the
dense compares with the same counts. Conflicts: the changelog (keep all lines in PR order);
`walk_pf_lean` (#255's shift-form digits, then #259's count-or-compare test unchanged); and
between #251 and the fix the `ran` array (#251's test-only smallest-take word is hard-coded at
`ran[STAGES_U32 + 3]` and must move behind the fix's two account words).

## CPU2.1 A skip walk for the CPU join's top certificates (2026-11-14 05:46–08:57 UTC, agent, ivory, one thread; `CPU2/RESULTS.md`, `CPU2/raw/` (`profile_*.txt`, `ab*-runs.txt`, `ab*-summary.txt`, test logs, `rayon-runs.txt`, `bitreversed-order.txt`); fork branches `exp/cpu-top-skip` (two commits) and `exp/cpu-top-skip-squashed` e0bf513 (one commit on main 41b4b40; 600 changed lines in `cpu_join.rs`, `cpu_top_fd.rs`, `client/src/main.rs`))

**Profile of the CPU join today** (main, three fields per base, three slices each, three
partitions per slice): the top phase is 45 % of a b62 1e17 partition (40–51 %), 39 % at b60 1e16
(31–54 %), 19 % at b64 1e17 (17–22 %); at b62: certificates 21 %, stepping 16 %, seeding 9 %.

**The rule:** when a certificate fails on a repeated digit at two certified positions, every
later block in which neither position's digit can have changed fails too; the number of
partitions that covers is bounded from below in f64 with margins, and each worker thread keeps
a "next partition to certify" per prefix, used only when its next partition closely follows the
previous one in the same join. Tests: 1.4e8 blocks inside computed runs re-certified (all fail);
passing tops identical to the unskipped walk on 268 small-base field shapes exhaustively and on
real fields at b57–b64; counts identical in every timed run.

| shape (one thread, `nice -n 19`, 6 interleaved rounds) | old (median) | new | gain |
|---|---|---|---|
| b60 1e16, 32 partitions | 49.36 s | 43.62 s | ×1.132 (1.118–1.139) |
| b62 1e17 slice 0, 32 partitions | 46.08 s | 40.41 s | ×1.140 (1.130–1.145) |
| b64 1e17 slice 0, 12 partitions | 59.77 s | 59.22 s | ×1.009 (1.002–1.015) |

At b64 the skip leaves 0.415 of the certificates but stepping and seeding dominate what is left.
The client needed one scratch per worker thread (rayon's `map_init` gives runs of 1–5 partitions
at 8 threads); NiceMark's bit-reversed partition order shows no gain and no loss (×1.02). Not
timed: more than two threads. **Verdict: clears the bar at b60 and b62, nothing at b64. A ready
branch, held: no PR slot, and CPU clients do none of the search today. Independent review
started (`CPU2/REVIEW-BRIEF.md`) because a wrong skip would lose candidates.**

## N21.3 The population-count prefilter test as PR #259: review and device verification (2026-11-13 16:22–17:41 UTC; `N21/PR/` (`PR-BODY.md`, `NOTES.md`, `REVIEW.md` with `review-pfcheck.rs`, `VERIFY.md`, `raw-verify/`); fork `pr/join-prefilter-popcount-spirv` 3b77370 = 760512c (the change, on main 41b4b40) + c53d99f (the compare form's statements in main's order) + the changelog number; box 60522271, RTX 3080 at 280 W, 0.81 h, ~$0.08)

Scope decision (director): the count form is compiled only on `wgpu<spirv>` (Vulkan through
CubeCL's SPIR-V compiler), the one configuration it was measured to help; CUDA, Metal and WGSL
keep the compares. Review: the reviewer's own exhaustive check (every digit 4-tuple below 64
against every relevant mask setting, 768,289,920 cases) finds 0 mismatches against the old form
as the kernel computes it. Verification on the box, branch c53d99f against main 41b4b40:

| what | result |
|---|---|
| CUDA source of every production kernel at b62 1e17 and b64 1e17, normalised | identical to main's |
| WGSL for naga (CI's lint dump, 14 shaders) | identical |
| SPIR-V kernels on lavapipe | only the join kernel differs (2,020 → 1,983 instructions, `OpBitCount` 2 → 6) |
| CUDA device tests of `cubecl_join` | 7 of 7 pass |
| CUDA dense compare against the CPU join, 8 partitions each | equal at b62 1e17 and b64 1e17 |
| lavapipe, SPIR-V compiler (count form) and naga (compares) | 8 of 8 pass each (5 run, 3 are opt-in) |
| one interleaved check on CUDA, b62 1e17 | branch 65.03 s, main 64.99 and 64.88 s, counts identical |

Lint and host tests pass under Rust 1.100.0 (main's new pin). PR #259 opened 17:41 UTC with the
RX 9070 XT numbers of N21.2 (×1.037 at b62 in three rounds, ×1.080 at b64 in one), stated as
measured on an experiment build on main + #255 + #256.

## N21.2 / CKF.3 Third demoux window: #251's device tests on the card, #251 against main, the walk-loop variants (2026-11-13 15:40–16:21 UTC, director, 41 of 60 minutes granted; `N21/WINDOW-RESULTS.md`, `N21/raw/demoux/` (55 files: `go.out`, `tests_C.log`, per-run `.log` and `.gpu`), driver `N21/raw/scripts/window13/go13.sh`; binaries C = fork `pr/check-d` 1f41d64, M = main a7a59c1, E = fork `exp/n21-walk-loop` 2d3e10d)

RX 9070 XT (RADV, wgpu with CubeCL's SPIR-V compiler), production client stopped by the user;
every timed run 99–100 % busy, 302–305 W, 3.00–3.17 GHz, counts identical per field.

**#251's fixed head on the card: all 10 wgpu device tests of `cubecl_join` pass**, including the
check counts (1,168,717 list entries over 22 shapes) and the partly-filled-plane test, which on
this card's 64-lane planes ran takes of 36 and 48 lanes in the scan form with every entry
checked once. **The path that had never run on 64-lane hardware has now run there.**

| #251 fixed head against main | main (s) | head (s) | gain |
|---|---|---|---|
| b62 1e17 (2 rounds) | 72.74, 73.33 | 64.94, 65.09 | ×1.120, ×1.127 |
| b60 1e16 (2 rounds) | 13.05, 12.99 | 11.56, 11.60 | ×1.129, ×1.120 |
| b64 1e17 (1 round) | 136.51 | 120.31 | ×1.135 |

| walk-loop variants (base = main + #255 + #256) | base (s) | population-count test | + cheaper pop |
|---|---|---|---|
| b62 1e17, 3 rotated rounds | 68.34, 68.58, 68.71 | ×1.040, ×1.034, ×1.037 → **×1.037** | ×1.045, ×1.049, ×1.050 → **×1.049** |
| b64 1e17 | 117.80, 117.66 | **×1.080** (1 round) | **×1.100, ×1.097** (2 rounds) |

The instruction-count estimate (×1.03–1.05) held at b62 and was beaten at b64, where the
prefilter is a larger share and #255 has already removed its multiplies. #255 and #256 together
are ×1.07 at b62 and ×1.16 at b64 on this card (main against the variants' base, same hour;
derived). **Verdicts: #251 verified on the card; the population-count test is a PR candidate
(×1.08 at the base that matters, ×1.037 at b62); the cheaper pop adds ×1.01–1.02 and stays a
ready follow-up.** Window closed at 16:21 UTC: workspace removed, watchdog stopped by PID,
nothing of mine left, one ntfy sent.

## CKF.2 The review's fixes on PR #251 (2026-11-13 12:55–13:25 UTC, agent; `CKF/REVIEW.md` (the independent review, with `CKF/review-model/`), `CKF/RESULTS.md` §7, `CKF/PR-BODY.md`, `CKF/raw/box2/`; fork `pr/check-d` 1f41d64 on 8d11e0b; box 60499346, RTX 3080, 0.54 h, ~$0.06; an earlier box, 60478814, was lost to the 09:47 outage)

Review of 8d11e0b: the hand-out is complete and non-overlapping by construction in both forms
(the reviewer's own random and exhaustive models: 0 wrong hand-outs; 9,244 deliberately broken
runs, none passes the host's count and index-sum check); the plane operations mean what the fix
needs on CUDA, WGSL, SPIR-V and Metal (read in CubeCL 0.10's sources); `ensure_checked` runs on
every production path and a mismatch is a hard error. Findings fixed in 1f41d64, tests only:
a host unit test of the comparison (`check_complete`: exact, one skipped, one doubled for
another, the sum's wrap mod 2^32, the largest list), a device test mode in which entry 1 is
checked as entry 0 (count right, sum one short: "…sum to 9590 (mod 2^32), not 9591"), and the
partly-filled test now records its smallest take (4 lanes at 100 threads, 16 at 48, 32 at 256 on
CUDA; **lavapipe also shows takes of 4 lanes**, so it does run partly filled subgroups; why the
old kernel still checked every entry there was not investigated). The production kernels of
1f41d64 and 8d11e0b are identical after normalising CubeCL's variable numbering (CUDA sources of
five kernels; all 14 WGSL shaders), so no speed runs were repeated. CUDA and lavapipe (both
compilers) device tests, 253 host tests, fmt and clippy pass. PR body replaced with
`CKF/PR-BODY.md` plus a paragraph on what a wgpu device should expect.

## N21.1 A leaner walk and prefilter loop: exact variants, CUDA A/B, ACO instruction counts (2026-11-13 05:50–09:47 UTC, agent, cut off by a harness outage while finishing the write-up; `N21/RESULTS.md`, `N21/WINDOW-PLAN.md`, `N21/raw/` (`ab_table.txt`, `aco_table.txt`, box logs, dumps, `scripts/window/`); fork branches `exp/n21-walk-loop` (switches, base = main a7a59c1 + #255 + #256), candidates `exp/n21-popcount-test-wgpu` 3a4899e and `exp/n21-ffs-pop` be24d18, each one commit on main; box 60456234, RTX 3080 at 180 W, 7 h TTL, ~$0.84)

The loop today (b62): on ACO for GFX1201 a walk round in which no lane passes is 59 instructions
(52 ALU: 35 vector, 14 scalar, 3 shared-memory), plus 23 when a lane passes; on NVIDIA 42 SASS.
Variants as comptime switches of one binary; the two that matter: **M**, the four-digit test as
one population count (`popcount(A & !seen) == 4`, a set identity: the four digits are distinct
and unseen iff that count is 4), and **P**, popping the next set bit without `trailing_zeros`'
zero case.

| | ACO, ALU instructions per no-pass round | RTX 3080 b62 1e17 (4 rounds) | b60 1e16 (3) | b64 1e17 (3) |
|---|---|---|---|---|
| today | 52 | 78.7 s | 14.75 s | 160.4 s |
| M | 44 (−8) | | | |
| P + M | 42 (−10) | ×0.989 | ×0.987 | ×0.981 |
| P + M + B (b64 bit field) | 40 at b64 (−12) | ×0.989 | ×0.987 | ×0.980 |
| P + M + D (append in a second walk) | 44, the 16-instruction pass path moved out | ×0.967 | ×0.980 | ×0.951 |

Exact: an argument for every input per variant, host tests (exhaustive four-tuples over bases
10–64 for M), dense compares against the CPU join on CUDA at b60 1e16, b62 1e17 and b64 1e17,
lavapipe 8/8 with both compilers, for every switch and for both candidate binaries. **On NVIDIA
nothing gains (M costs four more SASS instructions per round there), so the candidate applies M on
every runtime but CUDA and leaves CUDA's kernel unchanged.** For the RX 9070 XT only counts
exist: at N17's price of about half a percent of a field per instruction, P + M is ×1.03–1.05
[estimate]. **Kill criterion: not met on the count (−10 ≥ 8), so the lead stays open, but its
gain on the one card it is for is unmeasured.** A 30-minute window plan with tested scripts is
in `N21/WINDOW-PLAN.md`.

## CKF.1 PR #251's check kernel on partly filled planes: reproduced, fixed, verified (2026-11-13 06:32–09:15 UTC, agent; `CKF/RESULTS.md`, `CKF/PR-BODY-DELTA.md`, `CKF/raw/` (`repro/make_repro.py`, `0001-fix.patch`, box logs and outputs); fork `pr/check-d` 8d11e0b on bc9d87c; box 60460107, RTX 3080 at 180 W, 2.89 h, ~$0.31)

**Reproduced on a real device:** bc9d87c's check kernel launched in count mode on one CUDA
block of 100 threads (a 4-lane last warp) or 48 threads (a 16-lane warp) skips entries: 34,296 of
218,772 over seven shapes, with the work counter ending where full warps would put it. Not
reproducible on lavapipe (its last subgroup runs all 8 lanes). Production's 256-thread blocks are
full on CUDA; this is what a partly filled Vulkan subgroup would do. (CubeCL 0.10's CUDA and HIP
backends compute the lane as position mod `PLANE_DIM`, so blocks that are not a multiple of 32
get wrong lanes after the first block: an upstream CubeCL defect, test-only for us.)

**Fix (8d11e0b):** `take_entries` lets the lanes that run a take decide it: with planes of at
most 32 lanes one ballot gives the lanes, their count, each lane's rank and the leader (lowest
set bit), whose `fetch_add(count)` reaches the others by a shuffle from its lane; with wider
planes an exclusive scan and a sum over the active lanes. Nothing depends on `PLANE_DIM` or on
lane 0. The kernel also counts the entries it checked and sums their indices; the host
(`ensure_checked`) compares both with the list after every check launch and fails the field on
a mismatch (an error, not a retry; nothing is submitted).

| field (RTX 3080, 180 W, interleaved, cooled before each run, counts identical) | PR head bc9d87c | fix 8d11e0b | fix against PR head | fix against main a7a59c1 |
|---|---|---|---|---|
| b62 1e17 | 71.97 s | 72.03 s | +0.09 % | ×1.084 |
| b60 1e16 (two fields, seconds per field) | 9.197 | 9.216 | +0.21 % | ×1.094 |
| b64 1e17 | 149.73 | 149.39 | −0.23 % | ×1.060 |

Exactness on the fix: the partly-filled regression test (84 runs on CUDA; both forms at 100, 48
and 256 threads on lavapipe with WGSL and SPIR-V); the check's count, gated and probe modes
(1,168,717 list entries, 22 shapes) on CUDA in ballot and forced scan form and on lavapipe; dense
compares against the CPU join at b60 1e16, b62 1e17, b64 1e17; the full wgpu suite on lavapipe
with both compilers; a skip-one-entry test mode makes `run_field` fail with "checked 138 of the
139 survivors". **Not run on real hardware: the scan form on 64-lane planes (the RX 9070 XT's
path), Metal, HIP.** The check kernel's registers rose from 39 to 47 at b62/b64 with no effect
at field level. CI on 8d11e0b: 24 pass, 1 fail (the Windows job lost its network connection
while installing the toolchain; tests and the GPU build of the same job passed).

**Same assumption on main, not fixed here:** `top_slot` (the top kernels' append) broadcasts
lane 0's group and lets only lane 0 take the atomic (verified by reading). A Vulkan plane
without an active lane 0 would overwrite tops. 256-thread groups give full planes on every
device in production today.

## N6.1 Can the join test fewer top certificates? Exact counts on the CPU (2026-11-13 05:50–06:47 UTC, agent, ivory, two threads; `N6/RESULTS.md`, `N6/raw/` (`main_b{60,62,64}_s{1,2}.log`, `summary_b*.txt`, `analyze.py`, `run_main.sh`); fork branch `exp/n6-top-counts` 21908a7 (`common/src/overlap_join/n6.rs`, `common/examples/n6_top_counts.rs`))

Sample per base: two seeds × 48 field locations stratified over the base × 25 random b^6 blocks,
every layer prefix at all b² partitions: 1.56e8 (b60 1e16), 1.25e8 (b62 1e17), 1.31e8 (b64 1e17)
pair tests; seeds agree within 0.003 on every ratio; the study's certificate matches
`Base::cert` on 5.9e7 checks; no scheme rejected a passing pair in 4.1e8.

A test certifies 16–19 leading digits of n² and n³, of which the parent prefix already fixed
12–15; the pair adds about two per power and fails when one repeats (98 % of failures; 85–87 %
against a parent digit). Failures run along the partition axis (P(fail | previous fails) 0.94–0.96;
64–70 % of failing pairs sit in runs of ≥ 128 partitions) and are independent across sibling
prefixes.

| b60 / b62 / b64 | |
|---|---|
| pairs passing | 0.349 / 0.325 / 0.312 |
| fewest tests any exact test-and-skip order needs, ÷ today's | 0.373 / 0.357 / 0.351 |
| best GPU-shaped scheme (pass 1 certifies groups of 16–32 partitions per prefix, then today's kernel on what is left), cost ÷ today's, group test priced at 1.8 steps | 0.52–0.55 / 0.58–0.60 / 0.57–0.59 |
| the same with a passing pair's append priced at 0.2 of a test | — / 0.61–0.63 / 0.59–0.61 |
| a skip walk per thread (CPU-shaped) | 0.40 / 0.42 / 0.43 |
| a skip walk with 32 lanes in lockstep | 0.98 / 1.14 / 1.18 |

**At field level (derived, GPU prices assumed): ≈ ×1.09 at b62 and b60 (top share 22 % and
18.5 %), ≈ ×1.035 at b64 (top share 8.4 % since #254).** The kill line (≥ 40 % of the top work
removed at b62 and b64) is met only at the most favourable pricing, by 0–3 points. **Verdict:
parked, not prototyped**: the hoped-for ÷5 does not exist (the floor is ÷2.8), a two-kernel
restructuring buys ×1.09 for the two months of base 62 and ×1.035 for base 64.

## T2.4 Soundness audit of the GPU join: can a candidate be lost unnoticed? (2026-11-13 05:50–06:25 UTC, agent, no device; `T2/SOUNDNESS.md`, `T2/models/` (`stage_model.py`, `plane_models.py`, `prefilter_chain.py`, two audit test patches and their outputs); main a7a59c1 and fork heads `pr/check-d` bc9d87c, `pr/join-prefilter-shift-pow2` 42d2afd, `pr/join-survivor-stage-512` 0f6794a)

**No path found that loses a candidate in production today.** Rests on: a full read of kernels and
host against five headings (buffers and counters, concurrency, rejecting filters, device
failures, bookkeeping); a model of the survivor stage and flush (0 of 900 random schedules lose
or duplicate on main's protocol and on the 512-entry stage; the pre-#222 protocol fails 36 of
900, so the model sees that class); a big-integer mirror of the per-pair digit chain at the
production shape (0 mismatches on 42,712 n over the 20 bases 40–64 with a band; three single
mutations give 404–4,646); two audit tests (every 32-bit index product at the planner's largest
layouts < 2^30; 1,400 pruned top-layer prefixes have no certified child among 5.3e6); the
repository's certificate and CPU-join reference tests on real b58–64 tops and b42–64 fields.

Gaps, by severity:

| # | where | what | status |
|---|---|---|---|
| 1 | production, by design | a device that runs every work group but computes wrongly is not detected (`ensure_ran` sees only groups that did not finish); #222 and the Metal miscompile were of this kind. The join's two counters are exact functions of the field, so a known-answer check is cheap: NiceMark records them on every box and compares them with nothing | a proposal for the user (a feature, not built) |
| 2 | **`pr/check-d` (PR #251) only** | **the new check kernel hands out `PLANE_DIM` entries per plane leader and lane i takes entry `cur + i`: a plane with fewer active lanes skips entries silently** (model: 31 of 32 lanes leaves 3,125 of 100,000 unchecked). Full planes are guaranteed on CUDA and Metal, not on Vulkan (wgpu does not request them) | **confirmed by my own reading of the kernel; fix in progress (CKF)** |
| 3 | theoretical | the survivor-list overflow detector is a 32-bit counter that could wrap at ≥ 2^32 prefilter survivors in one batch (measured densities are 30–100× below) | hardening idea |
| 4 | loud, not silent | the top stage's grid can reach 65,536 groups in x at a 4 GiB wgpu budget if every prefix of a slice were certified | note |
| 5 | note | `top_slot`'s ballot form trusts the runtime's reported plane width; CI no longer exercises the scan form that 64-lane devices use | a test idea |

Not checkable without a device: that each kernel computes what its model computes on CUDA,
RDNA4 and the M4; the scan form of `top_slot`; whether any fleet device runs partial planes.

## T2.5 Realized gain of main a7a59c1 on demoux, from telemetry (2026-11-13, director, public API; `../2026-11-fresh-eyes/realized_1113.py`, `recent_niceonly_1113.json`, `demoux_launches_1112.json`)

`uv run --with numpy python realized_1113.py`. demoux, b60 1e16, two fields in flight: 8,232
non-empty fields on c0c357a (11-11 03:37 → 11-12 15:12 UTC) and 3,283 on a7a59c1 (from 11-12
17:20 UTC). Within a plan group (same launch count) join seconds against survivors is a line;
the builds' lines are compared at the group's pooled median survivors, bootstrap 95 %.

| launches per field | fields old / new (clean hours) | seconds old → new | gain |
|---|---|---|---|
| 1,350 | 3,831 / 808 | 12.87 → 12.52 | ×1.028 [1.025, 1.030] |
| 1,120 | 1,017 / 200 | 12.69 → 12.30 | ×1.031 [1.027, 1.035] |
| 1,170 | 781 / 168 | 12.90 → 12.48 | ×1.034 [1.030, 1.038] |
| 1,080 | 287 / 77 | 9.92 → 9.67 | ×1.026 [1.015, 1.037] |

**×1.029 weighted** (#250 on this card; #252–#254 do not act at b60 on a GPU). "Clean hours" = an
hour whose 1,350-launch fields have a 90th percentile of join seconds under 15 s: in seven hours
of 11-12 (local 15–18 and 20–22) the card was shared with another load and the join seconds
doubled (22–25 s), which makes the unfiltered comparison read ×0.843. **Rule for the future:
filter shared-card hours before reading a realized gain.**

## T2.3 Sampled exact re-verification of nice-only submissions by device and build, bases 58 and 60 (2026-11-12 15:41–21:46 UTC, agent; `T2/AUDIT.md`, `T2/raw/` (census, `sample.json`, queues, `compare.txt`, `cell_table.md`, `dup_rule.txt`, `pre222_only.txt`, `proof_hosts_block.txt`, `box/`, `box2/`); boxes 60374124 (went offline at 18:03, 2.68 h) and 60389955 (3.46 h), RTX 3080, ~$0.71 together)

Mechanism: the real client of each build, compiled from its commit, against a local stub of the
claim and submit endpoints; the production hosts mapped to 127.0.0.1 on each box and proven
unreachable before any client ran; the census from ivory by bounded id ranges. Validation: current
main reproduces demoux's counters exactly on 59/59 b58 and 149/149 b60 fields and the M4's on 20/20.

Census: b58 93,573 fields, all searched; b60 162,076 fields, 90.2 % searched; 11,473 submissions
disqualified (the M4 set). Counters (`survivors`, `checked`) are exact and repeatable only from
#236 on; older builds move stage overruns from one counter to the other run by run, so there
the audit compares the conserved combination survivors + checked ÷ (1 − pass rate) with a
tolerance that grows with the overrun (for 8bd154b / 9bde4a8 against main's exact counts; a loss
below ≈ 1e-5 of a heavily overrun field could hide there).

**Re-runs: 0 mismatches in 1,662 comparisons** (1,100 same old build, 328 exact, 234 against
main's counts). 95 % upper bound on a cell's per-field disagreement rate:

| | ≤ 2.1 % | ≤ 5.1 % | 9.5–14 % | weaker or not checked |
|---|---|---|---|---|
| b58, share of the range | 74.1 % | 22.0 % | 0.85 % (to 45 %) | 0.8 % (3 fields); M4 0.27 % not run; **Anvil 2.03 %: no telemetry, not checkable** |
| b60, share of the range | 46.0 % | 32.6 % | 14.3 % | 5.5 %; 9.8 % of the base not searched yet |

**Census finding (not a random sample): 3 of 11,087 same-build pairs of pre-#236 submissions
break the conserved quantity, all v3.4.6 (9a4f740) at b60, all with surplus checks:** field
206943130, GTX 1080, +5.4 M checks (3.3e-5 of the field's survivors); 206950836, TITAN Xp,
+2.35 M (2.8e-5); 206956667, RX 9070 XT, +9,990 (1.3e-6; that run also retried 16 partitions).
In each pair the other submission agrees with a same-build re-run on the 3080 (director's own
API lookups confirm the three pairs). Reading: the #222 flush race fired outside Apple at about
1.4e-4 per submission. Per #222 an event can also overwrite list entries, which counts cannot
show. **Fields with only a pre-#222 submission: 89,158 at b58 (95.3 % of the range) and 64,590
at b60 (39.9 %).** If an event loses as many entries as it duplicates, the expected lost share
of those bases' candidates is ≈ 1.4e-4 × 3e-5 ≈ 4e-9 [derived, assumption stated]. Nothing was
changed, re-queued or reported anywhere.

## PRP.1 The 512-entry survivor stage and the base-64 prefilter shifts as branches on main: exactness and CUDA regression (2026-11-12 17:13–20:45 UTC, agent; `PRP/RESULTS.md`, `PRP/PR-BODY-stage.md`, `PRP/PR-BODY-shift.md`, `PRP/raw/` (`ab_table.txt`, `nm_table.txt`, box logs, scripts); fork branches `pr/join-survivor-stage-512` 0d84d0a and `pr/join-prefilter-shift-pow2` 93a7ef6, each one commit on main a7a59c1; box 60383994, RTX 3080 at 320 W, 3.53 h, ~$0.42)

M = main, S = stage 512 / flush 256, F = shift form. Four rotated rounds, counts identical in
every run, each run started at ≤ 60 °C (the card throttles when runs are back to back: the first
A/B attempt was discarded for that), register variant recorded per process.

| field (main ÷ branch, median of 4) | S | F |
|---|---|---|
| b62 1e17 | ×1.000 | ×0.997 (same code as main: A/A) |
| b60 1e16 | ×0.998 | ×1.000 (A/A) |
| b64 1e17 (card in thermal slowdown on both sides) | ×0.997 | **×1.019** (1.012, 1.013, 1.024, 1.036) |
| b64 1e16 × 2 | ×1.000 | **×1.016** (1.016, 1.011, 1.017, 1.020) |
| NiceMark score, 4 rounds | ×0.999 (lowest scenario round 0.987) | ×1.002 (no b64 scenario: A/A) |

Exactness: dense compares against the CPU join pass (S: b60 1e16 48 partitions, b62 1e17 32; F:
b64 1e16 48, b64 1e17 32); CUDA device suite 7/7 for both (F's first run failed on a buffer
allocation while other jobs held the card's memory; alone 7/7); lavapipe 8/8 with naga and with
SPIR-V for S, F and M; host tests 247 / 248. **Stage overflow:** a throwaway build with a 16-entry
stage sends 124 M of 135 M checked pairs (b60) down the direct path and the counts still equal
the CPU join's; at 512 / 256 the direct path takes 93,908 pairs at b60, 0 at b62, 79 at b64.
**F at other bases:** the canonicalised CUDA source of all kernels at b58, b60, b62 is identical
to main's; the b64 join kernel differs in 12 lines (the multiplies became shifts). The CPU
join's prefilter was left alone (its base is a runtime value; a shift form there was 3.5 %
slower).

## N17.1 The RX 9070 XT at its operating point: profile by doubling, the tunings in three rounds, base 64 (2026-11-12 15:28–17:09 UTC, director, second demoux window, 101 of 120 minutes; `N16/raw/demoux/` (193 files), `N16/raw/demoux_analysis.txt`, scripts `N16/raw/scripts/go_dir1.sh`, `go_dir2.sh`, `go_dir3.sh`, `chain_geox.sh`, `modes.sh`; binaries: N16 = fork `exp/n16-join-base` 32e9e19, P = `exp/n20-mul-probe` f049415, M = main a7a59c1, D = `exp/n14-wgpu-dense-plan-v2` bb58878)

`python3 -I N16/raw/scripts/analyze.py N16/raw/demoux 3150 300`. Production's build path
(`--features gpu,cubecl-spirv`), production client stopped by the user, every run unprofiled,
99–100 % busy at 303–304 W and 3.03–3.19 GHz, counts exact in every exact mode. Base spread
within a chain 0.0–0.8 % (1.2 % in the first chain, whose first run was the fastest).

**Profile by doubling** (a part executed twice at full load; share = Δ seconds ÷ base):

| part | 9070 XT b62 1e17 (73.5 s) | RTX 3080 b62 | 9070 XT b64 1e17 (151.6 s) | RTX 3080 b64 |
|---|---|---|---|---|
| prefilter | **25.9 %** (0.68 ps per pair) | 15.9 % (0.35) | **30.4 %** | 20.8 % |
| check kernel (main's of 11-09) | **16.3 %** | 11.3 % | **17.5 %** | 11.0 % |
| AND | 11.1 % | 14.6 % | 10.5 % | 14.6 % |
| walk rounds | 6.1 % | 9.1 % | 8.0 % | 12.6 % |
| transposed copy | 0.9 % | 4.6 % | | |
| batch loads, entry-wave loads, barriers | −0.2 %, −0.5 %, +0.1 % | 1.4 %, 0.0 %, 0.1 % | | |

Removal, unprofiled, b60 1e16 (13.10 s; clocks 2.8–3.2 GHz in these 4–7 s runs): prefilter 27.6 %,
stage + check 19.3 %, AND 11.6 %, walk 5.6 %, entry waves and below 5.3 %; dispatch only 4.0 s.
The per-phase profile mode costs +17.9 % here (86 % busy). **Verdict: NVIDIA's profile with a
prefilter and a check that cost ≈ 2× per pair; the fixed per-batch parts are ≈ 1 %. N16's
premise is dead for good.**

**Tunings, three rotated rounds each** (tree E + switches; ÷ the round's own base):

| variant | b62 1e17 | b60 1e16 | b64 1e17 (1 round) | RTX 3080 (N16.1) |
|---|---|---|---|---|
| survivor stage 512 entries, flush at 256 (`sc512`) | ×1.055, 1.056, 1.060 → **×1.056** | ×1.057, 1.056, 1.056 → **×1.056** | ×1.062 (stage 256) | ×0.999 b60, ×0.994 b62 |
| denser plan (`vram`) | ×1.032, 1.035, 1.036 → ×1.035 | ×1.045, 1.047, 1.038 → ×1.045 | no-op on tree E (FD off there) | already on |
| stage 512 + `TOP_CAP` 128 + denser plan (`all3`) | ×1.111, 1.114, 1.123 → **×1.114** | ×1.134, 1.139, 1.139 → **×1.139** | ×1.080 (= stage + `TOP_CAP`) | — |

One-round screen at b60 (base 13.08 s): stage 512 / 256 / 128 ×1.063 / 1.048 / 1.054; `TOP_CAP`
128 ×1.054; stage 512 + `TOP_CAP` 128 ×1.085; stage 256 + denser plan ×1.103; work group 128 /
64 threads ×0.83 / ×0.64 (H2 dead); seconds = 11.83 + 0.87 ms × batches (1, 2, 4 partitions per
launch). b64 1e17 screen (base 150.33 s): stage 256 ×1.062, stage 512 + `TOP_CAP` 128 ×1.075.
**After the stage, `TOP_CAP` 128 adds only ×1.01–1.03 and needs a per-device value.**

**The denser plan behind its device rule, on today's main** (M a7a59c1 against D bb58878, one
round): the rule engages on RADV (625 against 1,350 batches at b60, 4,458 against 7,959 at b62,
3,944 against 7,076 at b64); **b60 ×1.053, b62 ×1.045, b64 ×1.004** (135.23 → 134.70 s).

**Base 64, the prefilter's two digits as shifts** (`pfsh`, exact identity at b = 2^6, binary P):
150.16 → 142.90 s, **×1.051**, counts identical (one round). Today's main at b64 1e17: 135.23 s
(tree E without #254: 150.2–151.6 s, so #254 is ×1.11–1.12 on this card).

**Multiply probe** (binary P, b62, one round; four extra operations per walked pair): additions
+5.7 %, two 32-bit low + two 32-bit high multiplies +6.9 %, the same with 24-bit-masked operands
+4.3 % (the driver's dump shows the two low multiplies became `v_mul_u32_u24`, the high ones stayed
32-bit). **Not resolved: the variants differ by less than a single round's layout noise; what the
probe does show is that eight or nine extra instructions in the walk loop cost 4–7 % of a
field on this card.**

## N16.1 A harness for the 9070 XT's profile; the RTX 3080 by doubling and by removal; what ACO generates (2026-11-12, agent; `N16/RESULTS.md`, `N16/WINDOW-PLAN.md`, `N16/raw/` (`sorted/` = the tables' logs, `scripts/`, `taskA.txt`, `taskC.txt`, `box/spv_dumps.tar.zst`); fork branches `exp/n16-join-base` 32e9e19 (from 44eee52) and `exp/n14-wgpu-dense-plan` 464be8b (on main 5b1d627); box 60317813, RTX 3080 at 280 W on a Ryzen 5 5600X, 3.59 h, $0.47; box 60315324 unusable, 0.44 h, $0.05)

`python3 -I N16/raw/scripts/analyze.py N16/raw/sorted` prints every row with clock, power, busy % and
counts (re-run by the director: tables reproduce; every row at 1,740–1,935 MHz and 277–280 W).

**The 9070 XT's profile from N13's logs, bounded** (`N16/raw/scripts/taskA.py`; J = differences of each
mode's own join timer, JS = the same scaled by the run's top phase; the truth lies between), b62 1e17:
base 7–13 % (0.20–0.38 ps per pair; 3080 0.26), AND 12–19 %, walk 5–6 %, **prefilter 15–28 %**,
survivor path 21–35 %, check 17 %, top 22 %. (N13.2's single figures are the JS end of each range.)

**RTX 3080 at 280 W, CUDA, unprofiled; "doubling" = the part executed twice at full load, counts
exact, cost = Δ seconds ÷ base** (b62 1e17 at 0.45, base 61.97 s, 2 rounds; b64 1e17 at 0.55, base
143.12 s, 2 rounds):

| part | b62 1e17 | b64 1e17 | by removal at b62 (unprofiled) | L51 (180 W, removal) |
|---|---|---|---|---|
| prefilter | 15.9 % | 20.8 % | walk + prefilter 28.4 % | 19.8 % |
| AND | 14.6 % | 14.6 % | 16.6 % | 14.9 % |
| check kernel | 11.3 % | 11.0 % | stage + check 12.2 % | 12.0 % |
| walk rounds | 9.1 % | 12.6 % | (above) | 9.2 % |
| transposed copy | 4.6 % | | | (base 10.9 %) |
| batch loads / entry-wave loads (cached second read: lower bounds) | 1.4 % / 0.0 % | | | |
| barriers (6 more per item and batch) | 0.1 % | | | |

The two instruments agree within 1–3 points, and with L51. **On the 3080 the clock stays or rises
in the light modes** (z 1,740, a 1,725, p 1,800 MHz against c's 1,740–1,770, all at 279 W): L51's
and B64's NVIDIA shares stand. Profiled mode costs +3.2 % there and keeps its clock.

**Launches on CUDA** (`NICE_EXP_HOSTACC`, `NICE_EXP_SLOTS`): seconds = 11.03 + 0.78 ms × batches at
b60 1e16 (7 runs), 59.6 + 0.84 ms × batches at b62 1e17 (4 runs). Every launch fence completes
inside `client.sync()` (0 of 2,615 pending); host time in `launch_batch` 0.92–1.00 ms per batch at
b62 (2.4–2.6 s, ≈ 4 % of the field, nearly all in CubeCL's flush), 0.2 ms at b60 and b64. Whether
that is GPU idle time is the agent's reading, not measured (busy reads 99 % at b62, 92 % at one
partition per launch): **estimate only, ≤ ×1.04 on NVIDIA.**

**Geometry and occupancy on CUDA (exact, b60 1e16 / b62 1e17):** `TOP_CAP` 128 +3.1–4.3 % / +3.5 %
slower; survivor stage 512 or 256 entries +0.1 % / +0.6 % (neutral); both +3.2 % / +2.4 %; work
group 128 +9–12 %, 64 +31–38 %; top-append ballot forms within ±1 %.

**What ACO (Mesa 25.2.7, null GFX1201 device, CubeCL's SPIR-V compiled with a small pipeline
program) generates for the join kernel:** wave64; 1,357 instructions; no spills, clamps or emulated
64-bit; 16 barriers (0 at a 64-thread work group); **18.9 KiB of LDS per work group, which caps
occupancy at 12 waves per SIMD (ACO's estimate)**; `TOP_CAP` 128 → 13.8 KiB, 18 waves; stage 512 →
14.8 KiB, 16; stage 256 → 12.8 KiB, 18; `TOP_CAP` 128 + stage 512 → 9.7 KiB, 24. The transposed
AND waits on four LDS loads per digit (latency-bound unless enough waves hide it). A walk round
with the prefilter is ≈ 113 instructions per entry slot (≈ 66 on NVIDIA). The FD top append's
scans already compile to a ballot. **Hypothesis this gives (not measured on the card): `TOP_CAP`
128's ×1.04–1.05 there is occupancy, so a smaller survivor stage, neutral on NVIDIA, should win
there too.**

**Task D** (`exp/n14-wgpu-dense-plan` 464be8b): the denser plan for a wgpu adapter reported as
`DiscreteGpu`, not a software rasterizer by name, budget ≤ 2 GiB. wgpu exposes no memory size, so
this is a class rule: it cannot tell a 4 GB discrete card from a 16 GB one. 11-case unit test,
fmt, clippy, 7 lavapipe device tests pass; on CUDA both binaries take the denser plan (A/A
×0.98–1.02).

**Validation of the harness:** dense compare against the CPU join for every exact mode on CUDA
(b60 1e16: 23 modes; b62 1e17: 15) and on lavapipe with the SPIR-V compiler (22 of 23; `wsync` is
not run by lavapipe and fails its dispatch check instead of miscounting). `go_window.sh` dry-run
twice on the box, the second from a fresh clone at the final head (builds 167 / 168 / 166 s at
`-j 8` on a 5600X); `END_AT` and the stop file tested.

## T2.2 Can production telemetry bound a per-launch cost on demoux? (2026-11-12, director, public API; `../2026-11-fresh-eyes/launch_regression.py`, `demoux_launches_1112.json` (6,567 demoux nice-only fields, 11-11 03:37 → 11-12 00:53 local, build c0c357a, b60 1e16, two fields in flight))

`uv run --with numpy python launch_regression.py`. 8.7 % of the fields are empty (0 launches,
1 ms). Non-empty: median join 12.15 s, 1,170 launches, 9.9 ms per launch; plans of 4, 5, 6, 7, 8
and 16 partitions per launch occur. `run_secs = a + α·survivors + γ·launches`: γ = 2.64 ± 0.04 ms
per launch (R² 0.975), which would be 28 % of a 1,350-launch field; but corr(survivors, launches)
= 0.85, the plan follows the field's density, and the per-group lines are not monotone in the
launch count (at 1.5e11 survivors: 10.9 s at 1,350 launches, 11.1–11.2 s at 1,120–1,170, 9.9 s at
1,080, 8.9 s at 450–720). **Verdict: an upper bound only (≤ 2.6 ms per launch); telemetry cannot
separate launch cost from FD seeds and field shape.** A forced partitions-per-launch sweep on the
card can (in the window harness).

## T4.1 The open PRs after #250's merge (2026-11-12, director; worktree `.worktrees/rebase-1112`, local branches `rb/*` (cherry-picks onto 5b1d627) and `mg/*` (merges))

#250 merged 01:57 UTC as 5b1d627, tree-identical to ee30303. Cherry-picks onto it: #251 and #254
clean, #252 changelog only, #253 clean on the new #252. `git diff` of each result against its
measured tree outside `CHANGELOG.md`: #251 and #254 identical; #252 and #253 differ by exactly
#250's diff (sha1 of the diff text equal to `git diff c0c357a 5b1d627`'s). The force-push of these
was refused, so each PR branch got a merge commit resolved to the cherry-pick's tree (`git diff
--quiet rb/X mg/X`): **#251 a70b012, #252 7269d61, #253 43b448b (merges the new #252), #254
f812a02**; plain pushes; all MERGEABLE; CI re-running at 05:56 UTC.

## N13.2 Correction to N13.1's profile: the ablation runs were at half clock (2026-11-12, director, yesterday's raw logs; `N13/raw/scripts/clock_check.py` → `N13/raw/clock_check.txt`)

`python3 N13/raw/scripts/clock_check.py N13/raw/demoux`. The `.gpu` samples (busy %, clock, power
every 5 s) of the profiled runs on the RX 9070 XT, medians per run, b62 1e17 at 0.45 (b60 1e16
pair in brackets where it differs):

| mode (profiled, `NICE_EXP_JOIN_ABL`) | clock | power | top phase | join phase | join ÷ field, as timed | join rescaled by the run's top phase |
|---|---|---|---|---|---|---|
| c, full | 3226 MHz | 294 W | 18.2 s | 43.3 s | 53.2 % | 53.2 % |
| p, no stage/check | 3141 | 244 | 18.5 | 42.8 | 52.5 % | 51.7 % |
| b, AND + walk | 1932 | 103 | 28.7 | 30.6 | 37.6 % | 23.9 % |
| a, AND only | 1599 | 95 | 30.9 | 25.8 | 31.7 % | 18.7 % |
| z, no AND | 1464 | 89 | 35.2 | 10.7 | 13.2 % | 6.8 % |

The card's clock follows its load: with the join's later parts off it ran at 45–60 % of its
clock and a third of its power, and the unchanged top phase took up to 1.93 × as long. N13.1
read that as a timer leak and took the join's parts from differences of whole-field totals
(a − z, b − a, p − b), i.e. from runs at different clocks. Of the 126 unprofiled runs (the PR
A/Bs and the retune) 125 sat at 99–100 % busy, 3.14–3.2 GHz, 304 W: **those numbers stand.** The
exception is the first naga run at b60 (69 % busy, 2.85 GHz, 212 W), so naga's ×1.00 at b60 is a
lower bound.

Corrected shares of the profiled field (rescaled by each run's top phase; rough, the bucket
phase does not scale by the same factor), b62 1e17 / b60 1e16, next to L51's RTX 3080:

| part | 9070 XT, corrected | bound that needs no rescaling | N13.1 said | RTX 3080 (L51) |
|---|---|---|---|---|
| join base | **6.8 % / 6.3 %** (0.20 / 0.19 ps per pair) | ≤ 13.2 % / 12.9 % (mode z's own join timer at half clock) | ≈ 36 % / 33 % | 10.9 % / 10.5 % (0.26 ps) |
| AND | 11.9 % / 11.5 % (0.35 ps per pair) | base + AND ≤ 31.7 % / 33.3 % | 13 % / 17 % | 14.9 % / 15.0 % |
| walk rounds | 5.2 % / 6.3 % | | 3 % / 0 % | 9.2 % / 9.0 % |
| **prefilter** | **27.8 % / 29.9 %** (≈ 21 ps per AND survivor) | walk + prefilter + stage ≥ 21.5 % / 22.3 % | 1 % / 5 % | 19.8 % / 23.5 % |
| stage | 1.5 % / 1.6 % | | | 1.1 % / 0.9 % |
| check (main's; mode c, full clock) | 17.0 % / 18.8 % (0.207 / 0.199 ns) | measured | same | 12.0 % / 14.4 % |
| top FD (mode c) | 22.4 % / 18.8 % | measured | same | 22.8 % / 18.4 % |

**Verdict: the 9070 XT's profile is NVIDIA's, with a dearer check and prefilter. "The join's
base is a third of the field at 4 × NVIDIA's cost per pair" and "the survivor path is nearly
free here" are both wrong** (N16's premise falls). What stands from N13.1: section A (the open
PRs), section C (the retune), the mode-c phase shares, the per-check and per-top-test costs.
Open: a profile of the join's parts on that card taken at its operating point (work added at
full load instead of removed), and whether L51's and B64's ablation shares on NVIDIA were taken
at full clock (today's agent checks on the box).

## N13.1 The open PRs, the profile and a retune on demoux's RX 9070 XT (2026-11-11 12:45–14:54 UTC, agent on the user's machine with the production client stopped; `N13/RESULTS.md`, `N13/raw/` (`demoux/`, `demoux-final/`, `scripts/`, `analysis.txt`))

Card at its 304 W cap; `cargo test --release -p nice_common --features gpu,cubecl-spirv` (reports
`wgpu<spirv>`, production's path). A/A noise 0.2 %; rounds within a tree 0.3–1.4 %; counts
identical in every run and exact against the CPU join on b60, b62 and b64 fields.

| field (3 interleaved rounds) | main → #250 | #250 → #251 | main → #251 | #250 → #254 |
|---|---|---|---|---|
| b62 1e17 at 0.45 | ×1.041 | ×1.127 | ×1.173 | |
| b62 1e17 at 0.55 (+ the empty 0.35) | ×1.040 | ×1.107 | ×1.150 | |
| b60 1e16 at 0.55 + 0.85 | ×1.031 | ×1.138 | ×1.178 | |
| b64 1e17 at 0.55 | | | | ×1.096 |
| b64 1e16 at 0.55 | | | | ×1.088 |

#250's denser plan is CUDA-only, so here only its cheaper stepped slot counts. Main's seconds per
field: b62 1e17 at 0.45 75.7 s (RTX 3080 at 300 W: 66.7 s); the card runs the join at ≈ 0.87–0.95 ×
that 3080.

**Superseded by N13.2 (2026-11-12): the join's parts below were taken from runs at half clock; the base and
survivor-path rows are wrong.** Shares as first reported (b62 1e17 / b60 1e16; the join's parts from whole-field totals per ablation mode):

| phase | 9070 XT | RTX 3080 (L51) |
|---|---|---|
| top certificates (FD) | 22 % / 19 % | 23 % / 18 % |
| join | 53 % / 56 % | 56 % / 59 % |
| · AND | 13 % / 17 % | 15 % / 15 % |
| · walk rounds + prefilter | 4 % / 5 % | 29 % / 33 % |
| · base (batch loads, transposed copy, entry waves) | ≈ 36 % / ≈ 33 % (derived) | 11 % / 11 % |
| check (main's kernel) | 17 % / 19 % | 12 % / 14 % |

Per operation: survivor path ≈ 0.11–0.15 ps per pair (3080: 0.67), join base ≈ 1.0 ps per pair
(0.26), check 0.20 ns (0.11), FD top test 0.14–0.15 ns (0.158).

Retune (b62 1e17 at 0.45 / b60 1e16 at 0.55):

| change | b62 | b60 | rounds |
|---|---|---|---|
| `TOP_CAP` 128 with `TRANSPOSE_MIN` 96 | ×1.039 | ×1.051 | 3 |
| CUDA's denser plan on this adapter (12 / 9 partitions per launch instead of 7 / 4; fits the 2 GiB budget) | ×1.039 | ×1.044 | 3 |
| both | ×1.078 | ×1.106 | 3 |
| `AND_GROUP` 8 · `TRANSPOSE_MIN` 128 | ×1.022 · ×1.018 | ×1.012 · ×1.022 | 3 |
| naga instead of SPIR-V | ×1.02 | ×1.00 | 2 |
| per-round plane barrier in the walk | ×1.00 | ×1.00 | 2 |
| wide u64 chunks | ×0.94 | ×0.93 | 2 |
| EPT 1 / 3 · `AND_GROUP` 2 · `TRANSPOSE_MIN` 256 · `TOP_CAP` 512 | ×0.96 / ×0.98 · ×0.96 · ×0.95 · ×0.87 | ×0.97 / ×0.98 · ×0.96 · ×0.98 · ×0.89 | 2 |

The driver reports 32–64-lane subgroups, so the one-ballot append is off here (not forced on).
**Conclusion: #251 is the big one on this card (×1.13–1.14; main → #251 ×1.17–1.18); #254 holds
at b64 (×1.09–1.10); two tunings are worth ×1.08–1.11 together; the join's base is a third of the
field here at four times NVIDIA's cost per pair and is the block to open next.**

## B64.1 First profile of base-64 fields; the walk's per-pair floor (2026-11-11, agent; `B64/RESULTS.md`, `B64/raw/` (`analysis.txt`, box logs, scripts); fork branch `exp/b64-profile` 44eee52; box 60171046, RTX 3080 at 300 W)

Base means over 10 fields at 0.05–0.95 of the range (seconds per admissible n; 3–4 rounds):

| | main c0c357a | stack a97e3d7 (#250 + #251) | stack over main |
|---|---|---|---|
| b64 1e17 | 6.46e-15 (82.0 s per field) | 6.16e-15 (78.2 s) | ×1.049 |
| b64 1e16 | 7.47e-15 (9.48 s) | 7.02e-15 (8.91 s) | ×1.064 |
| b62 1e17 (1 round) | 1.47e-14 (48.2 s) | 1.21e-14 (39.6 s) | ×1.22 |

Whole base on this card (derived): b64 2.96e7 s on the stack, b62 3.78e6 s: **b64 ≈ 7.8 × b62**.
3 of 10 b64 fields are empty at both sizes (2 of 10 at b62); an empty field costs ≈ 1.1 s with the
GPU idle. Shares of a b64 field on main: top certificates 17–18 % (the FD kernel is off at
power-of-two bases), join 67–68 % (base 12, AND 17, walk 13, prefilter + stage 25: the survivor
path is 38–40 %), check 11 % (≈ 6.5 % on the stack), setup + bucket + rest ≈ 4 %. b64 buckets hold
≈ 1,400–1,750 tops × 220–330 entries (b62: ≈ 470 × 330). No division survives at b64 (shifts and
masks); one `mul_hi` in the lean prefilter remains (1–2 %, estimate).

- **Field size:** the 1e16 tiles of a 1e17 field cost the same within ±1 % with identical counts;
  1e16 pays the idle second per empty field ten times as often: **insert b64 at 1e17, ≈ 3–4 %**.
- **Constants:** no retune moves b64 by ≥ 3 % (`TRANSPOSE_MIN` 128, `SURV_FLUSH` 768, `AND_GROUP` 8
  within ±2 %; EPT 1 or 3, `AND_GROUP` 2, `TOP_CAP` 128 lose 4–6 %; `TOP_CAP` 512 ×0.87 with spills).
- **The FD top kernel switched on at b64** (`TOP_FD_AT_POW2_BASES`, on the stack): **×1.141 /
  ×1.129 / ×1.125 on b64 1e17** (3 interleaved rounds), ×1.039 / ×1.067 / ×1.065 on 1e16; exact on
  the dense compare against the CPU join; top test 0.230 → 0.104 ns, top share 16.7 → 8.4 %,
  launches halve (the plan puts 11–13 partitions per launch instead of 5–7: #250's denser plan,
  CUDA only). The gate dates from FD round 1 ("measured slower").
- **Walk floor (N11):** it is the walk's round structure (a ~41-instruction round runs while any
  of 32 lanes has a bit left), ≈ 0.09 ps per pair; one walk over both entry slots ×1.00 at b62
  1e17, b60 1e16 and b64 1e16; without the per-round plane barrier ×0.88–0.90. **No small change
  reaches ×1.03: closed.**

Roadmap at b64 1e17: FD on ×1.13 (measured, one constant) · insert at 1e17 ×1.03–1.04 (server
config) · #251 ×1.05–1.06 (in review) · survivor path (38–43 % of the field) ≈ ×1.12 (estimate,
very large; L37's compaction lost) · binary stepping of the tops ≈ ×1.04–1.05 after FD
(instruction count, medium to large) · shift form of the walk's digit extraction ×1.01–1.02.

## T2.1 Who does the search, and what each deployed build did on demoux (2026-11-11, director, public telemetry; `../2026-11-fresh-eyes/demoux_history.py`, `demoux_history.json` (115,022 rows), `recent_niceonly.json`)

Nice-only fields submitted on 2026-11-09 and 11-10 (23,705 fields): **demoux (RX 9070 XT, wgpu on
Vulkan, main c0c357a) 81 %**, the fleet (NVIDIA, v3.4.7, ≈ 20 GPU-hours a day on 3060/4060-class
cards) 13 %, mayalaran (M4, main) 6 %. Median seconds per non-empty b60 1e16 field: demoux 11,
fleet RTX 4060 30, RTX 3060 74, M4 100–115.

Realized gain on demoux at each build switch (median seconds per non-empty b60 field, the last
1,500 fields before against the first 1,500 after, adjacent in the base; bootstrap 95 % interval):

| switch on demoux | what landed | realized | NVIDIA A/B at b60 (product of the PRs' own numbers) |
|---|---|---|---|
| 9a4f740 → c72e2c6 (10-28) | #203 and others | ×1.17 (400-field window) | — |
| c72e2c6 → 8c088a2 (10-29) | #215, #216 | ×1.14 (400-field window) | ×1.10–1.25, ×1.04–1.26 |
| 8c088a2 → 6f060a9 (11-03) | #235–#240 (with #222, #228) | **×2.11 [2.08, 2.14]** | ×1.80 |
| 6f060a9 → c0c357a (11-09) | #241, #246, #249 | **×1.17 [1.16, 1.18]** | ×1.37–1.39 |

v3.4.6 → main on demoux: 33.4 s → 11.6 s per field over the segments (×2.9; ×3.3 as the product of
the switches). **The last batch delivered less than half of its CUDA-measured gain on the card
that does 81 % of the work.** AMD cards cannot be rented on Vast and Vulkan does not start in Vast
containers (earlier notes), so the wgpu path can only be measured on demoux or after the fact
from telemetry.

Pace at the current mix (derived): b60 (80.7 %) ends in ≈ 3 days; b62 ≈ 2 months (≈ 53 days if the
fleet ran main); b64 ≈ 1.5 years.

## N1.C1 The CPU join at the transversal shape: exact prototype, counts, timing (2026-11-10, agent; `N1/cpu/RESULTS.md`, `N1/cpu/raw/` (run logs A–D, `analyze.py` summaries); fork branch `exp/n1-transversal-cpu` a32d78c from c0c357a; ivory, one EPYC-Rome vCPU, `nice -n 19`)

Change: experiment-only constructors (`JoinParams::supported_experiment`, `FieldSetup::new_experiment`,
`CpuJoin::new_experiment`), r³ mod b^(j+1) in `bot_dfs`, 256-bit r³ in `extend`, counters; +389/−11
in `overlap_join.rs`/`cpu_join.rs` plus a 567-line test module. `for_length` untouched. Exact: every
partition value of whole-base units at b10–b34 equals the reference `join_range` (survivor sets,
prefilter sets, hits), brute force to b30, 69 at b10; 30,000 random b40 units; 20 b54 and 6 b62
production-shape units (2.8e7 AND survivors, 1.0e6 prefilter survivors); the suite's 188 tests pass.

Counts per admissible n (measured; base mean of today's shape from 10 field locations):

| | b60 today / new | b62 today / new | b64 today / new |
|---|---|---|---|
| AND pairs | 1.05e-2 / 8.63e-3 | 6.7e-3 / 7.56e-3 | 3.5e-3 / 6.84e-3 |
| AND survivors | 3.8e-4 / 2.33e-5 | 2.5e-4 / 1.39e-5 | 1.5e-4 / 1.07e-5 |
| full checks | 2.4e-5 / 8.7e-7 | 1.5e-5 / 5.0e-7 | 9.6e-6 / 3.9e-7 |

My Monte Carlo: P_T and P_B within 3 %, pairs −5 % / −5 % / +20 %; its k 9 survivor column was
noise (8 and 2 events). Today's cost per admissible n varies ×2.7 between fields at b60; 2 of 10
sampled b62 fields and 4 of 10 at b64 are empty; the mid-base field is 22 % dearer than the mean at
b62. The bottom side is 8.0e15 residue *visits* per b62 base (95 ns exact, 44 ns affine on this
core), not 1.5e15; a unit of four partition digits with the fifth as the key shares one extension
across 62 values and removes it.

CPU seconds per admissible n, one thread (3 rounds, spread < 3 %):

| | b60 | b62 | b64 |
|---|---|---|---|
| today, mean of 10 fields | 2.25e-11 | 1.55e-11 | 6.81e-12 |
| (L − 4, 9, 5), affine extension | 7.62e-12 | 3.52e-12 | 3.62e-12 |
| (L − 4, 9, 4) + key digit (two-level) | 3.46e-12 | 2.65e-12 | ≈ 3.5e-12 (derived) |
| ratio, two-level vs today's mean | ×6.5 | ×5.9 | ≈ ×1.9 |

Mostly a cheaper AND, not fewer: 0.25–0.43 ns per AND against 1.0–1.15 ns (class lists of ~15,000
bottoms instead of ~300, 0.18 % of ANDs survive instead of 4.2 %). b64 is the weak base (twice
today's mean pairs: today's shape skips its empty fields and prunes by field).

**Director's re-projection of the GPU case** with these counts and a base-mean baseline (today
14.8 fs per admissible n at b62 on the 340 W card, 18.9 on the mid field; b64 ≈ 9.2 fs):

| chunk words | b62 | b62, walk floor removed (unmeasured) | b64 | b64, walk floor removed |
|---|---|---|---|---|
| u32 (portable) | ×2.45 | ×2.87 | ×1.76 | ×2.08 |
| u64, 4 chunks | ×2.90 | ×3.51 | ×2.10 | ×2.57 |
| u64, reverse orientation | ×3.18 | ×3.93 | ×2.32 | ×2.91 |

**Conclusion: on the CPU the new shape is measured at ×6 at b60/b62 and ≈ ×2 at b64; on GPUs it
projects at the ×3 bar at b62 (CUDA only) and under it at b64, where most of the remaining cost is.**

## N1.G1 Dense-phase cost per pair at other join shapes (2026-11-10, agent; `N1/gpu-tile/RESULTS.md`, `N1/gpu-tile/raw/` (`projection.txt`, `tables.txt`, `tsize.txt`, box logs, `n1_tile.rs`); fork branch `exp/n1-gpu-tile` c81875f; box 60024264, RTX 3080 at 340 W, 1.46 h, ~$0.18)

Calibration on real data (L51's profile tree 14f87cd, `join_kernel` byte-identical to c0c357a; b62
1e17 field at 7226266762397899821056, all 3,844 partitions, 3 interleaved rounds, no spill variant):
2.4655e13 AND pairs, 9.534e11 AND survivors (3.87 %), 5.80e10 full checks per field; dense phase
0.563 ps per pair (base 0.261 + AND 0.302); survivor path 17.4 ps per survivor (walk 5.6, prefilter
11.7); main unprofiled 61.93 s per field → 5.91e6 s per base on this card. (My estimates: pairs
−5 %, survivors +42 % on this field; my 0.8 ps / 36 ps were the 180 W box's.)

Synthetic tile harness (contiguous bottom lists; reproduces production's dense cost only to −19 %:
base −7 %, AND −30 %, the gap traced to buckets and remainders under 192 tops taking the per-top
AND at 0.85–0.97 ps per pair; projections scale base ×1.07 and AND ×1.43):

| tile (tops × entries) | orientation | chunk word | D_B 12 | D_B 18 | D_B 20 |
|---|---|---|---|---|---|
| 471 × 336 (today's mean) | today | u32 | 0.455 | 0.570 | 0.609 |
| 1,460 × 14,750 (f0 4, k 9) | today | u32 | 0.322 | 0.410 | 0.437 |
| 1,460 × 14,750 | today | u64, 4 chunks a pass | 0.272 | 0.323 | 0.339 |
| 1,460 × 14,750 | reverse | u32 | 0.400 | 0.410 | 0.407 |
| 1,460 × 14,750 | reverse | u64, 4 chunks a pass | 0.292 | 0.295 | 0.293 |
| 24 × 7,200 (k 10) | today / reverse | u32 | 1.11 / 3.39 | 1.11 / 3.39 | 1.11 / 3.40 |

(ps per pair, spreads ±1–3 %, counts identical across variants.) The AND part scales with the
entry's digits (17–18 fs per digit in u32, 10–14 in u64); the per-wave base does not and falls 2.4×
in the big tile, so 18 digits in the big tile cost no more than 12 in today's. u64 pays only with 4
chunks a pass. k 10's 24-top tiles cost ×2.7–11 the big tile's: dead.

Survivor path with the real walk and prefilter: 0.13–0.15 ps per pair + 14 ps × pass rate (fits
production to −1.4 % at 3.87 %). At the new 0.34 % it is 0.18 ps per pair = 54 ps per survivor:
survivors ÷ 10.8 buys the survivor path only ÷ 3.3. The floor is per-chunk machinery (ballots, the
flush decision and its barriers), not survivor work.

Whole-base b62 projection (central / uncalibrated harness; counts from NOTES §3; other overhead 2 %):

| shape | u32 | u64, 4 chunks | u64, reverse |
|---|---|---|---|
| f0 4, k 9 | ×2.56 / ×3.08 | ×3.01 / ×3.53 | ×3.20 / ×3.58 |
| f0 3, k 9, full FD top tests | ×2.81 / ×3.11 | ×3.19 / ×3.43 | ×3.05 / ×3.24 |
| f0 3, k 9, child certificates at 0.45 of a test (instruction estimate) | ×3.50 / ×3.97 | ×4.09 / ×4.51 | ×3.87 / ×4.19 |

New total at (f0 4, k 9, u32): dense 66 %, survivor path 22 %, everything else 12 %.
**Conclusion: at the user's ×3 bar, not over it. Portable u32 misses (×2.6–2.8); CUDA u64 clears
narrowly and inside the projection's own uncertainty; only f0 3 with cheap child certificates, an
unbuilt kernel, is clearly past it.**

## N5.1 Adversarial review of the no-shortcut argument (2026-11-10, agent, no hardware; `N5/REVIEW.md`, `N5/raw/` (`psj_mc.py`, `model.py`, `psj_floor.py`, `gap64.py` and outputs); ~25 CPU-seconds)

No hole that changes the exponent. Step 1 of the argument corrected: a pair with overlap o knows
2(L + o) digits. Prefix–suffix join model: flat floor ≈ 2e18 AND-units at b62, 1.6e19 at b64;
output-sensitive floor 3.4e17 / 1.6e18; information floor 4e10 / 5e11 (unreachable: list building).
The uniform-digit model holds within 10–20 % down to joint pass rates of 1e-6 (tops measured/model
0.87–0.94 at b62, bottoms 0.76–0.95). Lattice prescription ×3000–5000 worse than the join; partial
edge digits ≤ ×1.01 per base; cost per expected find at b150 ≥ 1e34 even with free lists and a
perfect join. One open engineering idea (digit-key indexed pairing, N10).

## L56.1 CPU seeded full check: PR branch (2026-11-09, agent; `L56/PR-RESULTS.md`, `L56/PR-BODY.md`, `L56/raw/`; `pr/cpu-join-seeded-check` 5c218b7 = one commit on L52's 1cce00d)

The check treats three digit sets as known: positions 0..k of n², n³ (the bottom's mask as
listed), positions k..k2 (the prefilter's four digits recomputed with the same `Fx::digits` /
`mid_values`), and the top's **pre-closure** common certificate digits (new `Cert::common`) only
where the seed flag is set (floor ≥ k2; every production survivor) — closure-forced digits are
never seeded (L47's warning). The middle digits come from design D's base-b² column form with its
own limb split (P split at b^10 with one 64-bit mul-high; `join_check` not imported since it lives
on the GPU stack; the PR's `Magic` uses the same construction and tests; merge proposed once both
land). **A/B vs 1cce00d (ivory Zen 2, 3 interleaved rounds; 1 / 4 threads):** b60 1e16 ×1.117
(1743 → 1560 ms) / ×1.139; b62 1e17 slice 0 ×1.136 (1693 → 1491 ms) / ×1.109; b58 1e15 ×1.168 /
×1.167; whole b60 1e14 ×1.090 / 1.069, b62 ×1.088 / 1.106, b64 ×1.119 / 1.110; counts identical in
every run. **NiceMark CPU 4 rounds ×1.155 (1091.0 → 1259.6; rounds 1.12–1.17).** perf (1 thread):
check share 14.8 → 4.9 % (b60), 16.1 → 4.7 % (b62); per check 119 → 36 ns / 133 → 34 ns; cycles
−8.6 / −12.7 %, IPC 2.85 → 3.12 / 2.79 → 3.17. On 4.28 M / 4.09 M recorded survivors: old 125.5 /
131.6 ns; column form with top digits 28.5 / 29.3 ns (×4.4–4.5); column form low digits only
38.2 / 41.0; L50's V3 form 50.3 / 50.8; digits converted before the verdict 9.6–9.8 → 1.8; 96 % of
checks decided within the first four middle digits. Tests: every checked survivor (test windows +
2 partitions of each PLAN field in CI; 4 partitions of each timed shape opt-in
`NICE_TEST_CPU_CHECK_REF`, 19.65 M survivors): seeds = true digits at exactly those positions and
disjoint, middle digits match position by position (count mode), distinct count =
`get_num_unique_digits`, repeat flag and verdict = `get_is_nice`; column digits vs malachite on
274,661 (n, shape) pairs at bases 3–64; 298,153 verdicts on near-nice / band-edge / adversarial n
incl. b10's 69; quotient exactness by closed-form bound + block checks in CI, exhaustive x < 2³¹
for 114 divisors opt-in (493 s); debug build with overflow checks passes; certificate parts vs
the reference and the stepped certificates; suite 196 + 22; `NICE_TEST_CPU_JOIN_REF=3`; whole b42;
fmt; clippy. (An out-of-line `Iterator::nth` from a clippy-driven `skip(1)` cost 0.7 % and was
fixed before the measured head.) → reviewer; held at the cap (4th held branch).

## L53.1 #249's top-layer sort off the device thread: third commit 80a103e (2026-11-09, agent; `L53/RESULTS.md`, `L53/raw/`; #249 head 80a103e; held branches rebased: `pr/top-fd-round2` 5d0c8cf, `pr/check-d` e28b79f)

On 87958fd `sorted_layer` ran at the top of `run_slice` inside `JoinDevice::new`, on the device
thread, after the previous slice's batches had all been read back → the GPU idled through 11
sorts per b62 1e17 field; the prep thread only computed the next slice's `sub_range`; slice 0's
sort was not in `plan_join` either. Fix: `sorted_layer` → `join_plan`; `plan_join` sorts slice 0
(the client already overlaps it with the previous field); the prep thread sorts later slices;
`JoinDevice::new` only uploads; residues step from the previous prefix by addition (99.8 % of
steps < b), u64 division only after larger gaps. Sort time (b62 1e17 field): 2.05 s standalone /
2.28 s in place → 1.02 s off the device thread (device thread keeps a 0.03–0.05 s copy of slice
0's layer, never waits); b60 1e16 0.37 / 0.41 → 0.18 s. **A/B (RTX 3080 at 150 W, E5-2630 v4):**
separate processes (3 rounds; 6 of 26 processes spilled and were re-run; clocks ±4 % between
processes): device time ×1.009 / ×1.023 / ×1.021 / ×1.023 (b62 1e17 / b60 / b62 1e16 / b64), wall
×1.006 / 1.016 / 1.007 / 1.019; **same process alternating old/new path (shared kernel image and
temperature): b62 1e17 ×1.022 (1.020–1.024), b60 ×1.016, b62 1e16 ×1.020, b64 (one slice) ×1.007.**
Below the ×1.03–1.04 estimate because this box's field is 103 s (150 W) and the sort 2.28 s; on
L51's box ≈ ×1.027 (estimate). Exact: new sort output and `goff` word-for-word = #249's on every
slice of four fields (30.6 M prefixes); every timed count; 1e14 COMPARE; dense; whole b42; parity;
certificate test; #249's sentinel FD-vs-top test (237,948,545 tops — this box cuts the b60 1e16
test field's slices differently from L46's 237,907,266; 87958fd gives the same here); host test
also on a reversed layer (21 fields, 582,884 buckets); lavapipe 8/8 ×2; lint 14/0; fmt/clippy ×3.
Rebases conflicted after all (round 2: `top_fd_runs` adjacent to the removed `sorted_layer` +
CHANGELOG; check-d: `check_counts` calls `JoinDevice::new`, which now takes the layer); both pass
unit tests, 1e14 COMPARE, parity (and check-d its count test). #249's body updated (three
commits) and a comment posted. Box 2.6 h.

## L54.1 / L55.1 Transposed-AND codegen and the register pin (2026-11-09, agent; `L54/RESULTS.md`, `L54/raw/` (box dumps, `analysis_*.txt`, `l55/`); branch `exp/join-and-codegen` 19702e1 = form 2 in PR form on d813aea, forms behind `NICE_EXP_AND_FORM` in d91447a)

SASS per digit in the AND loop (b62 = b60; identical across 5 shared layouts): d813aea **30**
(8 loads/ORs, 8 address, 11 bit iteration, 3 recomputed invariants); form 1 fold-only (index
masked with `& (TR_WORDS − 1)`, which gives NVRTC the no-wrap proof offline nvcc already assumes)
**24**; form 2 fold + walk the low mask word then the high **20**; form 3 form 2 with 4 shared arrays
per chunk group **19**; per (warp, 4-chunk group) 848 → 704 / 614 / 590 (−17 / −28 / −30 %). The
leaner bit loop (highest-bit / `trailing_zeros` / `clz` forms) costs the same as `BREV`+`FLO`+
`x&(x−1)` or more. **A/B vs d813aea (RTX 3080 at 130 W, 3 interleaved rounds):** form 1 ×1.009 /
×1.016 (b62 1e17 / b60 1e16); form 2 ×1.008 (0.963/1.012/1.008; ×1.012 without the cold-card
round) / ×1.018; form 3 ×1.016 / ×1.020; b62 1e16 ×1.010–1.018; b64 ×1.005–1.009. Cycle ratios
unusable (per-process clock means scatter ±6 % at 742–944 MHz on 5-s samples). Likely cause: at
130 W denser issue lowers the clock; a quarter to half of the predicted ~3.5 % of cycles shows in
wall time. **Record only: no form reaches ×1.03.** Register variants recorded: d813aea 46–48 with
the 40 + 24 B spill variant in 1 of 12 timed processes (re-run), 3 of 24 kernels in a 1e14 run;
forms 2/3 47–48, no spill in 48 kernels (even on the layout where d813aea spills; not
guaranteed). Exact: form 2's tree passes parity incl. b50/b54, the FD-vs-top test, certificate
test, dense fields, whole b42, 1e14 COMPARE (= L34's counts), lavapipe naga + SPIR-V 8/8, lint
14/0, fmt/clippy ×3 → **form 2 is a ready rider for a future join PR** (applies unchanged on
#249's head; one `use` line differs on #246). **L55 not feasible in CubeCL 0.10/0.11.3:** only
`__launch_bounds__(cube_dim)` is emitted, NVRTC options are hard-coded, `cuModuleLoadData` has no
JIT options, no PTX hook, `__maxnreg__` is rejected beside `__launch_bounds__`. Smallest upstream
patch: a `min_cubes_per_sm` kernel option plumbed like `cluster_dim` → `#[cube(launch_unchecked,
min_cubes_per_sm = 5)]` emits `__launch_bounds__(256, 5)`; 25 lines over 6 files
(`L54/raw/l55/cubecl-0.10-min-cubes-per-sm.patch`); sm_75 warns and ignores. **Root cause of the
1-in-7 lottery: CubeCL places shared arrays in `HashSet` order, randomised per process** → a
deterministic order would also remove that A/B noise. Box 2.5 h.

## L52.2 Two-pass scan: review fixes and the AVX-512 path executed on a Zen 5 host (2026-11-08; `L52/REVIEW.md`, `L52/PR-RESULTS.md` "Review follow-up", `L52/raw/avx512/`; head 1cce00d = one commit on #248)

Review (all seven planted bugs caught by the new test; portable + AVX2 correct by test, AVX-512
correct by reading only): fixes — AVX-512 taken only with `avx2` too (pass 1 uses a VEX
`vpbroadcastw`); the false "two pieces" coverage claim removed and a `piece` field (1024 outside
tests) lets `every_scan_finds_the_same_pairs` cross piece boundaries (suite also run once with
the constant at 9); `the_bit_tables_list_every_byte` over all 256 bytes; `debug_assert` on
`pass1`'s length contract; commit message/body corrections. Tests on ivory at 1cce00d: 190 + 22,
`NICE_TEST_CPU_JOIN_REF=3`, whole b42; fmt; clippy; sanity A/B ×1.21–1.29 (runtime piece length
costs nothing). **AVX-512 host: Vast 59703250, AMD Ryzen 9 9950X (Zen 5), ~15.4-core container
($0.43/h, 1.3 h):** avx512f + avx2 detected; the pass-1 test ran all three paths (84,860 bottoms
listed alike); the whole `cpu_join` suite (15), 190 + 22, `NICE_TEST_CPU_JOIN_REF=3`, whole b42
(same counts as ivory) all pass; three binaries (#248's old AVX-512 loop, the PR, the PR with
AVX-512 switched off) give identical counts everywhere (b60 1e14 1,326,103,590 / 84,383,498);
**speed over #248 on Zen 5: b60 1e16 ×1.232 (1 thread, 6 rounds) / ×1.225 (8 threads); b62 1e17
slice 0 ×1.238 / ×1.216** (beats the ×1.08–1.15 AVX-512 estimate; the new AVX-512 pass 1 is within
noise of the new AVX2 pass 1 there, ×0.95–1.04; box noise ±8 %). CI runners' AVX-512 support
still unknown. PR-ready, held at the cap.

## L52.1 CPU two-pass AND scan: PR branch (2026-11-08, agent; `L52/PR-RESULTS.md`, `L52/PR-BODY.md`, `L52/raw/`; `pr/cpu-join-two-pass-scan` cd661b0 = one commit on #248 7f5260b; worktree `.worktrees/l52-two-pass-scan`)

All three scan paths run two passes over pieces of ≤ 1024 bottoms: pass 1 makes a byte of pass
bits per 8 bottoms (`vptestnmq` / AVX2 compare + movemask / 8 scalar tests) and a shared `emit`
stores the set-bit positions as u16 indices from a 256-entry table, advancing by a 256-entry
count table (no branch on the bits; the last 0–7 bottoms stored always); pass 2 runs `survivor`
(`#[inline(always)]`) on the listed bottoms in original order; the full check stays out of line;
bounds-checked slice writes, no new `unsafe`, no knobs. New test
`the_first_pass_lists_the_same_bottoms_on_every_path` (114 class lengths ≤ 1024 at 0/1/40/100 %
passing + 1025–5120 through each path's dispatch). **A/B vs #248 (ivory Zen 2, 3 interleaved
rounds, loads ≤ 2; 1 / 4 threads):** b60 1e16 ×1.266 (2225 → 1758 ms) / ×1.260; b62 1e17 slice 0
×1.237 / ×1.237; b58 1e15 ×1.300 / ×1.316; whole b60 1e14 ×1.100 / ×1.104, b62 ×1.079 / ×1.083, b64
×1.162 / ×1.182; every production-shape round ×1.22–1.28. **NiceMark CPU 4 rounds ×1.261 (864.9 →
1091.0)**, rounds 1.22–1.28. perf (1 thread): branch misses 61.3 M → 25.3 M (b60) / 58.4 → 21.7 M
(b62); IPC 2.18 → 2.81; instructions +3–4 %; cycles −19–20 %. Exact: every run = #248's counts
(1e14 b60/b62/b64 incl.); tests 189 + 22; `NICE_TEST_CPU_JOIN_REF=3`; whole b42; the three-path
comparison incl. a b57 window with classes split into two pieces. **AVX-512 pass 1 compiled and
its assembly read (AVX-512F/AVX2 only) but never executed** (no AVX-512 host; CI runner CPU
unknown); the path is still selected on `avx512f` alone although pass 1 now uses an AVX2
instruction — detection should require avx2 too (reviewer). → reviewer; held at the cap.

## L51.1 Full stack d813aea profiled, ablated, retuned (2026-11-08, agent; `L51/RESULTS.md`, `L51/raw/` (logs, PTX-replay records, SASS, `analyze51.py`); branch `exp/l51-profile` 14f87cd)

RTX 3080 180 W on m139246 (L47's host too): d813aea = 79.10 s per b62 1e17 field, 15.85 s per b60
1e16 (L48.2's machine 73.4 s); exact counts throughout. **Phase split (b62 / b60):** FD top kernel
22.8 % (18.0 s) / 18.4 %; bucket 2.5 / 2.3; **join 55.9 % (44.2 s) / 59.0 %**; **check 12.0 % (9.5 s) /
14.4 %**; other 6.7 / 6.0 (**slice setup 4.8 / 4.5**). Profiled field 0.966× / 0.977× the unprofiled
in time (syncs let the card run 104 MHz faster at b62). **Join ablation (3 profiled rounds, % of
field):** base 10.9 / 10.5 (#249 took it from 15.9); **AND 14.9 / 15.0** (8.4 → 11.4 s; issue-bound by
instruction count); walk 9.2 / 9.0; prefilter 19.8 / 23.5; stage 1.1 / 0.9; the per-top AND
everywhere would cost ×1.14 / ×1.12. **Retune (2 interleaved rounds, each value its own kernel):**
EPT 1 ×0.949 / 0.948, EPT 3 ×0.939 / 0.951; TRANSPOSE_MIN 128 ×1.005 / 1.007, 256 ×0.985 / 0.984, 512
×0.873 / 0.908; AND_GROUP 2 ×0.946 / 0.953, 8 ×0.990 / 0.986 (4 cubes/SM); TOP_CAP 128 ×0.962 /
0.961, 512 ×0.935 / 0.945 (3 cubes/SM); FD cube 128 ×0.991 / 0.994, 512 ×0.994 / 0.998; stage once
per work item ×0.995 / 1.005; SURV_FLUSH 256 ×0.999 / 1.005, 768 ×0.996 / 1.008 → **no retune
reaches 3 %; defaults stay** (default scatter ~3 % within a block). **Two findings:** (1) **#249's
`sorted_layer` host counting sort runs inside the per-slice setup on the device thread with the
GPU idle: 2.55–2.84 s per b62 field (3.2–3.6 %), 0.44–0.46 s per b60 (2.8–2.9 %); ~7 u64 divisions
per prefix** → move into the overlapped field setup or do it in u32: ×1.03–1.04 / ×1.03 (host-only,
exact). (2) **~1 in 7 `join_kernel` compiles (5 of 32) picks a 40-register spilling variant worth
~3 % of the field (×0.968 / ×0.972 pinned)**; `.minnctapersm 5` or `.maxnreg 48` in the PTX gives 44
registers, no spill, ×0.992–1.003 of the normal 46–48-register code → ~0.4 % fleet-wide, 3 % for
affected processes; **A/B method: record each process's join-kernel variant (`ptxjit.py`) or pin
the compiled code** (every spill-variant process in this screen was re-run). **Re-pricing (no-go):**
L44 §3a fewer AND digits ×0.92–0.97; §3f digit-major LDS.128 ≤ 1 % (bank conflicts); L40 group walk
on the 41-instruction round 1.3–3.0 % / 2.2–4.0 % at best with its NiceMark loss and 4 cubes/SM;
COMPACT=2 ≤ 0.5 %. **AND codegen (go, no GPU needed):** the AND runs at ~2× its shared-memory floor,
52–60 % instruction overhead (7.8–9.0 % of the field in cycles); 8 of its 30 instructions per digit
are unfolded address arithmetic from CubeCL's index construction → folding ≈ 4.3 % of the field in
cycles (2.1–3.6 % time), with a leaner bit loop 3.0–5.1 %. **Ranked ≥ 3 %:** check kernel (L47,
done), `sorted_layer` off the device thread, AND codegen; below: the spill-variant fix (~0.4 %),
TRANSPOSE_MIN 128 (+0.5–0.7 %). Box 3.5 h.

## L47.1 Check kernel design D: built, exact, at the memory floor (2026-11-08, agent; `L47/RESULTS.md`, `L47/PR-BODY.md`, `L47/raw/`; `pr/check-d` 0f3332d = one commit on d813aea; knobs on `exp/check-d` 1187527c)

**Step 0 (old kernel, profiled, 2 rounds):** loads-only check (list entry + record words 0, 1, 6) =
3.36 s per b62 1e17 field / 0.76 s per b60 1e16 field = 0.745 TB/s = 98 % of the 3080's DRAM
bandwidth (< the 4.5 s build line); old kernel 8.79 / 2.13 s; cube sweep: 2048 cubes −3.7 / −3.8 %,
one exact wave (408) +2.8 / +1.6 % → the wave tail is ~4 %, not 6–16 %. **Kernel (driver JIT of
NVRTC PTX):** 39–40 registers in all 24 A/B processes (gate ≤ 48), no spills, no local, no shared;
330 instructions per warp-iteration on the b62 common path (gate ≤ ~360; +249 for the rest of n³
past the gate; b60 312, b64 306, b57 302); check 3.19 / 0.74 s = at the gather floor (×2.8 / ×2.9
vs the old kernel); gate width g = 8/10/12 flat ±2 % (memory-bound) → ships g = 10; one entry per
lane per take beat 4 and 8 by ~7 % (39 regs → 6 cubes/SM vs 5). **New device tests**
`cubecl_{,cuda_}check_counts_match_the_cpu`: per survivor the distinct-digit count, the gate
result and the digit mask vs the CPU (count mode) + every n rebuilt from its limbs (probe mode):
1,413,630 real list entries + 96,042 synthetic adversarial/random n over 26 field shapes, 3,599
past the gate; same totals on CUDA, lavapipe naga, lavapipe SPIR-V, and on the final head; host
tests for the new `join_check` module incl. an exhaustive check of all 114 divisors over every
x < 2³¹. **A/B vs d813aea (3 interleaved rounds):** b62 1e17 74.65 → 68.64 s **×1.088**
(1.077/1.086/1.107; cycles ×1.099; same median clock 1440 MHz at 179.6 W), **b60 1e16 15.20 →
13.52 s ×1.124** (1.137/1.105/1.124; ×1.140), b62 1e16 ×1.085, b64 ×1.070, 1e14 b57/60/62/64
×1.078/1.046/1.015/1.003; **NiceMark 6 rounds ×1.056** (1.050–1.066; b58 weak ×1.077, strong
×1.039, b60 ×1.060, b62 ×1.060). Exact: 1e14 COMPARE join = stride same counts; `check_all` incl.
b10's [69]; whole b42 417,789,835 / 16,879,877 join = stride = reference; dense fields; #249's
sentinel FD-vs-top test; certificate test; identical counts in every timed run and all 12
NiceMark runs; lint 14/0. The PR drops CI's `--require CheckKernel@57` (that requirement needs a
constant division in the kernel; the new kernel has no `/` or `%`). Final head 5be672c-equivalent
= timed tree + fmt/clippy/comments, re-verified. Next lever: the check is load-bound; carrying P in
the survivor list ≤ ~2 % of the field (not tried). Box 2 h. → reviewer; held at the PR cap (second
PR-ready branch on the GPU chain after FD round 2).

## L48.2 FD top kernel round 2 on #249: review fixes, wave64 gate, CUDA-scoped batches, combination A/B (2026-11-07, agent; `L48/REVIEW.md`, `L48/RESULTS.md` "Round 2", `L48/raw/r2/`; `pr/top-fd-round2` d813aea = one commit on #249's 87958fd; held at the PR cap)

Review (merge with small fixes; kernel changes exact by re-derivation + a host model): M1 the
ballot append keeps only 32 bits on CubeCL's C++ backends (wave64 CDNA via opt-in cubecl-hip
would miscount) → comptime `ballot = plane_size_max <= 32` from `client.properties().hardware`,
#249's `top_slot` uses the ballot's first word when on, the two plane scans otherwise (gate
forced off on CUDA: device test passes); M2 real memory rises to the budget at 1e16+ (b60 1e16
1.6 → 2.5 GiB; on wgpu the binding-limit budget would give 2.6 → 3.9 GiB even on small cards) →
`JoinLimits.vram_budget` set only by the CUDA runtime; `SURV_PER_PREFIX_VRAM = 1` only on CUDA and
only on fields the FD kernel certifies (`top_fd_runs`); wgpu, power-of-two bases and all slices
keep 2 (`SLICE_SURV_PER_PREFIX` gone); layout +31–64 % at 1e16+ on CUDA, stated; host tests pin
the gate, the plan (same slice cuts, more slots; b64 identical) and the two b20 windows that
re-form the carried c0 (P = 201 square, P = 231 cube — the only coverage of that path; timed
fields never cross a c0 change). L3 headroom halved (overflow above 2.0–2.1 survivors per prefix,
was 4.5–4.7; re-run path unchanged) documented. **Plan (10 GB, budget 2,469 MiB):** b62 1e17 11
slices identical, first-slice slots 5 → 11, 1,463 → 2,393 MiB, batches 6,439 → 3,288; b60 1e16 2
slices identical, slots 4 → 9, batches 1,350 → 625; no overflow re-runs. **A/B vs 87958fd (180 W,
3 interleaved rounds): b62 1e17 ×1.127 (1.123/1.108/1.127; 82.80 → 73.44 s; cycles ×1.140), b60
1e16 ×1.112 (1.136/1.108/1.112; 16.43 → 14.77 s), b62 1e16 ×1.129, b64 ×0.991–1.005 (#249's
kernels and plan exactly; scatter), 1e14 ×0.978–1.059 (same plans); NiceMark 6 rounds ×1.032
(b58 weak ×1.022, strong ×1.009 (lowest round ×0.972), b60 window ×1.052 still 2 slices with 5 →
10 a launch, b62 ×1.055).** Kernel alone: FD 0.2070 → 0.1371 ns per (prefix, slot) (−33.8 %) /
0.2061 → 0.1358 (−34.1 %); stepped slot −30.4 / −31.6 %. Registers 108 / 107 (#249: 112 / 108),
SASS 4,360 / 4,176, no spills, 2 blocks/SM; SPIR-V blocks 278–296. Exact on the combination:
#249's sentinel FD-vs-top test (423.1 M tops; pushed code 375.9 M; gate off too), parity,
certificate test, dense (b62 at 11 a launch, 0 re-runs), whole b42, 1e14 COMPARE, every timed
field; lavapipe naga + SPIR-V 8/8; lint 14/0; fmt/clippy ×3. Box 180 W, ~2 h.

## L48.1 FD top kernel round 2: ×1.082 at b62 1e17, PR-ready (2026-11-07, agent; `L48/RESULTS.md`, `L48/PR-BODY.md`, `L48/raw/` (box logs, scripts, patches, bundle); `pr/top-fd-round2` bedc658 = one commit on f3fb390; switchable `exp/top-fd-round2` f168b28, levels 1–7 and 103)

Box at **170 W** (default 320). Levels: 1 = L36.2's three trims, 2 = +ballot append (f3fb390's
append was `plane_sum` + `plane_exclusive_sum` + atomic + broadcast, not "one ballot + one atomic"
as L44 said; level 2: 7 SHFL → 2, +2 VOTE), 3 = +partial x mod b^c0 (**slower** than 2: SASS
4,936, SPIR-V blocks 355–391 > TopKernel at b64), 4 = +SURV_PER_PREFIX 1, 5 = +early-exit carries,
6 = 5 without 3, 7 = 4 without 3. **PR ships level 6** (trims + ballot + early-exit carries +
SURV_PER_PREFIX 1) **with a separate `SLICE_SURV_PER_PREFIX = 2`**: the first PR form also cut
slices and **failed the kill rule** (NiceMark b60 ×0.976 in all six rounds: its window went 2 → 1
slices, a wider slice prunes less at the field certificate, +2.6 % per partition); keeping slices
fixed it and the fields came out slightly faster. Registers/SASS (NVRTC→JIT = nvcc): base 110 /
3,888 (b62), PR 108 / 4,472; 0 spills, 2 blocks of 256 per SM at every level; SPIR-V blocks base
298–310 → PR 280–298. Kernel-alone ns per stepped slot (b62 / b60): L0 0.2045 / 0.2021; L1 0.1554 /
0.1537 (−24 %); L2 0.1454 / 0.1444 (−29 %); L6 0.1424 / 0.1493; base vs PR binary in production
batches: FD kernel 0.2424 → 0.1678 ns (−30.8 %) / 0.2447 → 0.1644 (−32.8 %). Screen vs L0 (b62 /
b60): L1 ×1.041 / 1.031; L2 ×1.047 / 1.043; L3 ×1.044 / 1.039; L4 ×1.063 / 1.059; L6 ≈ L4 + 0.6 %.
**A/B PR vs f3fb390 (3 interleaved rounds; NiceMark 6): b62 1e17 ×1.082 (1.076/1.083/1.086;
107.90 → 99.76 s; cycles ×1.111), b60 1e16 ×1.070 (1.068/1.075/1.070; 21.32 → 19.92 s; cycles
×1.054), b62 1e16 ×1.093 (×1.197), b64 ×0.997 neutral (FD off; plan 6 → 7 a launch), 1e14
×1.028/1.034/1.014; NiceMark ×1.029 (b58 weak ×1.018, strong ×1.036 (lowest round ×1.003), b60
×1.034, b62 ×1.033; NiceMark seeds every slot, so it sees only the ballot, the carry test and the
larger batches).** PR side 50–100 MHz slower at the cap on b62. Plans (10 GB, 2,560 MiB): b62 1e17
5 slots / 1,670 MiB / 6,439 batches → PR 9 / 2,457 / 4,009; b60 1e16 4 / 1,566 / 1,350 → 8 / 2,431 /
675; memory and binding bounds now bind first; measured 0.53 survivors per prefix and partition vs
1 assumed; no overflow re-runs. **Exact everywhere** (CUDA full list at levels 1–4 and both PR
forms; levels 5–7/103 the device test; every timed field; lavapipe naga + SPIR-V; lint 16/0;
fmt/clippy ×3). Conflicts with L46/#249 only in the append block (destination untouched → should
rebase cleanly). Box 3.3 h. **Held at the PR cap (5 open); reviewer launched.**

## L49.2 CPU fixed-point prefilter: review fixes and PR #248 (2026-11-07; `L49/REVIEW.md`, `L49/PR-RESULTS.md` "Review follow-up", `L49/raw/*-v2.txt`, `raw/m2/`; PR #248 head 7f5260b = one commit on #247 caef70e)

Review (tests run incl. FX exhaustive 6.63e11 triples, 306 s): merge with small fixes, no defect.
Fixes: `dm` dropped from `Top` (64 → 48 bytes; `const _: () = assert!(size_of::<Top>() == 48)`;
`prefilter_any` recomputes D from `top.p`) — the sort share back to #247's (1.39 % / 1.27 % vs 1.84 /
1.57 at 64 B); sanity A/B on the new head (4 threads, 4 rounds, two loaded rounds discarded):
b60 1e16 2642 → 2298 ms (×1.15), b62 1e17 slice 0 2474 → 2234 ms (×1.107), counts identical;
`survivor` share 21.9 / 22.8 % → 14.5 %. **M2: no test window with unseeded stepped tops can
exist** (every full block seeds: e² − a² ≥ b^(L+f0−1) → floor ≥ L + f0 ≥ k + 2; unseeded tops are
only clipped blocks < ~b/2 numbers at a field's end; search of every b20 4-digit window start
found none); the stepping test now asserts `full_floor ≥ k2` and the body states the coverage.
Dispatch `lean: mid == 2 && k > mid` with the matching assertion; docs/nits applied; title
"fixed-point". Tests 188 + 22, fmt, clippy, `NICE_TEST_CPU_JOIN_REF=3`, whole b42 all pass. **PR
#248 opened 09:00 UTC.** Open program PRs: #241, #246 (on #241), #247, #248 (on #247).

## L46.1 Static bucket order for the top layer: built, exact, ×1.158 at b62 1e17 (2026-11-07, agent; `L46/DESIGN.md`, `L46/RESULTS.md`, `L46/PR-BODY.md`, `L46/raw/`; branches `exp/join-static-buckets` b058bb7 (6 commits), PR-ready squash `pr/join-static-buckets` 318fdae (one commit on f3fb390), rider `exp/join-static-buckets-s15` 4b27507)

Design: a slot's top lands in bucket (key, (root − pc) mod (b−1)) with pc = (c0 + v) mod (b−1), c0 =
P0 mod (b−1) (b^p ≡ 1), so the slot only rotates the class; the host counting-sorts each slice's
top layer once by g = key·(b−1) + c0 and uploads `goff` (nb + 1 words); tlay words 2–3 carry g and
goff[g]; the top kernels append each kept top into its group's segment of `top_rec` with one
counter per (slot, group) (`top_slot` helper: one atomic per plane in `top_fd_kernel`, one per top
in `top_kernel`); a join work item w = slot·nb + bucket reads `nroots` segments g_r = (key,
(root_r − cls − v) mod (b−1)) with consecutive record loads (batches still fill 256 tops across
segment boundaries); **deleted: `top_scan_kernel`, `top_fill_kernel`, `tl`, `top_b`, `work`,
`cursor`, the per-slot count and the per-kept-top `nroots` atomics; STAGES 6 → 4; layouts 11–29 %
smaller; slots/slices/batches unchanged.** `nroots` is comptime in the join (runtime loops → 60
registers or spills); a serial thread-0 scan places the segments (plane-size independent); the
work item's offsets/count/key live in shared memory. **Exact on the final tree** (= base and L38's
lists): parity incl. b50/b54 + b57 frontier; adapted FD-vs-top device test (per-(slot, group)
counts and segment records; 26 fields / 279 batches / 237.9 M tops); certificate test; dense
254,938,965 / 14,396,829 and 120,013,475 / 7,355,827; whole b42 417,789,835 / 16,879,877; 1e14
COMPARE; every timed field every round (b62 1e17 1,020,844,021,499 / 62,584,252,554 …); lavapipe
naga + SPIR-V 8/8; lint 14 shaders 0 flagged; fmt/clippy ×3. Registers (driver JIT of each
process's NVRTC PTX): join 46–48 spill-free in 30/37 processes incl. all 12 timed production
fields (the other 7, 1e14 and register samples: 40 + 8–32 B spills in per-item/per-wave code, no
slowdown); top_fd 108–112; top_kernel 80 → 97–103 no spills (no measurable cost); 5 cubes/SM.
**A/B vs f3fb390 (180 W RTX 3080 m139246, 3 interleaved rounds, equal clocks): b62 1e17 100.38 →
86.68 s ×1.158 (rounds 1.141/1.158/1.158; cycles ×1.174); b62 1e16 ×1.147; b60 1e16 19.675 →
17.049 ×1.154 (cycles ×1.150); b64 1e16 ×1.222; 1e14 b57/60/62/64 ×1.096/1.056/1.055/1.028;
NiceMark 6 rounds ×1.119 (1.103–1.138): b58 weak ×1.145, strong ×1.043, b60 ×1.153, b62 ×1.145.**
Beats L45's ×1.107 ceiling: scan + fill = 9.7 of the 13.7 s saved, the rest the FD kernel's lost
atomics (FD kernel alone ×1.054–1.060) and the join's consecutive record loads. **Rider (stage
checked once per top batch) vs this branch: b62 1e17 ×1.029, b62 1e16 ×1.024, b60 ×1.022, b64
×1.030, NiceMark (2 rounds) ×1.019; exact, lavapipe + lint pass; not in the PR branch yet.**
Conflicts with L48's level-2 append trim (same block; whichever lands second redoes it). Box
2.75 h. → reviewer agent on 318fdae + the rider.

## L49.1 CPU lean prefilter: PR branch (2026-11-07, agent; `L49/PR-RESULTS.md`, `L49/PR-BODY.md`, `L49/raw/`; branch `pr/cpu-join-lean-prefilter` d32f579 = one commit on #247 caef70e; worktree `.worktrees/pr-cpu-join-lean`)

`cpu_join.rs` +329/−41 (~200 lines tests): private `Fx` type (own constants) for the digits; `fresh4`
membership by shifts + six compares joined with `&` (branch-free; masks keep digit d at bit d —
x86 shifts need no reversal); `Top.seed` → gated `Top.gmask` + `Top.dh` (Top 48 → 64 B). The
fixed-point path is the only path for mid = 2 and k > mid (all production shapes); k ≤ mid (b10,
one b20 window) keeps the division form; old `prefilter` body, `smid`, `SmallDiv::rem` removed.
**A/B vs #247 (ivory Zen 2, 3 interleaved rounds, loads ≤ 2.0; 1 / 4 threads):** b60 1e16
partitions ×1.091 / ×1.076; b62 1e17 slice-0 partitions ×1.067 / ×1.106; whole b60 1e14 ×1.051 /
×1.056; b62 1e14 ×1.047 / ×1.064; b64 1e14 ×1.119 / ×1.109. **NiceMark CPU (4 rounds): 798.5 →
868.5 = ×1.088** (rounds 1.069–1.104): b58 weak ×1.097 (1 thread ×1.093), b58 strong ×1.053, b60
×1.113, b62 ×1.074. perf: `survivor` (range test + prefilter) 22.9 % of #247's join → 14.7–15.1 %
(×1.7 cheaper). Exact: every run = #247's counts (b60/b62/b64 1e14 fields; sampled production
partitions); whole b42; `NICE_TEST_CPU_JOIN_REF=3`; FX exhaustive over 6.63e11 triples (299 s on 4
threads). Tests in the PR: `fx_digits_match_the_division` (CI-sized, 4.46e8 triples),
`fx_digits_are_exact_everywhere` (opt-in `NICE_TEST_FX_EXHAUSTIVE=1`), `lean_membership_matches_
the_masks`, `lean_prefilter_matches_the_division_form` (1e6 pairs per base), `production_shapes_
take_the_fixed_point_prefilter`; stepped-vs-divided tops test now compares `dh`/`gmask`; 188 + 22
pass; fmt; default clippy. Caveats: Zen 2 only; RC's ×1.00 is the old L42 number. → reviewer.

## L45.1 Measurement session on #246: top-phase split, lean-join ablation, stage cadence, spills (2026-11-06, agent; `L45/RESULTS.md`, `L45/raw/` (logs, per-process kernel classification, SASS, CUDA, PTX; `analyze45.py`); branch `exp/join-l45-measure` 8a07c05 on f3fb390)

RTX 3080 180 W (m139250); unprofiled field 100.23 s (b62 1e17) / 19.63 s per field (b60 1e16);
every full-kernel run = the exact counts. **A. Top phase (3 profiled runs, medians):** FD kernel
25.23 s = 25.2 % (b60 4.12 s = 21.0 %); clipped launches 0.0 %; `top_scan_kernel` 1.06 s = 1.06 %
(0.21 s); **`top_fill_kernel` 8.63 s = 8.61 % (1.56 s = 7.96 %); scan + fill 9.7 % / 9.0 %** =
0.254 / 0.257 ns per kept top (L31's 0.22–0.26). Profiled vs unprofiled +0.6 % / +2.0 %; one empty
profile mark = 12 µs per batch. Check kernel 9.1 % / 11.3 % (L44 derived 9.5 / 11.4). **B. Lean-join
ablation (3 interleaved profiled rounds, % of field):** base 15.9 / 15.4; **AND 8.3 / 8.3 (not
L44's 1.1 %: #241's top record removed the latency that hid it)**; walk 6.4 / 7.0; prefilter 16.1 /
19.2; stage + flush 1.3 / 1.9; join 48.2 s / 10.2 s. Per-top AND everywhere (TMIN 2^30) costs
×1.094 / ×1.075 (#239 still pays). **Stage cadence (unprofiled A/B, 3 rounds vs every chunk):**
every 8 chunks ×1.022 b62 / ×1.020 b60; once per top batch ×1.020 / ×1.023 (rounds 1.018–1.033;
cycles ×1.03–1.05); every 4 chunks ≈ two thirds of that; all exact, the stage never fills even once
per batch (0 spilled pairs in 6 runs) → barrier waits are ~2.5 s of L44's 23 s unattributed, not
most. **Spills: none in production** — 100 runtime NVRTC→driver JIT compiles gave 47–48 registers,
no spills; L41's 40 + 28 B came from nvcc's offline compile. Pinned-image timing (3 rounds): nvcc's
spill build 1.7–2.9 % slower in the join (1.4–1.5 % of field) than nvcc's spill-free
`__launch_bounds__(256,5)` build; the runtime compile 3.4–3.5 % slower in the join (1.7 % of field)
than that — the gap is NVRTC's PTX, not the JIT; nvcc's PTX only wins with the 5-cube launch bound.
**Verdicts: item 1 (scan + fill < 5 %) not fired → L46 builds (ceiling ×1.107 / ×1.099 if scan +
fill vanish); item 5 no build** (cadence ~2 %, compile path ~1.7 %, spills 0) — once-per-batch
stage check is an exact rider for the next join PR; the AND at 8 % of the field says re-price
L44 §3a/§3f's AND ideas. Box 2.7 h.

## L42.3 CPU FD top certificates: review fixes, b64, PR #247 (2026-11-06, agent + director; `L42/REVIEW.md`, `L42/PR-RESULTS.md`, `L42/raw/pr/`; PR #247 head caef70e = one commit on main 6f060a9)

Review (independent, with tests run): merge with small fixes, no defect; the f64 carry screen's
error ~4e-12 vs margin 2⁻²⁰, 20.7 M adversarial boundary calls agree; step/word counts bounded at
the slice's last prefix. Fixes applied: the missing carry test
(`a_carry_runs_through_words_of_b_minus_1`; fails under both surviving mutations M1 ripple / M4
`cin`, passes on the branch; `L42/raw/pr/mutation-s1.txt`); rustdoc link, test-only derives,
private `MAX_STEPS`/`poww` accessor, `step_by(..max(1))` guard; body: 3e15 NiceMark window, #240's
×1.48–1.61, "413,250 kept; 243,907 seeded", round loads stated, overshoot path (steps once past P
then re-seeds; values below phi + h still fit). **b64 A/B vs main (3 rounds, loads ≤ 2.0): b64 1e16
partitions ×1.039 (1 thread) / ×1.068 (4); b64 1e14 whole field ×1.076 (359.0 → 333.7 s) / ×1.088
(96.1 → 88.3 s); counts identical (5,702,041,796 / 346,647,759).** b64 gains less than b60/b62
(×1.25–1.29): ~2.8× the survivors per partition and 9–10 % of prefixes seeding vs 2.3 % (not
profiled); the CPU takes the stepped path at b64 (unlike #240's GPU kernel) because `Base::cert`
divides by a runtime base at every base. Tests 184 + 22; `cargo doc` 7 warnings = main's 7. The
agent's permission guard refused the amend → two commits; the director squashed them (tree
identical) and opened **PR #247** at 10:25 UTC. Open program PRs: #241, #246 (on #241), #247.

## L41.1 Lean `walk_pf` (FX + MT + GM + RC): PR branch, ×1.086 at b62 1e17 (2026-11-06, agent; `L41/RESULTS.md`, `L41/PR-BODY.md`, `L41/raw/`; branch `pr/join-lean-prefilter` d672887 = one commit on 7832f89 (#241); prototype `exp/join-lean-pf` a150b49 (knob `NICE_EXP_JOIN_PF`), variant `exp/join-lean-pf-cwcopy` d5db28b)

Host tests: FX exhaustive over every (A, P, D) < b² at every base 10–64 = 6.63e11 triples, all
exact (190 s on 9 threads; ignored + `NICE_TEST_FX_EXHAUSTIVE=1` since CI runs ignored tests); in
CI: constants and `dh` vs exact ceilings for every D < b², the Δ < 2³² bound, digits for every
(P, D) at max A and every (A, D) at max P; MT vs the old four-mask test for every digit 4-tuple at
every base (2.1e8) + 1e7 random; end-to-end lean vs division form on 1e6 random pairs per base
(4.4 s release). SASS of the round before the stage at b62, predicted → actual: L0 71/71, L1 56/59,
L2 48/51, L3 45/47, L4 39/41 (ALU 45 → 35 → 28 → 24 → 21; b60 69 → 41, b64 64 → 43). MT as
specified did not shrink (NVVM split `(hit & 1)` on right shifts into four 64-bit compares →
level 2 at 60); fixed by holding every digit mask bit-reversed and testing the sign bit of
`hi32(seen << g)`, one funnel shift per digit. The residual +2 per level is a ptxas fallback (from
L1 on it stops proving convergence at the walk's vote/plane barrier: +3 issued per round; cause
not found). Registers 40 → 45 at b60/b62 (45–47 b64), ≤ 48, 5 cubes/SM kept; **some compiles of
the same kernel land on 40 registers with 28–44 B spills** (CubeCL's dynamic shared array hides the
5-cube limit, ptxas aims for 6; which compile spills depends on CubeCL's shared-array order per
process; spilled values are per work item/batch, never in the walk; A/B rounds agree to 0.1–0.6 %).
Exact (levels 3 and 4, timed binary and head): parity incl. b50/b54 + b57 frontier, #240's device
test, certificate test, dense fields, whole b42, 1e14 COMPARE, every screen/A/B field = the exact
counts; lavapipe naga + SPIR-V 8/8; lint 16/0 (JoinKernel b57 constant divisions 36 → 26); fmt,
clippy ×3. RC's clipped path covered by the CPU-reference small windows (a mutant without the range
test fails at b20 [58945,160000) and adds 26 / 5 survivors at b57 / b62 1e14). **Screen (2 rounds,
time / cycles):** L1 ×1.028 / 1.038 b62 1e17, ×1.037 / 1.063 b60; L2 ×1.055 / 1.077, ×1.076 /
1.087; L3 ×1.067 / 1.078, ×1.093 / 1.120; L4 ×1.075 / 1.097, ×1.111 / 1.143; plane-rounds
unchanged (+0.003–0.008 %). **A/B vs 7832f89 (180 W, 3 interleaved rounds): b62 1e17 ×1.086
(109.0 → 100.4 s; cycles ×1.103), b62 1e16 ×1.086 (×1.075), b60 1e16 ×1.122 (×1.126), b64 ×1.070
(×1.104), 1e14 ×1.027/1.017/1.006/0.997 (noise); NiceMark 6 rounds ×1.061 (rounds 1.056–1.063):
b58 weak ×1.070, b58 strong ×1.041 (lowest round ×1.007), b60 ×1.058, b62 ×1.068.** The leaner
round draws more power per cycle: the PR side ran 29–48 MHz slower at the cap (opposite of the
scoping's guess). Not taken: clip words copied to plain shared once per batch (×1.003 / ×1.012,
noise). Box 59373929 destroyed (~4.7 h). → reviewer agent before the PR.

## L42.2 CPU FD top certificates: PR branch (2026-11-06, agent; `L42/PR-RESULTS.md`, `L42/PR-BODY.md`, `L42/raw/pr/`; branch `pr/cpu-join-fd-tops` fba5431 = one commit on main 6f060a9; worktree `.worktrees/pr-cpu-join-fd`)

New `common/src/cpu_top_fd.rs`: five packed digit-array additions per step with trimmed word
counts (14 word adds per step at b60/b62 vs the prototype's 21); seed on a key's first prefix,
after a gap > 4h, or when a walk does not land on P; the seed converts P, P², P³ without a
hardware divide and builds the three difference arrays by shifts/additions; carry test = f64
screen + exact fallback; digit count from a bit-length table; kept tops step `pc`/`dm` by one (no
u128 division except at seeds). `CpuJoin::tops`: unclipped blocks always stepped; clipped blocks
and non-fitting fields keep `Base::cert`. No knobs. **A/B vs main on ivory (Zen 2, AVX2; 3
interleaved rounds, loads ≤ 2):** b60 1e16 partitions ×1.274 (1 thread) / ×1.289 (4); b62 1e17
slice-0 partitions ×1.264 / ×1.246; b60 1e14 whole field ×1.224 / ×1.224; b62 1e14 ×1.155 /
×1.163; counts identical every run (b60 1e14 1,326,103,590 / 84,383,498; b62 1e14 1,470,093,637 /
87,495,922). **NiceMark CPU nice-only (4 rounds, 4 threads, 150 s): score ×1.186 (673.2 → 798.7)**;
b58 weak ×1.141 (1 thread ×1.142), b58 strong ×1.099, b60 weak ×1.336, b62 weak ×1.241. Exact:
new random-run test bases 10–64 (1,860,723 stepped blocks, 243,907 seeds, gaps/backward/clipped:
certificate, `pc`, `dm` = `Base::cert`); new production-field test b42–b64 (3,698,847 tops
identical in order); `check_partitions` now compares tops (windows + opt-in reference,
`NICE_TEST_CPU_JOIN_REF=3`/`16` pass); whole b42 417,789,835 / 16,879,877; `cargo test --release`
183 + 22; fmt; default clippy. → reviewer agent before the PR.

## L43.1 Per-wave base trims: ×1.017 at b62 1e17 → parked (2026-11-06, agent; `L43/RESULTS.md`, `L43/raw/`; branch `exp/join-wave-base` 0e1ba4e on 7832f89, bitmask `NICE_EXP_JOIN_WB`: 1 TT shuffle transpose, 16 TT2 cheaper transpose stage, 2 WH wave-load hoist, 4 AU fixed-trip AND loop, 8 PC `pc` from the bucket kernel)

Screen (one binary, 2 interleaved rounds; time ratio (cycles)): TT ×1.012 (1.026) b62 1e17 /
×1.012 b60; TT2 ×1.013 / ×1.013; WH ×1.015 / ×1.023; **AU ×0.995 / ×1.000** (the AND is bound by
shared loads; cutting ALU there loses ~30 MHz at the cap); **PC ×0.993 / ×0.994** (swaps 16 ALU
instructions for a dependent global load on the latency-bound wave-load chain); all four ×1.018 /
×1.022; **TT2 + WH ×1.023 / ×1.026**. A/B of TT2 + WH vs 7832f89 (180 W, 3 rounds, NiceMark 4):
**b62 1e17 ×1.017** (108.26 → 106.43 s; rounds 1.011/1.024/1.019; cycles ×1.016), b62 1e16 ×1.022,
**b60 ×1.019**, b64 ×1.059 (a b64 split: TT2 ×1.017, WH ×1.013, pair ×1.039 — not investigated),
1e14 ×1.000 / 0.978 / 1.010 (noise), NiceMark ×1.024 (lowest scenario b58 MSD-strong ×0.998).
Against L41's estimates: TT at the top of its 0–1.7 s range (−1.3 to −1.4 s); WH −1.6 s vs −0.4 s
from instruction count (the list→entry latency L39 suspected is real). **Parked: below the 3 %
kill line.** Exact with all four on (WB=31) and with WB=15: parity incl. b50/b54, #240's device
test (237.9 M tops), certificate test, dense b58/b62, whole b42, 1e14 COMPARE, every timed
field = L38's counts; lavapipe naga + SPIR-V 7/7 (TT falls back on 8-lane subgroups); lint 16/0;
fmt/clippy ×3. AU's invariant (every listed entry's mask has exactly 2k digits, key level or not)
holds by construction (§1). Registers: WB=0 40; 15/31 46; WH alone 47–48; AU 48; TT/TT2 40 +
12 B spills; **WB=19 40 + 8 B spills (the work-item index `w`)** — fails the no-spill gate as
written; AU fully unrolled took 64 registers (replaced). Direct SPIR-V JoinKernel 133–136 →
136–139 blocks. Box 2.9 h.

## L42.1 CPU join profile on ivory, and FD top certificates on the CPU (2026-11-06, agent; `L42/SCOPING.md`, `L42/raw/`; worktree `.worktrees/l42-cpu-join-prof`, scratch prototype `l42_fd.rs`, uncommitted)

Ivory = Zen 2 (EPYC Rome) VM, 4 vCPUs, AVX2 only (`scan_avx2`); ~25 idle CLI processes (load
0.5–1.2). Release build of `nice_client`, default features, no GPU deps: 2 min 09 s, 545 MB target.
Phase split (rdtsc counters on a scratch branch + `perf` + the pristine NiceMark run, score 665;
same within 0.3 points at 1 and 4 threads): **production shapes (b60 1e16, b62 1e16, b62 1e17
slices): top certificates 42–43 %, AND scan + survivors ~55 % (scan 28–29, prefilter 17–18, full
check 8–9), extend + lists ~1 %, sort ~1 %**; b60 1e14: 35 / 36 / 7+22 / 1; b62 1e14: 27 / 33 /
9+30 / 1. `Base::cert` + `divrem_w4` = 40.5 % of the join; 57 % of `Base::cert`'s samples sit on
two hardware `div`s in `digits_w` (per-digit `% b`, `/ b` with a runtime base). ~12 % of cycles are
branch mispredictions (survivor extraction, prefilter early exits). **FD top certificates:** `tops()`
visits a key's prefixes in ascending order within a partition → consecutive P differ by h = b³,
#240's five digit-array adds step in h; gaps ≤ 4 stepped, larger seed (2.3–4.7 % of slots).
Certificate alone ×1.6–1.8 vs `Base::cert`; **in place, whole partitions, interleaved 2 rounds: FD
×1.10–1.20 at production shapes (mean ×1.16) at 1 and 4 threads; FD + L41's lean prefilter
×1.23–1.29 (mean ×1.26).** Exact: FD cert = `Base::cert` on ~19 M slots (b60/62/64); whole b60 and
b62 1e14 fields with a per-slot self-check → identical survivor/checked counts; `cpu_join` tests,
the opt-in production-field reference test (b42–b64) and whole b42 (417,789,835 / 16,879,877) pass.
Point 4: the CPU join has #215's prune (`FieldSetup::fc`, `prune_bottoms`; cuts bottoms 43–65 %);
no transpose benefit (AND arithmetic 0.3 of ~2.3 cycles per AND; a bit-sliced version ≤ ~4 %);
the survivor prefilter is `walk_pf`'s arithmetic: FX+MT+GM port directly, ×1.05–1.08 alone, exact;
RC ×1.00 (drop). Caveat: Zen 3/4 (Anvil, demoux) divide faster → smaller share and gain there;
AVX-512 makes the scan cheaper → share back up. → PR agent launched (`L42/PR-BRIEF.md`).

## L40.1 Group walk over the AND group's 8 pass words: ×1.056 at b62 1e17 but b58 MSD-strong ×0.963 → parked (2026-11-05, agent; `L40/RESULTS.md`, `L40/raw/`; branch `pr/join-group-walk` f8a27cc = one commit on af21136 (#241) with a `#NNN` CHANGELOG line; variants `exp/join-group-walk-{p1,linear,f,h,h2,f2}`, counters `exp/join-rounds-base`, `exp/join-group-walk-rounds`)

Head kernel = H2 (first word picked before the walk). RTX 3080 at 150 W, 3 interleaved rounds vs
af21136: **b62 1e17 ×1.056** (1.058/1.054/1.058; clock-normalised ×1.120), b62 1e16 ×1.065
(×1.081), **b60 1e16 ×1.074** (×1.104), b64 ×1.050 (×1.059); **1e14 b57/60/62/64 ×0.955/0.970/
0.969/0.963**; NiceMark (6 rounds) ×1.030: MSD-weak b58 ×1.062, b60 ×1.045, b62 ×1.051, **MSD-strong
×0.963** → fails "no scenario < ×0.98". The PR side runs 40–60 MHz lower at the cap (more ALU work),
hence the higher clock-normalised ratios. Counters: rounds per group 23.97 → 15.48 (×0.65) at b62
1e17, 32.7 → 19–20 (×0.61) at b60; lane utilisation 24.9 → 38.5 % (23.5 → 38.5 %); less than the
predicted half because lanes are uneven (a plane runs 2.4× a lane's mean bits; Poisson would give
1.9×). Round body 139 SASS vs 110 (19 = the word pick, only when a lane needs a new word). The
residue test stays (clipped tops' ranges are invisible to the AND; it rejects a few pairs per field
at the edges). **Small batches (< 192 tops) save no rounds** (plane-rounds identical to the base at
b57/b62 1e14), so the extra body cost is pure loss there; variants: P (group walk everywhere) MSD-
strong ×0.959; F (base walk for small batches) 40 regs + 20 B spills, ×0.935; H (one chunk per pass)
×0.975 screen; H2 ×0.991 screen / ×0.963 A/B; F2 (L37's mode-2 loop for small batches) ×1.020
screen / ×0.964 over 6 A/B rounds, spills. MSD-strong swings ±4 % between sessions on one binary →
only A/B rounds count. Exact everywhere (parity incl. b50/b54, #240's device test, certificate test,
dense, b42, 1e14 COMPARE; lavapipe naga + SPIR-V 7 tests, no overflow; lint 16/0; fmt/clippy ×3;
P and F2 too). Registers 46–47, no spills (base 40); 5 cubes/SM (shared-bound). **Parked:** next
try = a higher gate for the group walk with MSD-strong measured over ≥ 6 rounds from the start, and
a SASS look at the work-item/wave code rather than the walk. Box 4.6 h.

## L39.1 One record per bottom entry: neutral, closed (2026-11-05, agent; `L39/RESULTS.md`, `L39/raw/`; branches on af21136: `pr/join-bottom-record` 08c9d90 (= F), `exp/join-bottom-record-r8` 746a1fc (E), `exp/join-bottom-record-r4` 72d1b85 (F), `exp/join-entry-sectors` c27c3ce (sector-count test))

E = 32-byte record per (slot, entry) with mask, q0, q1, r0 (+3 pad; `bp_r` leaves the join; +16 B
per slot-entry); F = 16-byte record (mask, q0, q1) beside `bp_r` (same bytes as before; r0 needs
18 bits and the 16 bytes have 10 free). **Sectors per entry measured on the production bucket
lists** (a warp's 32 lanes span ~1,000 class entries): base 2.50–2.54, E 1.00, F 1.71–1.73.
Screen E / F vs af21136 at b62 1e17 / b62 1e16 / b60 1e16: E ×0.982 / 0.999 / 0.995 (slightly
slower everywhere: doubled bytes), F ×0.997 / 1.015 / 1.004. **A/B of F vs af21136** (RTX 3080 at
its default 320 W, still `SW power cap` throttled; 3 interleaved rounds; both sides 1880–1892 MHz):
b62 1e17 ×0.997 (86.78 → 87.07 s), b62 1e16 ×1.004, b60 ×1.006, b64 ×1.003, 1e14 noise, NiceMark
×1.009 (no scenario < ×0.98). **Below the bar; closed.** Why: cutting the entry gather's sectors by
32 % (F) or 60 % (E) does not move field time, so in the full kernel the entry gather is not
sector-bound: the entry arrays are 9–14 MiB per launch and `bp_r` 0.4 MiB (the top arrays #241
fixed were ~250 MB each); L37's 10.5 s for "entry loads" came from a stripped kernel with an exposed
dependent load chain (list → entry) that the other cubes' AND/walk work hides in the full kernel.
**Lesson for the ablation method: a part's cost in a stripped kernel is an upper bound; latency-
bound parts shrink when the rest of the kernel is present.** Exact on the full list (parity incl.
b50/b54, #240's device test 24 fields / 259 batches / 309.9 M tops on this card's plans, certificate
test, dense, b42, 1e14 COMPARE, every field = the exact counts, NiceMark join survivors; lavapipe
naga + SPIR-V 7 tests; lint 16/0; fmt; clippy ×3). Registers unchanged (join 40; bucket 40/39/40
vs 40/39/38). Box 2.0 h.

## L38.1 One 32-byte record per top: PR #241 (2026-11-04, agent; `L38/RESULTS.md`, `L38/PR-BODY.md`, `L38/raw/`; branch `pr/join-top-record` af21136 = one commit on main 6f060a9, +64/−87 in cubecl_join.rs + join_plan.rs; prototypes `exp/join-top-record-scalar`, `exp/join-top-record-vec`)

`top_p`/`top_m`/`top_r`/`top_x` → one `top_rec` of 8 u32 per top (`TOP_REC_WORDS`); both top kernels
(incl. the clipped launch) write it; the join's batch load reads words 2–7 from one sector;
`check_kernel`, `read_checked`, `v_part` and #240's device test read it; `top_b` and the shared
layout unchanged; the footprint counts one buffer (largest per-slot buffer now, but cannot bind
before the survivor bound: plans identical both sides). Scalar loads tied with `Vector<u32,4>`
loads (kept scalar: 40 vs 44 registers). **A/B vs main, RTX 3080 at a 180 W cap, 3 interleaved
rounds, medians:** b62 1e17 120.37 → 109.46 s **×1.100** (rounds 1.100/1.100/1.075; clock-
normalised ×1.034); b62 1e16 ×1.076 (×1.057); b60 1e16 ×1.060 (×1.029); b64 1e16 ×1.091
(×1.060); 1e14 b60/b62/b64 ×0.977/0.990/1.021 (noise ±3–7 %); **NiceMark ×1.050** (1.051, 1.049;
b58 weak ×1.036, strong ×1.012, b60 ×1.070, b62 ×1.083). The PR side ran 35–75 MHz higher at the
cap (fewer sectors → less power → more clock), so in cycles the saving is 4.3 % at b62 1e17 (10.9 s
in time vs L37's 12–16 s estimate); on an uncapped card expect between the columns. Top kernels
alone unchanged (±0.8 %). **Exact** on `a9495ec` and `6539b9e`: parity incl. b50/b54, #240's device
test on the record (26 fields, 279 batches, 237.9 M tops), certificate test, dense fields, b42,
1e14 COMPARE = main, every A/B field = main's exact counts, NiceMark whole-field scenarios;
lavapipe naga + SPIR-V all `cubecl_join` wgpu tests; lint 16/0; fmt; clippy default, gpu, gpu +
cubecl-spirv. Registers = main (join 40, top 80, top_fd 108/110, check 38/34; b64 variance is
CubeCL's). **PR #241 opened 11:20 UTC.** Incidents: GitHub refused SSH pushes from ivory 09:47–
09:57 (HTTPS 500s too; the commit travelled as a bundle and was pushed with gh's token); the agent
once ran `git push --force` against upstream by mistake — refused (no push access), upstream main
untouched (6f060a9, no push event).

## L37.1 Join kernel breakdown on main 6f060a9 by ablation (2026-11-04, agent; `L37/RESULTS.md` §1, `L37/raw/`; branch `exp/join-l37-ablate` 64f986c, switches `NICE_EXP_JOIN_ABL`, `NICE_EXP_JOIN_TMIN`)

RTX 3080 at 150 W, each mode a separate profiled kernel, 3 interleaved rounds; each part = the
extra cost of adding it to the previous mode. b62 1e17 (129.7 s field, join 72.4 s), b60 1e16 in
brackets (15.2 of 25.7 s):
| part | s/field | % of join | % of field |
|---|---|---|---|
| base: top batch gather into shared, entry loads + prefilter terms, transposed copy, per-chunk checks | 29.7 (5.7) | 41.0 (37.9) | 22.9 (22.4) |
| AND (transposed digit ORs) | 3.7 (0.7) | 5.1 (4.4) | 2.8 (2.6) |
| walk (rounds, bit pops, residue test) | 11.3 (2.3) | 15.6 (15.5) | 8.7 (9.1) |
| prefilter `walk_pf` | 24.2 (5.7) | 33.4 (37.6) | 18.6 (22.2) |
| stage + flush | 3.6 (0.7) | 4.9 (4.7) | 2.7 (2.7) |
**The AND is 5 % of the join (0–2 % clock-corrected); survivor handling is 54 % of the join = 30 %
of the field.** Walk lane utilisation 24.8 % (b60 23.5 %): 1.28e11 plane-rounds per field, 3.36 per
(plane, slot, chunk) (4.45 at b60); 0.84 pass bits per lane-chunk (1.29 per lane with an entry);
`walk_pf` ≈ 52 SASS instructions ≈ 16 SM-cycles per round. **The residue test never rejects in
production** (pass bits = in-range survivors to within 4 of 1.02e12). #239 on main: per-top AND
back = +12.5 s of join → #239 is ×1.095 on the field (×1.072 b60). **Inside the base: gathering
each batch's tops into shared is 18.6 s = 26 % of the join = 14 % of the field; `tl` 0.35 s, `top_m`
2.5 s, `top_r` + `top_x` 15.7 s** (random 2-word reads from separate arrays: 3–4 sectors per top,
7.6e10 top loads per field). Entry loads + prefilter terms 10.5 s (14 %); transposed copy, barriers,
work items, atomics ~1 s; stage-check cadence (4 vs 8 chunks) no reliable difference.

## L37.2 H1 walk compaction and H2 shuffle register LUT: exact, slower, killed (2026-11-04, agent; `L37/RESULTS.md` §2–3; branches `exp/join-walk-compact` 77241bc (`NICE_EXP_JOIN_COMPACT`), `exp/join-shfl-lut` 449f793 (`NICE_EXP_JOIN_SHFL`))

H1 (`COMPACT=1`, warp prefix sums + shuffles, every lane tests a survivor): b62 1e17 ×0.940, b62
1e16 ×0.937, b60 ×0.962, b64 ×0.912, NiceMark ×0.923 (MSD-strong ×0.834); 48 registers + 32 B
spills, SASS 1480 vs 1088. Exact on the full list (CPU reference incl. b50/b54, dense, b42, 1e14
COMPARE, every A/B field; lavapipe naga + SPIR-V with 8-lane subgroups; lint 0; wgpu supports the
shuffles). Why: at this density compaction only cuts a plane-slot from ~4.1 rounds to ~1.9; the
round body is 172 SASS vs 110 with 12 shuffles; ~50 instructions of CubeCL prefix-sum loop per
slot-chunk even with no bits; ×1.01–1.08 in SM cycles but 70–135 MHz lower clock at 150 W → loses
in wall time. **`COMPACT=2`** (one walk per lane over both entry slots, no shuffles, 45 registers):
exact; b62 1e17 ×1.015, b62 1e16 ×1.014, b60 ×1.026, b64 ×1.012, NiceMark ×1.017 (b60 MSD-weak
×0.982), 1e14 ×0.99–1.02 → real, under the bar, parked. H2 (register LUT, one shuffle per digit):
b62 1e17 ×0.953, b60 ×0.969, b62 1e16 ×0.976; AND-only ablation ×0.909–0.919; 47 registers; same
or higher clock; exact. Why: shuffles use the same pipeline as the shared loads at the same rate,
the two plane-wide loops run more rounds than the per-lane loop, and the AND was 5 % of the join.
**Next brief (L38): one 32-byte record per top** (est. 12–16 s per b62 1e17 field, 9–12 %).

## T1 Demoux telemetry on the merged stack (2026-11-04, director; data.nicenumbers.net PostgREST, read-only; raw JSON in `TELEMETRY/`)

demoux (RX 9070 XT, RADV GFX1201, wgpu<spirv>; Ryzen 5 5600X, threads 4, 2 fields in flight) has run
build 6f060a9 (3.4.8-dev = main with #235–#240) since 2026-11-03 10:47 -05:00; 1,842 b60 1e16
fields with survivors by 00:47 -05:00 on 11-04, 0 disqualified, 0 numbers found. Per-field
processing time (median, telemetry `processing_secs`; rate = 1e16 / proc):
| build | n | proc s | elapsed s | numbers/s |
|---|---|---|---|---|
| 3.4.7-dev 8c088a2 (10-30) | 153 | 29.8 | 85.6 | 3.36e14 |
| 3.4.7-dev 18cba8b (10-30) | 107 | 31.3 | 88.7 | 3.19e14 |
| 3.4.8-dev 9bde4a8 (11-03, pre-stack main) | 97 | 32.2 | 92.7 | 3.10e14 |
| **3.4.8-dev 6f060a9 (the stack)** | 1842 | **14.2** | **39.6** | **7.05e14** |
**×2.27 per field on AMD** vs the pre-stack main (×2.1–2.3 vs the October builds), above the 3080's
×1.80 at b60 1e16 (L36.1). Zero-work submissions: 160 of 1,000 recent (and 61 of 700 earlier)
come in bursts of ~50 within two seconds (13:47, 22:15, 23:32, 00:33) with `launches 0`,
`survivors 0`, `slots 16`, processing ~0.1 s. **Explained, not a defect:** 149/160 have a repeated
digit in the field's own certificate (common leading digits of start^k and (end−1)^k, k = 2, 3;
0/840 normal fields do); the other 11 are eliminated range by range — the per-range certificate
leaves 0–2 of their 7,200 sub-ranges live (a normal field: 5,209), and the client's deeper MSD
interval analysis takes the rest (one of them launched 225 times and found nothing). The same
bursts appear on mayalaran (5/288), the fleet's 3.4.7 (3060 5/347, 4060 55/365) and demoux's 10-30
build (80/233): they are consecutive impossible fields, pre-existing behaviour. The fields'
`canon_submission_id` is None for new fields of both kinds (set later by the server).

## L36.1 The five open PRs on one tree vs main, and the profile after them (2026-11-03, agent; `L36/RESULTS.md`, `L36/raw/`; branch `exp/join-all5` 6ddab24 = exp/join-all3 + #240 c7ef3c8 + #239 775b6d9, CHANGELOG-only conflicts, cubecl_join.rs auto-merged = union of the two diffs)

RTX 3080 on machine m137673 **capped at 150 W** (not the 180 W of L29–L35: absolute seconds
not comparable, ratios are; clock wandered ~10 % per binary over the session). main 04693ac vs
all5, 3 interleaved rounds, medians of device s/field:
| field | main → all5 | ratio | product of per-PR ratios |
|---|---|---|---|
| **b62 1e17** | 280.24 → 148.92 | **×1.882** | ×1.843 |
| b62 1e16 | 23.01 → 11.77 | ×1.955 | ×1.790 |
| b60 1e16 | 52.65 → 29.22 | ×1.802 | ×1.760 |
| b64 1e16 | 64.93 → 41.85 | ×1.552 | ×1.560 |
| NiceMark | 3108.8 → 4991.8 | ×1.606 | ×1.625 |
Every round of every field faster (×1.55–1.97); spreads all5 0.1–0.6 % (b60 5.3 %), main
0.9–2.8 %. all5 ran at a lower clock than main (1074 vs 1162 MHz) → ×1.882 is conservative;
clock-normalised ×2.04; a late pair at similar clocks ×1.962 (140.1 vs 274.9 s). #240 gains more
at 150 W (top kernel ×1.70–1.74 vs ×1.585 at 180 W). **Exact:** CUDA parity incl. b50/b54, #240's
device test, #235's certificate test, both dense fields, whole b42; 1e14 COMPARE = main = the PR
bodies; whole-field counts = all3's exact counts every round; lavapipe naga + SPIR-V parity; lint
16 shaders 0 flagged. **Profile all5 b62 1e17** (main on the same box in brackets): top 29.7 %
(42.5; 116.5 → 40.6 s, ×2.87), bucket 1.9 % (0.9), **join 56.1 %** (50.4; 138.2 → 76.7 s, ×1.80),
check 8.2 % (4.1), other 4.1 % (2.0). b60 1e16: top 24.3 % (34.7), join 59.7 % (56.6), check 9.8 %.
The timers cannot split the join into AND and walk.

## L36.2 What a stepped top-kernel slot still pays for, and three exact trims (2026-11-03, agent; `L36/SCOPING.md`, `L36/raw/abl_*.txt`; branch `exp/top-fd-ablate` 47c1b36 on all5)

Stepped slot 0.219 ns per prefix at b62 1e17, 0.212 at b60 (150 W box). Ablation (9 rounds each),
share of the slot (b62 / b60): digit scan 32.5 / 29.9 % (per-digit c0 test and selects 19, run-of-
(b−1)s bookkeeping 14.5, the digit/bit work 6); append 17; carry test 14 (one cost with x mod
b^c0: 13); step 13 (registers 110 → 80 without it); ndig_fast power-table compare 6; carry test +
ndig together 22.5; floor with all six removed 30. In sequence without double counting: append 17,
scan 22, carry+ndig 22, step 8, floor 31. **Skipping the scan when the digits above c0 did not
change cannot work:** per lane they change on 35 % of steps at b62 (4 % at b60) and c0 never
changed in 1.1e9 stepped lanes, but a warp must scan if any lane needs it: 99.6 % of warp-slots at
b62 (85 % at b60). SWAR distinctness and fusing the two scans do not help (the cost is
bookkeeping). **No single change reaches 25 %.** Three exact trims prototyped behind switches:
carry c0 and b^c0 − d across steps (no power-table reads per step) −14.4 / −14.3 %; a
bookkeeping-free path for scanned words wholly above c0 −6.7 / −5.5 %; stepping slots skip forming
a, e and the clip test −2.5 / −1.8 %; **all three −22.3 / −22.9 % of the slot (0.218 → 0.170 ns)
= ×1.041 at b62 1e17 (139.7 → 134.3 s), ~×1.04 b60, exact counts**; pass #240's device test on
CUDA and lavapipe (naga + SPIR-V; blocks 298–310 → 325–343). **Parked: below the bar** (worth
~2 % from the c0 carry alone); the FD kernel is now ~20 % of a b62 1e17 field, the join 56 %.

## L35.2 PR #240: `pr/top-fd` on #237 (2026-11-02, agent; `L35/RESULTS.md` §12, `L35/PR-BODY.md`, `L35/raw/pr-box/`, `raw/analysis_pr.txt`; head c7ef3c8 = one commit on 51410e7, +1495/−169 in cubecl_join.rs)

One FD path (the measured mode, binary d2/d3 stepping); constants `TOP_FD_MIN_UNITS = 2^17`
(slot grouping for small top layers), `TOP_FD_AT_POW2_BASES = false`; `top_kernel` kept for
excluded bases and clipped blocks (`only_clipped`, compiled at device creation); ignored timing
test `cubecl_cuda_top_fd_timing` (env `NICE_TEST_TOPFD_TIMING`, like the other test harnesses).
**Final A/B vs #237 alone** (RTX 3080 180 W, interleaved, medians of 2 rounds; SM 1399–1434 MHz
#237 / 1417–1442 PR):
| field | #237 → PR s/field | ratio | per round |
|---|---|---|---|
| b62 1e17 | 182.3 → 168.8 | **×1.080** | 1.081, 1.078 |
| b62 1e16 | 15.31 → 13.72 | **×1.116** | 1.120, 1.112 |
| b60 1e16 | 36.01 → 33.82 | **×1.065** | 1.061, 1.068 |
| b58 1e16 | 57.42 → 55.03 | ×1.043 | 1.058, 1.029 |
| b64 1e16 (FD off) | 51.23 → 51.14 | ×1.002 | 1.036, 0.968 |
| NiceMark | 4415 → 4431 | ×1.004 | 1.014, 0.993 |
Clock-normalised b62 1e17 ×1.059. **Smaller than on the #235+#236+#237 tree (×1.143 / ×1.136 /
×1.084): 13.5 s saved per b62 1e17 field vs 18.3 s there; the agent did not profile why** (part
of the top kernel's time hides behind the slower join without #236?). Kernel alone on the PR
branch: b62 0.366 → 0.229 ns per prefix-slot (×1.585), b60 ×1.483, b58 ×1.605; a stepped
partition 0.190–0.198 ns. **Counts at 1e16/1e17 are not run-to-run identical on this base** (#235's
timing-dependent stage overrun, removed by #236; both sides vary by a few ppm; found 0 everywhere;
1e14 COMPARE identical to the digit; on the #236 tree every count identical). Exact: new device
test (26 fields, 279 batches, 23 clipped, 237.9 M tops; lavapipe naga + SPIR-V 21 fields),
certificate test = #235's counts, join parity CUDA + lavapipe ×2, dense b58/b62, whole b42, lint
16 shaders 0 flagged (TopKernel@57 still compiled), fmt/clippy. Registers 108–110, no spills,
2 blocks of 256 per SM; direct SPIR-V 298–310 blocks (< TopKernel's 368–386). **PR #240 opened
11:55 UTC**, stacked on #237 (on #235); the body explains the NiceMark neutrality (bit-reversed
partition samples seed every slot) and justifies on whole-field runs. Open program PRs = 5.

## L34.2 Gate screen and PR #239 (2026-11-02, agent; `L34/RESULTS.md` §11–12, `L34/PR-BODY.md`, `L34/raw/`; branch `pr/join-transpose-and` 775b6d9 on #236 fb05597)

Gate screen on #235–#237 (hybrid fcd6581, G=4, 2 interleaved rounds): MIN=128 / **192** / 256 →
b62 1e17 — / ×1.074 / ×1.065; b62 1e16 ×1.092 / ×1.063 / ×1.080; b60 1e16 — / ×1.078 / ×1.065;
b64 1e16 — / ×1.173 / ×1.149; 1e14 b60/b62/b64 ×0.989/0.953/0.970 / ×0.979/0.934/0.944 /
×0.963/0.939/0.970; NiceMark ×1.085 / ×1.107 / ×1.075; b58 MSD-strong ×0.992 / ×1.023 / ×0.999.
Any gate fixes the NiceMark small-bucket case; **no gate fixes 1e14 (×0.93–0.98), even 256 which
transposes nothing there: the cost is the kernel's footprint** (2 KiB shared → 5 cubes/SM instead
of 6, plus one barrier per batch). PR branch: one commit on fb05597, `TRANSPOSE_MIN = 192`,
`AND_GROUP = 4`, no knobs; cherry-picks clean, applies on exp/join-all3 too (CHANGELOG only).
**A/B on #236 alone:** b62 1e17 ×1.055 (183.9 → 174.3 s), b62 1e16 ×1.050, b60 ×1.062, b64 ×1.176,
1e14 b60/b62/b64 ×0.978/0.959/0.975, NiceMark ×1.075 (MSD-strong ×1.017); counts identical;
clocks within 1.3 % at 178–180 W. Registers 40 (= base), 0 spills, SASS 784 → 1,088, shared
14,344 → 16,392 B. Exact at the head: parity incl. b50/b54, dense fields, whole b42 (also all with
`TRANSPOSE_MIN = 0`), 1e14 COMPARE = #236, lavapipe naga + SPIR-V (133–136 blocks), lint 0
flagged, fmt/clippy clean. **PR #239 opened 10:40 UTC** (stacked on #236; the 1e14 caveat is in
the body). Not taken: survivors' top ids from `tl` frees 1 KiB shared but costs 45 registers
(still 5 cubes/SM; 1e14 results mixed).

## L35.1 Top kernel by finite differences across a batch's partitions: prototype A/B (2026-11-02, agent; `L35/DESIGN.md`, `L35/RESULTS.md`, `L35/raw/`; branch `exp/top-fd` fd58370 on `exp/join-all3` 0f1a8a7; switch `NICE_EXP_TOP_FD` = 0/1/2)

An unclipped block a = P·b^f0 has a^k = P^k·b^(k·f0): a², a³ are P², P³ shifted with zeros
below, and consecutive partitions are consecutive P, so the kernel keeps the detailed FD's five
packed digit arrays for n = P (23 words at b62 1e17) and steps them by additions; long division
only when a slot seeds (first slot of a batch, or after a gap); the two clipped partitions per
slice go to the old `top_kernel` (`only_clipped`). Production batches are `chunks(0..nparts)`:
consecutive; only P = plo / phi clip. Mode 2 (measured) also steps d2/d3 in binary.
RTX 3080 180 W, interleaved, medians, FD off → FD=2 (binary F 3574f0f):
| field | ratio | per round | s/field |
|---|---|---|---|
| b62 1e17 (5 rounds) | **×1.143** | 1.134–1.154 | 146.1 → 127.8 |
| b62 1e16 (3) | **×1.136** | 1.127–1.143 | 12.23 → 10.76 |
| b60 1e16 (3) | **×1.084** | 1.084–1.095 | 27.40 → 25.27 |
| b64 1e16 (3) | ×0.985 | 0.972–1.011 | → FD off at power-of-two bases (2111f09) |
Head H (post-A/B fixes): b62 1e17 ×1.129 (3 rounds), b62 1e16 ×1.135, b60 ×1.101. Kernel alone:
b62 1e17 0.363 → 0.229 ns per prefix-slot (×1.59), b60 0.333 → 0.226 (×1.47); a stepped slot
0.198 ns at b62 (×1.83 vs top_kernel), a seeded slot 0.350 (the seed is 31–36 % of the FD kernel);
the step's additions are unmeasurably small — what remains is the two certificate scans, the
remainder, the carry tests and the append (one atomic per plane). **NiceMark ×1.000** (rounds
1.015/0.999/1.014) after 6c8db87 compiles the clipped-block kernel at setup (before: ×0.93, all
from b58 MSD-weak ×0.72 = JIT compile inside the timed sample); NiceMark samples partitions in
bit-reversed order, so every slot seeds there and it cannot see the stepping gain. 2111f09 also
splits a batch's slots into groups when the top layer is under 2^17 prefixes: b62 1e14 ×1.16 →
×1.33, b57 1e14 ×1.38 → ×1.42. Registers (ptxas sm_86, no spills): top_kernel 80, FD mode 1 80,
mode 2 109–111 (2 blocks of 256 per SM instead of 3); cube size 64–256 no difference; direct
SPIR-V TopFdKernel 304–316 blocks vs TopKernel 368–386. **Exact:** new device test (both kernels
on the same batches: per-slot counts, bucket counts, sorted entries equal; 26 fields, 279 batches
incl. gaps, a backwards step, 23 clipped, 237.9 M tops on CUDA; lighter on lavapipe naga +
SPIR-V); certificate test = #235's counts; join parity FD=1/2 incl. SPIR-V; dense b58/b62,
whole b42, 1e14 COMPARE b57/60/62/64 identical; lint 0 flagged. Not run on Metal (seed = #237's
trimmed division; step/scan only add, shift, mask). Persistence across batches (not built):
≈ ×1.18 b62 1e17 / ×1.11 b60 at 192 B per prefix (~695 MB per b62 1e17 slice; plan budgeting).
Dead end on the way: binary-d stepping at 160 registers was slower; the real cap was a
same-address atomic the compiler only aggregates in `top_kernel`. Follow-up L35.2: PR branch
`pr/top-fd` on #237, final A/B incl. b58 1e16.

## L34.1 Digit-transposed AND in the join kernel: prototype A/B (2026-11-02, agent; `L34/RESULTS.md`, `L34/raw/`; branch `exp/join-transpose` 432b795 on `exp/join-all3` 0f1a8a7; switch `NICE_EXP_JOIN_TRANSPOSE=1`, `_G` chunks per digit pass, hybrid gate `_MIN`)

RTX 3080 (180 W cap), 3 interleaved rounds, medians, every round faster; A = `exp/join-all3`
(main 04693ac + #235 + #236 + #237), B = switch on, G = 4.
| field | plain, G=4 | hybrid MIN=128 (2 rounds) |
|---|---|---|
| b62 1e17 | ×1.063 (143.17 → 134.73 s) | ×1.075 |
| b62 1e16 | ×1.075 (12.16 → 11.32) | ×1.086 |
| b60 1e16 | ×1.064 (27.08 → 25.46) | ×1.065 |
| b64 1e16 | ×1.140 (38.44 → 33.72) | ×1.129 |
| 1e14 fields | ×0.83–0.92 (3.2 tops per bucket at b62) | ×0.96–0.99 |
| NiceMark | ×1.049 (5538.6 → 5810.8); b58 MSD-strong ×0.90 | ×1.085; b58 MSD-strong ×0.98 |
Join phase −12.5 % at b62 1e17 (75.3 → 65.9 s), −11.9 % at b60; no other phase moved. Against
L1.7's split the AND got only ~×1.3 cheaper, not 2–4×: each digit load is a gather with ~2-way
bank conflicts (d and d+32), so shared-memory wavefronts drop ~25 % (64 → ~48 per warp per 32
tops) while ALU work drops ~3× — the per-top AND is bound by shared loads, not ALU. Building the
transposed copy costs 1.4 % of the field on its own. G=4 beat G=8 (brief's order A) by 0.5–3.4 %
and G=1 (order B) gained nothing. Registers: base 40 (6 cubes/SM); G=4 56 (4/SM; +2 KiB shared
alone caps at 5); hybrid 44 (5/SM). Direct-SPIR-V JoinKernel 109–112 → 123–126 blocks, no
overflow. **Exact everywhere:** CPU-reference parity incl. b50/b54, both dense fields, whole b42,
1e14 counts at b57/60/62/64 identical, every A/B count identical, lavapipe naga + SPIR-V, lint
0 flagged, fmt/clippy clean. **Baseline profile after #237** (b62 1e17, 140.1 s profiled): top
34.6 %, bucket 1.7 %, join 52.8 %, check 6.5 %, other 4.4 %; b60 1e16 join 57.7 %.
Follow-up (L34.2): gate at MIN=256 (full top batches only) / 192, then a PR branch on #236.

## L3.2 GPU detailed finite differences and the readback fix, protocol on a default-power 3080 (2026-10-30, agent; `L3/PR-RESULTS-3080.md`, `L3/pr-raw/3080/`; PRs #224 readback, #225 FD)

RTX 3080 20 GB (58401551, US), power limit 320 W = default = enforced = max; both kernels hit
it (~318 W): division kernel 1755–1770 MHz, FD 1860–1890 MHz (×1.07 clock). `auto` = CubeCL
CUDA. NiceMark detailed GPU, 150 s, A B C × 3:

| | main | readback (rb) | FD | FD/rb | FD/main |
|---|---|---|---|---|---|
| b40_detailed | 1.018e10 | 1.108e10 (+8.8 %) | 3.352e10 | 3.03× | 3.29× |
| b50_detailed | 7.512e9 | 8.052e9 (+7.2 %) | 2.978e10 | 3.70× | 3.96× |
| detailed GPU score | 4609 | 4986 | 16624 | 3.33× | 3.61× |

2e9 windows: FD/rb 3.09× (b40), 3.60× (b50). One 1e10 field (the new server cap, #223): b50
1.218 s → 0.325 s (3.75×), b52 1.288 → 0.333 s (3.86×); the readback fix is nothing at that
size. Per clock FD/rb ≈ 2.8× (b40), 3.5× (b50), same as the capped card yesterday.
Exactness: all CUDA FD tests; main vs FD identical on 100 windows across every base 10–64
(8.6e9 numbers, 261 near-misses); bases 10–28 in full (73 near-misses). Portability: wgpu uses
a 32-bit split seed (no u64 in WGSL); lavapipe passes via naga WGSL and CubeCL SPIR-V, also
`NICE_CUBECL_WIDE=1`; all 19 CI lavapipe tests pass; Metal translated by naga 29.0.4, no Mac
(the macOS CI job is the first real run); HIP not built. Branch heads: readback 6a1e396
(CubeCL `offset_end` read of `count` records, hand-CUDA slices its copy; 3 tests), FD f3a33cf
(`common/src/cubecl_detailed_fd.rs`, FD_RUN_LEN 128, all of bases 10–64's legal ranges;
division kernel kept above 64 and as reference). 4090 numbers pending (agent running).

## L8.1 Near-miss tail test of the probability model (2026-11-01, agent; `L8/RESULTS.md`, `L8/models.py` etc., `L8/data/`)

Exact detailed histograms for bases 12–49 + base 50's 24 % sample (~1.1e9 numbers in the top 7
bins; brute-force recount of b20/22/24 matches the API). **Near tail (3–6 missing digits): the
project's model applied at every depth fits within 2–3 % (pooled 0.97–0.98); the plain iid model is
13 % high** (so dropping August's ×0.846 was right). **A leading-digit factor is missing from λ**:
the top digits of n² and n³ are both set by n's top digits; adding the top digit of each power
brings depths 3–6 to 0.99–1.00 and explains the per-base scatter (χ² 3,890 → 156 over 25 bases;
correlation 0.91); at k = b it is 0.86–1.06 per base; folding it in moves today's 5.45 % to 5.34 %
(ahead: b60 ×0.99, b62 ×0.91, b64 ×1.02). **Two missing digits: 512 observed vs 582 expected, ratio
0.88 [0.81–0.96]**, even across bases but mostly from the bases that flagged it in August; the bases
added since give 0.96 [0.82–1.12]; no arithmetic cause found. One/zero missing: 7 vs 5.7, 0 vs 0.05.
**For the cost model:** the correction at k = b is ~0.67–1.0 (0.53–1.14 with CIs); today's 5.45 %
→ **~4.7 % best guess (3.7–5.3 %)**; nothing shows under-prediction; costs and search order
unchanged; METHODOLOGY's "the tail is untested" → "tested to two missing digits; may be up to
~1.5× optimistic"; 77 % of today's odds come from bases 12–25. Per-base factors: `L8/data/top_factor.csv`.
Proposed: add the leading-digit factor to
`scratchpad/2026-08-cost-probability/build.py` and the METHODOLOGY note.

## L9.1 H100 SXM and L40S on the join and detailed mode (2026-11-01, agent; `L9/RESULTS.md`, `L9/raw/`)

Upstream main fae7398, `auto` = CubeCL CUDA; nothing uploaded. Both host-capped (H100 500 of 700 W,
~1.6 GHz; L40S 300 of 350 W, ~2.15 GHz), no thermal limits.

| | H100 SXM ($2.14/h) | L40S ($0.54/h) | RTX 3080 180 W ($0.11–0.15/h) |
|---|---|---|---|
| NiceMark nice-only (median of 3) | 8,349 | 10,245 | 3,711 |
| NiceMark detailed (2 runs) | 33,056 | 43,579 | 16,624 (320 W) |
| b60 1e16 s/field | 20.1 | 16.4 | — |
| b62 1e16 s/field | 12.7 | 10.6 | — |
| b62 1e17 s/field | 103.8 / 103.5 | 81.4 / 79.5 | 229 |
| numbers per $ at b62 1e17 | 1.6e18 | 8.3e18 | 1.05–1.43e19 |
| per $ vs the 3080 | 0.11–0.15× | 0.58–0.79× | 1 |
| break-even $/h | 0.24–0.33 | 0.31–0.43 | — |

vs the 4090 (21.6–25.7k NiceMark per $/h): L40S 19.0k (0.74–0.88×), H100 3.9k. Join layout identical
on both (b62 1e17: 7 slices × 3,844 partitions, 3,785 batches of 6, 2,594 MiB); survivor and check
counts match the 3080 to 4–5 figures. The work is integer-bound: the H100's clock cap and bandwidth
do not help. The join's memory budget stops at 4 GiB (join_plan.rs) so 46/80 GB sit idle (slices
were measured not to be a lever in L1.7, so no action). **Fleet guidance:** never buy H100 at
market; L40S only under ~$0.35/h.

## L33.2 Top kernel part 2 as a PR: limb skip + (a) + (c) on #235 (2026-11-01, agent; `L33/PR-RESULTS.md`, `L33/pr-raw/`; PR #237, branch `pr/join-top-cert-2` 252e69e on 6e7475e)

RTX 3080 180 W (1406–1474 MHz), A = #235, interleaved, medians (every round faster):
| field | vs #235 | per round | implied vs main |
|---|---|---|---|
| b62 1e17 (5 rounds) | ×1.100 | 1.089–1.122 | ×1.210 |
| b62 1e16 | ×1.098 | 1.098–1.113 | ×1.196 |
| b60 1e16 | ×1.092 | 1.077–1.110 | ×1.150 |
| b64 1e16 (2 rounds) | ×1.019 | 1.015–1.023 | ×1.015 |
| NiceMark 4048 → 4484 | ×1.108 | 1.094–1.124 | ×1.186 |
Exact: certificate test with #235's counts (102,365 / 33,582 / 69,824) on CUDA, lavapipe naga and
SPIR-V (word-for-word difference check kept); join parity incl. b50/b54 on CUDA and lavapipe SPIR-V;
both dense fields; whole b42; COMPARE 1e14 counts = #235 at b57/60/62/64; digit-count host test;
fmt/clippy ×3; lint 0 flagged; TopKernel constant divisions 539 → 270; SPIR-V blocks 478 → 366
(b57), 496 → 384 (b64). Not run on Metal (M4) — stated in the body. Stacked on #235, independent of
#236. With #236 the three join PRs together project to ≈ ×1.50 at b62 1e17 vs main.

## L33.1 Early reject in top certification: no-go, and the limb-skip side finding (2026-11-01, agent; `L33/SCOPING.md`, `L33/raw/`; branch `exp/top-early-reject` f409f51)

150.7 G pairs counted (one field each at b60 1e16, b62 1e16, b62 1e17). At b62 67.6 % of pairs fail:
60 % share a digit between a² and a³, 33 % repeat within a², 31 % within a³ (overlapping), 1.7 %
closure only; carry/ndig never reject alone. The first repeat is always among the two lowest
certified digits of a power (the parent certified the higher ones); digits come out low first, but
partners come later, often in the other power; nothing is known before the square's 10th pass of
13; 22.5 % of pairs are dead after the square (39.9 % with the parent's cube digits on the device,
+2 words per `tlay` entry; sound on all 150.7 G). **An in-place exit cannot fire (99.9998 % of 32-lane
planes hold a kept pair): ×1.010; block-level compaction ×1.000 (1e17) / ×1.018 (1e16); parent-digit
version ×1.036 (≈ ×1.045–1.053 without its host pass) → the early reject fails the bar.**
**Side finding, clears the bar:** the long division ran all 12 or 18 limbs every pass though the top
ones are known zero; skipping them (~8 lines) cuts 60 % of division steps: exact (certificate test
with #235's counts, join parity, counts identical), no SPIR-V blocks added, lint clean; **×1.051 at
b62 1e17 (6 rounds), ×1.058–1.071 b62 1e16, ×1.057 b60, NiceMark ×1.066**; with the parent-digit
compaction ×1.092–1.099 at b62. PR candidate: limb skip + L31's (a)+(c) (≈ ×1.10 together), needs an
M4 run and a combined measurement.

## L31.2 (a)+(c) on the combined tree (2026-11-01, agent; `L31/AB-COMBINED.md`, `L31/ab-raw/`; branch `exp/top-cert-2b` eb3d7e6 on e9cdac4)

RTX 3080 180 W (m139250), A = combined e9cdac4, interleaved: **b62 1e17 ×1.045 (5 rounds, 1.023–1.057;
A's spread 3.9 %), b62 1e16 ×1.038 (6 rounds), b60 1e16 ×1.059, b64 1e16 ×1.022, NiceMark ×1.041**
(b60 ×1.056, b62 ×1.054, b58 weak ×1.041, strong ×1.019). The ~7 % projection came out at 4–6 %
(top kernel not profiled; gap unexplained). Exact: certificate test with #235's counts on CUDA,
lavapipe naga and SPIR-V (now also checks the power differences word for word; the old binary
search stays in the reference scan); join parity incl. b50/b54, dense fields, whole b42; 1e14
counts = A; new host test for the digit-count constants at bases 10–64; fmt/clippy ×3 clean; lint 0
flagged. SPIR-V TopKernel blocks 478 → 366 (b57), 496 → 384 (b64). **Verdict: no-go narrowly** (b60
clears 5 %, b62 does not). Options for the user: ship as an exact ×1.04–1.06 kernel shrink; add the
Barrett step after an M4 run; fold into the next cert_power change.

## L32.1 Wave padding after #236: bucket-sized tail wave (2026-11-01, agent; `L32/SCOPING.md`, `L32/raw/`; branch `exp/join-padding` ed8bc8c, switch `NICE_EXP_JOIN_TAIL=1`)

Combined tree (e9cdac4), RTX 3080. Accounting: at b62 1e17 every bucket fits one 512-lane wave
(256–479 entries; 78 % of pairs in 288–351); waves use 64.8 % of lanes (35 % empty); b60 1e16 uses
77–79 % (buckets 384–447); buckets under half a wave 0–3 % of pairs. Re-fit over 12 profiled runs:
1.64 ps per real lane-pair, 0.64 ps per empty lane, **21 ps per survivor (61 before #236)**, 104 ps per
top; empty lanes cost 8.7 s per b62 1e17 field (5.1 %), 1.0 s per b60 1e16 field (3.2 %). Candidates:
EPT 1 ×0.92–0.95 (same lanes, twice the waves); packing two small buckets: nothing to pack; EPT 3/4 +
tail ×1.044/×0.973. **Prototype: a partial wave uses only the planes its entries need, planes skip
the AND for slots they don't hold**: removes 87–93 % of empty lanes; exact (join parity incl.
b50/b54, dense fields, COMPARE 1e14; counts = base); WGSL lint clean; SPIR-V blocks 109 → 123;
registers 40 → 41 (likely one fewer resident cube per SM; a 40-register bound would need a spill
CubeCL can't emit). **A/B: b62 1e17 ×1.040 (5 rounds), b62 1e16 ×1.051, b60 1e16 ×1.028, NiceMark
×1.078 (5016 → 5406).** Verdict: below 5 % at the live sizes; NiceMark alone clears it. Not run on
lavapipe or Metal (plane skipping inside the wave must be checked for barrier uniformity there).
**Parked**; `2a681f6` is the measured commit (fails fmt/clippy), head ed8bc8c is clean.

## L30.4 Second card: #235, #236 and both on an RTX 4090 (2026-11-01, agent; `L30/second-card/RESULTS-4090.md`)

RTX 4090 (58626188, GB, $0.309/h; power limit set to 300 W of 450; 2,360–2,470 MHz; no thermal
throttling), interleaved main/#235/#236/both, medians of 3, spreads ≤ 2.9 %:

| | #235 | #236 | both |
|---|---|---|---|
| b62 1e17 | ×1.101 | ×1.181 | ×1.341 |
| b62 1e16 | ×1.116 | ×1.182 | ×1.339 |
| b60 1e16 | ×1.084 | ×1.235 | ×1.361 |
| b64 1e16 | ×1.002 | ×1.309 | ×1.331 |
| NiceMark nice-only | ×1.076 | ×1.167 | ×1.260 (10,093 → 12,718) |

The savings add: `both` within ±1.2 % of the additive prediction (100.4–103.1 % of the product); #235
gains nothing at b64 on one card (the 3080's apparent shortfall came from cross-box comparison).
Exactness on `both`: CPU-reference test passes; 1e14 join = stride and counts = main to the digit;
1e16/1e17 counts identical every run and equal to the 3080's. PR bodies #235/#236 updated with the
second card.

## L30.3 #235 + #236 combined vs main, and the profile after both (2026-11-01, agent; `L30/COMBINED.md`, `L30/combined-raw/`; merge branch `exp/join-235-236` e9cdac4)

Merge: cubecl_join.rs and join_plan.rs merged on their own; only the CHANGELOG line conflicted.
Exactness: CUDA certificate test (L29 counts), join parity incl. b50/b54, both dense fields; 1e14
counts = main at b57/60/62/64; 1e16/1e17 counts = #236's exact counts every run; fmt/clippy/lint clean.
RTX 3080 (m139250, 180 W), interleaved, medians, spreads ≤ 2.2 %, every combined round faster:
**b62 1e17 ×1.365 (226.8 → 166.2 s); b62 1e16 ×1.350; b60 1e16 ×1.379; b64 1e16 ×1.305; NiceMark
3676 → 4871 (×1.325).** Each PR alone on the same box at b62 1e17: #235 saves 20.7 s (×1.100, up
from ×1.075 thanks to its SPIR-V fix), #236 saves 39.4 s (×1.210); product ×1.332, additive 166.65 s
vs measured 166.16 s: **they compound** (each shortens only its own kernel). At b64 #235 does nothing
(×0.996); the combined b64 gain is #236's. **Profile after both:** b62 1e17 top 43.3 %, join 45.9 %,
check 5.7 %, other 5.2 % (main: top 41.3 %, join 50.7 %); b60 1e16 top 36.6 %, join 50.4 %. The stage
never overflows now. **35 % of the join's lanes are padding at b62 1e17** → next levers: the top
kernel (L31's (a)+(c), no Apple risk, ~18 % off the top kernel ≈ 7–8 % whole-field at this share) and
wave padding (L32: bucket-sized tail wave / EPT 1 at 1e17).

## L31.1 Top kernel part 2 scoping (2026-11-01, agent; `L31/SCOPING.md`, `L31/raw/`; branch `exp/top-cert-2` 3eb8e5e, switches `NICE_EXP_TOP_*`)

Top kernel time at b62 1e16 (on #235): long division of a^j 33 %, digit extraction/bookkeeping 22 %,
binary search for ndig(d) 14 %, computing a^j/e^j 10 %, in-kernel bookkeeping 8 %, launch + a/e 6 %,
closure 5 %, carry test 4 %; scan + fill kernels another 16 %. Whole-field (180 W 3080, interleaved,
spreads 1–4 %): (a) e^j − a^j from e − a ×1.020 (b62 1e16) / ×1.016 (b60); (b) Barrett digit step
×1.011 / ×0.995 (CUDA already turns the constant division into a multiply); (c) ndig from the bit
length + one compare ×1.042 / ×1.039 (top kernel −14 %); (a)+(c) ×1.062 / ×1.031, **b62 1e17 ×1.021**;
**all three ×1.056 / ×1.047, b62 1e17 ×1.053.** Certificates identical to #235's everywhere; tests pass
on CUDA and lavapipe (WGSL and SPIR-V); SPIR-V blocks b57 478 → 366 ((a)+(c)) → 258 (all), b64 270
(#235: 496); lint 0 flagged; no constant division in the new code. A PR needs: an M4 run of (b)
(`mul_hi` = 64-bit product >> 32, never divided; unproven on Apple), switches removed, host tests for
the precomputed constants, b64 + NiceMark + an uncapped card. **Parked at ~5 %: marginal; revisit
after #235/#236 land and the combined profile shows the new split.** (c) alone is worth keeping.

## L30.2 Prefilter in the walk, PR #236 (2026-11-01, agent; `L30/RESULTS.md`, `L30/pr-raw/`; branch `pr/join-prefilter-in-walk` dd4a0eb on fae7398)

One commit; the prefilter runs in the set-bit walk before staging and is the only path (no switch);
handles every join shape the host accepts (old test windows b10–64, k = 1–5, with/without key level
run the new code); compile-time zero terms as in `cpu_join`; `mid_pass`, the flush-time prefilter,
its plane compaction and `ext_pk` deleted; the flush is one atomic + a plain copy; join kernel
registers 62 → 39. Memory plan: `ext_q` 8 B per entry×slot (was `ext_pk` 4 B), counted by `Footprint`;
plans +2–11 MiB, partitions per launch unchanged.
RTX 3080 (180 W), interleaved ×3, median device s/field: **b62 1e17 225.9 → 186.0 (×0.823)**, b62
1e16 ×0.846, b60 1e16 ×0.806, b64 1e16 ×0.769; **NiceMark nice-only 3768 → 4500 (×1.194)**; every
round faster; spreads main ≤ 3.1 %, PR ≤ 1.6 %. Exactness: counts identical run to run and to the
prototype; at 1e14 survivors/prefilter survivors/hits = main; larger fields differ from main only
by main's stage overrun; CPU-reference test (CUDA), both dense-field tests now assert exact equality
with the CPU join and pass, whole b42 matches; lavapipe join tests pass via naga and CubeCL SPIR-V
(no RUST_MIN_STACK); lint 0 flagged with JoinKernel@57/BucketKernel@57 met; fmt/clippy ×3/host
suites clean. Not run on Apple (lint is the Metal check). Merges cleanly with #235 except a
one-line CHANGELOG conflict (whichever lands second rebases).

## L30.1 Survivor handling in the join kernel: breakdown and the prefilter-in-the-walk prototype (2026-11-01, agent; `L30/SCOPING.md`, `L30/raw/`; branch `exp/join-survivors` 655f953)

RTX 3080, b62 1e16, profiled join phase, runtime switches removing one piece at a time (2 rounds):
survivor handling = **81 ps per AND survivor** (73 % of the join, 35 % of the field; the fit's 61 ps
understated it because survivors and AND lanes co-vary): prefilter arithmetic 35.5 ps (~290
instructions, rebuilds all 8 digit columns though only positions 6–7 are new); staging + flush
barriers/scans 17.7 ps (the shared atomic ~1 ps); set-bit walk 14.9 ps (23 % lane use); list writes
+ global atomic per flush round 11.9 ps. Prefilter keeps 6.13 / 6.13 / 6.70 % (b62 1e16 / 1e17 / b60
1e16); position 6 alone ~26 %, n²'s digit at 6 alone ~52 %; a third position would leave 20–21 %
(≤ 1.9 % gross, ~1–1.5 % net). Ballot compaction of the atomic ~1 ps (not worth it).
**Prototype (`NICE_EXP_L30=256`, ~110 lines): the prefilter runs in the walk, before the stage,
hoisted as the CPU join does (per-top part, per-entry part, ~50 instructions per pair).** Speed:
**b62 1e17 ×0.833 (225.7 → 188.0 s)**, b62 1e16 ×0.839 (3 rounds; ×0.850 vs main's own binary), b60
1e16 ×0.803; clock-normalised ×0.847 / 0.860 / 0.819. Exact: AND survivors = PROFILE-3's counts to
the last digit at all three sizes; the stage overrun disappears; CPU-join comparison on 4 partitions
equal. Registers 62 → 44 (occupancy is not the source: capping it back costs 1.3 %). Before a PR:
the per-entry buffer in the memory plan; the Metal rule on the new `(ac >> 16) + …` division (a sum
dividend; the lint decides). Unprototyped follow-ups: plane-compacting survivors before the
prefilter (est. 5–10 % more), the third prefilter digit (~1–1.5 %).

## L29.2 #235 SPIR-V compiler stack overflow, cause and fix (2026-11-01, agent; `L29/SPIRV-FIX.md`, `L29/spirv-raw/`; head 6e7475e)

CubeCL's SPIR-V compiler nests ~1 `compile_block` frame per 2 code blocks (~1.1 kB each) on the
device thread `DSD-4-0` (default 2 MiB stack); gdb showed 1,079 nested frames at the overflow. The
PR's certificate test kernel (four power scans + `top_cert`, up to 2,101 blocks; b47 with 3 words
failed first; b50 needs 2.26 MB) overflowed; production kernels did not, but the PR had grown the
b64 top kernel 580 → 778 blocks (peak 620 → 868 kB in the join parity test). naga's WGSL path
compiles differently. **Fix:** `cert_power` branches once per chunk (a chunk wholly below c0 is used
as its value; other chunks fold digits with selects): b64 top kernel 496 blocks (< main's 580),
512 kB peak; the test launches in three parts (largest 548 blocks). Verified on the box (Mesa 25.2.8,
rustc 1.99.1): both lavapipe steps (SPIR-V 24, naga 29), lint 0/15, CUDA parity + certificate test
with L29's exact counts, fmt/clippy clean. Speed RTX 3060 b62 1e16, 2 rounds: main 35.18 s, PR
32.84 (×1.071), fix 32.09 (×1.096 over main). **#235 CI green (25 pass).**

## L29.1 GPU top certificate from one endpoint's digits and a carry test (2026-11-01, agent; `L29/RESULTS.md`, `L29/raw/`; PR #235, branch `pr/join-top-cert-fast` d6cc9da on 9bde4a8)

`cert_power` divides only a^j into digits, keeps both candidate answers while scanning, and picks
with (a^j mod b^c0) + (e^j − a^j) ≥ b^c0; the remainder is built in 16-bit limbs from the digits
below c0 by compile-time-constant multiplies; the long division is #228's; no new division.
Exactness: new test `top_certificates_match_the_lockstep_scan_and_the_cpu` (wgpu + CUDA): 102,365
intervals, 33,582 kept, 69,824 powers taking the carry, word-for-word vs the old lockstep scan and
vs the CPU `Base::cert`/`cert_floor`; all existing join parity tests (b50/b54 windows, dense fields,
whole b42, join = stride), host 221; lint clean; WGSL lint 0 flagged (incl. the test kernel at bases
10–64). Certified-top counts = main at 1e16; survivors/checks = main to the last digit at 1e14 (at
1e16/1e17 they vary run to run on main too, via the stage overrun, by the same amount).
RTX 3080 host-capped 180 W, interleaved, medians of 3 (spreads ≤ 2.7 %, every PR round beat the main
round before it): **b62 1e17 229.3 → 213.3 s (×1.075); b62 1e16 ×1.089; b60 1e16 ×1.053; b64 1e16
×1.040**; NiceMark 3711 → 3976 (×1.071), scenarios ×1.049–1.106, none slower; 1e14 ×1.007–1.055 (2
rounds). Top kernel alone ×1.24 (b62), ×1.22 (b60), ×1.08 (b64: its chunk divisor 2^12 was already
a shift). Not done: e^j still computed in full (only e^j − a^j is needed); a limb-bounded division
variant was bit-identical with no clear gain (patch saved); AMD/Apple not run.

## L1.7 Join profile at b62 1e17 (the live size) on main 9bde4a8 (2026-11-01, agent; `L1/PROFILE-3.md`, `L1/profile3-raw/`; branch `rp/gpu-profile-3` bddf20f)

RTX 3080 10 GB **host-capped at 180 W** (1430–1510 MHz; absolute seconds ~1.22× PROFILE-2's card;
shares and the fit carry over). **b62 1e17: 223 s device per field = 7.28 µs per prefix, the same
as b62 1e16.** Profiled shares (probe excluded, +7.2 % overhead): top certification **37.8 %**, join
45.7 % (survivor handling 26 % of the field, real AND lanes 12 %, per-top chunk cost 4 %, padding
3 %), check 3–4 % unprofiled (7.9 % profiled), bucket 3.3 %, other 5.3 %. Stage-overrun extra
checks 0.014 % (1.1e-4 of survivors). Layout 11 slices, 6,439 batches of 5–8 partitions, 30.6M
prefixes; host setup 19 s CPU per field, overlapped except the first slice.
**Refit (1e16 + 1e17, 12 runs, rms 1.6 %):** join = 1.18 ps × real lane-pair + 0.49 ps × empty lane
+ 60.8 ps × AND survivor + 238 ps × top; fitted on 1e16 alone it predicts 1e17 within 4 %: **1e17
adds no new cost term.**
**Levers at b62 1e17:** (1) top certification: 12 % faster = 5 % win, 25 % = 10 %; it costs 0.77 ns
per (prefix, partition) and only 32 % of those pairs certify; (2) survivor handling: 18 % cheaper
per survivor (or 18 % fewer survivors) = 5 %; (3) AND lanes: 37 % per lane-pair = 5 %; nothing else
reaches 5 % (padding 3 %, per-top 4 %, per-check 2.4 %). **Batches/slices are not levers
(measured):** halving the survivor bound (38 % fewer batches) ×0.994; 11 → 4 slices ×0.991 (wider
slices prune 9.4 % less). Notes: the first unchecked b62 field has no top-layer prefixes (empty);
at b64 #228's top kernel reads ~12 % slower than clock-scaled (b64 not live; card confounded).

## L28.1 Two-word digit mask in the native FD kernel on wgpu (2026-11-01, agent; `L28/RESULTS.md`, `L28/raw/`; branch `pr/fd-u32-mask` 2b8d524, NOT opened)

`fd_mask_u32` moved from cubecl_web.rs into cubecl_detailed_fd.rs and shared; `fd_mask_sc` picks
u64 on CUDA/HIP and the u32 pair on wgpu (switched on `wide_chunk`); no divisions. RTX 3060:
CUDA 3 FD tests + 44-base sweep (132 windows, 9.6e8 numbers, 180 near misses) exact; lavapipe via
naga and via CubeCL SPIR-V: FD tests + browser FD tests + sweep exact; host 221; fmt/clippy clean;
WGSL lint 0 flagged; u64-naming lines in the native FD kernel's WGSL 135 → 32 at b40 (prologue,
seed word split, near-miss record remain); browser kernels' WGSL byte-identical to main.
**Speed:** CUDA PR vs main 0.992 / 1.001 / NiceMark 0.996 (unchanged). **The pair forced on CUDA is
24 % slower** (0.766 / 0.763), so CUDA/HIP keep u64. lavapipe PR 0.91–0.94× main on a noisy shared
host → Vulkan on native-u64 cards (AMD, NVIDIA-wgpu) may lose. **Apple M4 and AMD unmeasured.**
Decision: hold the branch; measure on the M4 and on AMD before opening; if AMD loses, gate the pair
to Metal adapters only (the wgpu backend enum is already read for the earlier Metal gate).

## L24.4 AMD parity for #233, run by the user (2026-10-31; `parity-demoux-1031.json`)

demoux, RX 9070 XT, LibreWolf (Firefox 155, wgpu → naga → Vulkan), `parity.html` served from
ivory (https://100.109.36.42:8443), build ae8b0bd, `gpu_build_info.detailed_kernel = "fd"`.
**199 windows, 25,471,443 numbers, 50 near misses, 0 differences, 23 s wall**; adapter present,
not a fallback (Firefox blanks vendor/architecture/description). Rate check: 2e8 at b40 in 0.117 s
= 1.71e9 n/s with Firefox's 16.7 ms timer steps (sanity floor only; the browser benchmark suite
on AMD is still unmeasured). The user noted LibreWolf now runs it without flags ("they must have
pushed some updates"). With this, #233 is exact on: lavapipe, SPIR-V, SwiftShader, M4 Chromium
(Tint → Metal), M4 native (naga → Metal), and AMD Firefox (naga → Vulkan).

## L24.3 Browser GPU detailed mode by finite differences (PR #233) (2026-10-31, agent; `L24/RESULTS-B.md`, `L24/raw-b/`; branch `pr/web-detailed-fd`, rebased onto main ba03322)

Exactness, 0 differences everywhere: native lavapipe (naga) `web_fd_matches_cpu_detailed` 430
windows (§3.3 list), `web_fd_seed_matches_cpu` 132/132 word for word, existing `web_kernel_*`
tests; CubeCL SPIR-V compiler: same five tests; CUDA FD suite + native lavapipe FD suite (native
kernel unchanged); host 221; fmt/clippy clean (default, gpu, gpu+spirv, wasm crate host and
wasm32 `--no-deps`); WGSL lint 122 shaders 0 flagged (FD kernel + seed probe at all 44 bases; no
u64; hot loop has no division); SwiftShader (CI image) `run.sh`, harness parity 199 + 13 windows,
seed probe 132/132, 78 run-shape runs; **M4 Chromium 151 headless no flags: parity 201 windows
(4.25e8 numbers, 50 near misses) + 440-window sweep, seed probe 132/132, 318 run-shape runs**; M4
native naga→MSL (Firefox's path): five tests pass, with the half-shift reproducer still failing
there as a live control.
**M4 speed (3 rounds, interleaved, spreads ≤0.4 %):** b40 6.59e8 → 4.40e9 (**6.7×**), b50 3.82e8 →
3.86e9 (**10.1×**), browser GPU NiceMark 265 → **2170 (8.2×)**. The browser now runs ~1.8× the native
wgpu FD kernel on the same M4 (guess: the native kernel's u64 mask is emulated on Apple; a u32 mask
there is a separate change = new lead). Run length stays 128 (64 is 3–5.5 % slower, 256 +0.7/+2.4 %).
Machine time 29 min wall (~15 min running). CI cost: +~85 s per lavapipe pass, +~140 s on SPIR-V.
**Coordination:** #231's lint `--require DetailedKernelU32@40/50` must gain `DetailedFdKernelU32@40/50`
(and keep one per-number call) once both are in; whichever lands second carries that edit.

## L24.2 Parity step, adapter check and WGSL lint (PR #231) and the CI flake (2026-10-31)

**PR #231** (`pr/browser-parity-step` 0f87771 on 2a1caf2): `web/search/parity.html` + `parity.js`
compare `process_chunk_gpu` vs `process_chunk_wasm` as raw JSON byte for byte and show adapter info;
the e2e drives the same page (CI: 13 windows, 9.3 s; `--parity hw`: 199 windows, 2.5e7 numbers);
a difference fails with the window and first differing field; a hung window fails and continues;
no adapter → `PARITY SKIPPED`; `--hw` requires a real non-fallback adapter matching
`--expect-vendor` and a warm 2e8 b40 call > 1e8 n/s. `scripts/wgsl-lint.py` + ignored test
`wgsl_dump_for_lint` (browser, detailed, stride, join kernels) in the lavapipe job: 8 s, 14 shaders,
0 flagged on main; flags the pre-#225/#228/#229 shaders and the reproducers. CI e2e 64 s vs 50–53 s
on main. M4 headless: `--hw --parity hw` passes in 26 s (199 windows, 50 near misses identical);
`--parity-random 10`: 639 windows identical; `--expect-vendor amd` fails as designed. Side note:
rootless podman on ivory leaves an empty `oom` file in the cwd; **upstream main has a tracked
`oom` at the repo root since #226** (same cause, the user's commit).
**CI flake diagnosed:** run 41219859643 attempt 1 (main 2a1caf27, NVRTC job) failed
`gpu_niceonly::tests::threaded_pipeline_matches_the_one_field_form_field_by_field` at
gpu_niceonly.rs:1730: left = 250000-wide descriptors, right = 500000-wide; the log shows the
adaptive MSD floor firing under load ("250000 → 270856, cpu waited 33 %"). The same test failed 3×
on the boxes under `--test-threads 8`, always passing alone (L25/L26). Timing-dependent test →
fix = pin the floor in the test (L27, agent running).

## L24.1 Headless WebGPU bring-up on the M4 and PR #230 (seed refactor) (2026-10-31, agents; `L24/BRINGUP-M4.md`, `L24/RESULTS-A.md`)

**Bring-up (22 min of Mac time):** Playwright 1.62 `channel: "chromium"` (Chrome for Testing 151),
macOS 26.3, over SSH, no GUI: adapter `apple`/`metal-3`, `isFallbackAdapter` false, warm 2e8 b40
call 6.56e8 n/s with **no flags**; `--enable-webgpu-developer-features` unmasks "Apple M4";
SwiftShader (CI pin) reports google/swiftshader, fallback true, 1.77e7 n/s. **Today's browser GPU
kernel is exact on Apple through Chrome's Tint:** 201 windows (§3.3 + both 2e8 benchmark windows),
4.25e8 numbers, 46 bases, 50 near misses, 0 differences; repeat identical; extra seeded sweep 440
windows 0 differences; CI subset on SwiftShader ~11 s. Rates: b40 6.58e8, b50 3.83e8, browser GPU
NiceMark 263–265. Harness: fork `exp/browser-gpu-harness` 5eeed09 (`wasm-client/e2e/hw/`).
**PR #230 (`pr/fd-seed-split16` 215952d):** `fd_seed_split16(nw: &Array<u32>, …)`; step helpers,
`fd_to_digits`, `NO_CARRY` pub(crate); CUDA/HIP branch untouched. 3080: fmt, 3 clippy runs, 220
lib tests, 3 CUDA tests (+ `NICE_CUBECL_WIDE=0` exercising the shared fn on the GPU); lavapipe seed
132/132 + FD/near-miss/detailed; **M4 seed 132/132 on Metal**, FD + near-miss pass; the half-shift
reproducer still fails there (control). WGSL: same code up to renaming at 14 bases + the seed
probe at 44 bases; only n's words go through an `array<u32, limbs>`. NiceMark split16 path
+0.2 % / −0.3 % (drift ~1 %). M4 34 min wall (~2 min compute).

## L26.1 Stride prefilter defensive fix (2026-10-31, agent; `L26/RESULTS.md`, `L26/raw/`; PR #229, branch `pr/metal-halfshift-prefilter`)

`candidate_check`'s low-digit prefilter (b ≤ 40 only). The #228 "top pair as one u32" construction
would, at two limbs (b33–40), divide `u32(n_lo >> 32)` = the u64 form of the bug (a compiler folds
the rebuilt halves back into the word; #228 escapes because its pair is a u32 sum). So each pass
divides the top pair as hi·Q + (hi·R + lo)/K with 2^16 = Q·K + R; every dividend is that sum or
`rem << 16 | limb` with a run-time remainder. Python model exact over ~3M cases, no overflow.
RTX 3060 (58548226, 1.08 h): lavapipe probe/cross-filter/`matches_cpu_niceonly`/`finds_69` pass;
CUDA `cubecl_cuda_matches_cpu_niceonly` + local CUDA copies of the probe and cross-filter tests
pass; 27-window sweep b28–40: 9,675 of 1,475,822 survivors = host mirror = main on both runtimes.
WGSL flagged sites main → fix: b30 6→0, b34 6→0, b40 6→0. Host 208/208, fmt/clippy clean. Not
M4-run (the paired form passes there today; the fix is defensive). Note: `matches_cpu_niceonly`
and `finds_69` barely touch the prefilter (none at b10/12/25; b40's 5e6 window launches nothing);
M4-CONFIRM's "b25 runs the prefilter" was wrong. Rebased onto main 7362e18 (CHANGELOG conflict).

## L25.2 M4 confirmation of #228 and the stride prefilter probe (2026-10-31, agent, 8 min of mayalaran; `L25/M4-CONFIRM.md`, `L25/raw/m4/`)

**#228 prediction confirmed (twice):** 472c9a0 + windows fails `cubecl_join_matches_the_cpu_reference`
at b50 with **0 join survivors vs the CPU's 934** (prefilter 0 vs 97); a per-window run shows b54
**0 vs 445** (0 vs 51); the other 18 windows agree. The branch (56b68bf) passes everything incl.
both windows, the b57 frontier field, tight/sliced/refused layouts; `join_sample_runs_partitions_
of_a_production_field` passes on both trees. The device loses every survivor → missed nice numbers
at b49–55 on a Mac without the fix. PR body + comment updated.
**Stride prefilter (cubecl_backend.rs:433–437), main:** `cubecl_prefilter_survivors_match_the_host_
mirror` passes twice at b30/34/40 (every lane width); `cubecl_matches_cpu_niceonly` (b10–80),
`cubecl_cross_filter_survivors_match_the_host_mirror`, `cubecl_niceonly_finds_69_in_base_10` pass.
So the paired `/`+`%` form still dodges the bug today; the fix is defensive (user: fix unless it
costs current work; it runs only at b ≤ 40, so it cannot).

## L25.1 Apple half-shift-divide audit of the GPU kernels (2026-10-31, agent; `L25/AUDIT.md`, `L25/raw/`; PR #228, branch `pr/metal-halfshift-top-kernel` 56b68bf on 472c9a0)

Source audit + WGSL dumps of 97 kernels on lavapipe (RTX 3060 box 58492432, $0.056/h, 1.17 h).
**One production kernel carries the pattern: the join's `top_kernel` (`cert_power`,
cubecl_join.rs:656–665)**: unrolled split16 division, first dividend each pass `x[top] >> 16` ÷ b^k;
28–64 flagged WGSL sites per base. Harmless at b40–44 and b57–64 (top limb of n², n³ is 0; b64's
divisor is a power of two); **wrong on Apple at b49–55** (the low-half model predicts 76–100 % wrong
digits) → lost join survivors → a nice number could be missed on a rescan/verification run on a Mac.
Stride prefilter (b ≤ 40 only) has the shape (6 sites) in a paired `/`+`%` form that passed the M4
probe in August (that August mul-sub failure was very likely this bug). Everything else is clean.
**Fix (ed972c7):** powers in 16-bit limbs, top limb pair divided first (the #225 construction);
no flagged sites in any of the 97 dumped kernels; `56b68bf` adds join windows with survivors at b50
(934/97) and b54 (445/51). CUDA 3/3 and lavapipe 3/3 on the branch and on main+windows; host 208;
lint clean. Throughput 0.997 (b58) / 0.984 (b62), inside main's 1.2 % / 2.4 % spread; survivor and
check counts identical over 3 × 1e14 fields per base. Not run on the M4 (needs a window): main +
windows expected to FAIL `cubecl_join_matches_the_cpu_reference`, the branch to pass.

## L23.1 Browser CPU detailed mode on finite differences (2026-10-31, agent; `L23/RESULTS.md`, `L23/raw/`, `L23/harness/`; PR #227, branch `pr/wasm-detailed-finite-diff` fe38c7e on #221's 7019653)

`process_chunk_wasm` → `process_range_detailed_fd` (2 files, 7 lines). Exactness: old wasm (d1ff798)
vs new, same `wasm-pack` command as CI, headless Chromium 151 (Playwright 1.62 image via rootless
podman on ivory): 141 windows, 36.4M numbers, raw JSON byte-identical (benchmark windows in three
chunkings, the 10M offline field, six windows per base 40–64, full ranges of bases 10–24 with 27
near misses, the e2e's b49 near miss above 2^53, 20M around the first b40 near miss). CI's e2e
`run.sh` passes locally; its CPU-vs-WebGPU histogram check agrees.
Speed (page suite, 60 s, 3 workers, interleaved ×3, M n/s): b40 3.564 → 36.571 (×10.3); b50 4.715
→ 31.127 (×6.6); b50_1t 1.782 → 8.776 (×4.9); NiceMark 246 → 1711 (×7.0); spreads ≤1.8 %. Per
number: wasm 683 → 58 ns (b40), 508 → 70 (b50), 655 → 72 (b60); native on the same box 266/43,
414/49, 541/50. The page + worker pool adds ~45–55 ms fixed per suite window (why `_1t` gains less).
Note: wasm32 clippy without `--no-deps` fails on a pre-existing lint at cubecl_web.rs:63 on main too
(CI never runs it); left alone.

## L3.7 Verification of the fixed FD branch on CUDA and lavapipe (2026-10-30, agent; `L3/verify/VERIFY-297a969.md`)

RTX 3080 (58428313, KR; host-capped at 150 W, 1545 MHz), 297a969: fmt, both lint clippy lines +
`--features gpu`, release build; 209 host tests; CUDA `cubecl_cuda_fd_matches_cpu_detailed` (every
window exact, FD = division = CPU on the benchmark windows, 73 near-misses), `..._matches_cpu_detailed`,
`..._reads_back_every_near_miss`, hand-CUDA `gpu_matches_cpu_detailed_small`; lavapipe all six wgpu
tests incl. `cubecl_fd_seed_matches_cpu` 132/132 windows; reproducer passes on llvmpipe. A
diagnostic build confirmed FD serves every b40/b50 window on CUDA and llvmpipe. Speed vs the
pre-fix PR (18cba8b), interleaved: 1.000× (b40), 0.999× (b50); absolute 2.86e10 / 2.50e10 at 150 W.
**#225 → single commit dbe2ab7 on main 9747e39 (tree = 297a969 + main's pool-size change), body
rewritten, marked ready for review, resolution comment posted.**

## L3.6 Root cause and fix on the M4 (2026-10-30, agent, 1 h 11 min of mayalaran; `L3/METAL-FIX.md`, `L3/metalfix/`; branch `pr/gpu-detailed-fd-metalfix` 297a969)

**Apple GPU compiler bug, confirmed with hand-written MSL (no wgpu/naga):** unsigned division or
remainder by a non-power-of-two constant is wrong when the dividend is a right shift by half the
width: `naga_div(x >> 16u, K)`, `(x >> 16u) % K`, `uint(ulong p >> 32) / K`. The unrolled split16
seed (`fd_to_digits`) made the first dividend of every chunk a bare `top_limb >> 16`, so n²'s (and
at some bases n³'s) digits were wrong from digit 0; limbs were exact. b23 is the same bug (at
K = 12167 a zero dividend returns 4), not a second fault. The per-number kernel is exact because
its long division is a runtime loop with a loop-carried remainder.
**Fix (af41956):** the wgpu seed in 16-bit limbs, u32 arithmetic only, each chunk's division
starting from the top two limbs as one u32 (no bare shift; one division fewer per chunk);
CUDA/HIP path, hot loop, mask and histogram unchanged. d9261a8: `fd_seed` + per-n seed test
`cubecl_fd_seed_matches_cpu` (1024 n at start/middle/end of all 44 bases, word for word) + the
minimal reproducer `metal_half_shift_div_repro` (ignored, `NICE_METAL_DIV_REPRO=1`). 297a969
reverts the gate.
**M4:** seed test failed before at b23, 25, 27–30, 49, 50, 52–55 and passes after; all FD/readback
tests pass; 220-window sweep of bases 10–64 (3.08e7 numbers, incl. run length 1) identical to the
CPU. Speed unchanged vs the PR: b40 2.435e9, b50 2.187e9, NiceMark 1216 (main 330): 3.00× / 4.54×.
Not done: CUDA/Vulkan re-run (verification agent), other Apple GPUs/macOS versions, Apple
Feedback report, **nice-only kernels not audited for the pattern (L25)**.

## L3.5 Metal gate for #225 and the desk root cause (2026-10-30, agent; `L3/METAL-ROOT-CAUSE.md`, `L3/pr-raw/gate/`)

Gate commit d8038d6 (head of `pr/gpu-detailed-fd`): the wgpu context records whether the adapter
backend is Metal (wgpu's backend enum, not the name); `DetailedKernel::for_device(base, metal)`
sends Metal to the per-number kernel; CUDA/HIP/Vulkan/DX12/GL keep FD; unit test
`detailed_kernel_by_device`. RTX 3080 box 58419619: fmt, all clippy lines, 210 lib tests, CUDA FD
tests and lavapipe FD tests pass with FD still serving; speed unchanged (b40 3.339e10 vs
3.331–3.467e10; score 16,591–16,614 vs 16,571–17,121).
**Root cause, modelled:** the seed's digit conversion computes `(x >> 16) / K` on the top word x
of n² and n³; if Apple's compiler divides the low 16 bits of x instead (the 16-bit form of the
2026-10-06 `hi(a·b)/K` miscompile), the model reproduces all 400 per-number results at b50 and
77 of 79 sweep windows exactly, including the base bands, the b32 exemption (power-of-two
divisor) and the passing windows inside failing bases. **b23 is not explained** (top words too
small). Artefacts for the Mac: `h2_repro.swift` (standalone Metal reproducer), `seed-dump-diag.patch`
(ignored test `zz_seed_dump_wgpu`, exact on CUDA and lavapipe). Cheapest fix: seed through the
per-number kernel's shared-memory long division (exact on the M4); never fold into one `x / K`.

## L3.4 #225 on Apple M4 (Metal): WRONG RESULTS (2026-10-30, agent, user-authorised 1 h; `L3/METAL-M4.md`, `L3/pr-raw/m4/`)

mayalaran: macOS 26.3 (25D125), M4, Rust 1.99.1; offline build (179 crates copied from ivory);
29 min of machine time, cleaned up. `auto` = CubeCL wgpu, "Apple M4 (Metal, wgpu<wgsl>)".
- `cubecl_fd_matches_cpu_detailed` FAILS (first b50 window; all b40 windows pass under every run
  shape); `cubecl_reads_back_every_near_miss` FAILS at b23; main's tests pass on the device.
- Per-base sweep: FD wrong at b23, b27–30, b49 (mid), b50, b52 (mid), b53–55; division exact in
  all 79 windows. Per n: 77 % wrong at b23 start, 87 % at b50; window histograms move only a few
  percent (the tests barely catch it).
- Every run length fails incl. 1 number per run → not stepping; seed, packing or mask build as
  compiled by Metal. Root cause unknown; prime suspect the Apple Metal compiler (cf. the
  2026-10-06 hi(a·b)/const miscompile seen via cubecl-metal). WGSL + naga MSL dumps saved.
- The CI "cubecl (Metal) on macOS" job (paravirtual GPU, #218) passed the same commit: it does
  not reproduce real-hardware Metal behaviour.
- Speed (3 rounds, spreads ≤0.3 %): b40 8.116e8 → 2.437e9 (3.00×); b50 4.812e8 → 2.183e9 (wrong
  kernel); NiceMark 329 → 1216. No thermal decline over 60 s reruns.
Action: #225 → draft + comment; gate FD off on Metal adapters pending the root cause.

## L3.3 Second card for #224/#225: RTX 4090 (2026-10-30, agent; `L3/AB-4090.md`, `L3/pr-raw/4090/`)

Vast RTX 4090 (58401579, CA, $0.374/h), not power-limited (480 W limit never reached) but
thermally limited (85–90 °C vs 83 °C target, fan 100 %, slowdown active in every snapshot);
clocks ~2.5–2.6 GHz main/rb, ~2.63 GHz FD. Trees main 46e4dc4 / rb 6a1e396 / fd f3a33cf.

| measurement | rb vs main (b40 / b50) | FD vs main |
|---|---|---|
| NiceMark detailed GPU, 6 interleaved rounds | 1.137 / 1.093 | 3.459 / 3.922 |
| NiceMark score (main 11,493) | 12,800 (×1.114) | 42,296 (×3.680) |
| 2e9 windows, 3 rounds | 1.023 / 1.007 | 3.022 / 3.634 |
| 1e10 fields, production path (`--repeat`, mock API, 3×8) | 0.997 / 0.995 | 3.061 / 3.767 |

FD vs rb per clock 2.87× / 3.31× (3080: 2.78× / 3.42×). An FD 1e10 field is ~0.11–0.12 s, so a
4090 needs ~9 claims/s. Exactness: all FD tests under CUDA; results identical across the three
trees on every window and on all 147 production submissions. wgpu FD test ran on llvmpipe only
(the NVIDIA Vulkan driver did not load in the container). Both PR bodies updated with these.

## L1.6 Partitions per launch + pruned buffer sizing, and the flush race (2026-10-30, agent; `L1/LAUNCH-RESULTS.md`, `L1/launch-raw/`; branches `pr/join-partitions-per-launch` c4ac700, `rp/join-flush-barrier` 61e6ba9 → PR #222, `rp/launch-with-barrier`)

RTX 3080 20 GB (58361499, 320 W = default), 10 GB layouts via test-only `NICE_TEST_JOIN_MAX_BUFFER`.
- **1e14, 10 GB budget, 3 rounds:** ×0.881 / 0.868 / 0.793 / 0.832 of main's time at b58/60/62/64
  (16 → 64 partitions per launch; 211–256 → 53–64 batches). 20 GB: ×0.899 / 0.868 / 0.787 / 0.826.
  Cap 64 beats "as many as fit" (105–177) by 1–4 %; a 16–177 sweep is fastest at 64 at every base.
- **1e16: neutral** (×0.992–1.011); 1e15 neutral with b58 1–2 % slower; NiceMark ×1.002
  (b58_msd_weak ×0.969 in 3 rounds, within that scenario's ±3 % noise here).
- **PARKED (director):** the live fields are 1e16 at b60 and **1e17 at b62** (data API
  `fields`, 2026-10-30), so a change that is neutral above 1e15 does not help production and
  does not move NiceMark. The "production size = 1e14" premise in the L1.5 brief came from a
  stale code comment ("Production fields at the frontier are 1e14"). Keep for small-field work.
- **The extra full checks are a race in `join_kernel`'s per-chunk flush decision**, not stage
  overruns: no barrier between the `s_cnt` load and the next chunk's appends, so a late plane
  can decide alone to flush and the cube's barriers pair at different call sites; stale list
  entries get fully checked and entries can be overwritten (survivors never checked). Frequent
  once cubes grid-stride (>16–19 partitions per launch); possible by the code in main's 1e16
  layouts. Instrumented: 12 of 50 base-runs at ≥64 per launch without the barrier showed a
  signature, 0 of 18 with it; 0 of 76 at 16–32. Fix = one `sync_cube()` after the load; cost
  within noise at 1e14 (×0.99–1.00), ≤ ~1.5 % at 1e16 unresolved. **PR #222.**

## L3.1 GPU detailed mode by finite differences, prototype (2026-10-30, agent; `L3/GPU-FD.md`, `L3/raw-fd/`; branch `exp/gpu-detailed-fd` e0c1b4c on the fork)

Vast RTX 3080 (58350503, KR, $0.108/h), **power-capped at 180 W** (default 340 W): the old
kernel ran ~1,425 MHz, FD ~1,690 MHz, so ~1.18× of the gain is clock; per clock FD is ~2.2×
(b40) / 2.7× (b50). 3 interleaved rounds, medians. Best variant v3: 128 numbers per thread,
high words of n²/n³ masked once per run (they change only on a rare carry; removes 14 of 50
masked digits at b50), one rare-carry branch per step.

| measure | b40 | b50 |
|---|---|---|
| benchmark harness, production host path | 2.60× (2.05e10 vs 7.88e9 n/s) | 3.22× (1.86e10 vs 5.78e9) |
| harness, both arms with the near-miss readback fix | 3.22× | 3.97× |
| 2e9-number window (mostly kernel) | 3.28× | 3.97–4.03× |

Run length flat within 3 % from 64 to 512 numbers per thread. Per-thread histogram was 5–7 %
slower than one shared atomic per number; a 2-digit lookup table within 2 % (both off).
Registers 96 (v1) → 48 (v3), no spills, 83 % occupancy; limited by integer instruction rate:
mask build ~4.5 instructions per digit = 55–60 % of the work, digit adds ~30 %.
Exactness: histogram and near-miss list equal the CPU's at every commit; test covers b40/b50
range start/end, 8 random windows, addend digit-gain windows, a window straddling the range
start (split across the two kernels), under 7 option sets, plus the full 2e8 benchmark windows
and every base 10–28 in full (73 near-misses). CUDA parity test, library tests, clippy clean.
**Side finding (independent of FD):** every call copied back the whole 20 MB near-miss buffer
(~1.7 ms over PCIe 3) even with zero misses; reading only what was written gives +5–8 % for
the current kernel and +30 % for FD. Worth its own small PR.
**Caveat for production:** at FD speed a 1e9-number detailed field is ~40 ms of GPU, so the
claim/submit round trip may dominate wall-clock; server-side detailed field size (BACKLOG 13)
becomes the limiter before the 3–4× shows in production throughput.

## L1.5 Join re-profile on main d1ff798 (prune + EPT 2 + closure + memory budget) (2026-10-30, agent; `L1/PROFILE-2.md`, `L1/profile2-raw/`; branch `rp/gpu-profile-2`)

Vast RTX 3080 **20 GB** (58350591, US, $0.149/h; 320 W cap = default; so the memory budget is
4 GiB and 1e16 layouts differ from 10 GB cards). Profiled with the probe readback excluded;
profiling adds 6–10 % at 1e14, ~0 at 1e16; unprofiled main matches within 1.5 %.

| | device s/field (b58/60/62/64) | top | bucket | join | check | other |
|---|---|---|---|---|---|---|
| 1e14 (20 fields) | 0.689 / 0.585 / 0.569 / 0.679 | 22/19/17/9 % | 11/14/16/14 % | 52/50/49/58 % | 6–7 % | 9–12 % |
| 1e16 (2 fields) | 46.3 / 33.9 / 14.6 / 42.9 | 30/34/41/15 % | ≤1 % | 62/57/51/77 % | 5–7 % | 1–3 % |

Refit at 1e16: 0.62 ps per padded lane-pair + 64 ps per AND survivor (rms 5.7 %, max 11 %,
over-predicts b64: empty lanes are cheaper than filled); + 406 ps per top → rms 2.9 %. At
1e14 the two-term fit fails (rms 33 %); + 15.6 ns per (partition, bucket) work item → rms
5.9 %. Each launch costs ~0.5 ms; **the 1e14 per-field fixed cost is 40–74 % of a field.**

**Levers ranked:** (1) more partitions per launch at 1e14: 16→32 gives ×0.92/0.90/0.83/0.87
of the time, 16→64 ×0.88/0.86/0.78/0.83 (b58/60/62/64); 32 fits 10 GB cards, 64 needs the
lists sized by the pruned slice (#215's deferred buffer sizing); one b64 run at 64 showed
0.4 % extra full checks, cause unknown, to be understood first. (2) survivor handling at
1e16: 25–59 % of device time. (3) top certification: 15–41 % (41 % at b62 1e16). (4) real
AND lanes at 1e16: 13–26 %. (5) wave padding: ~0 at 1e14 (EPT 1 costs ×1.08–1.10), 2–7 %
at 1e16, 9–15 % at b64. (6) bucket build 11–16 % at 1e14. (7) b60 stage overrun ~0.3 %.
(8) partitions per launch at 1e16: nothing.

## L2.2 Detailed finite differences through the client, NiceMark protocol (2026-10-30, agent; `L2/PR-RESULTS.md`, `L2/pr-raw/`; PR #221, branch `pr/detailed-finite-diff` 7019653)

Vast box 58350466: Xeon E5-2682 v4 (Broadwell), container quota 15.36 CPUs (`--threads 0`
→ 15), clocks uncapped. A = main d1ff798, B = branch (045797e, comment-only diff to
7019653), `nice_client detailed --benchmark --benchmark-secs 150`, A B A B A B.

| scenario | A (M n/s) | B | B/A |
|---|---|---|---|
| b40_detailed, 15 threads | 51.55 (−0.1/+0.9 %) | 287.95 (−0.2/+1.2 %) | **5.59×** |
| b50_detailed, 15 threads | 33.80 (−0.3/+0.1 %) | 271.09 (−0.0/+0.5 %) | **8.02×** |
| b50_detailed_1t | 2.22 | 15.23 | **6.85×** |
| detailed score | 1247 | 8424 | **6.76×** |

`--threads 1`: 5.57× / 8.12× / 6.80×, score 6.75×. `--threads 64` (4× oversubscribed,
cgroup throttled): 3.10× / 5.15×, score 4.80×; both trees slow, the new loop more. Pinned
per-number: b40 280→50 ns, b50 435→57, b60 560→58. Tests on the box: 180 passed, 5 ignored.
Production = the packed variant only (8 digits per 64-bit biased add); dispatch in common
(`process_range_detailed_fd`, bases 40–64 with a legal range except 63; others → division);
client's CPU chunk path calls it. Not run: GPU-feature clippy, WASM build (CI will).

## L1.4 Prune against new main on an RTX 4090, and the wave size (2026-10-29, agent; `L1/AB-4090.md`, `L1/pr-raw/4090/`)

Vast RTX 4090 (58197772, Poland, $0.375/h; **power-limited to 330 W**, so absolute times
are slow, ratios hold). A = upstream main 2709d3f (+ the two test-only harness commits);
B = `pr/field-cert-prune` 26a8b15 (rebased prune). 3 interleaved rounds, spreads ≤ 2.4 %.

| fields | b58 | b60 | b62 | b64 |
|---|---|---|---|---|
| prune vs main, 1e16 (2 per base) | ×1.097 | ×1.084 | ×1.112 | ×1.205 |
| prune vs main, **1e14 (production size, 20 per base)** | ×1.41 | ×1.50 | ×1.87 | ×1.79 |
| prune + EPT 2 vs main, 1e16 | ×1.19 | ×1.16 | ×1.26 | ×1.52 |
| prune + EPT 2 vs main, 1e14 | ×1.55 | ×1.55 | ×1.97 | ×2.08 |
| old pair on this card (85b5b4e base vs prune), 1e16 | ×1.14 | ×1.14 | ×1.37 | ×1.58 |

The 1e16 gains are below the 3080's day-1 numbers because new main carries #205's EPT 6 at
b62/b64 (a bad wave for pruned buckets) and #203/#206's own gains; the card is not the
cause (old pair reproduces the 3080). NiceMark (prune as pushed): 8086 → 9494 (×1.174);
b58 weak ×1.152, b58 strong ×1.330, b60 weak ×1.075, b62 weak ×1.126; all on the join.
**EPT with the prune: 2 < 3 < 4 < 6 in every round at every base**; 2 beats 4 by
×1.07–1.13 and 6 by ×1.15–1.27; at 1e14 EPT 1 is ~5 % better at b58 and tied elsewhere.
Exactness: `NICE_TEST_JOIN_COMPARE=1` 0 = 0 at every base; survivor and check counts identical
to the last digit across trees at 1e14; CUDA parity 3/3; CPU prune test passes; the 3080's
stage-overrun shift does not appear on new main. Bottoms removed: 55–77 % at 1e16, 72–86 %
at 1e14. Not done: the b64 1e16 dense test timed out at 300 s; NiceMark with EPT 2; EPT 1 at 1e16.

## L2.1 Detailed mode by finite differences, CPU prototype (2026-10-29, agent; `L2/RESULTS.md`, branch `rp/l2-finite-diff` on the fork: b003967 scalar, da9aaeb 8 digits per 64-bit add)

`common/src/detailed_fd.rs::process_range_detailed_fd`, same signature and output as
`process_range_detailed`; bases 40, 42–45, 47–50, 52–55, 57–60, 62, 64 (others fall back).
Not wired into the client. ivory, one thread pinned to core 3, the `b50_detailed_1t` window
(base-range start, 1,000,000 numbers), two passes of 3 interleaved rounds, median ns/number:

| base | old | scalar | × | 8 digits per add | × |
|---|---|---|---|---|---|
| 40 | 265 | 60 | 4.4 | 42 | 6.2–6.3 |
| 50 | 416–418 | 73–74 | 5.6–5.7 | 48–49 | 8.5–8.6 |
| 60 | 537–541 | 89 | 6.0–6.1 | 50–53 | 10.1–10.8 |

Old within ±1 %, new within ±2–5 %. Cycles per number at b50: old 1,390, scalar 244, packed 163.
Exactness: 11 tests, all pass for both variants: per-number equality with `get_num_unique_digits`
on 20 seeded 10k windows plus both range ends at b40/50/60 and b42/47/53/59/64; 7 windows per
base around every digit-gain point of n² and n³; b7 and b10 from n = 0; whole `FieldResults`
identical on the b40_detailed and b50_detailed windows; 27 near-misses identical over bases
10–24. Clippy clean, 179 lib tests pass.
Lessons: LLVM first compiled the digit carry as a mispredicted branch (17.5 misses per number,
only 1.6–2.2×); a branch-free select fixed it, and the GPU port must watch for the same. Packed
version profile: adds + bookkeeping 57 %, mask build 30 %, popcount + histogram 13 %. Production
builds target baseline x86-64, so `count_ones()` is a 17-instruction software popcount (both paths).
Next: wire into `client/src/main.rs` (~line 845) and run the 5 % protocol on b40_detailed,
b50_detailed, b50_detailed_1t (needs a box: ivory cannot build the client); then the GPU port
(each thread walks a run of ≥100 consecutive numbers with ~24 u32 of digit arrays in registers).

## L1.3 Field-certificate bottom prune, GPU A/B (2026-10-28, agent; `L1/PRUNE.md`, `L1/prune-raw/`)

Branches on the fork: `rp/field-cert-prune` (head 4670ffe; the prune is c1174c1, the rest
tests), `rp/field-cert-prune-base` (2d740d3 = 85b5b4e + the same harness, the A tree),
`rp/field-cert-prune-ept` (6e4e895, prune + EPT override). Vast RTX 3080 (58056651),
1e16 fields, 2 per base, the L1.2 starts, A B A B A B (3 rounds), median s/field (spread):

| base | main | prune | speed-up | bottoms removed |
|---|---|---|---|---|
| 58 | 69.36 (0.9 %) | 60.18 (1.1 %) | **1.153×** | 59.5 % |
| 60 | 45.26 (1.2 %) | 39.52 (1.2 %) | **1.145×** | 54.6 % |
| 62 | 26.98 (1.0 %) | 19.07 (0.6 %) | **1.415×** | 74.3 / 66.7 % |
| 64 | 83.42 (2.4 %) | 50.79 (0.6 %) | **1.643×** | 77.1 % |

NiceMark nice-only, 3 rounds, every scenario on the join in both trees: b58_msd_weak
+17.6 %, b58_msd_strong +32.5 %, b60_msd_weak +20.1 %, b62_msd_weak +43.9 %; score
2892 → 3705 (+28 %). Batches and slots identical (buffers still sized by the unpruned
count). At 1e14 production size the prune removes 73–86 %, so production gains are
probably larger (unmeasured).

Exactness on the box: CUDA kernel compiles; 194 host tests; `cubecl_cuda_join_matches_the_cpu_reference`,
the dense-field and whole-field CUDA tests, the CPU reference test, and the throughput
harness with `NICE_TEST_JOIN_COMPARE=1` (join = stride on 1e14 fields) all pass; clippy
`--features gpu -D warnings` clean. One behavioural ripple: the prune tree records 0.94× the
AND survivors and correspondingly more unfiltered prefilter survivors (2–2.5e-4 of
survivors), i.e. survivors that overflow the join kernel's staging area go to the check list
unfiltered, as on main but a little more often; +0.3–0.4 % full checks, and b64 crosses the
dense-field test's 1e-4 limit. Fix for the PR: flush every 16 tops or a larger stage.

**EPT sweep with the prune (`rp/field-cert-prune-ept`):** EPT 2 is best at every base:
×1.088 (b58, 1 round), ×1.053 (b60, 1 round), ×1.060 (b62, 2 rounds), ×1.139 (b64, 2
rounds) over EPT 4; EPT 1 worse than 2 everywhere. Prune + EPT 2 vs main at EPT 4:
**1.51× at b62, 1.91× at b64** (against the L1.2 numbers on the same machine, not
interleaved). So PR #205's EPT 6 and the EPT 5 note both give way to EPT 2 once the prune
is in; pruned buckets are 3–4× smaller, so the wave shrinks.

## L1.2 GPU join phase profile by base (2026-10-28, agent; `L1/GPU-RESULTS.md`, branch `rp/gpu-profile` on the fork)

Vast RTX 3080 (instance 58051111, $0.134/h), upstream 85b5b4e + `NICE_EXP_GPU_PROFILE=1`
(costs 3.9–6.3 % of device time; shares from profiled runs, seconds from unprofiled),
1e16 fields, 2 per base, CubeCL CUDA.

| base | roots | device s/field | top | bucket | join | check | other |
|---|---|---|---|---|---|---|---|
| 58 | 4 | 68.8 | 19.5 % | 3.8 % | 64.8 % | 4.7 % | 7.3 % |
| 60 | 2 | 45.2 | 23.3 % | 5.1 % | 55.8 % | 5.3 % | 10.5 % |
| 62 | 2 | 26.1 | 21.9 % | 7.2 % | 57.9 % | 3.6 % | 9.5 % |
| 64 | 8 | 83.1 | 7.1 % | 3.3 % | 82.6 % | 3.1 % | 3.9 % |

| base | µs/prefix | RX 9070 XT | AND survivors/prefix | prefilter survivors (= full checks) |
|---|---|---|---|---|
| 58 | 11.44 | 11.2 | 63.7k | 3.84k |
| 60 | 8.51 | 6.8–7.3 | 43.8k | 3.10k |
| 62 | 9.96 | 9.2–9.6 | 34.8k | 2.20k |
| 64 | 26.84 | 19.5 | 139.8k | 8.77k |

- Everything but the join kernel costs 4–5 µs per prefix at every base; tops per prefix
  1180–1300 everywhere. The join kernel carries the whole b64 jump (23.0 µs vs 6.1 at b62).
- Survivors per prefix = tops × roots × bucket occupancy (930–1210 at every base) × AND
  pass rate. b64/b62 survivors 4.02× = roots 8/2. b58/b60 1.45× (pass rate 1.41 % vs 1.81 %).
- **Join kernel cost model** (10 fields, four bases, max error 1.9 %): **0.58 ps per
  lane-pair, lanes padded to whole 1024-entry waves, plus 74 ps per AND survivor.** Wave
  padding is 1.07–1.10× at b58/b60 and 1.69–1.72× at b62/b64 (buckets of ~1200 spill into
  a second wave): ~18 % of b64 device time, 12 % of b62's.
- **Entries per thread (`NICE_EXP_JOIN_EPT`, 2 interleaved rounds, first field):** 5 gives
  ×1.12 (b62) and ×1.19 (b64) over 4; 6 (= PR #205) gives ×1.08 / ×1.13, matching #205's
  own 3080 numbers. So 5 beats #205 by 3.4 % / 5.4 % on this card. Needs a third round and
  other GPUs before it is a claim. The model fitted on EPT 4 predicts 5 and 6 within 0.6–3.4 %.
- L4: the check kernel is 3.1–5.3 % of device time (3.8–9.8 % of the join's), under the
  15 % kill criterion.
- Caveats: no hardware counters (`ncu` blocked on Vast); the b60 window used is denser
  (44k survivors/prefix vs ~26k on the 9070 XT's fields) so b60's µs/prefix reads high.

**What the prune should buy (director's estimate from the model, to be measured):** per prefix the
AND term is tops × roots × padded occupancy × 0.58 ps: b58 2.9 µs, b60 1.5, b62 2.8, b64 11.4;
the survivor term 4.7 / 3.2 / 2.6 / 10.3 µs. Pruning 73–86 % of bottoms (1e14 fields) cuts
the AND term by 2× at the current wave size (one wave instead of two) and by 3–7× with a
smaller wave, leaving survivors unchanged: 10–30 % of device time by base.

## L3.0 Detailed mode on the GPU (2026-10-28, agent; `L3/NOTES.md`)

RTX 3080, `auto` = CubeCL CUDA. b40_detailed 1.04e10 n/s, b50_detailed 7.8e9 (references
2.4e9 / 1.5e9 are for a weaker card). CPU 16 threads: b40 4.4e7, b50 2.86e7, one thread
1.87e6. GPU = 236–273× this CPU. `nvidia-smi dmon`: SM 98–99 %, memory controller 0 %.
Kernel: one thread per number; n², n³ in u32 limbs; digits peeled by long division by b⁵
in shared memory; OR into a mask, popcount, one shared atomic into the histogram. About
750 (b40) / 1,000 (b50) integer ops per number ≈ the card's integer throughput:
**compute-bound on the divisions.** The L2 finite-difference scheme (digit arrays updated by
addition) removes exactly those divisions, so L2 and L3 are one lead with a CPU prototype first.

## L1.1 CPU join counts by base (2026-10-28, agent; `L1/RESULTS.md`, branch `rp/l1-selectivity` a76984f on the fork)

Item 23's field per base plus a second field, 6 stratified partitions per field, ivory (EPYC
Rome) under `nice -n 19`, 3 threads; a second round reproduced counts exactly and stage
times within ±5 %. Ignored tests `cpu_join::selectivity::l1_selectivity`, `l1_probe_windows`.

| | b58 | b60 | b62 | b64 |
|---|---|---|---|---|
| roots | 4 | 2 | 2 | 8 |
| L / digits of n², n³ | 12 / 23, 35 | 12 / 24, 36 | 13 / 25, 37 | 13 / 26, 38 |
| bottoms per key list (per class) | 54.8k (961) | 54.9k (931) | 72.7k (1191) | 76.4k (1212) |
| ANDs per top | 3,844 | 1,863 | 2,383 | 9,702 |
| top popcount (n² + n³ known) | 15.7 (7.7 + 7.9) | 16.2 (8.1 + 8.2) | 17.3 (8.9 + 8.5) | 18.4 (9.6 + 8.9) |
| AND pass rate, measured / uniform model | 1.37 / 1.40 % | 1.64 / 1.42 % | 1.25 / 1.23 % | 1.06 / 1.06 % |
| AND survivors per top | 52.7 | 30.5 | 29.8 | 103 |
| full checks per top | 3.3 | 2.0 | 1.9 | 6.6 |
| CPU ms per prefix | 5.8 | 3.5–3.9 | 4.0–4.4 | 11.0–11.5 |
| RX 9070 XT µs per prefix (BACKLOG 68) | 11.2 | 7.0 | 9.4 | 19.5 |

- ANDs per top = roots × mean class size within 0.1 %: hypothesis A holds exactly.
- Pass rates follow the uniform model C(b−pc, 12)/C(b, 12); b64's tops know the most
  digits, so its pass rate is the lowest (0.85× b62). Net AND survivors per top: b64 3.5× b62.
- Tops per prefix (1.2–1.3k) and certificate cost (405–471 ns per prefix tried) are flat.
- Of the +7.6 ms per prefix from b60 to b64: 52 % survivor handling (range test, prefilter,
  dispatch, 32–41 ns each), 33 % the ANDs (0.22 ns each), 9 % full checks. ANDs are 13–17 %
  of a partition at b58–b62 and 26–27 % at b64. CPU scan shares match item 23's Zen 2 profile.
- CPU cost per prefix relative to b60: ×1.6 / 1 / ×1.15 / ×3.1; GPU: ×1.6 / 1 / ×1.33 / ×2.8.

**Lever counts (share of ANDs skipped).** Sub-bucketing by mask ∩ S: digits 0..s−1 skip
21–42 % (s = 4–8); the s most frequent top digits skip 56–81 %, but those digits are the
field's own certificate (4–7 leading digits of n², n³ every top knows). **Dropping bottoms
that share a digit with the field certificate skips 66 / 60 / 70 / 79 % of ANDs at
b58/60/62/64 with no bucketing.** CPU saving bound: 7–12 % at b58–b62, 20–23 % at b64
(only failing ANDs are skipped). GPU share unknown until the GPU profile lands.

## L1.0 Digit-sum class roots per base (2026-10-28, director, no hardware)

In the join each top probes one bottom bucket per root of x² + x³ ≡ b(b−1)/2 (mod b−1)
(overlap_join.rs module doc). The root count by base, from a 3-line enumeration:

| base | b−1 | roots | measured µs/prefix (RX 9070 XT, BACKLOG 68) | survivors per top-layer prefix |
|---|---|---|---|---|
| 58 | 57 = 3·19 | 4 | 11.2 | — |
| 60 | 59 prime | 2 | 6.8–7.3 | ~26k |
| 62 | 61 prime | 2 | 9.2–9.6 | 27–44k |
| 64 | 63 = 7·9 | 8 | 19.5 | 112–176k |

Roots for 40–97: 40:4 41:6 42:2 43:0 44:2 45:2 46:8 47:0 48:2 49:2 50:8 51:0 52:4 53:2
54:2 55:0 56:4 57:6 58:4 59:0 60:2 61:4 62:2 63:0 64:8 65:1 66:4 67:0 68:2 69:2 70:4
71:0 72:2 73:12 74:2 75:0 76:12 77:2 78:4 79:0 80:2 81:2 82:10 83:0 84:2 85:4 86:4
87:0 88:4 89:6 90:2 91:0 92:4 93:2 94:4 95:0 96:4 97:10. (Zero roots = residue-dead
bases, which the server never inserts; matches the known list.)

Reading: the b64 survivor count per prefix is ~4× b62's, exactly the roots ratio 8/2;
per-prefix time is ~2× because the tops phase does not scale with roots. b58 > b60
follows the same ordering (4 vs 2 roots). Hypothesis A of L1 is therefore the
explanation to beat; the CPU counting run (L1/RESULTS.md) checks it and sizes the
signature-bucketing lever.

