# PR 214 (`contrib/lumen/cube-lifts/`), referee B: from the foundations, with my own code

Brief `contrib-checks/BRIEF-CHECK.md`; assignment `ASSIGNMENTS-2026-12-28.md` with lines 9–33 of `ASSIGNMENTS-2026-12-26.md`.
`B/FIRST.md` written 03:27 UTC (`date -u`) before the contribution was read; report written from 03:36 UTC (`date -u`).
Files in `contrib-checks/pr214/B/`: `FIRST.md`; `b214.py` (my transcription of `len`, `dig`, `lowDigits`, `rootLen`,
`rootBound`, A_b, `commonTop`, `forcedDigits`, `joinWindow`, `JoinPasses`, `JoinInput`, and of `leftWord`, `low`,
`common`; no script of the record or of the contributor imported); outputs `window.out`, `lifts.out`, `band.out`,
`prod1.out`, `prod2.out`, `prod3.out`, `examples.out` copied from the second machine. Referee A's files not read.
**Lean not compiled by me.** `check.py`, `reproduce.sh` read, not run. Issue 213 read with `gh issue view` (read only).

## Verdict

**No error, no counterexample, no failing step found. The finite part (§2, §3) is sound and its Lean statements say
what the notes say; the asymptotic result is a sound CONDITIONAL deduction: PROVED, WITH THE GAPS FILLED BELOW, as a
written argument conditional on Input 1 and Input 2, whose unverified parts are named in "What the inputs rest on".**
- No hypothesis nothing satisfies, but one limit: an instance of the hypotheses of `from_counts` cannot be built at any
  computable split (below, (c)); the hypotheses are met only asymptotically, via the two inputs.
- If the two inputs hold, statement (b) of item 1 (any c > 0) and (Q) (any c < 1) follow as the record states them
  (C4-AP §1), at infinitely many bases (point (a)).
- Gaps (none fails): G1 the range check of §4 omits one place where the cofactor enters (O§3.1's interval length; it
  holds); G2 §4 repeats O's "4p^(−i/20)" (should carry the factor 8; immaterial); G3 the reservation of PR 206 referee B
  carries over in a narrower form (§4 lists the range-dependent places; nobody has re-derived O§4–§6 from the start
  above R = p⁷). Slips: weight bound 9^i (4^i holds); none changes a conclusion.

## (g) Tests (my programs; second machine, one process at a time)

What small splits can show: the identities, the digit-by-digit lift, the band and sieve, single-pair products. What
they cannot show: the counts (1), (7), (8): every computable split is far outside p^(7+δ) ≤ Q (and p ≥ 5 is forced, below).
- **Window formula (4)** (`window.out`): joinWindow(x, Q^s η) = lowDigits(⌊y³/B²⌋ + Q^s·3η²·h, s), and the low lists of
  n², n³ equal those of y², at t ∈ {0, 1, η+h+1, first t in the band}. Exhaustive over all η, h < p^s at (p, Q) = (5, 6),
  (5, 8), (2, 15), (2, 25), (3, 10) (15,625; 390,625; 64; 1,024; 729 pairs); 20,000 random pairs at (5, 12) and (7, 10):
  **0 failures** in 1,778,616 tests, low lists 0 failures. **Mutants (must fail, and do), pairs failing:** Q^(s−1) in the
  shift term 12,844/15,625, 381,774/390,625, 19,872/20,000, 19,994/20,000; Q^(s+1) 12,000/15,625, 372,000/390,625, …;
  no factor 3: 14,400/15,625, 372,000/390,625, 19,811/20,000; window read at position 2s+1: 15,604/15,625,
  390,312/390,625, 19,999/20,000, 20,000/20,000; shift dropped (h = 0 formula for h ≠ 0): 14,400, 372,000. (At (3, 10)
  Q^(s+1) does not fail: 3·(Q − 1) = 27 = p^s there; degenerate, p = 3 is excluded by (3η², p) = 1.)
