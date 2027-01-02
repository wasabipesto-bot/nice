# Check A of pull request 364 (`contrib/lumen/slow-children/`, claim 363, namespace `Lumen.SlowChildren`)

Referee A. Lean not compiled by me (read as text; scan below). Files: `contrib-checks/pr364/A/` (`FIRST.md`,
`line.py`/`line.out`, `curved.py`/`curved1.out`, `curved2.out`, `curved3.out`, `thresholds.py`/`thresholds.out`).
Computation on the M4 (`line.py`, `curved.py`) and one sub-second arithmetic script on the shared reading machine (`thresholds.py`).

## Verdict

**PROVED AS STATED** (by reading every line of the seven modules and following the notes' proof), taking as given
the imported statements named below exactly as their sources state them. No error, no gap in the Lean argument.
One step is on paper only and outside Lean, as the notes say: that an actual long child inside a complete slow
unit gives a `Supports` witness; I checked it on paper (Q2) and found it correct. No end statement has content at
a reachable size (Q3, point 3).

**Recordable statement.** For q ∈ {3/2, 2/3}, naturals T ≥ 1, b, n, reals A, B with (32T⁴)⁵ ≤ b ≤ B,
B/8 ≤ A, A + n ≤ B, and weights w : ℕ → [0, 1] fixed first, there is E ⊆ {0, …, n−1} with 4T²·#E ≤ B such
that for every j < n outside E, all naturals u ≤ v ≤ b, every real z ∈ [(A+j)/B, (A+j+1)/B] and every
a ∈ [2/3, 1] with q·z^(q−1) = 1/a:
Σ_{u≤r<v} w_r·[Supports(Y_r, H_r)] ≤ (p_a/a)·Σ_{u≤r<v} w_r + 12b/T + 128/5, p_a = 2/5 + 19a/50,
where m = bB, Y_r(t) = m((b(A+j) + r + t)/m)^q, H_r(t) = q((b(A+j) + r + t)/m)^(q−1) and `Supports` = ∃ 0 ≤ s ≤ t ≤ 1
with Y_r(t) ≤ ⌊Y_r(s)⌋ + 1 and Y_r(t) − Y_r(s) ≥ 31/100 + (3/10)·H_r(s) (= d(1/H_r(s))) (`slow_units`);
the same with the last two terms replaced by (8/5)(16/B)Σw_r + 12b/T, given the regularity of the row
(`weighted`); and with w = 1_D for a finite D ⊆ ℕ, the number of r ∈ [u, v) ∩ D with `Supports` is at most
(p_a/a)·#D + 12b/T + 128/5 (`forbidden`, which also asks A + 1 ≤ B).

## Q1. Proved as stated? (A: reading every line)

- `SCGap`: `miss x y` is the open arc (0 < {z−x} < y−x); `miss_arc` gives C4.109's `Arc x (y−x)`; `at_edge`: for
  0 ≤ x, y ≤ 1, {z} ≤ x or {z} ≥ y implies miss = 0 (via {z} = {z−x} + x when that sum lies in [0, 1)): correct.
  `L h ε = 1 − d(1/h) + 3ε/10`, `R h ε = 1 + d(1/h) − h − 13ε/10`, `width_formula` d(1/h) = 31/100 + 3h/10 (true for
  every real h in Lean, 1/(1/h) = h unconditionally); `edges`: for h ∈ [1, 3/2], ε ∈ [0, 1/100]: 0 ≤ L < R ≤ 1
  (linear; L < R ⟺ 0.4h + 1.6ε < 0.62, worst 0.616 < 0.62); `gap_rate`: 1 − (R − L) = rate(a)/a + 8ε/5 for h = 1/a
  (identity, recomputed exactly).
- `SCFit.phase`: from `Control` (Y monotone on [0,1], Y(1) − Y(0) ≤ h + ε, H ≥ h − ε on [0,1]) and a witness (s, t):
  d(1/H(s)) ≥ D₀ − 0.3ε with D₀ = d(1/h). If ⌊Y(s)⌋ = ⌊Y(0)⌋: Y(0) ≤ Y(s) ≤ Y(t) − D₀ + 0.3ε ≤ ⌊Y(0)⌋ + 1 − D₀ + 0.3ε,
  so {Y(0)} ≤ L. Otherwise ⌊Y(s)⌋ ≥ ⌊Y(0)⌋ + 1, Y(1) ≥ Y(t) ≥ ⌊Y(0)⌋ + 1 + D₀ − 0.3ε and Y(0) ≥ Y(1) − h − ε gives
  {Y(0)} ≥ R. Both weak: correct, and every later cell is covered by the second case. `pointwise`: flag ≤ 1 − miss.
- `SCSlope`: `Row` (power, 0 < b, b ≤ B, B/8 ≤ A, A + 1 ≤ B); `of_grid` gives Row for A + j, j < n (A + j + 1 ≤ A + n);
  `within`: segment ⊆ [1/8, 1]; `sample_mem`: (bA + r + x)/(bB) ∈ [A/B, (A+1)/B] for r < b, x ∈ [0, 1];
  `slopes_close` from 356's `signed_gap` (|slope t − slope x| ≤ 16(t − x)) with t − x ≤ 1/B; `drift_bound` follows.
- `SCGraph`: strict increase (q > 0, positive base); `chord` by Mathlib's mean value theorem on [0, x] with 356's
  `derivative` at every point of [0, x]; `control`: Control(Y_r, H_r, slope q z, 16/B). Correct.
- `SCWeighted`: `good_rows` is C4.109's `all_arcs` verbatim (`Regular` is its inner clause); `at_origin`: Y_r(0) is
  C4.109's `value q A B b j r` (definitional); `weighted`: cost ≤ Σw(1 − miss) = W − Σw·miss ≤ W − ((R−L)W − 12b/T).
- `SCRecord`: `small_drift`: (32T⁴)⁵ ≥ 32⁵ = 33,554,432 ≥ 1600, so 16/B ≤ 1/100; `weight_bound` W ≤ v − u ≤ b;
  `upper`: (8/5)(16/B)W ≤ (8/5)·16·b/B ≤ 128/5; `slow_units`: E from `good_rows`, then `upper`.
- `SCMask`: `as_count` (Σ 1_D·flag = #bad), `mask_weight` (Σ_{[u,v)} 1_D ≤ #D), `forbidden` (Grid built from Row and
  A + n ≤ B; p_a/a ≥ 0). Correct.

## Q2. Is the object the record's object?

- Phase: the sample is Y_r(0) = m((b(A+j)+r)/m)^q, exactly C4.109's phase (`at_origin` is `rfl`) and the record's
  "starting fast phase v" of a full slow unit (C4.38 §2.1). Orders: q = 2/3 is the left piece (slow = cube,
  fast = square as a function of it), q = 3/2 the right piece (slow = square); H = dY/dt is the fast derivative in
  slow units, = 1/a with a = S′/F′ of §2.1. Thresholds d, p_a are 354's `depth`, `rate` (d(a) = 3/10(1 + 1/a) + 1/100).
- **`Supports` is necessary for an actual long child (paper, not in Lean).** A level cell J of slow index k has left
  end at slow offset s ∈ [0, 1) (the unit's start or a fast crossing), right end t ∈ (s, 1], fast span
  Y(t) − Y(s) ≥ d(a(t_J)) with a(t_J) = 1/H(s), and Y(t) ≤ ⌊Y(s)⌋ + 1 (closed right end). Same for 356's `Long`:
  r < 1, Y = N + r at the start, N + r + d ≤ N + 1, and 356's slope at r is the exact reciprocal of H(s)
  ((1/q)y^(1/q−1) = 1/(q x^(q−1)) for y = x^q). No hidden later fast cell: the existential covers all starts.
- **Not in Lean:** no theorem connects `Supports` to 356's `Long` or to a cell; at most one long child per slow unit
  (2d > 1/a, §2.1) is not stated; both are needed to subtract children (the notes say so; claim 368 is aimed there).
- Differences: *wider*: `Supports` is a relaxation; a reference anywhere in the closed slow parent; any finite D
  (no #D ≤ 3b/10). *narrower*: complete slow units r ∈ [u, v) ⊆ [0, b) of one slow parent of scale B; one mask; parents
  with B/8 ≤ A only (the record's slow parent ⌊b^j/8⌋ lies below when 8 ∤ b^j: one parent, countable in E, inherited
  from C4.109). *explicit constant*: 12b/T + 128/5 (or (8/5)(16/B)W) in place of o(b); #E ≤ B/(4T²), of order B at
  fixed T, not o(b^j) (inherited from C4.109).

## Q3. Hypotheses as Lean states them; can they hold; the record's parameters

`slow_units (g : Grid q A B n b w) (ht : 0 < T) (hb : (32*T^4)^5 ≤ b)`: Grid = power q ∨, 0 < b, (b:ℝ) ≤ B,
B/8 ≤ A, A + n ≤ B, ∀ r, 0 ≤ w r ≤ 1. Conclusion: ∃ E ⊆ range n, 4T²#E ≤ B ∧ ∀ j ∈ range n, j ∉ E → ∀ u v : ℕ, u ≤ v
→ v ≤ b → ∀ z ∈ Icc ((A+j)/B) ((A+j+1)/B), ∀ a ∈ Icc (2/3) 1, slope q z = 1/a → cost ≤ rate a/a·weight + 12b/T + 128/5.
`weighted`: Grid, j ∈ range n, `Regular b T w (value q A B b j)`, u ≤ v ≤ b, z ∈ segment, slope q z = h,
h ∈ [1, 3/2], 16/B ∈ [0, 1/100] (no T ≥ 1: at T = 0 Lean's 12b/0 = 0 and `Regular` is then a strong hypothesis).
`forbidden (D) (p : Row q A B b) (hn : A+n ≤ B) (ht) (hb)`. Jointly satisfiable: T = 1, b = B = 32⁵, A = B/8, n = 1,
q = 2/3, z = 1/8 (slope 4/3, a = 3/4). For q = 3/2 the ∀ over a is vacuous on parents with z < 4/9 (slope < 1).
Record's parameters (C4.38 §2.3, §2.4): B = b^j, slow parents ⌊b^j S⌋ with S = t³ ∈ [1/8, 8/27] (left) or
S = t² ∈ [4/9, (199/200)²] (right), inside [B/8, B − 1] except the one parent above; a of the long parent at its left
end is q z^(q−1) = 1/a with z in the closed slow parent; T fixed, b large. Met for b ≥ (32T⁴)⁵.

## Q4. Constants re-derived

1 − (R − L) = 0.38 + 0.4h + 1.6ε = p_a/a + 8ε/5 (exact identity, `line.out`); 128/5 = (8/5)·16 with W ≤ b ≤ B;
16/B ≤ 1/100 from B ≥ b ≥ 32⁵ (1600 suffices); L < R needs ε < 1/80 at h = 3/2 (min R − L = 1/250 at ε = 1/100).
The drift constant 16 is 356's (`signed_gap`), taken as given; the true supremum of |d slope/dz| on [1/8, 1] is
32/9 (q = 2/3 at z = 1/8), measured 3.5437 at B = 1600 (`curved2.out`): 16 has room. 8/5 is sharp for the abstract
`Control` (both L and R attained, `line.out` section 4), so `pointwise` cannot be sharpened without more structure.

## Q5. Rules of claim 363

- *A tie rejected*: met. Both phase branches weak; the arc open; ties at L (cell 0 only) and R (cell 1 only) kept
  (102 tie pairs, exact); `Supports` weak in both inequalities.
- *A hidden later fast cell*: met. `phase`'s second case covers every start s with ⌊Y(s)⌋ > ⌊Y(0)⌋; curved parents:
  10,460 of 16,467 supported units have their witness only in a later cell, none violates the test.
- *No uniform curvature bound*: met. |H − h| ≤ 16/B on every unit of the parent, for every reference z, from
  356's `signed_gap`; the test needs only monotonicity and the mean value theorem, no tangent approximation.
- *Phase length above p_a/a by more than declared*: met. Exactly p_a/a + (8/5)(16/B), the declared amount.
- *E depending on cuts or slope*: met. ∃ E precedes ∀ j, u, v, z, a in the Lean text; E comes from `all_arcs`
  applied to (g, T) only (depends on q, A, B, n, b, w, T).

## Q6. The controls of `check.py` (read, not run), reproduced with own code

10,302 line tests (51 slopes × 202 phases) with an exact iff ✓; 102 ties (51 × 2; 22 of them coincide with a
grid phase k/200, so a naive count gives 124) ✓, each tie realised by exactly one branch ✓; the drift control
(h = 6/5, x = R(h,0) − 1/200, slope 6/5 + 1/100) ✓; curved at b = 6000: q = 2/3: 440 witnesses, 423 in a later fast
cell, 440 shifted slopes ✓; q = 3/2: 631 witnesses (0 later: the notes give no count), 631 shifted ✓
(`curved3.out`). Beyond them: 202,202 finer exact line tests; every unit of 10 real parents at b = B ∈ {1600, 2400}
(both q), references at both parent ends: 16,467 supported units, 0 outside the Lean test, smallest margin 4·10⁻⁶
against a 60-digit evaluation (floors and phases at rational edges exact) (`curved1.out`).

## Q7. Differences from the recorded text

Listed in Q2: relaxation of the long child (wider); one slow parent, complete units, cut-wise (narrower); slope at
any point of the closed parent (as §2.1 allows) with tolerance (8/5)(16/B)W explicit (explicit constant);
#E ≤ B/(4T²) (explicit, of order B at fixed T: narrower than "o(b^j)"); one mask per E (as §2.3 allows);
error absolute in b, not relative to W. No error.

## Q8. What the record may state / must not state

May: the recordable statement above, proved in Lean given C4.109's `all_arcs` and 356's `signed_gap`/`derivative`.
Must not: that it counts long children (it counts units with a relaxed witness; the link and uniqueness per unit
are paper/later claims); content at any reachable size; one E for several masks or orders; §2.4.

## Q9. Anything that should stop the recording

Nothing in 364. It rests on 356 (not yet recorded; statements `signed_gap`, `derivative`, `unit`, `power`, `slope`,
`height`, `graph`, `speed`) and on 354 (`depth`, `rate`, definitions only): recording waits for 356.

## Imported statements relied on (taken as given, as their sources state them)

- C4.109 `Lumen.PhaseIntervals.all_arcs` (PIAll): hypotheses `Grid q A B n b w`, `0 < T`, `(32*T^4)^5 ≤ b`: discharged
  verbatim (same hypotheses as `slow_units`). Also `Arc`, `Grid`, `value` (definitions).
- 356 `Lumen.CurvedUnits.signed_gap` (CUPowers): `power q`, x, t ∈ `ParentPhases.domain` = [1/8, 1], x ≤ t:
  discharged by `within` (B/8 ≤ A, A + 1 ≤ B, B > 0). `derivative`: 0 < bB and (x + t)/(bB) ∈ [1/8, 1]: by `sample_mem`.
  `unit` = [0, 1], `start_mem`, `end_mem`. 354: `depth`, `rate`. C4.107: `ParentPhases.domain`, `pos`.
- None of them found false or empty as used. (`signed_gap`'s 16 is loose, 32/9 suffices.)

## Point 1. Derive first

`FIRST.md` (written after a first pass over the Lean text, before any step was checked) derives the same two
edges and the arc p_a/a + 1.6ε; my drift constant would be 32/9 instead of 16, giving 1.6·32/9 ≈ 5.69 in place of
128/5. Same shape; the contribution's constants are valid and looser.

## Point 2. End statements in ordinary mathematics from the Lean text

As in the verdict. Index ranges: j ∈ range n = {0, …, n−1}; r ∈ Ico u v, u ≤ v ≤ b naturals (so r < b, a complete
unit inside the slow parent); z in the closed segment; a in the closed [2/3, 1]; Supports: s ∈ [0,1], t ∈ [s, 1],
Y(t) ≤ ⌊Y(s)⌋ + 1 weak, d ≤ Y(t) − Y(s) weak; (32T⁴)⁵ ≤ b in ℕ; b ≤ B, B/8 ≤ A, A + n ≤ B in ℝ; no natural
subtraction in any statement (Nat.card_Ico only in a proof). forbidden bounds #(D ∩ [u,v) ∩ Supports) by #D, not
#(D ∩ [u,v)). Notes' wording matches throughout (notes §Statement lines 14–53).

## Point 3. Constants and thresholds (`thresholds.out`)

From b ≥ (32T⁴)⁵ (T = 1: b ≥ 33,554,432) every statement holds. It says more than a trivial bound only:
12b/T < b from T = 13, b ≥ 6.4·10²⁹ (the coordinator's figure, correct for this weaker comparison);
below the trivial bound Σw (W = b) only from T = 55, b ≥ 2.2·10⁴² at a = 1, and from T = 601, b ≥ 1.3·10⁶³ at
a = 2/3; `forbidden` below #D = 3b/10 from T = 182 (b ≥ 5.3·10⁵²) at a = 1 and T = 2001 (b ≥ 3.6·10⁷³) at a = 2/3.
128/5 absorbed in all. The inner statements (`phase`, `pointwise`, `control`, `edges`, `gap_rate`) have content from
B ≥ 1600 and were tested there.

## Point 4. Tests

Both q, both parent ends (z = A/B and (A+1)/B), parents at the lower end (A = B/8: z = 1/8) and upper end
(A = B − 2, slope → 3/2; q = 2/3 up to slope → 1), h = 1 and h = 3/2 in the line tests, ties at L and R one by one,
ε ∈ {0, 1/200, 1/100}. All pass (`line.out`, `curved1.out`).

## Point 5. Changes that must fail

1. ε := 0 in the arc (drop the drift margin): **fails exactly**: Control instance h = 6/5, ε = 1/100,
   Y = x + (h+ε)t, H ≡ h − ε, x = R(6/5, 1/100) = 457/1000 ∈ (L(6/5,0), R(6/5,0)), supported; and on real curves:
   q = 2/3, b = B = 1600, A = 300, r = 44, phase 0.495418 ∈ (0.340955, 0.495562), supported (3 more instances).
2. Closed arc [L, R]: **fails exactly**: h = 1, x = L = 39/100 is supported (cell 0).
3. Drift constant 16 → 3 in `drift_bound`: **fails exactly**: q = 2/3, b = B = 1600, A = 200, r = 0, x = 0,
   z = 201/1600: 3.5437/B > 3/B. (End statement not decided.)
4. Drop 2/3 ≤ a: **holds with room**: same proof while h < 31/20 − 4ε; beyond, the factor ≥ 1 (trivial).
5. Drop a ≤ 1: **holds with room**: the proof needs only R ≤ 1, i.e. h ≥ (31/100 − 13ε/10)/(7/10) ≈ 0.443.
6. 8/5 → 3/2: `pointwise` fails for the abstract Control (L, R attained); end statement not decided.

## Point 6. check.py controls: see Q6.

## Point 7. Against C4.38 §2, sentence by sentence

§2.1, paragraph "Conversely in a full slow unit …" (the conditions v ≤ 1 − d or v ≥ 1 + d − 1/a, "the first fast unit
must have room left, or the next one must be reached with at least d left", total p_a/a): formalised, as an upper
bound only, with the curved enlargement made explicit ("these formulas apply … up to a vanishing enlargement";
"in a parent one can use the slope at any point of the parent with an additional O(diam J) tolerance": 1.6·16/B).
The disjointness "2d > 1/a" is used as L < R, not as at most one child per unit. §2.3 in slow units ("the same
statement holds in slow units"): taken from C4.109, one mask, upper half only. §2.4 "counting instead from the slow
side, at most (3b/10)p_a/a + o(b) have a forbidden slow digit": `forbidden` gives (p_a/a)#D + 12b/T + 128/5 over
supporting units of one slow parent. **Not delivered** (notes lines 82–87 and my reading): the link to actual long
children and uniqueness per slow unit; partial units at the parent ends; the fast side (366); the union of
exceptional sets over masks and orders; repeats; §2.4's subtraction and induction; §2.2; any lower bound.

## Point 8. Rules of the claim: see Q5 (all five met).

## Point 9. What the record may state, and its limits (ten lines)

In Lean, given C4.109 and 356's `signed_gap` and `derivative`: for one fixed mask w ∈ [0,1] and T ≥ 1,
(32T⁴)⁵ ≤ b ≤ B, B/8 ≤ A, A + n ≤ B, outside one set E of at most B/(4T²) slow parents (independent of cut and
slope), the weighted number of complete slow units in any digit cut [u, v) whose fast curve admits a long-portion
witness (cutoff at the witness start, ties allowed) is at most (p_a/a)·weight + 12b/T + 128/5, for every reference
slope 1/a, a ∈ [2/3, 1], taken anywhere in the closed parent; `forbidden` for w = 1_D. Limits: witnesses not linked in
Lean to long cells; no uniqueness per unit; no content below b ≈ 6.4·10²⁹ (against the trivial bound W: 2.2·10⁴²
at best, 1.3·10⁶³ at a = 2/3); #E of order B at fixed T; one mask; not §2.4; conjecture 4 is open.

## Lean files

Seven modules, 386 lines, 26 theorems (SCGap 5, SCFit 2, SCSlope 6, SCGraph 3, SCWeighted 3, SCRecord 4, SCMask 3),
as the assignments file says. Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`: no hit. Lean not
compiled by me. The compile report `contrib-checks/compile-2027-01-02/REPORT.md` did not exist when these
verdicts were written (06:11 UTC on 2027-01-02, from `date -u`): no comparison made.
`reproduce.sh` (read): builds the chain, may fetch the pinned pull request commits of 354 and 356 from the public
repository, prints statements and axioms, runs `check.py`; nothing beyond that.

## Rule breaches of my own

One M4 run (`curved.py 2`, 0.03 s CPU) was started in the same shell call whose busy count read 6, instead of
reading the count in a call of its own and not starting at five or more. All other runs: count read separately,
below five. Nothing of mine is left running on the M4 or on the shared reading machine.
