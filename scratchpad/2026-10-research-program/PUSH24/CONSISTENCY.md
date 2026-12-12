# Consistency audit of the public record (working copy `niceness-conjectures/`)

Auditor: one agent, alone, read-only except this file and one line in `PLAN.md`. Started 2026-12-12 08:13 UTC,
report written 08:20–08:40 UTC (`date -u`). Read: `README.md`, `FINDINGS.md`, `DEAD-ENDS.md`, the 2026-12-10…12
entries of `EXPERIMENTS.md` and spot checks of older ones, the directory listing; compared with the audits and
checks named in the brief (`LEAN610/conj6/AUDIT.md`, `LEAN610/conj10/AUDIT.md`, `PUSH24/L/ladder/AUDIT.md`,
`PUSH24/T/digitsum-low/AUDIT.md` and `AUDIT-HEADLINE.md` incl. "HeadlineBest", `PUSH24/E/edge/AUDIT.md`,
`PUSH24/V/knice/AUDIT.md`, `PUSH24/XII2/CHECK.md`, `CHECK2.md`, `PUSH24/V/CHECK.md`, `PUSH24/CLT/CHECK.md`) and with
`C1/`, `CUBE/conj4_accounting.txt`, `PUSH24/III/NOTES.md`, `PUSH24/X/X6b/NOTES.md`, the Lean sources (for one type).
No mathematics re-verified; statements compared with statements. The working copy equals its sources (checked:
`PUBLIC/README.md` with the date substituted and `PUBLIC/DEAD-ENDS.md` are identical to the published files; the
audits differ from P only by the removed model name on line 3).

**Where to edit** (`PUBLIC/publish.py`): `README.md` ← `PUBLIC/README.md`; `FINDINGS.md` lines 1–14 ←
`PUBLIC/FINDINGS-HEAD.md`, line 16 onward ← `DAN12/FOR-DAN.md` from "## What is closed"; `DEAD-ENDS.md` ←
`PUBLIC/DEAD-ENDS.md`; `EXPERIMENTS.md` ← selected entries of `EXPERIMENTS.md` in P. Line numbers below are those
of the published working copy.

## Summary

| severity | count |
|---|---|
| **WRONG** (a false statement) | 5 |
| **STALE** (was true, is not) | 9 |
| **MISSING QUALIFIER** | 5 |
| **INCONSISTENT** (two places disagree) | 5 |
| **REFERENCE** | 5 |
| **STYLE** (public-record hygiene, wording) | 8 |
| total | 37 |

Status of the twelve conjectures is stated consistently everywhere I looked (front table, FINDINGS head, the
"What is closed" table, per-conjecture sections, leads, the Lean-statements section): settled here 6 (existence), 7,
10 (Lean), 8, 9 (count); 11 elsewhere; 12 and 5 partial; 1, 2, 3, 4 and 6-constructive open; conjecture 5 is
never called proved and `MinorArcBound` always appears as a hypothesis; the CLT is always "not in Lean". The one
count ("Five of the twelve are settled", FINDINGS:18) is right; the sentence after the table (FINDINGS:36) is not
(W2). **No result is overclaimed in substance.** The closest calls: the conjecture-4 comparison with "the
search's overlap join" (I1: the conclusion holds against an ideal join, not against the column it cites), the
weaker conjecture-3 statement (W5: an O(log b) loss dropped, and no label), and the "written proof" label applied
to today's results that had one independent checker rather than the three readings the label defines (I4).

---

## WRONG

### W1. FINDINGS.md:32 — conjecture 1 row says both calibration points are "at the fair rate within 2σ"
Text: `| 1 | recover the last two labels | open; two calibration points, both at the fair rate within 2σ | counts for cubes and for (n, n²) | no evidence at large b |`
Wrong: base 30 for (n, n²) is 0.895 ± 0.031 of the fair rate, i.e. 3.4σ below the fair rate and 2.1σ below the
edge model's 0.960 (README:40, FINDINGS:717, DEAD-ENDS:157 all say 2.1σ below the *model*). Source `DAN12/FOR-DAN.md`.
Replace with:
`| 1 | recover the last two labels | open; two calibration points: cubes (bases 27–30) complete the last repeat at 0.975 of the fair rate (model 0.995); (n, n²) at base 30 at 0.895 ± 0.031, 2.1σ below the edge model's 0.960; the base-32 count is running | counts for cubes and for (n, n²) | no evidence at large b; a penalty of a few percent is not excluded |`

