# Clerk note 148 (director, 2026-12-26, written 22:59 UTC): one record. N8: at b = 2ℓ the low-to-high transfer is replaced, on paper, by a weighted statement that is all the existence proof takes from it (ours; the method of the contributed tail law TL.6; refereed once, repaired); so of the two obstructions of Z12.9 and Z12.10 the second is bypassed on paper

Sources are the authority; follow them where my lines differ, and tell me where.

## 1. Suggested entry Z12.11 (on top of `EXPERIMENTS.md`, above Z12.10)

Sources: `Z12/N8-LOW-TRANSFER.md` (as repaired after the referee; its last section lists the corrections; check
its length and that the section exists before you start: if it is missing, the author is still repairing, stop and
tell me), files `Z12/n8/` (4); the referee's report `Z12/N8-REFEREE.md` (183 lines), files `Z12/n8-ref/` (5). NOT
sources for public text and not published: `Z12/BRIEF-N8.md`, `Z12/BRIEF-N8-REFEREE.md`.

- **Heading:** at b = 2ℓ (ℓ an odd prime, b ≥ 2^8192) the existence proof's low-to-high transfer, two of whose
  lemmas are false there (Z12.10), is replaced on paper by a weighted bound that is all the proof takes from it:
  |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b| against 0.035·|A_b| needed, under the package's own hypothesis on
  the high digits; method of the contributed tail law TL.6, re-derived for tokens (ours; written; refereed once
  with every lemma re-derived and four exact identity tests; repaired; given Proposition TV and Lemma N6.3; NOT in
  Lean, nothing compiled; NOTHING about the existence of nice numbers at b = 2ℓ follows).
