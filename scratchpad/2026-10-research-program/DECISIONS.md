# Open decisions for the maintainer (current state; rewritten 2026-12-23 06:06 UTC)

Only what is open is here, in its current state. Everything you have decided, with your words and what I did
about each, is in `DECIDED.md` beside this file; items 1 to 17 are all there (your notes of 2026-12-21 included).
To answer, write a line starting with `>` under an entry, or reply in the chat. Paths are relative to
`~/projects/nice/scratchpad/2026-10-research-program/`. Section numbers are never reused.

## 0. Where things stand, in ten lines

- Middle-out join: draft pull request #286 on wasabipesto/nice. Review, marking ready and merging are yours.
- Nothing is deployed; production is untouched. Validation and the server's four open points wait in that review.
- Dan's conjectures, by us: 5, 6 (both forms), 7, 10 proved in Lean; 8, 9 true by count; 12 settled by written proof and computation.
- Conjecture 12 has AI referees only. In Lean its statement follows from 20 named hypotheses; that is not a proof.
- Conjectures 3 and 11 were proved in Lean elsewhere (zeolite). We rebuilt and audited the proof of 3 (`Z3/AUDIT-LEAN.md`).
- Open: 1, 2 and 4.
- A second nice number: in large prime-power bases its existence follows from one open statement, Lemma F′ (written, refereed once; `EX/`).
- Public repository: wasabipesto-bot/niceness-conjectures, kept current, with a results page. Contributor Lumen: quiet since 2026-12-21.
- The digit-sum theorem (the 2011 open problem for cubes and higher degrees) is proved in Lean.
- Each daily report has an "Outside watch": Dan's and zeolite's repositories and the market comments.

## Open items

None. (Item 17, the second kernel for our Lean proofs, was answered on 2026-12-21: it is running; the result
will be in `TOOLS/CMP/REPORT.md`.)

## What happens next if you say nothing

1. Pull request #286 stays a draft. I watch its checks, fix a red one with a new commit and say so, answer
   review comments, and merge `main` into it by merge commit when `main` moves. Nothing else on its branch.
2. Nothing is deployed, nothing is sent to anyone, nothing is submitted anywhere outside our own repositories.
3. Contributions are checked twice a day; a contributed Lean theorem that fills a hypothesis is wired and audited.
4. The research budget goes to the open conjectures; the plan and its log are in `PLAN-2026-12-20.md`.
