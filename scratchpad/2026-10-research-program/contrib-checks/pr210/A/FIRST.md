# PR 210, referee A: the theorem that would close gap 1 of PR 208 (written before reading the contribution)

Written 2026-12-27 23:47 UTC (`date -u`), from `pr208/CHECK-A.md` gap 1, `full-heads/NOTES.md` §1 and §4, the
pinned `Basic.lean`/`Statements.lean` (our read-only copies) and `W3/C4-PROVE.md` Lemma 1.1 only.

**Setting.** s ≥ 1, b = 10s = PQ (P, Q ≥ 1; coprimality is not needed for the window: B = b^s = P^s Q^s in any
case), B = b^s. Pinned: rootLen b = (10s+3)/5 = 2s, so the pinned s is rootLen/2 = s, L = 2s, the window is the
cube digits of n = xB + y at positions 2s..3s−1, and JoinInput asks b^(s−1) ≤ x < b^s, y < b^s, both lists nodup.
H(x) = first s digits of (xB)² ++ first s of (xB)³; D(x) = the pinned commonTop pair (square then cube, ends xB
and xB + B − 1, cap s), a sublist of H(x); E(y) = s low digits of y² ++ of y³; W(y) = digits 2s..3s−1 of y³.

**Theorem wanted.** Let X, Y be finite sets of naturals, r, t residues mod b − 1 with r + t ≡ 0 (b even, so
b(b−1)/2 ≡ 0 and n ≡ 0 passes the digit sum), E a set of digits, L > 0. Suppose
1. every x ∈ X: P^(2s) | x, x ≡ r, B/2 ≤ x < B (or the C4.38 band [B/2, 199B/200), a subset), H(x) nodup and
   set H(x) ∩ E = ∅;
2. every y ∈ Y: Q^s | y, y < B, y ≡ t, E(y) nodup, set E(y) = E, E ∩ W(y) = ∅;
3. every y ∈ Y: #{x ∈ X : H(x) ∩ W(y) = ∅} ≥ L.
Then there are A ⊆ X, C ⊆ Y with L ≤ 2·2^b·|A| and L·|Y| ≤ 2·|X|·|C| (hence both nonempty when Y ≠ ∅),
set D(x) the same K for all x ∈ A, K ∩ W(y) = ∅ for y ∈ C, JoinInput on the lists of A and C, and
**JoinPasses b x y (the pinned predicate) for every (x, y) ∈ A × C**. The pass step: forcedDigits = E(y) ++ D(x)
(Lemma 1.1 (a)); window = W(y) because B³ | 3x²yB² + 3xy²B under P^(2s) | x, Q^s | y; nodup from E(y) nodup,
D ⊑ H nodup, D ⊆ H disjoint from E; exclusion from E ∩ W = ∅ and D ⊆ K, K ∩ W = ∅; n ∈ A_b from
B²/2 ≤ n < B² (len n² = 4s needs b ≥ 4, len n³ = 6s needs B⁶/8 ≥ B⁶/b, i.e. b ≥ 8) and n ≡ 0 mod b − 1.
With M = |Y|, U = |X|, L = L₀ this is display (2)'s two factors 2^b and 2U/(ML₀)·M.

**How such a Lean statement could compile and still not be that theorem.**
- (i) Wrong objects: a local `JoinPasses`/`forcedDigits`/window not equal to the pinned text, a `common` that is
  not commonTop (other ends, other cap, cube before square), or the key taken as set H(x) (then the selection is
  the stronger, lossy H-test, i.e. PR 208's `join_of_left`, and the gap is not what was closed).
- (ii) Vacuous hypotheses: conditions nothing satisfies (a band and divisibility with no x; set E(y) = E with
  |E| ≠ 2s for a nodup list; a count hypothesis L forced to 0; s = 0 or b < 8 slipping into the length step).
- (iii) A weaker conclusion than written: A or C allowed empty, the bounds stated the other way round or with
  |X|, |Y| in the wrong places, JoinPasses only for pairs also satisfying an extra test, or no JoinInput.
