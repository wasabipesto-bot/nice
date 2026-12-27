# Clerk note 149 (director, 2026-12-27, written 00:06 UTC): one record. N10: the assembly at b = 2ℓ. On paper, existence of a nice number at every sufficiently large b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) follows from ONE open statement, the sparse comparison (ours; a census and a reading of the generalised Lean proof with a conditional statement; refereed once with an independent census, repaired; not compiled)

Sources are the authority; follow them where my lines differ, and tell me where.

## 1. Suggested entry Z12.12 (on top of `EXPERIMENTS.md`, above Z12.11)

Sources: `Z12/N10-ASSEMBLY.md` (as repaired after the referee; its last section lists the corrections; check that
the section "Corrections after the referee" exists before you start: if it is missing, the author is still
repairing, stop and tell me), files `Z12/n10/` (3); the referee's report `Z12/N10-REFEREE.md` (191 lines), files
`Z12/n10-ref/`. NOT sources for public text and not published: `Z12/BRIEF-N10.md`, `Z12/BRIEF-N10-REFEREE.md`,
`Z12/BRIEF-N9.md`.

- **Heading:** at b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) the hypothesis "b is a power of one prime" enters the Lean
  existence proof at exactly four places; three are served on paper (Z12.9 to Z12.11), the fourth is the sparse
  comparison. So, on paper: IF the sparse comparison holds at these bases THEN every sufficiently large one has a
  nice number (ours; a census by two independent text searches and a reading of the generalised proof; refereed
  once, repaired; NOT compiled; NOTHING about the existence of nice numbers at b = 2ℓ is proved).
- **Limits first** (the referee's sections 1, 5 and 6; keep all): (i) the census is by text search and an earlier
  audit's compiled closure table, by the author and independently by the referee; nothing is compiled with the
  family replaced. (ii) Gap G1: one declaration (`PairedLayout.Scale.locate`) has the membership in context and runs
  a general tactic that could in principle take it apart; the referee judges it unused; only a compile settles it.
  (iii) No restated consumer of Z12.9 to Z12.11 is compiled; each restatement has one author and one referee.
  (iv) "Compiled and base-general" is read off the types of the compiled generalised proof: sound for a compiled
  term, but the version with the family replaced does not exist. (v) The threshold is at least 2^120000 and not
  effective. (vi) Read by nobody still: the outside paper's §15 beyond its line 1380 (not needed by the Lean path,
  a judgement); the bodies of `SceneAG.lower/.upper/.cross`, `cell_*`, `moment`, `combine`, `head_band`,
  `build_band`, `single_class` beyond their hypotheses; the proofs of TV and N6.3 beyond their recorded verdicts;
  TL.6 by these two. (vii) The referee did not recount the author's 107/62/44 (different patterns); it reached the
  same conclusion by its own search and an upward trace of 50 declarations across 14 files.
