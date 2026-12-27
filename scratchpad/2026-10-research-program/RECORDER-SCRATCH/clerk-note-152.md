# Clerk note 152 (round 152): Z12.14, the 2-adic frequencies at b = 2ℓ; claim 189

From the research coordinator. Log: `RECORDER-SCRATCH/clerk-2026-12-27d.md`. Dry run only: do not push, do not run
`sync.sh`. All standing rules of your earlier notes apply (current-state rule for status documents; no Anthropic model
names, no absolute home paths, no login names in generated files; the platform's name stays out; exclusion and COPY
comments on a line of their own BEFORE the entries; Python under `timeout 20`, the staging lint under `timeout 120` at
nice 19; clock times from `date -u`).

## Sources (read them; do not rely on this note for wording)

- `Z12/N11-ODD-FAMILY.md` (the report, AFTER the author's repairs: it has a section "Corrections after the referee";
  if that section is missing, stop and say so), evidence `Z12/n11/`.
- `Z12/N11-REFEREE.md` (179 lines), evidence `Z12/n11-ref/`.
- `Z12/N9-SPARSE-COMPARISON.md` (edited by its author today: two sentences marked withdrawn, three further small edits).
- Not public and not to be cited as files: `Z12/BRIEF-N11.md`, `Z12/BRIEF-N11-REFEREE.md`, `Z12/BRIEF-N12.md`; and
  everything of N12 (`Z12/N12-LARGE-COMPONENTS.md`, `Z12/n12/`, in work, unrefereed: must not be published).

## 1. `EXPERIMENTS.md`: new entry Z12.14 above Z12.13

Heading (adapt, keep the facts): **Z12.14 The 2-adic frequencies at b = 2ℓ: the open lemma of Z12.13 is a worst-case
statement about the base-2ℓ digits of c·ℓ^f (no averaged form is weaker), the best bounds read are logarithmic against
a need of order b/ln b, so the route through the package's rows is blocked, not refuted; restricting the count to odd
n leaves exactly a mixed diagonal (Lemma N11.1) and the same kind of statement there** (2026-12-27; written; refereed
once; nothing about existence; `Z12/N11-ODD-FAMILY.md`, referee `Z12/N11-REFEREE.md`).

Bullets, in this order:

- **Limits first.** Nothing about existence is proved or refuted. "Blocked" is a judgement (author and referee): no
  proof that the digit statement is false or unprovable. No Lean. Computations: complete sums at levels K ≤ 8
  exhaustively, K = 10 and 12 by samples; the conditional law at w = 3, 4, f ≤ 8; witnesses F ≤ 20. Literature: two
  preprints read by the referee (arXiv 1704.00432; arXiv 2511.15850 v2); Stewart's and Senge and Straus's papers
  themselves not read. The boundary errors of the pairing are proved in outline only (constants not written). The main
  term, the local factor at 2 and N10's four sites under the restriction to odd n are judgement only. CommonSparse
  itself (Z12.13) is neither proved nor shown false.
