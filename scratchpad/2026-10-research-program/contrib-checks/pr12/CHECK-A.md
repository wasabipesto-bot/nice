# PR 12, referee A: `contrib/lumen/c12-density` (effective deficit for two-run roots)

Referee A. I worked from 2026-12-14 23:20 UTC to 23:33 UTC. I worked alone, without subagents. I did not open referee B's directory or report. My files are in `contrib-checks/pr12/A/`: `FIRST.md` (written before reading the proof), `model_check.py`, `fourier_check.py`, `constants.py`, `AxA.lean` and their `.out` files. The Lean and Fourier runs were done on eventeo in `~/research/contrib-check-pr12-a/`.

## Verdict

**PROVED AS STATED.** I found no gap that needs an argument added. There are four SLIPs, listed below. None of them changes a constant or the threshold.

## Statement that may be recorded

Let b be a base with m = b − 1 ≥ 10^8,000,000 (any factorisation of m), and let L = ⌈b/5⌉. Take digits 1 ≤ a ≤ m and 0 ≤ c ≤ m (a = c and c = 0 allowed) and lengths u, v ≥ 1 with u + v = L. Then n = [a]^u[c]^v satisfies D_b(n) ≤ (1 − 10^−700000)·b.

**Corollary (it does follow).** For b − 1 ≥ 10^8,000,000 there is no nice root with at most two runs.
- The reason: if n is nice, its square and cube together have exactly b digits, so b lies in [5l − 3, 5l] for the length l of n.
- When b ≢ 1 (mod 5) this forces l = ⌈b/5⌉. When b ≡ 1 (mod 5) no l exists.
- This is the same length lemma as `pr2/CHECK-A.md` (S2), and niceness gives D = b > (1 − δ)b.

The proof uses the threshold only through H^300 ≤ m with H = T^2564. So it actually works from 10^7,692,000, but I record what is stated.

## Step-by-step findings (points to attack)

- **§1 model.**
  - I re-derived (1) from (1 + m)^t mod m^p and checked the tail bound 2^p·b^(−p−2).
  - The zero-phase count is δb + 6 and the model bookkeeping is 2δb + 57 / 2δb + 61 ≤ 3δb.
  - Labels are distinct after truncation because N ↦ N + λ(N) is strictly increasing.
  - Truncations summed over **all** blocks cost at most E, because each truncated position repeats a label already in its own block.
  - The split by k mod q is linear because q²X ≡ 0 and qX/m ∈ ℤ.
- **§2 linear lemma.**
  - Variation ≤ π + 4. The envelope 6/(1+|j|_m) holds, since (π+4)/(4|j|) ≤ 6/(1+|j|).
  - The geometric bound gives V. The g-fold replication gives Σ V^r ≤ g^(1−r)·403.
  - Young's inequality on ℤ/m: the Hölder factorisation checks out.
  - The 2-to-1 fold from ℤ/b to ℤ/m only costs a factor 2^(1/p). Then 2·6·403² = 1,948,908 < C*.
  - Nothing here depends on m. The constants are uniform because ℓ^(1.01) sums of (1+|j|)^(−r*) are bounded independently of the modulus.
- **Forcing.**
  - J is a set disjoint from B in label space, so ⟨B, J⟩ = 0.
  - The loss in returning to C is ≤ E. Each removed position is an excess, since B and C occupy disjoint positions.
  - Both table rows hold exactly (raised to the 101st/99th power).
- **§3.**
  - The binning identity is exact.
  - |c_j| ≤ min(1, 2/(1+|j|)) holds.
  - (4) holds by Cauchy–Schwarz over m consecutive shifts. The boundary is ≤ J² ≤ 2J².
  - The two discard bounds use n* ≥ m^(11/12). Uniqueness uses 2m^(−5/12) < m^(−2/5), which is the Lean `spacing` hypothesis 2JD² < n* with J = m^(1/2), D = m^(1/5).
  - r | g·d_j holds, and so does the shift-by-2r invariance r(2r + 1 − 2x).
  - e_0 ≠ 0 and the integer equality q·e_0 = 2pτ both hold.
  - L₀ = 10 + log₂ b is the only quantity that grows with m. It is absorbed by m^(1/60) for m ≥ 10^12000.
- **§4.**
  - Additivity and uniqueness of the lifts: 4H^225 < b.
  - Variance: 19/400 ≤ Σ|f̂|² because f² ≥ f on integers.
  - P, D and P − P² bounds hold, and so does the chain identity (Lean `chain`).
  - The final scalar step maps onto `obstruction` with H′ = H^(3/5). I checked all five hypotheses.
- **§5, integer complement.**
  - |f − f²|² ≤ H³·max(l − 1, 0) (Lean `defect`). Its sum over labels is at most the model excess.
  - So ‖f − f²‖₂² ≤ 3H³δ ≤ H^(−22). This is uniform in m because H is a fixed constant (T or T^2564) and the number of linear blocks is ≤ 5 + 9T^2562, independent of m.
  - The error (7) is 9δ plus omissions.
