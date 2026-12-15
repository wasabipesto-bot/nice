# PR 30 (`contrib/lumen/middle-alphabet/`), referee A

Started 2026-12-15 04:59 UTC (`date -u`), report written 05:10 UTC. Read: `PROOF.md`, `NOTES.md`, `Grid.lean` in
full; `contrib/lumen/long-prefix/GREEDY.md` (PR 28, "G") in full; C10U Theorem A and Lemmas 1.1–1.4; pinned `conj3`,
`conj6`; `PUSH24/III/NOTES.md` (W1, W2). Not read: `audit.py`, `products.py`, `reproduce.sh` (not run, not read),
anything under `contrib-checks/pr28/` or `pr30/B/`. `FIRST.md` written before the proof was opened.

## Verdict

**(i) and (ii): PROVED AS STATED, CONDITIONAL ON G (PR 28) in the extended form described below.** I followed every
step of PR 30 §§1–5 and found no failing step; every constant reproduces. The one input not proved in PR 30 is G's
§§1–5 argument re-run with a different initial condition. I read that argument line by line as it is used here and
found no error (details below), and I tested its exact algebraic inputs; but G is being refereed separately, and
what PR 30 needs is **more than G's stated Prefix lemma**, so the record should carry the condition until G's own
referees have confirmed it.

## What exactly is used from G, and with what changed initial condition

Not the Prefix lemma (G) as stated (it counts low parts with 2s distinct labels from the **full** alphabet, and does
not imply (1) of PR 30). PR 30 uses the **proof** of G, §§1–5, with:

- initial available set U₂ = U \ {1, b−2, b−1, 2} for a fixed U of size ⌊ub⌋ (2/5 < u < 1), instead of all b labels
  minus those four; initial Fourier error ε₂ = O(1/log b) (from the block construction of §1) instead of 4/b;
- lower density u* := (u − 2/5)/2 instead of 1 − 2α*, β = u*²/4; s = m − T, so 2s/b → 2/5;
- the comparison function of G §5 started at y₀ = D·b^{−1/3} + ε₂ instead of D·b^{−1/3};
- conclusion: at least b^s·exp{b(J(u) − o(1))} low parts a < b^s, a ≡ b − 1 (mod b²), whose 2s low labels are
  distinct and all in U, J(u) = ∫₀^{2/5} log(u − x)dx.

My check of those G steps: (8) and the inverse d = A + B − c₂ − c₃ (exact big-integer test, 7 bases incl. 6 | b);
the ≤ 72 multiplicity of I⁺ (observed ≤ 3); (9) for random restricted U, all (v, w), b ∈ {12, 18, 25, 30} (max
ratio 2.5 against 5); (10); (11) via the 144/(βb) atom bound; (12) (numerator u²B_z + R_{z,0} + R_{0,z}); the
mean-zero/bounded-variation property of B_{k+1,z} for z of order 2, 3 and the derivation of (13)–(14); the
mod-3 martingale split; the comparison y(t) = exp{1 − (1 − log y₀)e^{−Dt}} (y(1) → 0 iff y₀ → 0, which holds with
ε₂ = O(1/log b)); the path count. None of these uses the full alphabet: only density ≥ u*, the Fourier bound of the
current set and Parseval. Where the changed condition enters (first lookahead V₂ ≥ β; u_k ≥ u − 2s/b > 2u* on all
paths since at most two labels are removed per stage; y₀ → 0) it is satisfied. Exact DFS counts of the restricted
tree (b = 30, 40, 50, s = 5–6) are 1.02–1.26 times the independent-model product ∏(|U_k|(|U_k|−1)/b).

## Recordable statements

