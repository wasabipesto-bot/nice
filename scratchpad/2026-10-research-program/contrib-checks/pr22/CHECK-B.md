# PR 22 (`contrib/lumen/run-deficit/`): referee B, from the foundations

Referee B, 2026-12-15, 05:00–05:07 UTC (times from `date -u`). I worked alone, with no subagents. I did not read
referee A's files, ran no contributed script and compiled nothing. My files are in `B/`:
- `FIRST.md`, written after the statement and the foundations and before the proof;
- `refB.py` and its output `refB.out`, one run on ivory under the IVORY-RULES wrapper at load 1.41, taking a few
  seconds.

PROOF.md sha256 `834ca1c8…`; Deficit.lean sha256 `3d3524e2…`.

## Verdict

**PROVED AS STATED.** I re-derived every step of §§1–5. Each one holds with the stated constants. The slips listed
below are presentational. None needs a new argument or changes a constant.

## Statement that may be recorded

Let k ≥ 1, K = k + 1, R = C(K+2, 3) and Z = (10^(10K))^(10000^R). Let b ≥ Z + 1 and let n have exactly ⌈b/5⌉ base-b
digits. Suppose at most k disjoint constant intervals cover at least (1 − 1/Z)⌈b/5⌉ of those digits; the other digits
are arbitrary. Then n² and n³ together use at most (1 − 1/Z)b distinct digits. So C12.20 holds with ε = δ = 1/Z and
B = Z + 1.

**Corollary (C12.21).** A nice root with at most k runs has b − 1 < Z. Here log₁₀log₁₀Z = 4C(K+2,3) + log₁₀(10K),
which is at most (9/4)K³, so 30 may be replaced by 9/4. The bound (9/4)K³ is tight in the chain at K = 2, where
19K² − 24K − 28 = 0; the true value there is 17.30 < 18. The expression is asymptotic to (2/3)K³.

Values of log₁₀log₁₀Z: 17.30 for k = 1, 41.48 for k = 2, 81.60 for k = 3. The earlier bound had 240, 810 and 1920.
At k = 2 the result is consistent with the Lean two-run threshold 10^5,592,406 + 1 (double log 6.75) and much weaker
than it.

## Foundations, then what is new (details in `B/FIRST.md`)

**What the earlier results gave.**
- **bounded-runs (C12.20)** is qualitative, proved by compactness.
- **run-growth (C12.21)** needs exact niceness and exactly k runs. Its scales depend on b through
  z = ⌊log log m⌋, which absorbs W ≤ 100L₀². It uses 5K³ entries, and AC = A holds exactly.
- **c12-density §§2–3** supplies the uniform ℓ^1.01 bound and the frequency lemma.

**What this proof adds, and how I checked each piece.**
1. **Explicit outside digits** (at most u ≤ L/Z of them): clusters of width at most pu, and at most C(K+p−1, p) ≤ R
   merged clusters.
2. **An anchor chosen before the scale.** Some interval has l > 4t + 8m/T, otherwise
   L ≤ 5^k(u + 2m/T) < m/5. The anchor gap has X = x^p.
3. **A single entry per cube gap**, y = min(q, max(g, m/N)). That gives R − 1 entries against R scales. The case split
   (q ≤ H ⇒ linear; y ≤ H ⇒ A; y ≥ H^10000 ⇒ B or deleted) is exhaustive. The anchor cube has
   y ≤ max(H², T/4) and therefore lies in A.
4. **The collision budget (4).** AC = A and AB = 0 hold exactly, E may be signed, ‖E‖₁ ≤ H^−9990, and
   (32 + 21R)H^−10000 < H^−9990.
5. **The frequency lemma, re-checked here.** Its hypotheses hold at G = H and A = V ≤ H^142 (V^12 ≤ m, and
   300H^23V³ < m). It needs no condition on q, so A needs no test on q.
