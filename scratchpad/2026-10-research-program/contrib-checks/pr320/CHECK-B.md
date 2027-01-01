# Check of pull request 320 (`clean-redraw`, claim 319), referee B

Referee B (method B: from the foundations, own programs, mutants). Lean not compiled by me. `FIRST.md` was written
before any proof body was read (`B/FIRST.md`). Programs and outputs: `B/signs.py` (+ `signs_4_4.out`,
`signs_5_5.out`), `B/delta.py` (+ `delta.out`), `B/controls.py` (+ `controls.out`), `B/size.py` (+ `size.out`).
All exact (Fractions) except `size.py` (80-digit Decimal). Conjecture 4 is OPEN; nothing here decides it.

## Verdict

**PROVED AS STATED** for all seven theorems; `redraw` and `paired` GIVEN the statement `Replacement.paired` of
318 as its Lean source states it (taken as given, not refereed). No error, no gap, no counterexample, no
unsatisfiable hypothesis. The statement has NO content at any reachable size: 4^i·C₀·b^(−γi/2) is below the
trivial bound 2 only for b > 1.1323·4^(2/γ) at the worst admissible i, i.e. b > 10^602.114 at γ → 1/500 (and
|delta| ≤ 1 trivially, below which it drops only for b > 1.1481·4^(2/γ)); at the smallest admissible point
(b = 500,010, i = 50,001) the bound is about 10^29821.6.

| Theorem | Verdict | Rests on |
|---|---|---|
| `decode_test` | proved as stated; all b, m, any q, any f with \|f\| ≤ 1 | C4.88 `UnitTest`, C4.85 `Flat`, `address` |
| `corner` | proved as stated for b > 0, m > 0 (false at m = 0: own computation) | C4.88 `child`, C4.81 `point` |
| `atom` | proved as stated for b > 0, m > 0, all R, N, ξ; 0 on empty windows both sides | C4.88 `differenceTest`, C4.85 `in_torus` |
| `separate` | proved as stated, all n, l, D, F (exhaustive check of the identity, §A) | C4.46 `allowed`, `signs`, `Sep.mul` |
| `transfer` | proved as stated, any real-linear T, any ε | C4.46 `Sep.transfer` at E = 1 |
| `redraw` | proved as stated, given 318 | the above + `Replacement.paired`, `split_gap` |
| `paired` | proved as stated, given 318 (m ≤ i from c < 1/4) | `redraw` |

Counts: 7 theorems, 5 definitions (`delta`, `functional`, `decode`, `clean`, `cost`), as the assignment says.
Rule-5 scan of the four files: no hit.

## Q1. Proved as stated (B: own computations)

- Sign identity (`separate`): 0 failures in 859,911 cases (alphabets of size 0 to 5, every forbidden set, every
  pair of lengths with n + l ≤ 5, empty words included), both for the record's common-colouring form and for
  Lean's multiplicity tree (`Bins.single`: (pass(a)miss(b) + miss(a)pass(b))/2 = [not both > 0]/2^(a+b), 64/64).
- `delta` on 192 sample configurations (b = 2..5, m = 1, 2, r = 0..2, R = b^r and R = 7/2, (N, ξ) ∈ {(40, 0),
  (97, 1/3), (250/3, −5/7), (64, −3)}), four Z each (768 cases): `delta(clean)` directly = through the
  coefficient matrix = 2^(n+l)·(common-colouring average of delta on products): 0 failures; `atom` on random
  rational product kernels (576): 0 failures; linearity on random kernels (576): 0 failures; n = l = 0 gives
  delta = 0 (192/192); floor address = direct digit slicing (0 failures, 66 boundary hits b^m z_c ∈ ℤ); every
  child corner has address `combine b u a`, lies in the parent u, and keeps the first m − 1 digits (0 failures).
- `transfer` on the actual data: |delta(clean)| ≤ 2^(n+l)·max over ±1-valued g, f of |delta(g⊗f)|
  (the ∞→1 norm of the coefficient matrix, computed exactly) in 744 cases: 0 failures. Largest ratio 1/2.
These small cases are OUTSIDE the record's hypotheses (b ≥ 500,010): they test conventions, identities and
linearity, never the bound. The bound itself is the composition of `transfer` with 318 (read, §Glue).

