# Pull request 364 (`contrib/lumen/slow-children/`, claim 363): referee B

**Verdict: PROVED AS STATED** for the three end statements `slow_units`, `weighted` and `forbidden` (namespace
`Lumen.SlowChildren`), given C4.109's `all_arcs` and 356's `signed_gap` and `derivative` as their sources state
them. No error, no gap. Lean not compiled by me (read as text). The statement is a count of supporting slow units,
not yet of long children, and has no content below b ≈ 2.15·10^42 (see Q3 and point 3).

Method: `B/FIRST.md` was written from C4.38 §2 and the statement headers before any proof was read; the
derivation there (the two-branch phase test, the margins 3e/10 and 13e/10, the arc length p_a/a + 8e/5, the order
of quantifiers) is line for line what `phase`, `pointwise`, `edges`, `gap_rate` and `weighted` do. Then the seven
modules read in full; own code `B/tests.py` (standard library; exact rationals for lines and abstract controls,
Decimal at 90 digits for the true power graphs, decisions within 10^-60 of a tie counted: none occurred); outputs
`B/out-lines.txt`, `B/out-curves.txt`, `B/out-counts.txt` (run on the M4, about 30 s each), `B/out-mutants.txt`
(a few seconds on the shared reading machine).

## Q1. Is each end statement proved as stated?

Yes. `slow_units` = `good_rows` (= C4.109 `all_arcs`, verbatim) + `upper` per j; `upper` = `weighted` with
h = 1/a, ε = 16/B (`small_drift`: 1600 ≤ (32T⁴)⁵ ≤ b ≤ B) and (8/5)(16/B)W ≤ 128/5 from W ≤ b ≤ B
(`weight_bound`). `weighted`: flag ≤ 1 − miss(L, R, Y(0)) per unit (`pointwise`, from `phase` and `at_edge`),
summed with w ≥ 0, then `Regular` on the single arc `miss L R` (`miss_arc`, length R − L ∈ [0, 1] by `edges`),
then `gap_rate`. `forbidden` = `slow_units` at w = 1_D, `as_count`, `mask_weight`. Every inequality was redone by
hand (FIRST.md) and the pointwise step on exact data:
- straight lines: 10,302 tests at ε = 0 (h = 1 + i/100, i ≤ 50; phases k/200, L, R): Supports ⇔ x ≤ L or x ≥ R,
  102 ties at L and R included; 440,000 tests of the lemma with ε ∈ {0, 1/400, 1/200, 1/100} and slopes in
  [h − ε, h + ε]: no supported phase in the open gap (closest distance 0: the ties).
- true graphs Y = m((k+s)/m)^q, H = q((k+s)/m)^(q−1): q = 3/2 and 2/3; (b, B) = (1600, 1600), (40, 2000),
  (2000, 2000) with real A = B/8 + 1/3; parents j = 0, 1, last and 60 between (A = B/8 and A + j + 1 = B both hit);
  references z at both ends and the middle of the parent whenever q z^(q−1) ∈ [1, 3/2]: 191,320 slow units,
  168,271 supporting, no violation of flag ≤ 1 − miss; closest supported phase to a gap edge 2.1·10^-3.
- per parent (b = B = 1600, w = 1 and w = 1_D with 3b/10 digits, cuts [0, b) and [b/4, 3b/4)): cost ≤ W − Σ w·miss
  always; the discrepancy C4.109 must absorb is at most 0.03b there (the statement pays 12b/T).

## Q2. Is the object the record's object?

