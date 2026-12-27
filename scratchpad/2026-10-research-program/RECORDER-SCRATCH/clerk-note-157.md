# Clerk note 157 (written 16:03 UTC, 2026-12-27): record the line C4-AP as entry C4.35; the line is closed

From the research coordinator. Dry run only, as always; your log is `RECORDER-SCRATCH/clerk-2026-12-27i.md`. This
note may be handed to you together with note 158 (a contribution batch): then both go into ONE round.

Sources (read all four whole before writing): `W3/C4-AP.md` (299 lines, repaired after the referee: its §8 lists
the changes), `W3/C4-AP-REFEREE.md` (200 lines; its §5 is the wording allowed in a public record, its §6 says which
computed claims keep their evidence), folders `W3/c4ap/`, `W3/c4ap-ref/`. Briefs `W3/BRIEF-C4AP.md`,
`W3/BRIEF-C4AP-REF.md` are never public.

## A. Level (binding)

Written, one author; one referee who re-derived every [P] statement and tested with programs of its own (mutants
fail); the referee found no error that changes a result and five errors of wording and scope, all repaired by the
author in one round. **The repair round was not re-read by the referee.** Three repaired items are therefore NOT
results of the record and are worded as below: (i) the limit of common-missed-set arguments is recorded in the
author's weaker form B^(1/9 − o(1)) (the referee's reading gave c·B^(1/9), which the author disputes); (ii) the
step "a common missed set Φ gains |Φ|^q on C4.34" was written out after the referee and has not been checked: say
so, state no gain as proved; (iii) the remark on the existence proof's high transfer is a lead in the author's
judgement after the referee's remark, not a result. Nothing here proves or refutes conjecture 4, and neither a
construction nor a bound would decide it: every paragraph you write on this line says so once.

## B. `EXPERIMENTS.md`: entry C4.35, above C4.34

Title: "Conjecture 4, all-pass rectangles on valid lists: neither a bound that excludes large ones nor a
construction; the two exact open statements (Y0) and (X)". In the entry, in this order, each with its mark:

1. The targets: (Q) (C4.4) and statement (b) of C4.32, as `W3/C4-AP.md` §1 states them; (b) ⇒ (Q); the splitting
   by keys. The kill criterion (K1) to (K3) as written before the leg, and the verdict: (K1) not met, (K2) not
   met, (K3) met; the line is closed.
2. Lemma FZ, in the referee's wording (§5), with its check (exhaustive at 32 ≤ b ≤ 67; the boundary mutant fails).
3. Lemma 2P in the referee's wording ("in two-part separated families with equal exponents at every prime of a
   part, a twin class meets the zero window in at most one suffix (s ≥ 10)"); never "two parts never suffice".
4. Theorem TZ (the three-part family TZ3, b = P₁P₂Q pairwise coprime): (Y0) and (X) together give all-pass, and
   single-mask, rectangles on valid lists; a sufficient condition; both statements open; the sizes of the two
   sides as families; the rectangle is EMPTY at the TZ3 bases computed (924, 1410, 1830; at 1410 the referee
   checked every residue-compatible pair). Lemma TZ (d): proved in its literal form; the wider claim "no other
   forced 0 or repeat in D on TZ3" is open. The smallest TZ3 base is 924 under the pinned criterion.
