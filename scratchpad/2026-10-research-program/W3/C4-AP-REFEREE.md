# C4-AP-REFEREE: referee report on `W3/C4-AP.md` (all-pass rectangles on valid lists, conjecture 4)

Brief: `W3/BRIEF-C4AP-REF.md`. Files: `W3/c4ap-ref/` (`FIRST.md`, written before the report was opened; `ref.py`, `ref2.py`,
my own transcription of the pinned definitions; `run.sh`; outputs `*.out`). Marks: [P] re-derived by me, [L] read, [C]
computed by my program (file named; exhaustive or not said), [J] judgement. Report read on 2026-12-27 after 15:29 UTC.

**Limits first.** Nothing here proves or refutes conjecture 4, (Q) or statement (b). I re-derived every [P] statement of
the report except the "common missed set" modification of C4.34 and the use of Lemma T0 (not read). Computations are at
small bases and at the three smallest TZ3 bases; asymptotic statements are checked in writing only. I ran none of the
author's scripts; I read its drivers and outputs afterwards (§6).

## 0. Verdicts

| Statement | Verdict |
|---|---|
| Lemma FZ | PROVED AS STATED |
| Lemma 2P | PROVED AS STATED (scope: the shape named) |
| Lemma TZ (a), (b), (c), (e) | PROVED AS STATED |
| Lemma TZ (d) | PROVED AS STATED literally; the wider reading NOT PROVED (no counterexample) |
| Theorem TZ, both uses | PROVED AS STATED (a sufficient condition, not an equivalence) |
| Sizes of TZ3 | PROVED WITH GAPS FILLED (O(1) terms); numbers reproduced exactly |
| Lemma G | PROVED AS STATED; it is the case b = 2P₁ only |
| Proposition SF | PROVED AS STATED; sharp up to a constant at some bases |
| Window-only limit B^(1/9) | PROVED WITH GAP FILLED (c·B^(1/9), not b^(s/9)(1 − o(1))) |
| C4.13's columns dead | PROVED AS STATED |
| "No total-variation law can describe D(x)" | PROVED against the uniform law only; wording too wide |
| Common missed set (C4.34 modified) | NOT CHECKED (C4.34's notes not read) |
| "No method in the record reaches (X)" | [J] AGREED; two of the three stops real, the width stop not shown (§4) |
| (K1) not met, (K2) not met, (K3) met | AGREED |

No error that changes a result. Defects of wording: §2.4 (Lemma G is b = 2P₁), §2.7 (the B^(1/9) form), §2.8 (TV),
§3 (smallest TZ3 base 924 by class sizes; 1410 only with the suffix side counted per residue), §4 (width stop).

## 1. My first derivation and the report

`FIRST.md`: my own proof of Lemma FZ (the report's); and "yes, with three parts": a twin class meets the zero window in
about b^(L/3)/(My·P₁^s) points, ≥ 2 roughly when P₁²Q^(1/2) < P₂ (the report's TZ3, P₁ < b^(1/6)). Full agreement; my
four listed checks (residues, aliveness of y, extra forced labels in D, Lemma S for the pair) are in §2.

## 2. The [P] statements

**2.1 Lemma FZ [P].** Re-derived. [C] `fz.out`: every valid x with b^a ∣ x, every a with 2a ≥ s+e+1, exhaustive at
b = 32 … 67 (1,667,442 x), 3,000 random x at b = 68, 69, 70, 84, 100, 129, 147, 200: 0 ∈ D(x) for every x with
2a ≥ s+e+2. **Mutant** (2a ≥ s+e+1) fails at all 22 (b, a) with 2a = s+e+1, e.g. b = 42, a = 3: 1,361 of 1,722 x have no
zero in the square list. At the boundary 0 ∈ D for 56.6, 57.8, 58.6 % (b = 70, 129, 147) and 26.5 % (b = 84): the
report's 58, 57, 59, 26 % within sampling.

**2.2 Lemma 2P [P].** 2α ≤ s+e+1 (else FZ kills every prefix); the third condition with v_p(3)/a ≤ 1 gives
γ ≥ (3s+e−3)/4; P^s·Q^γ > (PQ)^((2s+e)/3) once s ≥ e+9. Correct for s ≥ 10. Scope: equal exponents at the primes of Q.
TZ3 is itself a two-part family (P₁ against P₂Q) with unequal exponents, so "two parts do not suffice" needs the shape.

**2.3 Lemma TZ and Theorem TZ [P].** (a) prime by prime with v_p(3): P₁ as in Proposition F; α₂ ≥ 2s+e−2γ₂ and
≥ ⌈(s+e−γ₂)/2⌉; 2a₀ ≥ s+e, a₀ + 2γ_Q ≥ 2s+e; 3α ≥ e. (b) y², y³ ≡ 0 mod (P₂Q)^s (2γ₂, 2γ_Q ≥ s) and ≡ y₀², y₀³ mod P₁^s:
E(y) = E₀ by CRT. (c) y³ < b^L and Lemma S: window 0^s. (d) v_b(Mx) = a₀ and 2a₀ ≤ s+e+1, so Lemma FZ does not apply:
that is all (d) says, and it is right; it does NOT exclude other forced zeros or repeats, and the report proves no such
thing. My look: D's square list is the digit string of K²j², K² divisible by a high power of P₁P₂, so each digit's residue
mod P₁P₂ is fixed by the lower digits' residues mod Q; I see no forced zero or repeat from this (it makes the units digit 0
with probability ≈ 1/Q when that digit is in D, the report's explanation). [C] all 24,986 prefixes at b = 1410: none
duplicate-free, 0 ∈ D for 63.2 %; the model share 2^(−43) means no data at TZ3 bases can separate forcing from chance.
(e) the spacing P₁^s·My is prime to b − 1; the count formula is right (m = 0 is not in a unit class).
**Direction 1** ((Y0) ∧ (X) ⇒ rectangle): X ⊆ F_x valid (U/b ≤ x < U, distinct), Y valid (y ≤ C < B, distinct); (i) from
x ∈ I; (ii) r₁ + r₂ ∈ R_b; (iii) D duplicate-free, E₀ 2s distinct labels, D ⊆ Z₀ disjoint from E₀; (iv) the window 0^s
meets neither (0 ∉ E₀ ∪ Z₀). Correct. SUFFICIENT only: "(Q) reduces to (Y0) and (X)" is not an equivalence.
**Direction 2** ((K1) ⇒ N_X(H) ≤ 2^(o(b)) on TZ3 bases with (Y0)): X_H × Y is single-mask all-pass with
|Y| ≥ ⌊|Y(η₀)|/(b−1)⌋ = e^(Θ(b ln b)), so X_H is the smaller side once |Y| exceeds the (K1) bound. Correct.
[C] `zw.out`, `zw2.out` (separated families with any exponents and minimal α, b = 30 … 130, zero-window suffixes, all pairs
of 6 random families per base; two enumerations, §8): 309,996 and 337,057 pairs, every window 0^s, pinned `JoinPasses` =
prediction on every pair (5 and 2 passing). Mutants: y³ ≥ b^L: window nonzero on every pair (108,168; 194,294); Mx
divided by one prime (Lemma S broken): nonzero on 40,265 of 87,785 and 80,853 of 136,960 pairs.

**2.4 Lemma G [P].** Re-derived without Lemma D: for y = R^s·η (R = b/P₁) the residue mod R of digit k of y² mod B is
fixed by the lower digits (y² ≡ 0 mod R^(k+1)); the P₁-adic digit t moves the other coordinate by 2η₀R^(2s−k−1)t mod P₁
(cube 3η₀²R^(3s−k−1)t); the slopes differ iff y ≢ 2/3 (mod P₁); at most (2k+1) + (2k+1) + 1 = 4k+3 bad t. Correct.
**Scope defect:** s ≥ (b−6)/10, so P₁ ≥ 4s forces b/P₁ < 2.5, i.e. b = 2P₁ (P₁ ≥ 5 prime; besides only b = 15), not a
range "P₁ ≥ 0.4b". [C] `g.out`: random greedy at b = 2P, P = 53 … 151, 300 runs each: never stuck; **mutant** (y ≡ 2/3 at
level 0): stuck in 14 to 30 of 300 runs at every base.

**2.5 Sizes [P].** log_b|F_x| = (s+e) − (2s+e)π₁ − α₂π₂ − a₀q and log_b|Y| = (2s+e)/3 − γ₂π₂ − γ_Q q − sπ₁ give
s(q/2 − π₁) and s(1/6 − q/4 − π₁/2) up to O(1) (the ceilings); positive iff π₁ < min(q/2, 1/3 − q/2). [C] exact
|F_x| = 24,986, |Y(η₀)| = 10,803, every residue mod 1409 hit at least 7 times (`tz3_1410.out`), as the report.

**2.6 Proposition SF [P].** |F_x| ≤ 2U/Mx, |F_y| ≤ 2B/My when both ≥ 2; the third condition over all p gives
Mx·My² ≥ b^(2s+e)/3; so |F_x||F_y|² ≤ 24b^s and the smaller side < 24^(1/3)B^(1/3) < 2.9·B^(1/3). Correct. [C] `sf2.out`:
every b ≤ 270, every γ-vector with My < B and minimal α (the worst case), 3,320,184 families with both sides ≥ 2: worst
ratio 0.2214 to 24b^s (b = 264, Mx = 198, |F_y| = 2), the report's value; **mutant** with constant 1: 380,739 violations.
Largest min³/b^s = 2.99 (b = 252, both sides ≈ 1.44·B^(1/3)): sharp up to a constant there, better than the report's
"up to a factor b". The extremal families are dead (large b-powers in x, b ∣ y): SF bounds families, not live sides.

**2.7 The window-only limit [P].** Family G (Mx = P^(2s+e)Q^e, My = Q^s) satisfies the family conditions; every zero-window
pair has window 0^s, which avoids every F ∌ 0; sizes (Q/P)^s and b^((2s+e)/3)/Q^s. **Gap filled:** P = b^(4/9) exactly is
impossible (P⁵ = Q⁴ has no coprime solution > 1); with Q within a factor 1 + O(1/s) of P^(5/4) (such b exist for all
large P) both sides are ≥ c·B^(1/9); "b^(s/9)(1 − o(1))" is not right as written. [C] `misc.out`: my own G families at
b = 66, 70, 130: all 1,628 + 492 + 207,360 pairs have window 0^s, lists valid. Its relevance to C4.34: not checked.

**2.8 Smaller items.** C4.13's columns kB/3 (s ≥ 2): y² = B·(k²B/9) ≡ 0 mod B [P]; [C] all 122 such columns at b < 200
have a repeated label. "No TV law" [P]: D takes ≤ |F_x| values, so it is at TV distance ≥ 1 − |F_x|/b^(2s) from the
UNIFORM law on b^(2s) cells; a law on the curve is not excluded: say "no comparison with the independent-digit law".
(b) ⇒ (Q), the splitting into ≤ ((b−1)2^b)² single-mask rectangles, "accuracy is not the issue": PROVED AS STATED.
Model thresholds [J]: by hand ln b ≥ 8.8 for (Q), ≥ 22.2 for (b): consistent with 7.5·10³, 4.9·10⁹ (not by program).

## 3. My programs and data [C]

`ref.py` (pinned `len`, `dig`, `lowDigits`, `commonTop`, `forcedDigits`, `joinWindow`, `A b`, `JoinPasses`); self-test:
Z = 0, 1, 1, 13, 5, 23, 27 at b = 7, 8, 9, 10, 12, 13, 14 (the record's values). Second machine, one process at a time.
- **Smallest TZ3 base 924, not 1410** (`run.out`: every admissible b ≤ 4000, every split; 155 splits with |F_x| ≥ 1 and
  |Y(η₀)| ≥ 1): 924 = 3·28·11, |F_x| = 10,196, |Y(η₀)| = 3; both class sizes ≥ 2^64 first at 2964 = 3·76·13, not 3354.
  The report's `tz3_scan.txt` counts suffixes PER RESIDUE mod b − 1 and prefixes in total; under that mixed criterion
  1410 and 3354 are right. Wording, not substance: a rectangle with one suffix needs one class member in one residue.
- `tz3_924.out` [exhaustive]: (Y0) after 335 nodes; the 3 suffixes have E = E₀, window 0^s; 712 of 10,196 prefixes in
  the band, none duplicate-free; all 10 residue-compatible pairs fail `JoinPasses` as predicted: rectangle empty.
- `tz3_1410.out` [exhaustive on prefixes]: only split 3·47·10; family conditions hold; v_b(Mx) = 71 = (s+e+1)/2; (Y0) by
  my own search after 488 nodes, E₀ 282 distinct nonzero labels; |Y(η₀)| = 10,803 exact; 22,774 of 24,986 prefixes in
  the band, none duplicate-free, none inside Z₀: **the Theorem TZ rectangle at b = 1410 is empty**.
- `run.out`, b = 1410, EVERY pair of F_x ∩ I × Y(η₀) with (x + y) mod 1409 ∈ R_b: 349,221 pairs; forced list begins with E₀,
  window 0^s, n ∈ A_b on every pair; none passes; prediction = `JoinPasses` on every pair. b = 1830 = 3·61·10:
  |F_x| = 296,416, |Y(η₀)| = 2,854,292,737 exact, (Y0) after 632 nodes, 2,000 random prefixes none duplicate-free,
  0 ∈ D for 61.3 % (report 63.2 % on 30,000), 400 random pairs no mismatch.
- b = 138 = 3·2·23 (TZ3 exponents, all 706 prefixes, on ivory under the wrappers, printed, not saved): 53 duplicate-free,
  160 with 0 ∈ D: the report's §4 (d) figures exactly.

## 4. The judgements (D)

**Where the methods stop.** (i) *Width* (guards ⌊3ηL⌋, η ≤ 1/20, `guard_room`): these are limits of the assembled
exterior estimate (4g guard digits at both ends of both words), not shown to be limits of its high-digit ingredient. The
high transfer `LegalBand.leading_transfer` (I16 in `Z12/N4-EXTERIOR.md` §3.1 [L], statement only) admits head depth d
with d + 2(A+10) + 2 ≤ L and b ≤ 2(|μ| − 2d); d = s with the inventory of Z₀ (|μ| = b − 1 − 2s) fits once b ≥ 8s + 2. On
ALL roots of a complete legal band (b = 2^k) the top-s heads of n², n³ are in its range: the width stop is not
established [J]. (ii) *Domain*: real and decisive. Legal bands have step ≤ b (I12); TZ3's prefixes form a progression of
modulus b^(Θ(s)) with ≈ s/9 free digits for ≈ 2s labels, and EX.18's third reading lists "a class modulo a power of b"
among inputs where a named step fails; the report names the domain for the existence proof, not for EX.18–21, where it is
the stronger stop. (iii) *Bases*: real (2^k, prime powers; TZ3 needs three coprime parts). EX.18–21's *location* stop is
real (cube digits in [L, 2L), a square word around L; D sits at the tops). **Missed methods:** SL.1–SL.4 count prescribed
labels over all b digits for n uniform on I_b, at most b^(1/3−δ) of them: wrong domain and far too few labels for (X);
the tail laws count residues uniform mod b^r, not the P₁-adic subtree of (Y0) (the report says so, via L2 of C4.22). I
found no method in the record that serves (X) or (Y0): the claim stands [J], resting on domain and bases.

**(Y0), as I would pose it.** Let b = P·R with gcd(P, R) = 1, P ≥ 3, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋. Is there an integer η prime
to P such that, with y = R^s·η, the s lowest base-b digits of y² and the s lowest base-b digits of y³ are 2s pairwise
distinct nonzero digits? Wanted: infinitely many b with P < b^(1/6) (e.g. P = 3, b = 3R, 3 ∤ R). Known: true for b = 2P,
P prime ≥ 5 (Lemma G); found by computer at every base where a search finished (P = 3 up to b = 7872).

**(X), as I would pose it.** Let b = P₁P₂Q (pairwise coprime, P₁ ≥ 3), L, s as above, e = L − 2s, B = b^s, U = b^(s+e),
a₀ = ⌊(s+e+1)/2⌋, γ₂ = ⌈s/2⌉, α₂ = max(⌈e/3⌉, ⌈(s+e−γ₂)/2⌉, 2s+e−2γ₂), Mx = P₁^(2s+e)P₂^(α₂)Q^(a₀). For U/b ≤ x < U let
D(x) list the common leading base-b digits (at most s) of (xB)² and (xB + B − 1)², then the same for the cubes (none if
the two have different lengths). Given 2s nonzero digits E₀ (from (Y0)) and a residue r₁ mod b − 1, count the multiples x
of Mx in [U/b, U) with x ≡ r₁ (mod b − 1), every n in [xB, xB + B) having len(n²) + len(n³) = b, and D(x) without
repeats inside {1, …, b−1} ∖ E₀. Wanted: count ≥ 2^(b^c) (for (Q)), or with set D(x) = one prescribed H, ≥ 2^(cb) (for
(b)), for infinitely many such b. Equivalently: many j in an interval with the ≈ s digits of K²j² and the leading ≤ s
digits of K³j³ (K = Mx/b^(a₀)) pairwise distinct inside a prescribed set of b − 1 − 2s digits.

## 5. Wording I would allow in a public record

- "Lemma FZ (proved, refereed with exhaustive checks at b ≤ 67): if b^a divides a valid prefix x and 2a ≥ s+e+2, the
  digit 0 is a forced digit of x; at 2a = s+e+1 it is not forced."
- "In two-part separated families with equal exponents at every prime of a part, a twin class meets the zero window in
  at most one suffix (s ≥ 10)." Not "two parts never suffice".
- "Theorem TZ (proved, refereed): in the three-part family TZ3, (Y0) and (X) together give all-pass, and single-mask,
  rectangles on valid lists; both are open. A sufficient condition; at the smallest TZ3 bases (924, 1410, 1830) the
  rectangle is empty."
- "(Y0) is proved for b = 2P (P prime ≥ 5); TZ3 needs P < b^(1/6); found by computer at every base searched to the end."
- "Separated families have smaller side below 2.9·B^(1/3) (proved); some reach about 1.4·B^(1/3)."
- "No argument that uses only a common set missed by every window can bound the smaller side below c·B^(1/9)."
- "No statement in the record counts (X): the existence proof counts over all roots (or progressions of step ≤ b) in
  prime-power bases, and EX.18–21 cover other digit positions over all roots." Not "the guard width 0.15L" as the reason,
  not "no total-variation law can describe D(x)".
- Model thresholds only as [J], with "model" in the sentence. Never "(Q) is true" or "(Q) is expected to be proved".

## 6. The author's slips on the machines and what loses its evidence (F)

[L] its hand-back, `run_1.sh`, `run_2.sh`, the outputs. (1) The five largest (Y0) counts (b = 4593, 4665, 4998, 5664, 5997)
printed nothing: "a good class at every base tested up to 7872" must read "at 102 … 4332 (16 bases) and the four TZ3
bases"; those five are untested. (2) The 1830 TZ3 line comes from a run started twice, the second after a script change;
my own run reproduces its class size exactly and its shares within sampling, so it keeps its evidence. (3) Scripts
replaced during the drivers: the 3354 line shows 30,000 samples, the 7872 line 2,000, so they came from different
versions of `tz3.py`; neither result (0 duplicate-free) depends on that. `allpass.py` changed after its last call: no
effect. (4) No run on the second machine had a memory cap (neither driver sets one, no script bounds itself, `ulimit -v`
is refused there): a rule breach, of which the 4.2 GB run is the result; no [C] loses evidence by it alone.
(5) `famg_window.txt` covers b = 70, 66, 90 only (larger bases timed out): the claim stands for those (and my three).
(6) Inline Python without the wrappers: a rule breach; no evidence lost.

## 7. What I did not read

`contrib/lumen/missing-digit/NOTES.md` (so the common-missed-set step and the relevance of the B^(1/9) limit to C4.34 are
not checked); Lemma T0 of `W3/C4-QE.md`; `W3/C4-QS.md` (Lemma Z, family G: I used my own family and Lemma S);
`W3/C4-QD.md` (Lemma D re-derived instead); the texts of EX.18–21 (entries only); the outside Lean package (statements
as quoted in N4 §3.1 only); the author's Python scripts; the data of its §4 (a), (b) (all-pass and single-mask maxima at
b ≤ 40: not recomputed, they rest on the author and the record).

## 8. My slips

(1) My first run on the second machine (the TZ3 scan, started right after 15:34:51 UTC) had no memory cap: `ulimit -v` is
refused there and the command went on; a float start in my cube root made it loop; the harness moved the call to the
background at its 300 s limit and I stopped the process by PID at 15:42 UTC (18 MB resident). Later runs carry the
script's own bound (`guard()`, 1.5 GB by `getrusage`), not a shell cap. (2) Six short foreground runs (misc, Lemma G, SF,
FZ, the reduction) followed one busy count (0, in a call of its own), not one each; one process at a time throughout.
(3) My first SF enumeration capped γ_p at v_p(b)·s and missed families (worst 0.125 against the report's 0.2214); found
by reading the report's output, fixed in `ref2.py` (a copy, so the running driver's `ref.py` was not changed); `sf2.out`,
`zw2.out`, `tz3_924.out` are from `ref2.py`. (4) The detached driver (started once, 15:45:14 UTC) was looked at once, at
15:51:35 UTC, after a busy count of 0. (5) `FIRST.md` came after reading C4-Q §3 ("Why g": the two-zero case).
At the end no process of mine runs on either machine (checked 15:53 UTC).
