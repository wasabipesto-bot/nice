Verdicts (Referee A): 1 family/census CONFIRMED (qualifier G1); 2 Lemma N12.1 and the bridge CONFIRMED AFTER REPAIR (E1, E2: §3.2's witness argument wrong in two details, conclusion rests on §2.1 and stands); 3 main term CONFIRMED; 4 final statement CONFIRMED AFTER REPAIR (E3: its level); 5 "no open statement remains" NOT to be recorded as written: allowed only as "none found by the author or by Referee A", pending Referee B.

# N12 referee A: the family, the bridge, the census, the final statement

Marks [P] proved here, [C] computed here (file named), [L] read (declaration or record named), [J] judgement. Files
`Z12/n12-refA/` (`port.py` = the in-memory rebuild of the port from N10's referee, `grep.py`, `toyp.py` → `toyp.out`).
No source text of the outside package or of the port is reproduced. I did not read `Z12/N12-REFEREE-B.md` or
`Z12/n12-refB/`, nor `Z12/N11-*`.

## State and next step

- 03:11 UTC (date -u): brief and N12 read; `n12-refA/` created.
- 03:12–03:15 UTC: port rebuilt in memory (nothing of it written); `ClearDyadic`, `LowCoeff`, `TierMass`,
  `AssembleCut`, `SparseAll`, `FiniteBound`, `Bands`, `TokenKernel`, `Joint` re-read; `toyp.py` 7 runs (one at a time,
  nice 19, ionice -c3, ulimit 1.5 GB, `timeout 20`, load ≤ 0.72, each a few seconds).
- 03:16 UTC (date -u): report written. **Nothing of mine runs anywhere**; M4 and eventeo not used.
- **Next step (for the coordinator):** combine with Referee B. My parts give no kill; the whole stays a candidate
  until B's items (N12.2, N12.3, the substitutions in N7.3/N7.4, N12.4/N12.5) are in. The compile of N10's referee
  §5 with F₃ in place of `primePowFamily` and N12.1 in place of `clear_dyadic` would settle items 1 and 2 by machine.

## 0. Limits

- I re-derived N12.1 and checked N12.4 and N12.5 line by line [P]; N12.2, N12.3 and the q-substitutions in N7.3/N7.4
  are Referee B's and were not checked here.
- "Base-general by type" is the N10 census (two text readings, mine included), not a compile; G1 stays open.
- The toy (§2.4) uses toy sizes (G = 2, H ≤ 30, b ≤ 77). It tests the mechanism. It cannot test the real regime
  (height ≥ e^(10^8·b)).

## 1. Errors (first)

- **E1 (§3.2, the N9.1 analogue: the offset is wrong) [L, P].** In the port the bridge compares block by block:
  `bridge_at` cuts at w, sets a := guard − w, and `make_rows` builds rows for the block of a+m+a digits starting at
  position w. The low a digits are exact and the middle m digits are projected (`projectedAL (spectrum p b) b a m`).
  For the witness f_i(d) = e(−d·b^i/p^F), the block frequency is b^w/p^F. Its p-part is p^(F−w), not p^F. So the
  dichotomy is F − w ≤ a (cleared) versus F − w > a (then p^(F−w) ≥ p^(a+1) > height by N12.1). The report writes
  F ≤ a versus F > a. The conclusion holds after this correction.
- **E2 (§3.2: the size of the band average) [C, `toyp.out`; P].** "The band average is a Gauss sum of modulus about
  p^(−F/2)" holds only while p^F lies within the band's range. For larger F it is an incomplete sum, and the
  average can be much larger: at b = 33, F = 9 it is 0.0225, against p^(−F/2) = 0.0071. Such frequencies are
  nonetheless covered: they are either not small, or close to 0, which is in the spectrum. That is the compiled
  proof's general large-frequency argument (the raw bounds of `Rows`), not a Gauss sum. Repair: delete the
  Gauss-sum sentence, or restrict it to F − w = a + 1 (my toy matches it there; §2.4). Let `BridgeInput` on F₃ rest on
  §2.1 alone: the compiled proof with N12.1.
- **E3 (§0, §4: the level of "NO open statement remains") [J].** It is the author's judgement over five unrefereed
  restatements and one substitution, plus a census done by text. As a sentence for the record it has to read
  "no open statement was found" with those qualifiers; see §5.
- **E4 (minor, §2.1) [C, port text].** "`bridge_input` reads the family only through `clear_dyadic` and
  `legal_bands`" omits a third reader. `apply_rows` → `response_saves` → `masked_average` → `mask_sizes` and
  `normalization` (WeylMasked) call `full_sieve` with `family_mod_five` and `family_mod_four`. Both facts hold on F₃,
  so nothing changes; the sentence should name them.

## 2. Item 1: the family and what the port silently assumes

- **Conditions and their sources [L, P].**
  - "b % 4 ≠ 3": the port's family condition, used only through `family_mod_four` ("Even b ∨ b % 4 = 1"). For odd b
    it is b ≡ 1 (mod 4) ⇔ p ≡ q (mod 4) [P].
  - "b % 5 ≠ 1": `family_mod_five`, consumed by `full_sieve` (with `digit_class_of`) [L].
  - "8 ≤ b": trivial.
  - "q < p⁹" (p > b^(1/10)): from the paper Lemma N12.5, not from Lean. N12.1 needs only p^40 ≥ b, and N12.3 only
    p ≥ 2^200.
  - Non-empty and infinite [P + L]: take p, q ≡ 13 (mod 20), p < q < 2p. Then pq ≡ 9 (mod 20), so ≡ 1 mod 4 and
    ≢ 1 mod 5, and q < p⁹. Such pairs exist for every large p by the prime number theorem in progressions.
- **Silent assumptions.** My census of N10 (`Z12/N10-REFEREE.md` §2) applies unchanged. Family membership is taken
  apart only by the interface lemmas; `family_primePow` is used only at the four sites; every one-prime hypothesis
  is produced from those four. An odd composite b changes nothing else, for this reason [L, J]: the compiled port
  already covers odd b ≡ 1 (mod 4) at the odd prime powers in `primePowFamily` (for example 13^k). So every step
  that is base-general by type has already been compiled with the odd branch of `family_mod_four` and with
  targets t = none only (`finite_bounds_pp … (Or.inl rfl)` in `many_nice_primePow`). Nothing on the path can rely
  on "b even".
  - **The prime 2** occurs only in `units_separate`, `affine_injective`, `first_clean` (q = 2^a, q³ ∣ b) and
    `pp_mode_block`. All four lie below rows 14/15, which N12.2 and N12.3 replace (N10 referee E1).
  - **The 13 C rows of §3.1:** each row's hypotheses as read in the types are 2 ≤ b, the two interface facts,
    512 ≤ b or 4·10^8 ≤ b, "Even b ∨ 9 ≤ b" (`alphabet_gap`), t = none ∨ Even b, and sizes 2^s ≤ b. All are true on
    F₃ [L, P]. Rows 1–13: CONFIRMED.
- **G1 (unchanged):** `PairedLayout.Scale.locate` runs `tauto` with the membership in context. Only a compile closes
  this.
- **Verdict 1: CONFIRMED,** with G1 and "by text, not compiled".

## 3. Item 2: Lemma N12.1 and the bridge

- **N12.1 [P, re-derived].** Hypotheses: H⁴⁰ ≤ b^a and p^(40e) ≥ b for every p^e ∥ b. For q ≤ H and p ∣ b:
  p^(v_p(q)) ≤ H ≤ b^(a/40) ≤ p^(ea), so v_p(q) ≤ v_p(b^a). Hence the b-part q₁ of q divides b^a; with b^a = q₁u,
  r·b^a/q = ru/d with gcd(d, b) = 1 and d ≤ H.
  - This matches the port's conclusion exactly (∃ θ ∈ `spectrum p b`, ∃ z, r·b^a/q = θ + z). `reduced_mem` needs
    gcd(b, d) = 1 and d ≤ height; both hold [L, `ClearDyadic`].
  - On F₃: p^40 > b^4 ≥ b.
  - The exact condition at the bridge, p^(a+1) > height, follows from height⁴⁰ ≤ b^a ≤ p^(40a) [P].
- **Where the hypothesis comes from [L].** `bridge_at` proves height⁴⁰ ≤ b^a from `choose_length` (hℓ) with ℓ ≤ a
  and hands it to `make_rows` as `hu`. `make_rows` currently weakens it to height ≤ b^a for `pack` →
  `restore_coeff` → `small_near` → `clear_dyadic`, all at the same a (the block's inner guard). So the restatement
  ("pass height⁴⁰ ≤ b^a down instead") is available at every call. CONFIRMED.
- **After clearing [L].** `small_near` gives `NearGrid` with the coprime spectrum; `restore` (via `restore_coeff`),
  `sample_l1` (from (height+1)⁴ ≤ b^ℓ), `card_low`, `boundAL` and `projected_boundAL` take only 1 < b, sizes and
  b ≤ 2^s. The spectrum lemmas (`fractions`, `echo_off`, `decode_inj`) are the coprime-to-b ones of R1/R2. Nothing
  there reads the family [L; N10 census]. So cleared frequencies need nothing beyond N9.3's ingredients. CONFIRMED.
- **The witness with p in place of 2 (my kill attempt on the bridge) [P, C].**
  - Every small frequency on F₃ has p- and q-parts ≤ height < p^(a+1), q^(a+1), so it is cleared. The witness's
    uncleared frequencies therefore have p^(F−w) > height.
  - For F − w = a + 1 the gap is a Gauss sum of modulus p^(−(a+1)/2) < height^(−1/2) ≤ e^(−5·10^7·b), far below
    e^(−101b) (the band is A_b in `bridge_at`, `hband`).
  - The contrast with F₂ (Z12.13): there 2^(a+1) ≤ height, so the frequency is small, not cleared, and of size
    2^(−(a+1)/2) ≫ e^(−101b).
  - Toy computation (`toyp.py`, our own program adapted from N9's referee; G = 2, projection onto the coprime
    spectrum with H = 17 or 30):

    | b | p | F | gap | p^(−F/2) |
    |---|---|---|---|---|
    | 33 | 3 | 3 | 0.190 | 0.192 |
    | 77 | 7 | 3 | 0.049 | 0.054 |
    | 77 | 11 | 3 | 0.025 | 0.027 |
    | 65 | 5 | 3 | 0.090 | 0.089 |
    | 65 | 5 | 4 | 0.031 | 0.040 |
    | 33 | 3 | 9 | 0.021 | 0.007 (E2) |

    In every case the projection is ≤ 1.5·10^(−3). The gap is the same whether or not p^(G+1) > H (33/3/3 at H = 17
    and H = 30).
  - What the toy shows: the coprime spectrum never absorbs a p-adic frequency. What makes the bridge hold on F₃ is
    SIZE (p^(a+1) > height), not absorption, exactly as at odd prime powers. It cannot show that the compiled
    raw bounds hold in the real regime.
- **Is `BridgeInput` true on F₃?** On paper yes, eventually in b, for every p with C₀ = 100000001 and
  0 < η ≤ 1/20: the compiled proof with N12.1 in place of `clear_dyadic` [P for N12.1; J for "compiled by type"].
  The bridge only engages where a ≥ ℓ with height⁴⁰ ≤ b^ℓ, i.e. ln b ≳ 10^10/η. For b below that the numbers say
  nothing, which is consistent with the statement's ∃ N.
- **Verdict 2: CONFIRMED AFTER REPAIR** (E1, E2, E4).

## 4. Item 3: the main term at odd composite b

- `MainEvaluation` is stated over `powTwoFamily` (Joint), and so are `TokenMixing`, `pointwise_of_tokens`,
  `ExteriorEstimate`/`PermutationEstimate` (Assembly) and `reduction`. They feed only the conj1 route
  (`fixed_accuracy`, `from_three_estimates`, `from_tokens`), NOT `every_large_base_primePow` [C, port text]. The
  final theorem uses only `many_nice_primePow` (via `eventual_bounds_pp`, `finite_bounds_pp`, `observed_ordinary`),
  `A_pos_pp` and `mem_niceList`.
- `Bounds` (FiniteBound) is a fixed-accuracy triple. `finite_bounds_pp` turns it into 11·M ≤ 25·#nice through
  `product_formula`, `local_tokens` and `has_room (family_two_le …)`: base-general [L]. `mainTerm b` is used only
  for positivity, from |A_b| > 0 (`A_pos_pp` → `full_sieve`).
- `Mixing p` (Bands) is over `primePowFamily` with family reads through `family_two_le` only [N10 census]. It is
  supplied by `mixing_exponential`, base-general (row 8).
- N6.0 at odd b: `digit_class_of` (5 ≤ b, Even b ∨ b % 4 = 1) gives the class; `full_sieve` gives
  b^(rootLen b − 2) ≤ |A_b| (compiled, base-general).
- Nothing on the path is proved only for prime powers or only for b = 2ℓ, beyond the four sites. **Verdict 3:
  CONFIRMED** [L, C; G1].

## 5. Item 4: the final statement, hypothesis by hypothesis

| Hypothesis / input | Stated exactly? | True? | Read by |
|---|---|---|---|
| p < q primes, q < p⁹ | yes | satisfiable [P]; = p¹⁰ > b, exactly N12.5's need [P] | author, A |
| pq ≡ 1 mod 4 | yes | ⇔ p ≡ q mod 4 [P]; needed for N6.0 at odd b | author, A |
| pq ≢ 1 mod 5 | yes | p ≡ q ≡ 3 mod 5 gives 4 [P] | author, A |
| b ≥ B, B ≥ 2^120000, ineffective | yes | p > 2^12000 ⇒ c ≥ 2^200 for N12.3 [P] | author, A |
| height⁴⁰ ≤ b^a at the bridge | yes | supplied by `bridge_at` [L] | author, A |
| N12.1 | yes | [P] re-derived (§3) | author, A |
| N12.4 (W ∤ a′m) | yes | proof checked [P]: S-part < (3R²²)^(1/(42g)); on S^c, v(a′) = v(3cj); D^x ≤ 3R²²·4L⁴ < L^4.06 against D^x ≥ L^7.5 | author, A (B independently) |
| N12.5 (`separateAG`) | yes | proof checked [P]: v_r′(r) < 10g·e (needs every component > b^(1/10)), so C ≥ b^(720g) > R⁷⁰⁰ | author, A (B independently) |
| N12.2, N12.3, N7.3/N7.4 with q | — | not checked here (Referee B) | author only so far |
| N7.2 verbatim, N6.0, N6.1, N9.3, TV | yes | refereed once / read twice [L, EXPERIMENTS] | earlier referees |
| "rest base-general by type" | yes | text census, two readings | author, N10 ref, A; G1 open |

- Remark for B, not checked: N12.3 (d′) gives c^(−(m−1)/2), while E(i) carries c^(−(m−1)/4). This looks like a
  square root taken on purpose; I did not check it.
- **The author's kill attempts (§5).**
  - T1 tests the survival count at r ≤ 13, e ≤ 3: it shows the count is sharp, not the TV part.
  - T2 tests the clearing iff (N6.1) at b ≤ 77, H ≤ 2000: correct but small-scale; I re-derived the lemma instead.
  - T3 is a thin sample.
  - None of them tests the bridge itself; my toy (§3) does that at toy size.
- **My own kill attempt on the weakest point I found, the bridge (the only place where F₂ failed).** I built the
  analogue witness with p in place of 2 (and with q), computed it at b = 33, 65, 77, and estimated it in the real
  regime. It fails as a counterexample: the gap is p^(−(a+1)/2) < height^(−1/2) (§3).
  - A second attempt: a frequency that is small but uncleared. On F₃ it would need p^(j) ≤ height with j > a, which
    is impossible since p^(a+1) > height [P]. That attempt fails too.
- **Verdict 4: CONFIRMED AFTER REPAIR** (E3: its level), with B's items open.

## 6. Item 5: the sentence and the wording I would allow

- "No open statement remains in the chain as read" is not established. It is the author's judgement. My checks
  (the family, the census, N12.1, the bridge, the main term, N12.4 and N12.5) found no open statement and no false
  step. Half of the restated chain (N12.2, N12.3, the q-substitutions) is unchecked until Referee B reports.
- Wording I would allow publicly, only after Referee B confirms its part:
  "For b = p·q with p < q primes, q < p⁹, pq ≡ 1 (mod 4), pq ≢ 1 (mod 5): the Lean existence proof for prime-power
  bases, read as text, uses that b is a power of one prime at four places, and each is replaced on paper by
  statements proved for these b (refereed once). Candidate, on paper, not compiled: every sufficiently large such b
  (B ≥ 2^120000, not effective) has a nice number. The rest of the proof is used through its compiled statements as
  read, not recompiled for this family."
- Until then: "a candidate under review", nothing more.

## What I read, what I did not

- **Read:** N12 in full; in the port: the bridge chain (`clear_dyadic`, `small_near`, `restore_coeff`, `pack`,
  `make_rows`, `apply_rows`, `bridge_at`, `bridge_input`), `FiniteBound`, `Mixing`, `TokenKernel`'s and `Joint`'s
  powTwo-only statements; EXPERIMENTS Z12.12/Z12.13; N9's referee toy (as code to adapt).
- **Not read:** N12.2/N12.3/N7 substitutions (B's); N2 Lemma 2.7; the bodies of `Rows.summed`, `response_saves`,
  `boundAL`; TV; N11.

## Slips

None. One Python process at a time under the wrapper; nothing under /tmp; no Lean; N12's report not edited; nothing
sent. The other referee's files were not opened.
