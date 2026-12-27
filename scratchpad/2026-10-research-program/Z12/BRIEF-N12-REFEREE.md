# Brief: two referees of N12 (`Z12/N12-LARGE-COMPONENTS.md`)

From the research coordinator. This brief is not public.

## The claim under check

`Z12/N12-LARGE-COMPONENTS.md` (348 lines, evidence `Z12/n12/`), written in one short leg by the author of N10, says:
on the family F₃ = { b = p·q : p < q primes, q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5 } every one of the four prime-power
sites of the generalised proof is served on paper, NO open statement remains, and so (candidate, on paper) every large
b ∈ F₃ has a nice number. If true this is the first existence statement at bases that are not prime powers. The same
author's N10 statement was published with a hypothesis that was false (Z12.13), and this report was written fast. So:
you are asked to break it. A confirmed error is worth more than a confirmation. Nothing is recorded before both
reports are in.

Verdict per item: CONFIRMED, CONFIRMED AFTER REPAIR (give the repair), NOT CONFIRMED (why), or WRONG. Errors first.

## Referee A (the referee of N10): the family, the bridge, the census, the final statement

Write `Z12/N12-REFEREE-A.md` (at most 220 lines), evidence in `Z12/n12-refA/`.
1. The family (§1): the conditions, where each comes from in the Lean text, non-emptiness, and whether anything in the
   compiled port silently uses "b even", "b a prime power" or the prime 2 beyond the four sites (§2.5 and the 13
   steps marked compiled and base-general in §3.1: check each against the types, as you did for N10; gap G1).
2. Lemma N12.1 and the bridge (§2.1, §3.2): "every small frequency is cleared" from height⁴⁰ ≤ b^a; that cleared
   frequencies need nothing beyond N9.3 (`restore`, the large sieve positions, `echo_off`, `sample_l1`, `decode_inj`
   at odd composite b); that `bridge_input` reads the family only through `clear_dyadic` and `legal_bands`; the
   treatment of the N9.1-type witness with p in place of 2 (levels f ≤ a "in the model": is the model's main term then
   right, or does a p-adic or q-adic Gauss factor sit in a place the proof's main term does not have? try to build a
   witness against `BridgeInput` on F₃ and compute it at a small b = p·q if a computation can say anything).
3. The main term on F₃: `MainEvaluation`, `ExteriorEstimate`, `PermutationEstimate`, the class of A_b (N6.0) at odd b:
   is anything there proved only for prime powers or for b = 2ℓ?
4. §4: every hypothesis of the final statement, one by one: is it stated exactly, is it true, who has read it; and the
   author's kill attempts (§5): what do they show and what not. Make one kill attempt of your own on the weakest
   hypothesis you find.
5. Your overall verdict on the sentence "no open statement remains in the chain as read", and the wording you would
   allow in a public record.

## Referee B (the author of N6 and N7): the low side and the divisibility rows

Write `Z12/N12-REFEREE-B.md` (at most 220 lines), evidence in `Z12/n12-refB/`.
1. Lemma N12.2 (the low start with scale ⌊p/4⌋): the N12 author read N2's Lemma 2.7 only through your N6.3. Read
   the recursion in N2 itself and check N12.2 against it, every constant.
2. Lemma N12.3 (N8.2's projection with the trivial class; every mode killed by a large prime; the total below
   2^(−4800)): derive it yourself; is Proposition TV used within its proved range; is "Z12.11 is not needed" right?
   The claim that the package's uniform lemma in its "X² ≤ K" form is false at p·q but off the path.
3. `Core.band` and `upper_estimate` (§2.3): N7.2 "verbatim"; N7.3 and N7.4 "with q in place of ℓ": at b = 2ℓ one has
   b/ℓ = 2, at b = p·q the cofactor b/q = p can be as large as √b. Go through your own proofs and find every place
   where ℓ = b/2, ℓ > b/3, or the cofactor 2 was used, and say whether q > √b suffices there. Lemmas N12.4 and N12.5
   (replacing N7.1 and N6.6, divisibility by b^A through both primes): derive them yourself. Is the threshold
   p > b^(1/10) (q < p⁹) what the rows R16/R20 need, and is it enough?
4. Computations of your own at small b = p·q with pq ≡ 1 mod 4, pq ≢ 1 mod 5 (33, 65, 77, …) wherever a lemma can be
   tested at small size; say what each test can and cannot show.
5. Your verdict on N12.2 to N12.5 and on the substitutions, and what stays unread.

## Rules (both)

- Marks [P], [L] (name the declaration), [C] (name the file), [J]. Limits first; "what I read, what I did not"; slips.
- Independent work: do not read the other referee's report or directory.
- Do not edit `Z12/N12-LARGE-COMPONENTS.md`; errors go into your report.
- The outside package states no licence: quote at most single statements and declaration names; copy no file or proof.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it again). No Lean, cargo, lake or npm on ivory; eventeo is off and
  stays off (if a compile would settle a point, say which). Python on ivory only under `timeout 20` and only if it ends
  in a few seconds (this includes edits made with Python); anything longer on the M4 inside `~/claude` only, nice 19,
  at most six processes in all, after the busy count (not at five or more; the other referee may be using it).
  Nothing under `/tmp` or `/dev/shm`. Every tool call under ten minutes with an explicit timeout; no foreground sleep,
  no wait loops, no status polling. Never `pkill` or `pgrep -f`. An action the harness declines is not done by another
  route: say so in the hand-back.
- Clock times only from `date -u` in the same call.
- Hand back in at most 25 lines: verdict per item, errors, what is established, what stays open or unread.
