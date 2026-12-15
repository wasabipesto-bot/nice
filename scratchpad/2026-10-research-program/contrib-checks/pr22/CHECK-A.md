# PR 22 (`run-deficit`): referee A

Referee A (Claude Opus 5.5), 2026-12-15, worked alone. I read the contribution, `bounded-runs`/`run-growth` statements, `c12-density` §§1–4, and the pr12 reports. I did not open referee B's files. I ran no contributed script. My files are in `contrib-checks/pr22/A/`: `FIRST.md`, `tests.py` → `tests.out`, `tests_t1b.py` → `tests_t1b.out`, `ledger.py` → `ledger.out`.

## Verdict

**PROVED AS STATED.** I found no gap. There are three slips, all harmless: each is a loose or double-counted bound, and none changes a constant.

## Recordable statement

Let k ≥ 1, K = k+1, R = C(K+2,3) and Z = (10^(10K))^(10000^R). Then for every b ≥ Z+1, every base-b root of length ⌈b/5⌉ with C_k(n) ≥ (1−1/Z)L has D_b(n) ≤ (1−1/Z)b. The other ≤ L/Z digits may be anything. So C12.20 holds with ε = δ = 1/Z and B = Z+1.

Corollary (C12.21): a nice root with k runs has b−1 < Z. Here log10 log10 Z = 4C(k+3,3) + log10(10(k+1)), which is at most (9/4)(k+1)^3 and is asymptotic to (2/3)(k+1)^3. So 30 may be replaced by 9/4. For two runs (k = 2) this gives log10 Z = 30·10^40. That is weaker than the Lean threshold 10^5,592,406 + 1, so the two are consistent, as NOTES says.

## Step-by-step

**§1: model (2).**
- I re-derived the phases F_2 and F_3 from b = 1+m.
- The bound on the lower terms holds: (L+1)^p b^(−2p−1) ≤ b^(−p−1) < m^(−p). At a nonzero phase the coprimality protects the floor; at zero phase the digit is 0 or m.
- There are K change-index intervals, of total width u.
- The multiset counts are C(K+1,2) and C(K+2,3), both ≤ R.
- The cluster and trim cost R(5u+14) is right.
- On excess and missing labels: 5L ∈ [b, b+4]; there are at most b/Z+6 zero-phase positions; after replacement the excess is ≤ 2b/Z+10.

**§1: anchor.**
- The recurrence f → 5f + 8m/T gives L ≤ 5^k(u + 2m/T) < m/5, which is a contradiction. Lean `prefixBound` covers this step.
- In high-end sums, prefix-only sums are ≤ pt and every other sum is ≥ t+l. Telescoping gives X = x^p.
- After trimming, the gap is longer than 4m/T.

**§2.**
- There are at most R−1 entries y against R disjoint windows (H, H^10000). Lean `classify` covers the case split.
- This answers the #16 comparison: here there are R ≈ K³/6 scales against R−1 entries.
- Truncated linear blocks are injective (the lift is strictly increasing), and the truncation loss is at most the excess.
- gcd(x³,m) ≤ gcd(x²,m)² holds prime by prime, so the cube anchor lies in A, and x = 0 and x = m are excluded.
- For (4): AC = A and AB = 0 hold pointwise. ‖E‖₁ ≤ (excess + missing)/b ≤ (32+17R)/Z + R·H^(−10000) < H^(−9990).

**§3.**
- The cited c12-density lemmas apply with the same hypotheses: N ≤ m, g ≤ G = H, A = V ∈ {H^4, H^5, H^142} ≤ m^(1/12), m ≥ 10^12000, and 300·H^22·H·V³ < m. pr12 checked these lemmas three times.
- The Hölder lower bound (6H³)^(−101/99) ≥ 2H^(−4) holds.
- The relation tX ≡ τ holds with t, |τ| ≤ H^22.
- The heights in (6) are right, and so are triple additivity (4H^2419 < b), the bound |z_{h0}| ≥ H^(−21), and the bound for lifts on 3S (≤ H^2000).

**§4.**
- For (8): d_ν = q/gcd(ν,q) (my test T3), and q/R0 ≥ D.
- The Fejér bounds hold: K_n ≥ 4n/π² on ‖t‖ ≤ 1/(2n), and the tail is ≤ R0/J0 (my test T8).
- The near-jump count is ≤ 4/R0, and the smoothing error is ≤ 12/V².
- Short lifts: D·W = 4H^5124 < q forces Rν = Pm (Lean `orderOrAligned`; my test T7). Then |2pX|_m ≥ g (T4), and the binomial class identity holds (T6).
- The result is 16/V² ≤ 1/(2V), uniformly in m/q.

**§5.**
- Identity (9) expands correctly using only AC = A, so the signed C is harmless.
- 2S − S = 3S holds because S is symmetric.
- I recomputed every norm: ‖Q̂‖∞ ≤ 3H^(−133.23) ≤ H^(−132), and so on.
- The chain identity holds. The final inequality is H^(−25) > 6H^(−38).

## Slips

1. In (6), r_h ≤ 16H^285. The stated H^569 is loose; it is used consistently.
2. In §2, the "missing count" line adds 12b/Z twice. It remains a valid upper bound.
3. In §2, the true coefficient is 32+17R. The stated 32+20R is loose and harmless.

## Tests (all pass)

- **Digit model:** 368 words in 12 bases from 7 to 307. 2,043 nonzero-phase digits matched exactly. 362 zero-phase digits lie in {0, m}.
- **Arithmetic identities, exhaustive on small ranges:**
  - the gcd and order identities;
  - the injectivity of the lift;
  - the binomial identity;
  - the aligned lifts (230,328 cases);
  - the prefix recurrence.
- **Ledger:** 35 exponent inequalities at H ≥ 10^20. The double-log bound holds for K = 2…1999, with equality in 19K²−24K−28 at K = 2.

## Lean

`Deficit.lean` contains these four results:
- `classify`: the case split from one window;
- `prefixBound`;
- `orderOrAligned`;
- `cleaning`: the per-label rule.

The scan was clean; the only hits are four `#print axioms` lines. It was compiled on eventeo in `~/research/contrib-check-pr22-a/` (links as in pr9-11-review): exit 0, 12 s, started 05:00:14 UTC. My `MyAx.lean` also exited 0. All four depend only on [propext, Classical.choice, Quot.sound].

These are local lemmas only. The theorem itself is not formalised.

## Not checked

- I did not re-derive the c12-density §§2–3 proofs; I verified only their hypotheses and statements against pr12.
- I did not compile `Chain.lean`; I checked the identity by hand.
- No end-to-end numerical test of the Fourier estimates is possible.

## Rule breach

A ledger run that I wrote badly (an enormous integer power) exceeded the 120 s call limit. The harness moved it to the background, and it wrote a 22-byte output file under `/tmp` on ivory. I killed it by its recorded PID 614561 after about 122 s and deleted the file. Nothing of mine is running.
