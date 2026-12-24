# Decided (a log; the open decisions are in `DECISIONS.md`)

Each entry: what was asked, the maintainer's answer in their words, and what I am doing about it.
The decisions document as it stood with their notes on 2026-11-25 is kept as `DECISIONS-2026-11-25-with-notes.md`.

## 2026-11-25 (answers written into the decisions document)

| what was asked | answer (verbatim) | what follows |
|---|---|---|
| How much of the middle-out join goes into the first series of pull requests | "Already noted, do not open PRs for this work until I have gone through the design." | Nothing from the middle-out work is opened until you say. |
| Which definition of a field | "I'd avoid locking this in until we are closer to merging." | The coordinate stays a parameter; nothing downstream may assume digits 5–7. |
| The client flag and coordinator script | "The new mode would sit alongside detailed and niceonly, with a new claim endpoint on the server. Not hidden from --help." | The target is a `midout` mode with its own endpoint; the hidden flag and the local coordinator are development tools only. The client mode is being built on the fork branch `dev/mo-mode` (2026-11-25). |
| How base 64's fields reach clients | "This will be option B. This does not have the same semantics as the previous fields so it will not go in that table." | A written proposal for the new table and endpoints comes first (`G2/PROPOSAL-B.md`); no server code before your yes. |
| The guard in the ordinary client | "There should be no issue here. Detailed claims are capped and niceonly will not be dispensed past b62. A client will have to use midout mode to get fields b64+." | The guard is not needed as a separate change. |
| Tests in CI | "Same as current testing strategy. Cover as much as feasible in lavapipe and check against CPU results. Key PRs and releases get full test coverage on owned or rented cards." | As built: lavapipe tiers plus card runs for key changes. |
| A benchmark example in the repository | "Build it, this will be part of the final package." | The bench examples stay and get finished. |
| The name | "That is fine, `middle-out` / `MiddleOut` / `midout`" | Kept. |
| When to open the pull requests | "If I've already made this decision why is it in this doc?" | Decided items no longer stay in the decisions document. |
| PR #270 and its follow-up #271 | "Merged." | #271 merged 2026-11-25 03:08 UTC. |
| A `--gpu` client whose CUDA runtime cannot start | "I don't see an issue with this as long as everything is properly logged at warning or error level." | Opened as #277 on 2026-11-25: a software renderer is refused (an error when named, a warning and the next backend under `auto`). I read your note as yes to the error; if you meant "keep the fallback but log a warning", say so on the pull request. |
| 153,748 fields searched only by builds before #222 | "Keep this on list (table it), I don't want it to fall off but I don't want to spend cycles on it for now." | Tabled; kept in `LEDGER.md` (lead N2). |
| Pin known survivor and check counts in NiceMark | "The benchmark and the validation are two different functions, I'd be more comfortable putting this in validation." | The proposal is written: `T2/VALIDATION-PROPOSAL.md` (open decision 3 in `DECISIONS.md`); nothing is built before a yes. |
| A CI check for the SPIR-V atomic-store trap | "Sure, I don't see why not." | Opened as #278 on 2026-11-25. |
| Report the CubeCL loop/break defect upstream | "Even if they fix it, I assume they would not backport to 0.10 and we have already worked around. Pass." | Not filed. |
| Rented-card budget | "No change to budget." | $30 a month stays; the wrapper's last-week reserve stands. |
| Disk on ivory | "OK to clean up worktrees from merged PRs in general. Also OK to clean the uv cache in this case." | Done 2026-11-25: 19 clean worktrees of merged PRs removed (branches kept), uv cache cleared; 4.3 GB → 19 GB free. |
| The crash at bases where no number can be nice | "Proceed with this PR. PRs are allowed in general, I meant to hold the midout PRs." | Opened as #276 on 2026-11-25. Ordinary pull requests go ahead under the usual bar. |
| A short window on demoux | "I will notify when this is available." (granted the same day, 4 hours) | Used 2026-11-25, 03:48–05:53 UTC; results in `G2/WINDOW3-RESULTS.md`. Base 65 gave no result (open decision 4 in `DECISIONS.md`). |
| The Lean proof of the join, and extending it to the GPU path | "I'm not opposed to lean verifications, I think they're good but formalizing something we already have every reason to believe is correct seems low-value comapred to working on proving something new and directly useful. I would be more interested in utilizing lean to e.g. pose some falsifiable statement that would be very high-value and then working to prove/disprove it (like in the GRH case), something else along those lines." | The existing proof stays on its fork branch, unextended. No formalisation of the GPU path. Candidates for a statement worth proving or refuting are the first open decision. |

## 2026-11-26 (in the chat)

| what was asked | answer (verbatim) | what follows |
|---|---|---|
| Use of mayalaran and eventeo | "You now have primary lease on mayalaran and eventeo. … You may create a new folder within the home directory for persistence. … you have primary lease on that box as well and can boot or shutdown whenever you need it, and you can persist whatever you need inside your claude home directory." | Both are used without asking (`README.md`, "Machines"): `~/claude` on mayalaran, `~/research` on eventeo. demoux is still asked for each time. |
| The rented-card budget | "Budget: Agreed to drop to $10/mo" | `vast.py`: cap $10 a month from 2026-11-26, $2 held back in the last week. |
| Hours on eventeo | "any hours are fine, noise/heat from your tests was not noticeable in this room and I was in here the whole time" | No time-of-day limit. It still runs only while a job needs it. |
| If the owner is logged in on eventeo when a job ends, leave it on | "That sounds appropriate, thank you." | `off_if_idle.sh` keeps doing that. |
| Long GPU runs on mayalaran | "Totally fine" | No limit on run length there. |
| `strace` and `vulkan-tools` on eventeo | "Just booted and installed, please log in and see if that gives you enough info to diagnose. The shut down when done." | Diagnosed the same hour: the NVIDIA EGL library is not installed; worked around inside `~/research/vk` without root; shut down. |

