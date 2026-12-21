# PR 144 (`contrib/lumen/shift-progressions/`, working copy `d6fdf73`): referee A

Brief: `contrib-checks/BRIEF-CHECK.md`; assignment `ASSIGNMENTS-2026-12-21a.md`, section "PR 144". Working files:
`contrib-checks/pr144/A/` (ivory) and `~/research/pr144-a/` (eventeo). I read `NOTES.md`, `Orbit.lean`, `pilot.cpp`,
`controls.py`, `reproduce.sh` and the cited `unit-residuals/PROOF.md` and `Coordinates.lean` in full. I ran none of
the contributed programs and copied no code. `A/FIRST.md`: the notes interleave statement and argument in one
short file, so my first notes were written after one reading of the argument (said there).

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW, as a partial and conditional result.** None of the gaps changes a constant.

- **Lean (proved):** the step identities and congruences (`identities`, `forward`, `divide`, `unscale`) and the two
  integer arc lemmas (`apart`, `jump`), exactly as the notes say, nothing more. Compiled on eventeo, exit 0, no
  warnings; axioms at most `[propext, Classical.choice, Quot.sound]`.
- **Written (holds):** the reduction "a long ε-end of a row in an accepted key ⇒ the covering for its key fails"
  holds line by line against `unit-residuals/PROOF.md` (1), (7) and the error bounds of §3. Every margin is in the
  safe direction (list below). **Forgetting both starting phases is justified**: the phases move exactly by
  d·A/h and d·B/h per term, these residues depend only on (h, Z, a, N mod h), the drifts and errors are bounded
  from (band, start range) alone, and the covering is over the whole torus of (p, q), every real point, on
  every leaf.
- **Computed (partly re-done):** the accounting reproduces exactly with my own enumeration (59,650,440 ordinary
  rows, 1,092,528 skipped, 57,471 keys, 58,557,904 rows in keys, 3,301,034,936 bits). The claimed split 45,382 /
  12,089 keys is NOT re-derived key by key (the list `passed.txt` is not in the repository and the contributed
  program is not run). On a seeded random sample of 100 of the 57,471 keys, my own implementation accepts 78
  (the claimed rate is 45,382/57,471 = 79.0 %). On 600 real (row, end) pairs from 30 accepted keys, every pair
  has a term the test calls safe, and condition (1) holds exactly at all 9,316 such terms.

Recordable statement: *For 16,000,000 ≤ m < 10⁹, Z ∈ {±1, ±2}, a unit x with h = m/gcd(m, x − Z), 10 ≤ h ≤ 100
when |Z| = 1 or 2 ≤ h ≤ 64 when |Z| = 2, and h ∤ (x + Z): if the key (h, |Z|, sA mod h, sB mod h, gcd(e, h)),
s = sign Z, passes the covering test of the notes for both directions d = ±1, then neither end of x is long.* The
statement rests on (1) (XII15 Lemmas A, B as used in `unit-residuals`), on (7) and on the error bounds, all
checked in `pr94/CHECK-A.md`. Which keys pass is a computed list (claimed 45,382) that has no independent replay
in full. No field of `Remaining10` is discharged, and the notes claim none.

## The written reduction, line by line

Notation of the notes; λ = 1/m ≤ 1/M; |k| ≤ b; s = sign Z, d = sε.

1. **Coordinates.** c = a(x+Z) = 2Za + a²N, ψ = a²(x+2Z) = 3Za² + a³N, e = a(x²+Zx+Z²) = 3Da + Nψ: the
   notes' closed forms equal the definitions of PROOF §2 (checked by hand and on 3,000 random rows).
   c + ux² = DhL: D(Rx² − 1) = N(c + ux²) and Rx² ≡ 1 mod hN give Dh | c + ux². Correct.
2. **Error bounds.** |δ − Z³Cλ| ≤ E/M, E = 3Db + 3z + D + 1, and |σ| ≤ F/M, F = z³b + 4D + 1: the same bounds as
   PROOF §3 (B, G there) with |k| ≤ b ≤ 16,001 < 39,001; the λ², λ³ terms are absorbed by the "+1"
   (8·39,001 + 12 + 8/M < M). Largest ratios found on 3,000 random rows with m ≥ M: 0.888 and 0.977.
