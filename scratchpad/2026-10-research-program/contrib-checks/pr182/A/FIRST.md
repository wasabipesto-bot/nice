# PR 182, referee A: the statement before the proof

Written after a first continuous read of NOTES.md (the statement and the proof came in one read; this note records
the statement and the points of attack as fixed before the line-by-line pass).

Quantifiers. Fix 0 < δ < 1, f ≥ 0, κ ≥ 0, κ + f < σ ≤ δ, τ > 0. Then ∃ η > 0 (function of these five only) and
b₀ such that for every admissible b ≥ b₀, every class of I_b mod b − 1 (or A_b), every J ⊂ [⌈δL⌉, L) with |J| ≤ fL,
every integer vector c on the band with ≥ τL units mod b outside J, every B: (E, C) ↦ ℂ with |B| ≤ 1, every real
cubic P: |E_n B(E(n), C(n)) e(P(n) + b⁻¹Σ c_j d_{L+j}(n³)²)| ≤ N^(−η).

At g = 0, κ = σ small: the shape of EX.19 (B on low and high digits, no free middle digits) but with κ, σ fixed
fractions instead of λ = O(τ). With B ≡ 1, P = 0: EX.18 restricted to S ⊂ [δL, L).

Refutation would need: a placement J and coefficients c where B on the J word plus E correlates with the phase at
the unit positions outside J (e.g. if the free word determined the outside digits up to N^(o(1)) choices), or a P
cancelling the phase; heuristically each unit digit outside J gives b^(−1/2).

Small finite forms: the match condition (difference digit in {0, b − 1}); the measure (2/b)^g; the count (3) per
cell and branch; the per-pattern linearity of the paired phase and the digit Fourier majorant behind (4); at most two
preimages of a unit digit (even b); the cube lemma ν^(2^l) in a cyclic group and the integer lift; the averaged gcd
bound; the identity for T(n) and the root Z_h.

Where a proof of this shape is weakest: paying b^g only once (every later loss must be relative to π = (2/b)^g);
the second Taylor step (an absolute error times b^g would kill it); a frequency chosen per shift (the gcd sum over
shifts would then not apply: m = Dh resonates); the zero frequency; the order of pigeonholes.
