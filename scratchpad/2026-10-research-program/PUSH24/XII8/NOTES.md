# XII-8 notes (2026-12-14, 05:44–06:55 UTC)

Files (this directory): `SKETCH.md` (written first, 05:58 UTC), `PROOF.md`, `lib8.py`, `thresh.py`, `check.py` →
`check.out` (exit 0, 90 s on eventeo), `restab.c` → `tab_G{3,4,8,9}_th07.out`, `tab_sample_G*.out`;
`midseg.c`, `mkwords.py`, `midan.py` → `midan.out` (the segment experiment; raw output `mid.*.out.gz`);
`stats0.py`, `stats1.py` → `stats0.out`, `stats1.out`; `mkbases.py`, `gap_run.sh` → `gapG3.*.out`, `fresh89.out`
(exact bridge runs); `mkwin.py`, `wincol.c` → `win.*.txt`, `win.meta.txt`, `win_out.*.txt` (exact collisions).
All runs were made on eventeo under `~/research/xii8/`; `t0.py` is a first quick test, superseded by `check.py`.

## 1. Status, exactly

**Proved here (written proof, a test of every lemma, no independent check, nothing in Lean):**

1. **Lemma 1** (digit of n², n³ at distance ≥ 3, resp. ≥ 4, above the last junction exponent = ⌊b·ρ_k/m^p⌋),
   **Lemma 2** (every square segment is an arithmetic progression mod m lifted on one arc; period m/g; a nice word
   has u ≤ m/gcd(a², m) + 4, v ≤ m/gcd(c², m) + 3), **Lemma 3** (cube segments are quadratic phases with cube X; if
   G | a³, a²c, ac², c³ the multiples of M = m/G see an exactly linear phase with slope −X/(G·m)).
2. **Theorem 2 (certificate for the middle)**: for m = G·M, M prime, a designated cube segment with M ∤ X and the
   square digits of the longer end, collision-free windows force
   ½ ≤ 2Σ_{j<2G} F(jM/b)·D_{T₁}(jX/(Gm)) + (√(m/d)/T₁)(b/n₂ − ½) + 3π²/(4b³). It is Theorem 1 of XII7 moved to the
   middle; new are the digit forms with explicit margins, the exact Fejér value of the resonant terms, and d = G
   (the error is √M/T₁, not √m/T₁).
3. **Lemma A**: for class pairs with a ≠ c, a + c ≠ m and M above 121,024 (G = 3), 5,903,326 (G = 8), 725,355
   (G = 9), 1,206,829 (G = 4), every j·X₁ and j·X₇ (j < 2G) is at distance ≥ 360, 496, 702, 240 from the multiples
   of G·m. Mechanism: a small residue makes c′/a′ a rational of small height modulo M whose cube is t_c/t_a; the
   resulting identity between integers below M forces c ≡ ±a (mod M), and the class condition modulo g·m turns
   that into c = a or a + c = m.
4. **Theorem 3 (middle theorem)**, G ∈ {3, 8, 9} (and 4): for class digits a ≠ c and every split with
   min(u, v) ≥ 7m/100, a square digit of the longer end equals a cube digit of a designated middle segment (or two
   square digits coincide), provided
   - a + c ≠ m and M > 343,543 (G = 3), 48,313 (G = 8), 38,183 (G = 9), 193,247 (G = 4);
   - a + c = m and m ≥ 1,101,000 (G = 3); m ≥ 447,000 (G = 8, τ = ±24); m ≥ 949,000 with min(u, v) ≥ 0.0885·m (G = 9).
   Two finite computations are part of the proof: the resonance table (every prime 20,000 ≤ M below 1.1·10⁶,
   6.1·10⁶, 8·10⁵, 1.3·10⁶; 24.1 million class pairs; largest resonant part 0.00073) and the supremum over the
   splits for a + c = m (a rigorous grid bound valid for all m ≥ m₀ at once).
5. **Corollary 4.** G = 9: no nice two-run word with both digits in 𝒦₉ when m = 9M ≥ 949,000, **with no condition
   on the split** (the period bound gives min(u, v) ≥ 0.0885·m). G = 3, 8: a nice word with both digits in the class
   needs one run longer than L − 7m/100 ≈ 0.13·m (or m below 1,101,000, resp. 447,000).

**Exact computations made here (not proofs of anything beyond their range):**
- every base b = 3M + 1, M prime, 10⁶ ≤ 3M < 1,101,000 (2,638 bases), with the unmodified `bridge` of XII6:
  12 end-passing pairs (all pairs of class digits, 4 with a + c = m), 3 words through the congruence, none nice.
  With `run1e6` this closes every base m = 3M below the threshold of Theorem 3.
- 1,000 fresh bases b = 8M + 1, 9M + 1 with 10⁶ ≤ m < 1.05·10⁶: 167 end-passing pairs, all pairs of class digits,
  28 words through the congruence, none nice.

