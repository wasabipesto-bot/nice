# Clerk note 187 (2027-01-01, after round 186): entry Z12.22: at b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) every sufficiently large base has a nice number, as a Lean theorem with two named hypotheses (audited), each hypothesis proved on paper and refereed by AI referees; and second referees for Z12.11 and for the major arcs of Z12.21

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-01). Sources (read them whole before writing):
`Z12/AUDIT-E2L.md` (200 lines; the audit of the Lean increment), `Z12/S2L-E1-EXISTENCE.md` (266 lines, repaired,
with a dated note of the coordinator at its head), `Z12/S2L-E1-REFEREE.md` (201), `Z12/N8-REFEREE-2.md` (202),
`Z12/S2L-A1-REFEREE-2.md` (181), the last section of `Z12/S2L-A1-MAJOR.md` (its repairs list, third round) and
§10 of `Z12/N8-LOW-TRANSFER.md` (added by the coordinator); the entries Z12.21, Z12.20, Z12.19, Z12.13, Z12.12,
Z12.11, Z12.10, Z12.9; in `PUBLIC/OPEN.md`: the paragraph at the head that mentions Z12.21 (near line 32), 3(d)
with (d2) (near line 742), item 3 of the high-value list with its targets (near lines 790 to 825) and the line near
991; `PUBLIC/DEAD-ENDS.md` near its line 480; `PUBLIC/RESULTS.md` near its line 172; the bullet of
`PUBLIC/README.md` near its line 69; the `| DAN12 |` row of `LEDGER.md`. For the form of an entry "in Lean with
an audit" follow Z12.19 and Z12.20; for the paper parts follow Z12.21. Where this note and a report differ, follow
the report and say so in your hand-back. Round 186 (Z12.21) is published; the public repository is at `ec48bbf2`;
the coordinator edited `PUBLIC/OPEN.md`, `PUBLIC/DEAD-ENDS.md`, `PUBLIC/README.md`, `PUBLIC/RESULTS.md` and the
entries Z12.21 and Z12.12 after your round 186 (the phrase "the consumer's restatement in work and not refereed"):
read them fresh.

**The entry number.** ONE new entry, Z12.22, at the top of the Z12 entries (above Z12.21).

## The facts

**The statement, as Lean prints it** (`Z12/AUDIT-E2L.md` §B; the auditor's own check file):
`every_large_base_F2 : CommonField F2 → Low.LowTransferBound F2 → ∃ B, ∀ b ∈ F2, B ≤ b → ∃ n, Nice b n` and
`many_nice_F2` with the same two hypotheses and the conclusion `11 * mainTerm b ≤ 25 * (niceList b).length`.
F2 = {b = 2ℓ : ℓ an odd prime, ℓ % 5 ≠ 3, b ≥ 8} (the auditor's `F2_iff`; members 10, 14, 22, 38, …; not covered:
ℓ ≡ 3 mod 5, where b ≡ 1 mod 5). In words: IF (H1) and (H2) hold THEN there is a B such that every b = 2ℓ in F2
with b ≥ B has a nice number, and the number of nice numbers is at least 11/25 of the main term
|A_b|·(b−1)·b!/b^b.

**The two hypotheses.**
- (H1) `CommonField F2`: for the proof's constant C₀ = 100000001 and every η in (0, 1/20] there are ρ in (0, 1]
  and c₁ > (ρ/2)·ln(2/ρ) + ρ and a threshold N such that for every b in F2, b ≥ N, every test whose masks are
  bounded by 1 and equal ONE common phased character off a set of at most ρb positions has |D| ≤ e^(−c₁b), D the
  proof's sparse-comparison functional. **On paper:** this follows from Theorem 20′ of Z12.21 with κ = 1/8 and
  ρ = 10⁻⁶η² (`Z12/S2L-E1-EXISTENCE.md` Part 2; refereed once, `Z12/S2L-E1-REFEREE.md` §2, and that referee proved,
  from the form of each of the twelve large-b conditions of Theorem 20′, that they hold for all large b at every
  η, §3). The auditor compared the printed Lean statement with the paper's field quantifier for quantifier: it is
  that field and asks nothing more. One link is a reading of definitions on paper and not a formal check: that
  the compiled functional is the D of Theorem 20′ (read by the first referee of the major arcs and by the referee
  of the existence report).
- (H2) `Low.LowTransferBound F2`: the conclusion of Theorem N8 of Z12.11 (the weighted low-to-high drift is at
  most 2|A_b|/1000 under the compiled high law and the start estimate at depths 974 to 1152; N8 proves
  10⁻¹⁰|A_b|, about 1.1·10⁻¹²|A_b| by the second referee, for b = 2ℓ ≥ 2^8192). **On paper:** Theorem N8, now
  refereed twice (below). The auditor: Theorem N8 as stated implies the printed Lean statement, which asks nothing
  beyond it.

**What Lean proves, and what it does not.** Two new leaf modules on the family tree at its audited head (commit
`984c6ba`, the head of Z12.19 and Z12.20): 566 lines, 7 definitions and 24 theorems, no existing module changed.
They (i) restate the proof's consumer of the sparse comparison with a budget parameter (the near bound with the
weight Σ_(|S| ≤ σb) 2^|S| ≤ e^((σ ln(1/σ)+2σ)b)), so that the common-character comparison at a rate c₁ above that
entropy term suffices; (ii) restate the exterior step so that it takes the drift bound (H2) as a hypothesis in
place of the transfer-rate predicate (which is false at every b = 2ℓ at every rate, `Z12/S2L-E1-EXISTENCE.md`
Proposition 4.1, checked by brute force at small bases by author and referee; the compiled lemma that derives
(H2) from that predicate is a check of the shape only); (iii) supply the start estimate at depths 974 to 1152 at
b = 2ℓ ≥ 2^1080 from the compiled start lemma at q = ℓ; (iv) assemble with the band and upper sites, which the
tree proves for every family. **Not in Lean:** (H1), (H2), Theorem 20′, Theorem N8, Proposition TV, Theorem A.
**The Lean theorem is an implication; existence at b = 2ℓ is NOT proved in Lean.**

