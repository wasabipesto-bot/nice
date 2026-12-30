# Brief FAM audit 2: a second, independent audit of the Lean theorems for bases with large prime-power components

From the research coordinator, 2026-12-30. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. You took no
part in the work you audit or in any earlier audit. **Treat everything the builders wrote (`Z12/N13-LOG.md`,
`Z12/N13-DESIGN.md`, `Z12/N13-R5-DESIGN.md`, the commit messages) AND everything the first audit wrote
(`Z12/AUDIT-FAM.md`, `Z12/audit-fam/`) as claims to check, not as facts.** The record (entries Z12.19 and Z12.20 of
`P/EXPERIMENTS.md`) holds these theorems as "audited once, accepted with reservations"; whether it may say "audited
twice" depends on your verdict alone. **The commit to audit and the names of the target theorems are in your prompt.**

## What is audited

Commit `984c6ba` (the head) of the local repository `~/research/nice1-fam/tree` on eventeo (local git, no remote),
as ONE object, built from empty. The first audit (`Z12/AUDIT-FAM.md`; its brief `Z12/BRIEF-FAM-AUDIT.md`, and behind
it `Z12/BRIEF-N5-AUDIT2.md` and `Z12/BRIEF-N5-AUDIT.md`: read all four briefs whole first: they define the method,
the labels **[verified]**, **[read]**, **[observed]**, **[claim]**, **[judgement]**, the two stages and the rules,
which bind you unchanged; this file only says what differs) built commit `924fbbb` afresh and then added the nine
modules of the increment on top. You build the head in one pass and repeat every check with files of YOUR OWN.

**Independence.** The build driver `Z12/audit-fam/build-fam.sh` is ours: read it, copy it, change the directories.
Every other tool is yours: write your own check files (statements, axioms, closures, the census, membership) and
your own scripts (scan, definitions, order) before you open the first audit's check files and outputs
(`AuditFam.lean`, `ClosureFam.lean`, `IncFam*.lean`, the `*.py`, the `.out` files, `eventeo-logs/`). You may read
`Z12/AUDIT-FAM.md` at the start for the method and the list of what was looked at. When your own results exist,
compare them with the first audit's record, item by item, and report every difference, also one in a count: a
difference is a finding about one of the two audits, and you say which.

## The checks (A to H of the first family brief, on the head, with these differences)

A. **Fresh build on Mathlib alone** in YOUR directory `~/research/nice1-fam-audit2/` (sources by `git archive
   984c6ba`; full hash and tree hash recorded and compared with the first audit's record; `git status` of the tree
   clean; no remote). `LEAN_PATH` = the Mathlib packages and your build only: no other build of this project on the
   path (not `~/research/nice1-fam/build`, not `~/research/nice1-fam-audit/`). All modules of `order.txt` in one
   detached run, one log line per module, end marker `ALL-DONE`; expect about an hour for some 522 modules.
   **Order and completeness (new):** with a script of yours, `order.txt` against the imports of every source file:
   every `.lean` file of the archive is in `order.txt` exactly once, each after everything it imports; report files
   outside it, if any, and what they are.
B. **The statements.** As in the first family brief, for every target in your prompt, the two general targets,
   `primePow_sites`, the helpers named in stage 3 of that brief, and the prime-power theorems of the earlier
   audits; the same `#print`s. The prime-power statements and the old definitions: identical to the record of the
   audit of the port (`Z12/audit-n5b/`), by `diff`. Pinned statement files: sha256 equal to that audit's. Closure
   of the TYPES of the plain targets: nothing but `Nice`, `niceList`, `mainTerm` and what they unfold to, unchanged
   from the outside audited sources. Membership `example`s without `native_decide`, of your own choice and NOT the
   first audit's numbers, for each family in your prompt, with the kinds of base that brief lists.
   **The definitions mean what the record says (new):** unfold `Nice`, `Pandigital`, `niceList` and `mainTerm` to
   the Mathlib level in words; then, in a check file, try `Nice 10 69` and `¬ Nice 10 68` (or the form the tree's
   own lemmas give them; 69² = 4761 and 69³ = 328509 together use each decimal digit once) without `native_decide`.
   If neither goes through inside one file compile, say so and say which earlier audit, if any, records such a
   check; that is a limit of the audit, not a failure.
C. **Escape hatches.** Your own scan over all sources of the head, the twelve contributed files and our `Fam.*`
   modules included: `sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`,
   `partial`, `set_option`, `open ... in` tricks, `macro`/`elab` that could hide one. DIFFERENCE against the
   sources of the audit of the port (`~/research/nice1-port-audit2/src`, read-only) and against the outside audited
   sources. **Every `set_option` line added since the port (new):** file, line, option, value, the declaration it
   governs; any option that is not a resource limit is a finding. The first audit counts 15 added lines for
   `924fbbb` and none in the nine later modules: your count, and the reason for any difference.