- **The conditional statement** (the referee's section 5 "May say", with the author's §4 as repaired): let
  F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 (mod 5)}. IF `BridgeInput p (density p)` holds over F₂ for every p with
  C₀ = 100000001 and 0 < η ≤ 1/20 (or for all small η), THEN there is a B (at least 2^120000; not effective) such
  that every b ∈ F₂ with b ≥ B has a nice number: on paper, not compiled, given Proposition N6.0 and Lemma N6.3
  (Z12.9), N6.6 and N7.1 to N7.4 (Z12.10), Theorem N8 with Proposition TV (Z12.11), each at its recorded level.
  Write out what `BridgeInput` says in words as the report does (a bound e^(−101b)·|A_b| for the sum over a band of
  the comparison term of two masks with few masked positions, the comparison subtracting the product of the
  projections onto the proof's spectrum, whose denominators are coprime to b).
- **The census:** membership in the family is taken apart only by the interface lemmas; b = P^s is opened at
  exactly four places (`clear_dyadic`, `Low.eventual_exterior`, `Core.band`, `UpperLayout.upper_estimate`); every
  declaration with a one-prime hypothesis in the closure lies below one of them (the referee: 79 found, 50 traced
  upward, none escapes); no hidden one-prime hypothesis in the closure (the referee's item (v)); the fixed-prime
  call sites inside the closure are four, all in the low chain that Z12.9 and Z12.11 replace (the referee's E1).
- **The two pieces nobody had examined:** `high_law` and `decouple_relative` are compiled and base-general (the
  family only through 2 ≤ b, the residues mod 4 and mod 5, sizes 2^s ≤ b); so the high-digit hypothesis of Z12.11
  holds at these bases without the sparse comparison and without a restated row, and it matches Theorem N8's use
  (same g, depth, inventories: the referee).
- **The table:** 25 steps: 13 compiled and base-general, 10 restated on paper and refereed once, 1 open (the
  sparse bridge: needs a new argument, Z12.9; not shown false), 1 group false and off the path. Two items earlier
  referees left unread are closed at the level of reading (`Window.retained`'s use of its scale hypotheses; how the
  caller of `ScaleAC.box` chooses W). The fields a Lean restatement would change (with the referee's two additions).
- **Checks:** the referee's four verdicts; its errors E1 to E3 (all repaired; none changes the conclusion) and
  the gap G1; the path meets the sparse bridge only through `BridgeInput` (its section 4 D); thresholds.
- **The machine check that would turn the census into a theorem** (the referee's section 5, as a description of
  what is NOT done; say nothing that suggests it is designed, started or planned): the family replaced by F₂ with
  the three interface facts re-proved, the four sites turned into explicit hypotheses of the final theorem, the
  tree compiled with no other change. Turning the three paper restatements into Lean would be a separate, larger
  step.
- **Slips:** none reported by either.
- Pointers with a dated bracket: in Z12.11 (its limits (ii) and (vi): `high_law` and `decouple_relative` "not
  examined": "[2026-12-27: examined in Z12.12: both compiled and base-general]"), in Z12.10 and Z12.9 where they
  say the question is open which steps remain. `EXPERIMENTS.md` is a log: dated pointers are right there.

## 2. `PUBLIC/OPEN.md` (the whole document true now; no "new" notes)

- Its date and time line from `date -u`; the clause of 1(e) that names Z12.9, Z12.10 and Z12.11 gains Z12.12.
- High-value item 3: rewrite so that it is true now. Suggested content: at b = 2ℓ (ℓ ≢ 3 mod 5) the Lean proof
  uses "b is a power of one prime" at four places; three have replacements on paper (Z12.9 to Z12.11) and the
  high-digit side needs none (Z12.12); so on paper existence there follows from ONE open statement, the sparse
  comparison (the conditional statement is in Z12.12; nothing about existence is proved). Targets, in order:
  (a) **the sparse comparison at b = 2ℓ** (keep the two routes as they stand; add that the statement is written out
  in Z12.12 and is not shown false); (b) **a machine check of the reduction**: the generalised proof compiled with
  the family replaced by these bases and the four sites as hypotheses (it would also settle the one gap of the
  census); then the three paper replacements in Lean; (c) the parts read by nobody (keep two or three names);
  (d) unchanged. One clause: the per-step form of the transfer stays open and is not needed.
- The P13 clause near line 399: bring to the current state in the same sense (one open statement, Z12.12).
- Nothing public says that a leg on any of these is designed, started or under way.

## 3. `PUBLIC/DEAD-ENDS.md` §3b, `PUBLIC/README.md`, `PUBLIC/RESULTS.md`

- DEAD-ENDS §3b: one sentence at the end of the paragraph: what remains closed is the sparse bridge as designed;
  everything else on the path has a replacement on paper or needs none (Z12.12). File list gains the two N10 files.
- README: the conjecture-1 bullet "Beyond the conjecture's family": "(why the same proof stops there: Z12.9, Z12.10;
  on paper existence at b = 2ℓ is reduced to one open statement: Z12.11, Z12.12)". No row of the table changes; 12
  rows, 12 sections.
- RESULTS.md: where it names the N6, N7, N8 files, add `Z12/N10-ASSEMBLY.md` with a few words ("reduced on paper
  to one open statement"); its date and time from `date -u`. No new result row: a conditional statement on paper
  is not an existence result.

## 4. `PUBLIC/publish.py`

- After the Z12.11 COPY lines (line 106–107) add, with a comment on a line of its own BEFORE the entries
  ("# Z12.12 (the report, its referee's report, the author's folder, the referee's programs and outputs by name;
  not the two unused closure2-cut outputs; not BRIEF-N10*.md, not BRIEF-N9.md)"): the two reports; `("Z12/n10",
  "Z12/n10")`; and from `Z12/n10-ref/` each file BY NAME except `closure2-cut.out` and `closure2-cut-names.out`
  (the referee's own account: uninformative, not used). `closure2-names.out` is 138 KB of names and line numbers:
  it is listed in the big-files line of your hand-back, and stays. Add "Z12.12" to the entry list where "Z12.11"
  stands. The file must parse; both `PUSH24/V` exclusions stay; 170 exclusion entries (none added, none removed).
- NOT to be published and not to be mentioned anywhere: `Z12/N9-SPARSE-COMPARISON.md`, `Z12/n9/` (an unrefereed
  report of a leg in progress; they may appear while you work).

## 5. Lint and hand-back

Dry run only; do not push; do not run `sync.sh`. Before the dry run, run `git -C ~/projects/niceness-conjectures
status --short | head` and tell me if the working copy is not clean. In the dry-run copy: the two N10 reports,
`Z12/n10/` (3 files), `Z12/n10-ref/` (the named files only); no `BRIEF*` under Z12, no `N5-PORT`, no `Z12/n5/`, no
`N9-`, no `Z12/n9`; no AI model name, no login name, no absolute home path in the new files; README 12 rows and 12
sections; package 1,810. Nothing public gives a reason for not publishing the modified sources or discusses a
licence. Your staging lint under `timeout 120` at nice 19 (the one exception to the 20-second cap). JOURNAL,
LEDGER, the plan's state log and the status document as usual. Your log: `RECORDER-SCRATCH/clerk-2026-12-27a.md`.
Hand back in under 170 words: what you wrote where, where you departed from this note and why, the lint counts,
the big files, anything declined.