3. **Cell.** (1) needs 1/b < z < 1 − 1/b (b = m + 1 > M) and 0 < z + t < 1; the second with z ∈ (0, 1) gives
   |t| < 1. Correct as stated.
4. **Address.** From (7), with |t| < 1 and 2|Z|a/h < 2z, the address differs from Y/(Dh³) + Z³Cλ/D by at most
   (E + D + 2z + 2)/(DM). If the estimate lies in [H, 1/10 − H] (mod 1), H = (E + 50)/(DM), the address lies in
   [(50 − D − 2z − 2)/(DM), 1/10 − same] ⊂ [7/m, 1/10 − 7/m] because D + 2z + 2 + 7D ≤ 50: 12 at z = 1, 38 at
   z = 2. Safe direction.
5. **Two slopes.** C(k+h) = C + hk + G; P grows by h²e, so τ is constant and ⌊P/h²⌋ grows by e exactly; j grows by
   X(hk+G) + e. ΔV/h³ = ek + (ψ + Ge)/h ≡ A/h. ΔY/h² = (e + uX)(hk+G) + ψ + ue. The three identities
   e + uX = D(a + hLx), ψ + ue = D(Rψ + 3ua), (ψ + ue)x² = D(−a²(2x+Z) + hLe) I verified by hand (they reduce to
   e = Da + xc and ce − ψx² = Da²(2x+Z)) and on random rows; hence ΔY/(Dh³) ≡ w/h with
   w x² ≡ −a²(2x+Z) + Gax² (mod h), and x is a unit mod h, so B is right, including x even at z = 2, h odd (the
   division by D happens in the integers first: `divide`). A step −h reverses both increments. Correct.
6. **The start r and carry i.** τ = {ek/h + const}; e/g is a unit mod h/g, so over h/g consecutive k the values
   ek/h mod 1 are all multiples of g/h, and some r ∈ [2, h/g + 1] has τ within g/(2h) of 0 or 1. For g = h the
   range is the single point r = 2 and |τ − i| ≤ 1/2 trivially. Correct. r and i depend on the row; the test
   covers every r in the range (bisection of the start range, every leaf must pass) and every |w| ≤ g/(2h).
