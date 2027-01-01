# Clerk note 186 (2027-01-01, after round 185): entry Z12.21: at b = 2ℓ the sparse comparison for one common character, the open statement of Z12.13, is proved on paper at the budget the proof's consumer needs (our own line S2L); nothing about existence at b = 2ℓ

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-01). Sources (read them whole before writing): `Z12/S2L-A2-MINOR.md`
(351 lines, repaired), `Z12/S2L-A1-MAJOR.md` (406, repaired twice), `Z12/S2L-A1-REFEREE.md` (173),
`Z12/S2L-A2-REFEREE-A.md` (231, with its addendum), `Z12/S2L-A2-REFEREE-B.md` (242), `Z12/S2L-R1-CONSUMER.md`
(128), the consultation's log `ADVISOR/2027-01-01-s2l.md` (135); the entries Z12.12, Z12.13, Z12.14, Z12.19,
Z12.20 and the entry that records `DAN12/C10U/PROOF.md` (for its ID and level words); item 3 of the high-value
list and 1(e) in `PUBLIC/OPEN.md`; `PUBLIC/DEAD-ENDS.md` near its line 463; `PUBLIC/RESULTS.md` near its lines 150
to 170. For the form of an own-research entry with an outside model's lead and one or two referees, follow
Z12.13, Z12.14, Z12.15 and EX.14. Where this note and a report differ, follow the report and say so in your
hand-back. Round 185 (C4.92 to C4.96) is published; the public repository is at `c4dce485`; `PUBLIC/OPEN.md` was
edited by the coordinator at 06:53 UTC (1(e): pull request 324 and claim 325): read it fresh. `JOURNAL.md` has
the head entry "2027-01-01: daily cycle 53" with several bullets of the coordinator and yours of round 185.

**The entry number.** ONE entry, Z12.21, at the top of the Z12 entries (above Z12.20).

## The facts

**The statement (Theorem 20′ of `Z12/S2L-A2-MINOR.md` §2.1; both referees of that report: stands as stated).**
F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 mod 5}. Let C₀ ≥ 10⁸, 0 < η ≤ 1/20, 0 < κ < 5/32, κ′ = (κ + 5/32)/2,
ε = min(5/32 − κ′, 1/10), 0 < ρ ≤ min(2·10⁻⁶η, εη/8). For every b in F₂ that satisfies the conditions (b1) to
(b12) of the report (all b beyond a threshold b₀(C₀, η, κ, ρ)), and every test F whose masks off a set T of at
most ρb positions are phased characters (a different one at each position is allowed; on T arbitrary masks of
modulus at most 1): |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b), where D is the proof's sparse-comparison functional
(the difference between the band average of the test and its model with denominators coprime to b and at most
H = ⌊e^(C₀b)⌋), G = ⌊3η⌊(b+3)/5⌋⌋ the guard. Hence |D(F)| ≤ e^(−c₁b) for every c₁ < (0.6κη − ρ/2)·ln 2 and large
b. The class contains the one of Z12.13 ("CommonSparse": ONE common phased character off T).

**Why this is the open statement of Z12.13, at another budget.** Z12.13 posed the comparison for one common
character at the budget of the Lean statement (e^(−100b); our notes said any c₁ > ln 3). A reading of the
proof's consumer (`Z12/S2L-R1-CONSUMER.md`, one reader; the arithmetic re-checked by both referees of the second
report, the consumer's derivation itself read only) found that the consumer needs it only at a budget e^(−c₁b)
with c₁ > H(ρ/2) + (ρ/2)·ln 2 (natural entropy; the proof's split at ρ/2): the larger budget came from bounding
all 3^b branches at once. The rate of Theorem 20′ meets that for every η at some ρ in its range (at η = 1/20,
κ = 1/8, ρ = 10⁻⁷: 9.3·10⁻⁷ against 2.6·10⁻³). **Limit:** the consumer's lemmas (`near_bound`, `common_of_split`,
`common_of_character` and their callers) are stated in Lean at the larger budget; their restatement with a
budget parameter is NOT written, in Lean or on paper. So the record says "at the budget the consumer needs, by
one reading", never "the consumer's hypothesis is discharged".

