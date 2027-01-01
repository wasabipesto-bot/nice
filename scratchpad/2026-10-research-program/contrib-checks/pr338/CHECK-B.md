# Check B of pull request 338 (`contrib/lumen/grid-rows/`, claim 337), referee B

Method B: `B/FIRST.md` (my own derivation from the recorded text, written before the contributed notes, proofs
and script were read), then the six Lean modules read line by line as statements, then my own exact programs
(`B/own_rows.py`, `B/mutants2.py`, `B/own_controls.py`, `B/admissible.py` on ivory; `B/lower.py`, `B/exhaust.py` with
`B/exhaust.c`, `B/big.py`, `B/verify_big.py` on the M4), outputs beside them. Lean not compiled by me. Nothing contributed was run. Conjecture 4 is
OPEN; nothing here decides it.

## Verdict

**All 19 theorems: PROVED AS STATED. I read them without compiling; every statement matches my derivation and
held on every case I computed. The compile log agrees (see the section "Lean").** No error, no gap, no counterexample. The end statements:

- `input_two`: proved as stated. Its one analytic hypothesis `lowerCount b s L (density b p s)` is neither vacuous
  (Z is restricted to `range b`, so the obvious vacuity is excluded) nor shown satisfiable at any size: see (h).
- `rectangle`: proved as stated (`from_counts` applied to `input_two`), **with a named limit. Its hypotheses can
  hold together only for p ≥ 4.** The reason in two lines: y = Q^s·η is a multiple of Q, so the first digits of the
  two halves of `low` (y² mod pQ and y³ mod pQ) are both multiples of Q. Either they are equal, so the list is not
  Nodup, or they are two digits in one bin mod Q, so the cap needs ⌊p/2⌋ ≥ 2. Hence no η is `admissible` for
  p ≤ 3, and `S.Nonempty` fails. For p ≥ 4 admissible η exist at the sizes I checked, but at every p ≥ 4 size within
  my reach `lowerCount` with L ≥ 1 FAILS (exact certificates, point (h)). So no instance of `rectangle`'s hypotheses
  is known; it is a conditional statement whose conditions are open at every size.
- `rows`: proved as stated (the generic form, any residue r, any Z disjoint from E and W).

