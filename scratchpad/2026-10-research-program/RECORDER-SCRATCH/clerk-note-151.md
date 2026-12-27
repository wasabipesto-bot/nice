# Clerk note 151 (director, 2026-12-27, written 02:01 UTC): one record. Pull request 188 (Lumen): the size bound of conjecture 4 at e = 1 with constant 1000 for b ≥ 210 and 3 ≤ s ≤ 7, and for s = 2 up to b ≈ 4.88·10^36 (contributed; written; checked twice here; the claim was wider: both referees found one wrong line that removes s = 2 above that threshold)

Sources are the authority; follow them where my lines differ, and tell me where.

**Before you start:** `contrib-checks/pr188/CHECK-B.md` must no longer contain the placeholders `RESULT_H4B` and
`RESULT_H6` (`grep -c 'RESULT_H' contrib-checks/pr188/CHECK-B.md` must print 0). If they are there, the referee's
last run is not read yet: stop and tell me.

## 1. Suggested entry C4.29 (on top of the C4 entries of `EXPERIMENTS.md`, above C4.28, where the newest C4 entry belongs)

Sources: the contribution `contrib/lumen/flat-columns/` in the public working copy (`NOTES.md` 459 lines, `Flat.lean`
151, `check.py`, `reproduce.sh`; read with `git -C ~/projects/niceness-conjectures show origin/main:contrib/lumen/flat-columns/<file>`);
the referees' reports `contrib-checks/pr188/CHECK-A.md` (212 lines), `CHECK-B.md`, files `contrib-checks/pr188/A/`,
`B/`; the compile `contrib-checks/compile-2026-12-27/REPORT.md` (recorded by me from the agent's returned text: its
first lines say so; leave them); the assignments `contrib-checks/ASSIGNMENTS-2026-12-27.md`; my findings as posted on
the pull request (issuecomment-8109248476).

- **Heading:** Conjecture 4 at e = 1 (|Y| ≥ 2): the size bound |X|·|Y| ≤ 1000·b^(1/3)·B for b ≥ 210 and every s ≥ 3
  (new: 3 ≤ s ≤ 7), and for s = 2 when 210 ≤ b ≤ (1000/121)^40 ≈ 4.88·10^36, at every size, with no fibre hypothesis
  and no condition (A) (contributed by Lumen; pull request 188, issue 187; written; checked twice here; the pull
  request claimed every s ≥ 2: both referees independently found one wrong line in its §4, which leaves s = 2 above
  the threshold NOT established; eight auxiliary lemmas in Lean, compiled here unmodified). With C4.23 and C4.25:
  constant 1000 at every base b ≥ 2 for every s ≥ 3, and at s = 2 for b ≤ 4.88·10^36.