**Tested (`check.out`, all 36 lines ok):** each lemma on real digits; the inequality (1) of Theorem 2 on 60
collision-free window pairs; the table against an independent Python implementation on 1,850 primes; Lemma 8
against the exact Φ on 1.6 million (m, split) with real class digits; Theorem 3's criterion on every pair of the
data set in scope (2,217 pairs with G = 8, 42 with G = 9) at up to about 250 splits each; and **the conclusion on exact
digits for 7,420 words** (6,777 from the data set, 501 from fresh end-passing pairs above 10⁶, 142 random class
pairs with m up to 3·10⁶, G = 3, 8, 9, generic and a + c = m): every word has at least 3,285 digit values common to
the two windows, and each witness is reproduced by the closed forms.

**Measured, not proved (data):**
- every one of the 24,235 end-passing pairs of the run to 10⁶ has m = G·P, P the largest prime factor, with
  G ∈ {4, 8, 3, 9, 6} (20,686; 3,293; 131; 108; 17 pairs), and both digits in the class of G (`stats1.out`,
  `check.out` M1). **The classification itself (only class digits have long ends) is not proved for these bases.**
- the admissible splits of those pairs have min(u, v) ≥ 0.0749·m (G = 4, 8), 0.0834·m (G = 3), 0.0890·m (G = 9); no
  end exceeds 0.1251·m.
- the middle cube segments share values with every long square segment at 0.50–1.49 times the random rate
  (`midan.out`: 316,607 segments of 73,279 words, none with zero).

**Guessed:** nothing is used as a guess. §5 lists what I expect but did not do.

**Something the brief did not say.** Of the "g = 4" pairs, those with m/4 prime (20,686 of the 24,235 pairs) have
v₂(m) = 2 and are already excluded by the digit-sum lemma (Lemma 5 of `PUSH24/XII2/PROOF.md`); that is why only
578 words pass the congruence. The live g = 4 bases are **m = 8P** (cofactor G = 8, gcd(x², m) = 4), where the
classes are τ = ±8 (the family F of XII2, closed there in every base) and τ = ±24. Theorem 3 is therefore stated
by the cofactor G = m/M. The 17 pairs with G = 6 have m ≡ 2 (mod 4), where no nice number exists at all
(n²(n + 1) is even, m/2 is odd).

## 2. What the bases m = G·M (M prime) still need after this

1. **Unbalanced splits, G = 3 and G = 8** (one run longer than 0.13·m): Theorem 3 says nothing. It needs an upper
   bound K, J ≤ 0.13·m for the class digits. Known: for G = 9 the period bound m/9 + 4 (Lemma 2(c), proved); for the
   F digits (τ = ±8) XII2 states m/8 + √(m/4) + 11 inside the proof of its Theorem M; for τ = ±24 and for G = 3
   nothing better than m/4 and m/3 is proved (measured maximum 0.1251·m; the lossy law of XII7 §5 gives 0.214·m for
   G = 3). The middle cannot help here: all cross-term cube segments have length exactly min(u, v) (for u ≥ 2v the
   long cube segments have cubes a³ and −2a³, both slow), and a window shorter than about 100·√(m/G) is below the
   reach of the Gauss-sum bound.
2. **Digits outside the named classes.** The classification that is proved (XII5, Theorem C and Corollary P, for
   m ≥ 7,940,196) leaves a longer list (for G = 3: q·x³/e₀ ≡ τ″ with |τ″| ≤ 87, about 870 classes; for G = 8 the
   corresponding list of Theorem C). Either the ends of those classes are bounded (the exact counting of XII7 §5), or
   the middle theorem is extended to them: Theorem 2 applies verbatim to any pair with G | a³, a²c, ac², c³, and
   Lemma A's argument to any classes q·x³ ≡ τ, but its threshold grows like (|τ|·G)³, so the table would have to be
   replaced by a two-segment argument (see §5).
3. **Other cofactors.** Proved here for G ∈ {3, 8, 9} (and 4). G = 6 and every m ≡ 2 (mod 4): no nice number. G = 4,
   16 (v₂(m) even): excluded for even digits by XII2 Lemma 5. Cofactors with G ∤ a³ (for instance g = 3 digits
   with G = 12) need Lemma 3(c) with the period-2G twist; none occurs among the pairs to 10⁶.
4. **The case G = 8, a + c = m, τ = ±8** rests on Theorem M2 of XII2 (its own independent check).
5. **Below the classification threshold** (10⁶ < m < 7,940,196): for class pairs with balanced splits nothing is
   left (Theorem 3 and the run of §3). For all digits, an all-digit computation on the bases b = G·M + 1 only is
   about ten times cheaper than the planned run over every base: 287,000 bases (G = 3: 161,600; G = 8: 66,300;
   G = 9: 59,500), about 250 core-hours at eventeo's measured speed (0.70 s per base at b ≈ 1.05·10⁶, cost ∝ b),
   i.e. about 110 ivory core-hours against 2,070 for every base. `bridge.c` does it unchanged (one base per call,
   `gap_run.sh`). It would give "conjecture 12 in every base b = G·M + 1 ≤ 7.94·10⁶" but, without items 1 and 2
   above B₁, still not a proof for these bases.
6. An independent check of this directory.

