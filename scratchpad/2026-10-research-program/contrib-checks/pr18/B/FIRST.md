# PR 18, referee B — FIRST.md (written before opening the contribution's PROOF.md)

Started 2026-12-15 03:11 UTC. Written between two readings of `date -u` (03:14:45 and 03:18:41 UTC), after
reading `PUSH24/V2/PROOF.md` in full (lines 1–901) and nothing of the contribution (only its file names and
sizes). (An earlier version of this line gave a time range that I had not read from the clock; corrected.)

## The statement, as claimed to me (from the director's message; to be compared with the contribution's text)

Notation of V2: b ≥ 2 the base, p = b − 1, N(n) ∈ ℤ^b the digit-count vector of (digits of n²)(digits of n³) in
base b; `KNice b k n` ⟺ N(n) = k·**1**; `KFeasible b k` ⟺ ∃ n ≥ 0 with ℓ(n²) + ℓ(n³) = kb and
n² + n³ ≡ k·b(b − 1)/2 (mod b − 1).

**Claim (C18).** For every integer b ≥ 20 there is K(b) such that for every integer k ≥ K(b) with `KFeasible b k`
there is an integer n ≥ 1 with N(n) = k·**1**.

V2 proves this for b ≥ 216 and for b − 1 prime ≥ 19 (Theorems A, B), through Theorem C: "b ≥ 20 and IC(b) ⟹ the
conclusion". The contribution is said to replace the target marginals of V2's Definition 5.2 (A_*, A′, A_l) by
others, for which the analogue of IC holds at every b ≥ 20, everything else of V2 unchanged (offsets t⁰, lift
law, string Lemma 4.1, switches).

Quantifiers: ∀ b ≥ 20 ∃ K ∀ k ≥ K (KFeasible b k → ∃ n, KNice b k n). Same `KFeasible` as V2, the same k.

## What would refute it

Not a counterexample in integers (K(b) is astronomically large). The claim is refuted *as a proof* by any one of:

1. a base b ∈ [20, 215] where a new marginal has an entry < 1/(2(p − 1)) (then Lemma 4.1 does not apply), or is
   not a probability vector on ℤ/p;
2. a base where the new marginals do not give 2S(t⁰) + 3u = (5/b)·**1** exactly, with S the mixture that V2's
   column formula (i) of §7 actually produces (digit 0 from residue 0 in state 0 and in state q above 2t_1;
   digit p from residue 0 in states 1..q−1 and in state q below 2t_1);
3. a base where the p × p matrix J = (∂S_c/∂t_j) is singular or its inverse bound ι is not the one used;
4. the marginals depending on something chosen later (m, strings, lifts, H_c, high part);
5. the general argument for b ≥ 216 using a bound on u that is false, or an inequality that fails at p = 215;
6. the theorem stated being about another notion (another feasibility, "infinitely many k", a sub-family of k).

## Small exact cases that can test it

- u^{(1)}, u^{(2)}, u from the cosets 𝒦_{k′}(δ) (Definition 2.3) at every b ∈ [20, 215]; both descriptions of
  u^{(k′)} (coset average; law of ⌊bR′/U⌋) must agree.