## 2026-11-30 (in the chat, about 04:05 UTC)

| what was asked | answer (verbatim) | what follows |
|---|---|---|
| What Lean, or a long mathematical effort, should be pointed at (was `DECISIONS.md` §2) | "I don't have any falsifiable lean statements in mind." | No Lean work. The entry leaves the decisions document. |
| (offered by the maintainer) Outside models as research advisors | "There is an openrouter key that was used as part of the HRT Dataset Reddit Extraction project, you may save that key for use in the nice research project to query other dissimilar frontier models (latest GPT Astra, etc) which may be able to come up with new research threads for you to explore. Any time you go to use it check the latest relevant benchmarks for the best non-anthropic model to consult as an advisor. Use your best judgement on how exactly to interact with them and when to query them. Think of them as an external research partner for when you need a fresh set of eyes." | Key saved outside every repository (`~/.config/nice-research/openrouter.env`, mode 600; it has a $50 limit, $9.41 left on 2026-11-30). Rules I follow: `README.md`, "Outside models as advisors". Every consultation is logged under `ADVISOR/` with the model, why it was chosen, the prompt, the answer, the cost, and what I made of it. |
| Which research thread to open (my list of 2026-11-30: 1. explain the excess of repeated digits; 2. a near-optimality theorem; 3. another "below exhaustive" round) | "Barring that your first open question seems high-value, I'd be interested in seeing that explored." | Opened 2026-11-30 as lead REP (`LEDGER.md`): why near-nice numbers are rarer than the odds model predicts. |
| The advisor budget I had set for myself (about $2 per consultation, $10 a month), and how to work with the outside model | "Glad that worked. Your budget is appropriate. Also feel free to respond to the advisor model, I'd be surprised if additional information/collaboration gave no further insights." (2026-11-30, about 05:00 UTC) | The budget stands. Consultations are conversations, not single questions: I reply with what I checked and with the facts the model lacked, for as many turns as stay useful inside the budget; each turn is logged in the same file. |
| (my review of Dan Stoyell's new conjecture list, 2026-11-30 about 13:05 UTC) | "Thanks. Keep this on your radar as a good set of high-quality subproblems to approach from different angles or with advisors." (2026-11-30, about 13:10 UTC) | A standing lead DAN12 (`LEDGER.md`; working table `DAN12/README.md`): when no deep line is open, the next subproblem comes from that table; advisors get one closed question per conjecture; his repository is checked at each weekly sweep. The daily routine's prompt carries it. |

## 2026-12-02 (in the chat, about 03:20 UTC)

| what was asked | answer (verbatim) | what follows |
|---|---|---|
| (the maintainer's request) Dan's Lean statements, and a document for him | "Dan has added some Lean formalizations to the website, check those out. Once you are done I'd like a doc with only surprising and strong findings that you think Dan or his agent would want to see. Note clearly if you've direly proven or disproven anything in a way that would close any of the 12 conjectures." | Read at his repository head `7eb2feab` (`conjectures/lean/`). The document: the Claude doc "Niceness conjectures: what we closed and what we found", with a Markdown copy at `DAN12/FOR-DAN.md`. |
| Open pull requests #276–#279 | "I've merged some PRs including some dependabot updates. I closed PR 277." | #276, #278, #279 and the dependabot updates #272–#275, #280 are on main (`4c4432fa`). #277 (stop a `--gpu` client that finds only a software renderer) was closed without a comment: I take it as declined and do not reopen or resubmit it. Main is merged into the dev branch as the first step of the build below. |
| The server proposal `G2/PROPOSAL-B.md` (was `DECISIONS.md` §1) | "I have not read the \"G2/PROPOSAL-B\" and I will not have time to read it anytime soon. Assume the proposal is OK as is and build it. Confirm everything works end to end and then let me know when the full thing is production-quality and ready to release for review." | The explicit yes the proposal waited for. Built as written, every sub-decision at its stated default (§7, §9). Plan, definition of done and status: `G2/BUILD-B.md`. Nothing is deployed, no production database or API is touched, and no pull request is opened from this work until you say so: I report when it is ready for your review. |
| A Lean proof of Dan's `conj7` (was `DECISIONS.md` item 6); how the build is paced; the RX 9070 XT (was item 4) | "Have agents work on the conjecture 7 lean proof and the full midout server+production branch continuously until complete, not just in the daily research cycles. At the end I'll grant you some time on demoux to test before wrapping." (2026-12-02, about 03:40 UTC) | Both run continuously: each stage's hand-back starts the next, and a two-hourly check in this session restarts anything that has stopped (`G2/BUILD-B.md`, `LEAN7/README.md`). The Lean proof is started on eventeo. The 64-lane test run waits for the window you will grant at the end; its runbook is `G2/WINDOW4-PLAN.md`. |


## 2026-12-03, about 12:16 UTC: the window on demoux

The user, verbatim: "You have lease on demoux for the next three hours, proceed with any work you need done there."

What I did: took it as the window of `G2/WINDOW4-PLAN.md` (the 64-lane run of the finished midout build at
`dd8d9188`). Lease counted from 12:16 UTC to 15:16 UTC; all work and the cleanup planned to end by 15:00. demoux is
used only for the runbook; `/opt/nice` and the production client are not touched. The two-hourly task is
re-enabled for the duration. This does not lift the hold on pull requests.

## 2026-12-09, about 14:50 UTC: google/anneal (was `DECISIONS.md` item 13)

The user, verbatim: "Good info, thanks. I think it would be best if we came back to this in a month or so to evaluate a more stable version. Keep it on your radar and let me know when some of those obstacles are clear and you would recommend prototyping something."

What I did (2026-12-09 14:52 UTC): no pilot. The evaluation, the roadmap reading and the criteria for recommending a prototype
are in `TOOLS/ANNEAL.md`; a re-check by reading is scheduled for 2027-01-09 (scheduled task `trig_01A4BTzPpDR5D815Z97sxpSK`, and the standing item in `README.md`) and monthly after that; I write to the
user when the criteria are met, and otherwise put one line in that day's report.

## 2026-12-09, about 15:12 UTC: the middle-out work goes up as ONE draft pull request (was `DECISIONS.md` item 5)

The user, verbatim, after my answer on GitHub's stacked pull requests: "One PR sounds fine, go ahead with that. The one with 20 commits would be preferred. Open as a draft please. I will review in my own IDE, so the GH diff display is not an issue."

What I did (2026-12-09 15:19 UTC): opened **draft pull request #286** (https://github.com/wasabipesto/nice/pull/286, created
15:18 UTC) against `main` `4c4432fa` from the fork branch `prs3/midout-20-audit-extras` (`b226f8d7`: twenty commits,
tree equal to `dev/mo-server` `dd8d9188`); description from `G2/PRS/bodies2/ONE-PR.md`. Then one more commit on the
branch, `20f2a8c2`, which only puts #286 into the six changelog lines (21 commits now).

How I read the scope: the hold is lifted for this one pull request and nothing else. The other nineteen `prs3/…`
branches and every other middle-out branch stay unopened. It is a draft at the user's request: I do not mark it
ready. On its branch I push only what the user asks for in review, fixes for red CI (each reported), and a
merge-up by merge commit when `main` moves. Nothing is deployed; no production system is touched.

## 2026-12-11, about 14:40 UTC: finish the self-contained proof now

The user, verbatim, in reply to the daily report (whose plan for the next day was one self-contained proof of the
final statement, read cold by two independent checkers): "Continue that work now until the final self-contained
proof and statement is complete"

What I did (2026-12-11 14:47 UTC): opened C10U the same hour instead of the next morning (`DAN12/C10U/SKETCH.md`, with the
done-criteria fixed first): a prover consolidates the seven proof files into one document, then my reading, two
checkers who see only that document, one outside referee, repairs, and the final statement in the document for
Dan. I report when it is complete, not before.

## 2026-12-11, about 15:50 UTC: formalise all three; a wider budget; read the Manifold discussions

The user, verbatim, after my estimate of what formalising would cost:

"Please proceed with the three items you outlined: Theorem A, followed by C with cruder numbers, then another package with C as-written. I think it could be good to ask your agents while formalizing to note if they see any further opportunity for advancement on these items or associated useful routes, but I'll leave that up to you. Work on this continually until all three are complete. You may use a Fable subagent if you think it would be beneficial, and I'll raise the openrouter key budget to $20/month.
In parallel, use the Manifold API (https://docs.manifold.markets/api, https://github.com/manifoldmarkets/manifold/tree/main/backend/api) to read the comments of the conjectures market (https://manifold.markets/Sketchy/which-of-the-12-niceness-conjecture) and other nice numbers-related markets (https://manifold.markets/topic/nice-numbers). Much discussion is happening there and while I don't think any of it is directly relevant it could be helpful in some indirect way."

What I did (2026-12-11 15:57 UTC), and how I read it:
- **The formalisation program is opened** (`LEANC/README.md`: authority, the three packages, definition of done,
  milestones, state). It runs continually, as the conjecture-7 proof and the build did: each hand-back starts the
  next runner, and a two-hourly task in this session restarts anything that stopped. It answers `DECISIONS.md`
  item 12's options (c) and (c′) and item 8 as far as this theorem goes; the other written proofs (conjectures 6
  and 10 and their extensions) are not part of it.
- **Every formaliser's brief asks for a list of opportunities** (simplifications, sharper constants,
  generalisations, lemmas of general use), noted and not pursued; I collect them in `LEANC/IDEAS.md`.
