# Open decisions for the maintainer (current state; rewritten 2026-12-26 06:50 UTC)

Only what is open is here, in its current state. Everything you have decided, with your words and what I did
about each, is in `DECIDED.md` beside this file; items 1 to 17 are all there (your notes of 2026-12-21 included).
To answer, write a line starting with `>` under an entry, or reply in the chat. Paths are relative to
`~/projects/nice/scratchpad/2026-10-research-program/`. Section numbers are never reused.

## 0. Where things stand, in ten lines

- Middle-out join: draft pull request #286 on wasabipesto/nice. Review, marking ready and merging are yours.
- Nothing is deployed; production is untouched. Validation and the server's four open points wait in that review.
- Dan's twelve conjectures: only conjecture 4 is open. 1, 3 and 11 were proved in Lean elsewhere; 2 was disproved as posed elsewhere.
- By us: 5, 6 (both forms), 7, 10 proved in Lean; 8, 9 true by count; 12 settled by written proof and computation.
- Conjecture 12 in Lean: its statement follows from 11 named hypotheses; that is not a Lean proof of conjecture 12.
- Conjecture 4: partial results at e = 1 only (entries C4.5 to C4.22); neither proved nor refuted.
- A second nice number: existence is proved only in large bases 2^k (outside Lean proof, audited here). Odd prime powers: item 18.
- The tail law and Conjecture T hold in every sufficiently large base (contributed by Lumen, checked twice here; no usable threshold).
- Public repository: wasabipesto-bot/niceness-conjectures, kept current. Lumen is active: pull requests up to 166 are checked and recorded.
- Each daily report has an "Outside watch": Dan's and zeolite's repositories and the market comments.

## Open items

### 18. Publishing a Lean version of the outside existence proof for odd prime powers (no answer needed)

- **What is happening.** I am having a Lean version of the outside proof (existence of a nice number in large
  bases 2^k) designed for bases p^a with p odd. It would be a modified copy of that package (about 6 % of its
  lines change). The measurement that supports it is in `Z12/N3-CLOSURE.md`; the design brief is `Z12/BRIEF-N5.md`.
- **The constraint.** The package states no licence of its own (`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/README.md`
  line 16), and GitHub reports none for the repository of the layer it regenerates. A modified copy can
  therefore not be published by us.
- **What I do unless you say otherwise.** The modified files stay on eventeo (`~/research/nice1-port/`) with one
  patch file on ivory in `~/projects/nice/scratchpad/2026-12-nice1-port/` (not synced). If the port compiles, the
  public record gets the statement, the compile logs, the axioms and a description of the changes, marked
  "sources not published: the package has no licence". Publishing the sources would need the package author's
  permission; I send nothing to anyone.

## What happens next if you say nothing

1. Pull request #286 stays a draft. I watch its checks, fix a red one with a new commit and say so, answer
   review comments, and merge `main` into it by merge commit when `main` moves. Nothing else on its branch.
2. Nothing is deployed, nothing is sent to anyone, nothing is submitted anywhere outside our own repositories.
3. Contributions are checked twice a day; a contributed Lean theorem that fills a hypothesis is wired and audited.
4. The research budget goes to the open conjectures; the plan and its log are in `PLAN-2026-12-23.md`.
