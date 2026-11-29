# Notes: DESIGN.md and the map brought to `dev/mo-mode` `23823929` (2026-11-29)

Brief: `DOC/BRIEF-2.md`. Files changed, all under `~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`,
`interactive/midout-map.html`, `README.md`, `tools/check_refs.py`, `tools/print_inline_refs.py`. Nothing else was
touched. The code was only read (`git show 23823929:…`, `git diff`, `git log`, `git rev-list`, `wc -l`). No build,
no container, no screenshot. A copy of the folder as it was at the start is in my session scratchpad (not kept).

**Result:** `python3 tools/check_refs.py interactive/midout-map.html` prints `documented commit 23823929 | origin/main
fdbe07d3` and **90 refs, 0 bad**. At the start, with `DOC_HEAD` set to `23823929`, it reported 53 bad of 89. All
were line shifts: `scripts/midout_coordinator.py` (+5), `route.rs` (+5), `gpu.rs` (+1 to +123). Each new line was
taken where the identifier occurs once in the file, or, for the three ambiguous ones (`while done < pips.len()`,
`fn queue_dev`, `fn parent`), where a `git diff` of the two heads maps the old line. The check printed every target
line. One ref was added: `route.rs:25` `const GROUP: usize = 128`. Both script blocks of the map pass `node --check`.
`DESIGN.md` went from 825 to 855 lines.

**Inline refs** (in the prose, which `check_refs.py` does not read): every `file.rs:N` in `DESIGN.md` (82 at the start, 88 now) and every
`gpu_wide.rs:N` in the map's wide notes (20) was mapped from `0b6e22e1` to `23823929` with `difflib` over the two
versions of the file. No referenced line had changed. Fixed by hand:
- the two module ranges, to the true module ends (`dtops` `gpu.rs:1902–2273`, `prep` `:904–1422`; the old ends
  pointed one or two lines past the module);
- the map's `<code>:3859</code>` (`search_field_wide`, now `:4299`), which my mapper missed because it follows a tag;
- one ref that my own Stage-6 edit had attached to the wrong file (`:3623` → `gpu.rs:3623`).
`tools/print_inline_refs.py DESIGN.md` now prints no `OUT OF RANGE`.

## 1. What changed, section by section

**DESIGN.md**
- Header: describes `23823929` (2026-11-28). The paragraph "Since the commit this text describes …" is removed. Its
  three items now live in §7 (lint), §2/§5/§6.9/§9 (wide parents and tops list) and §4 (per-lane counts).
- §1 "What the two paths are worth": the content is kept. The wording now has the time shares per card (27 % of the RX
  9070 XT's time, 37 % of an RTX 3060's) and states the trade as "2.7 times the odds per day" against "shortens
  the whole run more", where it used to say "the most" for both. "Where it stands": a new sentence on base 65 on
  an RTX 3060 at today's code. "Likely found and fixed but not confirmed" is replaced by "nothing written since
  2026-11-25 has run on that card (§9)".
- §2: the stage table's row 6 now reads "once per group (16 slices here, 128 in the client mode)". Stage 1 and
  Stage 2 each gained a "Wide path" bullet (the compact tops list; `wanc_kernel` with its list share and memory).
  Stage 6 gives the group size, `route.rs:25`, and the card's idle time per group. Every line number re-based.
- §3: the field-definition cost bound at base 65 is now 17 % and ×1.21 (it was 23 % and ×1.30, before the wide path
  shared its parents).
- §4: the accounts table has a new `anc8` row; the `hist2`, main-kernel and expansion rows have per-lane counts. A
  new paragraph "Counts kept lane by lane" covers what, why, what is not covered (the phase-2 transposes) and the
  cost. "What each catches" now has the split faults and, in two sentences, what the fault tests prove now
  (comptime `emul`, `set_split_emulation` `gpu.rs:2840`, pointer to `B65/HOOKS-NOTES.md`). The sampled-check
  paragraph now has `F_ANC_DROP` in place of "a root wrongly left out of a shared list".
- §5: the wide path's 65 lists. The peak card memory is now measured (RTX 3060, GTX 1060). The judged 2026-11-19
  figure is kept in brackets.