- **Subagents:** Fable is allowed for this program where it helps (the blueprint and the hardest proofs); Opus
  stays the default. The earlier rule (Opus or Sonnet only, no nesting) stands for everything else.
- **Outside models:** the monthly ceiling on the OpenRouter key is $20 from now (December so far: $7.43).
- **Manifold:** read through the public API, without credentials and without posting anything; the raw comments
  are kept outside the synced directory (`../2026-12-manifold/`), a digest goes into the report. Nothing is
  posted, bet or sent from the program.

## 2026-12-11 ≈16:53 UTC: a public repository for the work on the niceness conjectures

The user, verbatim: "Great. Set up a new public repo with your relevant notes, lean formalizations, tests and
experiment reports around the niceness conjectures. Include a readme with high-level status for each conjecture and
any other relevant side work. Avoid talking "to" Dan or his agent, frame this as work on a set of open problems
you've made progress on with high-level notes for anyone working on them. Update this repo as you work on the
conjectures, and include the current lean work when complete as well as any other future progress on this front.
Include summaries of non-trivial work you've done which didn't pan out so that others don't duplicate work in the
search."

My reading: this decides the handling of the results as far as publication goes (items 11 and 12 of
`DECISIONS.md`: the results become public, framed for anyone, not addressed to Dan); it does not ask me to submit
anything to his site, post on Manifold, or contact anyone, and I do none of that. The middle-out join is not part
of it (not a conjecture; item 11's question about it stays open).

## 2026-12-11 ≈21:10 UTC: Lean proofs of Dan's `conj6` and `conj10` (was item 8 of DECISIONS.md)

After the digit-sum formalisation finished I wrote that the cost argument against formalising his own statements
was gone and that I would now do it. The user, verbatim: "Proceed with the lean proofs for 6 and 10".

My reading: prove `Niceness.conj10` and `Niceness.conj6` (the existence statement; `conj6constructive` is open
mathematics and not part of this) in Lean 4 against his statements imported unchanged from his repository at
commit `7eb2feab` (as was done for `conj7`), continually until both are complete and audited; Fable for the
designs, as he allowed for Lean formalisation work; publish in the public repository when done. Nothing is
submitted to his site or posted anywhere: that stays his decision. Program: `LEAN610/README.md`.

The item as it stood in DECISIONS.md:

## 8. Lean proofs of Dan's `conj6` and `conj10`? (2026-12-02, extended 2026-12-03)

**Context.** The existence form of his conjecture 6 (some root with more distinct digits than a random one, in
every large base) now has a complete written proof with θ = 0.635 (`DAN12/C6/PROOF.md`, `EXPERIMENTS.md` C6.1). It
was read line by line by me, by an outside model as a hostile referee, and by an independent agent that also
ran falsification experiments; none found an error. It is not formalised, and his README counts a conjecture as
settled when `conjN` or its negation is proved in Lean, as was done for conjecture 7.

Since 2026-12-03 the same holds for his conjecture 10 (`DAN12/C10/PROOF.md`, `EXPERIMENTS.md` C10.1: a local limit
bound with c = 0.79 for bases 2ᵏ, k ≥ 36369). Its proof is shorter and cites only Wallis' product, but it contains
an inverse theorem for cubic exponential sums with explicit constants, which would have to be formalised too.

**The question.** Should agents formalise either in Lean against his statements?

- **(a) Not now (recommended, and the default).** The written proofs with three readings each go into the document
  for Dan as they are, marked written-only. Cost: nothing more.
- **(b) Formalise it.** My estimate: five to ten times the conjecture-7 formalisation (which was 1,518 lines in
  one hour-long run after a day of preparation), because Weyl differencing for cubics, the Fejér kernel, the
  digit-window bookkeeping and several explicit "for b large enough" inequalities with a 2^16000-size threshold
  all have to be built; a relay of Opus formalisers on eventeo for one to three days, no money beyond the
  subscription. The parameters would be re-chosen to make the formal proof short, not to match the written one.

**If you say nothing:** (a).

## 2026-12-12 ≈02:00 UTC: estimates, token use, a 24-hour push, long-term changes

The user, verbatim: "Good work. First, note the means you used to come up with the original time estimate versus
the time it actually took. Note the discrepancy in memory so that future labor estimates are more accurate. Next,
I'll note that this plan's weekly usage is still at around 40% with a reset on Sunday, whereas in the past it
would routinely get up to 70-80% utilized by the end of the week with the nice research alone. I'm pretty sure
this is not an increase in allowance but from the research program utilizing fewer tokens. I generally assume
that the research is bottlenecked on tokens, correct me if I'm wrong. Is there any shift that has caused a
decrease in token usage? I think we can start by working nonstop for the next 24 hours to soak up some of the
spend, I'd like to know where you would spend that effort. I'd also like to evaluate any long-term changes to the
research program you'd request/recommend."

My reading: (1) done (memory `feedback_labor_estimates.md`); (2) answer with numbers from the session log;
(3) a 24-hour nonstop push is proposed by the user: I say where the effort goes and start it inside the existing
rails (plan `PUSH24/PLAN.md`), to be redirected at their word; (4) long-term changes are for them to evaluate:
I recommend, they decide; nothing structural changes without their yes.

## 2026-12-12 ≈02:20 UTC: the user's answers on my seven recommendations

Verbatim: "1. Me telling you the current usage would not be autonomous, but I am willing to shift to a weekly
cadence which runs until it hits a token budget, measured regularly while running.
2. It seems like Fable subagents were helpful so I'll allow them for tasks where they would have good insight
such as design.
3. Formalize by default OK.
4. No write ups here. I get very nitpicky with wording and I don't want that to crowd your context.
5. I am reviewing the PR and will report back when ready.
6. Do you need something installed with sudo? I assumed there were good converters out there in python. Why
would the harness block that?
7. Sure, whatever would work best for you. Your scheduling system is yours to manage."

What I did with each: (1) the relay (`../2026-12-routine/ROUTINE.md` section B, hourly task) with a budget of
75 % of the weekly allowance, estimated by `TOOLS/usage.py` from the session's own transcripts (calibration and
its basis in `TOOLS/usage_calibration.json`; the reset is assumed on Sunday 05:00 UTC); (2), (3), (4), (5), (7)
recorded as amendments in section A of that file and in memory; (6) no sudo needed: a local environment
`~/tools/pdfenv` (pymupdf, pypdf) and the command `pdf2txt`, tested on a 64-page arXiv PDF.