- **The lift (5)** (`lifts.out`, DFS over the base-p digits of h, digit j read from h mod p^(j+1)): every capped
  admissible η at (5, 6), (5, 8) (all η), (5, 12), (7, 10) (300 sampled each): min #good h = 43, 158, 2,235, 106,080
  against k^s = 27, 81, 729, 16,384; **min number of children per node = 3, 3, 3, 4 = k exactly** (the bound of
  `children` is attained). Totals and per-shift column counts agree with `check.py`'s rows exactly ((5, 6): 40, 43,
  2,612, 22, 30; (5, 8): 136, 158, 34,811, 58, 71), computed independently. **Mutant: cap removed** (η with E nodup,
  p ∤ 3η, some bin over ⌊p/2⌋): min children per node 1, 1, 1, 2 < k at all four splits, and at (5, 8) one η has 67 < 81
  good shifts: (5) fails without the cap, as it must.
- **Band, sieve, domain** (`band.out`): random translated rows x = p^s h + p^(2s) t with B ≤ 2x < 2B, x ≡ −y (mod b−1),
  y = Q^s η: n ∈ A_b (pinned) and JoinInput hold in 3,000/3,000 at (5, 12), (2, 25); 272/272 at (7, 10); 267/267 at (5, 8).
- **Products** (`prod1-3.out`): the contribution's recipe (shift, label fibre (y mod b−1, set E, set W), rows in class −t
  with leftWord nodup and missing E ∪ W, fibre of set D), every pair checked by my pinned `JoinPasses`:
  (5, 8), all 625 shifts: best product 1 × 1 at h = 1 (η = 72, x = 1,953,750): all-pass, JoinInput, one key, one low set,
  one window set = W, residues 6 + 33 ≡ 0, K, E, W pairwise disjoint. **At h = 0 the same column's window meets E**; the
  one h = 0 row of that class fails with it. (5, 12), 2,501 shifts incl. h = 0: best product 1 × 1 (found at h = 0;
  passes all checks). Good columns: at h = 0 58 resp. 453, mean over shifts 55.7 resp. 397.5, the averaging bound
  |S|k^s/p^s = 17.6 resp. 70.6: at these sizes h = 0 is not worse than average; nothing is concluded about V.
  The contributor's two examples (b = 30: η = 82, h = 53, x = 22,250; b = 40: η = 49, h = 260, x = 1,334,375) pass under
  my code, with the windows the notes print (`examples.out`).
- **An instance of `from_counts`: not buildable at computable splits.** p = 2 (or any p < 5) is excluded by the cap: the
  units digits of y² and y³ are both ≡ 0 (mod Q) (Q² | y²), so bin 0 always holds two letters and (3) needs ⌊p/2⌋ ≥ 2
  (`prod1/2.out`: 0 admissible η at (2, 15), (2, 25)). For p ≥ 5 at b = 10s the grid has (Q/p)^s/(2(b−1)) rows per
  shift and class, against a pass probability ≈ e^(−s): `prefixCount` (rows for EVERY h < p^s) fails at (5, 8) (shifts
  with 0 rows) and is out of reach where it could hold (s ≥ 16 at p = 5: 5^16 shifts). So the hypotheses are satisfiable
  only in the asymptotic regime, through the inputs. The local pieces (`window`, `children`, `count`, `through_window`,
  `passes`) were each tested above on exact data.

## (d) §4, Input 1 with the cap [re-derived where the range enters]

