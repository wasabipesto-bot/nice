# Brief N5 audit: an independent audit of the Lean port of the outside existence proof to prime powers

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in the port. **Treat everything the builders wrote
(`Z12/N5-PORT-LOG.md`, `Z12/N5-PORT-DESIGN.md`, the commit messages) as claims to check, not as facts.** Nothing is
claimed by this program before your verdict.

## What is audited

The outside Lean package that proves conjecture 1 (bases b = 2^k) was audited here on 2026-12-24: `Z12/AUDIT-LEAN.md`
(read it first: it defines the method, the labels **[verified]**, **[read]**, **[observed]**, **[claim]**,
**[judgement]**, and the second kernel of its §8; its evidence is `Z12/audit-lean/`, its build is
`~/research/nice1-audit/` on eventeo). Since then fourteen legs generalised that package in place to prime-power
bases. The result is a LOCAL git repository on eventeo, `~/research/nice1-port/tree`, at commit `46f45a7` ("after leg
14"); the cumulative patch against the audited sources is on ivory, in the unsynced folder
`~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg14.patch` (373,042 bytes, 115 files by the builders'
count). The builders' claims, to be checked:

- two new theorems, with the three standard axioms only:
  `many_nice_pp : ∃ B : ℕ, ∀ b ∈ ppFamily, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)` and
  `every_large_base_pp : ∃ B : ℕ, ∀ b ∈ ppFamily, B ≤ b → ∃ n, Nice b n`;
- `ppFamily := {b | ∃ P a, P.Prime ∧ P ≠ 3 ∧ P ≠ 5 ∧ 1 ≤ a ∧ b = P ^ a ∧ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}` is the only
  definition added to what the statements mention; the pinned statement files (the definitions of a nice number, of
  the counts and of the conjecture) are untouched;
- the old theorems (`every_large_base`, `many_nice`, `eventual_bounds`, `finite_bounds`, `conjecture_one`) still
  hold word for word, now as corollaries;
- no `sorry`, no new axiom, no `native_decide`; one added `set_option exponentiation.threshold 512` (on
  `span_bounds`, leg 11); one new definition inside proofs, `rootBlock` (leg 11, replacing the use of `bandBlock`
  where b is not a power of two); three definitions changed ("split by target"): `Discrepancy`, `Mixing`,
  `FixedError` now read "∀ t, (t = none ∨ Even b) → …"; structure fields with the prime 2 built in were generalised
  (legs 2 to 7, listed in the log).

## The checks

A. **A fresh build that depends on nothing but Mathlib.** On eventeo make `~/research/nice1-port-audit/`: sources by
   `git -C ~/research/nice1-port/tree archive 46f45a7 | tar -x -C ~/research/nice1-port-audit/src` (record the commit's
   full hash and tree hash; `git status` clean; `git remote -v` empty), an empty `build/`, and a driver of your own
   modelled on OURS of the earlier audit (`Z12/audit-lean/build-nice1.sh`, `batch.sh`: read them). `LEAN_PATH` = the
   Mathlib packages (the earlier audit's `leanpath.txt`) and YOUR build only: neither the earlier audit's build nor
   the fork's build may be on the path, so that every module of the tree is compiled here from the committed
   sources. Every module in dependency order, each compile under `flock ~/research/pr-lean.lock`, `nice -n 10`, a
   `timeout`, the memory cap the earlier driver used. The run is DETACHED (`nohup … &`), writes one log line per
   module (time from `date -u`, module, exit code, seconds, warnings) and an end marker `ALL-DONE` with the count of
   failures; record its PID and start time. The earlier audit's build took 1 h 46 min for 496 modules. Then hand
   back (see "Two stages"). Never `lake update`, `lake exe cache get`, `lake build`.
B. **The statements.** A check file of your own, compiled against the fresh build: `#check` and `#print axioms` of
   the two new theorems, of the five old ones, and `#print` of `ppFamily`, `powTwoFamily`, `Nice`, `Pandigital`,
   `niceList`, `mainTerm` (use the real names and namespaces you find). Compare the old five and the printed
   definitions with the earlier audit's record (`Z12/audit-lean/`: the axiom lists and the statement records; §§0 to
   2 of `AUDIT-LEAN.md`): identical or not, by `diff`. The pinned statement files: sha256 in your sources against
   the earlier audit's sources. **The closure of the TYPES** of the two new theorems (the constants a statement
   mentions, transitively through the definitions it unfolds to; the earlier audit's `ClosureR3.lean` shows one way):
   every project constant in it is either unchanged from the audited sources or is `ppFamily`; report any other.
   Membership, as `example`s proved without `native_decide` (if one does not go through quickly, say so and move
   on): 8, 13, 17, 32, 169 ∈ `ppFamily`; 7, 9, 11, 16, 25, 27 ∉ `ppFamily`; `powTwoFamily ⊆ ppFamily` (the
   builders' `powTwo_mem_pp`: `#check` it).
C. **Escape hatches.** Scan the patch's added lines AND the fresh tree for: sorry, admit, axiom, native_decide,
   unsafe, implemented_by, extern, opaque, partial, csimp, #eval, run_cmd, elab, macro, syntax, initialize,
   set_option, `debug.`, `bootstrap.`, `decide := true`, `Lean.ofReduceBool`, `Lean.trustCompiler`. Make the same
   scan of the audited sources and report only the DIFFERENCE: every added or changed occurrence with file,
   declaration and what it does (an option that only raises a limit, such as `maxHeartbeats`,
   `exponentiation.threshold`, `maxRecDepth`, cannot make a false statement provable: say which kind each is). The
   compile logs: the number of "declaration uses 'sorry'" lines must be 0.
D. **What the patch changes in definitions.** From the patch: every added, removed or changed `def`, `abbrev`,
   `structure` (and field), `class`, `instance`, `inductive`, `notation`, `macro`: name, the old form and the new
   form in words, and whether the constant lies in the closure of a new theorem's TYPE (check B) or only in proofs.
   Changes in proofs and in the hypotheses of lemmas need no reading: the kernel checks them.
E. **Second kernel**, as §8 of `AUDIT-LEAN.md` (script `Z12/audit-lean/run-cmp.sh` is ours; the tools are listed in
   `~/research/cmp/TOOLS.txt` on eventeo and are read-only; install nothing): export from the FRESH build the
   dependency closure of the two new theorems, the old `every_large_base`, `many_nice` and `conjecture_one`, the
   Mathlib and core part included; check it with nanoda, permitted axioms exactly {propext, Classical.choice,
   Quot.sound}. Output in `~/research/nice1-port-audit-cmp/`. Record the export's size and sha256, the line "Checked N
   declarations with no errors" or the error, and the statements it prints. Under the lock, memory cap 11 GiB.
F. **The theorem in words, and its limits.** One sentence a number theorist can read. Then the reservations, as in
   the earlier audit: B is not a number (find the witness the proof builds and its size); which bases are in
   `ppFamily` and which are not (P = 3, P = 5, b ≡ 3 mod 4, b ≡ 1 mod 5, b < 8, and every base that is not a prime
   power); existence only, no n constructed or bounded; nothing at any base one can compute with. Which admissible
   prime powers (b mod 5 ≠ 1, b mod 4 ≠ 3) are NOT covered: say exactly (powers of 3 and of 5 with those residues).
G. **The patch on ivory is the diff.** `diff -ruN` of the audited sources against your `git archive` sources, made
   on eventeo, compared with the patch file on ivory by sha256 or by a diff of the two (file count, line counts).

## Two stages

1. **Now:** read; set up; checks C, D, G (they need no build); start the fresh build detached; write the State
   line of your report with the PID, the start time and the due time; hand back.
2. **When I resume you** (one look when the build is due): read the end marker; if a module failed, report it first
   with its error; then checks B, E, F, the report, and clean up (your hold file removed,
   `bash -l ~/research/scripts/off_if_idle.sh`).

## Rules (binding)

- `TOOLS/IVORY-RULES.md` first, whole. Nothing under `/tmp` or `/dev/shm` on ivory, drafts included. No Lean, lake,
  cargo or npm on ivory. Every tool call under ten minutes with an explicit timeout; no foreground sleep, no
  waiting loop, no status polling. Never `pkill`, never `pgrep -f`; stop only a process of your own by its recorded
  PID. An action the harness declines is not done another way: say so in your hand-back.
- eventeo: `ssh claude@eventeo`, only under `/home/claude`, no sudo; normally off: wake it from ivory with
  `~/.local/bin/wake-eventeo` (one call). Your hold file is `~/research/keep-up.n5audit` (create it first; it must
  exist while your build runs; do not name, read or touch other jobs' hold files). **Read-only for you:**
  `~/research/nice1-audit/`, `~/research/nice1-audit-cmp/`, `~/research/nice1-port/` (you take a `git archive` and
  read; you change nothing there), `~/research/cmp/`. Your own directories: `~/research/nice1-port-audit/`,
  `~/research/nice1-port-audit-cmp/`. Nothing is pushed to any git remote from eventeo.
- **The outside package states no licence. Its source text, and modified copies of it, exist only on eventeo and in
  the unsynced folder `~/projects/nice/scratchpad/2026-12-nice1-port/` on ivory. NOTHING of it goes under P:** no
  source file, no patch, no hunk, no excerpt of a proof. Under P (your evidence folder `Z12/audit-n5/` and your
  report) go only: declaration NAMES, file names and line numbers, counts, hashes, logs of compiles and scans that
  quote at most the matched keyword's line number, your own check files and scripts, the printed STATEMENTS of the
  theorems and of the definitions named in check B, and descriptions of changes in words. If you need a working
  copy of source text on ivory, it goes into the unsynced folder under `audit/`.
- The report: `Z12/AUDIT-N5.md`, at most 250 lines. First line: the verdict in capitals (ACCEPTED / ACCEPTED WITH
  RESERVATIONS / NOT ACCEPTED, with what exactly is accepted: the theorem names, the commit, the toolchain, the
  axioms, the second kernel's count). Then a State line (true at every hand-back), the theorem in one sentence,
  the reservations, and one section per check with the labels of `AUDIT-LEAN.md`. No model name, no login name, no
  absolute home path (write `~/research/…`); every clock time from `date -u` in the same call.
- Hand back in under 150 words: stage 1: what C, D, G found, the build's PID, start and due time; stage 2: the
  verdict, the second kernel's line, the reservations in one sentence each, anything not done.
