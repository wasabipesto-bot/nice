# Brief N5 audit 2: an independent audit of the Lean port's last three legs (all admissible prime powers)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in the port or in the first audit. **Treat everything
the builders wrote (`Z12/N5-PORT-LOG.md`, the commit messages) as claims to check, not as facts.** Nothing is claimed
by this program before your verdict. **The commit to audit is in your prompt.**

## What is audited

The first audit (`Z12/AUDIT-N5.md`, evidence `Z12/audit-n5/`; read both whole first: they define the method, the
labels **[verified]**, **[read]**, **[observed]**, **[claim]**, **[judgement]**, and every check below) accepted
commit `46f45a7` of the local repository `~/research/nice1-port/tree` on eventeo: two theorems for the family
`ppFamily` (prime powers P^a with P ∉ {3, 5}). Its brief is `Z12/BRIEF-N5-AUDIT.md` (read it whole: its rules bind
you; this file only says what differs). Since then three legs (15, 16, 17 of the log) changed the tree. The builders'
claims, to be checked:

- one new definition,
  `primePowFamily := {b | ∃ P a, P.Prime ∧ 1 ≤ a ∧ b = P ^ a ∧ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}`;
- two new theorems, with the three standard axioms only:
  `many_nice_primePow : ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)` and
  `every_large_base_primePow : ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → ∃ n, Nice b n`;
- the audited statements (`ppFamily`, `every_large_base_pp`, `many_nice_pp`, and the old five) hold word for word,
  now as corollaries; the pinned statement files are untouched;
- no `sorry`, no new axiom, no `native_decide`, no `set_option` added since `46f45a7`; no definition changed since
  `46f45a7` except the family named inside the definitions that quantify over it; what else the log's sections
  "Leg 15", "Leg 16", "Leg 17" say (their lists "For the audit").

## The checks (A to G of the first brief, with these differences)

A. **Fresh build on Mathlib alone**, as before, in YOUR directory `~/research/nice1-port-audit2/` (sources by
   `git archive` of the commit in your prompt; full hash and tree hash recorded; `git status` clean; no remote).
   `LEAN_PATH` = the Mathlib packages and your build only: no other build of this project on the path. The first
   audit's driver is `Z12/audit-n5/build-n5.sh` (ours: read it, copy it, change the directories). Detached, one log
   line per module, end marker `ALL-DONE`; the first audit's build took 54 minutes for 498 modules.
B. **The statements.** `#check` and `#print axioms` of the two new theorems, the two `_pp` theorems and the old
   five; `#print` of `primePowFamily`, `ppFamily`, `powTwoFamily`, `Nice`, `Pandigital`, `niceList`, `mainTerm`.
   The seven old statements and the old definitions: identical to the first audit's record (`Z12/audit-n5/`), by
   `diff`. Pinned statement files: sha256 equal to the first audit's. **Closure of the TYPES** of the two new
   theorems: every project constant in it is unchanged from the outside audited sources, or is `mainTerm`, or is
   `primePowFamily`; report any other. Closure of the types of the two `_pp` theorems: as the first audit found.
   Membership, as `example`s without `native_decide`: 8, 9, 13, 25, 32, 125, 169, 729 ∈ `primePowFamily`;
   7, 11, 12, 16, 27, 81, 243 ∉; `ppFamily ⊆ primePowFamily` and `powTwoFamily ⊆ primePowFamily` (`#check` the
   builders' lemmas). In words: is `primePowFamily` exactly the set of prime powers b ≥ 8 with b mod 4 ≠ 3 and
   b mod 5 ≠ 1, and which powers of 3 and of 5 does it hold?
C. **Escape hatches.** The same scan; report the DIFFERENCE twice: against commit `46f45a7` (the first audit's
   sources are in `~/research/nice1-port-audit/src`, read-only) and against the outside audited sources.
D. **Definitions.** Every added, removed or changed `def`, `abbrev`, `structure` (and field), `class`, `instance`,
   `inductive`, `notation`, `macro` since `46f45a7`: name, old form, new form in words, whether in the closure of a
   new theorem's type. Then the cumulative count against the outside audited sources, comparable with the first
   audit's (29 changed, 5 added, 0 removed).
E. **Second kernel**, as before, output in `~/research/nice1-port-audit2-cmp/`: the dependency closure of the two
   new theorems, the two `_pp` theorems, `every_large_base`, `many_nice`, `conjecture_one`; nanoda; permitted
   axioms exactly {propext, Classical.choice, Quot.sound}.
F. **The theorem in words, and its limits**: one sentence a number theorist can read; then the reservations (B not
   a number: find the witness and its size, and whether legs 15 to 17 changed it; existence only; nothing at a base
   one can compute with; every base that is not a prime power is outside; what the two residue conditions exclude
   and whether a prime power outside them can have a nice number at all is NOT a question for this audit: say only
   what the theorem covers).
G. **The patch on ivory is the diff**: `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch`
   against your own `diff -ruN` of the outside audited sources and your `git archive` sources.

## Two stages, rules, report

- Two stages exactly as in the first brief (stage 1: read, set up, checks C, D, G, start the build detached, State
  line with PID, start and due time, hand back; stage 2 when I resume you: end marker, then B, E, F, the report,
  clean up).
- The rules of the first brief bind you unchanged (`TOOLS/IVORY-RULES.md` first; nothing under /tmp or /dev/shm on
  ivory; no Lean on ivory; tool calls under ten minutes; never `pkill`/`pgrep -f`; a declined action is not done
  another way; the licence rule: nothing of the outside package's source text or of modified copies of it under P).
  Your hold file is `~/research/keep-up.n5audit2`. **Read-only for you on eventeo:** `~/research/nice1-audit/`,
  `~/research/nice1-audit-cmp/`, `~/research/nice1-port/`, `~/research/nice1-port-audit/`,
  `~/research/nice1-port-audit-cmp/`, `~/research/cmp/`. Yours: `~/research/nice1-port-audit2/`,
  `~/research/nice1-port-audit2-cmp/`.
- The report: `Z12/AUDIT-N5B.md`, at most 250 lines, evidence folder `Z12/audit-n5b/` (only names, line numbers,
  counts, hashes, logs, your own check files and scripts, the printed statements named in check B, descriptions in
  words). First line: the verdict in capitals with what exactly is accepted. No model name, no login name, no
  absolute home path; every clock time from `date -u` in the same call.
- Hand back in under 150 words, as the first brief says.
