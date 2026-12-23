# Q12: a numerical adversary for (CT_K)

Written 2026-12-23 (started 18:21 UTC, final time in §8) by an agent of this program (assignment Q12 of
`EX/BRIEF-3.md`), alone. Folder `EX/q12/`; runs on the M4 in `~/claude/ex-q12/` and on eventeo in
`~/research/ex-q12/` (outputs copied back to `EX/q12/m4/` and `EX/q12/ev/`). Protocol fixed before the first search
run: `EX/q12/PROTOCOL.md` (18:26 UTC; one change at 18:33 UTC, listed there with its reason). Labels: **[P]** proved
here (proof given), **[C]** computed (program, range), **[J]** judgement. The report `EX/Q-CUBES-TWOSIDED.md` did not
yet say "repairs applied" when I started; I took (CT_K), Lemma R and Theorem D in the referee's corrected form
(`EX/REFEREE-Q10.md` §§0, 4, 6). Nothing here says anything about the existence of nice numbers.

{{VERDICT}}

## 1. What was computed

**The statistic [C: `ctx.c`].** As in the report's §§2, 5.1 and the referee's `ct.c`, at small b:
- D ∈ {1, 2} (the statement needs D ≥ (4K+1)b/ln b), L free (the statement has L = ⌈b/5⌉), μ = L − D − 3,
  ℓ₃ = 2L + 4D, ℓ₂ = L + 4D, M₃ = b^(L+5D+3), M₂ = b^(5D+3), R = S₀ = b^D, J = [b^(L−1), b^L);
- one cube window function 𝔉 = ∏_j φ_j and one square window function 𝔊 = ∏_j ψ_j, the same at the four corners
  (conjugated at corners 2, 3), values in the closed unit disk;
- Δ := Ω⁻¹ Σ_(r,s) w_r w_s (𝓑_(r,s) − 𝓓_(r,s)) exactly: 𝓑 directly, 𝓓 by a digit/carry transfer matrix over the
  common translate.

**Checks of my own code.**
- 𝓓 by transfer matrix against brute force over V mod b^(ℓ₃), straight from the definition: worst difference
  3.0·10⁻¹⁶ (b = 2, L = 6, D = 1) and 5.5·10⁻¹⁴ (b = 2, L = 7, D = 2) [C: `ctx check`, `refrep_ivory.out`,
  `check_*.out`].
- Analytic gradient of |Δ|² against a central finite difference: relative error 1.2·10⁻¹⁰ and 7.3·10⁻¹¹ [C: same].
- The identity of §2 (1) on every 1/2000-th element: 0 mismatches [C: same].

**Reproduction of the referee's values [C: `ctx refrep`, `refrep_ivory.out`].** I re-implemented the generator his
families are drawn from (as his file describes it) and recomputed three of his entries in `q10-ref/b1.out` with my
own evaluation:

| referee's entry (`b1.out`) | his |Δ| | mine |
|---|---|---|
| b = 3, L = 5, D = 1, random unimodular (fam 3), seed 1 | 3.355411·10⁻² | 3.355411·10⁻² |
| b = 5, L = 4, D = 1, quadratic phases (fam 2), seed 1 | 7.026713·10⁻³ | 7.026713·10⁻³ |
| b = 3, L = 6, D = 1, digit characters (fam 1), seed 2 | 1.344922·10⁻² | 1.344922·10⁻² |

avg 𝓑, avg 𝓓 and the pointwise maximum agree to all printed digits as well. My gradient adversary beats his
coordinate ascent where both ran (b = 3, L = 5: 0.464 against 0.368; b = 7, L = 4: 0.289 against 0.065; see §3).

**Adversary classes (PROTOCOL §3) [C: `batch.sh`, `batch4.sh`].**
1. General digit products: Adam ascent on |Δ|² with the exact gradient, unimodular values (angle parametrisation;
   at b = 3, L = 5 the disk-valued version reached only 0.217 against 0.427 from the same start), DFREQ = 10 (𝓓 and
   its gradient refreshed every 10 steps, exact at every recorded value), several restarts per cell (seed 1; restart 0
   starts from the mean-field family of class 4). The disk-valued version (values in the disk, zeros allowed) is run
   from the best cylinder of class 2.
2. Indicator type: random half-sets; **all** digit patterns on the bottom k and the top k window positions
   (k ≤ 2 for b ≤ 7, k = 1 for b ≥ 9), each evaluated on the real data and on null 2 ("cylinder scan").
3. Character type: random digit characters e(θ_j d), additive characters of the window value e(ax/M₃), a real
   character of the top digits, quadratic phases e(c_j d²/b).
