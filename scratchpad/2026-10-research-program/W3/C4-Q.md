# C4Q: conjecture 4, statement (Q) (all-pass rectangles), data first

Brief: `W3/BRIEF-C4Q.md`. Working files: `W3/c4q/`. Labels: [P] proved here, [C] computed (script and output
named), [J] judgement, [L] read in the record or the literature and not re-proved.

## State and next step

- (2026-12-24 18:05 UTC) Started. Read the brief, `TOOLS/IVORY-RULES.md`, EXPERIMENTS C4.4 and C4.3, `W3/C4-REFUTE.md`,
  `W3/C4-PROVE.md` §§0–4, the pinned Lean text, `W3/c4a/count_small.c`.
- (18:12 UTC) Exact solver `W3/c4q/frontier.c` written and cross-checked against an independent Python closure
  algorithm with my own transcription (`W3/c4q/check_q.py`) at every base 2–20, pinned window: identical frontiers,
  33 witnesses re-verified pair by pair. Run A (bases 21–36 pinned window, both sides; window sweep) started on the M4.
- (18:25 UTC) **Found: an algebraic family on which the window depends on the suffix alone** (b = P·Q coprime,
  x = b^h·t with P^(g+s) | t, Q^⌈(g+s)/2⌉ | y ⇒ W(x, y) = ⌊y³/b^L⌋ mod B for every pair; checked exactly at b = 38 in a
  first form, `W3/c4q/sep_test.py`). On it, all-pass rectangles are products of single-entry conditions plus digit-set
  disjointness. This contradicts the independent-window model on these families and turns (Q) into a population
  question about single entries. Next: write the lemma and the product theorem (§3), family sizes, a test program.
- (18:44 UTC) Written: §0–§7. Data for b ≤ 32 final (§2).
- (18:46 UTC) **Finished.** Runs D1 (b = 33, 34) and D3 (sweeps at b = 25–30, highest-w sweep) stopped before their
  end so that nothing is left running; what they produced is in §2, the rest is under "Not covered" (§7).
  Next step for a successor: (Q_S) of §4, i.e. a lower bound for the live entries of one separated family (the
  suffix side first, where the twin classes of §3 make E a one-time cost); or exact data at b = 33, 34 with
  `frontier2.c` (about an hour of the M4 with the 120 s limit per k).

- **Repairs after the referee's report** (`W3/C4-Q-REFEREE.md`; applied 2026-12-24 19:20 UTC; the text before the
  repairs is kept as `W3/c4q/C4-Q.before-repairs.md`; nothing else changed):
  - D1 (family conditions without the factor 3): §3 "Families" now has v_p(3) in the second and third inequality,
    with a note on why the proofs are unchanged; the proof of Proposition PP takes v_p(3) into account. §0, §4 and
    the proof of Proposition F quote the conditions by name only (unchanged).
  - D2 ("reverses the record's expectation"): replaced in §0 item 4 and §4 "For (Q)" by what is true. The record
    makes no prediction about (Q), and its independent-window model does not apply to separated families, which it
    allows for.
  - D3 ("no such theorem holds"): §0 item 5 and §7 item (3) now name the form that fails (window digits varying
    independently with x on large rectangles of valid entries).
  - §7 "In the record", items (1)–(4): brought into line with the referee's §5 (§6.1 untouched; §5.3 true as written,
    with a pointer due; §8 true as an implication; Proposition Q correct and inapplicable; C4.4 §6.2 needs "with the
    window left to chance").
  - §4 "For the refutation route": a dated note in place. A sampler with density 2^(−o(b)) suffices, so a
    construction is not the missing piece (`W3/C4-QS.md` Theorem I).
  - Referee's defect 4 (the size bound of Proposition F is asymptotic only, below 1 for b ≤ 27): stated in
    Proposition F.

## Running processes

**None** (checked 2026-12-24 18:45:53 UTC on the M4: no `frontier`, `famrate` or `run_` process of mine; on ivory only
runs of a few seconds were made, none is left). History, all on the M4 in folder `w3-c4q`: run A (`run_a.sh`, PID 18819,
18:14:28 UTC) and run B (`run_b.sh`, PID 18975, 18:17:46 UTC), stopped with their children 18858/18859 and 19032/19033 at
18:30:56 UTC (superseded by `frontier2.c`; a first start of run A, PID 18710 at 18:12:21 UTC, did not run for lack of
the execute bit); run C (`run_c.sh`, PID 19378, 18:31:14 UTC; driver stopped 18:36:39 UTC, its child 19494 ended by
itself); `famrate.py` (PID 19483, 18:32:27 UTC, ended); run D2 (`run_d2.sh`, PID 19677, 18:36:48 UTC; stopped with child
19947/19948 at 18:41:43 UTC); run D1 (`run_d1.sh`, PID 19676 with subshell 19678, 18:36:48 UTC) and run D3 (`run_d3.sh`,
PID 20025, 18:41:52 UTC), stopped with their children 20042/20043 (b = 33 side y) and 20098/20099 (b = 28, w = 1) at
18:45:39 UTC, to hand back without a waiting job. Short foreground runs (family checks, calibration re-run,
`propf_check.py`) are named in §3 and §5.

## 0. Result in short

1. **[C] Exact data (§2).** The largest all-pass rectangles of complete lists, exactly, at every base 17 ≤ b ≤ 32 with
   A_b ≠ ∅ (and b ≤ 16): max min(|X|, |Y|) = 2, 2, 3, 5, 5, 7, 5, 5, 6, 6 at b = 17, 18, 20, 22, 24, 25, 28, 29, 30, 32;
   no growth in b at s = 2, 3. The true frontiers agree with the independent-window model (two seeds) at every base
   up to 30 (the model was not run at 32).
   The extremes are reached by shrinking the forced sets (prefixes with short `commonTop` lists, suffixes whose y², y³
   coincide mod B), not by control of the window. Window sweep (lowest w digits): each window digit cuts the side by
   1.2–1.8. Two independent programs agree; all 104 witnesses re-checked with the pinned definitions.
