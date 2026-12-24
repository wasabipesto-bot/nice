# Clerk note for recorder round 111 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 110 is published (`d6542dc7`) and synced. Read the plan's "State" entries from 09:25 UTC on. The source
reports and their referee and reader reports are the authority for every statement, number and wording; where this
note and a source differ, the source wins and you say so in the hand-back. One item. The package pin (`_PIN`, the
prefix `F12S/conj12s/`) STAYS; nothing of the conjecture-12 Lean package changes in this round.

## Entry for `EXPERIMENTS.md` (newest first; keep the record's numbering; the ID is a suggestion)

1. **TL.2 The weak tail law at b = 2q for every depth d ≤ b/16 (ours; written proofs; refereed once with the
   referee's own enumeration, three wording defects repaired and confirmed; the one outside ingredient replaced by
   a base-free estimate of ours, written by the referee and read a second time by an independent reader; large
   bases only: ln b ≥ 2,760; the range b/16 < d ≤ b/5 that an existence proof needs is NOT covered; not in Lean).**
   Sources: `W3/TL-2Q-PE.md` (as repaired 09:40 UTC; its State section carries one dated director's note on the
   label [L]), `W3/TL-2Q-PE-REFEREE.md` (§§1 to 9: the verdict table, the confirmation of the repairs, its own
   enumeration and what it did not cover; §3: Proposition TV), `W3/TL-2Q-TV-READER.md` (the second reading of
   Proposition TV: verdict, the five steps, the constants, the interface, the thresholds of its §4, the tests of
   its §5), files `W3/tl2q-pe/`, `W3/tl2q-pe-ref/`, `W3/tl2q-tv-reader/`. Notation as in TL.1 (b = 2q, q ≥ 5 prime;
   T_d the number of residues mod b^d whose square and cube have 2d distinct low digits; M_d the model count).
   Record, in the sources' wording, with the limits early in the entry:
   - **the theorem (Theorem A):** |T_d(2q)/M_d(2q) − 1| ≤ 3·q^(−1/6) for every 1 ≤ d ≤ b/16, for b ≥ b₀; the
     threshold as the reader's §4 computes it with Proposition TV's constant (ln b ≥ 2,760: say plainly that this
     is a base with about 1,200 decimal digits, that nothing is claimed below it, and that the threshold comes
     from the estimate's hypothesis τ(P) ≤ b^(m/16) and constants, not from an attempt to make it small); below
     depth 12·log₂ q it is TL.1's Lemma Z;
   - **Lemma C (the contraction)** in the report's exact form (the continuation probability in a 2-adic class at
     block length n equals the one at length n − 1 times the class-free factor times 1 + θ, with the stated bound
     on θ; proved by a sign-reversing involution), and what the referee checked by its own enumeration (the case
     counts and "0 failures" from its report; the mutation test that must fail and does);
   - **Theorem R′** (TL.1's Theorem R with any block length 1 ≤ n ≤ m − 1), **Corollary A1** ((PE) of TL.1:
     |η_{j,n}| ≤ 7·q^(−1/6) for 42 ≤ j + n ≤ b/16), **Corollary A2** (the ratio is frozen from depth 12·log₂ q on,
     in the report's range and error), **Theorem B**, **Corollary B′ (i), (ii)** as CONDITIONAL statements: given
     the inequality (B′), quoted verbatim from the report, the bound holds to d ≤ (1 − ε)q; and the exact Laplace
     identity;
   - **Proposition TV** (the referee's, §3): the statement in full (b ≥ 3, m ≥ 1, 5m ≤ r ≤ 5m + 5, B = b^m, P = b^r;
     if τ(P) ≤ b^(m/16) then the total-variation distance of (x mod B, the two shifted blocks of x², x³ mod B) from
     uniform on (ℤ/B)³ is at most 16·b^(−m/16)); that the outside paper proves an estimate of this kind in its
     prime-power section only and uses the prime power only in a divisor count; that it was written by the referee
     of this line and READ A SECOND TIME, line by line, by an independent reader who found no gap and no repair
     (the reader's verdict sentence; its remark on the constants; its tests and their ranges, "0 failures"). The
     b = 14 row of the reader's §5: exactly as its report says at the time you read it (filled, or named as
     pending);
   - **the effect on TL.1:** the statements labelled "[P given L]" there (Theorem R, Corollary R, the chain) hold
     without [L], with the thresholds of the reader's §4 (Corollary R: ln b ≥ 10,106 for d ≥ 12, ln b ≥ 2,586 for
     d ≥ 42). In the TL.1 entry: one dated "[Superseded …: [L] is proved here, see TL.2; (PE) is proved for
     42 ≤ j + n ≤ b/16]" note where it says "[P given L]" and where it says the tail law beyond k = o(√b) is not
     proved. The labels INSIDE the two reports stay "[P given L]" (the director's notes at their heads say why):
     the record says "proved", with who read what;
   - **NOT proved, in plain words and early:** the inequality (B′) (the count of nodes whose letter set is not
     balanced); hence the tail law for b/16 < d ≤ b/5, and b/5 is what an existence argument needs: so NO
     existence statement for bases 2q follows, and nothing in the entry or the status files suggests one; the tail
     law in form (a) with the constant (b − 4)/(b − 1) seen in TL.1's data; anything for ln b < 2,760 (every base
     of TL.1's tables is far below the threshold: the data and the theorem do not overlap); the items of §5 of the
     PE report that the referee marks as not refereed (name them as the referee does); bases with more than two
     prime factors or with q = 3.
   - who checked what, in one sentence: one prover, one referee with its own programs, one second reader for the
     referee's own proposition; no Lean; no second referee for Lemma C and Theorem A.

## Status files (current state only; short table lines)

- `PUBLIC/OPEN.md`: the item on bases that are not prime powers (round 110 wrote: weak tail law for k = o(√b);
  the tail law to depth ≈ b/5 reduced to (PE)): the current state: at b = 2q the weak tail law is proved for every
  depth d ≤ b/16 at large b (TL.2); open: the inequality (B′), quoted; the range b/16 < d ≤ b/5; small b; form
  (a). One clause in P1 where round 110 put TL.1's clause, if it needs it. No "being worked on" line.
- README: no row changes. Where round 110 put its clause on the tree at b = 2q: the current state in one clause
  (d ≤ b/16, large b, TL.2); nothing at the top; no existence claim.
- `PUBLIC/DEAD-ENDS.md`: the TL.1 item (the outside paper's section-3 averaging does not carry over to b = 2q)
  stays true: add in one clause that the contraction lemma of TL.2 reaches (PE) by another route for d ≤ b/16, so
  the item is a dead end of that averaging, not of the statement.
- `RESULTS.md`: add TL.2 if that file lists written, refereed theorems of ours of this kind (it lists the tree
  bounds TB.11, TB.12: do what was done for them), with its limits (large b only; d ≤ b/16; not in Lean). Say
  what you did.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line.

## `PUBLIC/publish.py`

- LIFT exactly: `W3/TL-2Q-PE.md`, `W3/TL-2Q-PE-REFEREE.md`, `W3/tl2q-pe/`, `W3/tl2q-pe-ref/`,
  `W3/TL-2Q-TV-READER.md`, `W3/tl2q-tv-reader/` (add them to the copy list; the excluded prefixes `W3/TL-2Q-PE`
  and `W3/tl2q-pe` go). `W3/BRIEF-PE.md` STAYS OUT (prefix `W3/BRIEF` stays), as do `W3/H1-*`, `W3/ha`, `W3/hb`,
  `W3/hc`.
- Binaries and caches are skipped (compiled helpers, `__pycache__`): check the staged tree. Sizes are small (20 K,
  72 K, 68 K): say the staged size.
- Names and paths as always: no M4 login, no absolute home path (the reader's State section and run scripts name
  `~/claude/w3-tv-reader/`: check `run1.sh` and the logs for the login name and `/Users/`), no AI model name, not
  the platform's name. Lint the staged tree for all four.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,135 files,
unchanged), the list of new `W3/` items staged, what you did in `RESULTS.md`, and whether the item was recorded.
Do not push.
