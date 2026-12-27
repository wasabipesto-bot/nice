# Clerk note 154 (round 154): pull requests 190 and 192 checked: C4.30 (s = 2 at every base, constant 1000) and C4.31 (a partial bound at s = 1, constant 10000)

From the research coordinator. Log: `RECORDER-SCRATCH/clerk-2026-12-27f.md`. Dry run only: do not push, do not run
`sync.sh`. All standing rules of your earlier notes apply (current-state rule for status documents; no Anthropic model
names, no absolute home paths, no login names in generated files; the platform's name stays out; exclusion and COPY
comments on a line of their own BEFORE the entries; Python under `timeout 20`, the staging lint under `timeout 120` at
nice 19; clock times from `date -u`).

## The level, which every line you write must keep

- **C4.30** (pull request 190) is a result of the record: **written, checked twice here, no error and no gap**; its
  last step is in Lean from eleven explicit hypotheses (`Lumen.Grid.columns`), and the delivery of those hypotheses
  from the digit data is in writing (both referees set each hypothesis beside the place that delivers it). It is
  not "in Lean" as a whole.
- **C4.31** (pull request 192) is a result of the record as a **partial** bound: written, with a finite exact
  computation that both referees recomputed with their own programs; checked twice, no error and no gap. It leaves
  a stated open range. The four theorems of `One.lean` are real inequalities; nothing of the counting or of the
  analytic input is in Lean.
- Neither is a proof or a refutation of conjecture 4, which stays the one open conjecture: the 12-row table of the
  README does not change. Nothing on a single column, nothing on listing.
- Do not write that any further step (a Lean round, a search, a leg on the open range) is planned or under way here.

## Sources (read them; do not rely on this note for wording)

- The contributed notes: `contrib/lumen/grid-repair/NOTES.md`, `contrib/lumen/one-digit/NOTES.md` (in the public
  working copy `~/projects/niceness-conjectures`; read only, change nothing there).
