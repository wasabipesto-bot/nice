# Clerk note 129 (director, 2026-12-25): conjecture 4 at e = 1: the family on the columns B/3, 2B/3 derived and proved (Theorem F3); columns in (B/t)ℤ; (MF) still open, its constant at least 0.46027: entry C4.13

One further report of the author of C4.8 to C4.12, refereed once by the same referee (whose family of C4.12 it
derives). One entry, C4.13, above C4.12, and dated pointers inside C4.12. Sources (the authority; follow them
where my lines differ, and tell me where they do):

- `W3/C4-M10.md` (files `W3/c4m10/`), with the four dated notes it added to `W3/C4-M9.md`;
- the referee: `W3/C4-M10-REFEREE.md` (files `W3/c4m10-ref/`), its §5 "What the record may state" and its table in §4;
- the plan entries of 2026-12-25 from 13:26 UTC on (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.13 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1: the rectangles on the columns B/3 and 2B/3 that meet several
  fibres, derived and proved (Lemma T, Lemma F3a, Theorem F3: size (4/3)·2^(ℓ−1)·(1 − 1/b)·b^s in 2^ℓ fibres); a
  necessary condition for three columns in (B/t)ℤ (Lemma T3); in an exact search over columns in (B/t)ℤ nothing
  beats this family or comes near b^(s+1/3); (MF) is NOT proved and its constant is at least 0.46027 (ours;
  written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not
  in Lean).
- **Limits first.** Conjecture 4 is open in both directions. (MF) is not proved at any base. What is proved
  concerns the two exact columns B/3, 2B/3 (Theorem F3), a necessary condition for three columns in (B/t)ℤ
  (Lemma T3, which by the author's own sentence does not bound |X| uniformly in t), and prime bases (no column
  shared across fibres is a multiple of B/t with t < √B). Theorem F3 (d), the maximality for these two columns,
  is proved only for B ≥ 27b: at b = 21, s = 2 it is data. That Y(X₀) has exactly two columns is data, not proved
  and not claimed. **"Nothing beats the family" is [computed]:** an exact search over rectangles whose columns ALL
  lie in (B/t)ℤ, for t ≤ T dividing B (T from 12 to 48 by base), at 20 sets (s = 2 for b = 6 to 168, s = 3 for
  b = 12, 24); rectangles with a column outside (B/t)ℤ are not in this search (for those the exhaustive
  enumerations of C4.12 stand, with their ranges). The second family is not derived. The counts labelled [J] in
  §4 of the report are not proved. Every "falls with b" is a statement about the range computed, except the
  family's ratio, which is proved to tend to 0.
- **Where it comes from, in one sentence:** the family is the referee's finding of C4.12; the director's lead
  (at y = kB/3 the number is (B/3)(3x + k), so the window depends on (3x + k)³ modulo 27b; primitive cube roots of
  unity modulo a prime ≡ 1 (mod 3)) and its prediction of about 2.66·b^s at b = 273 were checked by the author
  and independently by the referee: 99,008 × 2 = 2.6569·b^s from all windows, four fibres.
- **The statements, each with the referee's verdict** (copy, do not paraphrase a theorem): Lemma T with its
  hypotheses (t | B, 0 ≤ k < t, every s ≥ 1; the converse for B ≥ t³b); Lemma F3a in full; Theorem F3 (a) to (d) in
  full, with "(d) only for B ≥ 27b"; which bases (3 | b and a prime factor ≡ 1 (mod 3); powers of 3 do not matter;
  p^e counts once); the ratio to b^(s+1/3): supremum 0.46027 at b = 21, tending to 0 along the family; **(MF)
  needs C ≥ 0.46027** (the referee's sharpening of the author's 0.4602); Lemma T3 with what it gives and what it
  does not; the [P] statement of §5 at prime bases.
- **[computed]** (the referee's table is the record; give the main rows): the t = 3 family is the largest
  rectangle wherever it exists (b = 21, 42, 84, 168 in the search; 1.270 to 1.325·b^s); with four or more
  columns the largest is the second family (B/9)·{1, 3, 5, 7} at every base with 12 | b (about 0.57 to 0.59·b^s
  when 24 | b, about 0.27 to 0.29 otherwise; 82 × 4 at b = 24 is exhaustively the largest for t ≤ 36); b = 168:
  both families, no combination larger; a two-column rectangle at b = 96 in 8 fibres (2703 × 2, 0.587·b^s); the
  largest ratio to b^(s+1/3) in the whole search is 0.4603 at b = 21. Theorem F3 against the windows at b = 21,
  39, 42, 63, 147, 273. Columns near B/3 carry nothing (the author's data).
- **False as stated:** the author's (MC) (every large rectangle meeting two fibres has all columns in (B/t)ℤ
  with t small): b = 14 with {45, 98}, b = 21 with {1, 294}; the referee's groups are one larger than the
  author's (15 × 2 and 16 × 2). (MC′), the size-restricted form, with its data at six bases, as an unproved
  statement.
- **What is open, exactly:** as in C4.12 ((MF); (NF) with an absolute c₀; (S2p); (MFp); (F0); composite bases
  and s = 1), and now: a derivation of the second family; whether Y(X₀) is exactly two columns; (MC′); a bound
  for rectangles with all columns in (B/t)ℤ that is uniform in t.
- **Times** (measured): author 13:26–13:44 UTC (60 tool results); referee 13:46–13:52 UTC (25) and, after its
  runs, 14:18–14:19 UTC (4). The referee read `W3/C4-M10.md` whole (its statement) and none of the author's
  files. Slips in one clause each, from the reports (the author: two programs appended to one file in one run,
  lines attributed by their products; a header comment that overstates one program's exactness; the referee:
  busy counts in a shared call, repeated alone; a copy of its session transcript placed in its M4 folder for a
  text comparison and deleted in the same call, which is not to be done again: the director's judgement).

## 2. Dated pointers in C4.12 (public)

- At the referee's reading "[J], not derived" of the family: add "[2026-12-25: derived and proved, Theorem F3 of
  C4.13]".
- In C4.12's open list, nothing is closed; add nothing there except, if you judge it needed, "see C4.13 for the
  lower bound C ≥ 0.46027 of (MF)".

## 3. The public copy

- COPY entries in the manner of C4.12's: `W3/C4-M10.md`, `W3/C4-M10-REFEREE.md`, the folders `W3/c4m10/`,
  `W3/c4m10-ref/` (about 420 KB in all; no file above 100 KB; my grep for login names, home paths, model names,
  the platform's name and the allocation id over all of them: none; no compiled binary). `W3/C4-M9.md` changes
  by its four notes of 13:26 UTC. Not the briefs.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.13; at most one clause at the e = 1 sentence (the
  largest known rectangles meeting several fibres are an explicit proved family, at most 0.46·b^(s+1/3)). The
  table stays 12 lines. `OPEN.md`, the conjecture-4 item: (MF) with "any constant is at least 0.46027 (C4.13)";
  the new open items of section 1 in one clause. `DEAD-ENDS.md`: (MC) as stated; an approximate version of the
  family at columns near B/3.
- No sentence may suggest that conjecture 4 is settled or that (MF) is proved at any base.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; not in Lean), P's `README.md` state lines, the
status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25h.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25h/`. Stage only; I
read the staged diff and publish. One correction of mine in C4.12 after your round 128 (before-copy
`RECORDER-SCRATCH/EXPERIMENTS.md.before-2026-12-25-c412-primepowers`): "at prime powers ≤ 18" became "≤ 20
(b = 8, s = 3)", from the referee's table: keep it. The Lean package's public lines stay at 13 hypotheses in
this round.
