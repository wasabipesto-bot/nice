# Clerk note 130 (director, 2026-12-25): conjecture 4 at e = 1, prime bases: Theorem S2 (two columns give at most 30·b^s prefixes); (S2p) proved; (MF) at prime bases rests on (NF) alone: entry C4.14

One further report of the author of C4.8 to C4.13, refereed once by the same referee, and its main theorem
audited by a new reader. One entry, C4.14, above C4.13, and dated pointers inside C4.12 and C4.13. Sources (the
authority; follow them where my lines differ, and tell me where they do):

- `W3/C4-M11.md` (files `W3/c4m11/`), with the dated notes it added to `W3/C4-M10.md` (seven insertions on four
  subjects);
- the referee: `W3/C4-M11-REFEREE.md` (files `W3/c4m11-ref/`), its §6 "What the record may state" and §5 (its
  opinion, to be labelled as an opinion);
- the audit of Theorem S2 by a new reader: `W3/C4-M11-AUDIT.md` (files `W3/c4m11-aud/`); **section 5 of this note
  gives its verdict as I read it; the audit report is the authority**;
- the plan entries of 2026-12-25 from 15:16 UTC on (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.14 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1, prime bases: every (W\*) rectangle with two columns has at
  most 30·b^s prefixes (Theorem S2, by a Fejér majorant and one Weyl differencing); so (S2p) holds and (MF) at
  prime bases, s ≥ 2, follows from (NF) alone; unconditionally only |X||Y| ≤ 124.2·b^(s+4/3) (ours; written; one
  author, one referee with its own programs, Theorem S2 audited by a new reader; NEITHER a proof NOR a
  refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions. (MF) is NOT proved at any base: at prime bases it
  now rests on (NF) (an absolute bound for the common columns of a triple of prefixes meeting two fibres), which
  is open and for which the data give at most 5 in the ranges of C4.12. The unconditional bound for whole
  rectangles at prime bases (Proposition U) has the exponent s + 4/3, a full power of b above the conjectured
  s + 1/3. The count does not reach the columns of a pair of prefixes (the author's statement: the
  complete-block lemma fails there); the remarks on three columns and on composite bases are [J] or opinion,
  not proved. Theorem S2 is for prime bases, s ≥ 2, e = 1 only. Corollary MF-NF and Proposition U rest on the
  earlier theorems of this line (Proposition R9, Theorem F1 (a), Theorem C2′), each refereed once and never
  audited as a chain: the audit of this round covers Theorem S2 and Corollary S2p only. Not in Lean.
- **Where it comes from, in one sentence:** the author had written in `W3/C4-M9.md` that it could not bound the
  two-column count because its chain works class by class; the director's lead (count directly: the phase of
  Lemma 2C in an arc of length 2/B, a Fejér or Selberg majorant, Weyl differencing, and no logarithm on the main
  term because the leading denominator is a prime power) held with one correction at p = 3.
- **The statements, each with the referee's verdict** (copy, do not paraphrase a theorem): Step 1 in the
  referee's integer form (g(x) = 3δx(Bx + σ) modulo pB² lies in 2pB − 1 consecutive residues; derived from the
  window's definition without Lemma 2C); Step 2 (the Fejér kernel, F_K ≥ 4K/π² for ‖θ‖ ≤ 1/(2K), K = ⌊B/2⌋); Lemma W2
  with Lemma Q; Lemma G with γ_p; **Theorem S2 in full**, with q, N_x, K, "no hypothesis on fibres", the three
  uniform cases (26.24 at p = 2, 29.23 at p = 3, 26.21 at p ≥ 5: the best uniform constant of this argument is
  29.23), the dependence on v = v_p(δ) (main term of order p^((s+1+v)/2); only v = s − 1 reaches b^s) and p = 3
  (q = 3^(s−v)); Corollary S2p; **Corollary MF-NF in full** with its constants and the referee's remark (its last
  form needs c₀ ≥ 2/15); Lemma V and **Proposition U in full**, labelled partial.