### W2. FINDINGS.md:36 — "The other four (2, 3, 5 and 11) are not settled here"
Wrong: conjecture 5 is in the table above (row at line 34); the conjectures absent from the table are 2, 3 and 11,
and 1, 4, 5, 12 are in the table but also not settled. Replace the sentence start
`The other four (2, 3, 5 and 11) are not settled here; 11 is proved on the conjectures page;`
with
`Conjectures 2, 3 and 11 are not in the table: 2 and 3 are open here (3 is assessed in DEAD-ENDS.md §3a), and 11 is proved on the conjectures page;`

### W3. README.md:103 — "Bases below 2^28 (degree 2), 2^166 (degree 3), 2^848 (degree 4): stage 3 cannot reach them at any k"
Wrong per `AUDIT-HEADLINE.md` "HeadlineBest": only the *powers of two* 2^27, 2^165, 2^847 fail for every k; stage 3's
limit is 2^27.045, 2^165.366, 2^847.079, and "every b with ln b above the limit is reachable for some k, but only
the power-of-two bounds are discharged in Lean". Replace
`Bases below 2^28 (degree 2), 2^166 (degree 3), 2^848 (degree 4): stage 3 cannot reach them at any k, so they need a different argument`
with
`Bases below 2^27.045 (degree 2), 2^165.366 (degree 3), 2^847.079 (degree 4), the limits of stage 3 as k → ∞ (not attained): stage 3 cannot reach them at any k, so they need a different argument; between those limits and 2^28, 2^166, 2^848 the per-stage theorems apply with a suitable k, but no threshold there is discharged in Lean`

### W4. README.md:64 — "they need k = 40, 332, 1272 and a constant D of 13399, 488655, 6339607"
Wrong per `AUDIT-HEADLINE.md` (table "least k at 2^n": 40, 328, 1091; EXPERIMENTS:115–116 also says k = 328, 1091):
332 and 1272 are the k the proof uses, not the k needed; the D values are at the proof's k. Replace
`they need k = 40, 332, 1272 and a constant D of 13399, 488655, 6339607, so the theorem takes hold for much larger m than the k = 4 version`
with
`the proof uses k = 40, 332, 1272 (the least k that work at these bases are 40, 328, 1091), with a constant D of 13399, 488655, 6339607 at the proof's k, so the theorem takes hold for much larger m than the k = 4 version`
Same in FINDINGS.md:501, replace `(at k = 40, 332, 1272; thresholds discharged inside Lean)` with
`(the proof uses k = 40, 332, 1272; the least k at these bases are 40, 328, 1091; thresholds discharged inside Lean)`,
and FINDINGS.md:502 `The price is the constant D: 13399, 488655, 6339607 against` with
`The price is the constant D, at the proof's k: 13399, 488655, 6339607 against`.

### W5. README.md:42 and DEAD-ENDS.md:130 — the weaker conjecture-3 statement drops its O(log b) loss and its label
README text: `A weaker statement is proved (e^(−0.1b)·\|A_b\| roots with the low b/10 digits of both powers distinct)`.
DEAD-ENDS text: `[P] at least e^(−0.1b)·|A_b| roots have the low ⌊b/10⌋ digits of n² and of n³ all distinct`.
Source `PUSH24/III/NOTES.md` W1 (line 220–221): "for every b ≥ 16 with b mod 5 ≠ 1 … ≥ e^(−0.1b−O(log b))|A_b|". It is
a note-level argument (from the greedy lemma), with no independent check recorded; the row's label is "open", so
the reader gets no trust label for "proved". Replace the README parenthesis with
`A weaker statement is proved in the notes, not independently checked: for b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·\|A_b\| roots have the low ⌊b/10⌋ digits of n² and of n³ pairwise distinct (`PUSH24/III/NOTES.md`, W1)`
and the DEAD-ENDS item with
`[P] for b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·|A_b| roots have the low ⌊b/10⌋ digits of n² and of n³ all distinct`.

---

## STALE

### S1. DEAD-ENDS.md:97–98 — 𝓔 "remains open"
Text: `unless (b − 1)/4 lies in an explicit exceptional set, which is infinite and remains open, as do the other slow families.`
Stale since Theorem M2 (CHECK2.md; the same paragraph, line 102, says the family is closed). Replace with
`unless (b − 1)/4 lies in an explicit exceptional set 𝓔, which is infinite; a second theorem (below) closes 𝓔 for this family, and the other slow families remain open.`

