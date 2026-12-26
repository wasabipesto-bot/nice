# Clerk note 147 (director, 2026-12-26, written 22:33 UTC): one record. N7: at b = 2ℓ the prime-power existence proof has a second obstruction, the low transfer (two of its lemmas are false there; the step's conclusion is open), and seven other one-prime steps survive with the prime ℓ alone (ours; an assessment with proofs; refereed once, repaired)

Sources are the authority; follow them where my lines differ, and tell me where.

## 1. Suggested entry Z12.10 (on top of `EXPERIMENTS.md`, above Z12.9)

Sources: `Z12/N7-CONSUMERS.md` (207 lines, as repaired after the referee; its last section lists the corrections,
all eight of the referee's points accepted, none disputed), files `Z12/n7/` (2); the referee's report
`Z12/N7-REFEREE.md` (174 lines), files `Z12/n7-ref/` (4). NOT sources for public text and not published:
`Z12/BRIEF-N7.md`, `Z12/BRIEF-N7-REFEREE.md`, `Z12/BRIEF-N8.md`.

- **Heading:** at b = 2ℓ the Lean existence proof (Z12.2, Z12.7, Z12.8) stops at a second place besides the sparse
  bridge (Z12.9): in the low-to-high transfer two of its lemmas are false (one explicit wave), and the conclusion
  of that step is open; the seven other statements that Z12.9 found false at b = 2ℓ are replaced by statements about
  the prime ℓ alone that serve their consumers (ours; an assessment with proofs on paper and readings of the Lean
  text; refereed once and repaired; NOTHING about the existence of nice numbers at b = 2ℓ is proved or excluded; no
  Lean, nothing compiled).
- **Limits first** (the reports' own; keep all of them): nothing about existence at b = 2ℓ. Every "survives" is a
  replaced step proved on paper [P] plus the consumer read as text [L]: a restated consumer is not a compiled
  consumer. R16 only for ℓ > 2^(701/29) (about 1.9·10^7); R22 only as the Lean step (the outside paper's text beyond
  its line 1380 was read by nobody). Read by nobody (the referee's list, section F): the paper's §15 beyond l. 1380;
  `Window.retained` and `Blocks.dyadic_average`'s use of `Dyadic`; `SceneAG.lower/.upper/.cross`; whether TL.6
  covers `normalized ν`; the bodies of `cell_*`, `moment`, `combine`; how the caller of `ScaleAC.box` would choose
  W at b = 2ℓ. Closure membership is read from an earlier audit's tables. The exact data are tiny sizes (b = 6, 10,
  14; k ≤ 2), one test family, not the signed tests of the step itself. One author, one referee.
- **The low transfer (row R14).** (i) Prop N7.0 (proved by the author, proved and computed again by the referee):
  the modes p = (ℓ^(k+1)w₁, ℓ^(k+1)w), w odd, are not killed and at w₁ = 0 have N_p/B = 2^(−⌈(k+1)/2⌉), so one saving X
  valid for every non-killed mode has X ≤ 2^(⌈(k+1)/2⌉+1), while the step needs 111·20^(4d)·b⁶ ≤ X = b^u (k + 1 = 16u,
  d ≥ 96u). (ii) The referee's single wave (its §A.3; re-checked by the author against the sources and its count by
  the director): at b = 2ℓ the lemmas `low_pair_bound` and `low_grid_mixing`, in the form the proof uses (one
  saving; arbitrary bounded weights; arbitrary fibre-centred test), are FALSE once X > 111·2^(k+2), which covers the
  whole range the step needs (X = b^u, b ≥ 2^8192). (iii) The conclusion of the step (`Low.block_step`, written
  out in the report's section 0 with its hypotheses, b = 2ℓ in place of b = p^A) is neither proved nor refuted.
  (iv) The referee's exact data: the actual centred test carries about 0.06/ℓ^(2k) of its energy on those modes, and
  the quantity the step needs tracks b^(−(k+1)/2) as at the prime-power control; and weights that are functions of
  the low word cancel the wave for x of small 2-adic valuation (proved for that case only). So a bound specific to
  the tests, or to weights of that kind, is not excluded: say this as a lead, not a result. The author's earlier
  judgement to the contrary is withdrawn in the report; do not record it.
- **The seven rows that survive** (one line each, with the lemma and the cost; take the table of the report):
  R18, R19 (Lemma N7.1: W ∤ a′m by the ℓ-adic valuation, under the bounds c ≤ R^17, J ≤ R^5, which must be carried
  into three consumers: the referee's missed-hypothesis point; the consumer needs only the non-divisibility and
  sizes, no lower bound on a reduced denominator: read by the referee); R15b, R21 (Lemma N7.2; `bandAI` the only
  band constructor on the path, confirmed in the sources by the referee); R17 (Lemmas N7.3, N7.4; the constant
  C ≤ 7 derived by the referee from `Selection.pool`; `small_rate` holds with a wide margin); R16, R22 (N6.6 of
  Z12.9, with its restriction on ℓ).
- **Counts:** of the eight rows examined: seven survive at the level stated, one (R14) is open with two of its
  lemmas false. With Z12.9: two obstructions at b = 2ℓ, the sparse bridge and the low transfer.
- **Checks:** the referee's six verdicts (first line of its report); its two programs and outputs; the author's
  `parity.py` (shows decay at tiny sizes and nothing at the needed precision: both agree).
- **Slips:** none reported by either.
- Pointers with a dated bracket in Z12.9 (its sentence that the consumers of the other false rows were not read),
  and in Z12.8 or Z12.7 only if they name the question. `EXPERIMENTS.md` is a log: dated pointers are right there.

## 2. `PUBLIC/OPEN.md` (the whole document true now; no "new" notes)

- Its date and time line from `date -u`; the sentence of 1(e) that names Z12.9 gains "Z12.10" in the same clause.
- High-value item 3 (line 248 on): rewrite so that it is true now and no longer. Suggested content: the same proof
  stops at b = 2ℓ at exactly two places known so far (Z12.9, Z12.10; nothing about existence follows). Targets, in
  order: (a) **the sparse comparison at b = 2ℓ** (unchanged text); (b) **the low-to-high transfer at b = 2ℓ**: prove
  the conclusion of that step for the actual signed tests (the exact statement is in Z12.10), where the two uniform
  lemmas are false; leads: a bound for the tests' own energy on the modes that keep only the 2-adic saving (exact
  data at tiny sizes point that way), the conditioning of TL.6 (which does this for the plain low tail law);
  (c) the middle and upper estimates: seven steps restated with the prime ℓ alone, proved on paper and read
  against the Lean text; open: a compiled version, and the parts read by nobody (name two or three from the list);
  (d) unchanged. Keep it about as long as it is now.
- Line 399 (P13 or the like, "the same proof stops at its sparse bridge …"): bring to "at its sparse bridge and at
  its low-to-high transfer (Z12.9, Z12.10)". Any other line that says the consumers are unread: bring to the
  current state.
- Nothing public says that a further leg on any of these is designed, started or under way.

## 3. `PUBLIC/DEAD-ENDS.md` §3b (line 435), `PUBLIC/README.md`, `PUBLIC/RESULTS.md`

- DEAD-ENDS §3b: the closed route is "generalising in place": add in the same paragraph that the low transfer's two
  uniform lemmas are false at b = 2ℓ (Z12.10), so that step too needs a new argument; one or two sentences.
- README: the bullet of conjecture 1 "Beyond the conjecture's family" (line 69): "why the same proof stops there:
  Z12.9, Z12.10". No row of the table changes; 12 rows, 12 sections.
- RESULTS.md: only if it names Z12.9 or the question; then its date and time from `date -u`.

## 4. `PUBLIC/publish.py`

- After the Z12.9 COPY lines (line 102–103) add, with a comment on a line of its own BEFORE the entries
  ("# Z12.10 (the assessment, its referee's report, both working folders; not BRIEF-N7*.md, not BRIEF-N8.md)"):
  `("Z12/N7-CONSUMERS.md", "Z12/N7-CONSUMERS.md"), ("Z12/N7-REFEREE.md", "Z12/N7-REFEREE.md"), ("Z12/n7", "Z12/n7"),
  ("Z12/n7-ref", "Z12/n7-ref"),`. Add "Z12.10" to the entry list where "Z12.9" stands. The file must parse; both
  `PUSH24/V` exclusions stay; 170 exclusion entries (none added, none removed).
- NOT to be published and not to be listed: `Z12/BRIEF-N8.md`, `Z12/n8/`, `Z12/N8-LOW-TRANSFER.md` (it may appear
  while you work: an unrefereed report of a leg in progress; leave it alone and do not mention it anywhere).

## 5. Lint and hand-back

Dry run only; do not push; do not run `sync.sh`. Before the dry run, run `git -C ~/projects/niceness-conjectures
status --short | head` and tell me if the working copy is not clean. In the dry-run copy: the two N7 reports,
`Z12/n7/` (2 files), `Z12/n7-ref/` (4 files); no `BRIEF*` under Z12, no `N5-PORT`, no `Z12/n5/`, no `Z12/n8`, no
`N8-`; no AI model name, no login name, no absolute home path in the new files; nothing above 100 KB among them;
README 12 rows and 12 sections; package 1,810. Nothing public gives a reason for not publishing the modified
sources or discusses a licence. JOURNAL, LEDGER, the plan's state log and the status document as usual. Your log:
`RECORDER-SCRATCH/clerk-2026-12-26l.md`. Every Python run under `timeout 20` except the dry run itself. Hand back
in under 170 words: what you wrote where, where you departed from this note and why, the lint counts, anything
declined.
