# Pull request 376 (`contrib/lumen/parent-count/`, claim 375), referee A

**Verdict: PROVED AS STATED** (by reading every line of the six Lean modules as text and following the notes;
Lean not compiled by me), given the imported statements of 374 and of C4.112 to C4.120 exactly as their Lean
sources state them. No error, no gap, no counterexample. One slip outside the mathematics (the last line of
`reproduce.sh`, §6). The compile report `contrib-checks/compile-2027-01-02b/REPORT.md` did not exist when these
verdicts were written (12:05 UTC, 2027-01-02): my reading of the statements is from the source text alone.
Conjecture 4 is open; nothing here decides it.

**Statement that may be recorded.** For q = 3/2 or 2/3, naturals T, b, B, j and a finite D with T ≥ 60000,
(32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10, 1000(1000 + 4j) ≤ b: there are row sets E, F, chosen before any node, with
2T²(#E + #F) ≤ B, off which every `Live` node (374's guard, C4.120's portion, a history of exactly 2j elements)
has at least b/200 C4.120 children, each a `Descendant`; for every `Family` X (live nodes, P and Q each injective)
the set `advance` of all children of the ready nodes is a family at scale bB and depth j + 1 with
#advance ≥ (b/200)·#ready ≥ (b/200)(#X − B/(2T²)); and for natural b ≥ 4.9·10^69 with #D ≤ 3b/10 one orientation
has a family of at least b/200 roots at B = b, j = 1. One step and the first level only; no induction.

Files: `A/FIRST.md` (derivation before the check), `A/checks_a.py` (own exact checks, standard library),
`A/checks_a_out.txt` (its output on the M4: all assertions passed, exit 0).

## The nine questions

### 1. Proved as stated?
Yes, each of the 18 theorems (counted: PCLevel 2, PCRows 1, PCPullback 3, PCPairs 4, PCAdvance 4, PCSeeds 4;
375 lines, as the assignments file says). Step by step:
- `row_bounds` (B ≥ 10): B ≤ 8⌈B/8⌉ and ⌈B/8⌉ + 1 ≤ B by `omega` on (B + 7)/8; true from B ≥ 2 (T1: fails only
  at B = 1 among B ≤ 5000). `row_offset`: B/8 ≤ i, i + 1 ≤ B give o ≤ i < B, so o + (i − o) = i with natural
  subtraction exact and i − o < B − o.
- `exceptions`: p = 1/q (3/2 ↔ 2/3); b ≥ 10⁶ from the history budget (so b ≥ 100000, B ≥ b); `Row q o B b` and
  `Row p o B b` from `row_bounds`; o + (B − o) ≤ B. `branching` (C4.120) is applied ONCE with both rows at o and
  n = N = B − o, giving E ⊆ range n, F ⊆ range N before w, K, H. The returned sets are their images under
  o + ·, whose cardinalities are at most #E, #F. For a live x: `row_offset` turns x.P, x.Q into offsets
  outside E, F; `gap1000` (374, needs B ≥ 100000 and the portion) gives K = 1000 with
  1000(localSlope + 16/B) ≤ 999; #H = 2j gives 1000(1000 + 2#H) = 1000(1000 + 4j) ≤ b. The output
  5/1000·b ≤ #children equals b/200. Sound.
- `pullback`: X ⊆ selected ∪ {P ∈ E} ∪ {Q ∈ F}; the last two have at most #E and #F elements by injectivity
  of P and of Q on X (separately; overlaps only help). Then 2T²(#X − #sel) ≤ 2T²(#E + #F) ≤ B (real
  subtraction). Sound.
- `radix`: bP + r = bQ + s with r, s < b forces P = Q, r = s. Sound (T3; control with r = b collides, 99 of 99).
- `next_live`: guard by `propagate` (374), portion by `Descendant.portion` at labels bP + i, bQ + s_i with the
  span `fast q B b P i`, exactly the fields of `nextNode`; i ∉ H, s_i ∉ H (from `fst_new`, `snd_new`) and
  i ≠ s_i (`distinct`) give #(insert i (insert s_i H)) = 2j + 2. Sound (T6).
- `member`, `in_advance`: unfolding. `fst_inj`: radix on the fast label, then injectivity of P on X.
  `snd_inj`: radix on the slow label (s < b from `Descendant.second`), injectivity of Q on X, then
  `same_slow`. `same_slow`: C4.118's `injective` needs a `Cover` of the cut [beginAt b P w, endAt b P w); the
  cut is a function of (b, P, w) alone, the same for every child of one parent; the cover comes from C4.120's
  `cover` with `Row q P B b` (from the guard), 10000 ≤ bB and `trim` (b ≥ 4). Sound.
- `next_family`, `next_count`: `update` injective on `pairs` (fast label), so #advance = Σ_ready #sons ≥
  #ready·b/200 (the count is of distinct nodes: no child counted twice, none lost). `grow`: 2T²(#X − #sel) ≤ B
  rearranged to #X − B/(2T²) ≤ #sel, times b/200 ≥ 0. Sound (T8).
- `root_live`, `tag_inj`, `start_family`: `start_seeds` (374) gives guard, portion, distinct labels; the
  history {P, Q} has 2 elements; within one orientation P is `squareDigit` (q = 3/2) or `cubeDigit` (q = 2/3)
  and Q the other, both injective on the whole pool by C4.114's `unique_labels`. `start_count`: seeds ⊆ tags(3/2)
  ∪ tags(2/3), #roots = #tags, `count_seeds` (374) #seeds ≥ b/100; if the 3/2 side is below b/200 the 2/3 side
  exceeds b/200. Sound (T7). Lean picks 3/2 whenever it has b/200, not "the larger side"; immaterial.

### 2. Is the object the record's object?
Partly, by construction. A `Node` is an abstract record (labels, a C4.120 portion as span, a set H); the
record's object is a clean long cell of the grid of t², t³. Differences: the span is C4.120's chosen portion of
one complete child unit, not the cell; H is only a set of size 2j (that it holds the digits actually written
by t², t³ is not used and not proved; notes say so); counts, not measure; one orientation throughout (the record
counts both pieces at every level). Convention: q is the exponent of the slow power in fast units (3/2: square
fast, left of 2/3; 2/3: cube fast), as in C4.112 to C4.120. Rows: fast and slow labels in [⌈B/8⌉, B − 1], the
range C4.116 to C4.120 ask (B/8 ≤ A, A + 1 ≤ B).

### 3. Hypotheses as printed; can they hold; does the record meet them?
`exceptions`, `pullback`, `next_family`, `grow`, `same_slow`, `snd_inj`: `power q` and
`Budget T b B j D` = 60000 ≤ T, (32T⁴)⁵ ≤ b, b ≤ B, (#D:ℝ) ≤ 3/10·b, 1000(1000 + 4j) ≤ b (all naturals but the
mask); plus `Family q B j X` where a family is named. `next_count`, `fst_inj` need only `Family`.
`start_family`: (10000:ℝ) ≤ b. `start_count`: `threshold` ≤ b (threshold = (700·((10⁴)²)⁴)² = 4.9·10^69 exactly,
T4; b natural) and #D ≤ 3b/10. Jointly satisfiable: T = 60000, b = B = (32·60000⁴)⁵ ≈ 1.2268·10^103 (104 digits),
any j up to a 100-digit bound (T4). Record: T fixed, b → ∞ ("for sufficiently large integer b", §2), B = b^j,
"any alphabet omitting at most 3b/10 letters" (§2, first paragraph) gives #D ≤ 3b/10; the history budget holds
at every fixed depth. The step has content only from b ≈ 1.2268·10^103; the join only from 4.9·10^69 (so the
two together from the larger).

### 4. Constants re-derived (exact, T4)
b/200 = 5b/1000. K = 1000 needs 2000/2003 + 16/B ≤ 999/1000, i.e. B ≥ 32048000/997 ≈ 32144.4; the proof uses
B ≥ 100000 (room); at B = 100000: 1000(2000/2003 + 16/100000) = 50008012/50075 < 999. History:
1000(K + 2#H) at K = 1000, #H = 2j is 1000(1000 + 4j), identical. Loss: B/(2T²) from C4.120's
2T²(#E + #F) ≤ B, not doubled by the two columns. First level: b/100 split in two gives b/200.

### 5. Rules of the claim (issue 375), one by one
- Both label columns and exact row endpoints, including a nonintegral lower cutoff: met (T1 for every
  B ≤ 5000 and B = 100001, 10⁶ + 3: ⌈B/8⌉ in range, ⌈B/8⌉ − 1 not, B − 1 in, B not; T5 both columns).
- Overlapping exceptional preimages: met (T2: 4000 random injective families, loss ≤ #E + #F always, strictly
  below the two preimage counts in 3225; the notes' 1800 row tests reproduced).
- Extremal child digits: met (T5: parent spans at offsets 0 and 6/25 give children with digit 0 (483) and
  digit b − 1 (481) among 496739 children; all 0 ≤ s < b).
- Same-parent slow-label uniqueness: met (Lean via C4.118's `injective` on the one cut of the parent; T5:
  slow labels strictly increasing within every parent; exact reason: 2d(a) − 1/a = 31/50 − 2/(5a) ≥ 1/50 on
  [2/3, 1]).
- Controls with repeated labels / a digit outside [0, b): met (T2 repeated columns lose 3 > 1 and 2 > 1; T5 a
  parent listed twice gives 62 children with 31 fast labels; T3 r = b collides in 99 radices).
- Stop conditions: no underestimated loss; no collision on actual children; no dependence of E, F on the
  history (Lean: ∃ E F, then ∀ x; they come from `branching` before w, K, H; they may depend on q, T, b, B, D
  and formally on j, which is fixed per level); no population hypothesis the first-level seeds cannot meet
  (`start_family` needs only b ≥ 10000). Not triggered.

### 6. The contributed controls (read, not run)
Reproduced with own code, number by number: 1,800 row tests with 1,075 overlaps; 99 radix controls; fast t²:
55 parents, 2,447 sampled children; fast t³: 224 and 12,586 (T2, T3, T5; same sampling rules, independent integer
implementation with exact square and cube roots). Slip: `reproduce.sh` changes to the Mathlib directory (line
36) and its last line runs `python3 -B check.py` there, not in the topic folder: as written it would not run
the contributed check. Not a mathematical matter. It also offers `lake exe cache get` under GET_CACHE and a
`git fetch` of pull-request heads (as the assignments file said); nothing else beyond building and printing.

### 7. Differences from the recorded text
- "the total number of exceptional parents is o(b^j)" (§2.4, last paragraph) becomes ≤ B/(2T²) with T fixed:
  **explicit constant**, a fixed fraction 1/(2T²) of the scale, not vanishing at fixed T; useful only while
  #X ≫ B/(2T²) (for sparse families the bound is negative: vacuous, T8 in 2064 of 20000 cases). **Narrower.**
- One orientation chosen at the first level and kept (record: both pieces). **Narrower** (factor 1/2 at start).
- The strip at the split is 374's fixed-width trim, not |t − 2/3| ≤ b^(−1/2). Inherited; **narrower**.
- 0.005b children per nonexceptional parent: the record's constant (C4.120). Same.
- The history is a set of size 2j, not the digits of t², t³. **Narrower** (claim 379 is to supply it).
No **error** found.

### 8. What the record may state / must not state
May state the paragraph at the top. Must not state: an induction through depth T, ≫_T b^T clean long cells,
that the histories are the digits of the points, anything in measure, the input of C4.106, or anything below
b ≈ 1.2268·10^103 for the step.

### 9. Anything that should stop the recording
Nothing. (The `reproduce.sh` slip does not concern the statements.)

## Imported statements relied on (taken as given)
- 374 `SGGuard`: `InRange`, `Guard`, `propagate` (Guard q B P Q and a `Descendant` ⇒ Guard at bB for
  bP + i, bQ + s_i), `gap1000` (Guard, 100000 ≤ B, Portion ⇒ 1000(localSlope + 16/B) ≤ 999: discharged with
  B ≥ b ≥ 10⁶). `SGStrip`: `seeds`. `SGCount`: `count_seeds` (threshold ≤ B, #D ≤ 3B/10 ⇒ B/100 ≤ #seeds; B := b).
  `SGStart`: `exponent`, `fastIndex`, `slowIndex`, `spanAt`, `start_seeds` ((10000:ℝ) ≤ b, e ∈ seeds b D).
- C4.120 (`long-portions`): `branching` (hypotheses written out under question 1: D; q·p = 1; `Row q o B b`;
  o + n ≤ B; `Row p o B b`; o + N ≤ B; 60000 ≤ T; (32T⁴)⁵ ≤ b; #D ≤ 3b/10; then K > 0,
  K(localSlope + 16/B) ≤ K − 1, 1000(K + 2#H) ≤ b: all met), `children`, `Descendant`, `Portion`,
  `localSlope`, `trim` (b ≥ 4), `cover` (Portion, `Row q P B b`, 10000 ≤ bB, Trim).
- C4.118 `ChildMatch.injective` (a `Cover` of the cut), `label`, `fast`. C4.116 `SlowChildren.Row` (power q,
  0 < b, b ≤ B, B/8 ≤ A, A + 1 ≤ B). C4.114 `unique_labels` (10000 ≤ b), `clean`, `pool`, `squareDigit`,
  `cubeDigit`, `large`. C4.113 `threshold`. C4.112 `power`.
None found false or empty as stated: `branching`'s hypotheses hold together (they are met here), `start_seeds`
and `count_seeds` are met at b ≥ 4.9·10^69.

## Points for every pull request
1. **Derive first.** `A/FIRST.md`: my derivation of the step matches the Lean statements; my own K threshold is
   B ≥ 32145 where the proof uses B ≥ 100000 (room); the rest agrees.
2. **End statements from the Lean text.** `Budget`: naturals T, b, B, j; `(#D:ℝ) ≤ 3/10*b` weak; all weak.
   `exceptions`: ∃ E F : Finset ℕ, 2T²(#E + #F) ≤ B (reals) ∧ ∀ x, Live q B j x → x.P ∉ E → x.Q ∉ F →
   Ready (b/200 ≤ #sons, every son an `Edge`). `pullback`: 2T²(#X − #selected) ≤ B, real subtraction.
   `grow`: Family at ↑(b·B), depth j + 1, and (#X − B/(2T²))·(b/200) ≤ #advance, real. `next_count`:
   #selected·(b/200) ≤ #advance. `start_count`: ∃ q, power q ∧ Family q b 1 (roots q b D) ∧ b/200 ≤ #roots.
   Row range [(B + 7)/8, B − 1] = [⌈B/8⌉, B − 1], half-open offsets range(B − o), natural subtraction exact
   (o ≤ B). Digits i < b strictly; `sons` = C4.120's `children` (cut [⌈b(lo − P)⌉, ⌊b(hi − P)⌋)). No
   difference from the notes' wording, except: the notes' "choose the larger side" is "3/2 if it has b/200".
   Against the coordinator's reading: every line of the paragraph on 376 agrees with the Lean text; one
   omission: `advance` also replaces the span by `fast q B b P i` (C4.118's portion of the child unit).
3. **Constants and thresholds.** Above (question 4). The step holds for all admissible parameters and has
   content from b = (32·60000⁴)⁵ ≈ 1.2268·10^103; the join from 4.9·10^69; nothing within reach: inner
   statements tested instead (T1 to T8).
4. **Tests** (`A/checks_a.py`): both powers (f = 2 and 3 in T5), row ends, nonintegral B/8, overlapping
   preimages, extremal digits 0 and b − 1, same-parent slow labels, ties decided in integers.
5. **Changes that must fail.** (a) Drop injectivity of P on X: `pullback` fails exactly (T2: three nodes with
   P = 5, E = {5}, loss 3 > 1). (b) Allow the digit i = b: `fst_inj` fails exactly (b·3 + b = b·4 + 0).
   (c) Budget 1000(1000 + 2j) in place of 1000(1000 + 4j): `hh` fails exactly (j = 1, b = 1002000 < 1004000).
   (d) originRow = ⌊B/8⌋: `row_bounds` fails exactly (B = 17: 2 < 17/8). (e) b/150 in `start_count`: fails
   (abstractly: two sides of b/200 each meet b/100 and neither b/150; not instantiated on seeds).
   (f) 4T² in `pullback`: not implied (loss may equal #E + #F = B/(2T²)); not instantiated.
6. **Controls of `check.py`.** All four numbers reproduced (question 6).
7. **Against C4.38 §2.** Formalised: of §2.4, "outside the exceptional parents" and "the total number of
   exceptional parents is o(b^j), even if all of them were clean", as one explicit step j → j + 1 (parents lost
   ≤ B/(2T²) through two injective columns) joined to C4.120's "at least 0.005b clean long children of each
   nonexceptional clean long parent"; and the join of §2.2's first level (374's b/100 seeds) to the step.
   Objects differ: fixed trim of width 1/1000 at the split instead of b^(−1/2) (374); slope at lo (C4.120); one
   orientation; complete child units only; d(a), p(a) as C4.111 to C4.120. Not delivered (notes agree): the
   induction over fixed depth, "≫_T b^T clean long cells at depth T", that H is the digits, "each final cell
   has length at least b^(−T)/6", measure, C4.106's input.
8. **Rules of the claim.** Met, not narrowed (question 5).
9. **What the record may state.** In Lean, given 374 and C4.112 to C4.120: one step of C4.38 §2.4 for an
   abstract family of guarded long portions with injective labels and histories of size 2j: under T ≥ 60000,
   (32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10, 1000(1000 + 4j) ≤ b, the exceptional parents (fixed before the nodes) number
   at most B/(2T²), and the children of the others form a family at bB, depth j + 1, with at least
   (b/200)(#X − B/(2T²)) distinct nodes; and at b ≥ 4.9·10^69 a first-level family of at least b/200 roots in
   one orientation. Limits: no induction, no content below ≈ 1.2268·10^103 for the step, histories not tied
   to the digits, counts not measure, one orientation; nothing about conjecture 4.

## Lean files
Six modules, read in full. Scan of rule 5 (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, plus
`set_option`): no hit. Imports: `SGStart`, then the chain PCLevel → PCRows → PCPullback → PCPairs → PCAdvance
→ PCSeeds; no Mathlib module named. Lean not compiled by me; the compile report did not exist at my verdicts.

## What I could not check
The compile and the printed statements (report absent). The imported statements themselves (taken as given by
the assignment). The curved tests use fixed spans of width 19/25 from the unit ends (geometry and the two-column
argument only), not C4.120's `Classical.choose` portions, and say nothing about the count ≥ b/200, which has
no content below ≈ 1.2268·10^103.

## Rule breaches
None. One M4 run (under ten minutes, nice 19, busy count 0 before the start); nothing of mine left running.
