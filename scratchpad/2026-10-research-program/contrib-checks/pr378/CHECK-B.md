# Pull request 378 (`contrib/lumen/fixed-depth/`, claim 377), referee B

Written 2027-01-02 from 12:08 UTC (`date -u`). Lean not compiled by me. The compile report
`contrib-checks/compile-2027-01-02b/REPORT.md` did not exist when these verdicts were written: my reading of every
statement is from the source text alone. Referee A's files not read. `FIRST.md` (in `B/`) was written before the
proofs and the notes were read; everything in it matched the Lean text afterwards (below, point 1).

## Verdict

**PROVED AS STATED** (given the imported statements of 376 as their Lean sources state them), for all thirteen
theorems of `Lumen.FixedDepth`; `population` is the end statement. No error, no gap. It is a clean induction over
376's `start_count` and `grow`; its content beyond them is the arithmetic of `quota` and `minBase`, which I
recomputed exactly and attacked with nine mutants (seven fail at an exact instance, the rest are room).

**Recordable statement.** For every natural n, every natural b ≥ minBase n = max((700·10^32)², (32T⁴)⁵,
1000(1000 + 4n)) with T = max(60000, 20^(n−1)) (natural subtraction; at n ≥ 1 the (32T⁴)⁵ term always dominates:
b ≥ 1.2268·10^103 at n ≤ 4, 112 digits at n = 5, 242 at n = 10) and every finite D ⊆ ℕ with #D ≤ 3b/10, there is
ONE q ∈ {3/2, 2/3} such that for every 1 ≤ j ≤ n the actual level j (376's `roots` at j = 1, 376's `advance` at
scale b^(j−1) of level j − 1 after) is a `Family q (b^j) j` and has at least b^j/(2·200^j) + b^j/400^j nodes; every
node of a level above one has an actual parent in the level before through an `Edge`, every node of level one is
the `root` of a tag, and properties of roots preserved along every `Edge` hold at all levels. Nothing at n = 0.

## Imported statements relied on (taken as given, from the Lean source of 376 and the recorded entries)

- `PCSeeds.start_count` (376): `threshold ≤ b` (real, b natural), `#D ≤ 3/10·b` ⇒ ∃ q, `power q` ∧
  `Family q b 1 (roots q b D)` ∧ b/200 ≤ #roots. Discharged by `first_bound` (the natural (700·(10000²)⁴)² cast;
  `threshold` of FMRecord (C4.113) is the same real, `(700*((10000:ℝ)^2)^4)^2` = 4.9·10^69: checked exactly).
