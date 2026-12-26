# Clerk note 146 (director, 2026-12-26, written 21:56 UTC): two records. (1) Pull request 186: the size bound at e = 1 in Lean in a range (contributed; two referees and the compile in; accepted as stated). (2) N6: the existence proof's sparse bridge cannot be carried to even bases that are not powers of 2 (ours; an assessment with proofs; refereed once, repaired)

Sources are the authority; follow them where my lines differ, and tell me where.

## 1. Pull request 186 (issue 185): suggested entry C4.28

Sources: `contrib-checks/pr186/CHECK-A.md` (132 lines), `CHECK-B.md` (172), their files `A/`, `B/`;
`contrib-checks/compile-2026-12-26g/REPORT.md` (recorded by me from the compiling agent's returned text, marked so:
the harness declined its write) with `logs/` and `eventeo/`; `contrib-checks/ASSIGNMENTS-2026-12-26g.md`; the
contribution `contrib/lumen/lean-windows/` in the public repository at `b285da11` (merged 21:18 UTC); my findings
comment on the pull request (issuecomment-8104196368, 21:54 UTC).

- **Heading:** conjecture 4 at e = 1: the size bound |X|·|Y| ≤ 1000·b^(1/3)·B **in Lean** for every b ≥ 2 and s ≥ 0
  when |X| ≤ 100H or |Y| ≥ 11H (H = b^(1/6)·√B), with no fibre hypothesis and no condition on |Y| (contributed by
  Lumen; pull request 186, issue 185; Lean, compiled here unmodified against our Mathlib: exit 0, no warnings, the
  three standard axioms; statements read by two referees; NEITHER a proof NOR a refutation of conjecture 4).
