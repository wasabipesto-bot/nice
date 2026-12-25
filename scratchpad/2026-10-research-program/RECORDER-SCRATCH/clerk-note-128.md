# Clerk note 128 (director, 2026-12-25): conjecture 4 at e = 1: pairs of prefixes in different fibres; (MF) not proved; two sentences of C4.11 outdated by the referee's finding: entry C4.12

One further report of the author of C4.8 to C4.11, refereed once by the same referee, whose own enumeration
found something the report does not have. One entry, C4.12, above C4.11, and **two dated corrections inside
C4.11, which is public and now says too much**. Sources (the authority; follow them where my lines differ, and
tell me where they do):

- `W3/C4-M9.md` (files `W3/c4m9/`), with the six dated notes it added to `W3/C4-M8.md`;
- the referee: `W3/C4-M9-REFEREE.md` (files `W3/c4m9-ref/`), its finding (reported first) and its section on what
  the record may state;
- the plan entries of 2026-12-25 from 12:41 UTC on (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.12 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1: what two fibres force on a common column (Lemma P, Corollary
  P1, Lemma X at prime bases) and a reduction of (MF) at prime bases to two open statements; (MF) is NOT proved;
  the statement (NF) with c₀ = 4 is false; at composite bases with 3 | b rectangles meeting two fibres reach
  1.3·b^s, still below b^(s+1/3) (ours; written; one author, one referee with its own programs; NEITHER a proof
  NOR a refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions. Nothing new is proved about whole rectangles at
  e = 1: (MF) is open at every base; Proposition R9 only reduces it, at prime bases with s ≥ 2, to (NF) with some
  absolute c₀ and (S2p), both open; (F0) was not attempted; composite bases and s = 1 as before. The statements
  on growth are [computed] in small exact ranges (say them: s = 2 for b ≤ 23, s = 3 for b ≤ 10, s = 4 to 8 at
  small b; the family at 28 targeted sets), and one of the author's [C] claims and one of the referee's own
  earlier sentences were refuted by a larger base in this very job: treat every "falls with b" of this line as
  a statement about the range computed.
- **The referee's finding** (its own enumeration, confirmed by its separate check program): at b = 21, s = 2 a
  280 × 2 rectangle meeting two fibres, X = 442 + {0, 18} + 63ℤ in the fibres κ = 1 and 13, Y = {147, 294} =
  {B/3, 2B/3}, |X||Y| = 560 = 1.270·b^s = 0.460·b^(s+1/3); the same two columns give the same structure at b = 39,
  42, 57, 63, 93, 105 (about 1.30 to 1.32·b^s), with the ratio unchanged in s where computed; in the data it
  appears at every tested b with 3 | b and a prime factor ≡ 1 (mod 3) and at no other multiple of 3 tested
  ([J], the referee's reading of the data, not derived). As a ratio to b^(s+1/3) it falls with b (0.46 to 0.28):
  it does not refute (MF); it occurs only at composite bases and touches no [P] statement and not (MFp). It
  refutes the author's [C] "≤ 0.155·b^s for b ≥ 15" and "the ratio falls with b" (the author's data stopped at
  b = 20) and the referee's own sentence in its report on `W3/C4-M8.md`.
- **The statements, each with the referee's verdict** (copy, do not paraphrase a theorem): Lemma P; Corollary P1
  (a necessary condition only; needs B > 2b; what "one digit" means, in the referee's words); Lemma X (any prime,
  s ≥ 1; where the bound is attained); Proposition R9 with (NF) and (S2p) in full and what else it uses; (MFp)
  as an unproved statement with its data (|X||Y| ≤ 15, |X| ≤ 5 at prime bases in the range computed).
- **(NF):** the referee's sentence for the record, word for word (c₀ = 4 false by the b = 19 triple 1802, 2092,
  2185 in three fibres with the columns {115, 116, 119, 120, 121}; at most 5 in every exhaustive set reached;
  whether an absolute c₀ exists is open).
- **[computed], further:** pairs in two fibres have as many common columns as pairs in one fibre (the numbers;
  the pair (3310, 3320) at b = 19 with 25); the referee's tables by b and s; what was not reached ((29, 2);
  exhaustive search beyond the ranges above). The referee's rectangle maxima use a 64-bit hash (its own note:
  exact up to a negligible collision risk): say so.
- **What is open, exactly:** (MF); (NF) with an absolute c₀; (S2p); (MFp); (F0); composite bases and s = 1 at
  e = 1. The untested [J] on parallelogram quadruples is the author's, labelled as such.
- **Times** (measured): author 12:24–12:41 UTC (49 tool results); referee 12:42–12:47 UTC (19) and, after its two
  runs, 13:12–13:15 UTC (14). The referee read `W3/C4-M9.md` whole (its statement; the log shows the job). Slips
  in one clause each, from the reports.

## 2. Dated corrections in C4.11 (public; do these with care)

- Where C4.11 says that rectangles meeting two or more fibres reach "0.394 at s ≥ 2, falling with b and with s,
  no growing family": add "[2026-12-25: outdated by C4.12: 0.460·b^(s+1/3) at b = 21, s = 2 (280 × 2), and about
  1.3·b^s at further composite bases with 3 | b; 'falling with b' held only for b ≤ 14]".
- Where C4.11 says (NF) is "true in every set of the author's triple data (largest 4 at b = 12, at most 3
  elsewhere)": add "[2026-12-25: (NF) with c₀ = 4 is false, see C4.12]".
- Anywhere else in C4.11 that repeats either claim (check the limits paragraph and the open list).

## 3. The public copy

- COPY entries in the manner of C4.11's: `W3/C4-M9.md`, `W3/C4-M9-REFEREE.md`, the folders `W3/c4m9/`, `W3/c4m9-ref/`
  (about 300 KB in all; no file above 100 KB; my grep for login names, home paths, model names, the platform's
  name and the allocation id over all of them: none; no compiled binary). `W3/C4-M8.md` changes by its six
  notes (read by me). Not the briefs.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.12; the e = 1 sentence stays true as it is ("no
  rectangle beats b^(s+e/3) in the exact ranges": the largest multi-fibre value is 0.46); add at most one clause
  if the state needs it. The table stays 12 lines. `OPEN.md`: the conjecture-4 item: (MF) stays; add that at
  prime bases it is reduced to (NF) with an absolute c₀ and (S2p) (C4.12), and that (NF) fails with c₀ = 4.
  `DEAD-ENDS.md`: only if the reports state one (candidate: counting common columns of a PAIR of prefixes, which
  does not separate two fibres from one).
- No sentence may suggest that conjecture 4 is settled or that anything new is proved about whole rectangles
  at e = 1.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; not in Lean), P's `README.md` state lines, the
status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25g.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25g/`. Stage only; I
read the staged diff and publish. The Lean package's public lines stay at 13 hypotheses in this round.
