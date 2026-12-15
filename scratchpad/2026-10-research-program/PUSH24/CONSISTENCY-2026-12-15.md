# Consistency sweep of the public documents against `EXPERIMENTS.md`, 2026-12-15

One agent, alone, read-only except this file. Started about 03:17 UTC; this file written at 03:22 UTC (`date -u`).
Record: `EXPERIMENTS.md` (entries C6W.3 … C12.1, with Trust lines), plus the reports on disk (`CHECK*.md`,
`READING-*.md`, `contrib-checks/prN/`), `PLAN-2026-12-13.md` state log, `gh issue/pr list` (read-only). Line
numbers are those of the source files in the program tree (`PUBLIC/…`, `DAN12/…`), not of the working copy. No
mathematics re-verified. Several readings finished minutes before this sweep (03:10–03:16 UTC) and some records may
be mid-update; they are reported anyway.

## Summary

| severity | count |
|---|---|
| WRONG or contradicted in a published file | 4 |
| OVERCLAIM (public claim stronger than the record) | 5 |
| STALE label or state (published) | 8 |
| INTERNAL (unpublished files or `EXPERIMENTS.md` itself) | 6 |
| NAVIGATION / REFERENCE | 4 |
| total | 27 |

---

## A. Wrong or contradicted (published)

**1. FINDINGS row 12 says Lean covers only prime b − 1; contradicts C12.22 and README row 12.**
`DAN12/FOR-DAN.md:70` (published as `FINDINGS.md`, "What is closed" table), last column: "in Lean (audited) only for
b − 1 prime and b ≥ 2²⁴; the rest not in Lean"; same cell: "partial theorems (written proofs, checked once)" (for
Theorem M2), "for b − 1 = 9·prime proved (written, checked twice)"; and the cell never says that conjecture 12 is
reduced to finitely many bases. Against: C12.22 (`F12B.conj12_large`, every b ≥ 10^(10⁹) + 1, Lean, audited);
C12.3 + `READING-B-M2.md` (M2 checked twice); C12.12/C12.13 third readings (checked three times); C12.17, C12.19
(finitely many bases); `PUBLIC/README.md:56` already says all of this. Right: EXPERIMENTS. Replace the status cell
from "beyond it, partial theorems (written proofs, checked once): in every base, …" with:
`open; **reduced to finitely many bases**: none with b − 1 ≥ 10^8,000,000 (contributed written proof, checked three times; 10^(10⁹) + 1 and above also in Lean, audited, F12B); **verified in every base ≤ 1,000,000** (to 100,000 by two independent programs); in between, partial theorems (written proofs, checked twice or three times): in every base, no nice root has both digits in the main slow family F(m) (Theorem M2)`
and in the last column replace "in Lean (audited) only for b − 1 prime and b ≥ 2²⁴; the rest not in Lean" with
`in Lean (audited) for b − 1 prime and b ≥ 2²⁴, and for every b ≥ 10^(10⁹) + 1 (F12B); the rest not in Lean`
and "for b − 1 = 9·prime proved (written, checked twice)" with "(written, checked three times)".

**2. README credits c12-density as "checked twice"; the same README row and the record say three times.**
`PUBLIC/README.md:170–171`: "lowered to 10^8,000,000 with an explicit deficit (`contrib/lumen/c12-density/`,
checked twice here)" against `PUBLIC/README.md:56` "(contributed proof, checked three times …)", `PUBLIC/OPEN.md:46`
"checked three times", C12.19 "Third reading … Label: checked three times", `contrib-checks/pr12/CHECK-C.md` on
disk. Replace with `(contrib/lumen/c12-density/, checked three times here)`.

**3. OPEN gives the CLT two different labels.** `PUBLIC/OPEN.md:92–93` (2(f)): "(`PUSH24/CLT/`, written proof,
checked once)" against `PUBLIC/OPEN.md:121` "Checked twice: … `PUSH24/CLT/`", `PUBLIC/README.md:72` "written
proof, checked twice", CLT.1 "Second reading … Label: checked twice", `PUSH24/CLT/CHECK-B.md`. Replace with
`(PUSH24/CLT/, written proof, checked twice)`.

