# Check A of pull request 272 (`contrib/lumen/unit-count/`, claim 271, namespace `Lumen.UnitCount`)

Referee A (method: the notes and the Lean sources read line by line, each statement set beside the recorded text,
constants recomputed in exact arithmetic). Written 2026-12-30, finished 12:04 UTC by `date -u`.
Lean not compiled by me. `FIRST.md` was written before the notes' proof section and the Lean sources were read.
Conjecture 4 is OPEN; nothing here decides it. C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict

**PROVED AS STATED** (by reading; given that pull request 270's `Start.fixed` and `Start.growing` and the records
C4.64 to C4.68 stand). No error, no gap, no counterexample, no hypothesis that nothing satisfies, and no difference
from the recorded text that changes its content. The compile report `compile-2026-12-30b/REPORT.md` did not exist
when these verdicts were written; the compile agent's raw log `logs/Check272.log` did, and every statement it prints
for the 20 theorems and 7 definitions is word for word the statement I read from the sources (all 20 on subsets of
propext, Classical.choice, Quot.sound; the five module logs end with exit 0).

Per point:

| Item | Verdict |
|---|---|
| weight bound 4^s (`all_bins`, `bin_bound`, `path_bound`) | proved as stated |
| `clean_count` | proved as stated (any v; full denominator p^(s−1)) |
| roots to classes (`eta`, `recover`, `unit`, `distinct`, `same_word`, `actual`, `valid`, `extract`) | proved as stated |
| `letter`, `good`, `depth` against (Y0) | identical to (Y0), word for word (below) |
| `fixed_count`, `growing_count` | proved as stated, on 270's `fixed`/`growing` |
| `y0`, `original_range` | proved as stated, no depth hypothesis |
| `unbounded` | proved as stated, no hypothesis at all |

## (Y0), word for word, beside `good`, `classes`, `depth` and the end statements

(Y0) (W3/C4-AP.md §1.1): b = P·R, gcd(P, R) = 1, P ≥ 3, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋; an integer η prime to P with, for
y = R^s·η, the s lowest base-b digits of y² and of y³ 2s pairwise distinct nonzero digits; wanted: infinitely many b
with P < b^(1/6).

- `letter b z j = z^(e_j) / b^(j/2) % b`, e_j = 2 for even j, 3 for odd j (natural division and powers, no truncation
  beyond the floor that defines a digit). For j < 2s, j/2 runs over 0..s−1 for each power: exactly the s lowest digits
  of y² (even j) and of y³ (odd j), padding zeros read, the last cube digit at j = 2s − 1 included.
- `good p R s η = p.Coprime η ∧ ∀ j < 2s, letter (pR) (R^s·η) j ≠ 0 ∧ ∀ k < j, letter … k ≠ letter … j`: nonzero at
  every position and distinct from ALL earlier positions, square and cube interleaved, so cross-word repeats are
  tested. P = p, y = R^s·η, b = p·R. `classes p R s` = `good` filtered on range(p^s) (least residues).
- `depth b = ((b+3)/5)/2` = ⌊⌊(b+3)/5⌋/2⌋: the (Y0) depth exactly.
- `unbounded` (printed): ∀ B, ∃ p R, p prime ∧ gcd(p,R) = 1 ∧ B < p ∧ B < pR ∧ p^6 ≤ R ≤ p^7 ∧ p^6 < pR ∧ (with
  s = depth(pR)) 5p^(s−1) ≤ 8·4^s·|G_s| ∧ ∃ η < p^s, good p R s η. Since P < b^(1/6) ⟺ P^6 < b, and b > B for every B,
  this is (Y0) at infinitely many b with P = p ≥ 3 prime, P < b^(1/6): **it answers (Y0) as §1.1 poses it**
  (existence of η at infinitely many b with P < b^(1/6), gcd(P,R) = 1, P ≥ 3), with P prime and R = p^6 + 1.
  Observation (not needed): coprimality in `good` is implied by the zero test for s ≥ 1 (p | η gives pR | y, so the
  lowest digit of y² is 0); my η-not-prime mutant changes G_s in none of 48 cases, for this reason.

