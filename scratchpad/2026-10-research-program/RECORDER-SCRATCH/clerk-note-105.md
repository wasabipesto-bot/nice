# Clerk note for recorder round 105 (2026-12-24; plan `PLAN-2026-12-23.md`)

A short round, because the public status must not lag: **conjectures 1 and 2 were settled ELSEWHERE.** Rounds
103 and 104 are published (`acf0fb2`, 04:14 UTC) and synced (`b6d639a7`, 04:15 UTC). Read the plan's "State"
entries from 04:15 UTC on. Nothing below is ours; nothing below has been read in full or audited here yet.

## The facts (sources: the conjectures' author's repository `danstoyell/nice_numbers_research` at commit
`df752abec56968393ce0c07ad56ade17a4b13774`, cloned unmodified in `Z12/src-df752ab/`: read
`conjectures/README.md` (its first screen: "Settled so far"), `conjectures/submissions/1-perfperfperf/README.md`
and `…/corollaries/README.md`; and the market's comments in the unsynced Manifold folder, `new/2026-12-24.md`:
quote nothing from that folder, cite only the repository)

- 2026-12-23: the Manifold user perfperfperf submitted a Lean 4 package claiming conjecture 1
  (`Niceness.conjecture_one : Niceness.conj1`, no hypotheses; 494 modules, 39,088 lines, plus 39 modules regenerated
  from the outside proof of conjecture 3, `zeolite311/Nice3-proof` at `389b0ab`), and an argument against
  conjecture 2. The package says it was developed with AI assistance.
- 2026-12-24 (about 04:11 UTC): the conjectures' author accepted both. By his README he built the package and
  kernel-checked it (`lake build`, the axioms `propext`, `Classical.choice`, `Quot.sound` only, the submitter's
  replay of all 494 modules, Lean's `leanchecker` on each module), and compiled two files of his own on top
  (`corollaries/`): `not_conj2 : ¬ Niceness.conj2`, `nice_numbers_unbounded`, `exists_other_nice`,
  `every_large_base`.
- What it proves, in the author's words (quote them as his): the count Q₀ of nice numbers of base b satisfies
  11·M ≤ 25·Q₀ with M the random-digit main term |A_b|·(b − 1)·b!/b^b, so every sufficiently large base 2^k with
  k ≥ 3 and 4 ∤ k has a nice number; the threshold is not explicit and no second nice number is exhibited;
  conjecture 2 fails as posed because in arbitrarily large bases there are more nice numbers (≥ b^(2L/3)) than
  its cost allows.

## What to write

1. **`EXPERIMENTS.md`, a new entry Z12.1 (newest first): "Conjectures 1 and 2 settled elsewhere: an outside Lean
   proof of conjecture 1 and, from it, the refutation of conjecture 2 as posed; accepted by the conjectures'
   author; NOT YET READ OR AUDITED HERE".** The facts above with their sources; then, plainly: (a) this is not our
   result; (b) our own state: an audit of the Lean package (in the manner of `Z3/AUDIT-LEAN.md`), a reading of its
   mathematics and an account of its consequences for our record are under way (`Z12/`; nothing of them is
   recorded yet); (c) how it meets our record: the consequences are exactly those our conditional existence
   theorem (EX.3) drew from its open hypothesis H1: existence at the model rate, the lower half of conjecture 1
   (C1.3 to C1.5), and the refutation of the pinned conjecture 2 by counting (C2.3, where the argument is stated
   conditionally); our record had H1 open, with its routes closed one by one (EX.5 to EX.17), and no unconditional
   lower bound on the number of nice numbers; whether the outside proof proves H1 or goes around it is not known
   here yet: say exactly that; (d) the existence of nice numbers in large bases is thereby established elsewhere
   (in Lean, for bases 2^k with 4 ∤ k, no explicit threshold): "69 is not the only nice number" in the author's
   words; no second nice number is known explicitly.
2. **README (public), current state only, short table lines:** row 1: "proved in Lean elsewhere (large b = 2ᵏ,
   4 ∤ k); accepted by the conjectures' author; not yet audited here"; row 2: "disproved as posed, in Lean,
   elsewhere; accepted by the author; not yet audited here". The sections of conjectures 1 and 2: a new first
   status bullet with the facts (who, when, where: the repository path and commit; what it proves in the author's
   words; "not yet read or audited here; audit under way"), the earlier bullets kept below it under "Our record
   before the outside proof" where they are still true as statements of what WE have (C1.1 counts, C1.2, C1.3 to
   C1.5 conditional, C2.1 to C2.3, W.1), with the "open" wording removed or dated. The top of the README, where
   it counts what is open or settled: recount (open now: 4 only among the twelve; 12 stays as it is: settled in
   writing and by computation, its Lean package not a proof); if a sentence says that no nice number beyond 69 is
   known to exist or that existence is open, replace it by the current state (existence proved elsewhere for
   large 2^k, 4 ∤ k; none known explicitly; our searches at reachable bases unaffected).
3. **`PUBLIC/OPEN.md`:** P13 (existence past conjecture 3), P15 (conjecture 1 beyond H1) and every item that says
   the pinned conjecture 2 or conjecture 1 is open: a dated first line "Obtained elsewhere on 2026-12-23/24 for
   bases 2^k, 4 ∤ k (Z12.1); what remains of this item is being worked out (`Z12/`)", the item's text kept below
   it for now. Do not rewrite the items: that follows the consequences report.
4. `PUBLIC/DEAD-ENDS.md`: nothing yet. `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each.

## Other files

- Exclusions: ADD `Z12/` whole (the outside clone, the brief, the reports in progress). The package pin stays.
- No AI model name in any generated or published file (the package "was developed with AI assistance" is the
  author's sentence and may be quoted as such).
- Hand back the log, the staged lint, the dry-run result, the README counts (12 and 12) and the package check. Do
  not push.

## Ready

- READY now (the director read the three READMEs at 04:17 UTC and the market's comments at 04:16 UTC).