**4. FINDINGS gives C6M two labels within ten lines.** `DAN12/FOR-DAN.md:238` "(next paragraph; written proof
citing the Weil bound, checked twice)" against `DAN12/FOR-DAN.md:246` "checked three times" and C6M.1 "Third reading
… Label: checked three times". Replace "checked twice" on line 238 with "checked three times". (The other C6M
occurrences: item 12.)

## B. Public claims stronger than the record

**5. README row 6: "(in Lean for k ≥ 36)" for the constructive form, unqualified.** `PUBLIC/README.md:50`:
"**Constructive form:** proved for every k ≥ 27 with 4 ∤ k (in Lean for k ≥ 36) …". C6A.2: the Lean theorem is the
post-condition for the explicit root only, "no program in the repository's RAM model, no cost bound … it does not
imply `conj6constructive`". FINDINGS (`FOR-DAN.md:59, 1669–1671`) carries the qualifier; README does not. Replace
"(in Lean for k ≥ 36)" with
`(in Lean for k ≥ 36: the explicit root's correctness, without the running time; not the pinned conj6constructive)`.

**6. README row 6 label calls the k = 9, 10 Lean witnesses "audited".** `PUBLIC/README.md:50` label column: "Lean
(… witnesses at k = 3, 5, 6, 7, 9, 10, 13, audited)". C6W.3 audits five statements (k = 3, 5, 6, 7, 13); k = 9, 10
are the contributor's files, read and compiled in `contrib-checks/pr11/CHECK.md` ("checked here", C6W.2 Trust),
imported and rebuilt inside the F6W audit but not stated there. Replace with
`Lean (existence; constructive for k ≥ 36 and witnesses at k = 3, 5, 6, 7, 13, audited; at k = 9, 10 contributed Lean, checked here)`.

