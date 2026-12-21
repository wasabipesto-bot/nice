# Fact-check of `PUBLIC/RESULTS.md` (2026-12-21, 06:02–06:10 UTC by `date -u`)

One checker, alone, read-only except for `PUBLIC/RESULTS.md` and this file. The page as received is kept at
`PUBLIC/results-check/RESULTS-before-check.md`. Lean statements were read in the public working copy
`~/projects/niceness-conjectures/` (head `d6fdf73`, 2026-12-21 05:12 UTC); his statements in the clone at
`7eb2feab` (`../2026-11-external/dan-1130/conjectures/lean/NicenessConjectures/`). About 120 factual statements were
checked. The page is now 130 lines.

## Sentence by sentence

| page (old line) | verdict | checked against | old → new, and why |
|---|---|---|---|
| 3 definition of nice, 69 | true | his `Basic.lean` `Nice`; `PUBLIC/README.md` 3–4 | |
| 5–6 authors; Lumen; "each contribution cited … at least two AI referees" | true | C5.7 (three), C5.5 (two), C12.72 Trust, C12.70/71, CLT.2 (two), C10.2 (two) | |
| 6–7 "No mathematician has read any of the proofs or of our Lean statements" | corrected | `PUBLIC/README.md` 18–19 ("no human"); `DAN12/README.md` 307, 316; `DECIDED.md` 323, the request of 2026-12-14 19:06 ("my AI-less intuition", a human contributor proposing edits to the C6 algorithm) | → "No mathematician is known to us to have checked any of the proofs or our Lean statements." The record can say only what it knows; a human contributor has engaged with one of the written algorithms, and Dan wrote (hence read) the statements of item 2. |
| 8–9 "so far only AI agents have" | corrected | same | → "as far as we know, only AI agents have" (same reason). |
| 7–8 meaning of **Lean** | true | `PUBLIC/README.md` 23; every audit's axiom lines | |
| 9 searches settle no priority | true | `L7/2026-12-09-dmr-problem2.md` 112–115 | |
| 13 table: "Problem 2 …, open for d ≥ 3" | corrected | L7 note 39–44 | → "stated open for d ≥ 3": that is DMR's 2011 sentence, not a current determination. |
| 14–16 table rows 2–4 | true | items below | |
| 22–26 statement of `digit_sum_local_limit` (hypotheses, quantifier order ∀ε ∃m₀ ∀m ∀s, window, R_P, U_w, relative error) | true | `Headline.lean` 134–147; `DigitSumCore` definitions in `LEANC/digitsum-exact/README.md` 77–106; `AUDIT.md` §2 | |
| 26–27 B₀(2) ≤ e^151.38, B₀(3) ≤ e^946.23, B₀(4) ≤ e^5650.73 | true | `LEANC/digitsum-exact/AUDIT.md` §6: B₀(d) = e^{x₀}, x₀ = 151.3753…, 946.2243…, 5650.7209…, Lean brackets (151.37, 151.38] etc. | "≤" is right; "=" (in `FINDINGS.md`) is a rounding. |
| 27 "b need not be a prime power" | true | `hb : B0 d ≤ b`, `b : ℕ` | |
| 27–28 2^28, 2^166, 2^848 (d = 2, 3, 4) | true | `HeadlineBest.lean` 83–94; `AUDIT-HEADLINE.md` HeadlineBest section | |
| 28–30 Theorem C: w ≥ b, 0 ≤ C ≤ 0.33√(ln w), count = m R_P U (1+η)(1+ϑ), \|η\| ≤ (b−1)/m, \|ϑ\| ≤ 25(C+1)D/√w + 0.43 w^(−1/3) + 1.48 b^(−1/2) w^(−0.0465) | true, one word corrected | `TheoremC.lean` 152–171: count = m(b−1)ν U(1+ϑ) and (b−1)ν = R_P(1+η) | "side conditions on m and the leading coefficient" → "… and the coefficients": the condition on m is m ≥ (d·H)² with H the height of the lower coefficients. Case (β) is omitted by the page (a sufficient case is stated; fine). |
| 31–32 bibliographic data | true as far as the record goes | `DAN12/C10U/PROOF.md` 178–179; L7 note 3–5 (journal data from Semantic Scholar, secondary) | |
| 32–34 the quotation of Problem 2 | corrected (caveat) | `L7/2026-12-09-dmr-problem2.md` 39–48 (verbatim extraction: "for any integer k is close to ((q−1)/2) d x log_q x, give the number … = k}." and "But, as the estimate (2.1) is not uniform in α Problem 2 remains open for d ≥ 3.") | The words outside the bracket are verbatim from our extraction ("But," falls inside the elision). The old caveat ("our reading of a garbled formula") did not say what was replaced. New: "(Authors' preprint, machine-extracted, formulas transcribed by us; the bracket is our reading of "is close to ((q−1)/2) d x log_q x", second x taken for an error; a stray brace dropped; not compared with the printed article.)" Sufficient: every departure from the extracted text is now named. |
| 35–36 "Still open: bases below these thresholds; k outside the window; …" | corrected | `DAN12/C10U/PROOF.md` 188–189 ("not claimed"); L7 note §1 (for d = 2 DMR say the methods of [17], [7] "permit to answer" the problem) | → "Not covered here: …". "Still open" asserted a state of the literature the record does not establish, and for d = 2 DMR say it is within reach. |
| 37–40 Lean names and files; "rebuilt, and the statements audited, by AI agents that did not write them" | true | `Headline.lean` 139, `TheoremC.lean` 152, `HeadlineBest.lean` 85 (namespace `DigitSum`); `AUDIT.md` 1–18; `AUDIT-HEADLINE.md` 1–30, 295–360 | |
| 41 "about sixty lines of definitions" | true | `FINDINGS.md` 895 | |
| 41–42 15,400 words; four AI readers; no error or gap in the theorems | true; "no human one" softened | `wc -w` 15,403; `C10U/PROOF.md` 10–12 (director, two independent checkers, the outside referee: "No reader found a mathematical error or a gap in Theorems A, B, C") | "and no human one" → "and no known human one" (as above). Not added: the outside model that refereed it had proposed the inverse-theorem route of the conjecture-10 proof from which Theorem A descends (`FINDINGS.md` 626–627); the page claims no independence for it and the Lean proof does not depend on it. |
| 43–44 searches 2026-12-09 and 2026-12-11, no zbMATH, no MathSciNet, nothing for deg ≥ 3 | true | L7 note 60, 77–78; `L7/2026-12-11.md` 36–38 | |
| 44–46 "only a qualified answer"; "the cited open-problem statement is historical, not evidence of current priority" | true, verbatim | `ADVISOR/.reply-1210-c10dref-astra.txt` line 61 (the raw report; only the capital T differs); the report concerns the prime-power version (C10D) | Not in `ADVISOR/2026-12-10-c10d-referee.md` as a verbatim quote (that file is the director's summary); the verbatim source is the raw reply. |
| 46–48 "I would not certify the exact identification … from the material supplied" | true, verbatim; context corrected | `ADVISOR/.reply-1211-c10uref-astra.txt` line 58 | "on the final text" → "on the every-base text": the referee read the first version of the unified document (`PROOF-v1.md`); the document was revised after it. |
| 48–49 Tao, 254B Notes 1, 2010, Exercise 21, known in shape without explicit exponents | true | `L7/2026-12-11.md` 29–43; `C10U/PROOF.md` 173–177 | |
| 50–51 Start: README section, 108 lines | true | public README lines 36–143 | |
| 54–55 I_b, A_b, D(n) | true | his `Basic.lean` 46, 53–85 | |
| 59 row 5: statement; `F5C.conj5_holds`; b₀ = 20 | true; attribution added | his `Statements.lean` 137–138; `Final.lean` 266–271; `F5C/conj5c/AUDIT.md` 8–11; EXPERIMENTS C5.8 ("it formalises the contributed C5.5") | "b₀ = 20" → "b₀ = 20 (by a change of construction due to Lumen)": the header promises Lumen is named where it is the author; C5.5 (checked twice) is Lumen's. |
| 59 "in writing for every b ≥ 2 (Lumen; three AI readings)" | true | C5.7 | |
| 60 row 6: statement, θ = 0.633, b ≥ 2^100 | true | his `Statements.lean` 143–147, `Admissible` in `Basic.lean`; `Main.lean` 359; `LEAN610/conj6/AUDIT.md` 140–142 | |
| 61 row 6 constructive: one program, cost ≤ C·b^e, family 2^k, k ≥ 3, 4 ∤ k; C = 5191, e = 3; 25 exponents below 36 by `Classical.choice` | true | his `Statements.lean` 149–155, `powTwoFamily`; `Conj6Full/Main.lean` 79; `F6FULL/conj6full/AUDIT.md` 12, 28–30, 309–310; 25 = #{3 ≤ k ≤ 35, 4 ∤ k} | |
| 62 row 7: statement, c₀ = 100, C = 1024; "also proved by another contributor … before or at the same time" | true | his `Statements.lean` 159–184; `LEAN7/pkg/Conj7/Main.lean` 183–184; `PUBLIC/README.md` 464–465; `DAN12/README.md` 342 (zeolite's proof "the same day as ours") | |
| 63 row 10: statement, c = 1/8, b ≥ 2^80000 | true | his `Statements.lean` 226–233; `Conj10/Main.lean` 154–155 | |
| 64 rows 8, 9: statements; 0.971, 0.972, 0.895; 2,349 against 2,338.16; recounts | true | his `Statements.lean` 186–222; `FINDINGS.md` 2035–2039; EXPERIMENTS C8.1, C8.2, CUBE.1, CUBE.3; `PUBLIC/README.md` 183–200 | |
| 66–68 his repository; listed 5, 6 (existence), 7, 8, 9, 10, 11 as settled on 2026-12-18; 1 to 4 open | true | `L7/2026-12-18.md` 149–150; `PUBLIC/README.md` table | |
| 69–70 types are his `Niceness.conj…` at `7eb2feab`; each package rebuilt and audited by an agent that did not write it | true | `LEAN7/CHECK.md` §§1–2; `F5C/conj5c/AUDIT.md` 15–22; `LEAN610/conj6/AUDIT.md`; `LEAN610/conj10/AUDIT.md`; `F6FULL/conj6full/AUDIT.md` | |
| 71 file lengths 270, 122, 120 | true | `wc -l` of the clone | |
| 72 "our agents found no mis-statement" | true | `FINDINGS.md` 2041 | |
| 72–73 he rebuilt the Lean proof of 10 and the first of 5 (b₀ = 4096), re-verified every listed hit of 8 and 9, per his page read 2026-12-12 and 2026-12-13 | true, attributed | `DAN12/README.md` 307 (2026-12-13, `78c7ee9`), 316 (2026-12-12, `a85038f`); `JOURNAL.md` 128 | |
| 75–76 Start: last section of `FINDINGS.md`, 59 lines; `conj10` 8 lines | true | public `FINDINGS.md` 2007–2065; `Statements.lean` 226–233 | but see the stale sentence below. |
| 80–81 statement of conj 12 | true | his `Statements.lean` 262–268 (digits least significant first: the a-run is the leading one) | |
| 81–82 open on his page 2026-12-18; settled here since 2026-12-19 (C12.72) | true | `L7/2026-12-18.md` 150; EXPERIMENTS C12.72 | The limits follow in the same item (written + computations, AI referees, not Lean, not read by a person), as the record states them. |
| 83–86 (i): b mod 5 ≠ 1 with `F12S.propV_holds` for the rest; two programs to 10⁵; one to 10⁶ with 5,309 re-run; one cluster run to 1.6·10⁷; 355 in full, 600 on every value; second run prepared, not run | true | `PropV.lean` 159 (hypothesis 5 ∣ b − 1 ∨ (b − 1) % 4 = 2); `Remaining10.lean` 20–25; `PUSH24/XII6/anvil/RESULT.md` 56–70, addendum; C12.81; `DECIDED.md` item 16 | |
| 87–90 the end, ⌈m/10⌉, and the 11-class relation | true; paraphrase marked | `PUSH24/XII15/PROOF.md` §0–§1; C12.81 ([C12] with ⌈L/2⌉ ≥ ⌈m/10⌉) | "(the length over which …" → "(roughly, the length over which …": K uses the forced digits after leading zeros, with a cap L − 1 and the convention K ≥ 7. |
| 91–93 Theorem S for m ≥ 2·10¹⁷; two independent readings; route sketched by an outside model; extended to every m > 16,000,000 by Lumen (PRs 60–106) | true | `XII15/PROOF.md` 1–12, 64–70 ((a) from 10¹⁶, (b) from 2·10¹⁷); C12.42; C12.62, C12.63 (i), C12.64–C12.71 | |
| 93–95 every contributed step read by at least two referees; computed parts re-run in full by a referee's program; chain read a third time; 1.6 % | true | C12.72 Trust; C12.63 Trust ("the tightest of them holds by 1.6 %") | |
| 95–99 (iii) `conj12_of_remaining10`, 23 hypotheses, three computations of (i); `F12C.conj12_ge` (b ≥ 10^5,592,406 + 1), `F12.conj12_prime` (b ≥ 2²⁴ = 16,777,216, b − 1 prime) | true | `Remaining10.lean` 19–104 (23 fields), 161; `F12C/Main.lean` 24; `F12/Main.lean` 15 | |
| 100–103 11 written, 12 computations (designers' assessment); weak points; search 2026-12-18 | true | C12.72 "Since (2026-12-20 19:08 UTC)"; `L7/2026-12-18.md` 15–30 | |
| 104–105 Start: lines 19 to 104 | true | public `Remaining10.lean` | |
| 111–113 (i) `Edge.LLN` | true | `LLN.lean` 298–302 (ℓ = `Nat.log 2 b` = ⌊log₂ b⌋) | |
| 114–115 (ii) 180·(ln b)^(2/3)·b^(−1/6), μ_b, σ_b; Lumen's 100·(ln b)^(3/4)·b^(−1/4) | true | CLT.1 Corollary A; CLT.2 | |
| 116–118 (iii) interval law, m_i ≥ b^0.999, (1 + o(1)) | true | C10.2; `contrib/lumen/interval-law/PROOF.md` 11–33 (δ = 1/1000; any union of residue classes, so all of I_b) | |
| 119–120 no posed problem; no paper found 2026-12-06 | true | `L7/2026-12-06.md` 19–21, 125–126 | |
| 121–126 checks of (i)–(iii) | true | `PUSH24/E/edge/AUDIT.md` 8–31, §4.1–4.2; CLT.1 Check and Second reading; CLT.2; C10.2 ("PROVED, WITH THE GAPS FILLED") | `Edge.E1` is `EquiK.lean` 164, namespace `Edge`. |
| 127–130 not claimed; Start (64 lines, line 298) | true | public `AUDIT.md` 139–202 | |

No statement was removed. One layout change without a change of fact: the (i)–(iii) paragraph of item 3 re-wrapped
to keep the page at 130 lines.

## Links

Every relative link on the page resolves in the public working copy at `d6fdf73` (22 targets checked by `test -e`);
the one external link is his repository. **The page itself will not be published as things stand:**
`PUBLIC/publish.py`, `handwritten()` (line 506), copies README, DEAD-ENDS, CONTRIBUTING, OPEN and LICENSE only;
`RESULTS.md` must be added there (not done: outside my one editable file).

## Open points of `RESULTS-SOURCES.md`

| # | settled? | how |
|---|---|---|
| 1 Problem 2 wording | settled | the page quotes only words of our extraction, and now names each departure (bracket, stray x, brace). What would settle it fully: comparison with the printed article (doi 10.1112/jlms/jdr003). |
| 2 referee wording | settled | all three quotations are verbatim in the raw replies (`ADVISOR/.reply-1210-c10dref-astra.txt` 61, `.reply-1211-c10uref-astra.txt` 58). |
| 3 B₀ "=" vs "≤" | settled: "≤" | B₀(d) = e^{x₀} with x₀ < 151.38 etc. (audit §6). `FINDINGS.md` 724 ("B₀(2) = e^151.38, …") is a rounding and should read "≤" (not edited). |
| 4 "No mathematician has read" | weaker statement kept | "known to us … checked". What would settle it: asking Dan (and the human contributor of 2026-12-14) whether they read any proof. |
| 5 his page may have moved | not settled | last recorded head `58492d5` (2026-12-16), read 2026-12-18; the page dates its claim. A fresh read of his `conjectures/README.md` would settle it. |
| 6 stale sentence | not editable here | `DAN12/FOR-DAN.md`, last section "The Lean statements …", bullet beginning "**`conj12`** is not proved. In Lean, audited: …" (`DAN12/FOR-DAN.md` 2064, public `FINDINGS.md` 2026) should say that conjecture 12 is recorded as settled since 2026-12-19 (C12.72), not proved in Lean as a whole. The page sends readers to that section (item 2, Start), so this should be fixed before sending. |
| 7 J/K paraphrase | settled | marked "roughly". |
| 8 "at least two AI referees" | settled | true of every contribution cited (C12.52, one referee, is not cited and not an input). |
| 9 independence of the outside referee | left as is | the page claims no independence for it; noted in the table above. |
| 10 b mod 5 ≠ 1 in (i) | settled | the page follows the correction (`PUBLIC/README.md` 273). |
| 11 classification in one sentence | settled | C12.62, C12.63 (i), C12.64–C12.71 (H) together give it for every m > 16,000,000 (5 ∤ m, m ≢ 2 mod 4); "extended … by Lumen" is true. |
| 12 lengths and line numbers | settled for `d6fdf73` | `FINDINGS.md` grows; re-check "59 lines" at the next publish. |
| 13 publication | not settled | see Links. |
| 14 23 hypotheses | settled | 23 fields counted in `Remaining10.lean` 19–104. |

## Not checked

- The printed article of Drmota, Mauduit and Rivat (no web access; not in our files).
- Dan's current page (no web access); the page relies on our reading of 2026-12-18.
- The proofs themselves; Lean builds (not allowed on ivory). Verdicts on correctness are the record's.
- Nothing of mine is left running (`ps` at 06:08 UTC).
