# Notes: DESIGN.md and the map re-based on `dd8d9188`, evidence brought to 2026-12-03 08:45 UTC

Brief: `DOC/BRIEF-7.md`. Started 08:46:51 UTC, finished 08:50:05 UTC (`date -u`; edits and render in between).
Files changed, all under `~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`,
`interactive/midout-map.html`, `README.md`, `tools/print_inline_refs.py` (`DOC_HEAD` and its docstring); the
renderer rewrote `screenshots/`. Code only read (`git show/diff/ls-remote`); no build, no code change, no push,
nothing on another machine.

**Checker, last lines:** `documented commit dd8d9188 | origin/main 4c4432fa` … **`127 refs, 0 bad`** (4 bad at
the start, 125 refs). **Renderer** (the podman command of BRIEF-6, 08:49:48–08:49:55 UTC): `nodes 45 bad panels []`,
five spotlights, phone width `[390, 390]`, last line **`errors []`**. Looked at `screenshots/map-top-dark@2x.png`:
the sub-title names `dd8d9188` and the four commits; the panel header reads "dev/mo-server dd8d9188".

## What changed

- **Refs.** Map: the four `client/src/midout_route.rs` refs moved by the new function (+28): `field_of` 686→714,
  `is_metal` 735→763, `no_panic_so_far` 670→698, `install_panic_hook` 656→684. Two added to the submission node:
  `stop_on_signal` 624, `end_by_signal` 660 (hence 127). DESIGN has no inline ref into that file; the other 120
  inline refs are into files `dd8d9188` does not touch (printed, 0 out of range). File table: `midout_route.rs`
  951 → 979 lines; client `Cargo.toml` +10/−1 → +11/−1 with `libc`.
- **Heads.** Preamble (four commits after `02b1916a`, each once), §11 branch paragraph (with `dd8d9188`'s size,
  3 files +36 −6; against main 51 files, 28,000/101), §9 size line, map sub-title, line-number note, data comment,
  `repoNote`; README.
- **How the client stops.** §6.11 stop rule and the map's submission panel: flush, default action, raise again
  (`end_by_signal`); shell 143/130; why (exit handlers let NVIDIA's Vulkan driver tear down under a device call).
- **§8:** CI at `f5a82640` (all pass but Metal and macOS-aarch64, cancelled); parity workflow on 03–07 with run
  ids; `dd8d9188` and 16–20 dispatched 08:45, not in. Database suite 365/0/52 at `dd8d9188`. New block "At
  `dd8d9188`, and on the final series": stop table before (branch 20 `56b2fc87`, and main) and after (`dd8d9188`),
  the driver's normal-end crash, CPU checks, real client on the RTX 3060 at 13/14/18, the M4 (tests at 07
  `cfa452c1` 47/0 and 20 52/0 by tree; fields at 13 `4954442a` and 18 `11f2a5c2`), per-branch checks. The old
  "superseded M4" bullet removed. §9: three rows of per-field seconds from 2026-12-03. §10: CI item, "No pull
  request is open", new driver-crash limitation, Metal item, "Smaller" 139 clause. §11: on the fork, unopened,
  push times; "local" gone; table kept.

## Possibly wrong, not changed

- §8's `02b1916a` 139 finding kept as written then, with a pointer to the explanation.
- §9 rows of 2026-12-03 are first-field-of-process times on a loaded host; not medians, labelled as such.
- §7 still says "as built at `02b1916a`" (server unchanged since).
- README's regenerate command still shows the older `docker run` form.
- Tooling: no write was declined.