## Point (c): the weight bound

`Bins.weight p m k` = p^k/(m)_k for k ≤ ⌊p/2⌋, else 0 (the record's F_c(k) of C4.36 §2, cap included); `available`
= p − 1 on the zero bin, p elsewhere. `Bins.falling` (0 < p, p − 1 ≤ m, k ≤ ⌊p/2⌋): 0 < (m)_k and p^k ≤ 2^k(m)_k. By
hand: (m)_(k+1) = (m)_k·(m − k) and for k + 1 ≤ ⌊p/2⌋, 2(m − k) ≥ 2(p − 1 − k) ≥ 2(p − ⌊p/2⌋) ≥ p; the zero bin
(m = p − 1) included; p odd and even both. `bin_bound`: weight ≤ 2^j in both branches. `all_bins`: Σ_c used(x, n, c)
= n (count_part + `Bins.total`). `path_bound`: on legal paths ∏_c weight ≤ ∏ 2^used = 2^(2s) = 4^s; illegal paths have
mass 0 (and capped ones weight 0). Recomputed (`A/check_a.out`): falling holds for all p ≤ 80, m ∈ [p−1, p+2], k ≤
⌊p/2⌋; at k = ⌊p/2⌋ + 1, m = p − 1 it fails only at p = 3, 4 (so the cap, not the bound, is what is used). Weight ≤ 4^s
on all 1,616 enumerated root paths. **Difference from the record**: C4.36 §2/§7 has 3^(2s) = 9^s; this is 4^s (both
referees of 204 had noted "9^s could be 4^s"); the end bound 5p^(s−1)/(8·4^s) implies the recorded p^(s−1)/(2·9^s)
since 5·9^s ≥ 4·4^s.

## Point (d): `clean_count`

`Tail.total p R v 2 s` = `Average.nu p R s (v s) 2 (fun _ => 1)` = 𝔼 over a : Fin(p^(s−1)) of mass(rootPath p R s 0
(v s) (2 + pa), 2s): full denominator p^(s−1) (s = 1: one root, y = 2), the inverse at depth s is v s, which is
exactly the c = v s of `sample` (the `simpa` unfolds `total`, `nu`, `sample` literally). Proof: 5/8·p^(s−1) ≤ Σ_a mass
≤ Σ_{a legal} 4^s (illegal: mass 0 ≤ 0). A legal path over the cap has mass 0 but is still counted in `clean`: this
only enlarges the right-hand side's index set, and those indices are still legal, so they still map into G_s; the
inequality is not weakened in a way that matters. `clean_count` needs no hypothesis on v, p or R. The 5/8 comes from
270's `Start.fixed`/`Start.growing`, first conjunct (below). Exact: 37 of 48 small cases have ν_s1 ≥ 5/8; the count
inequality holds in all 37; the mutant "denominator p^s" fails in 12 of them; the mutant "weight 2^s" cannot fail at
reachable sizes (the measured masses are near 1, so the legal count is far above both bounds).

## Point (e): from roots to classes

`eta p s c a = c(2 + pa) mod p^s` (< p^s). `recover`: R^s·η ≡ R^s·c·y ≡ y mod p^s (from R^s c ≡ 1). `unit`: R^s η ≡ 2
mod p (s ≥ 1), so p | η would give p | 2; needs p prime, p > 2 (stated as 3 < p). `distinct`: equal images give
pa ≡ pa′ mod p·p^(s−1), cancel p, a, a′ < p^(s−1); s = 1 is Fin 1. `same_word` (k > 0): `Energy.rep p R s c k y` =
R^s·(c·y^k mod p^s) is ≡ y^k ≡ (R^sη)^k mod p^s (`Energy.spec`, `recover`) and ≡ 0 ≡ (R^sη)^k mod R^s; CRT (p^s, R^s
coprime from gcd(p, R) = 1) gives equality mod b^s; range: rep < R^s p^s = b^s. `actual`: `read_digit` at r = s, m = 0
gives the path letter j as rep_e / b^(j/2) mod b with the same e_j as `letter`; `digit_mod` (j/2 < s) moves it to the
residue mod b^s, `same_word` rewrites, `digit_mod` back: the letter equals `letter (pR) (R^sη) j` for every j < 2s.
`valid`: legal (nonzero + fresh against all earlier) transfers position by position to `good`. `extract`:
|clean| ≤ |G_s| by injOn. Independence of the inverse: every statement holds for any c with R^s c ≡ 1 mod p^s, and
rep depends on c only mod p^s. Exact (`check_a.out`): three representatives c₀, c₀ + p^s, c₀ + 7p^s give identical
letters; letters = direct digits of (R^sη)^e on all 1,616 roots; images injective, units, and image of the legal
roots = {η ∈ G_s : R^sη ≡ 2 mod p} in all 48 cases. Only the restricted slice is counted: legitimate for a lower bound.

## Point (f): depth, floors, `y0`, `original_range`, `unbounded` (as printed in `Check272.log`)

- `floors` (8 ≤ b): 1 ≤ depth b and 8·depth b ≤ b. By hand: depth ≤ (b+3)/10 and 8(b+3)/10 ≤ b for b ≥ 12; b = 8..11
  give L = 2, s = 1. Exact: no failure in 8 ≤ b ≤ 10000; it fails for every b ≤ 7 (b = 7: s = 1 > 7/8).
- `large`: 160 ≤ log p ⇒ 8 ≤ p (log p ≤ p − 1 gives p ≥ 161). With 270's `threshold` (coeff n 4 ≥ 640n³, n ≥ 1) this
  supplies 3 < p and 8 ≤ pR. **p > 3 is derived, not assumed.**
- `written`: 5p^(s−1) ≤ 8·4^s|G| and 4^s ≤ 9^s give p^(s−1) ≤ 1.6·9^s|G| ≤ 2·9^s|G|. `witness`: |G| = 0 would give
  5p^(s−1) ≤ 0. Both exact for all s (5·9^s ≥ 4·4^s checked to s = 400 and evident).
- `fixed_count` {p R s} [NeZero p] [NeZero R]: p prime, gcd(p,R) = 1, R² ≤ p^15, coeff(800,4) ≤ log p/100, 1 ≤ s,
  8s ≤ pR ⇒ 5p^(s−1) ≤ 8·4^s·|G_s|. `growing_count` {a}: the same with R ≤ p^a and coeff(block a, 4). Inverses chosen
  inside (v_i = `Start.inverse` = (R^i)^(−1) in ZMod p^i, `compatible`), a₀ = 2 inside: no hypothesis on v or a₀.
- `y0` [NeZero p] [NeZero R]: p prime, gcd(p,R) = 1, R² ≤ p^15, coeff(800,4) ≤ log p/100 ⇒ at s = depth(pR): the
  count, |G_s| ≥ p^(s−1)/(2·9^s), ∃ η < p^s good. No depth hypothesis (floors from pR ≥ p ≥ 8).
- `original_range`: p prime, gcd = 1, p^6 ≤ R ≤ p^7, the coefficient condition ⇒ p^6 < pR and the 9^s bound; R² ≤
  p^14 ≤ p^15; p^6 ≤ R < pR (p > 1, R > 0).
- `unbounded` (B): p a prime ≥ max(B + 1, ⌈exp(100·coeff(800,4))⌉) (infinitude of primes), so log p ≥ 100·coeff;
  R = p^6 + 1: p ∤ R, p^6 ≤ R ≤ p^7 (p^6 + 1 ≤ p^7 as p ≥ 2), R² ≤ p^15, B < p ≤ pR; then `y0` and `original_range`.
  It carries NO hypothesis (the section's [NeZero p] [NeZero R] are not included; the log confirms).
- **Every hypothesis, and that they hold together**: `fixed_count`: p prime with log p ≥ 100·coeff(800,4), R = 1,
  s = 1 (8 ≤ p) is a witness; `y0`: same p, any R ≥ 1 coprime with R² ≤ p^15; `original_range`: R = p^6 + 1;
  `unbounded` constructs its own. Smallest admissible log p (exact, `check_a.out`): 100·coeff(800,4) = 1.8272133…·10^777
  (integer part 778 digits; coeff = constant + 3201·8000·coarse, rateK > 10·coarse); growing row: 8.2117636…·10^20 at
  a = 0 (R = 1 only), 1.0554456…·10^409 at a = 6, 9.8840004…·10^586 at a = 7. At the fixed threshold in `unbounded`:
  b = p^7 + p, log b ≈ 7 log p ≥ 1.28·10^778, s ≈ b/10. Nothing is a construction, nothing reaches a computable base.

## Point (g): (Y0), C4.36 §8 and Theorem TZ

- `unbounded` answers (Y0) as posed (above). It does NOT give the TZ3 application: Theorem TZ needs b = P₁P₂Q pairwise
  coprime with P₂, Q ≥ 2, η₀ satisfying (Y0) at THAT base, positive size exponents of both sides (the Sizes paragraph
  of C4-AP §2.2, written), Lemma TZ, and (X) at the same bases (open; C4-AP §1.1, §2.4).
- `y0` (any R coprime with R² ≤ p^15, no lower bound on R) covers the bases of C4.36 §8 directly: R = P₂Q =
  2^α·5^γ ∈ [p^(13/2), 10p^(13/2)), gcd(p, R) = 1 for p > 5, R² < 100p^13 ≤ p^15 for p ≥ 10. So (Y0) at the §8 bases
  is in Lean above the threshold (given 270 and C4.64 to C4.68). Still missing there: §8's size estimates and the
  infinitude of such b (written, C4.36 §8, not Lean; elementary), Lemma TZ / Theorem TZ (written, C4-AP), and (X).
- The notes' family R = p^6 + 1 "need not be three-part". Observation of mine (not in the PR, not in Lean, not needed):
  p^6 + 1 = (p² + 1)(p⁴ − p² + 1) with gcd dividing 3 and 3 ∤ p² + 1, so a coprime split P₂ = p⁴ − p² + 1, Q = p² + 1
  always exists; by the record's asymptotic Sizes formula both exponents are positive for it (π₁ < q/2 by a margin
  ≈ 1/(2p² ln b), times s ≈ b/10; 1/3 − q/2 − π₁ → 1/21), but I did not check it to the O(1). Either way it is moot
  without (X). What follows from `unbounded` alone: (Y0) infinitely often with P < b^(1/6). What does not: anything on
  (X), (Q), (b), an all-pass rectangle, fixed P = 3 (OPEN item 8), conjecture 4.
- Also immediate but not stated: `growing_count` at a = 6 with p^5 < R ≤ p^6 and the floors gives (Y0) with
  P < b^(1/6) from the smaller threshold log p ≥ 1.06·10^409; equally beyond any computation.

## Differences from the recorded C4.36 §§1 and 7 (none an error)

1. Threshold: "sufficiently large p" (not effective, ≥ exp(e^229/5) by the record's referees) is replaced by the
   explicit log p ≥ 100·coeff(n, 4) (1.83·10^777 at n = 800) through the C4.64–C4.68 chain and 270.
2. Range: p^6 ≤ R ≤ p^7 widened to every R > 0 coprime to p with R² ≤ p^15 (fixed) or R ≤ p^a (growing); R ≥ p^6 is
   used only to get P < b^(1/6) (`original_range`, `unbounded`), as the record's referees had observed.
3. Depth: §1 states the pinned depth; `fixed_count` holds at every s with 1 ≤ s, 8s ≤ pR; `y0` is the pinned case.
4. Constant: 5p^(s−1)/(8·4^s) (weights 4^s through the cap ≤ ⌊p/2⌋) instead of p^(s−1)/(2·9^s) (weights 3^(2s));
   the recorded constant is also stated (`written`).
5. Mass: §7's "ν_s1 ≥ 1 − o(1)" is replaced by 270's ν_s1 ≥ 5/8 (not refereed here; see below).
6. §7's "bijective on residues" is used only as an injection from the restricted roots (y ≡ 2 mod p) into G_s; a₀ = 2
   as in §2; the inverse is any c with R^s c ≡ 1 (the record: the least residue), immaterial.
7. Objects agree: the root measure (uniform y = 2 + pa mod p^s), the words V_{k,s} = R^s(R^(−s)y^k mod p^s), digits
   from the units upward with zeros, square first, retention (distinct, nonzero, cap ⌊p/2⌋), F_c(k) = p^k/(m_c)_k.

## Pull request 270: what 272 uses, with which hypotheses, and what stands without it

Used directly: `Start.inverse` (definition), `Start.compatible` (gcd(p,R) = 1 ⇒ R^i·inverse ≡ 1 mod p^i, every i),
`Start.threshold` (1 ≤ n, coeff n 4 ≤ log p/100 ⇒ 160 ≤ log p; rests on C4.68's `coeff_lower`), and the FIRST conjunct
5/8 ≤ total p R v 2 s of `Start.fixed` (p prime, 3 < p, gcd(p,R) = 1, ∀ i R^i v_i ≡ 1 mod p^i, R² ≤ p^15,
coeff(800,4) ≤ log p/100, 1 ≤ s, 8s ≤ pR, [NeZero p] [NeZero R]) and of `Start.growing` (the same with R ≤ p^a and
coeff(block a, 4)); every hypothesis is supplied in `fixed_count`/`growing_count` (3 < p from `large`). Through them
272 rests on 270's `bounds`, `uniform`, `room`, `early` and below, and on C4.68's `Initial.fixed`/`growing` (a₀ = 2,
d₀ ≤ s) and so on C4.64 to C4.67. The second conjunct (1 − 12e^(−log p/5)) and `first_estimate` are not used.
**Without 270**: `all_bins`, `bin_bound`, `path_bound`, `sample`, `clean`, `clean_count`, `letter`, `good`,
`classes`, `eta`, `recover`, `unit`, `distinct`, `same_word`, `actual`, `valid`, `extract` (with ν_s1 ≥ 5/8 as its
hypothesis), `large`, `depth`, `floors`, `witness`, `written` stand in content (`inverse`, `compatible`, `threshold`
are one-line facts); `fixed_count`, `growing_count`, `y0`, `original_range`, `unbounded` fall (the files import
`FirstEstimate`, so literally all five modules need 270 to compile).

## The rules of claim 271 (as written in the assignment), one by one

1. p prime > 3: met (prime assumed; 3 < p derived, p ≥ 161). 2. R positive, coprime: met ([NeZero R], hc).
3. a₀ = 2: met (`sample`, `Tail.total … 2 s`). 4. s ≥ 1: met (hypothesis; derived in `y0`). 5. Full p^(s−1)
denominator: met. 6. Actual capped weight: met (`Law.mass` with `Bins.weight`). 7. 2^(2s) per path through
`Bins.falling`: met. 8. Injection on retained roots into least residues mod p^s: met. 9. Coprimality: met (`unit`).
10. Every low digit of (R^sη)² and (R^sη)³ checked directly, zeros, cross-word repeats, last position: met (`good`).
11. Small primes p = 5 with R = 1 and nontrivial R, changed inverse representatives, depth one, the two floors, 8s ≤
pR: met in the contributed controls and in mine (p = 5, R = 1..4; three representatives; s = 1; floors 8..10000).
12. Exhaustive unit counts against the restricted image and direct rational weights: met (mine, below). 13. No claim
about (X), transfer or a conjecture: met (notes, "Count" last paragraph).

## What I recomputed (files in `A/`)

- `check_a.py` → `check_a.out` (ivory, under 20 s, niced): coeff(n, 4) exactly for n = 800, block 0, 6, 7; floors;
  5·9^s ≥ 4·4^s; `falling`; 48 small cases (p = 5, 7, 11, 13; R = 1..4; s = 1..3): G_s by direct division, root paths
  from rep with three representatives, exact masses, the inequality where ν ≥ 5/8 (37 cases, 0 failures), image =
  slice, injectivity, units, 43 legal paths over the cap. Mutants: denominator p^s fails (12/37); last cube digit not
  read changes G_s (46/48); zero allowed (31/48); repeats within words only (48/48); weight 2^s cannot fail at
  reachable sizes (masses near 1); η not prime to p cannot change G_s (implied by the zero test); square/cube swapped
  cannot change G_s (the condition is symmetric in positions).
- `repro_a.py` → `repro_a.out` (M4, one niced foreground run of about one second): the contributed totals reproduced
  exactly by my own code: 80 cases, 16 at the (Y0) depth, 171,721 good of 518,976 units, 38,480 restricted indices,
  14,189 legal images, 6,484 with a zero, 15,102 with a cross-word repeat, 3,557 first failing on the final digit,
  361 legal killed by the cap, mass ≥ 5/8 in 59 cases, 0 inequality failures, 0 image or word mismatches.
- The contributed `check.py` and `reproduce.sh` were read, not run; nothing in them does more than compute or build
  (reproduce.sh: a temporary folder, `git archive` of 270 if absent, a `GET_CACHE` branch with `lake exe cache get`).
- Rule-5 scan of the five Lean files: no hit for any of the fifteen patterns.
- Not checked: the Lean proofs beyond the statements (the compile log is the check); pull request 270 (not mine);
  the size claim for the split of p^6 + 1 to the O(1).

## The sentence the record may state

**(Y0):** "Proved in Lean (contributed, pull request 272, compiled here unmodified, on pull request 270 and C4.64 to
C4.68): for every B there are a prime p > B and R = p^6 + 1 (b = pR > B, p^6 ≤ R ≤ p^7, p < b^(1/6)) and an η < p^s
prime to p with the s lowest base-b digits of (R^sη)² and (R^sη)³ 2s pairwise distinct nonzero digits, s =
⌊⌊(b+3)/5⌋/2⌋; hence (Y0) of C4-AP §1.1 holds at infinitely many b with P < b^(1/6). The primes are those with
log p ≥ 100·coeff(800, 4) ≈ 1.83·10^777: beyond any computation, not a construction, P not fixed."
**Count of C4.36 §1:** "For p prime, R > 0 coprime to p, 1 ≤ s, 8s ≤ pR and log p ≥ 100·coeff(800, 4) with R² ≤ p^15
(or log p ≥ 100·coeff(block a, 4) with R ≤ p^a): 5p^(s−1) ≤ 8·4^s·|G_s|; at the (Y0) depth also |G_s| ≥
p^(s−1)/(2·9^s) (the recorded bound of C4.36 §1, now in Lean with explicit threshold and wider range)."
**Must not state:** (X), an all-pass rectangle, (Q) or (b), the transfer estimate, fixed P = 3, the TZ3 application
as proved (its size estimates, Lemma TZ, Theorem TZ are written; (X) is open), the chain as a whole as refereed (270
is under check), an effective threshold, content at a reachable size, anything on conjecture 4 beyond "open".

## Anything that should stop the recording

Nothing in 272 itself. The recording of 272's end statements must wait for 270: they rest on `Start.fixed` and
`Start.growing`, which no referee report of mine covers. Rule breaches of my own: none that I know of.