**7. 3·prime ≥ 3,700,000 is labelled "checked twice" without its computational qualifier.** `PUBLIC/README.md:56`
("m = 3·prime with m/3 ≥ 3,700,000"; label "twice (3·prime, …)") and `PUBLIC/OPEN.md:9` ("Proved for m/3 ≥
3,700,000"). C12.16: "Range A is not covered by either check (it was verified by separate code)"; "Not checked by
a second reader: the run README's §1 reasoning". FINDINGS (`FOR-DAN.md:1436`) keeps the qualifier. In README's label
replace "twice (3·prime, M, …" with `twice (3·prime, the range 3,700,000 ≤ M < 10,819,336 by a computation verified by separate code; M, …`; in OPEN 1(a) replace "Proved for m/3 ≥ 3,700,000" with `Proved for m/3 ≥ 3,700,000 (written proofs checked twice; 3,700,000 ≤ m/3 < 10,819,336 by a computation verified by separate code)`.

**8. OPEN says c12-effective's "§3–§4" were read three times.** `PUBLIC/OPEN.md:122–123`: "`contrib/lumen/c12-effective/`
twice (its §3–§4 three times)". C12.17: referee C read "§3.1–§3.2 and their use in §4"; "It does not cover §5, the
label count of §2, the mean of f". Replace with `twice (its §3.1–§3.2 and their use in §4 three times)`.

**9. (internal, not published) DAN12/README row 3 drops the weaker statement's qualifiers.** `DAN12/README.md:20`:
"weaker statement proved: e^(−0.1b)·|A_b| roots with the low b/10 digits of both powers distinct". Against
`PUBLIC/DEAD-ENDS.md:154` and `PUBLIC/README.md:47`: "[P, proved in the notes, not independently checked] for every
b ≥ 16 with b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·|A_b| … low ⌊b/10⌋ digits". Replace with
`weaker statement proved in the notes, not independently checked: for b ≥ 16, b mod 5 ≠ 1, e^(−0.1b − O(log b))·|A_b| roots with the low ⌊b/10⌋ digits of both powers distinct`.

## C. Stale labels or state (published)

**10. Reports on disk not yet in the record: XII12 third reading, XII5 second reading.** `PUSH24/XII12/CHECK-C.md`
(03:16 UTC, "PROVED AS STATED", no gap) and `PUSH24/XII5/CHECK-B.md` (03:16 UTC, "PROVED, WITH THE GAPS FILLED"); the
PLAN state log has both. EXPERIMENTS C12.15 still says "checked twice", C12.6 "checked once"; so do `PUBLIC/OPEN.md:121`
("Checked twice: … `PUSH24/XII12/`"), `:124` ("Checked once: `PUSH24/XII5/`, `PUSH24/XII7/`"), `PUBLIC/README.md:56`
label ("twice (3·prime …) or once (the others …)"), `DAN12/FOR-DAN.md:70` ("Theorem C, written proof, checked once")
and `:1148`. Right: the reports. First add to C12.15
`- **Third reading** (2026-12-15, PUSH24/XII12/CHECK-C.md): proved as stated, no gap; slips already in the proof's note; own witnesses for every prime in [5,077, 10⁶) and at the top of the range, 0 failures. Label: checked three times.`
and to C12.6
`- **Second reading** (2026-12-15, PUSH24/XII5/CHECK-B.md; the referee's returned text, recorded by the director): Theorem C and Corollaries P, P′, E proved, with the gaps filled (P′ monotonicity); slip: H(1/14), H(1/20) tabled rounded down (93.97, 160.61), unused by the corollaries. Label: checked twice.`
then: OPEN 3(a) move `PUSH24/XII12/` to "Checked three times" and `PUSH24/XII5/` to "Checked twice" ("Checked once:
`PUSH24/XII7/`"); README row 12 label "three times (9·prime, the middle theorem, Theorem E), twice (3·prime, M, M2,
M3, MixGF, Theorem C) or once (the others; Theorem P with an exact computation)"; FOR-DAN 70 and 1148 "checked twice".

**11. FINDINGS and DAN12 say the RAM-statement design for k ≥ 36 is "not started"; OPEN says it is under way.**
`DAN12/FOR-DAN.md:375` "estimate about 6 legs, not started" and `DAN12/README.md:23` "restricted to k ≥ 36 about 6
legs, not started" against `PUBLIC/OPEN.md:17–19` (1(e): "the pinned RAM statement of conjecture 6 restricted to
k ≥ 36" design under way) and PLAN 02:52 UTC (F6R blueprint launched; `F6R/BLUEPRINT-F6R-NOTES.md`,
`F6R/scratch-6rb-snapshot/` on disk). Replace "not started" with `a Lean design started 2026-12-15 (OPEN.md 1(e))`.

**12. C6M is labelled "checked twice" in several places; the record says three times.** `PUBLIC/README.md:50` label
"written proofs, checked twice"; `DAN12/FOR-DAN.md:59`, `:64`, `:1669–1670` "(written proofs, checked twice; …
`C6A/`, `C6M/`)"; `PUBLIC/DEAD-ENDS.md:64` "C6M.1, written proof citing the Weil bound, checked twice"; against C6M.1
"Label: checked three times", `C6M/CHECK-C.md`. Replace in each combined phrase "written proofs, checked twice" with
`written proofs, checked twice (k ≥ 27) and three times (2ᵏ − 1 prime)`; in DEAD-ENDS:64 "checked twice" → "checked
three times".

**13. README row 5 states the open bases differently from FINDINGS and OPEN.** `PUBLIC/README.md:49`: "**In writing
from b = 216** … **Open:** bases below 216 that fail an explicit interior condition". `DAN12/FOR-DAN.md:71`: "in
writing with b₀ = 216 …, also every b ≥ 20 that satisfies the interior condition IC(b) … bases below 20 and the 19
bases in [21, 70] where IC fails are open"; `PUBLIC/OPEN.md:86–88` same; C5.3 (Theorem C for every b ≥ 20 with IC; IC
fails exactly at 19 bases in [20, 400], all ≤ 70). README omits b < 20 (outside Theorem C whether or not IC holds).
Replace the "Open:" clause with
`**Open:** the bases below 20 and the 19 bases in [21, 70] where the interior condition fails (the bases 20–215 where it holds are covered by the written proof, computer-assisted); an explicit witness.`

