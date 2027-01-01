# Check of pull request 342 (`contrib/lumen/grid-size/`, claim 341), referee A

Written 2027-01-01, finished 18:09 UTC (from `date -u`). Method A: the notes and the five Lean files read line by
line, every statement set beside C4.41 §5 (3), (8) and the statements of 338/340 it composes with, every
inequality re-derived by hand, numbers recomputed in exact rationals (`A/exact.py`, output `A/exact.out`, run on
ivory under the rules: load 0.35, under 20 s). **Lean not compiled by me.** First notes: `A/FIRST.md`.

## Verdict

**PROVED AS STATED**, for all eleven theorems, on my reading of the sources, with these named limits:
- `prefix_rows` is a CONDITIONAL composition: its two analytic hypotheses (the normalised start at depth T and
  the one-step increments, both on the wide window [1/2, 199/200), for every alphabet with ≥ 7s digits and every
  shift) are open; it says something only from b ≥ ⌈16^(400/ε)⌉ > 2^12800; it is NOT composed with `rectangle`.
- The ten size theorems are wider than the record (δ > 0 with no upper limit, p = 1 allowed, no primality,
  coprimality or Q ≤ p^(15/2)): wider, not wrong.
No error, no gap, no unsatisfiable or vacuous hypothesis found. Nothing here decides conjecture 4, which is OPEN.

## The statements (as the sources read; namespace `Lumen.GridSize`)

