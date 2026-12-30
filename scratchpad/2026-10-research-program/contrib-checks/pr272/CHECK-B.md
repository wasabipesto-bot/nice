# Check B of pull request 272 (`contrib/lumen/unit-count/`, claim 271, namespace `Lumen.UnitCount`), 2026-12-30

Referee B: rebuilt from the recorded definitions with programs of my own (exact integers and fractions), mutants,
and a reading of the five Lean modules as statements. **Lean not compiled by me.** The compile report of this batch
(`contrib-checks/compile-2026-12-30b/REPORT.md`) did not exist when these verdicts were written (the folder held only
`eventeo/` and `logs/`): no comparison with it is made. `FIRST.md` (in `B/`) was written from the record before the
contributed notes or Lean were opened; every expectation in it was met (weight 4^s, the 5/8 → 5p^(s−1)/(8·4^s) passage,
the map η = v_s·y mod p^s and its image, the floors from b ≥ 8). Conjecture 4 is OPEN; nothing here decides it.

## Verdict

**PROVED AS STATED, at the level of statements** (given a clean compile, and given that pull request 270 and
C4.66 to C4.68 stand): no error, no gap, no counterexample, no hypothesis that nothing satisfies, no difference
between a Lean definition and the recorded text it replaces. Every named statement holds on every case computed
(96 cases, below). The end statements rest entirely on `Start.fixed` / `Start.growing` of pull request 270 (not
refereed by me) for the mass ν_s1 ≥ 5/8; without 270, the passage mass → classes stands as a conditional
statement (`extract`), the end statements fall.

## (a), (b) The definitions beside (Y0), word for word

(Y0) (C4-AP §1.1): "Let b = P·R with gcd(P, R) = 1, P ≥ 3, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋. Is there an integer η prime to
P such that, with y = R^s·η, the s lowest base-b digits of y² and the s lowest base-b digits of y³ are 2s pairwise
distinct nonzero digits? Wanted: infinitely many b with P < b^(1/6) (e.g. P = 3, b = 3R, 3 ∤ R)."

- `letter b z j` = `z^(if j%2=0 then 2 else 3) / b^(j/2) % b` = (⌊z^e / b^⌊j/2⌋⌋) mod b, e = 2 for even j, 3 for
  odd j: digit ⌊j/2⌋ of z^e, padding zeros read (natural division is the floor; no truncation beyond it).
- `good p R s η` = p ⊥ η ∧ ∀ j < 2s, letter(pR, R^s·η, j) ≠ 0 ∧ ∀ k < j, letter k ≠ letter j: every one of the 2s
  positions against zero and against ALL earlier positions (cross-word pairs and the last cube digit j = 2s − 1
  included). This is (Y0)'s condition exactly, with P = p, y = R^s·η.
- `classes p R s` = {η < p^s : good}: classes mod p^s (the low digits of (R^sη)^e depend on η mod p^s only, since
  (R^sη)^e mod b^s = R^s·(R^(s(e−1))η^e mod p^s)).
- `depth b` = `((b+3)/5)/2` = ⌊⌊(b+3)/5⌋/2⌋: (Y0)'s s exactly.
- Observation (not an error): the conjunct p ⊥ η is implied by the digit test for s ≥ 1: if p | η then
  (R^sη)² ≡ 0 mod p and mod R, so its units digit (j = 0) is 0. So that mutant cannot fail (below).

## (c) The weight bound 4^s: SOUND (`all_bins`, `bin_bound`, `path_bound`)

Recorded objects read: `Bins.weight p m k` = p^k/(m)_k if k ≤ ⌊p/2⌋, else 0; `available` = p − 1 on bin 0, p
otherwise; `Law.mass d n` = [legal d n]·∏_c weight(p, available c, used d n c); `used` counts letters by offset
(letter mod R). By hand, `Bins.falling` (p > 0, m ≥ p − 1, k ≤ ⌊p/2⌋ ⇒ (m)_k > 0 and p^k ≤ 2^k(m)_k): induction, the
step needs p ≤ 2(m − k) for k ≤ ⌊p/2⌋ − 1, and m − k ≥ p − ⌊p/2⌋ ≥ p/2 (zero bin m = p − 1 included). The bin counts
sum to 2s (`Bins.total` through `count_part`), so mass ≤ ∏ 2^(k_c) = 4^s on every path, 0 on illegal and on capped
paths. Checked: `falling` for every 1 ≤ p ≤ 300, m ∈ {p − 1, p, p + 5}, k ≤ ⌊p/2⌋: 0 failures; the zero-bin factor at
k = ⌊p/2⌋ is 25/12, 343/120, 161051/30240, 4826809/665280 at p = 5, 7, 11, 13 (against 2^k = 4, 8, 32, 64). The
record's 3^(2s) = 9^s is improved to 4^s, as both referees of C4.36 observed it could be.

