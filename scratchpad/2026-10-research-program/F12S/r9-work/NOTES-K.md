# Notes of builder K, round 9 (newest leg first)

## FOR THE FINAL FILE (builder B: `R9M3`, `R9E1Ledger`)
- **Import:** `R9F_CoverL9`. It imports `R9F_CasesOK`, which imports `R9F_CaseList`, `R9F_C62Link`, `R9Defs`,
  and also `R9F_RoundLedger`.
- **Cases list:** `F12S.R9.l6_cases : List (Nat × Nat × Nat × Nat)`, with 354 entries.
- **`cases_ok`:** `F12S.R9.l6_cases_ok`. It has the field's exact type at `cases := l6_cases`.
- **`cover`:** `F12S.R9.l6_cover_l9`. It has the field's exact type at `rounds := l9_rounds`, `cases := l6_cases`.
- **General form:** `l6_cover rounds h` for any rounds, with
  `h : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N`. A Boolean form is `l6_capsOK rounds = true`,
  with `l6_capsOK_sound`.
- The cap-0 entry at (1, 10) in L9's last round fits: `l6_capT 1 10 = 0`, and `0 ≤ 0`.

## Leg L6 (the 354 phase cases: `cases_ok`, `cover`): DONE (23:17 UTC)

**Collected.** The stream ended with `DONE 1 352` at 22:51:55 UTC.
- 354 of 354 case files exit 0. Every `build/R9F_Case_NNN.olean` exists. The slowest file took 12.4 s and the
  highest peak was 1,371 MB, both on case 353. Nothing of mine is running on eventeo.
- `R9F_CaseList`: exit 0, 1.1 s, 501 MB (23:05). The first try failed on recursion depth in the `simp` over 354
  appends. Fixed with `set_option maxRecDepth 100000 in`, in the file and in `gen62.py`.
- `R9F_CasesOK`: exit 0, 34.1 s, 8,928 MB (23:12).
  - The probe's `decide +kernel` failed: no `Decidable` instance is synthesised for the bounded statement.
  - Fix: `l6_mem` keeps its statement. It is now proved from one Boolean check, `l6_memB_ok`, by `decide +kernel`,
    unfolded with `List.all_eq_true`, `List.any_eq_true`.
- `R9F_CoverL9` (new): exit 0, 4.9 s, 6,552 MB (23:17). It holds `l6_capsOK l9_rounds = true` (kernel) and
  `l6_cover_l9`, which is the `cover` field for builder M's `l9_rounds`. L9's cap-0 entry at (1, 10) fits, because
  `l6_capT 1 10 = 0`.
- Axioms:
  - `l6_cases_ok`: [propext, Classical.choice, Quot.sound];
  - `l6_cover`: [propext, Quot.sound];
  - `l6_cover_l9`: [propext, Classical.choice, Quot.sound].
- sha256 (first 16 characters):
  - `R9F_CaseList` (718 lines) `956acdf553cabf8d`;
  - `R9F_CasesOK` (72) `682ecefca1f68ab7`;
  - `R9F_CoverL9` (39) `0b739e86054c4c31`;
  - `gen/gen62.py` `a78f009ac958a41e`.

### Earlier state (21:59 UTC): the kernel stream was RUNNING

### RUNNING (written 21:59 UTC)
- **Kernel stream:** `python3 -I ~/research/r9-l6/stream62.py 1 352`.
  - On eventeo, PID **91461**, `nice -n 19`, outside the lock, one file at a time.
  - Started **21:58:46 UTC**, after `free -g` showed 13 GB available.
  - Expected end ≈ **22:50 UTC**: 352 files at 8 to 12 s each.
  - Log: `~/research/r9-l6/out/stream.log`, one line per file; the last line is `DONE 1 352 …`.