Definitions: `gap δ = 1/8 − 1/(8+δ)` (ε), `cut δ = 1/4 − gap/2` (c), `rate δ = gap/100` (γ),
`depth δ = ⌈100/rate δ⌉₊` (T), `grid b p s = (b:ℝ)^s / ↑((b−1)·p^(2s) : ℕ)`, `rows α N s = ⌊αN/(8·4^s)⌋₊`,
`minimum δ α = max (depth δ) ⌈8/α⌉₊`. Count: 7 definitions, 11 theorems (the assignment's count is right).
- `gap_bounds`: δ > 0 ⇒ 0 < ε < 1/8. `params`: δ > 0 ⇒ 0 < c, 0 < γ, 100γ < min(c, 1−4c), 1−c+6γ < 3/4+ε.
- `depth_cost`: δ > 0, T ≤ s ⇒ 10000 ≤ εs and 64 ≤ s. `factor`: 0 < p, b = pQ, δ > 0, p^(7+δ) ≤ Q (real rpow)
  ⇒ p ≤ b^(1/8−ε).
- `density_bound` (generic): 2 ≤ b, 0 < p, p ≤ b^(1/8−ε), 1 ≤ εs ⇒ b^((3/4+ε)s) ≤ grid b p s.
- `scales`: b = pQ, b = 10s, δ > 0, p^(7+δ) ≤ Q, T ≤ s ⇒ b^((1−c+6γ)s) ≤ b^((3/4+ε)s) ≤ grid b p s.
- `large` (generic): 64 ≤ b, 0 < ε, b^((3/4+ε)s) ≤ N ⇒ 8^s ≤ N. `payment` (generic): ⌈8/α⌉₊ ≤ s, 0 < α,
  8^s ≤ N ⇒ 8·4^s ≤ αN. `floor_bound` (generic): 8·4^s ≤ αN ⇒ 0 < rows α N s and αN/(16·4^s) ≤ rows α N s.
- `sizes`: b = pQ, b = 10s, δ > 0, p^(7+δ) ≤ Q, α > 0, minimum δ α ≤ s ⇒ 0 < c, 0 < γ, 100γ < min(c, 1−4c),
  ⌈100/γ⌉₊ ≤ s, b^((1−c+6γ)s) ≤ N, 5 ≤ N, 8·4^s ≤ αN, 0 < L, αN/(16·4^s) ≤ L (N = grid, L = rows α N s).
- `prefix_rows`: the hypotheses of `sizes`, M > 0, `startBase (rate δ) ≤ b`, `threshold M α ≤ b`, a finite S,
  and for every Z ⊆ range b with 7s ≤ #Z and every ξ ∈ [0, 1), with f = `share b Z (grid b p s) ξ`:
  α ≤ f(T)/`Endpoint.normalizer b #Z T` and `increments b #Z T s (rate δ) M f` ⇒ 0 < L, αN/(16·4^s) ≤ L and
  `Cube.prefixCount p Q b s L S`.
The statements in the notes ("Size theorem", "Optional connection") agree with these, term for term.

## 1. Proved as stated? (each step re-derived)

- `gap_bounds`: 1/(8+δ) < 1/8 for δ > 0; ε < 1/8 since 1/(8+δ) > 0. Sound.
- `params`: ε = δ/(8(8+δ)) (exact, checked). c = 1/4 − ε/2 > 0 as ε < 1/2; 1 − 4c = 2ε; 100γ = ε < 2ε;
  ε < c ⟺ ε < 1/6, true; 1 − c + 6γ = 3/4 + ε/2 + 6ε/100 = 3/4 + (14/25)ε < 3/4 + ε. All strict, for every
  δ > 0 (linear in ε given 0 < ε < 1/8: `linarith` is adequate). Sound.
- `depth_cost`: ⌈100/γ⌉ ≤ s ⇒ 100 ≤ γs = εs/100 ⇒ εs ≥ 10000; with ε < 1/8 this gives s > 80000 (the file states
  only 64). Sound.
- `factor`: 1/8 − ε = 1/(8+δ) exactly; p ≤ b^(1/(8+δ)) ⟺ p^(8+δ) ≤ b = p·Q, and p^(8+δ) = p·p^(7+δ) for p > 0.
  Sound; it is an equivalence, so nothing stronger than the record's Q ≥ p^(7+δ) is used (kill rule met).
- `density_bound`: N·(b−1)·p^(2s) = b^s; (b−1)·p^(2s) ≤ b·b^((1/8−ε)2s); b^((3/4+ε)s)·b·b^((1/4−2ε)s)
  = b^(s+1−εs) ≤ b^s ⟺ εs ≥ 1. Sound; b − 1 is paid by one power of b (kill rule met). Sharp up to log_b(b−1):
  on the equality family p = 10^r, Q = 10^(7r+m), δ = m/r (p = b^(1/8−ε) exactly) the exponent margin is exactly
  εs − log_b(b−1) (checked exactly on all 1,326 pairs).
- `scales`: the first inequality is `params`' last conjunct times s ≥ 0, base b ≥ 1; the second is
  `density_bound` with `factor` and εs ≥ 10000 ≥ 1; p > 0 follows from b = pQ = 10s and s ≥ 64. Sound.
- `large`: b ≥ 64 ⇒ b^(1/2) ≥ 8 ⇒ 8^s ≤ b^(s/2) ≤ b^((3/4+ε)s). Sound (needs only 1/2 ≤ 3/4+ε).
- `payment`: 8 ≤ αs, s < 2^s, so 8·4^s ≤ αs·4^s ≤ α·8^s ≤ αN. Sound.
- `floor_bound`: z = αN/(8·4^s) ≥ 1 ⇒ ⌊z⌋ ≥ 1 and z < ⌊z⌋ + 1 ≤ 2⌊z⌋. Sound; no asymptotic (kill rule met).
- `sizes`: 64 ≤ s ⇒ 64 ≤ b = 10s; 5 ≤ 8 ≤ 8^s ≤ N (s ≥ 1). Assembles the above. Sound.
- `prefix_rows`: `wide_lower hb' hs' h5 hγ hM hα hg he le_rfl ht ha` matches `wide_lower`'s argument list
  (hb, hs, hn, hγ, hM, hδ, hg, he, ht, hd, ha) in order: N := grid b p s, γ := rate δ, δ(340) := α,
  T := depth δ; `le_rfl` for ⌈100/γ⌉₊ ≤ T holds because `depth δ` unfolds to ⌈100/rate δ⌉₊ exactly; `ha` is
  `wide_lower`'s with a `let` (zeta). Its conclusion `lowerCount b s (rowsNeeded α (grid b p s) s) (grid b p s)`
  is fed to `input_two`, whose hypothesis is `lowerCount b s L (density b p s)`: this needs `grid ≡ density`
  and the conclusion needs `rows ≡ rowsNeeded`, both by unfolding (see point (c), (d)). Sound on my reading;
  the compile settles the definitional unfolding.

## 2. The record's objects

- ε, c, γ, T are those of C4.41 §5 (3) made explicit; the record only says "one can fix" c, γ: this choice meets
  0 < c < 1/4 (c < 1/4 follows from 100γ < 1 − 4c), 100γ < min(c, 1−4c) and 1−c+6γ < 3/4+ε.
- N = `grid b p s` = b^s/((b−1)p^(2s)) = B/((b−1)M) of §5 with B = b^s, M = p^(2s): the record's N, unchanged.
- L = ⌊αN/(8·4^s)⌋: the record's (8) L = ⌊c_δ N 4^(−s)⌋ with c_δ = α/8 (the docstring of `sizes` says so).
- The start and increments of `prefix_rows` are 340's objects (share on `wide N ξ` = [1/2, 199/200) grid, C4.83's
  normaliser (n)_(2T)/b^(2T), C4.96's factor, C4.95's cost C·b^(−γi/2) with C = `UniformTransfer.C` =
  96 + 40π + 72π² + √(16π² + 1024π + 837) ≈ 997.17; the notes' C is this constant).

## 3. Hypotheses: can they hold together; vacuity (points (c), (d), (e))

- `sizes`: jointly satisfiable at every δ > 0, α > 0: p = 1, Q = b = 10s always meets 1^(7+δ) ≤ Q, and e.g.
  δ = 1, α = 1, s = 720,000, b = 7,200,000, p = 2, Q = 3,600,000 ≥ 2^8. Not vacuous. p = 1 (which the record
  excludes: p a large prime) is admitted; the statement is then still true, with N = b^s/(b−1).
- `prefix_rows`, the arithmetic part: satisfiable (b a multiple of 10 above 16^(400/ε), s = b/10, p = 2; then
  s ≫ T automatically, and `threshold M α` ≈ (4·997M/α)^(1/25) is negligible).
- `prefix_rows`, the analytic part: nothing in this batch proves it; I find no argument that it fails. Two checks
  against vacuity: (i) α ≤ share/p_T is compatible with share ≤ 1, p_T ≤ 1; (ii) `increments` cannot be made
  trivially true by a huge M: |f| ≤ 1 and the factor ≤ 1 give |Δ| ≤ 2, so triviality at i = s needs
  M ≥ 2b^(γs/2)/(4^s C) ≥ 2·64^s/C (b^(γ/4) ≥ 16 from `startBase`), and then `threshold M α ≤ b` fails
  ((4MC/α)^(1/25) ≥ 2^((6s−2T)/25) > 10s = b, using α ≤ 1/p_T ≤ 4^T under room, T ≤ s). So the two analytic
  hypotheses carry real content together with the thresholds.
- Against C4.41 §5 (1), (2): `increments` has exactly the shape of C4.96's `step` (same factor, same cost C·b^(−γi/2),
  weight 4^i, free M where C4.96 has M = 1), window widened and alphabet condition 7s digits. `sizes` delivers
  exactly C4.96/C4.97's size hypotheses with d = s: 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ d, d = b/10 (equality),
  N ≥ b^((1−c+6γ)d); so a later wide-window estimate of C4.96's type would have its size hypotheses discharged
  here. But `prefix_rows` USES none of that: the conclusion b^((1−c+6γ)s) ≤ N is not consumed by the link.
  The start: §5 (1) gives a continuous-measure start with a discretisation error O(b^T/N). At the link's range
  b^T/N ≤ b^(T−(3/4+ε)s) ≤ b^(−s/2) (T ≪ s), negligible beside p_T ≥ 4^(−T): the hypothesis has the shape §5 (1)
  would deliver there (claim 343, not refereed). In `sizes` alone, s may be as small as T, where N < b^T and that
  discretisation would be useless; `sizes` makes no start claim, so this is a remark, not a defect.