2. **[P] Separated families (§3).** Lemma S: if b^e | x³, b^(s+e) | 3x²y and b^(2s+e) | 3xy², then n³ ≡ y³ (mod b^(L+s))
   and the window of (x, y) is the window of (0, y). With moduli Mx, My satisfying three valuation inequalities
   per prime, this holds on the whole product F_x × F_y of two arithmetic progressions, and (Theorem P) **every
   condition of `JoinPasses` on F_x × F_y becomes a condition on one entry, except the disjointness of D(x) and
   S(y) = E(y) ∪ window(y)**. Proposition F: for every b = P·Q with gcd(P, Q) = 1, explicit families with
   |F_x| ≥ (1 − 1/b)Q^⌈(s+e)/2⌉/P^s − 1 and |F_y| = P^s·Q^(s−γ), γ ≤ (3s + e + 3)/4 (for b = 3Q: both e^(Θ(b ln b))).
   Proposition PP: prime-power bases have none with live entries.
3. **[P] The narrower statement (§4).** (Q) restricted to separated families is equivalent to (Q_S), a statement about
   single entries only (many prefixes of one progression with D(x) duplicate-free inside a digit set Z, many suffixes
   of one progression with E(y) duplicate-free, window avoiding E(y), and E(y) ∪ window avoiding Z); (Q_S) implies a
   yes to (Q). **I stop at the counting of those single entries** (a digit-prescription statement for values of a
   fixed polynomial on a progression, a positive proportion of the digits, at density e^(−Θ(b)) in a progression of
   e^(Θ(b ln b)) terms).
4. **[C, J] At computable bases the families give nothing** (exhaustively inside one family each at b = 30, 33, 34, 38:
   at most 2 × 1; predicted sides
   2^(−13) to 2^(−25) at b = 57–300 from measured single-entry rates, §5); **[J] extrapolated, the families win from
   b ≈ 3,000 on, with sides 2^(Θ(b log b))**, so (Q) is expected to be YES for every c < 1. The record makes no prediction about (Q); its model of
   independent windows (C4.4 §6.1) does not apply to separated families (Lemma S), which §6.1 itself allows for
   ("algebraic control of the window"). [Repair D2.]
5. **Consequences.** Nothing about conjecture 4 is settled. On separated families the pinned join is an
   Orthogonal-Vectors-shaped disjointness, the window clause that stopped C4.4 is absent, and Proposition Q's
   replication barrier does not apply (§4); a reduction would need (Q_S) constructively with prescribed patterns.
   WQ is trivial on these inputs. The record's "an equidistribution theorem on rectangles would answer (Q) with no"
   cannot be used in any form in which the window digits vary with x independently on large rectangles of valid
   entries: on F_x × F_y they are constant along x (§7). [Repair D3.]

## 1. Definitions (copied from the record, with sources)

