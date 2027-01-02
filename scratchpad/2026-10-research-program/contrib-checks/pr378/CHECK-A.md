# Pull request 378 (`contrib/lumen/fixed-depth/`, claim 377): referee A

Written 2027-01-02 from 12:01 UTC (`date -u`). Lean not compiled by me; my reading of the statements is from the
source text alone (the compile report `contrib-checks/compile-2027-01-02b/REPORT.md` did not exist at 12:05 UTC,
when my verdicts were written). Files: `A/FIRST.md` (written before the three modules' proofs were read),
`A/recur.py` (my exact checks, standard library), `A/recur.out` (its output, run on the M4 at nice 19, under a
second). Referee B's files not read.

## Verdict

**PROVED AS STATED**, given the statements of pull request 376 (`start_count`, `grow`, `in_advance` and its
definitions) and C4.113/C4.114 (`threshold`, `large`) as their Lean sources state them. All thirteen theorems
(`first_bound`, `at_least`, `enough`, `step_budget`; `level_one`, `level_step`, `original`, `previous`,
`all_nodes`; `initial`, `balance`, `accounting`, `population`) follow line by line from those statements; no
error, no gap. I found no difference between the notes, the Lean text and the assignments file that changes a
statement; the small ones are listed in Q7.

**Recordable statement.** For every natural n put T = max(60000, 20^(n−1)) and
b₀ = max(4.9·10^69, (32T⁴)⁵, 1000(1000 + 4n)) (a natural number; (32T⁴)⁵ decides for every n). For every natural
b ≥ b₀ and every finite D ⊆ ℕ with #D ≤ 3b/10 there is ONE q ∈ {3/2, 2/3} such that for every 1 ≤ j ≤ n the
level X_j (X₁ = 376's `roots q b D`, X_(j+1) = 376's `advance q (b^j) b D X_j`; defined without T or n) is a
`Family q (b^j) j` of 376 and #X_j ≥ b^j/(2·200^j) + b^j/400^j. Every node of X_(j+1) is `nextNode` of a node of
X_j along an `Edge` (C4.120's `Descendant`), every node of X₁ is a `root` of a seed; `all_nodes` is induction over
that tree. Given 374 and 376; no content below b of about 1.2268·10^103 (n ≤ 4), 4.06·10^111 (n = 5), 5.14·10^241
(n = 10), 2,081,656 digits (n = 80,001).

## Scan of the Lean text (brief, rule 5)

`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`: no hit. One `by decide` (FDScale line 25, a
small natural inequality for `Nat.pow_le_pow_right`, kernel-checked): harmless. `check.py` computes fractions only;
`reproduce.sh` fetches pinned commits of the project's own repository, runs `lake exe cache get` if asked, compiles
and prints; nothing out of place.

## The end statements in ordinary mathematics (point 2)

- `param n : ℕ := max 60000 (20^(n−1))`: natural subtraction, so param 0 = 60000 (20⁰ = 1).
- `minBase n : ℕ := max ((700·(10000²)⁴)²) (max ((32·param(n)⁴)⁵) (1000·(1000+4n)))`; (700·10^32)² = 49·10^68
  exactly, equal to C4.113's real `threshold` = (700·((10000:ℝ)²)⁴)²; `first_bound`: minBase n ≤ b (naturals)
  ⇒ threshold ≤ (b:ℝ), by the cast. This is how the real threshold enters: consistently.
- `at_least`: minBase n ≤ b ⇒ 10000 ≤ b (via C4.114's `large`, real, then cast).
- `enough`: j < n ⇒ (400:ℝ)^j ≤ (param n:ℝ)² (20^j ≤ 20^(n−1) ≤ param n).
- `step_budget`: minBase n ≤ b, (#D:ℝ) ≤ 3/10·b, 1 ≤ j, j < n ⇒ `Budget (param n) b (b^j) j D`, i.e. 60000 ≤ T,
  (32T⁴)⁵ ≤ b, b ≤ b^j, #D ≤ 3b/10, 1000(1000 + 4j) ≤ b (376's `PCRows`, five fields, all discharged).
- `level q b D : ℕ → Finset Node`: 0 ↦ ∅, 1 ↦ roots q b D, j+2 ↦ advance q (b^(j+1)) b D (level (j+1)).
  `level_step`: 1 ≤ j ⇒ level (j+1) = advance q (b^j) b D (level j). No T, no n.
- `original`: x ∈ level 1 ⇒ ∃ e ∈ tags q b D, root b e = x. `previous`: 1 ≤ j, x ∈ level (j+1) ⇒ ∃ y ∈ level j,
  ∃ i, Edge q (b^j) b D y i ∧ nextNode q (b^j) b y i = x.
- `all_nodes`: for R : ℕ → Node → Prop, if R 1 (root b e) for every e ∈ tags q b D, and for every k ≥ 1, y ∈ level
  k with R k y and every i with Edge q (b^k) b D y i, R (k+1) (nextNode q (b^k) b y i), then R j x for every
  x ∈ level j (any j; j = 0 vacuous since level 0 = ∅). It asks preservation only along actual edges from nodes of
  the level: a slightly stronger form than the notes' "preserved by every C4.120 descendant".
- `quota b j : ℝ := (b:ℝ)^j/(2·200^j) + (b:ℝ)^j/400^j` (all in ℝ, no natural division). `initial`: quota b 1 = b/200.
  `balance` (any b, j, including j = 0): (quota b j − b^j/(2·400^j))·(b/200) = quota b (j+1).
- `accounting`: j < n, quota b j ≤ m (real m) ⇒ quota b (j+1) ≤ (m − ((b^j:ℕ):ℝ)/(2·(param n)²))·(b/200).
- `population`: minBase n ≤ b, (#D:ℝ) ≤ 3/10·b ⇒ ∃ q, power q ∧ ∀ j, 1 ≤ j → j ≤ n →
  Family q (b^j) j (level q b D j) ∧ quota b j ≤ (#(level q b D j):ℝ). The ∃ q stands before ∀ j: q is the
  orientation returned by `start_count` (depends on b and D only). n = 0 is allowed and the statement is empty
  there; the notes say "positive integer n". `Family` asks `Live` of each node (376's `Guard`, C4.120's `Portion`
  at scale b^j, #H = 2j) and injectivity of P and of Q on the level.

## Imported statements relied on (chain section), hypotheses discharged

- 376 `PCSeeds.start_count` (threshold ≤ b, #D ≤ 3/10·b; both given, the first by `first_bound`): ∃ q, power q ∧
  Family q b 1 (roots q b D) ∧ b/200 ≤ #(roots q b D).
- 376 `PCAdvance.grow` (power q: from `start_count`; Budget (param n) b (b^k) k D: `step_budget` with 1 ≤ k < n;
  Family q (b^k) k (level k): the induction hypothesis): Family q (b·b^k) (k+1) (advance …) and
  (#X − (b^k:ℝ)/(2T²))·(b/200) ≤ #advance. The scale b·b^k is turned into b^(k+1) by `pow_succ'` (the Family
  predicate is not transported, the goal is rewritten): correct.
- 376 `PCAdvance.in_advance` (no hypothesis). Definitions of 376: `Node`, `Live`, `Family`, `Edge`, `nextNode`,
  `Budget`, `advance` (`PCPairs`), `tags`, `root`, `roots`. C4.113 `threshold`, C4.114 `large`, C4.112 `power`.
- Nothing of 374 is used directly (only through 376). Without 376, only `first_bound`, `at_least`, `enough`,
  `initial`, `balance`, `accounting` stand. I found no imported statement false or empty as stated: `grow`'s lower
  bound becomes ≤ 0 for a sparse family, which 378 never meets (Q_j − b^j/(2·400^j) > 0).

## Q1. Proved as stated?

Yes, all thirteen (reading of the Lean text, the notes' proof followed; Lean not compiled by me). The induction in
`population` is `Nat.le_induction` from j = 1 with the motive carrying j ≤ n; the step uses k < n for both
`step_budget` and `accounting`; the cast ((b^k:ℕ):ℝ) in `accounting` is syntactically the B/(2T²) of `grow`.
`all_nodes` uses `Nat.twoStepInduction` generalising x; its case names (`zero`, `one`, `more`) are for the compile
agent to confirm.

## Q2. The record's object?

The record (C4.38 §2.4, last paragraph) speaks of clean long cells of continuous t at depth T, with length at least
b^(−T)/6. Here the objects are 376's `Node`s (two labels, a span at scale b^j, a finite history H), counted by
their number. Not the same object: that the history is the set of digits written by t² and t³ at the points of the
span, that the nodes are clean words of length 2j, and any length or measure are NOT stated (the notes leave them
to claim 379). What `all_nodes` would give with 376/374 and C4.120 (each `Edge` has digits i, s < b, distinct,
outside D ∪ H; roots have distinct labels outside D) is digit distinctness of the labels' digits, still not their
identity with the digits of t², t³. Naming: the record's T is the depth, here n; the contribution's T is C4.117's
exceptional-set parameter. Distinctness: #X_j counts distinct nodes with injective fast labels P, and C4.120's
`Portion` puts each span inside [P, P + 1] at scale b^j, so the spans of one level have disjoint interiors: a later
sum over disjoint intervals is possible, but 378 states none.

## Q3. Hypotheses; can they hold; does the record meet them

`population`: n b : ℕ, D : Finset ℕ, minBase n ≤ b, (#D:ℝ) ≤ 3/10·(b:ℝ). They hold together (D = ∅, b = minBase n).
The record's §2 opening sentence ("for every fixed positive integer T … for sufficiently large integer b, any
alphabet omitting at most 3b/10 letters") meets them with an explicit b₀. D may contain numbers ≥ b (wider).

## Q4. Constants re-derived (exact, `A/recur.out`)

- Q₁ = b/400 + b/400 = b/200 = 376's start; `balance` exact for j = 0…300: (d_j − 1/(2·400^j))/200 = d_(j+1) with
  d_j = 1/(2·200^j) + 1/400^j, since 2·400^j·200 = 400^(j+1).
- T² ≥ 400^j at every transition j ≤ n − 1 (T² ≥ 20^(2(n−1)) = 400^(n−1)); equality exactly at j = n − 1 for
  n ≥ 5 (196 ties for n ≤ 200; none for n ≤ 4, where T = 60000). The coefficient 1 of b^j/400^j is forced: a start
  b/200 needs (a + c)/400 ≤ 1/200 and the tight recurrence needs c ≥ 1 (mutants below).
- minBase: (32T⁴)⁵ decides for every n in 0…200 (the threshold 4.9·10^69 and 1000(1000 + 4n) never do; for large n
  the history term is smaller still). minBase(1…4) = 1.22680·10^103; (5) = 4.05648·10^111; (6) = 4.25352·10^137;
  (10) = 5.14220·10^241; (20) = 8.26319·10^501; (32) = 1.45998·10^814; (80,001): 2,081,656 digits; (100,001):
  2,602,068 digits (integer comparisons with powers of ten).

## Q5. The rules of the claim (issue 377), one by one

- "Check the recurrence exactly on the tight boundary": done (T² = 400^j at j = n − 1, exact equality of `balance`).
- "and on adverse rounding, including depth one": 600 runs, n = 1…40, b ∈ {b₀, b₀ + 1, b₀ + 199, the next multiple
  of 200, that + 199}, three modes (Lean's real bound; fewest kept parents and ⌈b/200⌉ children each; the ceiling
  of the total): every level ≥ quota. Unrounded equality only at j = 1 (200 runs): a tie at j = n − 1 meets a
  population already strictly above quota.
- "include a small-T control where an exceptional budget can swallow the lower count": with T = 60000 fixed the
  charge density 1/(7.2·10^9) reaches the quota density at j = 5, and the density recurrence from 1/200 is ≤ 0 at
  level 6 (`grow`'s bound is then empty). Met.
- Stop conditions: inconsistent starting threshold: none (`first_bound`, exact 49·10^68); history bound failure at
  a transition: none (1000(1000 + 4j) ≤ 1000(1000 + 4n) ≤ b for j < n); orientation depending on the level: none
  (∃ q ∀ j); insufficient lower count: none; a level whose predecessor cannot be recovered: none (`previous`,
  `original`). No rule triggers.

## Q6. The controls of `check.py` (read, not run), reproduced by my code

96 runs (n = 1…32 at b₀, b₀ + 1, b₀ + 199), 1,488 transitions (3·Σ(n − 1) = 3·496), 84 ties T² = 400^j
(n = 5…32, three b each), 28 depths where the fixed T = 60000 charge density ≥ the quota density (n = 5…32): all
four numbers reproduced. `check.py` multiplies kept parents by ⌈b/200⌉ (my mode "parent"); I also ran the real
bound and the ceiling of the total.

## Q7. Differences from the recorded text and between the readings

- Record "o(b^j) exceptional parents" → explicit charge b^j/(2T²) ≤ b^j/(2·400^j) with T = max(60000, 20^(n−1)):
  explicit constant (the exceptional parameter grows with the depth, so T depends on n, not on j).
- Record "≫_T b^T clean long cells at depth T" → #X_n ≥ b^n/(2·200^n) + b^n/400^n nodes: explicit constant,
  narrower object (nodes, not clean cells; no length b^(−T)/6; no measure).
- Record "for sufficiently large b" → b ≥ minBase n: explicit; at n = 1 the statement is 376's `start_count` under a
  higher threshold (1.2268·10^103 against 4.9·10^69) and says less than C4.114 (0.015b clean cells) and C4.115
  (measure 3/800) there.
- Notes vs Lean: "positive integer n" (Lean: any n, empty at 0); "preserved by every C4.120 descendant" (Lean asks
  less: along edges of level nodes only). Neither changes a statement.
- Assignments file vs Lean: all readings correct (param, minBase as a natural, level, quota, population with ∃ q
  ∀ j, previous/original/all_nodes, 13 theorems, 136 lines). One nuance: `accounting` is stated with T = param n
  and hypothesis j < n, not for a general T with T² ≥ 400^j (the latter is its content via `enough`).

## Q8. What the record may state / must not state

May: the recordable statement above, given 374 and 376, as counts of 376's nodes. Must not: that these are clean
long cells of t, that the histories are the digits of t², t³, any measure or length bound, the hypothesis of
C4.106's `continuous_input`, anything below minBase n, anything about conjecture 4 (open).

## Q9. Anything that should stop the recording

Nothing in 378. It cannot be recorded before 374 and 376 are (it uses 376's `start_count`, `grow` and through them
374), and before a clean compile with `#print axioms` (not done by me).

## Point 1. Derive first

`A/FIRST.md` derived Q₁ = b/200, the budget at every transition, the exact recurrence with T² ≥ 400^j, the tie at
j = n − 1, and minBase ≈ 10^103.1 / 10^111.6 / 10^241.7 for n ≤ 4 / 5 / 10 before the proofs were read: all agree
with the Lean text. No difference.

## Point 3. Constants and thresholds

See Q4. Every statement holds from b ≥ minBase n; content (a positive count) from there on, since quota > 0. Below
minBase n nothing is said. `balance`, `initial`, `enough`, `accounting` hold for every b (generic).

## Point 4. Tests

Both orientations enter only through `start_count`'s choice; 378's arithmetic is the same for q = 3/2 and 2/3
(tested once, orientation-free). Ends: j = 1 and j = n; n = 1 (no transition), n = 4/5 (switch of T), ties; b at
b₀, b₀ + 1, b₀ + 199 and at both sides of a multiple of 200 (the ceiling of b/200 jumps).

## Point 5. Changes that must fail

- M1: T = 60000 for every n: `accounting` fails exactly at n = 6, j = 5 (rational instance; also at n = 5, j = 4).
- M2: T = max(60000, 20^(n−2)): `accounting` fails at j = n − 1 for every n = 5…40 (36 instances).
- M3: quota's first coefficient ×101/100, or the second ×101/100: the start b/200 ≥ quota b 1 fails (the proof
  fails; whether an actual D gives #roots < quota b 1 is not decided).
- M4: second coefficient ×99/100: the start holds but the tight recurrence fails (c ≥ 1 needed); the statement
  itself is weaker and still holds: room for the statement, failure of the proof's invariant.
- M5: history term 4(n − 1) for 4n: holds with room (only j < n is used). M6: drop the threshold term: holds with
  room ((32T⁴)⁵ always larger). M7: strict < in the quota: not decided (376 gives only ≤ at j = 1).

## Point 6. Controls of `check.py`

See Q6: reproduced number by number.

## Point 7. Against C4.38 §2, sentence by sentence

Formalised: §2.4's last paragraph, "Starting from §2.2 we obtain ≫_T b^T … long cells at depth T, since at each of
the fixed number of steps the total number of exceptional parents is o(b^j), even if all of them were clean" — as
the iteration of 376's one-level step from 376's roots, with the charge subtracted in full from the current level
("even if all of them were clean": yes, `grow` subtracts b^j/(2T²) from #X_j whatever the overlap). The rate is
the record's 0.005b = b/200. Not delivered: "clean" (digits of t², t³), "each final cell has length at least
b^(−T)/6", "this proves the uniform positive start" (the probability bound), the omitted strip |t − 2/3| ≤ b^(−1/2)
(replaced upstream by 374's fixed trim; not 378's), and the input of C4.106.

## Point 8. Rules of the claim

All met; none narrowed (Q5).

## Point 9. What the record may state, and its limits (ten lines)

Given 374 and 376 (not yet recorded) and a clean compile: for every n, with T = max(60000, 20^(n−1)) and natural
b ≥ max(4.9·10^69, (32T⁴)⁵, 1000(1000 + 4n)) and #D ≤ 3b/10, one orientation q carries an actual tree of 376's
nodes, level j a `Family` at scale b^j and depth j with at least b^j/(2·200^j) + b^j/400^j nodes for all
1 ≤ j ≤ n, every node with an actual predecessor along a C4.120 `Descendant` edge (or a seed at level one), and an
induction principle over that tree. Limits: counts of nodes with distinct fast labels, not clean cells of t; no
identification of histories with digits of t², t³; no length or measure; not the input of C4.106's
`continuous_input`; no content below about 1.2268·10^103 (n ≤ 4), 2.08·10^6 digits at depth 80,001; nothing about
conjecture 4, which is open.

## What I could not check

The compile and `#print axioms` (not mine; report absent at 12:05 UTC); the statements of 374 and 376 themselves
(taken as given). Rule breaches: none. Nothing of mine left running on the M4 (single foreground run, ended).