- `ha` asks the start and increments for EVERY ξ ∈ [0, 1), where §5 needs only ξ = x₀/((b−1)M): stronger than
  needed, equal to what `lowerCount` of 338 asks.

## 4. Constants (re-derived; `A/exact.out`)

| δ | ε | c | γ | T | startBase γ |
|---|---|---|---|---|---|
| 1 | 1/72 | 35/144 | 1/7200 | 720,000 | 16^28800 (≈ 10^34679) |
| 1/64 | 1/4104 | 2051/8208 | 1/410400 | 41,040,000 | 16^1641600 (≈ 10^1976680) |
| 1/4 | 1/264 | 131/528 | 1/26400 | 2,640,000 | 16^105600 |
The coordinator's δ = 1 numbers are right; δ = 1/64 as above. min(c, 1−4c) = 2ε for δ ≤ 32 and c beyond (both
checked; `params` holds on both sides). Since ε < 1/8, startBase > 16^3200 = 2^12800 for every δ (C4.97's
2^8000 is for its own γ < 1/500 range; here γ < 1/800).
Mutants (exact): gap = δ/64: `params` true for δ < 32/3, fails at δ ≥ 32/3 (100γ = c at 32/3), and `factor`
fails for every δ > 0 (at the boundary p^(8+δ) = b, log_b p = 1/(8+δ) > 1/8 − δ/64; e.g. δ = 1: 1/9 > 7/64).
cut = 1/4 − gap: `params`' last conjunct fails for every δ (1−c+6γ = 3/4 + 1.06ε); the END conclusion
b^((1−c+6γ)s) ≤ N would still follow from N ≥ b^((3/4+2ε)s−1) when 0.94εs ≥ 1: room in the route, not in the
statement. rate = gap/50: 100γ = 2ε = 1 − 4c, strict inequality fails for every δ. depth = ⌈50/rate⌉: at
s = minimum, ⌈100/γ⌉ ≤ s fails (360,000 < 720,000 at δ = 1). b in place of b − 1 in `grid`: `density_bound`
still holds (cannot fail: the proof already bounds b − 1 ≤ b), but `grid` would no longer unfold to `density`, so
`prefix_rows` would not typecheck, and the record's N would be changed (kill rule). `minimum` without ⌈8/α⌉:
false (α = 4^s/N gives αN/(8·4^s) = 1/8, L = 0). Room: L > 0 needs only α ≥ 8·2^(−s) (from N ≥ 8^s), far
weaker than s ≥ ⌈8/α⌉. δ = 0: ε = γ = 0, `depth 0` = ⌈100/0⌉₊ = 0 (division by zero), `params` false (0 < γ
fails): the hypothesis δ > 0 is needed and is present.

