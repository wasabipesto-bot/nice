# PR 210, referee B: my statement before reading the contribution (written 23:48 UTC by `date -u`)

Sources: pinned `Basic.lean`, `Statements.lean` (Z12 copy), `W3/C4-PROVE.md` Lemma 1.1, `pr208/CHECK-B.md`,
PR 208 `full-heads/NOTES.md` §4, `Join.lean`, `Mass.lean` `incidence`. `Selected.lean` and `selected-masks/NOTES.md` not yet read.

**Setting.** b = PQ, 10 | b, s = b/10, so L = rootLen b = 2s, rootLen b / 2 = s, U = B = b^s. For x: H(x) = first s
digits (most significant first) of (xB)² then of (xB)³ (`leftWord`); D(x) = `commonTop` of the squares of xB, xB+B−1
(cap s) ++ the same for the cubes (sublist of H(x)). For y: E(y) = `lowDigits b (y²) s ++ lowDigits b (y³) s`;
W(y) = `joinWindow b 0 y` = digits L..L+s−1 of y³ (= digits 2s..3s−1).

**Selection theorem (my statement).** Let X, Y be finite, nonempty; E ⊆ [0,b); r, t with r + t ≡ 0 (mod b − 1).
Assume: (X) every x ∈ X has P^(2s) | x, B/2 ≤ x < B, x ≡ r, H(x) without repeats and disjoint from E;
(Y) every y ∈ Y has Q^s | y, y < B, y ≡ t, E(y) without repeats, set E(y) = E, E ∩ W(y) = ∅;
(L) for every y ∈ Y, #{x ∈ X : H(x) ∩ W(y) = ∅} ≥ L ≥ 1.
Then there is a set K ⊆ [0,b) with A = {x ∈ X : set D(x) = K}, C = {y ∈ Y : K ∩ W(y) = ∅} satisfying
L ≤ 2·2^b·|A|, |Y|·L ≤ 2·|X|·|C|, `JoinInput b A C` (any duplicate-free ordering), and `JoinPasses b x y` for all
(x, y) ∈ A × C. Proof: incidence with D = 2^b, U = |X|, M = |Y|: Σ_K w_K v_K ≥ |Y|L since each good row of y has
K(x) ⊆ H(x) missing W(y). Pass: (i) B²/2 ≤ n < B² gives lengths 4s, 6s (needs 2² ≤ b^1 and 2³ ≤ b), λ = b, n < b^L;
(ii) n ≡ 0, and 0 ∈ R_b as b even; (iii) D ⊆ H nodup, E(y) nodup, D ∩ E = ∅ from H ∩ E = ∅; (iv) E ∩ W = ∅, K ∩ W = ∅;
window independent of x by P^(2s) | x, Q^s | y. Note: "for every y ≥ L rows" with L ≥ 1 forces X nonempty; Y nonempty
is needed or the bound on |Y| is vacuous but the conclusion still asks a key (incidence needs M > 0).

**What would make it wrong or empty.** A hypothesis using the wrong objects (H vs D in the per-column count; set vs
list; key compared by list rather than set); the window taken from n with x ≠ 0 or at L ± 1; a band end that breaks
lengths (x = B/2 exactly: n² ≥ B⁴/4 ≥ b^(4s−1) needs b ≥ 4, fine); coprimality of P, Q not needed for the window
(PR 208 `family_cube` has none) but nothing breaks with it. Vacuity: P^(2s) ≤ B/2 needs P² < b roughly.

**Plan for an instance (my own code, M4).** Transcribe `dig`, `digits`, `lowDigits`, `commonTop`, `forcedDigits`,
`joinWindow`, `len`, `rootLen`, `rootBound`, `A b` membership, `JoinPasses`, `JoinInput` from the pinned text.
Bases b = 30, 60, 90, 120 with every coprime split P·Q, P² < b (else no x in the band: b = 60 → P ∈ {3, 4, 5}; b = 90 →
P ∈ {2, 5, 9}; b = 30 → P = 3). For each residue t, enumerate all y = Q^s η, η < P^s, with E(y) nodup and missing W(y);
group by (set E(y), t); take the largest group as Y (size 1 expected, as PR 208's referee B found). X = all x in the
opposite class, multiples of P^(2s) in [B/2, B), H(x) nodup and missing E; L = min over y of good rows. Then run the
selection exactly as the theorem says, check every conclusion, every pair by the pinned JoinPasses. Prefer an instance
where some selected pair has H(x) ∩ W(y) ≠ ∅ (the strong test fails, the pinned join passes). Mutants that must fail:
selected pairs required to satisfy H ∩ W = ∅; square and cube swapped (in H/D and in the window power); window at
L − 1 and L + 1; y not divisible by Q^s (Q^(s−1) only). Then the base-60 control x = 31733404992, y = 8·20^6.
