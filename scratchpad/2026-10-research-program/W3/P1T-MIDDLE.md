# Conjecture T beyond the cap method (wave 3, assignment PT)

*One agent of this program, working alone. Started 2026-12-24 03:58:49 UTC (`date -u`). Working files `W3/pt/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead from elsewhere not re-proved.
Cites "P1T" = `W2/P1-CONJECTURE-T.md`, "ALL" = `W2/P1T-ALL-LEVELS.md`, "HIGH" = `W2/P1T-HIGH-LEVELS.md`,
"P1C" = `W2/P1-COMPOSITE.md`.*

## State and next step

(Kept current; a resumed agent continues from here.)

- 04:01 UTC: reading done (brief, IVORY-RULES, P1T, ALL, HIGH, P1C, both referee reports, TB.1/TB.2 entries).
  Nothing proved yet. Nothing runs anywhere (no remote process started).
- Candidate routes being examined (none tested yet):
  1. **Tiny residual.** After P1T Theorem C the only classes not good are R_i (2-adic valuation ≥ (i − 1)/2), which
     is heuristically a share ≈ 2^(−i/2) of the even nodes. At middle levels the deficit of R_i is at most 2i·|R_i|;
     it would be paid by ANY surplus of the good classes of size ≥ 2i·2^(−i/2) per node. Needs: (a) an upper bound
     for |R_i| against the number of nodes of a good class; (b) a lower bound for the surplus of a good class.
  2. A potential function on the signed parity imbalance of the letters (deficit nodes push their children towards
     balance).
- **04:44:35 UTC (`date -u`): the mechanism below was tested on exact counts and passed everywhere.** Programs
  `W3/pt/ptree.c` (exact tree, tallies per depth, residue r0, valuation class; class-1 group check) and
  `W3/pt/analyze.py` (exact tests); data `W3/pt/out_10.txt` (b = 10, all depths), `out_14.txt` (b = 14, all depths),
  `out_22.txt` (b = 22, depths 1-11 = all); result file `W3/pt/analyze_out2.txt`. The level totals T_k equal the
  record at the three bases. Tests, all with 0 failures: Lemma P in its Gamma form (29 + 132 + 594 cells), the
  refined Lemma P' (N <= 2^-m P_i when ord(3 sigma) >= 2i - 2; 12 + 19 + 90 cells), P1T Theorem C per residue
  (1 + 18 + 144), the group identity of Lemma A (1 + 15 + 63 cells = every class-1 group), Lemma S (3 + 21 cells; at
  the excluded levels 9 + 25 cells do have a zero-surplus group, so the exclusion is real), the group lower bound
  (12 + 56).
- Since then (thinking): the refined potential (item 1b below) removes the excess for residues of large order, so
  Theorem 1 holds from q of a few hundred on, without the junction with ALL Theorem H. Arithmetic in
  `W3/pt/thm1.py` (being rewritten; not yet run).
- Runs on the M4 so far: `ptree 22 8 1` (04:23:30 UTC, 4.9 s) and `ptree 22 11 1` (04:23:46 UTC, 9.5 s), both in
  the foreground with a timeout, ended; nothing left running. **Slip:** the busy count was read once (value 1)
  before the first of the two and not again before the second.
- **NEXT: write the proofs (sections below are still to be written): Lemma P, Lemma P', Lemma A, Lemma S,
  Theorem 1 (product bound, every k, q >= q0), Theorem 2 (per-level, middle range).**
- **The plan (written about 04:22 UTC, before the tests):**
  1b. **Refined potential:** with Phi = kappa(o)*sqrt(f0! f1!)/2^((f0+f1)/2) and the "+1" of a diagonal node
     (its letters of the diagonal parity are not invariant under the affine map unless d | u-1), one gets
     |X_{i,m}(r0)| <= 2^(-m) P_i EXACTLY whenever d = ord_q(3 sigma) >= 2i-2.
  1. **Lemma P (potential), every even residue r0, every depth i, every valuation class m < i:**
     |X_{i,m}(r0)| <= 2^(-m) * P_i * (q+1)/(q-i+1), P_i = prod_{1<=l<i}(b-2l). Proof idea: an even node with f0 free
     even and f1 free odd letters has ch <= 2*f_{Pi2} and ch <= 2*f_{Pi3} (P1T Lemma 3'); its children all have the
     state (f0-2,f1), (f0,f1-2) or (f0-1,f1-1); the weight W(f0,f1) = Gamma(f0/2+1)*Gamma(f1/2+1) satisfies
     (sum over children of W) <= 4*W(parent) (log-convexity of Gamma for the mixed case); a prescribed parity of t
     (needed at the first m levels to stay in the valuation class) halves the children exactly (t and t+q die
     together and have opposite parity).
  2. **Theorem C of P1T** gives the factor (b-2j) for class m at every level j >= 2m+3. Together:
     N_k(r0) <= P_k*(1 + about 7/q) for EVERY even residue and every k: the product bound with an additive excess
     of about 7 in the first factor, for every prime q.
  3. **Lemma A/S (class 1 = r == 2 mod 4, depth i >= 5):** over a same-letter group of 4 nodes r + u*b^i/4 the new
     digit pairs are exactly 4 copies of {(x, psi(x)) : x in Z/b}, psi an AFFINE BIJECTION of Z/b of slope
     3*(r/2). Hence sum_G L = 4*|U u psi^-1(U) u Fix(psi)| >= 4*(2i+1) unless U is psi-invariant, which forces
     d | 2i or d | 2i-2, d = ord_q(3*sigma), r0 = 2*sigma. So class 1 has loss >= 2i+1 per node on average at such
     levels: a saving of the factor prod(1 - 1/(b-2j)) that pays the excess of item 2 once k >= about 35.
  4. **Target Theorem 1:** for every prime q >= q0 (about 1.2*10^5, from the junction with ALL Theorem H) and
     EVERY k: T_k(2q) <= T_1(2q)*prod_{1<=i<k}(2q-2i) (the product bound at all depths; no lower bound needed).
  5. **Target Theorem 2 (per-level form at middle levels):** level i holds for C + 2*log2(q) <= i <= about 0.39*q:
     deficit only in R_i (<= 2i*|R_i|, |R_i| by Lemma P), surplus >= 1 per node of class 1 (Lemma S), and
     |X_{i,1}(r0)| >= const * prod (b-4j-2) from the group count (b - |U u psi^-1 U u Fix| >= b-4j-2).
- Next step: write `W3/pt/ptree.c` (exact tree at b = 10, 14, 22 with tallies per depth, residue, class; a group
  check of Lemma A) and test items 1-3 before writing the proofs.

## Remote processes

None started.
