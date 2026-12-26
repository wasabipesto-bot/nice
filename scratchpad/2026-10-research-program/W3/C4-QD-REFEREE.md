# Referee report on W3/C4-QD.md ((Q_S): assessment and design; recommendation to close)

Files: `W3/c4qd-ref/`. M4 folder: `w3-c4m-ref/qd`. Read: `W3/BRIEF-C4QD.md` (whole), `W3/C4-QD.md` (293 lines, whole),
the pinned `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean` lines 95–122, `W3/C4-REFUTE.md` §2 (lines
93–135) and Lemma R (lines 322–345), `W3/C4-Q.md` §1 (in my C4-M8 job); `EXPERIMENTS.md` headings and lines named below. Not
read: `W3/c4qd/qd.py` (none of the author's code was used), the author's outputs except the numbers in the report.

## 0. Step 0 first: TRUE

**The pinned statement** (`Statements.lean` lines 116–122):
`conj4 := ∃ δ > 0, ∃ p C k, ∀ b ≥ 2, ∀ X Y, JoinInput b X Y → RAM.RunsWithin p (input)
(C·b^k·(1 + (max |X| |Y|)^(2−δ) + (joinOutput b X Y).length)) (output is a permutation of joinOutput b X Y)`.
- **Z is the output size and it is inside the bound:** Z = `(joinOutput b X Y).length`, the number of passing pairs, added
  to M^(2−δ) in the allowed cost. On an all-pass rectangle Z = |X|·|Y| ≥ min(|X|, |Y|)², and the trivial join (|X|·|Y| tests,
  each poly(b) in the pinned cost model, `C4-REFUTE.md` §2, lines 124–129: "one test of `JoinPasses` costs poly(b). Writing
  the output costs Z·poly(b), inside the bound") runs within C·b^k·Z for suitable C, k. **So large all-pass rectangles
  contradict nothing**, at any exponent and any size of the lists against b.
- **No other reading** of the pinned text makes them refute it: the bound is a sum, not a max; the cost model charges bit
  lengths (`C4-REFUTE.md` §2: "I see no artifact of the model that helps either side"); the lists may be as long as
  b^ℓ and the bound still carries Z. I found no reading under which (Q) contradicts `conj4`. **The author's step 0 is
  right, and the brief's sentence "(Q) … would decide it without any hardness assumption" is false.**
- **Lemma R** (`C4-REFUTE.md` lines 322–330): a pointwise reduction φ, ψ from Orthogonal Vectors ("passes ⟺ ⟨u, v⟩ = 0") yields
  valid lists of 2^⌊d/2⌋ × 2^⌈d/2⌉ entries on which every pair passes. With b ≤ poly(d) the sides are ≥ 2^(b^c). So **(Q)
  "yes" is a necessary condition for such a reduction**, exactly as the author says; Lemma R says nothing more (it is
  not sufficient, and it concerns pointwise reductions only; the remark after it extends it to several copies per vector
  and one-sided error).
- **What would refute it** (the author's §1): conditionally, Proposition E with Theorem I of `W3/C4-QS.md` against the
  Orthogonal Vectors conjecture; I did not reread those (they are refereed entries of C4.5) and take the citation as given.

## 1. The [P] statements

| Statement | Verdict | Notes |
|---|---|---|
| e = 1 forces 0 ∈ win(y) (§2) | proved as stated | ⌊y³/b^(2s+1)⌋ < b^(s−1), so window digit s − 1 is 0 |
| Lemma D (a)–(c) | proved as stated | (a) Q^(k+1) \| Q^(2γ) \| y² as k + 1 ≤ s ≤ 2γ; N = Q^(k+1)m_k; (b) N < b^(k+1); (c) k = s − 1. Cube with 3γ ≥ s. [C] mine: 2,000 random η at (b, P) = (57, 3), (60, 5), (70, 7), (91, 7), both powers, all s digits, the formula and (a): 0 failures |
| (D1) | **proved after a one-word repair** | "for P prime and y a unit mod P the new digit moves a_k bijectively": for the square this needs P odd (the step is 2y·Q^γ·t), for the cube P ∤ 3 (3y²·Q^γ·t). At P = 2 and P = 3 it is false as written, and (D2), (D3) treat exactly those cases; read "P prime, P ∤ 6" |
| (D2) P = 2: a repeat in every E(y), Y_Z = ∅ | proved as stated | level-0 digits Q·(Q^(−1)y^j mod P) equal iff P \| y²(y − 1); always for P = 2. [C] mine: (58, 2), all 64 η: 64 repeats |
| (D3) P = 3: y ≡ 2 (mod 3); cube labels with no free digit | proved as stated | (y + 3^k u)³ ≡ y³ (mod 3^(k+1)) for k ≥ 1. [C] mine: (57, 3), (60, 3): 486 of 729 η repeat at level 0, survivors y ≡ 2 only; the cube digit k ≥ 1 unchanged by η → η + 3^k at every η, k: 0 failures. (70, 7): survivors y ≡ 2…6, 2/7 repeat |
| Lemma BL | proved as stated | y² = y₀² + 2y₀Q^γP^K t + Q^(2γ)P^(2K)t², last term over P^(k+1) integral for k + 1 ≤ 2K; cube likewise |
| Lemma X2 | proved as stated | needs x ≤ (B − 1)/2 (stated) and N ≥ b^(s−1); then N < b^s, len(N) = s, both squares have top part N. [C] mine: (57, 3), (60, 3), (141, 3): 0 failures. **Caution on both our tests:** at b = 57 and 60 the admissible j are only 1…4 and 1…5, so the 2,266 / 2,422 "samples" are repeats of at most five cases (the author's 2,266 at b = 57 is the same artefact of sampling with replacement); only b = 141 (j up to 52,961) is a real test |
| Lemma PB | proved as stated (one degenerate case) | if some A_i is empty the product is empty and "pairwise disjoint" need not hold; the bound ∏\|A_i\| ≤ (b/m)^m holds anyway. b·(b/(4s²))^s < 1 at b ≥ 100 (s ≥ 10 there; the report uses s ≥ 9.4, also enough) |

**Smallest counterexample:** none to a statement as repaired; to (D1) as written, P = 2 (any y) and P = 3.

## 2. The counts of §6

My own exhaustive count (`qdr.py tree`, the d low digits of y² and y³ for y = Q^γ·η, η mod P^d, γ of Proposition F, model
P^d·(b)_(2d)/b^(2d)) reproduces the author's numbers exactly at four entries:

| b | P | d | T_d (mine) | ratio (mine) | report |
|---|---|---|---|---|---|
| 57 | 3 | 6 | 118 | 0.5620 | 118, 0.562 |
| 60 | 3 | 6 | 108 | 0.4811 | 108, 0.481 |
| 60 | 5 | 6 | 3,417 | 0.7102 | 3,417, 0.710 |
| 93 | 3 | 9 | 1,415 | 0.4176 | 1,415, 0.418 |

The reading of them ("freezes as ρ_d does in TL.6") is [J] on seven and three small bases with Z = ∅ and no window, as the
author says.

## 3. The design and the verdict

- **Labels.** [P] for L1 is earned (§1 above). L2's "method: TL.6 transferred" is honestly marked [J] in §4(b) and §9, with
  the obstacle named (the survival bound needs P ≥ P₀ ≈ e^1500 with TL.6's constants; the early levels on P-adic grids).
  L3's method (Weyl sums against one interval per digit) is named with its obstacle (major arcs). L5 is [P] given the
  others. **These labels are honest.**
- **"L4 has no method" is too strong as a statement of our record.** The record has methods for the joint top digits of
  n² and n³, the objects of the prefix lists: SL.3 (`W2/P4T2-BAND-JOINT.md`: one band digit jointly with the top digits,
  Lemmas JT and TOP, a two-sided count with up to about c₁(ln b)³/ln ln b labels prescribed), LEAN610.6 (cubic phase with
  rational coefficients, `WeylTop.invTop`, roots with one leading digit), and C10.0/EX.12 (Weyl-sum control of every
  position except a band of leading digits). None of them reaches what L4 needs (about 3s/2 ≈ 3b/20 undesigned labels
  distinct and inside Z, at density e^(−Θ(b))): they reach polylogarithmically many labels, or stop at the leading band.
  The fair statement is: **"L4 has no method in the record that reaches a positive proportion of the labels; the nearest
  are SL.3 and the WeylTop sums, which reach about (ln b)³/ln ln b labels."** The author's §9 says the claim was judged from
  headings; this is where that shows.
- **Verdict on closing.** The kill criterion's continuation condition is not met (three open lemmas; the author is right),
  and its closing condition is not met literally (the author says so). With step 0 true, the recommendation to close is
  **sound**: (Q_S), even proved, would not decide conjecture 4 and does not give Proposition E. I agree with closing the
  (Q_S) line as a route to conjecture 4. A P-adic tail law (L2) would be a result in its own right; closing does not
  forbid it, and the record should say so.
- **The literature sentence of §5** is [J] from memory. In our files: Mauduit–Rivat appears only as the method behind EX.12
  ("the double van der Corput method of Mauduit–Rivat and Drmota–Mauduit–Rivat along squares", referee's words), and
  EX.12's referee marks the papers "not checked"; Maynard's work on restricted digits does not appear in our files. **Mark
  the sentence as unchecked**, with EX.12 as the only place in the record that names Mauduit–Rivat.

## 4. What the record may state, and must not

**May state:** *C4QD (2026-12-26): (Q) and (Q_S) do not decide conjecture 4: in the pinned statement the allowed cost is
C·b^k·(1 + M^(2−δ) + Z) with Z the number of passing pairs, so an all-pass rectangle, of any size, contradicts nothing; (Q)
is only a necessary condition for a pointwise reduction from Orthogonal Vectors (Lemma R). On Proposition F's families the
suffix labels are the base-b digits of w/P^s (Lemma D): P = 2 forces a repeat in every suffix list, P = 3 leaves the cube
labels without a free digit; inside a block the labels are affine in the new digits (Lemma BL); at e = 0, s even, the prefix
square list is the digit string of P^(3s)j² (Lemma X2); product targets give less than one entry (Lemma PB). Exact counts of
the suffix tree follow the model with a frozen ratio after level 0. A proof of (Q_S) would need three open lemmas (a P-adic
tail law, a window count, a prefix count for which no method in the record reaches a positive proportion of the labels).
The (Q_S) line is closed as a route to conjecture 4.*
**Must not state:** that (Q) or (Q_S) would refute conjecture 4 (the earlier sentence of the brief, and any public line
that repeats it, should be corrected); that the prefix count has "no method" without the qualifier; anything from the
literature sentence as checked; that the line was closed by a counting obstruction (it was not: P = 2 only).

## 5. Slips; what runs

- **I looked at the run early**: at 06:15:55 UTC against the due time 06:18 I had noted (it had finished at 06:15:01).
- My first busy count shared a call with a file edit; I read it again in a call of its own (0) before the start.
- One run on the M4 (06:15:00 UTC, `qdr.py`, python, one process, PID 73922 recorded in `qdr.pid` through `perl exec`);
  nothing copied to the M4 but my script; nothing computed on ivory (python there only for text edits of my files).
- **Nothing runs**: the run ended at 06:15:01 (marker `qdr.done`).