**The pinned objects** (verbatim from `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean`
lines 67–113 and `Basic.lean` lines 20–85; the same text as the record's `W3/c4a/pinned.py` and `W3/c4b/pinned.py`):
`commonTop b u v k` = the common leading digits of u and v, at most k, none if `len b u ≠ len b v`;
`forcedDigits b x y` = `lowDigits b (n²) s ++ lowDigits b (n³) s ++ commonTop b ((xB)²) ((xB+B−1)²) s ++
commonTop b ((xB)³) ((xB+B−1)³) s` with s = `rootLen b / 2`, B = b^s, n = xB + y, `rootLen b` = ⌊(b+3)/5⌋ = L;
`joinWindow b x y` = the digits `dig b (n³) (L + i)`, i < s; `JoinPasses b x y` = `n ∈ A b ∧ (forcedDigits b x y).Nodup ∧
∀ d ∈ forcedDigits b x y, d ∉ joinWindow b x y`; A b = `sieveRoots b 2 3` (n < b^`rootBound b 2 3`, len(n²) + len(n³) = b,
n² + n³ ≡ b(b−1)/2 mod b − 1).

**Valid list** (`JoinInput b X Y`, Statements.lean lines 106–110): X and Y have no repeats, every x ∈ X has
b^(L−s−1) ≤ x < b^(L−s), every y ∈ Y has y < b^s.

**The four conditions** (Lemma 1.1 of `W3/C4-PROVE.md`, refereed, EXPERIMENTS C4.3; notation of that report: U = b^(L−s),
e = L − 2s, E(y) = `lowDigits b (y²) s ++ lowDigits b (y³) s`, D(x) = the two `commonTop` lists, W(x, y) = ⌊n³/b^L⌋ mod B):
for U/b ≤ x < U and y < B, `JoinPasses b x y` holds iff
(i) n_lo ≤ n < n_hi (the length interval of A_b); (ii) (x + y) mod (b − 1) ∈ R_b = {r : r² + r³ ≡ b(b−1)/2 mod b − 1};
(iii) D(x) has no repeat, E(y) has no repeat, and no digit occurs in both; (iv) no element of D(x) or E(y) is a digit of
W(x, y) (its s digits, zeros included).

**The window** is the list of the s digits of W(x, y) = ⌊n³/b^L⌋ mod B (positions L, …, L + s − 1 of n³).
**Window parameter used here** (a relative, not the pinned test): `JoinPasses_w` replaces (iv) by "none of the LOWEST w
window digits (positions L … L + w − 1) is a forced digit", 0 ≤ w ≤ s; w = s is the pinned test, w = 0 is the
forced-compatible relation (i)–(iii) of C4.3 (its Q). This is C4.2's shortened window with o = 0.

**(Q)** (C4.4, `W3/C4-REFUTE.md` §8, as recorded): are there c > 0 and infinitely many bases b with valid lists X, Y of at
least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`? An *all-pass rectangle* is such a pair
(X, Y) (any sizes). The objects computed: F_b(k) = the largest |X| over all-pass rectangles with |Y| = k (the
*frontier*); max min(|X|, |Y|) = max_k min(k, F(k)); max |X|·|Y| = max_k k·F(k).

## 2. Exact data at small bases [C]

**Method.** `W3/c4q/frontier2.c` (C, exact 128-bit integers; the graph part is my own transcription of the pinned
definitions, the same arithmetic as the record's `W3/c4a/count_small.c`, whose Z it reproduces at every base):
complete lists (all valid x, all y < B), the pass graph G_w, and for each k the exact F(k) = largest common
neighbourhood of k suffixes (run "side y") and F′(j) = the same for j prefixes (run "side x"), by a branch and bound
that is exact (a node is cut only if its common neighbourhood C has |C| ≤ the best value found, or fewer than k − d
later candidates keep more than that many of C: every extension must keep them). A 120 s limit per k (30–60 s in the
sweeps) turns a value into a lower bound, marked "+". Max min(|X|, |Y|) = max over both lists of min(k, F(k)); max
|X|·|Y| = max of k·F(k) over both lists (a rectangle with k > crossing on one side is listed on the other side).
**Independent checks:** (1) `W3/c4q/check_q.py` (Python, my own fresh transcription of the Lean text, and a different
algorithm: the closure system of intersections of neighbourhoods) gives identical frontiers at every base 2–20 with
the pinned window (`brute_2_20_full.out` on the M4, summarised here: the frontiers of `frontier.c` were equal line by
line); (2) every witness rectangle printed by run C (104 of them) re-checked pair by pair with `check_q.py`: all pass;
(3) the two sides' lists are transposes of each other wherever both are exact (column "transposition check").
Bases with A_b = ∅ (b ≡ 1 mod 5 or b ≡ 3 mod 4) have no edge and are omitted; for b ≤ 16 (s = 1) the maxima are
small: max min(|X|, |Y|) = 1 at b = 2, 4, 8, 9, 12, 14 and 2 at b = 10, 13 (outputs `fr_2_20_full.out`).

**Pinned window (w = s), true graph and the independent-window model** ("model": clauses (i)–(iii) exact, the s window
digits replaced by independent uniform digits, two seeds; `runC_full.out`, `runD1_full.out`, `runD2_model.out`):

| b | w | window | kind | F(k) by suffix count k = 1, 2, ... | F'(j) by prefix count j = 1, 2, ... | max min | max product (sides >= 2) | max product (any) | transposition check |
|---|---|---|---|---|---|---|---|---|---|
| 17 | 2 | lowest | true | 2 2 2 | 11 5 | 2 | 10 | 11 | ok |
| 17 | 2 | lowest | model #1 | 2 2 2 | 10 3 | 2 | 6 | 10 | ok |
| 17 | 2 | lowest | model #2 | 2 2 2 | 10 3 | 2 | 6 | 10 | ok |
| 18 | 2 | lowest | true | 4 3 2 | 11 4 2 | 2 | 8 | 11 | ok |
| 18 | 2 | lowest | model #1 | 3 2 2 | 11 4 1 | 2 | 8 | 11 | ok |
| 18 | 2 | lowest | model #2 | 3 2 2 | 12 3 1 | 2 | 6 | 12 | ok |
| 20 | 2 | lowest | true | 13 8 5 3 | 17 8 6 3 | 3 | 18 | 18 | ok |
| 20 | 2 | lowest | model #1 | 14 9 7 5 4 | 19 11 7 5 4 | 4 | 22 | 22 | ok |
| 20 | 2 | lowest | model #2 | 17 10 6 4 3 | 20 12 7 4 3 | 4 | 24 | 24 | ok |
| 22 | 2 | lowest | true | 50 20 12 6 5 4 | 33 17 10 7 5 4 | 5 | 40 | 50 | ok |
| 22 | 2 | lowest | model #1 | 47 21 10 7 4 | 36 18 10 6 4 | 4 | 42 | 47 | ok |
| 22 | 2 | lowest | model #2 | 49 22 11 7 4 | 34 18 10 7 4 | 4 | 44 | 49 | ok |
| 24 | 2 | lowest | true | 54 23 13 9 5 4 | 17 11 7 6 5 4 | 5 | 46 | 54 | ok |
| 24 | 2 | lowest | model #1 | 57 23 11 6 4 | 19 12 7 5 4 | 4 | 46 | 57 | ok |
| 24 | 2 | lowest | model #2 | 57 22 11 6 4 | 20 12 7 5 4 | 4 | 44 | 57 | ok |
| 25 | 2 | lowest | true | 642 237 87 38 19 10 7 6 | 58 34 21 14 10 8 7 6 | 7 | 474 | 642 | ok |
| 25 | 2 | lowest | model #1 | 625 218 78 33 16 9 7 6 | 50 30 18 12 9 8 7 6 | 7 | 436 | 625 | ok |
| 25 | 2 | lowest | model #2 | 606 246 106 32 13 9 7 6 | 53 29 16 11 10 8 7 6 | 7 | 492 | 606 | ok |
| 28 | 3 | lowest | true | 56 20 10 8 6 5 | 528 172 46 16 10 5 | 5 | 344 | 528 | ok |
| 28 | 3 | lowest | model #1 | 57 19 10 7 6 5 | 565 183 44 15 8 5 | 5 | 366 | 565 | ok |
| 28 | 3 | lowest | model #2 | 51 20 10 8 6 5 | 544 173 43 15 9 5 | 5 | 346 | 544 | ok |
| 29 | 3 | lowest | true | 41 18 10 6 6 5 | 265 98 24 10 6 5 | 5 | 196 | 265 | ok |
| 29 | 3 | lowest | model #1 | 41 16 10 7 5 5 | 267 97 21 11 6 4 | 5 | 194 | 267 | ok |
| 29 | 3 | lowest | model #2 | 43 16 9 6 5 5 | 270 108 29 10 6 4 | 5 | 216 | 270 | ok |
| 30 | 3 | lowest | true | 184 57 20 11 7 6 6 | 329 98 30 13 8 7 5 | 6 | 196 | 329 | ok |
| 30 | 3 | lowest | model #1 | 171 51 21 11 8 6 5 | 331 90 31 13 8 6 5 | 6 | 180 | 331 | ok |
| 30 | 3 | lowest | model #2 | 172 52 21 11 8 6 5 | 359 116 43 16 8 6 5 | 6 | 232 | 359 | ok |
| 32 | 3 | lowest | true | 381 96 29 14 8 6 5+ |  (run cut) | 6 (lower bound) | 192 | 381 | ok |

**b = 32** (run C side y, run D1 side x): F(k) = 381, 96, 29, 14, 8, 6, 5+ and F′(j) = 352, 91, 34, 15, 8, 6, 5+.
Max min = 6 and max product with both sides ≥ 2 = 192 (2 × 96) are exact although k = 7 hit the time limit: F(6) = 6 is
exact and F is nonincreasing, so min(k, F(k)) ≤ 6 for k ≥ 7; every product k·F(k) with k ≥ 7 has F(k) = j ≤ 6 and
k ≤ F′(j), and the exact F′ bounds all of them by 192. **Rows for b = 33, 34:** at the end of this section (run D1).

**How the maximum grows [C, J].** Max min(|X|, |Y|) with the pinned window: 2, 2, 3, 5, 5, 7, 5, 5, 6, ≥ 6 at
b = 17, 18, 20, 22, 24, 25, 28, 29, 30, 32. It does not grow with b in this range: it follows the number of window
digits (s = 2 for b ≤ 26, s = 3 for 27 ≤ b ≤ 36) and the number of live entries, and it drops when s steps up (25 → 28).
**The true frontiers agree with the independent-window model** at every base up to 30: max min equal or within 1
(true 3 against model 4, 4 at b = 20; true 5 against 4, 4 at b = 22 and 24), and the single values F(k) of the same
size, differing by at most a factor of about 1.5 in either direction (largest gaps: b = 20, k = 3: true 5 against 7, 6;
b = 24, k = 4: true 9 against 6, 6). At these bases the true window adds no structure that the extremal rectangles use.

**Window parameter (lowest w window digits; w = 0 is clauses (i)–(iii) alone; `runD2_wlo.out`, `runD3_wlo.out`):**
max min at b = 17, 18, 20, 22, 24: w = 0: 2, 4, 8, 12, 10; w = 1: 2, 3, 5, 7, 6; w = 2: 2, 2, 3, 5, 5; at b = 25: w = 0
at least 18 (time-limited). Each window digit cuts the largest square side by a factor of about 1.2 to 1.8 here (b = 25: ≥ 18, 10, 7 for w = 0, 1, 2).
(The highest-w sweep: `runD3_wtop.out`, summarised at the end of this section.)

**What the extremal rectangles look like [C]** (`W3/c4q/analyze.py wstats`, output `wstats.txt`; `struct_30.txt` lists
digits, forced sets and windows of every witness at b = 30):
- Rectangles with few prefixes and many suffixes use prefixes with **short D(x)**: mean |D(x)| = 1.5 to 2.4 in the
  2 × 172, 3 × 46, 4 × 16 rectangles at b = 28, against a mean of 3.96 over all 16,644 live prefixes (`dlen.out`: at
  b = 28 only 304 of 16,644 live prefixes have |D(x)| ≤ 2). These are cylinders whose squares or cubes cross a carry
  near the top, so `commonTop` stops early and the prefix forces few digits; the union ⋃D(X) is then 2 to 7 digits.
- Rectangles with many prefixes and few suffixes use **suffixes with equal forced sets** when they can: at b = 25 the
  237 × 2 rectangle has two suffixes whose E-lists are permutations of one set, at b = 30 the 57 × 2 rectangle has
  y = 7670 and 23330 with identical E-lists (y² and y³ agree mod B = 27000: 23330 − 7670 = 15660 = 2²·3³·5·29, and
  15660·(2·7670 + 15660) and 15660·(3·7670² + 3·7670·15660 + 15660²) are divisible by 2³·3³·5³).
- The residues: one class mod b − 1 on the larger side, one or two on the other (forced by (ii)); differences on the
  larger side are multiples of b − 1 or near them. **Which condition is tight:** in every witness of b = 30 the
  window digits used cover nearly all digits of the union of the forced sets (`struct_30.txt`, last lines of each
  block): the window is the binding clause pair by pair, and the extremes are reached by shrinking the forced sets
  (short D, repeated E), not by any arithmetic control of the window.

**Runs stopped before their end (18:45 UTC):** b = 33, 34 with the pinned window (b = 33 side y had reached
F(1), F(2), F(3) = 1,120, 310, 82, exact; nothing else); the lowest-w sweep at b ≥ 25 gave b = 25, w = 1: F(k) = 912, 522,
288, 122, 64, 39, 27, 18, 13, 10, 9 and F′(j) = 67, 48, 34, 25, 19, 16, 15, 13, 11, 10, 9+, so max min = 10 (exact: F(10) = 10 and
F(11) = 9 on the suffix side, both exact), against 7 at w = 2 and ≥ 18 at w = 0; b = 28, w = 1 had reached F(1..6) = 101, 67, 39,
27, 21, 18 (`runD3_wlo.out`). The highest-w sweep was not run. All witnesses of runs D1, D2 (sweep) and D3 re-checked
with the pinned definitions: 7 + 178 + 22, all pass.

**Exhaustive versus not.** Every entry without "+" and without "(run cut)" is exhaustive (exact) for complete lists of
that base; "+" entries are lower bounds from the time limit; the model rows are exact for the model graph of that
seed. No heuristic search was used for §2.

## 3. Separated families: a window that depends on the suffix alone [P]

Notation of §1; b ≥ 7, so s ≥ 1. For a nonnegative integer m write win(m) for the list of the s digits dig(m³, L + i),
i < s (so win(n) is `joinWindow b x y` for n = xB + y, and win(y) = `joinWindow b 0 y`).

**Lemma S [P].** Let x, y ≥ 0 be integers with
 (S1) b^e | x³, (S2) b^(s+e) | 3x²y, (S3) b^(2s+e) | 3xy².
Then n = xB + y satisfies n³ ≡ y³ (mod b^(L+s)), and `joinWindow b x y` = `joinWindow b 0 y` = win(y); that is,
W(x, y) = ⌊y³/b^L⌋ (which is < B).

*Proof.* n³ − y³ = x³B³ + 3x²y·B² + 3xy²·B = b^(3s)·x³ + b^(2s)·3x²y + b^s·3xy², and b^(L+s) = b^(3s+e). The three
terms are divisible by b^(3s+e) by (S1), (S2), (S3) respectively. Write n³ = y³ + b^(L+s)·K. For i < s,
dig(n³, L + i) = ⌊n³/b^(L+i)⌋ mod b = ⌊⌊n³/b^L⌋/b^i⌋ mod b, and ⌊n³/b^L⌋ = ⌊y³/b^L⌋ + B·K; since b^i | B for i < s, the
digit is the same for n and for y. Finally y < b^s gives y³ < b^(3s) ≤ b^(L+s), so ⌊y³/b^L⌋ < B. ∎

**Families.** Let Mx, My be positive integers such that for every prime p, with a = v_p(b), α = v_p(Mx), γ = v_p(My):
 3α ≥ a·e, 2α + γ + v_p(3) ≥ a·(s + e), α + 2γ + v_p(3) ≥ a·(2s + e).
Then every x ≡ 0 (mod Mx) and y ≡ 0 (mod My) satisfy (S1)–(S3) [P: compare p-adic valuations prime by prime; the factor
3 of 3x²y and 3xy² gives v_p(3) for free]. [Repair D1, 2026-12-24: the factor 3 is now in the second and third
inequality, as `family.py` has always used it; the families of §5 at b = 30, 33 need it. The proofs of Lemma S,
Theorem P, Corollary P′, Proposition F and the equivalence of §4 are unchanged, because they use the conditions only
through (S1)–(S3), which the comparison of valuations gives in the same way; Proposition F's choice satisfies the
version without v_p(3), hence this one.] Put F_x = {x : U/b ≤ x < U, Mx | x} and F_y = {y : 0 ≤ y < B, My | y}.

**Theorem P (product structure) [P].** Let X ⊆ F_x and Y ⊆ F_y be nonempty lists without repeats, and for y ∈ F_y
let S(y) = set(E(y)) ∪ set(win(y)). Every pair of X × Y passes `JoinPasses` if and only if
 (a) for every x ∈ X, D(x) has no repeat; for every y ∈ Y, E(y) has no repeat and no digit of win(y) lies in E(y);
 (b) for every x ∈ X and y ∈ Y, set(D(x)) ∩ S(y) = ∅;
 (c) for every pair, n_lo ≤ xB + y < n_hi and (x + y) mod (b − 1) ∈ R_b.
*Proof.* By Lemma 1.1 of `W3/C4-PROVE.md` [L] the pair passes iff (i), (ii), (iii), (iv). By Lemma S, the window of
(x, y) is win(y). (iii) ∧ (iv) says: D(x) and E(y) have no repeat, are disjoint, and win(y) meets neither D(x) nor
E(y); that is the part of (a) for x and y together with set(D(x)) ∩ S(y) = ∅. (i), (ii) are (c). ∎

**Corollary P′ (rectangles from zones) [P].** For a digit set Z, residues r₁, r₂ with (r₁ + r₂) mod (b − 1) ∈ R_b and
I = {x : n_lo ≤ xB and xB + B − 1 < n_hi}, the lists X_Z = {x ∈ F_x ∩ I : D(x) without repeat, set(D(x)) ⊆ Z,
x ≡ r₁} and Y_Z = {y ∈ F_y : (a) holds for y, S(y) ∩ Z = ∅, y ≡ r₂} form an all-pass rectangle (every pair passes).
Conversely every all-pass rectangle X × Y inside F_x × F_y satisfies X ⊆ {x : set(D(x)) ⊆ Z} and Y ⊆ {y : S(y) ∩ Z = ∅}
for Z = ⋃_(x∈X) set(D(x)) (Theorem P (b)). *Proof.* Theorem P; (c) holds because x ∈ I and y < B give
n_lo ≤ xB ≤ xB + y ≤ xB + B − 1 < n_hi, and (x + y) mod (b − 1) = (r₁ + r₂) mod (b − 1). ∎

So **on a separated family the pair condition of the join is pure set disjointness, D(x) against S(y), and every
other condition is a condition on one entry.** The window clause, which removed every candidate rectangle in C4.4
[L], does not act between the two sides there.

**Proposition F (one explicit family and its size) [P].** Let b = P·Q with gcd(P, Q) = 1, P, Q ≥ 2, s ≥ 1, and put
g = ⌊(s + e)/2⌋, h = s + e − g, γ = ⌈(2s + e − g)/2⌉, Mx = P^(2s+e)·Q^g, My = Q^γ. Then (Mx, My) satisfy the
family conditions, and
 |F_x| ≥ (1 − 1/b)·Q^h/P^s − 1,  |F_y| = P^s·Q^(s−γ),
with h = ⌈(s + e)/2⌉ ≥ s/2 and s − γ ≥ (s − e − 3)/4 (for e = 0 and 4 | s: h = s/2, s − γ = s/4). For P = 3,
Q = b/3 (3 ∤ Q): |F_x| ≥ (1 − 1/b)(b/3)^(s/2)/3^s − 1 = (1 − 1/b)(b/27)^(s/2) − 1 and |F_y| ≥ 3^s(b/3)^((s−4)/4).
Both are e^(Θ(b ln b)) as b → ∞ (log|F_x| ≥ (s/2)·ln(b/27) − O(1), log|F_y| ≥ ((s − 4)/4)·ln(b/3)); this is an
asymptotic statement only, and the lower bound for |F_x| is below 1 for b ≤ 27 [Repair, referee's defect 4].
Such bases are infinitely many.
*Proof.* Primes of P: α = a(2s + e), γ_p = 0: 3α ≥ ae, 2α ≥ a(s + e), α ≥ a(2s + e). Primes of Q: α = a·g, γ_p = a·γ:
3g ≥ e (if e = 1 then g ≥ 1), 2g + γ ≥ (s + e − 1) + 1 (γ ≥ 1), g + 2γ ≥ 2s + e by the choice of γ. Sizes: U/Mx = P^(s+e)Q^(s+e)/(P^(2s+e)Q^g) = Q^h/P^s, and the multiples of Mx in [U/b, U) number at least
⌊(U − U/b)/Mx⌋ ≥ (1 − 1/b)U/Mx − 1; the multiples of My in [0, B) number b^s/Q^γ = P^s·Q^(s−γ) (γ ≤ s). For the
bound on γ: γ ≤ s because g ≥ e; and g ≥ (s + e − 1)/2 gives γ ≤ (2s + e − g + 1)/2 ≤ (3s + e + 3)/4. ∎

**Remark (twins inside the family) [P].** In Proposition F, write y = Q^γ·η. Since 2γ ≥ s and 3γ ≥ s,
y² mod B = Q^s·((Q^(2γ−s)·η²) mod P^s) and y³ mod B = Q^s·((Q^(3γ−s)·η³) mod P^s), so E(y) depends only on η mod P^s:
F_y splits into P^s classes of Q^(s−γ) suffixes each with one and the same list E(y). Inside a class, S(y) = E₀ ∪ win(y),
and the per-suffix cost of E in (Q_S) below is paid once per class. (The same mechanism, y² and y³ agreeing mod B,
appears in the exhaustive extremes of §2.)

Why g and not more: x ≡ 0 (mod Q^α) and P^(2s+e) | x give b^min(α, 2s+e) | x; if b^α | x with α much above s/2,
the top s digits of x² contain two zeros and D(x) has a repeat [P for 2α ≥ s + e + 3: (xB)² ≡ 0 mod b^(2α+2s) and
(xB + B − 1)² − (xB)² < B²(2x + 1) < b^(3s+e+1), so the two agree in the zero digits at positions 3s + e + 1, …,
2α + 2s − 1; the common length is len(x′²) + 2α + 2s with x′ = x/b^α < b^(s+e−α), so len(x′²) ≤ s − 2 and at least two
of those zeros are among the top s digits]. The same
Likewise b | y is excluded: then digit 0 of y² and of y³ are both 0. These are the two "liveness" conditions used by
`W3/c4q/family.py` to choose (Mx, My) at a given base (it searches all exponent vectors, not only Proposition F's).

**[C] Checks.** `W3/c4q/family.py rect b` (pinned definitions of `check_q.py`): Lemma S on every pair of the family at
b = 30, 33, 34, 38 (2,916 + 3,861 + 4,768 + 6,688 pairs): 0 failures; the product rule of Theorem P against the pinned
`JoinPasses` on every sampled alive pair: 0 mismatches (output `W3/c4q/fam_30_38.out`). `W3/c4q/famrate.py`: Lemma S
(n³ ≡ y³ mod b^(L+s) and equal pinned windows) on 200 random family pairs at each base of §5: 0 failures.

**Proposition PP (prime-power bases have no live separated family) [P].** If b = p^a and (Mx, My) satisfy the family
conditions, then F_x is empty or every y ∈ F_y has digit 0 of y² equal to digit 0 of y³ (so E(y) has a repeat).
*Proof.* If 2γ ≥ a then p^a = b divides y² and y³ for y ∈ F_y, so both bottom digits are 0. If 2γ < a, i.e. 2γ ≤ a − 1,
then α ≥ a(2s + e) − v_p(3) − 2γ ≥ a(2s + e − 1) + 1 − v_p(3) ≥ a(2s + e − 1), so Mx ≥ b^(2s+e−1) ≥ b^(s+e) = U (s ≥ 1),
and no multiple of Mx lies in [U/b, U). ∎ [Repair D1: v_p(3) added; for p ≠ 3 the old strict bound stands.] So separated families with live entries need at least two distinct primes in b, as in Proposition F.

## 4. What this does to (Q): the narrower statement, and where I stop

**(Q_S) [the narrower statement].** *There are c > 0 and infinitely many bases b with moduli (Mx, My) satisfying the
family conditions of §3, a digit set Z and residues r₁, r₂ with (r₁ + r₂) mod (b − 1) ∈ R_b, such that the lists X_Z
and Y_Z of Corollary P′ have at least 2^(b^c) entries each.*

- [P] (Q_S) implies a yes to (Q) (Corollary P′: X_Z × Y_Z is an all-pass rectangle of valid lists).
- [P] (Q_S) is exactly (Q) restricted to rectangles inside one separated family, up to the constant c: if X × Y ⊆ F_x × F_y
  is all-pass with |X|, |Y| ≥ 2^(b^c), put Z = ⋃ set(D(x)); the most frequent residues r₁ of X and r₂ of Y satisfy (ii)
  (the pair passes); at most two x ∈ X lie outside I (an x with xB + y ∈ [n_lo, n_hi) for some y < B but
  [xB, xB + B − 1] ⊄ [n_lo, n_hi) has xB < n_lo ≤ xB + B − 1 or xB < n_hi ≤ xB + B − 1, one x each); so
  |X_Z| ≥ |X|/(b − 1) − 2 and |Y_Z| ≥ |Y|/(b − 1), both ≥ 2^(b^(c′)) for any c′ < c and b large.
- **It has no pair condition left.** (Q_S) asks for many prefixes in one explicit arithmetic progression (multiples of
  Mx in an interval, in one class mod b − 1) whose lists D(x) (the leading digits of x² and x³ shared by the cylinder)
  are duplicate-free inside Z, and many suffixes in one explicit progression (multiples of My, one class) with E(y)
  duplicate-free, win(y) ∩ E(y) = ∅ and S(y) ∩ Z = ∅.

**Where I stop.** The counting of X_Z and Y_Z. In the terms of Proposition F with x = Mx·j, y = My·η: a lower bound
2^(b^c) for the number of j in an interval of length about Q^h/P^s (and one class mod b − 1) such that the s leading
digits of (Mx·j·B)² and of (Mx·j·B)³ (the `commonTop` lists) are 2s distinct digits of Z (up to the few lost at the
end of the common run), and the same for η and the 2s bottom digits of (My·η)², (My·η)³ together with the s digits of
⌊(My·η)³/b^L⌋. Each is a statement that a positive proportion of the digits of the values of a fixed polynomial on a
progression can be kept distinct and inside a prescribed half of the alphabet, at density e^(−Θ(b)) inside a
progression of e^(Θ(b ln b)) terms. I have no proof of either; the heuristic count and the measured rates are in §5.
[J] I know of no result that prescribes a positive proportion of the digits of polynomial values on progressions of this
kind; the record's bottom-tree laws (`W3/TL-2Q-JC.md` Propositions S, G [L]) describe the bottom digits of N², N³ for
b = 2q along the full tree, not along a progression My·η, and do not reach the top digits.

**What it implies, and what not.**
- *For (Q).* [J] The answer is expected to be **yes**, with sides 2^(Θ(b log b)) (so any c < 1), from the counts of §5:
  the family sizes e^(Θ(b ln b)) beat the single-entry losses e^(−Θ(b)) from b ≈ 2,000–3,000 on (extrapolated, §5). The
  record makes no prediction about (Q). Its model bound (C4.4 §6.1 [L]: "in the model of independent uniform windows
  such rectangles have side at most about 4·ln b") is a statement about the model. The model does not apply to
  separated families, where the window does not depend on x (Lemma S [P]), and §6.1 itself allows for "a family
  whose windows are very far from independent". [Repair D2.]
- *For the refutation route (Lemma R, Propositions Q, Q′ of C4.4).* [P] On a separated family, JoinPasses is a single-
  entry filter plus the disjointness D(x) ∩ S(y) = ∅ over a b-letter alphabet: the shape of Orthogonal Vectors. The
  hypothesis of Proposition Q (each pair of copies of an orthogonal pair passes with probability at most e^(−γb)) is
  false there for pairs of live entries (they pass by Theorem P as soon as D and S are disjoint), so its replication
  bound does not apply. [J] A pointwise reduction from Orthogonal Vectors would need (Q_S) in a constructive form with
  prescribed patterns: for each u ∈ {0,1}^d a prefix x_u ∈ F_x, found in poly(b) operations, whose D(x_u) meets a
  marker set exactly in the coordinates of u, and dually for v. Random search costs e^(Θ(b)) per entry, which is
  N^(Θ(c)) for b = Θ(d) = Θ(c log N) and is too slow; a digit-by-digit construction (as Theorem B3 of C4.4 does for the
  bottom digits without the progression) is the missing piece. [Note 2026-12-24, after `W3/C4-QS.md` §1 (Theorem I):
  this sentence overstates the need. A Las-Vegas sampler with success probability 2^(−o(b)) at b = O(d) suffices, so
  a construction is not required; density e^(−Θ(b)) is too little, density 2^(−o(b)) is enough.] Nothing here
  refutes conjecture 4.
- *For the proving side (WQ of C4.3).* [P] On a separated family the window query is trivial: for a suffix y all
  prefixes of F_x have the same window win(y). [J] So separated-family inputs are hard, if at all, only through the
  disjointness (iii)/(b): for M ≥ 2^b·poly(b) the mask join of C4.3 Proposition 2.2 [L] lists them within the bound;
  the open range is C4.3's regime b^(k′/δ) < M < 2^(b/(1−δ)), where these inputs are Orthogonal-Vectors-shaped. WQ is
  neither helped nor refuted.
- *For conjecture 4 as pinned:* nothing is settled in either direction.

## 5. Separated families at computable bases, and the extrapolation [C, J]

**[C] Exhaustive inside families at b = 30, 33, 34, 38** (`W3/c4q/family.py rect`, output `fam_30_38.out`; the family
with the largest min(|F_x|, |F_y|) passing the liveness filters of `family.py` at that time): sizes 108 × 27, 143 × 27,
596 × 8, 22 × 304; live entries 94 × 6, 96 × 4, 383 × 0, 14 × 0; passing pairs 4, 1, 0, 0; the largest all-pass rectangle
inside the family is 2 × 1 at b = 30 (X = {10449, 12393}, Y = {20000}, re-checked with the pinned definitions) and 1 × 1
at b = 33. So separated families contain passing pairs, but at these bases nothing beyond the exhaustive maxima of §2.

**[C] Single-entry rates at b = 57 to 300** (`W3/c4q/famrate.py`, 20,000 random entries a side, outputs
`famrate_cal.out`, `famrate_cal2.out`; the second file re-runs b = 90, 174, 240, 270 after a filter was added to
`family.py` that excludes families in which digit 0 of y² and of y³ must coincide, e.g. a suffix-free part equal to 2;
the first file's lines for those bases used such a family and show 0 good suffixes). Lemma S held on 200 random family
pairs at every base (0 failures). Measured share of live prefixes ax against the random-digit model (2s uniform digits
distinct), and of good suffixes ay against the model (E distinct, window avoiding E):

| b | factors | s | log₂\|F_x\| | log₂\|F_y\| | ax (model) | ay (model) | predicted log₂ side |
|---|---|---|---|---|---|---|---|
| 57 | 3·19 | 6 | 17.5 | 9.5 | 8421 (5721) | 831 (1407) | −13.7 |
| 60 | 2²·3·5 | 6 | 12.0 | 12.5 | 8652 (6170) | 829 (1675) | −12.7 |
| 69 | 3·23 | 7 | 13.1 | 15.6 | 6968 (4759) | 585 (1020) | −15.7 |
| 90 | 2·3²·5 | 9 | 16.6 | 20.9 | 4574 (3228) | 340 (443) | −16.3 |
| 93 | 3·31 | 9 | 22.0 | 19.2 | 3493 (3496) | 256 (508) | −18.9 |
| 120 | 2³·3·5 | 12 | 28.4 | 28.0 | 2435 (1680) | 67 (118) | −18.1 |
| 129 | 3·43 | 13 | 29.8 | 31.5 | 1941 (1305) | 20 (68) | −21.1 |
| 150 | 2·3·5² | 15 | 36.5 | 36.7 | 1296 (856) | 17 (40) | −20.5 |
| 174 | 2·3·29 | 17 | 42.8 | 42.7 | 634 (660) | 4 (14) | −25.4 |
| 180 | 2²·3²·5 | 18 | 45.4 | 45.5 | 684 (469) | 2 (11) | −22.3 |
| 210 | 2·3·5·7 | 21 | 54.5 | 54.5 | 371 (235) | 3 (3) | −23.4 |
| 240 | 2⁴·3·5 | 24 | 64.0 | 63.7 | 195 (136) | 0 (1) | — |
| 300 | 2²·3·5² | 30 | 82.8 | 82.8 | 45 (50) | 0 (0) | — |

(counts out of 20,000; "predicted log₂ side" is the [J] formula of `famrate.py` with the measured shares: the best zone
size z, |X| = |F_x|/(b − 1)·fi·ax·C(z, |D|)/C(b, |D|), |Y| = |F_y|/(b − 1)·ay·C(b − z, |S|)/C(b, |S|).) The prefixes are
live MORE often than random digits at bases with e = 0 (factor 1.4 to 1.6; their D(x) is 2s − 2 long on average) and
as often at e = 1; the suffixes are good about half as often as random digits (factor 0.2 to 0.8). **At every base
up to 300 the predicted largest family rectangle is far below one entry a side** (2^(−13) to 2^(−25)): separated families
play no role at computable bases, which is consistent with the exhaustive data of §2.

**[J] Extrapolation** (`W3/c4q/extrap.py`, output `extrap.out`): random-digit rates times the calibration factors 1.45
(prefixes) and 0.45 (suffixes), fi = 0.8, family sizes exact (best family of `family.py` for b < 400, Proposition F with
P = 3 above): predicted log₂ side −27 at b = 300, −46 at 600 (P = 3), −42 at 1,002, −2 at 2,001, **+70 at 3,003**, +262 at
5,001, +917 at 10,002, +2,600 at 20,001, +21,650 at 100,002. Asymptotically the family term (1/3 − o(1))·s·log₂ b ≈
(b/30)·log₂ b grows faster than the losses, which are linear in b; so under the model the sides are 2^(Θ(b log b)),
and (Q) would hold with every c < 1. The two calibration factors are measured only up to b = 300 and treated as
constants; the model's independence of the digits of D(x) for x on a progression (and of E(y), win(y) for y on one) is
the assumption that (Q_S) would replace by a theorem.

## 6. The director's two leads (ten minutes each, before the plan)

- **(i) Sparse structured sets, progressions with a large common difference.** [P] Right, and stronger than stated:
  on the progressions F_x = Mx·ℤ, F_y = My·ℤ of §3 the window does not move with x **at all** (Lemma S). The lead's
  first half needs a correction, below.
- **(ii) The one-step law (`W3/TL-2Q-JC.md` Propositions S, G [L]).** [J] It does not give the window: the window digits
  are digits L, …, L + s − 1 of n³, and in the one-step law they are the carry quantity ⌊R³/b^i⌋ itself at depth i = L,
  i.e. the thing to be computed. On a separated family the window is the top part of y³ (Lemma S), which no bottom-
  tree law describes. Where the law could help is the suffix half of (Q_S): counting suffixes y = My·η with E(y)
  duplicate-free (bottom digits), but along a progression and for b = 2q only; I did not pursue it.

## 7. Found wrong or already done in the record; weakest steps; not covered; slips

**In the record.**
- *Already done:* nothing of §2 (the record has the counts Q, Z and window rates on random rectangles, `W3/c4a/`,
  `W3/c4b/`, but no maximum all-pass rectangle at any base), nothing of §3.
- *The record's sentences, read against Lemma S* [P, by Lemma S; the reading follows the referee, `W3/C4-Q-REFEREE.md`
  §5; repaired 2026-12-24, D3 and the director's list]:
  - (1) C4.4 §6.1 stands untouched. Its model bound ("in the model in which the windows of distinct pairs are
    independent and uniform … side at most about 4·ln b") is a statement about the model. The model does not apply to
    separated families, where the window of (x, y) does not depend on x. §6.1 itself allows for such a family ("a
    family whose windows are very far from independent, that is from algebraic control of the window").
  - (2) C4.4 §5.3, "[J] No third family was found … for which the digits s … 2s − 1 of 3x²y + (3xy² + y³/B)/B are
    known for all pairs", is true as written (a report of a search). Separated families meet its window half: the
    window is win(y) for all pairs. They do not yet meet its density half, which is the open question (Q_S) of §4.
    The sentence should get a pointer to Lemma S.
  - (3) C4.4 §8 and EXPERIMENTS C4.4, "an equidistribution theorem on rectangles would answer (Q) with no", and the
    director's lead (i), are true as implications. Their hypothesis is false in the form that would give "no" over all
    rectangles of valid entries: on F_x × F_y the window digits are constant along x (Lemma S), so there is no form
    in which they vary independently with x. A rectangle of e^(Θ(b ln b)) × e^(Θ(b ln b)) valid entries exists
    asymptotically (Proposition F). An equidistribution over the pairs of a rectangle taken as a multiset is not
    refuted by this, but it would not answer (Q). A statement restricted to live entries would be as strong as
    ¬(Q_S).
  - (4) C4.4 Proposition Q is a correct implication. Its hypothesis p ≤ e^(−γb) is not met by encodings inside
    separated families, where live pairs pass whenever D(x) ∩ S(y) = ∅, so it does not cover them. The sentence of
    C4.4 §6.2, "So replication is excluded for the encoding of the brief (forced-digit disjointness), not for every
    conceivable one", needs "with the window left to chance", as §8 route (1) of C4.4 has it.

**Weakest steps.** All [P] statements are elementary (valuation counts, Lemma 1.1 of C4.3). The conclusion "(Q) is
expected to be yes" is [J] and rests on the random-digit model for single entries on progressions, calibrated only
up to b = 300, extrapolated to b ≈ 3,000 for the crossover; the calibration factors vary by base (0.2 to 0.8 for
suffixes). The exhaustive data stop at s = 3 (b ≤ 34), where separated families give nothing (§5).

**Not covered.** A proof of (Q_S) or of any lower bound for X_Z, Y_Z; families beyond the valuation conditions of §3
(pairs where x and y share the divisibility differently, or approximate versions of Lemma S); exact data for s = 4
(b = 37, 38, 40: 2·10⁸ to 5·10⁹ edges, beyond the memory I allowed myself); the highest-w sweep beyond what run D3
finishes; an exhibit of a family rectangle beyond 2 × 1 (none exists at the bases I could compute, §5); anything in
Lean; no referee.

**Slips against the rules.** (1) The first start of run A (18:12:21 UTC) failed because the script lacked the execute
bit; restarted correctly. (2) The first time stamp written in the State section (18:08 UTC) was not from `date -u`;
corrected to 18:05 UTC from the call's output; a later stamp (18:40) likewise corrected to 18:25. (3) Children of my
drivers were not all recorded at start (their PIDs were read from `ps` before being stopped). (4) A few seconds of
Python ran on ivory at nice 19 with the address cap and a timeout (`dlen.py`, `extrap.py`, `analyze.py`, the witness
verification, the family scan), each after reading a load below 1; two of these calls (`analyze.py table2`) ran
under `nice -n 19` without `ionice -c3`; nothing else ran on ivory; nothing on eventeo. (5) Runs D1 and D3 were
stopped before their end (my decision, to hand back with nothing running).
