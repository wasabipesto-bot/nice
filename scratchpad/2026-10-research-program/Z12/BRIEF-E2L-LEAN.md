# Brief E2L-LEAN (2027-01-01): the Lean theorem "for b = 2ℓ: two named hypotheses imply a nice number in every large base", two new leaf modules on the family tree

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. Plan
line 5 (E2L) of `PLAN-2026-12-27.md`. One leg: 45 to 75 minutes. **Your log: `Z12/E2L-LEAN-LOG.md`** (at most 60
lines; its first line, the state, kept current from the first quarter of an hour on); your files on ivory:
`Z12/e2l/` (outputs of check files, your own scripts; no Lean source of the modules, see Licence); on eventeo:
`~/research/nice1-fam/side/E2L/`. You edit nothing else.

## Where the work stands

The generalised existence proof has its family of bases as a parameter (`BaseFamily`) and four hypotheses as the
fields of `Sites Φ` (`Z12/N13-LOG.md`: read it whole, it is the map of what exists; `Z12/N13-DESIGN.md` §5 for the
build). The tree at local commit `984c6ba` of `~/research/nice1-fam/tree` on eventeo compiles (522 modules) and was
audited twice. At b = 2ℓ two of the four fields hold for every family (`bandSite_any`, `upperSite_any`); the
`bridge` field is false there and the compiled transfer predicate cannot be supplied there.

Two theorems on paper replace them (not yours to prove or to judge): the sparse comparison for one common phased
character at a small budget, and the low transfer in a weighted form. A reading leg (`Z12/S2L-C1-CHAIN.md`, read
it whole: §Q1, §Q2, §Q3 row 14 to 16, §Q5) worked out the restated chain and wrote draft statements, not
compiled: `~/projects/nice/scratchpad/2026-12-nice1-port/s2l-c1-statements.md`. An author leg then wrote the
proofs on paper (`Z12/S2L-E1-EXISTENCE.md`, not yet refereed: Part 3 for the consumer at a budget, Part 4 for the
exterior, Part 5 for the assembly); it confirms the draft statements and proves that the compiled transfer
predicate is false at b = 2ℓ for every rate N ≥ 1.

## The target

In two NEW leaf modules, with no existing module changed:

- `Fam.Common`: `CommonComparison`, `sparseWeight`, `near_bound_budget`, `sparseWeight_le`,
  `common_of_split_budget`, `CommonEstimateAt`, `common_of_character_budget`, `discrepancy_of_original_budget`,
  `commonAt_of_sparse`.
- `Fam.TwoEll`: `LowTransferBound`; the copies of the exterior chain that take the bound of the step h₁ as a
  hypothesis in place of the transfer rate (`independent_bound_h1`, `exterior_h1`, `exterior_bound_h1`,
  `exteriorSite_h1`); `SitesC` with `sitesC_of_sites`, `every_large_base_of_sitesC`, `many_nice_of_sitesC`; the
  family `F2` (b = 2ℓ, ℓ an odd prime, ℓ % 5 ≠ 3, 8 ≤ b) with its fields proved; `CommonField`; and

```lean
theorem every_large_base_F2 (hC : CommonField F2) (hL : Low.LowTransferBound F2) :
    ∃ B, ∀ b ∈ F2, B ≤ b → ∃ n, Nice b n
theorem many_nice_F2 (hC : CommonField F2) (hL : Low.LowTransferBound F2) :
    ∃ B, ∀ b ∈ F2, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)
```

  with the start at depths 974 to 1152 supplied inside the proof from the compiled start lemma for a large odd
  component at q = ℓ, and the band and upper fields from the two `_any` theorems.

The statements of the draft are binding in substance: the two hypotheses must stay what the paper theorems
prove. You may change a name, an implicit argument or the form of a bound only if the compiled text forces it,
and every such change goes into your log with the reason. You may NOT strengthen `CommonField` or
`LowTransferBound` (more tests, a better rate, a wider range, a smaller bound) to make a proof go through: if the
chain needs more than the draft's hypotheses give, that is stop rule (i).

## Checks that must be in the leg

1. **Regression, so that the new chain is not vacuous:** `sitesC_of_sites` compiles, and through it the
   prime-power target is re-derived from `SitesC` (one `example` using `primePow_sites`).