**The proof, in one paragraph** (for the entry's body; details from the reports). The full-word Fourier
expansion of D is exact (Lemma 1) and is split by the boxes of Lemma 2 (rational pairs of denominator at most
B = b^(G/1000), offsets at most B) into four disjoint pieces. (1) Cleared boxes (odd part q ≤ H, dyadic depth
d ≤ G − w): the model reproduces the test's coefficient, contribution at most b^(−G/2) (Lemma 4). (2) Case A
(q > H): at most e^(−100b) + 2e^(−101b) (Corollary 3A, with the condition (b5′)). (3) Case B (q ≤ H, d > G − w, the
primitive dyadic levels): at most C·b⁴·2^(|T|/2)·2^(−κ′G) (Theorem 3), from complete cubic sums with exponent 1/4
(Lemma 9; the exponent 1/2 is false, by computation), a two-lift lemma for the dyadic fibres (Lemma 11) and a
short-block envelope (Lemma 13), with the sums over the bottom residues and over the offsets taken before any
absolute value. (4) Minor arcs: a class sum above |J|/(bτ), τ = b^(G/(2·10⁵)), puts the frequency in a box
(Lemma W: from the program's explicit inverse theorem for the top coefficient, Theorem A of
`DAN12/C10U/PROOF.md` at d = 3 and d = 2, with the passage to the pair of coefficients written out; lcd at most
2^374·b³·τ^74, offsets at most 2^919·b⁴·τ^182 ≤ B); the ℓ¹ masses are at most (4 + ln b)^(b−|T|)·b^|T| for the test
and H⁴ times that for the model (Lemmas P, Q); so the minor part is at most e^(−101b) when ρ < 2.95·10⁻⁶η
(Theorem M). Also new: at b in F₂ the admissible roots lie in ONE band (Lemma B; the record had "at most two").
The conditions (b1) to (b12) hold jointly for all large b at the consumer's C₀ = 100000001; the balance (b11)
binds: ln b from about 8·10¹⁵ (η = 1/20), 4·10¹⁶ (1/100), 4·10¹⁷ (1/1000) on (grid values of the author and of
referee A; a closed form of referee A and B gives 8.0·10¹⁵ at 1/20). The constant C of Theorem 3 has ln C < 5·10¹³.

**Origin (say it as it is).** The route (full-word major and minor arcs, clearing by the guard, complete cubic
sums, the dyadic-lift lemma) was sketched by an outside model in a consultation of 2027-01-01 (two turns,
$1.507; `ADVISOR/2027-01-01-s2l.md` with the prompt, the two answers and the liaison's tests). The sketch was a
lead and is not evidence. The written proof is ours: it corrects the sketch's short-block envelope (the factor
is b^(ε_b+δ)(8Q²2^d)^(ε_b+δ), not a constant times (Q2^d)^(1/100)), supplies the vanishing alternative in the
complete sums, makes the order of summation explicit, replaces the sketch's minor-arc route by Theorem A with
explicit exponents, adds the single band and the model's ℓ¹ mass, and improves the rate from the sketch's 1/10
to every κ < 5/32. The consultation's other item, a reduction (the comparison at any budget above about
0.3η·ln 2 + ρ/(2e) would imply a positive-density worst-case digit statement), is a lead: its two identities were
verified exactly by the liaison and the construction read once; it is NOT refereed; it is consistent with
Theorem 20′, whose rate is below that line. One clause in the entry, with those words.

**Who checked what (times UTC, 2027-01-01).** Reading of the consumer: done 07:00 (one reader, about 4 minutes).
Author leg 1 (major arcs): 07:03 to 07:31. Referee of the major arcs, from the foundations, own derivations
written before the proofs were read, own programs: 07:37 to 07:55. Author leg 2 (repairs of leg 1's report, the
minor arcs, the assembly): 07:58 to 08:21. Two referees of the second report, 08:24 to 08:37: A (the referee of
the first report, resumed; line by line, its own passage from the top coefficient to the pair written first,
matching step for step) and B (fresh; the whole chain read as one proof, Theorem A's proof read for d ≤ 3 with
the constants, its own partition test at a configuration the author did not use). Addendum of referee A and the
second repairs: 08:39 to 08:41.
- **Major arcs (one referee):** Lemmas 1 to 3 and 5 to 13, Steps 0 to 5 and the identification of D with the
  Lean functional: proved as stated. Theorem 3, Corollary 3A, Lemma 4: proved with corrections to the list of
  large-b conditions; no false step and no gap in Case B. Its corrections: C1, a condition of the author's list,
  (3 + ln(2B+2))² ≤ b², is false for every b with ln b above about 1667/η and cannot hold with another condition
  once C₀ is above about 250, so the threshold as first printed did not exist at the consumer's constant; with
  ≤ b³ the bound is unchanged; C3, one more large-b condition for Lemma 4; C4, two harmless constants.