## Q2. The record's object

`delta` as printed: the sample mean over t_j = (j + ξ)/N ∈ [1/2, 3/4) (`empirical`, division by the window
count; 0 on an empty window) of C(p(⌊Rt²⌋, ⌊Rt³⌋), q(⌊b^m z⌋)) − b^(−2) Σ_{a ∈ [0,b)²} C(p(…), q(b·⌊b^(m−1) z⌋ + a)),
z = fract(R t², R t³). Same prefix word, same decoder q, same kernel (hence the same F and alphabet) in both
terms; only the last pair of the address is refreshed; equal weights. This is the record's "refreshing the final
pair independently uniformly by Π" exactly: since y depends on z only through ⌊b^m z⌋, the record's uniform
refresh of the final pair IS the mean over a of q(combine b u a); the identification (i) of 318 (area average
vs corners) is not needed again here. `torus` = fract, so `InSquare` always holds and the `if` in `residual`
is always taken (`in_torus`). Alphabet, F, p, q: arbitrary (wider than the record's digits, F = [0, b) \ Z and
concrete slicing; the slicing is left to 322).

## Q3. Hypotheses

`redraw`/`paired`: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10 (natural
division), b^((1−c+6γ)d) ≤ N, any ξ, F, p, q; `paired` additionally fixes n = 2(i − m), l = 2m with
m = ⌊ci⌋₊. Jointly satisfiable: b = 500,010, i = d = 50,001, γ = 100/50001, c ∈ (0.1999960, 0.2000010)
(`size.out`), N large. These are the record's §1 hypotheses word for word (record: "b sufficiently large",
T = ⌈100/γ⌉); nothing is added. m ≥ 1 comes from `split_gap` (C4.88), m ≤ i from c < 1/4.

## Q4. Constants and mutants

C₀ = (64 + 36π²) + (32 + 40π + 36π²) + √(16π² + 1024π + 837) = 96 + 40π + 72π² + √(…) = 997.17441059547…
(log10 = 2.99877), exactly 318's constant; the factor 2^(n+l) = 2^(2i) = 4^i (`paired`: 2(i−m) + 2m = 2i needs
m ≤ i, proved). Mutants:
- **Independent colourings**: FAILS as it must. Identity wrong in 961/30,411 (|D| ≤ 4, n + l ≤ 4) and
  13,209/859,911 (|D| ≤ 5, n + l ≤ 5) cases; smallest: one letter, x = y = (0): value 1, clean 0. On the
  samples the independent-colouring value differs from delta(clean) in 121/768 cases (e.g. b = 2, m = r = 1:
  0 against 1/20). The value computed is 2^(n+l)·E_σ G_σ(x)·E_τ Φ_τ(y) = [ok x][ok y]: apartness lost.
- **Forbidden set differing between the terms**: FAILS. n = 0, l = 1, q ≡ letter 0, F₁ = ∅ observed, F₂ = {0}
  refreshed: the difference is 1 on every sample (same-F value 0), so any bound tending to 0 is false for it;
  with the record's decoders (b = 4, m = r = 1): −1/24 with one F, 1/24 and −1/12 with mixed F. It is not T(K)
  for one K, so `transfer` cannot apply; Lean's `delta` excludes it by construction.
- **Cost 2^(n+l−1)**: CANNOT FAIL on any computed case: ROOM, not a pass. Largest observed
  |delta(clean)|/max|delta(g⊗f)| = 1/2 (n + l = 2, bound 2^(n+l−1) = 2); for n = l = 1,
  clean/2 = (ok⊗ok + E_σ[(−σa)⊗(σa)])/2 with a = [∉F] (because E_σ σ(x)σ(y) = [x = y]) is itself Sep, so even
  2^(n+l−1) holds there. It fails only at n + l = 0 with a real exponent (T(1) = ε > ε/2); with Lean's natural
  subtraction 2^(0−1) = 1 it does not. The factor 2^(n+l) is not shown sharp by anything here.
