# XII-8 sketch: the middle theorem for m = g·M (written 2026-12-14 05:58 UTC, before the proof)

> **Correction, 06:20 UTC** (after `stats1.py`): the right parameter is the cofactor G = m/M, not g = gcd(x², m). The
> g = 4 pairs with m/4 prime are already dead by the 2-adic digit-sum lemma; the live g = 4 bases are m = 8P. The
> thresholds below are for the wrong cofactor in that case; `PROOF.md` and `NOTES.md` have the final statements.

Status of this file: a plan with first data. Nothing here is proved yet. Notation: b the base, m = b − 1 = g·M with
M prime, L = ⌈b/5⌉, n = [a]^u [c]^v, u + v = L; F, f the minorant pair of `PUSH24/XII5/PROOF.md` Lemma 3;
D_T(z) = (sin πTz / (T sin πz))².

## 1. What the data show (first 5,865 of 73,279 words; the full run is in progress on eventeo)

Data set: every end-passing pair of `PUSH24/XII6/run1e6/pairs.txt` (24,235 pairs, 100,001 ≤ b ≤ 10⁶) at three
splits (the two extreme admissible ones and the midpoint), plus the 578 words through the digit-sum congruence.
`midseg.c` computes every digit of n² and n³ exactly and counts, for every cube segment and every square segment
(cut at the junction exponents), the digit values they share. `stats0.py` classifies the pairs.

1. **Classes** (`stats0.out`, all 24,235 pairs): every digit of every pair satisfies q·x³ ≡ τ (mod **g·m**),
   g = gcd(x², m), with (g, q, |τ|) ∈ {(4, 1, 8), (4, 1, 16), (4, 1, 24), (3, 1, 9), (9, 2, 27)}; both digits of a
   pair have the same g. m/g is prime for 20,925 pairs. For those, min(u, v) ≥ 0.0749·m (g = 4), 0.0834·m (g = 3),
   0.0890·m (g = 9). No pair has c ≡ a (mod M). **a + c = m** in 425 (g = 4), 56 (g = 3), 54 (g = 9) pairs.
2. **Mechanism.** The cube segments next to the two ends and the central one, all of length min(u, v), have
   "cubes" X₁ = 3ac² − 2c³, X₇ = 3a²c − 2a³ and X₅ = a³ + 3ac² − 6a²c (u ≥ v) or X₃ = c³ − 6ac² + 3a²c (u < v).
   These are **not slow**: min over j < 2g of |j·X mod g·m| is in the thousands for every generic pair (against 8,
   9, 27 at the ends). Such a segment shares digit values with **every** long square segment at 0.52–1.45 times the
   random rate len₂·len₃/m (25,322 segments, none with zero shared values). So the word dies everywhere at once in
   the middle; the collision to prove is (designated middle cube segment) × (the square digits of the longer end).
3. **The certificate numbers.** With the resonant part R_res = Σ_{j=1}^{2g−1} 2F(jM/b)·D_T(jX/(gm)) and the
   non-resonant part err = (√M/T₁)(b/n₂ − ½) of the certificate (below), R_res + err < ½ would prove a collision.
   R_res = 0.0000 for every generic word in the sample; for a + c = m it is ≤ 0.139 (g = 4), 0.051 (g = 3),
   0.215 (g = 9). err scales like m^(−1/2); the size of m at which the worst sampled word would close is
   7.1·10⁵ (g = 4 generic), 8.5·10⁵ (g = 3 generic), 2.8·10⁵ (g = 9 generic), 1.35·10⁶ (g = 4, a + c = m),
   1.06·10⁶ (g = 3, a + c = m), 8.7·10⁵ (g = 9, a + c = m). **So the threshold of the method is near 10⁶, not 10⁸.**

## 2. Statement aimed at

**Certificate for the middle (to prove).** Let m = g·M, M prime, and let g divide a³, a²c, ac², c³. Take a cube
segment with cube X, M ∤ X, a window of 2T₁ − 1 positions inside it (T₁ ≤ M), and a window of 2T₂ − 1 positions
inside a square segment (an arithmetic progression mod m, lifted), n₂ = ⌈T₂/2⌉. If the digits in the two windows are
pairwise distinct, then

  ½ − Σ_{j=1}^{2g−1} 2F(jM/b)·D_{T₁}(j·X/(g·m)) ≤ (√M/T₁)·(b/n₂ − ½) + (small, explicit).

