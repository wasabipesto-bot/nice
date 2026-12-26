# Clerk note 139 (director, 2026-12-26): (1) a contributed size bound at e = 1 at every base for s ≥ 8 (pull request 166; three readings, all "proved as stated"); (2) our assessment of (Q_S), closed after one leg, with the finding that a yes to (Q) contradicts nothing

Two entries, in this order of weight. Sources are the authority; follow them where my lines differ and tell me where.

## Part 1. Pull request 166 (contributed by Lumen): suggested entry C4.21

Sources: the working copy's `contrib/lumen/column-fibres/` (`NOTES.md`, `Fibres.lean`, `check.py`, `reproduce.sh`);
`contrib-checks/pr166/CHECK-A.md` (189 lines), `CHECK-B.md` (with its completed §5), `CHECK-C.md` (115 lines), folders
`A/`, `B/`, `C/`; the compile `contrib-checks/compile-2026-12-26b/REPORT.md` (written by me from the compiling agent's
returned text, marked so; its logs are real copies this time); `contrib-checks/ASSIGNMENTS-2026-12-26b.md`; the plan
entries of 2026-12-26 from 05:54 UTC on.

- **Title, in substance:** Conjecture 4 at e = 1: the size bound for (W\*) rectangles with at least two columns at
  EVERY base for block lengths s ≥ 8: |X||Y| ≤ 1000·(32/S)·F·b^(1/3)·B for B = b^s ≥ S¹²·b^(19/3), 1 ≤ S ≤ 32,
  F = (3/2)^max(0, ω(b) − 2) (so 32000·F for every b ≥ 2, s ≥ 8, and 1000·F once B ≥ 2⁶⁰·b^(19/3)) (contributed by Lumen;
  pull request 166, issue 165; written; checked three times here: referee A follows the text and recomputes every
  constant exactly, referee B starts from the definition with its own programs, a third reading by the referee of
  our own chain checks every use of our reports; each: PROVED AS STATED; not in Lean (the Lean file holds five
  auxiliary lemmas, compiled here unmodified, exit 0, no warnings, the three standard axioms); NEITHER a proof NOR a
  refutation of conjecture 4).
- **Limits first:** e = 1 and at least two columns only; s ≥ 8 only (nothing for s < 8: at the program's parameters
  that is the pinned bases below 82); the constant grows with the number of distinct prime factors (F is unbounded
  as b grows through bases with many prime factors: uniform only along families of bounded ω, so NOT the uniform
  form C4.5's conditional verdict asks for at every base); the theorem is empty at every size that can be
  enumerated (m ≤ (b − 1)·B always), so it is tested on no data: what was tested is its intermediate statements;
  the cited steps of our M13 to M17 are used inside their hypotheses except the Fejér and trapezoid steps of M16
  §1, whose transfer to the combined phase is stated in one sentence and not written out (the third reading: true;
  referee B recomputed the sum over the grid points); nothing about (MF) in full, the actual lists or conjecture 4.
- **The statement** in the referees' words where they agree (A's and B's record sentences are the same up to
  notation: use one, with every hypothesis: integers b ≥ 2, s ≥ 8; X ⊂ [B, bB), Y ⊂ [0, B); |Y| ≥ 2; each column's
  ⌊(xB + y)³/(bB²)⌋ mod B constant on X).
- **The new steps** (from the reports): §1 the selector: for every prime p of q = bB/G a column with p ∤ u_y/G and
  the weights b/p^(v_p(b)), so that ONE weighted sum of at most ω column differences has gcd with bB exactly
  G = gcd(bB, 3(y − y₀) over Y), caps included (this is the place where the first version of our C4.20 report had a
  false identity; here the cap is built into G and q), estimate (1): m ≤ 20F·r²/√q + 24r and m² ≤ 4096F²·r²·M with
  r = √(bB), all of Y in one class modulo M = G/gcd(3, G); §2 two columns: the grid step and the count of
  simultaneous cube congruences (local fibres at 2, 3 and non-unit targets paid: 3p^(2j) per prime), (2):
  m ≤ 48F·b^(1/3)·B; §3 the assembly (133H, 946H, 576H and three exceptions, all ≤ 1000H). The constants: all
  recomputed exactly by A, 0 failures, closest margins 2π² = 19.74 against 20 and Γ/(4F) ≤ 0.952.