## (d) From mass to roots: SOUND (`sample`, `clean`, `clean_count`)

`sample p R s c a` = `rootPath p R s 0 c (2 + p·a)`, a < p^(s−1); `Average.nu p R j c a₀ f` = 𝔼_(a < p^(j−1)) of
mass(rootPath p R j 0 c (a₀ + pa), 2j)·f, and `Tail.total p R v a₀ i` = nu p R i (v i) a₀ 1. So at a₀ = 2 the path of
`Tail.total` at depth s is `sample` with c = v s: same root, same inverse, same 2s letters, the full denominator
p^(s−1) (`expect_eq_sum_div_card`, card = p^(s−1)). Then p^(s−1)·5/8 ≤ Σ_a mass ≤ 4^s·#{legal a}: a legal path over
the cap has mass 0 but is counted, harmless because the conclusion only needs legality (the cap is not part of
`good`), and it only weakens a lower bound. Exact: on every case and every inverse representative, Σ mass ≤
4^s·#retained ≤ 4^s·#clean (0 failures).

## (e) From roots to classes: SOUND (`eta`, `recover`, `unit`, `distinct`, `same_word`, `actual`, `valid`, `extract`)

η(a) = c·(2 + pa) mod p^s; R^s·c ≡ 1 mod p^s gives R^s·η ≡ 2 + pa (mod p^s) (`recover`), hence ≡ 2 mod p and
p ∤ η for p > 2 (`unit`; 3 < p is supplied by `large`). Injective: 2 + pa ≡ 2 + pa′ mod p·p^(s−1) cancels to
a ≡ a′ mod p^(s−1), and a, a′ < p^(s−1) (`distinct`; s = 1: p^0 = 1, one root). `same_word`: `Energy.rep p R s c e y`
= R^s·(c·y^e mod p^s) ≡ y^e mod p^s (`Energy.spec`) and ≡ 0 mod R^s; (R^sη)^e ≡ y^e mod p^s and ≡ 0 mod R^s (e > 0);
CRT (p^s ⊥ R^s) gives equality mod b^s; the representative lies in [0, b^s), and `digit_mod` reduces both to the
same digit for ⌊j/2⌋ < s. `actual`: `read_digit` (r = s, m = 0) makes path letter j = rep(e_j)/b^⌊j/2⌋ mod b with
e_j = 2 for even j: equal to `letter`. Independent of the representative c (any c with R^s·c ≡ 1 mod p^s). `valid`:
legal ⇒ η ∈ classes; `extract`: injOn ⇒ #clean ≤ #classes, so 5p^(s−1) ≤ 8·4^s·|G_s| given mass ≥ 5/8 and one
inverse at depth s. Exact (three representatives v, v + p^s, v + 7p^s): the path letters equal the digits of the
two actual powers on every root (0 mismatches); the image is exactly the units with R^s·η ≡ 2 mod p; the legal
images are exactly G_s in that slice; image and words identical for the three representatives; injective; units.

## (f) The depth and the end statements (read as Lean states them; not compiled by me)

- `floors`: b ≥ 8 ⇒ 1 ≤ depth b and 8·depth b ≤ b. Checked for every 8 ≤ b ≤ 10000 (0 failures); b = 7 gives s = 1,
  8 > 7, and b ≤ 6 gives s = 0, so 8 is the exact boundary.
- `large`: 160 ≤ log p ⇒ 8 ≤ p (log p ≤ p − 1). `Start.threshold` (270, from `Initial.coeff_lower` of C4.68,
  coeff n 4 ≥ 640n³) gives 160 ≤ log p from coeff ≤ log p/100 and n ≥ 1 (n = 800; block a ≥ 10).
