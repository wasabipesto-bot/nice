# PR 248 (`contrib/lumen/deep-window/`, claim 247), referee B

Written 12:05 UTC 2026-12-29 (`date -u` before writing). Brief `BRIEF-CHECK.md`, assignment `ASSIGNMENTS-2026-12-29g.md`
(PR 248, points (a)-(k)) with the in-force parts of `-29b` and `-26`. Files: `pr248/B/` (FIRST.md, own.py, outputs).
Marks: [P] proved by me in writing, [L] read (place), [C] computed by my own program (exhaustive or not), [J] judgement.
Lean not compiled by me. FIRST.md was written before any contributed Lean file, check.py or referee report of C4-FW was
read; A's files and the PR 246 folder were not read. **Conjecture 4 is OPEN. C4.55 is on paper, conditional, asymptotic,
read here only; nothing here proves or decides conjecture 4.**

## Verdict

**PROVED AS STATED (given the clean compile), with one gap in the packaging of `deep_trial` (G1 below) and no error.**
No error found in the contribution. **No error found in our report `W3/C4-FW.md`** (Lemma W, D1-D5 with the dated notes);
one wording slip (S1). No step of the report needs a hypothesis the report does not state. Every Lean statement is the
report's statement or a more general one (weaker hypotheses), except `parameters` (a different bound, same use) and
`deep_trial` (an existential set E where SUF⁺ needs every filtered child: G1).

## Errors or gaps, first

- **G1 (contribution, packaging; repairable in a few lines).** `deep_trial` says: ∃ E with |E| ≥ L^m such that for
  every e ∈ E ... [L `DeepTrial.lean` l. 39-42]. E comes from `suffix_count`/`grow`, whose induction picks each subtree
  set by `Classical.choose` of an existential (`DeepCount.lean` l. 46-47), so the statement guarantees nothing for a
  zone-L-passing e outside E. The report's SUF⁺ (§3 step (3)) draws among ALL passing children, so its output need not
  lie in E. What D6 needs, "for EVERY e < p^(2s+m), e ≡ a (mod p^(2s)), whose zone-L digits at h₀ lie in A, there is one
  u with ∀ h ≡ h₀: passes", is NOT a stated theorem; it follows by the same seven lines as the proof of `deep_trial`
  (l. 47-73 use a member of E only through `hlt`, `heq`, `hgood`), from `complete`, `shift_count` (stated for EVERY unit η),
  `bottom`, `window`, `low_power` [P, by reading the proof: nothing else of E is used]. No-dead-end per node, which is
  all D3 needs of zone L, is `children` + `suffix_sweep` [L `DeepCount.lean` l. 15-24, `DeepZones.lean` l. 34-51].
  The record must not say that `deep_trial` covers every output of SUF⁺; it may say the per-e form follows from the
  stated lemmas.
- **S1 (our report, wording only).** D5 (C4-FW l. 180): "The residue in (4) exists with u < b − 1 since Q^δp^(3δ) ≥
  b·p^(2s)". Existence of u < b − 1 holds because Q^k·p^(2s+m) is a unit mod b − 1 (b ≡ 1); the inequality gives
  η < p^s·Q^δ, hence y < B. Step (4) itself (l. 144-145) says it correctly; Lean `affine`/`complete`/`fit` separate the
  two. No dated note is needed beyond, at most, this sentence; the claim is unchanged.
- Nothing else found. In particular D3's repaired fact (b) (W mod Q^(i+1)), D4's repaired wording (no constancy of
  higher bins), and δ least with the b factor are all confirmed below.

## (a) Statement audit (report sentence → Lean)  [L the Lean sources in full; compile report l. 184-256 agrees]

