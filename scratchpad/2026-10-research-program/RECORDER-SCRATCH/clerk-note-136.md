# Clerk note 136 (director, 2026-12-26): conjecture 4 at e = 1, prime bases: the two-column bound without the logarithm (Theorem S2′); the size bound with constant 1000 for every block length above an explicit threshold (Theorem M′); every pinned prime base with e = 1 from 193 on: entry C4.19

One further report of the author of C4.8 to C4.18, refereed once by the same referee AND audited once by a new
independent reader (not the auditor of C4.18). One entry, C4.19, above C4.18, and dated pointers inside C4.18
and C4.14. Sources (the authority; follow them where my lines differ, and tell me where they do):

- `W3/C4-M16.md` (211 lines with three dated notes at ll. 125, 149, 195; files `W3/c4m16/`, 24);
- the referee: `W3/C4-M16-REFEREE.md` (365 lines; files `W3/c4m16-ref/`, 17): §1 verdicts, §3 tests, §4 what the
  theorem means inside the line, §5 the name, §6 opinions, §7 what the record may state, §8 slips;
- the auditor: `W3/C4-M16-AUDIT.md` (152 lines; files `W3/c4m16-aud/`, 7): §0 verdict, notes N1 to N3 and the
  sentence the record may state; its tests; its comparison;