- `PCAdvance.grow` (376): `power q`, `Budget T b B j D`, `Family q B j X` ⇒ `Family q (b*B) (j+1) (advance q B b D X)`
  ∧ (#X − B/(2T²))·(b/200) ≤ #advance. Used with T = param n, B = b^j, X = level j, 1 ≤ j < n. The five fields
  of `Budget` (PCRows) are discharged by `step_budget`: 60000 ≤ T (`le_max_left`); (32T⁴)⁵ ≤ b (minBase); b ≤ b^j
  (j ≥ 1, b ≥ 1); #D ≤ 3b/10 (hypothesis); 1000(1000 + 4j) ≤ b (omega from j < n and 1000(1000 + 4n) ≤ b). All
  met at every transition; none is a hypothesis N cannot meet.
- `PCAdvance.in_advance` (for `previous`), `PCSeeds.roots`, `tags`, `root`, `PCLevel.Family`, `Edge`, `nextNode`,
  `PCPairs.advance`; `FCClean.large` (C4.114: threshold ≤ b ⇒ 10000 ≤ b), `CUPowers.power`.
- Nothing of 374 is used directly (only through 376's statements). No statement of 376 used here looked false or
  empty on my reading; `start_count`'s hypotheses are met by the first-level seeds (it is its own theorem).

## Q1. Proved as stated?

Yes, each of the thirteen, on every case computed (`B/recur.py`, `B/recur.out`; `B/toytree.py`, `B/toytree.out`),
all decisions in exact integers or Fractions (no floating point except the digit counts of minBase at n ≥ 100,
where the fractional part of log10 is ≥ 0.1 away from an integer and float error is below 10^(−9)):
- `initial`: quota b 1 = b/200, exact for six b. `balance`: (quota b j − b^j/(2·400^j))·(b/200) = quota b (j+1),
  exact for j ≤ 120 (density form) and j < 30 at six b. `enough`: 400^j ≤ param(n)² for j < n (20^j ≤ 20^(n−1) ≤ T).
- `accounting`: for j < n and m ≥ quota b j, quota b (j+1) ≤ (m − b^j/(2·param(n)²))·(b/200). Tested at the
  worst real case m = quota(j) for n = 1..40, b ∈ {minBase n, +1, +7, +199}: 3120 transitions pass; 144 of them
  are tight (T² = 400^j, j = n − 1, n ≥ 5) and give EQUALITY (shown explicitly at n = 7, j = 6).
- `step_budget`: all five fields checked as integers at those 3120 transitions with #D = ⌊3b/10⌋.
- `population`: the induction `Nat.le_induction` from j = 1 with the rewrite b^(k+1) = b·b^k (`pow_succ'`) matching
  `grow`'s scale b*B, and `level_step`. Checked in a toy model of the recursion (below, point 4).
- `level_one`, `level_step` (definitional), `original`, `previous` (one line each from `mem_image`, `in_advance`),
  `all_nodes` (two-step induction on j; the case j = 0 is empty): read line by line; correct.
Lean-level details that only the compile decides: `Nat.twoStepInduction` with case names `zero`/`one`/`more`, and
`div_le_div_of_nonneg_left` (argument order 0 ≤ a, 0 < c, c ≤ b); the latter is used the same way in recorded
modules (`first-clean/FCSpan.lean` line 50).

## Q2. Is the object the record's object?

Partly. The count is of `Node`s (natural labels P, Q, a `Span`, a finite history H) in one `Family`: each node is
`Live` (374's `Guard` at scale b^j, C4.120's `Portion`, #H = 2j), P and Q injective on the level. The record's
object is "clean long cells at depth T": intervals in t with the first T digits of t², t³ jointly distinct in the
alphabet. Here: (a) the history H is NOT stated to be the digits written by t², t³ at points of the span (left to
claim 379 by the notes); (b) H ∩ D = ∅ is not part of `Family` (it is in each `Edge`, fields `fst_new`,
`snd_new`, and in `start_seeds` for roots, so `all_nodes` would give it, but `population` does not state it);
(c) #H = 2j gives 2j distinct elements only if H is the set of used digits, again not stated; (d) counts, no
measure. Distinctness: yes. Distinct P with `Portion.left/right` (P ≤ lo, hi ≤ P + 1 at scale b^j) puts the
spans in distinct fast units, so the nodes are distinct cells with disjoint interiors in the fast coordinate.
The orientation: one power q for all levels (one side of the split, the larger at level one).

## Q3. Hypotheses of the end statement, as Lean states them

`population (hb : minBase n ≤ b) (hd : (#D:ℝ) ≤ 3/10*b)`, with n b : ℕ, D : Finset ℕ; conclusion
∃ q : ℝ, power q ∧ ∀ j : ℕ, 1 ≤ j → j ≤ n → Family q (b^j) j (level q b D j) ∧ quota b j ≤ #(level q b D j).
Both hypotheses hold together for every n (take b = minBase n, D = ∅). The record's "for sufficiently large b at
fixed T" is met by b ≥ minBase n; the record's alphabet "omitting at most 3b/10 letters" is #D ≤ 3b/10 with D
any finite set of naturals (elements ≥ b allowed; they only cost budget). `accounting (hj : j < n)
(hm : quota b j ≤ m)`: T is param n, not a free T with T² ≥ 400^j (the assignments' reading states it with a
general T: narrower in Lean, same use). `step_budget (hb) (hd) (hj : 1 ≤ j) (hn : j < n)`.

## Q4. Constants tested by mutants (see point 5)

Seven fail exactly, three are room. Neither the 4.9·10^69 term nor the 1000(1000 + 4n) term of minBase can ever
bind: dropping either changes minBase for no n < 200 (and for no n at all: (32·60000⁴)⁵ > 10^103).

## Q5. Rules of the claim (issue 377), one by one

- Recurrence exactly on the tight boundary: met (equality at T² = 400^j, 144 cases; `balance` is an identity).
- Adverse rounding, including depth one: met. Own integer chain (⌈b/200⌉ roots, ⌊b^j/(2T²)⌋ lost parents,
  ⌈b/200⌉ children each) stays ≥ quota at all 3120 transitions; at depth one quota = b/200 exactly = start_count.
- Small-T control: met. With T = 60000 fixed, the charge b^j/(2T²) exceeds quota(j) from j = 5 (1.389·10^(−10)
  against 1.660·10^(−12) per b^5): grow's bound is then ≤ 0. In the toy model with T = 2 the adversary's budget
  empties level 2. Concerns the recurrence only, not an actual exceptional set.
- Stop on an inconsistent starting threshold: not triggered (minBase ≥ threshold exactly; real and natural agree).
- History bound failure at any transition: none (1000(1000 + 4(n − 1)) ≤ 1.16·10^6 against b ≥ 10^103).
- Dependence of the root orientation on the running level: none; q is obtained once from `start_count` (depends
  on b and D only) before `∀ j`; `level` takes q, b, D and no T.
- Insufficient lower count: none. Unrecoverable predecessor: none (`previous`, `original`).

## Q6. The contributed controls (`check.py`, read, not run)

Reproduced by counting with my own code: 96 runs (n = 1..32, three bases), 3·Σ(n − 1) = 1488 transitions,
84 ties T² = 400^j (n = 5..32, the last transition, three bases each), 28 "fixed-parameter" controls
(1/(2·60000²) ≥ density(n) for n = 5..32). My own run is wider (n ≤ 40, four bases incl. b ≡ 7 mod 8 shifts,
the real worst case and an integer worst case, Budget fields as integers). The contributed integer chain uses
⌈b/200⌉ roots; the Lean statement is over reals, where the worst case is m = quota(j) exactly (tested).

## Q7. Differences from the recorded text

- "≫_T b^T": explicit constant 1/(2·200^n) + 1/400^n per b^n (explicit constant); the rate per step is the
  record's 0.005b (b/200), half of the first term kept.
- "o(b^j) exceptional parents": an explicit charge b^j/(2T²) with T = max(60000, 20^(n−1)) (explicit constant).
- "for sufficiently large b at fixed T": b ≥ minBase n, above 10^103 at every depth (explicit constant; enormous).
- One orientation (one side of 2/3) instead of both pieces (narrower; the record needs only ≫_T).
- Counts of nodes, not clean long cells of t with digit words and length ≥ b^(−T)/6, not measure (narrower).

## Q8. What the record may state, and what it must not

May state: the induction of C4.38 §2.4 through a fixed depth n, in Lean, for the abstract families of 376:
under b ≥ minBase n and #D ≤ 3b/10, one orientation, at every depth 1 ≤ j ≤ n, a family at scale b^j with at
least b^j/(2·200^j) + b^j/400^j nodes with injective fast and slow labels, each level built from actual C4.120
descendants of the last. Must not state: that these are clean long cells of t (histories = written digits, clean
words, avoidance of D in the statement), any measure, the hypothesis of C4.106's `continuous_input`, anything
below minBase n, or anything about conjecture 4 (open).

## Q9. Anything that should stop the recording

Nothing in 378 itself. It stands or falls with 376 (`start_count`, `grow`), checked by other referees now.

## Point 1. Derive first

`FIRST.md` derived, from 376's statements and C4.38 §2.4 alone: T fixed by n, one q from `start_count`, the five
Budget fields at B = b^j, scale b·b^j = b^(j+1), and the identity (quota(j) − b^j/(2·400^j))·b/200 = quota(j+1)
with equality at T² = 400^j. The Lean text does exactly this. My derivation and the notes agree; no difference.

## Point 2. Every end statement in ordinary mathematics from the Lean text

- `param n` = max(60000, 20^(n−1)), natural subtraction (param 0 = param 1 = 60000). `minBase n` as above, a
  natural. `quota b j` = b^j/(2·200^j) + b^j/400^j in ℝ. `level q b D`: 0 ↦ ∅; 1 ↦ roots q b D;
  j + 2 ↦ advance q (b^(j+1)) b D (level (j+1)), i.e. level j+1 is the advance at scale b^j for j ≥ 1.
- `first_bound`: minBase n ≤ b ⇒ threshold ≤ b (real). `at_least`: ⇒ 10000 ≤ b. `enough`: j < n ⇒ 400^j ≤ T².
  `step_budget`: as above. `initial`, `balance`, `accounting`: as above (weak signs throughout; b/200 ≥ 0 used).
- `population`: as in Q3; weak ≤ in the count; j ranges over the closed [1, n]; b natural, #D real-compared.
- `original`: x ∈ level 1 ⇒ ∃ e ∈ tags q b D, root b e = x. `previous`: 1 ≤ j, x ∈ level (j+1) ⇒ ∃ y ∈ level j,
  ∃ i, Edge q (b^j) b D y i ∧ nextNode q (b^j) b y i = x. `all_nodes`: for R : ℕ → Node → Prop, if R 1 holds at
  every root of a tag and R k y ⇒ R (k+1) (nextNode …) along every Edge from y ∈ level k (k ≥ 1), then R j x for
  every x ∈ level j (any j; vacuous at 0). No hypothesis b ≥ minBase for these three.
- Notes' wording vs Lean: the notes say "for a positive integer n"; Lean allows n = 0 (vacuous). Otherwise the
  notes' T, b₀, Q_j and the displayed chain are the Lean ones. The assignments file's readings of `param`,
  `minBase`, `level`, `quota`, `population`, `previous`, `original`, `all_nodes` are correct; its reading of the
  recurrence with a general T (T² ≥ 400^j) is wider than `accounting`, which fixes T = param n and j < n.

## Point 3. Constants and thresholds

threshold = (700·10^32)² = 4.9·10^69 exactly (natural and real agree). minBase: n = 1..4: 104 digits,
1.22680·10^103 (= (32·60000⁴)⁵ = 2^25·6^20·10^80); n = 5: 112 digits; n = 6: 138; n = 10: 242; n = 20: 502;
n = 100: 2584; n = 1000: 26,003; in general (n ≥ 5) ⌊25·log10 2 + 20(n − 1)·log10 20⌋ + 1 digits, about 26.02
per level. At the depth ⌈100/γ⌉ that C4.106 needs (above 80,000): n = 80,001 gives 2,081,656 digits;
n = 100,001 gives 2,602,068. The statement has no content at any reachable b, at any depth. Where it has
content it says more than the trivial bound (0) at every j ≤ n; at n = 1 it is weaker than C4.114 (0.015b at
4.9·10^69, both orientations) and than 376's `start_count` (b/200 from 4.9·10^69), and says nothing of measure,
which C4.115 has at depth one from 4.9·10^69.

## Point 4. Tests with own code

Both powers enter only through `start_count` (an existential q) and the Budget, which does not name q; the
arithmetic does not depend on q. Ranges: j = 1 (base) and j = n − 1 (last transition, where T² = 400^j is tight
for n ≥ 5); n = 1 (no transition), n = 2..40; b at minBase n and three shifts (minBase n is divisible
by 2^25, so the shifts have 8 ∤ b; irrelevant to this arithmetic). Toy model (`toytree.py`; not the geometry): b = 4000, n = 4, T = 20³, D = {0, …, 1199};
⌈b/200⌉ roots with distinct labels, the adversary spends ⌊b^j/(2T²)⌋ parents (the smallest, or random ones), each
ready parent gets 20 children with digits < b outside D ∪ H, distinct, slow digits distinct per parent. Six runs:
both labels injective at every level, #H = 2j, counts 20, 400, 8000, 150000 against quota 20, 300, 5000, 90000,
and every node's (P div b, Q div b) is a node of the level before (the content of `previous`).

## Point 5. Changes that must fail (own choice; `recur.out`, section E)

1. T = max(60000, 20^(n−2)): FAILS at n = 6, j = 5 (the recurrence at m = quota(5) falls below quota(6)).
2. quota with first coefficient 1 instead of 1/2: FAILS at the base (b/200 + b/400 > b/200 = start_count).
3. Loss charged as B/T² instead of B/(2T²): FAILS at n = 5, j = 4 (T² = 400^4).
4. One level more with the same T (j ≤ n + 1): FAILS at n = 4, 5, 9; room at n = 1, 2, 3 (T = 60000 > 20^(n−1)).
5. Strict count quota < #level: the chain gives EQUALITY at n = 7, j = 6 (fails exactly in the recurrence; for
   actual levels not decided).
6. Second term 1/399^j: FAILS at the base; room in the recurrence at j = 1..4 (equality at a tight j = 1).
7. First rate 1/(2·199^j): FAILS at the base.
8. Radix: a fast digit equal to b: FAILS (b·2000 + b = b·2001 + 0: two parents, one fast label, parent lost).
9. Dropping 1000(1000 + 4n) or 4.9·10^69 from minBase: room (never binding); reported as room, not a pass.

## Point 6. Controls of `check.py`

See Q6: 96, 1488, 84, 28, each recomputed; the "all pass" assertions reproduced by my own wider run.

## Point 7. Against C4.38 §2, sentence by sentence

Formalised: §2.4's last paragraph, "Starting from §2.2 we obtain ≫_T b^T clean long cells at depth T, since at
each of the fixed number of steps the total number of exceptional parents is o(b^j), even if all of them were
clean" — as a count of abstract live nodes, the exceptional parents charged in full ("even if all of them were
clean": `grow` subtracts B/(2T²) from #X regardless). The step "0.005b clean long children of each
nonexceptional clean long parent" enters as 376's `Ready` (from C4.120). Objects that differ: the split strip
|t − 2/3| ≤ b^(−1/2) is replaced (by 374) by a fixed trim of width 1/1000 on the labels, carried by `Guard`;
one side of the split only; the rate p(a) and the thresholds d(a) are inside C4.120's `Portion` and `branching`
(not touched here); the alphabet is a finite D ⊆ ℕ. Not delivered: "Each final cell has length at least
b^(−T)/6" (not stated; `Portion.wide` gives a fast length ≥ depth at scale b^j, in scaled units, not stated by
`population`), "This proves the uniform positive start" (no measure, no t, no identification of H with the
digits, no D-avoidance in the statement), the hypothesis of C4.106's `continuous_input`.

## Point 8. Rules of the claim

All met (Q5); no rule triggers a stop or a narrowing.

## Point 9. What the record may state, and its limits

(1) In Lean, given 376 as stated: the fixed-depth induction of C4.38 §2.4 for the families of 376. (2) For
b ≥ minBase n (above 1.2268·10^103; about 26 more digits per level from n = 5; 2,081,656 digits at n = 80,001)
and #D ≤ 3b/10, one orientation q, every 1 ≤ j ≤ n: level j is a family at scale b^j, depth j, with at least
b^j/(2·200^j) + b^j/400^j nodes, distinct fast and slow labels, so distinct cells. (3) Each level is built from
actual C4.120 descendants of the last; `previous`, `original`, `all_nodes`. (4) Limits: counts of abstract
nodes; histories not identified with written digits; D-avoidance and cleanliness of the words not stated; no
measure; not C4.106's input; nothing below minBase n; at n = 1 weaker than C4.114. Conjecture 4 stays open.

## Lean files

`FDScale` (41 lines: `param`, `minBase`, 4 theorems), `FDTree` (46: `level`, 5), `FDQuota` (49: `quota`, 4):
13 theorems by my count, 4 definitions, as the assignments file says. Scan of rule 5 over the three files (and
over the ten of 374 and 376): no hit (`by decide` once, on a small natural inequality; not `native_decide`).
No NOTES ends with a Lean block. `reproduce.sh` offers `lake exe cache get` under GET_CACHE and fetches
pull-request heads with `git fetch` when files are missing; nothing else beyond building and `check.py`.

## Rule breaches of my own

One small Python edit of my own file on the shared reading machine (about a second, file handling only) was run as `python3 -` without
`timeout 20`, `-I` and a prior load reading. Nothing else; all computation ran on the M4 at nice 19, one process.