- **Limits first** (both reports): (1) the range |X| > 100H with |Y| < 11H is not covered, and it is not an artefact:
  at |Y| = 1 the bound is false there with any absolute constant (referee B's family: Y = {0}, b = c³, c ≥ 1001, X
  the multiples of c in [B, bB), every s ≥ 1). (2) The covered range says nothing beyond the trivial count
  (b − 1)·B² at s = 0, at s = 1 for b ≤ 1000, at s = 2 for b ≤ 15, at b = 2 for s ≤ 10, at b = 3 for s ≤ 5; in the
  strip b ≥ 210, 1 ≤ s ≤ 7 it has content at s = 2 to 7 for every b and at s = 1 only for b ≥ 1001. (3) `oddLength`
  and our pinned check cover odd root length only (b mod 10 from 2 to 6); the pinned check uses our copies of the
  four definitions (by reading, with the two files' hashes), not the author's compiled constants. (4) No listing
  method; conjecture 4 stays open. (5) What was not checked (B's section "Not checked, and why"; A read the tactic
  proofs only as text: the kernel is the check).
- **The statement**: the sentence of the reports' sections "What the record may state" (they agree; take B's and
  add A's clause on the pinned definitions), with the Lean names `windows` (any integer B ≥ b, X ⊂ [0, bB)),
  `rectangle`, `extended`, `lists`, `oddLength` and `Covered`.
- **Checks**: the compile (figures of the report); A: every numerical inequality recomputed, the strip lemma on
  114,137 exact cases with a failing mutant, the rounding in `scales` on 24,414 cases; B: about 150 million exact
  checks of the finite steps, 0 failures, 29 exact rectangle maxima, no violation, largest ratio 4.96; three mutants
  without power, said so. All kill rules of issue 185 met (A's section (d)).
- **Against the record**: no contradiction with C4.23, C4.25, C4.26, C4.27, whose STATEMENTS require |Y| ≥ 2 (B
  quotes the lines); their TITLES omit it: add "(|Y| ≥ 2)" to those four titles with a dated bracket naming C4.28
  as the reason. What C4.28 adds: Lean; the constant 1000 in the strip for the covered sizes (item 2(i) in part);
  no condition on |Y| in the covered range.
- **Slips** (as the reports list them): three agents ran `git fetch` in the public working copy (it lacked the
  merge; remote refs only; the assignment should have said how to obtain the merged files: the director's
  omission); B: one `sleep 1`, two mutant runs without power; the compile agent's report write declined.

## 2. N6: suggested entry Z12.9

Sources: `Z12/N6-NOT-PRIME-POWERS.md` (329 lines, as repaired after the referee; its last section lists the
corrections), files `Z12/n6/`; the referee's report `Z12/N6-REFEREE.md` (192 lines), files `Z12/n6-ref/`. NOT sources
for public text and not published: `Z12/BRIEF-N6.md`, `Z12/BRIEF-N6-REFEREE.md`.

- **Heading:** the Lean existence proof (Z12.2, Z12.7, Z12.8) does not extend as it stands to bases that are not
  prime powers: at every even base that is not a power of 2 (and every base with a small prime-power component) no
  frequency set serves both consumers of its sparse bridge, so that step needs a new argument, not a restated
  lemma; every use of the one-prime hypothesis classified at b = 2ℓ (ours; an assessment with proofs and exact
  counterexamples; refereed once and repaired; NOTHING about the existence of nice numbers at such bases is proved
  or excluded; no Lean).
- **Limits first**: nothing is proved or disproved about existence at any base that is not a prime power. The
  obstruction is to the package's DESIGN (one set that must be near every small frequency and satisfy the large
  sieve's off-diagonal bound at position ℓ), within its parameter relations; the statement the bridge feeds
  (`BridgeInput`) is NOT shown false, and it is a statement about the port's spectrum, so a route that changes the
  spectrum changes that statement too. One author, one referee; the readings of the outside package are readings
  of Lean text by both ([L]), nothing compiled; the closure tables are an earlier audit's. Proposition N6.2′ is
  the referee's own, re-derived by the author; Lemma N6.7 (roots modulo 2^t) was written by the author AFTER the
  referee and was checked by the director only (a ten-line case analysis), the referee having computed the same
  maximum for t ≤ 7. The consumers of the scale rows (R15b to R21), of R14 and of R22 were not read: for those rows
  the report says what is false and what weaker statement is true, not whether the weaker one suffices. Hidden
  uses of one prime inside sizes or `decide` were not searched. Bases all of whose prime-power components exceed
  e^(3·10^9) are not touched by the obstruction and were not examined further.
- **What is proved** ([P], author and referee each): Prop N6.0 (admissibility: b = 2ℓ admissible iff ℓ ≢ 3 mod 5;
  for general b the two residue conditions are necessary and sufficient for |A_b| ≥ b^(L−2), b ≥ 64); Prop N6.1
  (the clearing criterion: ⌊log_p H⌋ ≤ a·v_p(b) for every prime p ∣ b) and its reading at the package's sizes;
  Prop N6.2 and N6.2′ (the obstruction; the stronger form: the Gram value of the pair is ≥ 2N/π > H²) and the
  extension to every p ∣ b with p^(a·v_p(b)+1) ≤ H; Lemma N6.3 (the low initialisation at b = 2ℓ holds), N6.5 (the
  divisor bound), N6.6 (`separateAG` with scales b^g for ℓ > 2^24.2). Computed: the ten counterexamples C1 to C10
  (C3 in the repaired form), recomputed by the referee.
- **The table**: 27 rows: 13 true word for word, 4 true with a changed constant (proved), 1 needing a different
  argument (the paper's §15 §2 valuation step), 9 false at b = 2ℓ (the bridge's clearing; the active count; five
  scale statements; the band ratio; the interface itself). The four places where the ported proof opens "b is a
  prime power" (`clear_dyadic`; `Low.eventual_exterior`; `Core.band`; `UpperLayout.upper_estimate`), confirmed by
  the referee from the patch.
- **The referee** (`Z12/N6-REFEREE.md`): six claims, each CONFIRMED or CONFIRMED AFTER THE REPAIR GIVEN; the four
  errors it found (the consumer chain named for N6.2 was not in the closure: the right one is `sample_l1` at
  position ℓ, and `spaced_gap` holds for every position; C3 violated a hypothesis; a citation of an odd-p lemma at
  p = 2; one module name) and that all are repaired in the report as it stands. Its sentence "What the record may
  say" is the model for the entry's statement; the record may NOT say that the obstruction runs through
  `phase_escape`/`block_witness`, nor that `BridgeInput` is false at b = 2ℓ.
- **Slips**: the author's first Python run and the referee's first run each ran to a time cap on ivory (300 s, 120
  s; one niced process each).
- **What changes in our record**: the sentence of the open list "no proof and no recorded route, since the block
  structure both proofs use is that of a prime power" is now replaced by an exact account. Dated pointers in Z12.8
  and Z12.7 ("every base that is not a prime power is outside": see Z12.9 for why the same method stops), in Z12.5
  (N2's tables are the row list N6 classifies). `PUBLIC/DEAD-ENDS.md` §3b (routes closed for P13): one new
  paragraph, "generalising the Lean proof in place to b = 2ℓ" is closed at the sparse bridge, with what would
  reopen it. No status of any of the twelve conjectures changes.

## 3. `PUBLIC/OPEN.md`: rewrite so that the whole document is true now

- 1(e): pull requests 46 to 186 are in the record; every claim up to issue 185; claimed: nothing; under check:
  nothing; in work here: nothing. One new contributed line (C4.28) and one line of ours (Z12.9) where such lines
  are listed.
- High-value item 2 (after the size bound): the size bound holds at every base and block length **for |Y| ≥ 2**
  (say so wherever a status document states it: this list, `PUBLIC/README.md`'s conjecture-4 section,
  `PUBLIC/RESULTS.md` if it states it); (i) a constant of moderate size in the strip is now 1000 for the covered
  sizes (C4.28) and remains open exactly for |X| > 100H, 2 ≤ |Y| < 11H at the bases where condition (A) fails (and
  at s = 1, 210 ≤ b ≤ 1000 all content lies there); (ii) a Lean proof in a range is done for the covered sizes
  (C4.28): open is the Lean proof for |X| > 100H, 2 ≤ |Y| < 11H; (iii) unchanged.
- High-value item 3 (bases that are not prime powers, first b = 2ℓ): now with the recorded obstruction (Z12.9) and
  exact first targets, in this order: (a) **the sparse comparison at b = 2ℓ** by an argument that either tolerates
  clustered off-diagonal pairs (θ, θ + c/2^f) or treats the frequencies near r/q with 2^(a+1) ∣ q as minor arcs (a
  decay bound for the digit word's Fourier coefficient there, which the package does not have); (b) whether the
  low-to-high transfer survives the modes that keep only the 2-adic saving (row R14; TL.6 does this for the low
  tail law alone); (c) whether the middle and upper estimates can run with scales that are powers of ℓ alone or of
  b with size slack (rows R15b to R22: the weaker true statements are in the report, their consumers unread);
  (d) bases all of whose prime-power components exceed e^(3·10^9): the obstruction does not apply, nothing else is
  examined. Keep the item short: the detail is in Z12.9.
- P13: its "Open" clause (i) the same in one or two lines with the pointer; its head unchanged in substance.
- P16/P17 or any line that names item 2(ii) or the strip: bring to the current state.

## 4. `PUBLIC/README.md`, `PUBLIC/RESULTS.md`

README: the conjecture-4 section gains C4.28 in its list in the short form (Lean, the covered sizes, |Y| ≥ 2 for the
written bounds); the bullet "Beyond the conjecture's family" of conjecture 1 may gain one clause "why the same
proof stops at bases that are not prime powers: Z12.9". No row of the table changes; 12 rows, 12 sections.
RESULTS.md: only if it states the size bound or the non-prime-power question; then the date and time from `date -u`.

## 5. `PUBLIC/publish.py`

- Remove the three batch-g exclusion entries and their comment line (the reports are in).
- After the Z12.8 COPY lines add, with a comment on a line of its own BEFORE the entries ("# Z12.9 (the assessment,
  its referee's report, both working folders; not BRIEF-N6*.md)"):
  `("Z12/N6-NOT-PRIME-POWERS.md", "Z12/N6-NOT-PRIME-POWERS.md"), ("Z12/N6-REFEREE.md", "Z12/N6-REFEREE.md"),
  ("Z12/n6", "Z12/n6"), ("Z12/n6-ref", "Z12/n6-ref"),`. The file must parse; both `PUSH24/V` exclusions stay.

## 6. Lint and hand-back

Dry run only; do not push; do not run `sync.sh`. Before the dry run, run `git -C ~/projects/niceness-conjectures
status --short | head` and tell me if the working copy is not clean. In the dry-run copy: `contrib-checks/pr186/`
(two reports, `A/` 3 files, `B/` 9 files), `contrib-checks/compile-2026-12-26g/` (12 files), the assignments
file, the two N6 reports, `Z12/n6/` (2 files), `Z12/n6-ref/` (4 files); no `BRIEF*` under Z12, no `N5-PORT`, no
`Z12/n5/`; no AI model name (the contributor's line "Contributor: Lumen, model GPT-6" excepted), no login name, no
absolute home path in the new files (the M4 folder names `~/claude/contrib-check-pr186-b/` are the known hits);
nothing above 100 KB among them; README 12 rows and 12 sections; package 1,810. Nothing public gives a reason for
not publishing the modified sources or discusses a licence. JOURNAL, LEDGER, the plan's state log and the status
document as usual. Your log: `RECORDER-SCRATCH/clerk-2026-12-26k.md`. Hand back in under 170 words: what you wrote
where, where you departed from this note and why, the lint counts, anything declined.