- **Limits first** (the referee's section F; keep all): (i) on paper only: the replacement of `high_first` is not
  written in Lean. (ii) At b = 2ℓ `exterior` still depends on `HighLaw g 1152 t` (supplied in the package by
  `high_law`, the high side: not examined at b = 2ℓ by anybody) and on `decouple_relative` with its family
  hypothesis (not examined). (iii) `block_step` itself (per ν, per step, b^(−3)) stays open at b = 2ℓ; it is not
  needed on the path of the existence theorem. (iv) The sparse bridge (Z12.9) is untouched. (v) Cited, not
  re-proved: Proposition TV (recorded, read twice: `W3/TL-2Q-PE-REFEREE.md` §3, `W3/TL-2Q-TV-READER.md`), whose
  hypotheses the referee checked in this use; Lemma N6.3 of Z12.9 (refereed once), used here at every depth from
  974 to 1152 where the Lean proof uses the start estimate only at 1152. (vi) Read by nobody: `high_law` and
  `decouple_relative` at b = 2ℓ; the proofs of TV and N6.3 beyond their recorded verdicts; the bodies of the
  LowFourier chain. The referee did not read TL.6 (it re-derived the permutation bound independently). One author
  (who had been the referee of Z12.10), one referee who took no part before. The threshold 2^8192 is the package's;
  the proof uses it in three places and holds from about 2^8000 (the author's remark, the referee checked the part
  about N only).
- **The statement** (the referee's paragraph "What the record may say", word for word in substance): for b = 2ℓ,
  ℓ an odd prime, b ≥ 2^8192, the inventory ν of a target, every g with 1152 ≤ g and 8g ≤ b, under
  `HighLaw g 1152 t` and the start estimate |normalized ν j − 1| ≤ 1/100 at 974 ≤ j ≤ 1152 (the package's
  `inventory_start` with N6.3 in place of `low_failures`): |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b|.
  Consequence, on paper: step h₁ of `independent_bound` holds at b = 2ℓ without `transfer`, `adjacent`,
  `block_step`, `block_mix` or the two false lemmas, and these have no other user in the dependency closure of
  the existence theorem (`inventory_low`, the only other user of `transfer`, is outside the closure: read off the
  earlier audit's table by the referee).
- **How** (short; take the report's sections 3 and 4): the reading that the proof needs only a weighted drift with
  budget 0.035·|A_b| (its own arithmetic: 0.035 + 0.055 + 0.01 = 0.1); Lemma N8.2 (projection to the classes mod
  2^m·ℓ^k: the part of the test that is not constant on them is killed by the prime ℓ, through TV and an ℓ-adic
  root count; the rest is evaluated exactly as a sampling probability D_n), stated after the repair for every
  1 ≤ n ≤ ⌊i/6⌋; Lemma N8.3 (one step costs κ_i·ρ_j with κ_i = 4^n·(3^n/n!)^(1/2), by the permutation bound and
  the orthogonality v₂(b^a − b^(a′)) = min(a, a′)); the number n of retained top digits grows with the depth (about
  d/6.4, at most ½·log₂ b), which is why the argument starts at depth 1152; the weighted induction (Theorem N8).
  Lemma N8.1 (parity forcing at every even base) as a remark only, in its repaired form.
- **Checks** (the referee's): every lemma and the theorem re-derived [P]; the users of `transfer` by text search
  and the closure table [L]; TV's hypotheses in this use; sizes recomputed: Σ_(i>1152) κ_i = 1.011·10^(−12); the
  residue constant is 2 + o(1), the proof's 3 has room, the sums stay small up to a constant between 3.5 and 4 and
  fail at 5; the capped range totals 2^(−1994.0) at N = 4096; four exact tests at small sizes (the sign identity;
  E|P_u|² = 1/n!; the both-even part equals D_(n−1); Lemma N8.2's exact part computed two ways at b = 6 and 10), no
  identity failed. Five defects, all repaired, none changing a result (list them in one line each from the
  referee's section 0). The author's own two programs.
- **Credit:** the method is TL.6's (contributed by Lumen: the projection to residue classes and the permutation
  bound); the adaptation to tokens, the depth-dependent n and the weighted form are the author's.
- **Slips:** none reported by either.
- Pointers with a dated bracket: in Z12.10 (its item that the conclusion of the step is neither proved nor
  refuted: "[2026-12-26: the weighted form the proof needs is proved on paper, Z12.11; the per-step form stays
  open]"), in Z12.9 where it names the transfer as unread or open, and in TL.6 (one clause: its method reused in
  Z12.11). `EXPERIMENTS.md` is a log: dated pointers are right there.

## 2. `PUBLIC/OPEN.md` (the whole document true now; no "new" notes)

- Its date and time line from `date -u`; the clause of 1(e) that names Z12.9 and Z12.10 gains Z12.11.
- High-value item 3: rewrite so that it is true now. Suggested content: the same proof stops at b = 2ℓ at its
  sparse bridge (Z12.9); its low-to-high transfer, where two lemmas are false (Z12.10), is replaced on paper by a
  weighted bound (Z12.11); seven further steps are restated with the prime ℓ alone, on paper (Z12.10); nothing
  about existence follows. Targets, in order: (a) **the sparse comparison at b = 2ℓ** (unchanged text; it is now
  the one step with no argument on paper); (b) the high side at b = 2ℓ: whether the package's high-digit law
  (`HighLaw`, supplied by `high_law`) and `decouple_relative` hold there, which nobody has examined; (c) a
  compiled version of the paper steps (Z12.10, Z12.11) and the parts read by nobody (keep the two or three
  names); (d) unchanged. One clause may say that the per-step form of the transfer stays open and is not needed.
  Keep it about as long as it is now.
- The P13 clause near line 399 ("stops at its sparse bridge and at its low-to-high transfer … those steps need new
  arguments"): bring to the current state: the sparse bridge needs a new argument; the transfer is replaced on
  paper (Z12.11).
- Nothing public says that a further leg on any of these is designed, started or under way.

## 3. `PUBLIC/DEAD-ENDS.md` §3b, `PUBLIC/README.md`, `PUBLIC/RESULTS.md`

- DEAD-ENDS §3b: the sentence "The low-to-high transfer stops too … its conclusion is open (Z12.10)" must be true
  now: the two uniform lemmas are false at b = 2ℓ (Z12.10), so the proof's route through them is closed; the step
  they serve is replaced on paper by a weighted bound (Z12.11); the per-step statement stays open. The dead end
  that remains is the sparse bridge and "generalising in place". Add the two N8 files to the paragraph's file list.
- README: the conjecture-1 bullet "Beyond the conjecture's family": "(why the same proof stops there: Z12.9, Z12.10;
  one of the two steps replaced on paper: Z12.11)". No row of the table changes; 12 rows, 12 sections.
- RESULTS.md: where it names `Z12/N7-CONSUMERS.md`, add `Z12/N8-LOW-TRANSFER.md` with three or four words; its
  date and time from `date -u`. No new result row: nothing here is an existence statement.

## 4. `PUBLIC/publish.py`

- After the Z12.10 COPY lines (line 104–105) add, with a comment on a line of its own BEFORE the entries
  ("# Z12.11 (the report, its referee's report, both working folders; not BRIEF-N8*.md)"):
  `("Z12/N8-LOW-TRANSFER.md", "Z12/N8-LOW-TRANSFER.md"), ("Z12/N8-REFEREE.md", "Z12/N8-REFEREE.md"), ("Z12/n8", "Z12/n8"),
  ("Z12/n8-ref", "Z12/n8-ref"),`. Add "Z12.11" to the entry list where "Z12.10" stands. The file must parse; both
  `PUSH24/V` exclusions stay; 170 exclusion entries (none added, none removed).

## 5. Lint and hand-back

Dry run only; do not push; do not run `sync.sh`. Before the dry run, run `git -C ~/projects/niceness-conjectures
status --short | head` and tell me if the working copy is not clean. In the dry-run copy: the two N8 reports,
`Z12/n8/` (4 files), `Z12/n8-ref/` (5 files); no `BRIEF*` under Z12, no `N5-PORT`, no `Z12/n5/`; no AI model name,
no login name, no absolute home path in the new files; nothing above 100 KB among them; README 12 rows and 12
sections; package 1,810. Nothing public gives a reason for not publishing the modified sources or discusses a
licence. Your own staging lint needs more than 20 seconds: run it under `timeout 120` at nice 19 (this one
exception to the 20-second cap is granted for that script only). JOURNAL, LEDGER, the plan's state log and the
status document as usual. Your log: `RECORDER-SCRATCH/clerk-2026-12-26m.md`. Hand back in under 170 words: what you
wrote where, where you departed from this note and why, the lint counts, anything declined.
