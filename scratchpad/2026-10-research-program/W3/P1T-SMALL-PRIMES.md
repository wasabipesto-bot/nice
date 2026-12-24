# The product bound of Conjecture T at b = 2q for the nine primes 13 ≤ q ≤ 43 (wave 3, assignment PT, second part)

*One agent of this program, working alone. Started Thu Dec 24 05:35:13 AM UTC 2026 (`date -u` in the same call). Working files `W3/pt2/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead not re-proved, [T] taken from
the refereed record. "MID" = `W3/P1T-MIDDLE.md` (refereed once, `W3/REFEREE-P1T-MIDDLE.md`); "P1T", "ALL" as there.
Nothing in this file has been refereed.*

## State and next step

State at Thu Dec 24 05:46:24 AM UTC 2026 (`date -u` in the same call). Computed, proofs not yet written into this file:

- **Hybrid bound [C]:** with exact tallies at depth J = 3 and also at J = 4 (`W3/pt2/tally.c`), then only refereed
  per-level statements (MID Lemma P (a), (b); MID (1.1); P1T Lemma 2; P1T Theorem C), evaluated exactly by
  `W3/pt2/hybrid.py`: B_k ≤ T_1·P_k for every J < k ≤ q at every prime 5 ≤ q ≤ 61, in particular at the nine primes
  13 ≤ q ≤ 43; the exact T_k ≤ T_1·P_k for k ≤ J come from the same tallies. Largest B_k/(T_1P_k) at the nine
  primes: J = 4: 0.6546 (q = 13) … 0.8611 (q = 43); J = 3: 0.9170 (q = 13) … 0.9448 (q = 41). All summary lines:
  `W3/pt2/hybrid_summary.txt`; per-k tables `W3/pt2/hybrid_<b>_<J>.txt`. At J = 2 the bound fails at every prime.
- **Unit nodes (item 1) [P to be written, C]:** Lemma V (types A, B; twins t, t + q; the twin rule for the next
  parity at depth ≥ 2) gives a value function W_n(f₀, f₁, π) for unit nodes. Per node: 0 violations of
  cnt ≤ W_n (and of cnt ≤ D_n for even nodes) on the exact trees of b = 10, 14, 22, 26, 34 (`W3/pt2/wtest.c`).
  With W the hybrid closes already at J = 2 for 19 ≤ q ≤ 61 (fails at q = 13, 17 and q ≤ 11), and the accounting
  (4.1) of MID with its unit term replaced by W closes at q = 17, …, 43 and fails only at q = 13 (least margin
  −1.08 at k = 11; `W3/pt2/acc41.py`).
- **Next step:** write the proofs (Lemma D, Proposition H, Lemma V, Lemma W) and the tables below; the cost
  statement for direct exact counts; then the hand-back.
- **Slip:** at the first run on ivory the load read 2.65 (above the 2.5 of IVORY-RULES) and the five instant runs
  were started in the same call all the same.

## Remote processes

- **M4 (`justin@mayalaran`), PID 6621** (the shell `sh run26.sh`, nice 19, detached with nohup; its child is one
  `ptree 26 12 0 <r0>` at a time): the exact tree of b = 26 to depth 12 with the children of the depth-12 nodes
  counted (so T_1, …, T_13 of b = 26), one residue r₀ after the other, in `~/claude/w3-pt/full26/`. Entry written
  at Thu Dec 24 05:47:42 AM UTC 2026 (`date -u` in this call), about one minute after the start (the creation time
  of `run26.log` there is the start time); busy count read in a call of its own just before: 1. Expected time
  about 30 minutes (measured rate 7·10⁶ nodes per second on one residue to depth 8; about 1.3·10¹⁰ nodes [J]).
  Resumable: a finished residue leaves `out_<r0>.txt` and `done_<r0>`; `sh run26.sh` started again skips these;
  the file `ALLDONE` appears at the end. To stop it: kill PID 6621 and its one child `ptree`.