7. **Drift bounds.** For k = ε(r + nh) with start ≤ r ≤ stop: at ε = 1, C = k(k−1)/2; at ε = −1,
   C = (r+nh)(r+nh+1)/2; both lie in [aₙ(aₙ−1)/2, b(b+1)/2], and z³C/m ∈ [l, u'] on the band
   lo/T ≤ M/m ≤ (lo+1)/T. Correct, both ends.
8. **Reflection.** Multiplying both phases by s turns Z³Cλ into z³Cλ ≥ 0 (and Z³Cλ/D = ZCλ into zCλ); for
   s = −1 the target [0, 1/10] becomes [−1/10, 0], moved back by adding 1/10. Margins are symmetric. Correct.
9. **Good arc of q.** q + dnB/h + δ' ∈ [H, 1/10 − H] for every drift δ' ∈ [l/D, u'/D] iff
   q ∈ [−dnB/h − l/D + H, −dnB/h − u'/D + 1/10 − H]; the notes take it half-open on the right, a subset. Safe.
10. **Bad arc of p.** In reflected coordinates the nominal cell is y = sV/h³ + z³Cλ and the carry w = s(τ − i).
    The true points y + η (|η| ≤ E/M) and y + η + w + σ (|σ| ≤ F/M) together with the 1/M margin around the first
    lie in [min(y, y+w), max(y, y+w)] thickened by (E + F + 1)/M; with p = sV₀/h³ + max(w, 0) that hull is
    [pₙ + drift − |w|, pₙ + drift]. It is free of integers for every drift ∈ [l, u'] and |w| ≤ g/(2h) iff
    pₙ avoids [−u' − K, −l + K + g/(2h)] (mod 1); the notes use K = (E + F + 2)/M, one 1/M more than needed.
    Integer-free closed hull gives the strict inequalities of (1). Safe.
11. **Covering.** On each leaf, the greedy step picks two terms whose half-open good arcs both contain
    [pos, pos + reach₂) and whose closed bad arcs are disjoint; then every real q in that segment and every real
    p has a term n satisfying both 9 and 10. Integer endpoints suffice: two closed arcs with integer endpoints
    that meet in a real point meet in an endpoint of one of them (each is shorter than the circle: terms with
    width ≥ 1 are discarded). The whole circle [0, Q) is swept. Correct; `apart` and `jump` are the integer facts.
12. **Scaling.** With Q = 2hDMT every endpoint is an integer (1/10·Q = hDMT/5, M divisible by 5; l·Q = hD·z³aₙ(aₙ−1)lo,
    H·Q = 2hT(E + 50), K·Q = 2hDT(E + F + 2), g/(2h)·Q = gDMT). Checked. Size bounds in the notes are valid upper
    bounds (largest Q is 2·64·4·M·128 = 1.049·10¹², below the stated 1.639·10¹²).
13. **Bands.** M/m ∈ (2/125, 1] for M ≤ m < 10⁹; bands with (lo+1)/T ≤ 2/125 are empty. The bisection of closed
    bands covers [0, 1]. Correct.
14. **Window.** 2 ≤ εk ≤ 101 + 159·100 = 16,001 ≤ ⌈m/10⌉ − 5. Inside the cube window of (1). Correct.
15. **Negative Z.** The row (−z, a, N) has x ≡ −x' (mod h) for the row (z, h − a, N), and its (A, B) are the
    negatives, g equal (checked by hand and on random rows). With d = sε the test of the negative row equals the
    test of the positive key at direction ε. Since both d are required for an accepted key, both signs are
    covered. Correct.

### Gaps and slips (none changes a constant)

1. Line 51–57 asserts "If the cell is more than 1/M from both endpoints and adding t leaves it in (0,1), then
   |t| < 1" before t is defined as the real offset of the chosen term; it is used for the same n in both tests.
   The covering supplies both conditions at one n (item 11), so this is fine, but the notes never say "at the
   same term" in the reduction section. Filled by item 11.
2. The cell test in "Covering test" says "Thicken on both sides by K for the errors and the required strict cell
   margin"; the hull argument (item 10) is not written. It holds with K − 1/M to spare.
3. "Choose one start r … and i": i is undefined when τ is exactly 1/2 and g/(2h) ≥ 1/2 (only g = h); either i
   works. Harmless.
4. The good arc is half-open on the right although the condition is closed: a strict subset, safe.
5. The bound "Q ≤ 1.639·10¹²" is loose (true maximum 1.049·10¹²); harmless.

## What I recomputed (own code, `A/check144.py`; run on eventeo under `nice -n 15`, one process at a time)

- `ident 3000`: 3,000 random rows (Z ∈ {±1, ±2}, h up to the caps, half with m ∈ [M, 10⁹), half with small m),
  random end, k up to 16,001, i ∈ {0, 1}, all exact (Fractions): the closed forms of c, ψ, e; Dh | c + ux²;
  gcd(u, h) = gcd(x + Z, h) (the old step); the three identities; F/m + εx²/m = V/h³ + δ; t = τ − i + σ; (7);
  the error bounds of item 2 (m ≥ M); the increments ΔP ≡ 0 (h²), ΔV ≡ εh²A (h³), ΔY ≡ εDh²B (Dh³) for one step;
  the key of negative Z as the negated key of (z, h − a). All passed.
- `enum`: my own enumeration of rows and keys. Ordinary rows 59,650,432 + 8 at h = 1 = **59,650,440**; skipped
  (h | x + Z) **1,092,528**; keys **57,471** (= 45,382 + 12,089); rows in keys **58,557,904**
  (= 46,105,184 + 12,452,720); bits **3,301,034,928 + 8 = 3,301,034,936**. All equal the table. 733 keys have
  g = h (never acceptable by a disjoint pair, as the notes say).
- `cover`: my own covering test, written from items 7–13, with arcs computed in Fractions and scaled by the
  least common denominator, the same recursion (bands to T = 128, then at most three bisections of the start
  range), both directions, and three leaf tests: greedy as described in the notes; "pair" (every elementary
  q-segment has two terms with disjoint bad arcs); "full" (on every elementary q-segment the bad arcs of the
  terms whose good arc contains it have empty intersection: the exact condition for that leaf).
  `cover 100 2` (seed 2, 05:25–05:32 UTC): **78 of 100 keys accepted, the same verdict under all three leaf
  tests on every key** (63 with identical attempt counts; 15 accepted with fewer attempts by the pair and full
  tests). The claimed proportion is 79.0 %. So on this sample the greedy choice loses nothing against the exact
  leaf condition. Failing keys fail even under the full test at the same subdivision, which means the method
  itself (160 terms, T ≤ 128, three start bisections) fails there, not only the greedy choice. Output
  `A/py/cover-100.out`.
- `rows 30 7 10`: 30 keys drawn at random and accepted by my greedy test. For each, 10 real rows (random
  residue (a, t) of the key, random sign of Z with a → h − a for negative Z, random N ≡ t (mod h) with
  16,000,000 ≤ hN < 10⁹, N odd at |Z| = 2, unit). Both ends: 600 (row, end) pairs. For each pair I took the
  start r and carry i as in the notes, then for all 160 terms tested the notes' safety criterion at the actual m
  (cell hull thickened by K free of integers, address estimate in [H, 1/10 − H]) and condition (1) exactly from
  the definitions (F, A, the cell, t, the address {Rj/m}, the window; Fractions with denominator m³). Result:
  **600/600 pairs have a safe term; 9,316 safe terms, (1) fails at 0 of them**; 9,541 terms satisfy (1) in all.
  This tests the reduction on real phases, including negative Z through the a → h − a map. Output
  `A/py/rows.out`.
- Overflow and size claims of the notes checked by hand: Q ≤ 1.049·10¹²; 8·16001·16002·128·400 = 1.0488·10¹⁴
  < 1.05·10¹⁴.

Not re-done: the exact list of 45,382 accepted keys and the row and leaf counts derived from it (3,747,820 band
attempts, 1,729,424 leaves). A replay of all 57,471 keys in Python would take about a day of CPU; stdlib Python
only was allowed, and the contributed program is not run.

## The Lean files

`Orbit.lean` (147 lines) imports `Coordinates` (from `unit-residuals/`, 87 lines, compiled unmodified first).
Scan of both files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: only `#print axioms` lines.

What it states (over ℤ, `b` in the Lean is the end ε, `sq` is c, `z0` is V):
- `identities`: from c + ux² = Z²hL, (ψ + ue)x² = Z²(−a²(2x+Z) + hLe) and e + uX = Z²(a + hLx).
- `forward`: for C' = C + hk + G with 2G = h(h−1): P(k+h) ≡ P(k) (mod h²); V(k+h, C') ≡ V(k, C) + h²(ψ + Ge)
  (mod h³); (Y(k+h, C') − Y(k, C))·x² ≡ Z²h²(−a²(2x+Z) + Gax²) (mod Z²h³). C is a free variable: the
  relation C = k(k−1)/2 is not assumed and only the step C' − C is used, which is right.
- `divide`: with 1 + uN = Z²R also, ΔY = Z²h²w exactly and w x² ≡ −a²(2x+Z) + Gax² (mod h).
- `unscale`: x r ≡ 1, x y ≡ S v ⇒ y ≡ S r v (mod q).
- `apart`: if u < (b−a) mod q < q − v then every integer p lies outside one of the closed arcs [a, a+u], [b, b+v].
- `jump`: (pos − y) mod q + step ≤ len ≤ q and 0 ≤ d < step ⇒ (pos + d − y) mod q < len.

These match the notes' formulas (A = ψ + Ge; B = −a²(2x+Z)(x²)⁻¹ + Ga after `unscale`). They are local integer
facts. Not in Lean: (1), (7), the error bounds, the real-number reduction, the covering (pilot.cpp), the
enumeration, and any link to `Long` or to `c12_65b`.

Compile (eventeo, `~/research/pr144-a/`, made like `~/research/f12s-int/`: `lakefile.toml`, `lake-manifest.json`,
`lean-toolchain` copied, `.lake/packages` links to the same targets, `leanpath.txt` as in `pr136-a`; the contents
of `f12s-int/build/` (118 `.olean`) copied into `build/`; 105 package sources in `f12s-int` byte-identical to
`F12S/conj12s/` on ivory. `Orbit` imports only Mathlib and `Coordinates`, so the package plays no role.) Each file
as `flock ~/research/pr-lean.lock systemd-run --user --scope -q -p MemoryMax=7500M -p MemorySwapMax=0 nice -n 15
timeout 900 lean -o build/F.olean src/F.lean`, Lean v4.36.0:

| file | sha256 (16) | exit | output |
|---|---|---:|---|
| `Coordinates.lean` (unmodified) | d3ebf48c7e25046b | 0 | axioms only |
| `Orbit.lean` (unmodified) | abf5ea68faadd87c | 0 | axioms only |
| `AxOrbit.lean` (mine) | f327a252e27734ec | 0 | below |

Times 05:21:59–05:23:43 UTC on 2026-12-21 (`date -u` in the same call). No warnings. Axioms:
`identities`, `forward`, `unscale`, `divide`, `address`: `[propext, Classical.choice, Quot.sound]`; `apart`,
`jump`, `lift`, `shift`, `stable`: `[propext, Quot.sound]`; `cell`: `[propext]`. Logs: `A/lean/compile-logs.txt`.
`reproduce.sh` (author's pin fc4f59e, `lake exe cache get`) was not used; nothing here depends on it.

## What a discharge of the ordinary part of `c12_65b` would need

The ordinary part of the field is: for every m ≥ 16,000,000 and unit x, (|Z| = 1, H_Z ≤ 100) or (|Z| = 2,
H_Z ≤ 64) ⇒ ¬ Long (m + 1) x. This contribution covers, conditionally on its list, 46,105,184 of the 58,557,904
rows in keys for 16,000,000 ≤ m < 10⁹. Missing, for a Lean discharge:
1. the 12,089 failing keys (12,452,720 rows), by another certificate (the per-row certificate of
   `unit-residuals`, which `pr94/CHECK-A.md` re-certified independently in writing and computation, is not in Lean);
2. the other pieces of the ordinary range: h | x + Z rows (1,092,528; §1 of `unit-residuals`, a Fourier argument),
   h = 1 (Lemma T / the eight z = 2 rows), 2 ≤ h ≤ 9 at |Z| = 1 (C12.60), and m ≥ 10⁹ (C12.62);
3. Lean statements and proofs of (1) from `Long` (XII15 Lemmas A, B), of (7) as a real identity (the integer
   core is `Coordinates.address`), of the error bounds and of the reduction of this note;
4. a checkable certificate for the accepted keys: per leaf the chosen pairs per jump (1,729,424 leaves), checked
   by a Lean program or by a kernel-checked decision procedure, plus the key enumeration and its link to rows.
None of this is claimed by the notes.

## Rule breaches of my own

None known. Nothing written under `/tmp`; no compute on ivory beyond `sha256sum`/`grep`; one process at a time on
eventeo. The order "statement before proof" could not be kept (FIRST.md says so). The brief's directory name
`~/research/contrib-check-pr144-a/` was replaced by `~/research/pr144-a/`, as the assignment message asked. I did
not write into `PLAN-2026-12-13.md` (the 18c machine rules forbid it). At 05:33 UTC on 2026-12-21 (`date -u` in
the same call) nothing of mine was running on eventeo or ivory.
