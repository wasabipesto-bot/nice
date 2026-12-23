# Clerk note for recorder round 91 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first: it has one paragraph per hand-back of today, newest first. Source reports are
the authority for every number; this note only says what to record and where. Nothing below is in Lean.

## Entries for `EXPERIMENTS.md` (newest first, above EX.3), with suggested labels

1. **EX.4 The outside paper's Sections 8 and 10 read line by line (hypothesis H3 of the conditional theorem).**
   Sources: `EX/H3-SECTION8.md` (files `EX/h8/`), `EX/H3-SECTION10.md` (files `EX/h10/`, 37 checks pass). One reader
   each, by reading and re-derivation; exact identities checked by computation; small-base counts are sanity only.
   Result: our quotations of §8 (1), §8 (3a), §10 (2e), §10 (3e) in `EX/CONDITIONAL.md` match the paper, hypotheses
   and uniformities included; every numbered step of §8 correct as written (two points of §8.4 (2a) written out by
   the reader); every numbered step of §10 correct, with repair R1 (the smoothing's boundary sums: "exp(−ω(b))" is not
   enough when E is as large as N^(10⁻⁹); the explicit Weyl bounds give the needed ≪ E⁻²) and the cosmetic R2. Limits,
   to be stated: one reader per section; in §10 the details the reader supplied for §§4–5 have no second reader; READ
   BUT NOT RE-DERIVED: §2's real mixing estimate, §3's offset energy bound, §7's smoothing cost, §4.2's use of §2
   beyond its stated range, §6's equidistribution step (order of magnitude only); unread: §§9, 11–16 and §17's own
   proofs beyond what the earlier readers did. So H3's standing changes from "read once, not line by line" to "§§8
   and 10 read line by line by one reader each; five called estimates of §§2, 3, 6, 7 read but not re-derived".
2. **EX.5 The literature on digit functions along squares and cubes, read against H1 (a survey with four proved
   facts; no result on H1).** Source: `EX/Q-LITERATURE.md` (its §1 says what was read at which depth: keep that
   honesty in the entry; several papers known only through quotation; the 2018 squares paper not obtained). Result:
   no published method gives H1 or Lemma Q for cubes, and none gives Lemma Q for squares with the base growing; the
   ℓ¹ family is dead (proved there: a single-digit function of flatness F has Fourier ℓ¹ mass ≥ 1/F; quadratic phases
   have exactly √b); the sup-norm method along squares is the one method of the right kind (proved there: the carry
   condition holds with constant 1 uniformly in the base for products of single-digit functions; its Fourier condition
   on a window is the product of H1's F over the flat positions) and breaks for cubes at a named step (window longer
   than n; the alternating sum over the four shifted cubes is 6rs′n + const). Four ranked routes; route 1 is the
   squares assignment running now, route 3 was launched as its own assignment (not a result yet: do not record
   outcomes for them). The facts "proved there" have had no referee: say "proved in the report, not refereed".
3. **C1.3 Conjecture 1 against the conditional existence theorem (ours; written, refereed once with six repairs
   applied; not in Lean).** Sources: `EX/C1-CONDITIONAL.md` (repairs R1–R6 applied 15:11 UTC, noted at its top),
   `EX/REFEREE-C1H.md`, files `EX/c1h/`, `EX/c1h-ref/`. Result, in the referee's corrected wording: (a) the pinned
   statement and definitions; conjecture 1 says Q₁/Q₀ ≤ 4·M₁/M₀, at most a fourfold penalty against the model; (b)
   H1, H2, H3 give the lower bound for Q₀ but not the upper bound for Q₁: about 87 % of level-one roots have one or
   two repeated labels in the exterior (model shares 0.4608 and 0.4096), and the outside paper counts only distinct
   exteriors; (c) Lemma M (H2 for multisets with at most two doubled labels), Theorem B (under H1–H3 and a new
   hypothesis H4: Q₀ ~ M₀ two-sided and the distinct-exterior level-one roots number at most (4/25 + o(1))·M₁),
   Theorem C (under H1–H4 and a new exterior count EXT with constant C_X < 25/6: conjecture 1), all proved as
   conditional statements; (d) Proposition R, without H1, to the standard of the paper's Theorem 1; (e) exact counts
   by two independent programs: b = 8: |A_b| = 2, Q₀ = 0, Q₁ = 1 (so "sufficiently large" is needed); b = 10: Q₀ = 1
   (n = 69), Q₁ = 1 (n = 63); b = 12: 0, 0; b = 32: |A_b| = 150,656,514, Q₀ = Q₁ = 0 (agrees with C1.1); (f) what is
   proved about existence is only this: conjecture 1 says nothing at a base where Q₁ = 0; deriving existence from it
   also needs Q₁(b) > 0 for all large b in the family, which is open. Do NOT write "conjecture 1 does not imply
   existence" or "logically independent".