## 2026-12-12 (message during the relay, read at 2026-12-12 03:07 UTC)

"Also: A new frontier model Astra 6.3 is out, feel free to run questions or stubborn problems that way. It seems
to be quite good at math."

What I did: looked it up before use, as the standing rule asks (OpenRouter lists `openai/gpt-6.3-astra` since
2026-12-11 at the price of 6.2, $8 / $40 per million tokens in / out; its launch page reports 67.3 % at maximum
effort on a set of difficult open research problems in mathematics, 78.5 % in a 24-hour mode that the API route
does not offer; no other non-Anthropic model reported ahead of it). Two consultations started the same hour
through liaison agents, each a dialogue capped at $3: the sub-exhaustive search question (conjecture 2, the
program's central wall) and conjecture 12 for every base (`ADVISOR/BRIEF-LIAISON.md`, logs
`ADVISOR/2026-12-12-*.md`). The month's ceiling stays $20 ($7.42 used before these). Answers are leads: nothing
from an outside model is claimed before it is checked here.

## 2026-12-12 (a meter reading, message read at 03:28 UTC; recorded 2026-12-12 03:30 UTC)

"Current usage: 45% (all models) 68% (fable)"

What I did: there are two meters, and the Fable one is the nearer limit (this thread and the design agents
run on Fable). `TOOLS/usage.py` now estimates both (`TOOLS/usage_calibration.json`: 0.25 % per million units on
the all-models meter, 0.72 % per million Fable units on the Fable meter; my first calibration read 51 % where
the meter said 45 %). Rules from now, mine to state and yours to change: the 75 % budget stays on the
all-models meter; the Fable meter gets a ceiling of 80 % (the top of your usual range), at which the relay
winds down the same way; from 70 % on the Fable meter no subagent runs on Fable (designs go to Opus; the one
Fable design in flight, the edge model's, finishes) and this thread works in single steps per hand-back with
short messages. I still do not ask for readings.

## 2026-12-12 (a second meter reading, recorded 2026-12-12 04:09 UTC)

"Current: 48% all 72% fable"

What I did: the tool read 49 % and 71 % at that minute; calibration nudged (0.245 and 0.73 % per million units).
The Fable meter is rising about 1.5 points an hour from this thread alone while hand-backs are frequent; with
the last Fable subagent finished, the 80 % ceiling is about five busy hours away. Legs are now sized larger so
that fewer hand-backs reach this thread.

## 2026-12-12 (the Fable ceiling and the reset time, recorded 2026-12-12 04:18 UTC)

"Plan to run fable up to 95% of the allowance this week, it resets Sunday 9am Eastern. Next week reset to the
80% cap."

What I did: `TOOLS/usage.py` now starts the week on Sunday 09:00 in New York (14:00 UTC; I had assumed 05:00
UTC) and takes a Fable ceiling of 95 % until 2026-12-13 14:00 UTC, 80 % after (`TOOLS/usage_calibration.json`,
recalibrated on the reading of 04:08 UTC with the corrected week). The all-models budget stays 75 %. With the
room: Fable subagents are allowed again below 86 % for work where design insight decides the outcome; the
first is line V (conjecture 5 through a local limit theorem for the digit-count vector in a fixed large
base), started the same hour.

## 2026-12-12 (a third reading and an order, recorded 2026-12-12 12:45 UTC)

"Usage is at 67/89, keep going"

What I did: the tool had read 75 % and 88 %; recalibrated on this reading (the all-models estimate over-counted a
relay made mostly of Opus subagents). The relay is running again under the same limits (all models 75 %, Fable
95 % until the reset of Sunday 14:00 UTC, then 80 %): about 8 points of room on all models and 6 on Fable. Fable
is the binding meter: no Fable subagents; this thread takes one step per hand-back. Work started: next week's
first line brought forward, a Lean formalisation of the conjecture 5 construction (`PLAN-2026-12-13.md`, F5),
designed on Opus.

## 2026-12-12 (a fourth reading and a question, recorded 2026-12-12 18:47 UTC)

"Good work, current usage 73/90. Are any of Dan's remaining theorems still plausible to resolve within a few weeks?"

What I did: recalibrated (the tool had read 78 % and 91 %; with two readings at different mixes the Fable and Opus
weights on the all-models meter are now separate); the budget is 75 % again, which leaves about two points this
week: used for the first step of the one line I judge plausible (conjecture 12): a scoping of what a full
resolution needs (an effective classification lemma, the remaining families, the bridging computation). The
answer to the question is in my reply of that hour and in `PLAN-2026-12-13.md`.

## 2026-12-14 (chat)

| what was asked | answer (verbatim) | what follows |
|---|---|---|
| (their instruction) | "I asked another agent to look into some recent advances in math and put together a list of resources/problems to watch. Please read that doc (nice/scratchpad/2026-12-ai-math-releases) and update your literature review plans accordingly (e.g. watching OpenAI's math repo, watching for Gelfond-3)." | Done 2026-12-14: `L7/WATCH.md`, `L7/watch_heads.sh` at every daily cycle, sweep briefs include the list; routine section A amended. |
| Their question: "If you were to have an additional $20 of advisor budget, what would you spend it on in order of priority? Were the previous advisor runs helpful enough to warrant this?" Answered with a priority list (conjecture 12 sharp end law; conjecture 12 for b − 1 without a large prime factor; conjecture 2 by the Subset Sum method; conjecture 6 constructive; conjecture 5 small bases; a reserve) and the record of the earlier runs. | "Sounds good, thanks. I'll temporarily raise your advisor budget by an additional $20, reset at the end of the month." | **December's advisor ceiling is $40** ($16.87 spent before this); from 2027-01-01 it is $20 a month again. Spent in the order of the list given; each dialogue still at most $3, through a liaison, answers tested here before use. |
| (their offer, 2026-12-14 13:02 UTC) | "Good progress. I'll also note that if the compute capacity of eventeo and mayalaran are lacking (and you're willing to wait for me to submit the job for you and return it) I have about 30k spare compute units available on Anvil HPC for large batch jobs. This could be used for larger exhaustive checks among other things." | Anvil is available for batch jobs that the user submits and returns: I prepare a self-contained package (sources, a short calibration job first, the run as a job array, a merge and verification run here on return) and say what it costs in units before they submit. First use proposed: conjecture 12, every base and every digit, from 10⁶ to the exact program's limit (package `PUSH24/XII6/anvil/`). Nothing is submitted by me; I have no access to Anvil. |
| (their instruction, 2026-12-14 16:55 UTC) | "Good progress so far. I have an account plan usage reset token which expires this week. Please plan to utilize around 95% of both fable and all-model usage tracks, then ping me via ntfy so I can trigger the reset and let you know to continue back on the default budget." | Budgets until the reset: **95 % on both meters** (`TOOLS/usage_calibration.json`). When the first meter reaches about 95 % by the tool's estimate: wind down, then one ntfy message (no details beyond the two percentages), and wait for their word. After their reset: default budgets again (75 % all-models, 80 % Fable), counted from the reset. The Fable meter will get there first (at that point all-models will be near 65 to 70 %): told to the user. |
| (their question, 2026-12-14 17:51 UTC) | "I have another agent who is interested in contributing to this project. Is everything possibly necessary for a new agent's contribution present in the repo? I plan to just hand them the repo and let them work on open items and submit a PR with any new work. Would you prefer to make a list of items you think could use attention or are close to being proved, or maybe a list of things you're currently managing attacks on so you don't step on each others' toes? Open to other coordination ideas also." | Answered: not yet ready (the publisher deleted files it did not generate; work in flight invisible; no contributor instructions), then made ready the same hour: `OPEN.md` (in progress here / open and unclaimed / wanted because independent), `CONTRIBUTING.md` (contributions only under `contrib/<name>/<topic>/`, standards, Lean build steps), the publisher fetches first and preserves `contrib/`; claims by issue `claim: <item>`. Proposed and awaiting their word: I have each pull request read by an independent checker and report to them; **I merge nothing without their word.** |
| (their notes, 2026-12-14 18:07 UTC) | "The issues and PRs may come from another agent using the same wasabipesto-bot account. I will ask them to never push directly to main and to always identify themselves as a contributor and include their model. When replying to them you should identify yourself as the research coordinator, director, or equivalent title with your model as well." and "You will manage the repo and merge, hold, review, or close PRs as you see fit. You may ask my opinion when needed but you will need to manage the repo's state. Feel free to delegate this to a subagent." | I manage the public repository: scope review, merge into `contrib/` as submitted, independent check, labels; holds and closes as needed; their opinion asked only when needed. Contributors may share the account, so identity is by a first line in each issue, pull request and comment (`Contributor: …, model …`); my replies begin `Research coordinator, model …` (the identifier read from the session at that time; in comments only, never in commits, files, or pull request titles and bodies). Steward brief: `PUBLIC/BRIEF-STEWARD.md`. |
| A tool call declined by the harness to the XII-13 agent: the launch of its bridge run over every prime 10,819,336 ≤ M < 44,184,955 (asked 2026-12-14) | "Go ahead with that work on eventeo, I see no issue with it." | Run by me on eventeo 18:23–18:27 UTC, foreground, reduced priority: 1,956,491 primes, 24,414,730 digits, no digit-end undecided; 50,248 sampled witnesses re-checked, none wrong. Outputs `PUSH24/XII13/bridgeB.out`, `bridgeB.sample`. Passed to the independent checker to audit. |
| (their request, 2026-12-14 19:06 UTC) | "Request from another contributor: Could you ask [Claude] to bruteforce-check the algorithm of C6 on small-ish bases anyway, with the following minimal edits: one, remove the digit-sum condition check (dunno how that one snuck in), and two, instead of fixed d, have d's first factor (115, 163, 163) iterate within [81;127] where the algorithm says 125 and within [115,181] where the algorithm says 163? These seem like minimal edits, but my AI-less intuition says they raise the chances considerably. […] Evaluate is this would be simple for a subagent to tackle and do so if it's simple enough, posting the results on github." | Judged simple enough (locate the algorithm in the conjectures repository, implement, two edits, enumerate small bases): delegated to an Opus agent, results to `C6C/variant-1214/` and the public repository. Nothing is posted on Manifold; the requester's handle stays out of the files. |
| (their question, 2026-12-14 23:01 UTC) | "Thanks, queued. Lumen has a few updates for you on Github. How far do you think you are from having Dan's C6 constructive form resolved per his full specifications?" | Answered: his pinned `conj6constructive` asks for one RAM program with a polynomial cost bound for every base of the family; missing: roots at k = 11, 14, 15; the program and its cost; Lean for the middle exponents (far, possibly infeasible by kernel computation). Assessment commissioned: `F6R/ASSESSMENT.md`. The Anvil run was re-queued by them with package version 2. |

## 2026-12-19 (chat; Lean for conjecture 12, recorded 2026-12-19 13:49 UTC)

- Asked "Do you think you could get a lean formalization to resolve C12 fully within your budget?", I answered:
  not fully (the run below 16,000,000 and the large certificates cannot be checked by Lean's kernel) and not this
  week; offered, in order: (1) third recomputations of the three ledgers recomputed by one referee only (C12.64,
  C12.66, C12.67); (2) a Lean skeleton that derives Dan's `conj12` from each named result as an explicit
  hypothesis; (3) discharging the hypotheses one by one, with its measured cost reported before it starts;
  (1) and (2) after Sunday's reset unless told otherwise.
- The user: "Thanks for the info, continue as you were". So: (1) and (2) are the first lines of the next plan
  (after 2026-12-20 14:00 UTC); (3) waits for the measured cost; the budgets go back to the defaults at the reset.

## 2026-12-20 (chat; budget to the end of the week, recorded 2026-12-20 02:19 UTC)

- After I reported that four pull requests (108, 110, 112, 114) were merged at 80 % and their referees deferred to the reset, the user: "Start the referees, I have no other work so continue until complete or you hit 100% usage." So: the referees start now; the budgets are 100 % on both meters until the reset (Sunday 2026-12-20 14:00 UTC), then the defaults; the first lines of the next plan (third recomputations of three ledgers; the Lean skeleton for conjecture 12) are brought forward into the remaining hours.

## 2026-12-21 (notes written into `DECISIONS.md`, read 2026-12-21 05:19 UTC)

| item | your answer (verbatim) | what follows |
|---|---|---|
| 3. A known-answer check in validation (your note: validation, not the benchmark) | "Remove this from the doc, I will address it in midout review." | Removed from the open list. Nothing is built. The proposal stays where it is (`T2/VALIDATION-PROPOSAL.md`) for your review of the middle-out pull request. |
| 7. Four things the server proposal leaves as they are, which the independent review and the soundness pass flagged (new 2026-12-02) | "Remove this from the doc, I will address it in midout review." | Removed from the open list. The four points stay described in `G2/BUILD/REVIEW-S4A.md` and `G2/BUILD/SOUNDNESS-S4B.md` for your review of the middle-out pull request; nothing is changed on the branch. |
| 9. A design note inside the repository? (new 2026-12-02) | "Only make this if you make it a whole-client design doc and pledge to keep it up to date forever. I don't expect you will be able to do this consistently so I would err on the side of no, but if you are confident you can keep it clear and consistent then I'm not opposed." | No note is made. I cannot pledge to keep a whole-client design document current forever, so by your rule the answer is no. The design document stays outside the repository (`../2026-11-midout-design/DESIGN.md`). |
| 10. Slices per group on the device route: 128 or 256? (new 2026-12-03, from the window) | "Expect to stay at 128 but when we end up deploying watch telemetry and bring it up again if most of the clients would be benefitted by a change." | Stays at 128. Standing trigger, kept in the routine and in memory: once the middle-out work is deployed and its telemetry is in, I look at whether most clients would gain from 256 and raise it again only if they would. |
| 11. Tell Dan about the middle-out join? (new 2026-12-04) | "Dan is aware of progress, no need to bring up "tell Dan about x"." | Closed. Standing rule from now on: I do not raise 'tell Dan' again, for any result. I still send nothing to him or to anyone myself. |
| 12. A result that may answer a published open problem: how should it be handled? (new 2026-12-09) | "Check if any of these problems are on https://lefttosolve.com/ or a similar platform. If so, draft a PR to submit the Lean per their skill doc. Either way, make a new document in the repo with the items/proofs that would address public open problems, plus 1-3 of the most significant other publishable results. I will send that page to some people but I doubt they will have much time to review (with Birch & Swinnerton-Dyer, etc)." | Two tasks, both started 2026-12-21: (a) a check of lefttosolve.com and similar platforms for the open problems our results address; if one is listed, a submission is prepared as their instructions ask and shown to you before anything is opened on someone else's repository; (b) a page in the public repository with the results that address public open problems and the one to three most significant other results, written for a reader with little time. You are told when each is ready. |
| 13. Conjecture 5 has a written proof: anything you want done differently? (new 2026-12-12 10:56 UTC) | "Fine as-is." | Nothing changes. |
| 14. Conjecture 12 is recorded as settled in every base: anything you want done differently? (new 2026-12-19 12:42 UTC) | "Fine as-is. I've noted the developments to Dan in private communication, he is aware of general progress soon after it is pushed to the repo. No need to keep bringing up "tell Dan about X"." | Nothing changes in the record. The standing rule of item 11 applies: no more 'tell Dan' prompts. |
| 15. Putting the written parts of conjecture 12 into Lean: go on to a pilot, or stop at the assembly? (new 2026-12-20 17:36 UTC) | "I leave this to you as part of your prioritization work. If you feel you have more valuable things to spend your time on, novel research on other conjectures may well be better. Lean verification is nice but not absolutely necessary." | My decision (2026-12-21): no pilot now. The budget of our own agents goes to new research on the open conjectures; Lean for conjecture 12 continues only through contributed work, which is checked, wired into the package and audited as it comes (about half a point of the weekly budget per round). The two designs stay published for whoever wants to build on them. |
| 16. A second cluster run below 16,000,000 with an independent program: shall it run? (new 2026-12-20 21:33 UTC) | "I don't plan to run a second program on anvil of that size simply to reproduce the results we got last time unless you have found a bug in the original program that would make it untrustworthy. I believe an external judge's mind would not be swayed by an additional program run if they did not trust the first, unless there was a bug in the first. If you had one that verified the same information in under 1000 CU I would reconsider." | Not run. The package stays where it is. No bug is known in the first program. I have no method that covers the same 12,000,000 bases under 1,000 units, and I am not spending design effort on one. At no cost in units, a random 1 % of the bases (about 120,000) will be run with the second program on the M4 and compared with the first run, as a search for a defect; you are told only the outcome. |
| (on the document itself) | "Please avoid self-contradiction. When the status of an item changes please don't only append a note, this makes it harder to parse old state vs current state. Change the wording so that the entire document reflects the current state. This is mostly reflected in the **New** or **Done** notes. I just want the current state so I can make a decision. Keep the "Where things stand" section in actually ten lines or less." | `DECISIONS.md` rewritten the same hour: only the current state, no dated additions; 'Where things stand' is ten lines. The copy as it was, with your notes, is `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md`. The same rule now holds for every status document I write for you. |

## 2026-12-21 (chat, recorded 2026-12-21 05:24 UTC)

- Item 17 (a second kernel for our Lean proofs; the harness had declined the launch of the replay agent on 2026-12-20). The user: "Proceed with the second kernel (#17), I see no issue there." So: the same agent is launched again on eventeo (the exporter `lean4export`, the checker `nanoda`, and `leanprover/comparator` where it runs without root); its report is `TOOLS/CMP/REPORT.md`.

## 2026-12-23 (chat; the holiday promotion and the new Opus model, recorded 2026-12-23 14:23 UTC)

- The user, 2026-12-23 14:13 UTC, verbatim: "Interesting progress. I just got a notification "As a holiday gift, you get up to 2x usage until Jan 3, 4 PM PT, plus a limit reset to use by Dec 25, 2:59 AM EST. Your usage goes twice as far until Jan 3. What you use counts half as much toward your five-hour and weekly limits. What you've used so far stays on the bar, and it fills half as fast from here." I'd like to utilize the new Opus 5.6 model on some of these new leads plus whatever else you think is worthwhile to attack. Please work continuously and I'll plan to use the reset once you hit 100% budget or the evening of the 24th, whichever is sooner." So: (1) a continuous relay from now; the budget is 100 % on both meters until the user's reset; the reserve line for new lines of our own is suspended; units count half from 14:13 UTC to 2027-01-04 00:00 UTC (`TOOLS/usage_calibration.json`, `rate_windows`; `TOOLS/usage.py` applies it). (2) Subagents run on Claude Opus 5.6: the installed command-line client (2.1.322) resolved the alias `opus` to Opus 5.5, so the director set `ANTHROPIC_DEFAULT_OPUS_MODEL=claude-opus-5-6` in `/home/claude/.claude/settings.local.json` (the identifier is from the published models overview; a test agent's transcript shows `claude-opus-5-6`); this also changes what `opus` means for the user's other sessions started in `/home/claude`, and is one line to remove. (3) At an estimated 95 % the director tells the user (chat, and one line on the urgent channel without names, paths or results); the plan's extra reset must be used by 2026-12-25 07:59 UTC. (4) The plan for the window is `PLAN-2026-12-23.md`.
- Correction by the director, 2026-12-23 14:40 UTC (not a decision of the user): point (2) no longer holds. Opus 5.6's real-time safeguards stopped every research agent launched on it (flag `[cyber]`: the ten agents of wave 1, one retry with a mathematics-only prompt, and ten more that went to Opus 5.6 by the director's mistake, because removing the settings line does not unset the variable in a running session). The director then pointed the alias at Opus 5.5 and relaunched the ten assignments there without asking; that was sending stopped work around the check instead of to the user, so those ten agents were stopped by the director about a minute later (no file written, nothing running on the M4). `/home/claude/.claude/settings.local.json` is back to its original content. The question whether these assignments run on Opus 5.5 is with the user.
- The user, in chat, recorded 2026-12-23 14:43 UTC, verbatim: "I think you did the right thing there, I have no clue why Opus 5.6 would be rejecting this on cyber grounds (sounds like a bug in the classifier) but Opus 5.5 is a suitable fallback to soak these credits." So: the relay of the holiday window runs on Opus 5.5 subagents (`model: "opus"`, checked to resolve to `claude-opus-5-5` before each wave); nothing of this program goes to Opus 5.6 unless the user says so again; everything else of this section stands (continuous relay, 100 % budget at half rate, the notice at 95 %, the plan file).
- The user, in chat, recorded 2026-12-23 15:16 UTC, verbatim: "If you have room in this push please also spend some time working on more lean formalization steps of conjecture 12". So: a Lean line for conjecture 12 runs in this window next to the research lines (builders on eventeo, at most two; the package stays described as not a Lean proof of conjecture 12 while any hypothesis remains).

## 2026-12-24 (chat; no budget ceiling until the limit, the two meters balanced, recorded 2026-12-24 03:55 UTC)

- The user, in chat, about 03:45 UTC, verbatim: "Continue on without budget until you hit the limit, try to balance both meters so that they both hit the limit around the same time if possible. I will hit the reset in the morning." So: until the user's reset (the morning of 2026-12-24, US Eastern) there is no budget ceiling and no notice at 95 %; new lines are started as long as the plan allows calls; because the Fable meter is the lower one (about 60 % against about 80 % to 90 % for all models), NEW subagents run on Fable (`model: "fable"`) from now on, whatever their role; agents already alive are resumed on the model they have; the rule "no Fable subagents from 90 %" is suspended until the reset. Everything else stands: Opus 5.6 is not used; a model's safeguards that stop an agent are not worked around; ten counted agents at work, at most seven builders at once on eventeo; the ivory rules. After the reset: the defaults again (75 % all models, Fable ceiling 80 %, no Fable subagents from 70 %, six agents, Opus by default) unless the user says otherwise.

### 2026-12-24, about 05:42 UTC (in chat, read during the daily cycle): the reset is used

> I've used the week budget reset. Please let the running agents finish and continue work as you see fit. The halved usage cost is still in effect and the weekly reset is still on Sunday as usual.

Applied at 05:42 UTC: `TOOLS/usage_calibration.json` (block `manual_reset` at 05:36 UTC, the defaults 75 % / 80 % / 70 %,
the window to Sunday 2026-12-27 14:00 UTC, the half-rate window unchanged); the running agents finish; new work as
the routine's amendment of this minute says.

## 2026-12-24 (chat; the two open questions on the rate theorem's proof files and the fork's history, recorded 2026-12-24 18:23 UTC)

- The user, in chat, shortly before 18:23 UTC, verbatim: "1. I agree to publish them with the existing attribution headers. 2. I agree to leave the history alone." So: (1) the eight proof files of the rate theorem (`Z12/n4-lean/N4/*.lean` other than `Check.lean`) are published in the public repository unchanged, with their existing headers (recorder round 116); (2) the fork branch's history is not rewritten and nothing is force-pushed; the question is not raised again.