- **m = 0**: FAILS: `atom` false (b = 3: delta(g⊗f) = −7/648, right side 0; b = 4: 5/108 against 0; at m = 0
  the right side is identically 0 since φ = f(q(0,0)) is constant, while delta compares q(0, 0) with the mean
  of q over [0, b)²). Unreachable under the hypotheses (m ≥ 1 by `split_gap`).
- Extra (FIRST.md §4): a fine decoder reading digit m + 1 gives delta = 59/83 ≈ 0.711 (b = 3) and 203/249 ≈
  0.815 (b = 5), near 1 − 1/b: no decay; excluded in Lean by the type (q sees `address (b^m) z` only). A
  non-linear functional (the 2×2 minor K(x₀,y₀)K(x₁,y₁) − K(x₀,y₁)K(x₁,y₀)) is 0 on every product, 1 on clean.

## Q5. The rules of claim 319, one by one

1. "Stop or narrow if the cost grows": cost 2^(n+l) = 4^i, as targeted. MET.
2. "… if the average requires an extra independence hypothesis or a modified sample": none; `empirical N ξ` on
   the same window as 318; p, q arbitrary; no independence of prefix and tail anywhere. MET.
3. "… if I cannot use the identical clean test on the observed and refreshed words": one K in both terms of
   `delta`, one linear map in `transfer`. MET.
4. "… if I must assume a product-test estimate stronger than #318": only `Replacement.paired`, as printed. MET.
5. "Check all small word pairs including repeats and empty parts with forbidden digits, and sample comparisons
   including boundary hits": `check.py` does so (129,332 word cases; 40 sample examples; 18 boundary hits);
   reproduced by own code (Q6). MET.
6. "Use a negative control with independent colorings": done (2,653 failures), reproduced. MET.
7. "Lean and statement/axiom audit … under contrib/lumen/clean-redraw/": `reproduce.sh` prints the
   statements and `#print axioms`; the compile report confirms the standard three. MET.
Also claimed: "same paired prefix and the same parent on every child", "arbitrary common finite alphabet and
fixed forbidden set", "no loss in the alphabet or the shift": all as stated. "Concrete base-b word slicing and the
ordered extension count can be tackled separately": NOT in 320 (322 claims them), as the notes say.

## Q6. The contributed controls (`check.py`, read, not run)

Reproduced with own code (`controls.out`), number by number: word tests 129,332 cases (sizes 1 to 4, n, l ∈
0..3, every F), common-colouring failures 0, independent-colouring disagreements 2,653; sample tests 40 examples
((b, r, m) ∈ {(2,0,1), (3,1,1), (4,1,1), (6,1,2), (8,2,1)} × N ∈ {32, 103/2} × ξ ∈ {−2, −1/4} × F ∈ {∅, {0}}),
18 boundary hits, 20 nonzero gaps, signed route = direct in all 40. All four numbers agree.

## Q7. Differences from the recorded text

- Alphabet, F, decoders arbitrary: **wider** (the record's digits and Z are a special case; slicing not here).
- Lean's separation tree weights multiplicities (pass(k) = 2/2^k), the record's requires repetition-free words
  inside G, φ: on injective words the two trees coincide letter by letter (pass(1) = pass(0) = miss(0) = 1,
  miss(1) = 0); after multiplication by `allowed` both give C_F exactly: **equivalent**.
- "≪ 4^i b^(−γi/2)": **explicit constant** 4^i·C₀.
- On the sample and for 318's finite construction (not the record's convolution; (5) is 318's sampled form):
  **narrower route, same step**.
- The extension count (z_* − 2i + 2)(z_* − 2i + 1), the division by p_i, the summation to (1), the stable form:
  **not offered** (no error; outside the pull request).

## Q8. The sentence the record may state

"Conjecture 4, the passage from display (5) to the joint clean indicator of C4.37 §4 (common sign colouring and
redraw of the final pair) in Lean, on the sample: for a finite alphabet D, F ⊆ D and any maps p from floor pairs
to D^n and q from cell addresses to D^l, under the hypotheses of C4.37 §1, |E_j[C_F(p(k), q(⌊b^m z⌋)) −
b^(−2)Σ_a C_F(p(k), q(b⌊b^(m−1)z⌋ + a))]| ≤ 2^(n+l)·C₀·b^(−γi/2), C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837),
and ≤ 4^i·C₀·b^(−γi/2) for n = 2(i − m), l = 2m (given `Replacement.paired` of 318 and the separation lemmas of
C4.46; decoders arbitrary; below the trivial bound only for b > 1.13·4^(2/γ) > 10^602; nothing about
conjecture 4)." It must NOT state: that the digit slicing, the extension factor, the recursion for A_i, (1), the
stable form or any threshold is in Lean; that the bound has content at a reachable size; that 318 is refereed.

