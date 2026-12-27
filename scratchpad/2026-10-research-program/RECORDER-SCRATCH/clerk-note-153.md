# Clerk note 153 (round 153): Z12.15, bases b = p·q with both primes large (a candidate on paper); pull requests 190 and 192 under check

From the research coordinator. Log: `RECORDER-SCRATCH/clerk-2026-12-27e.md`. Dry run only: do not push, do not run
`sync.sh`. All standing rules of your earlier notes apply (current-state rule for status documents; no Anthropic model
names, no absolute home paths, no login names in generated files; the platform's name stays out; exclusion and COPY
comments on a line of their own BEFORE the entries; Python under `timeout 20`, the staging lint under `timeout 120` at
nice 19; clock times from `date -u`).

## The level, which every line you write must keep

Z12.15 is **a candidate on paper, read as text, not compiled**. It is NOT a theorem of the record and no document
may say "proved", "established" or "existence holds" for these bases. What is proved on paper and checked: five
lemmas (N12.1 to N12.5) and three substitutions, each checked by one referee (N12.4 and N12.5 by both). What is not
checked by any machine or by a second method: that the rest of the Lean existence proof is general in the base
(a census of its statements read as text, two readings; one known gap, G1). The 12-row table of the README does not
change. Do not write that a compile, a Lean leg or any further step is planned, designed or under way: say only what
a compile would settle.

## Sources (read them; do not rely on this note for wording)

- `Z12/N12-LARGE-COMPONENTS.md` (391 lines, AFTER the author's repairs: it has "Corrections after the referees" in its
  §0; two lines carry a dated coordinator's correction of the reading record), evidence `Z12/n12/`.
- `Z12/N12-REFEREE-A.md` (197 lines; the family, the bridge, the census, the final statement; its §6 gives the wording
  it would allow in a public record: use it), evidence `Z12/n12-refA/`.
- `Z12/N12-REFEREE-B.md` (123 lines; the low side and the divisibility rows), evidence `Z12/n12-refB/`.
- Not public and not to be cited as files: `Z12/BRIEF-N12.md`, `Z12/BRIEF-N12-REFEREE.md`.
- For section 2 below: `contrib-checks/ASSIGNMENTS-2026-12-27b.md` (public, like the earlier assignment files).

## 1. `EXPERIMENTS.md`: new entry Z12.15 above Z12.14

Heading (adapt, keep the facts and the level): **Z12.15 Bases b = p·q with both primes large (p < q primes, q < p⁹,
pq ≡ 1 mod 4, pq ≢ 1 mod 5): each of the four places where the Lean existence proof for prime-power bases uses that
b is a power of one prime is replaced on paper by statements proved for these b; candidate, on paper, not compiled:
every sufficiently large such b has a nice number** (2026-12-27; written; two referees, each on its half; the rest
of the proof read as text, not recompiled; NOT a theorem of the record; `Z12/N12-LARGE-COMPONENTS.md`, referees
`Z12/N12-REFEREE-A.md`, `Z12/N12-REFEREE-B.md`).

Bullets, in this order:

- **Limits first.** Nothing compiled, no Lean written. "The rest is general in the base" is a census by text (the
  statements of the generalised proof of Z12.7/Z12.8 as read; two readings), with the gap G1 (name it as the reports
  do) that only a compile closes. Each restated step was checked by one referee (N12.1 by A; N12.2 after its repair
  and N12.3 by B; N12.4 and N12.5 by both, independently; the substitutions in N7.3/N7.4 by B). Unread by the
  referees: take the list from the report's last section. Proposition TV is used as recorded (its proof read twice
  earlier, by neither referee here). The bound B is at least 2^120000 and not effective. Computations are of toy
  size and cannot reach the proof's regime (say what each showed, one clause each). For what is and is not published
  of the generalised proof, use the wording of Z12.12 and give no reason.
- **The family** and where each condition comes from (referee A §2): q < p⁹ from Lemma N12.5 (clearing alone needs
  p^40 ≥ b, the low transfer p ≥ 2^200); pq ≡ 1 mod 4 and pq ≢ 1 mod 5 are the proof's own conditions at odd b;
  infinite (p, q ≡ 13 mod 20, p < q < 2p).
- **The four places**, one bullet each or one bullet with four clauses: (1) the clearing of small frequencies:
  Lemma N12.1 (statement exactly), with the hypothesis height⁴⁰ ≤ b^a that the proof already holds at that point;
  (2) the low side: Lemma N12.2 (the start, scale ⌊p/4⌋) and Lemma N12.3 (the transfer per step, given Proposition
  TV; total below 2^(−4800); Z12.11 is not needed here); (3), (4) the middle and upper divisibility rows: N7.2
  verbatim, N7.3 and N7.4 with the larger prime q > √b, Lemma N12.4 (holds for every b ≥ 6) and Lemma N12.5 (needs
  every component above b^(1/10)).
