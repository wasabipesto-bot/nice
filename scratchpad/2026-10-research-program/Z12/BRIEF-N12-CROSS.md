# Brief: a second reading of the lemmas of N12 (`Z12/N12-LARGE-COMPONENTS.md`), each referee on the other's half

From the research coordinator to the two referees of N12. This brief is not public.

## Why

Z12.15 is recorded as a candidate on paper: bases b = p·q with both primes large. Its lemmas N12.1 to N12.5 and the
substitutions are proved on paper, but most were checked by ONE referee (only N12.4 and N12.5 by both). The public
open list names "an independent reading of Lemmas N12.1 to N12.5 and of the substitutions" as a target (3(d4)). You
two have the context: each of you now reads the half the other read, in the report AS REPAIRED (391 lines; its §0 has
"Corrections after the referees"; two lines carry a dated coordinator's correction of the reading record). The census
of the remaining steps ("the rest is general in the base", gap G1) is NOT part of this: only a compile settles it.

Derive first, compare second: work each item out yourself from the report and its sources; only then read the other
referee's section on it (`Z12/N12-REFEREE-A.md`, `Z12/N12-REFEREE-B.md`) and say where you differ. A confirmed error is
worth more than a confirmation. Verdict per item: CONFIRMED, CONFIRMED AFTER REPAIR (give it), NOT CONFIRMED, WRONG.

## Referee A (read the family, the bridge and the census before): now the low side and the substitutions

Write `Z12/N12-CROSS-A.md` (at most 130 lines), evidence in `Z12/n12-refA/cross/`.
1. Lemma N12.2 (the low start, scale ⌊p/4⌋) as repaired (the induction with 3·startCost): read the recursion in N2's
   Lemma 2.7 itself, not through N6.3, and check every constant and the use of "b odd and prime to 3".
2. Lemma N12.3 (the low transfer per step, given Proposition TV; total below 2^(−4800)): derive it; is Proposition TV
   used inside its proved range; is "Z12.11 is not needed here" right.
3. The substitutions in N7.3 and N7.4 (the larger prime q > √b in place of ℓ = b/2): every place where the original
   proofs used ℓ = b/2, ℓ > b/3 or the cofactor 2.
4. A test of your own at small b = p·q wherever one of these can be tested at small size; say what it can and cannot show.

## Referee B (read the low side and the divisibility rows before): now the clearing and the bridge

Write `Z12/N12-CROSS-B.md` (at most 130 lines), evidence in `Z12/n12-refB/cross/`.
1. Lemma N12.1 (H⁴⁰ ≤ b^a and p^(40e) ≥ b for every prime-power component give that every small frequency is
   cleared), with the corrections E1 (the exponent F − w) and E2 (the band average is a Gauss sum only at
   F − w = a + 1) as the repaired report states them: derive it; is height⁴⁰ ≤ b^a really available at that point
   (`bridge_at`), by the declaration's statement.
2. The bridge on F₃ (§2.1, §3.2 of the report): that cleared frequencies need nothing beyond N9.3; that `bridge_input`
   reads the family only through `clear_dyadic`, `legal_bands` and `full_sieve` (E4); the treatment of the N9.1-type
   witness with p in place of 2 (levels f ≤ a): is the model's main term right there. Try to build a witness against
   `BridgeInput` on F₃ yourself, by a route different from referee A's toy values at b = 33, 65, 77.
3. Where each condition of the family comes from (q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5) and that the family is infinite.

## Rules (both)

- Marks [P], [L] (name the declaration), [C] (name the file), [J]. Limits first; "what I read, what I did not"; slips.
- Do not edit `Z12/N12-LARGE-COMPONENTS.md` or the other referee's files; errors go into your report.
- The outside package states no licence: quote at most single statements and declaration names; copy no file or proof.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it again). No Lean, cargo, lake or npm on ivory; eventeo is off and
  stays off (if a compile would settle a point, say which). Python on ivory only under `timeout 20` and only if it ends
  in a few seconds (this includes edits made with Python); anything longer on the M4 inside `~/claude` only, nice 19,
  at most six processes in all, after the busy count (not at five or more; other agents may be using it). Nothing
  under `/tmp` or `/dev/shm`. Every tool call under ten minutes with an explicit timeout; no foreground sleep, no wait
  loops, no status polling. Never `pkill` or `pgrep -f`. An action the harness declines is not done by another route:
  say so in the hand-back.
- No model names, no absolute home paths, no login names in the report. Clock times only from `date -u` in the same call.
- Hand back in at most 20 lines: verdict per item, errors, where you differ from the first referee, what stays unread.
