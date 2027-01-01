# Pull request 338 (`grid-rows`, claim 337): check by referee A

Lean not compiled by me. I read the six modules of `contrib/lumen/grid-rows/` line by line, with the
recorded statements they use, and recomputed the controls and the grid facts with my own exact programs
(files in `contrib-checks/pr338/A/`). `FIRST.md` there was written before I read the Lean proofs.

## Verdicts

| End statement | Verdict |
|---|---|
| `input_two` (b = pQ = 10s, s > 0, any S, `lowerCount b s L (density b p s)` ⇒ `prefixCount p Q b s L S`) | PROVED AS STATED, conditional; limit below |
| `rectangle` (`from_counts` of C4.41 with `prefixCount` replaced by the lower count) | PROVED AS STATED, conditional; limit below |
| the 17 generic lemmas (`stride_pos` … `rows`, `alphabet`) | PROVED AS STATED, each on its own hypotheses |

**Named limit (point (h)).** The hypothesis `lowerCount b s L (density b p s)` with L ≥ 1 is FALSE at
every (b, p) with p > 1 that I examined, 63 of the 70 pairs b = 10s ≤ 100, p | b, p > 1: by size alone
(some ξ leaves `wide` empty, or at most 3s points) or by an explicit exact witness (ξ, Z) with no good
point. Those 63 include every p > 1 at b = 20, 30, 40, 50. Not examined: p = 2 at b = 60 to 100, p = 3 at
b = 90, p = 4 at b = 100. At p = 1 (allowed; h = 0 only) it fails at b = 20 and is undecided at b = 30, 40.
No size where it holds is known; nothing shows it cannot hold at large b. So the theorem says nothing at
any size within reach, and at L = 0 it is trivial (`prefixCount` with L = 0 holds with X = ∅). This is a
limit, not an error: no hypothesis is shown unsatisfiable.

No error, no gap, no counterexample, no difference between a Lean statement and C4.41 §5's text beyond
those listed under question 7. The contribution is what its notes say: the arithmetic and digit passage of
C4.41 §5 from a lower count of C4.97 events on the shifted grid over [1/2, 199/200) to `prefixCount`,
with the lower count a HYPOTHESIS.

## The statements as I read them (namespace `Lumen.GridRows`)

- `stride b p s = (b−1)·p^(2s)` (ℕ, truncated subtraction; b > 1 wherever used). `density b p s =
  b^s/stride` in ℝ (division by zero only if stride = 0, excluded by `stride_pos`: 1 < b, 0 < p).
- `wide N ξ = Finset.Ico ⌈N/2 − ξ⌉ ⌈199N/200 − ξ⌉` ⊆ ℤ. `good b s Z N ξ` = those j with
  `Lumen.UniformTransfer.event b s Z (Lumen.NearVertex.sample ξ N j)`, sample = (j + ξ)/N.
- `lowerCount b s L N`: ∀ Z ⊆ range b, 7s ≤ #Z → ∀ ξ : ℝ, 0 ≤ ξ → ξ < 1 → L ≤ #(good b s Z N ξ).
  (The assignment omits `Z ⊆ range b`; it is there. Without it the hypothesis would be false for L ≥ 1 at
  every size, Z = {b, …, b+7s−1}: I checked this first; it does not arise.)
- `liftRow a D i = a + D·i.toNat`; `headBlock b x s k = ((Nat.digits b ((x·b^s)^k)).reverse).take s`.
- `input_two`: (hb : b = p*Q) (hb' : b = 10*s) (hs : 0 < s) (S : Finset ℕ) (hc : lowerCount b s L
  (density b p s)) : prefixCount p Q b s L S. No coprimality, no admissibility, no L > 0.
- `rectangle`: the hypotheses of `Lumen.Cube.from_counts` minus `0 < p` (derived from b = pQ = 10s > 0),
  with `prefixCount p Q b s L S` replaced by `lowerCount b s L (density b p s)`; the conclusion is
  character for character that of `from_counts` (checked by `diff` of the two sources: identical).

