# Clerk note 125 (director, 2026-12-25): conjecture 4, rectangles at e = 1: entry C4.9

Two further reports of the author of C4.8, each refereed once by the same referee: one entry, C4.9, above C4.8.
Sources (the authority; follow them where my lines differ, and tell me where they do):

- `W3/C4-M5.md` (files `W3/c4m5/`; with its seven dated notes), referee `W3/C4-M5-REFEREE.md` (`W3/c4m5-ref/`);
- `W3/C4-M6.md` (files `W3/c4m6/`), referee `W3/C4-M6-REFEREE.md` (`W3/c4m6-ref/`);
- the plan entries of 2026-12-25 from 04:36 UTC on (C4M legs 5 and 6; times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.9 (newest first, in the form of C4.8: limits first)

- **Title, in substance:** Conjecture 4 at e = 1: a lemma on four prefixes (L4) and what it forces on residue
  classes; inside one residue class modulo b the chain of C4.8 carries over; at prime-power bases and s ≥ 2
  the one-class size bound with exponent s + 1/3 is proved ONLY conditionally on an open statement (RUN);
  no rectangle beats b^(s+1/3) in the exhaustive ranges (ours; written; two reports by one author, each
  refereed once with the referee's own programs; NEITHER a proof NOR a refutation of conjecture 4; not in
  Lean).
- **Limits first.** Conjecture 4 is open in both directions. **No size bound with exponent s + 1/3 is proved
  at e = 1.** Unconditionally proved for a rectangle with X in one residue class modulo b at a prime-power
  base: only exponent s + 1 (Theorem KPc with its Corollary, as repaired). The conditional theorem (C2) needs
  (RUN), which is open; the referee found that "at most one run" is false at s = 1 (two runs at b = 1024,
  2048, 8192), and no case with more than two runs; at s ≥ 2 and at composite bases its exact counts show at
  most one. Rectangles meeting several classes: nothing proved (the statement (CL) is not even formulated).
  Composite bases at e = 1: not covered. (VH) of C4.8 (e = 0, composite bases) is untouched. One author, one
  referee, no Lean.
- **[computed], the author's, with the referee's recomputation:** every maximal rectangle with both sides at
  least 2 at e = 1 in the ranges the reports state (exhaustive or not, as stated there): the largest
  |X||Y|/b^(s+1/3) by s; the shapes of the prefix sets (one class modulo b, two, three); the pinned row
  b = 22 … 26, with **pinned b = 24: 736 × 2, X = 576 + 18·[0, 736), four classes modulo 24, ratio 0.886**, and the
  referee's correction: **Y = {0, 384}, the rectangle contains NO carry** (a (C\*) rectangle), one class modulo
  2 and one modulo 3; the largest at b = 24 among all groups with |Y| = 2 (the referee did not run |Y| ≥ 3).
  Which sets the referee recomputed and which not.
- **The statements, each with the referee's verdict and its sentence where it gives one** (copy, do not
  paraphrase a theorem): from the fifth report Lemma L4 (any e; what it says at e = 0 and e = 2), Lemma TT
  (untested by the author, tested by the referee), Corollary L4p (content only for p ≥ 5), LY0c, AFc, Lemma
  Kc, LTc **in the referee's sharper form**, Theorem C1 with C′ = max(6, C), Theorem KPc and its Corollary as
  repaired; from the sixth LB0, LB2, the order lower bound (proved only from below), Proposition RN, Lemma VS,
  Corollary KR, **Theorem C2 in full with its condition (RUN) and "s ≥ 2"**. Give (RUN) in full and say what
  the referee found about it.
- **Defects and corrections** (say each): the fifth report attributed the exponent 1/3 to LTc: wrong, LTc
  holds with no power of b (the referee's defect 1; the author checked the argument and accepted it by dated
  notes); the Corollary of KPc dropped 2|Y| in its chain (defect 2); the fifth report's sentences "rectangles
  meeting four or more classes are small" were withdrawn by the author after its own pinned run; the
  referee's own fit of its first report (exponent about 0.33 along 2^k and 3^k) is withdrawn by the referee
  (it mixed s = 2 and s = 3; with s fixed the data follow b^((3−s)/4): b^(1/2) at s = 1, b^(1/4) at s = 2, bounded
  from s = 3); the sixth report's [J] that the only run is the cluster is false at s = 1 (the referee's three
  cases, with b, h, c and the runs); the sixth report counts "six notes", there are seven; the b = 24
  rectangle has no carry (above). The director's lead (Lemma LY on two triples) is the progression case of
  L4, and Lemma TT its general form.
- **What is open, exactly:** (RUN) (as the sixth report states it, with the referee's data); (CL); composite
  bases at e = 1; and from C4.8 (VH).
- **Times** (measured): author leg 5 04:36–04:50 UTC (54 tool results), referee 04:51–05:02 UTC (37); author
  leg 6 with the repairs 05:03–05:17 UTC (38), referee 05:19–05:26 UTC (34). Short jobs; say them. The
  director compared each referee report's "read whole" with the session's log: they agree (`W3/C4-M5.md` and
  `W3/C4-M6.md` each returned whole; of `W3/C4-M5.md` in the second job the notes whole and the rest in part,
  as the report says). Slips of both agents in one clause each, from their reports.
- **C4.8:** where it says "At e = 1 nothing is covered", add a dated pointer to C4.9 (current state: see
  C4.9); do not rewrite its theorems.

## 2. The public copy

- COPY entries in the manner of C4.8's: the two reports, the two referee reports, the four folders (about
  600 KB in all; no file above 1 MB; my grep for login names, home paths, model names, the platform's name
  and the allocation id over all of them: none; no compiled binary). Not the briefs (`W3/BRIEF-C4M5*.md`,
  `W3/BRIEF-C4M6*.md`; the `W3/BRIEF` guard holds).
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.9; one or two sentences to the current state
  (e = 1: a four-prefix lemma and a conditional one-class bound; no bound with exponent s + 1/3 proved at
  e = 1; no rectangle beats it in exhaustive ranges). Row 4 unchanged unless it carries the state. The table
  stays 12 lines. `OPEN.md`: the conjecture-4 item's last sentences brought to the current state: open are
  (M) at e = 1 (inside one class at prime powers reduced to (RUN) for s ≥ 2; several classes and composite
  bases untouched) and (VH) at e = 0. `DEAD-ENDS.md` only if a dead end is stated in the reports (candidate:
  "the exponent 1/3 at e = 1 does not come from the carry-free part").
- No sentence may suggest that conjecture 4 is settled or that a size bound is proved at e = 1.

## 3. The usual lines

JOURNAL (one line), LEDGER (the unit: refereed once, written, not in Lean), P's `README.md` state lines, the
status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25d.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25d/`. Stage only; I
read the staged diff and publish. Note: I changed one sentence of C4.8 myself at 04:30 UTC (the referee's
final run numbers; before-copy `RECORDER-SCRATCH/EXPERIMENTS.md.before-2026-12-25-c48-final-runs`): keep it.
