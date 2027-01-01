# Check B of pull request 342 (`contrib/lumen/grid-size/`, claim 341), referee B

Written 2027-01-01 from 18:05 UTC (`FIRST.md`) to 18:12 UTC (read with `date -u` when this line was set). Lean not compiled by me. Method B: my own
derivation first (`pr342/B/FIRST.md`, written before the notes or the Lean were opened), then my own exact program
(`pr342/B/sizes_check.py`, output `pr342/B/sizes_check.out`; Fractions and integers, no floats in any decision; run
on ivory under `timeout 20`, nice 19, load read first, under a second). The M4 was not needed and not used.

## Verdict

- **`sizes` (and the ten Mathlib-only theorems under it): PROVED AS STATED**, on every case I computed and by my
  own derivation, which gives the same inequalities from the same explicit sizes. No hidden asymptotic, no loss
  dropped, nothing depends on p or on the shift. It says something from s ≥ max(depth δ, ⌈8/α⌉) with b = pQ = 10s.
- **`prefix_rows`: PROVED WITH A NAMED LIMIT** (conditional, as it says): given `wide_lower` (340) and `input_two`
  (338) as stated, and under the two analytic HYPOTHESES on the wide window (the normalised start α ≤ f_T/p_T and
  the one-step `increments`, for every alphabet of at least 7s digits and every ξ in [0, 1)), it gives
  `prefixCount p Q b s L S` with L = ⌊αN/(8·4^s)⌋ **and L > 0**. It says nothing below b ≥ startBase(ε/100) =
  ⌈16^(400/ε)⌉ > 2^12800 (every δ); at δ = 1 that is b ≥ 2^115200. Nothing in this batch proves its hypotheses.
- No error, no counterexample, no hypothesis that nothing satisfies, no vacuous hypothesis found. Conjecture 4 is
  OPEN; nothing here decides it.

## What I derived first (FIRST.md, summary) and how it compares

From C4.41 §5 (3), (8) and `UTBound.bound` (C4.97) alone: ε = 1/8 − 1/(8+δ) = δ/(8(8+δ)) ∈ (0, 1/8) for every
δ > 0; Q ≥ p^(7+δ) and b = pQ give p^(8+δ) ≤ b, i.e. p ≤ b^(1/8−ε); N = b^s/((b−1)p^(2s)) > b^((3/4+2ε)s−1), so
N ≥ b^((3/4+ε)s) once εs ≥ 1 (the loss b − 1 paid by one unit of εs); any c, γ with 100γ < min(c, 1−4c) and
1 − c + 6γ ≤ 3/4 + ε then give C4.97's N-condition at d = s; c = 1/4 − ε/2, γ = ε/100 gives 1 − c + 6γ =
3/4 + (14/25)ε; T = ⌈100/γ⌉ ≤ s forces εs ≥ 10⁴; the floor ⌊αN/(8·4^s)⌋ ≥ 1 follows from N ≥ 8^s (b ≥ 16 would
do) and 2^s ≥ 8/α. The contribution makes exactly these choices and proves exactly these steps (it uses b ≥ 64
where b ≥ 16 suffices: room, see point (d)). Nothing it does differs from my derivation.

## Statements as I read them (namespace `Lumen.GridSize`; 11 theorems, 7 definitions: my count agrees)

- `gap δ = 1/8 − 1/(8+δ)`, `cut δ = 1/4 − gap δ/2`, `rate δ = gap δ/100`, `depth δ = ⌈100/rate δ⌉₊` (real division;
  at δ = 0 Lean gives rate 0 and depth ⌈100/0⌉₊ = 0, excluded everywhere by 0 < δ).
- `gap_bounds`: 0 < δ ⇒ 0 < gap < 1/8. `params`: 0 < δ ⇒ 0 < c, 0 < γ, 100γ < min(c, 1−4c), 1−c+6γ < 3/4+gap
  (all strict). `depth_cost`: depth δ ≤ s ⇒ 10000 ≤ gap·s and 64 ≤ s. `factor`: 0 < p, b = pQ, 0 < δ,
  (p:ℝ)^(7+δ) ≤ Q ⇒ p ≤ b^(1/8 − gap) (real powers).
