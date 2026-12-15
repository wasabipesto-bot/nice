# PR 20 (contrib/lumen/c5-small) — referee B (from the foundations)

Started 05:00 UTC, report written 05:11 UTC (`date -u`). Working files: `contrib-checks/pr20/B/` (FIRST.md written
before the proof was read; scripts and outputs). Remote: `eventeo:~/research/contrib-check-pr20-b/` (copies of the
scripts only). Contributed `check.py`, `reproduce.sh` not run; referee A's files not read.

## Verdict: PROVED AS STATED (relative to the cited parts of V2)

No gap found; no slip that changes anything. The proof is not an adaptation of V2's marginals: it replaces V2's
denominator d ∈ {p, 2p} by a long repunit d = (b^L − 1)/p, which removes every use of "b large" in V2.

## Recordable statement

For every integer b ≥ 2 there is K_b such that every k ≥ K_b with `KFeasible b k` (the pinned definition) has an
n ≥ 1 with N(n) = k·**1** (digits of n² followed by n³). Equivalently, for k ≥ K_b a k-nice number exists iff
kb ≢ 1 (mod 5) and (b ≢ 3 (mod 4) or k even). Written proof, conditional on V2 §1, Lemmas 3.1–3.5, Def. 6.1 and
Lemmas 6.2–6.6, 7.2 (`PUSH24/V2/PROOF.md`, three AI referee reports), whose hypotheses I checked are free of any
lower bound on b once Lemma 2.9 is replaced as here. K_b is not evaluated. New relative to what is on file: bases
2–19 (written proof for b ≥ 20 was C5.5; Lean b ≥ 216).

## Foundations (my list, before the proof; `B/FIRST.md`)

V2's bounds on b: d_p and the collision digit b − 6 (b ≥ 7); strings (p ≥ 3); offsets (p ≥ 19); marginals/IC
(b ≥ 20 with PR 18); Lemma 7.3 (p ≥ 9); Lemma 8.1 written for b ≥ 20; and at b = 2 the cube mechanism is void
(d = 1, every δ ≡ 0). What a new theorem had to supply: a near-uniform cube law, square laws reaching the target,
a Jacobian bound fixed before m, switches generating Λ, length classes, residue — in a non-circular order. The
contribution supplies each: (1) square phase {2c/d} = N/(b^L − 1), a word of L − 3 digits a (both h_a, h_a + 1,
never phase 0, so no sign rule); (2) cube numerator a unit mod d on alternating groups, full grid by the stride
b^L = 1 + pd, ‖law − u‖₁ ≤ 2b/d; target laws v_l = u + (e_l − w)/(2b), Jacobian columns (e_{j−1} − e_j)/b, inverse norm
b; exceptions ≤ b − 1 per state, independent of m; switch d_p = e_0 − e_p from X ≡ 1 (mod b²) (digits 1, 0); lattice
decomposition valid at p = 1; lengths from b^{j₀} > 10·pd². Order: L, d, P → m (Δ < ρ/(4b)) → strings → B_* → J₀ →
high parts → V₀ → K_b; no step uses a later one.

## Attack points

1. **Statement vs pinned KFeasible.** The theorem is stated with `KFeasible` itself. Criterion = KFeasible for
   every b ≥ 2 and large k (proof: length windows [5L−3, 5L] all nonempty and long; residue r²(r+1) ≡ kbp/2 mod p
   solvable iff not (b ≡ 3 mod 4, k odd)). Exact computation (`B/feas.py`, validated by brute force on 42 small
   pairs): b = 2…30, k = 1…300, 8,700 pairs: they differ only at (2,2), (2,4), (2,5), (4,2), (5,1) (criterion true,
   not feasible), i.e. only below K_b. So the theorem is exactly conjecture 5's inner clause, for every b ≥ 2.
2. Bulk comparison (5)–(7): recomputed: Δ = 12/L + 6b/d + (6b+40)/m dominates (12m/L + 12 + 6bm/d + 6(b−1) + 21 + 5)/(m+1).
3. V2's switches: Lemmas 6.2–6.6 use codes base 16, guards base 4, Lemma 2.9 only at the top cluster; replaced (9) verified.
4. Order: as above; Δ involves only b, L, d, m.
5. Table of §6: all 18 rows recomputed exactly (`B/local.py`): correct. Residue r = 0 / p/2 − 1 checked b < 200, k ≤ 40.
6. Binary and ternary followed by hand: d = 2^L − 1 (L ≡ 1 mod 6), words 0…001/0…011 and 1…1001/1…1011, one switch
   e_0 − e_1 (X ≡ 1 mod 4: 1,0 → 0,1), Λ = {v_0 + v_1 = 0}, q = 1, 2 states; b = 3: d_1 = e_2 − 2e_1 + e_0, d_2 = e_0 − e_2.
7. Real-integer tests (`B/root.py`, eventeo): n = R + S₀ with the repunit d, V = Ld², offsets multiples of Ld, m = 8–9:
   b = 2 (L = 7), 3 (L = 5), 4 (L = 4): every square bulk window (237) is a rotation of the predicted word for its
   (state, digit, h_a or h_a + 1); every cube bulk window (522) has numerator ≡ b^{−1−pos}·3k′(c_{i−1} − c_i) mod d.
   Negative control (wrong word, wrong k′) fails as it should.
   Also (`B/local.py`): words (1) for b = 2…19 at two L each (756 cases, ℓ¹ ≤ 6/L); grid bound (2) at full period
   (18 cases, worst 0.18 of the bound) and the orbit identity; §2 separation/laws/derivative/inverse for b = 2…40;
   collision (9) for b = 2…19 with the true L₀ (padding compressed); 5,400 lattice decompositions. All pass.

## Slips (harmless)

- §1 "residues at exponents j + Li": the grid is over i ∈ [0, d²) in d rounds; stated correctly, only terse.
- (2) the per-digit error is ≤ 1 per grid, so b/d would do; 2b/d is a valid overestimate.

## Lean (`Orbit.lean`, read in full, not compiled: role B)

Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom` declaration, `opaque`; only three `#print axioms` lines. States: the stride
(1+pd)^i ≡ 1 + d·p·i (mod d²); `noRepeat`/`orbit`: for d coprime to p and x, {(1+pd)^i x mod d² : i < d} =
{x mod d + dj : j < d}; `digitBound`: the number n of j < d with ⌊b(y + dj)/d²⌋ = c satisfies |bn − d| ≤ 2b. Auxiliary
to (2) only; nothing about the theorem.

## Not checked

The cited V2 lemmas beyond reading them for b-dependence (their correctness rests on V2's three reports); switches
not built on real integers at small b (only the window count identity); K_b not evaluated, no k-nice number exists to
test. No rule breach; nothing of mine running on ivory or eventeo.