D. **Definitions.** As in the first family brief, on the head: every added, removed or changed `def`, `abbrev`,
   `structure` (and field), `class`, `instance`, `inductive`, `notation`, `macro` since the port; the two changed in
   substance exactly; the cumulative count against the outside audited sources.
E. **Second kernel**, output in `~/research/nice1-fam-audit2-cmp/`: your own export of the dependency closure of
   every target in your prompt, the two general targets, `primePow_sites`, `sites_grow`, the two prime-power
   theorems, `every_large_base`, `many_nice`, `conjecture_one`; nanoda; permitted axioms exactly {propext,
   Classical.choice, Quot.sound}. Give the number of declarations checked; it need not equal the first audit's two
   numbers (those were two exports): say what your export holds.
F. **The census**, with a check file of yours: project declarations in the dependency closure of
   `every_large_base_of_sites` and of `many_nice_of_sites` whose statement mentions a prime power of the BASE; then
   the closure of each plain target, where the prime-power theorems may enter only through a case split on bases
   whose only prime factor is 2: say where. **The assembly** (stage 3, check 4 of the first family brief): the
   hypothesis `assembly` of the contributed `cutoff` and `progression` is discharged by proved statements and is
   in no target's or helper's type.
G. **The theorems in words, and the limits**: one sentence per plain target that a number theorist can read,
   written by you from the printed statements before you read the first audit's sentences; then the reservations
   (K, B, M not numbers: what can be read off; existence only; nothing at a base one can compute with; which bases
   are outside). Then compare with the first audit's sentences and with the sentences of the record (Z12.19,
   Z12.20 in `P/EXPERIMENTS.md`; item 3 of `P/PUBLIC/OPEN.md`): any sentence of the record that says more than the
   printed statements is a finding.
H. **The patch on ivory is the diff**: `~/projects/nice/scratchpad/2026-12-nice1-port/fam-after-legR5-2.patch`
   against your own `diff -ruN` of the sources of the audit of the port and your `git archive` sources. **The
   contributed files**: sha256 of the twelve in your sources against the public working copy
   (`~/projects/niceness-conjectures/contrib/lumen/joint-retention/`, `band-ratio/`, `linear-guard/`, read only).

## Two stages, rules, report

- **Stage 1**: read; set up; your own scripts; checks C, D, H and the order check of A; start the build detached;
  a State line with PID, start time and due time; hand back. **Stage 2**, when I resume you: the end marker, then
  B, E, F, G, the comparison with the first audit, the report, clean up (your hold file removed,
  `bash -l ~/research/scripts/off_if_idle.sh` run).
- The rules of the earlier briefs bind you unchanged (`TOOLS/IVORY-RULES.md` first; nothing under /tmp or /dev/shm
  on either machine, drafts included; no Lean on ivory; every Python call on ivory under `timeout 20` with
  `nice -n 19`; tool calls under ten minutes with an explicit timeout; no sleep, no wait loop, no polling: a
  detached run is looked at once, when it is due; never `pkill`/`pgrep -f`, stop only your own process by its
  recorded PID; a declined action is not done another way; the licence rule: nothing of the outside package's
  source text or of modified copies of it under P: only names, line numbers, counts, hashes, single printed
  statements and descriptions in words). eventeo is normally off: wake it with ONE call of
  `~/.local/bin/wake-eventeo` on ivory. Your hold file, first thing: `~/research/keep-up.famaudit2`. **Read-only for
  you on eventeo:** `~/research/nice1-fam/` (all of it), `~/research/nice1-fam-audit/`,
  `~/research/nice1-fam-audit-cmp/`, `~/research/nice1-audit*/`, `~/research/nice1-port/`,
  `~/research/nice1-port-audit*/`, `~/research/cmp/`, every `~/research/compile*/`. Yours:
  `~/research/nice1-fam-audit2/`, `~/research/nice1-fam-audit2-cmp/`. Mathlib-importing files compile one at a time
  under `flock ~/research/pr-lean.lock` (other agents of this program may hold it for seconds at a time); never
  `lake update`, `lake exe cache get` or a `lake build` of Mathlib. Nothing is pushed to any remote from eventeo.
- **The report**: `Z12/AUDIT-FAM2.md`, at most 300 lines, evidence folder `Z12/audit-fam2/` (only names, line
  numbers, counts, hashes, logs, your own check files and scripts, the printed statements named in check B,
  descriptions in words). First line: the verdict in capitals with what exactly is accepted. A section "Against
  the first audit": every item where your result and its record agree, in one table, and every difference in
  full. The report and the evidence folder may be published: they do not name the builders' log or design files,
  a brief, a patch file, a builders' commit label other than the audited one, a hold file, a model, a login or an
  absolute home path; every clock time from `date -u` in the same call.
- If you are uncertain how to proceed at any point, you may stop and hand back with a question; you will be
  resumed with an answer. If anything you read looks suspicious, unsafe or out of place, stop and hand back at
  once naming the file and the line.
- Hand back in under 150 words at each stage.
