# Notes: DESIGN.md and the map brought to `dev/mo-mode` `90d58d81` (2026-11-30)

Brief: `DOC/BRIEF-3.md`. Files changed, all under `~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`,
`interactive/midout-map.html`, `README.md`, `tools/check_refs.py`, `tools/print_inline_refs.py`, and the ten PNGs in
`screenshots/` (rewritten by `tools/shot_map.cjs`). Code only read (`git show 90d58d81:…`, `git diff`, `git log`,
`git rev-list`, `git worktree list`). No build, no code change, no push, no worktree touched. A copy of the folder
as it was at the start is in my session scratchpad (not kept).

**Results**
- `python3 tools/check_refs.py interactive/midout-map.html` → `documented commit 90d58d81 | origin/main fdbe07d3`,
  **92 refs, 0 bad**. At the start, with `DOC_HEAD = '90d58d81'`: 47 bad of 90, all line shifts in `gpu.rs`. Fixed
  by a `difflib` map of `gpu.rs` / `gpu_wide.rs` / `audit.rs` between `23823929` and `90d58d81` (every mapped line
  is an unchanged line; the checker then confirmed each identifier). Two refs added (check node: `queue_check`
  `gpu.rs:3765`, `gated_words` `:4199`).
- Inline refs (not read by the checker): 56 in `DESIGN.md` and 21 in the map moved by the same map. Two pointed at
  changed lines and were fixed by hand: `gpu.rs:4210` (the old group-size comment, now rewritten; the sentence now
  points at `:4493–4510`) and the map's `gpu_wide.rs:3632` (`queue_batch`, now `:3708`). Also by hand: the guards
  range `gpu.rs:152–164` (now includes `C_ERR_T2`), new refs for the new code. `print_inline_refs.py` now reads with
  `git show` at its own `DOC_HEAD` (it read the `mo-group` worktree, which stays at `23823929`) and prints no
  `OUT OF RANGE` for `DESIGN.md` or the map; I read every printed line against its claim.
- **Rendered** in the Playwright container exactly as the README says: `nodes 38 bad panels []`, every spotlight
  works, toggles work, phone width 390/390, **`errors []`**. I looked at `map-main-panel-light@2x.png`: the main
  kernel's panel shows the new check text and `CODE (DEV/MO-MODE 90D58D81)`. Both script blocks pass `node --check`.
- `DESIGN.md`: 859 → **885 lines** (+26; see "Length" below).

## 1. What changed, section by section

**DESIGN.md**
- Header: describes `90d58d81` (2026-11-29); the parenthesis about 2026-11-29 is removed.
- §1 "Where it stands": compressed; base-65 RTX 3060 numbers now say "the checks of 2026-11-29 cost about 1 %
  more through CUDA and nothing measurable through Vulkan, §8"; "today's code" wording gone.
- §2: stage table rows 3 (transpose bits), 5 (on the sampled slice, every entry against the host), 7 (the check's
  output per entry). Stage 0: the group bound now points at the comment on which counters enter an account. Stage 1:
  `tdigz2`'s empty-mask rule (C2). Stage 3: phase 2 "its bits counted, §4". Stage 5: the probe and gated reruns,
  `queue_check`. Stage 7: the rerun compares the check's words; nice numbers read before the rerun.
- §4: accounts table, main-kernel and check rows extended. "Counts kept lane by lane" compressed and its "not
  covered: the phase-2 transposes" sentence removed (now covered). New block "Added on 2026-11-29" (four bullets:
  transpose count with what it does not see; the check under the sampled check with probe/gated and the residual
  hits-variant/write; base 65's field end (B1, B4); group counters as telemetry with margins). "What each catches"
  compressed (one line for the new faults). Sampled-check paragraph: "a wrong transpose" → "a transpose bit stored at
  a wrong position"; the f = 1/1,000 example replaced by the audit's numbers (7 % / 77 %, one field's share).
  "What nothing catches": hits variant and the write of a found number; clipped base-65 slices.