## The nine questions

**1. Proved as stated?** Yes, by reading every step (Lean's acceptance is the compile's question).
- `opposite`: r = ((b−1)y − y) mod (b−1) < b−1, r + y ≡ 0: correct; it is the least residue of −y, as in
  C4.41 §5. `origin`: gcd(b, b−1) = 1, p | b ⇒ gcd(p, b−1) = 1 ⇒ gcd(p^(2s), b−1) = 1 (PROVED, not assumed);
  `Nat.chineseRemainder` gives a < (b−1)p^(2s) with a ≡ r (b−1), a ≡ p^s h (p^(2s)); for every n,
  a + Dn ≡ a mod D, so ≡ p^s h mod p^(2s) and ≥ p^s h (since p^s h < p^(2s), the least element of that class
  that is ≥ 0 is p^s h itself), hence = p^s h + p^(2s) m with m ∈ ℕ; and ≡ r mod (b−1). Correct.
- `mem_wide`: ⌈u⌉ ≤ i ⇔ u ≤ i and i < ⌈v⌉ ⇔ i < v; with N > 0 this is 1/2 ≤ (i+ξ)/N < 199/200. Both
  endpoint conventions as in C4.41 §5 (closed at 1/2, open at 199/200).
- `nonneg`: i + ξ ≥ N/2 > 0 and ξ < 1 ⇒ i > −1. Needs only N > 0, ξ < 1. So `toNat` never truncates on
  `wide`; `lift_inj` (D > 0) is injectivity on `wide`; `lift_eq`: (i + a/D)/(b^s/D) = (a + Di)/b^s.
- `bounds`: 1/2 ≤ x/b^s < 199/200 ⇒ b^s ≤ 2x ∧ x < b^s. Correct.
- `length_power` (1 < b, 0 < k, 2^k ≤ b, b^s ≤ 2x, x < b^s): x b^s < b^(2s) gives (x b^s)^k < b^(2sk);
  b^(2s) ≤ 2x b^s gives b^(2sk) ≤ 2^k (x b^s)^k ≤ b (x b^s)^k < b·b^len, so 2sk < len + 1. Length = 2sk.
  `scale_power`: ⌊b^(2sk)(x/b^s)^k⌋ = (x b^s)^k exactly. `leading`: C4.97's `place` with i = 2sk and
  index 2sk−1−j gives digit number 2sk−1−j from the right of (x b^s)^k, which is entry j of the reversed
  list, and equals `letter b j ((x/b^s)^k)`, the (j+1)-th fractional digit by floors. Correct; leading
  zeros cannot occur because the length is full (t² ≥ 1/4 ≥ 1/b, t³ ≥ 1/8 ≥ 1/b).
- `word_mem`, `clean_word`: each of the 2s values `written b s t i` = letter (s−1−⌊i/2⌋) of t² or t³
  occurs in `leftWord` (which is headBlock 2 ++ headBlock 3 by definition). By C4.97's `event_iff` (needs
  only b ≠ 0, t ≥ 0) the event gives #letters = 2s and letters ⊆ Z; letters ⊆ toFinset(leftWord), whose
  card ≤ length = 2s, so they are equal: leftWord is Nodup and its set ⊆ Z. The interlacing and reversal
  of `written` cost nothing since only the SET is compared. Repeated digits make the event false and the
  row false alike; nothing is dropped.
- `rows`: X = image of `good` under liftRow; #X = #good by injectivity on wide; each element satisfies all
  seven clauses of `Lumen.Cube.row` with the given E, W, using only Z ∩ E = Z ∩ W = ∅. No disjointness of
  E and W is assumed.