- `witness`: 5p^(s−1) ≤ 8·4^s·|G_s| with p > 0 forces |G_s| > 0. `written`: 4^s ≤ 9^s gives p^(s−1) ≤ |G_s|·2·9^s
  (5/(8·4^s) ≥ 1/(2·9^s) ⇔ 10·9^s ≥ 8·4^s).
- `fixed_count` {p R s} [NeZero p] [NeZero R]: p prime, p ⊥ R, R² ≤ p^15, coeff(800, 4) ≤ log p/100, 1 ≤ s,
  8s ≤ pR ⇒ 5p^(s−1) ≤ 8·4^s·|G_s|. `growing_count` {a}: the same with R ≤ p^a and coeff(block a, 4). The inverses
  are constructed (`Start.inverse`, `Start.compatible`), not assumed.
- `y0` [NeZero p] [NeZero R]: p prime, p ⊥ R, R² ≤ p^15, coeff(800, 4) ≤ log p/100 ⇒ at s = depth(pR): the count,
  p^(s−1)/(2·9^s) ≤ |G_s| (real), and ∃ η < p^s, good. No depth hypothesis: b = pR ≥ p ≥ 8 feeds `floors`.
- `original_range`: p prime, p ⊥ R, p^6 ≤ R ≤ p^7, the coefficient condition ⇒ p^6 < pR and the real bound at
  s = depth(pR) (R² ≤ p^14 ≤ p^15).
- `unbounded` (B : ℕ), NO hypotheses: ∃ p R, p prime, p ⊥ R, B < p, B < pR, p^6 ≤ R ≤ p^7, p^6 < pR, and at
  s = depth(pR) the count and a good η < p^s. Proof: a prime p ≥ max(B + 1, ⌈exp(100·coeff 800 4)⌉), R = p^6 + 1
  (coprime: p | p^6 + 1 ⇒ p | 1; p^6 + 1 ≤ p^7 as p ≥ 2).
- **Can the hypotheses hold together:** yes; `unbounded` itself exhibits them in Lean (a prime beyond
  exp(100·coeff 800 4), R = p^6 + 1). In formulas: R = 1, any prime p with log p ≥ 100·coeff(800, 4), 1 ≤ s ≤ p/8.

## (g) (Y0)

`unbounded` answers (Y0) as C4-AP §1.1 poses it: P = p prime ≥ 3, gcd(P, R) = 1, an η prime to P with the digit
condition at (Y0)'s exact depth, and p^6 < b, i.e. P < b^(1/6); since b > B for every B, at infinitely many b. It
does not give the example "P = 3" nor any fixed P (p > exp(100·coeff) grows with B).

For C4.36 §8 and Theorem TZ: `y0` takes EVERY R prime to p with R² ≤ p^15 and no lower bound on R. §8's bases
(P₁ = p, P₂ the first power of 2 ≥ p^4, Q the first power of 5 ≥ p^(5/2), R = P₂Q < 10·p^(13/2)) have R² < 100p^13
≤ p^15 for p ≥ 10 and p ⊥ R for p ∉ {2, 5}: so `y0` applied with that R gives (Y0) at §8's three-part bases for
every prime p past the threshold (one application of `y0`, by hand; no Lean statement names these bases). What
Theorem TZ needs beyond it is written, not Lean: Lemma TZ (a)–(e) and the size estimates of C4-AP §2.2 and C4.36 §8
(the exponents s/30, s/60 of the unfiltered families), and **(X), which is open**; so no all-pass rectangle follows.
The family R = p^6 + 1 of `unbounded`: p^6 + 1 = (p² + 1)(p⁴ − p² + 1) has 2-adic valuation 1 and an odd part > 1, so
b admits splits into three pairwise coprime parts, but nothing makes a split meet the TZ3 size conditions
(π₁ ≈ 1/7 needs a Q with q = log_b Q in (2/7, 8/21)); so `unbounded` itself gives (Y0) only, not TZ3 bases. The
notes say so.

## (h) Sizes

Smallest admissible log p: 100·coeff(800, 4) ≈ 1.827·10^777 (C4.68 (ii), not recomputed by me); growing row a = 0:
≈ 8.21·10^20. There b = pR ≥ p, s ≈ b/10, i.e. s ≈ e^(1.8·10^777)/10 at R = 1 and log b ≈ 7·1.83·10^777 in
`unbounded`. Nothing here is a construction, an effective threshold, or content at a size a computation can hold;
all computed cases (p ≤ 23) are far below the hypotheses and test the extraction only.

