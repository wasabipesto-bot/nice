# PR 110, referee A: before reading the proof (written from the Statement only)

**Statement in my words.** ∃ b₀ such that for every prime power b ≥ b₀ with b mod 5 ≠ 1, with
L = ⌊(b+3)/5⌋, T = ⌈b/√log b⌉, s = L − 1 − T, Q = b − 1: ∃ M ⊂ {0..b−1}, |M| = L (M may depend on b but
not on the class) such that ∀ r mod Q with I_b ∩ (r mod Q) ≠ ∅:
#{n ∈ I_b, n ≡ r : (1) cube digits at L ≤ i < 2L all in M; (2) all other digits of n² (all of them,
leading included) and of n³ (positions < L and ≥ 2L up to the top) outside M; (3) the 2s digits
n² at 0..s−1 and n³ at 0..s−1 pairwise distinct; (4) #labels in exterior ≥ 0.5573b and in all ≥ 0.6838b}
≥ exp(−0.624b)·#(I_b ∩ r mod Q).

Note "each class" must mean each NONEMPTY class (I_b may miss classes); check how it is handled.

**Conjecture 3** (PUSH24/III/NOTES.md §1): for large b = 2^k, 4 ∤ k: #{n ∈ A_b : exterior Nodup ∧ middle ∩
exterior = ∅} ≥ e^(−0.85b)|A_b|. Items (1)+(2) give "middle ∩ exterior = ∅" (the second requirement read
alone). The first requirement (exterior Nodup, b − L distinct letters) is not given: item (3) gives only 2s ≈ 0.4b
of the 0.8b exterior letters distinct, item 4 gives a count of distinct labels, not injectivity.
2^k is a prime power, so the family is covered if the theorem holds; A_b is a union of classes mod b − 1.

**What would refute it.** A class r in which the fraction is smaller: e.g. classes where the top/low
boundary words are forced (the low digits of n², n³ depend on n mod b^j, not on n mod Q, so fine; but the
top digits depend on the real size of n, which ranges in an interval of I_b; I_b is an interval-union
of n determined by lengths). A class with few elements (|class| ~ |I_b|/Q is huge, b^L/b, fine).

**Small exact cases.** The theorem is asymptotic (b₀ unspecified); small b cannot refute it. Constants
0.624, 0.5573, 0.6838 are recomputable from their defining expressions.

**Expected weak points.** (a) the relative error: the event has probability exp(−cb); an equidistribution
error O(b^(−A)) absolute is useless; the proof must compare a product of b-ish tests, with error relative
to the product. (b) the boundary digits (top digits of n², n³ correlated through the real n; low digits
correlated through n mod b^j) — the comparison law must keep them exact. (c) uniformity in r mod Q when
d | gcd(·, Q). (d) carries into position L and 2L. (e) the prime-power hypothesis — where used?
(f) the 4T + 5 positions that MA left uncontrolled: what replaces them.
