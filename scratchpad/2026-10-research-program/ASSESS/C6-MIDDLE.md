# C6-MIDDLE: kill test for a kernel-checkable certificate at k = 17–27

Written 2026-12-15, 10:40–12:00 UTC, one analyst, alone. Code and small outputs: `ASSESS/c6mid/`. Exact digits on
eventeo (`~/research/c6mid/`, our own C program `c6mid.c` with libgmp; no contributed code run). Nothing large was kept.

## The certificate tested

A digit theorem of the C6A kind says: at a *clean* position (no term of (pn)^e within w digits below it) the digit is
Y + [Y ≥ θ(r)], where Y = x(r) + λ·i mod p is affine in the block index i (λ = ±1, ±2), and square digits are
consecutive values along a row, with the rows of one lane joined (row i + 3 starts m above row i). So the
certified digit set is a union of "columns" (intervals, or parity-class intervals for λ = ±2), plus 6 square
lanes = 6 long intervals with periodic holes. Its size is computed by sorting endpoints, and |lane ∩ interval| is
O(number of hole rows) arithmetic (C6A `union2.py`).

I measured this on the true digits, without using any formula: along stride m (cube) and stride 1 (square) I split
the digit sequence into maximal runs of constant difference mod b and kept runs of ≥ 3 elements with step ±1, ±2
("runs union"). Then I kept only the clean positions, with the exact term sites of C6A Lemma 3.1 (the block-formula
family has the same terms: head at P₀ = L − 3, block terms at E − im) and windows 6 (square) / 9 (cube) or 8 / 12
("clean runs union"). **Calibration at k = 27:** the clean runs union with F6A's uniform rows (8/12) is
100,716,046, exactly the size of the formula set computed from C6A Lemmas 4.1/4.3 with the same rows, and the
formulas match the true digits at all 75,513,288 cube and 51,151,551 square used positions (0 mismatches). So the
clean runs union is the right proxy for "what a digit theorem certifies".

## Table

3b/4 margin = certified size − 3b/4. "objects" = cube columns (runs) + 6 square lanes (hole rows ≈ 2·window per half).

| k | root | exact D − 3b/4 | runs union − 3b/4 | clean runs union (9/6) − 3b/4 | clean (12/8) − 3b/4 | objects (cube runs) | verdict |
|---|---|---|---|---|---|---|---|
| 17 | C6M n₁₇ | +366 | −45,889 (−0.350b) | — | — | cube has no runs | **no interval certificate** (cube digits quadratic in position); block family: best −10,275 (−0.078b) |
| 18 | PR 6 row | +1,091 | −4,364 (−0.0167b) | −7,863 (−0.030b) | −12,568 | 562 | **fails**; own search: best clean −7,772 (−0.030b) |
| 19 | C6M n₁₉ | +1,431 | −183,515 (−0.350b) | — | — | none | **no interval certificate**; block family: best −11,331 (−0.022b) |
| 21 | PR 6 row | +49,684 | −13,262 (−0.0063b) | −46,999 (−0.022b) | −87,771 | 280 | fails |
| 21 | **new root (own search)** | +53,162 | +37,255 (+0.018b) | **+26,786 (+0.0128b)** | **+9,602** | 977 | **passes**, also with uniform 6/9 (+11,135) |
| 22 | PR 6 row | +140,182 | +78,712 (+0.019b) | +40,557 (+0.0097b) | −43,101 | 917 | **passes with windows 9/6** |
| 23 | PR 6 row | +365,520 | +281,522 (+0.034b) | +220,421 (+0.026b) | +122,252 | 906 | **passes** |
| 25 | PR 6 row | +1,965,500 | +1,774,159 (+0.053b) | +1,664,127 (+0.050b) | +1,482,321 | 1,071 | **passes** |
| 26 | PR 6 row | +2,446,058 | +1,308,963 (+0.020b) | +208,027 (+0.0031b) | −1,247,378 | 1,355 | **passes with windows 9/6** (thin) |
| 27 | C6A n₂₇ | +1,052,864 | +779,597 (+0.0058b) | +631,839 (+0.0047b) | +373,356 | 3,788 pieces → 5,094 merged | **passes**, formula-verified (below) |

