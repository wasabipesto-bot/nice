# Open decisions for the maintainer (kept current; last updated 2026-12-09 14:28 UTC)

Only what is still open is here. What you have already decided, with your words and what I did about each, is
in `DECIDED.md` beside this file. To answer, write a note under an entry (a line starting with `%%`), or reply in
the chat.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/`.

The section numbers are kept as they were (other documents cite them). Number 1, the server proposal, was
answered on 2026-12-02 ("Assume the proposal is OK as is and build it") and number 2, on Lean, on 2026-11-30;
both are in `DECIDED.md`. Number 4 (time on the RX 9070 XT) and number 6 (a Lean proof of Dan's
`conj7`) were answered on 2026-12-02 as well: the Lean proof is under way, and you will grant the card at the end.

## 0. Where things stand, in ten lines

- **The server side of `midout` is built, verified and ready for your review** (readiness report: the addendum of
  `REPORTS/2026-12-03.md`; log and definition of done: `G2/BUILD-B.md`). Code: fork branch `dev/mo-server` at
  `dd8d9188`. For review: twenty stacked branches `prs3/midout-01…20` on the fork, unopened, each with a drafted
  description (`G2/PRS/bodies2/`, start with `00-series-overview.md`); the design document and its map
  (`../2026-11-midout-design/`). **The 64-lane run on the RX 9070 XT is done** (2026-12-03, in the window you
  granted; every step passed; `G2/BUILD/NOTES-W4.md`). **One thing waits for you: your word to open the pull
  requests** when you want them (§5). Nothing is deployed and no production system is touched.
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
- **If you do not answer:** nothing is built.

## 5. The pull requests of the middle-out work: cut, not opened (updated 2026-12-03)

- **What exists:** twenty stacked branches on the fork, `prs3/midout-01…20`, one commit each on `main` `4c4432fa`,
  the last one's tree equal to the dev branch. Both questions of the earlier version of this item were taken at
  their defaults: the base-64 device code is in four reviewable pieces (branches 03–06), and base 65 comes after
  everything base 64 needs (branches 16–19). Two independent reviews shaped the cut. Each branch has a description
  ready to paste (`G2/PRS/bodies2/`); `00-series-overview.md` is the reading guide. The largest is branch 16
  (4,300 lines, the wide device path), with a reading map in its description.
- **What you decide:** when to lift the hold. On your word I open them in order, each based on the one before (or
  only the first few, or as drafts: say which). Until then nothing is opened.
- **The timeline** [judged, unchanged]: base 62 ends in late December; for base 64 to start on the new join and
  not on the old one, the review would have to begin by about mid-December.
- **If you say nothing:** nothing is opened.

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

## 11. Tell Dan about the middle-out join? (new 2026-12-04)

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

**If you say nothing:** (a).

## 12. A result that may answer a published open problem: how should it be handled? (new 2026-12-09)

**Context.** The program now has written proofs of a local limit theorem for the sum of digits of n³ in every
fixed prime-power base q ≥ e^10812 (about 10^4696), counting all n ≤ m, with explicit errors
(`DAN12/C10S3/PROOF.md`, `PROOF-PRIMES.md`, `PROOF-NX.md`, resting on `DAN12/C10/PROOF.md`). Drmota, Mauduit and
Rivat (J. London Math. Soc. 84 (2011)) state exactly this count as their Problem 2 and say it "remains open for
d ≥ 3"; a literature search found nothing later (`L7/2026-12-09-dmr-problem2.md`). It is for cubes only and for
astronomically large bases. The summary for a reader outside the project is the section "The digit sum of cubes
in a fixed base" of `DAN12/FOR-DAN.md` (and the Claude doc).

**Why it is a decision.** Every reader so far was an AI system: my own line-by-line readings (which passed
several rounding and wording slips that the outside referee then caught), an outside model as referee, and
independent checker agents. No error of substance was found in any link, but a chain of four proofs of about
17,000 words with no human reader is not something to announce. Nothing is sent to anyone from the program.

- **(a) Nothing (the default).** It stays in the scratchpad and in the document for Dan.
- **(b) A human expert reads it.** You pass the section and the four files to Dan, or to someone who works on
  digits of polynomial values; I recommend this as the first step whatever comes after.
- **(c) A formal proof of the chain** (Lean, against a short statement of the theorem). It would be several times
  the conjecture-7 formalisation (the inverse theorem for cubic Weyl sums with explicit constants is the bulk);
  a relay of formalisers on the owned machines for some weeks, no money beyond the subscription. This is also
  item 8's question, with a better reason than before.
- **(d) A write-up for the arXiv** by another agent or by you, after (b) or (c).

**If you say nothing:** (a). I keep extending and checking the mathematics (other cubic polynomials and
non-prime-power bases are the natural next statements) and do not contact anyone.

## 13. A pilot of Anneal on two leaf functions? (new 2026-12-09, from your question)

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

**If you say nothing:** (a).

## What happens next if you say nothing

1. The build is finished and tested at 64 lanes; it waits for your review. I do not write about it again until
   you write.
2. Nothing is opened from the middle-out work; nothing is deployed.
3. No validation change (item 3) without your word; demoux is not used again without a new grant.