## (j) My programs (`B/count_b.py`, output `B/count_b.out`; run on the M4, 11 s, one process)

Written from C4.36 §2 and (Y0), not from `check.py`. 96 cases: the contributed grid p ∈ {5, 7, 11, 13, 17},
R ∈ {1, …, 4}, s ∈ {1, …, 4} (80 cases, 16 at (Y0) depth) and 16 further cases at (Y0) depth (p ∈ {5, 7, 11, 13,
19, 23}, R ≤ 12 prime to p, p^s ≤ 400,000; b from 19 to 60, s up to 6). Per case: G_s by direct division of the two
actual powers for every η < p^s; every root a < p^(s−1) with three inverse representatives; exact weights;
ν_s1 as a fraction. **No failure of any statement on any case**: weight ≤ 4^s; injectivity; image = the slice;
legal images = G_s ∩ slice; representative independence; Σ mass ≤ 4^s·#retained; and, in all 59 + 15 cases with
ν_s1 ≥ 5/8 (three representatives each), 5p^(s−1) ≤ 8·4^s·#clean ≤ 8·4^s·|G_s| and p^(s−1)/(2·9^s) ≤ |G_s|. The
largest path weight is at most 0.53·4^s (p = 5, s = 1: 25/12), so the bound has room at these sizes. Margin
example at (Y0) depth: p = 23, R = 2, s = 4: ν = 1.2480, |G_4| = 117,466 of 267,674 units, 5,248 legal roots of
12,167.

