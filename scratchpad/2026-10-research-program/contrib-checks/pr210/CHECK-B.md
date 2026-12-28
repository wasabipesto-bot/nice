# PR 210 (`contrib/lumen/selected-masks/`), referee B: from the foundations, with my own code

Started 23:47 UTC (`date -u`); `B/FIRST.md` written before the contribution was read. Brief `BRIEF-CHECK.md`; assignment
`ASSIGNMENTS-2026-12-27h.md` with lines 9–33 of `ASSIGNMENTS-2026-12-26.md`. Files in `contrib-checks/pr210/B/`:
`FIRST.md`; `sel.py` (my own transcription of the pinned `digits`, `len`, `dig`, `lowDigits`, `rootLen`, `rootBound`,
`commonTop`, `forcedDigits`, `joinWindow`, `A b`, `JoinPasses`, `JoinInput`, and of `leftWord`, `low`, `common`, `key`;
the selection exactly as Lean's proof makes it; mutants; the control). Outputs on the M4 in my folder there (`e.out`,
`ctrl.out`, `small.out`, `mut.out`, `inst.out`); the numbers below are copied from them. Referee A's files not read.
**Lean not compiled by me.** `check.py`, `reproduce.sh` read, not run; no script of the record or the contributor imported.

## Verdict

**No error, no unsatisfiable hypothesis, no failing step; one minor difference between the Lean statement and the notes
(below, D1), none that weakens the claim.** `rectangle` is satisfiable: an explicit instance at b = 60 (P, Q) = (3, 20)
meets EVERY hypothesis as read from the Lean text with L = 4, and its conclusion holds pair by pair under my pinned
transcription (instances also at (60; 4, 15), (60; 5, 12), (90; 5, 18)). The four mutants fail. As stated, `rectangle`
**carries gap (3) of C4.38**: given the grouping and the per-column count, the selected rectangle passes every clause
of the pinned join, on valid lists, with exactly the two size bounds §4 of PR 208 uses for display (2).