**14. README "Reproducing" lists 13 Lean packages; CONTRIBUTING lists fifteen, and the two disagree on method.**
`PUBLIC/README.md:150–157` omits `F6A/conj6a/` and `F12/conj12p/` (both audited results in the status table) and
lists `Check.lean` only for LEANC, LEAN610, the four PUSH24 packages and F5 (F6A, F6W, F12, F12B have one too); it
tells the reader to edit `lakefile.toml` to `../../LEANC/…`, while `PUBLIC/CONTRIBUTING.md:74–102` says to create
symlinks and leave the lakefiles. Checked: every lakefile on disk uses `../<name>` paths, so CONTRIBUTING is the
accurate one. Replace the README Lean bullet with
`- **Lean:** fifteen packages (LEAN7/pkg, LEAN610/conj10, LEAN610/conj6, LEANC/weyl-top, LEANC/digitsum-crude, LEANC/digitsum-exact, PUSH24/L/ladder, PUSH24/T/digitsum-low, PUSH24/E/edge, PUSH24/V/knice, F5/conj5, F6A/conj6a, F6W/conj6w, F12/conj12p, F12B/conj12b); requirements, the symlinks that resolve their ../ paths, and each package's needs are in CONTRIBUTING.md. Then lake exe cache get && lake build (F6W/conj6w: its build.sh) and lake env lean Check.lean for the axioms (in PUSH24/T/digitsum-low/ it includes the corollary digit_sum_local_limit_pow2).`

**15. FINDINGS' build paragraph names only the older packages.** `DAN12/FOR-DAN.md:1695–1706` describes how to
build LEAN7, LEAN610, LEANC, ladder, digitsum-low, edge, F5, knice; not F6A, F6W, F12, F12B (all cited as Lean
results in the same section, `:1669–1682`). Append: `F6A/conj6a/, F6W/conj6w/, F12/conj12p/ and F12B/conj12b/ hold the constructive conjecture 6 for k ≥ 36, the kernel-checked witnesses, and conjecture 12 for prime b − 1 ≥ 2²⁴ and for every b ≥ 10^(10⁹) + 1; build notes for all fifteen packages are in CONTRIBUTING.md.`

**16. DEAD-ENDS: a row whose heading is superseded, and a stale bound.** `PUBLIC/DEAD-ENDS.md:66`: "**Why 3/4 is out
of reach of the known handles** | [P] … the digits of n control at most 0.4" — C6A.1 (every k ≥ 27), C6M.1 and the
witnesses reach 3/4 by constructions that control more than the two ends. Append to the outcome cell:
`Superseded as a barrier 2026-12-14: the block-reset root (C6A.1) and the Mersenne root (C6M.1) control far more than the two ends and are proved above 3/4; the arithmetic holds only for methods that control the two ends alone.`
`PUBLIC/DEAD-ENDS.md:97`: "far beyond the verified 10⁵" → `far beyond the bases then verified (10⁵; since C12.9, 10⁶)`.

**17. OPEN: two update dates, and work in progress here not listed.** `PUBLIC/OPEN.md:3` "Updated 2026-12-15
03:16 UTC" against `:136` "Last update: 2026-12-14." Replace line 136's date with "2026-12-15". Section 1 omits
the XII-14 prover running since 02:52 UTC (`PUSH24/XII14/`: conjecture 12 for b − 1 = d·P, every cofactor d), which
overlaps 2(a) (8·prime) listed as unclaimed, and the readings under way here (`C6A`, `XII13` third; `XII7` second;
`contrib-checks/pr14/CHECK-C.md` in progress) which 3(a) invites from outside. Add to section 1:
`- **(f) Conjecture 12, b − 1 = d·prime for every cofactor d** (a prover at work since 2026-12-15, PUSH24/XII14/; overlaps 2(a)). Ask before working on 2(a).`
and to 3(a): `Readings under way here (ask first): third readings of C6A/ and PUSH24/XII13/, a second of PUSH24/XII7/.`

## D. Internal (unpublished files, or `EXPERIMENTS.md` itself)

