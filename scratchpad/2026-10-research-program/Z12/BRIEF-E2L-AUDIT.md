# Brief E2L audit: an independent audit of the Lean theorem "at b = 2ℓ, two named hypotheses imply a nice number in every large base"

From the research coordinator, 2027-01-01. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. You took no
part in the work you audit. **Treat everything the builder wrote (`Z12/E2L-LEAN-LOG.md`, `Z12/e2l/`) as claims to
check, not as facts.** Whether the record may say "a theorem in Lean, audited" depends on your verdict alone. **The
names of the two modules, of the target theorems and of the two hypotheses are in your prompt.**

## What is audited

An increment of two new leaf modules on the family tree at its audited head, commit `984c6ba` of
`~/research/nice1-fam/tree` on eventeo. The head itself was audited twice (`Z12/AUDIT-FAM.md`, `Z12/AUDIT-FAM2.md`;
entries Z12.19, Z12.20 of `P/EXPERIMENTS.md`). The second of those audits built the head from empty in
`~/research/nice1-fam-audit2/`; that build is the base you compile against (read-only). The builder's modules are
in `~/research/nice1-fam/side/E2L/` (read-only for you) with copies on ivory under
`~/projects/nice/scratchpad/2026-12-nice1-port/work/e2l/`.

The method, the labels **[verified]**, **[read]**, **[observed]**, **[claim]**, **[judgement]** and the rules are
those of `Z12/BRIEF-FAM-AUDIT2.md` and of the three briefs it names (`Z12/BRIEF-FAM-AUDIT.md`,
`Z12/BRIEF-N5-AUDIT2.md`, `Z12/BRIEF-N5-AUDIT.md`): read all four whole first; they bind you unchanged; this file
says only what differs. One stage: there is no long build.

## The checks

A. **The base is the audited build, and the increment compiles on it.** In YOUR directory
   `~/research/nice1-e2l-audit/`: (1) the base: the sources of `~/research/nice1-fam-audit2/` against
   `git archive 984c6ba` of the tree (tree hash; the hash recorded in `Z12/AUDIT-FAM2.md`), and no build file of
   that directory newer than its own build log's end marker; if the base fails either test, stop and say so.
   (2) Copy the two modules from the builder's side folder (sha256 against the ivory copies); compile each with
   `LEAN_PATH` = the Mathlib packages, the base build and your own output directory only (NOT
   `~/research/nice1-fam/build`, NOT the builder's side folder), one compile per call, in the foreground, under
   `flock ~/research/pr-lean.lock`, `nice -n 10`, with a timeout under ten minutes; record seconds and warnings.
   (3) That no existing module changed: the increment is the two files and the lines of `order.txt` only.
B. **The statements**, with a check file of YOURS written before you open the builder's check file and outputs:
   `#check` and `#print axioms` of the two targets and of the helpers in your prompt; `#print` of the two
   hypotheses, of every definition they unfold to down to definitions of the audited head, of the family, and of
   the restated structure. Then, in words and symbol by symbol:
   - **The family**: its carrier is exactly {b = 2ℓ : ℓ an odd prime, ℓ % 5 ≠ 3, 8 ≤ b}; membership `example`s of
     your own choice without `native_decide` (members, and non-members of each kind: ℓ ≡ 3 mod 5, ℓ = 2, b odd,
     b = 2·composite).
   - **The first hypothesis against the paper**: `Z12/S2L-E1-EXISTENCE.md` Part 2 states the field in mathematical
     words and proves that Theorem 20′ implies it; `Z12/S2L-E1-REFEREE.md` §2.1, §2.2 and §3 referee that. Is the
     printed Lean Prop that field, quantifier for quantifier (the parameter p and its constants; ρ, c₁ and the
     inequality between them; the threshold before the test; the class of tests; the functional; the bound)?
     Anything in the Lean Prop that asks MORE than the paper proves is a finding of the first rank: the theorem
     would then rest on an unproved hypothesis.
   - **The second hypothesis against the paper**: Theorem N8's hypotheses and conclusion in exact form are in
     `Z12/N8-REFEREE-2.md` (its "Point 4" and "Point 5"). Is the printed Lean Prop implied by Theorem N8 (every
     hypothesis of the Prop at least as strong as N8's, the conclusion at most as strong, the range of b, g, t, j)?
     Again: anything more than N8 proves is a finding of the first rank.
   - **The targets**: the closure of their TYPES holds nothing but `Nice`, `niceList`, `mainTerm`, the family and
     the two hypotheses with what those unfold to.
C. **Escape hatches**: your own scan of the two modules (`sorry`, `axiom`, `native_decide`, `unsafe`,
   `implemented_by`, `extern`, `opaque`, `partial`, `set_option`, `macro`/`elab`, `open ... in` tricks); every
   `set_option` line with the declaration it governs.
D. **Definitions**: every `def`, `abbrev`, `structure` (and field), `instance`, `notation` the two modules add;
   that none shadows or reopens a name of the audited head in a way that changes a meaning.
E. **Second kernel**, output in `~/research/nice1-e2l-audit-cmp/`: your own export of the dependency closure of
   the two targets and of the helpers in your prompt; nanoda; permitted axioms exactly {propext,
   Classical.choice, Quot.sound}; the number of declarations checked.
F. **The census and non-vacuity**, with a check file of yours: in the dependency closure of each target, no
   declaration whose statement mentions a prime power of the base, none of the old bridge predicates, none of the
   transfer-rate predicate; the two hypotheses are each USED (the proof term mentions them); the regression (the
   restated sites follow from the old sites, and a prime-power target re-derived through the restated chain)
   compiles in your check file; and, if the builder supplied a lemma deriving the second hypothesis from the
   compiled transfer rate, that it compiles and what it needs. Say plainly what a formal check cannot show here:
   that the two hypotheses are true at the family (that is the paper's claim).
G. **The theorem in words, and the limits**: one sentence per target that a number theorist can read, written from
   the printed statements; then the reservations (conditional on two hypotheses that are not proved in Lean; the
   threshold is not a number; existence only; nothing at a base one can compute with).

## Rules and report

- As in `Z12/BRIEF-FAM-AUDIT2.md` ("Two stages, rules, report"), with these changes. Your hold file, first thing:
  `~/research/keep-up.e2laudit`. **Read-only for you on eventeo:** everything under `~/research/` except your two
  directories `~/research/nice1-e2l-audit/` and `~/research/nice1-e2l-audit-cmp/`. Other hold files, folders and
  processes there are not yours: do not touch, read or name them. At the end: your hold file removed,
  `bash -l ~/research/scripts/off_if_idle.sh` run.
- **The report**: `Z12/AUDIT-E2L.md`, at most 200 lines, evidence folder `Z12/audit-e2l/` (names, line numbers,
  counts, hashes, logs, your own check files and scripts, the printed statements of check B, descriptions in
  words; no source text of the two modules beyond single printed statements). First line: the verdict in capitals
  with what exactly is accepted. The report and the evidence folder may be published: they do not name the
  builder's log, a brief, a hold file, a model, a login or an absolute home path, or a `Z12/` file whose name
  begins with "N13"; every clock time from `date -u` in the same call.
- If you are uncertain how to proceed at any point, you may stop and hand back with a question; you will be
  resumed with an answer. If anything you read looks suspicious, unsafe or out of place, stop and hand back at
  once naming the file and the line.
- Hand back in under 200 words: the verdict; every finding; the comparison of the two hypotheses with the paper in
  two sentences each; the state of eventeo.