- **Limits first:** (i) a written proof; in Lean only eight auxiliary lemmas (one identity, two divisibility facts,
  five real inequalities: none mentions windows or columns); the counting, the selection and the analytic
  estimates are in writing. (ii) NOT established: s = 2 with b > (1000/121)^40 (there the constant stays C4.27's);
  not claimed: s = 1, one column (the bound fails there, C4.28), a listing method; conjecture 4 is not decided.
  (iii) §2 of the proof was re-derived by referee A only (referee B took its conclusion (1) as input and re-did
  only the arithmetic of its three terms); the Fourier details of the cited kernel estimate (C4.23 §1) were read,
  not re-derived, by A. (iv) The tests are at small parameters (they test steps; the statement itself binds only
  from |Y| ≥ 29 at b = 210, s = 2). (v) The refutation attempt at b = 210, s = 2: what the referee's h6 says it can
  and cannot show. (vi) The contributed `NOTES.md` still states the wider claim; the record is this entry.
- **Statement** (the referees' common sentence; A's lines 42 to 48, B's lines 194 to 201).
- **The error:** §4, the display after "Consequently, using μ/M ≤ T·b^(−5/6)": the text has
  17 + 12·T³·b^(−1/6)/L; its own factors give 17 + 12·T³·b^(+1/6)/L. §4 is entered only when T² > L, which by (1)
  needs b > (L/550²)^40 = (1000/121)^40; there the term exceeds 2.4·10^10. At s ≥ 3 the line holds (below 11). No
  repair found; where one would have to work (the referees' remark: the factor b in n ≤ 1 + (2b + 3)K/M). The
  contributed `check.py` line 52 asserts the misprinted inequality; no Lean lemma carries the line.
- **The proof in outline** (four or five lines: §1 two columns give μ ≤ 17; §2 the common divisor and the two
  bounds on T; §3 the exclusion (2) by two quadratic counts, the first keeping one slope per cell, total 984;
  §4 one short triple, a grid count and a divisibility impossible by size).
- **Checks:** referee A (every step of §§1–4 and every constant recomputed exactly: its table; the local counts
  and the refinement re-derived; the Lean lemmas matched to steps); referee B (§1, §3, §4 re-derived; tests h1 to
  h6 with their ranges, counts and mutants: quote the counts from its report, including the tight constant 282
  and the tests whose mutants did not fail, which it names itself as weak); the compile (exit 0, no warnings, no
  `sorry`, the axioms; our Lean and Mathlib are the versions the contribution names); the kill rules of issue 187
  (not met as written, met in the range above).
- **Slips:** as the referees report them (both wrote their first-reading note after reading the proof; B's two
  early looks and idle clock readings); the harness declined the compile agent's write of its report and I
  recorded it from the returned text.
- Pointers with a dated bracket in C4.26 and C4.27 (their headings or first lines: "[2026-12-27: constant 1000 for
  3 ≤ s ≤ 7 at b ≥ 210 and for s = 2 up to b ≈ 4.88·10^36, C4.29]") and in C4.28 where it lists what is not in its
  range.

## 2. `PUBLIC/OPEN.md` (the whole document true now; no "new" notes, no dated brackets)

- Date and time line from `date -u`.
- 1(e): "Claimed: nothing. Under check: nothing. In work here: nothing." (keep the rest of the paragraph).
- High-value item 2, rewritten. Suggested: the size bound at e = 1 holds at every base and block length for
  |Y| ≥ 2 (C4.23, C4.25, C4.26, C4.27, contributed); with constant 1000 at every base for s ≥ 3 and at s = 2 for
  b ≤ (1000/121)^40 ≈ 4.88·10^36 (C4.23, C4.25, C4.29), and at s = 1 for b ≤ 209 (C4.23); in Lean with constant 1000
  when |X| ≤ 100H or |Y| ≥ 11H (C4.28). Open, in this order: (i) **a constant of moderate size where it is still
  astronomically large** (K = 2^(2^96035), C4.27): s = 1 with b ≥ 210, and s = 2 with b > (1000/121)^40, for
  |X| > 100H, 2 ≤ |Y| < 11H at the bases where condition (A) fails; at s = 2 one line of C4.29's proof is all that
  fails (a count of the z < B/M with ‖zθ‖ < K/B that does not lose the factor b would close it); at s = 1 the
  proof's two uses of B ≥ b² fail; a moderate constant would change no status; (ii) and (iii) as they stand.
- Section 2's item 2(g) and section 4, and P16/P17 where they describe the size bound's constant: bring to the
  same state in one clause each; do not rewrite what is still true.

## 3. `PUBLIC/README.md`, `PUBLIC/RESULTS.md`

- README: conjecture 4's section: the bullet on the size bound gains C4.29 with its range in one clause; the
  table row for conjecture 4 changes only if it names the constant's range. 12 rows, 12 sections.
- RESULTS.md: the line on conjecture 4's size bound: the constant 1000 and its range (C4.23, C4.25, C4.29); date
  and time from `date -u`.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless a line there says that no moderate constant is known in the strip: then
  bring it to the current state.

## 4. `PUBLIC/publish.py`

- Remove the two exclusion entries `"contrib-checks/pr188/"`, `"contrib-checks/compile-2026-12-27/"` and their
  comment line (both reports and the compile are in and read). Add "C4.29" to the entry list where "C4.28" stands.
  The file must parse; both `PUSH24/V` exclusions stay; the exclusion count returns to 170.
- Check `contrib-checks/pr188/` and `contrib-checks/compile-2026-12-27/` before the dry run: no file above 1 MB, no
  binary (no olean), no absolute home path, no login name, no AI model name (the M4 folder name
  `~/claude/contrib-check-pr188-…` appears in assignments files as in earlier batches: that is accepted). Tell me
  every hit; do not edit a referee's file.

## 5. Lint and hand-back

Dry run only; do not push; do not run `sync.sh`. Before the dry run, `git -C ~/projects/niceness-conjectures status
--short | head`: tell me if the working copy is not clean. In the dry-run copy: `contrib-checks/pr188/` (the two
reports, `A/`, `B/`), `contrib-checks/compile-2026-12-27/` (REPORT.md, logs, `eventeo/`), `contrib/lumen/flat-columns/`
(4 files, unchanged); README 12 rows and 12 sections; package 1,810; no `BRIEF*` under W3, F12S, Z12. Your staging
lint under `timeout 120` at nice 19. JOURNAL, LEDGER, the plan's state log and the status document as usual. Your
log: `RECORDER-SCRATCH/clerk-2026-12-27c.md`. Hand back in under 170 words: what you wrote where, where you departed
from this note and why, the lint counts, the big files, anything declined.
