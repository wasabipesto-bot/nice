# Brief N12: bases all of whose prime-power components are large (first b = p·q): does the chain close?

From the research coordinator to the author of `Z12/N10-ASSEMBLY.md`. This brief is not public.

## Background (what changed since N10)

- N9 (`Z12/N9-SPARSE-COMPARISON.md`, refereed, Z12.13): at b = 2ℓ the proof's sparse comparison is false as stated; the
  consumer needs only a common-character form (CommonSparse), reduced to one open lemma (S_avg).
- N11 (`Z12/N11-ODD-FAMILY.md`, handed back today, **not yet refereed**: context only, do not build on it as a result):
  S_avg is a pointwise worst-case statement about the base-2ℓ digits of c·ℓ^f, for which only very weak bounds are
  known; restricting to odd n leaves a mixed diagonal. So at b = 2ℓ the line is, in the author's judgement, blocked by a
  digit statement.
- The cause at b = 2ℓ is one thing: the prime 2 is small against b, so a small frequency z/q with q ≤ H can carry 2^f
  with f > a (deeper than the inner window), and such frequencies are not "cleared". N9.3 (its §3.2) shows that a
  small frequency whose denominator's b-part divides b^a IS cleared: NearGrid holds with the coprime spectrum Θ and
  nothing new is needed there.

## What is asked

Open target 3(d) of the public list: bases in which this cannot happen. If every prime-power component p^e ∥ b is so
large that p^(f) ≤ H forces p^f ∣ b^a (for instance p^e ≥ b^(1/40), given H⁴⁰ ≤ b^a; state the exact condition you
need and where it comes from in the Lean text), then every small frequency is cleared. Take as the first family

  F₃ = { b = p·q : p < q primes, both at least the threshold you determine, b admissible in the package's sense },

and, if nothing depends on the number of prime factors, the general family (all prime-power components above the
threshold). Redo the census of N10 for F₃ in place of F₂:

1. The exact family and threshold, and the proof that every small frequency is cleared there ([P], with the Lean
   declarations it rests on [L]). Is the family non-empty and infinite with the admissibility condition?
2. The four sites where "b is a power of one prime" enters (`clear_dyadic`, `Low.eventual_exterior`, `Core.band`,
   `UpperLayout.upper_estimate`): for each, what F₃ needs. Which of the paper replacements of Z12.9 to Z12.11 (N6, N7,
   N8) carry over verbatim, which need a new argument (give it, or state exactly what is open), and which are not
   needed at all? In particular: the low-digit side when no prime factor is small (n divisible by p or q; squares and
   cubes modulo p^G and q^G; the joint law of the low digits of n² and n³), and anything that used "2" specifically.
3. The 25 steps of N10's table, again: compiled base-general / holds on paper for F₃ (say by which argument) / open /
   false. And the sparse comparison itself: is `BridgeInput` (mask by mask) true on F₃, or is there an analogue of
   N9.1's witness with p or q in place of 2 (levels f ≤ a only: say why that is or is not harmless)?
4. The statement that results: either "on paper, existence at every large b ∈ F₃, with these steps restated: …" with
   every restated step listed and marked, or "IF <exact open statement> THEN …". No hypothesis may be left unexamined
   this time: for each hypothesis of the final statement say in one line why it is not false (the N10 statement was
   published with a hypothesis that was false; the kill attempt belongs in this report).
5. A kill attempt on the final statement or its weakest hypothesis, by computation at small b = p·q where a
   computation says anything (say what it can and cannot show).

Deliver `Z12/N12-LARGE-COMPONENTS.md` (at most 350 lines), evidence in `Z12/n12/`. If the census cannot be finished
in one leg, finish items 1 to 3 and say exactly what is left.

## Rules

- Marks on every statement: [P] proved on paper here, [L] read in the Lean text (name the declaration), [C] computed
  (name the file), [J] judgement. Limits first. Sections "Kill criterion" and "What was read, what was not". Nothing
  about existence is claimed as proved: the report goes to an independent referee before anything is recorded.
- The outside package states no licence: quote at most single statements and declaration names; describe changes; copy
  no file or proof of it into the report.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it again). No Lean, cargo, lake or npm on ivory; eventeo is off and is
  not to be woken for this leg (if a compile would settle something, say so in the hand-back). Python on ivory only
  under `timeout 20` and only if it ends in a few seconds; anything longer on the M4 inside `~/claude` only, nice 19,
  at most six processes, after the busy count (not at five or more). Nothing under `/tmp` or `/dev/shm`. Every tool
  call under ten minutes with an explicit timeout; no foreground sleep, no wait loops, no status polling. Never
  `pkill` or `pgrep -f`. An action the harness declines is not done by another route: say so in the hand-back.
- Clock times only from `date -u` in the same call.
- Hand back in at most 25 lines: the family, the verdict per site, the final statement with its hypotheses, what is
  proved, what is open, what you did not read, any slip.
