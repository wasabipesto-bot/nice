# XII-13, referee C (third reading): conjecture 12 for b = 3M + 1, M prime ≥ 3,700,000, under (H)

Reading 2026-12-15, 02:51–03:40 UTC (times from `date -u`). Working files: `checkC/`; eventeo `~/research/reading-xii13-c/`.

## Verdict

**PROVED AS STATED, with one small gap (G1, filled below) and two slips.** No error found. Nothing I computed
contradicts the text.

## The statement that may be recorded

Assume (H) for M: every digit of 𝒦₃(3M) has both ends ≤ L − ⌈7m/100⌉. Theorem E of XII-12 gives this for every prime
M ≥ 631, since ⌈13m/100⌉ − 1 ≤ L − E by [Q]. Then for every prime M ≥ 3,700,000 the base 3M + 1 has no nice two-run
number. The pieces:

- **M ≥ 44,184,955:** Theorem C, with Computation X.
- **10,819,336 ≤ M < 44,184,955:** Theorem R(c), with Computation X₂ and the bridge run.
- **3,700,000 ≤ M < 10,819,336:** Theorem R(a), with the range-A run.

## Gaps

- **G1 (assembly; trivial).** "The words" in §10 rules out c = 0 (J(0) = 0) but never mentions a = 0. A leading digit 0
  is excluded by the setting of [C12]: n has exactly L digits, so a ≥ 1. The proof should say this in one line.
- **G2 (not a gap in the proof; a limit of my check).** The Theorem B thresholds rest on ērr₀, ērr⁽²⁾, Ξ and c̄₃, which
  are built from the Hann transforms h, h₂ of XII-10. I did not recompute those transforms.
  - With the printed constants (first sum 0.00174, c̄₃ 0.42016, Ξ 1.11442) I recomputed 𝔅(τ, M₀) for 23 ≤ |τ| ≤ 400 and
    for the eight |τ| of (b). 𝔅 < ½ holds at every stated threshold. The worst case is |τ| = 23 at M_B, where
    𝔅 = 0.4999997.
  - The margin is about 3·10⁻⁷, and 𝔅 falls by about 2.2·10⁻⁸ per unit of M. So the integer M_B moves by roughly
    200 for each 5·10⁻⁶ of error in those constants: it depends on their sixth digit.
  - This range is also covered empirically. My scan at M = 10,819,351 (every digit with |τ| ≤ 60, all q⁰) found no long
    end.

## Slips

- **S1.** §0 of the main text (the "What is not reached" paragraph, and §11, §12) still says the bridge run was not
  run and that no independent check exists. The note at the top supersedes both. Harmless, but a reader of §11 alone
  is misled.
- **S2.** The first bullet of Theorem A3 step 1 gives T₁ ≥ ℓM/(6|t|) − 1, and Theorem A1 gives
  T₁ ≥ λM/(2|τ|) − 1. The proofs actually give −3/4 and −1/2. The weaker forms are correct; this is not an error.

## What I recomputed and tested (my own code only)

1. **Class lists of Proposition A** (`checkC/lists.py`, from the formulas of §3).
   - All three lists are reproduced exactly: at 3.7·10⁶, 12 classes with 3 | x and 158 with 3 ∤ x (88/37/21/12, the
     same set as `rangeA/classes158.txt`); at 7,875,024, 9 and 49; at M₃, 8 and 32.
   - The S₃∅ and S₁∅ values are reproduced: 0.001563 and 0.001034.
   - Closest unlisted class: at 3.7·10⁶, (2; 143) with S₁ = 0.014085 against a cut of 0.014239 (1 % margin); at M₃,
     (1; 35) with 0.3520 against 0.3594.
   - I checked numerically that |d sinc²/du| ≤ 1.70, which is below π.
2. **Thresholds** (`checkC/thr.py`, from (★) and (★₁) and the uniform ε̄_S of §5 step 3 as written).
   - All 11 values of M_I and M_A of Theorem A3, and all 7 values of M_{A1}, are reproduced to the integer, with the
     same ℓ, λ, λ₃ and ε̄_S.
   - For (3; ±4), (★) holds from 4,876,917. M_A = M_I governs, as the table says.