**k = 27 in detail (formula side, `k27_formula.out`, true digits `out_c6a27.txt`).** F6A's own conditions Side, Big
and HeadOK all hold at k = 27, so F6A's digit lemmas apply. F6X's disjoint families are short there (Gset 0.7053b,
route A 0.7293b, route B 0.7323b), but the exact union of the same digit set is not:

- C6A windows 9/6 per third: G = 101,276,666 = 0.754570b, margin +613,370 (0.0046b). 3,788 cube pieces (2,548 + 2,546
  merged parity intervals), 6 square lanes with periodic holes (60,702 hole runs if written out as intervals).
- F6A uniform rows (rowsC/rowsS, windows 12/8): G = 100,716,046 = 0.750393b, margin **+52,750 (0.0004b)**. Per-third
  windows 12/8 give 101,012,978 (+349,682).
- Both formula sets checked against the true digits of n₂₇², n₂₇³ (exact D = 101,716,160): 0 mismatches.
- Checking cost: sort ≈ 3,800 pieces; |S| in closed form; |S ∩ C| = Σ over ≈ 5,000 merged intervals × 1–2 lanes ×
  ≈ 12 hole rows of O(1) counts: about 10⁵ steps. Kernel feasible.

**Block-formula witnesses (k = 18–26).** The formula is
n = f·p²·b^(L−3) + (b^E − 1)/p + A·b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M)·b^(E−im) + C, E = sm. It is the
block-reset root of C6A with a wider parameter set: signed V, slopes (u, g − 2u, u − g) ∈ {±1, ±2}, s ≥ 3m.
I re-implemented the parameter-to-row recipe of the contributor's notes (`recipe.py`); it reproduces all six rows
exactly from (m, t, g, u, V, s, v, a, c) (`rows_params.txt`). Structure on the true digits (`out2_blk*.txt`):
85–93 % of cube positions lie in stride-m runs of step ±1/±2 (a few hundred to 1,355 runs: ≈ 3m columns);
90–96 % of square positions lie in stride-1 runs of step ±1 and in stride-3m runs of step ±m (the lanes). So the
C6A digit structure is there. What decides is the loss at unclean positions: with m = 86–310 the windows take
10–20 % of the rows. With windows 9/6 the clean union passes at 22, 23, 25, 26 and fails at 18, 21.
The square-run count (283,322 runs at k = 26) is not the certificate size: in lane form it is 6 lanes.

**k = 18, 21: own search** (`search.py`, objective: clean runs union, windows 9/6; 18 also on the plain runs
union). k = 18: all 14 admissible configurations (m ≤ 140, s ≥ 3m), 5 phases v, a 10×10 (a, c) grid, then local
refinement: best runs union 192,672 = 0.7350b (−3,936). With s ≥ m (28 configurations) and the clean objective,
then 24×24 grids around the four best: best clean union 188,836 = 0.7204b (−7,772). **Not reached.**
k = 21: 124 configurations (m = 30–400, s ≥ 3m), 8×8 grid, refinement of the best: a **new root** with
(m, t, g, u, V, s, v, a, c) = (337, 2, 0, −1, 72, 1237, 349683, 721924, 515069), certificate row
(k, m, s, f, A, B, Δ, M, C) = (21, 337, 1237, 18, 1082547365610, 355253884036, 462207886098, 4398042316801,
423545392663) in the contributed format. Checked on exact digits (`out_new21.txt`): n ∈ I_b (lengths 838,861 +
1,258,291 = b), D = 1,626,026 = 0.7754b; clean union 1,599,650 (+26,786) with 9/6, 1,582,466 (+9,602) with 12/8;
977 cube runs, square lanes confirmed (97 % of square positions in stride-3m runs of step ±m). Spec:
`c6mid/specs/new21.spec`. Found and checked by one program only (ours); not independently re-checked.
k = 22 (to widen the thin margin): 20 configurations with m ≥ 150; best +22,837, below the given row. Kept the row.