- **Minor arcs and assembly (two referees):** both: Theorem 20′ stands as stated; every lemma proved as stated.
  **One gap in the proof, found by referee B (its C1):** in Case A the errors of two steps were bounded only at
  the level 2^(−G), far above the claimed e^(−100b) (the first referee's check of the Case-A counts had missed
  it, and referee A's first verdict on the assembly was "proved as stated"); the existing balance condition
  implies the needed bounds ((b5′)), so the statement, the range of ρ and the list of conditions are unchanged.
  Referee A, asked, confirmed the gap and the repair in an addendum and withdrew its verdict on that row.
- **Repairs:** both reports repaired by the second author exactly as the referees state (the coordinator read
  every diff); before-repairs copies kept (not published).
- **Computations** (all on the program's compute machine or in seconds; none tests the asymptotic constants):
  the partition identity (D computed directly against the sum of the four pieces, every frequency in exactly
  one box) by the author (24 tests, b = 10, 14; agreement to 4·10⁻¹²) and independently by referee B (36 cases,
  b = 22; to 1.7·10⁻¹⁵); complete cubic sums exhaustively (max |S|·p^(k/4) = 1.554 against 2.2); the ℓ¹ masses
  (at most 0.022 of the bound); Lemma B exactly at every b in F₂ up to 1000 (referee A) and from 729 to 1400
  (referee B): its part (iii) needs b ≥ 729, which is among the conditions; Lemma W's identities on exact
  rationals; the thresholds in 50- and 60-digit arithmetic. Mutants: the economy in the quadratic step of Lemma W
  is needed (without it the exponent is 236 against an available 200); the phased hypothesis is needed in
  Lemmas 11, 12 and Q; both orders of summation are needed.

**Limits (each must be in the entry, first).** On paper only; NOT in Lean; read by no person; every reader an
AI agent of this program. The major arcs have one referee; the minor arcs and the assembly two. Theorem A is
cited (on paper, read by AI readers only; in this round its proof was re-read for d ≤ 3 by referee B only).
Asymptotic: the threshold is beyond any computation (ln b of order 10¹⁶ at η = 1/20) and is not evaluated
beyond its order. The proofs of the first report's lemmas were not re-read in the second round beyond the
interfaces. The consumer's restatement is not written. **NOTHING about the existence of nice numbers at b = 2ℓ
is proved or claimed.** The per-position form stays false at the Lean statement's budget (Z12.13); at the
rate 2^(−κG) it is true (this entry), and a witness through the cube shows it cannot beat 2^(−(G+4)/3) (the
identity proved, the transfer of Z12.13's argument read only).

## What to write where

- `EXPERIMENTS.md`: the entry Z12.21 above Z12.20. Heading in the style of Z12.13 to Z12.15, limits inside the
  heading: "ours, on a route sketched by an outside model; proved on paper; the major arcs refereed once, the
  minor arcs and the assembly twice, each referee with its own derivations and programs; one gap in the proof
  found and closed; repaired; NOT in Lean; read by no person; the consumer's restatement not written; NOTHING
  about the existence of nice numbers at b = 2ℓ is proved", then the date, the leg times and the files. Body:
  the statement; why it is the open statement at another budget; the proof in one paragraph; origin; who
  checked what; computations; limits; files. Dated pointers, one clause each, at: Z12.13 (its open form is now
  proved on paper at the budget the consumer needs, Z12.21; existence is not), Z12.14 (the statement is reached
  by another route, Z12.21; the route through the package's rows stays blocked and the digit statement stays
  open), Z12.12 (its hypothesis as re-based by Z12.13 is proved on paper at the consumer's budget, Z12.21; the
  consumer's restatement is not written; nothing about existence), and at the entry of `DAN12/C10U/PROOF.md`
  (its Theorem A is used at d = 2, 3 in Z12.21).
- `PUBLIC/OPEN.md`, in place, lengths as now (at most eight lines more in all): stamp by `date -u`. 1(e): "In
  work here: nothing." becomes "In work here: a reading of what existence at b = 2ℓ still needs after Z12.21."
  and the sentence "why the same proof stops at bases that are not prime powers is recorded as Z12.9 to Z12.14"
  gets the clause "; at b = 2ℓ the proof's sparse comparison for one common character is proved on paper at the
  budget its consumer needs (Z12.21; nothing about existence)". Item 3 of the high-value list: "(written out in
  Z12.13), which is open and not shown false. So on paper existence at these bases follows from that one
  statement (…; nothing about existence is proved)" becomes true in place: the common-character form is proved
  on paper at the budget the consumer needs (Z12.21: rate 2^(−κG), κ < 5/32, for ρ ≤ 2·10⁻⁶η; AI referees; not in
  Lean), the consumer's lemmas are stated in Lean at a larger budget and their restatement is not written, so
  nothing about existence is proved. Target (a) becomes "(a) **from the sparse comparison to existence at
  b = 2ℓ**": restate the consumer (`near_bound` and its callers) with a budget parameter, on paper with a referee
  or in Lean, and check that nothing else on the path needs more (in work here: the reading); a reading of
  Z12.21 by a person, or Lean; at the Lean statement's own budget the comparison stays out of reach and the route
  through the package's rows stays blocked (Z12.14); keep the digit statement as "a target of its own" with its
  present wording. Targets (b), (c), (d) as they are, except sentences that say the clearing at b = 2ℓ has no
  proof of any kind: make them true in place ("on paper, Z12.21, at the consumer's budget"). The paragraph
  "Next, existence of nice numbers beyond prime powers" stays (existence at b = 2ℓ is still open); one clause
  with the pointer to Z12.21 if it fits in the line. Search for every other sentence that says the
  common-character comparison is open, and make it true in place, with the limits.
- `PUBLIC/DEAD-ENDS.md` (the item on generalising the Lean existence proof in place to b = 2ℓ): the dead end
  stays; its last sentences ("Everything else on the path …", "What would reopen it: …") become true in place:
  the common-character form is now proved on paper by another route, full-word major and minor arcs (Z12.21);
  the five listed routes stay closed or blocked as written.
- `PUBLIC/RESULTS.md`: where it lists existence beyond prime powers and says what is not covered, one item or
  clause for Z12.21 at its level words; nothing that reads as existence at b = 2ℓ.
- `PUBLIC/README.md`: "Last update" by `date -u`; a count only if a count there includes the Z12 entries; the
  12-line table unchanged (row 1 says nothing about b = 2ℓ and stays); 12/12 after.
- `PUBLIC/publish.py`: (1) in the allow-list of `Z12/` files, a comment on a line of its own BEFORE the entries,
  "# Z12.21 (the reading of the consumer, the two reports, the three referee reports, the authors' and the
  referees' folders; not the before-repairs copies, not BRIEF-S2L-*.md, not S2L-C1-CHAIN.md)", then the entries:
  `Z12/S2L-R1-CONSUMER.md`, `Z12/S2L-A1-MAJOR.md`, `Z12/s2l-a1`, `Z12/S2L-A1-REFEREE.md`, `Z12/s2l-a1-ref`,
  `Z12/S2L-A2-MINOR.md`, `Z12/s2l-a2`, `Z12/S2L-A2-REFEREE-A.md`, `Z12/s2l-a2-refA`, `Z12/S2L-A2-REFEREE-B.md`,
  `Z12/s2l-a2-refB`; (2) in `EXCLUDE_PREFIXES`, a comment on a line of its own and then
  `"Z12/s2l-a1/S2L-A1-MAJOR.before-repairs"`, `"Z12/s2l-a2/S2L-A2-MINOR.before-repairs"`; (3) the consultation's
  files by the existing mechanism and precedent (the list of `ADVISOR/` names and the tests folders):
  `2027-01-01-s2l.md`, `2027-01-01-s2l.prompt.txt`, `2027-01-01-s2l.reply2.txt`, `2027-01-01-s2l.astra63-1.txt`,
  `2027-01-01-s2l.astra63-2.txt`, and the folder `ADVISOR/2027-01-01-s2l-tests`; not the hidden `.reply-*.json`
  files; (4) the ID Z12.21. Nothing else. Check in the staging tree that no BRIEF file, no before-repairs copy,
  no empty file and no file above 100 kB comes with these lines, and that every file is text.
- LEDGER (`| DAN12 |` row: the clause on existence beyond prime powers made true: at b = 2ℓ the sparse
  comparison for one common character proved on paper at the consumer's budget (Z12.21), the consumer's
  restatement not written, existence there open; in work here: the reading), JOURNAL (one bullet, dated and
  timed by `date -u`, under the head entry "2027-01-01: daily cycle 53", after the bullets already there; no new
  head entry), the document of record.

## Rules for this round (as always, and)

- No model name in a published file (the consultation's file names and "an outside model" as in earlier
  entries); no login name, home path, brief name or leg name ("the first author leg", "referee A", "referee B",
  "the referee of the major arcs" are the names); no name of another project; nothing that names a file
  beginning `Z12/N13`; nothing about any stop of an agent.
- Level words for Z12.21, every time it is mentioned anywhere: "proved on paper; refereed by AI referees (the
  major arcs once, the minor arcs and the assembly twice); not in Lean". Every sentence that mentions it in
  connection with nice numbers says that nothing about existence at b = 2ℓ is proved. No sentence says: that the
  consumer's hypothesis is discharged, that the Lean statement (`BridgeInput`, `SparseEstimate`) holds at
  b = 2ℓ (it is false there, Z12.13), that existence at b = 2ℓ follows, is proved or is conditional on nothing
  else, that anything of this is in Lean, that Theorem A is in Lean, that a threshold is effective or evaluated,
  or that a person has read it. The outside model's sketch is "a lead", its reduction "a lead, not refereed".
  Conjecture 4 is not touched (still OPEN; its wording rules as before). The conjecture-12 package is not
  touched.
- Before-copies in `RECORDER-SCRATCH/before-2027-01-01/` with the suffix `.r186`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this
  note; the dry run's list of changed and added paths; lint results.