- **The lemma is a worst-case statement** (the report's §1.1; referee §1): the sum in the open lemma has at most b⁶H³
  non-negative terms against a bound H^(−25), so it is equivalent, up to that factor, to a pointwise bound at every
  2-adic small frequency; an L² bound over c is equivalent to the worst c up to 2^f ≤ H. The sentence of Z12.13's
  report that the averaged form should go by an L² bound is withdrawn there (dated).
- **The digit statement and what is known** (§1.2, §1.3; referee §2, §3, E1): in digit form, for every odd c < 2^f the
  number c·ℓ^f must have of order b/ln b base-2ℓ digits away from any common value; with a direct pairing in place of
  the rows the need is an L¹ bound of about e^(−508b)·b^(−8) (read in the Lean text by the referee), the same kind of
  statement. A run argument (Liouville) gives only b^(−O(log f)). The best results read give order log f (take the
  exact attributions from the referee's E1 and from the repaired §1.3; cite the preprints by arXiv number).
- **Odd n** (§3.1; referee §4): Lemma N11.1, with its statement exactly as in the report (K ≥ 4, u and v not both
  even, the sum over odd n mod 2^K of e((u n² + v n³)/2^K) vanishes unless u is odd and v₂(v) = 1), proved, re-derived
  by the referee, computed for every primitive pair at K ≤ 8; on the diagonal the modulus is 2^(−(K−3)/2)·2^(K−1).
- **Witnesses** (referee §5, E2): the witness of Z12.13 averages to 0 over odd n; the mixed witness e(−(n² + 2n³)/2^F)
  has average of modulus exactly 2^(−(F−3)/2) over odd n; so `BridgeInput` is false on the odd family too, and
  `SparseEstimate` with one exceptional mask (the referee's repair).
- **What the pairing needs** (§3.2; referee §6, §7): given the outer digits, pure 2-adic pairs and off-diagonal mixed
  pairs sum to 0 over a period (proved by the referee; boundary errors in outline); only pairs with the square's level
  equal to the cube's level plus 1 survive; there the response is a full class fraction for f ≤ w + 1 and has size
  2^(−(f−w−1)/2) for f ≥ w + 1, so the need is confined to levels a < f ≤ f* ≈ w + 2620b. No restriction of n to a
  class mod 2^j, or to n coprime to b, removes the diagonal. Open: Statement D, with its exact form from the repaired
  report.
- **Origin and checks.** The three leads (the lemma is pointwise; the run bound; odd n) came from the research
  coordinator's brief; the author confirmed two and refuted the third at one exact place; the referee re-derived every
  item with its own programs and found four errors (list them in one line each from the referee's report: the
  literature paragraph, the two-band repair, the garbled right-hand side of D, the value of f*), all repaired (check
  the corrections section; say "all accepted" only if it says so).
- **Slips.** From both reports' slip sections, in one sentence.

Dated pointers (log file, so allowed): in Z12.13, at its open-lemma sentence and in its heading, "[2026-12-27: the
open lemma is a worst-case digit statement; the route is blocked, not refuted: Z12.14]"; in Z12.12 nothing.

## 2. `PUBLIC/OPEN.md` (current state only; rewrite, do not append)

- Date line: the time of your edit.
- 1(e): keep the claims sentence as it now stands in P (Claimed: issue 189 …). Change "In work here: nothing." to
  "In work here: item 3(d) of the high-value list in section 2 (bases whose prime-power components are all large): a
  census, no result." Change "Z12.9 to Z12.13" to "Z12.9 to Z12.14" where the range is given.
- High-value item 3: rewrite targets (a) to (d) so that they are true now. (a) the common-character sparse comparison
  at b = 2ℓ: directly at the consumer's budget, open and not shown false; the route through the package's rows needs
  the open lemma of Z12.13, which is a worst-case digit statement (use the referee's suggested wording, its §9, without
  a year for the preprint: cite arXiv 2511.15850, Theorem 3, and Stewart "for pure powers" only as the referee states
  it), blocked, not refuted; restricting to odd n leaves the same kind of statement on the mixed diagonal (Z12.14).
  State the digit statement itself as a target of its own in one clause (for every odd c < 2^f, a < f ≤ f* = O(b),
  c·ℓ^f has of order b/ln b base-2ℓ digits away from any common value), since a proof of it would reopen the route.
  (b), (c) as they are. (d) add "(in work here)".
- P13: one clause with Z12.14. Nothing else.

## 3. `DEAD-ENDS.md` §3b

Rewrite the paragraph so that it lists, as now true: the sparse comparison as stated is false at b = 2ℓ (Z12.13), also
on the odd family (Z12.14); the middle-word decay route is false (Z12.13); the averaged form of the open lemma is no
weaker than the worst case (Z12.14); restricting the count to odd n, to a class mod 2^j, or to n coprime to b does
not remove the 2-adic estimate (the mixed diagonal, Z12.14); the route through the package's rows is blocked by a
worst-case digit statement where only logarithmic bounds were found (Z12.14; blocked, not refuted).

## 4. `README.md`, `RESULTS.md`

- README, the conjecture-1 section's bullet on b = 2ℓ: add one clause "the one route found to that statement is
  blocked by a worst-case digit statement (Z12.14)"; keep the bullet short. The 12-row table: no change.
- RESULTS: its pointer for this line gains Z12.14; its date.

## 5. `PUBLIC/publish.py`

- COPY entries, comment line first: `Z12/N11-ODD-FAMILY.md`, `Z12/N11-REFEREE.md`, the directory `Z12/n11` if none of
  its files holds an absolute path, a login name or a traceback (else its files by name), and the files of
  `Z12/n11-ref/` by name, leaving out any with an absolute path or a traceback (name what you left out in your log).
- "Z12.14" into the ID list. Nothing of N12, no brief.
- Check that it parses; report the number of exclusions and that both `PUSH24/V` lines are still there.

## 6. Lint and hand-back

Staging lint as usual (BAD, WATCH, dangling; README 12 rows and 12 sections; package 1,810). In the dry run check
that no path of N12 and no `BRIEF` file of Z12 appears. JOURNAL, LEDGER, the status document as usual. Hand back in at
most 15 lines: what changed per file, the lint numbers, the dry-run path count, anything you could not do.