**The audit** (`Z12/AUDIT-E2L.md`, evidence `Z12/audit-e2l/`; one fresh agent that took no part in the work;
verdict ACCEPTED WITH RESERVATIONS (conditional theorems); no finding of the first rank). Base: the second family
audit's own build of the head, verified against the commit (tree `ecea8c00`). Both modules recompiled there
(42 s, 8 s; no `sorry`; none of 30-odd escape hatches; no `set_option`). Axioms of both targets and of the 20
helpers: propext, Classical.choice, Quot.sound. Second kernel (nanoda): "Checked 60058 declarations with no
errors". The closure of the targets' TYPES holds only `Nice`, `niceList`, `mainTerm`, the family and the two
hypotheses. Census of the full dependency closures (58,643 and 58,637 constants): no prime-power family, none of
the old bridge predicates, none of the transfer-rate predicate (positive controls flag as they must). Both
hypotheses are used by the proof terms. Regression: the prime-power theorem re-derived through the restated
chain compiles. Two findings of low rank: E2L-1 (two unused hypotheses in one helper), E2L-2 (the shape lemma
does not supply (H2) at F2). Its reservations: conditional (if a hypothesis were false the theorems would hold
vacuously); the identification of the functional is on paper; no threshold is a number; existence only; the
proofs were checked by machine and read by nobody; the sources are not published.

**Kill criteria of the plan line (all four not fired).** K11 (an interface mismatch or a false step in the
restated consumer): none; the first reading's explicit ρ = min(2·10⁻⁶η, η/512) fails the entropy condition for η
below about 10^(−22 570), found by the author of the existence report and corrected to ρ = 10⁻⁶η² before any
record. K12 (a gap in N8 at the second referee): none. K13 (a defect in Theorem 20′'s major arcs at the second
referee): none. K14 (compile, axioms, `sorry`, the prime-power field in the closure): none.

**Who checked what (times UTC, 2027-01-01).** A first reading of the chain from Z12.21 to existence (one reader,
08:42 to 08:50; not published; superseded by the existence report; it supplied draft statements). Existence
report, author: 08:57 to 09:06; its referee (fresh; own derivations; own computations: the rate arithmetic in
60-digit decimals down to η = 10^(−10⁶), the weight lemma on 1,200 cases, Proposition 4.1 by brute force at
b = 34, 38, 58, 62 and exhaustively at 6, 10, 14): 09:08 to 09:17; every item proved as stated, two wording
corrections; repairs 09:18 to 09:19 (the coordinator read the diff). Second referee of Theorem N8 (fresh; its plan
written before the proofs were read; own programs; mutants: v₂(b) = 1 and a large odd prime ≥ 5 are what the
proof needs, it fails at b = 12, 16, 20 and at ℓ = 3): 08:57 to 09:08; N8 stands as stated, four corrections of
presentation (now §10 of `Z12/N8-LOW-TRANSFER.md`, added by the coordinator from the report). Second full referee
of the major arcs (fresh; independent of the author and the three earlier referees; it opened the earlier referee
reports only after its own was written): 09:02 to 09:19; Theorem 3 and Corollary 3A stand as stated at the
parameters of Theorem 20′; six corrections in proofs only (Lemma 9(i)'s printed inequality in two cases, two
missing factors in Step 4, an unnamed second term in Corollary 3A, two parentheses); third repair round 09:21 to
09:22 (the coordinator read the diff and re-did the arithmetic; no statement and no condition changed). Lean leg
(one builder): 09:08 to 09:21. Audit: 09:21 to 09:36.

