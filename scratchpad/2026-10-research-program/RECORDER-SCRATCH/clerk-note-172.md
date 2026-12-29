# Clerk note 172 (2026-12-29, daily cycle 50, after round 171): pull request 244 checked; entry C4.56; target B of the open list

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr244/CHECK-A.md` (231 lines),
`CHECK-B.md` (247); `contrib-checks/compile-2026-12-29f/REPORT.md` (159 lines; recorded by the coordinator from the
compile agent's returned text, marked under its title); `contrib-checks/ASSIGNMENTS-2026-12-29f.md`; the contribution
`contrib/lumen/legal-completions/` in the public working copy (read only). The findings were posted on the pull
request at 07:40 UTC on 2026-12-29. Where this note and a report differ, follow the report and say so in your
hand-back. Round 171 (C4.53, C4.54, C4.55) is published before this round starts; build on the files as that round
and the coordinator's corrections left them.

**What is new in kind.** One more part of the drift step of C4.36 is in Lean: a reference count behind (5). It
changes no statement of the record and delivers no estimate of the record as such: it is a count under the
reference law on FULL words, which the record's two-stage argument does not use in that form. Nothing about
conjecture 4; target A untouched.

**Under check after this round: nothing.** Issue 245 is a claim (the assembly of (5)), acknowledged, open. **In
work here:** nothing.

## Entry C4.56 (above C4.55): Conjecture 4, a two-sided count in Lean of the pairs of full reference words with one prescribed final letter and earlier avoidance: an exact bijection with clean prefix pairs and their admissible completions, and bounds from a bin interval and C4.50's product loss. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 244 (`contrib/lumen/legal-completions/`: NOTES.md, three Lean modules `LastLetter`,
  `PackingPair`, `PairBounds`, two scripts), merged `0ea531ee` on 2026-12-29, for claim 243; checks
  `contrib-checks/pr244/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-29f/REPORT.md`. 19 public theorems, namespace `Lumen.Completions`, 18 on the three
  standard axioms and `thin` on two of them; no `sorry`. It builds on C4.50 (definitions imported, not copied) and
  imports neither C4.53 nor C4.54.
- **Statement** (from section (j) of both reports and the compile report's table): for positive p, R, b = pR, two
  classes of ordinary words of length n + 1 (residues A, B modulo R^(n+1)), an alphabet S, a finite set F and a
  letter z < b in S ∩ F, let H count the ordered pairs of full words whose first word ends in z, whose 2(n + 1)
  letters are distinct and in S, and whose two length-n prefixes avoid F (the second last letter may lie in F). With
  X the narrow prefix class that z prescribes, Y the ordinary prefix class of the second word, G the number of
  pairs of internally distinct prefixes in S that share no letter and avoid F: H is the sum over those G pairs of
  the number of admissible second last letters (`count_pairs`, an exact bijection `forward`, `backward`; no
  coprimality, no width condition); for coprime p, R and bin bounds L ≤ #{d ∈ S : d < b, d ≡ s (mod R)} ≤ U for
  every s < R (`Bins`): G·L ≤ H + G·(2n + 1) and H ≤ G·U (`sandwich`); under C4.50's `Windows p R n k t` as well,
  with a the product of the numbers of internally distinct words in S in X and in Y:
  a·L ≤ H + (n² + 5n|F| + 2n + 1)·|X|·|Y| and H ≤ a·U (`full_hit`); the same count with the two words exchanged
  (`other_slot`).
- **What it replaces**: nothing of the record word for word. It is the reference-side count for a derivation of
  (5) of C4.36 §5.1 that passes through a density over all 2(n + 1) letters, the last pair included (the shape of
  C4.54's `transfer` at t = 2(n + 1)); the record's own two-stage argument uses only the prefix count G, which
  C4.50's `product_loss` already bounds, and takes the last letter under the draw.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: no error and no gap found; proved as stated, as a reference count.
- **Points for the record**: (i) **which event**: `event` pins the whole first last letter and asks the second last
  letter to be legal; the identification of the legal path event of the continued draw with it, and of C4.54's
  proposal average on legal endpoints with these word pairs, is not made (claim 245); the contributor's remark
  that counting full pairs removes the record's marginal step at equal last offsets holds for the reference count
  only: in the draw that step moves into the density of the last pair. (ii) **the scale of the loss**: it is on
  the scale p·|X|·|Y|; against H (about λ^(2n+1) times that scale; a heuristic size, not a theorem) it is
  (n² + 5n|F| + 2n + 1)·λ^(−2n−1)/p: at n = 800, |F| ≤ n, λ = 3/4 the lower bound has content only for p above about
  4·10^206 and a relative loss below 1/10 for p above about 4·10^207 (5.5·10^161 at λ = 4/5, 3.8·10^6 at λ = 1):
  the recorded O(1/p) at fixed n with a constant exp(O(n)). (iii) z ∈ S and z ∈ F are both needed (a
  counterexample with z ∈ S ∖ F at p = 5, R = 1, n = 1); the normalisation is p^(2n+2), with |X| = p^n/R up to
  rounding (C4.50's `counts`). (iv) `Bins.cap` (L ≤ p) is redundant and U ≥ L is forced. (v) measured, exact, own
  programs: the bijection set by set in about 4,600 cases (B), 34 cases with every statement and mutant (A), all
  five rows of the notes' table reproduced by both; under `Windows` with R > 1 only R = 2 can be enumerated and
  there the lower bound of `full_hit` holds trivially: the narrow-class route is tested by enumeration only where
  the bound says nothing; two mutants cannot fail under `Windows` (the loss without 2n + 1: room 11p − 6 at R = 1,
  n = 1; U replaced by L fails only at the level of `sandwich`); the fixed-bin mutant is caught only by the exact
  identity. (vi) the contributed `check.py` has no mutants and no case outside the hypotheses; its lower-bound
  check is vacuous at (9, 2, 3).
- **Must not state**: (5); the identification with the path event or with C4.54's Q(I·f); a normalised
  probability; the density; the double hit; (4); the bound on T; (6); the chain; conjecture 4; that the
  equal-offset step is removed.
- **Rule slips** (log line only): both referees ran second-long programs on this machine without the full wrapper
  of the machine rules (referee A also four parses without nice); the compile agent's write of its report was
  declined by the harness and the report was recorded by the coordinator.

## Dated pointers (the log allows them), one sentence each, dated 2026-12-29

- At **C4.36**: a reference count on full words behind (5) of its §5.1 is proved in Lean (C4.56); (5) is not.
- At **C4.50**: its `product_loss`, `narrow_tests` and `ordinary_tests` are used with the constants 4 and 1 by the
  full-word count of C4.56.
- At **C4.54**: the reference-side count that its `transfer` at t = 2(n + 1) would be compared with is in Lean
  (C4.56); the identification of the two is not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md`: the stamp; 1(e): "Claimed:" stays issue 245; "Under check:" nothing (the wording the file uses
  when nothing is under check); "In work here:" as round 171 left it; "Pull requests 46 to 244 are checked and
  recorded"; the claim sentence stays "up to issue 243"; the list of contributed results gets one bullet. **Target
  B, in place** (at most fourteen lines): "eleven steps of C4.36's sections 3 to 7 (C4.45 to C4.56 without C4.55)"
  or the wording you find clearest for the same fact (C4.55 is not a step of that chain), the eleventh the
  reference count with a final hit (C4.56); step (1): in Lean the coarse hits (C4.53), the two-sided density
  relative to the proposal on legal endpoints under `Balanced` (C4.54) and the reference count on full words
  (C4.56); claimed the assembly of (5) (issue 245); left after it as round 171 wrote it. Every other sentence of
  the file that counts the steps: the same replacement.
- `PUBLIC/README.md`: the conjecture-4 section only where it counts the steps of the chain; the 12-line table
  unchanged; 12/12 after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence this entry makes false.
- `PUBLIC/publish.py`: remove the exclusion line of `contrib-checks/pr244/` and
  `contrib-checks/compile-2026-12-29f/` (leave the comment line above it); the ID C4.56. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: nothing under check, issue 245 claimed and open, nothing in work
  here), JOURNAL (one dated bullet under the head entry "2026-12-29: daily cycle 50"), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words: "proved in Lean, contributed, compiled here unmodified; statements audited twice against the
  recorded text". Every sentence on C4.56 says or implies "a reference count"; none says that (5) is in Lean.
- Before-copies in `RECORDER-SCRATCH/before-2026-12-29/` with the suffix `.r172`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
