# Clerk note 141 (director, 2026-12-26): four contributed results on conjecture 4 at e = 1, each checked twice here (one three times): the size bound for (W\*) rectangles at bases 2 to 209 and every block length (pull request 168), at bases from 210 and block lengths from 8 without the factor in the number of primes (172), at every base for block lengths 1 to 7 with an undetermined constant (174); restricted forms of the query hypothesis WQ already give fast Orthogonal Vectors (170); together the size bound at every base and every block length

Four contributions of the contributor Lumen, merged at 11:41 UTC on 2026-12-26 (working copy `86094509`, now
`3ff88efe`), each checked by two independent referees (A follows the text and recomputes every constant exactly; B
starts from the foundations with its own code), 174 read a third time by the referee of our own C4 line because its
proof is a contradiction argument along a sequence of bases; one compile of the four Lean files. Findings were posted
by me on the four pull requests (the times are in the comments and in the plan). Sources (the authority; follow them
where my lines differ, and tell me where they do):

- the contributions: the working copy's `contrib/lumen/short-windows/`, `query-barrier/`, `uniform-columns/`,
  `short-periods/` (`NOTES.md` each);
- the reports: `contrib-checks/pr168/CHECK-A.md`, `CHECK-B.md`; `pr170/CHECK-A.md`, `CHECK-B.md`; `pr172/CHECK-A.md`,
  `CHECK-B.md`; `pr174/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`; each with its folders `A/`, `B/` (`C/` if present);
- the compile: `contrib-checks/compile-2026-12-26c/REPORT.md` (written by me from the compiling agent's returned text,
  and marked so; `logs/` and `eventeo/` are the agent's files);
- the assignments: `contrib-checks/ASSIGNMENTS-2026-12-26c.md`;
- the plan entries of 2026-12-26 from 11:4x UTC that name the pull requests.

## 1. `EXPERIMENTS.md`: four new entries (newest first, limits first; I suggest C4.23 for 168, C4.24 for 170, C4.25 for 172, C4.26 for 174; use the next free numbers if these are taken)

Each entry: "contributed by Lumen; pull request N; written; checked twice here (174: three readings); not in Lean (the
Lean file holds auxiliary lemmas only, compiled here unmodified, exit 0, no warnings, the three standard axioms or a
subset)". Give each recordable statement in the referees' words where they agree, with every hypothesis. The object in
168, 172 and 174 is our (W\*) at e = 1 exactly: X ⊂ [B, bB), Y ⊂ [0, B), |Y| ≥ 2, the window ⌊(xB + y)³/(bB²)⌋ mod B
constant on X for each y, no fibre hypothesis, B = b^s.