Yes, with the checks below. Slow unit k = b(A + j) + r at scale m = bB; Y is the fast coordinate as a function of
the slow one, F = S^q: q = 2/3 on the left piece (F = t², S = t³), q = 3/2 on the right (F = t³, S = t²);
H = Y′ = q S^(q−1) = 1/a(t) exactly (a = min(3t/2, 2/(3t))). `depth (1/H s)` = 31/100 + 3H(s)/10 = d(a(s)) at the
witness's left end s, as C4.38 §2.1 evaluates the cutoff at the cell's left endpoint (Lean's 1/(1/H) = H holds
for H = 0 too). `Supports` is NECESSARY for an actual long child: a long cell [s, t] in the unit (s = 0 or Y(s) an
integer; t = 1 or Y(t) = ⌊Y(s)⌋ + 1) is itself a witness; the right-end tie is allowed and the span test is ≥,
as the record's "at least d". Independent object test (`record` in tests.py): the cells of the record built in the
t picture from both grids, long iff fast span ≥ d(a(t_J)), against Supports built from Lean's Y and H: 65,662 slow
units on both pieces at b = 40 and 300, agreement on all; with the other power (mutant M10) 24,457 disagreements.
The C4.109 phase `value q A B b j r` = m((b(A + j) + r)/m)^q equals Y(0) of unit r (`at_origin`, definitional).

## Q3. Hypotheses, as the Lean text states them