**18. `EXPERIMENTS.md` contradicts itself on C12.19's label.** C12.22 (line 52–53): "the lower threshold of C12.19
… stays a written proof checked twice"; C12.19 (line 113–116): "Third reading … Label: checked three times". Replace
in C12.22 "checked twice" with "checked three times".

**19. DAN12/README row 12 labels, several stale and one self-contradictory.** `DAN12/README.md:29`: "C12.10 (checked
twice)", "C12.12 (checked twice …)", "C12.13 (checked twice, with computations)" → three times (third readings,
2026-12-15); "C12.15 (checked once, with a computation)" against the same row's "C12.15 likewise checked twice" →
twice (three once item 10 is recorded); "C12.19 (contributed by Lumen, checked twice)" → three times; "C12.4 (checked
once)", "C12.5 (checked once)" → "M3 and MixGF checked twice since 2026-12-15 (G4′ part once)"; "C12.6 (checked once)"
→ twice (item 10). Row 6: "C6M.1 (… checked twice)" → three times.

**20. DAN12/README rows 1, 8, 12: stale "not yet tried" and a wrong expected count.** `DAN12/README.md:18` ("angles
not yet tried: base 32 for (n, n²)") and `:25` ("base 32 on a card … would add about 1,400 exact hits") against C1.0
(running on the M4 since 2026-12-10; frozen prediction Q₀ = 1,594.03) and `PUBLIC/README.md:45` ("about 1,600
expected exact hits"). Replace with `base 32 being counted (C1.0; about 1,600 exact hits expected by the frozen prediction)`. `:29` ("the
computation to 10⁶ (about 110 hours of the M4)") → done (C12.9); replace with `the computation to 1.6·10⁷ (running, OPEN.md 1(b))`.
Row 5 still cites LOW.2's 2^40/2^237/2^1190 as the Lean ε-form thresholds; LOW.3 lowered them to 2^28/2^166/2^848.

**21. FOR-DAN head (lines 1–50, not published) labels.** `DAN12/FOR-DAN.md:25` "central limit theorem … (written
proof, checked once" → "checked twice"; `:38` "(written proofs, checked twice; `C6A/`, `C6M/`" → item 12 wording;
`:43–44` c12-density "contributed by Lumen and checked twice here" → "checked three times here".

**22. FINDINGS-HEAD lists Dan's repository reads only to 2026-12-11.** `PUBLIC/FINDINGS-HEAD.md:9–10`: "read at commit
`7eb2feab` and again at `68f8d8c` (2026-12-02) and `8849265` (2026-12-11)"; `DAN12/README.md:56, 59, 68` record reads
at `a85038f` (12-12), `78c7ee9` (12-13) and `2c578d2` (12-14), where the page marks seven of twelve settled. Replace
"and `8849265` (2026-12-11)" with `, 8849265 (2026-12-11) and last at 2c578d2 (2026-12-14), where the page also marks 5, 6 (existence), 8, 9 and 10 as settled by this work`. (Check the 12-14 page before publishing the second clause; it is taken from the 12-13 log line.)

**23. CONTRIBUTING "Unfinished" list.** `PUBLIC/CONTRIBUTING.md:116` lists only `F6R/lean`; `F5B/conj5b/` (proved,
audit under way at 03:21 UTC) is not published yet (`publish.py` has no F5B entry), so nothing to change now; when
F5B is published, add it to the fifteen (sixteen) and to README row 5.

## E. Navigation and references

**24. README row 12 does not link the source of its headline bound.** `PUBLIC/README.md:56` "none with b − 1 ≥
10^8,000,000 (contributed proof, checked three times …)"; the "where" cell has `contrib/lumen/c12-effective/`,
`c12-continuity/`, `contrib-checks/pr4/` but not `contrib/lumen/c12-density/` or `contrib-checks/pr12/`. Add both.

**25. README Layout table misses directories the status table links.** `PUBLIC/README.md:88–125` has no row for
`F6A/`, `F6W/`, `F6R/`, `F12/`, `F12B/`, `C6A/`, `C6M/`, `PUSH24/XII8/`–`PUSH24/XII13/`, `contrib-checks/`. Add one-line
rows, e.g. `| F12/, F12B/ | conjecture 12 in Lean: prime b − 1 with b ≥ 2²⁴ (conj12p) and every b ≥ 10^(10⁹) + 1 (conj12b), each with AUDIT.md |`, `| contrib-checks/ | the checks made here of each contribution, one directory per pull request |`.

**26. OPEN 2(d) cites only issue 1 for the claim history.** `PUBLIC/OPEN.md:83–84` "(claimed and released by Lumen on
2026-12-14, issue 1)"; issues 3 and 10 were also `claim: 2(d)` (closed 20:10 and 23:21 UTC). Low; replace with
"issues 1, 3, 10".

**27. OPEN 1 bullet without a letter.** `PUBLIC/OPEN.md:21` ("Conjecture 6, constructive form at k = 11, 14, 15: a
witness search is running here") has no item letter, so it cannot be claimed or cited as `1(x)`. Prefix `(f)` (and
renumber item 17's addition to `(g)`).

---

## Checked and found consistent

- Conjecture 6 exponent lists everywhere (README:50, OPEN 2(b), FOR-DAN:59/64/367/1683, DAN12/README row 6,
  C6W.2/C6W.3): written k ≥ 27 (4 ∤ k), Lean k ≥ 36, Mersenne 13/17/19, witnesses 3, 5, 6, 7 + contributed 9, 10,
  18, 21, 22, 23, 25, 26, Lean witnesses 3, 5, 6, 7, 9, 10, 13, open 11, 14, 15; the union covers every admissible
  k except 11, 14, 15.
- Conjecture 12 thresholds: 10^(10⁹) (written, C12.17) vs 10^(10⁹) + 1 (Lean, C12.22) used correctly in every place;
  10^8,000,000 (C12.19) never described as Lean; 2²⁴ (Lean, prime), 6,880,923 (Theorem P), 10⁶ (9·prime),
  3,700,000 (3·prime), 1,000,000 (computation), 111,119–999,983 and 333,334–3,700,000 gaps: consistent across README,
  FINDINGS, OPEN, EXPERIMENTS.
- `Niceness.conj12` never called proved; conjecture 5 Lean b ≥ 4096 / written 216; `MinorArcBound` always a hypothesis.
- CONTRIBUTING: all fifteen packages exist at the paths given; every `../` dependency named matches the package's
  `lakefile.toml`; the "conjectures repository needed by every package except four" statement matches the lakefiles;
  F6W has no `lean_lib` as stated; F6R/lean has no local path as stated.
- Every experiment identifier cited in README, OPEN, DEAD-ENDS, CONTRIBUTING, FOR-DAN and DAN12/README exists in
  `EXPERIMENTS.md`.
- Paths cited in the published files exist in the program tree or (for `contrib/`) in the working copy; the only
  absent one, `contrib/lumen/c5-small`, is a claimed future directory (issue 19).
- OPEN against GitHub: PR 18 merged 2026-12-15 03:09:04 UTC as stated; issue 19 open (claim 2(e), bases below 20);
  issues 5, 7 (2(b)) closed and 2(b) correctly "unclaimed"; `contrib-checks/pr18/` has referee A in progress, B
  started, as "two referees are reading it" says.
- Running statements: base-32 count (expected finish 05:00 UTC today, no collection yet), the 16,000,000 Anvil run
  and the prime-m eventeo run, the C6S witness search, F5B (OPEN 1(d)), the three Lean designs of 1(e) (F12C, F6R,
  F6X directories present): all still in progress per PLAN.
- Labels matching disk: XII8, XII9, XII10, C6M three readings; XII2 M, M2, M3, MixGF two; CLT two; XII13, C6A two;
  XII7, PUSH24/E, PUSH24/V one; V2 three referee reports; pr4 three (label twice, by rule), pr12 three, pr2/pr14/pr16 two.
- Base-32 expected hits (README "about 1,600") match the frozen prediction (1,594.03).

Not checked: the body of FOR-DAN sections on conjectures 7, 10, the digit-sum theorems, 8, 9 (read only by grep for
labels and thresholds); EXPERIMENTS entries older than C12.1 beyond identifier existence; the working copy against
its sources.
