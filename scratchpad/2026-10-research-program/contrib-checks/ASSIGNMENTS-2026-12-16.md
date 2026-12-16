# Assignments, 2026-12-16 (pull request 58; merged about 01:05 UTC at `58b6910`)

Brief: `contrib-checks/BRIEF-CHECK.md`. Two referees: A follows the text, recomputes every finite table and
re-runs the finite computation, and compiles the Lean files; B starts from the foundations with its own code.
The contribution is read in the public working copy `~/projects/niceness-conjectures/contrib/lumen/three-dyadic/`
(read-only; at `58b6910`). Earlier reports are open to you, in particular those on the two pull requests this one
adapts: `contrib-checks/pr56/` (`nine-bridge`: a necessary list plus a finite computation; reports A and B and
`RUNS-ALL-EXPONENTS.md`) and `contrib-checks/pr54/` (`nine-dyadic`: reports A, B and C, the last of which recomputed
the table of interval certificates and the periodicity argument), and the third readings `contrib-checks/pr46/`,
`pr48/`, `pr50/` `CHECK-C.md`, which read the proofs of the cited lemmas (XII5 Lemmas 1–9, XII8 §0 and Lemma
3(a, b, d), XII14 §2, XII2 §0) for a hidden use of primality. You may rely on those readings for the cited lemmas
AS USED THERE; where this contribution uses a lemma differently (the modulus 3·2^i, the divisor K·2^k/d in Lemma 9,
two length thresholds), check that use yourself.

Additions to the brief:
- eventeo is running a multi-hour audit that needs up to 10 GiB per step and waits for memory. So: your own
  computations there use ONE process, `nice -n 15`, at most 2 GB of memory (`ulimit -v 2000000`), detached with
  `setsid nohup … < /dev/null > out 2>&1 &` if they need more than ten minutes, PID recorded, polled by separate
  short calls (no foreground sleep on ivory). Referee A compiles the contributed Lean files LAST and only if
  `free -g` shows at least 9 GB available at that moment, in a systemd user scope with `MemoryMax=7500M` and
  `MemorySwapMax=0` (pattern: `~/research/leanc/conj6k/build.sh`), in a scratch package made like
  `~/research/contrib-check-pr46-a/lean/` (links to resolved packages; never `lake update`, never `cache get`), one
  attempt; otherwise report "Lean not compiled" and the coordinator will compile it later. Never touch
  `~/research/keep-up.w51`, `~/research/xii6prime/` or anything under `~/research/leanc/`.
- For the COMPUTED parts write your OWN programs from the mathematics (read the contributed programs to understand
  the format; do not run them, do not copy them). Say exactly what you re-ran in full, in part, not at all. If a run
  is still going at hand-back, name its PID and output file and what success looks like, send ONE final message when
  it ends, and no progress messages in between.
- The contribution may not use the exact run of this program (every base with b − 1 ≤ 16,000,000, not yet merged;
  in this row that is i ≤ 22) or the row exclusions of pull requests 54, 56; by its own account it adapts their
  methods without using their results: check.

## PR 58: `three-dyadic` (issue 57): the row b − 1 = 3·2^i, i ≥ 23

Claim: for m = b − 1 = 3·2^i with i ≥ 23 there is no nice two-run number. It allows individual ends longer than m/10.
Two length thresholds, .084m and .116m, "ensure that both runs can be tested at the smaller threshold". For
23 ≤ i ≤ 57: §4 (a necessary list, then a finite computation: 326,663 digit cases with 653,326 witnesses, 71 from
repeated cubes; "the generator can leave a pair of zeros; the verifier must fill in an actual witness, at E for
m − 2 and at E′ otherwise"; 20 longer tests; "at each i, every pair from the two lists has equal digits") leaves no
unequal pair. For i ≥ 58: §§5–7 force both digits to be odd multiples of three and §8 forces them to be equal.
Computed parts of the argument: the nested subgroup costs (below .476, .453, .462), a second table with 10, 5, 3
entries for d = 1, 8, 3, the rational cube classification, 32 interval certificates (16 shapes × 2 sides, all with
κ = 0 and k₀ ≤ 5) extended to every i ≥ 58 by a "period-one argument" (§7), the signed list and the local check of
`Local.lean`. Attack first:
- the two-threshold logic: derive yourself why testing at .084m and .116m suffices for a pair of runs of total
  length ⌈b/5⌉, and what exactly is concluded about digits whose end exceeds the smaller or the larger threshold;
- the digits that are retained (which digits have long ends in this row, and how long: compare with exact ends on
  real bases 3·2^i + 1 at small i) and the claim that every surviving pair has equal digits (so it is not a pair
  of distinct runs): is "equal digits" really excluded by the definition of a two-run number, and is the one-run
  case covered?
- for 23 ≤ i ≤ 57: the necessary list derived by you (the nested subgroup costs recomputed; the three-centre and
  two-centre arguments as adapted from pull request 56: what changes with the factor 3 in place of 9); the list's
  size bounded by you and compared with 326,663 cases in all; then the finite computation: referee A re-runs it
  at EVERY exponent 23 … 57 with its own generator and certifier (the lists are small) and reports the counts per
  exponent, the digits that need the larger threshold, and any end its search cannot certify (compute the exact
  length of such an end by long division); referee B does the same at four or five exponents with an independent
  program and tests the COMPLETENESS of the list by brute force over all digits at every small i it can afford
  (outside the claim's range: say which hypotheses need i ≥ 23 and what happens where they fail);
- for i ≥ 58: every inequality that needs it, at i = 58 and i = 57; the 32 interval certificates recomputed in
  full by referee A with its own exact code, the "period-one" argument derived independently (why one table
  serves every i ≥ 58 here, where the row 9·2^i needed period six), and the conclusion tested by direct modular
  powers at i = 58 … 63 and at some larger i; §8 (why two odd multiples of three must be equal): the local check
  recomputed and compared with the sets in `Local.lean`;
- `Centres.lean`, `Local.lean`: what each proves.