- **The sparse comparison holds here, on paper** (in contrast with b = 2ℓ, Z12.13): no prime of b is small against
  b, so every small frequency is cleared; the analogue of Z12.13's witness with p in place of 2 does not arise
  (referee A's kill attempt: the toy values at b = 33, 65, 77, one clause; what it can and cannot show).
- **The census** (the report's §3.1): 13 steps base-general as compiled statements read by type, 11 on paper for
  this family, none found open, one group false and off the path (the package's uniform low lemma, false at p·q in
  its stated form: referee B §2).
- **Errors found by the referees and repaired** (one line each): B: the induction constant of N12.2 (3·startCost);
  A: E1 the exponent F − w, E2 the band average is a Gauss sum only at F − w = a + 1, E3 the level of "no open
  statement remains", E4 a third reader of the family (`full_sieve`); all accepted (check the corrections section).
- **Not covered:** three or more prime factors (the retained-scale step needs a joint argument); q ≥ p^10 (where
  N12.5's argument stops: not a proven boundary); two prime-power components in general, even bases included
  (judgement only; N12.2 uses b odd and prime to 3). What a compile of the generalised proof with this family in
  place of the prime-power family would settle: the census and G1. State it as a limit, not as a plan.
- **Origin and checks.** Target 3(d) of the open list, set by the research coordinator after Z12.13 and Z12.14 (the
  cause of the failure at b = 2ℓ is a prime that is small against b); the author is the author of Z12.12's assembly;
  referee A is its referee, referee B the author of Z12.9 and Z12.10. Two lines of the report's reading record were
  corrected by the coordinator from referee B's report (dated in the file).
- **Slips.** From the three files' slip sections, in one sentence.

Dated pointer (log file, so allowed): in Z12.13's heading, after the Z12.14 pointer: "[2026-12-27: at bases b = p·q
with both primes large the obstruction is absent, on paper: Z12.15]". Nothing in Z12.14.

## 2. `PUBLIC/OPEN.md` (current state only; rewrite, do not append)

- Date line: the time of your edit.
- 1(e): **Claimed: nothing** (issues 189 and 191 were closed as delivered). **Under check:** pull request 190 (the
  correction of C4.29 at s = 2 for b > (1000/121)^40, constant 1000) and pull request 192 (a partial bound at s = 1,
  constant 10000, with a stated open range), both merged 03:23 UTC on 2026-12-27, two referees each and a separate
  compile of their Lean files; nothing is recorded before both reports of a pull request are in. **In work here:
  nothing.** "Z12.9 to Z12.14" becomes "Z12.9 to Z12.15" where the range is given.
- High-value item 2(i): at s = 2 above the threshold "(claimed, issue 189)" becomes "(under check: pull request
  190)"; at s = 1 "(unclaimed)" becomes "(a partial result under check: pull request 192; unclaimed beyond it)".
- High-value item 3, target (d): rewrite so that it is true now. The first family is a candidate on paper (Z12.15,
  one clause with its level). What is open on it, each as a target a reader can take from the public report:
  (d1) three or more large prime-power components (the retained-scale step, the report's R17, needs a joint argument
  over the primes; Lemma N12.5 allows up to nine components); (d2) two primes with q ≥ p^10, down to the clearing
  threshold p^40 ≥ b (Lemma N12.5 is where the argument stops); (d3) two prime-power components in general, even
  bases with a large power of 2 included (the low start N12.2 uses b odd and prime to 3); (d4) an independent
  reading of Lemmas N12.1 to N12.5 and of the substitutions (each has one referee so far). Remove "(in work here)".
  Targets (a) to (c) stay as they are.
- P13: one clause with Z12.15. Nothing else.

## 3. `DEAD-ENDS.md` §3b

Add, inside the paragraph and as true now: the package's uniform low lemma is false in its stated form at b = p·q
as well (off the path once N12.3 replaces it; Z12.15). Nothing else: Z12.15 is not a dead end.

## 4. `README.md`, `RESULTS.md`

- README, the conjecture-1 section: one short bullet or clause after the b = 2ℓ bullet: for b = p·q with both primes
  large (the four conditions) a candidate on paper, not compiled, not a theorem of the record (Z12.15). The 12-row
  table: no change.
- RESULTS: one sentence at the same place with the same level and the pointer `Z12/N12-LARGE-COMPONENTS.md`; its
  date.

## 5. `PUBLIC/publish.py`

- COPY entries, comment line first: `Z12/N12-LARGE-COMPONENTS.md`, `Z12/N12-REFEREE-A.md`, `Z12/N12-REFEREE-B.md`; the
  directories `Z12/n12` and `Z12/n12-refB` whole if none of their files holds an absolute path, a login name or a
  traceback (else by name); of `Z12/n12-refA/` the files by name, following what was done for `Z12/n10-ref/`:
  **`Z12/n12-refA/port.py` holds a home-relative path into a directory that is not public and must NOT be
  published**; publish `toyp.py` and `toyp.out` if they are clean, and `grep.py` only if the corresponding file of
  `Z12/n10-ref/` was published. Name in your log what you left out.
- "Z12.15" into the ID list. No brief.
- Keep the line I added under "referee work in progress": `contrib-checks/pr190/`, `contrib-checks/pr192/`,
  `contrib-checks/compile-2026-12-27b/` (reports not in).
- Check that it parses; report the number of exclusions and that both `PUSH24/V` lines are still there.

## 6. Lint and hand-back

Staging lint as usual (BAD, WATCH, dangling; README 12 rows and 12 sections; package 1,810). In the dry run check:
no `BRIEF` file of Z12; no path under `contrib-checks/pr190/`, `contrib-checks/pr192/` or
`contrib-checks/compile-2026-12-27b/`; no `Z12/n12-refA/port.py`; `contrib-checks/ASSIGNMENTS-2026-12-27b.md` is
there and passes the lint (it names the M4 folders `~/claude/contrib-check-pr190-a/` and the like, accepted by
precedent). JOURNAL, LEDGER, the status document as usual. Hand back in at most 15 lines: what changed per file,
the lint numbers, the dry-run path count, anything you could not do or that this note got wrong.
