# NOTES-B (round 7, builder B), newest leg first

No proposed change to a frozen statement. Coverage is proved for builder E's guarded `Cover63'` (`R7Defs`, rule 5).

**FOR BUILDER F / the ledger leg (9):** `R7Lines9`: `C9.lines9 : List Line4`, `C9.lines9_ok : ∀ l ∈ lines9,
Line4.OKM M9 l`. `R7Cover`: `LC9.cover63_of_survData pp pp9 rs rs9 (hrs : rs.map LC.survData = LC.survData69)
(h9 : cover63B LC.lines69E C9.lines9E (rs9.map LC.survData) = true) : Cover63' (rs.map (fun r => (C69.decode pp r,
r.surv)) ++ rs9.map (fun r => (C69.decode pp9 r, r.surv))) L4.lines69 C9.lines9`. Remaining lines: `hrs` (as in round
6, when builder D's `rows69` exist) and `h9` (`decide +kernel` on builder D's five rows at 10⁹, legs 4/7; the design
expects no survivors there, so it is immediate).

## Leg 6: `gen/genlines9.py`, `R7Lines9_0`, `R7Lines9_1`, `R7Lines9`, `R7Cover` — DONE (18:11 UTC)

| file | lines | sha256 (16) | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R7Lines9_0.lean` (retests 0–3; imports `R6Lines69_0` for `sq69`, `R7CheckLine9Sound`) | 56 | `e551b205453819bc` | 0 | 82.8 s (18:06:58) | 7,772 MB |
| `src/R7Lines9_1.lean` (retests 4–5) | 36 | `ad7502ffa686954b` | 0 | 41.8 s (17:59:52) | 7,405 MB |
| `src/R7Lines9.lean` (`lines9E`, `lines9`, `lines9_ok`) | 26 | `23b0b16074f656bc` | 0 | 4.4 s (18:09:56) | 6,517 MB |
| `src/R7Cover.lean` (imports `R6LinesCover`, `R7Lines9`) | 97 | `a5ebe1f3b1f15db2` | 0 | 4.7 s (18:11:39) | 6,530 MB |
| `src/R7AxiomsB.lean` (axioms of legs 3 and 6) | 13 | `81fc8f7e77a4eac9` | 0 | 4.4 s (18:12:36) | 6,514 MB |
| `gen/genlines9.py` (ours; imports round 6's `genlines.py`; ran on eventeo, `nice -n 10`) | — | `03f8e5bb77de8b01` | | | |

- The 6 retests (line (1, −1)): (4,4,3,6) r = 1 (980, 6600, 100), r = 2 AG (830, 5100, 400); (4,8,3,6) r = 1
  (975, 6500, 100), r = 2 AG; (4,8,4,8) r = 1 (975, 7000, 400), r = 2 AG (830, 5100, 1200). **All pass in exact
  arithmetic (the kernel).** No parameter changed. Float estimates of the exact expression (`--margins`): margins
  0.003968, 0.029402, 0.010079, 0.030665, 0.064694, 0.037018; the tightest is retest 0 ((4,4,3,6), r = 1:
  0.0040 on lhs 0.0480, carried by the projection bound lower2 = 0.052), as the design's probe said. SideOK (at
  16·10⁶) holds for all six (checked in exact rationals by the generator and by `norm_num` in Lean).
- **Measured:** 18.5 s kernel type checking for one retest at 10⁹ (profiler, retest 0; the profiled compile was
  then redone from the clean generated file); 4 retests per file 81–83 s, 7.8 GB peak.
- `R7Cover`: `cover63B` checks the same partition as round 6's `lines_cover` minus the diagonal clause (r ≤ 2 on
  the diagonals is now covered by the retests at 10⁹): cap 0 → nothing; else (1, −N), N ≥ 1, each 1 ≤ ρ ≤ cap a
  round-6 retest, a round-7 retest, or (4,4,4,8). `cover63_rows69 : cover63B lines69E lines9E survData69 = true` by
  `decide +kernel` (no axioms): round 6's 199 rows are covered by the 22 + 6 retests and parity.
- Axioms: everything propext, Classical.choice, Quot.sound or fewer; no `ofReduceBool`, no `trustCompiler`.
- Namespace note: `F12S.R7.C9` is shared with builder D's `R7Check69M9` (no clash today: D defines `Z0M`, `n12OKM`,
  `n3OKM`, `elimOneM`, `n7AuxM`, `n7OKM`, `check69M`, `Mc9`; mine `checkLineM`, `M9N`, `checkLine9`, `checkLineM_16`,
  `line_okM_of_check`, `line_ok9_of_check`, `l9n0`–`l9n5`, `l9n*_check`, `l9n*_ok`, `lines9E`, `lines9`,
  `lines9_ok`). `R7Cover` is in `F12S.R7.LC9`.

## Leg 3: `R7CheckLine9`, `R7CheckLine9Sound` — DONE (17:57 UTC)

| file | lines | sha256 (16) | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R7CheckLine9.lean` (imports `R6CheckLine` only; Mathlib-free) | 49 | `0c43da7d32446a39` | 0 | 0.4 s (17:55:16) | 467 MB |
| `src/R7CheckLine9Sound.lean` (imports `R7CheckLine9`, `R6CheckLineSound`, `R7Defs`) | 251 | `d9af22f1b002f8f1` | 0 | 35.8 s (17:56:54) | 6,593 MB |
| `gen/port_line9.py` (the checked text port of round 6's proof) | — | `83990e09c21e42b4` | | | |

- **General form:** `checkLineM (Mv : Nat) sq e` (round 6's body, `M` ↦ `Mv`) and
  `line_okM_of_check (Mv) (sq) (e) (hs : SideOK e.g e.Q e.t (decode e).P) (h : checkLineM Mv sq e = true) :
  Line4.OKM Mv (decode e)`. Round 6 is the instance `Mv = 16·10⁶`: `checkLineM_16 : checkLineM 16000000 sq e =
  L4.checkLine sq e := rfl` (with builder E's `line_okM_16` this recovers `L4.line_ok_of_check`). Round 6's built
  files are unchanged. Instance at 10⁹: `checkLine9 := checkLineM M9N`, `line_ok9_of_check : … → Line4.OKM M9
  (decode e)`.
- `Mv > 0` is not a hypothesis: the checker's `fd < fn·Mv` implies it.