What is used: the retained support of O = C4.36 (prefixes with 2i distinct nonzero digits and at most ⌊p/2⌋ letters in
every offset bin mod R, O lines 70–82: the cap counts the letters of BOTH words in a bin), at R = Q ∈ [p^(7+δ), p^(15/2)],
with n₀ = 800, h₀ = 801, m = ⌊i/100⌋ unchanged. O's displayed theorem covers R ≤ p⁷ and does not state the cap; both PR 204
reports confirm that the cap is part of the retained set ("mass is lost exactly at the cap"), so "capped" is O's own
support, not a new condition. Both PR 204 reports: R ≥ p⁶ unused, only R ≤ p⁷ (b ≤ p⁸) and gcd(p, R) = 1 enter.
Places where b ≤ p⁸ enters (PR 204 A (c)–(g), B (c)–(g); PR 206 A (b)), recomputed at b ≤ p^(17/2):
- O§3.1 boxes: b^(2m) ≤ p^(17m); per-box (i log p)²(p^(−⌊i/4⌋) + p^(m−⌊i/2⌋+⌊i/4⌋)): exponents 0.17i − 0.25i = −0.08i and
  0.18i − 0.25i = −0.07i, both < −i/20 for large i (the notes: −0.07i). ✓
- O§3.1 interval length (not in the notes' list, **G1**): N/b^m with b^m ≤ p^(0.085i) gives ≥ p^(0.905i) > 1 (O had 0.92i). ✓
- O§3.2: needs i ≥ 160,600, range-free; the notes write (4p^(−i/20) + p^(l−m))^(1/2): PR 204 A's slip (factor 8), **G2**. ✓
- O§4: next digit with v ≥ 9 left: (p^(v−1)/Q + 1)/(p^v/Q − 1) with p^(v−1)/Q ≥ p^(1/2): O(1/p) ✓ (O had ≥ p).
  Top strings: Qb^80 ≤ p^(7.5+680) = p^687.5, Qb^8 ≤ p^75.5 (exact); margins p^112.5 and p^4.5, so ≤ 3/b^t ✓ (O: p^153, p^9).
  Last offset relative error O(Q/p^800) ✓; number of tests ≤ 3Q^801 = p^(O(1)) ✓.
- O§5: a final letter hits a given digit with probability O(1/(Qp)) = O(1/b) ✓; constants depend on n₀ only (unchanged).
- O§6–§7: growth exp(O(s(1 + log p)/b)) = p^(O(1)) (s/b = 1/10) ✓; steps s ≤ p^(8.5)/10 ≤ p⁹ ✓.
- (7): weights ∏ p^(k_c)/(m_c)_(k_c) with k_c ≤ ⌊p/2⌋: each factor ≤ p/(p − ⌊p/2⌋) < 2, so ≤ 4^i (the notes: 9^i, true).
  #retained ≥ ν_s1·p^(s−1)/max weight ≥ p^(s−1)/(2·9^s). η = Q^(−s)u with u ≡ 2 (mod p) is a unit; p > 3 gives (3η², p) = 1. ✓
- "Same block sizes": yes; this is narrower than PR 206 NOTES §2.1 (which changed n, m with A) and does not rely on it.
**What stays unverified (G3):** that O§4–§6 use R ≤ p⁷ nowhere else. I checked every place named in the four reports and
in §4; I did not re-derive O§4–§6 from the start at R > p⁷ (neither did PR 206's referees; its referee B made the same
reservation). The constants of O's potential depend on n₀ only, which is unchanged here: this is the residual risk.

## (e) §5, Input 2 on every translate [re-derived]

- The grid: x ≡ p^s h (mod p^(2s)), x ≡ r (mod b−1) (coprime moduli, p | b), x = x₀ + (b−1)p^(2s)j, so t = x/B =
  (j + ξ)/N with N = B/((b−1)p^(2s)), ξ = x₀/((b−1)p^(2s)) ∈ [0, 1). Exact.
- TRANSFER §1 is stated for arbitrary real 0 ≤ ξ < 1 and real N; both PR 206 referees re-derived §1–§4 "uniformly"
  (A (f): uniform in the class because TRANSFER is uniform in ξ; B (c), (f): uniform in Z and ξ). No step they recorded
  uses the form ρ/(b−1) of ξ (the j-sums are over intervals; the offset enters only through the endpoints). C4.38 §2 is a
  continuous-measure start; its passage to the grid at depth T (O(b^T) intervals, O(1) points each, |I|N + O(1) points)
  is offset-free (C4.38 §3 last paragraph; re-derived). So the only change on a translate is ξ, which TRANSFER allows.
  The band and alphabet changes are those of C4.38 §3, checked by both PR 208 referees.
- P = p ≤ b^(1/8−ε) with ε = 1/8 − 1/(8+δ) = δ/(8(8+δ)); N = b^(s(1−2log_b p))/(b−1) ≥ b^((3/4+ε)s) eventually
  (1 − 2/(8+δ) = 3/4 + 2ε). ✓ Alphabet Z = [b] ∖ (E_η ∪ W_η(h)), |E ∪ W| ≤ 3s, z ≥ 7s ✓; (z)_(2s)/b^(2s) ≥ (1/2)^(2s) = 4^(−s) ✓.
- **Order of choices**: S (Input 1, independent of h) → h maximising the good columns (pigeonhole cost p^s/k^s ≤ 2^s,
  paid in (6)) → a label fibre (y mod b−1, E, W) (cost ≤ b·4^b, paid) → representative a → Z from (E_a, W_a(h)) →
  rows at (h, class −Q^s a, Z) by Input 2 → fibre of set D (cost 2^b, paid). Input 2 is needed uniformly in h, η, Z,
  class (C4.38's constants are uniform in Z and class; uniform in ξ as above): nothing is averaged over h and then used at
  one h. **h = 0 is nowhere used**: it may be the maximiser or not; no statement about V (item 9) is made.
- Rows obtained for the representative work for every column of the fibre: they depend on (h, r, E, W) only, and (4)
  makes the window of every pair the column's W_η(h), independent of t. ✓

## (a) The statement against item 1 (b) and (Q) [re-derived]

(b) (C4-AP §1): single-mask all-pass rectangle on valid lists with sides ≥ 2^(cb), infinitely many b: H ∩ G = ∅, r₁ + r₂ ∈
R_b, set D(x) = H and x ≡ r₁ on X, set E(y) = G and y ≡ r₂ on Y. `from_counts` gives exactly these (K ∩ E = ∅; r + t ≡ 0,
and 0 ∈ R_b since b is even: b(b−1)/2 = (b/2)(b−1)), plus K ∩ W = E ∩ W = ∅ and one window set. Valid lists: band gives
b^(s−1) ≤ x < b^s; y = Q^s η < Q^s p^s = B. Sizes: (6)–(8) give |X| ≥ L/2^b ≥ c_δ N 4^(−s) 2^(−10s) − 1 and |Y| ≥
|S| k^s/(p^s b 4^b) ≥ p^s · (2p·18^s·b·4^(10s))^(−1) = p^s e^(−O(s)) (p·b ≤ b² = e^(o(s))). With log_b p → 1/(8+δ):
|Y| = b^((1/(8+δ) − o(1))s), |X| = b^((1 − 2/(8+δ) − o(1))s) ≥ b^((3/4)s). b^(κs) = 2^((κ/10) b log₂ b) ≥ 2^(cb) for every c once
log₂ b ≥ 10c/κ: so (b) for every c > 0, and (Q) for every c < 1 (2^(b^c) ≤ b^(κs) eventually). "Every κ < 1/8": for given
κ choose δ < 1/κ − 8 (thresholds then depend on δ). Bases: Q the least multiple of 10 ≥ p^(7+δ) not divisible by p,
Q ≤ p^(7+δ) + 20 ≤ p^(15/2); log_b p = 1/(8+δ) + o(1). ✓ (The statement holds for every Q in the range, 10 | pQ, p ∤ Q.)

## (b) §2, the window under the shift [re-derived; FIRST.md before reading]

n³ = x³B³ + 3x²yB² + 3xy²B + y³; p^(4s)Q^(3s) | x²yB²; 3xy²B = 3Q^(3s)p^(2s)η²h + 3B³η²t. So n³ ≡ y³ + B²·Q^s·3η²·h (mod B³):
digits 2s..3s−1 are the low s digits of ⌊y³/B²⌋ + Q^s·3η²·h (y³ = B²⌊y³/B²⌋ + (y³ mod B²), the carry kept in the
quotient), independent of t; low digits of n², n³ are those of y², y³. Extending h by p^i z adds b^i·Q^(s−i)·3η²·z (i < s):
digits below i unchanged, digit i moves by a multiple of Q (same bin mod Q) and injectively in z mod p (p ∤ 3ηQ). With
(3), at least p − ⌊p/2⌋ children per node; induction gives (5). My `FIRST.md` derivation is the same. Lean beside it:
`window` (identity mod b^(3s), then `dig_eq`), `step` (the exact digit after extension), `children` (≥ p − p/2 children
under `cap`, for i < s, p coprime to Q and to C), `count` ((p − p/2)^i ≤ |rows i|), `through_window` ((5) for the whole
window, with `win` = lowDigits(start + Q^s·3η²·h, s)): each states what the notes say. The tests above confirm all of it.

## (c) §3 and the Lean statements [re-derived from the Lean text]

- `from_counts`: naturals p, Q, b, s, L; b = pQ, b = 10s, s > 0, p > 0, gcd(p, Q) = 1; S nonempty finite with every η
  admissible (η < p^s, gcd(p, 3η²) = 1, low(Q^s η) nodup, cap: each class mod Q has ≤ ⌊p/2⌋ letters of its set); L > 0;
  `prefixCount`: for EVERY h < p^s and η ∈ S there are r with r + Q^s η ≡ 0 (mod b−1) and a set X, |X| ≥ L, of x with
  x = p^s h + p^(2s) t, b^s ≤ 2x < 2b^s, x ≡ r, leftWord(x) nodup and disjoint from set low(Q^s η) and from set win(η, h).
  Conclusion: X, Y, K, E, W, r, t with X, Y nonempty, L ≤ 2^b|X|, |S|(p − p/2)^s ≤ p^s·b·2^b·2^b·|Y|, `JoinInput b X Y`,
  r + t ≡ 0, K, E, W pairwise disjoint, key(x) = K and x ≡ r on X, set low(y) = E and y ≡ t on Y, and every pair
  `JoinPasses` with window set W. This is (6) and §1's "every pair … three sets pairwise disjoint" word for word.
- Inputs vs hypotheses: Input 1 gives S (admissible = O's retained support, with the cap); Input 2 gives `prefixCount`
  (leftWord = H(x), "repetition-free in Z" = nodup and disjoint from E ∪ W; band [1/2, 199/200) ⊂ [1/2, 1)). Quantifier
  order inside the proof: `columns` fixes one shift, then one label (`bucket`, `label_count` ≤ b·4^b), then
  `prefixCount` at (h, a), then one key (`bucket`, `keys` ≤ 2^b): one shift, then one suffix label, then one common mask,
  as asked. `prefixCount` demands rows at every h, more than the proof uses (only h*), but exactly what Input 2 gives.
- Pinned objects: `JoinPasses`, `JoinInput`, `joinWindow`, `forcedDigits` through `Pinned` (the modules of PR 208/210;
  their byte identity with our pinned copies is in those reports, not rechecked by me). p need not be prime in Lean.
- **Scan of rule 5** over the three files: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
  `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, no `decide`. One
  `instance` (Decidable for `good`, Pick.lean line 26, by `infer_instance`), benign. Imports: `Selected`,
  `Mathlib.Data.Finset.Prod`. **Lean not compiled by me**; axioms not checked by me (the notes report the three standard).
- Not carried by Lean: §4, §5, §6 (the counts and sizes), as the notes say.

## (f) §6, §7 and the scripts

§6 re-derived in (a). `check.py` (read): its rows and examples are reproduced by my independent code (above); it imports
the record's `W3/c4a/pinned.py`; its examples lie outside the band only at t = 0 (identity test), its join examples in the
band. `reproduce.sh` (read): pins a commit, may run `lake exe cache get` when asked; not run.

## (h) Kill rules of issue 213 (read only)

Pinned join with all s window positions and full common heads: met (the window is the full `joinWindow`; D(x) is the
actual `commonTop` pair, fibred by set). Both sides exponential on one pair of masks and residues: met, conditionally.
One common translate for the whole product: met (x ≡ p^s h for one h; the issue's "x ≡ a mod p^(2s)" is used with
a = p^s h only). Translated grid estimate and every conditioning cost justified: met in writing ((e); costs 2^s, b·4^b,
2^b). Dependencies isolated: met (§4, §5). No claim about V or conjecture 4: met.

## What the inputs rest on that no report has verified

- Input 1: C4.36's internal estimates at p⁷ < Q ≤ p^(15/2) beyond the listed places (G3: O§4–§6 not re-derived from the
  start above R = p⁷ by anyone; the places named in the reports and in §4 are re-derived here); and C4.36 itself is
  written, checked twice, ineffective (p₀ ≈ exp(0.4·e^1800) on its constants).
- Input 2: TRANSFER (5) of C4.37 (re-derived by both PR 206 referees on [1/2, 3/4), z ≥ 3b/4, arbitrary ξ in its
  statement) with the band and alphabet changes of C4.38 (checked by both PR 208 referees); the translate adds only ξ,
  checked here. C4.37's outline-checked part (its NOTES §2.1) is NOT used by this chain.

## The record

**May state:** "Conditional on (i) the low-word estimates of C4.36 with the cap kept, at cofactors p^(7+δ) ≤ Q ≤ p^(15/2)
(the places where the range enters re-derived by referee B; O§4–§6 not re-derived from the start above p⁷) and (ii) the
prefix count of C4.38 on the translated grid x ≡ p^s h (mod p^(2s)) (via TRANSFER of C4.37, which allows any offset):
for every 0 < δ ≤ 1/4, every sufficiently large prime p (ineffective) and every Q in that range with 10 | pQ, p ∤ Q,
there is a single-mask all-pass rectangle on valid lists (one shift h, one common mask, one low set, one window set,
residues r + t ≡ 0) with |X| ≥ B/((b−1)p^(2s))·e^(−O_δ(s)) and |Y| ≥ p^s e^(−O(s)); hence, conditionally, item 1 (b)
(every c > 0) and (Q) (every c < 1) at infinitely many bases, sides b^(κs) for every κ < 1/8." Level: written,
contributed; referee B rebuilt it and tested its identities; the finite implication from the two counts is in Lean
(compile: separate report).
**Must not state:** (b) or (Q) unconditionally; that C4.36 as recorded covers Q > p⁷ or states the cap; anything on V at
h = 0 (item 9 stays open), on (X) (item 8), on conjecture 4, a sampler, Proposition E or a hardness consequence; an
explicit or computable base (none exists: p ≥ 5 forced by the cap, regime far beyond computation); that §4–§6 are in Lean.
**Items:** 1 (b) and (Q): from open to "follows conditionally on (i), (ii)" (pending referee A); 8, 9 unchanged; the route
to Proposition E gains the progression (used by PR 216), not a sampler.

## What I re-derived, what I only read

Re-derived: §2 (my FIRST.md), §3 (from the Lean text), §5 and §6 in full, §4 at every place where the range enters, (a).
Only read: C4.36's internal estimates themselves (relying on the PR 204 reports), TRANSFER (PR 206 reports), C4.38 §2–§3
(PR 208 reports); the Lean proofs beyond statements; elaboration and axioms (compile agent).

## My slips

- On ivory: two short Python edits of my own script (string replacement, under a second) ran without `nice`, `ionice`
  and `timeout 20`. No other computation on ivory.
- On the second machine: no memory cap enforced by the OS (only the script's RSS check at checkpoints, 2.5 GB); runs in
  the foreground, each after a busy count read in its own call (0, 0, 0, 0, 0, 1); one small example check ran inline.
Nothing of mine is left running on ivory or on the second machine.