`slow_units`: `Grid q A B n b w` (q = 3/2 ∨ q = 2/3; 0 < b; (b:ℝ) ≤ B; B/8 ≤ A; A + n ≤ B; 0 ≤ w r ≤ 1 for all r),
`0 < T`, `(32*T^4)^5 ≤ b` in ℕ. Conclusion: ∃ E ⊆ range n, 4T²·#E ≤ B ∧ ∀ j ∈ range n, j ∉ E → ∀ u v : ℕ, u ≤ v
→ v ≤ b → ∀ z ∈ [(A+j)/B, (A+j+1)/B], ∀ a ∈ [2/3, 1], q z^(q−1) = 1/a → Σ_{u ≤ r < v} w_r·flag_r ≤
(2/5 + 19a/50)/a · Σ_{u ≤ r < v} w_r + 12b/T + 128/5. `weighted`: Grid, j < n, `Regular b T w (value q A B b j)`
(any natural T; at T = 0 Lean's 12b/0 = 0 makes `Regular` exact equality), u ≤ v ≤ b, z in the segment,
slope q z = h ∈ [1, 3/2], 16/B ∈ [0, 1/100]; bound (rate(1/h)/(1/h) + (8/5)(16/B))·W + 12b/T. `forbidden`:
D : Finset ℕ, `Row q A B b` (power, 0 < b, b ≤ B, B/8 ≤ A, A + 1 ≤ B), A + n ≤ B, 0 < T, (32T⁴)⁵ ≤ b; bound
#{r ∈ [u, v) : r ∈ D ∧ Supports_r} ≤ (p_a/a)#D + 12b/T + 128/5 with the global #D. All hold together (e.g.
b = B, A = B/8, n = 7B/8). The record's parameters (B = b^j, slow parents ⌊b^j S⌋ on a piece) meet them except the
parent ⌊B/8⌋ when 8 ∤ B (C4.109's remark; one parent, can go into E); the slope hypothesis q z^(q−1) ∈ [1, 3/2]
holds on the left piece for z ∈ [1/8, 8/27] (q = 2/3) and on the right for z ∈ [4/9, 1] (q = 3/2), i.e. exactly
the record's a ∈ [2/3, 1] (§2.1). Range: holds from b = 32^5 (T = 1) but says more than cost ≤ W only when
(0.62 − 0.4/a)W > 12b/T + 128/5: with W ≤ b this needs T ≥ 55 at a = 1 (b ≥ (32·55⁴)⁵ ≈ 2.15·10^42) and T ≥ 601
at a = 2/3 (b ≈ 1.27·10^63). **The coordinator's "no content below about 6.4·10^29" understates the threshold**:
that is C4.109's (T = 13); here 12b/T must also fall below (1 − p_a/a)b ≤ 0.22b.

## Q4. Constants, and the mutants that must fail

12b/T is C4.109's. 16 is `signed_gap`'s Lipschitz constant (the true maximum of |d/dx q x^(q−1)| on [1/8, 1] is
32/9 at q = 2/3, 2.12 at q = 3/2: room). 3/10 = the coefficient of H in d; 13/10 = 3/10 + 1 (the span);
3/10 + 13/10 = 8/5; 128/5 = (8/5)·16. `gap_rate`: 1 − (R − L) = 2h/5 + 19/50 + 8ε/5 = p_a/a + 8ε/5 (exact at h = 1,
3/2 and ε = 0, 1/100: `out-lines.txt`). Mutants (`out-mutants.txt`, `out-curves.txt`):
- M1 slope margin dropped (ε = 0 in L, R), actual slope h + 1/100, h = 6/5: phase 463/1000 ∈ (33/100, 47/100)
  supported. **Fails exactly.**
- M2 later-cell branch dropped: h = 1, x = R = 61/100: the second cell has span 61/100 = d. **Fails exactly.**
- M3 strict edges (x < L or x > R): at h = 5/4 the ties x = L = 63/200 and x = R = 87/200 are supported. **Fails
  exactly** (and a strict span test in `Supports` would reject the record's tie).
- M4 13/10 → 12/10 in R: Control instance Y = x + (h + ε)s, H ≡ h − ε, x = R: supported, in the mutated gap, at
  h = 1 and h = 3/2. **Fails exactly for `phase` on `Control`**; for the true graphs (drift ≤ 32/(9B) < 16/B) room.
- M5 3/10 → 2/10 in L: Y = x + s, H ≡ 99/100, x = L = 393/1000. **Fails exactly** (same remark).
- M6 ε ≤ 1/50 in `edges`: h = 3/2, ε = 1/50 gives L = 123/500 > R = 117/500. **Fails exactly** (needs ε < 1/80).
- M7 slope range to h ≤ 8/5: L = 21/100 > R = 19/100. **Fails exactly.**
- M8 128/5 → 127/5: the step (8/5)(16/B)W ≤ 128/5 is attained at W = b = B (w = 1, [0, b)). Step fails exactly; the
  end statement with 127/5 **not decided** (would need C4.109's error attained at the same time).
- M10 the other power q for the slow side: 24,457 disagreements with the record's long cells. **Fails.**
- Room, reported as room: H replaced by the reference h in `Supports` (the lemma gets easier).

## Q5. The rules of claim 363 (as quoted in the assignments file; the issue text itself was not available to me)

- *A tie rejected*: met. Right-end tie allowed in `Supports`, span test ≥, edges L and R closed (`at_edge` with ≤,
  `miss` open); ties supported and kept (M3).
- *A hidden later fast cell*: met. `phase`'s second case covers every s with ⌊Y(s)⌋ > ⌊Y(0)⌋, including a third
  cell (my line tests enumerate all cells; 423 of check.py's 440 curved q = 2/3 witnesses start in a later cell).
- *No uniform curvature bound*: met. Only the slope drift is needed, |H − h| ≤ 16/B uniformly in r < b, s ∈ [0, 1],
  z in the parent (`drift_bound`, from `signed_gap`), plus the mean value theorem for the span (`chord`).
- *Phase length above p_a/a by more than declared*: met. 8ε/5 = 128/(5B), declared, costs ≤ 128/5.
- *E depending on cuts or slope*: met. ∃ E precedes j, u, v, z, a in `slow_units` and `forbidden`; E depends on
  (q, A, B, n, b, T) and the mask only, the mask being fixed first (in `forbidden`, D precedes E).

## Q6. The controls of check.py (read, not run; reproduced with my own code)

10,302 line tests with 102 ties: reproduced (same grid, own enumeration of cells). The margin control (h = 6/5,
β = h + 1/100, x = R₀ − 1/200 = 93/200, in the unexpanded gap, x + β = 1.675 ≥ 1 + d(1/β) = 1.673, x ≥ R(ε) = 0.457):
checked by hand; my own instance is M1. Curved controls at b = 6000, m = b²: q = 2/3, 440 witnesses, 423 in a later
fast cell; q = 3/2, 631 witnesses (0 later: at t = i/b the slow coordinate i² is integral, so the witness starts the
slow unit): reproduced. check.py's count of shifted reference slopes was not reproduced (not reported in the notes).

## Q7. Differences from the recorded text

- Supporting slow units are counted, not long children: **narrower** (the notes say so; one long child per slow
  unit needs 2d(a) > 1/a, which holds with slack 31/50 − 2h/5 ≥ 1/50 but is not in this pull request).
- Complete slow units of one slow parent, any cut [u, v) inside [0, b): the two partial units of §2.4 are not
  handled: **narrower**.
- Explicit margins 3ε/10, 13ε/10, ε = 16/B, and the error 12b/T + 128/5 in place of "o(b)": **explicit constant**.
- Reference slope at any z of the slow parent with q z^(q−1) ∈ [1, 3/2], not only the parent's left end: **wider**.
- One mask per exceptional set (from C4.109); the record's "both coordinate orders and finitely many weights at a
  time" (§2.3 end) not combined: **narrower**. No error found.

## Q8. What the record may state, and what it must not

May state: for q = 3/2 or 2/3, T ≥ 1, (32T⁴)⁵ ≤ b ≤ B, B/8 ≤ A, A + n ≤ B and one mask 0 ≤ w ≤ 1 fixed first,
there is E ⊆ [0, n) with 4T²#E ≤ B such that for every parent j ∉ E, every cut [u, v) ⊆ [0, b) and every z in
the parent with q z^(q−1) = 1/a, 2/3 ≤ a ≤ 1, the weighted number of complete slow units that contain a long
fast portion (cutoff d at the portion's left end) is at most (p_a/a)·W + 12b/T + 128/5. Must not state: a count of
long children, the partial units, several masks or both orders at once, content below b ≈ 2.15·10^42, §2.4, or
anything on conjecture 4 beyond "open".

## Q9. Anything that should stop the recording

Nothing. The contributed `reproduce.sh` offers `lake exe cache get` under a variable and a `git fetch` of
pull-request heads (as the assignments file says); not run; nothing else unusual in it or in `check.py`.

## Points 1 to 9 of the assignments file

1. **Derive first**: `B/FIRST.md`. My constants: margins 3e/10 and 13e/10, gap complement p_a/a + 8e/5, drift
   32/(9B) (the contribution uses 16/B, a weaker true bound); my e-range e < 1/80 (the Lean `edges` asks
   ε ≤ 1/100). No other difference.
2. **End statements in ordinary mathematics**: Q3. Index ranges: r ∈ [u, v) half-open, j ∈ range n, u ≤ v ≤ b in
   ℕ; z in the closed segment; a in the closed [2/3, 1]; `Supports` with s ∈ [0, 1], t ∈ [s, 1] closed,
   Y(t) ≤ ⌊Y(s)⌋ + 1 weak, d ≤ span weak; `miss` strict on both sides (open gap); #D the global cardinality;
   casts of b, n, j, r to ℝ; no natural subtraction in a statement (only in `weight_bound`'s proof, v − u ≤ v).
   The notes' wording matches every item.
3. **Constants and thresholds**: Q4 and Q3. Holds from b ≥ 32^5 = 33,554,432; below the trivial bound only from
   b ≥ (32·55⁴)⁵ = 2.1528·10^42 (a = 1) and (32·601⁴)⁵ = 1.2684·10^63 (a = 2/3). Inner statements tested at
   b, B ≤ 6000 (Q1).
4. **Tests**: both powers; h = 1 and h = 3/2 (line tests; on the true graphs h = 3/2 at z = 1, q = 3/2 and
   h = 4/3 at z = 1/8, q = 2/3); ε = 0 and 1/100; ties at L and R one by one; s = 0 and s a crossing; a third cell;
   A = B/8 and A + j + 1 = B; real A; b < B. All hold.
5. **Changes that must fail**: Q4 (eight that fail exactly, one not decided, one room).
6. **check.py controls**: Q6.
7. **Against C4.38 §2**: formalises the second half of the straight-line paragraph of §2.1 ("Conversely in a full
   slow unit … v ≤ 1 − d or v ≥ 1 + d − 1/a … total length p_a/a") in its necessary direction only; the curved
   sentence after it ("These formulas apply to the curved grids … the slope at any point of the parent with an
   additional tolerance") for the slow side, with explicit tolerance 16/B; §2.3's "The same statement holds in
   slow units" enters through C4.109 applied with the slow-side power; §2.4's "Counting instead from the slow
   side, at most (3b/10)p_a/a + o(b) have a forbidden slow digit" as a count of supporting complete units with
   (p_a/a)#D + 12b/T + 128/5. Objects as the record's: d(a), p_a, a = S′/F′, the split at 2/3 through the slope
   range, windows = one slow parent. Not delivered: uniqueness per slow digit (one long child per unit), the
   partial units, the fast side (366), the combination of masks and orders, same-digit and same-pair repeats,
   the induction of §2.4, any measure statement.
8. **Rules of the claim**: Q5, all met.
9. **Record**: Q8.

## Specific points of the paragraph on 364

- `Supports` NECESSARY: yes (Q2), and no later cell is hidden (Q5).
- Drift inside a parent: `drift_bound` |H − slope z| ≤ 16/B for all r < b, s ∈ [0, 1], z in the parent;
  `small_drift` 16/B ≤ 1/100 from b ≥ 1600; price (8/5)(16/B)W ≤ 128/5.
- Arc: the complement of the open gap (L, R) has length p_a/a + 128/(5B); margin declared.
- E: one E from `all_arcs`, before cut, z and a (Q5). 128/5 recomputed (Q4).
- Content: from b ≈ 2.15·10^42, not 6.4·10^29 (Q3).

## Imported statements relied on (taken as given, as their sources state them)

- C4.109 `Lumen.PhaseIntervals.all_arcs` (module `PIAll`), with `Grid`, `value` (`PIParents`), `Arc`
  (`PIEndpoints`): hypotheses `Grid q A B n b w`, `0 < T`, `(32*T^4)^5 ≤ b`, discharged by the same hypotheses
  (in `forbidden` the Grid is built from `Row`, A + n ≤ B and 1_D ∈ [0, 1]); used with the Arc `miss L R`.
- 356 `Lumen.CurvedUnits.signed_gap` (`CUPowers`; power q, x, t ∈ [1/8, 1], x ≤ t; |slope t − slope x| ≤ 16(t − x))
  and `derivative` (`CUPowers`; 0 < b, (x + t)/b ∈ [1/8, 1]); definitions `unit`, `start_mem`, `end_mem`
  (`CUModel`), `power`, `slope`, `height`, `graph`, `speed` (`CUPowers`). **`Long`, `Piece`, `count` are not used.**
  354: `depth`, `rate` (`MTTest`, definitions). C4.107: `Lumen.ParentPhases.domain`, `pos`.
- Both imported 356 statements are true as stated (my bound 32/9 ≤ 16). Without 356: `phase`, `pointwise`,
  `edges`, `gap_rate` stand; `drift_bound`, `control`, `weighted`, `upper`, `slow_units`, `forbidden` fall. Without
  C4.109: `good_rows`, `slow_units`, `forbidden` fall; `weighted` stands (it takes `Regular` as a hypothesis).

## The Lean files

Seven modules, 386 lines, 26 theorems and 15 definitions and structures (my count agrees with the table). Scan of
the brief's rule 5 list: no hit. Lean not compiled by me. The compile report `contrib-checks/compile-2027-01-02/
REPORT.md` did not exist when my verdicts were written; its logs did (read after the verdicts): the seven modules
and `Check364` exit 0, all 26 theorems on the three standard axioms, and the printed `Supports`, `Control`, `Row`,
`Regular`, `miss`, `L`, `R`, `weighted`, `upper`, `slow_units`, `forbidden` and `all_arcs` agree with my reading
in Q3 term by term.

## Rule breaches of my own

Twice I ran a few-second Python on the shared reading machine (an in-place edit of my own script, and the exact mutant section) without
reading the load in a call of its own immediately before (the load, read in neighbouring calls, was 0.2 to 0.5).
Nothing else; nothing of mine is left running on the M4 (recorded PIDs checked) or on the shared reading machine.