- **Measured before the stream** (the director's step 2):
  - `R9F_Case_000` (1, 1, 1, 0): exit 0, **8.3 s wall, 1,075 MB peak**.
  - `R9F_Case_353` (2, 1, 1, 0): exit 0, **12.4 s, 1,371 MB**.
  - Both oleans are built. Each case needs more than 1 GB.
- **Builder H's stream:** `r8-work/NOTES-H.md` had no "RUNNING" heading when I looked once, at 21:58 UTC. So I
  started without waiting; the two streams together stay under about 4 GB.
- **Collection after `DONE`:** the steps below ("Collection steps").

**Files** (source of record `F12S/r9-work/`):
- `gen/gen62.py`: our generator. It re-implements layer I's `check62` in exact integers.
  - Cross-checks: `uN`, `D1N`, `KN` and the two `sumN` probes all equal layer I's literals.
  - It lists the cases: TL's final caps (1, N) = 24, 16, 12, 8, 6, 4, 3, 2, 1 for N = 1 … 9, and (2, 1) = 1;
    every r ≤ cap; every u₀ < r coprime to r. That gives 354 cases.
  - It checks every case in Python, then writes `R9F_Case_000` … `R9F_Case_353` and `R9F_CaseList`.
- `gen/stream62.py`: the kernel stream driver. One sequential process, `nice -n 19`, outside the lock.
  - It logs to `~/research/r9-l6/out/stream.log`.
  - It skips files already built, so a restart resumes.
- `src/R9F_C62.lean`: Mathlib-free. It holds a verbatim copy of layer I's Nat checker (prefix `l6_`) and the shared
  sums evaluated once (`l6_uN_eq`, `l6_D1N_eq`, `l6_KN_eq`, kernel). It also defines:
  - the factored checker `l6_checkF` and `l6_checkF_eq`;
  - `l6_okF` (the checker plus `1 ≤ L, N, r`), `l6_allF` and `l6_allF_append`.
- `src/R9F_C62Link.lean` (imports `Row62`):
  - `l6_check62_link`: the copy equals `LayerI.C62.check62`.
    - Recursive helpers are linked by induction. Each other definition is linked by unfolding only its `l6_` side,
      rewriting its parts by the earlier links, then `rfl`.
    - These failed first, at 21:31–21:52 UTC:
      - a bare `rfl` on the whole checker: recursion depth, then a whnf time-out;
      - one `simp only` that unfolds both sides: more than 9 GB in under two minutes, so I killed it;
      - the `rfl` of `l6_TN_link`: recursion depth.
    - The reason: `^` is core's `Nat.pow` in the Mathlib-free copy and Mathlib's `Monoid.npow` in layer I, and
      `PD ^ 4` gets evaluated. The fix unfolds both sides of `l6_TN_link`, after which `rw` closes the goal.
    - The kernel needs about 35 s each for `l6_uN_link` and `l6_D1N_link` (profiled at 21:54 UTC), which is still
      under two minutes for the file.
  - `l6_case_of_okF` and `l6_cases_ok_of`: from layer I's proved `case62_of_check`.
- `src/R9F_Case_NNN.lean` (generated, Mathlib-free): `l6_chunk_NNN_ok : l6_allF [one case] = true`, by `decide +kernel`.
- `src/R9F_CaseList.lean` (generated): `l6_cases` (the 354 cases) and `l6_cases_allF`, by `simp` over the chunks.
- `src/R9F_CasesOK.lean`:
  - `l6_cases_ok`: the `cases_ok` field at `cases := l6_cases`.
  - `l6_cover rounds h`: the `cover` field. Its hypothesis `h` says that every cap of the last round is at most
    `l6_capT` (TL's final caps). That is a decidable fact about leg L9's round data.

**Python check (21:44 UTC, eventeo; rerun with `--write` at 21:49 UTC, output copied to `gen/out/gen62-run.txt`):** all 354 cases pass. The worst margin is case (1, 1, 1, 0)
at 984,061 ppm of `w·a²`. The next largest are (1, 9, 1, 0) at 945,771 and (1, 2, 1, 0) at 904,547. Each case's
worst value is at or below TL's own table: TL gives 989,243 and 945,951 for these two directions, and its counts per
direction are the same, 180, 80, 46, 22, 12, 6, 4, 2, 1, 1.

**Compiles:**
| file | exit | wall | peak | when (UTC) |
|---|---:|---:|---:|---|
| `R9F_C62` | 0 | 40.9 s | 1,884 MB | 21:25 |
| `R9F_C62Link` (soundness: the link to layer I's `case62_of_check`) | 0 | 83.4 s | 9,135 MB | 21:57 |

Files as of 22:00 UTC (sha256, first 16 characters):
- `src/R9F_C62.lean`: 176 lines, `1cda88bb8b9aaba3`.
- `src/R9F_C62Link.lean`: 122 lines, `134062c321579530`.
- `src/R9F_CasesOK.lean`: 51 lines, `2291d784d894668d`. Not yet compiled; it waits for the stream.
- `src/R9F_CaseList.lean`: 718 lines, `818b854c937d8ae6`, generated. Not yet compiled.
- `gen/gen62.py`: 265 lines, `d699ab79ab978360`.
- `gen/stream62.py`: 44 lines, `29ab1c382a6c9f4b`.
- `src/R9F_ProbeK.lean`: 36 lines, `7bbb9b5bcd39ac63`. A probe of the collection pattern on cases 000 and 353:
  the `simp` of `R9F_CaseList`, the proof of `l6_capT_small`, and the `decide +kernel` pattern of `l6_mem`.
  Compiled through the lock; the result is below.

None of my files contains `sorry`, `native_decide` or an axiom.

**Slip (21:44 UTC).** I wrapped one `compile.sh R9F_C62Link` call in an ssh `timeout`. It fired while the compile
was queued. Its lock holder died, and its `lean` child (PID 85182 under 85181) ran on outside the lock for about
30 s. I killed both PIDs at about 21:45. Later compiles of mine are started with `nohup`, without an outer timeout.

**Collection steps, for whoever takes over** (all on eventeo, in `~/research/f12s-r6/`):
1. Every `build/R9F_Case_NNN.olean`, NNN = 000 … 353, must exist. `~/research/r9-l6/out/stream.log` has one line per
   file (exit code, wall time, peak MB). A file with exit ≠ 0 is rerun by `python3 -I ~/research/r9-l6/stream62.py NNN NNN`,
   which skips built files.
2. `compile.sh R9F_CaseList`. It imports the 354 case files, is Mathlib-free, and runs no kernel evaluation: only
   the `simp` over the chunks.
3. `compile.sh R9F_CasesOK`. It imports `R9F_CaseList`, `R9F_C62Link` and `R9Defs`. It gives `l6_cases_ok` (the
   field `cases_ok`) and `l6_cover` (the field `cover`, given that the last round's caps are at most `l6_capT`).
   `l6_mem` is one `decide +kernel` over 18,750 small instances.
4. Check the axioms with `#print axioms F12S.R9.l6_cases_ok` and `#print axioms F12S.R9.l6_cover`. The expected
   answer is the standard three, and neither `Lean.ofReduceBool` nor `Lean.trustCompiler`.

**Still open at hand-back (22:00 UTC):**
- `R9F_ProbeK` is queued in the lock, started by `nohup compile.sh R9F_ProbeK` at 21:59 UTC. Its result goes to
  `~/research/r9-l6/out/probe.txt` on eventeo. If it fails:
  - correct the same proof in `R9F_CasesOK` (`l6_capT_small`, `l6_mem`);
  - correct `write_lean` in `gen/gen62.py` (the `simp` line), then rewrite `R9F_CaseList` by hand or with `--write`.
- After the stream's `DONE`, run the collection steps below.
- The `cover` hypothesis (caps of the last round ≤ `l6_capT`) is to be discharged by `decide` on leg L9's round data
  (`R9F_RoundData`, another builder), in leg L12.