## 5. Rules of claim 341 (issue 341), one by one

- Constants depending on p or a shift: none; every constant is a function of δ (and α, M). Met.
- b − 1 loss ignored: no; paid in `density_bound` from εs ≥ 1. Met.
- Positive floor needing a hidden asymptotic: no; explicit from s ≥ max(T, ⌈8/α⌉). Met.
- Strengthening the exponent of Q or weakening the target N: no (`factor` is an equivalence; N is the record's;
  target exponent 3/4 + ε unchanged). Met.
- Small rational gaps, exact off-by-one cases, controls omitting the loss and δ = 0: present in `check.py`;
  reproduced by my own code (section 6). Met.

## 6. Contributed controls (`check.py` read, not run; own code)

- 1,326 rational gap parameters: 1,326 (r, m) pairs, r = 4…104, 1 ≤ m ≤ ⌊r/4⌋ (Σ⌊r/4⌋ = 4·325 + 26); they give
  only 831 DISTINCT δ = m/r (slight overstatement of the notes). All pass `params`, εT ≥ 10000, and the exact
  exponent identity; reproduced.
- 450 floor cases = 30 depths × 5 integers × 3 offsets: the count is right; I ran my own 352 floor cases at and
  next to integers (offsets ±10^(−9), ±1/2, 999/1000): all pass.
- Control p = 2, Q = 130, b = 260, s = 26, δ = 1/64: 2^449 ≤ 130^64 (cofactor holds), T = 41,040,000 > 26;
  exactly (integer powers, exponent 40027/2052): b^((3/4+ε)s) > N and ≤ b^s/p^(2s). Reproduced; εs = 13/2052 < 1,
  so it sits outside `density_bound`'s hypothesis, as the notes say.
- Control δ = 0, p = 10, Q = 10^7: b^s/p^(2s) = b^(3s/4) exactly, so N < b^(3s/4): reproduced.
- Slip in `check.py` (harmless): its loop tests the exponent inequality at i = T, T+1 with b fixed at 10^(8r+m),
  which are not instances b = 10i of the theorem; only i = s is.

## 7. Differences from the recorded text

- δ > 0 with no upper limit (record 0 < δ ≤ 1/4): wider. p any positive natural, p = 1 included, no primality,
  no p ∤ Q, no Q ≤ p^(15/2), no 10 | b beyond b = 10s: wider.
- "eventually" replaced by s ≥ max(⌈10000/ε⌉, ⌈8/α⌉): explicit constant.
- L = ⌊(α/8)·N·4^(−s)⌋ with c_δ = α/8, and L ≥ αN/(16·4^s): explicit constant.
- The wide-window start and one-step estimate (§5 (1), (2)) are HYPOTHESES of `prefix_rows`, with the record's
  o(1) replaced by an explicit threshold M-, α-dependent: narrower (conditional).
- No composition with `rectangle`/`from_counts` (needs p.Coprime Q, S nonempty, admissible columns): not offered.

## 8. What the record may state / must not state

