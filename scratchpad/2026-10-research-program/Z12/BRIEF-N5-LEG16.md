# Brief N5 leg 16: the prime 3 (bases 3^a, a ≡ 2 mod 4) in the Lean port

Written by the director, 2026-12-26. This is an addendum to `Z12/BRIEF-N5-LEG.md`, which you read FIRST and whole and
which binds you (rules, licence, driver, stop rules, hand-back) wherever this file does not say otherwise. Your leg
number is 16; your hold file is `~/research/keep-up.n5leg16`.

## Where the port stands

- Legs 1 to 14 generalised the outside package in place to prime powers P^a with P ∉ {3, 5}; the result was audited
  (`Z12/AUDIT-N5.md`: read its first 40 lines). Leg 15 removed every exclusion of the prime 5 from the proof chain
  (`Z12/N5-PORT-LOG.md`, section "Leg 15": read it and the sections of legs 5, 6, 7, 8, 9 and 13, which name what
  still excludes the prime 3).
- The fork: `~/research/nice1-port/tree` on eventeo, a local git repository at commit `647bc47` "after leg 15",
  `STALE.txt` empty. Check both before you edit; if either is not so, stop and say so.

## What stays word for word (stop rule (iii), restated for this leg)

The definition `Niceness.ppFamily` (with `P ≠ 3` and `P ≠ 5`), the statements of `every_large_base_pp`,
`many_nice_pp`, `every_large_base`, `many_nice`, `eventual_bounds`, `finite_bounds`, `conjecture_one`, and the pinned
statement files. They were audited. You do not switch the family and you add no new target theorem: that is the next
leg's work. The interface lemmas `Joint.family_not_three` and `Joint.family_not_five` stay (they are true); the aim
is that `family_not_three` ends with NO user, as `family_not_five` did after leg 15.

## The task: remove `h3 : p ≠ 3` from the proof chain

For b = 3^a the admissible exponents are a ≡ 2 (mod 4) (N2 Lemma 2.1), so a ≥ 2. Two places exclude 3:

1. **The Fourier side** (LowFourier, then LowMix, LowTransfer): `pp_active_count` (and `pp_mode_block`,
   `pp_primitive_modes`, which need 3 ∤ 3v) carry `h3`; N2 Lemma 2.9 has a p = 3 branch (bound 6·3^⌊(t−1)/2⌋, a
   √12 in the constant). Add the p = 3 case, then drop `h3` from `low_pair_bound`, `weighted_line`, `block_mix`,
   `transfer`. Leg 6 proved the root count per block (N ≤ 2p^⌈t/2⌉, weaker than Lemma 2.9, enough for Corollary
   2.9′): for p = 3 use whichever form closes Corollary 2.9′ at X = 3^a with the least change.
2. **The start side** (LowStart, LowExterior, LowHeadInit, LowComplete): `low_failures` needs the `ppScale_three`
   branch (j = (a+1)/3; the comparison 2^⌊s/3⌋ ≤ 2·3^j is not yet proved), which doubles two constants downstream
   (`mean_start` 3 → 6, `inventory_start` 1000 → 2000, as N2 says). Then drop `h3` from `independent_bound`,
   `exterior`, `exterior_bound` and their callers.

How to carry a changed constant: keep every statement for P ≠ 3 as it is. For P = 3 either add the case inside the
proof where the consumer has slack, or state the lemma with a constant that covers both cases when every consumer
still closes (a weaker bound for all p is allowed only if the tree still proves the audited theorems unchanged).
Follow each doubled constant through its consumers until a size hypothesis absorbs it (the thresholds on s and on b
are existential in the audited theorems: a larger threshold INSIDE a proof is allowed; a changed threshold in the
statement of a theorem named above is not). A definition's value for P ≠ 3 must not change.

**Stop rule (i) for this leg, sharpened:** if a doubled constant reaches an inequality with no slack, or the p = 3
branch of Lemma 2.9 needs a fact that N2 does not prove, restore the last compiling commit and hand back the exact
inequality or statement that is missing, with the declaration's name. Do not weaken a target to get past it.

## Order of work (committed steps)

- Step 1: the Fourier side (item 1). Compile from `LowFourier` until `STALE.txt` is empty; commit "leg 16 step 1";
  patch `port-after-leg16-step1.patch`.
- Step 2: the start side (item 2), if at least 25 minutes of your leg remain when step 1 is committed; commit
  "after leg 16"; patch `port-after-leg16.patch`. If not, hand back after step 1 with the list for the next leg.
- Before each long recompile, make every edit you can foresee, so that one recompile serves (leg 15 did the whole
  of its work in one recompile of 280 processes, 1,672 s).
- Your section of the log ends with "For leg 17": every declaration in the tree that still excludes 3 (hypothesis
  or interface lemma), by name, and whether `family_not_three` still has a user.

## Hand back

As the standing brief says (under 220 words), first sentence: whether the tree compiles with `STALE.txt` empty and at
which commit; then which of the two items is done.
