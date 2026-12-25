# Clerk note 126 (director, 2026-12-25): conjecture 4: the size bound (M) at e = 0 at EVERY base; the one-class bound at e = 1 without its condition: entry C4.10

One further report of the author of C4.8 and C4.9, refereed once by the same referee, and then the whole chain
of the e = 0 theorem audited by a new, independent reader. One entry, C4.10, above C4.9. Sources (the authority;
follow them where my lines differ, and tell me where they do):

- `W3/C4-M7.md` (files `W3/c4m7/`), with the three dated notes it added to `W3/C4-M6.md`;
- the referee: `W3/C4-M7-REFEREE.md` (files `W3/c4m7-ref/`), its §7 "What the record may state";
- the independent audit of the chain: `W3/C4-M7-AUDIT.md` (files `W3/c4m7-aud/`), its §0 (the sentence the record
  may state, and what it must not state), §1 (the dependency list), §5 (comparison with the referee);
- the plan entries of 2026-12-25 from 10:23 UTC on (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.10 (newest first, in the form of C4.9: limits first)

- **Title, in substance:** Conjecture 4: the size bound (M) at e = 0 is proved at every base (every (W\*)
  rectangle has |X||Y| < 2|Y| + 93.4·b^s), which settles (VH) of C4.8; at e = 1 the one-class bound at prime-power
  bases with s ≥ 2 holds without the condition (RUN) (ours; written; one author, one referee with its own
  programs, and one independent audit of the whole chain of the e = 0 theorem from the definitions; NEITHER a
  proof NOR a refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions; (M) is a bound on rectangles, and nothing here
  says anything about conjecture 4 or about (Q). At e = 1 only rectangles with X in ONE residue class modulo b
  are covered: exponent s + 1/3 at prime powers with s ≥ 2 (Theorem C2′), exponent s + 1/2 at any base
  (Corollary E1) and at s = 1; rectangles meeting several classes need (CL), which is a statement without a
  proof. (RUN) is neither proved nor needed any more (the author's argument bounds the number of runs only by
  about r/h; the data show at most two). The constant 93.4 is not sharp (the largest value found in the
  enumerations is about 1). Written, not formally verified. The reports of this line were written and read
  quickly (say the measured times, below); the audit of the chain is the check on that.
- **The statements, each with the referee's verdict** (copy, do not paraphrase a theorem): Lemma A, Lemma B (the
  director's lead in exact form; its two side remarks are right but unused), Lemma C (at most 3 distinct run
  vertices in one Z(c)), Lemma D (at most 6r + 4 points at one vertex), **Theorem RP**, **Corollary E0 and the
  theorem at e = 0** (through Proposition R (b) of `W3/C4-M3.md`), Corollary E1, **Theorem C2′**. The referee:
  Lemma Z of `W3/C4-M4.md` and Proposition RN of `W3/C4-M6.md` hold word for word at e = 0 for every shape (only
  V ≤ g/2 is used). One [J] of the report is wrong (the referee: the symmetry z ↦ g − z of f modulo g² holds at
  c = g − 1 for every g, odd included; nothing proved depends on it). (CL): the author's statement, in full, with
  the referee's remarks (well-formed; |X|, |Y| ≥ 2 to be added; the known rectangles need K ≤ 0.89).
- **The audit of the chain** (a reader with no part in the line; its verdicts written before it read the
  referee's reports: the director checked this order in the session's log): verdict PROVED, no new repair; its
  dependency list by report, in a sentence or two (which statements of `W3/C4-M.md`, `-M2`, `-M3`, `-M4`, `-M6`,
  `-M7` the theorem rests on; NB1 only in its true clause; the only case split is g < P against g ≥ P; "hard"
  and "very hard" play no role); its sentence for the record and its list of what the record must not state.
- **[computed]:** the author's tests (28 sets; **with the looser constants of a draft, 23, 18, 52.7: say so**);
  the referee's (`rp.c`, the PROVED constants, exact integers: 65 sets, 8.7·10⁸ (shape, c) pairs, composite bases
  up to 30030, 0 failures; at most 2 distinct vertices anywhere, 2 only in the five known pairs at s = 1; the
  largest ratios; which mutants fail, and that none fails for the RP kub bound in reach; rectangles at e = 0
  and composite b, 13 sets, largest (|X||Y| − 2|Y|)/b^s 0.986; the six sets not reached); the auditor's (`aud.c`:
  rectangles by brute force from the windows at 40 sets, composite bases and pinned 17 to 21 included, largest
  |X||Y|/b^s with |X| ≥ 3 is 1.80; every triple at 21 sets; the lemmas at 20 e = 0 sets; at most 1 vertex at
  e = 0; it finished (6, 4), (10, 3), (30, 2), which the referee did not).
- **What is open, exactly:** at e = 1: (CL); composite bases (one class: only exponent s + 1/2); s = 1. Not open
  any more: (VH) (settled), (RUN) (not needed; still unproved).
- **Times** (measured from the logs): author 10:22–10:34 UTC (18 tool results), referee 10:35–10:50 UTC (76),
  auditor 10:51–11:19 UTC (211). Coverage: the referee read `W3/C4-M7.md` whole and Proposition R of
  `W3/C4-M3.md` only in part in this job (it refereed it earlier); the auditor read all seven reports whole
  (the log agrees). Slips of the three agents in one clause each, from their reports (polling by the referee
  and the auditor; PIDs of `timeout` instead of the programs; three processes at once on the M4 for a moment).
- **C4.8 and C4.9: dated pointers only, their theorems are not rewritten.** In C4.8, where it says (VH) is open
  at composite bases: "settled, see C4.10". In C4.9, where Theorem C2 is conditional on (RUN) and where the
  open list names (RUN): "C2 holds without the condition as Theorem C2′, see C4.10; (RUN) itself is not proved".

## 2. The public copy

- COPY entries in the manner of C4.9's: `W3/C4-M7.md`, `W3/C4-M7-REFEREE.md`, `W3/C4-M7-AUDIT.md`, and the folders
  `W3/c4m7/`, `W3/c4m7-ref/`, `W3/c4m7-aud/` (about 260 KB in all; no file above 100 KB; my grep for login names,
  home paths, model names, the platform's name and the allocation id over all of them: none; no compiled
  binary). Not the briefs (`W3/BRIEF-C4M7*.md`; the `W3/BRIEF` guard holds).
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.10; the current state in two or three sentences
  (the size bound proved at e = 0 at every base; at e = 1 inside one residue class at prime powers with s ≥ 2;
  open: several classes, composite bases and s = 1 at e = 1; conjecture 4 itself open). Row 4 only if it
  carries the state. The table stays 12 lines. `OPEN.md`: the conjecture-4 item brought to the current state
  ((VH) and (RUN) leave the open list; (CL) enters as stated). `DEAD-ENDS.md`: only if the reports state one
  (candidate: none).
- No sentence may suggest that conjecture 4 is settled, that anything is proved at e = 1 beyond one class, or
  that the result is formally verified.

## 3. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; chain audited once; not in Lean), P's `README.md`
state lines, the status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25e.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25e/`. Stage only; I
read the staged diff and publish. The Lean package's public lines (13 hypotheses, INT12) stay as they are: the
integration audit's verdict is not final yet, and that change comes with the next note.