**k = 17, 19.** The C6M roots: the square is two long runs (0.40b); the cube digits are quadratic in the position
(constant second difference in runs of ≤ 10 at stride 1; no stride structure; all-step runs union 0.575b).
No interval certificate exists for them. In the block family there are almost no admissible configurations
(k = 17: only m = 136 with s ≈ 1.3m; k = 19: m = 172, 248, 268); best clean unions −10,275 (0.672b) at 17 and
−11,331 (0.728b) at 19 after 24×24 grids and refinement. Not reached.
A different certificate of comparable cost does exist for C6M: its digit formulas (C6M Lemma 2.2, algebraic,
proved for every k) give 2 square intervals and 3 quadratic strings, and |S₀ ∪ C₀| ≥ 3b/4 is already true
(0.75266b at 17, 0.75269b at 19, C6M NOTES). The kernel would evaluate ≈ 3E quadratics mod p (78,600 at k = 17,
314,600 at k = 19, 17–19-bit numbers), sort them and count, and test the 2 square intervals: about 2·10⁶ steps at
k = 17 and 7·10⁶ at k = 19 (estimates, not measured). This needs only C6M Lemma 2.2 in Lean.

## Verdict

1. A kernel-checkable route is plausible for 8 of the 9 exponents: k = 21 (new root), 22, 23, 25, 26, 27 by an
   interval certificate (≈ 10³ cube columns + 6 square lanes with periodic holes, about 10⁵ checking steps), and
   k = 17, 19 by enumerating ≈ 10⁵ C6M formula digits (2–7·10⁶ steps, over the 10⁶ target but of the same kind).
2. **k = 18 blocks it**: the given root is certified only at −0.030b, and my search in the block family stays at
   −0.030b; it needs a new root (or a digit theorem for the window rows). Weak points: k = 22 and 26 pass only with
   windows 9/6 (margins 0.0097b, 0.0031b), not with F6A's 12/8; k = 17, 19 have no interval certificate.
3. Theorems a Lean design needs: (T1) **block digit lemma** for the generalized block-reset family: for
   n = f p² b^{P₀} + R_E + Σ c_i b^{E−im} with c_i = h_i + p t_i given by the recipe, at every position y < eE with no
   term site in [y − w + 1, y] (w = 9 cube, 6 square, under 10(s + 1 + 2f) < 4b and the X₁-range conditions),
   digit_y(n^e) = Y + [Y ≥ θ_a(r)] with Y ≡ x_a(r) + λ_a i (mod p), λ ∈ {u, g − 2u, u − g}, and square digit
   X₁ + [carry] with X₁ ≡ y_ℓ + σ(tm + r); this is C6A Lemmas 3.2/4.1/4.3 with general slopes and signed V
   (F6A has the slope (−2, 1, 1) case with windows 12/8, which is too wide for 22 and 26).
   (T2) **union counter**: a verified function on (column list, lane list) returning the exact size of the union,
   proved equal to the card of the digit set; evaluated per k by `decide +kernel`. (T3) for k = 17, 19: C6M
   Lemma 2.2 in Lean plus a verified sort-and-count over the formula values.

## Not checked

- No digit theorem was proved or formalised for the block-formula family: the clean runs union is a measured proxy,
  calibrated against the formula only at k = 27. Window widths 6/9 are assumed valid for that family by analogy with
  C6A's tail bound (its condition 10(s + 1 + 2f) < 4b holds at all six rows); not derived.
- The kernel costs are estimates; nothing was run in Lean.
- The searches are small (grids, local refinement), not exhaustive; k = 17 and 19 have almost no admissible
  configurations with s ≥ m.

## Files

`ASSESS/c6mid/`: `c6mid.c` (digits, D, runs, unions, formula check, score modes), `mkspec.py` (root specs, C6A
formula tables), `k27_formula.py/.out`, `recipe.py`, `rows_params.txt`, `search.py`, `mkone.py`, `local_batch.sh`, `out_*.txt` / `out2_*.txt`
(per root; `out_new21.txt` for the new k = 21 root), `wscore.out` (uniform windows), `pscore.out` (exact term sites), `search*.log`. eventeo
`~/research/c6mid/`: the same, plus `specs/`, `tmp_*` candidate specs (small; can be deleted).