### S2. DEAD-ENDS.md:172–174 — "Nothing is proved below it" (B₀(d))
Text: `Nothing is proved below it, and the constants of the inverse theorem cannot be tested at any reachable size.`
Stale since `PUSH24/T/digitsum-low/` (LOW.1–LOW.3). Replace with
`Nothing is proved below it in writing. In Lean a sharper inverse theorem and dyadic arcs bring the ε-form down to every base ≥ 2^28, 2^166, 2^848 (d = 2, 3, 4; `PUSH24/T/digitsum-low/`), and that route cannot go below 2^27.045, 2^165.366, 2^847.079 at any k. The constants of the inverse theorem cannot be tested at any reachable size.`

### S3. DEAD-ENDS.md:67 — "the proof's method stops at θ < 0.6386"
Stale since `Edge.theta_I` (θ = 0.6405, route limit 0.64053; `PUSH24/E/edge/AUDIT.md`). Replace
`For the **existence form** of conjecture 6: the proof's method stops at θ < 0.6386.`
with
`For the **existence form** of conjecture 6: the written proof's method stops at θ < 0.6386; the Lean route of `PUSH24/E/edge/` reaches 0.6405 (its limit is 0.64053).`

### S4. README.md:93 — "Raising θ above 0.6386 needs …"
θ = 0.6405 > 0.6386 is already proved (same row 6 of the table). Replace
`Raising θ above 0.6386 needs the equidistribution argument when the prescribed part of the root is longer than the free part.`
with
`Raising θ above 0.64053 (the limit of the route that proves 0.6405) needs the equidistribution argument when the prescribed part of the root is longer than the free part.`

### S5. FINDINGS.md:925 — "The statements were read at commit `7eb2feab`, not built."
Stale: `conj7`, `conj10`, `conj6`, `conj5` (and the definitions used by `ladder`, `edge`) are imported and compiled as
the pinned Lake dependency (every audit rebuilt it). Replace with
`The statements were read at commit `7eb2feab`; those of `conj5`, `conj6`, `conj7` and `conj10` were also built, unchanged, as the pinned dependency of the Lean packages here.`

### S6. FINDINGS.md:565 and 612–613 — "Bases below B₀(d)" / "Bases below that" as not covered
565 text: `**What it does not.** Bases below B₀(d);` → replace with
`**What it does not.** Bases below B₀(d) in writing (in Lean the ε-form reaches every base ≥ 2^28, 2^166, 2^848 for d = 2, 3, 4, bullet above; nothing below those);`
612–613 text: `(Since 2026-12-10 the section above covers other polynomials and bases down to e^946.) Bases below that;` → replace with
`(Since 2026-12-10 the section above covers other polynomials and bases down to e^946; since 2026-12-12 its ε-form holds in Lean for cubes from 2^166.) Bases below that;`

### S7. FINDINGS.md:593 — the prime-power cube theorem "not in Lean"
The same section (line 629) and line 427 say its statement is contained in the theorem proved in Lean
(`theoremC`, cube case `theoremC_d3`). Replace
`**Theorem (written proofs, 2026-12-08 and 2026-12-09; not in Lean; no human has read them).**`
with
`**Theorem (written proofs, 2026-12-08 and 2026-12-09; no human has read them; not in Lean in this form, but contained, with better constants, in the theorem of the previous section, which is proved in Lean).**`

### S8. README.md:130–132 — layout does not know Theorem M2, `PUSH24/TH/`, or the second conjecture-12 consultation
`PUSH24/XII2` is listed under "notes of the closed lines" with Theorem M's files only; `PROOF2.md`, `PROOF2-v1.md`,
`CHECK2.md`, `check2b/`, `cert.py` (+ `cert_*.out`), `NOTES2.md` are not named; `PUSH24/TH/` (cited by EXPERIMENTS
LOW.2) has no row; the ADVISOR row lists `2026-12-12-c12.md` but not `2026-12-12-c12-round2.md`. Proposed:
- remove `PUSH24/XII2: …` from the `BX/, CX/, N5/, PUSH24/` row and add a row
  `| `PUSH24/XII2/` | conjecture 12, the partial theorems: Theorem M (`PROOF.md`, first version `PROOF-v1.md`, `CHECK.md` with `check2/`, `KILLTEST.md`, `NOTES.md`) and Theorem M2 (`PROOF2.md`, first version `PROOF2-v1.md`, `CHECK2.md` with `check2b/`, the certificate `cert.py` with `cert_*.out`, `NOTES2.md`); scripts and outputs |`
