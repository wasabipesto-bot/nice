# Clerk note for recorder round 114 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 113 is published (`1f246baf`) and synced. Read the plan's "State" entries from 12:11 UTC on that concern the
line JC and N2. The source reports and their referee reports are the authority for every statement, number and
wording; where this note and a source differ, the source wins and you say so in the hand-back. Two items, both
small. The package pin STAYS (the integration of rounds 11 and 12 is under audit: nothing about it in this round;
the published package comes from the snapshot only, 1,135 files).

## Entries for `EXPERIMENTS.md` (newest first; the record's numbering; the IDs are suggestions)

1. **TL.4 The exact one-step law of the tree at b = 2q (Propositions S and G: ours; proved; refereed once with the
   referee's own enumeration); the attempt to carry the tail law above 0.085·b did NOT close: no new range.**
   Sources: `W3/TL-2Q-JC.md` (its State section carries one dated director's note for the referee's D1 to D3),
   `W3/TL-2Q-JC-REFEREE.md`, files `W3/tl2q-jc/`, `W3/tl2q-jc-ref/`. Limits first: nothing above d ≤ 0.085·b is
   proved; TL.3 stays the range; §§4 and 5 of the report (the budget table, the inequality (SPLIT)) are
   accounting and judgement and were NOT refereed as proofs. Record, in the sources' wording:
   - **Proposition S** clause by clause as the referee lists it (the child's letters and y ≡ α·x + γ (mod q),
     α = 3r₀/2; unit nodes: forced parities, the bijection, the count c(w); even nodes: the count with the
     factor [π₃ = π₂] on D_w, the form of §1, not §0's; the diagonal term and its form when α ≡ 1; the mean of
     the overlap over γ; the next forced parities for i ≥ 2; the twins), and the levels from which each holds;
   - **Proposition G** (for i ≥ 3; it fails at i = 2, as the statement excludes);
   - [C]: the author's enumerations and the referee's own program on full trees at b = 10, 14, 22, 26, 34 (the
     table of counts, "0 failures"), the two mutation tests that fail as they must;
   - the three leads of the director, as the referee judges them: the corrections of leads 1 and 2 are true (the
     new square letter is not uniform on its free set under the sequential measure; the two sets are all used
     letters of a parity, square and cube letters together); the report's statement that the shift γ is not
     close to uniform is NOT established (its structural reason is the referee's D2; data at small q and a
     judgement remain);
   - [J], labelled: the author's accounting (the bottleneck is the split of a node's children by the next
     forced square parity; with a fair split and the crude overlap the parity count would close to y₁ = 0.218,
     d ≤ 0.109·b; with the exact overlap to b/6; b/5 fails by far) and the open inequality (SPLIT), quoted with
     the quantifier "for q ≥ q₀(θ)" (D3), which the author does not claim to be simpler than (P_par);
   - who checked what: one author, one referee for §§1, 2 only; no Lean.
2. **Z12.5 Odd admissible prime powers (N2): the ten lemmas that replace the outside package's uses of b = 2^k
   are proved and refereed (ours; written; one referee with its own exhaustive checks); the existence statement
   for odd prime-power bases is NOT proved, and the list of what is missing stands.** Sources:
   `Z12/N2-ODD-PRIME-POWERS.md` (§0, §2, §4), `Z12/N2-REFEREE.md` (verdict table first), files `Z12/n2/`,
   `Z12/n2-ref/`. Limits first: N2's statement (c > 0 and B with #nice(b) ≥ c·M(b) for every odd admissible prime
   power b ≥ B) is not proved by anyone; every statement about the outside Lean package and the outside paper
   in the report is [L] (read as text; nothing was compiled for odd p); missing, as the report's §4.2 lists them:
   M1 to M5, and the referee's judgement of what decides N2 (the second sub-digit-scale argument with q⁶ | b,
   the report's D10, has no odd replacement; the sizes; the regenerated layer D1 to D6). Record:
   - the verdict: all ten lemmas and every part and corollary "proved as stated"; two editorial points (u₁, u₂
     read as natural numbers in Lemma 2.5; b = p² is the other case without a scale, for p ≡ 3, 7, 13, 17 mod 20);
     the lemma numbers run one ahead of the section numbers;
   - the lemmas that carry weight, each in one or two lines in the report's wording: Lemma 2.1 (which odd prime
     powers are admissible: p = 3 only with a ≡ 2 mod 4; every power of 5; which primes are bases themselves),
     Lemma 2.2 (the bands; the FOURTH band (len n² = 2L, len n³ = 3L) exactly when b ≡ 0 mod 5, the only band for
     b = 5^a), Lemma 2.6 (the alphabet sum, no condition beyond b ≥ 2), Lemma 2.7 (the count by valuations that
     replaces the low initialisation; the factor 2), Lemma 2.9 and Corollary 2.9′ (the constant √12 at p = 3,
     absorbed), Lemma 2.10 (the net, no condition on b beyond a threshold); the bookkeeping lemmas (2.3, 2.4,
     2.5, 2.8) in one line;
   - [C]: the referee's enumerations (its table: ranges, cases, "0 failures") and its four mutation tests;
   - not covered by the referee: every [L] and [J] item of §2, §2.9 (sizes), §§1, 3, 4;
   - who checked what: one author, one referee; no Lean for odd p.