- `alphabet`: #(range b \ (E ∪ W)) ≥ b − #E − #W ≥ 10s − 3s. `input_two`: #E ≤ 2s, #W ≤ s from the
  lengths of `Niceness.lowDigits` (s each; the compile confirms `simp` closes it), Z = range b \ (E ∪ W),
  then `rows` with r from `opposite`. Every h < p^s, every η ∈ S (η's membership is not even used).
- `rectangle` = `from_counts` ∘ `input_two`. Correct.

**2. The record's object?** Yes. I = [1/2, 199/200), M = p^(2s), step (b−1)M, N = B/((b−1)M) real,
r = least residue of −Q^s η, x₀ = least CRT solution, ξ = x₀/((b−1)M) ∈ [0, 1): all as in C4.41 §5 (lines
269–283). The event is C4.97's `event` verbatim (the record's: first s fractional digits of t², t³ by
floors, 2s pairwise distinct, all in Z, leading zeros kept); sample = (j + ξ)/N is C4.97's grid. E, W are
C4.41's `low b (Q^s η) s` and `win b Q s η h` as finite sets; the row is C4.41's `row` unchanged.

**3. Hypotheses, jointly satisfiable?** `input_two`: b = pQ, b = 10s, 0 < s, and `lowerCount`. The first
three hold together (e.g. p = 2, Q = 5s). `lowerCount` with L = 0 holds always (vacuous content).
With L ≥ 1: see point (h) below: false at every reachable size tried; unknown beyond. What C4.41 §5 (1)
and (2) would deliver is exactly this shape: a count ≥ c_δ N (7s)_(2s)/b^(2s), uniformly in every real
shift and every Z ⊆ [0, b) with ≥ 7s digits, "eventually" in b. `lowerCount` asks the same at one b, for
ξ ∈ [0, 1) only (less than the record's "uniformly in the grid shift", which is harmless: only the
ξ = x₀/D of `origin` is used). So neither more nor less than §5 (1)–(2), at a fixed b. `rectangle` adds
from_counts' own hypotheses (p coprime to Q, S nonempty, every η ∈ S admissible, 0 < L), unchanged.

**4. Constants.** 7s = 10s − 2s − s (`alphabet`); 199/200 and 1/2 (the band); 2^k ≤ b with k = 2, 3,
met from b ≥ 8, used only for full lengths; the costs 2^b and p^s b 4^b of `rectangle` are from_counts'.
No other constant. Mutants in the section below.

**5. Rules of claim 337.** (i) Loses rows: no, the map is injective, and by my enumeration a bijection
onto the rows of the translate in the band (both directions, every h and r, six (p, Q)). (ii) Assumes
h = 0: no, ∀ h < p^s. (iii) Changes an endpoint convention: no. (iv) Drops a leading or repeated digit:
no (full lengths proved; repeats make both sides false). (v) Assumes stable endpoints: no
(`event` is the ordinary event, floors at terminations; none of C4.97's stable statements is used).
(vi) Requires disjoint masks before selection: no (only Z ∩ (E ∪ W) = ∅; disjointness E ∩ W first
appears inside `from_counts`). (vii) Replacement join predicate: no, `from_counts`'s conclusion verbatim.
Tests asked (CRT vs enumeration, nonzero shifts, endpoints, overlaps, bad residue, digit order): present
in `check.py` and reproduced independently (question 6). All met.

**6. Controls.** `own_controls.py` (mine, from the Lean definitions, not from `check.py`), output
`own_controls.out`: for (p, Q) = (2,5), (5,2), (2,10), (5,4), (2,15), (3,10), every h < p^s, every
r < b−1: the wide grid at ξ = a/D lifts onto exactly the x of the band in the class (assert, both ways);
for every x of the band lengths 2sk and leftWord = the floor letters of t², t³; for every h, η < p^s the
good j lift onto exactly the x satisfying C4.41's `row`. Counts, against the notes: grid points 2,227
(2,227); left edge hit 4 (4); right edge hit 1 (1); words with a zero 309 (309); with a repeat 872 (872);
reversed blocks differ 2,220 (2,220); successor residue changes the row list 1,012 (1,012); mask tests
1,463 (1,463); overlapping masks on a nonempty grid 262 (262); successes 193 (193), on h ≠ 0 172 (172).
All agree. (Notes' wording "reversing each block ... failed 2,220 times" means the reversed list differs
from the true one at 2,220 points: a digit-order control, as I read it.)

**7. Differences from C4.41 §5.** (a) ξ ∈ [0, 1) in place of every real shift: narrower demand, harmless.
(b) The record's L = ⌊c_δ N 4^(−s)⌋ > 0 and its choice of sizes (§5 (3)) are not here: L is free.
(c) The record's "uniform start" and "transfer" ((1), (2)) are the hypothesis, not proved. (d) explicit:
b ≥ 8 is what the full lengths need (b = 10s ≥ 10 always). No error.

**8. What the record may state.** "In Lean (contributed, pull request 338; compiled here unmodified if
the compile is clean): for naturals b = pQ = 10s with s > 0, any L and any finite S, if for every
Z ⊆ {0,…,b−1} with #Z ≥ 7s and every real ξ ∈ [0,1) at least L integers j have (j+ξ)/N ∈ [1/2, 199/200)
and satisfy C4.97's event at depth s, N = b^s/((b−1)p^(2s)), then C4.41's `prefixCount p Q b s L S`
holds, and with C4.41's hypotheses (p ⊥ Q, S nonempty and admissible, L > 0) the conclusion of
`from_counts`." It must NOT state that the lower count is proved, that it holds at any base (it fails at
every size I reached), that C4.41 §5 (1), (2) or (3) is in Lean, that input 2, (b), (Q) or the full count
of heads is in Lean, or anything about conjecture 4, which is OPEN.