- **What it means inside the line** (the third reading's part (c), in its words where possible): wherever s ≥ 8 it
  supersedes C4.19 and C4.20 (constant 1000 from B ≥ 2⁶⁰·b^(19/3), no ceiling on b, three or more prime factors
  included with 1000·F); at the program's parameters it applies from b = 82 (constant about 17,300) and gives
  1000·F from b = 152; up to 3000 it covers 1,460 of the 1,490 pinned bases with e = 1, 807 of them with constant
  1000; still open: the 30 pinned bases below 82 (claimed: P17, issue 167), a constant free of ω, (MF) in full.
- **Tests** (counts from the three reports and B's completed §5; say exhaustive or not; mutants): A: selector and
  one class at 1.54 million sets, cube counts 54,518 and 888 cases (the bound is attained), two-column classes
  exhaustive at s = 1 for b ≤ 13, s = 2 for b ≤ 7 and (6, 3): 451,667 classes, a mutant fails in 220; B: all pairs at
  (2, 8) and (2, 9), the mutants of the cube rigidity fail on 168 of 168 and 73 of 74 classes, at (30, 2) a
  progression mutant fails 1,040 times and a combined-arc mutant 328 times, the constants of (1) far from binding
  (worst ratio 0.02 and 0.057), and what its §5 adds; C: the pinned count.
- **Lean and the script** (one clause each): what `Fibres.lean` states (selector identity, a unit lift, three real
  inequalities with free variables) and does not state; `check.py` read, not run.
- **Slips** of the text (A's S1 to S5, B's three: PC″ stated for M ≥ 2; a redundant condition; the case b = 2,
  s = 8 left without its conclusion) and the referees' breaches (from the reports).

Dated pointers: C4.20 and C4.19 ("What is open, exactly" and the limits on three prime factors / b ≤ 10⁸ / the
thresholds): "[2026-12-26: for s ≥ 8 superseded by C4.21 (contributed): every base, constant 1000·F from
B ≥ 2⁶⁰·b^(19/3)]", at most two pointers each. C4.17/C4.14 only if they name the missing ranges as open.

## Part 2. Our assessment of (Q_S): suggested entry C4.22 (ours; one author, one referee; closed)

Sources: `W3/C4-QD.md` with its dated notes of 2026-12-26 (files `W3/c4qd/`), `W3/C4-QD-REFEREE.md` (106 lines; files
`W3/c4qd-ref/`), the brief's kill criterion as quoted in the plan entry of 05:54 UTC (the brief itself is not
published).

- **Title, in substance:** Conjecture 4, the refuting side: a yes to (Q) contradicts nothing (the pinned bound pays
  for the output); the counting statement (Q_S) on Proposition F's families: the suffix side is a tree with
  branching P (Lemma D), forced cases at P = 2 and P = 3, exact counts close to the model; a chain of five lemmas
  to (Q_S) of which three are open; the line is CLOSED (ours; written; one author, one referee with its own
  programs; a NEGATIVE result about a route and a correction of our own wording; nothing about the truth of
  conjecture 4; not in Lean).
- **Limits first / the correction:** the pinned statement bounds the cost by C·b^k·(1 + max(|X|, |Y|)^(2−δ) + Z) with
  Z the number of passing pairs (the referee read the pinned Lean statement, lines 116 to 122 of the pinned
  `Statements.lean`): an all-pass rectangle has Z = |X||Y| and the trivial join meets the bound, so (Q) by itself
  decides nothing; (Q) is only a NECESSARY condition for a pointwise reduction from Orthogonal Vectors (Lemma R);
  a refutation needs the Orthogonal Vectors conjecture and a sampler (Proposition E with Theorem I, C4.5). **The
  director's brief for this leg and one line of `PUBLIC/OPEN.md` (the high-value block, 02:15 to 06:13 UTC on
  2026-12-26) said that (Q) would decide the conjecture: that was wrong, and is corrected (published `60609bb9`).**
- **Proved [P], refereed:** Lemma D; (D1) with the hypothesis P prime, P ∤ 6 (the referee's repair; false as first
  written at P = 2, 3); (D2) P = 2 forces a repeat in every E(y), so Y_Z is empty; (D3) P = 3 forces y ≡ 2 (mod 3)
  and leaves the cube labels without a free digit; Lemma BL; Lemma X2 (e = 0, s even; a real test only at
  b = 141); Lemma PB (b ≥ 100). Give each as stated in the report with its notes.
