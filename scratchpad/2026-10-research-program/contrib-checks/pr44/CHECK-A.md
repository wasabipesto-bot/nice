# PR 44 (`contrib/lumen/eight-bridge/`, issue 43): referee A

Read at `48838db` in `~/projects/niceness-conjectures`. Working files: `contrib-checks/pr44/A/` (FIRST.md written
before the proof was read; `consts.py`/`consts.out`, `leastP.py`, `large.py`/`batch.sh`/`batch.out`, `sweep.py`/
`sweep.out`, `odd21.py`/`odd21.out`, `Axioms.lean`). I did not read `pr44/B/` or `CHECK-B.md` and did not run any
contributed script.

## Verdict: PROVED AS STATED

Nothing is missing that the text has to supply itself. Every new step (§1 arithmetic, §2.1–2.3, §3 improvement,
§4 window choice, §5 positivity) I either re-derived or recomputed exactly. The text also relies on cited steps:
E8 (1), (2), (6), E8 §§3.3–4.3, XII5 Lemmas 7–8, T24 §§1–2, XII14 Cor. 8, XII2 §0 and Lemma 5, and XII8 Thm 2.
Earlier reports (pr36, pr38, pr40, XII8 CHECK*) checked those documents. For XII8 Thm 2 and XII14 Cor. 8, I
confirmed here that the hypotheses are met. I did not re-derive the E8/XII5 Fourier certificates line by line;
see "Not checked".

**Statement that may be recorded.** For every prime P ≥ 2,000,000 (so P ≥ 2,000,003) and b = 8P + 1, no nice
two-run number exists. The proof writes out every constant. It uses neither the exact run nor (O8) for
individual digits in this range. It is conditional only on the checked documents cited above.

## Binding inequalities (exact, at P = 2,000,003; least P at which each closes, `leastP.py`)

| inequality | value at P = 2,000,003 | closes from |
|---|---|---|
| §1.2 lift budget, row q = 1, t ≤ 69: 99³ + 6³·69² = 1,998,675 < P | margin 1,328 | P ≥ 1,998,676 (**binding**) |
| §1 median cost 2b√m/T² + 8/b³ < .357 | .35632 | 1,992,336 |
| §2 middle error < .095 | .09441 | 1,975,034 |
| §2 end error < .127 | .12598 | 1,967,894 |
| §5 sweep step 32√P + 58 < .023P | 45,313 < 46,000 | 1,940,768 |
| §5 perturbed count .03749(.0747/2 − .0001)√P/2 > 849/875 = .97029 | .98733 | 1,930,972 |
| §2.3 second identity 7·345² + 3·21·345·49 = 1,898,190 < P | | 1,898,191 |
| §0 .6P − 1029 > .5994P | | 1,715,001 |
| XII14 Cor. 8 needs P ≥ P₀(8) = 6216·8^{11/4} ≈ 1,892,400 | | |

The remaining inequalities don't depend on P, or hold with small absolute margins:
- |t| ≤ 17: .4967 < .5.
- Q = 8, t = 8: .4982 < .5.
- §1.3: .30973 < .3115.
- |t| = 16: .4892 < .5.
- §1.2 rows: .219 to .238 < .245.
- Rows (3,1) and (2,6): 2.57 and 2.26 > 1.

The whole theorem therefore closes at about 1.999·10⁶, just below the claimed threshold.

## The points to attack first

1. **XII8 Theorem 2 and the case P | Z.**
   - X₇ = 3a²c − 2a³ = 8Z₇ and X₁ = 8Z₁, so M ∤ X is the same as P ∤ Z.
   - G = 8 divides a³, a²c, ac² and c³ for even digits. m ∤ a², c² because P ∤ A, C.
   - X₇ and X₁ are designated in both orientations: [2L, 2L+v) and [v, 2v) when u ≥ v; [L+2v, 2L+v) and [v, L)
     when u < v.
   - d = gcd(8Z, 8P) = 8, so √(m/d) = √P, which matches the error term √P/T₁·2b/T₂ + 3π²/(4b³).
   - When P | Z the theorem is not used. Z ≡ 0 is a valid rational representative (denominator 1, numerator 0).
     §2.3 uses only the congruences U ≡ 3A²C and V ≡ 3AC² mod P, so that case is handled correctly.
