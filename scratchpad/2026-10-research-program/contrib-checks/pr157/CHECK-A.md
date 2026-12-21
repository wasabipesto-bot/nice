# Pull request 157 (`contrib/lumen/generated-lean/`, issue 154): referee A

Working copy `40490d0` (#157 merged as `411bf5f`). Brief `contrib-checks/BRIEF-CHECK.md`, assignment
`contrib-checks/ASSIGNMENTS-2026-12-21b.md` ("PR 157"). Machines: computation on the M4 only, in
`~/claude/contrib-check-pr157-a/` (copies of the files, one process, `nice -n 19`); eventeo not touched. **Lean not
compiled** (eventeo is down; no Lean is compiled in this batch). No contributed script was run (`verify.sh`, the
generators, `pilot.cpp`, `controls.py`, `reproduce.sh`: read only).

## Verdict

**MANIFEST AND HASHES CONFIRMED; STATEMENTS IDENTICAL TO OURS; NOT COMPILED.** The five generated Lean files are the
files the original build scripts of pull requests 138 and 140 name (by hash), and at statement level they assert
exactly what our generated files in `F12S/conj12s/Generated/` assert, over the same 591 bases and the same candidate
digits; the certificates themselves are entirely different from ours. Whether the contributor's certificates pass the
kernel is not known until the Lean compile.

## 1. Manifest and hashes

- `sha256sum -c SHA256SUMS` on a copy on the M4 (the call that ran it printed `date -u` = Mon Dec 21 17:53:38 UTC
  2026): all six OK (`Audit137.lean`, `Audit139.lean`, `MixedLedger.lean`, `OddCert.lean`, `SweepTable.lean`,
  `passed.txt`). My own script (`A/compare.py`, hashlib) agrees.
- Against the values printed in the original build scripts (read, not run): `mixed-list/reproduce.sh` (first committed
  in `46339e4`, unchanged since; last touched by the #140 merge `6e5b558`, the same lines) prints
  `a8bea3ae…` for `SweepTable.lean` and `e13c0c57…` for `MixedLedger.lean`; `four-three/reproduce.sh` (`329b662`,
  unchanged) prints `5aba2957…` for `OddCert.lean`. All three match the contributed files (full 64-digit compare).
  These are the hashes our referees cited as "not compiled" (`pr138/CHECK-A.md` l. 18, `pr140/CHECK-A.md` l. 21, 216).
- The two audits have no printed hash in the original scripts (the scripts write them inline from `Remaining10.lean`);
  instead I re-extracted their content myself (§4.4).
- Our own `Generated/SHA256SUMS` re-checked on the copy: 4 OK.
- The 14 contributed Lean files these generated files are compiled with (`mixed-list`: MixedCheck … UpperRow;
  `four-three`: Boundary, BoundaryGaps, ShortStep, FourThree) are byte-identical to `F12S/conj12s/Lumen/` in our
  program tree, and every `.lean` file of the repository's `F12S/conj12s/` is byte-identical to ours (only Markdown
  audit files differ). So the comparison below is against the same definitions.

## 2. Scan (the five files, and our two for comparison)

No `sorry`, `admit`, `axiom` (other than `#print axioms`), `native_decide`, `opaque`, `implemented_by`, `extern`,
`unsafe`, `IO`, `#eval`, `run_cmd`, `initialize`, `elab`, `macro`, `syntax`, `notation`, `instance`, `attribute`, `def`
or `abbrev` in any of the five. Present: `decide +kernel` (591 in `MixedLedger`, 108 in `SweepTable`), plain `decide`
in small side goals, `set_option maxHeartbeats 2000000` (all three generated files) and `maxRecDepth 4096`
(`MixedLedger`; ours use 4000000 / 8192), and `#print axioms` lines. Imports: `SweepTable` ← `Sweep`;
`MixedLedger` ← `MixedCheck`; `OddCert` ← `MixedCheck` (ours ← `SevenCheck`; `MixedCheck` imports `SevenCheck`);
`Audit137` ← `UpperRow`; `Audit139` ← `FourThree`. Lean not compiled.

## 3. Statement-level comparison with OUR generated files

**`MixedLedger.lean`** (contrib 969,550 bytes, ours 887,510; both 6,239 lines). Parsed both as text (`A/compare.py`,
output `A/compare.out`):
- Bases: 591 theorems `gI_J : Good I J` in each; the same set, and equal to my own list of all (i, j) with i, j ≥ 3 and
  16,000,000 < 2^i·3^j < 10^16 (591). 591 `decide +kernel` in each, one per base.
- Digits: for every base the digit branches are exactly `offsets i` in the same order (±2, ±3, ±4 at i = 3; ±2, ±3
  otherwise), each with a list of 7 certificates (r = 0…6). The placeholder `(0,0,0,0)` sits exactly at the slots where
  the candidate (m/6)·r + d is not in (0, m), in both files; 14,400 live candidate slots in each (0 structural problems).
- Witnesses: of 16,800 slots, the two files agree in 2,400, which are exactly the placeholders: **every one of the
  14,400 live certificates differs from ours.** Independent certificates, identical statements.
- The rest: the 46 theorems `r3 … r48` (one `span (lo, hi)` per i, then `g_i_lo … g_i_hi`) and `finite` are the same
  after removing the space after commas (`⟨ha,hb⟩` vs `⟨ha, hb⟩`); the only other difference is order (theirs puts
  each `rI` after its row, ours puts all `rI` after all `g`). I checked every `span` hypothesis (lo = 3 or
  2^i·3^(lo−1) ≤ 16,000,000; 10^16 ≤ 2^i·3^(hi+1)) and that each j-range is the expected one. `theorem finite`
  (the name `MixedRow` uses: `apply finite i j hi hj hl hu d hd r hr`) has the identical text: for all i, j ≥ 3 with
  16,000,000 < 2^i·3^j < 10^16, `Good i j`.

**`OddCert.lean`** (contrib 10,838 bytes, ours 13,609). Six theorems `r1n, r1p, r3n, r3p, r5n, r5p`, whitespace-
normalised statements identical to ours: for every integer t ≥ 9000, `∃ w, Seven.hit (972 + 1944*t) (x + k*t) w` with
x = m/6·r ± 3 for r = 1, 3, 5 (checked: m/6 = 162 + 324t, the six second arguments are (m/6)·r ∓ 3 exactly). These are
the six names `FourThree.lean` uses (`convert rXy t ht' using 2`). `Seven.hit` resolves to `Lumen.Seven.hit` in both
(the only `Seven` namespace in the package; contributed file opens `Lumen.Dyadic` only, ours `F12S Lumen.Dyadic`).
Witnesses and proof shape differ (theirs: one `refine` with `Or.inl ⟨…⟩` and `Eq.trans`; ours: named `have`s); both
use `digit_cert` with polynomial `positivity` goals after the shift t = u + 9000; no `decide`.

**`SweepTable.lean`**: `Lumen.Mixed.table : ∀ t r s l : ℤ, r ∈ {1,3,5} → s = ±1 → l = ±1 → Choice t r s l`, via
`lift_choice` (reduction to t mod 9) and 108 explicit witnesses (u, p, a). We have no counterpart: nothing imports
it (no `.lean` file of `mixed-list`, `four-three` or our package mentions `table` or `SweepTable`;
`pr138/CHECK-A.md` l. 56, `NOTES-INT10.md` l. 30). I evaluated `room` of `Sweep.lean` myself in exact integers
(Lean `%` = `Int.emod`) on all 108 witnesses in the case order of `interval_cases v` × r × s × l: all 108 hold.

## 4. What each of the five files asserts

1. `SweepTable`: the finite margin table above (a check that the proposed upper-row construction has room for every
   residue class); not used by any proof.
2. `MixedLedger`: `Lumen.Mixed.finite` (above): every candidate digit at all 591 bases has a `hit` certificate (a
   repeat witness at both ends inside the window), each base by one `decide +kernel`. Feeds `MixedRow` → `UpperRow`
   (C12.82).
3. `OddCert`: the six digits (m/6)·r ± 3, r ∈ {1,3,5}, of m = 972 + 1944t, t ≥ 9000 have a `Seven.hit`
   certificate, by polynomial inequalities. Feeds `FourThree` (C12.83).
4. `Audit137`: a fresh structure `Six137` with the six field types `c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i`
   and `Target137` with `c12_46r, c12_45r`; `audit137 : Six137 → Target137` built from `Lumen.Mixed.c12_46r` and
   `Lumen.Mixed.c12_45r`, plus `#print axioms`. My own parser of `F12S/conj12s/F12S/Remaining10.lean` (23 fields)
   finds all eight field texts **verbatim and complete** (26 + 4 lines; the `grep -A1` extraction of the originals does
   not truncate any field).
5. `Audit139`: the same six fields verbatim and `Target139` with `c12_38` (one line, complete); `audit139` from
   `Lumen.FourThree.c12_38`. These two audits check the contributed theorems against the package's field types; they
   are the same kind of check our INT10 audit did at expression level.

## 5. What still needs the Lean compile

The kernel checks of the contributor's own certificates: the 591 `decide +kernel` of `MixedLedger` (with the lower
limits 2,000,000 / 4096; our ledger needed 9.4 GiB peak and was compiled with 4,000,000 / 8192), the six `OddCert`
proofs (imported through `MixedCheck`), the 108 of `SweepTable`, that `audit137`/`audit139` typecheck, and their
`#print axioms`. Until then "the contributor's own generated files were not compiled" stands. Nothing of this changes
the package, which compiles with our own generated files.

