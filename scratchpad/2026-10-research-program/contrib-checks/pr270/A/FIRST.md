# PR 270, referee A: what I expect before reading the proofs (written 2026-12-30, after 11:57 UTC)

Read so far: the notes' statements only, C4.36 §2 and §7 (offset-words NOTES), the entries C4.66 to C4.68 and the
printed statements of C4.67 (`Tail.total`) and C4.68 (`fixed`, `growing`, `early_mass`, `firstDepth`) in the compile
report of 2026-12-30a.

## The recorded steps, in my words

Fix p > 3 prime, R ≥ 1 coprime to p, b = pR, and for every i a natural v_i with R^i v_i ≡ 1 (mod p^i). For each depth
i ≥ 1 and each 0 ≤ a < p^(i−1) put y = 2 + pa and, for e = 2, 3, V_e = R^i·(v_i·y^e mod p^i) ∈ [0, b^i). The word at
depth i is the 2i letters: digit j of V_2, digit j of V_3, for j = 0, …, i − 1 (units first, zeros read). Retained:
all 2i letters distinct and nonzero, and each offset bin (letter mod R) used at most ⌊p/2⌋ times. Weight: on retained
words ∏_c p^(k_c)/(m_c)_(k_c) with m_c = p − [c = 0]; 0 otherwise. ν_i1 = p^(−(i−1)) Σ_a weight (the full
denominator p^(i−1), also at i = 1 where there is one root, a = 0).

Claim (record §2, "initial depths"): for 1 ≤ i ≤ d = ⌈p^(2/5)⌉, ν_i1 = 1 + O(d²/p); proof by: depth one letters
R·(v_1·4 mod p), R·(v_1·8 mod p) distinct nonzero; step l → l + 1 (l ≥ 1): lifts Y_t = y + p^l t, t < p, keep the old
2l letters, the two new letters move affinely in t with nonzero slopes and nonzero difference of slopes, so each of the
2l + 1 forbidden values (zero, old letters) kills at most one t per new letter and the diagonal kills at most one:
≤ 2(2l + 1) + 1 = 4l + 3 excluded lifts. Union bound: illegal fraction at depth i ≤ Σ_(l=1)^(i−1)(4l + 3)/p =
(i − 1)(2i + 3)/p. Weight ≥ 1 on retained words (each factor p/(m − k) ≥ 1), so lower side ν_i1 ≥ 1 − (i−1)(2i+3)/p
once the cap is automatic (2i ≤ ⌊p/2⌋). Record §7: from §2, ν_s1 ≥ 1 − o(1) (with the depth steps; C4.67/C4.68
supply ν_s1 ≥ ν_(d0)1 − 1/(4p)).

Quantifiers to watch: "for every i" on the inverses; a₀ = 2 fixed (not any unit); i ≥ 1; 4i ≤ p for `early`;
log p ≥ 160 and 1 ≤ i ≤ d for `first_estimate`; for `fixed`/`growing` EVERY s ≥ 1 with 8s ≤ pR plus the row condition
and 100·coeff(n,4) ≤ log p, giving ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12 exp(−log p/5).

## What would refute it; small tests

- A legal parent with more than 4l + 3 illegal lifts (would need a slope or slope difference ≡ 0 mod p, or a new
  letter's quotient not affine in t: e.g. a carry from the low part into the new digit that depends on t).
- The new digit: digit l of V_e(Y_t) = ⌊V_e/b^l⌋ mod b. Its offset (mod R) is fixed by the R-adic condition; its
  quotient by R moves with t with slope (v_(l+1)·e·y^(e−1) / ... ) mod p. The low part modulo b^l must not depend on t
  (prefix agreement); I will check that V_e(Y_t) ≡ V_e(y) at depth l modulo b^l, with the v_l of depth l vs v_(l+1) of
  depth l+1 (different representatives at different depths: the CRT residue does not depend on the representative).
- Exact small cases: p = 5, 7, 11, 13 with R = 1, 2, 3, i up to 3 or 4: enumerate, compare illegal fraction with
  (i−1)(2i+3)/p, ν_i1 with both sides of `early`.
- Mutants: 4l + 2; root class y ≡ 1 (the depth-one letters coincide); denominator p^i; capped paths at weight one.

## Where I expect a formal statement to fall short

1. The cap: `failures` is "before the cap"; `early` needs the cap not to bite: 2i letters, bin count ≤ 2i − 1 before
   the last letter, need ≤ ⌊p/2⌋; 4i ≤ p gives 2i ≤ p/2, so 2i ≤ ⌊p/2⌋ for integers. Check the off-by-one.
2. The upper side of `early` via C4.68's `early_mass` asks 4d ≤ p and i ≤ d with its own d; here d = i is used?
   Then exp(8i²/p): fine if instantiated with d := i.
3. `fixed`/`growing` for s < d₀: through `early` at s needs 4s ≤ p, which follows from s ≤ d₀ and 4d₀ ≤ p. For s ≥ d₀
   through C4.68 `fixed` needs d₀ ≤ s, 8s ≤ pR, the coefficient condition. And `first_estimate` at i = d₀ needs
   log p ≥ 160, which must be derived from 100·coeff(n,4) ≤ log p (coeff ≥ 640 n³ ≥ 1.6 at n ≥ 1, so fine for n ≥ 1;
   check `Family.block a` ≥ 1, i.e. n ≥ 1 at a = 0).
4. 3d²/p ≤ 12 exp(−log p/5): d ≤ 2p^(2/5) gives 3d²/p ≤ 12 p^(−1/5) = 12 exp(−log p/5). And ≤ 3/8 needs
   p^(1/5) ≥ 32, i.e. log p ≥ 5 log 32 ≈ 17.3. The 1/(4p) loss must be absorbed: 1 − 3d²/p − 1/(4p) ≥
   1 − 12 exp(−log p/5)? Needs 3d²/p + 1/(4p) ≤ 12 p^(−1/5): this needs slack in d ≤ 2p^(2/5) (the `room` lemma
   with +1/4 seems to be exactly this: (i−1)(2i+3) + 1/4 ≤ 3d²). Check.
5. The object: is `failure`'s average over a : Fin(p^(i−1)) of the path `atDepth p R v i (2 + p a)` the same path as
   in `Average.nu` (rootPath with b = v i, root a₀ + p h)? A mismatch in letter order or in the inverse would make
   `failures` a statement about another object, though `early` could still be right if it is stated on `Tail.total`.
6. Hypotheses that cannot hold together: the inverses "for every i" including i = 0 (R^0 v_0 ≡ 1 mod 1, trivial).