- **§5.1 and §5.2.**
  - In §5.1 the group sums are (xY − x)³, which gives gap coefficients x³, −2x³, x³. The groups separate (3v < L, 2u < v).
  - In §5.2: X₁ = c²(3a − 2c) and X₇ = a²(3c − 2a), each on an interval of length w.
  - The difference-of-cubes divisibility holds. Both cannot vanish (665U ≠ 0).
  - The algebra of B′, C, D, Z is Lean `allFour`. The height bounds T^1148 / T^1148 / T^2562 / T^2296 hold.
  - |E_X| ≤ 64·T^2562. Ends are unsplit because |D|·T^51 < m.
  - Every gcd ≤ H and every q, |τ| ≤ H⁵.

## Slips (no effect)

1. **§2.** "|1 − e(j/m)| ≥ … and 1 at zero": at j = 0 that quantity is 0. What is meant is the trivial bound |ŵ(0)| ≤ 1 ≤ K(0).
2. **§5.** The upper bound on the mean ("≤ 19/20 by the anchor") needs anchor density ≥ 1/20, not the 1/50 quoted. It holds, because the anchor has ≥ m/10 − 3 − 3δb positions (density ≈ 1/10).
3. **§3.** "|z| ≤ 2(1+|j|)" is loose: (b/m)(|j| + ½) suffices. Similarly "|z||c_j| ≤ 4", where 2 holds.
4. **§1.** The excess bound 2δb + 61 is loose (2δb + 10 suffices). Harmless.

## Recomputed and tested

- **`constants.py`:** 99 exact comparisons (integer and rational arithmetic, with worst endpoints) covering every inequality of §§1–5 and the Chain mapping. 0 failures.
- **`model_check.py`:** exact check on 3,478 words, b = 11..301, including a = c, c = 0, c = m, a = m and u or v = 1.
  - 125,411 retained positions. Formula (1) equals the true digit at every nonzero phase, and every zero phase gives digit 0 or m.
  - Square linear structure: 0 failures. Second difference of P equals X: 0 failures.
  - 2,127 cube splits are linear.
  - X₁ and X₇ and the end coefficients: 0 failures. §5.1 group sums: 2,273 cases, 0 failures.
  - At most 36 positions are omitted (bound 51). The partial-sum coefficient ℓ¹ is ≤ 10 (bound 64).
- **`fourier_check.py`** (floating point, a test only):
  - T1: 25,032 linear blocks, m ≤ 36, every step s. The pointwise domination by K∗V gives max ratio 0.098, max ℓ^1.01 norm 2.89, and max |ŵ|/K = 0.22.
  - T2: (4) on 132,286 (word, J) pairs. 0 failures.
  - T3: the binning identity for m ≤ 8. 0 failures, max |c_j|/bound = 0.98.
  - T4: the r·m/|e₀| bound on 1,800 cases. 0 failures.
- **Not checked numerically:** the large-m regime itself, which is out of reach. It rests on the written argument, which I checked line by line.
- **Not consulted:** the clone has no `contrib/lumen/c12-revisions/`, contrary to the brief. The proof does not cite it.

## Lean

- **Files:** `Density.lean` (does not import `Chain` or `Lift`), `Chain.lean`, `Lift.lean`. Copies were sha256-identical to the contribution.
- **Scan:** the only hits are `#print axioms` lines. There is no sorry, admit, axiom declaration, native_decide or other listed keyword.
- **Compile** (Lean 4.36.0, mathlib v4.36.0 links as in pr9-11-review, `flock`, `nice -n 10`):
  - Density: exit 0 in 11 s. Chain: exit 0 in 7 s. Lift: exit 0 in 5 s.
  - My `AxA.lean` imports all three: exit 0. All 13 theorems use exactly `[propext, Classical.choice, Quot.sound]`.
- **What they prove:**
  - `spacing`: integer uniqueness of the bin, given 2JD² < n.
  - `defect` / `defect_sum`: (l(l−1))² ≤ H³(l−1) and its finite sum.
  - `edit`: the per-label edit inequality for (7).
  - `chain` / `obstruction`: the §4 identity and scalar contradiction.
  - `Lift`: the congruence lifts, uniqueness, `align`, and `allFour`.
- **What they do not prove:** none of the analytic estimates (§2 Young/forcing, §3 frequency lemma, §4 bounds) or their assembly. There is no Lean statement of the theorem.

## Own breaches

- While looking for the "State" heading in `PLAN-2026-12-13.md` I saw the existing one-line entry for PR 12 referee B, which includes B's verdict. This was after my analysis, constants and tests were complete. I did not open B's files.
- Nothing is running on ivory or on eventeo.