4. **S23.1 New ideas for the search itself: none above an order of magnitude (one agent; arithmetic on the record's
   measured costs; no experiment run).** Source: `S23/DESIGN.md`, `S23/s1/`. Thirteen directions dropped with the
   nearest earlier item each; the worth of a factor ten (about one more base); one sketch (conditions on n mod b − 1,
   on n mod b^k and on the leading digits are independent, so a new empty base must come from the middle digits):
   record it as "a sketch, unchecked", not as a result. Side item for `LEDGER.md` only (open, not this week): the
   public cost curve still prices bases past 64 with the old stride model.

## Other files

- `PUBLIC/README.md` (source of the public page; keep the table at 12 lines and one section per conjecture; current
  state only, no New/Done notes): conjecture 1's section gets the result of C1.3 in two or three sentences (what H1
  gives and does not give; the two further statements needed; the small-base counts in one clause); the existence
  line (wherever the conditional theorem EX.3 is described) gets H3's new standing from EX.4. No status changes: 1, 2,
  4 stay open.
- `PUBLIC/OPEN.md`: P13 (H1): update H3's standing as above and add one sentence from EX.5 (which methods are dead,
  which one is of the right kind and where it breaks for cubes). New item P15, from C1.3: "The exterior with repeated
  labels": state H4 and EXT exactly as `EX/C1-CONDITIONAL.md` and the referee's R4 word them, with the remark that
  together with H1–H3 they give conjecture 1 for C_X < 25/6, and the kill criterion the report's dead-end paragraph
  gives. Keep the head sentence that lists where the problems came from true (P15 on 2026-12-23 from `EX/`).
- `PUBLIC/DEAD-ENDS.md`: the two paragraphs of `EX/Q-LITERATURE.md` §7; the paragraph of `EX/C1-CONDITIONAL.md` §5
  (after the repair); one paragraph for S23.1 (the list of dropped directions, compressed).
- `PUBLIC/publish.py` COPY list: add `EX/H3-SECTION8.md`, `EX/H3-SECTION10.md`, `EX/h8`, `EX/h10`,
  `EX/Q-LITERATURE.md`, `EX/C1-CONDITIONAL.md`, `EX/REFEREE-C1H.md`, `EX/c1h`, `EX/c1h-ref`, `S23/DESIGN.md`,
  `S23/s1`. NEVER `EX/q1/` (downloaded papers and their text: other people's work), no BRIEF file, no binary
  (`EX/c1h/qcount` and any compiled program in `EX/c1h-ref/`, `EX/h8/`: exclude or let the binary filter skip them;
  check). Do not add anything of assignments still running (`EX/q2` … `EX/q6`, `TL/`, `W2/`).
- `JOURNAL.md`, `LEDGER.md`: as usual. For the journal, today's events outside the results: the user's message of
  14:13 UTC (holiday window, half rate, the wish for the new Opus model); that model's safeguards stopped every agent
  launched on it (21 in three attempts; details in `DECIDED.md` and the plan's log), the director's own mistake in
  rerouting without asking and its correction, the user's decision that the relay runs on the previous Opus model;
  wave 1 relaunched at 14:43 UTC; the M4 counting rule corrected at 15:10 UTC. Keep model names out of every file
  that `publish.py` copies or generates.
- The Claude doc: one status update in the usual place (results above in four lines; ten agents at work; budget
  estimate 52 % at 15:03 UTC).
- `README.md` of the program directory: "Where things stand" stays ≤ ten lines and true now.

## Not yet (wait for round 92)

`W2/C24-ASSESSMENT.md` (conjectures 2 and 4; it claims the literal conjecture 2 is false under H1–H3): a referee is
reading it now. Do not record or publish it in this round.

## Hand back

The usual log (files changed, labels used, anything you could not do), and whether `python3 PUBLIC/publish.py`
(dry run, no push) passes its lint. Do not push: the director publishes and syncs.