- §6.9: the wide check "has had no audit of its own; since 2026-11-29 its probe mode is compared…" (was "has not
  been independently audited").
- §6.10: "the checks of 2026-11-29 about +1 % through CUDA, nothing through Vulkan"; the old 0.55 ms first-form
  history dropped.
- §6.11: compressed by ~13 lines (dropped: `--threads`, the 300 stress runs with one failure, `a38c9f4d`, the
  review's examples of robustness defects, the 404 wording). §6.12: "Not 256" rewritten (route's margin estimate,
  and the measured 8.5× of a telemetry-only word). §6.13: compressed (same numbers, fewer words; dropped the
  1.10–1.34 prediction and "91 % of kept visits yield a zero word").
- §7: mutation bullet and Lean bullet compressed (dropped: the theorem name `no_nice_of_searched_withDigits`, "no
  whole base-64 slice has run through the Lean model"); tier (b) eight → nine tests; 11-27/28 bullet compressed; new
  bullet on the tests of 2026-11-29; new bullet on brute force at bases 64/65 (AUD.4); CI bullet now on `90d58d81`
  and `ed701d6d`'s lint; "kernels unchanged since" (false now) removed.
- §8: two rows (series cost; sampled rerun cost); a paragraph on the dropped SPIR-V store; baselines paragraph and
  "earlier ratios" compressed; branch size extended to `90d58d81` with the new merge base.
- §9: server item compressed (question list → pointer to PROPOSAL-B §9). 64-lane item: now includes the checks of
  2026-11-29 and the emulation build never compiled at 64, and names `AUDIT.md` §6 plus the new tests as what the RX
  9070 XT run must cover. New items: what the checks leave uncovered; clipped ends of base 65 tested at small bases
  only. Metal item: the 2026-11-29 M4 tier run replaces the 11-28 base-65 field (313 s) to save a line. Sampled-check
  item: the CPU thread's new work. Fault-bit item: the new host-side faults. Older-field item, 66–70 item, further
  base-65 gains: compressed. Smaller: the five non-compiling commits added; the 3080's unexplained 0.6 ms removed
  (still in §6.7).
- §10: head, commits (76 not on `main`, four merges), worktree `mo-merge`, diff against the new merge base
  `fdbe07d3`, line counts of `gpu.rs` and `gpu_wide.rs`, long-version list regrouped by directory with `AUD2/`.
- Re-wrapped to 116 columns (word sequence checked identical before and after each re-wrap).

**Map**: sub-title, "How to read" note, data comment and `repoNote` → `90d58d81` (worktree `mo-merge`); end-to-end
RTX 3060 row: the checks' cost. Panels: `fcheck` (which counters enter an account), `group` (128 vs 256 with the
measured margin), `tdig` (C2; record contents only through the check's rerun), `main` (transpose count, its blind
spot; wide: count and the dropped SPIR-V store), `check` (probe/gated rerun, cost, residual; wide: probe compared, no
audit of its own; two refs), `fend` (nice numbers read first; **new wide note**, so the wide spotlight now draws it
teal), `fsamp` (caption "rerun alone: list = CPU n for n · check = host", why/cost/chk, wide B4). No style changed;
no image regenerated other than the screenshots.

**README/tools**: head, worktree, "92 refs, 0 bad"; `check_refs.py` `DOC_HEAD = '90d58d81'` (its unused `WT` path
nulled); `print_inline_refs.py` reads via `git show`.

## 2. Numbers added, with sources

(`…/` = `~/projects/nice/scratchpad/2026-10-research-program/`; E = `…/EXPERIMENTS.md`)

| number | where | source |
|---|---|---|
| 0.023 % of survivors lost; 16 of 16 field runs at 1 slice in 64 | §4, map `main` | `AUD2/AUDIT.md` B3, §2 row 8 |
| 20 bits per child (2k other shapes) | §4, §2, map | AUDIT B3; FIXES-NOTES B3; code `gpu.rs:684`, `gpu_wide.rs:749` |
| 35,031 checked n dropped, passed | §4, map `fsamp` | AUDIT B4 |
| `[69, 69]` at base 10 | map `fend` | AUDIT B1 |
| flat 8.5× (507.7M) at 128, ~4.2× at 256; base 65 8.1× (532M mean) | §4, §6.12, map | AUDIT §3, §5; comment at `gpu.rs:4500–4505`, `gpu_wide.rs:4551–4555` |
| 7 % (1 in 10^5), 77 % (1 in 10^6); one field's share | §4, map | AUDIT §4 |
| field times hk1 vs final (59.93…96.53, 90.62…90.69); −0.5/−0.8/+1.0/+0.1 % | §8 | FIXES-NOTES "Cost of the whole series"; E AUD.3 |
| transpose count +1.15 % CUDA (59.52 → 60.20), −1.2 % Vulkan (59.57 → 58.86) | §8 | FIXES-NOTES B3; E AUD.3 |
| rerun times 0.54 → 0.66–0.67, 0.58–0.59 → 0.73–0.74, 0.278 → 0.408–0.409, 0.28–0.31 → 0.45–0.46 s; 0.13–0.26 %; 0.4–0.5 s per process; 18 field runs | §8, §9, map | FIXES-NOTES "After the review" M1 table; E AUD.3 |
| CPU thread 31.4 → 32.1 s, card waited 0.0 s | §9 | FIXES-NOTES M1 |
| 7 vs 8 atomic stores; kept 703,165,505,469; +0.6 % (90.56, 90.92 → 91.17, 91.44) | §8, map | FIXES-NOTES S3; E AUD.3 |
| field 77777 counts (48,216,914,309 / 1,384,731,444; 69,601,522,205 / 2,222,575,676) | §8 | FIXES-NOTES "Counts of field 77777" |
| 1,976 slices, bases 12–25 shapes f0 ≥ 1; no entry clipped | §7, §9 | FIXES-NOTES S1 |
| 420 slices, six seeds | §7 | AUDIT §5 |
| 16 intervals, 1.8·10^10 n, 14,575 / 408 | §7 | `AUD2/BRUTE.md`; E AUD.4 |
| nine tier-(b) tests | §7 | FIXES-NOTES Verification ("9 tests incl. the new base-10 one") |
| weighted count another 1–3 % CUDA (judged) | §9 | FIXES-NOTES B3 |
| CI 46267203179, 46267205747 green on 90d58d81 | §7 | E AUD.3 "Merged for CI" |
| 76 commits not on main, 4 merges; 20,439 / 50 in 29 files vs `fdbe07d3`; 5,714 and 6,361 lines | §8, §10 | my `git rev-list`, `git diff --shortstat/--numstat fdbe07d3 90d58d81`, `wc -l` of `git show` |

## 3. Disagreements (listed, not resolved)

1. **Group-counter margin.** `route.rs:19–24` (unchanged) says 256 is "within a factor 3.5 of wrapping; 128 keeps a
   factor 7". The audit measured 8.46× at 128 and estimates ~4.2× at 256 at base 64; base 65's largest unit ~6.7× /
   ~3.4× (estimated). Not contradictory (the route's figure is an older estimate); DESIGN gives the route's
   estimate as the reason and the measured figure beside it.
2. **How many clipped slices at base 65.** AUDIT §4 says the clipping "lives in two slices of the whole base";
   BRUTE §5 says only the first top block is clipped (the end 65^13 is aligned). DESIGN says "base 65's first top is
   clipped" and "a handful of slices", no count.
3. **"Nothing through Vulkan" vs −1.2 %** for the transpose count: the brief says nothing; the measured is −1.2 %
   (a speed-up the engineer did not investigate). DESIGN gives the number.
4. **"At most 1 %"**: the whole series against `6abf5743` is +1.0 % (b65 CUDA), while the count alone against its
   parent is +1.15 % (b64 CUDA). DESIGN says "about 1 % through CUDA".
5. **The series' field-time cost was measured on `a5e44146`'s tree**, not on `90d58d81`; at `ed701d6d` only the
   S3 split (+0.6 % b65 Vulkan) and the rerun times were measured. Stated in the §8 rows.
6. **The brief's "nine new tests"**: the diff `23823929..90d58d81` adds 12 test functions (eight fault/wrap tests
   in pairs, the base-10 test, the clipping test, and the two group-128 parity tests from the audit, renamed). DESIGN
   describes all twelve by what they show.
7. **Local branch `dev/mo-mode` on ivory is at `f503a13c`** (stale), the fork's `dev/mo-mode` is at `90d58d81`; the
   worktree with `90d58d81` is `mo-merge` (branch `dev/mo-merge-1129`). DESIGN and README name the latter.

## 4. Unsure, or left

- **CI run IDs**: E AUD.3 names 46267203179 and 46267205747 as green on `90d58d81` without saying which is the
  device run; DESIGN lists the pair. That the lint step passed there is inferred from the device-parity workflow
  being green (the step is in its lavapipe job, `gpu-parity.yml:64`); the 71-shader count stays at `87620a18`.
- **The group-128 parity tests** ran at the audit's head only (REVIEW: renamed, not rerun); DESIGN says so.
- **Length**: 885 against 855 asked (+26 on the 859 at the start). Everything added is in §4, §7, §8, §9; I cut
  §1, §4 (old paragraphs), §6.10, §6.11, §6.13, §7 (Lean, mutation), §8 (baselines, earlier ratios), §9 (server,
  Metal, older fields, 66–70, base-65 gains), §10 (long-version list). Further cuts would remove measured content.
- **Not regenerated**: `static/midout-overview.{svg,png}` (still says "local coordinator", as noted on 11-27/28).
  `screenshots/` were rewritten by the render run.
- Nothing in DESIGN or the map mentions assistants, agents or the research program (grepped).
- **Tooling:** nothing was denied.