Reason: the proof of Theorem 1 of `PUSH24/XII7/PROOF.md` uses only the shapes of the two digit sequences (its Remark
(c)). New here: (i) the digit forms of the middle windows with explicit distance from the junctions; (ii) because
g | Y_i for every coefficient of m³n³, M·φ(k) is **exactly linear** in k mod 1, so |U(jM)| = D_{T₁}(jX/(gm)), a Fejér
kernel, with no periodic twist; (iii) gcd(X, m) = g, so the Gauss-sum bound is √M/T₁, not √m/T₁ (a factor √g).

**Arithmetic of the classes (to prove).** Write x = λx′ (λ = 2 for g = 4, λ = 3 for g = 3, 9). The classes are
x′³ ≡ t (mod 2M), t ∈ {±1, ±2, ±3, ±4} (g = 4); 3x′³ ≡ ±1 (mod M) (g = 3); 2x′³ ≡ ±1 (mod 3M) (g = 9). With
ω = c′/a′ mod M, ω³ ≡ t_c/t_a is a fixed rational of height ≤ 4, and X₇ ∝ 3ω − 2, X₁ ∝ 3/ω − 2. If j·X is small
mod g·m then ω is a rational of small height mod M, and its cube being t_c/t_a becomes an identity between integers
below M: so ω = ±1. ω = 1 with c ≠ a contradicts the class condition modulo g·m (parity for g = 4, the residue
mod 3 for g = 3, 9). ω = −1 forces **a + c = m**. Expected: an analytic bound M ≥ M_A(g) of order 10⁶, and below it a
finite table (every prime M, every root ω) down to the threshold of the certificate.

**The exceptional family a + c = m** (τ_c = −τ_a): X₁ ≡ 5a³, X₇ ≡ −5a³, X₅ ≡ 10a³, X₃ ≡ −10a³ (mod g·m), exactly.
Slow, but the phase drifts by 10|τ|·T₁/(g·m) ≥ 0.7 over the window, so D_T is small except for j = 1:
R_res ≤ 0.14–0.22. Closes by the same certificate with a higher threshold (near 1.4·10⁶), not by a new idea.

**Middle theorem (aimed).** g ∈ {3, 4, 9}, m = g·M, M prime, m ≥ m₀(g) (target: m₀ ≈ 10⁶ for generic pairs and
≈ 1.5·10⁶ for a + c = m). For every pair a ≠ c of class digits and every split with min(u, v) ≥ θ·m (θ = 7/100; the
data have min ≥ 0.0749), a digit of a designated middle cube segment equals a square digit of the longer end; so
[a]^u [c]^v is not nice.

The hypothesis min(u, v) ≥ θ·m is the place where the ends enter: a split outside it needs one end > L − θ·m
≈ 0.13·m, which the measured law excludes (max end 0.12506·m) but which is not proved for these classes.

## 3. Kill criteria

1. A class pair other than a + c = m for which all three designated cube segments are resonant
   (R_res ≥ ½ − err) for some prime M above the threshold: then the theorem is false as stated; the result is the
   list of such (M, ω).
2. A failure of the middle digit forms (Lemma M with explicit margins) in an exact test against the digits: the
   certificate has no object.
3. If the constants put the threshold above 8·10⁶ (the reach of the planned bridge run), the result is the
   certificate and the exact size of the gap.
4. If the claim "|U(jM)| = D_T(jX/(gm))" fails numerically on real windows, (ii) is wrong and the resonant part needs
   the general twisted bound (weaker by a factor ≈ 2g).

## 4. Plan

1. Lemma (middle digit forms) and its exact test. 2. The certificate for a window pair. 3. Thresholds as explicit
functions of (g, θ, m). 4. Arithmetic lemma + finite table for M below M_A. 5. a + c = m. 6. `check.py`: every lemma;
the certificate inequality evaluated on real collision-free windows (it must hold) and on the data words with
m above the threshold (it must fail, and a collision must be exhibited); fresh pairs above 10⁶.
