# Clerk note 150 (director, 2026-12-27, written 00:30 UTC): one record, and a CORRECTION of the state Z12.12 left. N9: at b = 2ℓ the sparse comparison as the Lean proof states it is FALSE; the proof's consumer needs only a weaker form, which is open; the conditional statement of Z12.12 is re-based on it (ours; proved on paper; refereed once with the referee's own computations, repaired; not compiled)

Sources are the authority; follow them where my lines differ, and tell me where.

**Before you start:** `Z12/N9-SPARSE-COMPARISON.md` must end with a section "Corrections after the referee". If it is
missing, the author is still repairing: stop and tell me.

## 1. Suggested entry Z12.13 (on top of `EXPERIMENTS.md`, above Z12.12)

Sources: `Z12/N9-SPARSE-COMPARISON.md` (as repaired), files `Z12/n9/` (6); the referee's report `Z12/N9-REFEREE.md`
(187 lines), files `Z12/n9-ref/`. NOT sources for public text and not published: `Z12/BRIEF-N9.md`,
`Z12/BRIEF-N9-REFEREE.md`.

- **Heading:** at b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) the sparse comparison as the Lean existence proof states it
  (`BridgeInput`, `SparseEstimate`, with the generalised proof's spectrum) is FALSE: masks with a different 2-adic
  phase at each digit position turn the digit word into e(−n²/2^(G+2)), whose band average is a quadratic Gauss sum
  of size 2^(−(G+1)/2), which a model with denominators coprime to b cannot contain. So the conditional statement
  of Z12.12 is empty as written. The proof's one consumer needs only a weaker form (ONE common phased character off
  at most ρb positions: "CommonSparse"), which is open and not shown false; the conditional statement is re-based
  on it (ours; proved on paper; refereed once, the referee with its own derivation and computations; repaired;
  NOT compiled; NOTHING about the existence of nice numbers at b = 2ℓ is proved).
