# Brief N13-R5: design of the machine check for bases whose prime-power components are above a constant

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. **Your report:
`Z12/N13-R5-DESIGN.md`** (at most 200 lines; keep its first lines, the state, current from the first quarter of an
hour on); your files on ivory: `Z12/n13/R5/`; on eventeo: `~/research/nice1-fam/side/R5/`. You edit nothing else. One
leg: about an hour.

## Where the work stands

The generalised existence proof has its family of bases as a parameter (`BaseFamily`) and four hypotheses as the
fields of `Sites Φ`; the log `Z12/N13-LOG.md` (read it whole: it is the map of what exists) records eleven legs. At
the local commit `924fbbb` of `~/research/nice1-fam/tree` on eventeo the tree compiles and gives, not yet audited
(an independent audit is running on that commit; do not disturb it, see the rules):

- `bandSite_any` and `upperSite_any`: two of the four fields for EVERY family;
- `bridge_field_comp` (the clearing: every prime t of b with b ≤ (t^v)^κ, κ ≤ 40) and `exteriorSite_of_start` (the
  low start and the transfer: every whole component with b ≤ (t^v)^10, and an odd prime factor): the other two;
- hence `every_large_base_comp`: every large admissible b all of whose whole components are at least b^(1/10).

A contributed argument on paper (entry Z12.18 of `EXPERIMENTS.md`;
`~/projects/niceness-conjectures/contrib/lumen/linear-guard/`, read only: `NOTES.md` and the Lean files `Guard`,
`Clearing`, `Components`, `Transfer`, `Family`, which compile unmodified against our Lean and Mathlib:
`contrib-checks/compile-2026-12-27d/REPORT.md` gives every statement; the two check reports
`contrib-checks/pr202/CHECK-A.md`, `CHECK-B.md` say exactly what is proved, what is conditional and which wirings
are described and not compiled) claims the same for every admissible b ≥ N all of whose whole components are at
least a CONSTANT K. That family contains every multiple of a fixed M, so it has positive lower density. It is the
target of this stage, **R5**:

```lean
theorem every_large_base_const : ∃ K B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n      -- and the count form
```

With two fields free, R5 is two wirings: (1) the clearing at components of constant size (the contributed
`allCuts`, with the alternative "b ≤ P^40 or e^(4C/η) ≤ P" per prime) into the general forms of leg B1, which take
the cleared property as a hypothesis; (2) the transfer by weighted drift (the contributed `step`, `drift`,
`weighted`, the start `start`, the divisor bound `tv`) in place of `high_first` inside `independent_bound`, through
the general forms of legs B3b, B4, B2 (`ActiveCount`, `TransferRate`, `LowScale`), where the present rate needs
b ≤ (q^e)^10.

## Kill criterion (written before the leg)

R5 is NOT started, and your hand-back says so in its first sentence, if one of these holds.

- (a) A step of the contributed argument needs a declaration of the package restated that neither check report
  lists and for which the notes give no replacement: name the declaration and the missing statement.
- (b) The weighted drift cannot replace `high_first` without changing a definition in the closure of a target's
  TYPE, or without restating more than about 40 declarations of the transfer chain.
- (c) A statement of the notes that the wiring needs is false or unprovable as written (say which, with the
  smallest correct statement you can see).
- (d) The work is more than twelve legs of the size the log shows (150 to 350 proof lines each).
- (e) The pilot of step 4 does not compile after two attempts for a reason that is not a typo.

## What to do

1. Read `TOOLS/IVORY-RULES.md` (whole), `Z12/BRIEF-N13-LEG.md` (the rules the legs work under; your legs will be
   run under it), the log, `Z12/N13-B0-READING.md` (how the prime enters the transfer chain), the contributed notes
   and Lean statements, the two check reports (their lists of conditions are your checklist).
2. Read in the tree (eventeo; sources are there only) the present general forms of the clearing and of the
   transfer chain and the old `high_first`, `independent_bound`, `exterior`, `inventory_start`: for each, what its
   hypothesis on the base is NOW and what the constant-size case needs instead.
3. **The design**: (i) the statements, in Lean, of the general forms that change or are added, in import order,
   each with its source in the notes and the contributed lemma it consumes (and the adapter, if the shapes
   differ: naturals against integers and reals, `Cleared` of the contribution against `Cleared`/`ClearedCuts` of
   leg B1, the contributed `loss` against the package's per-step bound); (ii) the two site corollaries for the
   constant-size family, with their exact hypotheses, and the family `FConst`; (iii) where the constants K and
   C₀, η come from and whether K can be stated explicitly in the target (the notes say K ≥ max(2^200, e^(4C₀/η)));
   (iv) the legs: one row each (modules, restated declarations, new lemmas, estimated lines, recompile set and
   seconds from the log's figures), which can run side by side, the total; (v) everything in the check reports'
   lists of conditions, each marked: compiled already (where), served by a leg (which), or still open (then R5
   proves less: say exactly what).
4. **A pilot** (at most six compiles in all): in `~/research/nice1-fam/side/R5/`, your own file(s) compiled
   against the tree's build READ-ONLY (never write into `tree/` or `build/`; no commit, no patch), testing the
   one choice of the design you trust least (for example the adapter between the two `Cleared` predicates, or the
   statement of the transfer rate under the weighted drift). Each compile in a call of its own, in the
   foreground, under `flock ~/research/pr-lean.lock`, `nice -n 10`, with a timeout under ten minutes. The audit's
   build holds that lock module by module: you wait your turn inside `flock`, you do not look at the audit's
   directories or processes.

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: ivory for reading and writing only; no lake, lean, cargo or npm on ivory; Python on ivory
  only under `timeout 20` and only if it ends in a few seconds (edits included); nothing under `/tmp` or `/dev/shm`
  on either machine, drafts included; every tool call under ten minutes with an explicit timeout; no sleep, no wait
  loop, no polling. On eventeo (`ssh claude@eventeo`; it is on while the audit runs; if it is off, wake it from
  ivory with `~/.local/bin/wake-eventeo`, one call) your hold file is `~/research/keep-up.n13r5`; you write only
  inside `~/research/nice1-fam/side/R5/`. READ-ONLY: everything else under `~/research/`, in particular
  `~/research/nice1-fam/tree/`, `build/`, `base/`, and `~/research/nice1-fam-audit*/` (not even read). NEVER
  `lake update`, `lake exe cache get`, `lake build`. Nothing is pushed to any git remote from eventeo. When done:
  remove your hold file, run `bash -l ~/research/scripts/off_if_idle.sh` (it will leave the machine on while the
  audit's hold file exists).
- **Licence.** The outside package states no licence. Modified copies of its files exist ONLY on eventeo and on
  ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/` (not synced). NEVER under P: in your report and in
  `Z12/n13/R5/` only declaration names, single statements quoted with their names, descriptions of changes, your
  own files.
- Contributed scripts are read, not run. Clock times only from `date -u` in the same call. No AI model name, login
  name or absolute home path in any file. Never `pkill` or `pgrep -f`. An action the harness declines is not done
  by another route: say so (if it declines the write of your report, return the report as text).
- This is a design: claim nothing as proved beyond what compiled in the pilot; the contributed argument is on
  paper and conditional, and nothing in the tree is audited yet.

## Hand back

One message, full sentences, under 300 words: the verdict against the kill criterion first; the two wirings in
two sentences each; the number of legs with lines and wall time; what R5 would prove exactly (the target as you
would state it, and whether K is explicit); every condition of the check reports that stays open; the pilot's
result; the state of eventeo; your slips.
