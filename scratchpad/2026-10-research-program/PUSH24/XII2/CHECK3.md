# XII-2 round 3: independent check of the G3 and G4′ results (2026-12-12 08:55–09:06 UTC, a lean check)

## Verdict

| statement | verdict |
|---|---|
| Lemmas P_τ, S_τ, E′_τ, W_τ | **sound**. Step 3 of E′_τ was attacked first and is correct; step 2 is too. |
| G3W, W3, T3, Q3 | **sound** |
| Theorem M3 | **sound** given [C12]. 𝓔₃ is defined as the set where items 1–3 fail, so the theorem follows directly from the lemmas. |
| Proposition G4′-5 | **sound** (Lemma 5) |
| Lemma H and Proposition G4′-H | **sound** in the orientation (high m/2 ± 2, low m − 2), as stated |

There is no ERROR and no GAP in any proved statement. **One SLIP, in a measured claim that no proof uses:**
- `PROOF3.md` §3 says "no end-passing word of that orientation to b = 30,000", for the orientation
  (high m − 2, low m/2 ± 2). `KILLTEST3.md` repeats it.
- This is false. There are 75 end-passing pairs of that orientation, at bases 17–1,253:
  - 46 with v₂(m) = 2;
  - 16 with v₂(m) = 3 (the largest at b = 489);
  - 6 with v₂(m) = 4;
  - 5 with v₂(m) = 5;
  - 2 with v₂(m) = 6.
- Example: b = 65, c = 30, K(m − 2) = 12, J(30) = 10, L = 13. I confirmed it on the actual word (u = 3, its low 2v
  digits are distinct).
- There are none between 1,254 and 9,000. All of them lie inside [C12]'s range.
- The correct claim is "none above b = 1,253", measured to 9,000 by me.

## What I would sign

**Theorem M3.** If n = [a]^u[c]^v is nice with a ≠ c ∈ G3(m), where 3 ∥ m, then b > 100,001 and M = m/3 ∈ 𝓔₃. Here
𝓔₃ is the set of M ≥ 33,334 with 3 ∤ M for which none of items 1–3 (W3, T3, Q3 with their stated inequalities)
applies. The proof rests on [C12].

**G4′.** Exactly as written:
- **G4′-5:** a pair in G4′ ∪ F that is not inside F needs v₂(m) odd ≥ 3.
- **H(a)–(c):** as stated.
- **H(d) and G4′-H:** (high m/2 ± 2, low m − 2) is never nice
  - for v₂(m) even;
  - for v₂(m) = 3, by Lemma H(d) when M ≥ 526 and by [C12] below that;
  - for v₂(m) ≥ 5 when 3s′² ≤ 2M.

Also signed as stated, these are open by the prover's own account:
- the other orientation (high m − 2, low m/2 ± 2);
- the G3 core M ∈ {P, 2P};
- the τ = ±24 partners of m − 2;
- the mixed pairs (G3–F and G3–G4′).

## Re-derivations

### E′_τ (attacked first)

**Step 1.**
- Lemma S_τ re-derived: ψ(k) = {F(k+1)/m}.
- The e-dependent part is τe²/8 − τe(S+1)/4 − Pe/2, which equals τ(e² − 4e)/8 − eX̃/4.
- The middle term is an integer because 4m | s′X̃.
- So Θ = τG/(8m) − τs′/(2m²), with G = s′(2e₀ + s′ − 4).

**Step 2.** e₀ ≤ s ≤ s′ gives G < 3s′² ≤ 4m/|τ|, so |Θ| < 1/2.

**Step 3.**
- |Θ| ≥ λ(E) holds exactly when G/8 − s′/(2m) ≥ E(1 + 1/m).
- The left side minus the right side is exactly e₀(s′/4 − 1) + s′(s′ − 12)/8 − (e₀ + 1.5s′)/m. The proof writes 2s′
  where I get 1.5s′, which is more conservative.
- This is > 0 when s′ ≥ 16, because 2s′/m ≤ 2/√m.

**Side conditions.**
- λ(E) < 1 always: s′ ≥ 16 and 3s′² ≤ 4m/|τ| together force |τ|/m ≤ 1/192, so λ(E) ≤ 0.17.
- The windows are nested.
- The fixed separation s′ is legitimate: Θ and λ(E) both scale like |τ|/m, so G ≈ s′² suffices. There is no need
  for G ≈ M as in Lemma E.

### Lemma P_τ

F(k₁) − F(k₂) = Pm·e(S − 1)/2 + eX̃/2 + τe/m.

### G3W, W3, T3, Q3, Lemma H