- `grid b p s = (b:ℝ)^s / ↑((b−1)·p^(2s) : ℕ)` (subtraction in ℕ, cast after). `density_bound`: 2 ≤ b, 0 < p,
  p ≤ b^(1/8−ε), 1 ≤ εs ⇒ b^((3/4+ε)s) ≤ grid (ε free). `scales`: b = pQ = 10s, 0 < δ, Q ≥ p^(7+δ), depth ≤ s
  ⇒ b^((1−c+6γ)s) ≤ b^((3/4+gap)s) ≤ grid.
- `large`: 64 ≤ b, 0 < ε, b^((3/4+ε)s) ≤ N ⇒ 8^s ≤ N. `payment`: ⌈8/α⌉ ≤ s, 0 < α, 8^s ≤ N ⇒ 8·4^s ≤ αN.
  `rows α N s = ⌊αN/(8·4^s)⌋₊`. `floor_bound`: 8·4^s ≤ αN ⇒ 0 < rows ∧ αN/(16·4^s) ≤ rows.
- `minimum δ α = max(depth δ, ⌈8/α⌉₊)`. `sizes`: b = pQ = 10s, 0 < δ, Q ≥ p^(7+δ), 0 < α, minimum ≤ s ⇒
  0 < c, 0 < γ, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ s, b^((1−c+6γ)s) ≤ N, 5 ≤ N, 8·4^s ≤ αN, 0 < L,
  αN/(16·4^s) ≤ L, with c = cut δ, γ = rate δ, N = grid b p s, L = rows α N s.
- `prefix_rows` {M}: the hypotheses of `sizes`, 0 < M, startBase(rate δ) ≤ b, threshold M α ≤ b, any finite S,
  and `ha`: ∀ Z ⊆ range b with 7s ≤ #Z, ∀ ξ ∈ [0, 1), with f = share b Z (grid b p s) ξ:
  α ≤ f(depth δ)/normalizer b #Z (depth δ) ∧ increments b #Z (depth δ) s (rate δ) M f
  ⇒ 0 < L ∧ α·grid/(16·4^s) ≤ L ∧ Cube.prefixCount p Q b s L S, L = rows α (grid b p s) s.
Scan of the five files for the brief's rule-5 words: no hit. The scripts were read, not run: `check.py` computes
only; `reproduce.sh` builds (a `mktemp` folder, `git archive` from local objects, `lake exe cache get` behind
`GET_CACHE`, as the coordinator noted); nothing out of place for a contribution.

## Point (a): `gap`, `cut`, `rate`, `depth`, `gap_bounds`, `params` in exact arithmetic