## Q9. Anything that should stop the recording

Nothing in 320. Recording it is conditional on 318 being recorded (its statement is the only analytic input).

## Size (point (f))

Under the hypotheses γ < 1/500 strictly (min(c, 1 − 4c) ≤ 1/5, at c = 1/5), so ⌈100/γ⌉ ≥ 50,001 and
b ≥ 500,010. Bound B = C₀·(4·b^(−γ/2))^i. If b^(γ/2) ≤ 4, B ≥ C₀ > 2 for every i and it GROWS with i: below
2 is impossible for b ≤ 4^(2/γ), in particular for b ≤ 4^1000 = 10^602.0600. For b^(γ/2) > 4 it decreases in
i, the worst admissible i is ⌈100/γ⌉, and B < 2 there iff b > 4^(2/γ)·(C₀/2)^(2/(γ⌈100/γ⌉)): at γ → 1/500
(i = 50,001), b > 10^602.1139 = 1.13228·4^1000; at γ = 1/1000, b > 10^1204.174; at γ = 1/5000, b > 10^6020.65.
The infimum over the whole range of the b at which some admissible i gives B < 2 is 4^1000 (not attained).
The coordinator's expectation ("b^(γ/2) > 4, about 10^602") is right, with the factor (C₀/2)^(1/50) ≈ 1.13 at
the worst i. Since |delta| ≤ 1 trivially (both terms are means of values in [0, 1]), the relevant crossing is
b > 1.14809·4^1000 = 10^602.1200. Smallest admissible point b = 500,010, i = 50,001: log10 B = 29,821.646
(γ → 1/500) to 29,821.651 (γ = 100/50001); there 318's own bound is 10^(−281.96): the factor 4^i alone destroys
it. Below the crossing the statement is true and empty (it says |delta| ≤ a number ≥ 2). The record's own step
has the same 4^i; after division by p_i ≥ 4^(−i) the record needs 16^i·b^(−γi/2) summable, i.e.
b > 16^(2/γ) > 10^1204.12: affordable in the record's own terms ("b sufficiently large", constants depending on
c, γ), at no reachable size.

## Point (a): against §4 of the record, sentence by sentence

"Assign independent fair signs to the b letters": the fair tree of `signs` (per letter a fair choice; on
repetition-free words exactly the signs). "Require the first r pairs … repetition-free in Z, all signs positive,
and the remaining m pairs … all signs negative. These give G and φ": `allowed` × `signs`, G = g∘p a function of
the floor pair (the first r digits), φ = `decode` constant on the b^(−m) cells (`decode_test`). "Multiplying the
sign average by 4^i gives the exact clean indicator": `separate` + the scaling in `transfer` (own derivation
below). "This identity holds as well after refreshing the final pair": linearity of `functional` (one map, both
terms). "A clean string at depth i − 1 has exactly (z_*−2i+2)(z_*−2i+1) ordered extensions. Hence (5) gives
|A_i − (p_i/p_(i−1))A_(i−1)| ≪ 4^i b^(−γi/2)": the part before "A clean string" is 320; the extension count and
the identification of the refreshed term with A_(i−1) are NOT here (claimed in 322). Cost at this step: 4^i in
the record and in Lean; affordable only through b > 16^(2/γ) after the division (Size).

## Own derivation of the sign identity against `separate` and `transfer`

