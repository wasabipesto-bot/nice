# The product bound of Conjecture T at b = 2q for the nine primes 13 ≤ q ≤ 43 (wave 3, assignment PT, second part)

*One agent of this program, working alone. Started Thu Dec 24 05:35:13 AM UTC 2026 (`date -u` in the same call). Working files `W3/pt2/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead not re-proved, [T] taken from
the refereed record. "MID" = `W3/P1T-MIDDLE.md` (refereed once, `W3/REFEREE-P1T-MIDDLE.md`); "P1T", "ALL" as there.
Nothing in this file has been refereed.*

## State and next step

- **Result so far [C], not yet written up as a proof:** the hybrid bound B_k (exact tallies at depth J = 4 by
  `W3/pt2/tally.c`, then only refereed per-level statements, evaluated exactly by `W3/pt2/hybrid.py`) satisfies
  B_k ≤ T_1·P_k for every 5 ≤ k ≤ q at every one of the nine primes q = 13, 17, 19, 23, 29, 31, 37, 41, 43 (and at
  q = 5, 7, 11); the exact T_k ≤ T_1·P_k for k ≤ 4 come from the same tallies. Largest ratio B_k/(T_1P_k) per
  prime: 0.6546, 0.7115, 0.7270, 0.7606, 0.8069, 0.8148, 0.8426, 0.8598, 0.8611 (each at k = q). Per-k tables:
  `W3/pt2/hybrid_<b>_4.txt`. All runs on ivory, each under a second (state at Thu Dec 24 05:40:01 AM UTC 2026).
- The statements used beyond depth 4: MID Lemma P (a), (b) (children of an even node: at most 2·f of the parity
  of its next digits; all children in one state), MID (1.1) (a prescribed parity of t halves), P1T Lemma 2 (unit
  nodes), P1T Theorem C (classes m ≤ (j − 3)/2).
- The unit-node lemma (Lemma V: types A and B, ch ≤ f_π + min(f₀, f₁), the twin rule for the next parity) has 0
  violations per node at b = 10, 14, 22, 26, 34 (depth < 4).
- **Next step:** (1) re-read the exact statements of P1T Lemma 2 and Theorem C against the use made of them;
  (2) a value function for unit nodes from the twin rule (item 1), tested on the exact trees; (3) write the
  proofs below for a referee; (4) the cost statement for direct exact counts.
- **Slip:** at the first run on ivory the load read 2.65 (above the 2.5 of IVORY-RULES) and the five instant runs
  were started in the same call all the same.

## Remote processes

None started.