2. **The two quadratic identities.**
   - UV ≡ 9A³C³ ≡ 9αγ and U² ≡ 9A⁴C² ≡ 3αV hold. 3α is an integer with |3α| ≤ 21 (rows Q = 2, 4, 6).
   - The bounds are |3dU| ≤ 3·17 + 2·7·21 = 345 and the products 313,506 and 1,898,190, both < 2·10⁶ ≤ P.
   - Over ℚ, U ≠ 0, so U³ = 27α²γ.
   - The slopes {1/3, 1, 4/3, 5/3, 2, 7/3, 3, 4, 5, 7}: I enumerated all distinct pairs and none has a ratio that is
     a rational cube (`consts.out`). So |γ| = |α|.
   - The parity column, the exclusion of |α| ∈ {5, 7, 5/3, 7/3}, and the alternatives 1 and 2 are re-derived.
     Both Q = 2 means x³ ≡ ±8, ±24 mod 32P, so both digits are in 𝒦₈. That is Cor. 8(b), whose hypotheses I
     re-read.
   - The Lean `lift_pair` covers exactly this clearing step.
3. **849/875.** I derived it independently.
   - With D = H/2: F_H = F_D·4cos²(πDξ/N), mass H² − D²/2 = .875H².
   - |4x − ½| ≤ 4x − ½ + (1 − x)⁸ by Bernoulli (Lean `envelope`).
   - The harmonics of order ≤ 8 integrate to zero against F_D on each parity, because jD and jD + P lie outside
     (−D, D) mod 2P when 9D ≤ P (true, D ≤ .02P).
   - The mean is 3/2 + C(16,8)/4⁸ = 1.69638 < 1.698, giving .849·NH/2 per parity.
   - Without the perturbation the same numbers give .98733 < 1, as the notes say. With it, .98733 > .97029.
