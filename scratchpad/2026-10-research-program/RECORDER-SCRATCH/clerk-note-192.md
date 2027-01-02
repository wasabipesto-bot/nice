# Clerk note 192 (written 2027-01-02, after round 191): pull requests 374, 376 and 378 checked (entries C4.121 to C4.123): of the written positive start of C4.38 §2, in Lean now in addition: a fixed trim of the first level around the split at t = 2/3 with a slope gap that every descendant keeps (at least b/100 guarded seeds, from b ≥ 4.9·10^69), the count of exceptional parents at one level with the passage to the next level and the join of the first level to the local step (a loss of at most B/(2T²) parents, at least b/200 children for each of the others, from b ≥ 1.2268·10^103), and the iteration to a fixed depth n as a count of nodes (at least b^j/(2·200^j) + b^j/400^j nodes at every level j ≤ n, from a threshold that grows with n); not in Lean: that the histories of these nodes are the digits written by t² and t³, any length or measure at depth above one, hence the start in continuous measure at depth T > 1 that C4.106 assumes (claim 379); no end statement has content at a reachable size

**COMPILE (filled in by the coordinator before this note is sent; the round does not start without it):**
`contrib-checks/compile-2027-01-02b/REPORT.md` (150 lines; recorded by the coordinator from the compile agent's returned text, with a note on its line 3; logs and check files beside it): all 13 modules and the three check files exit 0 with 0 warnings under warnings as errors; Lean 4.36.0, Mathlib `fc4f59e5`; 13, 18 and 13 theorems, 13, 16 and 4 definitions and structures, 4, 6 and 3 modules for 374, 376 and 378; axioms: on all 44 theorems only the three standard ones (`Lumen.ParentCount.radix` uses two of them); no statement differs from the notes; the two points the referees left for the compile (`Nat.twoStepInduction` with the case names `zero`, `one`, `more`; the argument order of `div_le_div_of_nonneg_left`) compile. The compile ran from 14:49 to 14:52 UTC on 2027-01-02, after the referees' reports and the findings: the six reports say that their reading is from the source text alone; the coordinator compared the printed statements with the readings of the six reports and found no difference. Say in each entry that the statements were compiled after the referees' reading and agree with it. The JOURNAL bullet goes under the head entry "2027-01-02: daily cycle 54" if the round runs on 2027-01-02 (UTC); before-copies in `RECORDER-SCRATCH/before-2027-01-02/`.

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr374/CHECK-A.md` (202
lines), `CHECK-B.md` (250); `pr376/CHECK-A.md` (196), `CHECK-B.md` (209); `pr378/CHECK-A.md` (223), `CHECK-B.md`
(230) (all under `contrib-checks/`); the compile report named above; `contrib-checks/ASSIGNMENTS-2027-01-02b.md`;
the contributions `contrib/lumen/split-gap/`, `parent-count/` and `fixed-depth/` in the public working copy (read
only); the entries C4.38, C4.41, C4.106 and C4.111 to C4.120; C4.38's text §2 whole
(`contrib/lumen/full-heads/NOTES.md`, lines 79 to 278). The findings are posted on the three pull requests
(12:28 UTC on 2027-01-02, before the compile; they say so). Where this note and a report differ, follow the
report and say so in your hand-back. Round 191 is published; `PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited
by the coordinator at about 11:46 UTC on 2027-01-02 (1(e), target B's input (ii), the exclusion lines of this
batch): read them fresh.

**The entry numbers.** 374 is C4.121, 376 is C4.122, 378 is C4.123. (Where the reports say "374", "376" for
what a later link is given, the record says C4.121, C4.122; "372" is C4.120, "370" is C4.119, "368" is C4.118,
"364" is C4.116, "360" is C4.114, "358" is C4.113, "356" is C4.112.)

**The chain.** C4.120 and C4.114 → C4.121 → C4.122 → C4.123. C4.121 is given C4.120, C4.118, C4.114, C4.113 and
C4.112; C4.122 is given C4.121, C4.120, C4.118, C4.116 and C4.114; C4.123 is given C4.122 (and through it
C4.121), with C4.113's `threshold` and C4.114's `large`. Say so in each heading.

**What is new in kind.**
(1) **C4.121 (374), a fixed trim at the split and a slope gap that the tree keeps.** With L = (2/3 − 1/1000)² and
R = (2/3 + 1/1000)³, the `seeds` are the clean cells of C4.114 with cube label ≥ B/8 and, on the square-fast
side, square label + 1 ≤ BL, on the cube-fast side, BR ≤ cube label. For real B ≥ 10000 and every finite D:
#clean ≤ #seeds + B/200 (`cost`; through `covering`, three strips); for B ≥ 4.9·10^69 and #D ≤ 3B/10: #seeds ≥
B/100 (`count_seeds`). For natural b ≥ 10000 every seed is a `Portion` of C4.120 with two distinct labels outside
D and a `Guard` (both labels in [B/8, B − 1], and the side cutoff on the fast label) (`start_seeds`); a
`Descendant` of a guarded node is guarded at scale bB (`propagate`, `in_child`); on the closed fast unit of a
guarded node the slope is at most 2000/2003 (`guard_slope`); for B ≥ 100000 a guarded portion meets C4.120's
K-condition with K = 1000 (`gap1000`). This delivers claim 373.
(2) **C4.122 (376), the exceptional parents of one level and the passage to the next.** For q = 3/2 or 2/3,
naturals T ≥ 60000, (32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10 and 1000(1000 + 4j) ≤ b (`Budget`): there are label sets E, F
with 2T²(#E + #F) ≤ B, chosen before any node and any history, such that every `Live` node (C4.121's `Guard`,
C4.120's `Portion`, a history of exactly 2j elements) with P ∉ E, Q ∉ F has at least b/200 children, each a
`Descendant` (`exceptions`; one call of C4.120's `branching`, both rows starting at ⌈B/8⌉, K = 1000 from
C4.121); for every `Family` X (live nodes, P and Q each injective on X): 2T²(#X − #selected) ≤ B (`pullback`),
and the children of the ready nodes, labels (bP + i, bQ + s_i), history H ∪ {i, s_i}, form a `Family` at scale bB
and depth j + 1 with at least (#X − B/(2T²))·(b/200) distinct nodes (`next_family`, `next_count`, `grow`); for
natural b ≥ 4.9·10^69, #D ≤ 3b/10, one orientation has a `Family` at B = b, j = 1 of at least b/200 roots
(`start_family`, `start_count`). This delivers claim 375.
(3) **C4.123 (378), the iteration to a fixed depth, as a count of nodes.** For every natural n, with
T = `param n` = max(60000, 20^(n−1)) and natural b ≥ `minBase n` = max(4.9·10^69, (32T⁴)⁵, 1000(1000 + 4n)), and
every finite D with #D ≤ 3b/10: there is ONE q (3/2 or 2/3) such that for every 1 ≤ j ≤ n the `level` j
(C4.122's roots at j = 1, then C4.122's `advance` of the level before) is a `Family` at scale b^j and depth j
with at least `quota b j` = b^j/(2·200^j) + b^j/400^j nodes (`population`); every node above level one has an
actual parent in the level before along an `Edge` (`previous`), every node of level one is the root of a seed
(`original`), and a property of the roots kept along every edge holds on all levels (`all_nodes`). This delivers
claim 377.

**Limits that must stand beside every sentence on them:**
(a) **C4.121 is a fixed trim, not the record's shrinking strip.** The units within 1/1000 in t of the split are
removed once, at level one (at most B/200; the strip bound is about 0.0026677B); the record omits |t − 2/3| ≤
b^(−1/2) at every level and is not proved. What is kept is narrower; K is fixed at 1000 for every depth. **The
count has no content below 4.9·10^69** (C4.113's threshold); the other statements hold from B = 10000 (`gap1000`
from 10^5) and were tested there in exact arithmetic (take the figures from the two reports). Lean states the
common slope bound 2000/2003 (the square side's cutoff gives 1997/2000, not stated). No injectivity lemma for the
seeds; the fast labels of the two sides overlap.
(b) **C4.122 is one step and the first level; no induction.** **The step has no content below b = (32·60000⁴)⁵,
about 1.2268·10^103**; the start none below 4.9·10^69. **The loss B/(2T²) is an explicit constant, not the
record's o(b^j)**: at fixed T a fixed fraction of the scale; the bound is empty for a family with #X ≤ B/(2T²).
**The history is a set of the right size only**: not stated to be the digits that t² and t³ write; `Live` does
not ask it to avoid D. Counts of nodes, not a measure; one orientation per family.
(c) **C4.123 counts the nodes of C4.122, not clean long cells of t.** The histories are not identified with the
written digits; that the words are clean and avoid D is not in the statement (derivable through `all_nodes`, not
derived); no length b^(−T)/6, no measure; one orientation. **It is not the hypothesis of C4.106's
`continuous_input`** (claim 379). **No content at a reachable size at any depth**: (32T⁴)⁵ decides `minBase n`
for every n: about 1.2268·10^103 for n ≤ 4, 4.06·10^111 at n = 5, 5.14·10^241 at n = 10, a number of 2,081,656
digits at the depth n = 80,001 that C4.106 needs. At n = 1 it says less than C4.122's `start_count`, C4.114 and
C4.115. The statement is empty at n = 0.
(d) Conjecture 4 is OPEN; nothing here decides it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.123, C4.122, C4.121, then C4.120.

**After this round.** Claimed: issue 379 (acknowledged by the coordinator on 2027-01-02; open; no pull request
at the time of this note: check with the queue line the coordinator gives you in the message). Under check:
nothing. In work here: nothing. Pull requests 46 to 378 are checked and recorded; every claim up to issue 377
was delivered and is closed.

## The three entries (each above the one before; the form of C4.116 to C4.120)

For each entry give, in the form of the last entries: **Source** (the pull request, its folder, NOTES.md, the
Lean modules by name, check.py and reproduce.sh read and not run; merged at 11:43 UTC on 2027-01-02; the claim
issue, closed as delivered); **Statement** (from the compile report's section on that pull request: the
definitions and the end statements in full as Lean prints them, the other theorems in ordinary mathematics; the
counts of theorems, definitions, structures and modules and the axioms as the compile report gives them: the
assignment expected 13/18/13 theorems in 4/6/3 modules); **What it stands beside** (both referees); **Level**;
**Points for the record** (from the reports; take each figure from the report that has it); **Must not state**;
**Rule slips** (log line only: as the last section of each report states them). Keep each entry to the length of
C4.117 to C4.120; the figures are in the reports, which are published with this round.

### C4.121 (pull request 374, `contrib/lumen/split-gap/`, namespace `Lumen.SplitGap`; claim 373)

- **Heading:** Conjecture 4, towards the positive start of C4.38 §2: a fixed trim of the first level around the
  split at t = 2/3 costs at most b/200 of the clean long cells and leaves at least b/100 seeds, each a long
  portion with a guard that every descendant keeps and under which the slope stays at most 2000/2003, so that
  the condition of the local step holds with K = 1000 at every depth, in Lean, given C4.120 and C4.114; a fixed
  trim in place of the record's shrinking strip; the count has no content below b of about 4.9·10^69.
- **Stands beside:** C4.38 §2.1 ("split I at 2/3"), §2.2 ("dropping the O(1) cells at the outer ends and the
  split") and §2.4 ("omit parents meeting |t − 2/3| ≤ b^(−1/2)"): replaced by the trim, not proved.
- **Points:** (i) `leftEdge`, `rightEdge`, `strip`, `seeds`, `InRange`, `Guard` as Lean prints them; the side
  cutoff is on the fast label only; weak signs; natural floors in `strip`; (ii) the three strips of `covering`
  and the budget cB + 9 with c = 8003003/(3·10^9), within B/200 from B of about 3,859; the strip at B/8 never
  binds (referee B's M8); (iii) the cutoff slopes 1997/2000 and 2000/2003 exactly, Lean's common bound; `gap1000`
  holds from B = 32,145 and fails on an explicit guarded portion below (referee B's M2); (iv) `Guard` carries the
  label range of C4.116's `Row` and none of its other fields; `start_seeds` needs b natural only for square
  label + 1 ≤ b; (v) limit (a) with the tests of both reports (referee A: every unit start of both bands at
  eight scales, 2,928 child updates; referee B: the rebuilt pool at nine scales up to B = 108,000, windows at the
  integral cutoffs B = 9·10^6 and 2.7·10^10, about 469,000 actual children at the next scale); (vi) the mutants
  of both reports and the controls of check.py (487,540 unit starts, 1,475 removals, 3 integral cutoffs, 8
  untrimmed failures, 2,160 child checks); (vii) dependence and what falls (without C4.114's `clean_count` only
  `count_seeds` falls).
- **Must not state:** the record's shrinking strip; a count of exceptional rows; the history bound; a count at
  depth above one; a measure statement; content of the count below 4.9·10^69.

### C4.122 (pull request 376, `contrib/lumen/parent-count/`, namespace `Lumen.ParentCount`; claim 375)

- **Heading:** Conjecture 4, towards the positive start of C4.38 §2: at one level of the tree of its §2.4 the
  exceptional parents, fixed before the nodes, number at most B/(2T²), every other live node has at least b/200
  children, and the children form a family at the next scale with distinct labels; and the seeds of one
  orientation start such a family with at least b/200 roots, in Lean, given C4.121 and C4.120; one step and the
  first level, no induction; the step has no content below b of about 1.2268·10^103.
- **Stands beside:** C4.38 §2.4 ("outside the exceptional parents"; "the total number of exceptional parents is
  o(b^j), even if all of them were clean"; "at least 0.005b clean long children of each nonexceptional clean
  long parent"), §2.1 ("two long cells cannot use the same whole grid index") and "Starting from §2.2".
- **Points:** (i) `Node`, `Live`, `Family`, `Edge`, `Ready`, `Budget`, `originRow`, `sons`, `nextNode`,
  `selected`, `advance`, `tags`, `root`, `roots` as Lean prints them; the quantifier order of `exceptions` (∃ E F
  before every node; they may depend on q, T, b, B, D); (ii) the rows: labels in [⌈B/8⌉, B − 1], (B + 7)/8 =
  ⌈B/8⌉; the budget 1000(1000 + 4j) is C4.120's 1000(K + 2·#H) at K = 1000, #H = 2j; (iii) the loss through two
  injective columns, overlaps only help; (iv) distinct children: fast label by the radix and the parent, slow
  label by the radix, the parent and C4.118's `injective` on the parent's one cut; `advance` also replaces the
  span by C4.118's `fast` portion; (v) the first level: each orientation's roots are injective in both columns;
  across the two orientations the fast labels do collide (referee B), which is why one side is taken; Lean takes
  q = 3/2 whenever that side has b/200 roots; (vi) limit (b) with the tests of both reports (referee A: row ends
  for every B up to 5000, the label geometry of 496,739 children; referee B: 1,376,256 exhaustive cases of the
  pull-back, 342,681 actual children on two and three levels in both orientations); room (`gap1000` used at
  B ≥ 10^6; `row_bounds` true from B = 2); (vii) the mutants of both reports and the controls of check.py
  (1,800 row tests of which 1,075 overlap, 99 radix controls, 55 and 224 parents, 2,447 and 12,586 children);
  the mutant "loss B/(4T²)" fails in the abstract and is not decided for the actual E, F.
- **Must not state:** an induction through a depth or "≫ b^T clean long cells at depth T"; that the exceptional
  parents are o(b^j) at fixed T; that the histories are the digits of t², t³ or that nodes are clean words; a
  measure statement; the input of C4.106; content at a reachable size.

### C4.123 (pull request 378, `contrib/lumen/fixed-depth/`, namespace `Lumen.FixedDepth`; claim 377)

- **Heading:** Conjecture 4, towards the positive start of C4.38 §2: the induction of its §2.4 through a fixed
  depth n as a count of nodes: in one orientation every level j ≤ n of an actual tree is a family with at least
  b^j/(2·200^j) + b^j/400^j nodes, each with an actual parent in the level before, in Lean, given C4.122; a
  count of nodes whose histories are not identified with the written digits, not a measure and not the start
  that C4.106 assumes; no content below b of about 1.2268·10^103 at any depth (a number of 2,081,656 digits at
  the depth C4.106 needs).
- **Stands beside:** C4.38 §2.4, last paragraph ("Starting from §2.2 we obtain ≫_T b^T clean long cells at depth
  T, since at each of the fixed number of steps the total number of exceptional parents is o(b^j), even if all
  of them were clean"), as a count of nodes; not "each final cell has length at least b^(−T)/6", not "this
  proves the uniform positive start".
- **Points:** (i) `param`, `minBase`, `level`, `quota` as Lean prints them (natural subtraction in `param`;
  `minBase` a natural; `level` without T or n); ∃ q before ∀ j in `population`; (ii) the recurrence is an
  identity, (quota b j − b^j/(2·400^j))·(b/200) = quota b (j + 1), and `accounting` holds with equality where
  T² = 400^j (j = n − 1, n ≥ 5); `accounting` is stated with T = `param n` and j < n; (iii) `step_budget` meets
  the five fields of C4.122's `Budget` at every transition; (iv) `previous`, `original`, `all_nodes` (the last
  asks the property along edges from nodes of the level only); (v) limit (c) with the figures of both reports
  (`minBase` at n ≤ 4, 5, 6, 10, 20, 80,001; about 26 digits more per level from n = 5); the two other terms of
  `minBase` never decide it; (vi) the tests of both reports (referee A: 600 runs under adverse rounding,
  n ≤ 40; referee B: 3,120 transitions of which 144 tight, a toy tree of four levels) and the controls of
  check.py (96 runs, 1,488 transitions, 84 ties, 28 fixed-parameter controls); (vii) the mutants of both reports
  (T = 60000 for every n fails at n = 6, j = 5; T = 20^(n−2); the loss as B/T²; either quota coefficient raised;
  one more level with the same T fails at n = 4, 5, 9 and has room at n ≤ 3); (viii) at n = 1 weaker than
  C4.122's start, C4.114 and C4.115; what falls (without C4.122 only the arithmetic lemmas stand).
- **Must not state:** that these are clean long cells of t or that the histories are the digits of t², t³; any
  length or measure; "the positive start at depth T > 1"; that the hypothesis of C4.106's `continuous_input`
  holds or follows; anything below `minBase n`; content at a reachable size.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.38**: of its §2, in Lean now in addition: a fixed trim at the split with a slope gap kept along the
  tree (C4.121, in place of the shrinking strip of §2.4), the count of exceptional parents at one level with the
  passage to the next (C4.122) and the induction through a fixed depth as a count of nodes (C4.123); not in
  Lean: that the histories are the written digits, the lengths, and the measure at depth T > 1 (claim 379).
- At **C4.106**: its continuous lower bound is in Lean at T = 1 only (C4.115); the tree of fixed depth (C4.123)
  is a count of nodes and not that bound; `continuous_input` stays conditional.
- At **C4.41**: as at C4.106, one clause.
- At **C4.120**: its `branching` carries C4.122's `exceptions` (K = 1000 from C4.121), and its `Descendant` is
  the edge of C4.123's tree.
- At **C4.119**: its K-condition holds with K = 1000 on every guarded portion at B ≥ 10^5 (C4.121).
- At **C4.114**: its pool and `unique_labels` carry C4.121's seeds and C4.122's roots.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (read it fresh): the stamp; **1(e)** becomes "Claimed: issue 379 (for the positive start of
  C4.38 §2: the transfer of a tree of fixed depth to the continuous fraction of C4.106 at every fixed depth, by
  identifying the histories with the written digits of both powers and summing disjoint intervals). Under check:
  nothing. In work here: nothing." (the sentence "Under check: pull requests 374, 376 and 378 … closed as
  delivered." goes); "Pull requests 46 to 378 are checked and recorded"; "every claim up to issue 377 was
  delivered and is closed". The list of contributed results gets three bullets in the form of the last ones
  (C4.121: `contrib/lumen/split-gap/`; C4.122: `parent-count/`; C4.123: `fixed-depth/`), each with its
  dependence, its limits from (a) to (d) above and "conjecture 4 is decided by nothing here"; keep each bullet
  to the length of the bullets of C4.117 to C4.120. **Target B, in place** (its length as now, at most six lines
  more): "fourteen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.120, the start at
  depth one among them)" becomes "seventeen finite steps towards the written positive start of C4.38 §2 (C4.107
  to C4.123, the start at depth one and a tree of fixed depth among them)" in every place the count stands
  (lines 289, 866, 970 and 1382 at the time of this note, in both spellings). In input (ii) of the step on the
  assembly (lines 920 to 929 at the time of this note), in place of the present text from "and the local step of
  §2.4 for the children" to "the start at depth T > 1 that C4.106 assumes**": "the local step of §2.4 for the
  children of one long portion outside exceptional rows and away from slope one (C4.116 to C4.120: at least
  0.005b clean long children that are again long portions, from b ≥ 1.2268·10^103), a fixed trim of the first
  level around the split at t = 2/3 with a slope gap that every descendant keeps (C4.121), the count of
  exceptional parents at one level with the passage to the next and the join of the first level to the local
  step (C4.122), and the induction of §2.4 through a fixed depth as a count of nodes whose histories are not
  identified with the written digits (C4.123: at every level j ≤ n at least b^j/(2·200^j) + b^j/400^j nodes,
  from a threshold that grows with n), none with content at a reachable size; claimed (issue 379): the transfer
  of the tree of fixed depth to the continuous start, which would give the start at depth T > 1 that C4.106
  assumes**". The rest of target B stays. Targets A, B and C stay at the top of section 2, in that order. Search
  for every other sentence that says the strip or the slope gap near the split, the count of exceptional parents
  over the tree, the join of the first level to the local step, the induction of §2.4, pull requests 374 to 378
  or the claims 373 to 377 are open, claimed, unclaimed, offered, under check or not recorded, and make it true
  in place, with the limits; in the bullets of C4.114, C4.115 and C4.116 to C4.120 make true in place what says
  the induction, the count of exceptional parents or the strip is not in Lean at all (say what now is, in which
  form, and what is not: the histories as written digits, the measure at depth above one, the input of C4.106).
- `PUBLIC/README.md`: the conjecture-4 section, in the places that count what is in Lean (lines 131 and 154 at
  the time of this note): "fourteen finite steps towards the written positive start of C4.38 §2, C4.107 to
  C4.120, the start at depth one among them" becomes "seventeen finite steps towards the written positive start
  of C4.38 §2, C4.107 to C4.123, the start at depth one and a tree of fixed depth among them"; nothing is added
  to a parenthesis unless a clause there is made false by this round (then fix it in place, clauses only);
  "Last update" by `date -u`; row 4 of the 12-line table unchanged unless a clause in it is made false; 12/12
  after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: in `EXCLUDE_PREFIXES` remove the comment line that begins "# second batch of 2027-01-02
  (pull requests 374, 376, 378)" and the two lines of entries under it (`"contrib-checks/pr374/",
  "contrib-checks/pr376/", "contrib-checks/pr378/",` and `"contrib-checks/compile-2027-01-02b/",`); add the IDs
  C4.121 to C4.123. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: issue 379 claimed and open; nothing under check, nothing in work
  here; of target B, four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and seventeen finite
  steps towards the written start of C4.38 §2 (C4.107 to C4.123), with the start at depth one (C4.115), the
  local step of §2.4 (C4.116 to C4.120) and a tree of fixed depth as a count of nodes (C4.121 to C4.123); open:
  the one-step estimate on the wide window, and of the start the transfer of the tree to the continuous
  measure), JOURNAL (one bullet, dated and timed by `date -u`, under the head entry of the day the round runs:
  the coordinator names it in the message; no new head entry unless the message says so), the document of
  record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2027-01-02b.md`: says of 376 "offsets up to B − 1" (the labels run to B − 1, the offsets stop at
B − 1 − ⌈B/8⌉), leaves out that `exceptions` also needs `power q` and that `advance` also replaces the span by
C4.118's `fast` portion; reads `accounting` of 378 with a general T (Lean: T = `param n`, j < n); names the bound
1997/2000 for the square side of 374 (true, not stated in Lean). Slips of the notes, none in the Lean: 376's
"choose the larger side" (Lean takes q = 3/2 whenever it has b/200 roots); 378's "positive integer n" (Lean
allows n = 0, where the statement is empty) and "preserved by every descendant" (Lean asks less); 374's check.py
tests the square side against 2000/2003, not the sharper 1997/2000. **Not a slip:** two reports (374 B, 376 A)
say the last line of `reproduce.sh` runs `check.py` from the wrong folder; on the coordinator's reading of the
script (read, not run) the last `check_modules` call leaves the shell in the topic folder, so the check is
found; the record does not state it as a slip (log line: "reported by two referees, not confirmed by the
coordinator's reading"). Rule slips of the referees: as each report's last section states them. None touches
the contributions. The assignment file is published as it is and is not edited further.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the three entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text". Every sentence that gives a bound of an end statement of C4.121 to C4.123
  says it has no content at a reachable size (with the size). C4.121 is "a fixed trim" (never "the strip of
  §2.4 is proved"). C4.122 is "one step and the first level"; its loss is "at most B/(2T²)", never "o(b^j)".
  C4.123 is "the induction through a fixed depth as a count of nodes" or "a tree of fixed depth", never "the
  positive start", never "clean long cells at depth T", never a measure; every sentence on it says that the
  histories are not identified with the written digits or that it is not the input of C4.106. The rules of
  round 191 on C4.115 to C4.120 stand. No sentence says that the positive start in continuous measure at depth
  T > 1, the one-step estimate on the wide window, the lower count, the count of heads, the assembly, Theorem
  TZ, (X), (b) or (Q) is in Lean or follows. Of a changed statement at small sizes say "fails" or "is false at",
  with the sizes; do not use the words "refuted" or "disproved" anywhere in a status file (in the record say
  "not decided" of a mutant that was not decided). Conjecture 4 is OPEN; for C4.55 only "on paper, conditional,
  asymptotic, read here only".
- Lean's letters, once in each entry, from the compile report and the reports (`leftEdge`, `rightEdge`, `strip`,
  `seeds`, `InRange`, `Guard`; `Node`, `Live`, `Family`, `Edge`, `Ready`, `Budget`, `originRow`, `sons`,
  `nextNode`, `selected`, `advance`, `tags`, `root`, `roots`; `param`, `minBase`, `level`, `quota`).
- Before-copies in the folder `RECORDER-SCRATCH/before-<the date of the round>/` with the suffix `.r192`; your
  log appended to `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run
  only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
