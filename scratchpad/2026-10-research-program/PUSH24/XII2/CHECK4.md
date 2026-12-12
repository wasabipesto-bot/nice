# XII-2 round 4: independent check of Theorem MixGF and ROADMAP4 (2026-12-12 19:12–19:25 UTC, a lean check)

## Verdict

**Theorem MixGF is sound given [C12]. No ERROR, no GAP; one SLIP, which does not change the result.**

**The named weak point is correct.** That is Lemma F3's wall class for the t = ±2 F digits:
- **Algebra.** x³ = 4pm + 8t, X̃ = 8Y with Y = t(S − 1) + p.
- **Wall conditions.** 2m | e₀X̃ ⟺ M₄ | e₀Y, and 4m | 6X̃ ⟺ M₄ | 3Y, so Y ≡ 0 (mod M₄/3) suffices, with e₀ = 3 or 6.
- **Class.** t = ±2 digits exist only when M₄ is odd (an odd cube is never ≡ 2 mod 4), so 2 is invertible mod M₄/3
  and the walls form one class.
- **E′_τ.** With |τ| = 16 and s′ = 18, the condition 3·18²·16 ≤ 4m gives m ≥ 3,888.
- **Measured:** every t = ±2 F digit with 12 | m and 3,888 ≤ m < 60,000 (2,362 digits). The longest window of
  distinct cube digits is ≤ 0.992 of the bound M₄/6 + 24, and 14,172 walls each collide at e₀ or e₀ + 18. 0 failures.

**The rest of the proof re-derives line by line:**
- **G3W(c).** The class has odd members, because (3t)⁻¹ mod an even H is odd. X alternates mod 2H.
- **T3 for D ≥ 71, H ≥ 25.** w = (6M₃ + 2)/(HM₃) ≤ 0.24, n ≥ 0.105D − 1.52, and 0.496 > 0.4802.
- **The case analysis for b > 10⁶:**
  - f ≥ 2 because 4 | m;
  - a prime d ≤ √M₃/6 gives ≤ M₃/5 + (5/6)√M₃ + 6;
  - f ≤ 4 gives ≤ M₃/4 + 102;
  - f ≥ 5 gives T3 (H ≥ 32, D > 96) or Q3;
  - Q = 1 is the exception m = 3·2^f.
- **The total.** 0.1384m + 132 < m/5.

**SLIP (`lib4.py`, `f_bounds`).**
- The census code bounds F digits by PROOF.md's Lemma W rows. Its docstring says these are "valid for both t = ±1
  here", including the t = ±2 digits.
- That is not proved. PROOF.md's Lemmas P and E assume |t| = 1. With |t| = 2, λ doubles to about 0.31, while
  Lemma E's ‖Θ‖ floor (about 0.11 here) is below it.
- **No effect.** My census using F3 alone, which is proved for every t, closes exactly the same 49,997 bases. So
  `lib4.py` should cite F3, not Lemma W.

**What I would sign.** Theorem MixGF as stated: if a nice two-run word has one digit in G3(m) and the other in F(m),
then m = 3·2^f. The proof rests on [C12].

## The census (`check4b/census4.py`)

I re-ran it independently on **all** 50,000 bases (100,001 < b ≤ 10⁶, 12 | m, 9 ∤ m), not just a sample. The bounds
are my own implementation of the statements (G3W(a), (b), (c), T3, Q3, F3).
- With F3 only: 49,997 closed, 3 open (196,609, 393,217, 786,433).
- With PROOF.md rows added where M₄ is even: the same result.

**The three open bases.** I computed J and K of every G3 and F digit there (`openb.py`). There is no end-passing
mixed pair. The largest end is:
- 0.0998m at b = 196,609;
- 0.107m at b = 393,217;
- 0.028m at b = 786,433.

L is 0.2m.

**The author's `check4.py`, rerun:** identical output.

## ROADMAP4

**(i) The list of slow families is only observed complete, and is longer than named: confirmed.**
- **C12's candidates.** I re-derived J and K for C12's candidate words at b = 14,644 and 99,532. Both digits have
  g = 9 and 2x³ ≡ −27 (mod m), and both pairs are end-passing:
  - b = 14,644: K = 1,597, J = 1,448, L = 2,929;
  - b = 99,532: K = 10,465, J = 10,054, L = 19,907.

  At b = 1,102 the C12 candidates pair a G3 digit with a g = 1 digit, x³ ≡ −64.
- **My own all-digit enumeration** (`alldig.py`). Every digit's J and K from the definitions, every end-passing
  ordered pair. Bases sampled: 1,102, 2,500, 5,003, 10,007, 14,644, 40,009, 60,013, 99,532.
  - **Above 10⁴ there are only two end-passing pairs, and both are outside F ∪ G3 ∪ G4′ ∪ G9(±27) ∪ G8(±64).** They
    are the g = 9, 2x³ ≡ −27 pairs at 14,644 and at 99,532.
  - At b = 1,102 there are 16 end-passing pairs: 4 G3–G3 and 12 G3 digits with unnamed partners (g = 1 with several
    τ and q, g = 3 with τ = −3 and τ = 27).
  - The longest unnamed end is 0.10–0.11m at 14,644 and 99,532 (the q = 2 digits themselves), and 0.023–0.048m
    elsewhere.
- **Caveat.** Pairs were searched only against the 300 digits with the largest J in each base.

**(ii) The wall method cannot give the classification: agreed, as a statement about the present lemmas.**
- E′_τ needs 3s′²|τ| ≤ 4m, so it applies only when |τ| ≲ m/768.
- Even then it yields σ/2 + O(s), with σ ≈ m/(8·gcd). That is not below m/30 for generic small-τ digits.

This is a sound assessment of the tools, not an impossibility theorem.

**(iii) Scaling: consistent.** My own all-digit Python timing per base (early-exit J and K):

| b | time per base |
|---|---|
| 10,007 | 0.9 s |
| 40,009 | 7.3 s |
| 60,013 | 13.5 s |
| 99,532 | 28.4 s |

- The per-base exponent is log(28.4/0.9)/log(9.95) = 1.50 (1.51 from 10⁴ to 6·10⁴). Summed over all bases this
  gives b^2.5, as claimed.
- Their 850 core-hours to 10⁶ is 2.7 core-hours × 10^2.5 ≈ 853, arithmetically consistent.
- My Python rate, 0.9 s at 10⁴, matches their 0.83 s.

## What I did not check

- Lemma G3W(c) and T3 by experiment. I only re-derived them, and the census uses them.
- Mixed pairs above b = 1,253 by actual words, except at the three open bases.
- The family-restricted bridge cost column.
- Pairs outside the 300 largest-J digits in my all-digit sample.