**Point (h), in one paragraph.** `lowerCount b s L (density b p s)` with L ≥ 1 is shown to hold NOWHERE. It
FAILS, with exact certificates (a shift ξ and 3s removed digits killing every point), at every size I reached with
p ≥ 2, except one: p = 2, b = 60, where I did not refute it (best found 63 good points; p = 2 admits no admissible
η anyway). With p = 1 (allowed by `input_two`'s hypotheses, not by the record), it fails at b = 10 and 20. At b = 30
the exact minimum over all alphabets is 2 to 5 at each of 19 shifts tried, so the largest possible L there is ≤ 2,
and holding is not verified. This is a limit of the conditional theorem, not an error in it.

## The statement the record may state

In Lean (given a clean compile): for naturals p, Q, s, L with b = pQ = 10s and s > 0, if for every Z ⊆ {0, …, b−1}
with #Z ≥ 7s and every real ξ ∈ [0, 1) at least L integers j have t = (j+ξ)/N in [1/2, 199/200) and the first s
fractional base-b digits of t² and of t³ (floors, zeros kept) pairwise distinct and in Z (C4.97's `event`), where
N = b^s/((b−1)p^(2s)) is real, then C4.41's `prefixCount p Q b s L S` holds for every finite S; with p coprime to Q,
S nonempty of admissible indices and L > 0, C4.41's `from_counts` conclusion follows unchanged. The theorem is
the passage of C4.41 §5 from good grid points to rows; the count itself (§5 (1), (2), (3)) is NOT proved.
Must not state: that the lower count, the positive start, the one-step estimate on [1/2, 199/200), (b), (Q) or
anything about conjecture 4 follows; that the hypotheses have been met at any size.

## 1. Proved as stated?

Read statement by statement against `FIRST.md` (steps 1 to 9 there): `opposite` = step 1 (r < b−1 with
r + y ≡ 0); `origin` = steps 2, 3, 5 (coprimality of b−1 and p^(2s) proved from p | b inside the proof, CRT by
`Nat.chineseRemainder`, a < stride, and for EVERY n ∈ ℕ the representation a + stride·n = p^s·h + p^(2s)·m with
m ∈ ℕ and the residue r); `lift_eq` = step 4 (exact identity, i ≥ 0); `nonneg` = step 5 (any ξ < 1, N > 0);
`mem_wide` = step 6 (two ceilings, Ico); `bounds` = band; `length_power`, `head_size`, `scale_power`, `leading` =
step 7 (2^k ≤ b); `word_mem`, `clean_word` = step 7 with sets and cards (event ⇒ Nodup ∧ set ⊆ Z; only that
direction, which is all that is needed); `alphabet` = step 8; `rows`, `input_two` = step 9; `rectangle`.
Own programs (exact Fractions and integers, `own_rows.py`, all 18 pairs (p, Q) with pQ ∈ {10, 20, 30}, every
h < p^s and η < p^s where p^s ≤ 12, else a seeded sample of 12 × 12 incl. 0, 1, p^s−1): 1,596 (h, η) cases,
1,046 wide points, 386 good, 117 of them on h ≠ 0; lifted good set = direct row set on the wide window in
EVERY case (assertion), 0 row failures, 0 collisions, 0 negative j, B·t = x at every point, 659 cases with
E ∩ W ≠ ∅, 290 with #Z = 7s exactly.

## 2. The record's object?

Grid t = (j+ξ)/N on the half-open [1/2, 199/200) as C4.41 §5; N = B/((b−1)M), M = p^(2s), real, natural
subtraction b − 1 harmless since b = 10s ≥ 10; ξ = x₀/D with x₀ the least nonnegative CRT solution (the
chineseRemainder value is < D, hence the least); r the least nonnegative residue of −Q^s·η (unique below b−1).
`event` is C4.97's event, unchanged, at depth s; `sample ξ N j = (j+ξ)/N` (C4.76). `leftWord` is C4.41's
(Nat.digits reversed, first s), and the identification with the fractional letters is exact for b ≥ 8 (record:
"the power lengths are full on this band"). Same alphabet condition (≥ 7s digits of [0, b)), same window,
same residue, every h. Nothing of C4.97's window [1/2, 3/4), its 4#Z ≥ 3b or `startBase` enters: of C4.97 only
the definitions `event`, `written` and the theorems `place`, `read_eq`, `event_iff` (hypotheses [NeZero b],
0 ≤ t) are used.

## 3. Hypotheses, jointly

`input_two`: b = p·Q; b = 10·s; 0 < s; S (any finite set); `lowerCount b s L (density b p s)`.
`rectangle`: b = p·Q; b = 10·s; 0 < s; p.Coprime Q; S.Nonempty; ∀ η ∈ S, admissible p Q b s η; 0 < L; lowerCount.
`rows`: 8 ≤ b; 0 < p; p ∣ b; h < p^s; r; Z ⊆ range b; 7s ≤ #Z; Disjoint Z E; Disjoint Z W; lowerCount.
- L = 0 makes `lowerCount` and `prefixCount` trivially true: `input_two` has content only for L ≥ 1.
- **No admissible η for p ≤ 3 (on paper, and `admissible.py`: 0 admissible at (1,10), (1,20), (1,30), (2,5),
  (2,15), (3,10), (2,25), (3,20), (2,35); 117,911 of 823,543 at (7,10)).** y = Q^s·η with s ≥ 1 is a multiple of Q,
  so y² mod pQ and y³ mod pQ, the first digits of the two halves of `low`, are both ≡ 0 (mod Q): equal (then the
  list has a repeat, not Nodup) or two digits in one bin (then the cap asks ⌊p/2⌋ ≥ 2). So `rectangle` needs p ≥ 4
  (p = 1 is excluded by the cap alone). The record's p is a large prime, so this costs the record nothing.
- Whether lowerCount with L ≥ 1 can hold: point (h). The record's own choice (C4.41 §5 (3), L = ⌊c_δ N 4^(−s)⌋,
  p ≤ b^(1/8−ε), N ≥ b^((3/4+ε)s) "eventually") would meet all hypotheses if §5 (1), (2) were proved; no sentence of
  the record makes c_δ or the threshold explicit.

## 4. Constants, tested by mutants (B)

| Mutant | Result |
|---|---|
| right endpoint 199/200 included | room: a point at 199/200 gives x = 199B/200 < B, the row still holds; on the opposite residues no lattice point hit it (0), over all residues 1 (the notes' one) |
| `toNat` → absolute value | room: no wide j is negative (0 of 1,046; `nonneg` for every ξ < 1) |
| 6s in `lowerCount` | room: a stronger hypothesis; `alphabet` delivers 7s ≥ 6s. 8s would NOT be delivered: #Z = 7s exactly occurs (46 of 256 cases at (4,5), 176 of 625 at (5,4)) |
| b = 9s | fails as required: min #Z = 13 < 14 at (p,Q,s) = (2,9,2) |
| p^s for p^(2s) in the step | fails: 1,350 lifted good points are not rows (wrong class mod p^(2s)) |
| residue condition dropped | fails: 10,010 lifted good points violate x ≡ r (mod b−1) |
| b = 7 in `length_power` | fails: cube length 6s−1 and wrong head digit at 9 of 198 band points, s ≤ 3 (b = 4, 5, 6: 13, 13, 14); squares fail at b = 2, 3; 0 failures for b = 8 … 12 (exhaustive s ≤ 3) |

## 5. Rules of claim 337

Loses rows: no (injective lift, `lift_inj`; 0 collisions; lifted set = direct set). Assumes h = 0: no (all h;
117 good points on h ≠ 0 in my run). Changes an endpoint convention: no ([1/2, 199/200) half-open, ceilings as
derived in FIRST step 6). Drops a leading or repeated digit: no (full lengths for b ≥ 8, leading digit of t³ is
≥ 1 since t³ ≥ 1/8 ≥ 1/b; repeats are rejected by `event`, kept in `leftWord`). Assumes stable endpoints: no.
Requires disjoint masks before selection: no (659 overlapping cases pass). Replacement join predicate: no
(`rectangle`'s conclusion is `from_counts`' text verbatim). The tests the claim asks for: all done with own code
(exact CRT sample vs direct enumeration, nonzero shifts, endpoints, overlaps, bad residue, digit order).

## 6. Contributed controls (`check.py` read, not run)

Reproduced by direct enumeration of integers, no CRT (`own_controls.py`): samples 2,227; left edge 4; right
edge 1; zero 309; repeat 872; reversed blocks 2,220; successor residue 1,012; mask tests 1,463; overlap 262;
successes 193, of which 172 on h ≠ 0. **All equal to the notes.** (The notes' counts run over all residues
r < b−1, not only the opposite one; the notes do not say so.)

## 7. Differences from the recorded text

- Wider (explicit): `input_two` holds for every finite S and any η (no admissibility); `rows` for any residue r.
- Narrower: none. `lowerCount` asks all real ξ ∈ [0, 1) while only the p^s(b−1) lattice values ξ = x₀/D are used;
  this is exactly §5's "uniformly in the grid shift", not more.
- Explicit constant: none beyond 7s = b − 3s, the window 199/200, #E ≤ 2s, #W ≤ s.

## 8. What the record may state / must not state

See "The statement the record may state" above.

## 9. Anything that should stop the recording

Nothing. The recording must carry point (h): the hypothesis is not known to hold anywhere, and together with
admissibility fails at every size checked.

## Points (a) to (j)

(a) `origin` solves a ≡ p^s·h (mod p^(2s)), a ≡ r (mod b−1), a < (b−1)p^(2s); coprimality is PROVED
(b coprime to b−1, p | b). Natural subtraction in b−1: b > 1 is hypothesised. `opposite`: r = ((b−1)y − y) mod
(b−1), the least residue with r + y ≡ 0. Sound.
(b) Two ceilings, Ico; endpoints as the record; negative j excluded by `nonneg`; `sample` = (j+ξ)/N; `event` =
the record's event with leading zeros kept (`letter` is a floor difference). N is never needed whole. Sound.
(c) `nonneg` (hypotheses 0 < N, ξ < 1; not ξ ≥ 0), `lift_inj` (D > 0), `lift_eq` (i ≥ 0), `bounds`. Sound.
(d) `length_power`: (x·b^s)^k ∈ [b^(2sk)/2^k, b^(2sk)), full length iff 2^k ≤ b on the band (k = 3 needs b ≥ 8:
t³ ≥ 1/8); `leading`: entry j (most significant first) = letter j = the (j+1)-th fractional digit. The reversal
of `Nat.digits` is handled. Sound; mutant b = 7 fails.
(e) `word_size` 2s; `word_mem`: every written letter occurs in `leftWord`; `clean_word`: the set of letters has
2s elements (event_iff), contained in a list of length 2s, so equal and Nodup. #E ≤ 2s, #W ≤ s are proved here
(list length). No disjointness of E and W. Sound.
(f) `input_two` against `prefixCount`: every h < p^s, every η ∈ S, r opposite, X the image of the good set,
L ≤ #X by injectivity on `wide`. Word for word. Sound.
(g) `rectangle`: hypotheses of `from_counts` with 0 < p derived and `prefixCount` replaced by `lowerCount`;
conclusion identical. Sound.
(h) **Can the hypothesis hold?** It is monotone in Z, so only #Z = 7s matters, i.e. Z = range b minus a set U of
3s digits. At a rational ξ, good(Z) counts the window points whose 2s digits are distinct and miss U. A U that
meets every such point is an exact certificate that `lowerCount` fails for every L ≥ 1. Programs: `lower.py`
(every (b, p) with b = 10s ≤ 100, N ≥ 0.01 and at most 4·10^5 points per ξ; ξ ∈ {k/16, 1/7, 5/7, 999/1000},
or 4 values when N ≥ 3·10^4; a randomised greedy search with 1-swap local search). **It ended normally ("done in
16 s"), not on a limit. Its size limit dropped, before any run, the cases p = 1 with b ≥ 50, p = 2 with b ≥ 70,
p = 3 with b = 90, and p = 4 with b = 100; the last is done by `big.py`.** `exhaust.c`: the exact minimum over
all C(b, 3s) alphabets, for b ≤ 30. `big.py`: (p, Q) = (4, 25) and (5, 22). Certificates are rechecked through C4.83's
`letter` with Fractions (`verify`) for every case of at most 2·10^4 points and, in `verify_big.py`, for the two
large ones.
- **Fails (certificate):** p = 2: b = 20, 30, 40 (N = 256), 50 (N = 6,228, at ξ = 0: 3,082 points, 1,165 with
  distinct digits, all hit by 15 digits). p = 3: b = 30, 60 (N = 1,488). p = 4: b = 20, 40, 60, 80 (N = 4,945), and
  100 (N = 918,682: 454,748 points, 60,040 with distinct digits, all hit by 30 digits). p = 5: b = 10 to 100, and
  110 (N = 109,788). p = 6 to 10: every case tried. p = 1: b = 10, and b = 20 (exact: minimum 0 at all 19 shifts).
  Many small cases fail trivially: the window is empty for some ξ when 0.495N < 1, or no point has distinct digits.
- **Not refuted:** p = 1, b = 30 (N = 931): the exact minimum over all Z is 3,3,3,3,4,4,3,3,5,5,3,3,4,2,2,2,3,3,4
  at the 19 shifts, so the largest L is ≤ 2. The heuristic gave equal or larger numbers, never smaller. p = 1,
  b = 40: ≤ 211 (heuristic, 4 shifts). p = 2, b = 60 (N = 193,061): ≤ 63 (heuristic, 4 shifts). Holding needs every
  real ξ (piecewise constant, with about 10^4 or more pieces) and every alphabet: not verified anywhere.
- **For `rectangle`** (p ≥ 4 needed): admissible η exist, 17,796 of 4^10 at (4, 25), and 2,861 of a sample of
  200,000 at (5, 22). But `lowerCount` fails at every p ≥ 4 size reached. So its hypotheses hold together at no
  size within reach.
- The record's sizes (p a large prime, Q ≥ p^(7+δ), b beyond any computation) are out of reach. The record's L =
  ⌊c_δ N 4^(−s)⌋ has no explicit c_δ, so nothing here contradicts it. At reachable sizes the window holds far too
  few points with distinct digits to survive an adversarial choice of 3s removed digits.
(i) Definitions `event`, `written`, `sample`, `letter`; theorems `place`, `read_eq`, `event_iff` only. No
imported statement brings [1/2, 3/4) or 4#Z ≥ 3b. If C4.97's three theorems were withdrawn, `leading`,
`word_mem`, `clean_word`, `rows`, `input_two`, `rectangle` would lose their proofs; the other 13 stand. If
`from_counts` (C4.41) were withdrawn, only `rectangle` falls (the rest uses C4.41's definitions only).
(j) Rules: section 5. Controls: section 6.

## The range

The end statements carry no record threshold: `input_two` and `rows` say something exactly when `lowerCount` holds
with L ≥ 1, `rectangle` when besides p ≥ 4 and an admissible η exist. Generic lemmas: `stride_pos`, `opposite`,
`bounds`, `scale_power`: b ≥ 2; `origin`, `lift_eq`: b ≥ 2, p ≥ 1 (`origin` also p | b, h < p^s); `mem_wide`: N > 0;
`nonneg`, `lift_inj`: N > 0, ξ < 1 (D > 0); `length_power`, `head_size`, `leading`: 2^k ≤ b, k ≥ 1, the band
(vacuous at s = 0); `word_size`, `word_mem`, `clean_word`: b ≥ 8; `alphabet`: b = 10s; `rows`: b ≥ 8, p | b.
All hold from those sizes on; none has a bound that could be "below trivial".

## What stays outside Lean (checked on paper)

(i) CONDITIONAL: the lower count is a hypothesis; nothing here proves the one-step estimate on [1/2, 199/200) for
alphabets of 7s digits, the uniform positive start (claim 343), or the choice of sizes. `lowerCount` is exactly the
shape C4.41 §5 (1) + (2) + (3) claims to deliver (any Z ⊆ [0, b) with ≥ 7s digits, uniformly in ξ, L =
⌊c_δ N 4^(−s)⌋, using (7s)_(2s)/b^(2s) ≥ 4^(−s)), no more and no less. (iv) Not the count of heads, (b), (Q) or
conjecture 4. The asymptotic sizes of (1) and "one shift h" remain written (C4.41's entry).

## Lean

Six modules read in full; no `sorry`, `admit`, `axiom`, `native_decide`, `#eval`, `IO`, `unsafe`, `extern`,
`implemented_by`, `macro`, `syntax`, `elab`, `opaque` in them (my scan). **Compile** (`contrib-checks/compile-2027-01-01c/logs/Check338.log`, read at 18:21 UTC; the REPORT.md
did not exist then, so I compared with the log only): the printed `stride`, `density`, `wide`, `good` (with
`Lumen.NearVertex.sample` and `Lumen.UniformTransfer.event`), `lowerCount` (Z ⊆ `Finset.range b`, 0 ≤ ξ < 1),
`liftRow`, `headBlock`, `rows`, `alphabet`, `input_two`, `rectangle` and the cited `prefixCount`, `row` agree with
my reading word for word. All 19 theorems are on subsets of {propext, Classical.choice, Quot.sound}, and
`stride_pos` and `opposite` on {propext, Quot.sound}. The coordinator reports exit 0 with 0 warnings. **Agreed.**

## Doubts about earlier links (one line each)

None about the statements used (`prefixCount`, `from_counts`, `row`, `event`, `place`, `read_eq`, `event_iff`),
which I read and took as given.

## Rule notes

On ivory only scripts of seconds (timeout 20, nice 19, load read before each run in a call of its own). On the M4
in `~/claude/contrib-check-pr338-b/` only, nice 19, one process at a time, busy count first. M4 runs: `lower.py` (16 s), `exhaust` (under 30 s), `big.py` (9 s), `verify_big.py`
(under 50 s), each in the foreground or ended. Outputs are copied into `B/`. Nothing of mine is running on the M4
or on ivory. No declined action. Two of my own slips, corrected here: the draft's due time for `lower.py` was far
too long (it took 16 s), and before the run I expected failure everywhere, which is not what I found for p = 1 at
b = 30 or for p = 2 at b = 60.