3. **Hand re-derivations.**
   - Lemmas 2 and 3, including |U(3M)| = D_T(τ/m).
   - Lemma 4 and [Q].
   - Lemmas 6, 14, 15(i)–(iii) and 16 (both cases, W ≤ 1 − λ₃), and the sublattice sizes T₁, T₂, T₃.
   - Lemma 13, Lemma 19 (the bounds 729,000 and 970,299, and the cube cases for |t| ≤ 6), Lemma 20, the numbers of
     Theorem D (0.0354 + 0.2072), and the Computation X congruence.
   - The assembly in §10 for all three ranges, including the strict inequalities at 3,700,000, 7,875,024, 10,819,336
     and each threshold of τ.
4. **Exact ends** (`checkC/endsC.c`, my own digit formulas: (1 + m)^k mod m³ for every integer k, and the b-adic digits
   as reversed periodic digits).
   - Validated against a big-integer implementation of the [C12] definitions (`checkC/brute.py`): identical J and K
     for every digit at M = 13, 37, 101 and 211. M = 11 differs only through the cap L − 1, which the reference does
     not apply.
   - Lemma E checked on 51 primes, including 3,700,001, 10,819,343 and 44,184,959: 306 digit cases, all within the
     stated bounds and ≤ E − 1.
5. **Sample re-run of the computations** (eventeo, about 40 CPU-minutes, 66 primes).
   - **Range A, 30 primes.** The first (3,700,001) and the last (10,819,331); the primes on either side of 7,875,024;
     the primes just below each M_A; 22 random primes. At each I probed every digit of every class (q⁰; t) with
     |t| ≤ 300, all q⁰ ≤ 5: this includes all 158 + 6 classes of R(a), plus a random 1/50,000 of the other digits.
     That is about 3,400–3,900 digits per prime. Exact ends were capped at E for digits outside 𝒮, and full ends were
     computed for 𝒮.
   - **Bridge, 17 primes.** The first and last of the range; the prime just below each of the 15 thresholds of τ;
     random primes. I took every class with |t| ≤ 60 (about 600 digits per prime).
   - **Exceptional primes, 10.** I regenerated these independently as prime factors of q²ν³ − r³τ², at M between
     1.1·10⁷ and 4.5·10⁷, and used |t| ≤ 60.
   - **Above M₃:** 44,184,959.
   - Results:
     - **No digit outside 𝒮 has an end ≥ E.** The largest such end is 0.0159·m.
     - Every digit of 𝒮 ∖ 𝒦₃ has both ends ≤ U − 1 (largest 0.0557·m).
     - Every digit of 𝒦₃ has both ends ≤ U − 1 (largest 0.1096·m), consistent with (H).

## Not checked

- (H) itself (XII-12) and the cited inputs [X7.1], [X7.R], [X8.2], [X8.5], [X10.*] beyond their hypotheses.
- The Hann constants (G2).
- The full runs of range A and of the bridge: I re-ran a sample (above), not those programs or their outputs.
- Computation X above 4.5·10⁷ (except one prime).

## Against the earlier reports

**Not done.** The harness refused my `Write` of `checkC/FINDINGS-FIRST.md` ("subagents should return findings as
text"). My later attempt to open `CHECK.md` and `CHECK-B.md`, at 03:38 UTC, was refused by the auto-mode classifier.
Following rule 5, I did not read them by any other route.

The only thing I know of them is the one-line summaries in `PLAN-2026-12-13.md`, which I read for context before
starting:

- **CHECK.md:** no error; two minor gaps (floating-point thresholds; Hann constants not recomputed); three slips.
- **CHECK-B.md:** no error or gap; Hann constants reproduced (c̄₃ = 0.42016); four slips.

My G2 coincides with CHECK.md's second gap. Referee B's reproduction of the Hann constants covers what I could not.

## Rule breaches and refusals

- `FINDINGS-FIRST.md` could not be written (harness refusal). My findings were fixed before 03:38 UTC.
- I could not read the earlier reports (classifier refusal).
- The PLAN line is attempted separately.
- Nothing ran under /tmp. Scripts on ivory were under 5 s. On eventeo I used a single niced foreground process at a
  time, about 40 CPU-minutes in total.
- Nothing of mine is left running.