- **Limits first** (keep all): (i) one author and one referee; nothing compiled; no Lean. (ii) CommonSparse is
  OPEN: not proved; not shown false (the referee's attempt to break it failed: the best gap it found is about
  b^(−(G−t)/2) with t exceptional positions, computed exactly at b ≤ 14, G ≤ 4; the scaling to large b is a
  judgement). (iii) The corrected conditional statement needs three more consumers restated on paper for the common
  class (`near_bound`, `common_of_split`, `common_of_character`); author and referee both read them and find that
  the proofs go through unchanged, because every branch already has one character off its exceptional set; not
  compiled. (iv) The passage from a bridge statement with a common phase to CommonSparse (`sparse_band`,
  `two_bands`, `sparse_of_bridge` restated) is a judgement: their bodies were not read line by line; the part
  through `normalize_words`/`remove_phase` is proved by the referee. (v) Route R is a route, not a proof: its one
  open statement, Lemma S_avg, is not proved; its size H^(−25) is forced only for a proof that goes through the
  package's rows. (vi) Read by neither: the bodies of `Rows.summed`, `low_mass`, `choose_cut` (so the size of the
  inner guard against G is not checked), `restore`, `response_saves`, `compare_formula`. (vii) The small
  computations (b ≤ 22, small G and H) test the mechanism, not the true parameters. (viii) The witness is specific
  to bases with a small 2-part: the author's aside "at every even b that is not a power of 2" was wrong for bases
  with a large power of 2 (the referee's E2; outside this family).
- **Prop N9.1 (the refutation)**, as the report states it after repair: statement, the witness (f_i(d) =
  e(−d·b^i/2^F), F = G + 2, at every position, no exceptional position; g = 1), the steps in two or three lines
  (the product is e(−n²/2^F); the middle character has frequency ℓ^G/4 mod 1, at distance ≥ 1/(4q) from every
  frequency of odd denominator q, so the projection is below H^(−70); the band is an interval inside classes mod
  b − 1, b − 1 odd, so the average is a complete Gauss sum of modulus 2^(−(F−1)/2); G ≤ 0.03(b + 3), so the gap is
  far above e^(−101b)); false for every C₀ > 0, 0 < η ≤ 1/20, ρ ≥ 0; `SparseEstimate` likewise.
- **Why the compiled theorems are not contradicted** (the referee's A(iii)): at b = 2^s the 2-adic factor sits in
  the exact low guard unless F > sG, and then the gap is at most √2·b^(−G/2), below the budget for large b; at an
  odd prime power the frequency is in the spectrum. Only at v₂(b) small does the gap cost 2^(−G/2).
- **Prop N9.2 (what the consumer takes)**: the only reader of the sparse estimate on the path is `near_bound`
  (through `common_of_character`, `common_of_split`); it passes masks equal to one common phased character off an
  exceptional set of at most ρb positions; total weight 3^b. **CommonSparse(p)** in the referee's exact words (its
  section B: ∃ ρ > 0, ∃ N, ∀ b ∈ F₂ with b ≥ N, ∀ phased χ, ∀ T with |T| ≤ ρb, ∀ f bounded by 1 with f i = χ off T:
  the functional of the word product is at most e^(−100b) in modulus; the variant with e^(−c₁b), c₁ > ln 3, also
  suffices). The witness of N9.1 is not in this class (it needs G + 1 > ρb exceptional positions).
- **The corrected conditional statement** (the referee's section F): IF CommonSparse(p) holds over F₂ for every p
  with C₀ = 100000001 and 0 < η ≤ 1/20 (or all small η) THEN there is a B (at least 2^120000, not effective) such
  that every b ∈ F₂ with b ≥ B has a nice number: on paper, given Z12.9 to Z12.11 at their levels and the three
  consumers restated; the rest of the chain of Z12.12 is untouched (the far and many-small estimates, the kernel,
  the main evaluation and the spectrum do not read the sparse estimate or per-position phases).
- **Lead refuted** (§2.2): the second route named in Z12.9 (treat frequencies near r/q with 2^(a+1) ∣ q as minor
  arcs, by decay of the MIDDLE word's coefficient) is impossible even in the consumer's class: one exceptional
  position with mask (−1)^d gives coefficient 1 at frequency 1/2. What survives is a bound for the full inner word.
- **Route R and what is proved on it:** spectrum, kernel and main evaluation unchanged; Lemma N9.3 (small
  frequencies whose denominator has 2-adic valuation at most a restore with the coprime spectrum); Lemma N9.4 (at
  the others the projected coefficient is at most 2H^(−38)·|Low·High|: the constant as corrected by the referee's
  E1); Lemma N9.5 (pairing bound for the actual coefficient). **Open, exact: Lemma S_avg** (quote the statement
  from §3.4 in words: for a common phase off at most ρb positions, the L¹ sum over the 2-adic small frequencies of
  the inner digit word's Fourier coefficient is at most H^(−25); its digit form: ℓ^f·c has many large base-b digits
  for odd c < 2^f). The table of §3.4 with the referee's corrections (R2 partly proved, R5's constant).
- **Checks:** the referee's five verdicts; its errors E1 and E2 (repaired; neither touches the refutation or
  N9.2); its own computation of both sides for the witness (the table of its A(iv): gap = 2^(−(F−1)/2) at b = 6, 10,
  14, 22; no gap at b = 8, 9, 13, 25 in the compiled ranges); its attempts to break CommonSparse and S_avg (both
  failed; the numbers of its sections C and E).
- **Slips:** the author's two and the referee's one instantaneous edits without the wrapper, as they report them;
  the referee's first run failed at once (a missing module) and was rewritten.
- **Pointers with a dated bracket** (`EXPERIMENTS.md` is a log): in Z12.12 at its heading's "IF the sparse
  comparison holds", at its conditional statement and at "not shown false" in its table bullet: "[2026-12-27:
  `BridgeInput` over these bases is false, Z12.13; the statement is re-based there on a weaker hypothesis; the
  census, the table and the high-digit result are not affected]"; in Z12.9 where it says the statement the bridge
  feeds is NOT shown false (line near 134) and where it names its two routes: "[2026-12-27: shown false, Z12.13;
  the second route refuted there as stated]"; in Z12.10/Z12.11 only if they name the sparse comparison as the
  open statement.

## 2. `PUBLIC/OPEN.md` (the whole document true now; no "new" notes, no "now", no dated brackets)