- in the `PUSH24/T/` row, append `; `PUSH24/TH/`: the design `DESIGN.md` of the one-line corollaries (`Headline`, `HeadlineBest`) with its scripts`
- in the `ADVISOR/` row, append `; the second consultation on conjecture 12 (`2026-12-12-c12-round2.md`, with the prompt, the replies and the tests in `2026-12-12-c12-round2-tests/`)`.

### S9. EXPERIMENTS.md — superseded verdicts in older entries carry no pointer to what superseded them
A reader landing on an entry reads a statement that is no longer true. Each line below is true of its date; propose
appending one sentence in the P source (or a `publish.py` transform):
- C5.1 verdict (line 181, "Proved in writing and checked, not in Lean as a whole: …") → append `(Superseded the same day by C5.2: all three are in Lean and audited, Theorem R as a reduction to the open hypothesis `MinorArcBound`.)`
- C12.2 heading and verdict (lines 184, 217–219, "the exceptional set 𝓔 … stay open") → append `(Superseded by C12.3: 𝓔 is closed for this family by Theorem M2.)`
- EDGE.1 line 244 ("Not in the package: the central limit theorem (the paper proof reduces it to the uniform model, not proved)") → append `(It was then proved in writing, not in Lean: CLT.1.)`
- LEAN610.10 verdict, lines 472–474 ("Noted, not pursued … every even base with b mod 5 ≠ 1") → append `(Done the same day: LADDER.1, `Ladder.conj10_even`.)`
- LOW.1 audit G1/G2, lines 313–319 → append `(G1 closed by LOW.2; the separate hypothesis is discharged in the corollaries of LOW.2 and LOW.3.)`
- LOW.2 GAP H1, lines 114–116 ("not discharged in Lean") → append `(Closed by LOW.3: 2^28, 2^166, 2^848 discharged in Lean.)`

---

## MISSING QUALIFIER

### M1. README.md:51 (label cell) and FINDINGS.md:33 (row 12) — Theorem M2's dependencies
CHECK2.md: "Sound, given [C12], Theorem M … and the certificate"; it rests on the computation for b ≤ 100,000 and
`cert.py` over 8,252 primes. README label `verified to a bound; written proofs (independently checked, not in Lean) for the partial theorems` → replace with
`verified to a bound; written proofs for the partial theorems (independently checked, not in Lean; Theorem M2 rests on the computation to base 100,000, on Theorem M and on a finite certificate over 8,252 primes)`.
FINDINGS:33, last cell, prepend: `not in Lean; Theorem M2 rests on the computation to base 100,000 and a finite certificate; ` (the section at 794–796 has it; the summary row does not).

### M2. README.md:60 and FINDINGS.md:557–558 — digit-sum theorem without "positive leading coefficient, P ≥ 0 on ℕ"
The written Theorem C (FINDINGS:414) and every Lean form assume leading coefficient ℓ ≥ 1 (≤ q^a′) and P(n) ≥ 0 for
n ≥ 0. README text `For P ∈ ℤ[X] of degree d ≥ 2 and every integer base q ≥ B₀(d)` → replace with
`For P ∈ ℤ[X] of degree d ≥ 2 with positive leading coefficient ℓ ≤ q^a′ (a′ ≤ log₂ q) and P(n) ≥ 0 for every n ≥ 0, and every integer base q ≥ B₀(d)`.
FINDINGS:558 `integer bases q ≥ B₀(d); P ∈ ℤ[X] (integer-valued polynomials` → replace with
`integer bases q ≥ B₀(d); P ∈ ℤ[X] with positive leading coefficient and P ≥ 0 on ℕ (integer-valued polynomials`.

### M3. README.md:45 — written θ = 0.635 without b mod 5 ≠ 1
Text `and in writing with θ = 0.635 for b ≥ B ≈ 2^16000` → `and in writing with θ = 0.635 for every b ≥ B ≈ 2^16000 with b mod 5 ≠ 1` (as FINDINGS:27, 95).

