# PR 190 (`contrib/lumen/grid-repair/`), referee A

## State and next step

Report complete, written 03:31 UTC 2026-12-27 (date -u). Nothing of mine runs. Next (the director's): set beside
referee B's report and the compile report (`contrib-checks/compile-2026-12-27b/`).

## Verdict

**No error and no gap found. PROVED, conditional on the cited parts of C4.29 (§§1–3, start of §4) and on the
compile of the five new files and the five C4.28 files they import.**

| Part | Verdict |
|---|---|
| Statement, threshold | sound; 130^8 < (1000/121)^40 (10^16.91 vs 10^36.69); 550²·(1000/121) = L exactly |
| Cited inputs (b) | used as C4.29 proves them; nothing at or after C4.29 §4's reduced denominator U (its line 382 on) is used |
| Handoff (c) | sound (re-derived) |
| Two points or one progression (d) | sound (re-derived; Lean `gridLine`, `box`) |
| Rank choices (e) | sound (re-derived; Lean `scales`) |
| Windows again (f) | sound (re-derived; Lean `progression`, `packWidth`, C4.28 `pair`, `pointExists`, `Point.exclude`) |
| `columns` hypotheses (a) | each delivered exactly as assumed (table below) |

Slip of my own: at the start I ran `git fetch -q` in the read-only clone of the public repository. It updates
remote-tracking references only and changed no file, but the rules allow only `git show` there.

## The sentence the record may state

"For every b > (1000/121)^40, B = b², X ⊂ [B, bB), Y ⊂ [0, B) with |Y| ≥ 2: if ⌊(xB+y)³/(bB²)⌋ mod B is constant
on X for each y ∈ Y, then |X|·|Y| ≤ 1000·b^(1/3)·B. With C4.29 this gives the constant 1000 at s = 2 for every
b ≥ 210 (and with C4.23, C4.25, C4.29, for every b ≥ 2 and s ≥ 2, |Y| ≥ 2). The proof combines the written
inputs from C4.29 §§1–3 and the start of §4 with `Lumen.Grid.columns` in Lean, which takes those inputs as
hypotheses; checked by referee A [and B]; compile: see its report."
Must not state: anything for s = 1, for a single column, on listing, or on conjecture 4's status. Of OPEN item
2(i) it answers the part "s = 2 above the threshold". s = 1 remains.
The whole chain still rests on C4.29 §2 (T ≤ 130·b^(1/24) is used directly here, through the 24th-power input; both
bounds of (1) are used indirectly through C4.29 §3's exclusion (2)). §2 was re-derived by referee A in pr188;
referee B re-derives it now.

## (a) Statement and what Lean proves

- The window is C4.29's and C4.28's `window b B x y = (x*B+y)^3/(b*B^2) % B` at B = b²: (W*) at e = 1, s = 2.
- `Lumen.Grid.columns (b y₀ Δ K) (X Y)`: hypotheses and where the notes deliver each one:

| Hypothesis of `columns` | Ordinary mathematics | Delivered by | Exact? |
|---|---|---|---|
| `hb` | 130^8 ≤ b | b > (1000/121)^40 > 130^8 | yes |
| `hx` | every x ∈ X has x < b³ | X ⊂ [b², b³) (the lower end is not needed) | yes |
| `hy` | y₀ ≤ y < b² for y ∈ Y | y₀ = min Y | yes (natural subtraction y − y₀ is then exact) |
| `eq` | equal windows on X for every y ∈ Y | the theorem's hypothesis | yes |
| `hr` | abs(3Δ(y−y₀) − b³E_y) ≤ bK for some integers E_y | handoff (below), strict in fact | yes |
| 0 < ΔG, ΔG < b³ | G = gcd(b³, 3(y−y₀)), the same G as C4.29 (bB = b³) | Δ > 0, and C4.29 §4 lines 397–400 | yes |
| 0 < K | K = 4D, D ≥ 1 | T² > L | yes |
| 625000·K·b³·M ≤ m² | K ≤ 4T²/L = T²/625000, T² = m²/(b³M) | exact identity | yes |
| m^24 ≤ 130^24·b^37·M^12 | T ≤ 130 b^(1/24), T = m/√(b³M), raised to the 24th power | C4.29 §2 | yes |
| m³ ≤ 17³·b⁷ | μ = m/b^(7/3) ≤ 17 | C4.29 §1 | yes |

  Conclusion `(X.card*Y.card)^3 ≤ 1000^3*b^7` is (mn)³ ≤ 1000³b⁷ on the actual finite sets, i.e.
  mn ≤ 1000·b^(1/3)·B. M is G / gcd(G, 3) in ℕ, as in the notes; y₀ need not be in Y for the Lean statement.
- "550·b^(1/80) rules out T² > L exactly up to (1000/121)^40": 550²·b^(1/40) ≤ L ⇔ b ≤ (L/550²)^40 = (1000/121)^40.
  Exact (`A/out_consts.txt`).

## (b) The cited inputs; the start of C4.29 §4

These sentences of `contrib/lumen/flat-columns/NOTES.md` are used:
- lines 351–353: T² ≤ L contradicts (2) with C = 1, using a pair two ranks apart;
- line 353: D = ⌊T²/L⌋ ≥ 1;
- lines 355–359: a consecutive triple of span ≤ 2.1h with gaps a ≤ c, and the approximation |ia − jc| ≤ c/(D+1);
- lines 366–372: the nonzero case contradicts (2), so ia = jc and a/g, c/g ≤ D;
- lines 397–400: ΔG ≤ (2.1h)²·2D·3M < bB.

Lines 374–381 (weights, K = 4D, the near-integer) are restated and re-proved in the handoff. Lines 382–396 (U, the
grid count, the wrong line 392) are NOT used. I had re-derived all of these sentences in pr188 (CHECK-A there §(e)),
with the same hypotheses: b ≥ 210, B = b², n ≥ 2 and a violation. C4.29 §§1–3 were re-derived there as well.

## (c) Handoff (re-derived)

- (a+c)/g = a/g + c/g ≤ 2D and ac ≤ (a+c)²/4 ≤ (2.1h)²/4. So Δ = ac·(a+c)/g ≤ (2.1h)²·2D, with slack 4 (true for
  every triple the citation gives). Hence ΔG ≤ (2.1h)²·6DM ≤ 26.46·h²T²M/L = 26.46·b³/L < b³
  (h²T²M = b³, an identity).
- Weights (c′, −a′−c′, a′)/g in actual gap order:
  - they kill constants and linear terms;
  - on x² they give a′c′(a′+c′)/g = Δ;
  - the sum of absolute values is 2(a+c)/g ≤ 4D = K.
- P_y − P_(y₀) = [(xB+y)³ − (xB+y₀)³]/(bB³) has x³-term zero and x²-coefficient 3(y−y₀)/(bB) = 3(y−y₀)/b³.
  The weighted sum is exactly 3Δ(y−y₀)/b³.
- Each P_y(x) is (integer) + (bin centre) + θ, with θ ∈ [−1/(2B), 1/(2B)). The centres cancel because the weights
  sum to 0, so 3Δ(y−y₀)/b³ = E_y + Σ wᵢ(θ_y − θ_(y₀))(xᵢ) with E_y an integer and the error < K/B. Times b³ this
  gives < bK; the closed inequality is weaker. Correct.

## (d) Two independent points or one progression (re-derived)

- M ∣ G ∣ b³, and M ∣ y − y₀: if 3 ∤ G then G ∣ y − y₀; else G/3 ∣ y − y₀.
- R_z = Az − Qe_z, so M·R_z = 3Δ(y−y₀) − b³E_y and M·|R_z| ≤ bK.
- A witness exists: if b³ ∣ 3Δ(y−y₀) for all y, then b³ ∣ ΔG, impossible. It has z > 0, since z = 0 gives 0.
  (Lean `witness`.)
- b³M·D_ij = (Mj)(MR_i) − (Mi)(MR_j), and Mj, Mi ≤ b², so M·|D_ij| ≤ 2K.
- If D_xy ≠ 0: M ≤ 2K. The system [x, −e_x; y, −e_y]·(e_z, z) = (D_xz, D_yz) has determinant −D_xy ≠ 0, so the map
  is injective and n ≤ (4K+1)² ≤ 25K².
- With m⁶ ≤ b^10·M³ ≤ 8b^10·K³ and K^15 ≤ K^24 ≤ b⁴: (mn)⁶ ≤ 8·25⁶·b^14 = 1.95·10⁹·b^14 < 10^18·b^14. Correct.
- Where these two bounds come from:
  - m⁶ ≤ b^10M³: m^24 ≤ 130^24·b^37·M^12 ≤ b^40·M^12, as 130^24 ≤ b³.
  - K⁶ ≤ b: K^12 ≤ m^24/(625000^12·b^36·M^12) ≤ (130²/625000)^12·b ≤ b, and K ≥ 1.
  - M ≤ 2K is used only in the independent case, which is the only place it holds. Correct.
- Collinear case:
  - x·R_z = z·R_x. With |R_x|/x = u/v in lowest terms, v·|R_z| = uz, so v ∣ z and w = z/v = |R_z|/u ≤ |R_z|.
  - Hence Mw ≤ bK, and Vw = Mz ≤ b². The w are distinct, since z ↦ z/v is injective on multiples of v.
  - V ≥ M; V·W ≤ b² and M·W ≤ bK by the definition of W. Only these three are used afterwards (checked in
    `progression`). Correct.

## (e) Rank choices (re-derived; exact constants in `A/out_consts.txt`)

- m ≥ 3, since m ≤ 2 gives mn ≤ 2b² < 1000·b^(7/3).
- n ≥ 55, since m ≤ 17·b^(7/3) and 54·17 = 918 < 1000.
- The three lower bounds, with m ≤ b^(5/3)√M:
  - mn²M² > 10⁶b³M^(3/2) ≥ 16000b³;
  - mn³M > 10⁹b^(11/3) ≥ 10⁹b³K² (K² ≤ b^(1/3));
  - mn⁵M² > 10^15·b⁵.
  These are correct, and V ≥ M turns the first into 16000b³ ≤ mn²V².
- k = 1 + ⌊8000b³/(n²V²)⌋, so 8000b³ < kn²V² ≤ 8000b³ + n²V² ≤ mn²V²/2 + n²V². Hence k ≤ 1 + m/2 < m (m ≥ 3);
  k = 1 is included.
- p = ⌊(n−1)/54⌋ ≥ 1 gives 54p < n ≤ 54p + 54 ≤ 108p.
- Allowances: V²W³ ≤ b⁴W ≤ b⁵K/M and 10⁹ ≥ 10368 give 10368V²W³ ≤ b²mn³. W³ ≤ b³K³/M³ ≤ b⁴/M³ and
  10^15 ≥ 10368·8000 give the second.
- Then n²·5184kV²W³ ≤ 5184·8000b³W³ + 5184n²V²W³ ≤ b²mn⁵, i.e. 5184kV²W³ ≤ b²mn³. Correct.

## (f) The windows again (re-derived; C4.28 statements read)

- `pair` (LumenRanks.lean): for t < |S| and every x ≤ q, there are x < u with t ≤ u − x and |S|(u−x) ≤ 2tq.
  It needs only k < m, not k ≤ m/2. Used with q = b³.
- `pointExists` gives a `Point` (bB, B, 3d, 3B(u²−x²), B²(u³−x³)) at x = y: |3dy² + 3B(u²−x²)y + B²(u³−x³) −
  b³·B·j| ≤ b³ for B = b². I derived it independently: the difference of the cubes, divided by B, with the
  remainder difference < bB² over B.
- `recenter`: substituting y = y₀ + Vw gives leading coefficient 3dV² with the same q·B and error q. Correct.
- a·p² ≥ 3kV²n²/108² > (3·8000/11664)·b³ = 2.058·b³ > 2b³.
- a = 3dV² ≤ 6kb³V²/m, and nδ ≤ 108pδ ≤ 12W, so aδ³ ≤ 10368·kb³V²W³/(mn³) ≤ 2b³·B. Correct.
- Selection in `packWidth`:
  - `gap` picks one of nine spans of 6p rank steps with 9·span ≤ y(54p) − y(0) ≤ W;
  - inside it, the first and the last p two-step spans each give a triple with 9p·span ≤ W, so `cube` applies;
  - the middle ranks r+2p, r+3p, r+4p differ by ≥ p in value (`rankGap`);
  - order: i+2 ≤ r+2p and j ≥ r+4p;
  - total span ≤ W/9 ≤ B/9, as `Point.exclude` needs 9(f.x − a.x) ≤ B (W ≤ b²/V ≤ B).
- `Point.exclude` (LumenPacking.lean) hypotheses, exactly:
  - q > 0, A > 0, p > 0, 2q < A·p²;
  - nine Points a < b < c ≤ u, u + p ≤ v, v + p ≤ w ≤ d < e < f;
  - 9(f.x − a.x) ≤ B;
  - A(c.x−a.x)³ ≤ 2qB and A(f.x−d.x)³ ≤ 2qB.
  All are matched one by one in `packWidth`. It has no density hypothesis: the lemma asks for nine points only, so
  the claim "no density assumption on the retained subset" is true.

## (g) Lean (all five files read in full; **Lean not compiled by me**)

Scan of rule 5: only the four `#print axioms` lines (GridLine 125, GridRepair 53, 104, GridColumns 99); nothing else.

- `GridLine`:
  - `detBound`: M·|D_ij| ≤ 2K.
  - `independent`: M ≤ 2K and |S| ≤ (4K+1)², by the injection.
  - `reduceLine`: the collinear case gives v with v ∣ z and z/v ≤ |R_z|.
  - `gridLine`: the dichotomy of (d).
- `GridSizes`:
  - `box`: the independent case gives (mn)³ ≤ 1000³b⁷.
  - `lower`, `allowances`, `scales`: (e).
  - `curve`: a·p² > 2b³.
  - `cube`: aδ³ ≤ 2b³·b².
- `GridPack`:
  - `packWidth`, `applyWidth`: the rank selection with width W and modulus B.
  - `recenter`: the substitution y = y₀ + Vw.
  - `progression`: the collinear case is impossible under a violation.
- `GridRepair`:
  - `repair`: the dichotomy closes.
  - `fromT`: the m^24 and 625000K inputs give m⁶ ≤ b^10M³ and K⁶ ≤ b.
  - `twoDigits`: adds m ≥ 3 and n ≥ 55 and chains to `repair`.
- `GridColumns`:
  - `stripThree`: G/gcd(G, 3) divides z when G ∣ 3z.
  - `witness`: (d)'s nonintegral column.
  - `columns`: the table in (a).

Natural subtraction appears only as y − y₀ with y₀ ≤ y assumed, and as n − 1 in p (n ≥ 55). Natural division
appears in M, in Q = b³/M (exact, M ∣ b³), in z = (y−y₀)/M (exact, `stripThree`), in z/v (exact, v ∣ z), and in k
and W (floors, handled as in the text). No step of the written proof assumes more of a lemma than it states.

## (h) `check.py` (read, not run)

No step of the proof rests on it: its threshold and L/550² facts are recomputed exactly here, and every other
inequality is in Lean. Its negative control is correct: at b = 10^60, T = 1600, K = 4, the old expression is below
1000, the raw grid bound is above 1000, and the corrected b^(+1/6) expression is larger still. Its finite tests are
controls only.

## (j) Kill rules of issue 189

- "Uniform estimate on the whole missing interval": met, b > (1000/121)^40 entire.
- Cell count, spacing, residues and ceilings: tracked (k and p floors, W floors, the closed error endpoint).
- Actual powers of b to the end: met (b⁷ in `columns`).
- Critical inequalities in Lean or exact arithmetic: met.
- Negative control for the old error: present.
- Concentrated and sparse tests: present (controls only).
- No claim on s = 1 or listing: met.

## Re-derived vs read

Re-derived: §(a) to §(f) above, every constant (`A/consts.py`, output `A/out_consts.txt`, run on the M4 with a busy
count of 0), and the window difference of `pointExists`. Read only: the proofs inside `Point.exclude`, `shortEdge`
and `lock` of C4.28, which were compiled and refereed in pr186. I relied on their statements as given. Tests (i)
are referee B's.