- **[computed]** (the referee's): the exact two-column count S₂ for every pair of columns at 23 prime sets
  (p = 2, s = 2 to 9; p = 3, s = 2 to 6; p = 5, s = 2 to 4; p = 7, s = 2, 3; p = 11 to 23 at s = 2): 0 failures of
  Theorem S2, S₂ ≤ (4/3)·b^s, largest count/bound 0.0913 (p = 3, s = 6); S₂ reaches the order b^s exactly at
  v = s − 1 (the numbers) and falls by about √p per step down in v; the true largest rectangle with two columns
  is at most 0.333·b^s, of order b^s only at p = 2 and 3, where it uses the column 0 and so lies in one fibre;
  the Weyl sums against Lemma W2 at 11 sets (largest ratio 0.44); the mutants, including the one that does not
  fail in range (Theorem S2 without its error term). The author's tests in one clause.
- **Not proved, to be said as such:** the pair count (data: about √B); the two-phase reading for three columns
  [J]; composite bases ([J] of the author, opinion of the referee: Steps 1 to 3 do not use that b is prime; the
  same count covers the pairs of columns with gcd(3δ, bB) up to about B/b and leaves out exactly the pairs of
  the two families of C4.13).
- **What is open, exactly:** (NF) with an absolute c₀ (now the only statement between the line and (MF) at prime
  bases with s ≥ 2); (MFp); (F0); the pair count; composite bases and s = 1 at e = 1; from C4.13: the second
  family, (MC′), a bound uniform in t for columns in (B/t)ℤ. **(S2p) leaves the list: proved.**
- **Times** (measured): author 15:16–15:26 UTC (21 tool results); referee 15:29–15:33 UTC (13) and, after its
  runs, 15:49–15:50 UTC (5); the audit: see section 5. The referee read `W3/C4-M11.md` whole (its statement) and
  none of the author's files. Slips in one clause each, from the reports.

## 2. Dated pointers (public entries)

- C4.12, at Proposition R9 and wherever (S2p) is listed as open (the limits paragraph, the statements, the open
  list): "[2026-12-25: (S2p) is proved, with b^s, Theorem S2 of C4.14; (MF) at prime bases rests on (NF) alone]".
- C4.13, open list ("as in C4.12 … (S2p) …"): the same pointer in short form.
- C4.11, where the two-column count is called too weak: only if a reader would be misled; the count at prime
  bases is now PROVED to be at most 30·b^s (it is still blind to |Y|, which is why (NF) is needed).

## 3. The public copy

- COPY entries in the manner of C4.13's: `W3/C4-M11.md`, `W3/C4-M11-REFEREE.md`, `W3/C4-M11-AUDIT.md`, the folders
  `W3/c4m11/`, `W3/c4m11-ref/`, `W3/c4m11-aud/` (my grep for login names, home paths, model names, the platform's
  name and the allocation id over the first four: none; no compiled binary, no file above 100 KB; **run the same
  over the audit's files yourself and tell me the counts**). `W3/C4-M10.md` changes by its dated notes. Not the
  briefs.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.14; the e = 1 sentences: one clause (at prime bases
  a rectangle with two or more columns has at most 30·b^s prefixes, proved; the bound for rectangles meeting
  several fibres there rests on one open statement). The table stays 12 lines. `OPEN.md`, the conjecture-4
  item: (S2p) removed as open; "(MF) at prime bases, s ≥ 2, follows from (NF) alone (C4.14)"; the pair count as
  an open item. `DEAD-ENDS.md`: the exponential-sum count for the columns of a pair, as the author states it
  (the denominator pB² exceeds the square of the number of terms), if you judge it a dead end and not merely
  unfinished; say which.
- No sentence may suggest that conjecture 4 is settled, that (MF) is proved at any base, or that the size
  bound holds for whole rectangles at e = 1.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; Theorem S2 audited once; not in Lean), P's
`README.md` state lines, the status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25i.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25i/`. Stage only; I
read the staged diff and publish. One change of mine after your round 129 (before-copy
`RECORDER-SCRATCH/PUBLIC-README.md.before-2026-12-25-c413-s2`): "at s ≥ 2" before "the largest known ones meeting
several fibres": keep it. The Lean package's public lines stay at 13 hypotheses in this round.

## 5. The audit of Theorem S2 (added by me when its report is in)

- **Verdict: PROVED as stated** (`W3/C4-M11-AUDIT.md`, files `W3/c4m11-aud/`): Theorem S2 follows from the pinned
  definitions; no gap, no statement used outside its hypotheses, no counterexample. Every statement of its
  list "proved as stated": Step 1 (same polynomial, modulus, arc and range as the report's and as Lemma 2C),
  Step 2, Step 3 with Lemma Q (q′ = 1 and 2 included) and the reduced denominator, Step 4, both forms of the
  theorem, the three uniform constants with their monotonicity, Corollary S2p.
- **One citation slip, not a gap:** the report cites "Lemma 2C of [M9]"; Lemma 2C is in `W3/C4-M8.md` §5. Say it in
  the entry; the author adds a dated note in its next leg.
- **Its sentence for the record, and what the record must not say:** copy both from the audit report's last
  section (it may state that at a prime base with s ≥ 2 every (W\*) rectangle at e = 1 with at least two
  columns has |X| ≤ 30·p^s; it must not say that this bounds |X||Y|, settles (M), (MF) or conjecture 4, or
  covers composite bases or s = 1).
- **Its own test:** its own program from the definitions, exhaustive over every pair of columns and every
  valid x at 24 prime sets (p = 2, s = 2 to 10; p = 3, s = 2 to 6; p = 5, s = 2 to 4; p = 7, s = 2, 3; p = 11 to 23 at
  s = 2): the largest joint window class never exceeds either form of the bound (largest ratio 0.025) and
  equals the referee's "true largest two-column |X|" in all 23 common sets; Step 1 exact on every case, and
  the arc shortened to half fails in every set.
- **What the session's log shows** (measured by me): the audit ran 15:49:22 to 15:53:43 UTC, 26 tool results: a
  short audit of a short proof, to be said as such. Its report with the verdicts was written at 15:52:44 UTC,
  before it opened the referee's report at 15:53:13 UTC: the order asked for is confirmed. Its statement that
  it derived Step 1 before reading the author's is NOT confirmed by the log (27 seconds lie between its reading
  of the definitions and of the report, and nothing was written in between): record it as its statement.
  Coverage by its own list: `W3/C4-M11.md` and the setting read whole; `W3/C4-Q.md` §1 only; Lemma 0 of `W3/C4-M.md`
  found by search; `W3/C4-M8.md` §5 only. Scope: Theorem S2 and Corollary S2p, nothing else of the report.
- **Model of the audit's reader:** not to be named in any file; it is a reader that wrote none of the line.
