# NOTES-H (round 8, builder H), newest leg first

## Track N

### Leg N5 (NB checker, soundness, 7 rows, `LedgerNB`): IN PROGRESS (started 20:24 UTC)

#### RUNNING (written 22:21 UTC)

**Stream:** PID **101541** (bash `gen-h8/streamNB.sh`), started **2026-12-23 22:19:50 UTC** (`date -u` in the
launching call), on eventeo, outside the lock, ONE stream, every `lean` in `systemd-run --user --scope -p
MemoryMax=2G`, `nice -n 19`, `timeout 900`. Order: `~/research/f12s-r6/gen-h8/full6/order_all.txt` (1066 files:
264 data files, then `R8NShared`, `R8NTabOK_{3,4,7,8,9}`, 7 × 12 row-check pieces `R8NRowC_k_{a,b,c,d,e0..e6,f}`,
7 × 77 walk pieces `R8NRowW_k_j`, 173 certificate pieces `R8NCert_b`; copy in `gen/nbH/full6/`). Log:
`~/research/f12s-r6/gen-h8/main_stream.log` (one line per file: `name exit= end= wall= peakMB=`; a failed file is
logged and the stream goes on; last line `STREAM DONE <utc>`); per-file Lean output in `~/research/f12s-r6/logs/<name>.log`.
**Expected end ≈ 04:30–05:00 UTC 2026-12-24** (data ≈ 25 min, row pieces ≈ 15 min, walks 539 × ≈ 12 s ≈ 1.8 h,
certificates 173 × ≈ 80 s ≈ 3.9 h; estimates from the test pieces). It ends by itself; nothing else of mine runs.

**Collection steps (after `STREAM DONE`):**
1. `grep -v "exit=0" ~/research/f12s-r6/gen-h8/main_stream.log` must show only the START and DONE lines. A failed
   piece: read `logs/<name>.log`; if killed for memory (exit -9) or by `timeout` (124), split it (the generators:
   `gen/emitNB.py` constants `CERT_TARGET` (stream fields per certificate piece, 80000) and `WALK_TARGET` (run
   members per walk piece, 25000), regenerate with `python3 emitNB.py DIR --all` + `python3 glueNB.py DIR/plan.json
   DIR` + copy `R8NDataS`, `R8NDataT_*` from `gen-h8/lean/`), rerun only the affected files the same way (one niced
   stream, scope 2G). A piece that fails with a kernel `false` is a real finding: report it, do not resize.
2. Through the lock, in this order: `~/research/f12s-r6/compile.sh R8NLedger` (Mathlib; imports `R8NCheckSoundB` and
   all 200+ kernel files; proves `ledgerNB_holds : LedgerNB rowsNB`, `rowsNB = [decN ppN rowN_0, …, decN ppN rowN_6]`;
   never compiled yet: its proof steps `simp only [checkNB, rowC_k_*]`, the `rw [linesAuxN_split …]` chain, the
   `rw [n4Aux_append …]` chain and `clsN_cert`'s 173-way `by_cases` may need small fixes; the generator is
   `gen/glueNB.py`), then `compile.sh R8NFinal` (imports `R8NLedger`, builder G's `R8NLines`, `R8NMasterFinal`;
   `c12_66_NB := c12_66_of_ledger'' ledgerNB_holds (fun … => master_SL …)`), then `compile.sh R8NFinalAx`.
3. Expected axioms line for both `ledgerNB_holds` and `c12_66_NB`: `[propext, Classical.choice, Quot.sound]`.
4. Then this leg is DONE: write the table (files, exit, wall, peak) here; C12.66 is not a package field (no README).

#### Test pieces (stream outside the lock, systemd scope MemoryMax=2G, nice 19; 22:06–22:20 UTC)

Peaks (RSS, `ru_maxrss`) and walls per piece type, row 0 (g, d) = (3, 3):
- class data `R8NClsD_b`: 4.7–7.5 s, ≈ 0.58 GB; `R8NRowD_0`: 3.7 s, 0.5 GB.
- whole `checkNB`: killed by me at 60 s, 2.44 GB → split into `a` dirs (3.9 s, 0.70 GB), `b` side (0.4 s),
  `c` certificates (0.5 s), `d` chords (9.1 s, 1.04 GB), `e` lines (killed at 50 s, 2.44 GB → split into `e0` far
  conditions (0.5 s) and `e1…e4`, 630 directions each: `e1` 19.2 s, 1.41 GB), `f` budget (9.4 s, 1.11 GB).