### M4. README.md:45, FINDINGS.md:27, 103–105, 930 — conj6's B = 2^100 (and conj10's c, B) are proof witnesses, not in a type
`Conj6.T6` (Lean `Bridge.lean:14`) is "∃ B, ∀ b ≥ B, b % 5 ≠ 1 → …"; 2^100 appears only in `T6_holds`'s proof (Main.lean:222).
This is the same situation the ladder audit (GAP 1) and the edge audit (GAP 2) required a qualifier for; the conj6
audit reports "The package takes θ = 633/1000, B = 2^100" without flagging it. Substance is safe: `Edge.theta_I`
states 0.6405 explicitly for every b ≥ 2^100 with b mod 5 ≠ 1. Proposed:
- FINDINGS:103 `Its main theorem: **for every b ≥ 2^100 with b mod 5 ≠ 1 some n has` → `Its main theorem, `T6`, says "there is B such that for every b ≥ B with b mod 5 ≠ 1 …", and its proof takes B = 2^100: **for every b ≥ 2^100 with b mod 5 ≠ 1 some n has`
- README:45 `θ = 0.633 for every b ≥ 2^100 with b mod 5 ≠ 1` → `θ = 0.633 for every b ≥ 2^100 with b mod 5 ≠ 1 (2^100 is the proof's threshold; the explicit statement from 2^100 is `Edge.theta_I`)`
- README:49 `(c = 1/8, every b = 2ᵏ ≥ 2^80000 with 4 ∤ k)` → `(the proof's witnesses c = 1/8 and B = 2^80000; b = 2ᵏ with 4 ∤ k)` (FINDINGS:254 already says it this way).

### M5. README.md:44 — "its envelope sum is about 0.886·√b for a generic digit function"
Measured, not proved (FINDINGS:843–844 "measures 0.886·√b at b = 256–4096" for random phases; DEAD-ENDS:182 [M]).
Replace `(its envelope sum is about 0.886·√b for a generic digit function, against b^(1/447) needed)` with
`(its envelope sum measures about 0.886·√b for random digit phases at b = 256–4096, against b^(1/447) needed)`.

---

## INCONSISTENT

### I1. FINDINGS.md:893–895 and README.md:43 — Z against "the search's overlap join": text and table disagree
Text (FINDINGS:894): "That is more than the overlap join of the nice-number search (two digit trees whose lists
overlap; cost table of 2026-11-29) needs." The table directly below gives, per expected nice number, Z = 10^21.1,
10^33.5 and (total) 10^40.5 against "the search's overlap join" 10^21.7, 10^34.7, 10^41.6: Z is *below* that column
in every row. What supports the text is `CUBE/conj4_accounting.txt` (an ideal deep overlap join in the random-digit
model: 10^28.9 total at base 100 against Z = 10^32.3) and the table's "ideal clash-free join" column (10^30.9
against 10^33.5). **Right per the source:** the claim holds against an ideal overlap join, not against the
search's present one. Replace FINDINGS:894–895
`That is more than the overlap join of the nice-number search (two digit trees whose lists overlap; cost table of 2026-11-29) needs.`
with
`That is more than an ideal overlap join of two digit trees needs (about 10^28.9 at base 100 in the random-digit model, `CUBE/conj4_accounting.txt`; 10^30.9 per expected nice number for the ideal clash-free join of the search's cost table of 2026-11-29). The search's present overlap join costs more than Z (last column), so the comparison is with what a join can reach, not with today's code.`
and README:43 `(its own output term Z is about 10³² pairs at base 100, more than the search's overlap join needs)` with
`(its own output term Z is about 10³² pairs at base 100, more than an ideal overlap join of the two digit trees needs, about 10²⁹ in the random-digit model)`.

### I2. Package line counts disagree with the audits / `wc -l`
- FINDINGS.md:102 `2,760 lines in 13 modules` — conj6 audit §7 and EXPERIMENTS:407: 2,756 in the 13 modules (2,769 with
  `Conj6.lean`); `wc -l Conj6/*.lean` = 2,756. Replace with `2,756 lines in 13 modules`.
