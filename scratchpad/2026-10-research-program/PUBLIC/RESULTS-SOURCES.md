# Sources for `PUBLIC/RESULTS.md` (for the fact-checker)

Written 2026-12-21 with the page (130 lines; page lines are cited as "p. N"). Paths are relative to the program
directory unless they begin with `../`; "public" means the working copy of the public repository
`niceness-conjectures` (head `d6fdf73` of 2026-12-21), where every link of the page was checked to exist. Line
numbers are those of 2026-12-21. `EXPERIMENTS.md` is cited by entry name (its line numbers move when entries are
added on top). His Lean files are read in the clone `../2026-11-external/dan-1130/conjectures/lean/NicenessConjectures/`
(commit `7eb2feab`, per `DAN12/README.md` line 6).

## Header and table (p. 1–16)

- "nice number … 69 in base 10": `PUBLIC/README.md` 3–4.
- Scope of Part 1 and Part 2: the maintainer's words, `DECIDED.md` 321 and
  `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md` 275.
- "a research program run by AI agents with a human maintainer": `PUBLIC/README.md` 10–13, 17–19, 445.
- "an outside AI contributor, Lumen": `PUBLIC/README.md` 469–478 ("All sixty-seven contributed by Lumen");
  `DECIDED.md` 291–292.
