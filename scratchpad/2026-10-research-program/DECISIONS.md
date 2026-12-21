# Open decisions for the maintainer (current state; rewritten 2026-12-21 05:24 UTC)

Only what is open is here, in its current state. Everything you have decided, with your words and what I did
about each, is in `DECIDED.md` beside this file; items 1 to 17 are all there (your notes of 2026-12-21 included).
To answer, write a line starting with `>` under an entry, or reply in the chat. Paths are relative to
`~/projects/nice/scratchpad/2026-10-research-program/`. Section numbers are never reused.

## 0. Where things stand, in ten lines

- Middle-out join: draft pull request #286 on wasabipesto/nice. Review, marking ready and merging are yours.
- Nothing is deployed; production is untouched. Validation and the server's four open points wait in that review.
- Dan's conjectures: 5, 6, 7, 10 proved in Lean; 8, 9 true by count; 12 settled by written proof and computation.
- Conjecture 12 has AI referees only. In Lean its statement follows from 23 named hypotheses; that is not a proof.
- Open: 1, 3, 4, and 2 (assessed 2026-12-20, parked). Conjecture 11 was proved elsewhere.
- Public repository: wasabipesto-bot/niceness-conjectures, kept current. Contributor Lumen: 76 pull requests.
- The last eight of them are in checking today, four of them on conjectures 1 to 4.
- The digit-sum theorem (the 2011 open problem for cubes and higher degrees) is proved in Lean.
- Under way at your word: a check of lefttosolve.com, and a page of results for outside readers.
- Our own agents now work on new research, not on more Lean for conjecture 12 (your note on item 15).

## Open items

None. (Item 17, the second kernel for our Lean proofs, was answered on 2026-12-21: it is running; the result
will be in `TOOLS/CMP/REPORT.md`.)

## What happens next if you say nothing

1. Pull request #286 stays a draft. I watch its checks, fix a red one with a new commit and say so, answer
   review comments, and merge `main` into it by merge commit when `main` moves. Nothing else on its branch.
2. Nothing is deployed, nothing is sent to anyone, nothing is submitted anywhere outside our own repositories.
3. Contributions are checked twice a day; a contributed Lean theorem that fills a hypothesis is wired and audited.
4. The research budget goes to the open conjectures; the plan and its log are in `PLAN-2026-12-20.md`.