- **[computed]:** the suffix-tree ratios (0.40 to 0.56 at P = 3, seven bases 57 to 150; 0.68 to 0.72 at P = 5, three
  bases), flat after the forced level 0; the referee reproduced four entries exactly with its own program (118,
  108, 3,417, 1,415).
- **The design and why it closes:** five lemmas; L2 (a P-adic tail law), L3 (a window count), L4 (the prefix
  count) are open; for L4 the record has no method that reaches a positive proportion of the labels (the top-digit
  methods of SL.3, LEAN610.6 and EX.12 reach about (ln b)³/ln ln b labels at best: the referee's wording); the
  kill criterion written before the leg (continue only with at most two open lemmas, each with a named method)
  is not met; and by the correction above even a proof of (Q_S) would not bear on conjecture 4.
- **Slips:** from the two reports (the author's quoting error, its first state entry nine minutes in, no mutation
  tests, a literature sentence from memory, now marked; the referee's early look and a shared call).

`PUBLIC/DEAD-ENDS.md`: one item, labelled as the file's convention wants: "(Q_S) / large all-pass rectangles as a
route to refute conjecture 4": does not bear on the pinned statement at all (output-sensitive bound); and as a
counting problem three lemmas are open, the prefix count with no method reaching a positive proportion of the
labels. `PUBLIC/OPEN.md`: item 2(g), 4: where it says "*The two open statements:* WQ, and (Q)", add in one clause
that a yes to (Q) contradicts nothing by itself (C4.22) and that (Q_S) was assessed and the line closed; 1(e): delete
the sentence "In work here since 2026-12-26: (Q_S) …"; keep my corrected item 1 of the high-value block as it is.

## Part 3. The public copy and the usual lines

- `PUBLIC/publish.py`: remove the exclusion line of the second batch of 2026-12-26 (`contrib-checks/pr166/`,
  `compile-2026-12-26b/`, `ASSIGNMENTS-2026-12-26b.md`); add the identifiers C4.21 and C4.22; COPY entries for
  `W3/C4-QD.md`, `W3/C4-QD-REFEREE.md`, `W3/c4qd/`, `W3/c4qd-ref/` (NOT `W3/BRIEF-C4QD.md`). Lint all of them (model
  names, login names, home paths, the platform's name, the allocation ID; files above 100 KB; binaries) and tell
  me the counts.
- `PUBLIC/OPEN.md`: 1(e): under check: nothing; pull requests 46 to 166 checked and recorded; claims up to issue 165
  delivered and closed; claimed: P17 (Lumen, issue 167) stays. "Contributed results": one line for 166. The
  high-value block, item 2: the bound now stands at every base for s ≥ 8 with constant 1000·F for long blocks
  (C4.21, contributed); wanted: the short blocks (P17, claimed) and a constant free of the number of prime
  factors. P16: answered for s ≥ 8 with a constant depending on ω as P16 allowed (C4.21); what stays of it: s < 8
  at three or more prime factors, and a constant free of ω. P17: unchanged apart from its claim line (note that
  C4.21 covers the pinned bases from 82 on, so the short pinned cases are the 30 bases below 82: take the count
  from the third reading). 2(g), 4: "What is left" made current.
- `PUBLIC/README.md`, conjecture 4's section: label C4.5–C4.22; the e = 1 sentences made current in at most two
  sentences. The table stays 12 lines; conjecture 4 stays "open".
- No sentence may suggest that conjecture 4 is settled or nearer to settled, that the bound holds for s < 8 or
  with a constant free of ω, that the theorem was tested on data, that the Lean file proves it, or that (Q) or
  (Q_S) would refute the conjecture.
- JOURNAL (one line), LEDGER (two units), P's `README.md` state lines, the status document's next revision (usage:
  take the figures of the newest plan entry). Times only from `date -u` in the same call. Log:
  `RECORDER-SCRATCH/clerk-2026-12-26d.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-26d/`. Stage only (a dry
  run; give every lint call an explicit timeout so that the harness does not move it to the background); I read
  the staged diff and publish. The Lean package's public lines do not change; the package file count stays 1,810.
