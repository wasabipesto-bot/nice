# Open decisions for the maintainer (kept current; last updated 2026-12-11 16:04 UTC)

Only what is still open is here. What you have already decided, with your words and what I did about each, is
in `DECIDED.md` beside this file. To answer, write a note under an entry (a line starting with `%%`), or reply in
the chat.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/`.

The section numbers are kept as they were (other documents cite them). Number 1, the server proposal, was
answered on 2026-12-02 ("Assume the proposal is OK as is and build it") and number 2, on Lean, on 2026-11-30;
both are in `DECIDED.md`. Number 4 (time on the RX 9070 XT) and number 6 (a Lean proof of Dan's
`conj7`) were answered on 2026-12-02 as well: the Lean proof is under way, and you will grant the card at the end.
Number 5 (opening the middle-out pull requests) was answered on 2026-12-09: one draft pull request, #286
(`DECIDED.md`). Number 13 (a pilot of google/anneal) was answered on 2026-12-09: not now, look again in about a month
(`DECIDED.md`; what I read is kept in `TOOLS/ANNEAL.md`).

## 0. Where things stand, in ten lines

- **The middle-out work is draft pull request #286** (https://github.com/wasabipesto/nice/pull/286), opened
  2026-12-09 on your word: one pull request, 21 commits (the twenty pieces in reading order and one that sets the
  changelog's number), 51 files, 28,000 lines, the same tree as `dev/mo-server` `dd8d9188` apart from that
  changelog commit. To read it locally: `gh pr checkout 286`. Reading aids, on ivory:
  `../2026-11-midout-design/static/midout-overview.png`, `interactive/midout-map.html`, `DESIGN.md`; the fuller
  description of each commit: `G2/PRS/bodies2/prs3-midout-NN-….md`. **It is yours now:** the review, marking it
  ready, merging. Nothing is deployed and no production system is touched. The other `prs3/…` branches stay
  unopened. Timeline [judged 2026-12-03, not re-checked]: base 62 ends in late December; for base 64 to start on
  the new join the review would have to be done by then.
- The Lean proof of Dan's `conj7` is done (`LEAN7/`).
- Main is at `4c4432fa` (your merges of 2026-12-02); #277 was closed and is treated as declined.
- **Dan's conjectures:** five of the twelve are settled here: 7 proved in Lean; 8 and 9 by count; and two proved in
  writing with three independent readings each, not formalised: the existence form of 6 (2026-12-02,
  `DAN12/C6/PROOF.md`) and 10 (2026-12-03, `DAN12/C10/PROOF.md`). The document for him is `DAN12/FOR-DAN.md` (and the Claude doc of the same content). Nothing has
  been sent to him.
- **New 2026-12-04:** Dan published a join of the same design as the middle-out join, a GPU port and a ceiling
  argument on 2026-12-02; a third party proved his conjectures 7 and 11 in Lean. Whether to tell him about our
  work is item 11. His conjecture 12 is verified here in every base ≤ 100,000 (a computation, not a proof:
  `DAN12/C12/NOTES.md`); the document for him carries it.
- **New 2026-12-06:** the conjecture-10 theorem is extended to 2ʲ blocks of the alphabet (written proof, checked
  as the others; `DAN12/C10J/PROOF.md`), and a literature search found no prior work for the conjecture 6 and 10
  results (`L7/2026-12-06.md`). Item 8 (Lean for the written proofs) now also covers this one; default unchanged.
- **New 2026-12-07:** a local limit theorem for the digit sum of n² and n³ in bases 2ᵏ (written proof, checked as
  the others; `DAN12/C10S/PROOF.md`). Four written proofs now wait under item 8 (Lean: default no).
- **New 2026-12-08:** a local limit theorem for the digit sum of cubes alone, in bases as small as a power of log N
  (written proof, checked as the others; `DAN12/C10S3/PROOF.md`). Five written proofs now wait under item 8 (Lean:
  default no). The inverse theorem they share is a known result without explicit constants (Green–Tao 2012).
- **New 2026-12-12 01:33 UTC: Dan's own `conj10` and `conj6` (existence form) are both proved in Lean and audited**
  (`LEAN610/conj10/`, `LEAN610/conj6/`: his statements imported unchanged, compared byte for byte with a fresh clone;
  public). Conjecture 6 holds from the base 2^100 on by a new argument. For the item on telling Dan: his
  market's rule calls a Lean proof sufficient, and such proofs now exist in public for conjectures 6 and 10
  (as for 7); nothing has been submitted or said to anyone, and the market closes on 2026-12-31.
- **New 2026-12-11 17:07 UTC: the work on the conjectures is public**, by your order:
  https://github.com/wasabipesto-bot/niceness-conjectures (built from the working files by `PUBLIC/publish.py`;
  kept current with each result). Still yours: telling anyone about it (items 11 and 12).
- **New 2026-12-11, evening: the Lean formalisation runs** (your order: Theorem A, then Theorem C with cruder numbers,
  then Theorems B and C as written; `LEANC/README.md`). **All three are done and audited** (Theorem A 16:44 UTC, the theorem with crude constants 19:13 UTC,
  Theorems B and C exactly as written 20:50 UTC; `LEANC/weyl-top/`, `LEANC/digitsum-crude/`, `LEANC/digitsum-exact/`):
  the digit-sum theorem is machine-checked as stated in `DAN12/C10U/PROOF.md`. **And a date:** the market on the twelve conjectures
  resolves unresolved answers NO at the end of 2026; four of them are answered in the unpublished document for
  its author (item 11).
- **New 2026-12-11, afternoon: the whole proof is one self-contained document**, `DAN12/C10U/PROOF.md` (15,400 words),
  written at your word and read four ways (mine, two independent agents who could open only that file, an outside
  referee): no mathematical error and no gap found. It is what a human expert or a formaliser would be given
  (item 12).
- **New 2026-12-11:** it holds in **every integer base** above the same thresholds, not only prime powers
  (`DAN12/C10D/PROOF-ALLBASES.md`; author and one independent checker). The weekly literature sweep found the
  inverse theorem behind it in T. Tao's 2010 notes without explicit exponents (so that ingredient is not new in
  shape) and again no local limit theorem of this kind (`L7/2026-12-11.md`). Item 12 has a new, small option: a
  formal proof of the inverse theorem alone.
- **New 2026-12-10:** the same theorem for **every integer polynomial of every degree** d ≥ 2, in prime-power bases above
  e^151, e^946, e^5651 (d = 2, 3, 4); for cubes the threshold falls from e^10812 to e^946 (`DAN12/C10D/PROOF.md`; three
  AI readings, no error found). Item 12 is updated. A count for Dan's conjecture 1 at base 32 is running on the M4
  (about six days; `DAN12/C1/`).
- **New 2026-12-09:** the digit-sum theorem for cubes holds in every **fixed** prime-power base above e^10812, for all
  n ≤ m: the statement a 2011 paper (Drmota, Mauduit, Rivat) lists as open for degree 3 and higher. Written proofs,
  checked only by AI readers. How to handle it is item 12.
- Odds: base 64 holds 73 % of the odds within reach; the model behind them has now passed two exact-event tests
  (cubes, and (n, n²) near misses) with no correction.

## 3. A known-answer check in validation (your note: validation, not the benchmark)

- **Background:** `niceonly --validate` is refused by the client today ("Configuration not supported"), so
  nice-only results have no validation path at all; detailed validation compares a distribution.
- **The proposal, one page: `T2/VALIDATION-PROPOSAL.md`.** In short: `niceonly --validate` stops being
  refused and runs a few fixed fields whose two counts (join survivors, candidates checked) were computed on
  a CPU and are compiled into the client; a device that drops candidates fails by its counts. No server
  change, about 150 lines, one pull request.
- **A further reason (added 2026-12-11 05:59 UTC).** Mesa 26.3.2 (released 2026-12-09) fixes a code-generation bug for RDNA4 in
  the driver's compiler: two instructions were fused although one read the other's result through a part of a
  register ("aco/sched_vopd: fix independence checks", marked for all stable branches, so it is in every earlier
  version, including the 26.1.6 your RX 9070 XT ran on 2026-12-03). It was found through wrong results in an
  unrelated workload. Nothing suggests our kernels are affected: their device tests passed on that card and
  version at 64 lanes, and such a fault would be the same on every run. But a driver update can change what the
  compiler does with unchanged kernels, and nice-only results still have no check in production. Until there is
  one, the protection is to run the device tests on that card after every Mesa change.
- **If you do not answer:** nothing is built.

> Remove this from the doc, I will address it in midout review.

## 7. Four things the server proposal leaves as they are, which the independent review and the soundness pass flagged (new 2026-12-02)

All four are built exactly as `G2/PROPOSAL-B.md` says. None is a defect; each is a choice you may want made
differently before release. Sources: `G2/BUILD/REVIEW-S4A.md`, `G2/BUILD/SOUNDNESS-S4B.md`.

- **A found nice number is stored, and nothing shows it.** It is in the submission's row, readable through the
  public data API, and (being added now) written to the API's log as a warning. The site does not show it and
  no job copies it anywhere, exactly as for nice-only results today. *Options:* (a) as is; (b) the scheduled jobs
  copy a midout find into the base's notable numbers, so the site shows it like a find of the detailed mode.
  *Recommendation:* (b): it is the one event the whole search exists for. *If you say nothing:* (a).
- **Credit appears late.** The jobs count credit only up to 10,000 submissions behind the newest (the proposal's
  safety margin, sized for the fleet). With one machine at the start that is about three and a half days before
  any midout credit shows; progress is not delayed. *Options:* (a) as is; (b) a margin of 100 for midout.
  *Recommendation:* (b). *If you say nothing:* (a).
- **"Double-checked" does not need a second user.** A field whose claim expired and came back to the same
  client counts as checked after two runs of one card. The existing modes' consensus does not look at users
  either. *Options:* (a) as is; (b) require a different user for the check. *Recommendation:* (a) for now; it
  matters only when a share of claims is deliberately served for re-checking, which the proposal defers.

- **A check that disagrees with its canon changes nothing.** Two runs of one field that give different counts, or
  a second run that finds a number the first did not, are both stored; the field stays "searched" with the first
  result. It is being made loud (an error in the API's log and in every jobs run until resolved), but nothing
  searches the field again. *Options:* (a) as is, loud; (b) a disagreement sends the field back to unsearched, so
  that a third run decides. *Recommendation:* (b): two runs of a deterministic search that differ mean one device
  was wrong, and under the proposal checks happen only by accident, so this is the one moment a faulty result
  can be caught. *If you say nothing:* (a).

> Remove this from the doc, I will address it in midout review.

## 9. A design note inside the repository? (new 2026-12-02)

**Context.** Both independent reviews of the review branches noted that the repository itself explains the
middle-out join only in module comments; the long design document (`../2026-11-midout-design/DESIGN.md`, 1,170
lines, with the map) lives outside it. The series will carry a 400-word overview for whoever reads the pull
requests (`G2/PRS/bodies2/00-series-overview.md`).

- **(a) No note in the repository (the default).** The overview and the descriptions are what a reader gets.
- **(b) A short note** (`docs/midout.md`, two to three pages cut from the design document: the coordinate, the
  join, the checks, the server's tables, how to operate it), as one more small branch at the end of the series.
  I recommend this if you want the repository to explain itself; it is half a day of an agent's work.
- **(c) The whole design document** in the repository.

**If you say nothing:** (a).

> Only make this if you make it a whole-client design doc and pledge to keep it up to date forever. I don't expect you will be able to do this consistently so I would err on the side of no, but if you are confident you can keep it clear and consistent then I'm not opposed.

## 10. Slices per group on the device route: 128 or 256? (new 2026-12-03, from the window)

**Context.** The route searches a field in groups of slices; the group size is 128 today (`route.rs`). The window
measured it on the RX 9070 XT at base 64 with the sampled check on (`G2/window_2026-12-03/step5_table.md`, two
rounds): on a quiet host 128 and 256 are equal (0.975 against 0.973 fs per admissible n); with ten busy host
threads 256 is about 7 % faster (1.109 against 1.195). 16 is 8–10 % slower than 128 either way. A larger group
leaves a thinner margin on the per-group counters, which the audit sized for 128.

- **(a) Stay at 128 (the default).** Nothing changes; the series is as reviewed and tested.
- **(b) 256.** Worth about 7 % on a machine whose CPU is busy, nothing on a quiet one. It is a one-constant change
  plus a re-check of the counter margins and of the device tests at both lane widths, and a re-cut of the branch
  that sets it; a day of an agent's work. I would do it only if the card that carries base 64 shares its CPU with
  other work most of the time, which on your desktop it does (load 2–3 during the window).

**If you say nothing:** (a). It can also be a small pull request after the series.

> Expect to stay at 128 but when we end up deploying watch telemetry and bring it up again if most of the clients would be benefitted by a change.

## 11. Tell Dan about the middle-out join? (new 2026-12-04)

**Update 2026-12-12 05:43 UTC: partly overtaken.** Dan's repository (commits `af379f4`…`a85038f` of 2026-12-12) now lists conjectures 6, 8, 9 and 10 as settled by this work, credits it by name and links the public repository `wasabipesto-bot/niceness-conjectures`; he rebuilt the Lean proof of `conj10` and re-read the proof of 6 himself. Nothing was sent to him from the program. What is left of this question is only the note on the middle-out join (`DAN12/FOR-DAN-JOIN.md`), which is still unsent and unpublished, and whether to tell him that the Lean proof of `conj6` is finished (his page says "in progress"; the public repository has carried it since 2026-12-12 01:35 UTC, so he will find it).

**Context.** On 2026-12-02 Dan published a CPU join, a GPU port and a ceiling note ("key-major"). It is the
middle-out join found independently: the same key digits, the same sharing, and his own frontier ranks our shape
best (review: `../2026-11-external/dan-1204-REVIEW.md`, 217 lines; conclusions in its first 200 words). His
README says that using it in the public search "needs a new kind of work unit". Ours is built and waits for your
review. Nothing is sent to him from the program.

**Why it is a decision.** While neither side knows of the other, two incompatible work-unit proposals for the
same bases can reach you, and a base's coordinate is fixed by the first field handed out. His page also lists
conjectures 6, 8, 9 and 10 as open, which the document for him answers.

- **(a) Nothing (the default).**
- **(b) You pass him the one-page note `DAN12/FOR-DAN-JOIN.md`** (what is the same, how our shape runs with
  32-bit keys, measured rates, where it sits under his ceiling), with the conjecture document `DAN12/FOR-DAN.md`
  or without it. I recommend this: it costs you one message and saves him the work unit.
- **(c) Also point him at the design document and the fork's branches**, so that his port can target the same
  coordinate. I would do this only after you have looked at the design, since it shows unreviewed code.

**A side question only you can answer.** His results page calls one number "not explained": the public median
of M4 machines on base-62 fields (8.4×10¹³ n/s, client 3.4.8, 126 fields), a third of what his own M4 does. The
only M4 account in his sample is mayalaran. If a production client ran there while my Metal tests did (the lease
since 2026-11-26), my tests are a likely cause [not verified; no client runs there now]. Say so if you want
my runs there scheduled around it.

**Added 2026-12-11 16:04 UTC: his market sets a date.** From the Manifold comments you asked me to read
(`../2026-12-manifold/DIGEST.md`, kept out of the public branch): the market on the twelve conjectures is his. An
answer resolves YES when he receives, through his site, a submission that settles the conjecture "to the
satisfaction of Claude Opus 5.5 or greater" (a Lean proof is sufficient, an informal proof acceptable; for
conjecture 6 either statement counts), with a bounty; **everything unresolved resolves NO at the end of 2026**.
Conjectures 7 and 11 are resolved (another participant, with a different model, in Lean). The document for him
holds what would bear on four more answers: the existence form of 6 and conjecture 10 (written proofs, three AI
readings each), 8 and 9 (counts), and a check of 12 in every base to 100,000 against the 352 reached in that
thread. None of this is public, and you trade on those markets; whether to submit, when, and what to do before
that are yours alone. I do not post, bet or send anything. If you want it submitted before the year ends, say so
and say in whose name; the document `DAN12/FOR-DAN.md` is written for exactly that reader.

**Added 2026-12-11 17:07 UTC: the conjecture results are now public, by your order.** You asked for a public
repository framed for anyone working on the problems (`DECIDED.md`):
https://github.com/wasabipesto-bot/niceness-conjectures (status of each conjecture, the proofs, the Lean
packages, the counts, the experiment records, what failed). So the paragraph above is out of date in one
respect: conjectures 6, 8, 9, 10 and the check of 12 are public, with the label "AI-checked only" on the written
proofs. It names nobody as addressee and I have told nobody. What is still yours: whether to point Dan at it or
submit anything through his site before his market closes (anyone can now do so with a link); and the separate
note on the middle-out join, `DAN12/FOR-DAN-JOIN.md`, which is not in that repository.

**If you say nothing:** (a) for the join note; the repository stays public and is kept current.

> Dan is aware of progress, no need to bring up "tell Dan about x".

## 12. A result that may answer a published open problem: how should it be handled? (new 2026-12-09)

**Context.** The program now has written proofs of a local limit theorem for the sum of digits of n³ in every
fixed prime-power base q ≥ e^10812 (about 10^4696), counting all n ≤ m, with explicit errors
(`DAN12/C10S3/PROOF.md`, `PROOF-PRIMES.md`, `PROOF-NX.md`, resting on `DAN12/C10/PROOF.md`). Drmota, Mauduit and
Rivat (J. London Math. Soc. 84 (2011)) state exactly this count as their Problem 2 and say it "remains open for
d ≥ 3"; a literature search found nothing later (`L7/2026-12-09-dmr-problem2.md`). It is for cubes only and for
astronomically large bases. The summary for a reader outside the project is the section "The digit sum of cubes
in a fixed base" of `DAN12/FOR-DAN.md` (and the Claude doc).

**Added 2026-12-10 06:26 UTC: the result is now for every degree, and the cube threshold is e^946.** `DAN12/C10D/PROOF.md`
(one proof, three AI readings, no error found, five small slips repaired) gives the same count for every
P ∈ ℤ[X] of degree d ≥ 2 with positive leading coefficient, in every prime-power base above e^151, e^946, e^5651
for d = 2, 3, 4. It rests on an inverse theorem for the top coefficient of an exponential sum of any degree,
by induction on the degree, and it contains the cube theorem. (Corrected 2026-12-11: that inverse theorem is not
new in shape. It is an exercise in T. Tao's 2010 notes, without explicit exponents; here it is proved with every
constant explicit. The local limit theorem itself was again not found in the literature: `L7/2026-12-11.md`.) The options below are unchanged; (b) now has more
to read (five files, about 24,000 words) and more reason. The outside referee's wording of what may be claimed:
a qualified answer to the 2011 problem (prime-power bases, integer coefficients, the central window, effective),
and "the cited open-problem statement is historical, not evidence of current priority".

**Added 2026-12-11 15:22 UTC: one document.** Everything above is now proved from scratch in `DAN12/C10U/PROOF.md` (Theorems A, B, C;
15,400 words; nothing cited but classical facts), which replaces "five files, about 24,000 words" as the thing to
hand over under (b) and the thing to formalise under (c). Its final statement: for every degree d ≥ 2, every
integer base b above e^151 / e^946 / e^5651 (d = 2, 3, 4), and every polynomial P with integer coefficients, positive
leading coefficient and non-negative values, the number of n < m whose base-b digit sum of P(n) equals s is
m·R_P(s)·U_w(s)·(1 + o(1)) for s within 0.33·b·√(w·ln w) of the mean, where w is the digit length of P(m), R_P(s)
counts the residues x mod b − 1 with P(x) ≡ s, and U_w is the law of a sum of w uniform digits; the error is
explicit. Four readings found no mathematical error; all four readers were AI systems.

**Why it is a decision.** Every reader so far was an AI system: my own line-by-line readings (which passed
several rounding and wording slips that the outside referee then caught), an outside model as referee, and
independent checker agents. No error of substance was found in any link, but a chain of four proofs of about
17,000 words with no human reader is not something to announce. Nothing is sent to anyone from the program.

- **(a) Nothing (the default).** It stays in the scratchpad and in the document for Dan.
- **(b) A human expert reads it.** You pass the section and the four files to Dan, or to someone who works on
  digits of polynomial values; I recommend this as the first step whatever comes after.
- **(c) A formal proof: decided 2026-12-11.** You ordered all three Lean packages (Theorem A; Theorem C with cruder
  numbers; Theorems B and C as written), continually until complete (`DECIDED.md`; state `LEANC/README.md`). When a
  package is done you are told in a message that stands alone. A formal proof would reduce (b) to reading the
  Lean statements. **Done 2026-12-11 20:50 UTC: all three packages are finished and audited.** Theorem A
  (`LEANC/weyl-top/`), the theorem with crude constants (`LEANC/digitsum-crude/`), and **Theorems B and C exactly as
  written, with every number of the tables** (`LEANC/digitsum-exact/`; audit `LEANC/digitsum-exact/AUDIT.md`:
  equivalent to the written statements clause by clause, parameters symbol by symbol, numbers recomputed,
  nothing vacuous). Two corollaries state the result in one line each (`Headline.lean`). So the result no longer
  rests on AI readings of a 15,000-word proof; what is left for a human is to read the Lean statements and about
  sixty lines of definitions (so far read by AI agents only), and the priority question, which a formal proof
  does not touch.
- **(d) A write-up for the arXiv** by another agent or by you, after (b) or (c).

**Added 2026-12-11 17:07 UTC: published, with its limits stated.** By your order the proof and everything around
it is in the public repository https://github.com/wasabipesto-bot/niceness-conjectures (`C10U/PROOF.md` there;
the README says that no human has read it, that the literature search is not a priority determination, and that
only Theorem A is in Lean). So (a) is no longer "it stays in the scratchpad"; (b) and (d) are unchanged and
still yours.

**If you say nothing:** nothing is sent to anyone; the repository is kept current; the formalisation runs; (b)
and (d) wait for you.

> Check if any of these problems are on https://lefttosolve.com/ or a similar platform. If so, draft a PR to submit the Lean per their skill doc. Either way, make a new document in the repo with the items/proofs that would address public open problems, plus 1-3 of the most significant other publishable results. I will send that page to some people but I doubt they will have much time to review (with Birch & Swinnerton-Dyer, etc).

## 13. Conjecture 5 has a written proof: anything you want done differently? (new 2026-12-12 10:56 UTC)

**Update 2026-12-13 05:43 UTC: no longer a question.** Dan's page (`78c7ee9`) marks conjecture 5 proved, with the Lean theorem rebuilt by him and the written proof to 216 described as refereed only by AI models. Nothing was sent from here; he reads the public repository. Kept for the record only.

**Update 2026-12-12 17:49 UTC: overtaken for bases from 4096.** `Conj5.conj5_holds : Niceness.conj5` is proved in Lean and audited (`F5/conj5/AUDIT.md`: no error, no gap; the theorem's type is the imported statement; the dependency is byte-identical to the upstream repository). What is left of this question: the written proof still stands alone for bases 216–4095 (three AI referee reports); Dan's page does not know any of this yet and nothing was sent; his page repeats the conjecture 4 sentence corrected here.

On 2026-12-12 a construction proved `conj5` as Dan's Lean file states it, with b₀ = 216 (`PUSH24/V2/PROOF.md`,
about 14,000 words). The route came from an outside model; a prover wrote the proof; three independent AI
referees found no error (a cold line-by-line reading; the construction built on real integers stage by stage;
the central step evaluated in exact arithmetic at the proof's real parameters). It is published in the public
repository with the label "proved in writing; three independent AI referee reports, no error; not formalised;
not read by a human; no explicit k-nice number is produced". Dan's page does not know it yet; nothing was sent.

- **Default (what happens if you say nothing):** a Lean formalisation against his `conj5` is the first line of
  next week's plan (`PLAN-2026-12-13.md`, line F5); the label changes only when that is audited. If a lemma
  fails on the way, the public label is corrected the same hour and you are told.
- **Options that are yours:** take it out of the public repository until it is in Lean (say so and it is done
  in one publish); ask for a human reading; tell Dan (his market on the conjectures resolves at the end of
  2026, and his page repeats one sentence about conjecture 4 that the consistency pass of 2026-12-12 corrected
  here: the number of passing pairs exceeds what an ideal join needs, not the search's present overlap join).

> Fine as-is.

## 14. Conjecture 12 is recorded as settled in every base: anything you want done differently? (new 2026-12-19 12:42 UTC)

On 2026-12-19 the last step came in and was checked: conjecture 12 (the only nice root made of two constant runs
of digits is 69 in base 10) is recorded as settled in every base (`EXPERIMENTS.md` C12.72; the reading of the whole
argument `contrib-checks/pr104/CHECK-C.md`). What it is: an exact computation for b ≤ 16,000,000 (the cluster
run you submitted) and, above that, a written proof with computed parts. Most of the mathematics above
16,000,000 is by the contributor Lumen (pull requests 60 to 106) on top of this program's own proofs. Every
step was checked by at least two independent AI referees, most computed parts were re-run in full by one
referee with its own program, and the whole chain was read a third time as one argument. **It is not in Lean as a whole and no
person has read it.** Weakest inputs, named in the public status: bases with b − 1 = 3·prime and the prime
between 5.3 and 44.2 million rest on computations of this program that were run once and only sample-checked
(update 13:11 UTC: both parts have now been run a second time in full by an independent program, with
identical results, `PUSH24/XII13/rangeA2/REPORT.md` and `PUSH24/XII13/bridge2/REPORT.md`; and the
thresholds of that proof, which had been computed in floating point, were recomputed in rigorous interval
arithmetic at 13:19 UTC: all on the safe side, `PUSH24/XII13/thresholds2/REPORT.md`); everything below 16,000,000 rests on the one cluster run with partial
re-runs; three of the computed ledgers were recomputed by one referee only.

- **Default (what happens if you say nothing):** it is published in the public repository with exactly that
  label. The second run of the weak input is recorded when it ends, and the label is corrected the same hour
  if it disagrees. After Sunday's reset the first line of the next plan is an assessment of putting the chain
  into Lean (size first, then a go or no-go), as I said on 2026-12-18. Nothing is sent to Dan, nothing is
  submitted to his site, nothing is posted on Manifold.
- **Options that are yours:** (a) tell Dan or submit it to his site: his market on the conjectures resolves
  whatever is unresolved as NO at the end of 2026, and resolution goes by submissions to him; he has so far
  picked up results from the public repository by himself (conjecture 5 on 2026-12-13), so he may do so again
  without anyone telling him; if you want it submitted, a submission would have to say plainly that the proof
  is checked by AI referees only. (b) answer the tag on Manifold. (c) hold the public label at "claimed, in
  checking" until the second run of the weak input is in, or until a person has read it. (d) ask for a
  reading by a person. My recommendation: leave the default, and decide (a) yourself before 31 December.

> Fine as-is. I've noted the developments to Dan in private communication, he is aware of general progress soon after it is pushed to the repo. No need to keep bringing up "tell Dan about X".

## 15. Putting the written parts of conjecture 12 into Lean: go on to a pilot, or stop at the assembly? (new 2026-12-20 17:36 UTC)

You asked on 2026-12-19 whether Lean could settle conjecture 12 in full; I said no and promised a measured
design before any proving. It is in (`F12S/DESIGN-ROUND5.md`, `F12S/DESIGN-LAYER-I.md`, both of 2026-12-20).

**Where the Lean package stands** (`F12S/conj12s/`, audited): Dan's statement follows from 25 named hypotheses.
14 of them are computations of 10⁵ to 10⁹ steps that Lean's kernel will never check. 11 are written proofs.
It is not a Lean proof of conjecture 12 and cannot become one in full.

**What was measured.**
- The contributor's finite method, which proved one hypothesis on 2026-12-20, does not carry over to the other
  written ones: each needs its analytic argument formalised (about 5 to 19 prover legs each; a leg is one
  agent for 10 to 40 minutes) and, for most, its numerical table checked by the kernel.
- The kernel can check those tables. Five real rows of one table were proved through a checker whose soundness
  is proved once: 25 to 29 seconds and about 8 GB of memory per row, standard axioms only. Extrapolated kernel
  time per table: minutes to hours for four of them, tens of hours for two, and 180 to 480 core-hours for the
  largest (43,456 rows), which would be a cluster batch.

**Options.**
- **(a) A bounded pilot (my recommendation).** One written hypothesis end to end: `c12_64` (the unit digits in
  the middle range; 865 table rows, about 1.7 hours of kernel time on eventeo). Its discharge also removes
  `c12_62`, which follows from it in Lean, so the count would go from 25 to 23. Estimated 12 to 15 legs with
  the audit, about 3 to 4 points of the weekly budget, half a day. It gives the real cost per hypothesis before
  anything larger is decided.
- **(b) The full written part that the design ranks as reachable** (five hypotheses: `c12_69`, `c12_64`,
  `c12_67`, `c12_68`, `c12_63i`): about 50 legs, 10 to 13 points, two to three days, plus the cluster batch for
  the largest table. The count would go to about 19, of which 14 are the computations.
- **(c) Stop at the assembly.** Publish the two designs and the five proved rows, leave the analytic layers to
  the contributor (who is writing Lean aimed at these hypotheses) with us checking and wiring, and spend the
  budget on other lines (the second cluster run, conjecture 2).

- **Default (what happens if you say nothing):** (c) until you answer. I start no proving on this line; the
  designs are published; contributed Lean is checked and wired as it comes.
- **What it buys, in one sentence:** each written hypothesis discharged replaces "checked by AI referees, table
  evaluated by scripts" with "checked by Lean's kernel" for that step; it does not touch the 14 computations,
  for which the second cluster run (prepared separately, coming to you as its own question) is the remedy.

> I leave this to you as part of your prioritization work. If you feel you have more valuable things to spend your time on, novel research on other conjectures may well be better. Lean verification is nice but not absolutely necessary.

## 16. A second cluster run below 16,000,000 with an independent program: shall it run? (new 2026-12-20 21:33 UTC)

**What it is for.** Conjecture 12 is recorded as settled in every base. Above 16,000,000 that rests on a written
proof; below, on ONE run of one program on the cluster (the run you submitted on 2026-12-15). That single run is
the weakest input of the whole result. A second program now exists that shares no code with the first, and a
package to run it over the same 12,000,000 bases.

**What was done to make it trustworthy** (`PUSH24/XII6/run2/`: `DESIGN.md`, `IMPLEMENTATION.md`, `REVIEW.md`,
`REVIEW-V2.md`, `REVIEW-V3.md`, `anvil2/NOTES.md`):
- The program is the independent checker of 2026-12-15 lifted to 128-bit arithmetic, with a fast filter and a
  linear-time exact check of each candidate number. Caveat: its author wrote the filter after reading the first
  program, so the filter is independent in code, not in authorship; the program checks the filter's formulas
  against digits computed from the definition for every digit as it runs.
- A reviewer who was barred from reading the first program proved every step of its logic from the definition,
  checked every integer range, ran its own brute force (611,953,325 two-run numbers in bases 2 to 300: the only
  nice one is 69 in base 10; exact agreement at every base from 101 to 10,000) and injected faults; the gaps it
  found were closed over three further versions, each re-read by it. Final verdict: fit to run.
- The packager found, before anything went to the cluster, that the first version's final check would have
  taken about 56 hours per candidate near the top of the range; that check was replaced and re-reviewed.
- Each candidate's digit strings are certified at run time (right length, every digit in range, agreement with
  the true square and cube modulo two 61-bit primes).
- On 320 bases with candidates, and on about 300 others, it agrees with the first run line by line.
- The package was tested end to end in a Rocky Linux 8 container with Python 3.6, as the first one was after
  its first version failed: killed workers, time limits, resubmission, merge, refusals.

**What it costs you.** Units: our estimate is about 7,000 core-hours (range 4,900 to 9,400). The first program's
own calibration on the cluster came to 8,504, and this program measured 0.965 times the first on the same x86
machine, so 7,000 to 9,000 is the honest expectation. The calibration job measures it on a node and refuses
above 10,000. Your time: the same three steps as last time (unpack, a calibration job of 5 to 10 minutes, one
array job of about 6 or 7 nodes for 9 to 12 hours), then one tar file back. Not tested, because it cannot be
from here: the cluster's own scheduler, filesystem, compiler and Python, and 128 workers at once; the
calibration job is the test of those.

**The package.** `~/projects/nice/scratchpad/2026-12-anvil-c12/anvil-c12x-ready.tar.gz` (the allocation of the
first run is filled in; that folder is not synced anywhere). Its `README.md` has the three commands and what to
check. Nothing is submitted by me.

- **Options:** (a) run it (my recommendation: it removes the one input of the result that rests on a single
  run, for about the cost of the first run); (b) not now: the package stays ready; (c) a smaller run first
  (the calibration job alone costs at most about 43 units and tests the package on the cluster).
- **Default (what happens if you say nothing):** nothing runs. The record keeps naming the single run as the
  weakest input.
- **When results come back:** put the tar file in that folder; I merge, verify and compare base by base with
  the first run, and the record changes only if every base agrees.

> I don't plan to run a second program on anvil of that size simply to reproduce the results we got last time unless you have found a bug in the original program that would make it untrustworthy. I believe an external judge's mind would not be swayed by an additional program run if they did not trust the first, unless there was a bug in the first. If you had one that verified the same information in under 1000 CU I would reconsider.

## What happens next if you say nothing

1. Pull request #286 stays a draft. I watch its CI, fix a red check with a new commit and say so, answer review
   comments, and merge `main` into it by merge commit when `main` moves. I change nothing else on its branch.
2. Nothing else is opened from the middle-out work; nothing is deployed.
3. No validation change (item 3) without your word; demoux is not used again without a new grant.

> Nitpick: Please avoid self-contradiction. When the status of an item changes please don't only append a note, this makes it harder to parse old state vs current state. Change the wording so that the entire document reflects the current state. This is mostly reflected in the **New** or **Done** notes. I just want the current state so I can make a decision. Keep the "Where things stand" section in actually ten lines or less.