**9. Anything to stop the recording?** No, with the limit (h) said in the entry.

## Points (a) to (j)

- (a) Grid: see question 1. `origin` solves x ≡ p^s h (mod p^(2s)), x ≡ r (mod b−1) with the least
  solution a < D; coprimality proved from p | b. `opposite` is C4.41's r. Sound.
- (b) `wide` and `mem_wide`: sound; negative j impossible (`nonneg`); `sample` is C4.97's point; N real,
  nothing needs N whole (every use is through `mem_wide` and `lift_eq` in ℝ).
- (c) `liftRow`, `nonneg`, `lift_inj`, `lift_eq`, `bounds`: sound; no lost rows.
- (d) `headBlock`: digit order reversed once in `headBlock`, once in `place`'s index 2sk−1−j; consistent
  (checked on all band x of the six grids). 2^k ≤ b enters only `length_power`.
- (e) `word_size`, `word_mem`, `clean_word`, `rows`: E = low b (Q^s η) s, W = win b Q s η h made finite
  sets in `input_two`; #E ≤ 2s, #W ≤ s PROVED here (list lengths of `lowDigits`), not in C4.41, not assumed.
- (f) `input_two` against `prefixCount` word for word: ∀ h < p^s, ∀ η ∈ S, ∃ r X, r + Q^s η ≡ 0
  [MOD b−1], L ≤ #X, ∀ x ∈ X, row p b s h r (low …).toFinset (win …).toFinset x. Exactly delivered.
- (g) `rectangle`: hypotheses and conclusion as stated above (diff: only `0 < p` dropped and the count
  replaced).
- (h) SEE THE SECTION BELOW.
- (i) Of C4.97: the definitions `event`, `written`, `letters`, `full` and the lemmas `event_iff`
  (b ≠ 0, t ≥ 0), `read_eq` (t ≥ 0), `place` (0 < b, x ≥ 0, k < i); of C4.83 the definition `letter`; of
  C4.76 (`near-vertex`) the grid point `sample`. None of C4.97's end statements (`bound`, `uniform`; printed only by the
  contributor's audit file) is used; neither [1/2, 3/4) nor 4#Z ≥ 3b enters any statement here.
- (j) Rules: question 5; controls: question 6.

## Point (h): can `lowerCount b s L (density b p s)` hold with L ≥ 1?

What it asks for (L ≥ 1): for EVERY Z ⊆ [0, b) with #Z ≥ 7s and EVERY real ξ ∈ [0, 1), some j in `wide`
whose 2s letters are distinct and lie in Z. To refute it, one (ξ, Z) with no good point is enough: drop at
most 3s letters so that the letter set of every nodup point of `wide` loses at least one of them (a
hitting set). Points with a repeated letter are never good.