- V2's own IC at b ∈ [20, 400]: must reproduce the 19 exceptions exactly (a test of my code against V2's T8).
- New marginals at every b ∈ [20, 215]: all entries, exact rationals; the mean identities; J.
- Lemma 4.1 with the new marginals at small M₀ (the lemma is V2's; a sanity test only).
- The numeric inequalities of V2 with a stated "p ≥ 19"/"b ≥ 20"/"b ≥ 7": smallest valid base each.

## Where I expect it to be weakest

(a) The outer state A_* now has to absorb the unevenness of u_c (c ≠ 0) with weight (1 + t_1 − z) ≈ 0.88; with
the general bound |u_c − 1/b| ≤ 6/(p(p − 1)) I get (p − 1)(A_*)_c ≳ 1 − 11.4/p, which is > 1/2 only for p ≥ 23.
So b = 20, 21, 22, 23 (and the composite p with rough u) can only be settled by exact values of u: the general
argument cannot reach 20, and the finite check must be really exact and really use V2's u.
(b) For b ≥ 216 the proof of Proposition IC has to be rewritten (the two identities change); an error there
would not show in any table.
(c) (A_*)_0 and A′_0 are forced by the equations for the digits 0 and p (if A^{(0)} = A^{(q)}); if the
contribution moves them it must re-derive S_0, S_p, J row 0 and ι.
(d) Whether ε, w, t_1, z are V2's.
(e) What the Lean file states compared with what the text needs.

## List 1 — properties of the target marginals that V2's argument uses (extracted from V2 alone)

The marginals are A^{(0)} = A^{(q)} = A_* and A^{(l)} = A_l = A′ + ε(e_{l−1} − w), 1 ≤ l ≤ p (Definition 5.2).
Places of use: Def 5.2, Def 5.3, Lemma 5.4, Lemma 7.3, Lemma 7.5, §9 steps 1–3. Nowhere else (§§1–4, 6, 8 and
Lemmas 7.2, 7.4, 7.6 never see them).

- **P1 (support).** Each A^{(l)}, l = 0..q, is a vector indexed by ℤ/p with coordinate sum 1.
- **P2 (positivity = IC).** Every entry of every A^{(l)} is ≥ 1/(2(p − 1)) — the hypothesis of Lemma 4.1
  (p ≥ 3). Used through Lemma 4.1 (i) (square, Lemma 7.3: counts within p − 2 of m·A^{(l)}_a) and Lemma 4.1 (ii)
  (cube, Lemma 7.3: the differences δ^{(l)}_i of every state are uniform on the non-zero residues up to one
  deletion and p − 1 changes; ≤ p − 1 zero differences). Both parts need the same hypothesis and nothing else
  about the marginal. P2 for A_* at 0 is also what bounds ι.
- **P3 (the ideal map is the true mixture).** S(t) of Def 5.3 must equal Σ_l (t_{l+1} − t_l) Σ_a A^{(l)}_a ψ_l(a)
  with V2's ψ (ψ_l(a) = e_a, a ≠ 0; ψ_0(0) = e_0; ψ_l(0) = e_p, 1 ≤ l ≤ q − 1; state q split at 2t_1). With
  A^{(0)} = A^{(q)} = A_* this is Def 5.3. (General form: S_0 = t_1A^{(0)}_0 + (1 − 2t_1)A^{(q)}_0;
  S_c = t_1A^{(0)}_c + (1 − t_q)A^{(q)}_c + Σ_{l=1}^p (t_{l+1} − t_l)(A_l)_c; S_p = Σ_l (t_{l+1} − t_l)(A_l)_0 +
  (2t_1 − t_q)A^{(q)}_0.)
- **P4 (means; Lemma 5.4 (b)).** 2S(t⁰) + 3u = (5/b)·**1** exactly, at the centre t⁰ of the chamber box:
  S_0(t⁰) = (5/b − 3u_0)/2, S_c(t⁰) = (5/b − 3u_c)/2 (1 ≤ c ≤ p − 1), S_p(t⁰) = (5/b − 3u_p)/2. In V2's
  parametrisation: (1 − t_1)(A_*)_0 = Q/2; (z − t_1)A′_0 + (2t_1 − z)(A_*)_0 = Q/2;
  (1 + t_1 − z)(A_*)_c + (z − t_1)A′_c = Ā_c; and Σ_l w_l A_l = A′ (weights w_l from t⁰).
- **P5 (symmetry).** A^{(0)} = A^{(q)} (used only to write S); u_0 = u_p (so that Q serves both ends).
- **P6 (rank and inverse norm; Lemma 5.4 (c)).** J = (∂S_c/∂t_j)_{0≤c≤p−1, 1≤j≤p} invertible with
  |J⁻¹r|_∞ ≤ ι‖r‖₁, ι = (1 + 3/(A_*)_0)/ε. Uses: ∂S_0/∂t_j = 0 for j ≥ 2 and ∂S_0/∂t_1 = −(A_*)_0 ≠ 0;
  A_{j−1} − A_j = ε(e_{j−2} − e_{j−1}) for 2 ≤ j ≤ p (bidiagonal); ‖(A_* − A_1) restricted to c ≥ 1‖₁ ≤ 2; ε > 0.
  ι only has to be a finite number depending on b alone (it sets η = ρ/(24bι) and m ≥ 24ιp²/ρ); "ι ≤ 120p"
  and "‖∂S/∂t_j‖₁ ≤ 3" are used for size estimates only (§10), by no step.
- **P7 (chamber membership; Lemma 7.5).** Nothing about the marginals beyond P4 + P6: t* ∈ 𝒦_{ρ/2} follows from
  the exact hit at t⁰, ι, and m large. So the marginals must be built on V2's own t_1 = 3/20, z = t_q⁰, w_l.
- **P8 (order of choices; §9 step 1).** The marginals depend on b alone (through p, t⁰, z, u, ε) and are
  fixed before m, the strings, H_c, the lifts and the high part.
- **P9 (not used).** The lift law (Lemmas 3.8, 7.4), the switches (§6), the lattice (§2), the lengths (§8), the
  rounding (Lemma 7.6) do not see the marginals; no relation between the strings of different states is
  needed (Lemma 4.3).

## List 2 — places where V2 needs b ≥ 216 or "b large" (thresholds as V2 states them; exact smallest bases
are computed in `v2facts.py` → `LISTS.md`)