## 6. What the record may now say

- C12.82 and C12.83: the qualification "the generated file is not in the pull request" may become: "the contributor's
  generated `MixedLedger.lean` / `OddCert.lean` are now in the repository (pull request 157), match the SHA-256 values
  printed in the original build scripts, and state exactly what our generated files state (same 591 bases and
  candidate digits; same six statements), with different certificates; not yet compiled here." The second half of the
  qualification ("the contributor's file was not compiled") stays until the compile.
- C12.85: "the list of accepted keys (`passed.txt`) is not in the repository" may become "is in the repository
  (`contrib/lumen/generated-lean/passed.txt`, hash in its manifest)"; what it contains and whether every key passes an
  independent test is referee B's part, not checked here.

## 7. Not checked

`passed.txt` beyond its hash; the certificates' validity (kernel, not compiled); the contributor's claims of fresh
regeneration, recompilation and printed axioms (`NOTES.md`): not reproduced, since the generators are not run.

## 8. Rule notes

No `FIRST.md` written before reading: this assignment is a file and statement comparison with no proof text, and I read
the files first. Nothing written under `/tmp`; no computation on ivory beyond reading files and `diff`/`grep`/`sha256sum`
of the local copies. One process on the M4 at a time, each finished (rc 0) before the next. Files: `contrib-checks/pr157/A/compare.py`,
`A/compare.out`; M4 copies in `~/claude/contrib-check-pr157-a/`.
