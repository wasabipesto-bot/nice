# PR 170 (query-barrier), referee A: the statement before the proof (written 2026-12-26 11:49 UTC)

**Statement in my words.** Pinned notation of `W3/C4-PROVE.md` §1: for a base b, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋,
e = L − 2s, B = b^s, U = b^(s+e), W(x, y) = ⌊(xB + y)³/b^L⌋ mod B (s digits). WQ (§3.4): input b, a b-bit mask F,
y < B, a range [x′, x″), a sorted array A of distinct x ∈ [U/b, U); output the x ∈ A ∩ [x′, x″) with no digit of
W(x, y) in F. Theorem K's hypothesis H(δ₀, c, k₀): ONE algorithm such that, for every b and every such A,
preprocessing costs ≤ c·b^k₀·|A|^(2−δ₀) and every query on A costs ≤ c·b^k₀·(1 + |A|^(1−δ₀) + out).

Claim: H restricted to (1) F = {1} in every query, or (2) y = b in every query, already gives a deterministic
algorithm for bichromatic OV on N + N vectors in dimension d = c_OV·log N in time N^(2−ε), ε > 0 not depending on
c_OV. So under the (deterministic) OV conjecture, H fails, even restricted.

**What would refute it.** A gadget where the window digit does not equal the claimed Boolean (a carry from below
or above, a higher digit equal to 1, a digit position outside 0..s−1); prefixes not in [U/b, U), not distinct, or
suffixes ≥ B; the base not of the pinned form (s, e fixed by b, so e = 1 must be checked from b, and "c = 10d+1"
must give L odd and s large enough); the accounting: b must be poly(log N) so that b^k₀ is N^o(1); N ≤ |range|;
the out term: with many orthogonal pairs the query cost is not bounded by |A|^(1−δ₀), so the reduction must stop
at the first answer (clock argument, needs the constants c, k₀ known, or a decision version).

**Small exact tests.** Build both gadgets from the definition of W for d = 1, 2, 3 (all vector pairs, exhaustive),
check W's digits against the orthogonality predicate, the ranges, and the claimed "other digits avoid 1".

**Weakest expected place.** The carry control in (1) (the lower digits of n³ feeding a carry into the lowest
window digit) and keeping all higher window digits ≠ 1 for every pair; in (2) how one suffix and a mask encode
the vector v (mask has only b bits, so d ≤ b, base linear in d).