2. **The shape of `LowTransferBound`:** if it costs at most about 60 lines, a lemma that derives
   `LowTransferBound Φ` from the compiled transfer rate in the form the compiled `independent_bound` uses it
   (so that the new hypothesis is exactly what the compiled proof establishes where it can). If it costs more,
   say what is in the way.
3. **A check file**, run once at the end, its output copied to `Z12/e2l/`: `#print axioms` of the two targets and
   of `every_large_base_of_sitesC`, `sitesC_of_sites`, `exteriorSite_h1`, `common_of_character_budget`
   (expected: propext, Classical.choice, Quot.sound and nothing else); `#print` of `CommonField`,
   `Low.LowTransferBound`, `Contour.CommonComparison`, `Circle.CommonEstimateAt`, `F2`, `SitesC`; the `#check`
   of the two targets; and the closure census of `every_large_base_F2` (the method of the earlier census legs,
   see the log): the number of constants, and that neither the prime-power field of the family nor `Sites.bridge`
   nor the transfer-rate predicate occurs in it.
4. No `sorry`, no new `axiom`, no `native_decide`, no `unsafe`, no `implemented_by`; no raised `maxHeartbeats`
   except where the copied proof already raises it (say where).

## Stop rules (written before the leg)

Hand back at once, reason in the first sentence, if:

- (i) a restated statement is false or cannot be proved as drafted, or the chain needs more from `CommonField`
  or `LowTransferBound` than the draft states: write the declaration, what fails, and the smallest correct
  statement you can see (this is kill criterion K14/K11 of the plan: the coordinator decides);
- (ii) an existing module would have to change;
- (iii) seventy-five minutes into the leg `Fam.Common` does not compile; or `Fam.Common` compiles and forty more
  minutes do not bring `Fam.TwoEll` to compile: hand back with what compiles and what is left.

## Rules (binding)

- `TOOLS/IVORY-RULES.md` (read it whole first): ivory for reading and writing only; no lake, lean, cargo or npm
  on ivory; Python on ivory only under `timeout 20` and only if it ends in a few seconds; nothing under `/tmp` or
  `/dev/shm` on either machine, drafts included; every tool call under ten minutes with an explicit timeout; no
  sleep, no wait loop, no polling.
- eventeo: `ssh claude@eventeo`; normally off: wake it from ivory with `~/.local/bin/wake-eventeo`, one call.
  Your hold file is `~/research/keep-up.e2l` (create it first, remove it last, then run
  `bash -l ~/research/scripts/off_if_idle.sh`, which leaves the machine on while another hold file exists). You
  write only inside `~/research/nice1-fam/side/E2L/`. READ-ONLY: everything else under `~/research/`, in
  particular `~/research/nice1-fam/tree/`, `build/`, `base/`; the audit folders are not even read. Other hold
  files and other people's folders and processes there are not yours: do not touch, read or name them.
  Your modules compile against the tree's build read-only, as the pilot of the R5 design did (its report and the
  log say how); each compile in a call of its own, in the foreground, under `flock ~/research/pr-lean.lock`, at
  `nice -n 10`, with a timeout under ten minutes. NEVER `lake update`, `lake exe cache get`, `lake build`. No
  commit and no patch in `tree/`. Nothing is pushed to any git remote from eventeo.
- **Licence.** The outside package states no licence, and your modules restate parts of its text. They exist
  ONLY on eventeo (your side folder) and on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/work/e2l/`
  (not synced; copy them there at the end and compare sha256). NEVER under P: in your log and in `Z12/e2l/` only
  declaration names, single statements with their names, the check file's output, descriptions, your own scripts.
- Clock times only from `date -u` in the same call. No AI model name, login name or absolute home path in any
  file. Never `pkill` or `pgrep -f`; stop only processes you started, by their recorded PID. An action the
  harness declines is not done by another route: say so.
- Claim nothing beyond what compiled. The two hypotheses are on paper; the theorem you compile is conditional on
  them, and your log says so in its first lines. Nothing about existence at b = 2ℓ is claimed.

## Hand back

One message, full sentences, under 300 words: the stop rules first; what compiles (modules, lines, compile
seconds, failures); the two targets as printed; every deviation from the draft statements with its reason; the
three checks; the state of eventeo (your hold file removed, the off script's answer); where the sources are;
your slips.