| # | place | V2 says | what is really needed |
|---|---|---|---|
| L1 | Proposition IC (by hand) | p ≥ 215 (or p ≥ 19 prime) | entries of A_*, A_l ≥ 1/(2(p−1)) |
| L2 | Lemma 2.5 / Def 2.6 | any p | \|u_c − 1/b\| ≤ 6/(p(p−1)), u_c = u_{p−c} |
| L3 | Lemma 2.4 (f), 2.5, 7.4 prime case | p ≥ 5 prime | 𝔤 = 1, d = p |
| L4 | Lemma 2.7 (lattice) | b ≥ 7 | d_c ∈ Λ generate Λ |
| L5 | Lemma 2.9 (collision) | b ≥ 7 | low digits of X = L₀³ are 1, b − 6 ≥ 1; b − 5 ≤ p |
| L6 | Lemma 3.6 (signs) | — (any p) | 12p² > (2/d)(p + 4p²); 12p(p+1) > 2; 4p² > (2/d)(p + 4p²) |
| L7 | Lemma 4.1 | p ≥ 3 | λ_a defined (p ≠ 2) |
| L8 | Lemma 5.1 (a) | p ≥ 19 | bounds on σ, z, w_l |
| L9 | Lemma 5.1 (b) | p ≥ 19 | separation ≥ ε₀; 1 − 3z ≥ ε₀; z < 2t_1 |
| L10 | Lemma 7.3 last line | p ≥ 19 | 2p² + 5p + 25 ≤ 3p² |
| L11 | Lemma 7.5 (b) | — | 5 + 3p² ≤ 4p² |
| L12 | Lemma 8.1 (lengths) | b ≥ 20 | each I_λ (j ≥ 3) contains a multiple of d²; proof: b^{1/6} − 1 ≥ 0.64 |
| L13 | Def 3.0, §9 | b ≥ 20, m ≥ 8 | bulk columns exist |
| L14 | error terms (Lemmas 7.3–7.6, §9) | none in b | absorbed by m, V₀, K(b) chosen after b: no "b large" |

The only use of 216 is L1.
