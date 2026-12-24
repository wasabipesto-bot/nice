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
- Next (data): collect runs A, B; table (§2).

## Running processes

- the M4, folder `w3-c4q`: `run_a.sh`, PID 18819, started 2026-12-24 18:14:28 UTC; marker `runA.done`. (A first start, PID 18710 at 18:12:21 UTC, did not run: the script lacked the execute bit; nothing ran under it.)
- the M4, folder `w3-c4q`: `run_b.sh` (independent-window model, top-w sweep), PID 18975, started 18:17:46 UTC
  (busy count 1, my own run A); marker `runB.done`.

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
