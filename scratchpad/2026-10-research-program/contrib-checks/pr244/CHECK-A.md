# CHECK-A, pull request 244 (`contrib/lumen/legal-completions/`, public repository at `0ea531ee`)

Referee A. Lean not compiled by me. Marks: [P] proved in writing by me; [R] read (file and line); [C] computed with
my own program (`A/count244.py`, written from the Lean definitions; outputs `A/out_small.txt`, `A/out_more.txt`,
`A/out_big.txt`, `A/out_thresholds.txt`); [J] judgement. `A/FIRST.md` was written before the proofs and
`check.py` were read. Nothing here proves or refutes conjecture 4.

## Verdict

**PROVED AS STATED, as a reference count; it is NOT the record's reference step of (5) and does not give (5).**
No error, no false statement, no hypothesis that nothing satisfies, found. Every named statement reads as the notes
say (19 theorems; scan of rule 5 clean). Two differences from the record that the record's sentence must carry:

1. **[J] The event is a full-word event, not the record's two-stage event.** C4.36 §5.1 (offset-words/NOTES.md
   l. 413-439) uses the reference law only for the length-n prefixes (narrow word with offset z mod R, ordinary
   word; distinct, in S, disjoint, avoiding F) and takes the last letter in the DRAW law ("the final letter in its
   bin has probability (pλ)^(−1)(1 + O(D + 1/p))"). `event` also pins the first last letter and requires the
   second last letter to be legal (in S, outside both prefix alphabets and z). It is the reference image of the
   legal full path "slot 1 = z, first n pairs avoid F"; using it for (5) needs the density of the continued draw on
   FULL words through the last pair (the record's λ^(−2n) for the first n pairs, times about λ^(−2) for the last
   pair, with the coinciding-bin factor p²/(m(m − 1))), which nobody has written or formalised. Equivalently, H
   weights each prefix pair of G by #extra while the draw weights it by [extra ≠ ∅]; the passage is the
   per-prefix sandwich L − 2n − 1 ≤ #extra ≤ U, which is in Lean (`per_prefix`).
2. **[C] The loss is on the scale p·|X|·|Y|, not on the scale of H.** At n = 800, |F| ≤ n, λ ≥ 3/4 (idealised:
   a = λ^(2n)|X||Y|, L = λp, D = 0), the lower bound of `full_hit` has content only for p > 4.09·10^206 and a
   relative loss below 1/10 only for p > 4.09·10^207 (λ ≥ 4/5, C4.44's range: 5.46·10^161, 5.46·10^162; λ = 1:
   3.84·10^6, 3.84·10^7). This is consistent with O(1/p) at fixed n and with the third reading of C4.44
   (`pr220/CHECK-C.md` l. 52, 103: constants exp(O(n))): the relative constant is K·λ^(−2n−1), K = 6n² + 2n + 1.

## (a) Statement audit

[R] New definitions (LastLetter l. 11-24, PackingPair l. 10-20, 68-74, PairBounds l. 11-16), in mathematics
(b = pR, d_i(x) = ⌊x/b^i⌋ mod b, units first):
- `good b n S x`: d_0..d_(n−1)(x) ∈ S and pairwise distinct (C4.50's `repeats`, negated).
- `early`: both prefixes good and C4.50's `clean F` (neither hits F below n, no shared letter below n).
- `event b n z S F (x, y)`: d_n(x) = z; x, y good at length n + 1; no shared letter among all 2(n + 1); neither
  hits F at positions < n. So: all 2n + 2 letters distinct and in S; F avoided by the two prefixes only; the
  second last letter may lie in F; it cannot be z (¬meets at (n, n)).
- `letters`, `blocked` = {z} ∪ letters_n(x) ∪ letters_n(y).
- `baseSet` = ((X ∩ good) × (Y ∩ good)) ∩ clean, X = `words p R n R (residue p R n A z)`, Y = `words p R n 1 B`.
- `extra (x, y)` = {d ∈ S ∖ blocked : d < b, y + b^n·d ≡ B mod R^(n+1)}.
- `pairs` = (W_(n+1)(A) × W_(n+1)(B)) ∩ event; `pack (x, y, d)` = (x + b^n z, y + b^n d); `unpack (u, v)` =
  (u mod b^n, v mod b^n, d_n(v)).
- `binDigits s` = {d ∈ S : d < b, d ≡ s mod R}; `Bins p R S L U`: L ≤ p and L ≤ #binDigits s ≤ U for all s < R.

[R] Against the record: the record's event at the reference law (§5.1 l. 413-420) is "narrow prefix with offset
z mod R, ordinary prefix, both internally distinct and in S, disjoint, avoiding F with |F| ≤ n, z ∈ F allowed";
that is exactly `baseSet` (G), which C4.50's `product_loss` already bounds. `event` is that plus the two last
letters (point 1 of the verdict). [P] X equals the record's narrow class: b^n·z ≡ b^n·(z mod R) mod R^(n+1) because
b^n·R = p^n·R^(n+1), and `band` depends only on the residue, so X = C4.50's `prescribed` class for s = z mod R;
`mem_base` (PackingPair l. 22-30) states X = {x < b^n : x + b^n z ≡ A mod R^(n+1)}, the notes' l. 39.
[R] Position n is the top digit of the (n + 1)-letter word, the record's last letter, as in C4.50 `fibres`
(Completion l. 17-19) and pull request 240 (`final-hits/Proposal.lean` l. 92-93, `ExactHit.lean` l. 17: digit n
of the block = letter k + n). C4.51 not re-read for this. [R] Imports: LastLetter imports `Completion`; `digit`,
`repeats`, `hits`, `meets`, `clean`, `words`, `residue`, `fits`, `Tests`, `Windows` and the lemmas used are
C4.50's own (`open Lumen.Narrow`), none copied or redefined.

## (b) The last letter

[R][P] `remove_last` (LastLetter l. 84-97): event ⇔ d_n(x) = z ∧ early ∧ d_n(y) ∈ S ∖ blocked, given z ∈ S, z ∈ F.
z ∈ S supplies "d_n(x) ∈ S"; z ∈ F gives z ∉ letters(x), z ∉ letters(y) from ¬hits (`avoid`, l. 79-82). Without
z ∈ F a prefix may contain z, the left side fails and the right side need not: [C] `z_S_notF_R1` (H = 0,
Σextra = 24), `z_S_notF_R2b` (28 vs 36). Without z ∈ S: `z_notS` (H = 0, Σextra = 30). `size` (l. 26-31):
image of n positions has ≤ n elements, union ≤ 2n, insert ≤ 2n + 1; repeats only lower it; n = 0 gives {z}.
`stable` (l. 99-124) by C4.50's `earlier`. `next_good`, `next_apart` (l. 36-77): the top-digit split; the fourth
conjunct d_n(y) ≠ d_n(x) is what excludes the second last letter = z. Second last letter in F: allowed; that is
what (5) and §5.2 need [J]: the set is avoided "until that pair" (§5.2 l. 450-451, (5) l. 434-435); both last
letters in the tuple is the double hit, NOT bounded here.

## (c) The bijection

[R] `split_word`/`attach_word` (PackingPair l. 32-66) use the constraint modulo R^(n+1) with natural
representatives and d < b. `forward` (l. 76-93): on Σ_(G) extra, pack lands in `pairs` and unpack∘pack = id;
`backward` (l. 95-110): on `pairs`, unpack lands in the sigma set and pack∘unpack = id. Inverse on the nose on
exactly these two sets. `count_pairs` (l. 112-124) hypotheses: 0 < p (backward), 0 < R, z < pR (forward),
z ∈ S, z ∈ F; no coprimality, no width. [C] bijection checked pair by pair in every case inside the hypotheses
(fwd/bwd True), including gcd(p, R) = 2 (`gcd2b`: identity holds, as the statement predicts). `baseSet` is
definitionally product_loss's G with X' = X ∩ good, Y' = Y ∩ good (PairBounds l. 81 `change`) [R].

## (d) The bounds

[R] `in_bin` (PairBounds l. 18-26): unique_offset gives the unique s < R with y + b^n s ≡ B mod R^(n+1) and
`completion` turns the constraint into d ≡ s mod R: extra = binDigits s ∖ blocked. Coprimality enters only here
(and in the tests). The bin is the one the prefix y prescribes, not B mod R ([C] mutant m4 fails in 10 cases).
[P] `Bins`: since binDigits s ⊆ {s + Ri : i < p}, `sizes` at s = 0 already forces L ≤ p and L ≤ U when R ≥ 1;
`cap` is redundant. The caller must supply the bin sizes of the alphabet S at the starting history for every
s < R (the letter 0 included or not as S says; nothing is deleted by the statement). `per_prefix`,
`sandwich`: sum of |bin| − |blocked| ≤ |bin ∖ blocked| ≤ |bin| [R, P]. `thin` (l. 56-62) [P]:
(a − g)L ≤ (a − g)p ≤ e; needs g ≤ a and L ≤ p. `full_hit` (l. 67-95) [R]: narrow_tests at Windows p R n k t on
`words p R n R ·` (M = R^n·R = R^(n+1), prefix length n) gives C = 4; ordinary_tests gives D = 1; product_loss's
loss n·n·D + n|F|(C + D) = n² + 5n|F| (l. 83) matches C4.50 `product_loss` (Loss l. 99-102) with X ↔ narrow;
then G ≤ a ≤ |X||Y| charges G(2n + 1) to |X||Y|. Upper bound H ≤ G·U ≤ a·U uses G ≤ a only and needs no Windows.
`other_slot` (l. 98-110): card bijection by swap, nothing more; with full_hit at (B, A) the narrow class moves
to the second word.

## (e) Against the record

[P] Normalisation: |W_(n+1)(A)| = |W_(n+1)(B)| = p^(n+1) (C4.50 `ordinary`); |X| = p^n/R only up to rounding:
`counts` with D = R gives R|X| < p^n + R and p^n < (|X| + 1)R, so ||X| − p^n/R| < 1, exact only for R = 1.
Heuristic sizes [J]: a ≈ λ^(2n)|X||Y| (the test values, with the record's ADDITIVE error O(D + n²/p), which is
relative λ^(−2n)·O(D + n²/p): CHECK-C's C5 carries the same (5/4)^(2n)), L, U ≈ p(λ ± D), H ≈ λ^(2n+1)p|X||Y|,
H/p^(2n+2) ≈ λ^(2n+1)/b; times the full-path density λ^(−2n−2) gives (bλ)^(−1), the shape of (5). Thresholds:
verdict point 2 ([C] `A/thresholds.py`, exact rationals). The two-sided bound at the G level (`sandwich`) has
content from L > 2n + 1 (p > 2135 at λ = 3/4, n = 800), but G itself is known relative to a only through
product_loss on the |X||Y| scale, so the threshold above is the one for H against a.
Not given: the path event of pull request 242's `transfer` (proposal average Q, legality indicator I, S as the
letters available at the starting history, A, B from the lower roots, the frozen prefix) identified with
`event`; the full-path density (both bounds; last pair included); the test errors; (5); the double hit.
[J] The contributor's remark (NOTES l. 9-13, 54-56) that counting full pairs removes the separate marginal step
for the cube letter when the last offsets coincide is sound for the REFERENCE count only (the two reference words
are independent, so `other_slot` is a relabelling). In the draw the square letter is drawn first; the
coinciding-bin factor p²/(m(m − 1)) moves into the last-pair density, which is still to be proved. The step is
relocated, not removed (it is elementary: CHECK-C C5, (1 − 1/m)/(m − 1) = 1/m).

## (f) Delivered and left (target B step (1))

Delivered (given 234 standing and a clean compile): the exact reference count of full pairs with one slot pinned
(count_pairs), the per-prefix completion sandwich, and the two-sided bounds under `Bins` and `Windows`, both slots.
Left, in the order a formalisation needs them: (1) the continued draw's last-pair path event and its
identification with `event` on the classes from the lower roots; (2) the full-path density, BOTH bounds, through
the last pair (in Lean only the rate bound 3 per letter); (3) normalisation by p^(2n+2) and |X| ≈ p^n/R;
(4) the test values a against λ^(2n)|X||Y| with D; (5) (5) itself in relative form, constant exp(O(n));
(6) the double hit O(1/(bp)); (7) §5.2, the Taylor step, (4), the bound on T. Rests on C4.50's `prescribed`,
`unique_offset`, `completion`, `place`, `earlier`, `mem_shift`, `narrow_tests`, `ordinary_tests`,
`product_loss`.

## (g) The claim's rules (as listed in the assignment)

1. Actual two ordinary classes of length n + 1: met (`pairs`). 2. Two-sided finite bounds with both restricted
prefix counts and a bin interval: met. 3. Loss O((n² + n|F| + n + 1)/p) on the relevant reference scale: met on
the scale p|X||Y| (K/p); on the scale of H it is K·λ^(−2n−1)/p [J: the scale of H is the relevant one for (5);
met only up to exp(O(n))]. 4. Arbitrary coprime positive parameters under stated width conditions: met (count and
sandwich need none). 5. z available and in F: met. 6. Other letters of F at the last pair: met (second slot).
7. Exact enumeration, equal and unequal offsets: met (rows 3 and 5; my cases). 8. Missing identification named:
met (NOTES l. 147-150), though the full-path density through the last pair is not named as such.

## (h) My programs

[C] `A/count244.py` implements `band`, `words`, `shift`, `residue`, `fits`, `digit`, `repeats`, `hits`,
`meets`, `clean`, `good`, `event`, `blocked`, `extra`, `binDigits`, `Windows` literally; `pairs` is the product
filtered by `event` (single-word conjuncts evaluated before the pair loop: the same set). Per case: H, G, a,
|X|, |Y|, Σextra, the bijection pair by pair, `per_prefix`, `sandwich`, `full_hit`, `product_loss`, tight bins
L = min, U = max, and the mutants. 34 cases (21 + 10 on ivory, 3 seconds or less each file; 8 heavier on the M4,
one detached run). Inside the hypotheses (29 cases) every identity and inequality holds: count_pairs, the
bijection both ways, per_prefix, sandwich, product_loss, full_hit (also where `Windows` fails: it is never needed
numerically at these sizes).

| case (p, R, n) | a | G | H | equal | 2nd in F | L, U | Windows | note |
|---|---:|---:|---:|---:|---:|---|---|---|
| n0_R1 (5,1,0) | 1 | 1 | 4 | 4 | 0 | 5,5 | no (n = 0 never) | |
| n0_tight_eq (4,3,0) | 1 | 1 | 3 | 3 | 0 | 4,4 | no | equal offsets, tight |
| n0_zA_differ (4,3,0) | 0 | 0 | 0 | 0 | 0 | 4,4 | no | z ≢ A mod R: X = ∅ |
| R6_n1_with0 (5,6,1) | 5 | 5 | 22 | 3 | 2 | 5,5 | no | 0 ∈ S ∩ F |
| R2_n2_LltU (5,2,2) | 153 | 16 | 24 | 8 | 8 | 3,5 | no | L < U |
| R2_n2_F4 (5,2,2) | 242 | 14 | 42 | 8 | 30 | 5,5 | no | F = 4 > n |
| a0 (5,2,2) | 0 | 0 | 0 | 0 | 0 | 1,1 | no | empty restricted class |
| R1_n1_p101_F10 (101,1,1) | 10000 | 8010 | 776970 | all | 72090 | 100,100 | (0,0) | |
| R2_n4_p5 (5,2,4) | 48807 | 782 | 400 | 234 | 0 | 5,5 | (1,2) | all ten letters used |
| R2_n3_p11 (11,2,3) | 545490 | 193714 | 1355786 | 690072 | 96818 | 10,11 | (1,2) | |
| R2_n3_p9_skew (9,2,3) | 23328 | 3650 | 7264 | 5380 | 0 | 2,9 | (1,2) | L ≪ U |
| R1_n3_p9 (9,1,3) | 112896 | 720 | 720 | 720 | 720 | 8,8 | (0,0) | |

Outside the hypotheses: gcd(p, R) = 2 (`gcd2b` (6,2,1), `gcd2c` (10,2,1)): count_pairs still holds (as stated,
no coprimality), `per_prefix` FAILS (the constraint y + b^n d ≡ B mod 4 does not depend on d: extra is empty or
the whole S ∖ blocked), the summed sandwich survived in both. z ∉ S and z ∈ S ∖ F: count_pairs fails (above).
`Windows` false: full_hit still holds numerically in every case (room; the hypothesis serves narrow_tests).
Mutants (each must fail somewhere): blocked without z, 2n in place of 2n + 1: fails per prefix and summed (n0_R1,
n0_tight_eq, row 2, R1_n3_p9, ...); avoidance on the last digits too: fails (both words: everywhere H > 0; second
word only: wherever a second last digit lies in F); completion modulo R^n: fails whenever R > 1; fixed bin B mod R:
fails in 10 cases; coefficient 5 → 1: fails (row 2, R1_n1_p11, R1_n1_p31_F3, R1_n1_p101_F10); L → p in the lower
bound: fails (R1_n1_p101_s60, S = 60 letters of 101); U → L: fails at the sandwich level (R4_n1_eq) but not in
full_hit; loss without 2n + 1 in full_hit: never fails. Room [P]: at R = 1, n = 1, S full, F = {z}:
a·L − H = p³ − (p − 1)(p − 2)(p − 3) = 6p² − 11p + 6 while the product-loss term alone is 6p², so the 2n + 1 term
has room 11p − 6 > 0 for every p; generally the term (n² + 5n|F|)|X||Y| charges the a − G pairs on |X||Y| and
dominates; U → L in full_hit would need G/a > L/(U − 2n − 1), but G/a is small wherever `Windows` holds at
reachable p (row 5: G/a = 0.19). The 2n + 1 term and U are needed in `sandwich` (mutants fail there).

## (i) The contributed `check.py` (read, not run)

[R] It enumerates full pairs directly (prefilter: top digit z), screens prefixes, solves the second bin by
c = (B − y)/R^n · p^(−n) mod R, pops every triple from the direct count (pair-by-pair bijection), asserts the
per-prefix bound, the sandwich and, on the two windows rows, product_loss and full_hit. Not circular: the direct
count and the triple side are computed independently. Weak or vacuous parts: S is always range(b) minus a
deletion set, L, U are the tight min/max; the full_hit assertion has large slack on its rows (it cannot detect a
wrong loss coefficient); row 4 (a = 0) is trivial; no case outside the hypotheses, no mutant, no Windows-false
check of full_hit; `assert all(...)` on row 5 only asserts that equal, unequal and second-in-F are nonzero.
Numbers: [C] all five rows reproduced exactly by my count with the rows' data taken from check.py (1, 1, 6, 6, 1;
729, 600, 14400, 14400, 600; 48, 14, 51, 5, 3; 0, 0, 0, 0, 0; 113288, 21078, 94936, 39792, 10640), Windows (0, 0)
and (1, 2) confirmed. full_hit slack on row 5: H + K|X||Y| − aL = 11,541,830 against H = 94,936.

## (j) The record

May state (given a clean compile and 234 standing): "C4.53 = pull request 244 (`Lumen.Completions`), in Lean: for
positive coprime p, R, b = pR, classes A, B mod R^(n+1), an alphabet S, a finite F and z < b with z ∈ S ∩ F, the
number H of pairs in W_(n+1)(A) × W_(n+1)(B) whose first top digit is z, whose 2n + 2 digits are distinct and in
S and whose length-n prefixes avoid F equals the sum over the prefix pairs G (C4.50's clean pairs in X × Y,
X the narrow class prescribed by z) of the admissible second top digits, with no coprimality needed; under `Bins
p R S L U`, G·L ≤ H + G(2n + 1) and H ≤ G·U; under `Bins` and C4.50's `Windows p R n k t`,
a·L ≤ H + (n² + 5n|F| + 2n + 1)|X||Y| and H ≤ a·U, a the product of the internally distinct in-S counts of X and
Y; the same with the slots exchanged. The loss is on the scale p|X||Y|; relative to H it is
K·λ^(−2n−1)/p (at n = 800, |F| ≤ n, λ ≥ 3/4: content only from p ≈ 4·10^206). It is a reference count; it is
not the record's two-stage event of C4.36 §5.1."
Must not state: (5); the identification with the path event of the continued draw (242's `transfer`); the
normalised probability; the full-path density; the double hit; (4); the bound on T; (6); the chain;
conjecture 4; that the equal-offset marginal step of the draw is removed.

## Lean files

[R] Three modules, 19 theorems (7 + 6 + 6, counted). Scan of the brief's rule 5 tokens over the three files:
no hit. Lean not compiled by me. The compile report `compile-2026-12-29f/REPORT.md` existed when my verdicts
were written and was read only then: all three modules exit 0 with warnings as errors on top of 82 modules;
18 theorems use the three standard axioms, `thin` only propext and Quot.sound; its statements of `event`,
`baseSet`, `count_pairs`, `sandwich`, `full_hit`, `other_slot`, `product_loss` agree with my reading above
(including no coprimality in count_pairs, coprimality without width in sandwich, C = 4 and D = 1). No
difference found.

## Not checked

C4.51's last-letter convention (read only through pull request 240); the heuristic sizes in (e) (a ≈ λ^(2n)|X||Y|
is not a theorem anywhere here); the issue text of claim 243 itself (rules taken from the assignment's list);
pull requests 240 and 242 beyond the lines cited.

## Rule breaches

Slips of mine on ivory: the two main counting runs used the full wrapper (`nice -n 19 ionice -c3`, `ulimit -v`,
`timeout 20`) after a load reading (0.08, 0.02); the Windows search and the two threshold runs used `nice -n 19`
and `timeout` (15 or 20 s) without `ionice`/`ulimit` and without a fresh load reading; four result-summary calls
(parsing my output files, under a second each) ran under `timeout 10` without `nice`. All ended in seconds. M4:
busy count 0 read in a call of its own before the one start; one detached run (nice 19), looked at once, finished;
outputs copied here. Nothing under /tmp or /dev/shm; no contributed script run; nothing of mine left running on
ivory or the M4 (checked at 07:37 UTC by `date -u` in the same call).