- Its date and time line from `date -u`; the clause of 1(e) that lists Z12.9 … Z12.12 gains Z12.13.
- High-value item 3, rewritten. Suggested content: at b = 2ℓ (ℓ ≢ 3 mod 5) the Lean proof uses "b is a power of
  one prime" at four places; three have replacements on paper (Z12.9 to Z12.11) and the high-digit side needs
  none (Z12.12). The fourth, the proof's sparse comparison, is false there as the proof states it (Z12.13), but
  the proof's consumer needs only a weaker form: the same comparison for ONE common phased character off at most
  ρb positions (written out in Z12.13), which is open and not shown false. So on paper existence at these bases
  follows from that one statement (Z12.12 with the hypothesis of Z12.13; nothing about existence is proved).
  Targets, in order: (a) **the common-character sparse comparison at b = 2ℓ**: directly at the consumer's budget
  e^(−100b) (any e^(−c₁b) with c₁ > ln 3 serves), or through the package's rows by the one open lemma of Z12.13
  (an L¹ bound over the 2-adic small frequencies for the inner digit word's coefficient; in digit form, many large
  base-b digits of ℓ^f·c for odd c < 2^f); (b) **a machine check of the reduction** (as it stands, with the
  consumers of the sparse step among the restated steps); (c) the parts read by nobody (keep two or three names;
  add `choose_cut`); (d) unchanged. One clause: the per-step form of the transfer stays open and is not needed.
  The two routes the item named before ("clustered off-diagonal pairs", "minor arcs … decay bound for the digit
  word's Fourier coefficient") go: the second is refuted as stated, the first is replaced by (a).
- The P13 clause near line 399: the same state in one clause (one open statement, the common-character form,
  Z12.13).
- Nothing public says that a leg on any of these is designed, started or under way.

## 3. `PUBLIC/DEAD-ENDS.md` §3b, `PUBLIC/README.md`, `PUBLIC/RESULTS.md`

- DEAD-ENDS §3b: the sentence near line 440 "the statement the bridge feeds is not shown false" is no longer true:
  rewrite the paragraph so it is true now. Two dead ends to state plainly, with [P]: proving the sparse comparison
  at b = 2ℓ as the package states it (false: Z12.13, the witness in one clause); and the route by decay of the
  middle word's coefficient at 2-adic frequencies (false even for the consumer's class, Z12.13). "What would reopen
  it" becomes: the common-character form (pointer to OPEN item 3). Heading "(Z12.9 to Z12.13)"; file list gains
  the two N9 files.
- README: the conjecture-1 bullet "Beyond the conjecture's family", its bracket: "(why the same proof stops there:
  Z12.9, Z12.10; its sparse comparison is false at b = 2ℓ as stated; on paper existence there is reduced to one
  open statement, a weaker form that the proof's consumer needs: Z12.11 to Z12.13)". No table row changes; 12
  rows, 12 sections.
- RESULTS.md: where it names `Z12/N10-ASSEMBLY.md`: "reduced on paper to one open statement:
  `Z12/N10-ASSEMBLY.md`, with the hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`"; date and time from
  `date -u`. No new result row.
- I added a note at the top of `Z12/N10-ASSEMBLY.md` (the hypothesis of its §0 and §4 is false; pointer to Z12.13):
  leave it as it is.

## 4. `PUBLIC/publish.py`

- After the Z12.12 COPY lines add, with a comment on a line of its own BEFORE the entries ("# Z12.13 (the report,
  its referee's report, the author's folder, the referee's programs and outputs by name; not toyA.out, a failed
  run's message; not BRIEF-N9*.md)"): the two reports; `("Z12/n9", "Z12/n9")`; and from `Z12/n9-ref/` BY NAME:
  `toy.py`, `toyA1.out`, `toyA2.out`, `toyA3.out`, `kill.py`, `kill_10_3.out`, `kill_10_4.out`, `kill_14_3.out`,
  `kill_6_4.out`. NOT `Z12/n9-ref/toyA.out` (it holds an absolute path). Add "Z12.13" to the entry list where
  "Z12.12" stands. The file must parse; both `PUSH24/V` exclusions stay; 170 exclusion entries.

## 5. Lint and hand-back

Dry run only; do not push; do not run `sync.sh`. Before the dry run, `git -C ~/projects/niceness-conjectures status
--short | head`: tell me if the working copy is not clean. In the dry-run copy: the two N9 reports, `Z12/n9/` (6
files), `Z12/n9-ref/` (9 named files, no `toyA.out`), the changed `Z12/N10-ASSEMBLY.md`; no `BRIEF*` under Z12, no
`N5-PORT`, no `Z12/n5/`; no AI model name, no login name, no absolute home path in the new files; README 12 rows
and 12 sections; package 1,810. Nothing public gives a reason for not publishing the modified sources or
discusses a licence. Your staging lint under `timeout 120` at nice 19. JOURNAL, LEDGER, the plan's state log and
the status document as usual. Your log: `RECORDER-SCRATCH/clerk-2026-12-27b.md`. Hand back in under 170 words:
what you wrote where, where you departed from this note and why, the lint counts, the big files, anything declined.