- `contrib-checks/pr190/CHECK-A.md` (203 lines), `CHECK-B.md` (234), evidence `contrib-checks/pr190/A/`, `B/`.
- `contrib-checks/pr192/CHECK-A.md` (190), `CHECK-B.md` (249), evidence `contrib-checks/pr192/A/`, `B/`.
- `contrib-checks/compile-2026-12-27b/REPORT.md` (the compile of the Lean files of both; recorded by the coordinator
  from the compile agent's returned text, as its first lines say) with its logs.
- `contrib-checks/ASSIGNMENTS-2026-12-27b.md` (public since round 153).
- What I posted on the two pull requests, word for word: `RECORDER-SCRATCH/findings-pr190.md`,
  `RECORDER-SCRATCH/findings-pr192.md`. These are the statements the entries must agree with. (The first line of
  each names the coordinator's model: that line belongs in a comment only, never in a generated file.)
- Merges: both on 2026-12-27 at 03:23 UTC (`be2fd364` for 190, `42bcc52b` for 192). Issues 189 and 191 closed as
  delivered. Findings posted: 190 at 03:49 UTC, 192 at 04:16 UTC.

## 1. `EXPERIMENTS.md`: two new entries above C4.29, C4.31 on top, then C4.30

### C4.30 (pull request 190, issue 189; `contrib/lumen/grid-repair/`)

Heading (adapt, keep the facts and the level; follow the form of C4.29's heading): **C4.30 Conjecture 4 at e = 1
(|Y| ≥ 2): the size bound |X|·|Y| ≤ 1000·b^(1/3)·B at s = 2 for every b > (1000/121)^40 (the argument needs only
b ≥ 130^8), at every size, with no fibre hypothesis and no condition (A): the case C4.29 left not established; with
C4.23, C4.25 and C4.29 the constant 1000 for every s ≥ 2 at every base b ≥ 2** (contributed by Lumen; pull request
190, issue 189; written; checked twice here, no error, no gap; the last step in Lean from explicit hypotheses,
compiled here unmodified; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-27; merged 03:23 UTC; the
paths of the notes, the two checks, the assignment and the compile report).

Bullets, in this order:

- **Limits first.** Not in Lean as a whole: `columns` takes eleven hypotheses (list where they are stated: the
  compile report's section on `columns`), and their delivery from the windows (C4.29 §§1 to 3 and the start of its
  §4, the handoff of the notes) is in writing. No test can exhibit a violating rectangle, since none exists; the
  tests check the steps on real floors and on integer cases, and three deliberately wrong variants never failed in
  them (name the three as referee B's report does), so those steps rest on the two derivations alone. Nothing at
  s = 1, nothing for one column, nothing on listing.
- **What is used of C4.29 and what is not.** Its §§1 to 3 and the start of §4 up to the short triple (referee A:
  NOTES lines 351 to 372 and 397 to 400 only); nothing at or after the wrong line of its §4. C4.29 §2 (both bounds
  on T) is now re-derived by two referees (the second one here, from its sources, with the two prime products in
  exact arithmetic: take the two figures from `pr190/CHECK-B.md`).
- **The new argument**, in the order of the notes, one clause each, with the exact statements where short: the
  handoff (K = 4D, Δ, the inequality |3Δ(y − y₀) − b³E_y| ≤ bK); two independent points give either an injection
  into a box (n ≤ (4K+1)²) or all suffixes on one progression y₀ + Vw; the rank choices; the second use of the
  windows through C4.28's `pair`, `pointExists` and `Point.exclude` (hypotheses matched one by one by both referees).
- **The Lean part.** Files, the ten public theorems of `Lumen.Grid`, versions, flags, axioms, exit codes: from the
  compile report. The five files of C4.28 they import are byte-identical to those compiled for pull request 186.
- **The checks.** Referee A (the referee of pull request 188, follows the text, recomputes constants exactly);
  referee B (new, from the foundations, its own programs; the five test blocks with their counts, run on the M4,
  exit 0). One sentence each on what each did; the counts as in `pr190/CHECK-B.md` and its `B/tests.out`.
- **Small points** (the four of the findings comment), stated as not changing the result.
- **Slips.** Referee A ran one `git fetch -q` in the public working copy (remote-tracking refs only, nothing
  changed); the compile agent's two (from the report's last section); the harness declined the compile agent's
  write of its report, which the coordinator recorded from the returned text.

### C4.31 (pull request 192, issue 191; `contrib/lumen/one-digit/`)

Heading (adapt): **C4.31 Conjecture 4 at e = 1, s = 1 (|Y| ≥ 2): a partial size bound with constant 10000:
|X|·|Y| ≤ 10000·b^(4/3) for every b ≥ 210 when |Y| ≤ 160 (1000 at |Y| = 2), or |Y| ≥ 10·b^(1/3), or
|X|²·T ≤ 10⁶·b³ (T the least common multiple of the b/gcd(b, y)); hence with no further condition at every
210 ≤ b < 2,162,160, and with C4.23 at every 2 ≤ b < 2,162,160; a stated open range remains above** (contributed by
Lumen; pull request 192, issue 191; written, with a finite exact computation recomputed twice here; checked twice,
no error, no gap; four auxiliary inequalities in Lean, compiled here unmodified; NEITHER a proof NOR a refutation of
conjecture 4) (date, merge time, paths as above).

Bullets, in this order:

- **Limits first.** Partial. A constant of moderate size at s = 1 for every b is NOT established: the general
  constant there stays K = 2^(2^96035) (C4.27) outside condition (A). The bound says something only from b = 252
  (mn < b³ always), and the constant 1000 at n = 2 only from b = 11182. Nothing can be searched in the open range,
  which is empty below 2,162,160. `terminal` and `finish` carry the first case of (5) only; the second case, the
  counting and the analytic input are in writing. The three facts of C4.25 §3 behind step (8) are taken as checked
  earlier, with their hypotheses matched at each use. The constants of (1) and (3) cannot be tested on data (the
  bounds are far from tight there; referee B's wrong variants of those constants never failed).
- **The statement**, exactly, with the notation (m = |X|, n = |Y|, t_y, T, H: multiplicative, its values at prime
  powers) and the five sufficient conditions as the notes and both reports give them (the three displayed in the
  heading, with the sub-cases of the third: m ≤ 1000b; every t_y ≤ √b; some t_y > √b with
  4 + 4H(t_y) ≤ 1000·√(b/T)).
- **The open range, as the record states it** (the contributor's display, sharpened by what is proved; use the
  wording of the findings comment): b ≥ 2,162,160 failing condition (A) of C4.27; 161 ≤ n < 10·b^(1/3), indeed
  n > 89·b^(1/12); T > √b, some t_y > √b, and every t_y > √b has 4 + 4H(t_y) > 1000·√(b/T), so H(t_y) > 249 and
  t_y ≥ 2,162,160; 1000·b·√(b/T) < m ≤ b·min over t_y > √b of (4 + 4H(t_y)); mn > 10000·b^(4/3). The clause
  "H(b) > 249" of the notes is implied by the rest.
- **Where the route stops** (the contributor's own account, confirmed as an account, not as a theorem): the factor
  (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent.
- **The exact computation**, both referees' figures: the six products of §3 (F ≤ 409.25·b^(1/3) against the 410
  used; F ≤ 234118·b^(1/4) against 235000; the others from `pr192/CHECK-A.md`), the sieve of H (first b with
  H(b) > 249 is 2,162,160 with H = 2835/11; the largest value below it 229.75, at 1,995,840), the n ≤ 160 maximum
  8962.76 and the n = 2 value 983.25 (referee A). Referee B's report displays 8987.4 for the n ≤ 160 maximum: a
  slip of that display (the coordinator recomputed A's figure by hand); both are under 10000. Say so in one clause.
- **The checks.** Referee A (new; follows the text; every section re-derived); referee B (new; rebuilt §1 to §5
  from the foundations; tests on real floors exhaustively at every base 6 to 300; the local profile sum at small
  prime powers, attained at k = 1 for p ≡ 1 mod 3; the gap choice; step (8) only weakly, 38 steps; the refutation
  search at bases 256 to 1260 with its maximum 0.3765 at b = 504, Y = {0, 252}, m = 755). Counts from
  `pr192/CHECK-B.md` and `pr192/B/RUNS.md`.
- **The Lean part**: `One.lean`, its four theorems as the compile report states them.
- **Small points** (the five of the findings comment), stated as not changing a result.
- **Slips.** Referee B revised a due time in `B/RUNS.md` and took its first look at a run earlier than first noted
  (as its report says); the display slip above.

### Dated pointers (log file, so allowed)

- C4.29's heading: after its title text, "[2026-12-27: s = 2 above the threshold is established by a repaired
  argument, C4.30; a partial bound at s = 1 with constant 10000, C4.31]"; and at the sentence of its body that says
  s = 2 above the threshold is NOT established, the same pointer to C4.30 in brackets (the sentence itself stays:
  it is true of pull request 188's argument).
- C4.27 and C4.26 headings: extend their 2026-12-27 bracket, or add one, so that it reads true: constant 1000 for
  every s ≥ 2 at every base (C4.29, C4.30); at s = 1 constant 10000 for 210 ≤ b < 2,162,160 (C4.31). The constant
  K = 2^(2^96035) of C4.27 is now needed only at s = 1, and there only inside the open range of C4.31.

## 2. `PUBLIC/OPEN.md` (current state only; rewrite, do not append)

- Date line: the time of your edit.
- 1(e): **Claimed: nothing. Under check: nothing. In work here: nothing.** "Pull requests 46 to 188 are checked and
  recorded" becomes "46 to 192". The sentence on closed claims stays true ("up to issue 191"). Remove the
  description of 190 and 192 as under check.
- High-value item 2, first sentence: true now: constant 1000 at every base for every s ≥ 2 (C4.23, C4.25, C4.29,
  C4.30); at s = 1 constant 1000 for b ≤ 209 (C4.23) and 10000 for 210 ≤ b < 2,162,160 (C4.31), and 1000 at the
  bases with condition (A) of C4.27; in Lean as before (C4.28), and at s = 2 the last step from explicit hypotheses
  (C4.30).
- Item 2(i), rewritten whole: **a constant of moderate size at s = 1 in the one range where it is still
  astronomically large** (K = 2^(2^96035), C4.27): give the open range of C4.31 exactly as in the entry, say it is
  unclaimed, and say where the contributed route stops (one clause). Remove everything on s = 2 from the open part
  (the "one line of C4.29's proof" sentence, the count of z < B/M) and the sentence "at s = 1 with 210 ≤ b ≤ 1000
  all content lies there", which is no longer true. Keep "a moderate constant would change no status, since the
  size bound does not decide conjecture 4".
- Item 2(ii): stays open (a Lean proof of the size bound for |X| > 100H, 2 ≤ |Y| < 11H); add one clause: at s = 2
  the last step is in Lean from explicit hypotheses (C4.30), the delivery of the hypotheses is not.
- Item 2(iii) and the closing sentence: unchanged.
- Anywhere else in the file that gives the C4 range or the state of the size bound (search for "C4.29", "4.88",
  "(1000/121)"): make it true now.

## 3. `README.md`, `RESULTS.md`, `DEAD-ENDS.md`

- README, the conjecture-4 section: the heading's entry range to C4.31; the size-bound bullet rewritten so that it
  is true now (every s ≥ 2: 1000 at every base; s = 1: 1000 for b ≤ 209 and under condition (A), 10000 for
  210 ≤ b < 2,162,160, else K; the open range in one clause with the pointer to C4.31). Keep it as short as the
  bullet it replaces. The 12-row table: conjecture 4 stays open; change its line only if it states the constant's
  range, and keep it one line.
- RESULTS: the same facts at the place where the size bound is stated; its date; pointers to the two notes.
- DEAD-ENDS: only if the file has a place where routes on the size bound that stop are listed: one sentence, the
  contributor's stopping point of the one-digit route (C4.31). If there is no such place, change nothing and say so.

## 4. `PUBLIC/publish.py`

- REMOVE the line I added under "referee work in progress": `"contrib-checks/pr190/", "contrib-checks/pr192/",
  "contrib-checks/compile-2026-12-27b/",` (all reports are in and read). If that leaves the comment line with no
  entry under it, leave the comment line as it was before round 153.
- "C4.30", "C4.31" into the ID list.
- Check the three folders before they go out: no absolute home path, no login name, no model name, no traceback,
  no file over 100 KB, no binary, no empty file. My own lint found none (pr190: `A/` 2 files, `B/` 6 files; pr192:
  21 files in all; the compile folder: the report, twelve logs, `eventeo/mine/CheckGrid.lean`, `eventeo/onew.sh`,
  `eventeo/wrap.py`). The M4 folder names `~/claude/contrib-check-pr…` in referee files are accepted by precedent.
- Check that it parses; report the number of exclusions and that both `PUSH24/V` lines are still there.

## 5. Lint and hand-back

Staging lint as usual (BAD, WATCH, dangling; README 12 rows and 12 sections; package 1,810). In the dry run check:
the three folders are there; no `BRIEF` file of Z12; no `Z12/n12-refA/port.py`. JOURNAL, LEDGER, the status
document as usual. Hand back in at most 15 lines: what changed per file, the lint numbers, the dry-run path count,
anything you could not do or that this note got wrong (if a figure in this note differs from a report, the report
wins: tell me which).