4. The referee's non-product example projected onto products: its digit-product shadow is the first-order direction
   at 𝔉 ≡ 1 ("mean field", F = proj(1 + t·h), h = the steepest first-order direction of Δ at 𝔉 ≡ 1, t scanned). At
   𝔉 ≡ 1 the first-order part of Δ is exactly the deviation of the digit marginals of the four corners from uniform
   (the translate's corners are uniform), so this is the projection of "g = 1 on the cube window values".
5. Concentrated on the carry event: 1[d = b − 1] on the bottom k positions (carry chains), random phases on the bottom k
   positions only (top k for comparison), and for every extremal family the split Δ = Δ_samp + Δ_carry of §2 (2).

**The null.** Null 1 (protocol §5): n³ replaced by an independent uniform x per element. Null 2 (protocol change of
18:33 UTC): one uniform x_n per n, shared by all shift pairs as n³ is. In both, E[𝓑_null] = 𝓓 exactly for every fixed
family, so whatever the optimiser finds on a null is overfitting of a finite sample. Null 2 is the comparison of
record; the two nulls turned out to agree within 5 % where both ran (b = 3, L = 5: 0.262 and 0.249).

## 2. Exact facts found on the way [P]

(1) **One carry bit.** Write E_c := ((n+h_c)³ − n³) mod b^(ℓ₃) = q_c b^μ + ρ_c with 0 ≤ ρ_c < b^μ. Then ρ₃ = 0 and
ρ₄ = ρ₂. *Proof:* E₃ = (n+u)³ − n³ with u = sb^μ is divisible by b^μ; E₄ − E₂ = (n+r+u)³ − (n+r)³ is too. □ Hence with
x₁ := ⌊n³/b^μ⌋ mod M₃ and κ(n) := [n³ mod b^μ + ρ₂ ≥ b^μ], every corner reads X_c = x₁ + q_c + κ·1[c ∈ {2, 4}] mod M₃,
and with G_κ(x) := 𝔉(x) 𝔉̄(x+q₂+κ) 𝔉̄(x+q₃) 𝔉(x+q₄+κ):

    𝓑_e = w_e G_(κ(n))(x₁(n)),     𝓓_e = w_e [(1 − p) E_x G₀ + p E_x G₁],   p = ρ₂/b^μ.

So Δ = Δ_samp + Δ_carry with Δ_samp := Ω⁻¹Σ w(G_κ(n)(x₁) − E_x G_κ(n)) (the window value is sampled, the carry is the
true one) and Δ_carry := Ω⁻¹Σ w(κ(n) − p)(E_x G₁ − E_x G₀) (the true carry against its translate law).
[C: 0 mismatches in `ctx check`.]

(2) **The carry excess has mean zero.** If n runs over a union of complete residue systems mod b^μ, then
Σ_n (κ(n) − ρ₂(n)/b^μ) = 0. *Proof:* (n+r)³ mod b^μ = n³ mod b^μ + ρ₂ − κb^μ, and the two residues have the same sum over
a complete system. □ J is such a union (b^μ | b^(L−1)); J(r, s) differs from it by ≤ 2R + 2|u| elements. So Δ_carry is a
covariance between the carry excess and the carry sensitivity E G₁ − E G₀ of the window function; its size for
concrete families is in §3.

(3) **Window characters are exact.** If 𝔉(x) = e(ax/M₃) (a digit product, φ_j(d) = e(adb^j/M₃)), then G_κ(x) =
e(a(q₄ − q₂ − q₃)/M₃) does not depend on x or κ, so 𝓑_e = 𝓓_e for every element and every square weight: Δ = 0.
[C: |Δ| ≤ 2·10⁻¹⁷ in every cell, `fams_*.out`.] Likewise Δ = 0 whenever 𝔉 ≡ 1, for every 𝔊.

(4) **Positions where the corners agree see only the modulus.** If at window position j the corner digits satisfy
d_j(X₁) = d_j(X₃) and d_j(X₂) = d_j(X₄) (or 1 = 2 and 3 = 4) for an element, then φ_j enters that element only as
|φ_j(·)|²|φ_j(·)|², and a unimodular φ_j cancels. For b = 3 this holds at the bottom position j = 0 for **every**
element: the bottom digit of q₃ is 3n²s mod 3 = 0, corner 3 gets no carry (ρ₃ = 0), and q₄ − q₂ ≡ 3(n+r)²s ≡ 0
(mod 3) with the same κ. (This is the referee's b = 3 degeneracy of his §3, here at the level of (CT).) At the top
of the window the pairs agree up to carries on about 3D − 2 cube and 3D − 1 square positions, because q₂ < b^(L+2D+5)
while the window has L + 5D + 3 digits. [C: agreement profiles, `agree.py`, `agree.out`: at b = 3, L = 7, D = 1 the
bottom cube position agrees for 100 % of elements and the top for 85 %; at D = 2 the top four positions for 75–100 %.]

{{SECTION3}}

## 8. Rules, files, state

{{SECTION8}}
