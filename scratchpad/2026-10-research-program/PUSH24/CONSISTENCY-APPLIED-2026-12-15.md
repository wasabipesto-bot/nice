# Consistency sweep of 2026-12-15: what was applied

The recorder worked through every item of `CONSISTENCY-2026-12-15.md` on 2026-12-15, from 03:23 to 03:26 UTC (`date -u`).
Each claim was checked against the source the item names before anything was changed. Edits were made in the sources;
the working copy was not touched. Where the final text differs from the proposal, it is given below.

| item | result | note / final text where different |
|---|---|---|
| 1 | applied | Last column, 3·prime: "(written, checked twice; 3,700,000 ≤ (b − 1)/3 < 10,819,336 by a computation verified by separate code)". Theorem C: "checked twice", after the XII5 second reading (item 10). Status cell as proposed, with the second-program clause and "(known before: ≤ 256, and 512)" kept. |
| 2 | already applied (round 40) | `PUBLIC/README.md` contributed line already said "checked three times here". |
| 3 | applied | — |
| 4 | applied | — |
| 5 | applied | "(in Lean for k ≥ 36: the explicit root's correctness, without the running time; not the pinned `conj6constructive`)". |
| 6 | applied | Label as proposed. The status clause also changed: "(in Lean for 3, 5, 6, 7, 13, audited, and 9, 10, contributed Lean checked here)". |
| 7 | applied | README label: "twice (3·prime, its range 3,700,000 ≤ M < 10,819,336 by a computation verified by separate code; M, M2, M3, MixGF, Theorem C)". OPEN 1(a): "(…; written proofs checked twice or three times; 3,700,000 ≤ m/3 < 10,819,336 by a computation verified by separate code)". The wording follows C12.16 ("Range A is not covered by either check", verified by separate code). Theorem E is now checked three times; Theorems R, D, C twice. |
| 8 | applied | — |
| 9 | applied | — |
| 10 | applied | The XII12 third reading and the XII5 second reading were recorded: EXPERIMENTS C12.15, C12.6; OPEN 3(a); README row 12 label; FINDINGS row 12 and the Theorem C and Theorem E paragraph labels. The XII5 slips were applied in `PUSH24/XII5/PROOF.md` with a dated note. Neither H value is used by any corollary: grep found no other use, and the integer bound ⌊H⌋ is unchanged. |
| 11 | applied | FOR-DAN: "estimate about 6 legs; a Lean design started 2026-12-15 (`OPEN.md` 1(e))". DAN12/README: "about 6 legs, a Lean design started 2026-12-15". |
| 12 | applied | FOR-DAN: four places. DEAD-ENDS: one place. README row 6 label. |
| 13 | applied | — |
| 14 | applied | Lean bullet rewritten as proposed, with the axioms sentence kept. |
| 15 | applied | Wording: "the constructive conjecture 6 for k ≥ 36 (the explicit root, without the running time)". |
| 16 | applied | Row 66: "Superseded as a barrier on 2026-12-14: explicit roots are proved above 3/4 (C6A.1 for every k ≥ 27, C6M.1 for prime 2ᵏ − 1) by digit formulas that hold far beyond the two ends; the arithmetic applies only to methods that control the two ends alone". C6A.1 and C6M.1 were added to the record column. Line 97: applied. |
| 17 | applied | Date line fixed. Section 1 now has (g), the XII-14 prover. 3(a) lists the readings under way: C6A and XII13 third, XII7 second, the contributed bounded-runs and run-growth third (round 40). |
| 18 | applied | — |
| 19 | applied | Also: C12.15 is now "checked three times" (item 10), and "C12.15 likewise checked twice" was replaced by "range A by a computation verified by separate code". |
| 20 | partly applied | Row 1: applied. Row 12: "the computation to 1.6·10⁷ (running, `OPEN.md` 1(b))", applied. Row 5 LOW thresholds: applied (LOW.3, audited: 2^28 / 2^166 / 2^848). **Row 8 not applied:** its "about 1,400 exact hits" is the conjecture 8 quantity on the base-32 card, and it is not clear that the frozen conjecture 1 prediction (1,594) counts the same thing. This needs the director's call. |
| 21 | applied | CLT: "checked twice". C6M: item 12 wording. c12-density: "checked twice here (the deficit three times)". |
| 22 | partly applied | The commit list now ends "and last at `2c578d2` (2026-12-14)". **The second clause was not applied** ("where the page also marks 5, 6 (existence), 8, 9 and 10 as settled"): the log line of 2c578d2 does not say what the page marks, and the checker itself asks for the page to be checked first. |
| 23 | nothing to apply | F5B is not published yet. |
| 24 | applied | — |
| 25 | applied | Five Layout rows: `C6A/`, `C6M/`; `F6A/`, `F6W/`, `F6R/`; `F12/`, `F12B/`; `PUSH24/XII8/` … `XII13/`; `contrib-checks/`. |
| 26 | applied | — |
| 27 | applied | The witness-search bullet is (f); the XII-14 prover is (g). |

Applied: 23 in full and 2 in part (20, 22). One was already done (2), and one had nothing to apply (23). Not
applied: item 20, row 8, and the second clause of item 22.