- §6.9: "Not ported: parent sharing" → ported on 2026-11-27, with its measured gain.
- §6.11: compressed by 6 lines (the harness history in one sentence: "ten defects, five of which could have
  recorded an unsearched field or lost a record"; the review's two leftover items dropped, pointer kept) to make
  room elsewhere.
- §6.12: the group bullet is rewritten: 128 slices in the client mode, the measured loss at each group size, and
  why not 256. The look-ahead design is not mentioned in DESIGN (it was never built).
- §6.13: two sentences on the parked four-chunk layout (B65.7, B65.9).
- §7: Lean bullet compressed (same numbers). New bullet "Added since 2026-11-27" (the new tests). The CI bullet is
  rewritten: runs on `23823929` and the lint step. The sentence "the two commits after `4fff25e7` have not been
  through CI" is gone, because it is no longer true.
- §8: three rows added (RTX 3060 at today's code; group sizes 16/64/128/256; GTX 1060 at today's code). The base
  paragraph's content is kept, with the time split per card and the 2.7 factors written out. The "prefilter adds
  2.6 ms" bullet is compressed. The branch-size bullet is extended to `23823929`.
- §9: in the server item, "eight questions" became seven, plus the withdrawn eighth (which base goes first; found
  by the brief's search: `PROPOSAL-B.md` §9 item 8 is struck through, dated 2026-11-28). The RX 9070 XT item is
  rewritten as "No 64-lane hardware has run any code added after 2026-11-25". It also covers base 65 and base 64
  open on that card, both likely causes, and 128 against 256 as unmeasured. New items: "Further base-65 gains"
  (replaces the ranked list of 2026-11-26: parents built, tops not launch-bound, expansion patch killed) and
  "A base-64 field does not fit a 3 GB card through Vulkan". The Metal item has the 2026-11-28 M4 run and the lint
  line shortened (pointer to §7). The 66–70 item says the new wide code has not run there and has no fallback to
  unshared lists. The fault-bit item adds the compiled-out split emulation. The older-field item is compressed.
- §10: head, commit count (52 on `66305ada`, one a merge), worktree `mo-group`, diff size. Every line count was
  re-read. New row for `scripts/wgsl-lint.py` and `gpu-parity.yml`. The coordinator row mentions `/status`'s
  `disagreed`. The long-version list adds `LINT/NOTES.md` and the five B65 notes.
- Finally, every prose paragraph was re-wrapped to 116 columns. A word-for-word comparison before and after the
  re-wrap is identical (12,789 words).

**Map**
- Sub-title, data comment, panel `repoNote`: `dev/mo-mode` at `23823929`, worktree `mo-group`. The "How to read"
  note said "`dev/mo-clean` at `66305ada`" (stale since 11-27) and now says `23823929`.
- GROUP: badge text, spotlight option, `FQL` label, node `group` title ("queue slices, 128 per group"), its
  why/con/cost/chk (the idle pause and its measured cost; why 128), and the edge label "after 16 slices" → "after a
  group".
- `anc8`: the account says "counted lane by lane". Its wide note was "No wide counterpart" and is now `wanc_kernel`
  with numbers, so the wide spotlight draws it teal instead of orange-dashed.
- `hist` (account wording; wide note "over the shared list"), `t5` (wide `l5n[2]`), `t1` (wide compact list, its
  stage times, compute-bound), `main` (per-lane survivor bits), `expand` (per-lane appended count; the wide
  expansion on the RTX 3060 and the killed lookup patch), `cslice` (split faults run on a test-only build).
- `route` wide note: the base-65 stage profile replaced by the `f503a13c` one.
- End-to-end table: the RX 9070 XT row said "the cleaned head has not run on this card", which has been false since
  11-25 (×4.51); fixed. New row: RTX 3060, base 65.
- No style touched; no image regenerated.

**Folder README**: head, worktree, "90 refs, 0 bad", GROUP 128. **Tools**: `DOC_HEAD = '23823929'`, `WT` →
`mo-group` in both scripts, one docstring.

## 2. Numbers added, with sources

(`…/` = `~/projects/nice/scratchpad/2026-10-research-program/`; "E" = `…/EXPERIMENTS.md`)

| number | where | source |
|---|---|---|
| 73 % / 27 % odds; 27 % of RX 9070 XT time, 37 % of RTX 3060's (base 65 63 %); 7.3× and 4.5× per card-day; 2.7× both ways | §1, §8 | `…/YIELD/yield2.txt` (last lines); E YIELD.2 |
| b65 RTX 3060 CUDA 6.019, 6.021; Vulkan 5.759, 5.759 (6abf5743) | §1, §8, map table | E B65.6 table; `B65/HOOKS-NOTES.md` step 1 timing |
| b64 narrow CUDA 3.294 (mean of 5), Vulkan 3.265 (mean of 5) | §8 | `B65/HOOKS-NOTES.md` ("over all runs" 3.2939 / 3.2647) |
| b65 at 0b6e22e1: CUDA 6.427, 6.424; Vulkan 6.201, 6.202 | §1, §8, map | E B65.4; `B65/LEVERS-RESULTS.md` before/after table |
| group sizes: busy b64 3.42–3.43 / 3.320 / 3.290 / 3.272; b65 5.944 / 5.822 / 5.772 / 5.763; quiet b64 3.22–3.28, b65 5.75–5.77; losses 4.6–6.5 / ~2 / 1.3 / 0.4 % and 3.1 / 1.1 / 0.4 / 0.0 %; +18 MiB; ×3.5 / ×7 margin, ~900 slices | §6.12, §8, map `group` | E B65.8, B65.10; `route.rs:19–25` comment |
| GTX 1060 CUDA 8.976 / 9.144 fs; 2,751 MiB; Vulkan fails at start | §5, §8, §9 | E B65.10 |
| memory: 3,752 / 3,770 MiB b64 Vulkan; 5,870 CUDA / 6,379 Vulkan b65; 65 lists 1.06 GB; 375 MB per-prefix arrays | §2, §5, map | E B65.10 table; `B65/LEVERS-RESULTS.md` step 2 and "The change" |
| wanc: 20.9 % of 10,892,331 roots; parents 2.83 → 1.73 ms/slice CUDA | §2, §6.9, map | `B65/LEVERS-RESULTS.md` |
| tops 2.57 → 2.22 (CUDA), 3.04 → 2.39 (Vulkan) ms/slice; compute-bound `wtops1` | map `t1`, §9 | `B65/LEVERS-RESULTS.md` step 1 |
| b65 CUDA stops at f503a13c: tops+parents 3.941, +main 18.30, +expansion 22.70, slice 22.86 ms → main 14.36 (63 %), expansion 4.40, rest 0.16; tops+parents 17 % → bound ×1.21 | §3, §9, map `route` | `B65/FIXES-NOTES.md` "Where it is" and cost table; my arithmetic (judged) |
| expansion 4.40 ms/slice CUDA; lookup patch −12.5 % of stage, −2.3 % field CUDA, −0.26 % Vulkan, 0 Metal | §9, map `expand` | `B65/HOOKS-NOTES.md` step 2 |
| per-lane counts cost +0.3–0.4 % b64, nothing measurable b65 | §4 | `B65/HOOKS-NOTES.md` step 1 (see disagreement 1) |
| three of the split faults pass the old counts | §4 | `B65/FIXES-NOTES.md` "Faults that show…" |
| 128–130 slices compared between builds | §4 | `B65/HOOKS-NOTES.md` "Evidence…" (1) |
| ACO layout −17 % / −21 % modelled; +4 to +14.3 % on RTX 3060 | §6.13 | E B65.7, B65.9 |
| CI: 46141878365, 46141880493 (23823929); 71 shaders 0 flagged (87620a18); 16 jobs (c16d48e9) | §7, §9 | E B65.10, B65.6; `LINT/NOTES.md` §4 |
| M4 b65 field with sampled check 313 s (6abf5743) | §9 | `B65/HOOKS-NOTES.md` tests table |
| 19,109 insertions, 50 deletions, 29 files; 52 commits on 66305ada; file line counts | §8, §10 | my `git diff --shortstat/--numstat be9cc923 23823929`, `git rev-list --count 66305ada..23823929`, `wc -l` of `git show` |
| seven questions, the eighth withdrawn | §9 | `…/G2/PROPOSAL-B.md` §9 item 8 |
| 1.8–2.2× (b65 over b64 per admissible n, RTX 3060 / 3080) | §8 | my ratios: 5.759/3.265, 6.02/3.294 (B65.6), 3.290/1.769 and 3.468/1.600 (§8 rows); judged |

## 3. Disagreements found (listed, not resolved)

1. **Cost of the per-lane counts.** `B65/FIXES-NOTES.md` (2026-11-27) says "under 0.2 % of a field". That is one
   build without the emulation (`fx-noemul`): 6.0186/6.0256 fs at b65 and 3.2871 at b64. `B65/HOOKS-NOTES.md`
   (2026-11-28, 5 runs against 4) gives +0.3–0.4 % at base 64 narrow and −0.04 to +0.1 % at base 65. It calls the
   remainder "the counts … and noise". DESIGN quotes the later and larger figure.
2. **Base-65 gain on the RTX 3060.** The removed header said "5–6 % faster". B65.4 gives −6.3 % CUDA and −7.2 %
   Vulkan at `a7ea3890`. B65.5 gives −4.8 % and −6.3 % net at `f503a13c`, with the hooks. B65.6 against B65.4's
   baseline gives about −6.3 % and −7.1 %, across sessions. DESIGN quotes the two endpoints with their heads and no
   percentage.
3. **Base-64 peak memory.** 5.2 GB was measured on the RTX 3080 on 2026-11-19 (as DESIGN said); 3,752 MiB through
   Vulkan on the RTX 3060 at `6abf5743`. Different card, head and capacities; no source reconciles them. Both are
   stated.
4. **Base-65 share of machine time.** It is 73 % on the RX 9070 XT and 63 % on an RTX 3060 (`yield2.txt`). DESIGN
   used to say "73 % of the time" without a card; it is now qualified.
5. **Wide parent sharing.** The map said "estimated −0.4 ms per slice if built"; B65.4 measured −1.10 ms (CUDA)
   and −1.01 ms (Vulkan) on the RTX 3060. The old figure was an estimate (source and card not stated in the map)
   and has been replaced.
6. **The base-65 stage profile in the map** mixes two runs: the cumulative stops and the whole-slice time (22.86)
   come from separate runs in B65.5. The stops' "+expansion" 22.70 and the whole 22.86 differ by 0.16 ms, which I
   label "the rest".
7. `check_refs.py` reads `origin/main` as `fdbe07d3`, while the map names `974d7194` for the overlap lane. As in
   DOC/NOTES.md item 6, it is unchanged and its refs pass.

## 4. Unsure, or left

- **"Main kernel about 63 % of a base-65 slice"** is at `f503a13c`, which still had the split hooks in the main
  kernel's slab loop (+0.32 ms/slice there, B65.5). At the compiled-out head the share is probably a little lower.
  No stop profile at `6abf5743` exists in the sources.
- **The ×1.21 bound** (§3) is my arithmetic on the same stops (1 / (1 − 0.172)), labelled judged like the rest.
- **"No 64-lane hardware has run any code added after 2026-11-25"**: no source records a demoux window after
  2026-11-25 (B65.7, B65.9 and B65.10 each say the RX 9070 XT is still to be asked). I did not check demoux.
- **The 64-lane builds "only compiled"**: `MIDOUT_FORCE_W=64` compile-only on CUDA and Vulkan (FIXES-NOTES), plus
  the lint dump at width 64 in CI. That is all the sources show.
- **CI job count**: 16 jobs is recorded for `c16d48e9` (LINT.1); B65.10 records only "green" for `23823929`. DESIGN
  says "16 at `c16d48e9`".
- **Length**: 855 lines against 825 (+30). The additions (§4 counts, §6.12 groups, §7 tests, §8 rows, §9 items) were
  partly offset by cuts in §6.11, §7 Lean, §8 history, §5 and §9. Cutting more would have meant cutting measured
  rows.
- **The map was not rendered.** Node shapes are unchanged apart from one title one character longer ("queue slices,
  128 per group"). The added text is in panels, which scroll. JS parses. A visual check is left. `screenshots/` and
  `static/midout-overview.{svg,png}` were not regenerated (the overview still says "local coordinator", as noted on
  11-27, and draws no group size).
- I wrote nothing in DESIGN about the look-ahead design of `B65/AHEAD-DESIGN.md` beyond "the card idles once per
  group". It is only a pointer, since nothing of it was built.
- **Tooling:** nothing was denied.
