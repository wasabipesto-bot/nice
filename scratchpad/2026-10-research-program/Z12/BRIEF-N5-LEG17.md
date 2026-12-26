# Brief N5 leg 17 (the last): the family of all admissible prime powers and the new target theorems

Written by the director, 2026-12-26. This is an addendum to `Z12/BRIEF-N5-LEG.md`, which you read FIRST and whole and
which binds you (rules, licence, driver, stop rules, hand-back) wherever this file does not say otherwise. Your leg
number is 17; your hold file is `~/research/keep-up.n5leg17`.

## Where the port stands

- Legs 1 to 14 generalised the outside package in place to prime powers P^a with P ∉ {3, 5}; that result was audited
  (`Z12/AUDIT-N5.md`: read its first 40 lines and its sections B and D). Legs 15 and 16 removed every exclusion of
  the primes 5 and 3 from the proof chain (`Z12/N5-PORT-LOG.md`, sections "Leg 15" and "Leg 16", each with a list for
  the next leg; section "Leg 14" shows how the family was switched once already: read all three).
- The fork: `~/research/nice1-port/tree` on eventeo, a local git repository at commit `f90998d` "after leg 16",
  `STALE.txt` empty. Check both before you edit; if either is not so, stop and say so.

## What stays word for word (stop rule (iii), restated for this leg)

The definition `Niceness.ppFamily` (with `P ≠ 3` and `P ≠ 5`), the statements of `every_large_base_pp`,
`many_nice_pp`, `every_large_base`, `many_nice`, `eventual_bounds`, `finite_bounds`, `conjecture_one`, the definition
`mainTerm`, and the pinned statement files. They were audited; after your leg their `#check` output must be
identical to the present build's (diff it, as leg 14 did). They become corollaries of the new theorems.

## The task

1. **One new definition**, beside `ppFamily` (module Joint), the same form without the two exclusions:
   `def primePowFamily : Set ℕ := {b | ∃ P a, P.Prime ∧ 1 ≤ a ∧ b = P ^ a ∧ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}`
   and the lemma `Joint.pp_mem_primePow : b ∈ ppFamily → b ∈ primePowFamily`. No other definition is added.
2. **Switch the proof chain** from `ppFamily` to `primePowFamily`: every statement in the closure of `many_nice_pp`
   that names the family (leg 14 switched 112 lines in 63 modules; find them the same way), and the definitions
   that quantify over the family (the audit's section D lists 16 changed "by replacing the family": the same
   replacement again, nothing else in them). The interface lemmas `family_primePow`, `family_two_le`,
   `family_mod_four`, `family_mod_five` are re-proved for the new family. `family_not_three` and `family_not_five`
   have no user: they stay stated for `ppFamily` (true) or are deleted; say which. What leg 14 kept on
   `powTwoFamily` stays there and reaches the chain through `powTwo_mem_pp` and then `pp_mem_primePow`.
   For b = 3^a the chain needs a ≥ 2 (leg 16's `ppScale_three`): it follows from 8 ≤ b; for b = 5^a likewise
   nothing but membership. If a consumer needs more about the family than the four interface lemmas give, that is
   stop rule (i): write the exact statement.
3. **The new targets**, in Corollaries, beside the audited ones:
   `theorem many_nice_primePow : ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)`
   `theorem every_large_base_primePow : ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → ∃ n, Nice b n`
   and `many_nice_pp`, `every_large_base_pp` re-derived from them by `pp_mem_primePow`, statements unchanged.
   Intermediates that carry `_pp` in their names (`finite_bounds_pp`, `eventual_bounds_pp`, `SievePos.A_pos_pp`) may
   be restated on the new family in place or get `_primePow` twins: list which.
4. **Checks of your own** (through the driver, in a check file of yours under `~/research/nice1-port/check17/`, as
   leg 14's `check14/`): `#print axioms` of the two new theorems, the two `_pp` theorems, `every_large_base`,
   `many_nice`, `conjecture_one`; `#check` of all of them; and `example`s, without `native_decide`, that 9, 25, 125,
   729, 8 and 13 are in `primePowFamily` and 27, 81, 7, 12 and 16 are not (if one does not go through quickly, say
   so and move on). Add the two new theorems to the `#print axioms` lines of the module `Audit` if it has them.

No `sorry`, no new `axiom`, no `native_decide`, no `set_option` added, no heartbeats raised without a line in your
section saying where and why.

## Order of work

- Make ALL the edits before the first recompile: the switch is at the root of the order, so one recompile is the
  whole tree (leg 14: 450 processes, 2,629 s). Then the driver, call after call, until `STALE.txt` is empty and
  `Audit` and `Corollaries` have compiled after your last edit.
- Stop rule (ii) for this leg is at 110 minutes, not 75 (the recompile alone is about 45).
- Commit "after leg 17"; patch `port-after-leg17.patch` in the unsynced folder; `port.log` copied to
  `Z12/n5/port.log`; your section "Leg 17" of the log (at most 40 lines): the definition added (quoted), the
  statements of the two targets (quoted), how many lines in how many modules were switched, the definitions whose
  family was replaced (names), interface lemmas, the axioms printed, the membership examples, processes, seconds,
  failures, deviations, and "For the audit": everything that differs from the audited commit `46f45a7` in
  definitions, `set_option`s and statements, by name.

## Hand back

As the standing brief says (under 220 words), first sentence: whether the tree compiles with `STALE.txt` empty and at
which commit, and whether the two new theorems are proved with the three standard axioms only.