**Limits (each must be in the entry, first).** A Lean theorem WITH TWO HYPOTHESES that are NOT in Lean. Each
hypothesis is proved on paper only, by AI agents of this program, refereed by AI referees only; no person has
read any of the paper parts, and the Lean proofs were read by nobody (machine-checked, two kernels). The paper
parts rest further on Theorem A of `DAN12/C10U/PROOF.md` (for Theorem 20′) and on Proposition TV (for N8), both
on paper and read by AI readers only. The link "the compiled functional is the D of Theorem 20′" is a reading on
paper. The passage from Theorem 20′ to (H1) has one referee. No threshold: B is not a number (it depends on an
existential constant of the compiled mixing lemma; the paper threshold of Theorem 20′ alone has ln b of order
10¹⁶ at η = 1/20); nothing follows at any base one can compute with; existence and a count only, no nice number
is constructed. Bases 2ℓ with ℓ ≡ 3 mod 5 are outside (b ≡ 1 mod 5). The Lean sources of the two modules are not
published (as for Z12.19 and Z12.20: they stand on the outside package's text); printed statements, the audit and
its evidence are.

## What to write where

- `EXPERIMENTS.md`: the entry Z12.22 above Z12.21. Heading in the style of Z12.19/Z12.20, limits inside the
  heading: "At b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) every sufficiently large base has a nice number, with at least
  11/25 of the main term: a Lean theorem with two named hypotheses (audited), each hypothesis proved on paper and
  refereed by AI referees (ours; the first statement here at a family that Z12.20 lists as not covered: a whole
  component, 2, below its constant K; NOT a Lean
  proof of existence: the two hypotheses, Z12.21 and Z12.11, are not in Lean; no person has read the paper parts;
  the Lean proofs read by nobody; no effective threshold)", then the date, the leg times and the files. Body:
  the statement; the two hypotheses; what Lean proves and what it does not; the audit; the kill criteria; who
  checked what; limits; files. Dated pointers, one clause each, at: Z12.21 (used as hypothesis (H1) of Z12.22;
  its major arcs now refereed twice; third repair round, no statement changed), Z12.11 (refereed a second time,
  stands as stated; used as hypothesis (H2) of Z12.22), Z12.12 and Z12.13 (the conditional statement is now a
  Lean theorem with two named hypotheses, Z12.22), Z12.10 (the transfer-rate predicate is false at every b = 2ℓ at
  every rate, by a proposition on paper with brute-force checks at small bases, Z12.22; the exterior step is
  restated in Lean to take the weighted bound as a hypothesis), Z12.20 and Z12.19 (one clause: a first base
  family with a component below K, b = 2ℓ, is reached conditionally, Z12.22). In Z12.21's heading and body the
  level words become "(the major arcs, the minor arcs and the assembly each refereed twice)" and the phrase "the
  consumer's restatement in work and not refereed" becomes true in place (restated in Lean and audited, Z12.22).
- `PUBLIC/OPEN.md`, in place, lengths about as now: stamp by `date -u`. The head paragraph near line 32: "In work
  here: …" becomes "In work here: nothing." with one clause for Z12.22 at its level words. 3(d)/(d2): b = 2ℓ
  (ℓ ≢ 3 mod 5) is reached conditionally (Z12.22); what (d2) still asks is said truly (the two hypotheses in Lean;
  every other base with a small component). Item 3 of the high-value list: make every sentence true now. Target
  (a) becomes: "(a) **the two hypotheses of Z12.22**: a reading by a person of Z12.21 (with the passage to the
  Lean hypothesis, Part 2 of `Z12/S2L-E1-EXISTENCE.md`) or of Z12.11; or either in Lean (for Z12.21 that needs
  Theorem A of `DAN12/C10U/PROOF.md` at d = 2, 3 first; for Z12.11 Proposition TV); either would raise the level
  of existence at b = 2ℓ. Not in work here; ask in an issue before starting." Add one target in the list's own
  style, as a question and marked "not examined here": which steps of Z12.21, of Z12.11 and of the start lemma use
  that b is exactly 2ℓ (the second referee of Z12.11 found by mutants that its proof needs v₂(b) = 1 and a large
  odd prime factor at least 5), that is, what the next family is (2ℓ with ℓ ≡ 3 mod 5 is excluded for a reason:
  b ≡ 1 mod 5). Keep the digit statement and the other targets with their present wording except sentences that
  are no longer true. The line near 991 likewise. Search for every other sentence that says existence at b = 2ℓ
  is open without qualification, or that the restatement is in work, and make it true in place with the limits.
