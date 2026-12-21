# PR 150 (`alphabet-entropy`, issue 149): referee A

Read at working copy `d6fdf73`, `contrib/lumen/alphabet-entropy/` (NOTES.md, Budget.lean, Labels.lean read in full;
check.py and reproduce.sh read, not run). Own files: `pr150/A/` (FIRST.md written before reading the proof;
verify.py, verify.out (parts 2–3), verify1.out (part 1 with argument-reduced logs), the Lean logs).

## Verdict

- **Statement 1 (code bound): PROVED AS STATED**, for every b ≥ 1, with exponent 0.212329 < 0.213.
- **Statement 2 (uniform-word model): PROVED AS STATED** (−0.882 and −1.095, with o(b) = O(log b) for the first
  factor and an explicit o(1) per letter for the second; both constants are valid upper bounds, neither is tight).

## The statements made precise

Ŝ(j) = (1/b)Σ_{a∈S} e(−aj/b), A(S) = Σ_{j∈Z_b}|Ŝ(j)| (the lattice ℓ¹ norm of PUSH24/III/middle_fourier.py; its
envelope version is ≥ it, j = 0 of the grid).

1. For every integer b ≥ 1, U_b = {T ⊆ Z_b : ∃S ⊆ Z_b, A(S) ≤ √b/100, |TΔS| ≤ b/200} has
   |U_b| ≤ 141^(b/28)·(141/140)^(5b) = exp(0.2123288·b). No restriction on |S| or |T|; U_b is the union of all
   the balls (one S is chosen per T). General form: if K(b) = o(√b) and r(b) = o(b), the corresponding union has
   size exp(o(b)). (For b < 10⁴ the hypothesis forces S = ∅ and U_b = {T : |T| ≤ b/200}: the statement is only
   of interest for large b.)
2. Letters X_1..X_b iid uniform on Z_b, L = ⌊(b+3)/5⌋ middle positions, b − L exterior positions. E = (exterior
   pairwise distinct) ∧ (∃T ∈ U_b: all middle letters in T, no exterior letter in T). Then
   P(E) ≤ P(C)·|U_b|·max_{1≤t≤L}(L/b)^t(t/L)^L ≤ exp(b(−0.8 + 0.21233) − L(1 + ln ln(b/L)) + O(1))
   = exp(−0.8828·b + o(b)), C = the complete conjecture-3 event, P(C) = b!L^L/(L!b^b). With U_b replaced by any
   family of size exp(o(b)) (in particular the o(√b)/o(b) version): exp(−1.0952·b + o(b)). The union bound is over
   all T, so any adaptive choice of T is covered.

## The proof, step by step (all steps checked; no gap)

- Encoding (notes "The code bound"): u = real and imaginary parts of √b·Ŝ (unitary DFT of 1_S), m = 2b;
  Σ|u_j| ≤ √2·√b·A(S) ≤ √2·b/100 (|Re z| + |Im z| ≤ √2|z|). Reconstruction Re(F⁻¹v); a wrong bit against S has
  |score − 1_S(a)| ≥ 1/2 (equality case "≥ 1/2 is true" handled), so #wrong ≤ 4‖Re F⁻¹v − 1_S‖² ≤ 4‖v − u‖² (Parseval,
  dropping the imaginary part); against T add h = |SΔT|. Slots ⌊2u⁺⌋, ⌊2u⁻⌋, v = half their difference,
  δ = u − v ∈ [0, 1/2): 2|v| + 4δ² = 2|u| − 2δ + 4δ² ≤ 2|u|. Total integer cost ≤ 2Σ|u| + h ≤ (2√2/100 + 1/200)b
  = 0.033284b < b/28 = 0.035714b (exact: 8/10⁴ < (172/5600)²). Decoding is a function of the code, so the map
  T ↦ code is injective into ℕ^(5b) with sum ≤ ⌊b/28⌋; generating-function count gives
  N ≤ x^(−⌊K⌋)(1 − x)^(−5b). x = 1/141 = k/(k + 5) with k = 1/28 is the optimal x.
- Model: P(T works | C) = C(L,t)/C(b,t)·(t/L)^L (exterior set uniform, middle iid uniform on the leftover set
  given C), ≤ (L/b)^t(t/L)^L since (L − i)/(b − i) ≤ L/b; per L, ln z − az ≤ −1 − ln a (a = ln(b/L), z = t/L),
  maximiser z = 1/ln 5 ≈ 0.621 inside (0, 1]. L/b → 1/5 gives (1 + ln ln 5)/5 = 0.2951770 > 0.295.

