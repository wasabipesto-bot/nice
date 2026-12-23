# Notes of builder D, round 6 (newest first)

**FOR BUILDER F (2026-12-23 20:06 UTC):** the link file is split (audit D3): `F12S/r7-work/src/R7Link.lean`
(imports `F12S.Remaining11`, `R7Defs`; `link63`, `link63'`, `link67`, `link68`; exit 0) and
`F12S/r8-work/src/R8SLink.lean` (imports `F12S.Remaining11`, `R8SDefs`; `link55s`, `link55s'`; exit 0, standard axioms) belong in your
manifests of rounds 7 and 8. `R6Link.lean` is now round 6 only.

## Repair by builder N (2026-12-23 22:46 UTC, date -u): `R6M3` compiles; M3 of round 6 reached

- **Defect:** `R6M3.lean` (37 lines, `add0b9bf…`) failed at 22:18:32 UTC: line 23, `simp only [rows69,
  List.forall_mem_cons, …]` over the 199-element literal `rows69` hit "maximum recursion depth".
- **Repair (no statement changed):** `key : ∀ r ∈ rows69, (decode pp69 r).OK r.surv` is now the structural term
  `List.forall_mem_cons.2 ⟨row69_0_ok, List.forall_mem_cons.2 ⟨row69_1_ok, … ⟨row69_198_ok, fun _ h => nomatch h⟩ …⟩⟩`
  (no `simp`), with `set_option maxRecDepth 100000 in` on `rows69_ok` only (an elaboration limit, the nesting is
  199 deep). `completeOK_rows69` (`decide +kernel`) and `c12_69_M3` are unchanged and compiled as written.
  Generator `gen/emit69.py` updated to emit the same text; file of record `gen/lean4/R6M3.lean` (236 lines,
  sha256 `2dd4ffbebbb04e7417bb45f41d36e0d262766c794c55b3942b588fb25c981d65`, identical on eventeo `src/`).
  Manifest line updated.