- FINDINGS.md:253 `2,670 lines in 11 modules` — EXPERIMENTS:449 says 2,671; `wc -l Conj10/*.lean` = 2,671 (the conj10
  audit writes 2,670). Replace with `2,671 lines in 11 modules` (and fix EXPERIMENTS or the audit's wording to agree).
- FINDINGS.md:506 `about 4,900 lines` (digitsum-low) — `wc -l` of the package's `.lean` files without `Check.lean` is
  5,059 (3,828 before `Headline` 1,116 and `HeadlineBest` 115). Replace with `about 5,060 lines`.
- knice 5,768 (FINDINGS:857, EXPERIMENTS:11, audit), ladder 3,031, edge 2,877, LEAN7 1,518: agree.

### I3. FINDINGS.md:721–722 vs README.md:40 — base 32: "about 1,400 expected exact hits, would decide"
README says "about 1,600 expected exact hits … is being counted"; the frozen prediction is Q₀ = 1,594.03
(EXPERIMENTS C1.0, `C1/model/pred_v3_b32.txt`); 1,400 is the pre-freeze estimate of `C1/SKETCH.md:8`. And the count
has been running since 2026-12-10 06:17 UTC (expected end about 2026-12-15). **Right:** README. Replace
`Base 32, with 3.4 × 10¹⁴ candidates and about 1,400 expected exact hits, would decide a penalty of a few percent.`
with
`Base 32, with 3.4 × 10¹⁴ candidates and 1,594 expected exact hits (prediction frozen before the count), is being counted since 2026-12-10 (`C1/`, EXPERIMENTS C1.0) to decide a penalty of a few percent.`
(Optionally also `C1/SKETCH.md:8` "(about 1,400 expected)" → "(about 1,400 expected before the model was frozen; frozen value 1,594)".)

### I4. Trust label "written proof" (README:24) vs how today's written results were checked
The label is defined as "read line by line by the directing agent, by an independent agent that saw only the proof,
and by the outside referee". The results of 2026-12-12 labelled "written proof(s), independently checked" record one
independent checker only, no outside referee, and no line-by-line reading by the director: the CLT (README:68,
CLT.1), the paper proof of line E (README:68, EDGE.1), Theorems F, V, R (README:44, C5.1), Theorems M and M2
(README:51, C12.2/C12.3); also the step to every base of the digit-sum theorem (FINDINGS:582–583, one independent
agent). The word "independently checked" is a fair description but is not a label the page defines, so a reader
applies the stronger definition. Proposed: add a row to the label table at README:25:
`| **written proof, checked once** | a complete proof document read by one independent agent that saw only the proof (with its own exact experiments); every numerical step tested by a script; no outside referee; **not formalised and not read by a human** |`
and use it in rows 5 and 12 and in the CLT sentence of the side-result row ("written proof, checked once, not in Lean").

### I5. Labels used on the front page that the page does not define; the side-results header is wrong for two rows
- README:40 label `count (in progress)`, README:43 `analysis`, README:45 `negative probe (constructive)`, README:50
  blank: none is in the label table (README:21–27). README:42 ("assessed as out of reach") and the measured
  statements of rows 1, 3 have no "measured"/"judged" label, while DEAD-ENDS uses [P]/[M]/[J]. Proposed: add
  `| **measured** | an experiment or sampling result; numbers, not a proof |` and `| **judged** | an assessment by the agents (for example "out of reach"); no proof either way |`, label row 4 `judged (arithmetic on the definition; a conditional hardness reduction)`, row 6's constructive part `measured (constructive)`, row 11 `elsewhere`, row 1 `count (base 32 running)`.
- README:55–56 "All are written proofs unless marked." The rows "An edge model for near-miss counts" (README:69) and
  "Near-nice numbers are not rarer than the model" (README:70) are measurements, not written proofs, and are not
  marked. Replace with `All are written proofs unless marked; the last two rows are measurements.` or mark the two
  rows **measured**.

---

## REFERENCE

### R1. EXPERIMENTS.md:1501 and 1546 — two entries share the identifier BX.2
`## BX.2 Below exhaustive, round 2 …` (2026-11-21) and `## BX.2 The pairing gap on real masks: closed` (2026-11-17).
DEAD-ENDS disambiguates by date ("BX.2 (2026-11-17)", "BX.2 (2026-11-21)"). Proposed: rename the 2026-11-17 entry
`BX.2a` (in P and in DEAD-ENDS:22), or add to the EXPERIMENTS header "BX.2 names two entries, told apart by date".

### R2. FINDINGS.md:961 — "The full record of each experiment is in EXPERIMENTS.md (entries CUBE.0, …, C5.2)"
The list omits published entries the findings rest on: LEAN610.6, LEAN610.10, LEANC.A, LEANC.C, LEANC.X, C10U.1,
C10B.1, C10D.1, C10F.1, C10S3.1, C10S.1, C10J.1, C6C.0, C1.0, L7.10, REP.0–REP.2. Replace `(entries CUBE.0, CUBE.1, …, C5.2)` with
`(by identifier; the main ones: LEAN7.1, LEAN610.6, LEAN610.10, LEANC.A, LEANC.C, LEANC.X, LADDER.1, LOW.1–LOW.3, EDGE.1, CLT.1, C5.1, C5.2, C12.0–C12.3, C6.1, C6C.0, C10.0, C10.1, C10J.1, C10S.1, C10S3.1, C10F.1, C10D.1, C10B.1, C10U.1, C8.0, C8.1, CUBE.0, CUBE.1, C1.0, C7.1, BX.4, REP.0–REP.2)`.

### R3. README.md:157–164 — Reproducing: the lakefile sentence is garbled, and Check.lean list incomplete
`those of `PUSH24/L/ladder/` and `PUSH24/T/digitsum-low/` at `../../../LEANC/…` and, for `ladder`, `../../../LEAN610/conj10`, for `edge`, `../../../LEAN610/conj6`` puts `edge` inside a clause about ladder and digitsum-low. Replace with
`those of `PUSH24/L/ladder/`, `PUSH24/T/digitsum-low/` and `PUSH24/E/edge/` at `../../../LEANC/…`, plus `../../../LEAN610/conj10` for `ladder` and `../../../LEAN610/conj6` for `edge`;`
and `lake env lean Check.lean` in each `LEANC` package and in the four `PUSH24` packages → `… in each `LEANC` package, in the two `LEAN610` packages and in the four `PUSH24` packages` (both `LEAN610/conj*/Check.lean` exist).

### R4. README.md:107–132 — directories present but absent from the layout
`REP/` (cited README:70, DEAD-ENDS:156 via REP.0–2), `L8/` (EXPERIMENTS L8.1, REP.0), `LEAN610/check6/` (cited by
EXPERIMENTS:420), `PUSH24/TH/` (S8). Add rows: `| `REP/` | the held-out test of the two-missing deficit (models, counts, comparison) |`, `| `L8/` | the near-miss tail test of the probability model |`; mention `check6/` in the `LEAN610/` row ("the paper check's experiments in `check6/`").

### R5. CUBE/README.md:69–70 — dangling internal path with a person's first name
`see the review, `../2026-11-external/dan-1130-REVIEW.md`` points outside the repository (allowed by README:151's "paths
starting with ../" rule, but the file name contains a person's name and the file is not public). Replace with
`(see FINDINGS.md, "Conjecture 4 cannot deliver the payoff its text claims")`.

---

## STYLE (public-record hygiene and wording)

### H1. Host names (EXPERIMENTS throughout; README.md:149; CUBE/README.md:62–64; audits)
"ivory", "eventeo", "the M4" in nearly every EXPERIMENTS heading ("…; eventeo; `PUSH24/V/knice/`") and body; the
audits name "eventeo:~/research/leanc/…" (e.g. `PUSH24/T/digitsum-low/AUDIT.md:19–22`, "Free space on eventeo's
`/`", `LEAN610/conj6/AUDIT.md:213`). The brief forbids host names; README:149 instead defines them in a glossary.
**Decision needed:** either keep the glossary (then this is not a finding) or map them in `publish.py` (e.g.
ivory → "the cloud VM", eventeo → "the desktop", the M4 → "an Apple M4").

### H2. Home-relative paths of machines
EXPERIMENTS.md:692 `~/claude/runs/pairs32-1210/`; CUBE/README.md:63 `~/claude/runs/cube-1130/`; audits
`eventeo:~/research/leanc/audit-low/`, `audit-a6/…`. Replace by a description ("a run directory on the M4") or strip
in `publish.py`.

### H3. Decisions, owner orders, budgets, internal process
- EXPERIMENTS.md:440–442 `With LEAN610.10 the project owner's order of 2026-12-11 ("Proceed with the lean proofs for 6 and 10") is complete, 4 h 25 min after it was given (including an hour lost to a session authentication failure).` → delete, or `With LEAN610.10 both packages are done.`
- EXPERIMENTS.md:506 `and with it the project owner's order of 2026-12-11 …`; :588 `**Why.** The project owner, 2026-12-11: "Continue that work now …"` → `**Why.** To have one self-contained proof and statement.`
- EXPERIMENTS.md:656 `(budget: December is at $6.42 of $10; …)` → delete the budget clause.
- EXPERIMENTS.md:684 `noted under the known-answer item of `DECISIONS.md`` and :686 `and `DECISIONS.md` item 12` → delete those clauses.
- EXPERIMENTS.md:1629 `Proposed (needs the project owner's OK: it changes the published headline):` → `Proposed:`.
- EXPERIMENTS.md:436, 466 "Items 1–4 of the definition of done met" → "The audit's checklist was met" (internal reference).

### H4. Model names
README.md:17 names the program's own model ("Claude, through Claude Code"); the brief says no names of the program's
own models (the audits' "Opus" was stripped, so this one is probably deliberate disclosure: **decide**). Outside
model named by product, while README:18 calls it only "a model from a different vendor": FINDINGS.md:190
`(GPT-6.2 Astra, as a hostile referee` and EXPERIMENTS.md:609, 743, 786, 835, 884, 928, 1065, 1080, 1092 (also
"Gemini 4 Carbon"), 1111, 1140, 1421; ADVISOR file names `*.astra63-*.txt`. Not forbidden by the brief; make it one
way. If anonymous: FINDINGS:190 → `an outside model's (from another vendor, as a hostile referee:`.

### H5. DEAD-ENDS.md:31 vs :41 — "none changes … by the ×1.3 set as the bar" next to "×1.7–1.8"
Line 41: "a layout keeping both would reach ×1.7–1.8" — that is an in-principle ceiling for a layout nobody has
(X6b NOTES:66–67), but read beside line 31 it looks like a gain above the bar. Replace `(… a layout keeping both would reach ×1.7–1.8)` with `(… an ideal layout keeping both, which is not known to exist, would reach ×1.7–1.8)`.

### H6. FINDINGS.md:22 — "The constructive form of conjecture 6 (`conj6constructive`) is untouched."
There is a negative probe (C6C, same file line 162 ff.). Replace with
`The constructive form of conjecture 6 (`conj6constructive`) is open; a probe of explicit families is negative (below).`

### H7. EXPERIMENTS.md:418 — "The method gives 0.6386·b − O(log b); `numerics` proves 0.637" next to a theorem with 0.633
A reader may think the package proves 0.637. Append: `; the final statement uses θ = 633/1000, with room.` (Not verified
here what `numerics` states; only the wording.)

### H8. FINDINGS.md:258–263 — "The route differs from the written proof in eight places" followed by six items
Add "among them:" before the list, as FINDINGS:238 and 468 do for the other packages.

---

## Checked and consistent (no finding)

Thresholds and constants that agree everywhere they appear: conj6 θ = 633/1000 (0.633), 0.6405 (`theta_I`, limit
0.64053), written 0.635 with B ≈ 2^16000, b mod 5 ≠ 1, the `Admissible` qualifier on `conj6_theta` and its
"some B" (FINDINGS:128–129, README:45); conj10 c = 1/8, B = 2^80000, 4 ∤ k, written c = 0.79 and k ≥ 36369, even
bases with b mod 5 ≠ 1 and the witnesses qualifier for `conj10_even` (README:49, FINDINGS:270–277); ladder 447,
D = (37548(m + 4) + 2)(⌊log₂ b⌋ + 1), ⌊log₂ b⌋ ≥ 6064 at m = 2, the congruence-set qualifier and "lower bound only
through A_b, b even" (README:65, FINDINGS:365–377); digit-sum thresholds 151.38 / 946.23 / 5650.73 (≈ 2^219, 2^1366,
2^8153), the three stages at k = 4 and their infima, 2^40 / 2^237 / 2^1190, 2^28 / 2^166 / 2^848, D at k = 4
(1119, 4383, 17055), the ε-form's "positive leading coefficient and P ≥ 0 on ℕ" in every Lean-threshold sentence;
the CLT bound 180·(ln b)^(2/3)·b^(−1/6), 0.0292 at 2^100 + 1, "not in Lean"; conjecture 5: b ≥ 6, 5567^447 ≈
2^5561.88, 2^5564 for R, k ≥ b⁴, the five exceptional pairs, "not proved", `MinorArcBound` a hypothesis;
conjecture 12: 100,000, 𝓔 with 36,820 of 975,001 (3.8 %), 8,252 certificate primes, 30,243 cross-check primes (in
`PROOF2.md` only), 297,712 classified elements; counts for conjectures 8 and 9; REP numbers. Every path cited in
README, FINDINGS and DEAD-ENDS exists in the working copy (relative paths resolved; `C12/halfblock.c`,
`verify_director.py`, `C10S3/PROOF-NX.md`, `PROOF-PRIMES.md`, `PUSH24/V/check2/VCheck.lean`, `theoremC_d3`,
§-references `C10U/PROOF.md` §1, `PUSH24/V/PROOF.md` §0.5, `NOTES.md` §6, the BLUEPRINT §4s). Every EXPERIMENTS
identifier cited in README/FINDINGS/DEAD-ENDS exists. No second-person address found in the four top files. Named
people: Dan Stoyell (author), zeolite and D. Zelenskii (credited upstream), and authors of cited papers only.