- **By size** (`table_h.py`, `table_h.out`, exact rationals): `wide` has ⌈99N/200⌉ or fewer points, and
  its interval [N/2 − ξ, 199N/200 − ξ) slides over a full period as ξ runs over [0, 1). (E) If 99N/200 < 1,
  some ξ leaves `wide` empty: this is so for every p > 1 at b = 20 (at p = 2, N = 25/19, ξ = 8/25 gives
  `Ico 1 1`). It also holds for p ≥ 3, 4, 5, 6, 7, 8, 9, 10 at b = 30, 40, …, 100 respectively. (K) If ⌈99N/200⌉ ≤ 3s, one letter per point does it: (30,2), (60,5), (70,5), (90,6).
- **Witnesses** (`search_h.py`: randomised greedy plus swap search; every witness found was rechecked
  from `letter` in exact fractions). ξ = a/D with a = 0, ⌊D/2⌋, ⌊D/3⌋ (and 917 for b = 30). Outputs:
  `search_small.out` (ivory), `out_h.txt` (M4, run 18:08 to 18:12:48 UTC; its error file there was
  empty and was not copied).

| b | p | N | #wide | nodup points | letters dropped ≤ 3s | fewest good points found |
|---|---|---|---|---|---|---|
| 30 | 2 | 14.55 | 7 | 4 to 7 | 9 | 0 (2 shifts) |
| 40 | 2 | 256.4 | 127 | 68 | 12 | 0 |
| 50 | 2 | 6228 | 3083 | 1165 to 1190 | 15 | 0 (3 shifts) |
| 60 | 3 | 1488 | 737 | 215 to 242 | 18 | 0 (3) |
| 60 | 4 | 47.13 | 23 | 5 to 10 | 18 | 0 (3) |
| 80 | 4 | 4945 | 2448 | 472 to 539 | 24 | 0 (3) |
| 80 | 5 | 139.2 | 69 | 12 to 17 | 24 | 0 (3) |
| 90 | 5 | 1141 | 565 | 70 to 92 | 27 | 0 (3) |
| 100 | 5 | 10592 | 5243 | 642 to 717 | 30 | 0 (3) |
| 20 | 1 | 21.05 | 10 | 6 to 9 | 6 | 0 (3) |
| 30 | 1 | 931.0 | 461 | 277 to 288 | 9 | 3, 4, 5 (not decided) |
| 40 | 1 | 65641 | 32492 | ≈15,600 | 12 | 196 to 219 (not decided) |

**Largest L.** It is 0 at every pair of the table except (30,1) and (40,1). There the search gives only
upper bounds, L ≤ 3 and L ≤ 196. A lower bound would need an exact minimum over every Z (e.g. C(30,9) sets)
and over every configuration as ξ varies, which I did not attempt. Not examined (too large for this
search): p = 2 at b = 60, 70, 80, 90, 100; p = 3 at b = 90; p = 4 at b = 100.

**Reading.** At every reachable size with p > 1 the hypothesis fails, so `input_two` and `rectangle` say
nothing there. This is a limit and not an error. The hypothesis has the shape C4.41 §5 (1) and (2) would
deliver only "eventually". At the record's sizes (p about b^(1/8), N ≥ b^((3/4+ε)s), b beyond C4.97's
threshold) the count for a fixed Z would be of order N·4^(−s), far above the roughly 2^b choices of Z. So
I see no obstruction in principle, and no proof that it holds anywhere.

## Range

No threshold anywhere: `input_two` and `rectangle` hold for every b = 10s ≥ 10 and every factorisation
b = pQ (p = 1 included: then h = 0 only and N = b^s/(b−1) is largest). They say something only when
L ≥ 1 and the hypothesis holds, and (h) finds no size where it does. The generic lemmas: `stride_pos`,
`opposite`, `origin`, `bounds` for every b ≥ 2; `mem_wide`, `nonneg`, `lift_inj` for every N > 0 (and
ξ < 1); `length_power`, `head_size`, `leading` for 2^k ≤ b, i.e. k = 3 from b = 8 (it FAILS at b = 7:
mutant M7); `word_size`, `word_mem`, `clean_word`, `rows` from b ≥ 8; `alphabet` for b = 10s.