- **G3W.** x³ = 9t + 3P′m and X̃ = 3X.
  - (a) S odd gives X even, so 2M | dX. S even gives 2M | 2dX. Also 4m | sX̃ ⟺ M | dX.
  - (b) S even gives X odd, and the conditions reduce to M′ | dX.
- **W3.** In both cases the bound is σ/2 + max e₀ + s′, with 4m/|τ| = 4M/3.
- **T3.**
  - The odd S with X ≡ 0 (mod 2H) form a class: 3 is invertible mod H.
  - The leading coefficient is τ/(2m) = 3t/(2M), so the second difference is 3tH/D, with gcd(3H, D) = 1.
  - The pair count and n²|η| < 2w follow as in Lemma T.
- **Q3.** F ≡ 3q(k) + W(k) (mod m), with q = 3tC(k,2) + P′k. q is constant mod M along steps of 2M/D. W moves by
  6/D per step, so four steps span 18/D < 1/2.
- **Lemma H.**
  - (a) P = 2M² + 6σM + 6 ≡ 2 (mod 4) for even M, and gcd(x², m) = 4.
  - (b) holds as stated.
  - (c) For S even the bracket is odd, so the walls form one class mod 2Q.
  - (d) The digit M + 2σ ≡ 0 (mod 4) is forced once u ≥ 4, and it equals 4k + 8 at a low position. The inequality
    0.05M ≥ 26.3 gives the threshold M ≥ 526. When u ≤ 3, v > J(m − 2) by Theorem M.
- **G4′-H for v₂(m) ≥ 5.**
  - The run of m/2 ± 2 is ≤ M/8 + 3s′/2 + 6.
  - The run of m − 2 is ≤ M/4 + √M + 15, from the D = 2 row with p odd.
  - The sum is < L for M ≥ 25,000.

## Experiments

My own code, from the definitions, in `check3b/`.

**1. Is the 0.981 margin an artefact?** No. (`w3test.py`)
- Test: windows of distinct cube digits D(k) on [−2M, 2M] plus a random far window, against the W3 bound.
- Results (worst window/bound; 0 failures in every run):

  | digits | M range | worst window/bound |
  |---|---|---|
  | 748 G3 | 400–6,000 | 0.9952 |
  | 82 G3 | 30,001–150,000 | 0.9998 |
  | 4,508 F | 400–6,000, bound M/2 + 18 | 0.9949 |

- The window minus M/2 is at most 7 (G3) and 3.5 (F), and does not grow with M: at M = 82,466 it is 3. The ratio
  tends to 1 only because the bound is M/2 + O(1) and the runs are M/2 + O(1). The bound is above every case for a
  structural reason.
- E′_τ's conclusion (a collision at e₀ or at E) was tested directly on 1,844 + 392 G3 walls and 9,016 F walls:
  0 failures.

**2. G3–G3 enumeration** (`g3enum.py`)
- Range: every base with 3 ∥ m, b mod 5 ≠ 1, up to 75,000 (6,167 bases).
- G3 by brute force, equal to the definition gcd(x², m) = 3, x³ ≡ ±9, for b ≤ 4,000.
- **81 end-passing pairs, all in 𝓔₃** as I compute it (items 1–3, threshold dropped). Their M:
  - 54 are prime;
  - 21 are 2·prime;
  - the rest are M ∈ {8, 16, 16, 32, 44, 256}.
- 12,855 words; 4 pass the digit sum; 0 nice.
- 𝓔₃ census on M ∈ [33,334, 400,000) by my code, identical to check3:
  - W3: 166,548;
  - T3: 31,304;
  - Q3: 143;
  - P or 2P: 46,347;
  - other: 102.

**3. G4′ ∪ F pairs** (not both in F) (`g4enum.py`)
- Range: every base with 4 | m up to 9,000 (1,797 bases with G4′ digits).
- 2,509 end-passing pairs, 17,645 words, 289 digit-sum survivors.
- Every survivor has v₂(m) odd ≥ 3, and 0 are nice.
- Lemma H(d): 61 pairs and 2,867 words with v₂(m) = 3 and M ≥ 526. The top digit of n² occurs among the low
  digits in every word.
- This run is where the SLIP above was found.

**4. The author's `check3.py`**, rerun unchanged: identical output. ALL PASS.

## What I did not check

- Lemma T3's window statement, directly. It is covered only indirectly: no T3-closed M had an end-passing pair.
- Lemma Q3, by experiment.
- G3 beyond b = 75,000, and G4′ beyond b = 9,000.
- The mixed G3–F sketch.
- The "route" paragraph in NOTES3.
- KILLTEST3's other tables.