With σ uniform on {±}^D (2^|D| equally weighted leaves: a full fair tree), G_σ(x) = [ok_F x]Π_j[σ(x_j) = +],
Φ_σ(y) = [ok_F y]Π_k[σ(y_k) = −]: E_σ G_σΦ_σ = [ok x][ok y]·Pr(all of x +, all of y −) = [ok x][ok y][apart]
·2^(−(n+l)) (a shared letter would need both signs; otherwise n + l distinct letters, independent signs). So
C_F = 2^(n+l)·E_σ G_σ ⊗ Φ_σ, products of real functions bounded by one; `separate` states exactly that C_F/2^(n+l)
is such a fair average (with Lean's multiplicity-weighted tree, equal on the relevant words), and `transfer`
the consequence |T(C_F)| ≤ 2^(n+l)ε for every real-linear T bounded by ε on products. Without a common colouring
the value is [ok x][ok y] (mutant above); without [ok] inside, it is 2^(n+l−#distinct)[apart] (439,800/859,911
disagreements with [apart] when repeats occur). Verified exhaustively (Q1).

## Point (c): linearity

`functional` is `delta` with `map_add'` (sums split in the observed term, in the child sum and in the mean) and
`map_smul'` (real scalars pulled out of both terms and the mean): read, and tested exactly (576/576). Values are
complex (real K cast to ℂ), as `Sep.transfer` requires (T : (X → Y → ℝ) →ₗ[ℝ] ℂ). Nothing assumes independence
of prefix and tail: x = p(digits R t) and the fine word are read off the same t.

## Glue with 318 (point (d))

`redraw` applies `transfer` to `functional b m R N ξ p q` with m = `splitIndex c i`, R = `level b i c`,
ε = `cost b i γ`. For a product g⊗f, `atom` turns delta into empirical N ξ of (g(p(digits R t)))·differenceTest b m
(decode b m q f)(torus(curve R t)), which is the left side of `Replacement.paired` with U = fun k ↦ g(p k) and
φ = decode: same sample (`empirical N ξ`, same window), same R and m, same multiplier U(`Shift.digits R t`),
same test, same normalisation (`average` divides the sum over `nodes b` by b², as `delta` does). Hypotheses:
`UnitTest`, `Flat (b^m)` from `decode_test`; `Shift.bounded` holds since |g| ≤ 1 everywhere (stronger than at
realized pairs). `cost` is 318's right side verbatim (printed forms agree). No doubt about 318's statement as
printed; I did not read or referee its proof.

## What 320 uses, and what falls with each

- 318 `Replacement.paired` (statement as given): without it `redraw`, `paired` fall; the other five stand.
- C4.46 (bin-signs, `Split`/`Letters`): `Sep` (inductive), `Sep.mul`, `Sep.transfer` at E = 1, `allowed`,
  `signs`, `ok`, `apart`: without it `separate`, `transfer`, `redraw`, `paired` fall.
- C4.88 (digit-centering): `differenceTest`, `residual`, `average`, `child`, `address`, `UnitTest`,
  `split_gap` (.1, m > 0): without it `decode_test`, `corner`, `atom` lose their objects, and `redraw` its m > 0.
- C4.87 `combine`, `Idx`; C4.85 `Flat`, `InSquare`, `in_torus`; C4.81 `nodes`, `point`, `torus`, `curve`;
  C4.90 `empirical`; C4.76 `sample`, `window`; C4.80 `splitIndex`, `level`; 316 `Shift.digits`,
  `Shift.bounded`, `W` (definitions only). No other statement of the chain is used.

## Comparison with the compile report

`compile-2027-01-01/REPORT.md` and `logs/Check320.log`, `Check318.log` were read after `FIRST.md` and all my
computations were done. The printed `delta`, `decode`, `clean`, `cost`, `functional` and the seven statements agree with my
reading in every index, floor, natural subtraction (m − 1, i − splitIndex c i) and normalisation; `Sep.transfer`
is printed at exponent E; `Replacement.paired` is printed with the `have m, R` bindings and the same constant as
`cost`. All seven theorems on propext, Classical.choice, Quot.sound; the four modules exit 0 with 0 warnings;
`Letters` hashes match the working copy. No difference.

## Not checked, and own conduct

Not checked: 318's proof (taken as given by instruction); any case inside the record's range (impossible by
size); the sharpness of 2^(n+l). No contributed script was run. All computation on the M4 in the folder of this
check, one process at a time after a busy count of 0; `size.py` (under one second) on ivory at load 0.18.
Nothing of mine is left running. No rule breach that I know of.
