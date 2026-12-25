# Brief for the referee of `W3/C4-M8.md` (conjecture 4, e = 1: fibres of x ↦ x³ mod b; Lemmas W, FS, LYF, 2C; Theorem F1; the conditional Theorem CL′ with the open statements (MF) and (F0))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M8-REFEREE.md`; your files: `W3/c4m8-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most two
processes; the PIDs of the programs themselves recorded at the start, not only of `timeout` or a wrapper; **one
look at a run when it is due: your last job looked six times in five minutes, which the rules forbid**; no
computation on ivory, small ones included).

For your information: your report on `W3/C4-M7.md` is recorded (entry C4.10), and a new reader audited the whole
chain of the e = 0 theorem from the definitions (`W3/C4-M7-AUDIT.md`: proved, no new repair, no difference from
your verdicts).

## What is claimed (the report is the authority; read it whole)

- **Dated notes in `W3/C4-M7.md`:** three (your correction of the [J] on the symmetry; "|X|, |Y| ≥ 2" in (CL); the
  draft constants of the author's tests).
- **[C] the unit:** at s ≥ 2 the largest (W\*) rectangle of every set lies in one fibre of κ(x) = x³ mod b (b = 7,
  13: three classes, one fibre; b = 12, 14, 26: two classes, one fibre; pinned b = 24: four classes, the fibre 6ℤ;
  pinned b = 25: five classes, the fibre 5ℤ); classes modulo b and modulo rad(b) both fail as the unit;
  rectangles meeting two or more fibres stay at most 0.63·b^s; no rectangle with both sides at least 2 beats
  b^(s+1/3) (largest 0.945 at b = 4, s = 1; 0.886 at s ≥ 2).
- **[P]:** Lemma W (the window is (κ(x)·b^(s−1) + ⌊φ(x, y)⌋) mod B); Corollary W0 (0 ∈ Y if and only if X lies in one
  fibre; a one-fibre rectangle stays (W\*) when the column 0 is added); Lemma FS (the number of classes modulo b
  in a fibre at b = p^a, four cases; the product over prime powers in general); **Theorem F1** (one fibre meeting
  c classes: c times the one-class bound; so at prime bases, and for fibres of units at prime powers, s ≥ 2:
  |X||Y| < 6|Y| + (102 + 264.6·b^(1/3))·b^s; (CL) with K = 3 there); Lemma LYF (Lemma LY on a fibre without the cube
  term); Lemma 2C (two columns: no cube term, for every triple of X: ε ≡ 3Qδ (mod bB), |ε| < 2Pb).
- **[C] failures:** the per-triple chain is false on fibres that are not classes (0-fibres of b = 8, 27, 32, 64,
  125); the two-column count is too weak (about b^s at primes, 1.4·b^(s+2/3) at b = 12) and blind to |Y|.
- **Conditional:** Theorem CL′ (with (MF) at prime bases, with (MF) and (F0) at prime powers, s ≥ 2, the size
  bound for whole rectangles at e = 1). **(MF)** and **(F0)** are open. Also unproved: (NF).

## What you do

1. The three notes at their places, and that nothing else of the refereed text of `W3/C4-M7.md` changed (say how
   you checked).
2. **Every [P] statement step by step**, with verdict and the sentence the record may state. Attend to:
   - **The setting against the pinned definitions:** the range of valid prefixes and suffixes, w(x, y) = ⌊n³/N⌋
     mod B against the window of `W3/C4-Q.md` §1, and whether y = 0 is an admissible column at every parameter
     set (Corollary W0 and everything built on it need it).
   - **Corollary W0 as worded:** "0 ∈ Y if and only if X lies in one fibre" for which rectangles (every (W\*)
     rectangle, or maximal ones)? Give the exact true statement.
   - **Lemma FS:** each of the four cases with its count (p = 2; p = 3 with a = 1 and a ≥ 2; p ≡ 1 and p ≡ 2
     modulo 3; v_p(κ) = 3v; κ = 0), "at most 3 classes modulo p^(a−2v)", the product for general b; your own
     count of every fibre for every b up to a bound of your choice.
   - **Theorem F1:** the splitting into classes and the sum; which earlier theorem bounds each part and under
     which hypotheses (s ≥ 2, prime power); the constants; exactly which fibres at which bases are covered, and
     whether the cube-root triples at b = 7, 13 and the pinned b = 24 and b = 25 rectangles are.
   - **Lemma LYF and Lemma 2C:** every congruence and bound; the open interval of length 2U; what 2C says when
     the two columns are 0 and δ.
   - **Theorem CL′:** is the implication exact; are (MF) and (F0) well-formed and do they say what is needed.
3. **Your own programs from the pinned definitions (none of the author's code):**
   - Lemma W and Corollary W0 on every (x, y) at some sets; Lemma FS on every fibre; Theorem F1 against your
     enumeration of one-fibre rectangles; LYF and 2C on every triple and pair of columns at some sets; one
     mutation test per statement that fails in range, or the statement that none exists in reach.
   - **The data that decide what to prove next:** the largest (W\*) rectangle with both sides at least 2 that
     meets two or more fibres, as a ratio to b^s and to b^(s+1/3), by s and by base (primes, prime powers,
     composite), as far as an exact enumeration reaches; does the ratio to b^(s+1/3) fall, stay or grow with b?
     **A rectangle meeting several fibres above b^(s+1/3), or a growing family, would be a finding: report it
     first.** The same for one-fibre rectangles in fibres of non-units against (F0).
   - Recheck one of the author's failures yourself (a 0-fibre triple with |Y| = 2 at b = 27 or 64) and the
     two-column count at b = 12.
4. Not your task: proving (MF), (F0) or (NF).