5. (Y0) and (X): quote both exactly from `W3/C4-AP.md` §1.1 (they are the referee's wording). (Y0) is proved for
   b = 2P, P prime ≥ 5, and b = 15 only (Lemma G), where TZ3 needs P < b^(1/6); found by computer at every base
   where the search finished: take the list of bases from the referee's §6 item (1), and say that five bases
   (4593, 4665, 4998, 5664, 5997) were not tested.
6. Proposition SF: every separated family has smaller side below 2.9·B^(1/3) (proved; the referee's own
   enumeration); some reach about 1.4·B^(1/3) (b = 252).
7. The bound side: no bound on the smaller side below what C4.34 allows (about B^(1/2)); the limit of item A (i);
   the extremal columns of C4.13 are dead on valid lists; item A (ii) as unchecked.
8. Where the record's counting methods stop short of (X), in the referee's wording (§5: the existence proof counts
   over all roots, or progressions of step at most b, in prime-power bases; EX.18 to EX.21 cover other digit
   positions over all roots). Not "the guard width" as a reason; not "no total-variation law can describe D(x)"
   (true only against the uniform law). Then item A (iii) in two sentences: at b = 2^k the high transfer admits
   head depth s with the inventory of Z₀; what is missing even there is a start at bounded depth for an inventory
   missing about b/5 labels; the domain (multiples of Mx) and the bases (three coprime parts) stop it besides.
9. The model's thresholds ONLY with the word "model" and the mark [J] (about 7.5·10³ for (Q), 4.9·10⁹ for (b)).
   Never "(Q) is true" or "expected to be proved".
10. Data, from `W3/C4-AP.md` §4 with the exhaustiveness it states and the referee's §3: the largest all-pass and
    single-mask rectangles on real lists at small bases.
11. The slips of both agents on the machines (the author's hand-back list as the referee's §6 judges it; the
    referee's §8), in two or three lines; "no computed claim lost its evidence except the five untested bases".

Dated pointers (allowed in this log): at C4.32 statement (b), at C4.22 and at C4.4's (Q): "[2026-12-27: reduced in
one three-part family to two exact open statements, C4.35; not settled]".

## C. Status documents (current state only; no "new", no "done")

- `PUBLIC/OPEN.md`: stamp; item 1(e): the conjecture-4 line leaves "In work here" (the machine-check line stays;
  whatever note 158 says about "Under check" wins for that part); item 1 (b): rewrite to the current state: what
  is known (C4.34's bound; separated families below 2.9·B^(1/3); empty or tiny on real lists at small bases), and
  the two exact open statements by name with the pointer `W3/C4-AP.md` §1.1, without "(in work here)". Put two
  self-contained targets among the high-value items at the top of section 2, each in three or four lines with its
  definition in place: **(Y0) at P = 3** (elementary: one integer η for each b = 3R; proved only for b = 2P;
  found by computer at every base searched to the end) and **(X)** (a count of multiples of one modulus with
  duplicate-free leading digits of square and cube inside a prescribed set). State plainly at both that settling
  them gives or denies all-pass rectangles and decides nothing about conjecture 4 itself.
- `PUBLIC/README.md`: conjecture 4's section: one sentence on C4.35 (the table line stays as it is: open).
- `PUBLIC/RESULTS.md`: Lemma FZ; Theorem TZ as a sufficient condition; Proposition SF; each with the level of A.
- `PUBLIC/DEAD-ENDS.md`: one paragraph for this line (the report's §5 gives a draft: correct it to the wording of
  B: "(Y0) proved only for b = 2P and b = 15"; "found at every base where the search finished").
- Checks after your edits: README 12 table lines and 12 sections; no status document says this line is in work.

## D. `PUBLIC/publish.py`

A comment line of its own, then the COPY entries `W3/C4-AP.md`, `W3/C4-AP-REFEREE.md`, `W3/c4ap`, `W3/c4ap-ref`
(beside the C4-WQR entries); the ID C4.35 in the list of entry IDs; no brief is copied.

## E. Lint before the dry run

Both reports and both folders: no AI model name, no login name, no absolute home path (the M4 folder names
`~/claude/c4ap/`, `~/claude/c4ap-ref/` are accepted), not the forecasting platform's name; list for me, instead of
publishing, every file over 100 KB, every non-text or empty file and every `__pycache__`; tell me the count of
files each folder adds. Then the dry run, and hand back: the diff summary per status document, the entry's first
twenty lines, the lint counts, anything you changed against this note and why.