(i) There is B such that for every b ≥ B with b mod 5 ≠ 1 there is an L-label set M (union of O((log b)⁴)
intervals) such that in every residue class mod b − 1 at least exp(−0.624b) of the class's roots in I_b have: all L
middle cube digits in M; the s = L − 1 − T low digits of n² and of n³ (T = ⌈b/√ln b⌉) pairwise distinct and
outside M; every exterior digit outside M except at a fixed set of ≤ 4T + 5 positions; D_ext ≥ 0.5573b and
D ≥ 0.6838b. Same on every nonempty sieve A_b. B is not effective. Conditional on G as above.
(ii) For every θ < 1 − 3/(5e) = 0.779272…, for all sufficiently large b with b mod 5 ≠ 1 (ineffective), at least
exp(−1.455b) of each class mod b − 1 in I_b have D ≥ θb (with (i)'s clauses 1–3 for a suitable M); hence pinned
`conj6` with any θ ∈ (1 − 1/e, 0.77927). Not the constructive form, no threshold. Conditional on G as above.

**What (i) gives for conjecture 3:** neither clause of `MiddleUsesLeftover`. Exterior `Nodup` is obtained only for
the 2s ≈ 2b/5 low digits (D_ext ≈ 0.557b of b − L ≈ 0.8b positions, so repeats are certain); "middle labels ∉
exterior" is obtained except at ≤ 4T + 5 = o(b) exterior positions. It is the W1 ∧ W2 combination of
`PUSH24/III/NOTES.md` with linear s and the exterior tested too, above the e^{−0.85b} budget for this weaker event.

**Consistency of θ > 3/4.** Recomputed: 1 − 3/(5e) = 2/5 + (3/5)(1 − 1/e) is exactly the independent-model coverage
of 2b/5 distinct low labels plus 3b/5 positions drawn uniformly from the remaining 3b/5 labels (the maximum of
ν(1 − e^{−γ/ν}) at γ = 3/5 is at ν = 3/5). It is an existence statement at exponentially small fraction
exp(−1.455b) against ~b^{b/5} roots; no conflict with the random-root value 1 − 1/e = 0.6321, our Lean 0.6405,
PR 28's 0.67071, or the constructive 3/4 (which asks for an algorithm).

## Gaps and slips

No gap found in PR 30's own §§1–5. Points to record:

1. (Dependency, the only real condition.) G's proof must hold for an arbitrary initial available set of density
   ≥ 2u* with Fourier error o(1), not only for the full alphabet; PR 30 asserts this in §1 rather than G stating it.
   I found it true on reading G; it should be named in G's record as a corollary-level extension.
2. (Ineffectivity.) §3 needs exp(O(b log log b)) = E^{o(1)} with E = b^{T/1000}, i.e. 5 log log b + O(1) <
   √(log b)/6000 roughly: b is astronomically large. The text says "no finite threshold"; correct.
3. §2 block fact needs b large: exact check b = 7…159 (b mod 5 ≠ 1) finds no full block only at b = 8, 13.
4. Minor: §1's "valid fraction changes by at most 10/K" (5/K + O(1/b) suffices); harmless.

## What I recomputed (`contrib-checks/pr30/A/`)

- `constants.py` → `constants.out`: 60-digit decimal: first cost 0.6231435513 < 0.624; D_ext 0.5573877361 > 0.5573;
  D 0.6838118479 > 0.6838; 1 − 3/(5e) = 0.7792723353; second cost limit 1.4549201680 < 1.455 (and values along δ → 0
  below it); common-alphabet limit 1.0730116670 < 1.074; b − (5m + 2) ∈ {0..3}, other root lengths impossible,
  uncovered count b − 5m + 4T ≤ 4T + 5, all b = 7…159.
- §2 by hand: Theorem A (d = 2: Q ≤ 64δ^{−2}, ‖Qγ‖ ≤ 2^{16}δ^{−6}M^{−2}) and Lemma 1.2 quoted exactly, hypotheses met;
  q ≤ 256E⁴ ≤ E⁵, distance 2^{22}E^{16}/N², q′ ≤ 8E⁷, 64E^{31}/(N²Y), N²Y = b^{3m−s}/Q³, den(Sα₃) | b^{2m}, cubic
  part constant on classes mod q₃, ‖β‖ ≤ q₃E²/(2N), NY = b^{2m−s}/Q², den(Sα₂) | b^m, den ≤ 2Q²E^{17}.
- §3 by hand: product formula, digit-vector indexing of l, ℓ¹ bound (C′(log b)⁵)^{w}, grid sum ≤ E^{81}b^{−T},
  Cauchy–Schwarz. `tests.py` E: product formula and telescoped low block exact (discrepancy 1e−16), D: differencing
  identity and Y − 1 ≤ |F_a| ≤ Y + 1 exact (b = 7, all r).
- §4–5 by hand: Bonferroni/Chebyshev, γ/ν values, cost exponents, the 1/b block loss.
- Not checked: no small-base test of (4) or of the §2 test at real parameters is possible (T ~ b/√ln b); I did not
  re-derive the Fejér-kernel estimate inside G §4 beyond reading it.

## Lean (`Grid.lean`)

States three auxiliary algebraic facts: `stride` (the second difference identity at step q with qSc = z), `embed`
(h/M with M | qSh maps to k/(qS), 0 < k < qS, with the mirrored endpoint), `inject` (that map is injective). Not the
theorem; nothing about digits, sums or counts. Scan: only `#print axioms` (three lines) matches the list; no
`sorry`, `axiom` declaration, `native_decide`, etc. Compiled on eventeo in `~/research/contrib-check-pr30-a/`
(packages linked as in `pr9-11-review`, Lean 4.36.0, its Mathlib, not the contributor's pin `fc4f59e`):
`Grid.lean` exit 0 (5 s); my `AxA.lean` (import Grid, `#check`, `#print axioms`) exit 0 (3 s); all three theorems
depend on exactly [propext, Classical.choice, Quot.sound].

## Rule breaches

None. Light checks on ivory (niced, capped, sequential); Lean only on eventeo under the lock; nothing in /tmp;
nothing left running.