- `PUBLIC/DEAD-ENDS.md` near line 480: the dead end (generalising the proof in place, with `BridgeInput` and the
  transfer-rate predicate) stays; its closing sentences become true in place: the proof was restated at the two
  places instead (Z12.22), conditional on Z12.21 and Z12.11.
- `PUBLIC/RESULTS.md` near line 172: one item for Z12.22 at its level words, in the place where existence beyond
  prime powers is listed; the Z12.21 clause made true (its major arcs refereed twice; its use in Z12.22).
- `PUBLIC/README.md`: "Last update" by `date -u`; the bullet near line 69 gets one clause for Z12.22 at its level
  words and the stale phrase about the restatement goes; the 12-line table unchanged unless a row states
  something that is now false (say so in the hand-back); 12/12 after.
- `PUBLIC/publish.py`: (1) in the allow-list of `Z12/` files, a comment on a line of its own BEFORE the entries,
  "# Z12.22 (the existence report and its referee, the second referees of Z12.11 and of the major arcs, the audit
  of the Lean increment, their folders; not the before-repairs copy, not BRIEF-*.md, not S2L-C1-CHAIN.md, not
  E2L-LEAN-LOG.md, not Z12/e2l)", then: `Z12/S2L-E1-EXISTENCE.md`, `Z12/s2l-e1`, `Z12/S2L-E1-REFEREE.md`,
  `Z12/s2l-e1-ref`, `Z12/N8-REFEREE-2.md`, `Z12/n8-ref2`, `Z12/S2L-A1-REFEREE-2.md`, `Z12/s2l-a1-ref2`,
  `Z12/AUDIT-E2L.md`, `Z12/audit-e2l`; (2) in `EXCLUDE_PREFIXES`, a comment on a line of its own and then
  `"Z12/s2l-e1/S2L-E1-EXISTENCE.before-repairs"` (the third before-repairs copy of the major arcs is covered by
  the existing prefix: check it in the staging tree); (3) the ID Z12.22. Nothing else. Check in the staging tree
  that no BRIEF file, no before-repairs copy, no `Z12/e2l` file, no `.lean` file other than the auditors' check
  files, no empty file and no file above 100 kB comes with these lines, and that every file is text.
- LEDGER (`| DAN12 |` row: the clause on existence beyond prime powers made true: at b = 2ℓ, ℓ ≢ 3 mod 5, a Lean
  theorem with two named hypotheses (audited), each proved on paper and refereed by AI referees, Z12.22; in work
  here: nothing), JOURNAL (one bullet, dated and timed by `date -u`, under the head entry "2027-01-01: daily
  cycle 53", after the bullets already there; no new head entry), the document of record.

## Rules for this round (as always, and)

- No model name in a published file; no login name, home path, brief name or leg name ("the author of the
  existence report", "its referee", "the second referee of Z12.11", "the second referee of the major arcs", "the
  builder", "the auditor" are the names); no name of another project; nothing that names a file beginning
  `Z12/N13`; nothing about any stop of an agent; the files `Z12/S2L-C1-CHAIN.md`, `Z12/E2L-LEAN-LOG.md` and the
  folder `Z12/e2l` are not named anywhere ("a first reading, not published"; "the builder's record").
- Level words for Z12.22, every time it is mentioned anywhere: "a Lean theorem with two named hypotheses
  (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no person has read
  the paper parts; no effective threshold". A short form where space is tight: "in Lean from two hypotheses that
  are proved on paper only (AI referees)". No sentence says: that existence at b = 2ℓ is proved in Lean, proved
  outright, unconditional, or a theorem without its two hypotheses; that (H1), (H2), Theorem 20′, Theorem N8,
  Proposition TV or Theorem A is in Lean; that the Lean statements `BridgeInput`, `SparseEstimate` or the
  transfer-rate predicate hold at b = 2ℓ (they are false there); any explicit threshold or "effective"; that a
  person has read any of it; that anything holds at a base one can compute with; that conjecture 1 is "now"
  settled by this (conjecture 1's status line does not change). Level words for Z12.21 from now: "proved on
  paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean"; for
  Z12.11: its present words with "refereed twice". Conjecture 4 is not touched (still OPEN; its wording rules as
  before). The conjecture-12 package is not touched.
- Before-copies in `RECORDER-SCRATCH/before-2027-01-01/` with the suffix `.r187`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this
  note; the dry run's list of changed and added paths; lint results.
