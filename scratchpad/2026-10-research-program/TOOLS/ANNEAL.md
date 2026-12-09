# google/anneal: evaluation of 2026-12-09 and the re-check plan

**Context.** You asked whether google/anneal could bridge the Rust code and the Lean proofs. From its README and
alpha guide (read today; not run): it proves that Rust functions, as compiled to MIR, meet specifications
written in Lean 4, and CI can fail when the code stops meeting them. It is two weeks old and alpha. It fits
only a narrow part of this codebase: scalar and fixed-array arithmetic with no external crates and no closures.
It cannot see the GPU kernels, anything that calls malachite, or the drivers.

- **(a) Nothing (the default).** The claims registry and the conformance fixtures stay the bridge.
- **(b) A pilot, half a day of one agent on ivory, nothing pushed:** install the published alpha, verify
  (1) the u128 digit-uniqueness check for one base against the Lean definition of PR #160 and (2) the 384-bit
  multiply of the middle-out reference (`arith.rs` on `dev/mo-server`), and report the real friction (lines of
  Lean per function, what had to be rewritten, run time). I recommend this if you are curious; it changes nothing
  in the repository.
- **(c) A cheaper guard that needs no new tool:** have `check_claims.py` record a fingerprint of every Rust item
  the registry names, so CI fails when one changes until the row is re-affirmed. An alarm, not a proof; one small
  pull request on top of #160 once that is no longer a draft.

**Added 2026-12-09 14:41 UTC, from your follow-up (their roadmap; the GPU).** Their roadmap is three milestone
issues with no dates (google/anneal #32, #27, #33). What it says about each obstacle:

| Obstacle | On their roadmap? | Does it block us? |
|---|---|---|
| External crates | Yes, last milestone (#33, #35: "multi-crate verification and direct dependency MIR reasoning"); 0 of 10 items done | No: put the verified functions in a crate with no dependencies |
| Iterators, closures | Not named anywhere; they need indirect calls (milestone 1, open) and the standard library's own code (last milestone) | No: the hot loops are already plain `while` loops |
| Mathlib in specifications | Not planned; the restriction is deliberate (a specification may import only core Lean and other declared specifications) | No, at a cost: state the leaf specification in core Lean, and prove in our own library that it equals the Mathlib model |
| GPU kernels | Never (not Rust as the compiler sees it; the roadmap's SIMD item is CPU instruction sets) | By nature; test the device against a proved CPU function, as you propose |

Your GPU plan is the design the project already has, with one link tested instead of proved: Lean model (proved)
→ Rust CPU reference (tested against the model) → device (tested against the CPU reference, per stage in
several places). Anneal could prove the middle link for the small functions the device is compared against.

- **(d) The layout that makes (b) permanent (a change to the repository; needs your yes and its own pull
  request):** a small crate with no dependencies holding the CPU reference of each device stage (digit check,
  limb arithmetic, candidate formula, filter step) written without closures; `nice_common` uses it; the device
  tests compare against it; Anneal, or the conformance fixtures until then, ties it to the Lean. Worth deciding
  only after (b) shows the tool is usable.

## Decided by the user, 2026-12-09 (verbatim in `DECIDED.md`)

Not now. Come back in about a month to evaluate a more stable version; tell the user when obstacles have
cleared and a prototype is worth recommending. No pilot is run before that recommendation and the user's yes.

## Re-check: first on 2027-01-09, then monthly until recommended or dropped

Read (do not install): the README and `docs/alpha.md` of google/anneal, the checklists of issues #32, #27, #33,
#35, #39, the release list. Record one dated line below per re-check.

Recommend a prototype to the user when all three hold:

1. Structs and fixed arrays are supported outside an "experimental" profile (needed for `U384`, a `[u64; 6]`),
   with direct calls between crate-local functions (milestone #32's last coverage item ticked).
2. The tool no longer describes itself as "not yet a trustworthy oracle", or the trust-boundary milestone (#27)
   is closed.
3. Two consecutive weeks of releases without a change to the request or receipt format (today: alpha.16, daily
   changes).

Report as progress, without recommending on that alone: external crates (#33/#35), closures or iterators, any
change to the rule that specifications import only core Lean, support for Lean 4.33 (PR #160's pin).

| date (UTC) | release | #32 | #27 | #33 | criteria met | note |
|---|---|---|---|---|---|---|
| 2026-12-09 | 0.2.0-alpha.16 | 8/10 | open | 0/10 | none | first reading; profile v2 experimental; 352 commits in the week |