## 3. The finite parts, with timings (all on eventeo, three processes, `nice -n 10`, bounded by `timeout`)

| what | program | size | wall time |
|---|---|---|---|
| segment experiment | `midseg` | 73,279 words, 100,001 ≤ b ≤ 10⁶ | 13 min (05:50–06:03 UTC) |
| resonance table | `restab` | 660,000 primes, 24.1 million pairs | 20 s |
| bridge, G = 3 gap | `bridge` (XII6 binary, sha256 dc58c2ff…) | 2,638 bases | 15.5 min on 2 processes |
| bridge, fresh G = 8, 9 | `bridge` | 1,000 bases | 18 min on 1 process |
| exact collisions | `wincol` | 7,420 words | 2 min |
| `check.py` | Python | all parts | 90 s |

## 4. What an independent checker should attack first

1. **Theorem 2, the resonant terms** (PROOF §3): that for h = jM the cube sum is exactly a Fejér kernel,
   |U(jM)| = D_{T₁}(jX/(Gm)). It rests on Lemma 3(c): Q(k)/G is an integer because G divides every Y_f. If this failed,
   the resonant part would carry a period-2G twist and every threshold would move. (`check.out` C2, C3, E4.)
2. **The non-resonant bound** (Corollary 4′): every h not divisible by M has r ≥ M ≥ T₁ and r | m/d with d = G, so
   |U(h)| ≤ √M/T₁. The whole gain over XII5's threshold (7.9·10⁶ → about 10⁶) is the factor √G here and the
   product T₁·n₂ of two different windows.
3. **Lemma 1's margins** (3 for squares, 4 for cubes) and the window positions, including that position 2L − 2 is a
   digit of n².
4. **[X5.4], [X5.5] for the middle windows**: I checked that their proofs use only the progression shape; E3 tests
   the split and the mass bound numerically (ratio 1.0000000000 is attained).
5. **Computation T**: completeness of the class enumeration (cube roots, CRT; tested against brute force for
   114 primes per G only), the definition of B(pair) over the two orientations, and that the table reaches beyond
   the bounds of Lemma A (for G = 3 the analytic regime is used from M ≥ 400,000 only).
6. **Lemma A**: the four integrality bounds and the case analysis c′ ≡ ±a′ (mod M) ⇒ c = a or a + c = m.
7. **Lemma 8**: the x-interval of a cell, the Lipschitz constant, and monotonicity in m₀ (the thresholds
   1,101,000; 447,000; 949,000 are the points where the bound crosses ½ on a grid of 1,000).
8. The hypothesis b ≢ 1 (mod 5) is not used anywhere; L = ⌈b/5⌉ is.

## 5. Not done, with what I expect

- **Any θ.** Theorem 3 is written for min(u, v) ≥ 7m/100. For another θ the non-resonant part is E(θ, G, m) and the
  table values scale by at most (0.07/θ)² (largest 0.00073 at 0.07), so in the range of the table the threshold is
  E(θ, G, m) < ½: roughly m > (8/(0.49·θ(0.2 − θ)))²/G. Beyond the table Lemma A needs larger h_G. Not run.
- **The full list of XII5's Corollary P.** With two segments (X₁ and X₇ both slow gives a product identity between
  integers below 10⁵, hence a finite list of rationals ω) the bad primes become an explicit finite set. Not done.
- **A sharper constant for a + c = m.** The threshold 1,101,000 for G = 3 comes from sinc² at x ≈ 1.23; averaging the
  certificate over X₁, X₅, X₇ with phases does not help without control of the phases.

## 6. Ideas that failed, with the reason

1. **Lemma R of XII7 (exact counting modulo M) for the middle.** A fast cube segment is not a polynomial modulo M:
   its digit is the top base-m digit of a quadratic modulo m², and the carry ⌊(W − kX)/m⌋ changes every m/|X mod m|
   steps, i.e. at almost every step. Clean rectangles have length O(1). The minorant over the reals is the right
   tool; its loss is harmless here because the resonant part is 10⁻³.
2. **Segments of length |u − v| for unbalanced splits.** They are slow (cubes a³, −2a³) once u ≥ 2v, and shorter than
   min(u, v) otherwise. Every cross-term segment has length min(u, v).
3. **The square factor |V(jM)| to kill the j = 1 term** (G = 8, a + c = m, τ = ±8; G = 9 at θ = 0.07). The square digits
   of an end are constant modulo g and spread over the circle, so |V(M)| ≈ sinc²(1/(2G)) ≥ 0.95; for G = 8 the
   alternation modulo 8 cancels only if the two halves of the median split are parity-balanced, which is the
   coset separation of the ends again.
4. **Lemma A in the variables a, c** (not a′, c′): the same argument gives thresholds near 10¹⁰ because τ = 8t and
   the modulus carries λ³ three times. Dividing out λ³ and letting the table cover the range below the bound
   removes the problem.
5. **"Where is the first collision"** as the experiment: there is no natural order on 5L digits, and every word
   has thousands of collisions. Replaced by the count of shared values per (cube segment, square segment).