May: "In Lean (C4.41 §5 (3), (8) made explicit): for δ, α > 0, ε = 1/8 − 1/(8+δ), c = 1/4 − ε/2, γ = ε/100,
T = ⌈100/γ⌉, and naturals b = pQ = 10s with Q ≥ p^(7+δ) and s ≥ max(T, ⌈8/α⌉): c, γ meet the record's conditions,
b^((1−c+6γ)s) ≤ b^((3/4+ε)s) ≤ N = b^s/((b−1)p^(2s)), N ≥ 5, and L = ⌊αN/(8·4^s)⌋ ≥ max(1, αN/(16·4^s)).
Conditionally on the normalised start ≥ α at depth T and the one-step increments with constant M on
[1/2, 199/200) for every alphabet of ≥ 7s digits and every shift (both open), and for b ≥ max(⌈16^(4/γ)⌉,
⌈(4MC/α)^(1/25)⌉), this L satisfies C4.41's `prefixCount` for every finite S (given 338 and 340)."
Must not: that the count of heads, (b), (Q), the rectangle or anything about conjecture 4 follows; that the
analytic inputs are proved; that the link has content below b > 2^12800 (≈ 10^34679 at δ = 1).

## 9. Anything that should stop the recording

Nothing found. The recording waits on 338 and 340 for `prefix_rows` (taken as given here) and on the compile.

## Range

- `gap_bounds`, `params`, `factor`: every δ > 0 (factor: every p > 0). `density_bound`: b ≥ 2, εs ≥ 1. `large`:
  b ≥ 64. `payment`, `floor_bound`: every s, α > 0. `depth_cost`, `scales`, `sizes`: from s ≥ T (s > 80,000 for
  every δ; s ≥ 720,000 at δ = 1, 41,040,000 at δ = 1/64), i.e. b ≥ 7,200,000 resp. 410,400,000: a reachable b,
  a statement about the real N there, but N itself is astronomically large (at δ = 1, s = T, p = 2:
  log10 N ≈ 4.50·10^6, log10 L ≳ 4.07·10^6).
- `prefix_rows`: from b ≥ 16^(400/ε): b ≥ 16^28800 at δ = 1, b ≥ 16^1641600 at δ = 1/64; below that its
  hypothesis fails and it says nothing. Nothing at any computable size.

## Uses (which statements; which stand if withdrawn)

- Mathlib only: the ten size theorems; they stand whatever happens to 338, 340 or the recorded entries.
- `prefix_rows` uses the theorems `wide_lower` (340) and `input_two` (338), and definitions `share`,
  `increments`, `threshold`, `rowsNeeded` (340), `density`/`stride`, `lowerCount` (338), `prefixCount` (C4.41),
  `startBase`, `C` (C4.97), `normalizer` (C4.83), `CleanStep.factor` (C4.96), `Redraw.cost` (C4.95). No recorded
  theorem is invoked directly. If 340 or 338 is withdrawn, `prefix_rows` falls, nothing else.
- Doubt about an earlier link (one line): none for the statements used; `wide_lower` takes the start for every ξ,
  which is what `lowerCount` needs.

## Point (c), (d), (e) in one line each

- (c) `grid b p s` and `density b p s` are the same term after unfolding `stride b p s := (b−1)*p^(2*s)` (ℕ, then
  cast): same natural subtraction (harmless, b ≥ 2), same cast; identified definitionally in `GSLink`.
- (d) `rows α N s` and `rowsNeeded α N s` are both ⌊α*N/(8*4^s)⌋₊ over ℝ: identified definitionally; `sizes`
  concludes L ≥ 1 from the explicit 8·4^s ≤ αN.
- (e) `prefix_rows`' hypotheses are `wide_lower`'s hM, hg, he, ha and S, plus `sizes`' six, which discharge
  `wide_lower`'s hs, hn, hγ, ht, hd and give L > 0; M > 0 and α > 0 free; `rectangle` is not composed anywhere.

## Lean

Scan of the five files for the tokens of the brief's rule 5 (and `set_option`, `decide`): no hit. Imports:
`GSChoice` five Mathlib modules; `GSScale`→`GSChoice`→…; `GSLink` imports `GSRecord` and `WCRecord`.
`reproduce.sh` and `check.py` read: build and arithmetic only (a `git archive` of two commits, `mktemp -d`,
`lake exe cache get` under a variable); nothing suspicious. Lean not compiled by me. Compile report
`contrib-checks/compile-2027-01-01c/REPORT.md` and `logs/Check342.log`: NOT present when this report was written
(18:09 UTC); no comparison made.

## Slips

- Notes: "1,326 rational gap parameters" are 1,326 pairs with 831 distinct δ. "s ≥ 64" in the proof sketch is true
  but weak (s > 80,000). No other slip found in notes or statements.
- Assignment: numbers, counts and namespace checked and right; δ = 1/64 sizes as in the table.

## Own rule breaches

None. One Python run on ivory (under 1 s, load 0.35 read before); no M4 use; nothing under /tmp.
