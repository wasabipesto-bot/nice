# Conjecture 12: roadmap to a complete proof (2026-12-12 19:04 UTC)

**Target.** In every base b, the only nice two-run number [a]^u [c]^v is 69 in base 10.

**Structure of any proof on the present route:**
- (R) the reduction (u ≤ K(a), v ≤ J(c), u + v = L): proved [C12];
- (C) a computation for small bases;
- (Cl) a classification: beyond B₁, every end-passing pair has both digits in a finite named list of families;
- (Fam) each family pair closed;
- (Br) a bridging computation between the C12 range (10⁵) and max(B₁, family thresholds).

New measurements are in this directory: `cls4.py` / `cls4_*.out` (every digit's J and K, 616 sampled bases from 1,000
to 99,400, classified by (g, τ)); `bridge4.py` (timing); and a reclassification of C12's `all_cands.txt`.

## 1. Pieces and status

| # | piece (exact statement) | status | what it takes |
|---|---|---|---|
| R | nice ⇒ u + v = L, v ≤ J(c), u ≤ K(a) | **proved, checked** [C12] | — |
| C | b ≤ 100,000: only 69 | **computed** [C12], one implementation; re-checked for F-family words by CHECK.md | an independent second implementation of the full search would remove the last single point of failure (≈ 3 core-hours at the C12 speed) |
| 5 | 4 \| m, a, c even, nice ⇒ v₂(m) odd ≥ 3 | **proved, checked** | — |
| F | both digits in F (g = 4, τ = ±8, ±16, 4 \| P): never nice | **proved, checked** (Theorems M, M2; CHECK, CHECK2) | — |
| G3 | both in G3 (g = 3, τ = ±9) | **proved outside 𝓔₃ ≈ {P, 2P}** (Theorem M3, CHECK3); core **open, no route in hand** | a cross-end lemma over ℤ[ω, ∛3]. The only covering available is P^(−1/3) (a box bound would then need P ≳ 10⁹, my estimate); or a new exact obstruction |
| G4′ | both in G4′ ∪ F, not both F | **partly proved**: v₂(m) odd ≥ 3 (Lemma 5); (high m/2 ± 2, low m − 2) (Lemma H) | wall tables per (τ/8, P mod 4) (route: Lemma W_τ, mechanical); τ = ±24 partners of m − 2 (ring ℤ[ω, ∛3] again: **no route**); (high m − 2, low m/2 ± 2) (open, route unclear) |
| G9, G9″ | g = 9 with x³ ≡ ±27 (q = 1); **and g = 9 with 2x³ ≡ ±27 (q = 2), found below** | open. Round-2 Lemma 9A is supported but unproved; nothing for q = 2 | walls for q = 2 (the normal form changes: 2X = P′m + τ′) and a core analysis |
| G8, others | g = 8 (τ = ±64), g = 16 (τ = −64), g = 7 (τ = 49), g = 6 (τ = −36), g = 2 (τ = 8), … | **open; not even listed before**. These occur among long ends (below) | — |
| mixed | pairs across families (G3–F, G3–G4′, G9″–G3, …) | open (sketch for G3–F) | wall bounds per family plus a small-factor argument; cross-end cores as above |
| Cl | for b ≥ B₁, end-passing ⇒ both digits named | **open, no effective route** | see §2 |
| Br | b in (10⁵, max(B₁, thresholds)] | not started | see §3 |

## 2. The classification (Cl)

**Exact statement needed.** There is an explicit B₁ and an explicit finite list 𝓕 of classes
(g, q, τ) — x with gcd(x², m) = g and q·x³ ≡ τ (mod m) — such that for every b ≥ B₁ and every pair a ≠ c with
K(a) + J(c) ≥ L, both a and c lie in classes of 𝓕. (A pair needs one end ≥ m/10. If every end is ≤ m/6, the other
end is then ≥ m/30. So 𝓕 must contain every class that has an end ≥ m/30.)

**Is the list provably complete? No. It is only observed complete, and the observed list is longer than named so
far.**
- C12's own candidate list (words passing both ends and the digit sum, b ≥ 1,000; 92 words): 77 F–F, 8 G3–G3,
  4 G4′–F, and **three outside every named family**:
  - b = 14,644 and b = 99,532 (the last candidate of the whole 10⁵ search): both digits have g = 9 and
    **2x³ ≡ −27 (mod m)** (q = 2);
  - b = 1,102: a G3 digit paired with a g = 1 digit with x³ ≡ −64.
- `cls4` (every digit, 616 bases): the longest end of a digit *outside* {F, G3, G4′, G9, G8} is 0.087m (1,000–3,000),
  0.092m (3,000–6,000), 0.108m (10,000–12,000, b = 11,944: g = 9, 2x³ ≡ 27), 0.099m (30,000–31,000) and 0.039m
  (11 bases near 99,000). These exceed m/30 everywhere.
  - Classes seen: g = 9 with q = 2; g = 7, τ = 49; g = 6, τ = −36; g = 16, τ = −64; g = 8, τ = −128; g = 3, τ = 45 and
    −18; g = 2, τ = 8.
  - Median of (longest non-named end)/√(m ln m): 0.9–1.0.
  - Maximum: 1.6, 1.9, 3.9, 5.4 in the four ranges, growing with m. These are slow classes, not random digits.
- **End-passing pairs** in the 616 bases: only F, G3 and G4′ above b = 3,000. Below 3,000 there are also a g = 1
  partner of F (τ = −255, −517) and the pairs above.