**Mutants** (each counted per case):
- Denominator p^s in the conclusion (5p^s ≤ 8·4^s·#clean): FAILS in 16 of 59 grid cases and 2 of 15 further ones.
  (Normalising the mass by p^s while keeping p^(s−1) in the conclusion only weakens the hypothesis' use: cannot fail.)
- Weight bound 2^s: the per-path bound FAILS (p = 5, s = 1, R = 1…4: weight 25/12 > 2); the count with 2^s in
  place of 4^s does not fail on any reachable case: the true weights are about e^(O(s²/p)), far below 2^s here.
- Last cube digit not read: the class set differs in 76 of 80 grid cases and all 16 further ones; 3,557 grid paths
  first fail on the final digit.
- Zero allowed: differs in 57 of 80 (6,484 grid paths with a zero). Repeats inside each word only: differs in 79
  of 80 (15,102 grid paths with a cross-word repeat).
- η not required prime to p: CANNOT fail, for any p, R and s ≥ 1 (proof in (a): p | η forces the units digit of
  (R^sη)² to be 0).
- Square and cube positions swapped: FAILS `actual` (position identity) on every case; cannot change G_s,
  legality or the weight, which are properties of the set of 2s letters and of the bin counts (only the order
  in which a path is killed changes).

## (k) The contributed `check.py` (read, not run) and `reproduce.sh` (read, not run)

Reproduced exactly by my program: 171,721 good classes of 518,976 units (= 4·Σ(p⁴ − 1)); 38,480 restricted indices
(= 4·Σ(p⁴ − 1)/(p − 1)) with 14,189 legal images; 6,484 paths with a zero; 15,102 with a cross-word repeat; 3,557
first failing on the final digit (its convention: legal without the last letter, illegal with it); 361 legal paths
killed by the cap; mass ≥ 5/8 in 59 cases; 16 cases at (Y0) depth; the floors on 8 ≤ b ≤ 10000. `check.py` asserts
1 ≤ w ≤ 4^s and the same set identities; it reads the words with representatives c + (j + 1)p^s (changed
inverses), as I do. `reproduce.sh`: builds into `mktemp -d`, reads 270 by `git archive` only if the folder is
absent, offers `lake exe cache get` under `GET_CACHE=1`; nothing beyond compiling and printing. Lean scan of the
five modules (rule 5 keywords): no hits; 20 theorems (5 + 4 + 5 + 1 + 5) and 7 definitions, as the notes say.

## Use of pull request 270 (not refereed by me)

Used: `Start.fixed` and `Start.growing` (MassRange: p prime, 3 < p, p ⊥ R, inverses at every index, R² ≤ p^15 with
coeff(800, 4) ≤ log p/100, or R ≤ p^a with coeff(block a, 4); 1 ≤ s; 8s ≤ pR ⇒ 5/8 ≤ Tail.total p R v 2 s), only
their first conjunct; `Start.threshold` (160 ≤ log p); `Start.inverse` and `Start.compatible` (the inverses). 272
supplies each hypothesis: 3 < p from `large`, the inverses from `compatible`, the rest verbatim. Through them it
rests on all of 270 (`uniform`, `bounds`, `early`, `room`, the lift lemmas) and on C4.66 to C4.68 (`Initial.fixed`,
`Initial.growing`, `coeff_lower`). Not used: `first_estimate`, `exp_upper`, the lower bound 1 − 12·e^(−log p/5).
If 270 were withdrawn: `all_bins`, `bin_bound`, `path_bound`, `clean_count`, `letter`, `good`, `classes`, `eta`,
`recover`, `unit`, `distinct`, `same_word`, `actual`, `valid`, `extract`, `large`, `depth`, `floors`, `witness`,
`written` stand in content (they need only recorded modules; `inverse`/`compatible` are two lines); `fixed_count`,
`growing_count`, `y0`, `original_range`, `unbounded` fall.

## (i) The rules of claim 271, one by one

1. p prime > 3, R > 0 coprime to p, a₀ = 2, s ≥ 1: met (3 < p derived; [NeZero R]; a₀ = 2 in `clean_count`).
2. The full p^(s−1) denominator and the actual capped weight: met (`Tail.total` unfolded; `Law.mass` with the cap).
3. 2^(2s) per path through `Bins.falling`: met (`path_bound`).
4. An injection on the retained roots into least residues mod p^s, coprimality: met (`eta`, `distinct`, `unit`).
5. Every low digit of (R^sη)² and (R^sη)³ checked directly, zeros, cross-word repeats, the last position: met
   (`good` on `letter`; `actual` ties the path to it).
6. Small primes with p = 5, R = 1 and nontrivial R, changed inverse representatives, depth one, the exact two
   floors and 8s ≤ pR: met by the contributed controls and by mine (p = 5 rows, R = 1…12, three representatives,
   s = 1 rows, floors on 8…10000 with b = 7 the boundary).
7. Exhaustive unit counts against the restricted image and direct rational weights: met (reproduced).
8. No claim about (X), transfer or a conjecture: met (notes, "Count" and last paragraph).

## (l) What the record may state

**For the count of C4.36 §1:** proved in Lean (contributed; given a clean compile; resting on pull request 270 and
C4.66 to C4.68): for every prime p with log p ≥ 100·coeff(800, 4) (≈ 1.83·10^777) and every R ≥ 1 prime to p with
R² ≤ p^15 (or log p ≥ 100·coeff(block a, 4) and R ≤ p^a), b = pR, and every s ≥ 1 with 8s ≤ b, the number |G_s| of
η < p^s prime to p whose s low base-b digits of (R^sη)² and of (R^sη)³ are 2s distinct nonzero digits satisfies
5p^(s−1) ≤ 8·4^s·|G_s|; at s = ⌊⌊(b + 3)/5⌋/2⌋ also |G_s| ≥ p^(s−1)/(2·9^s) (C4.36 §1's bound, on p^6 ≤ R ≤ p^7 and
on the wider R² ≤ p^15).
**For (Y0):** proved in Lean (same conditions): (Y0) of C4-AP §1.1 holds at infinitely many bases b = pR with
P = p prime < b^(1/6) (`unbounded`, R = p^6 + 1); by `y0` with R = P₂Q, also at the three-part bases of C4.36 §8
for every prime past the threshold. Thresholds beyond any computation; no construction.
**Must not state:** (X); an all-pass rectangle or Theorem TZ's conclusion; the transfer estimate (C4.37); fixed
P = 3 or any fixed P; that `unbounded` gives TZ3 bases with positive size exponents; the chain as a whole; an
effective threshold; content at a reachable size; anything on conjecture 4 beyond "open".

## Nothing should stop the recording

on my reading, beyond its dependence on the referees of 270 and on the compile. Not checked by me: the Lean proofs
beyond their statements (no compile), 270's own statements beyond their printed hypotheses, coeff(800, 4)
(taken from C4.68).

## Rule breaches of my own

None known. Python on ivory: none (all computation on the M4, after a busy count of 0, one niced process with a
500 s limit and in-script size limits; finished in 11 s; nothing left running).