## Mutants (mine: `mutants.py`, `mutants.out`; on paper where said)

- M1 right endpoint 199/200 included: x = 199B/200 is then allowed (an integer at b = 30: the one
  right-edge hit of the controls) and still x < B, so `bounds` and every later step survive: ROOM (the
  convention is free for this implication; it matters only to the hypothesis).
- M2 `toNat` → `natAbs`: identical on `wide` (j ≥ 0): ROOM.
- M3 6s in `lowerCount`: the hypothesis gets stronger and `alphabet` (≥ 7s ≥ 6s) still feeds it: ROOM.
- M4 b = 9s: E, W disjoint with #E = 2s, #W = s leave 6s < 7s (s = 2, b = 18: 12 < 14): `alphabet` FAILS.
- M5 step (b−1)p^s: (b−1)p^s mod p^(2s) = 2, 12, 475, 54, 40 at (p, b) = (2,10), (2,20), (5,20), (3,30),
  (2,30): n = 1 leaves the translate, `origin` FAILS (for p ≥ 2; at p = 1 the mutant is the same grid).
- M6 residue dropped: the successor residue changes 1,012 row lists of the controls: `row`'s residue
  clause FAILS for the lifted points; the condition is not vacuous.
- M7 b = 7, k = 3 in `length_power`: s = 2, x = 25 (49 ≤ 50, 25 < 49): (25·49)³ has 11 digits, not 12;
  1, 8, 55 band points fail at s = 2, 3, 4; none at k = 2 or at b = 8, 10: FAILS as it must.

## Lean files

Scan of the six modules for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`,
`attribute`, `instance`, `notation`: no hit. 19 theorems and 7 definitions (my count; as the assignment).
Name resolution to watch in the printout: `good` exists in `Lumen.Cube` (opened) with another type;
`lowerCount` and `rows` must print `Lumen.GridRows.good`.
**Compile comparison** (read after my verdicts were written): `compile-2027-01-01c/REPORT.md` did not yet
exist when I finished; `logs/Check338.log` and the six module logs did. All six modules exit 0 with
warnings as errors; their sha256 (first 16 hex: 2708cf5dbb77dc5c, 47e781316dd17e7f, 5cebcbf74187d0bb,
d98aec0b4d288376, 21c1307558752fb4, 3fd04704cb8bfa4d) equal those of the working copy. Every printed
statement agrees with my reading above, including `Z ⊆ Finset.range b` in `lowerCount`, the resolution
`Lumen.GridRows.good`, `Lumen.NearVertex.sample`, and `rectangle` against `Lumen.Cube.from_counts`
(identical conclusions). Axioms: all 19 within {propext, Classical.choice, Quot.sound}. `Product` and
its closure were resolved from the build of C4.41's compile, `UTRecord` from `sep264/build`.

`reproduce.sh` and `check.py` read, not run: `check.py` computes only (Fractions, no I/O beyond print);
`reproduce.sh` builds in `mktemp -d`, reads the vendored audit at `F6FULL/…` as C4.41 did, offers
`lake exe cache get` under `GET_CACHE=1`, and runs `check.py`. Nothing out of place.

## Slips

- Assignment: `lowerCount` is described without `Z ⊆ range b` (it is in the Lean). Otherwise the
  assignment's descriptions agree with the sources (file sizes 49+60+61+51+43+59 = 323 lines).
- Notes: "B ≤ 2x < 2B and b ≥ 8" for the lengths: the Lean hypothesis is 2^k ≤ b (same effect).
  "Reversing each block in the comparison failed 2,220 times": a count of differing points, not of
  failures of the check. No numerical slip found.

**Rule breaches of my own:** none known; one output file first held a traceback with a path (lines removed).