| report | Lean | relation |
|---|---|---|
| Lemma W: n³/b^(2s) floor = ⌊Q^mζ³/p^(2s)⌋ | `factor`, `quotient` (any η, x; 3δ ≤ s) | same, any η |
| Lemma W: W mod b^(i+1) a function of ζ mod p^(2s+i+1), Q^max(0,i+1−m) | `locality` (j = i+1; Q-exponent j−(s−3δ) truncated) | same |
| Lemma W: independent of t | `translated` (any x ≡ h mod M, j = s) | same |
| D1 digit list | `window` (needs `rootLen (pQ) = 2s`, any η, not only η < p^sQ^δ) | same, slightly general |
| D2 low words, d = 2, 3 | `low_power` (all d ≥ 2; η ≡ Q^δ y mod p^s, 3δ ≤ s) | same, d > 3 extra (unused by the pin) |
| fact (a) | `Sweep` field `lower` + `bin` + `splitMod` | same |
| fact (b), repaired (W mod Q^(i+1)) | `sweep`: hypothesis ζ_c ≡ ζ (mod Q^(i+1−m)) and ζ_c ≡ ζ + p^(2s+i)Cc (mod p^(2s+i+1)), gcd(p,3CζQ)=1, ANY higher completion per child | stronger (general C, completions), sufficient for the report's use |
| D3 | `suffix_sweep` (i < m, C = 1, shift needed only mod p^(s+i+1), each child its own completion); `bottom` | same, repaired; no Q^s invariant |
| D4, repaired | `shift_sweep` (C = Q^δ, H_c ≡ h + p^(s+i)c mod p^(s+i+1), H_c ≡ h mod Q^(2δ)); `shifts` (CRT, free tail) | same; nothing asserted above i |
| D5 | `fit`, `affine`, `complete`, `unit_of_congr`, `initial` | same |
| D5 size / Setting δ bound | `parameters`: p^L ≤ Q, L ≥ 6, s ≥ 16 ⇒ least δ ≤ ⌊(2s+2L+3)/(L+3)⌋, 3δ < s, 2k ≥ s | different bound, same use (see (e)) |
| D3/D4 counts | `children`, `grow`, `suffix_count`, `shift_count`, `fiber`, `fiber_size` | counting form of the probability |
| D1-D5 together | `deep_trial`, `passes` | see G1 and (f) |

Hypotheses Lean has that the report does not state: none outside the report's setting. b = 10s is the setting's
s = b/10 (used only for rootLen = 2s, `DeepTrial.lean` l. 64); gcd(p, 3Q) = 1 follows from p > 5 prime, p ∤ Q; the seed
a unit mod p is C4.44's "u ≡ 2 (mod p)" (D5); a ≡ Q^δ y (mod p^s), a < p^(2s) is the report's e after step (2)
(`initial` covers every middle block). Hypotheses the report has that Lean does not need: p prime (composite p works:
[C] p = 4 below), p > 5 (only p ∤ 3), p^6 ≤ Q ≤ p^A (only in `parameters`, as p^L ≤ Q, L ≥ 6), δ LEAST (only the
inequality Q^δp^(3δ) ≥ b·p^(2s) and 3δ ≤ s), 10 | b beyond b = 10s. Edge cases: p = 1 is admitted (trivial bins of one
letter) [C: Lemma W at (1, 50, 5)]; L = 0 gives trivial counts (0^0 = 1 when m = 0 or δ = 0 is still true: [C] holed
alphabet at (2, 45, 9), E = 1 ≥ 0^0).

## (b) The pinned definitions