4002 rational δ (n/q, q ≤ 40, n < 164, plus 10⁻⁶, 1/4104, 32/3, 32, 639999, 640000, 10⁶): ε = δ/(8(8+δ)),
0 < ε < 1/8, 0 < c < 1/4, γ > 0, 100γ = ε < min(c, 1 − 4c), 1 − c + 6γ = 3/4 + (14/25)ε < 3/4 + ε (the
coordinator's "0.56ε" is right), T·ε ≥ 10⁴, (T−1)γ < 100 ≤ Tγ: no failure. min(c, 1−4c) = 1 − 4c = 2ε iff
ε ≤ 1/10 iff δ ≤ 32 (tie c = 1 − 4c = 1/5 at δ = 32, the one line my branch test flags; `params` holds there);
above, min = c ∈ (3/16, 1/5) and ε < 1/8 < c still. All four clauses strict, for every δ > 0, no upper limit on
δ. These are the record's conditions of C4.41 §5 (3) and C4.97 (`bound`: 0 < c, 0 < γ, 100γ < min(c, 1 − 4c)),
none weakened; c < 1/4 is implied by 100γ < 1 − 4c. depth ≥ 80001 for every δ (10⁴/ε > 8·10⁴); `depth_cost`'s
"64 ≤ s" is true and weak.

## Point (b): `depth_cost`, `factor`

`factor` uses exactly Q ≥ p^(7+δ) (real power), b = pQ and 0 < p; it is equivalent to p^(8+δ) ≤ b, the record's
form. On 2262 integer cases at the boundary (p ≤ 8, δ = n/q with q ∈ {1, 2, 3, 4, 8, 64}, Q = the least integer
with Q^q ≥ p^(7q+n) and four larger values): conclusion p^(8q+n) ≤ b^q in all; Q's exponent unchanged; no constant
depends on p or on a shift (ε, c, γ, T depend on δ alone). Kill rules of (b): not fired.

## Point (c): `grid`, `density_bound`, `scales`

`grid b p s` is, after unfolding, the same term as 338's `density b p s = (b:ℝ)^s / stride b p s` with
`stride b p s = (b−1)·p^(2s)` in ℕ and the same cast; `GSLink` identifies them by definition only (no lemma: the
`exact input_two … hc` must unify `grid` with `density` and `rows` with `rowsNeeded` by unfolding; the compile
decides). b − 1 is harmless here: b = 10s ≥ 800010. `density_bound` recomputed: b^((3/4+ε)s)·b·p^(2s) ≤
b^((3/4+ε)s + 1 + (1/4−2ε)s) = b^(s + 1 − εs) ≤ b^s iff εs ≥ 1. Exact test (ε = 1/k, k ∈ {9, 10, 12, 16},
p ≤ 3, b < 400 and b = 2^16 ± 1, s from k − 2 to k + 2; 2760 cases): 1656 cases with εs ≥ 1 all hold; of 1104
with εs < 1, 139 fail (e.g. b = 2^16, p = 2, k = 16, s = 15: target above N), so εs ≥ 1 is used. The target N is
the record's, unchanged; the loss b − 1 is kept (paid as b). Real powers throughout (`rpow`), base b ≥ 1.

## Point (d): `large`, `payment`, `rows`, `floor_bound`, `minimum`, `sizes`

The floor is positive from the explicit inequality 8·4^s ≤ αN, itself from N ≥ 8^s (`large`: b^(1/2) ≥ 8 from
b ≥ 64, and 3/4 + ε ≥ 1/2) and s ≥ 8/α with s ≤ 2^s (`payment`). b ≥ 64 comes from b = 10s, s ≥ depth ≥ 64:
no hidden asymptotic. Room: b ≥ 16 would do (16^(3/4) = 8 exactly). Exact edge tests: 177 payment edges
(α = 8/s, α slightly above, N = 8^s) and 3597 floor cases (z = K ± 1/den, K up to 399 and 10¹²): no failure.
`rows α N s` has the body of 340's `rowsNeeded δ N s` = ⌊δN/(8·4^s)⌋₊ with α for δ, argument order equal
(identified by definition, as in (c)). `sizes` concludes, for every natural b, p, Q, s with b = pQ = 10s, every
real δ > 0, α > 0 with Q ≥ p^(7+δ) and s ≥ max(depth δ, ⌈8/α⌉): the nine clauses listed above, among them C4.97's
parameter conditions at d = s (d ≤ b/10 is s ≤ s, not stated, trivial) and N ≥ 5. It needs no startBase.

## Point (e): `prefix_rows` as printed

Its hypotheses are those of `wide_lower` and `input_two` plus the size hypotheses of `sizes` (Q ≥ p^(7+δ),
minimum ≤ s, 0 < δ, 0 < α), which discharge `wide_lower`'s 5 ≤ N, 0 < s, ⌈100/γ⌉ ≤ T (`le_rfl`, T = depth δ =
⌈100/rate δ⌉ by definition), T ≤ s and 0 < γ. Left as hypotheses: 0 < M, startBase(rate δ) ≤ b, threshold M α ≤ b
and `ha`. It DOES give 0 < L (from `sizes`), so the L > 0 that `from_counts` needs is there. The composition with
`rectangle` of 338 (or `from_counts`) is NOT made anywhere: it would further need p.Coprime Q, S nonempty and
every η ∈ S admissible (the coordinator's expectation is right). Free: δ > 0, α > 0 (the 340 "δ"), M > 0, S
(empty allowed). No primality, coprimality, p ∤ Q or Q ≤ p^(15/2) is assumed: wider than the record.

## Point (f): the sizes

| δ | ε | c | γ | T | 1 − c + 6γ | startBase(γ) |
|---|---|---|---|---|---|---|
| 1 | 1/72 | 35/144 | 1/7200 | 720,000 | 3/4 + 7/900 | 16^28800 = 2^115200 |
| 1/64 | 1/4104 | 2051/8208 | 1/410400 | 41,040,000 | 3/4 + 7/51300 | 16^1641600 = 2^6566400 |

The coordinator's figures are right. `prefix_rows` needs b = 10s ≥ startBase, i.e. s ≥ ⌈2^115200/10⌉ at δ = 1
(p = 2, Q = 5s is then admissible); threshold(M = 1, α = 1) ≤ 2 (4C < 4000 < 2^12) and matters only for
M/α above about startBase^25/(4C). For every δ > 0, startBase > 2^12800 (γ < 1/800): **below that the link says
nothing**. There L ≥ α·b^((3/4+ε)s)/(16·4^s), astronomically large. `sizes` itself holds from much smaller sizes:
with p = 1 (outside the record, where p is a large prime) from b = 800,010 (δ ≥ 640000, depth 80001); with p = 2
from about b = 1,319,060 (δ = 12.33 on my grid of step 1/100, depth 131,906); at δ = 1 from s = 720,000,
b = 7,200,000 (p ∈ {1, …, 5}). There it is a true statement about sizes only; it feeds no proved count.

## Point (g): the notes' controls, with my own code

1326 = Σ_(r=4..104) ⌊r/4⌋ rational gap parameters (δ = m/r ≤ 1/4): reproduced; the family p = 10^r,
Q = 10^(7r+m), b = 10^(8r+m), s = b/10: depth ≤ s and s − 1 − 2s·r/(8r+m) ≥ (3/4+ε)s (the loss log_b(b−1)
replaced by 1) in all 1326, no failure. 450 = 30·5·3 floor cases: my own floor test above (3597 cases). Control
p = 2, Q = 130, b = 260, s = 26, δ = 1/64: Q^64 ≥ 2^449 holds, depth 41,040,000 > 26, N < b^((3/4+ε)s) ≤
b^s/p^(2s), each exact (powers to the denominator 2052): reproduced. δ = 0, p = 10, b = 10^8:
(b^s/p^(2s))^4 = b^(3s) for s = 1..5 (equality before the loss), gap = rate = 0, Lean's depth(0) = 0: reproduced.

## Mutants (all seven; a mutant that cannot fail is reported as room)

- δ/64 for `gap`: `params` still true for δ < 32/3 (it fails first at δ = 32/3, exact), i.e. in the record's range
  δ ≤ 1/4; but `factor` fails: p = 2, Q = 256, b = 512, δ = 1 (2^64 > 512^7 = 2^63), and in 1431 of my 2262
  boundary cases. FAILS (at `factor`).
- `cut` = 1/4 − gap: 1 − c + 6γ = 3/4 + 1.06ε: `params` fails for all 4002 δ. FAILS.
- `rate` = gap/50: 100γ = 2ε = 1 − 4c (ε ≤ 1/10, strict fails) or 2ε > c (ε > 1/10): fails for all δ. FAILS.
- `depth` = ⌈50/rate⌉: at δ = 1, s = 360,000 meets it but ⌈100/γ⌉ = 720,000 > s: `sizes`' clause ⌈100/γ⌉ ≤ s
  and `prefix_rows`' `le_rfl` fail. FAILS.
- b for b − 1 in `grid`: `density_bound`, `scales`, `sizes` stay true (the proof already pays b; equality at
  b = 2^16, p = 2, s = k = 16). ROOM for the size theorems; it fails only at the link (`grid` would no longer
  unfold to 338's `density`).
- `minimum` without ⌈8/α⌉: for any admissible b, p, Q, s take α = 4^s/N: αN/(8·4^s) = 1/8, L = 0: `sizes` false.
  FAILS.
- δ = 0: ε = γ = 0, `params` false (0 < γ fails); Lean's depth 0 would make `minimum` = ⌈8/α⌉. FAILS.

## The nine questions

1. **Proved as stated?** `sizes` and its ten lemmas: held on every computed case and re-derived; `prefix_rows`:
   the composition is by definitions only and its pieces are given; conditional on `ha`. No error or gap.
2. **The record's object?** N = B/((b−1)M), B = b^s, M = p^(2s): yes. ε, the conditions on c and γ, T =
   ⌈100/γ⌉ at d = s: yes. L = ⌊αN/(8·4^s)⌋ in place of ⌊c_δN4^(−s)⌋ (explicit coefficient α/8). Window and
   alphabet of `ha`: [1/2, 199/200), #Z ≥ 7s, ξ ∈ [0, 1), the record's §5 (1), (2).
3. **Hypotheses together:** those of `sizes` hold at δ = 1, p = 2, Q = 3,600,000, s = 720,000 (exact); those of
   `prefix_rows` except `ha` hold from b ≥ 2^115200 at δ = 1 (p = 2, Q = 5s, M = α = 1). `ha` is neither
   proved nor refuted; I see no argument that it cannot hold (at b ≥ 2^115200 the alphabet has ≥ 7s ≫ 2T digits,
   and ≥ 0.45b of them lie in the range of leading digits of t², t³ on the window). The record's choice of
   parameters meets every size hypothesis: C4.41 §5 (3) gives c, γ, T and "N ≥ b^((3/4+ε)s) eventually", here
   made explicit from s ≥ depth δ.
4. **Constants:** each tested by a failing mutant, except b for b − 1 (room) and b ≥ 64 in `large` (room: 16).
5. **Claim 341's kill rules:** constants depending on p or a shift: no. b − 1 loss ignored: no (paid as b, one
   unit of εs). Positive floor by a hidden asymptotic: no (from s ≥ depth ≥ 64 and s ≥ ⌈8/α⌉). Exponent of Q
   strengthened: no (Q ≥ p^(7+δ) exactly). Target N weakened: no. Small rational gaps, off-by-one cases, controls
   without the loss and at δ = 0: present, reproduced. All met.
6. **Controls:** reproduced number by number (point (g)).
7. **Differences from the record:** wider: any δ > 0 (record 0 < δ ≤ 1/4), any p ≥ 1 (record: large prime,
   p ∤ Q, Q ≤ p^(15/2)); explicit constant: T, the threshold s ≥ max(depth, ⌈8/α⌉), the coefficient α/8 and
   L ≥ αN/(16·4^s); narrower: none in the size step. The start and the one-step estimate are hypotheses (the
   record asserts them in writing).
8. **May state:** "In Lean (C4.41 §5 (3) and (8), the size step): for b = pQ = 10s, Q ≥ p^(7+δ), δ, α > 0 and
   s ≥ max(⌈100/γ⌉, ⌈8/α⌉) with ε = 1/8 − 1/(8+δ), c = 1/4 − ε/2, γ = ε/100: C4.97's parameter conditions at
   d = s, N = b^s/((b−1)p^(2s)) ≥ b^((3/4+ε)s) ≥ b^((1−c+6γ)s), N ≥ 5 and ⌊αN/(8·4^s)⌋ ≥ max(1, αN/(16·4^s));
   and, conditional on the start and the one-step increments on [1/2, 199/200) for every alphabet of 7s digits and
   every shift (hypotheses), and given 338 and 340, `prefixCount` with that positive L, from b ≥ ⌈16^(4/γ)⌉ >
   2^12800." Must NOT state: that the count of heads, input 2, the rectangle, (b), (Q) or anything about
   conjecture 4 is proved; that the start or the wide one-step estimate is proved.
9. **Stop the recording?** Nothing in this pull request. It rests on 338 and 340, merged and not recorded.

## What is used, and what stands if withdrawn

Recorded statements used (definitions only, as stated in their sources): C4.97's `startBase` and `C` (through
`threshold`), C4.83's `normalizer`, C4.95's `Redraw.cost` (inside `increments`), C4.41's `prefixCount`. No recorded
theorem is invoked by 342 directly; C4.97's theorems enter only inside the proof of `wide_lower`. Earlier links:
`wide_lower`, `threshold`, `share`, `increments`, `rowsNeeded` (340); `input_two`, `density`, `lowerCount` (338).
If 338 or 340 were withdrawn, `prefix_rows` falls; the ten theorems of `GSChoice` to `GSRecord` import Mathlib only
and stand whatever is withdrawn.