- **Compiles (eventeo, `compile.sh`, in the lock):**
  `R6M3` exit 0, 12.2 s, 7,007 MB (22:34:39–22:34:52); `R6IntM3` (`aff1b172…`) exit 0, 5.8 s, 6,677 MB;
  `R6CheckM3S` (`ae43ad65…`) exit 0, 5.6 s, 6,675 MB; round 7 `R7M3` (`464b1dd2…`, builder G's, not edited)
  exit 0, 5.5 s, 6,642 MB. (A first `R6IntM3`/`R6CheckM3S` attempt was cut by my own 180 s timeout while queued
  on the lock — no orphan left — and the check failed for the missing `R6IntM3.olean`; both re-run, exit 0.)
- **Axioms:** `F12S.R6.c12_69_M3`, `F12S.conj12_of_remaining12_M3`, `rows69_ok`, `completeOK_rows69`:
  `[propext, Classical.choice, Quot.sound]` (all 24 lines of `R6CheckM3S` standard; `rows69_survData`: `[propext]`);
  `F12S.R7.c12_63i_M3`: `[propext, Classical.choice, Quot.sound]`.

## Batch restarted OUTSIDE the lock (2026-12-23 20:07 UTC, director's instruction)
Runner 45681 and follower 47829 stopped at 20:07:17 UTC (kill by PID). The in-flight `R6Rows69A_5_3` (waiting in the lock queue) was cancelled at 20:08 UTC, but its
lock wrapper had just started lean (PID 64801, orphaned, under the lock): it compiles once there and was removed
from stream 1 to avoid two writers of one olean; its result is checked from `logs/R6Rows69A_5_3.log`. New launcher PID 64086 (`gen-d/launch69.sh 62603`, started 20:07:37 UTC):
waits for the in-flight compile, compiles `R6Rows69D_6…9` (stream 0, `gen-d/batchS0.log`), then two parallel
streams OUTSIDE the lock at `nice -n 5` (`gen-d/stream69.sh`): S1 = the rest of batch A + the `n5` files (37 files,
`batchS1.log`), S2 = the `n4` files (50, `batchS2.log`); one `n4` stream only, for memory. When both end with STREAM
DONE it compiles the M3 files through the lock (`batch69c.sh`, `batchM3.log`). Scripts in `gen/`.

First files (20:09–20:11 UTC, outside the lock): S1 (PID 65008) `R6Rows69A_6_0` 74.1 s 1,518 MB, `A_6_1` 78.8 s
1,517 MB; S2 (PID 65009) `R6Rows69B4_0_0` 88.3 s 2,009 MB, `B4_0_1` 84.8 s 2,013 MB; S0 (`D_6…9`) 5 s, 515 MB each.
Oleans: A files 41.6 KB, B4 files 9.1 KB (same size classes as before); no stray files in `build/`; the orphan
`A_5_3` finished with no error (log 0 errors, olean 41,624 B). Peak sum: lock ≤ 7.9 + 1.5 + 2.0 (+ 1.5 auditor) = 12.9 GB.
Expected: S1 ≈ 20:50 UTC, S2 ≈ 21:20 UTC, then the M3 files through the lock ≈ 21:40 UTC.

## Audit phase 1.5 items (2026-12-23 20:12 UTC)
(a) genN4 command with block size 40000 in the manifest; (b) D5: axiom test accepts "no axioms" and subsets
(tested on four sample lines); (c) `gen/rows69all.py` (+ eventeo `gen-d/`), reproduces `R6Rows69All` byte for byte;
(d) `det_dvd'` noted as identical to the frozen statement. All in `pkg/MANIFEST-R6.txt` addendum 2.

## Audit repairs D1–D4 (2026-12-23 20:06 UTC)
D1: `R6Tables69` copied to `gen/lean/` (sha256 a6d95d24… = manifest); all 222 manifest modules on ivory, matching
(script check), all stored (locations in the manifest's addendum). D2: `pkg/build-all.sh` builds `R6Link`,
`F12S.Remaining12M3`, `R6CheckM3` (24 `#print axioms`, the audit's §8 list plus the link) and fails unless all 24
lines are standard; scratch twin `R6CheckM3S` queued after `R6IntM3` in the follower. D3: link split (above).
D4: README draft = one paragraph, current state, axioms "to be printed by `R6CheckM3` … after M3".

## GOALS FOR B AND C (written 2026-12-23 18:25 UTC, date -u; the assembly will `exact` these)

All in namespace `F12S.R6.C69`; `Row69`, `Tab69`, `check69`, `n4OK`, `tailU`, `qle`, `D`, … are in
`R6Check69.lean`; `decode`, `Dq`, `N12`, `qv` in `R6Check69SoundA.lean`; `TabFacts` in `R6Check69SoundC.lean`
(being extended by me now, see below). Statements are text: names and types are fixed, proofs are yours.

**Shared prime-power facts (builder B defines this structure, in `R6Check69SoundP.lean`, exactly so):**
```
structure PPFacts (pp : List (ℕ × ℕ × ℕ)) : Prop where
  nodup : (pp.map (·.1)).Nodup
  mem : ∀ q : ℕ, q ∈ pp.map (·.1) ↔ (q ∈ Finset.Icc 2 Qmax ∧ IsPrimePow q ∧ ¬ 5 ∣ q)
  minFac : ∀ e ∈ pp, e.2.1 = Nat.minFac e.1
  log : ∀ e ∈ pp, Real.logb 2 (e.2.1 : ℝ) ≤ (e.2.2 : ℝ) / 256
theorem pp69_facts : PPFacts pp69          -- B, from a Mathlib-free `ppOK pp69 = true` by decide +kernel
```

**Builder C (N4), in `R6Check69SoundN4*.lean`:** a Prop (or Bool check) of your choice for the shared
certificate, proved once, and the soundness theorem:
```
def ClsCert (pp : List (ℕ × ℕ × ℕ)) (cls : List (List ℕ)) : Prop        -- yours
theorem cls69_cert : ClsCert pp69 cls69                                     -- yours (decide +kernel on your packed data)
theorem classes_sound (pp : List (ℕ × ℕ × ℕ)) (cls : List (List ℕ)) (r : Row69)
    (hpp : PPFacts pp) (hcert : ClsCert pp cls)
    (hd : dirsEq r.dirs (primAll 32) = true)
    (hC : ∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ)
    (h4 : n4OK cls r = true) : (decode pp r).classes
```
`hC` comes from N3 (`chords_sound`, already proved). For `Row.Hq (decode pp r) q` use my lemma (file
`R6Check69SoundG.lean`, coming; assume it as a hypothesis until it compiles):
```
theorem Hq_decode (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hnd : (pp.map (·.1)).Nodup) (i : ℕ) (e : ℕ × ℕ × ℕ) (h : ℕ)
    (he : pp[i]? = some e) (hh : r.H[i]? = some h) : Row.Hq (decode pp r) e.1 = (h : ℚ) / Dq
```

**FOR BUILDER A (two pieces of N5 (a), in your new file `R6Check69SoundS.lean`; I assume them as hypotheses):**
```
-- Σ B over the box directions = 2·Σ over the encoded (primitive) directions
theorem sumBd_eq (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true) :
    ∑ D ∈ boxDirs I₀, ((Row.Bd (decode pp r) D : ℚ) : ℝ) = 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ)
-- the prime-power bill (`billAux` in R6Check69; `PPFacts` from builder B, `Hq_decode` from me: assume both)
theorem bill_le (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hpp : PPFacts pp) (hlen : r.H.length = pp.length) :
    ∑ q ∈ (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((Row.Hq (decode pp r) q : ℚ) : ℝ) - ((decode pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((billAux r.th r.H pp : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256)
```
Useful from my files: `find_dec`, `mem_boxDirs`, `mem_primAll`, `primAll_nodup`, `dirsEq_keys`, `mem_decDirs`
(`R6Check69SoundB`), `Dq_cast`, `cast_qD` (`R6Check69SoundA`), `cast_tsub_eq_max` (`R6Check69SoundE`).
(`sumB` here is `F12S.R6.C69.sumB : List Dir69 → ℕ`, not `Enc.sumB`.) `hlen` comes from `n4OK` + C's certificate.

**Batch:** restarted twice to fix the "other builders' logs" filter (my own compiles were blocking it, then the
helpers' `R6Check69N4*`/`SoundP/T` were wrongly excluded): current run PID 39212 started 2026-12-23 18:54:50 UTC,
`gen-d/batch69b.sh gen-d/orderA_rest2.txt gen-d/batchA.log` (log keeps all three runs). First run: PID 32431,
started 18:28:53 UTC, `gen-d/batch69.sh gen-d/orderA_all.txt
gen-d/batchA.log`: 3 table files (`sqOK`, `sq64OK`, 24 × `tabOK`), then 10 data files `R6Rows69D_k` (20 rows each)
and 40 files `R6Rows69A_k_m` (5 rows each, pieces `tm dirs n12 n3 n6 n7` = the pieces proved sound, one
theorem `row69_i_<piece>` each). N4 and N5 pieces are run later (batch B) after their soundness compiles.

**Builder B (N5 tail), in `R6Check69SoundT.lean`:**
```
theorem tail_sound (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (r : Row69) (tx ty : Tab69)
    (fx : TabFacts tx) (fy : TabFacts ty) (gx : TabFacts2 sq tx) (gy : TabFacts2 sq ty) (hsq : sqOK sq = true)
    (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
    (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
    ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ)
```
(`out_le` of your leg 8 as a hypothesis by rule 3 if it is not built.) CHANGED 18:31 UTC: `TabFacts` stays as it is;
the new facts are a second structure `TabFacts2 sq t` in my new file `R6Check69SoundG.lean` (with
`tabOK_sound2 : tabOK sq t = true → TabFacts2 sq t`), fields: `bmlen : t.bm.length = 127`, `bmslen`,
`bm : ∀ i (hi : i < (t.xs.drop 32).length), (t.xs.drop 32)[i] ≤ t.bm.getD (i / 32) 0`,
`bms : ∀ i (hi : i < ((List.zipWith (· * ·) t.xs sq).drop 32).length), ((List.zipWith (· * ·) t.xs sq).drop 32)[i] ≤ t.bms.getD (i / 32) 0`,
`sxq : t.sxq = (List.zipWith (· * ·) t.xs sq).sum`, `sx33 : t.sx33 = (t.xs.drop 32).sum`, `sbm : t.sbm = t.bm.sum`,
`sbms : t.sbms = t.bms.sum` (0-based: `xs[i]` is `x_{i+1}`). Also in G: `Hq_decode` (statement as above).

## STATUS 2026-12-23 19:21 UTC (date -u): everything of mine for M3 is written; only kernel batches outstanding

- `R6Row69OK.lean` (compiled 19:16, exit 0): `row69_ok_of r tx ty …` closes `(decode pp69 r).OK r.surv` from the eight
  per-row piece theorems and the two table theorems; all shared facts discharged (`pp69_facts`, `cls69_len`,
  `classes_sound69` (C), `tail_sound` (B, T2), `sq69_ok`, `sq64_ok`).
- `R6Complete69.lean` (compiled 19:13, exit 0): `completeOK` (Boolean, over the table's finite range) and
  `complete_of_ok pp rs : completeOK rs = true → Complete (rowsOf69 pp rs)`.
- Generated, queued (not yet compiled, they need the batch's files): `R6Rows69All` (`rows69`, the line
  `rows69_survData : rows69.map LC.survData = LC.survData69` by `decide +kernel`), `R6Rows69OK_0…9`
  (`row69_k_ok`), `R6M3.lean`: `rows69_ok`, `completeOK_rows69` (by `decide +kernel`) and
  **`c12_69_M3 : Field69 := c12_69_of_parts pp69 rows69 rows69_ok (complete_of_ok …) rows69_survData`**.
- Batches (eventeo, log `gen-d/batchA.log`): runner PID 45681 (`gen-d/batch69c.sh gen-d/orderAB.txt`, started
  19:11:42 UTC): the rest of batch A (39 files, pieces `tm dirs n12 n3 n6 n7`) then batch B (70 files: `n4` 4 rows
  per file, `n5` 10 rows per file, one theorem per row and piece). Follower PID 47829 (`gen-d/batchM3_wait.sh`) then
  compiles `R6Rows69OK_0…9`, `R6Rows69All`, `R6M3` if batch A+B ended with BATCH DONE. Each file: at most ≈ 75 s
  kernel, stop at first failure. The wait for other builders was cut from 10 to 2 min per file (with four builders and
  round 8 compiling continuously the 10-min wait made each file take ~12 min).
- Expected: batch A+B ≈ 7,000 s kernel + waits → end ≈ 22:30–23:30 UTC; M3 files ≈ 15 min after.

## STATUS 2026-12-23 19:09 UTC (date -u): N5 (a) and the assembly DONE

`row_ok_of_pieces'` (`R6Check69SoundL.lean`): from `PPFacts pp`, `cls.length = pp.length`, `sqOK`, `sq64OK`,
`tabOK` of the two tables and the eight per-piece facts (`tabsMatch`, `dirsEq`, `n12OK`, `n3OK`, `n4OK`, `n5OK`,
`n6OK`, `n7OK`), plus two hypotheses `hclasses` (C's `classes_sound` applied) and `htail` (B's tail lemma; B's
`tail_sound_tab` takes `TailTab sq t`, so the last glue needs `TailTab` from `tabOK`/`TabFacts2`), it proves
`(decode pp r).OK r.surv`. `sumBd_eq` and `bill_le` are proved by me (`R6Check69SoundK.lean`; nothing is open for
builder A). Files G–L: 153, 147, 184, 70, 152, 40 lines, sha256 b1e7b96426a5d3d9, b0dfeffc59c9af54,
b8c527e70a5f8632, 41fa0ac9fc8e93fc, 406d1a4b2b749284, 60f0afe426df5586; all exit 0, no `sorry`; axioms
`[propext, Classical.choice, Quot.sound]` (`R6CheckD69`, 19:09 UTC).
Batch A at 19:09 UTC: 3 table files + 9 row files done, all exit 0 (≈ 60–74 s kernel each, 1.5 GB); PID 39212 running.
Batch B (pieces `n4`, `n5`) NOT started: `n5` could start now (its soundness compiles, B's tail compiled); `n4`
waits for C's `classes_sound`.

## ASSEMBLY (compiled 2026-12-23 19:00 UTC): `R6Check69SoundJ.lean`

`row_ok_of_pieces` (per-piece kernel facts) and `row_ok_of_check` (whole `check69`) : `(decode pp r).OK r.surv`,
with hypotheses exactly the helpers' goals above: `hclasses` (C's `classes_sound` applied to `pp69_facts`,
`cls69_cert`, `hd`), `htail` (B's `tail_sound`), `hB` (`sumBd_eq`), `hbill` (`bill_le`). N5 (a) itself is
`budget_sound` (`R6Check69SoundI.lean`, compiled). `sumBd_eq` and `bill_le` are open (builder A handed back before
the goals were written at 18:29).

## FOR BUILDER F

- `TabFacts` is NOT changed (no rebuild of `R6Check69SoundC` needed); the new table facts are `TabFacts2` in the new
  file `R6Check69SoundG.lean`.
- N5 (a) core lemmas (compiled 18:34–18:54 UTC), `Z₀` explicit where it occurs:
  `massU_ge (t) (ft : TabFacts t) (hhn) (hhd)` (no Z₀), `axSum_ge` (generic), and
  `axU_ge (sq) (hsq : sqOK sq = true) (t) (ft) (hhn) (hhd) (r : Row69) (Z₀ : ℝ) (hZ : 0 < Z₀)
     (hiZ : 1 / √Z₀ ≤ r.iZ / D) (sDv : ℕ)` — all in `R6Check69SoundH.lean`. `budget_sound` (`R6Check69SoundI.lean`)
  is stated with `N12 pp r` and `Z0N` (it uses only `N12.pos`, `.b0S`, `.Z0big`, `.iZ`, `.lZ` and `Z0N_eq`);
  a copy with `Z0M Mc r` is a textual change of that file.

## FOR BUILDER A

- Decoding (in `R6Check69SoundA`, namespace `F12S.R6.C69`): `decode (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : Row`.
  The rows term of leg 12 will have the expected shape `rows69.map fun r => (C69.decode pp69 r, r.surv)`
  (`rows69 : List Row69`, `pp69` in `R6Data69`). Leg 12 is NOT built yet: no `rows_ok`/`Complete` theorem exists.
- Proved now (no `sorry`), the conjuncts of `Row.OK` other than `classes` and `budget`:
  `row_ok_partial (pp) (sq sq64 : List ℕ) (cls : List (List ℕ)) (tx ty : Tab69) (r : Row69)
   (hsq64 : sq64OK sq64 = true) (htx : tabOK sq tx = true) (hty : tabOK sq ty = true)
   (h : check69 sq sq64 pp cls tx ty r = true) :
   (decode pp r).side ∧ (decode pp r).consts ∧ (decode pp r).chords ∧ (decode pp r).lines ∧ (decode pp r).elim r.surv`
- `M = 16·10⁶` is a constant (`C69.M`, and `16000000` inside the frozen `Row.Z₀`, `Row.consts`, `SideOK`):
  the checker and soundness do NOT take M as a parameter; a port to M = 10⁹ needs the files rebuilt (mostly a
  textual change: `M`, the constant 1599995 = M/10 − 5, `9/M`, `2g/M`, and `Z0N`).

## Leg 10 (`gen/gen69.py`, `R6Check69`, soundness): PARTIAL (2026-12-23 16:20–18:23 UTC)

### Design decision: the encoded row (Mathlib-free) and how it decodes to the frozen `Row`

The checker `R6Check69.lean` (namespace `F12S.R6.C69`, imports `R6Enc` only) works on its own `Nat`-only types:

- `Tab69` (one coefficient table, shared by the rows with the same `(w, h)` or `(p, c)`; 24 tables): `wn wd hn hd`,
  `xs` (4096 values `x_j ≥ D·|coef (wn/wd) (hn/hd) j|`, `D = 2^64`), `st` (32 strided lists `[x_{ks}]_{k=1..64}`),
  `bm`, `bms` (block maxima of `x_j`, `√j·x_j` over `[33+32b, 64+32b]`, b < 127), sums `sx sxq sx33 sbm sbms`.
  `tabOK sq69 t = true` (proved once per table by `decide +kernel`) re-derives every value from `Enc.coefU`.
- `Row69`: `g d Q t`, the parameters as exact fractions `wn/wd, hn/hd, pn/pd, cn/cd, fn/fd`, numerators over `D` of
  `S b₀ μ θ tailUb`, the certificates `iZ ≥ D/√Z₀`, `A1 ≥ D·Z₀^(−1/4)`, `V3 ≥ D·(32³/(4Z₀²))^(1/6)`, `lZ`
  (`log₂ Z₀ ≤ lZ/256`), `dirs : List Dir69` (one per primitive `(L, N)`, `N > 0`, canonical order = `primAll 32`:
  `B`, `ua` (`Ulo = ua/512`), `cP ≥ D·((L²+N²)/Z₀)^(1/4)`, `cap`), `Cpk` (the slopes `C`, packed 64 bits each),
  `H` (`H_q` over `D`, aligned with `pp69`), `surv : List (ℕ × ℤ)`.
- Shared data (`R6Data69`): `sq69` (`⌈√j·D⌉`, j ≤ 4096), `sq64`, `pp69` (prime powers `q ≤ 2048`, `5 ∤ q`, with
  `minFac q` and a log certificate of it), `cls69` (per prime power, its classes with ≥ 2 box directions, as runs of
  direction indices closed by 4095; of mirror classes `v`, `q−v` only one).
- **Decoding** (`R6Check69Sound`, to write): `decode r : Row` with `P = ⟨wn/wd, hn/hd, pn/pd, cn/cd, fn/fd⟩`,
  `S = r.S/D` etc., `dirs` = for each `Dir69` both `(L, N)` and `(L, −N)` with `(B/D, C/D, ua/512, cap)`,
  `H = zip pp69.q (H/D)`, `ub = [tailUb/D]`.
- **Literal format of a generated row** (example `R6Rows69_meas.lean`): `def row69_k : Row69 where g := … d := …
  … dirs := mkDirs (primAll 32) (unpack W 64 lit) …` — long lists are packed literals `unpack W n lit`
  (n ≤ 64) or `unpackL W [(n, lit), …]` (chunks of 64 fields of `W` bits): the kernel never shifts a long literal.
  Raw list literals (`nat_lit`) for the lists traversed many times (strides, `sq64`, `cls69`).

### Deviations from the design (so far)

1. `H_q` is raised to `max(H_q, θ)` by the generator (the joint bill `Σ (H_q − θ)₊ log₂ p` is unchanged): then a class
   with one direction needs no check (`C ≤ θ ≤ H_q`) and only classes with ≥ 2 directions are listed.
2. Survivors: every signed direction that fails the polynomial test is listed in `surv`, including `cap = 0`
   ones with `L³t² = g N³ Q²` exactly (the frozen `Row.elim` requires the polynomial ≠ 0 for an elimination);
   23 rows have survivors (referee A lists 7 rows "remaining" because he skips `cap = 0`).
3. Z₀ = ⌊M/e₊⌋ as in the design; all 199 rows pass with it (generator, exact arithmetic).

### Generator (`gen/gen69.py`, ran on eventeo `~/research/f12s-r6/gen-d/`, 2 min for 199 rows)

All 199 rows: side conditions true, μ > 0 (least μ 0.004853, row (3,3,2,3); referee A 0.004855), outside-box line
bound true (least margin 0.003536), slopes < 2^55, H_q < 2^58, max cap 1270. 9 distinct (w,h), 15 distinct (p,c).

### Measurements (row 31 = (4,4,3,6), choices line 32; kernel, `decide +kernel`, whole-file wall minus ≈0.4 s)

| piece | time | peak RSS | note |
|---|---:|---:|---|
| N1+N2 (`n12OK`) | < 0.1 s | | |
| directions canonical (`dirsEq`) | 0.6 s | 0.5 GB | |
| N3 chords | 1.4 s | 0.6 GB | |
| N4 classes, first version (2.15e5 members, packed members) | 51 s | 5.5 GB | too slow |
| N4, halved (mirror classes), packed | 17 s | 1.9 GB | |
| N5 budget | 3.8 s | 0.8 GB | |
| N6 lines | 8.2 s | 1.3 GB | being profiled |
| N7 elimination | 1.2 s | 0.6 GB | |
| **full row in one declaration** (`check69`, all pieces), final checker | **30.5 s** (row 31), **31.4 s** (row 188) | 3.4 GB | 2026-12-23 18:21–18:22 UTC |
| `tabOK` one table (6,144 `coefU`, sums, block maxima) | 6.8–7.7 s | 1.2 GB | once per table, 24 tables ≈ 3 min |
| `sqOK sq69` | 1.2 s | 0.6 GB | once |

**Estimate for 199 rows:** ≈ 31 s × 199 ≈ **1.7 h** of kernel (design: 1.5 h), plus ≈ 3 min of tables. Per piece
(row 31): N4 17 s (1.1·10⁵ class members, after halving by mirror classes), N6 8.5 s (647 × 64 products),
N5 3.8 s, N3 1.4 s, N7 1.2 s, directions 0.6 s. The kernel costs ≈ 30–40 µs per reduction step regardless of
number size; it caches identical closed subterms (a 64-term dot product repeated with the same lists is paid once),
which is why per-table work belongs in the shared tables. Splitting a row into per-piece declarations keeps
memory ≤ 2 GB (one declaration: 3.4 GB). Elaboration: big list literals are slow (sq69 as a list hit maxRecDepth,
a 2.1 MB table file took > 100 s); packed `Nat` literals in chunks of 64 fields (`unpackL`) and raw `nat_lit` lists
compile in 8–25 s; `R6Data69` (cls69 as 336 raw lists, 1.1·10⁵ entries) 53 s.
Lock contention with four builders: compiles waited 1–4 min each in the queue during this leg.

### Bugs found while proving (fixed in the checker before any row was relied on)

1. `farOK` used `min(1/h, 1/c)` (= 1/max(h,c)) where `1/min(h,c)` = `max(1/h, 1/c)` is needed: fixed (`qmax`).
2. The certificates `iZ`, `A1`, `V3`, `lZ` of a row were not checked: added (`certOK`, in `n12OK`).
3. `Q, d, t > 0` were not checked (needed for denominators): added to `sideOK`.

### What compiles (eventeo `~/research/f12s-r6/`, `compile.sh`, last runs 17:29–18:22 UTC)

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Check69.lean` (Mathlib-free, imports `R6Enc`) | 436 | 85a321367806122e | 0 | 1.0 s | 0.5 GB |
| `src/R6Check69SoundA.lean` (decode, rationals, N1, N2, Z₀ certificates) | 427 | 979d86954cc7327b | 0 | 16 s | 6.6 GB |
| `src/R6Check69SoundB.lean` (canonical directions, `find_dec`, loops, N7) | 350 | c63bc97f3ba97b9a | 0 | 5.6 s | 6.6 GB |
| `src/R6Check69SoundC.lean` (tables, `sqOK`, list sums) | 160 | 8bbc56e692bffb21 | 0 | 5.5 s | 6.6 GB |
| `src/R6Check69SoundD.lean` (N6 one direction) | 192 | 44dd9f3ddf3693d2 | 0 | 45 s | 6.6 GB |
| `src/R6Check69SoundE.lean` (N3 one direction) | 209 | 9bdcc49229d2389c | 0 | 15 s | 6.6 GB |
| `src/R6Check69SoundF.lean` (N3, N6 for all directions, `row_ok_partial`) | 136 | f40379f8c83f686f | 0 | 6.8 s | 6.5 GB |
| `src/R6CheckD69.lean` (axioms) | 11 | 0045470af8a8b9b1 | 0 | 4.3 s | 6.5 GB |
| `gen/gen69.py`, `gen/emit69.py` | 275, 151 | 8db372422c169f55, a99a96ea46737479 | — | 2 min (199 rows) | |

Axioms of `row_ok_partial`, `n12_sound`, `chords_sound`, `lines_sound`, `n7_sound`, `tabOK_sound`, `find_dec`:
`[propext, Classical.choice, Quot.sound]`. No `sorry`, `native_decide`, `Lean.ofReduceBool`, `Lean.trustCompiler`.
Generated (eventeo `gen-d/lean/`, copies in `gen/lean/`): `R6Data69` (sq69, sq64, pp69, cls69), `R6Tables69` (24 tables),
`R6Rows69_meas` (rows 31, 188). Measurement files (not deliverables) in the shared `src/`: `R6XDBench1`, `R6XDP`,
`R6XDM_*`.

### What is left (exact goals)

1. **N4** `(decode pp69 r).classes` from `n4OK cls69 r = true`: needs (a) a shared certificate that `cls69` lists,
   for every prime power `q ∈ pp69`, every class `{D ∈ boxDirs I₀ | q ∣ D.1 + D.2·v}` with ≥ 2 members (one of each
   mirror pair `v`, `q − v`), as the PRIM indices of its members; the sorted lists `ent69` (5 MB, emitted by
   `emit69.py shared` as `R6Ent69.lean`, not compiled: too large as list literals — needs packing) are the intended
   certificate; (b) the mirror lemma (class `q − v` = class `v` with `n ↦ −n`, same slopes); (c) `pp69` = the
   prime powers `q ≤ 2048`, `5 ∤ q` (a decide-able shared fact, but `IsPrimePow`/`minFac` need a kernel-friendly
   characterisation).
2. **N5** `(decode pp69 r).budget`: (a) `costs ≤` the checker's rational (sums over `Icc 1 4096` against the
   table, `Σ_{D ∈ boxDirs} Bd` = 2·Σ over `primAll`, `θ log₂ Z₀`, the prime-power bill over the `pp69` list with
   log certificates of the primes — a shared `ppOK` check is still to be written); (b) the tail conjunct
   `∀ Z R, r.Z₀ ≤ Z → IsCoprime R Z → outEx … ≤ tailUb` from F2 `out_le` (leg 8, builder B; to be used as a
   hypothesis by rule 3 if not built), T6 `coef_tails` (built, `R6Trap`) and a block-maximum lemma beyond 4096
   (the envelope `1/(π²h j²)`, constants `129/4096²` and `257/(64·4096)` as in `bmU`, `bmsU`); `TabFacts` must then
   also export `bm`, `bms`, `sxq`, `sx33`.
3. Then `row_ok_of_check` = `row_ok_partial` + 1 + 2, and leg 12 (rows file shape, `rows69.map survData =
   survData69`, `Complete`).

## Leg D-AUD: DONE (2026-12-23 19:31 UTC)
`pkg/MANIFEST-R6.txt` (347 lines; the 222-module closure of `R6M3` in build order with lines, sha256, number of
`decide +kernel`, measured or estimated kernel time and peak, generators and regeneration commands, kernel budget
≈ 3.5 h, largest peak 7.9 GB, and the paragraph "what the audit must check that a compile does not");
`pkg/build-all.sh` updated (R6 list = that closure + `R6CheckD69`; `bash -n` ok; not run).

## Leg D-LINK: DONE (2026-12-23 19:36 UTC)
`src/R6Link.lean` (imports `F12S.Remaining11`, `R6Base`, `R7Defs`, `R8SDefs`; exit 0, 5.1 s, 6.6 GB). All links are
definitional (no lemma): `link69 (R) : R6.Field69 := R.c12_69`, `link69' (R) (h : Field69) : Remaining11 :=
{ R with c12_69 := h }`; `link63`, `link63'` (`c12_63i`), `link67`, `link68` (`R.c12_67 : Field67`,
`R.c12_68 : Field68`); `link55s`, `link55s'` (`c12_55s`). Axioms: `[propext, Classical.choice, Quot.sound]`.
`F12S.Remaining11` = eventeo `~/research/f12s-r6/build/F12S/Remaining11.olean` (sha256 f52b5a93…), byte-identical
to `~/research/f12s-audit10/build/F12S/Remaining11.olean`, built from `~/research/f12s-audit10/F12S/Remaining11.lean`
whose sha256 0a16a7e2…945b equals `F12S/conj12s/F12S/Remaining11.lean` on ivory.

## Leg D-INT: DONE as drafts (2026-12-23 19:40 UTC)
`src/R6IntH.lean` = the leg-16 draft `pkg/F12S/Remaining12.lean` under a scratch module name (exit 0, 5.6 s):
`Remaining12` (19 fields), `remaining11_of_remaining12 R h69`, `remaining12_of_remaining11`, `conj12_of_remaining12 R
h69`. `src/R6IntM3.lean` (= `pkg/F12S/Remaining12M3.lean` with the import renamed): `conj12_of_remaining12_M3 (R :
Remaining12) : Niceness.conj12 := conj12_of_remaining12 R F12S.R6.c12_69_M3`; appended to the follower's order
(`gen-d/lean4/order_M3.txt`), so it compiles right after `R6M3`. README draft extended with the post-M3 wording.

(Recorded by the director, 2026-12-23 22:51 UTC: the per-file table of `pkg/MANIFEST-R6.txt` (line 321) still had `R6M3` with its old 37 lines and sha256 `add0b9bf…` after builder N's repair; corrected to 236 lines and `2dd4ffbebbb04e74…`, the value read on ivory and eventeo at 22:46 UTC. The round-6 auditor's remark R7.)
