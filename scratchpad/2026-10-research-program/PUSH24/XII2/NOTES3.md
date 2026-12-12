# XII-2 round 3 notes (2026-12-12 08:54 UTC)

Files: `SKETCH3.md` (plan, written first), `KILLTEST3.md` (enumeration), `PROOF3.md`, `check3.py` and `check3.out`
(exit 0), `lib3.py`, `kt3.py` with its outputs, `kt3_analyse.py` / `.out`, `t3_walls.py`.

## Outcome

- **Family (i), G3 (g = 3, τ = ±9): closed outside an explicit set, stopped at the cross-end step.**
  - Theorem M3 (proved, effective, every base): a nice G3–G3 word needs M = m/3 ∈ 𝓔₃.
  - 𝓔₃ is M ∈ {P, 2P} plus a thin 2-power-heavy set: 102 values in [33,334, 400,000), against 46,347 of the form P or
    2P.
  - It stops at the cross-end step for M ∈ {P, 2P}. The slopes live in ℤ[ω, ∛3]; Theorem M2's Eisenstein plane
    covering needs ℤ[ω]. Only a P^(−1/3) covering is available, which would need P ≳ 10⁹ (my estimate, not
    computed).
- **Family (ii), G4′: partly closed.**
  - Every pair inside G4′ ∪ F needs v₂(m) odd ≥ 3 (Lemma 5).
  - Lemma H closes the dominant measured pair (high m/2 ± 2, low m − 2), for v₂(m) = 3 and for most M with
    v₂(m) ≥ 5.
  - It stops at the general G4′ wall table: τ = ±24 partners of m − 2 (ring ℤ[ω, ∛3] again), the orientation
    (high m − 2, low m/2 ± 2), and the thin set with a large power of 2.
- **Mixed pairs covered:**
  - G4′–F: Lemma 5 and Lemma H as above.
  - G3–F, G3–G4′: not proved; sketch in PROOF3 §4.

## Proved / measured / guessed

**Proved** (PROOF3, line by line):
- the reflection-wall lemmas for any τ (P_τ, S_τ; E′_τ with a fixed-separation sweep, E = e₀ + s⌈16/s⌉, replacing
  √M by O(s); W_τ);
- the G3 wall table (G3W), run bounds (W3), transverse walls T3 (second difference 3tH/D), square factors Q3;
- Theorem M3;
- Proposition G4′-5;
- Lemma H with Proposition G4′-H.

**Measured:**
- check3: W, R (run / bound ≤ 0.981, the bound is nearly sharp), T, Q, M (𝓔₃ census to 400,000), H;
- KILLTEST3: G3 to 60,000; G4′ and F to 30,000; no nice word.

**Guessed:**
- that 𝓔₃'s cross-end case could be closed with a P^(−1/3) covering for P ≳ 10⁹;
- that (high m − 2, low m/2 ± 2) never passes both ends (measured to 30,000).

## What an independent checker should attack first

1. **Lemma E′_τ step 3** (|Θ| ≥ λ(E) with the fixed separation s′ ≥ 16) and step 2 (no wrap from 3s′² ≤ 4m/|τ|).
   Every G3 and G4′ run bound rests on it. check3 W tests it on 8,252 walls.
2. **Lemma G3W(b)** (M even: walls only at even S, e₀ = 2^{f+1}d), and the use in T3 of the odd-S walls with
   X ≡ 0 (mod 2H) for M even.
3. **Lemma H(d)**: the forced digit n = 1 needs u ≥ 4, and the class-0 condition needs M ≡ 2 (mod 4).

## What remains of conjecture 12

1. **G3 core M ∈ {P, 2P}.** A cross-end lemma over ℤ[ω, ∛3]. The data: end-passing pairs persist (66 to 60,000, the
   largest at 57,262), with very few digit-sum survivors.
2. **G4′:**
   - a general wall table per (τ/8, P mod 4);
   - the τ = ±24 partners of m − 2 (same ring problem as G3);
   - the orientation (high m − 2, low m/2 ± 2);
   - mixed G3–F and G3–G4′.
3. **Then g = 9 and g = 8**, as in the round-2 list.
4. **The effective "every long end comes from a named family" lemma** (dialogue Lemma 1). As written it gives
   Q ≤ 32d/δ² and needs m > 8.3·10⁸ at α = 0.1.
   - An effective version needs an explicit inverse theorem for quadratic Weyl sums with small constants. The
     absolute-value losses in (8)–(13) (Fourier minorant, triangular weights) should be replaced by grouping
     frequencies by denominator.
   - Alternatively, the wall machinery gives a direct route for **cube–cube** collisions. A long end forces every
     wall S with small step s to be absent from the interior, and walls exist whenever τ(S − 1) + 2P ≡ 0 (mod 4m/s)
     is solvable with s small. That holds whenever gcd(τ, 4m) is small relative to m, i.e. for *every* digit with
     |τ| ≪ √m; the run bound is then σ/2 + O(s).
   - **So an effective classification may follow from the walls alone:** for |τ| (the centered x³ mod m) below about
     √m/40, Lemma E′_τ applies with s ~ 4m/gcd(...). The open part is the digits whose cube residue τ is *not*
     small. For those the walls have large steps, and one needs the square–cube (Lemma 1) mechanism.
   - I see a route there, but I have not checked it: show that a long end forces small |τ|, by Lemma 1 made
     effective only in its inversion step (14)–(16), which is already explicit.

## After the check (2026-12-12 09:08 UTC)

The independent check (`CHECK3.md`) found Theorem M3, Proposition G4′-5, Lemma H and Proposition G4′-H sound: no
ERROR, no GAP, one SLIP. `PROOF3.md` §3 and `KILLTEST3.md` claimed that no (high m − 2, low m/2 ± 2) pair passes both
ends below 30,000. That was false.

My recount from the kt3 outputs: 43 such pairs with m/2 ± 2 ∈ G4′ (9 with v₂(m) = 3), the largest at b = 1,253. The
kt3 enumeration skips F–F pairs, so the cases with m/2 ± 2 ∈ F(m) are not in my count; the checker found 75 in all.
All of them are inside [C12]'s range.

Both sentences are corrected; v1 is kept as `PROOF3-v1.md`. No proof used the sentence. `check3.py` was re-run: exit 0.