## Outside Lean (checked on paper)

(i) The two analytic hypotheses of `prefix_rows`: nothing in this batch proves them (claim 343 is about the start).
Their shape is what C4.41 §5 (1), (2) would deliver: (1) a start in continuous measure with discretisation error
O(b^T/N), and here b^T/N ≤ b^(T − 3s/4) is negligible since s ≥ startBase/10 ≫ T = depth δ, so α may be a
constant depending on δ alone, the record's c_δ; (2) the one-step bound ≪ 4^i b^(−γi/2), which is `increments`
with the factor and the cost of C4.96 (cost = C·b^(−γi/2), C = C₀ of C4.96 = 96 + 40π + 72π² + √(16π² + 1024π +
837), the notes' C) and a free constant M; C4.96's own hypotheses (100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10,
N ≥ b^((1−c+6γ)d)) are exactly what `sizes` supplies at d = s. So a later proof on the wide window would have this
type. (ii) The step from `prefixCount` to a rectangle (`from_counts`, `rectangle`): not made. (iii) The full count
of heads, (b), (Q), conjecture 4: not offered.

## Slips

- Notes: "the depth requirement implies εs ≥ 10000 and s ≥ 64": true, but s ≥ 80001 in fact (weak, not wrong).
  "It applies in particular when 0 < δ ≤ 1/4": true (the record's range and the range of the notes' check); the
  theorem holds for every δ > 0. No wrong line found in the notes.
- Assignment: no wrong figure found (0.56ε, the sizes at δ = 1 and 1/64, 11 theorems and 7 definitions, the
  composition with `rectangle` absent). Sharper than its range paragraph: with γ = ε/100 < 1/800, startBase
  exceeds 2^12800 for every δ, not only 2^8000.

## The compile

At 18:11 UTC (an earlier `date -u`) nothing of it existed; at 18:12 UTC (`date -u`, same call as this edit), after my
verdicts were written, `REPORT.md` still did not exist but `logs/Check342.log` and the five module logs did: all
five modules and `Check342` exit 0 under warnings-as-errors; all eleven theorems on propext, Classical.choice,
Quot.sound only. **The printed statements and definitions agree with my reading, clause for clause** (the
definitions `grid` with the ℕ-cast `↑((b − 1) * p ^ (2 * s))`, `rows`, `minimum`, `depth` with ⌈·⌉₊; `sizes`
and `prefix_rows` exactly as listed above). That `GSLink` compiled confirms that `grid`/`density` and
`rows`/`rowsNeeded` are identified by unfolding. Lean not compiled by me.

## Rule breaches of my own

None. Nothing was computed on the M4; nothing of mine runs on ivory.