- class walk: 330k members killed (-9) at 53 s; 150k members killed by me at 92 s, 2.44 GB (each `getC` shifts the
  161k-bit packed slopes and the kernel keeps the intermediates, ≈ 15 KB per member) → blocks capped at 30k run
  members, 66 walk pieces per row.
- certificate: 20 prime powers (≈ 180k stream fields) 188 s, 1.30 GB (lock, 21:58); pieces of ≤ 80k fields → ≈ 85 s.

#### (d) Hypotheses discharged; data, kernel pieces, glue (22:10 UTC)

- `R8NCheckSoundB` (`outNB_holds` … `axisYNB_holds` from builder B's `R8NYw`, types identical to my copies):
  **`row_ok_of_checkN'` has NO open hypothesis**; compiled 21:15 UTC, exit 0, 5.7 s, 6.6 GB; `R8NCheckSoundAx`:
  axioms of `row_ok_of_checkN`, `row_ok_of_checkN'`, `ppFactsN_of_ok` = `[propext, Classical.choice, Quot.sound]`.
- `R8NCheck` gained `splitN`/`parseClN` (data parser only; no soundness depends on it) and `N0`, `qA` (y-axis
  certificates for B's `axisY_NB`); recompiled, all soundness files recompiled after it.
- Generators: `gen/emitNB.py` (`--shared`: `R8NDataS`, `R8NDataT_g`; `--all`: class data `R8NClsD_b` (163 blocks of
  ≈ 80k stream fields), `R8NClsW_j` (4 walk groups), `R8NClsAll`, rows `R8NRowD_k`, kernel files `R8NShared`,
  `R8NTabOK_g`, `R8NRowC_k`, `R8NRowW_k_j`, `R8NCert_b`, and `order_data.txt` / `order_kernel.txt`; `--pycheck`:
  Python mirror of `certQN` on all 1073 prime powers: 0 failures), `gen/glueNB.py` (writes `src/R8NLedger.lean`,
  `src/R8NFinal.lean`, `src/R8NFinalAx.lean`), `gen/streamNB.sh` (the stream driver). Generated Lean data (57 MB)
  lives on eventeo in `~/research/f12s-r6/gen-h8/full/` and `src/` (reproducible from the generators); orders and
  `plan.json` copied to `gen/nbH/full/`.
- Rows with B's constants (`emitNB.row`, exact): μ (ppm) 4763, 4520, 2805, 4875, 4847, 5721, **1544** (9,27); max
  cap 597, 836, 2172, 744, 717, 417, 5741.
- Measured: certificate ≈ 1 ms per stream field (20 prime powers, ≈ 180k fields: 188 s, 1.3 GB, through the lock,
  21:58–22:01 UTC); class data files elaborate in ≈ 6 s, 0.58 GB each.

#### (c) MILESTONE 1 (21:04 UTC, `date -u` on eventeo): the checker and the soundness of EVERY piece compile

No change to any frozen definition or statement (`R8Defs` untouched; `RowNB`, its five fields and `LedgerNB` used
as they are). Main theorem (namespace `F12S.R8.NC`, file `R8NCheckSoundRow`):

    theorem row_ok_of_checkN (sq sq64 : List ℕ) (Yc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (tab : List (List ℕ))
        (cls : List (List ℕ)) (hS : SharedN sq sq64 Yc pp tab cls) (tx ty : TabN) (t6 : Tab69) (r : RowNc)
        (hx : tabNOK (xP r.wn r.wd r.hn r.hd) sq tx = true) (hy : tabNOK (yP Yc) sq ty = true)
        (ht6 : tabOK sq t6 = true) (hlen : r.H.length = pp.length)
        (hc : checkNB sq sq64 pp Yc tx ty t6 r = true) (h4 : classesOKN cls r = true)
        (hout : OutNB) (hup : TabUp64) (hbm : TabBm64) (hbms : TabBms64) (hAx : AxisLeG) (hAy : AxisYNB) :
        (decN pp r).side ∧ (decN pp r).chords ∧ (decN pp r).classes ∧ (decN pp r).budget ∧ (decN pp r).lines

`SharedN` = `sqOK sq`, `sq64OK sq64`, `ycOK Yc`, `PPFactsN pp` (from `ppOKN pp = true` by `ppFactsN_of_ok`),
`pidxCheckN tab`, `(primAllN 64).length ≤ 4095`, `ClsCertN tab pp cls` (all kernel facts, to be run with the data).
**Remaining explicit hypotheses: builder B's N5b statements only** (`OutNB` = `out_NB`, `TabUp64/TabBm64/TabBms64` =
`tab_up64/tab_bm64/tab_bms64`, `AxisLeG` = `axis_le_G`, `AxisYNB` = `axisY_NB`, types copied from `NOTES-B.md`
"Track N, N5b", as `Prop` definitions in `R8NCheckSoundBudget`); discharged by builder B (leg N5b). N1 (`Ycoef_bounds`,
`Ycoef_nonneg`, `Ycoef_hasSum`, `xw_evenW`, `yw_evenW`) and round 6's `axis_tail_le`, `tab_mass`, `tab_mom` are
imported, not hypotheses. The budget's x side uses a round-6 table `t6 : Tab69` of the row's `(w, h)` (B's interface);
chords and lines use my `TabN` tables (strides to 64).

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `R8NCheck` (Mathlib-free: imports `R6Check69`, `R6Check69P`, `R8NYwDefs`) | 345 | `ee595291a29c9bee` | 0 | 1.0 s | 0.5 GB |
| `R8NCheckSoundSide` (`decN`, `side`, certificates of `Z₀`) | 130 | `f8bcdaf1de0a7859` | 0 | 9.6 s | 6.6 GB |
| `R8NCheckSoundTab` (`TabNF`, `xP_sound`, `yP_sound`, `Y_le_Yc`) | 202 | `698e2322d35ca103` | 0 | 15.6 s | 6.6 GB |
| `R8NCheckSoundDirs` (`primAllN 64`, `find_decN`) | 197 | `a38bbe255af6a1a8` | 0 | 7.3 s | 6.6 GB |
| `R8NCheckSoundChords` | 217 | `8ee29ac9a075f02a` | 0 | 17.0 s | 6.6 GB |
| `R8NCheckSoundLines` | 211 | `d482d624b006b081` | 0 | 39.3 s | 6.6 GB |
| `R8NCheckSoundClasses` (port of round 6 N4a/N4b/N4, box 64, q ≤ 8192) | 558 | `cdd8ef0f250bb4f7` | 0 | 10.4 s | 6.6 GB |
| `R8NCheckSoundBudget` (loss, tail, axis, joint, base; `PPFactsN`) | 614 | `053cdc45563dfe1a` | 0 | 15.1 s | 6.7 GB |
| `R8NCheckSoundRow` | 55 | `699e68bf8f374067` | 0 | 5.5 s | 6.6 GB |
| `R8NCheckSoundAx` | 6 | `a926f4b65180a1fe` | 0 | 5.3 s | 6.6 GB |

Axioms of `row_ok_of_checkN`, `ppFactsN_of_ok`: `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit`,
`native_decide` in any `R8NCheck*` file. (All recompiled 20:58–21:04 after the budget part of the checker changed.)

Kernel estimates per row (not yet measured): tables (5 address tables × 8192 `coefU` ≈ 3 s each, shared); per row
`checkNB` (chords 2519 directions, lines 2519 × `dot3 64`, axis 4096) ≈ 10–20 s; the class walk ≈ 1.31 M members ×
160 µs ≈ 210 s per row → 3 pieces of ≤ 90 s; the shared class certificate 5.32 M members (all prime powers, once)
≈ 300 s → ≈ 6 pieces. All Mathlib-free.

Left: the emitter (`gen/genNB.py` → Lean data: `sq`, `sq64`, `ppN`, `tab`, tables, `clsN` + certificates, rows),
the kernel runs, `LedgerNB rowsNB` (`complete` by `decide`, `ok` from `row_ok_of_checkN`, still with B's hypotheses
until N5b is DONE).

#### (b) Generator and the seven rows' data: DONE (20:33 UTC, eventeo `~/research/f12s-r6/gen-h8/`, 45 s total)

`gen/genNB.py` (sha256 `b8a7edface3beaab`), exact arithmetic mirroring the planned checker; summary copied to
`gen/nbH/out/summaryNB.txt`. Columns in ppm (NB's §5 table in brackets):

| (g,d) | loss | base | axis | tail | joint | μ [NB] | max cap [NB max r] | max L, N with cap > 0 | dirs with cap 0 |
|---|---:|---:|---:|---:|---:|---:|---:|---|---:|
| (3,3) | 64 | 4002 | 42 | 1208 | 8897 | 4787 [4778] | 591 [222] | 4, 8 | 2506/2519 |
| (4,4) | 94 | 3408 | 53 | 1101 | 9787 | 4558 [4549] | 822 [260] | 5, 8 | 2507 |
| (4,8) | 94 | 2410 | 147 | 1356 | 12101 | 2893 [2886] | 2042 [340] | 6, 8 | 2503 |
| (7,7) | 195 | 2393 | 108 | 831 | 10474 | 4999 [4992] | 707 [210] | 5, 4 | 2510 |
| (8,8) | 237 | 2320 | 136 | 824 | 10478 | 5006 [5001] | 672 [198] | 5, 4 | 2511 |
| (9,9) | 284 | 2121 | 168 | 749 | 9750 | 5927 [5924] | 389 [142] | 4, 2 | 2514 |
| (9,27) | 284 | 1225 | 972 | 1046 | 13470 | 2003 [2009] | 3408 [276] | 7, 8 | 2505 |

main term `w·a²/g = 18999.995` ppm; `side` and both far conditions of `lines` hold in every row; every slope `C`
fits 53 bits (packed 64 per direction). The tail is with block length 64 (forced by `out_le_G` at `I = 64`); NB
took the best of 32…256, hence (9,27) is 6 ppm below NB. Caps are the crude ones of `lines` (remark 2): up to
3408, but only directions with `L ≤ 7`, `N ≤ 8` keep a cap > 0 (as in NB).
Class data (box 64, 1073 prime powers ≤ 8192 with 5 ∤ q, 2519 directions `N > 0`): 5,322,946 signed memberships
in all classes (the shared certificate lists all of them, as round 6's `certQ`), 2,621,536 in classes of size ≥ 2,
1,311,593 after the mirror halving (the per-row walk). At round 6's measured 160 µs per walked member: ≈ 210 s
per row for N4 alone (3 pieces of ≤ 90 s per row).

#### FOR BUILDER B (leg N5b): the range and form of my data (20:40 UTC; director's split of 20:3x)

- **Index range:** every table has `i, j = 1 … 4096` (chords use indices `≤ 64`, lines `k·L, k·N ≤ 64·64 = 4096`,
  masses, moments, block maxima and the axis sum run through 4096, envelope beyond). Box `I = 64`; block maxima in
  blocks of 64: block `b` = `[65 + 64b, 128 + 64b]`, `b = 0 … 62` from the table, `b ≥ 63` by the envelope.
- **No lower sine bound is needed for `y`.** My `y` table is the envelope `ys_i = ⌈Yc/i²⌉` (grid `D = 2^64`),
  with ONE rational check `Yc·2·piLoN²·7999999² ≥ D·piDen²·16000000²` (i.e. `Yc/D ≥ 1/(2π²aNB²) = Y`). Its
  soundness is `Ycoef aNB i ≤ Y/i² ≤ ys_i/D` from YOUR `Ycoef_bounds` (frozen), which I import. The true `Y_i` is
  `(1 ± 1.3·10⁻⁷)/(π²a i²)`, so the envelope loses nothing measurable. A `yUbQ` with a lower sine is not needed by
  me (do it only if you want it for something else).
- **What I would like from you, stated for an arbitrary weight `c : ℤ → ℝ`** with `EvenW c`, a table
  `v : ℕ → ℝ` with `c j ≤ v j` for `1 ≤ j ≤ 4096`, and an envelope `c n ≤ K/n²` for `n ≠ 0` (`0 ≤ K`)
  (round 6's `tl_mass`, `tl_mom`, `tl_up`, `tl_blockMax`, `tl_tele_blk2/32` in `r6-work/src/R6Check69SoundT.lean`,
  re-done for box 64):
  (B1) `Σ'_{n≠0} c n ≤ 2·Σ_{j≤4096} v j + 2K/4096`;
  (B2) `Σ'_{n≠0} √|n|·c n ≤ 2·Σ_{j≤4096} √j·v j + 4K/64`  (I pass `√j·v j ≤ sq_j·xs_j/D²`);
  (B3) `Σ'_{j:ℕ} c (64 + 1 + j) ≤ Σ_{65≤j≤4096} v j + K/4096`;
  (B4) `blockMaxSum c 64 ≤ Σ_{b<63} β b + K/(64·4033)` for any `β` with `c j ≤ β b` on block `b`;
  (B5) `blockMaxSum (fun j => √|j|·c j) 64 ≤ Σ_{b<63} β' b + K/2032` likewise (`1/(32√4033) ≤ 1/2032`);
  (B6) axis: `∀ Z₀ > 0, s ≥ 0`: `Σ'_{n≠0} c n·[√(|n|/Z₀) − s]₊ ≤ 2·Σ_{j≤4096} v j·[√(j/Z₀) − s]₊ + 4K/(64√Z₀)`;
  (B7) `axis_le_G` (type above in this file, round 6's `axis_le'` for `EvenW` weights).
  With (B1)–(B7), `out_le_G` and `Ycoef_hasSum` I assemble `budget` myself; if you prefer to state the two analytic
  conjuncts directly, the rational data are: `tailUb/D ≥ (2A(2·BMx·Ky + 2·BMsx·Vy) + V·upx·Vy) +
  (2A(2·BMy·Hx + 2·BMsy·Ux) + V·upy·Ux)` with `A = A1/D ≥ Z₀^(−1/4)`, `V = V3/D ≥ (64³/(4Z₀²))^(1/6)`,
  `Ux = 2·sx/D + 2Kx/4096`, `Hx = 2·sxq/D² + 4Kx/64`, `BMx = sbm/D + Kx/(64·4033)`, `BMsx = sbms/D² + Kx/2032`,
  `upx = 2·sx65/D + 2Kx/4096` (and the same with `y`, `Ky`); `Kx = piDen²·hd/(piLoN²·hn)` (`|coef| ≤ 1/(π²h j²)`),
  `Ky = Yc/D`; `axisUb/D ≥ (2aNB/3)·axU(x) + w·axU(y)`, `axU = 2·Σ_j xs_j·(sq_j·iZ − sN·D)₊/D³ + 4K·iZ/(64·D)`,
  `iZ/D ≥ 1/√Z₀`, `sN/D = S − b₀`.

#### (a) Statements of the pieces, their hypotheses, and the degenerate tests (written 20:30 UTC, `date -u`)

**No defect found in `R8Defs` (no primed form needed for N5).** Each field of `RowNB` was tested at degenerate
and vacuous instances (below); none is undecidable-by-ledger or false at NB's data. Two remarks for N6 (not N5):

1. `side` bounds `S` below by `√Z₀/T₀` with the FLOOR `Z₀ = ⌊M/d⌋`; for `d = 3, 7, 9, 27` (`d ∤ 16·10⁶`) this is
   smaller than NB's `√(M/d)/T₀`. N6 needs `√(m/d)/T ≤ S` for the actual `Z = m/d`, `T = ⌊(⌈m/10⌉ − 5)/2⌋`.
   Checked numerically (exact integers, `gen/nbH/zcheck.py`, ivory, 2 s): `⌊m/d⌋·T₀² ≤ Z₀·T²` for every
   `m ∈ [M, M + 2·10⁶)` and all seven `d`, and beyond that `√(m/d)/(m/20 − 3)` decreases; so `side` as frozen
   suffices, but N6 has to prove this integer monotonicity (the continuous bound `T ≥ m/20 − 3` alone FAILS by a
   relative `(2ε − 1)/Z₀` for `ε = frac(M/d) > 1/2`, i.e. `d = 9, 27`).
2. `lines` uses the crude bound `(2/√(cap+1))·(Σ_{k≤64} √k x y + tail)` (no `gcd(k, r)`, no subtraction of the
   chord part `√k c_P` that `cap.py` uses). It is always satisfiable (take `cap` large), so it cannot fail; but its
   caps are LARGER than NB's printed ones (`l ≤ 7`, `n ≤ 8`, `r ≤ 340`). Measured per row in (b) below. Whoever
   uses C12.66's caps downstream (`c12_67`, `c12_68`) must use the ledger's caps, not NB's.

Degenerate and vacuous instances (field by field):
- missing direction in `dirs`: `Bd = Cd = Ulo = 0`, `cap = 0`; `chords` then needs `0 < Ulo` (false): the row FAILS
  (builder F's finding 3, confirmed). `lines` with cap 0 needs `2·(series) < μ`: a real claim, not vacuous.
- missing prime power in `H`: `Hq = 0`; `classes` needs every class sum `≤ 0`, i.e. all its `Cd = 0`; `budget`
  counts `(0 − θ)₊ = 0`. Consistent; the checker lists every prime power anyway (`H` aligned with `ppN`).
- every cap 0: legitimate (all box directions excluded), decided by `lines`.
- empty `dirs`: `chords` fails at every `D ∈ boxDirs 64` (nonempty). `rows = []`: `LedgerNB.complete` fails.
- `d ∤ 16·10⁶`: `Z₀` is a floor; see remark 1. `d = 0` would give `Z₀ = 0` and `side`'s `2·64² < Z₀` fails.
- `θ`: `budget` uses `θ·log₂ Z₀` with `θ ≥ max Cd ≥ 0` by `chords`; `Hq − θ` truncated. Fine.
- `μ ≤ 0`: excluded by `side` (`0 < μ`).
- `budget`'s `(2a/3 − a²/g)`: positive for `g ≥ 2` at `aNB`; the checker checks `3a² ≤ 2ag` before subtracting.
- `xw 0 = |coef w h 0| = |w| = w` (w > 0 by `side`), `yw 0 = Ycoef aNB 0 = 2aNB/3` exactly (definition).

#### Planned statements (namespace `F12S.R8.NC`; encoded row `RowNc`, decoder `decN : RowNc → RowNB`)

Shared data checked once: `sq` (4096 square-root certificates), `ppN` (prime powers `≤ 8192`, `5 ∤ q`), the
x-tables `TabN` (one per distinct `(w, h)`: g = 3, 4, 7, 8, 9), the y-table (envelope `Yc/(D i²)`), the class
certificate `clsN` (box 64, port of round 6's `R6Check69N4`).

| piece | file | statement (shape) | explicit hypotheses | discharged by |
|---|---|---|---|---|
| side | `R8NCheckSoundSide` | `sideOKN r = true → (decN r).side` | none | — |
| chords | `R8NCheckSoundChords` | `tabNOK… → chordsOKN … r = true → (decN r).chords` | `hYb` = N1 `Ycoef_bounds` (frozen type) | N1 (builder B, `R8NTent`) |
| classes | `R8NCheckSoundClasses` | `ClsCertN ppN clsN → classesOKN clsN r = true → (decN r).classes` | none | — |
| budget | `R8NCheckSoundBudget` | `… budgetOKN … r = true → (decN r).budget` | `hYb`, `hYs` = N1 `Ycoef_hasSum`, `hxe` = N1 `xw_evenW`, `hye` = N1 `yw_evenW`; `out_le_G` (N2, DONE: imported); `hax` = `axis_le_G` (below) | N1; `axis_le_G`: NOT ASSIGNED in the leg table (round 6's `axis_le'` for `EvenW` weights): I prove it myself if time allows, else it stays a hypothesis |
| lines | `R8NCheckSoundLines` | `… linesOKN … r = true → (decN r).lines` | `hYb` | N1 |

`axis_le_G` (my type, modelled on round 6's `axis_le'`):

    ∀ {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ), EvenW x → EvenW y → Z₀ ≤ Z → 0 < Z₀ → IsCoprime R (Z : ℤ) → ∀ s : ℝ,
      axisExG x y s Z R ≤ y 0 * ∑' j : ℤ, (if j = 0 then 0 else x j * max 0 (√(|j|/Z₀) − s)) +
                          x 0 * ∑' i : ℤ, (if i = 0 then 0 else y i * max 0 (√(|i|/Z₀) − s))