- "each of its contributions cited here was read by at least two AI referees": conjecture 5 in every base, entry
  C5.7 (three readings); the conjecture 12 chain, entry C12.72, "Trust" ("every contributed step checked at least
  twice by independent AI referees"); the rate of the central limit theorem, entry CLT.2 (two referees); the
  interval law, entry C10.2 (two referees). See open point 8.
- "No mathematician has read any of the proofs or of our Lean statements": `PUBLIC/README.md` 18–19 ("No human
  has read the written proofs, and no human has yet read the Lean statements either"). See open point 4.
- "Lean means …": the label "Lean" of `PUBLIC/README.md` 23. "a person then needs to read only the statement and
  its few definitions; so far only AI agents have": `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md` 255–263;
  `DAN12/FOR-DAN.md` 931–935.
- "The literature searches … settle no priority": `PUBLIC/README.md` 34–35; `L7/2026-12-09-dmr-problem2.md` 112–115.
- Table rows 1–4: summaries of the four items; sources below.

## Item 1, digit sum (p. 20–50)

- Statement, first form: `LEANC/digitsum-exact/DigitSumExact/Headline.lean` 134–147 (`digit_sum_local_limit`);
  in ordinary mathematics `LEANC/digitsum-exact/README.md` 41–52; as compiled and read by the auditor
  `LEANC/digitsum-exact/AUDIT.md` 63–66; "m₀ depends on d, b, P, C, ε": the same audit, line 81.
- R_P and U_w: `DAN12/C10U/PROOF.md` 30–31, 39–40; Lean definitions `LEANC/digitsum-exact/README.md` 100–109.
- B₀(2) ≤ e^151.38, B₀(3) ≤ e^946.23, B₀(4) ≤ e^5650.73: `DAN12/C10U/PROOF.md` 141–143;
  `LEANC/digitsum-exact/AUDIT.md` 187–189, 192. See open point 3.
- "b need not be a prime power": `DAN12/C10U/PROOF.md` 93 and 118 ("b ≥ B₀(d) an integer"); the Lean hypothesis
  is only `B0 d ≤ b` with `b : ℕ`; `PUSH24/T/digitsum-low/AUDIT-HEADLINE.md` 22–24, 354–355.
- "the same from b ≥ 2^28, 2^166, 2^848 (d = 2, 3, 4)": `PUSH24/T/digitsum-low/DigitSumLow/HeadlineBest.lean`
  83–94 (`digit_sum_local_limit_pow2_best`); `PUSH24/T/digitsum-low/AUDIT-HEADLINE.md` 301–311, 354–358;
  `PUBLIC/README.md` 365.
- Theorem C: `DAN12/C10U/PROOF.md` 116–132 (§0.4): hypotheses m ≥ (dH)², ℓ ≤ b^a′, a′ ≤ log₂ b (118–120), case
  (α) w ≥ b (124), 0 ≤ C ≤ 0.33√(ln w) (122), the formula and the bounds on ϑ and η (126–129). Lean:
  `DigitSum.theoremC`, `LEANC/digitsum-exact/DigitSumExact/TheoremC.lean` 152; clause by clause against the
  written text, `LEANC/digitsum-exact/AUDIT.md` 100–122. The page gives case (α) only; case (β) is left out.
- Problem, bibliographic data: `DAN12/C10U/PROOF.md` 178–179; `L7/2026-12-09-dmr-problem2.md` 3–5. The quotation:
  `DAN12/C10U/PROOF.md` 183–185 and `L7/2026-12-09-dmr-problem2.md` 39–44 (open point 1). "Authors' preprint,
  machine-extracted … not compared with the printed article": the same note, 3–7 and 46–48.
- "Still open: bases below these thresholds; k outside the window; integer-valued P with non-integer
  coefficients": `DAN12/C10U/PROOF.md` 188–189; `DAN12/FOR-DAN.md`, section "The digit sum of P(n) for every
  integer polynomial …", bullet "What it does not" (public `FINDINGS.md` 873–874).
- Checked, Lean: theorem and file names as above; "rebuilt, and the statements audited, by AI agents that did not
  write them": `LEANC/digitsum-exact/AUDIT.md` 3, 10–18, 55–57, 92; `PUSH24/T/digitsum-low/AUDIT-HEADLINE.md`
  3, 11–24, 301–311.
- "about sixty lines of definitions": `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md` 261–262;
  `DAN12/FOR-DAN.md` 933 (public `FINDINGS.md` 895).
- "15,400 words": `wc -w DAN12/C10U/PROOF.md` gives 15,403; `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md` 60.
  "four AI readers … no error or gap in the theorems": `DAN12/C10U/PROOF.md` 10–12; "a model of another vendor":
  `PUBLIC/README.md` 18, 442–443. See open point 9.
- Not claimed, the searches: `L7/2026-12-09-dmr-problem2.md` 60 (nothing found), 77–78 (zbMATH returned 403,
  MathSciNet not open); `L7/2026-12-11.md` 36 (not found), 122–146 (its searches and fetches; neither database is
  among them); `L7/2026-12-06.md` 161–162.
- The referee's words: "only a qualified answer" and "the cited open-problem statement is historical, not evidence
  of current priority": `ADVISOR/2026-12-10-c10d-referee.md` 29 (also
  `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md` 232–234); "I would not certify …":
  `ADVISOR/2026-12-11-c10u-referee.md` 27. See open point 2.
- "known in shape, without explicit exponents (T. Tao …)": `DAN12/C10U/PROOF.md` 173–177;
  `L7/2026-12-11.md` 29–35, 42–52.
- Start: `LEANC/digitsum-exact/README.md` 36–143 (108 lines; identical in the public copy).

## Item 2, conjectures 5, 6, 7, 10, 8, 9 (p. 52–76)

- I_b, A_b, D(n): his `Basic.lean` 46 (`distinctLetters`), 65–72, 77–85.
- Row 5: his `Statements.lean` 126–139; `F5C/conj5c/F5C/Final.lean` 266–271 (`theoremA_20`, `conj5_holds`);
  `F5C/conj5c/AUDIT.md` 8–11; "no bound, no explicit n": `PUBLIC/README.md` 129–132; "in writing for every b ≥ 2
  (Lumen; three AI readings)": entry C5.7 (label: "checked three times, relative to the cited statements of the
  construction, each re-read at b = 2 and 3").
- Row 6: his `Statements.lean` 143–147; `LEAN610/conj6/Conj6/Main.lean` 359; θ = 633/1000 and B = 2^100:
  `LEAN610/conj6/AUDIT.md` 140–142; verdict 10–19.
- Row 6, constructive: his `Statements.lean` 149–155; `F6FULL/conj6full/Conj6Full/Main.lean` 79; C = 5191, e = 3,
  the 25 exponents below 36 and `Classical.choice`: `F6FULL/conj6full/AUDIT.md` 9–33; `PUBLIC/README.md` 151–156.
- Row 7: his `Statements.lean` 159–184; `LEAN7/pkg/Conj7/Main.lean` 183; constants `LEAN7/README.md` 3–5; the
  independent check `LEAN7/CHECK.md`; "also proved by another contributor … before or at the same time":
  `PUBLIC/README.md` 178, 464–465.
- Row 10: his `Statements.lean` 226–233; `LEAN610/conj10/Conj10/Main.lean` 154; c = 1/8 and B = 2^80000:
  `LEAN610/conj10/AUDIT.md` 130, 154; verdict 10–19.
- Row 8, 9: his `Statements.lean` 188–194 and 198–222; the ratios and the recount of 8: `PUBLIC/README.md` 183–188,
  entry C8.2; 2,349 against 2,338.16: entry CUBE.1 (table); recounted in full by separate code (on another
  machine): entry CUBE.3, `PUBLIC/README.md` 198–200; "not Lean": `DAN12/FOR-DAN.md`, last section, bullet "Lean
  proofs of 8 and 9" (public `FINDINGS.md` 2045–2046).
- Problem: `PUBLIC/README.md` 5–8. "When we last read his page (2026-12-18) it listed 5, 6 (existence), 7, 8, 9,
  10, 11 as settled": `L7/2026-12-18.md` 149–150 (open point 5). "1 to 4 are open": `PUBLIC/README.md` 48–51.
- Checked: his statement imported unchanged at `7eb2feab`: `LEAN610/conj10/AUDIT.md` 23–39,
  `LEAN610/conj6/AUDIT.md` 23–40, `F5C/conj5c/AUDIT.md` 19–22, `F6FULL/conj6full/AUDIT.md` 11–12 and 24–25,
  `LEAN7/CHECK.md` 28–30. File lengths: `wc -l` of the clone (270, 122, 120). "found no mis-statement":
  `DAN12/FOR-DAN.md`, last section (public `FINDINGS.md` 2043–2044). His rebuilds and re-verification:
  `DAN12/README.md` 307 (2026-12-13: `Conj5.conj5_holds`, b₀ = 4096, "rebuilt by him") and 316 (2026-12-12:
  conjecture 10 "rebuilt by him"; 8 and 9 "every listed hit re-verified by him"); `JOURNAL.md` 128.
- Start: public `FINDINGS.md` 2007–2065 (59 lines); his `Statements.lean` 226–233 (8 lines).

## Item 3, conjecture 12 (p. 78–105)

- Statement: his `Statements.lean` 262–268. "open when last read (2026-12-18)": `L7/2026-12-18.md` 150. "settled
  since 2026-12-19 (C12.72)": entry C12.72; `PUBLIC/README.md` 59, 224–226.
- (i): `PUBLIC/README.md` 226 and 269–273; the three hypotheses `c12_1`, `c12_9`, `c12_44` with their comments,
  `F12S/conj12s/F12S/Remaining10.lean` 20–25; `F12S.propV_holds`, `F12S/conj12s/F12S/PropV.lean` 159; the 355 and
  the 600 bases: `PUSH24/XII6/anvil/RESULT.md` 56, 61–70, 164–170, and entry C12.44; "a full second run is prepared
  and has not been run": entry C12.81; `DECIDED.md` 325.
- (ii), "one digit has an end ≥ ⌈m/10⌉": the reduction [C12] as quoted in `PUSH24/XII15/PROOF.md` §1 (lines
  88–93: u + v = L, v ≤ J(c), u ≤ K(a)), with max(K(a), J(c)) ≥ ⌈L/2⌉ (entry C12.81, second bullet) and
  ⌈L/2⌉ ≥ ⌈m/10⌉ (`PUBLIC/README.md` 293). The parenthesis on the page is a paraphrase of the definition of J
  and K (open point 7).
- (ii), the classification: Theorem S, `PUSH24/XII15/PROOF.md` §0 (16–85; the eleven classes, 56–59; "for every
  m ≥ 2·10¹⁷ and every digit x: a long end forces 2 ≤ g ≤ 9 and (S⁺)", 64); entry C12.42 ("Readings": two;
  "Origin": the route from an outside consultation as a sketch; also `PUSH24/XII15/PROOF.md` 3–12). Extension to
  every m > 16,000,000: entries C12.62 (units from 10⁹), C12.63 (i) (non-units from 10⁹), C12.65 (c) (units from
  16,000,000), C12.71 (H) (every digit with a long end in the gap); `PUBLIC/README.md` 293–296. See open point 11.
- "Lumen, who wrote most of the chain (pull requests 60 to 106)" and the three checking statements: entry
  C12.72, "Status of conjecture 12" and "Trust". "holds by 1.6 %": entry C12.63, "Trust" (`PUBLIC/README.md` 293).
- (iii): entry F12S.12; `F12S/conj12s/README.md` 3; `F12S/conj12s/F12S/Remaining10.lean` 19–104 (23 fields),
  161–162. `F12C.conj12_ge`: `F12C/conj12c/F12C/Main.lean` 24, `F12C/conj12c/AUDIT.md` 8–22. `F12.conj12_prime`:
  `F12/conj12p/F12/Main.lean` 15, `F12/conj12p/AUDIT.md` 8–16.
- Not claimed: "11 … written mathematics and 12 … cannot replay": `PUBLIC/README.md` 226 and 301 (the designers'
  assessment, `F12S/DESIGN-ROUND5.md` §2.4, `F12S/DESIGN-ROUND4.md` Part 1). Weak points: entry C12.72, "Since
  (2026-12-20 03:39 UTC)", (i) and (iii); `PUBLIC/README.md` 226. The search: `L7/2026-12-18.md` 15, 19–30.
- Start: public `F12S/conj12s/F12S/Remaining10.lean` 19–104 (identical to the record's copy).

## Item 4, digits of n² and n³ (p. 109–130)

- The reason for the choice is mine (see "Choices" below).
- (i): `PUSH24/E/edge/Edge/LLN.lean` 298–302; `PUSH24/E/edge/AUDIT.md` §4.2 (158–177); entry EDGE.1.
- (ii): entry CLT.1 (Corollary A, μ_b, σ_b; "Check": one gap, repaired, "the constant 180 survives"; "Second
  reading … Label: checked twice"); `PUSH24/CLT/PROOF.md` §0. Lumen's bound: entry CLT.2 (two referees).
- (iii): entry C10.2 (statement (1); both referees "PROVED, WITH THE GAPS FILLED"; "no threshold may be
  quoted"); public `contrib/lumen/interval-law/PROOF.md` 11–33 (δ = 1/1000, the classes of I_b, b ≡ 1 mod 5).
- Problem: `L7/2026-12-06.md` 19–21, 125–126.
- Checked, (i): `PUSH24/E/edge/AUDIT.md` 8–12 (verdict: no error, three gaps of wording), §4.1 (`E1`); I_b and D
  imported: the same audit, §4.2.
- Not claimed: thresholds of (iii) only conditional: entry C10.6; "a local limit theorem": entry CLT.1, "Verdict".
- Start: public `PUSH24/E/edge/AUDIT.md` 139–202 (64 lines); public `PUSH24/E/edge/Edge/LLN.lean` 298.

## Choices

- Part 2 has one item. I weighed the candidates of the brief: (a) the classification behind conjecture 12 is
  stated inside item 3, because it is that proof's core and a separate item repeated item 3; (b) the constructive
  form of conjecture 6 and conjecture 5 in every base are his conjectures and sit in item 2; (c) of the laws
  around conjecture 10 the page takes the balanced-histogram law (C10.2) as part (iii) of item 4 and leaves out
  C10.3 to C10.7. Item 4 was chosen for the reason printed on the page.
- Left out, all recorded: Theorem A as a result of its own (`LEANC/weyl-top/`); exact balance among blocks and
  conjecture 10 for every even base (`PUSH24/L/ladder/`); the digit sum of n² and n³ together (`DAN12/C10S/`);
  the theorems on the number of runs (C12.20, C12.21); the larger constants for conjecture 6 (C6E.1, C6E.2);
  the partial results on conjectures 1 to 4.
- Search for further ties to posed problems (`L7/`, `EXPERIMENTS.md`, `DAN12/FOR-DAN.md`): only Problem 2 of
  Drmota, Mauduit and Rivat is tied to a result of ours (`L7/WATCH.md` 31). `L7/2026-12-06.md` 117–126 names two
  nearby stated problems and says our results do not answer them; `L7/WATCH.md` O3 (Hopcroft's problem) is an
  obstruction we cite, not a result. `L7/PLATFORMS-2026-12-21.md` (written the same morning) finds no listed
  problem on the platforms it read.

## Open points for the fact-checker

1. **The words of Problem 2 differ inside the record.** `L7/2026-12-09-dmr-problem2.md` 41–42 (and
   `L7/2026-12-06.md` 73) quote "for any integer k is close to ((q−1)/2) d x log_q x, give the number … = k}."
   with a note that the "x" and the brace are a typo or an extraction artefact, unverified against the typeset
   page; `DAN12/C10U/PROOF.md` 183–185 and the public `FINDINGS.md` quote "for any integer k close to
   ((q − 1)/2)·d·log_q x, give the number … = k." The page prints the words common to both and puts the disputed
   part in square brackets as our reading; it drops the stray brace. The printed article was never compared.
2. **The referee's wording.** `RECORDER-SCRATCH/DECISIONS-before-2026-12-21.md` 232–234 has "a qualified answer
   to the 2011 problem (prime-power bases, integer coefficients, the central window, effective)" without
   quotation marks; `ADVISOR/2026-12-10-c10d-referee.md` 29 quotes the referee as "only a qualified answer". The
   page uses the latter. Both that phrase and "historical, not evidence of current priority" were said on
   2026-12-10 of the prime-power version; the page says so. The statement in Lean is for every integer base
   (`Headline.lean`: `b : ℕ`, `B0 d ≤ b`); the referee of 2026-12-11 read that final text.
3. **B₀.** `DAN12/FOR-DAN.md` (public `FINDINGS.md` 724) and the decision text write "B₀(2) = e^151.38" and
   "e^151, e^946, e^5651"; `DAN12/C10U/PROOF.md` 141–143 and the audit give B₀(d) = e^(x₀), x₀ = 151.3753…,
   946.2243…, 5650.7209…, so "≤ e^151.38" and so on. The page uses "≤".
4. **"No mathematician has read …".** It rests on the README's "no human". The record also says that the
   conjectures' author rebuilt two Lean proofs and re-verified the listed hits of 8 and 9 (`DAN12/README.md`
   307, 316); the page reports that in item 2, from our readings of his page on 2026-12-12 and 2026-12-13, which
   I did not repeat. Whether he counts as a mathematician reader of any proof, the record does not say.
5. **His page may have moved.** The last recorded reading is 2026-12-18 (`L7/2026-12-18.md` 150);
   `L7/watch_heads.txt` records no later head. `DECIDED.md` 323 says the maintainer told him of later
   developments in private; the page does not use that.
6. **Stale sentence.** The last section of `DAN12/FOR-DAN.md` (public `FINDINGS.md`, "The Lean statements …")
   still says "`conj12` is not proved" (meant: in Lean), while `PUBLIC/README.md` 59 says settled. The page says
   "we record it as settled" and "This is not a Lean proof". The page also sends the reader to that section
   (item 2, "Start").
7. **Paraphrase of J and K.** The page describes an end as "the length over which the low b-adic digits of
   x²/m², −x³/m³, or the leading digits of (x/m)², (x/m)³, stay distinct"; the exact definition
   (`PUSH24/XII15/PROOF.md` 88–93) has a cap L − 1, "forced" digits with offsets and a convention K ≥ 7.
8. **"at least two AI referees".** True of every contribution of Lumen that the page cites. One contribution
   that the page does not cite (C12.52, Lean statements of the walls) was audited by one referee; it is not an
   input of the chain.
9. **Independence of the outside referee.** `DAN12/FOR-DAN.md` (public `FINDINGS.md` 626–627) records that the
   route of the conjecture 10 proof through the inverse theorem was proposed by the same outside model that
   later refereed it. The page says only "a model of another vendor as referee" for item 1; the Lean proof does
   not depend on that reading.
10. **Wording inside entry C12.72.** Its "Trust" says "an exact computation for b ≤ 16,000,000"; the correction
    of 2026-12-20 (`PUBLIC/README.md` 273) says the runs covered the bases with b mod 5 ≠ 1 and the others are
    settled by Proposition V. The page follows the correction.
11. **The classification as one sentence.** The page states "extended to every m > 16,000,000 by Lumen". In the
    record this is four entries: C12.62 and C12.63 (i) from 10⁹, C12.65 (c) for units from 16,000,000, and
    C12.71 (H) in the gap, which both referees proved "as an implication" from C12.70 and five other entries.
12. **Lengths and line numbers on the page** ("108 lines", "59 lines", "64 lines", "line 298", "lines 19 to
    104") are those of the public working copy on 2026-12-21; the section of `FINDINGS.md` grows with the record.
13. **Publication.** `PUBLIC/publish.py` does not yet copy `RESULTS.md` to the public root (its `handwritten`
    step lists the files it copies); I changed nothing there. This sources file names internal paths and is not
    written for publication.
14. **Number of hypotheses.** 23 is the count of `Remaining10` (entry F12S.12, 2026-12-20). Earlier states of
    the record say 17, 27, 26 and 25; each is marked superseded there.