[L `Basic.lean` l. 23-26, 59; `Statements.lean` l. 85-89 (joinWindow), 77-83 (forcedDigits), 93-95 (JoinPasses); our
`pinned.py` l. 23-84.] joinWindow b x y = [dig b ((x·b^s'+y)³) (rootLen b + i) | i < s'], s' = rootLen b / 2.
rootLen(10s) = ⌊(10s+3)/5⌋ = 2s for every s ≥ 0, so s' = s and the window is digits 2s … 3s − 1 of n³ [P]; Lean proves
it by `omega` from hb (`DeepTrial.lean` l. 64). [C] own window = `pinned.join_window` at every b = 10s case (W.out).
`passes` requires: Y < B, Y ≡ r (mod b − 1), p ∤ η, and ≥ L^(3δ) fibre shifts H such that for EVERY x ≡ H (mod M) every
letter of the window is in A, and for every d ≥ 2 the low s digits of (xB + Y)^d equal those of (Q^s y)^d (ordered,
zeros included). Against the report: the report's event for the suffix is "window ⊆ T ∖ E(y) and C4.44 (2) for y";
with A = T ∖ E(Q^s y) and E(Y) = E(Q^s y) (the low-word clause, d = 2, 3) this is the window part of the report's event,
no more and no less. NOT in `passes` (and not claimed): n ∈ A_b (length, digit sum), nodup of forcedDigits, D(x) (the
two commonTop lists), the prefix. The report needs of the common high digits only D(x) ⊆ Z ∪ U with no repeat (C4.43,
PRE, D6's pass equivalence): none of that is formalised, correctly said so in the notes.

## (c) Lemma W, D1, D2  [P own derivation in FIRST.md; C W.out]

n = Q^k ζ, 3k − 2s = m ≥ 0, so ⌊n³/b^(2s)⌋ = ⌊Q^mζ³/p^(2s)⌋ exactly (Q^(2s) cancels in an integer quotient). ⌊G/P⌋ mod N
needs G mod P·N; CRT on p^(2s+j)·Q^j gives ζ mod p^(2s+j) and (Q^mζ³ mod Q^j) i.e. ζ mod Q^(max(0, j−m)). x ↦ x + M
moves G by a multiple of p^(3s)Q^s = p^(2s)·B. D2: n^d ≡ Q^(kd)η^d (mod p^s) since ζ ≡ η, ≡ 0 (mod Q^s) since kd ≥ 2k ≥ s;
equal to (Q^sy)^d iff η^d ≡ Q^(δd) y^d, implied by η ≡ Q^δ y. d = 1 fails (n ≢ 0 mod Q^s). All match the Lean.
[C] at (2,45,9),(2,65,13),(2,85,17),(7,1000,700),(4,255,102),(1,50,5),(5,162,81), and (7,1000,700) at δ = 214: Lemma W
by direct cubing, translation (t up to 10^6), pinned window, locality at random j, D2 for d = 2..5: all pass (200/200).
Mutants fail: readout Q^(m±1) and window at 2s ± 1 (200/200 differ); locality with p^(2s+j−1) fails whenever j ≥ 1 and
the multiplier is a unit (it cannot fail at j = 0 or at p = 1); d = 1 low word differs (200/200). d > 3 is worth nothing
for the pin (forcedDigits uses squares and cubes only).

## (d) The sweeps  [L DeepSweep.lean, DeepZones.lean; C S.out]

`Sweep` fields: `lower` (all children ≡ base mod b^i, untruncated readout), `bin` (digit i ≡ base digit i mod Q),
`full` (every d < b of that residue hit by exactly one c). `whole` derives injectivity from `hit` and surjectivity by
finiteness on Fin p; `cube_cancel` cancels x² + xy + y² ≡ 3v² (a unit when p ∤ 3v); `recover` cancels Q^m; `sweep`
cancels p^(2s+i)·C. 3 enters only through `cube_cancel`; p = 3 is excluded by `h3`. [C] p = 3 negative control
(3, 1000, 300): L and T sweeps fail as they must. Composite p = 4 (4, 255, 102, δ = 30, m = 12): all sweeps pass for a
unit ζ (prime p not needed) [C].
[C] Every position 0 … s − 1 at (2,45,9), (2,65,13), (2,85,17) (20 random (η, h, higher completions) each), and at
(7,1000,700) positions 0, 54, 55, 56, 699 (zone boundary m − 1 = 54, m = 55), (4,255,102) at 0, 11, 12, 13, 41, 42, 101:
lower digits fixed and one whole bin, each letter once: all pass. Mutants: zone T swept through η (C = 1) fails at
every zone-T position; the shift's Q coordinate NOT held fixed fails (in some of the random cases) at every zone-T
position with j = i − m ≥ δ, and never at j < δ. **Finding
(not a defect):** for j < δ the Q coordinate of h is invisible (ζ's Q-part from x is p^sQ^δ x, and digit m + j needs
ζ mod Q^(j+1) only), so the hypothesis "≡ h mod Q^(2δ)" is needed in full only at the top; this is referee A's side
remark on his M4 at s − 3δ, extended to all j < δ.
The two invariants the notes say FAIL: zone L, W mod Q^s moved in 20/20 random η-moves at (2,85,17) and (4,255,102);
zone T, some higher digit's bin moved in 14 of 15 positions at (2,85,17) (not at i = s − 1). The repaired report
claims neither (dated notes at l. 98-99 and 175-179) [L].

## (e) D5

`parameters` [P]: (L+3)δ ≥ 2s + L + 1 ⇒ Q^(δ−1)p^(3δ) ≥ p^(L(δ−1)+3δ) ≥ p^(2s+1), i.e. Q^δp^(3δ) ≥ b·p^(2s); the least δ is
≤ ⌈(2s+L+1)/(L+3)⌉ ≤ ⌊(2s+2L+3)/(L+3)⌋ = 2 + ⌊(2s−3)/(L+3)⌋; then 3δ ≤ (2s+15)/3 < s iff s ≥ 16, and 2k ≥ s. [C] grid of
3078 (p ∈ {1,2,4,5,7,11,13,17,25,49}, L = 6..14, Q near p^L, s up to 2000): 0 violations; with Q = p^6, s ≤ 15 the
conclusion 3δ < s fails in 44 cases, so s ≥ 16 is needed. Against the report's "δ ≤ 2s/(log_pQ + 3) + 2": a different
bound; Lean's is LARGER in 553 of the 3078 cases (L = ⌊log_p Q⌋ < log_p Q), both o(s) as log_p Q → ∞, and the report
uses only 3δ < s, 2k ≥ s, δ = o(s). The report's own bound I re-derived [P]: least δ ≤ ⌈(2s + 1 + λ)/(λ + 3)⌉ < 2s/(λ+3)
+ 2, λ = log_p Q. `affine`: Q^k·p^(2s+m) is a unit mod b − 1. `fit`: η < p^(2s+m)(u+1) ≤ p^(2s+m)·b ≤ p^sQ^δ (the last
step is exactly the split inequality times p^s / p^(3δ)), Y < B strictly. The residue r: Y ≡ r with x ≡ −r makes
n ≡ 0 (mod b − 1), which is the digit-sum residue for even b; the report uses it for n ∈ A_b (not formalised).
[C] (7,1000,700): least δ 215, 214 without the b factor; at δ = 214, e = p^(3s−3δ) − 1: Y ≥ B for 6973 of the 6999
u < b − 1 (u = b − 2 included).

## (f) The counts and the order of the quantifiers

`deep_trial`, in order: ∀ p, Q, s, δ, L, a, y, A with the hypotheses, ∀ r, ∀ h₀ (any natural; only h₀ mod p^(s+m)
matters) ∃ E (|E| ≥ L^m; each e < p^(2s+m), e ≡ a mod p^(2s)) ∀ e ∈ E ∃ u < b − 1 ∀ h < M with h ≡ h₀ (mod p^(s+m))
∃ S (|S| ≥ L^(3δ), S ⊆ fibre(h)) ∀ H ∈ S ∀ x ≡ H (mod M): low words and window ⊆ A.
Who knows what: E and u are fixed knowing h₀ (and y, a, r, A, L), not h's top 3δ p-digits and not h mod Q^(2δ); S
depends on h (its Q coordinate) and on e, u; the pass is uniform in the prefix x. **This is the order D3, D4, D6 need**
[P]: SUF⁺ reads h_p mod p^(s+m) only (C4-FW l. 172; referee A §F); conditional on (h₀, h_Q) the top 3δ p-digits of a
uniform h are uniform on the fibre, which has exactly p^(3δ) members (`fiber_size`; [C] by enumeration), so
Pr[zone T | e, u, h₀, h_Q] ≥ L^(3δ)/p^(3δ); the prefix chooses x after h, covered by "∀ x ≡ H". The one mismatch is G1
(E existential). Counts against referee A's exact count: Lean gives ≥ L^(3δ) only; with exactly c letters in every bin
the count is exactly c^(3δ) (A's l. 120-124). [C] at (2,45,9), (2,65,13), (2,85,17): c = 1 gives exactly 1 passing shift
of 2^(3δ) in every fibre (1024 fibres at (2,45,9), all 512 h₀); c = 2 (all letters) gives exactly 2^(3δ); zone L gives
exactly c^m e's; unequal bins give counts between. With L = ⌈.03p⌉ this is ≥ .03^(3δ), the report's cost.
The notes' remark on (L/p)^m: **right** [P]. D3's trial filters children (never a dead end when L ≥ 1), so zone L
costs nothing in D6's bound (C4-FW l. 185: no (L/p)^m factor); multiplying by (L/p)^m would be the cost of an unfiltered
draw. What the Lean counts do NOT say: the law of SUF⁺'s output, any probability over the public draw (permutation, Z,
T, r, the bin check), that Bins holds (C4.44 §5/§6 concentration on counted seeds: referee C's Input S), PRE (Input P),
D6's averaging, the independence statement itself (it is encoded only by the quantifier order plus `fiber_size`).

## (g) Against the report as a whole

In Lean (given the compile): Lemma W, D1, D2, facts (a)/(b) in repaired form, D3 and D4 as exact sweeps, D5's finite
part, and the counting forms of D3/D4 with Bins as a HYPOTHESIS. Not in Lean: the per-bin bound itself (Input S), the
prefix trial at modulus p^(2s)Q^(2δ) (Input P; C4.43 at this modulus, read once by referee B of C4-FW), D6, the pass
equivalence (n ∈ A_b, D(x), `band`, `forced_exact`), the schedule and δ = o(s) in C4.44's regime, C4.44 §9's
reduction, Proposition H, Lemma T, F0-F4. The formalisation shows no step of the report to need an unstated hypothesis
and none to be wrong; S1 is wording. No dated note at C4.55 is needed for correctness; an optional one could record
S1. It rests on nothing outside the repository except Mathlib: the cited definitions are the 74-line `Pinned` cut from
the repository's copy of the outside statement files (compile report l. 90-102: byte-identical to the 1227g copy).

## (h) The claim's rules (issue 247), one by one

Integer division with actual carries: met (`quotient`, `readout` are ℕ-division; `splitMod` keeps the carry). Lower
digits fixed and the current digit sweeping exactly its p letters for arbitrary permitted higher completions: met
(`sweep` per-child completions; `shifts` free tail). Q coordinate held fixed in D4: met. No constancy of higher bins,
no full Q^s invariant in D3: met (Sweep asserts nothing above i). Exact small cases against direct cubing with a
nonzero translate (t = 2, 3), the zone boundary, a size control dropping b: met in check.py [L], and by me [C].
Stop at the first counterexample: none found. No asymptotics, seed concentration, D6, conjecture status: met.

## (i) My programs  (`B/own.py`, standard library, exact integers; outputs `B/*.out`)

Written from C4-FW and our `pinned.py` (imported for `join_window`, `low_digits` only). Parts: W (Lemma W, translation,
pinned window, locality, D2, mutants), S (both sweeps, every position at three p = 2 cases, boundary positions at
(7,1000,700), (4,255,102), negative control p = 3), inv (the two failing invariants), T/F (deep_trial by enumeration),
X (check.py's exhaustive case), P ((7,1000,700) path), D5 (parameters grid). Least splits: (2,45,9) δ = 3, m = 0;
(2,65,13) δ = 4, m = 1; (2,85,17) δ = 5, m = 2 (3δ ≤ s in each); p = 5, Q = 2s: first s with 3δ ≤ s is s = 81 (δ = 27,
m = 0), not 66. **Full enumeration of `deep_trial`** (M4, 4 min, one process): for each case, alphabets {one letter
per bin, unequal random, all, one bin empty (L = 0), exactly one per bin}, every e < p^(2s+m) with e ≡ a, every one of
the p^(3δ) fibre shifts, two x per H (x = H and H + tM), Q coordinates 0 and random. Results: |E| ≥ L^m and = c^m for
equal bins; for every e: u < b − 1, Y < B, Y ≡ r, p ∤ η; low words equal for d = 2, 3; counts ≥ L^(3δ), = c^(3δ) for
equal bins; zone-L digits independent of h's top digits and of u. At (2,45,9) every h₀ < 2^9 (512) with two alphabets:
no failure. Mutants: L^(3δ+1) fails (all letters: 2^(3δ) < 2^(3δ+1)); L^(m+1) fails (E = 2^m); the fibre taken mod
p^(s+m−1) fails as a FRACTION (c = 1: 1 of 2^(3δ+1) < (1/2)^(3δ)) but cannot fail as an absolute count ≥ L^(3δ), since
that fibre contains the true one. Not reachable: p^(3δ) fibres beyond p = 2 (7^645 at the pinned size); all Q
coordinates (45^6 and more); the probability over the public draw.

## (j) The contributed `check.py` (read, not run)

What it tests: (1) 275 least splits on q = p^e + 1, p ∈ {2,5,7,11,17}, e = 6..16, s ∈ {16,17,25,100,700} against
`parameters`' bound and 3δ < s, 2k ≥ s: arithmetic only, none has b = 10s, and for p = 2, q = 2^e + 1 is divisible by 3
for odd e (irrelevant at p = 2). [C] reproduced: 275 of 275, 0 with b = 10s. (2) (5, 2^21, 7, δ = 2): b ≠ 10s, so the
window there is "digits 2s … 3s − 1", NOT joinWindow, and the case is outside `deep_trial`'s hb; it tests the
arithmetic of D1-D5, independent of Lean and of `window` (direct cubing vs the closed form, t = 0, 2), not circular.
Alphabet = first ell letters of every bin, so counts are exact (ell^(3δ), ell^m), stronger than the Lean ≥. [C]
reproduced with my own code and its data as data: 78,125 pairs, exactly 2 passing extensions, 64 passing shifts each.
(3) (7,1000,700): least split 215, 214 without b, one greedy path of 55 + 645 = 700 positions with three letters per bin,
compared with OUR pinned.py at t = 3; inside deep_trial's hypotheses but Q < p^6 (outside the report's setting). [C]
reproduced independently: path passes all 700, Y < B, Y ≡ r, both low words, H ≡ h₀, H ≡ h_Q; 215/214; Y ≥ B at 214.
Vacuous or weak parts: `sweep`'s assert of exactly ell allowed children is implied by the bijection; the sweep tests
cover i ∈ {0, m − 1} and {m, s − 1} only; one seed, one h₀, one h_Q; "grouped" enumeration does not apply here (that
is PR 246). It loads our pinned.py by path (run_path): fine, it is ours.

## (k) The record

May state (given the clean compile of `compile-2026-12-29g`, which I compared with my reading: statements, hypotheses,
31 theorems, axioms standard; it agrees in every point, including the quantifier order, and does not mention G1):
"PR 248 proves in Lean (namespace `Lumen.Deep`) the finite identities of Theorem D of C4.55: Lemma W and D1-D2 (`window`,
`locality`, `low_power`), the exact one-bin sweeps of D3 and D4 with arbitrary higher completions and the shift's
Q^(2δ) coordinate fixed (`suffix_sweep`, `shift_sweep`), D5's finite part (`fit`, `complete`, `parameters` with its own
bound), and the counts: for b = pQ = 10s, gcd(p, 3Q) = 1, 3δ ≤ s, Q^δp^(3δ) ≥ b·p^(2s), a unit seed and the HYPOTHESIS
`Bins` (≥ L letters of A in every bin mod Q), given h₀ = h mod p^(s+m) there is a set of ≥ L^m suffix values e, each
with one u, such that for every h ≡ h₀ at least L^(3δ) of the exactly p^(3δ) shifts of the fibre of h pass the whole
window into A, with both low words kept, for every prefix x in the class (order: e, u before h's top digits and Q
coordinate; good shifts depend on h). The same holds for every zone-L-passing e by the stated lemmas, not by a stated
theorem." Item A1 of target A then reads: "finite identities of Theorem D: in Lean (PR 248); left: the per-bin bound
(Input S), the prefix at p^(2s)Q^(2δ) (Input P), D6, the pass equivalence, the schedule; conjecture 4 open".
Must NOT state: the seed concentration or that Bins holds; the prefix trial; D6 or any probability over the public
draw; the schedule; C4.44 §9's reduction; that Theorem D or C4.55 is proved in Lean; anything on conjecture 4 beyond
"open". C4.55 stays "on paper, conditional, asymptotic, read here only".

## Not checked

The Lean compile (not mine; read the report). Input S, Input P, D6, C4.44 itself. Full enumeration beyond p = 2 and
beyond two Q coordinates per case. Every h₀ at (2,65,13) and (2,85,17) (40 and 4 sampled). `reproduce.sh` beyond a
grep for `cache`/`lake` (it offers `lake exe cache get` under GET_CACHE=1).

## Rules and slips

Two short Python calls on ivory ran WITHOUT the rule's wrapper (no nice, no timeout): one arithmetic one-liner listing
least splits, and one in-place text edit of my own script; each under a second. Every other ivory run was under
`nice -n 19 ionice -c3`, ulimit, `timeout 20`, after reading the load (0.12-0.92), each a few seconds. One detached M4
run (busy count 0 read in a call of its own before the start, nice 19, one process, PID and marker), looked at once,
finished; outputs copied here, no paths or tracebacks in them (a traceback with a path written to W.out on a first
ivory run was overwritten). Nothing under /tmp or /dev/shm; no Lean, cargo, lake or npm; no contributed script run;
no agents. Nothing of mine is left running on ivory or on the M4.