## Constants (rigorous rational enclosures, own code; the binding inequality for each)

| constant | value (enclosure width < 10⁻¹⁵) | binding inequality |
|---|---|---|
| K/b | 2√2/100 + 1/200 = 0.033284 | < 1/28 = 0.035714 (margin 0.0024) |
| 0.213 | ln141/28 + 5 ln(141/140) = 0.2123288 (= 0.1767414 + 0.0355874) | < 0.213 (margin 0.00067); the unrounded K/b = 0.033284 would give 0.200219 |
| 0.295 | (1 + ln ln 5)/5 = 0.2951770 | > 0.295 (margin 0.00018) |
| 0.882 | 0.8 − 0.2123288 + 0.2951770 = 0.8828482 | ≥ 0.882 (margin 0.00085) |
| 1.095 | 0.8 + 0.2951770 = 1.0951770 | ≥ 1.095 (margin 0.00018) |
| 0.8 | ln P(C) + 0.8b = +0.77, +1.35, +1.19, +1.40, +1.20 at b = 10, 32, 128, 512, 2048 | O(1) |

Neither model constant is tight: the exact max_t of the ratio is −0.32443 per b (not −0.29518), so the true
exponents of these bounds are ≈ −0.912 and −1.1244 (b = 10⁶: −1.124425).

## Tests (own code, eventeo)

- Brute force over all b^b words, b = 2..7: count(C) = b!L^L/L! and every fixed-T count = (b−t)!/(L−t)!·t^L. Exact
  Fraction identity and inequality for b = 2..120, all t: 0 failures.
- The written encoding, b = 6..13 with scaled thresholds A(S) ≤ 1.6..2.2, radius 1–2: all T in the union encoded;
  injective, decodes to T, cost ≤ 2Σ|u| + h in every case, |U| far below x^(−⌊K⌋)(1 − x)^(−5b).

## Lean

Scan: no `sorry`, `admit`, `axiom` declarations, `native_decide`, `#eval`, `IO`, `unsafe`, `extern`, `macro`, … ;
only `#print axioms` (3 lines). Compiled on eventeo in `~/research/pr150-a/` against Mathlib alone (fc4f59e, the
pinned revision; links like `~/research/f12s-int/`, niceness package removed from LEAN_PATH), `-DwarningAsError=true`,
under `flock ~/research/pr-lean.lock` in a systemd scope (MemoryMax 7500M): Budget exit 0, Labels exit 0, own
CheckA.lean exit 0. Axioms of `budget`, `approximate`, `encode`: [propext, Classical.choice, Quot.sound].
What they state: `budget`: an injective ℕ-valued code on a finite index set with every row sum ≤ K gives
|A|·x^K ≤ (1−x)^(−|I|); `approximate`: an injective Boolean labelling with real coefficient vectors and a common
reader satisfying #wrong ≤ 4Σ(u−v)² + h for all v and 2Σ|u| + h ≤ K gives |A|·x^⌊K⌋ ≤ (1−x)^(−(2|J|+|I|));
`encode` is h = 0. **Not in Lean:** the Fourier specialisation (Parseval, Σ|u| ≤ √(2b)A(S), h = |SΔT|), the
constants, and all of the model part.

## For the record (conjecture 3)

In the uniform-word model, every strategy that certifies the middle by a witness set within b/200 of a set of
Wiener norm ≤ √b/100 — chosen after seeing the word, of any size — succeeds with probability ≤ e^(−0.882b+o(b)),
and with any e^(o(b)) family (which includes the Fourier route's admissible sets, envelope mass ≤ c·b^(1/4)) ≤
e^(−1.095b+o(b)), both below the e^(−0.85b) conjecture 3 asks; this sharpens PUSH24/III §3.2's e^(−1.30b) (which
charged only T = the whole leftover set) to adaptive and smaller T. It is a model statement about one method:
nothing about actual roots, C3.1 is unchanged, and conjecture 3 stays open.

## Not checked / rule notes

check.py and reproduce.sh not run (rule); the model-to-roots link is not claimed and not checked. No rule breach:
all computation on eventeo (nice 15, one process), nothing under /tmp on ivory, plan file not written (assignment
overrides the brief). Nothing of mine running.