Differences, statement against notes (both directions):
- **D1 (the conclusion is weaker in wording than the notes' last sentence, not in substance).** The Lean conclusion is
  `∃ K A B, A ⊆ X ∧ B ⊆ Y ∧ L ≤ 2·2^b·|A| ∧ |Y|·L ≤ 2·|X|·|B| ∧ JoinInput b A.toList B.toList ∧ (∀ x ∈ A, key b s x = K)
  ∧ ∀ x ∈ A, ∀ y ∈ B, JoinPasses b x y`. It does NOT state that A is the full fibre {key = K}, that B is the set of
  columns with K ∩ W(y) = ∅, or that K ∩ W(y) = ∅ on B; "Membership of a selected column tests only K ∩ W(y) = ∅" is a
  description of the proof (`rectangle` builds A, B as these filters), not part of the compiled statement. Nothing the
  record needs is lost: nonemptiness of A and B follows from the two bounds with L > 0, |Y| > 0; residues, the set E and
  K ∩ E = ∅ are inherited from X, Y and K ⊆ H(x).
- D2 (hypothesis the notes leave implicit): `0 < X.card` is redundant (it follows from `hY`, `hL`, `hc`). Harmless.
- D3: no gcd(P, Q) = 1, no 3 ≤ P ≤ b^(1/8−ε): the theorem needs neither (the window identity `family_cube` uses only
  b = PQ, P^(2s) | x, Q^s | y). The notes do not claim them either. This makes the statement more general, not weaker.
- D4 (cosmetic): `key b s x` vs `common b x s` argument order; the bound name `B` in the conclusion is a Finset (the
  notes' C), unrelated to B = b^s, which the Lean text writes `b^s` throughout.

## (a) `rectangle` in ordinary mathematics, read from the Lean text [re-derived]

Data: naturals P, Q, b, s, L, r, t; finite sets X, Y, E of naturals. Hypotheses: b = PQ; b = 10s; s > 0;
r + t ≡ 0 (mod b − 1); |X| > 0; |Y| > 0; L > 0. For every x ∈ X: P^(2s) | x; b^s ≤ 2x; x < b^s (band [1/2, 1) of
x/B, closed below, open above); x ≡ r; H(x) = `leftWord b x s` (first s digits, most significant first, of (xB)², then
of (xB)³) has no repeat; set H(x) ∩ E = ∅. For every y ∈ Y: Q^s | y; y < b^s; y ≡ t; E(y) = `low b y s`
(s low digits of y², then of y³, zeros included) has no repeat; set E(y) = E; no letter of E(y) is in W(y) =
`joinWindow b 0 y`. For every y ∈ Y: #{x ∈ X : set H(x) ∩ set W(y) = ∅} ≥ L. Conclusion: as in D1.
Where used: s > 0 in `band` (rootBound b 2 3 = 2s, 1 < b) and in `JoinInput` (b^(s−1)·2 ≤ b^s); L > 0, |X| > 0, |Y| > 0
in `incidence`. `key` = set of `common`, and `common b x s` is, symbol for symbol, D(x) of Lemma 1.1 of `W3/C4-PROVE.md`
and of C4.38: `commonTop` of (xB)² and (xB + B − 1)², cap s, then the same for the cubes; both endpoints; square
first. `forced_exact` makes it literal: forcedDigits b x y = E(y) ++ common b x s (my code: equality on every selected
pair, 0 failures; the mutant with cubes first differs on 400/400, 120/120, 40/40, 80/80 pairs at the four splits).

## (b) The objects [re-derived]

`Pinned` = lines 15–26, 58–85 of `Basic.lean`, 67–95 and 104–110 of `Statements.lean` of the audit copy
`F6FULL/conj6full-audit/upstream-2c578d2/` in the repository; I compared both whole files with our pinned copies
`Z12/src-df752ab/…/Basic.lean`, `Statements.lean`: byte-identical (`cmp`). `JoinInput b X Y` (lines 104–110): X, Y
without repeats, b^(L−s−1) ≤ x < b^(L−s), y < b^s; here L − s = s. A.toList, B.toList of Finsets have no repeats
(`nodup_toList`); b^(s−1) ≤ x from b^s ≤ 2x and 2·b^(s−1) ≤ b^s (b ≥ 2); x < b^s, y < b^s from the hypotheses: the
reason the proof gives, and correct. `JoinPasses` for every pair of A × B with `JoinInput` is exactly "an all-pass
rectangle on valid lists" (`W3/C4-AP.md` line 30). It is moreover **single-mask** in the sense of C4.32 / item 1 (b):
set D(x) = K on A, x ≡ r on A, set E(y) = E and y ≡ t on B, K ∩ E = ∅, r + t ≡ 0 ∈ R_b (b even). The window in the
hypotheses is W(0, y); `JoinPasses` uses W(x, y); `same_window` (b = PQ, rootLen b = 2s, P^(2s) | x, Q^s | y) bridges
them. My test of the bridge: identical on all pairs tested; it is false for y divisible by Q^(s−1) only (389/400,
112/120, 32/40, 69/80 pairs differ).

## (c) Is it the step C4.38 needs? [re-derived]

Take §4 of `full-heads/NOTES.md`: Y = a largest group of V-suffixes with one set E and one residue t (pigeonhole over
(b − 1)·C(b, 2s) pairs (residue, 2s-set): |Y| = M ≥ V/((b − 1)C(b, 2s)); written, not in Lean); r = −t; X = the grid
rows of class r with x/B ∈ [1/2, 199/200), P^(2s) | x, H(x) repetition-free outside E (|X| = U ≤ C_ε N p(8s) by (1));
L = L₀ = min over y ∈ Y of #{x ∈ X : H(x) ∩ W(y) = ∅}. A row whose H is repetition-free in Z_y = [0, b) ∖ (E ∪ W(y)) is
exactly a row of X with H ∩ W(y) = ∅, so (1) gives L₀ ≥ c_ε N p(7s) (written, conditional on C4.37). Every hypothesis of
`rectangle` then holds: band [1/2, 199/200) ⊂ [1/2, 1), so C4.38's rows satisfy the Lean band (the inclusion goes the
harmless way: Lean proves membership in A_b on the larger band); Q^s | y, y < B, E(y) nodup, E(y) ∩ W(y) = ∅ are the
two tests of V. Conclusion: |A| ≥ L₀/(2·2^b) ≫ N p(7s)/2^b and |B| ≥ M L₀/(2U) ≫ M p(7s)/p(8s) ≥
V p(7s)/((b − 1)C(b, 2s) p(8s)): **display (2) of PR 208, with the factors 2^b, C(b, 2s), b − 1 where §4 has them.**
`rectangle` is the step referee A of PR 208 wrote out as gap 1 (forcedDigits = E ++ D exactly, then `same_window`;
D ∩ W ⊆ K ∩ W = ∅; D nodup and disjoint from E through D ⊑ H), now with the selection and the sizes in one theorem.

## (d) Satisfiable hypotheses: an actual instance [my code]

**Instance** (`inst.out`): b = 60, P = 3, Q = 20 (coprime), s = 6, B = 60^6. Y = {512000000} (= 8·20^6), t = 6, r = 53,
E = set E(y) = {12, 13, 20, 22, 33, 36, 37, 40, 41, 46, 49, 50}, W(y) = [38, 7, 17, 0, 0, 0]. The class r = 53 has 744
multiples of 3^12 in [B/2, B); X = the 16 of them with H(x) nodup and missing E; L = 4 rows with H ∩ W(y) = ∅. Every
hypothesis checked one by one (assertions in `check_instance`). 16 distinct keys (≤ 2^60). Incidence Σ w_K v_K = 7 ≥
|Y|L = 4. Seven keys meet both bounds (L ≤ 2·2^60·|A| and 4 ≤ 2·16·|B|); each gives a 1 × 1 rectangle; `JoinInput`
holds and `JoinPasses` holds on all 7 pairs; **3 of the 7 have H(x) ∩ W(y) ≠ ∅** ({7}, {7}, {38}; the control x =
31733404992 is one of them) while D(x) ∩ W(y) = ∅.
**Survey** (`small.out`; X a random 20,000-row subset where a class has more rows, allowed since X is arbitrary):
instances with L ≥ 1 at (60; 3, 20): 21 groups, 42 selected pairs, 0 pinned failures, 6 lost by the strong test;
(60; 4, 15): 5, 5 pairs, 0 failures; (60; 5, 12): 10, 10, 0; (90; 5, 18) (2·10^5 of 5^9 η sampled): 85, 89, 0, 1 lost.
None at (30; 3, 10) (6 V-suffixes, 19 rows in all, no row in the opposite class passes), (90; 2, 45) (V = 0 of 512),
(90; 9, 10) (1 row in the band: P^(2s) ≈ B/2.6), (120; 8, 15) (sampled η: 701 V-suffixes, no row among 944).
**What small bases do and do not show.** The hypotheses are jointly satisfiable, so the theorem is not vacuous. But the
largest (E, residue) group has ONE suffix at every split computed (as in PR 208's referee B), so |Y| = 1, the column bound
says only B ≠ ∅, and the key bound L ≤ 2^(b+1)|A| is void at every computable size (it binds only for L > 2^(b+1)). The
strength of the two bounds is therefore not exercised by real data; I tested `select_key` on 2,336 random synthetic
incidence instances (with the sharper D = number of keys): 0 failures (`ctrl.out`). At large b the hypotheses come from
(1) and V on paper (C4.38); the small-base data say nothing for or against that regime.
**Mutants (must fail; `mut.out`: selection redone with the mutated test, then the PINNED join on every selected pair):**
- strong test (all of H(x) misses W(y)) demanded of selected pairs: loses 3 of 7 pairs of the instance, 9 of 44 at
  (60; 3, 20) in the survey, all of which pass the pinned join: the strong test is not the pinned condition.
- window from the square instead of the cube: pinned failures 359/396, 100/105, 1638/1664 at (60;3), (60;4), (90;5).
- window at L − 1: 5/28, 3/8, 13/31; at L + 1: 7/40, 4/9, 18/36. (Note: at L − 1 the window identity W(x, y) = W(0, y)
  still holds, 0 failures, since n³ ≡ y³ mod b^(3s) fixes every digit below 3s; at L + 1 it fails 400/400, 120/120,
  40/40, 80/80. So the wrong position is caught by the pinned join, not by the identity.)
- y divisible by Q^(s−1) only: 358/630, 54/99, 13/24 pinned failures.
- square and cube swapped in H, D: invisible to every set-level statement (keys, H ∩ E, H ∩ W are sets); caught by the
  list identity `forced_exact` (all pairs differ, (a)) and by the window mutant above.
Unmutated: 0 pinned failures in 44, 5, 30 pairs.

## (e) `band`, `select_key` in mathematics [re-derived, tested]

`band`: n = xB + y, B ≤ 2x, x < B, y < B ⇒ B² ≤ 2n, n < B² (n ≤ (B − 1)B + B − 1). For k = 2, 3: b^(2sk) ≤ (2n)^k =
2^k n^k ≤ b·n^k (needs 2^k ≤ b, i.e. b ≥ 8: always, b = 10s ≥ 10), and n^k < b^(2sk), so len n^k = 2sk: 4s and 6s,
sum 10s = b. rootBound b 2 3 = ⌊(10s − 2)/5⌋ + 1 = 2s, n < b^(2s). B ≡ 1 (mod b − 1) ⇒ n ≡ x + y ≡ 0; target
b(b − 1)/2 = (b − 1)·5s ≡ 0. No b = 10s, s ≥ 1 is excluded. Tests (`e.out`): s = 1..12, band ends and 50 random
points each: lengths, n < b^(2s), residue, sieve: 0 failures; just below the band (x = B/2 − 1, y = 0) the lengths
still hold except the cube at b = 10 (5 digits, 6s = 6): the lower end is close to tight only at b = 10.
`keys`: each key ⊆ {0, …, b − 1} (digits < b), so at most 2^b keys; my instances: 16 keys, all ⊆ [0, 60).
`select_key`: Σ_y #{x : g x ∩ win y = ∅} = Σ_x v(g x) = Σ_K w_K v_K ≥ |Y|L, Σ w_K ≤ |X|, v_K ≤ |Y|, then `incidence`
with D = 2^b, U = |X|, M = |Y| (PR 208's `Mass.lean`, read: if every K had 2D·w_K < L or 2U·v_K < ML, the sum would be
< ML). The transfer in `rectangle` from H to key is set D ⊆ set H (`common_left`). `masked`: nodup from
E(y) ++ H(x) nodup through the sublist E ++ D ⊑ E ++ H; exclusion from forcedDigits = E ++ D exactly, E ∩ W = ∅,
K ∩ W = ∅; it does not assume H ∩ W(y) = ∅ (confirmed by the instance). Tactic-level validity: the compile report's.

## (f) Scan (rule 5) over `Selected.lean` [read]

Hits: `private` (line 36, `full_length`, a length lemma); `decide` three times: `(2:ℕ) ≠ 0`, `(3:ℕ) ≠ 0` (lines 79–80)
and `0 < 2` for `Nat.mul_div_cancel` (line 84): closed numeral facts. No `#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
`opaque`. Lean not compiled by me.

## (g) The base-60 control with my own code (`ctrl.out`) [re-derived]

(P, Q, s) = (3, 20, 6), x = 31733404992 (3^12 | x, x/B = 0.680157), y = 8·20^6, x + y ≡ 0 (mod 59).
H = [27, 45, 24, 31, 32, 19 | 18, 52, 44, 21, 56, 7]; D = [27, 45, 24, 31, 32 | 18, 52, 44, 21, 56] (5 + 5);
E = [40, 46, 37, 49, 33, 41, 20, 13, 22, 50, 12, 36]; W (low first) = [38, 7, 17, 0, 0, 0] = W(x, y);
forcedDigits = E ++ D; |set(E ++ H)| = 24; H ∩ W = {7}; D ∩ W = ∅; E ∩ W = ∅; `JoinInput` and `JoinPasses` true;
the hypothesis of `join_of_left` (E ++ H misses W) false. All as the notes say. It shows that the distinction D vs H
is real (the pinned join passes a pair the H-test rejects, and the instance of (d) shows this inside a selected
rectangle). It does not show anything about C4.38's regime: b = 60, P = 3 violates P ≤ b^(1/8−ε) and every threshold.

## (h) Kill rules of issue 209 [read, as quoted]

Exact repository declarations: met (the pinned lines, compared above; `JoinInput` verbatim). Only D tested against each
selected window on the prefix side: met (`masked` takes `Disjoint (key …) W`; H enters only the per-column count).
Suffix test explicit: met (`hy`: E nodup, E ∩ W(y) = ∅). Axioms and imports: listed by `reproduce.sh` (read); audit is the
compile report's. Missing steps reported: the notes' "Limits" says what is not formalized. No count for V assumed: met.

## The record

**May state:** "Compiled (Lean, `Lumen.Selected.rectangle`, on the pinned definitions): for b = PQ = 10s, s > 0, finite
X, Y with |Y| ≥ 1, L ≥ 1, residues r + t ≡ 0 (mod b − 1), every x ∈ X with P^(2s) | x, b^s ≤ 2x < 2b^s, x ≡ r, H(x)
repetition-free and missing a set E, every y ∈ Y with Q^s | y, y < b^s, y ≡ t, E(y) repetition-free with set E and
missing W(y), and at least L rows x ∈ X with H(x) ∩ W(y) = ∅ for each y ∈ Y: there are A ⊆ X, C ⊆ Y with constant key
set D(x) on A, L ≤ 2^(b+1)|A|, |Y|L ≤ 2|X||C|, valid `JoinInput` lists, and every pair of A × C passing `JoinPasses`.
This makes gap (3) of C4.38 (the passing of the selected rectangle and its sizes) a compiled step; the count (1) (both
directions), the grouping by residue and set, and V stay written/open as before." Level: contributed, compiled by the
separate agent (its report), read and re-derived here, hypotheses shown satisfiable at b = 60.
**Must not state:** an all-pass rectangle of any size at large b, V > 0 or a bound on V, (1) or the grouping as compiled,
anything about item 1 (b) beyond the level of one step, anything about conjecture 4; nor that small bases exercise the
size bounds (|Y| = 1 there). Item 1 (b) and item 9 of the open list: unchanged except that the selection step of C4.38 is
now compiled.

## What I only read, not re-derived

The tactic proofs (Lean); `incidence`'s Lean proof (its statement re-derived and tested); C4.37 / estimate (1) and the
rest of PR 208 beyond §1 and §4; issue 209 (the assignment's quotation used); `reproduce.sh`, `check.py`.

## My slips

- One clock reading (`date -u`, 23:51:43 UTC) while the detached run was not due, and its one look came at 23:51:53, before
  the due time I had noted (00:05); it had finished.
- `FIRST.md` states "written 23:48 UTC by `date -u`" from a reading taken in the previous call (23:47:45), not the same call.
- Otherwise: Python on ivory only for edits under `nice -n 19 ionice -c3 timeout 20`; nothing under /tmp or /dev/shm;
  busy count 0, read in a call of its own before each of the five M4 runs; memory bound inside the program; no
  tracebacks; nothing of mine left running on the M4 (recorded PID gone) or on ivory.