6. **§4 (the Fejér step).** I checked each piece:
   - the rounding identity e(hd/b) = e(hφ)f(bφ);
   - K_n ≥ 4n/π² near 0, and the tail bound R₀/J₀;
   - the exceptional mass ≤ 4/R₀, using d_{jb} = q/gcd(j, q) ≥ q/R₀ ≥ D;
   - the pointwise error π/(2R₀) + 2R₀/J₀, with total error at most 12/V²;
   - the short-lift forcing 4H^2000V^22 < q, and the class-sum bound r/|2pX|_m ≤ H^2000/g.

   All of these are uniform in m/q.
7. **§5 (the Hölder step).** I checked:
   - W(P) ≤ η^(1−α)(2‖Ĉ‖_α)^α ≤ H^6;
   - the second product bounded by ‖(P−A)^‖₁₀₁‖Ĉ‖_α ≤ η^(99/101)H^4;
   - identity (9), which needs only AC = A and so holds with signed E;
   - the chain constants: 6H^−38 against H^−25.

## Slips (none matters)

- §1: the running total "f" is never defined. It is u plus the selected lengths so far.
- §1: the gap has l − (p−1)t − 1 interior positions; the text says l − (p−1)t. This is the same slip as in pr14 C.
- §3: the stated r ≤ H^569 is far above the bound obtained, 16H^285.
- §2: the budget is (32 + 21R) rather than 20R. It is still below H^−9990.

## Recomputed and tested (`B/refB.out`, all exact unless noted)

- **Ledger.** 26 comparisons of powers of H at H = 10^20, with 0 failures. Every comparison is monotone in H.
- **Statement constants.** Checked for k = 1–8. I also checked that 19K² − 24K − 28 ≥ 0 is equivalent to
  4R + K ≤ 9K³/4, for K = 2–199.
- **Anchor recurrence.** 20,000 adversarial cases, 0 violations.
- **Cluster model.** 120 words, with b from 20 to 180, 1–4 intervals and arbitrary outside digits. I checked:
  - the identity (mn)^p = ΣZ_e b^e;
  - that every nonzero Z_e lies in the merged clusters, and the merged-cluster counts are at most C(K+p−1, p);
  - model (2) at 2,326 trimmed gap positions, with 0 mismatches; 851 of these had zero phase, each with digit 0 or m;
  - X = x^p at 1,714 anchor-gap positions, with 0 failures.
- **§4 identities.** The rounding identity (3,000 cases), the Fejér bounds (in floating point), the identity
  d_ν = q/gcd(ν, q), the divisibility q | d_ν(−P + l + Rj), and the forcing. All had 0 failures, but the forcing was
  exercised in only 2 random cases; the Lean lemma `orderOrAligned` states it.
- **Cleaning rule.** 3,000 random multisets: AC = A, AB = 0, |E|₁ ≤ missing + deleted-only + excess, and lost cube
  occurrences ≤ excess. 0 failures.

**Not checked.**
- The internal proofs of the c12-density linear and frequency lemmas, which were checked three times in pr12. I
  verified only that each use here meets their hypotheses.
- Analytic norm inequalities, beyond re-deriving them by hand.
- Any instance with niceness as a hypothesis: none is testable.

## Lean (`Deficit.lean`, read in full, not compiled)

**Scan.** The only hits are four `#print axioms` lines, which are harmless.

**What it states.**
- `classify`: the one-test case split on min(q, max(g, y)).
- `prefixBound`: f_n + a/4 ≤ 5^n(x + a/4) under f_{i+1} ≤ 5f_i + a. This is the anchor recurrence.
- `orderOrAligned`: either D ≤ d, or R(h + j(m+1)) = Pm. This is the short-lift forcing of §4.
- `cleaning`: the per-label cleaning inequalities, in ℕ with truncated subtraction.

These are local lemmas. They prove none of the estimates and not the theorem.

## Rule breaches

None. Nothing was written under /tmp, and nothing of mine is running.