- **168 (C4.23):** for every 2 ≤ b ≤ 209 and every s ≥ 1: |X|·|Y| ≤ 1000·b^(1/3)·B (the chain gives 933).
  **Limits first:** a bound on the size of rectangles with equal windows, not conjecture 4 and nothing about the
  actual lists; empty at the small (b, s) that referee A lists in its (b); the theorem as a whole is tested only
  where rectangles can be enumerated (B's exhaustive maxima); the Lean file `Short.lean` holds three auxiliary
  inequalities, their links to the proof are hypotheses. Checks: both referees re-derived every step and constant;
  A: the selector on 202,522 column sets, 530,093 tests of (2) (worst 0.60), 0 violations; B: exact maxima at all
  265 pairs (b, s) within reach, largest ratio 0.962·b^(1/3)·B at (168, 1) (a 446 × 2 rectangle), the lemma tests
  with mutants failing (take the final counts from `CHECK-B.md`). Three wording slips (B). The "cited consequence"
  in the notes (pinned e = 1 at b ≥ 210 with at most two prime factors from C4.21) is C4.21's result, not new.
- **170 (C4.24):** under the Orthogonal Vectors conjecture the hypothesis WQ of Theorem K is false at e = 1 even
  with the mask fixed to {1} (the suffix varies) or with the suffix fixed to y = b (the mask varies), at growing
  bases: each restriction already gives a deterministic subquadratic OV algorithm. **Limits first:** conditional
  on OV like everything on this side; Theorem K stays a true implication; a query restricted to the join's own
  classes, to alive suffixes or to large arrays is untouched; nothing about the truth of conjecture 4; consistent
  with C4.22. Checks as in the two reports (A: gadget 1 on every pair for d = 1 to 4 and 288 random pairs at
  d = 6, 8; gadget 2 on every pair for d = 1 to 7 and 400 random pairs at d = 12; B: 5,460 and 1,398,100 pairs, 0
  failures; mutants fail). One citation slip (§3 cites C4.1 where `W3/C4-PROVE.md` §1 is meant).
- **172 (C4.25):** for every b ≥ 210 and s ≥ 8: |X|·|Y| ≤ 1000·b^(1/3)·B, at every number of distinct prime
  factors of b and with no further condition on B (by-product: m ≤ 75·b^(1/3)·B for two columns). With C4.21 at
  S = 1 alone: 48,000 for every b ≥ 2, s ≥ 8. **Limits first:** no instance is within computational reach
  (B ≥ 210⁸): the theorem is tested on no data, only its lemmas (covering lemma, the counts of §3, the gcd
  identities, (6), the constants); nothing for s ≤ 7; not conjecture 4; `Uniform.lean` holds five auxiliary lemmas
  (`proportional` assumes the whole exclusion step). Checks: A's 377 constant checks, 32,490 gcd checks, 413,248
  window triples, 2,119 quadratics, the covering lemma exhaustively, 0 failures (A ran no mutants: its own
  slip); B's 27 chain inequalities at b = 210 … 9699690, 1,526 covering cases, 893 quadratics, mutants failing,
  and its larger run (take what `CHECK-B.md` says at the end; its first larger run never started, which the
  report records). Slips: A's S1 to S4, B's five; none changes a statement or constant.
- **174 (C4.26):** there is an absolute constant K, which the proof does not determine, such that for every
  b ≥ 2 and 1 ≤ s ≤ 7: |X|·|Y| ≤ K·b^(1/3)·B; at s = 1 there are κ > 0 and b₀ (not determined) with
  |X|·|Y| ≤ b^(4/3 − κ) for b ≥ b₀. **Limits first:** non-effective (a contradiction along a sequence of bases with
  b^(o(1)) bookkeeping and a compactness choice of an exponent): no K, no κ, no threshold; in particular NOT 1000
  and NOT 48,000 for s ≤ 7 at b ≥ 210; data cannot test an undetermined constant (ingredients only were tested, 0
  failures); it uses the two general lemmas of 172 (§2 covering lemma, §3 consequence 1) and steps of C4.21 §§1–2
  outside C4.21's recorded s ≥ 8 statement (referee A re-derived them); `Periods.lean` holds seven auxiliary
  integer statements. Three readings, each "proved as stated" (A: all 619 lines; B: by reading, then its runs:
  take the data section of `CHECK-B.md` as it stands, and its own list of which steps it re-derived and which it
  only read; C: the quantifier structure and every exponent gap, written before it opened A or B). Slips as listed.
- **The junction** (one paragraph in C4.26, one sentence in C4.23 and C4.25; `CHECK-C.md` §5 is the fullest
  source): 168, 172 and 174 meet without a gap at b = 209/210 and at s = 7/8, so **for every base b ≥ 2 and every
  block length s ≥ 1 every (W\*) rectangle at e = 1 with at least two columns has |X|·|Y| ≤ max(1000, K)·b^(1/3)·B**:
  the constant is 1000 at 2 ≤ b ≤ 209 (every s) and at b ≥ 210, s ≥ 8; it is the undetermined K only in the strip
  b ≥ 210, 1 ≤ s ≤ 7; no pinned base lies in that strip (pinned s ≤ 7 means b ≤ 76), so at the pinned parameters
  the constant is 1000. Hence (M) at e = 1 and (MF) hold in full with that constant (with C4.10 at e = 0: at
  every pinned parameter); P16 and P17 are answered. In writing; each part checked twice (174 three times); not
  in Lean; K not a number. **What it does not give:** anything about the actual lists or about conjecture 4
  (C4.22: a yes to (Q) contradicts nothing; the conditional route still needs Proposition E and OV; the proving
  side needs an algorithm, and 170 closes "WQ as quantified").

## 2. Dated pointers (public entries; one line each, dated 2026-12-26)

- C4.18, C4.19, C4.20, C4.21 (their size-bound statements and thresholds): "superseded as size bounds by C4.23,
  C4.25, C4.26 (contributed): every base, every block length; their lemmas remain as tools; nothing in them is
  contradicted".
- C4.5 (the conditional verdict that needed the size bound with an absolute constant as b grows): the bound now
  holds at every base (constant max(1000, K)); it stays a conditional statement about one route (its two
  modelling assumptions).
- The entry of Theorem K (find it; `W3/C4-PROVE.md`): under OV its hypothesis WQ fails at e = 1 even in the two
  restricted forms (C4.24); the implication stays true.
- C4.22: one clause "consistent with C4.24".

## 3. The public copy

- `PUBLIC/publish.py`: remove from `EXCLUDE_PREFIXES` ONLY the line of this batch (`"contrib-checks/pr168/",
  "contrib-checks/pr170/", "contrib-checks/pr172/", "contrib-checks/pr174/", "contrib-checks/compile-2026-12-26c/",
  "contrib-checks/ASSIGNMENTS-2026-12-26c.md",` with its comment). **The next line, `"PUSH24/V/scratch-v-snapshot",
  "PUSH24/V/BRIEF-LEG.md",`, must stay exactly as it is, on a line of its own** (a slip of mine this morning joined
  it to a comment and published 18 working files for two minutes). After your edit run `python3 -I -c "import ast;
  ast.parse(open('PUBLIC/publish.py').read())"` and show me the ten lines around the place. Lint the batch folders
  your usual way and tell me the counts; known hits to treat as in the earlier batches: the M4 folder names
  `~/claude/contrib-check-prN-x/` in reports and run scripts. No file above 100 KB, no binary: check and tell me
  (raw outputs above 1 MB excluded as before).
- `PUBLIC/OPEN.md` (as it stands now; keep the block "High-value targets" as a block, but make it current):
  - 1(e): no claim open; under check: nothing; pull requests 46 to 174 checked and recorded; every claim up to
    issue 173 delivered and closed. Keep "In work here … existence at odd admissible prime powers (P13) …" as it is.
  - "Contributed results": four lines in the manner of the others, each with its limit in the same line.
  - P16 and P17: answered (how, in one line each; P16: free of the number of primes for s ≥ 8, the undetermined
    K for s ≤ 7; P17: 1000 at b ≤ 209, K beyond); move them to where answered items go, as the file does elsewhere.
  - The high-value block: item 2 (the size bound where our route stops) is answered: replace it by what is now
    open and worth most on this line, in this order: (i) **an explicit constant in the strip b ≥ 210, 1 ≤ s ≤ 7**
    (make the contradiction argument of 174 effective, or extend 172's argument below s = 8); (ii) **a Lean proof
    of the size bound in a range** (168's chain is explicit at 2 ≤ b ≤ 209; its three inequalities are compiled,
    the links are not); (iii) on the proving side, **a query statement that 170 leaves open** (restricted to the
    join's own classes, to alive suffixes or to large arrays), since "WQ as quantified" is closed under OV.
    Item 1 (Theorem K / WQ): say that the two restricted forms are closed too (C4.24). Say plainly in the block
    that none of this decides conjecture 4, which stays the one open conjecture of the twelve.
  - The header's time from `date -u`.
- `PUBLIC/README.md`: the table of the twelve does not change (conjecture 4: open). In the section of conjecture 4
  only: if it names the state of the size bound, make it current in one or two sentences (every base and block
  length, constant max(1000, K), K undetermined in one strip; contributed; not in Lean; decides nothing).
  The checks after publishing stay 12 rows and 12 sections.
- `DEAD-ENDS.md`: one line if "supply WQ as quantified, or with the mask or the suffix fixed" belongs there
  (closed under OV, C4.24); nothing else. `RESULTS.md`: one line each if it lists contributed results of this kind.
- No sentence may suggest that conjecture 4 is proved, disproved or nearer; that K is a number; that 1000 holds
  in the strip b ≥ 210, s ≤ 7; that anything was tested on data at b ≥ 210; or that the Lean files prove the
  theorems.

## 4. The usual lines

JOURNAL (one line), LEDGER (four units: contributed; written; checked twice or three times; not in Lean), P's
`README.md` state lines, the status document's next revision (usage for it: read `TOOLS/usage.py` yourself in the
same call as the clock). Times only from `date -u` in the same call. Log: `RECORDER-SCRATCH/clerk-2026-12-26f.md`;
before-copies in `RECORDER-SCRATCH/before-2026-12-26f/`. Stage only; I read the staged diff and publish. The Lean
package's public lines are those of round 131 (11 hypotheses) and do not change; the package file count stays
1,810. Nothing of the Lean port (`Z12/N5-*`, `Z12/n5/`, `Z12/BRIEF-N5*`) is public or mentioned beyond the one
sentence already in 1(e).