## Status files (current state only; short table lines)

- `PUBLIC/OPEN.md`, item P13: the clause on odd admissible prime powers: the current state: the judgement ("yes in
  writing, with work; not in Lean without a new base layer") stands as a judgement; ten replacement lemmas are
  proved and refereed (Z12.5); missing: the report's M1 to M5 and D10, in one clause. The clause on b = 2q: add
  only "(the exact one-step law of the tree: TL.4)" and replace "by the report's judgement it needs a joint
  control of square and cube letters" by the current reading: the sequential-measure route stops at the
  inequality (SPLIT) of `W3/TL-2Q-JC.md` §5 and would reach 0.109·b at best with the crude overlap [J].
- `PUBLIC/DEAD-ENDS.md`: one short item: the sequential measure for (P_par) at b = 2q: the cost of distinctness
  is not paid, but the child weights are not constant and the new letter is not uniform; the count stops at the
  split of the children by the next forced parity ((SPLIT), [J]); three leads that were wrong or unproved, in a
  clause.
- README: no row change; the tree sentence keeps its range (d ≤ 0.085·b) and may cite "TL.1 to TL.4" only if TL.4
  is named as "no new range". Where the README names odd prime powers (conjecture 3's "left here: Lean for odd
  prime powers", P13's mirror if any): one clause at most, or nothing; say what you did.
- `RESULTS.md`: unchanged unless it lists Z12 entries of this kind; say what you did.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each.

## `PUBLIC/publish.py`

- LIFT: `W3/TL-2Q-JC.md`, `W3/TL-2Q-JC-REFEREE.md`, `W3/tl2q-jc/`, `W3/tl2q-jc-ref/` (the guard prefixes
  `W3/TL-2Q-JC` and `W3/tl2q-jc` go). `W3/BRIEF-JC.md` STAYS OUT (prefix `W3/BRIEF`).
- `Z12/` is published by allow-list. ADD: `Z12/N2-REFEREE.md`, `Z12/n2-ref/`, and `Z12/N2-ODD-PRIME-POWERS.md`
  ONLY IF it quotes the outside package by declaration names and paraphrase alone: scan it for verbatim Lean
  text of the outside package (a quoted declaration body, or more than one consecutive line of its source); if
  you find any, leave the report OUT, say where, and the entry then cites it as "not published". From `Z12/n2/`
  add only files that hold none of the outside package's text (`check.py`, `check.out` are ours; the census
  outputs and `flagged.txt` list lines of the outside source: they STAY OUT; judge every file and list it).
  `Z12/BRIEF-N.md` stays out.
- Names and paths as always (no M4 login, no absolute home path, no AI model name, not the platform's name; the
  outside submitter is written as elsewhere in the record). Binaries and caches skipped. Lint the staged tree.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,135 files),
the list of new items staged under `W3/` and `Z12/` and what was left out by name (with the reason for each file
of `Z12/n2/`), the result of the scan of the N2 report for outside text, what you did in README and `RESULTS.md`,
and whether both items were recorded. Do not push.