- the plan entries of 2026-12-25 from 23:47 UTC and of 2026-12-26 that name leg 16 (times measured from the
  sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.19 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1, prime bases: the two-column bound without the logarithm
  (Theorem S2′, by a smooth weight and complete Gauss sums); from it, **for every block length s with
  p^s ≥ 1.49·10²⁴·p^(19/3), every rectangle with at least two columns satisfies |X||Y| ≤ 1000·p^(s+1/3),
  whatever the fibres (Theorem M′); in particular at every pinned prime base with e = 1 from 193 on** (ours;
  written; one author, one referee with its own programs, one independent audit: PROVED, no repair;
  NEITHER a proof NOR a refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions; nothing about it follows (the author, the
  referee and the auditor each say so). Prime bases only: at composite bases nothing of this is proved
  (Theorem S2′'s step 4 and Proposition I′ need a prime power; most pinned bases are composite). e = 1
  only. Block lengths below the threshold are not covered (the proved threshold is s ≥ ⌈19/3 + 55.66/ln p⌉:
  87 at p = 2, 57 at 3, 41 at 5, 19 at p = 83 to 101, never below 7): **every enumerable set is below it, so
  Theorem M′ is tested nowhere on exact data and rests on the proofs alone**; the tests are of Theorem S2′
  and of its steps at small sets. Among the pinned prime bases with e = 1 it does not cover 23, 43, 53, 73,
  83, 103, 113 (by neither proof nor scan) and 163, 173 (covered only by the scan of the exact conditions,
  [C], not by the proved threshold). Rectangles with ONE column are outside the theorem (only the trivial
  bound, for p ≤ 31,600); the line's statements (M) and (MF) concern rectangles with both sides at least 2,
  so this is no loss against them (the referee, §5), but the theorem's sentence always carries "with at
  least two columns" (the auditor's condition). The constant is 1000 (the chain as written needs K ≥ 308;
  the least K was not looked for). The line's (MF) asks for every base and every s ≥ 2: it is NOT proved;
  the fair name is "(MF) at prime bases for s ≥ s₀(p), with C = 1000", never shortened (the referee; the
  author's dated note takes it). Refereed once, audited once. Not in Lean.
- **Where it comes from, in one sentence:** the referee of C4.18 held that the one obstruction at the
  pinned prime bases was the logarithm of Theorem S2 (C4.14); the director sketched a proof without
  differencing (a trapezoid weight on the prefixes, residues modulo the reduced denominator, complete
  Gauss sums); the author proved it with two refinements and carried it through the chain of C4.17 and
  C4.18.
- **The statements, each with both verdicts** (copy from the report, do not paraphrase; both readers:
  proved as stated, every one): **Theorem S2′** in full (prime base, s ≥ 2, two columns of a (W\*) rectangle
  at difference δ, q = pB/gcd(3δ, pB): |X| ≤ 3.085·γ_p·N_x/√q + C_b(p)·√(pB) + 6.169·p with
  C_b(p) = 24.36·√g_p·p/(p − 1), g₂ = 2 and g_p = 1 otherwise; against Theorem S2 the term
  2√(N_x(9 + 6 ln(pB))) is gone and the main coefficient is 3.085·γ_p for 6.98·γ_p), with the method in two
  sentences (the four steps) and where primality enters (step 4 only: steps 1 to 3 hold at every base);
  **Proposition I′** (threshold m₀′ = 2(C_b·√(pB) + 6.169·p) ≤ 150.2·√(pB); c′_p = (6.17·γ_p·(p − 1)/p)² ≤ 55.5 for
  p ≠ 3, c′₃ = 126.3), **Corollary I′**, **Theorem L′** (|Y| ≤ 2 + 10.1·p^(1/3)·B/|X| for |X| ≥ T₀′), **Theorem
  MR′**; **Theorem M′ in full** (p prime, s ≥ 2, K = 1000, B = p^s ≥ 53.27^14·p^(19/3), where 53.27^14 ≤ 1.49·10²⁴;
  every (W\*) rectangle at e = 1 with |Y| ≥ 2; no upper end in s, no window; the binding condition is
  Theorem SX's fifth cap); **the pinned bases** (the pinned s is at least (p − 6)/10, which exceeds
  19/3 + 55.656/ln p for every prime p ≥ 193 with e = 1; margin 1.79 at 193; the referee checked it at every
  pinned prime with e = 1 up to 10⁶ as well).
- **Notes of the readers, none changing a statement** (and the author's three dated notes): the value
  68.18 in (U4) follows from the exact 4(8p/3 + 2) ≤ (44/3)p, not from the printed 14.67p (which gives
  68.166); the conditions it feeds hold either way (the referee called it an unsafe rounding, the auditor
  right through 44/3: one clause); the 60 of Theorem L′ rests on the old Theorem S2 (|X| ≤ 30B, C4.14,
  audited), since S2′ does not give 30B at small B; in the earlier proofs c_p and A₀ enter only through
  what is replaced (both readers reread those proofs). The referee's own constants (3.08425,
  24.3523·√g_p·p/(p − 1), 6.16850·p; 6.93, 10.04, 8.62 for Theorem L′) are below the printed ones.
- **[computed]** (three sets of own programs; copy the numbers from the reports): the author: Theorem S2′
  at 475,329 column pairs of 14 prime sets, 0 failures, largest class/bound 0.0235; the identity of step 3
  to 1.2·10⁻⁸ in double precision; the per-h bound up to 0.997, failing without its q′² term; mutant
  N_x/(2√q) fails in 10 of 14 sets. The referee: 3,001,464 column pairs at ten sets on window classes, 0
  failures, largest 0.028; on the arc count (the quantity the proof bounds) 44,983 pairs at thirteen
  sets, 0 failures, largest 0.104; step 3 at 14,389 cases with exactly reduced phases (212 with q′ = 1, 90
  with q′ = 2): the identity to 1.0·10⁻¹³, the per-h bound 0 failures with largest ratio 0.9997, its mutant
  without the q′² term failing in all eight sets; **no mutant of C_a or C_b alone fails anywhere in reach**
  (say so plainly), the main term at γ·N/(2√q) fails. The auditor: 330,033 column pairs at 15 prime sets
  (p = 2 and 3 included), 0 failures, largest 0.0236; 14,508 cases of step 3 (210 with q′ = 1, 96 with
  q′ = 2): identity to 1.4·10⁻¹³, the Gauss bound and the per-h bound never fail (0.9997); the Fejér
  inequality with the exact sums never fails (ratio at most 0.33); Lemma G for p ≤ 13. **The table:** three
  scans (author, referee, auditor) of the exact conditions agree at every prime p ≤ 101 (covered from
  s = 85, 48, 34, 28, 24 at p = 2, 3, 5, 7, 11, down to 16, each to the end of the scan, ln(pB) = 5000; one
  interval each); the proved threshold loses 2 to 9 in s against the scan. Pinned prime bases with e = 1
  up to 3000: 108; 99 by the proved threshold (exactly those from 193 on), 101 by the scan (also 163, 173).
- **What it means inside the line** (the referee's §4; cite the public entries C4.5, C4.7, C4.10, C4.18,
  never a brief): the size bound with an absolute constant for rectangles with both sides at least 2 that
  contain a carry, the statement C4.7 left open, now holds with C = 1000 at every pinned prime base with
  e = 1 from 193 on, carry or not, any fibres: an infinite family, where C4.18 had 60 bases; with C4.10
  (e = 0, every base) a bound of that kind holds at every pinned prime base from 193 on, whatever e; so
  the trade-off of C4.5, and with it C4.5's conditional verdict under its two modelling assumptions (both
  [J]), extends at those bases to every rectangle on which the reduction applies: a statement along an
  infinite sequence of bases, but along the prime bases only. Still missing for the same at all pinned
  bases: every composite base with e = 1, and the nine pinned primes below 193. **"Nothing about
  conjecture 4 itself follows: no file of the line derives a statement about conjecture 4 from (M), and
  C4.5's verdict is conditional on two [J] assumptions and concerns one route to a conditional
  refutation"** (the referee; quote it).
- **Opinions of the referee, labelled (its §6; two or three sentences):** composite bases come next; the
  two-column bound should extend to every base (Lemma G's sum is multiplicative: its own short argument
  by hand, not checked by program, not refereed, [J]); what breaks at a composite base is the inverse
  statement (Proposition I′/Corollary I′: small q for every pair does not put the columns in one class
  modulo a large modulus), and the aim would be an inverse statement or a structure theorem there, with
  the t = 3 family of C4.13 as the test case; the lower end comes from the cubic term of Proposition A2
  and concerns finitely many pinned bases. Not proved.
- **What is open, exactly:** the size bound at composite bases with e = 1 (the two-column bound there; the
  inverse statement there); at prime bases the block lengths below the threshold (every enumerable set;
  the pinned primes 23, 43, 53, 73, 83, 103, 113 and, by proof, 163 and 173); the least constant;
  one-column classes are not part of the statement; conjecture 4 itself.
- **Times** (measured): author 2026-12-25 23:47:44–23:56:14 UTC (28 tool results) and 2026-12-26
  00:16:46–00:17:10 UTC (6); referee 23:58:55–00:15:50 UTC (237); auditor 23:58:55–00:07:05 UTC (36). The
  referee and the auditor read side by side; the auditor wrote its verdicts (00:05) before it opened the
  referee's report (00:06:23), which was then a draft; the referee did not look for the audit. Coverage
  statements of both in one sentence each, from their reports. **Slips**, one clause each: the author (a
  failed first compile; one early look at a run; draft constants rounded down and corrected before the
  report was finished); the auditor (an over-count in its first sketch of step 4; a wrong pair count
  corrected; by the director's reading of its log, its own attempt at Theorem S2′ before the author's
  proof took about a minute, with the route named in its brief); the referee (its own list in §8; and, by
  the director's reading of its log, it passed the wait for its due times with 79 clock readings on ivory
  instead of handing back: no load, no look at the runs, but a wait in substance).

## 2. Dated pointers (public entries)

- C4.18, in "Limits first" at the window above each interval, and in "What is open, exactly" at "above the
  upper ends (the window)" / "Theorem S2 without the logarithm": one pointer each, "[2026-12-26: Theorem S2
  without the logarithm is proved in C4.19; the upper ends and the window are gone, see C4.19]". At most two
  pointers; if the two places are in one sentence, one pointer.
- C4.14, at Theorem S2's statement or its logarithmic term: "[2026-12-26: a form without the logarithm,
  with a smaller main coefficient, is Theorem S2′ of C4.19]". One pointer.

## 3. The public copy

- COPY entries in the manner of C4.18's: `W3/C4-M16.md`, `W3/C4-M16-REFEREE.md`, `W3/C4-M16-AUDIT.md`, the folders
  `W3/c4m16/`, `W3/c4m16-ref/`, `W3/c4m16-aud/` (my lint of all six: 0 hits for model names, login names, home
  paths, the platform's name and the allocation ID; no file above 100 KB; no binary; run yours and tell me
  the counts). Not the briefs (the reports name brief files and the referee quotes one sentence of
  `W3/BRIEF-C4M.md`, as in C4.18: names and that quotation only).
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.19; the e = 1 sentences made current in at most
  two sentences: at prime bases the size bound with an absolute constant (1000) is now proved for every
  rectangle with at least two columns when the block length is above an explicit threshold depending on
  the base (C4.19; at the program's parameters: every prime base with e = 1 from 193 on; the threshold is
  far above every enumerable set, so it is tested on no data); below the threshold and at composite bases
  it is not proved, and the conjecture is open. The table stays 12 lines; conjecture 4's line stays
  "open".
- `OPEN.md`, the conjecture-4 item: what is left (composite bases at e = 1; block lengths below the
  threshold at prime bases), in one or two clauses; remove what C4.19 settles (the upper ends, the
  window, "Theorem S2 without the logarithm").
- `DEAD-ENDS.md`: nothing, unless the reports name one.
- `RESULTS.md`: only if its conjecture-4 lines name the state at e = 1.
- No sentence may suggest that conjecture 4 is settled or nearer to settled, that (MF) or (M) is proved at
  every base or for every s, that Theorem M′ was tested on data, that it holds at composite bases, or
  that the conditional verdict of C4.5 has become unconditional.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; audited once; not in Lean), P's `README.md` state
lines, the status document's next revision (usage for it: all-models 47 %, Fable 42 % at 00:17 UTC,
249.1 M units). Times only from `date -u` in the same call. Log: `RECORDER-SCRATCH/clerk-2026-12-26a.md`;
before-copies in `RECORDER-SCRATCH/before-2026-12-26a/`. Stage only; I read the staged diff and publish. The Lean
package's public lines are those of round 131 (11 hypotheses) and do not change; the package file count
stays 1,810.