4. **Parity, and why this is not a blanket completion.**
   - Q(n) = Yk(k−1) + hn + C₀ with k = k₀ + qn and h odd, so Q(n) ≡ n + C₀ mod 2.
   - By CRT, the complete sum mod 2P factors as a mod-2 sum (2 or 0 according to the parity of r + ξ) times a
     prime Gauss sum (√P, with leading coefficient hYq² prime to P).
   - The text bounds the Fourier mass of A separately on each parity (ordinary triangle NH/2, perturbed .849·NH/2).
     It never uses a √(2P)-type bound over all ξ.
   - The frequency r = P gives Σ A(n)(−1)^{Q(n)} = ±Σ A(n)(−1)^n = 0, because H and H/2 are even. This is why the
     M₁ term of T24 is absent.
   - The negative control the notes cite is the deliberate one in `eight-24` (PR 38, NOTES "a deliberate negative
     control"); this proof does not do what it warns against.
5. **Margins at P = 2,000,003 and the least P:** see the table above.

## Other steps checked

- **§0.** T > .29968P, T < .3P and b/T < 26.7 hold for P from 2,000,003 to 2·10⁸ (`consts.out`).
- **§1.**
  - All fifteen wⱼ are upper bounds for 2W(jP/b), with margins between 1.5·10⁻⁴ and 10⁻³; their sum is 7.508.
  - θ < .001 and mθ ≤ 293.4.
  - The c_r values are 2^{−1/2}, 1/2 and 8^{−1/2}; 68.01 < 68.1.
  - The Case I table: each row's lift budget and .179 + C·F < .245 hold. The t ranges are wider than needed:
    C(q, t) ≥ .142 only up to t = 137, 121, 103, 85 for q = 1, 3, 5, 7. This is conservative and harmless.
  - The parity contradiction ν ≡ i (mod 8) versus ν ≡ i − jP holds, using odd cubes ≡ identity mod 8.
  - Case II: 15,478,875 < m, and "τ² a cube ⇒ |τ| = 1 ⇒ x ∈ {1, m − 1}".
  - §1.1: |c(u)| for both weights is re-derived. Both summed Σ|c(i − t)| closed forms were checked numerically
    against direct sums (maxima 1.061 ≤ 1.16 and 4/π). The bounds D = 1.17 and 1.282, and the costs .1781 and .1951,
    are recomputed.
- **§2.**
  - |t| ≤ 17, Q ≤ 9 at the ends, Q ≤ 8 in the middle, and gcd(Q, t) = gcd(Q, 8) are re-derived.
  - The §2.2 end list is re-derived. The "8" entries for even y are correct because only 8 ‖ 8P is available
    mod 8.
  - **§2.1.** I re-derived F(k₊) − F(k₋) ≡ 4e(t(S−1) + 2h) + te/P. The factor 4e·(multiple of P) vanishes mod 8P
    because e(S−1) is even. I also re-derived the second difference −32tQ(e+8) + 8t/P. The contradiction
    4Q(e+8) − 8c₀ > c₀(e+16) holds: the worst case, Q = 1 with e = 1, gives 28 > 17.
- **§4.** The phase identity is re-derived, and it is also the Lean `phase`. I checked:
  - the |d₀| bound;
  - the spans .7068, .5809 and 1 − d/2 + .15 + 6/P;
  - interval length > 2R, with margin .0002P − 20 in the (2,2) row;
  - room for the square window, 2S + 4 ≤ (1.6 − d)P;
  - (S/P)(R/P) ≥ .07481 > .0747 at the endpoints, where the concave product takes its minimum. I also scanned d
    in steps of 10⁻⁴.
- **§5.**
  - The separation for (3,1) and (2,6) uses 3-adic orders and 10·55³ < P. For (2,2) with s′ ≢ 1 it uses
    ν² + νr + r² > 0 and 3·700² < P.
  - (9) is re-derived: the small-r coefficients sum to ≤ 1, and the large r use Σ_r D_S(rs′/N) = N/S. Its error
    terms are ≤ 2·10⁻³ (J = 55) and 1.9·10⁻⁵ (J = 700).
  - The sweep windows are checked arithmetically (.02 ≥ .019 and so on).

## Exact tests on real bases (own code, digits from first principles)

**Digit generators.** Low ends use the b-adic expansions of c²/m² and −c³/m³. High ends use
⌊(a²b^r mod m²b)/m²⌋ and ⌊(a³b^r mod m³b)/m³⌋.
- I validated them against full big-integer n², n³ at P = 1009, 1013, 1019, 1021 (all four end windows; 0
  mismatches).
- The same validation found the index conventions: square p is position p (low) or 2L − p (high); cube k is
  position −k − 1 (low) or 3L − 1 − k (high).
- With those conventions the text's square formula (yₚ = 4uₚ + ρ + [uₚ ≥ σ₀], with its low and high c₁, ρ, σ₀) and
  the cube label ⌊b{F(k)/m}⌋ match exactly.

**§4 rectangle (`batch.out`, 48 configurations).**
- Primes: P = 2,000,003 (≡ 2 mod 3), 2,000,029 (≡ 1 mod 3, nontrivial cube roots of unity) and 2,000,081 (≡ 2 mod 3).
- Cases: (3,1), (2,6) and (2,2), both signs of v₀ where the digit exists. At 2,000,029 only (2,2) with s′ ≢ 1
  exists. One sign of (3,1) has no admissible lift (h even) at 2,000,003 and at 2,000,081, as the notes predict.
- All four (cube end, square end) orientations, both run splits, σ = ±1.
- For each, k₀ was chosen exactly, then I checked every |n| < H:
  - |d₀| stayed within the §4 bound in all 48;
  - the interval length exceeded 2R in all 48;
  - every n whose residue lies in C's support met the arc condition (0 failures);
  - the label of the real cube digit was correct at every arc-admissible n (0 mismatches);
  - the real square digit at the matched p equalled the label (0 mismatches).
- Collisions per rectangle: 7,394 to 39,338 in every configuration with s′ ≢ 1 mod P. All eight zero-collision
  rectangles have s′ ≡ 1 (y ≡ ±1 mod P at P ≡ 2 mod 3). That is the case the text sends to the direct sweep, so
  it is consistent.

**§5 direct sweep (`sweep.out`).**
- Setup: y = 2P ± 1, same end for squares and cubes, at the three primes, with both ε and both ends.
- With the text's windows ([.54, .59]P for low ε = 1 and high ε = −1, otherwise [.10, .14]P), the progressions
  k = ±(j + 4i) produce 24 to 45 collisions in all 12 cases.
- The swapped windows (control) give 0 in all 12. The window assignment in the text is therefore the right one.

**§2.1 odd Q (`odd21.out`).**
- Digits: 40 real end digits with QY ≡ t mod 8P, Q ∈ {1, 3}, |t| ≤ 17 odd, gcd(h, Q) = 1, at P = 2,000,003 and
  2,000,081, both ends.
- Every admissible S had at least one of the two pairs (e, e + 16) giving a repeated cube digit (0 failures).
  At least one admissible S existed in each case.

## Gaps and slips

No gaps. There are no slips in the inequalities. Expository points, in order:
- The Case I table lists t ranges beyond where C(q, t) ≥ .142. This is conservative.
- The 1.16 bound in §1.1 is loose (the true maximum is 1.061).
- The NOTES call the Lean phase result a "shifted phase identity"; it is the clearing identity with k = k₀ + qn
  (the shift is in k₀).

## Lean (`Pair.lean`)

**Scan.** The only hits are four `#print axioms` lines. There is no `sorry`, `axiom` declaration, `native_decide`,
`IO`, `unsafe`, `extern`, `macro`, `elab` or `opaque`.

**Compiled** on eventeo in `~/research/contrib-check-pr44-a/`:
- The package was built like pr42-a: Mathlib fc4f59e, Lean v4.36.0, links to the same package targets. No
  `lake update`, cache get or build was run.
- Command: `flock … systemd-run --user --scope -p MemoryMax≈10.9 GB -p MemorySwapMax=0 nice -n 10 timeout 270 lake
  env lean -DwarningAsError=true -o build/Pair.olean src/Pair.lean`. Available memory was 14 GB before the start.
- **Exit 0**, about 11 s, with no warnings.
- My own `Axioms.lean` (imports Pair, build/ on LEAN_PATH) ran with **exit 0**. `lift_pair`, `envelope`,
  `phase` and `hit` each depend on [propext, Classical.choice, Quot.sound].

**What the Lean file proves:**
- `lift_pair`: the integer clearing of §2.3 from the two congruences and the size bounds.
- `envelope`: |4x − ½| ≤ 4x − ½ + (1 − x)⁸ for x ≤ 1.
- `phase`: the algebraic identity for 8P²F(k) with k = k₀ + qn.
- `hit`: given the arc inequalities, the cube digit label is 4z + ρ + [z ≥ σ₀].

**What it does not prove:**
- §1, the Fourier counts and the mean of the majorant;
- the slope-cube enumeration;
- the choice of windows and the positivity;
- the theorem itself.

## Not checked

- The E8/XII5 Fourier certificates as cited: E8 (1), (2), (6), and the Gauss expansion of XII5 Lemma 7 with "the
  nearest argument at distance j|τ|/(8qm)". I used them in the stated form and did not re-derive them.
- E8 §§3.3–4.3, including the median interval estimate for |s|ₘ < 100 and the sweep bound |dₙ − ε/2|. I tested the
  sweep exactly, but did not re-derive it.
- The T24 §1 error constant √P·HSR: I re-derived its structure (one parity, 2√P) but not every constant.
- No full weighted counts were computed. The rectangle tests count collisions and check the label lemma; they do not
  test the weighted inequality (8).

## Rule breaches

None. Everything on ivory ran under nice 19, ionice -c3 and a 1.5 GB cap, one process at a time, each for seconds.
Nothing was written under /tmp. The only use of eventeo was the two Lean steps.