**What an effective classification would state, and the routes.**
1. *The first dialogue's Lemma 1 (inverse theorem):* if a run of N ≥ αm square digits meets no cube digit, then
   Qx³ ≡ τ with Q ≤ 32d/δ² and |τ| ≤ 4dm/(Tδ³), δ = α/144.
   - At α = 1/30: δ ≈ 2.3·10⁻⁴, so Q ≲ 6·10⁸·d, and condition (2) needs m ≳ 10¹².
   - The list 𝓕 it produces is finite but astronomically long. Each class would then need its own walls-plus-core
     analysis.
   - **Not a practical route** without a much stronger inverse theorem: grouping frequencies by denominator,
     smoother minorants, and exploiting that the square side is an exact AP (the advisor's suggestions; unquantified).
2. *The wall route (my round-3 note).* Lemma E′_τ needs 3s′² ≤ 4m/|τ|, i.e. |τ| ≲ m/(3·16²) = m/768 for the
   smallest step. For |τ| ≤ m/768 it bounds a run by σ/2 + O(s), where σ ≈ (4m/s)/gcd(τ, 4m/s).
   - With s = 16 this is ≈ m/(8·gcd), which is ≥ m/30 unless gcd(τ, m/4) ≥ 4.
   - **So the walls alone cannot push generic small-τ digits below m/30;** they give m/8-type bounds.
   - And they say nothing for |τ| ≳ m/768, which is most digits. There the cube is not slow, and only the
     square–cube mechanism (Lemma 1) bounds the run.
   - **Conclusion: the wall route does not give the classification.** It gives run ≤ m/8 + O(1) for small-τ digits,
     which helps only after Lemma 1 has reduced to small τ.
3. *A computational classification* (bounded α, explicit). For each class, the relevant end lengths are measured
   (here and in C12) far below the needed bound for generic digits: about √(m ln m), i.e. 0.03m at 10⁴ and 0.01m at
   10⁵. Turning that into a proof is a pair-correlation statement (`PUSH24/XII/NOTES.md` §6): open.

**My assessment: Cl is the decisive open piece, and I see no route to an explicit B₁ below about 10¹⁰ with present
tools.**

## 3. The bridge (Br)

Measured: the C12 C code takes 20 min × 8 threads ≈ 2.7 core-hours for every base to 10⁵, with all digits. Python
takes 0.83 s per base at b = 10⁴ (all digits). The work grows like b^{2.5} (b digits × runs of order √b, though the
slow digits run to b/8).

| bridge | 10⁶ | 10⁷ | 10⁹ |
|---|---|---|---|
| **all digits** (needed while Cl is unproved) | ≈ 850 core-h (C, scaled from C12) | ≈ 2.7·10⁵ core-h | ≈ 10¹⁰ core-h: infeasible |
| **named-family digits only** (valid only once Cl holds from B₁): G3 core bases (m = 3P, 6P) plus the other open families, ≈ 6 slow digits per base, J + K ≈ m/4 steps each at 0.85 µs/step (Python, measured `bridge4.py`) | ≈ 7 Python-hours (≈ 0.1 C-hour) | ≈ 600 Python-hours (≈ 6 C-hours) | ≈ 5·10⁶ Python-hours (≈ 5·10⁴ C-hours) |

The family-restricted bridge is cheap to 10⁷ and heavy but finite at 10⁹. The all-digit bridge is the expensive
one: feasible to 10⁶ (one week of the M4), out of reach at 10⁷ and beyond. **So a complete proof needs B₁ ≲ 10⁶
for the all-digit bridge, or a proved classification**, after which the family bridge costs at most a few C-hours
to 10⁷.

## 4. Remaining families and mixed pairs (closability)

| piece | judgement |
|---|---|
| G4′ wall tables (τ/8 = ±1, ±2 with P ≢ 0 mod 4; ±4) | closable by walls (mechanical, like G3W) |
| G4′–F (high m − 2, low m/2 ± 2) | unclear; needs a cube–square collision with explicit m − 2 and m/2 ± 2 digits (possible, both explicit) |
| G4′ τ = ±24 partners of m − 2 | needs a new idea (ℤ[ω, ∛3]) |
| G3 core M ∈ {P, 2P} | needs a new idea (same ring) |
| G9 (q = 1), G9″ (q = 2), G8, the g = 6, 7, 16 classes | walls probably reduce each to cores (data: g = 9 long ends only for m = 2^a 3^b · small); cores unknown |
| mixed G3–F, G3–G4′ | walls plus small factors (closable outside an explicit set); cores like G3's |

## 5. Estimate (mine, stated as such)

- **Expect to close** with present methods: the remaining G4′ wall tables; mixed pairs outside explicit sets; the
  wall reductions of G9, G9″, G8 and the other small classes to "core" bases (prime-like M). That is a few weeks of
  rounds like these, each family a round or two.
- **Genuinely uncertain:**
  1. the cores whose square slopes live in rings other than ℤ[ω] (G3, τ = ±24, presumably G9″ and the g = 6, 7
     classes). Theorem M2's Eisenstein covering has no analogue with P^(−1/2) quality there;
  2. **the classification lemma Cl** with an explicit B₁ small enough to bridge.
- **Single result that would most change the picture:** an effective inverse theorem: "a collision-free end of
  length ≥ m/30 forces q·x³ ≡ τ with q ≤ Q₀ and |τ| ≤ T₀ for b ≥ B₁", with Q₀, T₀ ≲ 100 and B₁ ≲ 10⁶. With it, the
  rest is a finite list of family analyses plus an all-digit bridge of ≤ 850 core-hours. Without it, conjecture 12
  is **not** within reach in a few weeks. I would put a complete proof at well under 50 % on that horizon.
