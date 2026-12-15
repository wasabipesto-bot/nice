# PR 20, referee C: first notes

Written 2026-12-15 ~05:17 UTC. **Breach recorded:** my first file reads opened `PROOF.md` in the same batch as the
pinned statement, so these notes were written after one pass over the proof, not before it. They record what I
would test regardless of the proof's shape.

## Statement (pinned, every quantifier)

`conj5`: ∃ b₀, ∀ b ≥ b₀, ∃ K, ∀ k ≥ K, KFeasible b k → ∃ n, KNice b k n, where
`KNice b k n` ⟺ ∀ c < b, count of c in (Nat.digits b (n²) ++ Nat.digits b (n³)) = k (no leading zeros), and
`KFeasible b k` ⟺ ∃ n, len(n²)+len(n³) = kb ∧ n²+n³ ≡ k·(b(b−1)/2) (mod b−1).

The contribution claims b₀ = 2: for EVERY b ≥ 2 there is K_b. Refutation would be one base b ∈ [2,19] with
infinitely many feasible k having no k-nice n.

## Literal content at b = 2 and b = 3

* b = 2: `MOD 1` is trivial, so `KFeasible 2 k` ⟺ ∃ n, ℓ₂(n²)+ℓ₂(n³) = 2k. For an l-bit n the sum is 5l−3..5l and
  for large l all four occur, so feasible ⟺ 2k ≢ 1 (mod 5) ⟺ k ≢ 3 (mod 5) (large k). `KNice 2 k n`: n² and n³
  together have exactly k zero bits and k one bits (no leading zeros). Infinitely many feasible k: content.
* b = 3: n²+n³ = n²(n+1) is always even, so the congruence mod 2 forces 3k ≡ 0, i.e. k even; with 3k ≢ 1 (mod 5):
  k even, k ≢ 2 (mod 5). Content: e.g. every k ≡ 0 (mod 10).

## Small exact cases

The theorem itself has no small instance (thresholds are astronomically large). Testable: the repunit arithmetic
(gcd(d,6pb)=1, b^P ≡ 1 mod pd³) for b = 2..19 and admissible L; the square pair words and h_a at b = 2, 3; the
cube orbit bound ‖π(ξ/d²)/P − u‖₁ ≤ 2b/d by brute force where P is small (b = 2, L = 7; b = 3 with a small L);
collision differences d_c at b = 2, 3 with genuine X = L₀³; the lattice decomposition with d_p = e₀ − e_p;
the A_top length classes at b = 2; and a genuine binary macro root (m = 8, V = 5P) whose square and cube bulk
gaps can be read digit by digit.

## Where a proof of this shape is weakest

1. Every place V2 used b ≥ 20 or b ≥ 7 silently (digit b − 6, constant-digit Lemma 2.2, signs in Lemma 3.6, the
   interior condition): has each been removed, or is it still used through a cited lemma?
2. q = p offsets (V2 had p + 1) and b states: does any cited lemma depend on q = p + 1?
3. Zero phases: the sign of a gap matters only at phase 0; claimed never to occur in good bulk gaps.
4. Uniformity: "at most b − 1 exceptional differences per state" must be per band and per formal gap and
   independent of m, L, V; the error must enter Δ divided by m.
5. Order of choices: B* before J₀ before the high part; V₀ after all finitely many reference settings.
