# BLUEPRINT-F6A: conjecture 6, constructive form, for every b = 2ᵏ with 4 ∤ k, k ≥ 36, in Lean (library `F6A`)

Written 2026-12-14 18:47–20:28 UTC by one designer, alone. The mathematics is `C6A/PROOF-v1.md` ("PROOF") read with
the note at the top of `C6A/PROOF.md` and the two referee reports `C6A/CHECK.md` ("A"), `C6A/CHECK-B.md` ("B"); every
formula used here was re-derived and several are replaced (§9). Checks behind this file: `F6A/blueprint_check.py`
(outputs `F6A/blueprint_check.out`; cited as [c X name], X the section letter) and the scratch Lake package
`eventeo:~/research/leanc/scratch-6a/` (library `F6A`; sources and logs copied to `F6A/scratch-6a-snapshot/`).
**Every Lean statement of this file compiles there** (Lean 4 v4.36.0, Mathlib v4.36.0; full build `logs/b13.log`,
exit 0; 104 statements, 75 with `sorry`, 29 proved) **and every one was tested on exact integers before it went in**
(0 failures; the digit statements on every used position of the real n², n³ at k = 14, 15, 18, 19, 22, 23; the count
statements by brute force at k = 18, 19, 22, 23, 25; the abstract lemmas on random instances with controls; the
parameter facts for every k ≤ 420 resp. 36 ≤ k ≤ 620). Difficulty marks: ★ routine, ★★ needs care, ★★★ long or risky.

Notation: b = 2ᵏ, **p = b − 1**, L = ⌊(b + 3)/5⌋, n = n_k = `root k`, dig(N, i) = ⌊N/bⁱ⌋ mod b (`Niceness.dig`),
len(N) the number of base-b digits (`Niceness.len`), C(r, 2) = r(r − 1)/2, B = bᵐ. Lean names of the parameters:
`pp, LL, mm, ss, EE, VV, JJ, DD, v0, v2, e0, e1, e2, hh, zz, kap0, kap2, bet, aa, cc, TT, HH, cstar, oo, rho1, rho2, dd`
for p, L, m, s, E, V, J, D*, v₀, v₂, e₀, e₁, e₂, h, z, κ₀, κ₂, β, a, c, T_ι, H_ι, c*, o, ρ, ρ₂, d.

## 0. Verdict

**The bridge holds.** The written theorem, in the convenient form `theoremT` (the length equation; a finite set
`Gset k` of digit values of n², n³; 4·|Gset k| ≥ 3·2ᵏ), implies

```lean
theorem conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)
theorem conj6_family : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n   -- θ = 3/4, B = 2³⁶
```

through his definitions; **both are already derived in Lean from the lemmas of the other modules** (`F6A/Main.lean`,
no `sorry` in that file; `#print axioms` shows `sorryAx` only through the lemmas). `root k` is a computable `def`
and is **the same integer as the written n_k** (same parameters for every admissible 14 ≤ k ≤ 399 against the
author's `c6a_lib.py`, same number for k ≤ 19; `t_agree.py`).

**K0 = 36, lower than the written analytic threshold 42.** The formal count keeps 4/5 of the alphabet instead of
5/6 (it drops the cube lanes that the squares cover) and has no contact pair; its error terms are smaller, and
the bound 4·|Gset| ≥ 3b follows for every k ≥ 36 by hand (smallest margin 0.0207·b, at k = 38 [c C]). So the Lean
theorem covers k = 37, 38, 39, 41, which the written proof takes from the computed lane bound.
**The range 29 ≤ k ≤ 35 and k = 27 are not in the design**, and 29–34 cannot be had at reasonable cost: the 4/5
count is below 3b/4 there (0.7028·b at 33, 0.7345·b at 34; at 29, 33 the block length m = 640 gives at most
0.8 − 36/640 = 0.744), so those k need the full 5/6 packing with the exact overlaps of 27 contact pairs, proved
as a second general theorem (PROOF Lemmas 5.1–5.4 with the corrected Ext′) and then evaluated at each k: about
five more legs, and sums over roughly 470 lane pairs per k in the kernel. **k = 35 is within reach** as an option:
the same lemmas give 0.75062·b there once four closed arithmetic facts (`Side 35`, `Big 35`, `HeadOK 35`, the final
inequality) are evaluated on 35- to 70-bit integers (§13.2, choice 1). k = 27 is out of reach (as the brief says).

**No kill criterion is met.** Nothing in the written proof was found false when stated formally (observations in
§0.2, none a defect). The estimate is **six proving legs and a short seventh** (§12), under the limit of twelve.

**Size:** about 5,000 lines in nine modules when finished (now 1,615, of which about 760 are proofs of
compositions); 75 statements to prove in six legs of 520–670 lines and one short one, two at a time, then the audit.

### 0.1 What is already proved in Lean (compositions; interfaces checked by the kernel)

`conj6_constructive`, `conj6_family`, `theoremT`, `Gset_sub` (the digit values are letters of his word) from the five
digit theorems and `pos_lt`; `count_main` from `Gset_card`, `card_IT1`, `card_rows`, `final_ineq`; `Gset_card` (the
five families are injective and pairwise disjoint) from `injOn_*`, `ph_*`, `band_order`, `phase_sep`; `cube_raw`,
`sq_raw` (the digit is the floor of the orbit value) from `cube_split`/`sq_split`, `pre_unit`, `dig_of_approx`;
`pre_unit` (the prefixes are prime to p) from the prefix lemmas;
**all five digit formulas** `dig_T0`, `dig_T1`, `dig_T2`, `dig_S0`, `dig_S1` from `cube_raw`/`sq_raw`,
`cube_prefix0/1/2`, `sq_prefix`, `rel_of_side`, `dd_facts`, `pow_b_mod_cube/sq`, `cube_floor`/`sq_floor`. All compiled
at the first or second attempt, which is the evidence that the interfaces fit. `dig_of_approx`, `pow_b_mod_sq`,
`pow_b_mod_cube` are copied with proofs from F12. So the proof is reduced, in Lean, to: the prefix residues
(`Prefix`), the parameter facts (`Params`), the two splits and `p_root` (`Expand`), the lengths (`Length`), the
generic lemmas (`Arith`, `Inj`) and their instantiations in `Count`.

### 0.2 Observations on the written proof (beyond the referees' lists; no defect)

1. **The canonical j has a closed form**: j = 4⌊k/12⌋ − (0, 1, 2) for k ≡ 3, 1, 2 (mod 4), and m³/b takes only
   nine values μ³/2^δ (§3.1), so x = m/b^{1/3} ∈ [0.3125, 2.5], not the whole window [1/6, 8/3). This closes the
   referees' gap "existence of the canonical member for every k" by a formula, and it gives the canonical member
   for k = 14, 15, 18, 19 as well (PROOF says "for every k ≥ 22", true and not sharp). No member at k = 13, 17, 21
   (F ≤ 0).
2. **Lemma 2.4 is needed only tripled**, 3(a + c + d) ≡ V² − 9s − 3 (mod p), which is uniform in the parity of k:
   the λ ∈ {0, 1, 2} of §7(b), the permutation ρ′ ≡ ρ − 2λ of the middle lanes and the permutation κ of the square
   lanes never have to be identified (§6.3).
3. **Hypotheses H1b, H1c, H2 of Lemma 5.1/5.3 are not needed for injectivity inside a third or a half**: a size
   condition (m(e₀ + 12m) + 24s < p) suffices, by "a multiple of p of absolute value below p is 0" (§6.2). (A, B
   found H1b redundant.) On rows r ≥ 1 of thirds 1, 2 even pre-carry values in different columns are at least 2
   apart, so carries cannot merge two digits there: Lemma 5.2's loss Θ_a disappears.
4. **The margin analysis of Lemma 3.2 is unnecessary** with windows 12 (cube) and 8 (square): the tail is then
   below one unit of the last place by the trivial bound (sum of all coefficients)·b^{y−w}, and the generic digit
   lemma of F12 applies with margin 1/p^e. The digit X₁ = 0 in the lower square half needs no exclusion.
5. **Theorem 7.1's threshold is not sharp by hand**: see K0 above. For the public record: k = 37, 38, 39, 41 can be
   moved from "computed" to "by hand" (the 4/5 count; [c C] table).
6. PROOF §1 "δ_min ≤ δ < δ_min + 36 (even k)" is used here as δ ≤ δ_min + 35 for both parities (true: [c C e_facts]).

## 1. The final statements (compiled) and the bridge (D-1)

```lean
-- Main (all proved from the lemmas of the other modules)
theorem theoremT {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k
      ∧ Gset k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset
      ∧ 3 * 2 ^ k ≤ 4 * (Gset k).card
theorem conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)
theorem conj6_family : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n
```

### 1.1 His definitions, literally (commit `7eb2feab`; `Check.lean` has both unfoldings as `rfl`)

- `Niceness.I b = (Finset.range (b ^ ((b - 2) / 5 + 1))).filter (fun n => len b (n²) + len b (n³) = b)`,
  `len b x = (Nat.digits b x).length`. The range is no restriction: if the length equation holds then
  n < b^{(b−2)/5+1} (`mem_I`, proved in `LEAN610/conj6/Conj6/Bridge.lean`, copied). So **membership = the length
  equation**.
- `Niceness.distinctLetters b n = (Nat.digits b (n²) ++ Nat.digits b (n³)).toFinset.card`. `Nat.digits` has no
  leading zeros and is least significant first; a value is counted iff it is the digit of n² at a position
  < len(n²) or of n³ at a position < len(n³). For i < len(N): dig(N, i) ∈ `Nat.digits b N` (`digit_mem`, from
  `Nat.getD_digits`). So **any finite set of values dig(n^e, i) with i below the length is a subset of the
  letters**, and its cardinality is a lower bound for `distinctLetters`.
- `powTwoFamily = {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}`. His `conj6` quantifies over every `Admissible b`; the
  family-restricted corollary `conj6_family` replaces `Admissible b` by `b ∈ powTwoFamily` and nothing else
  (θ = 3/4 > 1 − 1/e by `Real.exp_one_lt_d9`, as in the conj6 package). His `conj6constructive` (a RAM program,
  every b ∈ ℬ) is **not** addressed: it needs the small bases as well.

### 1.2 Lengths and positions (`root_bounds`, `root_lens`, `root_len`, `pos_lt`; PROOF Lemma 1.2)

pn = c*p³b^{L−3} + G with G = Σ_{ι≤s} A_ι b^{(s−ι)m}, 0 ≤ A_ι < p³ (§4.1). So G < 2p³b^E and
N₁ := G/p < 2p²b^E ≤ b^{E+2} ≤ b^{L−1} (E + 3 ≤ L), hence
**c*p²b^{L−3} ≤ n < (c* + 2)p²b^{L−3}** (b² ≤ 2p²). By residue of k mod 4 (`HeadOK k`; b mod 5 = 2, 4, 3):

| k mod 4 | 5L | len(n²) | len(n³) | head inequalities used (`HeadOK`) |
|---|---|---|---|---|
| 1 | b + 3 | 2L − 1 | 3L − 2 | 2 ≤ c*, (c* + 2)³ ≤ b |
| 3 | b + 2 | 2L − 1 | 3L − 1 | (c* + 2)² ≤ b, b⁷ ≤ c*³p⁶, (c* + 2)³ ≤ b² |
| 2 | b + 1 | 2L | 3L − 1 | b⁵ ≤ c*²p⁴, c* + 2 ≤ b, b⁷ ≤ c*³p⁶, (c* + 2)³ ≤ b² |

each length by `len_eq` (bˡ ≤ b·x and x < bˡ; proved in the conj6 package, copied). The sum is b in each row.
`cstar k = Nat.findGreatest (fun c => c ^ 5 ≤ 2 ^ (k * tnum k)) (2 ^ k)`, so with e = ⌊k·t/5⌋: 2ᵉ ≤ c* < 2^{e+1};
every head inequality follows from these two bounds and k ≥ 36 (e.g. (c* + 2)³ ≤ 2^{3e+6} ≤ b² ⟸ 3⌊3k/5⌋ + 6 ≤ 2k;
c*³ ≥ 2^{3e} ≥ 2b and 2p⁶ ≥ b⁶ give b⁷ ≤ c*³p⁶) (`head_of_ge`). [c C head_of_ge: 36 ≤ k ≤ 620; c F: lengths on the
real numbers, k = 14, 15, 18, 19, 22, 23.]
**Positions.** Every used position is ≤ 3E − 1 (cube) resp. 2E − 1 (square), and len(n³) ≥ 3L − 2 ≥ 3E + 7,
len(n²) ≥ 2L − 1 ≥ 2E + 5: **no leading zero is ever read** (`pos_lt`).

### 1.3 T implies the target (`Main.lean`, compiled)

`Gset k` is the union of five images `f_F '' I_F` of formula digits (§2.4). `dig_T0 … dig_S1` say that each formula
digit is dig(n^e, pos) at a used position; `pos_lt` puts the position below the length; `digit_mem` makes it a
letter. So `Gset k ⊆ (word …).toFinset` (`Gset_sub`), `distinctLetters ≥ |Gset k|`, and `count_main` gives 3·2ᵏ ≤
4·|Gset k|. Membership in `I` is `mem_I` with `root_len`. ∎

## 2. How the formal proof is shaped (the representation decisions)

1. **The root is a `def` by closed formulas** (`F6A/Defs.lean`): j = 4(k/12) − ε(k mod 4); `third p y` is the
   x ∈ [0, p) with 3x ≡ y (mod p), by one formula for both parities
   (`if p % 3 = 0 then r / 3 else (r + (2 r) % 3 * p) / 3`, r = y mod p); h, z, T_ι are `third` of their numerators;
   the even-k adjustments of a, c are `+ ((κ₀ − a₀) % 3).toNat`, `+ ((1 − s − κ₂ − c₀) % 3).toNat`; c* is a
   `Nat.findGreatest`. No case distinction on the parity of k occurs outside the module `Params`.
2. **Everything about the reset is proved for abstract integers under one relation package** `Rel` (eight
   relations: 3h = v₀ + κ₀p, 3z = κ₂p − v₂ − m, 3D = Jp − m, three congruences "3T ≡ …" modulo p, the
   synchronisation p | mV + D(2V − sm) + 3, B ≡ 1 + mp + βp² mod p³). T enters only through 3T modulo p, so the
   two parities need the same proof; `rel_of_side` supplies the package for the parameters of k.
3. **Prefix residues are prefix values of a polynomial**: A = `polyOf s (Ac …) : ℤ[X]`,
   `pre f B t = Σ_{ν≤t} f.coeff ν · B^(t−ν)`; W_t is `pre (A ^ 3) B t`. The middle third is stated in signed form,
   W_{s+i} ≡ −2 − p(v₀ + v₂) + p²(d + 1 + i): v₁ᶜ, w₁ and the base-p digits X₀, X₁ of PROOF Lemma 4.1 never appear.
4. **"The digit at position y is the formula" is an equation between natural numbers**:
   `Niceness.dig (2^k) (root k ^ 3) (posC k a i r) = cdig p y l` with
   `cdig p y l = (y mod p) + [p³ ≤ p²·(y mod p) + (p+1)·l]`, where x = l + p²·(y mod p) is the orbit value
   (l = x mod p² depends on the third and the row only; y is an explicit integer, not reduced). Squares: `sdig`.
   The carry is never evaluated except in third 0, where it is shown to vanish.
5. **Used rows are uniform**: `rowsC k` = rows r with r + 12 < m, (r + ρ) mod m + 12 < m, (r + ρ₂) mod m + 12 < m
   (all three windows in all three thirds); `rowsS k` the same with 8 and the first two conditions.
6. **Counting is cardinalities of images of injective maps on `Finset (ℕ × ℕ)`** (block, row):
   `IS k = range s ×ˢ rowsS k` (both square halves), `IT02 k = range s ×ˢ {r ∈ rowsC | r % 4 ∈ {1, 2}}` (thirds 0
   and 2), `IT1 k` = the pairs of `range s ×ˢ {r ∈ rowsC | 1 ≤ r}` whose phase lies in the window `selT1` (third 1).
   `Gset k` is the union of the five images. |Gset k| = 2|IS| + 2|IT02| + |IT1| (`Gset_card`).
7. **Disjointness of two families is by phase**: for every family, 3·digit ≡ Φ (mod p) with an explicit integer
   Φ in one of eight integer intervals ("bands") that are pairwise disjoint and lie in a window shorter than p
   (`band_order`); two digits with different Φ less than p apart are different (`phase_sep`). No lane, no
   permutation, no wrap-around, no real number.
8. **The final inequality is integer arithmetic**: 3·2ᵏ + 12Λ + 564s ≤ 16sm (`final_ineq`), from the identity
   m(p − 5(E + V)) = 45b, the bound `Lam_le` and the two size classes of `m_class`.

## 3. Parameters (`Params`; PROOF §1, Lemma 1.1; referee gaps A1, B1, B3)

### 3.1 The closed form of j

2 has order 4 modulo 5 and 2¹² ≡ 1. With k = 12q + r₁₂ and ε = 0, 1, 2 for k ≡ 3, 1, 2 (mod 4), j = 4q − ε:
5 | p − γ2^{k−j} because 2^{k−j} = 2^{8q + r₁₂ + ε} ≡ 2^{r₁₂+ε} and 2ᵏ ≡ 2^{r₁₂} (mod 5) (nine cases, `decide`), and
m³ = μ³2^{12q−3ε} = (μ³/2^δ)·b with δ = r₁₂ + 3ε:

| k mod 12 | 1 | 5 | 9 | 3 | 7 | 11 | 2 | 6 | 10 |
|---|---|---|---|---|---|---|---|---|---|
| δ | 4 | 8 | 12 | 3 | 7 | 11 | 8 | 12 | 16 |
| m³/b | 125/16 | 125/256 | 125/4096 | 125/8 | 125/128 | 125/2048 | 3375/256 | 3375/4096 | 3375/65536 |
| m at q = 3 | 10240 | 10240 | 10240 | 20480 | 20480 | 20480 | 15360 | 15360 | 15360 |

Hence `m_class`: (m³ ≤ 16b ∧ m ≥ 15360) for k ≡ 3, 2 (mod 12), (m³ ≤ 8b ∧ m ≥ 10240) otherwise, for k ≥ 36
(q ≥ 3, t := 2^{4q} ≥ 4096, m = μt/2^ε). This equals the written canonical member (unique j with
b/216 ≤ m³ < 512b/27) [t_agree.py: 288 admissible k in 14…399, 0 differences].

### 3.2 Structure facts (every k with `Side k`; all tested for every such k ≤ 420 [c C])

`Side k` (a `structure`): 12 ≤ k, 4 ∤ k, γ2^{k−j} < p, 2 ≤ s, V ≤ v₀, v₀ + v₂ + 2m ≤ p, E + 3 ≤ L, c* + s + 1 ≤ b.
It holds for every admissible k ≥ 14 except 17, 21 [c C], which is why the statements can be tested on small members.

- `F_eq`: 5F = p − γ2^{k−j} exactly, F = E + V, V < m, and γ2^{k−j}·m = γμ·2ᵏ = 45b: **m(p − 5(E + V)) = 45b**.
- `m_dvd`: 4 | m, m ≥ 40 (j ≥ 2). `J_st`: J ∈ {1, 2}, 3D + m = Jp, 3·st = m + 2Jp (st = m + 2D).
- `pp_mod`: p ≡ 0 (mod 3) for even k, ≡ 1 for odd k; p odd; 5 ∤ p. `third_spec`: 3·third p y ≡ y (mod p) and
  third p y < p, provided 3 | (y mod p) when 3 | p.
- `e_facts` (PROOF Lemma 1.1 (iii), referees' ranges): e₀ odd; e₂ = e₀ − 12V, e₁ = e₀ − 6V;
  e₀ ≥ s + 6V − 30, e₀ ≥ s + 12V − 66, e₀ ≤ s + 12V + 5. *Proof.* δ := e₀ − s − 6V; v₀ is the least integer with
  δ ≥ δ_min = max(6V − 66, −30), raised by at most 2 for even k, so δ_min ≤ δ ≤ δ_min + 35; e₀ = 12v₀ − p is odd.
  Consequences: e₁ ≥ s − 30, e₂ ≥ s − 66, e₂ ≤ s + 5, e₁ ≤ s + 6V + 5.
- `a_bounds`: 16p − 180 ≤ 360a ≤ 16p + 900, 28p − 180 ≤ 360c ≤ 28p + 900 (a₀ = ⌊(4p + 45)/90⌋ = nint(16p/360),
  plus at most 2).
- `coef_range`: h, D, T_ι < p and 1 ≤ z < p (z = 0 would need p | v₂ + m, and 0 < v₂ + m < p).
- `rel_of_side`: the package `Rel` with B = 2^{km}. h3, z3, T-congruences: `third_spec`; for even k the residues are
  divisible by 3 because 3 | p, m, F, V, v₀ (by definition), v₂, β = C(m, 2), J = 1, κ₀ = 0, κ₂ = 1, and a ≡ κ₀,
  c ≡ 1 − s − κ₂ (mod 3) by the adjustments (PROOF Lemma 1.1 (ii), (iv)). **Gm** (the synchronisation Γ ≡ −3):
  3(mV + D(2V − E) + 3) = m(V + E) + 9 + Jp(2V − E) = p·[(μ′2ʲ − 9) + J(2V − E)], μ′ = μ/5, because
  mF + 9 = (μ′2ʲ − 9)p (from 5mF = μ2ʲp − 45(p + 1)); if 3 ∤ p then 3 divides the bracket; if 3 | p then μ′ = 3 and
  3 | V, E, so again. **Bm**: 2^{km} = (p + 1)ᵐ ≡ 1 + mp + C(m, 2)p² (`pow_b_mod_cube`).
- `dd_facts`: `dd k` is the intercept of `cube_prefix1` (V = v₀ − v₂ as V ≤ v₀), and 3d ≡ −3a − 3c + V² − 9s − 3
  (`three_d`).

### 3.3 Size facts (k ≥ 36; all tested for 36 ≤ k ≤ 620 [c C])

Throughout: m ≥ 10240, m³ ≤ 16b, so m² ≤ 16b/m ≤ b/640; s = E/m ≤ p/(5m); E ≤ p/5 − V.

- `side_of_ge`: γ2^{k−j} = 45b/m < p; s ≥ F/m − 1 ≥ b/(6m) ≥ m²/96 ≥ 2; V < m ≤ v₀; v₀ + v₂ = (p + e₁)/6 and
  e₁ ≤ s + 6m + 5 give v₀ + v₂ + 2m ≤ p; E ≤ (b − 1)/5 − 9b/m ≤ L − 3; c*⁵ ≤ b³ gives c* ≤ b/4 and s ≤ b/4.
- `big_of_ge` (the structure `Big k`: 4 | m; e₂ ≥ 0; s ≤ e₀ + 30, s ≤ e₁ + 30, s ≤ e₂ + 66;
  m(e₀ + 12m) + 24s < p; E + 3m < p; the chain c2, c3, c4, c5, c6, c7, c8 and `car` of §6.3). Each is a linear
  inequality in p after the substitutions 12v₀ = p + e₀, 12v₂ = p + e₂, the bounds of `e_facts`, `a_bounds`, E ≤ p/5
  and m(e₀ + 6m)/4 ≤ E/4 + 4.5m² + 1.25m; the gaps are ≥ p/60 against terms O(m² + s + m) ≤ p/100 (§6.3 lists the
  eight reductions). Smallest gap met: p/60 exactly in the limit, 0.01667·p [c C].
- `Lam_le`, `final_ineq`: §6.5.

## 4. Digits on used positions (`Expand`; PROOF §3, Lemmas 3.1, 3.2, 4.1, 4.3)

### 4.1 The expansion (`AN_cast`, `p_root`, `GG_pow`)

A_ι = [ι = 0] − [ι = s] + pH_ι + p²T_ι ∈ [0, p³) (A_s ≥ p − 1 as z ≥ 1). p·(bᴱ − 1)/p = B^s − 1, so
**p·n = c*p³·b^{L−3} + G, G = Σ_{ι≤s} A_ι B^{s−ι}** (`p_root`). With A = Σ A_ιX^ι ∈ ℤ[X] (`Apoly k`),
G^e = Σ_{ν ≤ es} [A^e]_ν B^{es−ν} (`rev_mul`: the reversed evaluation is multiplicative, by `Polynomial.reflect_mul`
or directly), the coefficients are ≥ 0 and add up to (ΣA_ι)^e ≤ ((s + 1)p³)^e (`GG_pow`).

### 4.2 The split at a used position (`split_sum`, `window`, `cube_split`, `sq_split`)

Cube, block t < 3s, row r ∈ `rowsC`, Y := (3s − t)m − r (the position above the digit, y = Y − 1). With
K = c*p³, P₀ = L − 3 = E + o:

(pn)³ = Σ_ν [A³]_ν b^{(3s−ν)m} + 3K·Σ_ν [A²]_ν b^{P₀+(2s−ν)m} + 3K²·Σ_ι A_ι b^{2P₀+(s−ι)m} + K³b^{3P₀}.

`window`: for a class of positions π₀ + jm (j ∈ ℕ) and Y = Mm − r: if (r + π₀) mod m + w < m then every position
is ≥ Y or < Y − w. The three classes have π₀ ≡ 0, o, 2o (mod m): exactly the three conditions of `rowsC` with
w = 12; 3P₀ ≥ 3E ≥ Y. `split_sum`: the terms at positions ≥ Y are b^Y times an integer, the others add up to
at most b^{Y−w−1}·(sum of their coefficients). The sum of all coefficients is (K + ΣA_ι)³ ≤ (p³(c* + s + 1))³ ≤
p⁹b³ < b¹². So (pn)³ = Z·b^Y + R with **R < b^{Y−1}**, and Z ≡ b^r·`pre (A³) B t` (mod p³): the grid terms above Y are
those with ν ≤ t, b^{(3s−ν)m − Y} = b^r B^{t−ν}; every other term above Y carries the factor K = c*p³.
Squares: the same with [A²], 2K·ΣA_ι b^{P₀+(s−ι)m}, K²b^{2P₀}, w = 8, coefficient sum ≤ p⁶b² < b⁸.
[c E cube_split, sq_split: sampled positions at k = 14 … 23; c A split_sum, window.]

### 4.3 The digit (`dig_of_approx`, `pre_unit`, `cube_raw`, `sq_raw`, `cube_floor`; `pre_unit`, `cube_raw`, `sq_raw` are proved)

`dig_of_approx` (F12): Q·N = Z·b^{y+1} + R with 0 ≤ R < b^y and Q ∤ bZ give dig(N, y) = ⌊b(Z mod Q)/Q⌋. Here
Q = p^e, N = n^e; Q ∤ bZ because Z ≡ W_t ≡ 1 or −2 (mod p) and p is odd (`pre_unit`). So
**dig(n³, y) = ⌊b·x/p³⌋, x = (b^r·W_t) mod p³** (`cube_raw`). `cube_floor`: if x < p³, x ≡ l + p²y (mod p³),
0 ≤ l < p², then x = l + p²Y with Y = y mod p, bx = p³Y + [p²Y + (p + 1)l] and the bracket is < 2p³:
⌊bx/p³⌋ = Y + [p³ ≤ p²Y + (p + 1)l] = `cdig p y l`. Same for squares (`sq_floor`, `sdig`).
[c A cube_floor, sq_floor: exhaustive for small p; without l < p² it fails.]

### 4.4 The five formulas (`dig_T0` … `dig_S1`; all five are proved from `cube_raw`/`sq_raw` and the prefixes)

b^r ≡ 1 + rp + C(r, 2)p² (mod p³) (`pow_b_mod_cube`). With the prefixes of §5 (w := v₀ + v₂, st := m + 2D):

| family | position | W_t (mod p³ resp. p²) | l | y |
|---|---|---|---|---|
| T0 | (3s − i)m − 1 − r | 1 + pv₀ + p²(a − 2i) | 1 + p(v₀ + r) | a − 2i + rv₀ + C(r, 2) |
| T1 | (2s − i)m − 1 − r | −2 − pw + p²(d + 1 + i) | p² − 2 − p(w + 2r) | d + i − rw − 2C(r, 2) |
| T2 | (s − i)m − 1 − r | 1 + pv₂ + p²(c + i) | 1 + p(v₂ + r) | c + i + rv₂ + C(r, 2) |
| S0 | (2s − i)m − 1 − r | 1 + p(2h + i·st) | 1 | 2h + i·st + r |
| S1 | (s − i)m − 1 − r | −1 + p(y₁₀ + 1 − i·st) | p − 1 | y₁₀ − i·st − r, y₁₀ = 2z + (s − 1)st + m − 1 |

Each line is one multiplication modulo p³ (the product minus l + p²y is p³ times an explicit integer; in the
proved theorems the witness is written out) and the range of l: v₀ + m ≤ p, v₂ + m ≤ p, w + 2m ≤ p
(`Side.vm`). [c E: every used position of the real n², n³: k = 14, 15, 18, 19 (ivory), 22 (810,840 raw + 810,840
formula digits), 23 (2,660,750): 0 mismatches. Control: on the rows excluded by the window rule the formula
fails in 58 % of the positions.]

## 5. The prefix residues (`Prefix`; PROOF Lemmas 2.1–2.4), on paper in the abstract form

Let p, m, s ≥ 2 and integers h, z, D, J, κ₀, κ₂, v₀, v₂, a, c, β, T_0 … T_s, B satisfy `Rel`; V := v₀ − v₂;
H = (h, D, …, D, z), Ĥ = H + pT, u = 1 − X^s, A = u + pĤ.

**Coefficients** (`coeff_H2`, `coeff_A3`, `coeff_A2`). A³ ≡ u³ + 3pu²Ĥ + 3p²uH² (mod p³), A² ≡ u² + 2puH (mod p²)
(`ring`, then drop p³ resp. p²), and multiplication by X^{js} shifts coefficients (`Polynomial.coeff_X_pow_mul'`):

  [A³]_ν ≡ [u³]_ν + 3p(Ĥ_ν − 2Ĥ_{ν−s} + Ĥ_{ν−2s}) + 3p²([H²]_ν − [H²]_{ν−s}),  [u³] = δ₀ − 3δ_s + 3δ_{2s} − δ_{3s};

[H²]_ν = h² (ν = 0); 2hD + (ν − 1)D² (0 < ν < s); 2hz + (s − 1)D² (ν = s); 2zD + (2s − 1 − ν)D² (s < ν < 2s);
z² (ν = 2s) (`Polynomial.coeff_mul`, `Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk`, a piecewise-constant sum).

**Recurrence** (`pre_succ`): W_{t+1} = B·W_t + [A³]_{t+1}; B ≡ 1 + mp + βp².

**Third 0** (`cube_prefix0`). W₀ = 1 + 3ph + 3p²(T₀ + h²) = 1 + pv₀ + p²(κ₀ + 3T₀ + 3h²) ≡ 1 + pv₀ + p²a (h3, T0).
Step 0 < ν < s: B(1 + pv₀ + p²w) + 3pD + 3p²T_ν + 3p²(2hD + (ν − 1)D²), and 3pD = Jp² − mp (D3):
= 1 + pv₀ + p²(w + mv₀ + β + J + 3T_ν + 6hD + 3(ν − 1)D²) ≡ 1 + pv₀ + p²(w − 2) (Ti). So W_i ≡ 1 + pv₀ + p²(a − 2i).

**Into third 1.** B·W_{s−1} + [A³]_s, [A³]_s = −3 + 3p(z − 2h) + 3p²(T_s − 2T₀ + 2hz + (s − 1)D² − h²),
3p(z − 2h) = −p(v₂ + m + 2v₀) + p²(κ₂ − 2κ₀): the sum is −2 − p(v₀ + v₂) + p²·w′ with
w′ = a − 2s + 2 + mv₀ + β + κ₂ − 2κ₀ + 3T_s − 6T₀ + 6hz + 3(s − 1)D² − 3h² ≡ −a − c + 3 − 3s + mV + 3(h + z)² +
3(s − 1)D² = d + 1 (Ts, T0).

**Third 1** (`cube_prefix1`). Step ν = s + ι: [A³]_ν = −6pD − 6p²T_ι + 3p²(2(z − h)D + (s − 2ι)D²), −6pD = 2mp − 2Jp²;
B(−2 − p(v₀ + v₂) + p²w) + … = −2 − p(v₀ + v₂) + p²(w − m(v₀ + v₂) − 2β − 2J − 6T_ι + 6(z − h)D + 3(s − 2ι)D²),
and with −6T_ι ≡ 4 + 2mv₀ + 2β + 2J + 12hD + 6(ι − 1)D² the increment is 4 + Γ′,
Γ′ = mV + 6(h + z)D + 3(s − 2)D². By h3, z3: 3(h + z) = V − m + (κ₀ + κ₂)p, and by D3: 3D ≡ −m; hence
6(h + z)D ≡ 2(V − m)D and 3(s − 2)D² ≡ −(s − 2)mD, so **Γ′ ≡ mV + D(2V − sm) ≡ −3** (Gm). Increment +1:
W_{s+i} ≡ −2 − p(v₀ + v₂) + p²(d + 1 + i).

**Into third 2.** B·W_{2s−1} + [A³]_{2s}, [A³]_{2s} = 3 + 3p(h − 2z) + 3p²(T₀ − 2T_s + z² − 2hz − (s − 1)D²),
3p(h − 2z) = p(v₀ + 2v₂ + 2m) + p²(κ₀ − 2κ₂): the sum is 1 + pv₂ + p²·w″,
w″ = d + s − m(v₀ + v₂) − 2β + κ₀ − 2κ₂ + 3T₀ − 6T_s + 3z² − 6hz − 3(s − 1)D² ≡ c (T0, Ts and the definition of d;
no other relation).

**Third 2** (`cube_prefix2`). Step: increment mv₂ + β + J + 3T_ι − 6zD − 3(s − 1 − ι)D² ≡ −2 − Γ′ ≡ +1.

**Squares** (`sq_prefix`; no relation needed beyond B ≡ 1 + mp mod p²). W′₀ = 1 + 2ph; step (1 + mp)(1 + py) + 2pD;
at s: (1 + mp)(1 + p(2h + (s − 1)st)) − 2 + 2p(z − h) = −1 + p(2z + (s − 1)st + m); then steps −2pD.

**The anchor, tripled** (`three_d`). 3d = −3a − 3c + 6 − 9s + 3mV + 9(h + z)² + 9(s − 1)D² ≡ −3a − 3c + 6 − 9s + 3mV
+ (V − m)² + (s − 1)m² = −3a − 3c + 6 − 9s + V² + m(V + sm), and 3·(Gm) with D3 gives m(V + sm) ≡ −9.

In Lean each step is `Int.ModEq` unfolded to divisibility and closed by `linear_combination` with the witnesses of
the relations (the pattern compiles in `dig_T0`, `dig_T1`). [c B: 600 random abstract instances of `Rel` (p ∈ [4, 60], 291 of them with 3 | p,
s ≤ 6, coefficients of either sign): 0 failures in 8,934 coefficients (each table) and 7,134 cube
prefixes; control: with Gm violated the prefixes of thirds 1, 2 fail in 109 of 109 instances. Real members k = 14, 15, 18, 19, 22: 0
failures in 13,017 coefficients and 21,670 prefixes.]

## 6. The count (`Inj`, `Count`; replaces PROOF §5 and Theorem 7.1)

### 6.1 Carries

`cdig p y l = Y + carry`, carry ∈ {0, 1} nondecreasing in Y for fixed l. Hence: with the same l the digit is
injective in Y (`cdig_inj`, `sdig_inj`); if two cube digits are equal then Y = Y′, or Y = Y′ + 1 and the larger
one has no carry (`cdig_near`); 3·digit ≡ 3y + 3·carry (mod p) (`cdig_phase`, `sdig_phase`); for l = p − 1 the square
digit is 0 or Y + 1 (`sdig_top`); no carry when p²Y + (p + 1)l < p³ (`cdig_nocarry`).

### 6.2 Injectivity inside a family (`inj_T0` … `inj_S1`, abstract; `injOn_*`)

All five have the same proof shape: an equation between pre-carry values modulo p, multiplied by 12, 6 or 3,
becomes "(small integer) = (integer)·p" with |small| < p, so both sides vanish.

- **T0** (`inj_T0`): 12v₀ = p + e₀, e₀ odd, e₀ ≥ 0, s ≤ e₀ + 30, m(e₀ + 12m) + 24s < p. If
  −2Δi + Δr·v₀ + C(r, 2) − C(r′, 2) = Np then Δr(e₀ + 6(r + r′ − 1)) − 24Δi = (12N − Δr)p, so both are 0. Δr = 0 gives
  Δi = 0. Otherwise (Δr = 12N > 0, say) N(e₀ + 6(r + r′ − 1)) = 2Δi; the bracket is odd, so N ≥ 2, r ≥ 24 and
  2Δi ≥ 2(e₀ + 138) > 2s: impossible. (Third 0 has no carry on the rows used, §6.3, so its digits are its values.)
- **T2** (`inj_T2`, for the digits, any function l of the row): 12v₂ = p + e₂, e₂ ≥ 0, s ≤ e₂ + 66,
  m(e₂ + 12m) + 12s + 12 < p, **rows r, r′ ≥ 1**. Equal digits give y − y′ ≡ ε ∈ {−1, 0, 1} (`cdig_near`);
  Δr(e₂ + 6(r + r′ − 1)) + 12Δi − 12ε = (12N − Δr)p = 0. Δr = 0: Δi = ε; ε = 0 is the same position, ε = ±1 is the
  same column with adjacent values, where the carry is monotone: no collision. Δr = 12N ≥ 12:
  N(e₂ + 6(r + r′ − 1)) = ε − Δi ≤ s, but e₂ + 6·13 ≥ s + 12. [control: with row 0 allowed and e₂ = s − 66 it fails.]
- **T1** (`inj_T1`, `inj_T1y`): 6w = p + e₁, e₁ ≥ 0, s ≤ e₁ + 30, m(e₁ + 12m) + 6s + 6 < p, rows ≥ 1:
  −Δr(e₁ + 6(r + r′ − 1)) + 6Δi − 6ε = (6N + Δr)p = 0; Δr = 6M ≥ 6 gives M(e₁ + 6·7) = Δi − ε ≤ s < e₁ + 42.
- **S0, S1** (`inj_S0`, `inj_S1`): 3·st = m + 2Jp, J ∈ {1, 2}, sm + 3m < p. Δi·st + Δr = Np gives
  Δi·m + 3Δr = (3N − 2JΔi)p = 0, so 3 | Δi, Δi = 3q, qm + Δr = 0, q = 0. The digit is injective in the value
  (`sdig_inj`).

`injOn_S0 … injOn_T2` (k-level, under `Side k`, `Big k`) instantiate these with `e_facts`, `J_st`, `Big`.
[c D: 700 random instances each, brute force over all pairs, 0 failures; controls: e₀ even 148/245 fail; p < sm
94/141 fail. c G: brute force on the real members k = 18, 19, 22, 23, 25 (up to 6,082,752 positions per family).]

### 6.3 Phases and bands (`ph_S0` … `ph_T1`, `phT1_pre`, `band_order`, `disj_of_ph`, `Gset_card`)

Tripling removes every division by 3 (h3, z3, 3·st = m + 2Jp, `three_d`) and 12v₀ = p + e₀, 12v₂ = p + e₂,
6(v₀ + v₂) = p + e₁ fold the rows: 3y ≡ Φ (mod p) with

- Φ_S0 = 2v₀ + i·m + 3r;  Φ_S1 = E − 2v₂ − i·m − 3 − 3r;
- Φ_T0 = 3a − 6i + ⌊r/4⌋e₀ + 3(r mod 4)v₀ + 3C(r, 2);  Φ_T2 = 3c + 3i + ⌊r/4⌋e₂ + 3(r mod 4)v₂ + 3C(r, 2);
- Φ_T1 = p − 3a − 3c + V² − 9s − 3 + 3i − ⌊r/2⌋e₁ − 3(r mod 2)(v₀ + v₂) − 6C(r, 2)

(`PhiS0 … PhiT1`; e.g. 3rv₀ = ⌊r/4⌋(p + e₀) + 3(r mod 4)v₀). 3·digit ≡ Φ + 3·carry. For i < s, r < m, 4 | m,
e₂ ≥ 0 the phases with their carries lie in the bands (units U = p/180 in the last column, for orientation only):

| band | family, rows | lower end | upper end | ≈ U |
|---|---|---|---|---|
| 1 | S1 | `bS1lo` = −2v₂ − 2m | `bS1hi` = E − 2v₂ | [−30, 6] |
| 2 | T1, r odd, selected | `cutA` = `bS1hi` + 1 | `bT1hi` = p − 3a − 3c + V² − 6s − 3 − 3(v₀ + v₂) | [6, 24] |
| 3 | S0 | `bS0lo` = 2v₀ | `bS0hi` = 2v₀ + E + 2m | [30, 66] |
| 4 | T0, r ≡ 1 (4) | `bT0lo 1` = 3a + 3v₀ − 6s | `bT0hi 1` = 3a + 3v₀ + (m/4)(e₀ + 6m) | [69, 78] |
| 5 | T2, r ≡ 1 (4) | `bT2lo 1` = 3c + 3v₂ | `bT2hi 1` = 3c + 3v₂ + 3s + (m/4)(e₂ + 6m) | [87, 96] |
| 6 | T1, r even, selected | `cutBlo` = `bT2hi 1` + 1 | `cutBhi` + 3 = `bT0lo 2` − 1 | [96, 114] |
| 7 | T0, r ≡ 2 (4) | `bT0lo 2` = 3a + 6v₀ − 6s | `bT0hi 2` = 3a + 6v₀ + (m/4)(e₀ + 6m) | [114, 123] |
| 8 | T2, r ≡ 2 (4) | `bT2lo 2` = 3c + 6v₂ | `bT2hi 2` = 3c + 6v₂ + 3s + (m/4)(e₂ + 6m) | [132, 141] |

(⌊r/4⌋ ≤ m/4, 3C(r, 2) ≤ (m/4)·6m, 3i + 3·carry ≤ 3s.) Third 0 and third 2 use only the rows r ≡ 1, 2 (mod 4): the
rows ≡ 0, 3 are the lanes that the squares cover. Bands 2 and 6 are cut by definition at the ends where the
ideal bands touch their neighbours (`selT1`: Φ_T1 ≥ `cutA` for odd r; `cutBlo` ≤ Φ_T1 ≤ `cutBhi` for even r).
**`band_order`**: lo₁ ≤ hi₁ < lo₂ ≤ hi₂ < … < lo₈ ≤ hi₈ < lo₁ + p. Three of the strict inequalities are definitions;
the others are the fields of `Big`:

| field | inequality | reduces to (using `e_facts`, `a_bounds`, E ≤ p/5) |
|---|---|---|
| c2 | `bT1hi` < `bS0lo` | V² < p/30 + 6s + e₁/2 + e₀/6 |
| c3 | `bS0hi` < `bT0lo 1` | 2m + 6s + 2 < p/60 + e₀/12 |
| c4, c7 | `bT0hi ρ` < `bT2lo ρ` | (m/4)(e₀ + 6m) + 3ρV < 3(c − a), and 3(c − a) ≥ p/10 − 9, (m/4)(e₀ + 6m) ≤ p/20 + 4.5m² + 1.25m |
| c5 | `cutA` ≤ `bT1hi` | 0.9p + 6s + e₀/3 + 19 ≤ p |
| c6 | `cutBlo` ≤ `cutBhi` + 3 | 0.15p + 9s + 1.5m² + 1.25m + 11 ≤ 0.25p |
| c8 | `bT2hi 2` < `bS1lo` + p | 0.95p + 4s + 1.5m² + 3.25m + 11 < p |
| car | `bT0hi 2` + 3v₀ + 3m + 3 ≤ p | (56/60)p + 0.75e₀ + 4.5m² + 4.25m + 11 ≤ p |

**No carry in third 0** (`ph_T0`): 0 ≤ Φ_T0 ≤ `bT0hi 2` < p and 3Y ≡ Φ_T0 with 0 ≤ 3Y < 3p give 3Y ≤ Φ_T0 + 2p, so by
`car` Y + v₀ + r + 2 ≤ p, hence p²Y + (p + 1)(1 + p(v₀ + r)) < p³ (`cdig_nocarry`).
**Disjointness** (`disj_of_ph`, proved): digits of two families have phases in different bands, hence different and
less than p apart; `phase_sep`. With the five injectivities: |Gset k| = 2|IS| + 2|IT02| + |IT1| (`Gset_card`, proved
from these). [c G: `ph_*`, `phT1_pre`, `Gset_card` by brute force at k = 18, 19, 22, 23, 25 (at k = 25 the cuts are
active: |IT1| = 4,255,570 of 5,878,044, |Gset| = 22,308,866 = 2|IS| + 2|IT02| + |IT1| exactly); the band claims at
extreme and random (i, r) for every admissible 36 ≤ k ≤ 120 (816,255 instances); c C `band_order`.]

### 6.4 The cost of the cuts (`card_phase_le`, `card_IT1`)

`card_phase_le`: if y is injective modulo p on S and Φ ≡ 3y, at most 3L indices have Φ in an interval of L
integers (x ↦ (Φ(x), ⌊3·(y mod p)/p⌋) is injective into L × 3 values; the factor 3 is attained when 3 | p).
The pre-carry values of third 1 are injective (`inj_T1y`), and Φ_T1 ≥ `lowT1 k ρ` := (its constant for parity ρ) −
(m/2)(e₁ + 6m) on all rows, Φ_T1 ≤ p − 3a − 3c + V² − 6s − 6 on even rows (`phT1_pre`). So the positions removed
by `selT1` number at most 3Λ,

  Λ = `Lam k` = (cutA − lowT1 1)⁺ + (cutBlo − lowT1 0)⁺ + (p − 3a − 3c + V² − 6s − 6 − cutBhi)⁺   (`card_IT1`).

### 6.5 The final inequality (`card_rows`, `Lam_le`, `final_ineq`, `count_main`; `count_main` is proved)

`card_rows`: |rowsS| ≥ m − 16, |{r ∈ rowsC : r mod 4 ∈ {1, 2}}| ≥ m/2 − 36, |{r ∈ rowsC : r ≥ 1}| ≥ m − 37 (each
window removes at most 12 resp. 8 rows; 4 | m). So |Gset k| ≥ s(4m − 141) − 3Λ.

`Lam_le`: **2Λ ≤ 25m² + 44s + 16m + 140.** With 3v₀ + v₂ = p/3 + e₀/3 − V, 3a + 3c ≤ 11p/30 + 15, 6c + 3a ≤ 0.6p + 22.5,
6a + 3c ≥ p/2 − 4.5, (m/2)e₁ ≤ E/2 + 3mV + 2.5m, (m/4)e₂ ≤ E/4 + 1.25m, E ≤ p/5 − V, 3mV − V² ≤ 2m²:
- cutA − lowT1 1 = E + 3v₀ + v₂ + 3a + 3c − p − V² + 9s + 4 + (m/2)e₁ + 3m² ≤ 5m² + 9.34s + 4m + 21;
- cutBlo − lowT1 0 = 6c + 3a + 3v₂ − p − V² + 12s + 4 + (m/4)e₂ + (m/2)e₁ + 4.5m² ≤ 6.5m² + 12.25s + 3.75m + 28;
- the third term = p/2 − e₀/2 − 6a − 3c + V² − 2 ≤ m² + 3.

`final_ineq`: **3·2ᵏ + 12Λ + 564s ≤ 16sm.** 16sm = 16E = 3.2p − 144b/m − 16V (from m(p − 5(E + V)) = 45b), s ≤ b/(5m);
it suffices that 150m² + 309.6·b/m + 112m + 844 ≤ 0.2b. Class (m³ ≤ 16b, m ≥ 15360): 150m² ≤ 2400b/m and
2709.6/15360 = 0.1764; class (m³ ≤ 8b, m ≥ 10240): 1509.6/10240 = 0.1474; the rest is below 10⁻⁵b.
[c C: `Lam_le`, `final_ineq` for every admissible 36 ≤ k ≤ 620; (s(4m − 141) − 3Λ)/b = 0.78020 (37), 0.77066 (38),
0.77421 (39), 0.79374 (41), 0.79574 (42), …, 0.79991 (61); below 36: 0.75062 (35), 0.73450 (34), 0.70279 (33).]

## 7. Constants: the written proof against the design

| object | written (PROOF, A, B) | here | why |
|---|---|---|---|
| threshold | k ≥ 42 by hand, 29–41 and 27 computed | **k ≥ 36 by hand** | §0, §6.5 |
| canonical j | unique j in a window, existence by computation to 2000 + referees' argument | closed form 4⌊k/12⌋ − ε | §3.1 |
| windows | 9 (cube), 6 (square), per third; margin ≥ 1/(6p) | 12, 8, uniform in the thirds; margin 1/p^e | §4.2, obs. 4 |
| digit | Y + [Y ≥ θ_a(r)], base-p digits X₀, X₁, X₂, four cases | `cdig p y l`, one formula | §4.3 |
| middle third | U₁ = (p − 2) + p·v₁ᶜ, slope via w₁ = v₁ᶜ + 1 | −2 − p(v₀ + v₂), slope −(v₀ + v₂) | §2.3 |
| anchor | a + c + d ≡ V²/3 − 3s − 1, λ ∈ {0, 1, 2} | 3(a + c + d) ≡ V² − 9s − 3 | obs. 2 |
| injectivity | lanes, extents, H1a–H1c, H2 | size bound, "multiple of p below p" | §6.2 |
| carries | loss Θ_a ≤ 4m | none (rows ≥ 1; third 0 without carry) | obs. 3 |
| packing | 5/6: all lanes, 27 contact pairs, overlaps ≤ p/6 + 27(2η* + 2) | 4/5: rows ≡ 1, 2 (mod 4) of thirds 0, 2; eight disjoint bands | §6.3 |
| error | 342s + 162m² + 279m + 438 | 141s + 3Λ ≤ 207s + 37.5m² + 24m + 210 | §6.5 |
| real numbers | U = p/180, x = m/b^{1/3}, η* | none (integers; two size classes) | §2.8 |

## 8. Architecture

### 8.0 The package

Final package `conj6a` (library `F6A`), `lean-toolchain` v4.36.0, `lakefile.toml` requiring mathlib `v4.36.0` and
`niceness-conjectures` at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (`subDir = "conjectures/lean"`), as the scratch
package; `.lake/packages` linked to `conj5f`'s; no `WeylTop`, nothing analytic. Namespace `F6A`; nothing is defined in
`Niceness`. `leanOptions = {autoImplicit = false}`.

### 8.1 Modules (lines: now = in the scratch package; est. = after proofs)

| module | contents | statements (sorry) | now | est. |
|---|---|---|---|---|
| `Defs` | parameters, `root`, `cdig`/`sdig`, formulas, phases, bands, index sets, `Gset`, `Side` | — | 194 | 194 |
| `Arith` | `dig_of_approx`, powers of b (proved, from F12); floors; carries; `phase_sep`; `card_phase_le`; `split_sum`; `window` | 17 (14) | 165 | 450 |
| `Prefix` | `Rel`, `polyOf`, `pre`; coefficient tables; prefixes; `three_d` | 13 (13) | 129 | 800 |
| `Params` | `HeadOK`, `Big`; structure facts; `rel_of_side`; size facts; `Lam_le`; `final_ineq` | 19 (17) | 140 | 1,150 |
| `Inj` | six abstract injectivity lemmas | 6 (6) | 57 | 380 |
| `Expand` | `AN`, `GG`, `Apoly`; `p_root`; splits; `pre_unit`, `cube_raw`, `sq_raw`, five digit theorems (proved) | 16 (5) | 552 | 1,000 |
| `Length` | `len_eq`, `mem_I` (copies); `root_bounds`, `root_lens`, `root_len`, `pos_lt` | 6 (6) | 44 | 300 |
| `Count` | `injOn_*`, `ph_*`, `band_order`, `Gset_card` (proved), `card_IT1`, `card_rows`, `count_main` (proved) | 17 (14) | 205 | 750 |
| `Main` | `Gset_sub`, `theoremT`, `conj6_constructive`, `conj6_family` (all proved) | 10 (0) | 129 | 129 |
| | | 104 (75) | 1,615 | ≈ 5,150 |

### 8.2 Dependency graph and reuse

`Defs` ← `Arith` ← `Inj`; `Defs` ← `Prefix` ← `Params`; (`Arith`, `Params`) ← `Expand` ← `Length`; (`Inj`, `Params`) ←
`Count`; (`Count`, `Length`) ← `Main`.

| ingredient | decision |
|---|---|
| digit by approximation | **reuse** `F12.dig_of_approx` unchanged (copied with proof) |
| bᵏ mod (b−1)², (b−1)³ | **reuse** `F12.pow_b_mod_sq`, `pow_b_mod_cube` (copied with proofs) |
| `F12` two-run lemmas, `inv_pow_*`, `nice_*` | not used |
| length from two inequalities, range of `I b` | **reuse** `Conj6.len_eq`, `Conj6.mem_I` (`LEAN610/conj6/Conj6/Bridge.lean`; copy the proofs) |
| digit below the length is a letter | **reuse** `Conj6.digit_mem_digits` (copied as `digit_mem`, proved) |
| θ = 3/4 > 1 − 1/e | `Conj6.theta_ok` adapted (proved) |
| `Niceness.diverse_8`, `diverse_32` | not used (k = 3, 5 are outside the theorem) |
| `PUSH24/E/edge`, `LEAN610/conj6` equidistribution | nothing reusable: different mechanism |

## 9. The departures, in one list (each is proved in full above)

- D-1 the bridge through `Gset` (§1). D-2 closed-form j and nine ratios (§3.1). D-3 `third` and the relation
  package (§2.1, §3.2). D-4 windows 12/8, trivial tail, no margin (§4.2). D-5 `cdig`/`sdig` and the signed middle
  third (§4.3, §4.4). D-6 injectivity by size (§6.2). D-7 phases, eight bands, 4/5 packing (§6.3). D-8 the cuts and
  `card_phase_le` (§6.4). D-9 two size classes and K0 = 36 (§6.5).

## 10. Every lemma, by module (statements in Appendix C; mark; route; pointer)

**`Arith`** (leg A). `cube_floor`, `sq_floor` ★★ (§4.3; from the congruence get x = l + p^{e−1}·Y, both sides being in [0, p^e) and
congruent; then `Nat.div_eq_of_lt_le` in the two cases of the carry).
`cdig_inj`, `sdig_inj`, `cdig_near`, `cdig_nocarry`, `cdig_lt`, `cdig_phase`, `sdig_phase`, `sdig_top` ★ (unfold,
`split_ifs`, `omega` after naming Y; §6.1). `phase_sep` ★ (d = d′ would give p | Φ′ − Φ ∈ (0, p); `Int.le_of_dvd`). `card_phase_le` ★★ (`Finset.card_le_card_of_injOn` into `Finset.Icc … ×ˢ range 3`; §6.4).
`split_sum` ★★ (`Finset.sum_filter_add_sum_filter_not`, `Finset.mul_sum`, `pow_add`). `window` ★★ (write
r + π₀ = g + cm with `Nat.div_add_mod`; two cases on c + j ≥ M).

**`Inj`** (leg A). `inj_T0` ★★, `inj_T2` ★★★ (the ε-cases and the same-column case), `inj_T1` ★★ (as T2),
`inj_T1y` ★ (ε = 0), `inj_S0`, `inj_S1` ★★ (§6.2). Pattern: `Int.modEq_iff_dvd` → ⟨N, hN⟩; multiply; obtain
`(small : ℤ) = c * p`; then `Int.eq_zero_of_abs_lt_dvd : m ∣ x → |x| < m → x = 0`; WLOG r′ ≤ r by symmetry (state an asymmetric
auxiliary lemma first).

**`Prefix`** (leg P, the riskiest). `pre_zero`, `pre_succ` ★ (`Finset.sum_range_succ`). `coeff_polyOf`,
`natDegree_polyOf` ★ (`Polynomial.coeff_C_mul_X_pow` and the coefficient of a finite sum, by `simp [polyOf]`;
`Polynomial.finset_sum_coeff` is not a name of this Mathlib). `rev_mul` ★★ (§4.1). `coeff_H2` ★★,
`coeff_A3` ★★★, `coeff_A2` ★★ (§5: write A = 1 − X^s + C p * Ĥ as an identity of polynomials first:
`polyOf s (Ac …) = 1 - X ^ s + C (p:ℤ) * polyOf s (fun ι => Hc … ι + p * T ι)` by `ext ν`, `coeff_polyOf`).
`cube_prefix0`, `cube_prefix1`, `cube_prefix2` ★★★ (induction on i with the transition as base case; each step is
one `linear_combination`; prove first the six instances of `coeff_A3` at ν = 0, (0, s), s, (s, 2s), 2s, (2s, 3s) as
separate lemmas with the `if`s resolved). `sq_prefix` ★★. `three_d` ★ (`linear_combination`).

**`Params`** (legs S and Z). Leg S: `pp_succ`, `pp_mod` ★; `third_spec` ★★; `F_eq` ★★ (write k = 12q + r₁₂ and
split the nine classes, or prove 5 | p − γ2^{k−j} from 2⁴ ≡ 1 mod 5 by `Nat.pow_mod`); `m_dvd`, `J_st` ★;
`e_facts` ★★ (the `let` in `v0`; `Nat.div_add_mod`); `a_bounds` ★; `coef_range` ★★; `rel_of_side` ★★★ (eight
fields; the even case of the T-congruences and Gm: §3.2); `dd_facts` ★ (from `three_d`). Leg Z: `side_of_ge` ★★,
`m_class` ★★ (nine classes, §3.1), `big_of_ge` ★★★ (thirteen fields; `nlinarith` with the listed products, §3.3,
§6.3), `head_of_ge` ★★ (§1.2; `Nat.findGreatest_spec`, `Nat.findGreatest_is_greatest`), `Lam_le` ★★, `final_ineq` ★★
(§6.5).

**`Expand`** (leg X). Leg X: `AN_cast` ★, `p_root` ★★ (p | bᴱ − 1 by `Nat.geomSum_eq` or `pow_b_mod_sq`-style; split the sum of `AN` into the
three parts; the ±1 are the ends ι = 0, s), `GG_pow` ★★, `cube_split` ★★★ (§4.2: four applications
of `split_sum`, the positions by `window`), `sq_split` ★★ (a copy). `pre_unit`, `cube_raw`, `sq_raw` and the five digit
theorems are proved.

**`Length`** (leg L, short). `len_eq`, `mem_I` ★ (copy). `root_bounds` ★★, `root_lens` ★★ (three residues), `root_len` ★,
`pos_lt` ★ (§1.2).

**`Count`** (leg C). `injOn_S0 … injOn_T2` ★★ (from `Inj`; `injOn_T0` uses `ph_T0`.1), `ph_S0 … ph_T1`, `phT1_pre` ★★
(§6.3), `band_order` ★ (from `Big`, `e_facts`), `card_IT1` ★★ (§6.4: three applications of `card_phase_le` to the
filtered rows), `card_rows` ★★ (complement of at most three intervals modulo m; count by an injection).

## 11. Milestones

- **M0 (done):** the skeleton = the scratch package (`scratch-6a-snapshot/`): every module compiles with every
  statement; the compositions of §0.1 are proved.
- **M1 (riskiest first):** leg P (`Prefix`) and leg S (`Params`, structure). First stand-alone deliverable: the
  reset in Lean (`cube_prefix0/1/2` for abstract integers).
- **M2:** leg X (`Expand`, splits) and leg A (`Arith` + `Inj`). After M1 + M2 the five digit theorems are complete
  (their proofs exist): second deliverable, "the digits of n_k² and n_k³ on the used positions".
- **M3:** leg Z (`Params`, size) and leg L (`Length`).
- **M4:** leg C (`Count`), then the audit (`#print axioms conj6_constructive` = `[propext, Classical.choice,
  Quot.sound]`; no `native_decide`; statement against his definitions).

All legs work on the skeleton independently (each proves its own `sorry`s; no statement changes); two at a
time gives four rounds.

## 12. Estimate in relay legs

| leg | module(s) | statements | lines | mark |
|---|---|---|---|---|
| P | `Prefix` | 13 | ≈ 670 | ★★★ |
| S | `Params` structure | 11 | ≈ 620 | ★★★ |
| X | `Expand` splits | 5 | ≈ 600 | ★★★ |
| A | `Arith` + `Inj` | 20 | ≈ 600 | ★★ |
| Z | `Params` size | 6 | ≈ 520 | ★★ |
| L | `Length` | 6 | ≈ 260 | ★★ |
| C | `Count` | 14 | ≈ 550 | ★★ |

**Six legs** of 520–670 lines **and the short leg L** (measured legs of this kind: 14–30 minutes; allow 45 for P, S,
X), plus the audit. L can be given to the agent of leg A or Z after its own work.

## 13. Risks and open choices

### 13.1 Risks, most serious first

1. **Leg P: the prefix computations modulo p³.** Thirteen parameters, six coefficient regimes, three inductions
   with two transitions. Mitigation: the relations and every intermediate formula are in §5 and were tested on
   abstract random instances; the `linear_combination`-with-witness pattern compiles (`dig_T0`, `dig_T1`,
   `dig_S1`). If `coeff_A3` proves stubborn through `Polynomial`, the fallback is the prefix form
   W_t ≡ pre(u³) + 3p(Q_t − 2Q_{t−s} + Q_{t−2s}) + 3p²(R_t − R_{t−s}) with Q, R by their own recurrences (no table).
2. **Leg S: `rel_of_side` and the natural-number definitions** (`third`, `toNat`, truncated subtraction in `FF`,
   `DD`, `v2`, `y10`, `lT1`, the `let` in `v0`, `Nat.findGreatest`). Every definition is mirrored in `f6a_lib.py`
   and agrees with the author's parameters, so the risk is labour, not truth. The even-k divisibilities by 3 are
   the longest part.
3. **Leg X: `cube_split`.** Four sums, exponent arithmetic `2 ^ (k * …)`, the reversal of the polynomial. The
   statement is tested on real numbers and its use (`cube_raw`) is proved.
4. **Leg Z: about twenty nonlinear inequalities for `nlinarith`.** Mitigation: every reduction is written out
   (§3.3, §6.3, §6.5) with margins ≥ p/60 against O(m²); the two size classes make m² ≤ 16b/m a linear fact after
   multiplying by m. `final_ineq` has the smallest relative margin (0.0207·b at k = 38; the class bound uses
   m³ ≤ 16b where the truth is 13.2b: margin of the chain 0.2 − 0.1766).
5. **A statement false as restated** (the F5 kind). Mitigation as far as tests go: 104 statements, 0 failures, the
   compositions compile; abstract lemmas tested with hypotheses dropped (controls fail, so the tests see the
   hypotheses). Residual: statements that could only be tested through samples for k ≥ 36 (`ph_*` on 816,255
   sampled (i, r); the size facts on 36 ≤ k ≤ 620 only; nothing beyond 620 is tested, the proofs of §3.3 cover it).
6. **`root k` is computable only in principle** (`Nat.findGreatest` over 2ᵏ candidates for c*): nothing in the
   proof evaluates it; `Nat.nthRoot` exists in Mathlib (`Mathlib/Data/Nat/NthRoot/Defs.lean`) without lemmas.

### 13.2 Open choices (the director's)

1. **k = 35.** The same lemmas give 4|Gset| ≥ 3b at k = 35 (0.75062·b) if `Side 35`, `Big 35`, `HeadOK 35` and
   `3·2³⁵ + 12·Lam 35 + 564·ss 35 ≤ 16·ss 35·mm 35` are proved by evaluation (`decide`/`norm_num` after unfolding;
   `cstar 35 = 16384` by `Nat.findGreatest_eq_iff`). Cost: about a third of a leg, with the risk that the kernel
   evaluation of the `Int`/`toNat` definitions is awkward; gain: one more base. Not in the estimate.
2. **29 ≤ k ≤ 34** (and 27): not by this design (§0). The alternative is a second counting theorem (the full lane
   bound with overlaps) of about five legs plus per-k kernel sums; I recommend against it.
3. **Public record:** say that the Lean root is the written n_k, that the Lean range is k ≥ 36 (written: 42 by
   hand, 29–41 and 27 computed), and, if wanted, add observation 5 (k = 37–41 by hand) to the written text.
4. **Name and place** of the final package (`conj6a` suggested; `F6A/conj6a/` on ivory, `~/research/leanc/conj6a` on
   eventeo), and whether `conj6_family` should also be stated with `Admissible b ∧ b ∈ powTwoFamily`.

### 13.3 What would change the architecture

A request for k < 35 (second counting theorem); a request for the RAM statement `conj6constructive` (a program and
its cost: a different project); a change of his definitions (only `Main` and `Length` touch them).

## Appendix A. Pitfalls met in the scratch package

- `dig_of_approx` needs its implicit arguments (`i`, `Z`, `N`, `Q`) given when the bounds are closed by `omega`.
- `Int.ModEq.dvd_iff h : n ∣ a ↔ n ∣ b` takes no divisibility argument.
- Casting `pp k ^ 3 ∣ 2 ^ k * Z` to ℤ: state the ℤ form and use `exact_mod_cast`, then `dvd_trans (dvd_pow_self _ _)`.
- `omega` treats `pp k ^ 2`, `pp k * (…)`, `(ss k - 1) * (…)` as atoms: enough for the truncated subtractions of
  `lT1`, `y10` once the product inequality is supplied by `nlinarith`.
- `Apoly k` unfolds by `exact` against `polyOf …` (no `unfold` needed); `posC k 0 i r` simplifies by
  `unfold posC; simp`.
- Polynomial names checked: `Polynomial.reflect_mul`, `Polynomial.coeff_X_pow_mul'`, `Polynomial.eval_eq_sum_range'`;
  finset names: `Finset.card_union_of_disjoint`, `Finset.card_image_of_injOn`, `Finset.card_le_card_of_injOn`,
  `Finset.card_le_mul_card_image`, `Nat.findGreatest_spec`, `Nat.findGreatest_is_greatest`, `Nat.getD_digits`,
  `Int.natCast_modEq_iff`, `Int.toNat_of_nonneg`, `Int.emod_lt_of_pos` (`F6A/Probe.lean`, `logs/probe.log`).

## Appendix B. What compiles with proofs (build `logs/b13.log`; `Check.lean`)

`dig_of_approx`, `pow_b_mod_sq`, `pow_b_mod_cube` (F12); `two_le_pow`, `mem_rowsC_lt`; `nd3`, `nd3'`, `nd2`, `pre_unit`, `cube_raw`, `sq_raw`, `dig_T0`,
`dig_T1`, `dig_T2`, `dig_S0`, `dig_S1`; `disj_of_ph`, `Gset_card`, `count_main`; `digit_mem`, `mem_IS`, `mem_IT02`, `mem_IT1`,
`Gset_sub`, `theoremT`, `conj6_constructive`, `family_root`, `theta_ok`, `conj6_family`. 29 of 104.

## Appendix C. Every definition and statement (extracted from `F6A/scratch-6a-snapshot/F6A/*.lean` by `F6A/extract_statements.py`; proofs omitted)

### C.1 `F6A.Defs` (0 statements, 0 with `sorry`)

```lean
def pp (k : ℕ) : ℕ := 2 ^ k - 1
/-- `L = ⌊(b + 3) / 5⌋` -/
def LL (k : ℕ) : ℕ := (2 ^ k + 3) / 5
def mu (k : ℕ) : ℕ := if k % 2 = 1 then 5 else 15
def gam (k : ℕ) : ℕ := if k % 2 = 1 then 9 else 3
/-- the canonical `j` in closed form: `4⌊k/12⌋ - (0, 1, 2)` for `k ≡ 3, 1, 2 (mod 4)` -/
def jj (k : ℕ) : ℕ := 4 * (k / 12) - (if k % 4 = 3 then 0 else if k % 4 = 1 then 1 else 2)
/-- the block length `m = μ 2^j` -/
def mm (k : ℕ) : ℕ := mu k * 2 ^ jj k
def FF (k : ℕ) : ℕ := (pp k - gam k * 2 ^ (k - jj k)) / 5
/-- the number of blocks per third -/
def ss (k : ℕ) : ℕ := FF k / mm k
def EE (k : ℕ) : ℕ := ss k * mm k
def VV (k : ℕ) : ℕ := FF k % mm k
/-- `J ∈ {1, 2}` with `J p ≡ m (mod 3)` -/
def JJ (k : ℕ) : ℕ := if (pp k + 2 * mm k) % 3 = 0 then 1 else 2
/-- `D* = (J p - m) / 3` -/
def DD (k : ℕ) : ℕ := (JJ k * pp k - mm k) / 3
/-- `v₀`: least `v` with `12 v - p - s - 6V ≥ max (6V - 66) (-30)`, raised to a multiple of 3 for even `k` -/
def v0 (k : ℕ) : ℕ :=
  let w := (pp k + ss k + 6 * VV k + (if 6 ≤ VV k then 6 * VV k - 36 else 0) - 30 + 11) / 12
  if k % 2 = 0 then w + (3 - w % 3) % 3 else w
def v2 (k : ℕ) : ℕ := v0 k - VV k
def e0 (k : ℕ) : ℤ := 12 * (v0 k : ℤ) - pp k
def e2 (k : ℕ) : ℤ := 12 * (v2 k : ℤ) - pp k
def e1 (k : ℕ) : ℤ := 6 * ((v0 k : ℤ) + v2 k) - pp k
/-- the `x ∈ [0, p)` with `3 x ≡ y (mod p)` (for `p ≡ 1 mod 3`), resp. `(y mod p) / 3` (for `3 ∣ p`) -/
def third (p : ℕ) (y : ℤ) : ℕ :=
  if p % 3 = 0 then (y % p).toNat / 3 else ((y % p).toNat + (2 * (y % p).toNat) % 3 * p) / 3
def hh (k : ℕ) : ℕ := third (pp k) (v0 k)
def zz (k : ℕ) : ℕ := third (pp k) (-((v2 k : ℤ) + mm k))
def kap0 (k : ℕ) : ℤ := (3 * (hh k : ℤ) - v0 k) / pp k
def kap2 (k : ℕ) : ℤ := ((v2 k : ℤ) + mm k + 3 * zz k) / pp k
def bet (k : ℕ) : ℕ := (mm k).choose 2
/-- the phase `a = nint (16 p / 360)` (even `k`: raised by `< 3` to `a ≡ κ₀ mod 3`) -/
def aa (k : ℕ) : ℕ :=
  let a0 := (4 * pp k + 45) / 90
  if k % 2 = 0 then a0 + ((kap0 k - a0) % 3).toNat else a0
/-- the phase `c = nint (28 p / 360)` (even `k`: raised by `< 3` to `c ≡ 1 - s - κ₂ mod 3`) -/
def cc (k : ℕ) : ℕ :=
  let c0 := (7 * pp k + 45) / 90
  if k % 2 = 0 then c0 + ((1 - (ss k : ℤ) - kap2 k - c0) % 3).toNat else c0
def TT (k ι : ℕ) : ℕ :=
  if ι = 0 then third (pp k) ((aa k : ℤ) - kap0 k - 3 * (hh k : ℤ) ^ 2)
  else if ι < ss k then
    third (pp k) (-2 - (mm k : ℤ) * v0 k - bet k - JJ k - 6 * (hh k : ℤ) * DD k
      - 3 * ((ι : ℤ) - 1) * (DD k : ℤ) ^ 2)
  else third (pp k) (1 - (ss k : ℤ) - kap2 k - (mm k : ℤ) * v2 k - bet k - cc k + 3 * (zz k : ℤ) ^ 2)
def HH (k ι : ℕ) : ℕ := if ι = 0 then hh k else if ι < ss k then DD k else zz k
def tnum (k : ℕ) : ℕ := if k % 4 = 1 then 1 else if k % 4 = 2 then 3 else 2
/-- the head `c* = ⌊b^t⌋`, `t = 1/5, 3/5, 2/5` for `k ≡ 1, 2, 3 (mod 4)` -/
def cstar (k : ℕ) : ℕ := Nat.findGreatest (fun c => c ^ 5 ≤ 2 ^ (k * tnum k)) (2 ^ k)
def root (k : ℕ) : ℕ :=
  cstar k * pp k ^ 2 * 2 ^ (k * (LL k - 3)) + (2 ^ (k * EE k) - 1) / pp k
    + ∑ ι ∈ range (ss k + 1), (HH k ι + pp k * TT k ι) * 2 ^ (k * (EE k - ι * mm k))
def oo (k : ℕ) : ℕ := LL k - 3 - EE k
def rho1 (k : ℕ) : ℕ := oo k % mm k
def rho2 (k : ℕ) : ℕ := (2 * oo k) % mm k
/-- the middle intercept (PROOF Lemma 2.2), an integer; only its class mod `p` matters -/
def dd (k : ℕ) : ℤ :=
  -(aa k : ℤ) - cc k + 2 - 3 * ss k + (mm k : ℤ) * VV k + 3 * ((hh k : ℤ) + zz k) ^ 2
    + 3 * ((ss k : ℤ) - 1) * (DD k : ℤ) ^ 2
def st (k : ℕ) : ℕ := mm k + 2 * DD k
def y10 (k : ℕ) : ℕ := 2 * zz k + (ss k - 1) * st k + mm k - 1
def cdig (p : ℕ) (y : ℤ) (l : ℕ) : ℕ :=
  (y % p).toNat + if p ^ 3 ≤ p ^ 2 * (y % p).toNat + (p + 1) * l then 1 else 0
/-- a square digit from its orbit value `x = l + p Y`: `⌊b x / p²⌋` -/
def sdig (p : ℕ) (y : ℤ) (l : ℕ) : ℕ :=
  (y % p).toNat + if p ^ 2 ≤ p * (y % p).toNat + (p + 1) * l then 1 else 0
def yT0 (k i r : ℕ) : ℤ := (aa k : ℤ) - 2 * i + r * v0 k + r.choose 2
def lT0 (k r : ℕ) : ℕ := 1 + pp k * (v0 k + r)
def yT1 (k i r : ℕ) : ℤ := dd k + i - r * ((v0 k : ℤ) + v2 k) - 2 * r.choose 2
def lT1 (k r : ℕ) : ℕ := pp k ^ 2 - 2 - pp k * (v0 k + v2 k + 2 * r)
def yT2 (k i r : ℕ) : ℤ := (cc k : ℤ) + i + r * v2 k + r.choose 2
def lT2 (k r : ℕ) : ℕ := 1 + pp k * (v2 k + r)
def yS0 (k i r : ℕ) : ℤ := 2 * (hh k : ℤ) + i * st k + r
def yS1 (k i r : ℕ) : ℤ := (y10 k : ℤ) - i * st k - r
def rowsC (k : ℕ) : Finset ℕ :=
  (range (mm k)).filter (fun r =>
    r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k ∧ (r + rho2 k) % mm k + 12 < mm k)
/-- used rows of a square block: eight positions clear above each of the two term classes -/
def rowsS (k : ℕ) : Finset ℕ :=
  (range (mm k)).filter (fun r => r + 8 < mm k ∧ (r + rho1 k) % mm k + 8 < mm k)
/-- the position of row `r` of block `i` of cube third `a` -/
def posC (k a i r : ℕ) : ℕ := (3 * ss k - (a * ss k + i)) * mm k - 1 - r
/-- the position of row `r` of block `i` of square half `a` -/
def posS (k a i r : ℕ) : ℕ := (2 * ss k - (a * ss k + i)) * mm k - 1 - r
def PhiT0 (k i r : ℕ) : ℤ :=
  3 * (aa k : ℤ) - 6 * i + (r / 4 : ℕ) * e0 k + 3 * (r % 4 : ℕ) * v0 k + 3 * r.choose 2
def PhiT2 (k i r : ℕ) : ℤ :=
  3 * (cc k : ℤ) + 3 * i + (r / 4 : ℕ) * e2 k + 3 * (r % 4 : ℕ) * v2 k + 3 * r.choose 2
def PhiT1 (k i r : ℕ) : ℤ :=
  (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3 + 3 * i - (r / 2 : ℕ) * e1 k
    - 3 * (r % 2 : ℕ) * ((v0 k : ℤ) + v2 k) - 6 * r.choose 2
def PhiS0 (k i r : ℕ) : ℤ := 2 * (v0 k : ℤ) + i * mm k + 3 * r
def PhiS1 (k i r : ℕ) : ℤ := (EE k : ℤ) - 2 * v2 k - i * mm k - 3 - 3 * r
def bS1lo (k : ℕ) : ℤ := -2 * (v2 k : ℤ) - 2 * mm k
def bS1hi (k : ℕ) : ℤ := (EE k : ℤ) - 2 * v2 k
/-- top of the odd rows of the middle third (carry included) -/
def bT1hi (k : ℕ) : ℤ :=
  (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 3 - 3 * ((v0 k : ℤ) + v2 k)
/-- upper square half -/
def bS0lo (k : ℕ) : ℤ := 2 * (v0 k : ℤ)
def bS0hi (k : ℕ) : ℤ := 2 * (v0 k : ℤ) + EE k + 2 * mm k
/-- third 0, rows `≡ ρ (mod 4)` -/
def bT0lo (k ρ : ℕ) : ℤ := 3 * (aa k : ℤ) + 3 * ρ * v0 k - 6 * ss k
def bT0hi (k ρ : ℕ) : ℤ := 3 * (aa k : ℤ) + 3 * ρ * v0 k + (mm k / 4 : ℕ) * (e0 k + 6 * mm k)
/-- third 2, rows `≡ ρ (mod 4)` (carry included) -/
def bT2lo (k ρ : ℕ) : ℤ := 3 * (cc k : ℤ) + 3 * ρ * v2 k
def bT2hi (k ρ : ℕ) : ℤ :=
  3 * (cc k : ℤ) + 3 * ρ * v2 k + 3 * ss k + (mm k / 4 : ℕ) * (e2 k + 6 * mm k)
def cutA (k : ℕ) : ℤ := bS1hi k + 1
def cutBlo (k : ℕ) : ℤ := bT2hi k 1 + 1
def cutBhi (k : ℕ) : ℤ := bT0lo k 2 - 4
/-- the selection of the middle third by phase -/
def selT1 (k : ℕ) (x : ℕ × ℕ) : Prop :=
  if x.2 % 2 = 1 then cutA k ≤ PhiT1 k x.1 x.2
  else cutBlo k ≤ PhiT1 k x.1 x.2 ∧ PhiT1 k x.1 x.2 ≤ cutBhi k
instance (k : ℕ) : DecidablePred (selT1 k) := fun x => by unfold selT1; infer_instance
/-- lower bound of `PhiT1` on the rows of parity `ρ` -/
def lowT1 (k ρ : ℕ) : ℤ :=
  (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3 - 3 * (ρ : ℤ) * ((v0 k : ℤ) + v2 k)
    - (mm k / 2 : ℕ) * (e1 k + 6 * mm k)
/-- the number of phase values given up at the three cuts -/
def Lam (k : ℕ) : ℕ :=
  (cutA k - lowT1 k 1).toNat + (cutBlo k - lowT1 k 0).toNat
    + ((pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6 - cutBhi k).toNat
def IS (k : ℕ) : Finset (ℕ × ℕ) := range (ss k) ×ˢ rowsS k
def IT02 (k : ℕ) : Finset (ℕ × ℕ) :=
  range (ss k) ×ˢ (rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)
def IT1all (k : ℕ) : Finset (ℕ × ℕ) := range (ss k) ×ˢ (rowsC k).filter (fun r => 1 ≤ r)
def IT1 (k : ℕ) : Finset (ℕ × ℕ) := (IT1all k).filter (selT1 k)
def fS0 (k : ℕ) (x : ℕ × ℕ) : ℕ := sdig (pp k) (yS0 k x.1 x.2) 1
def fS1 (k : ℕ) (x : ℕ × ℕ) : ℕ := sdig (pp k) (yS1 k x.1 x.2) (pp k - 1)
def fT0 (k : ℕ) (x : ℕ × ℕ) : ℕ := cdig (pp k) (yT0 k x.1 x.2) (lT0 k x.2)
def fT1 (k : ℕ) (x : ℕ × ℕ) : ℕ := cdig (pp k) (yT1 k x.1 x.2) (lT1 k x.2)
def fT2 (k : ℕ) (x : ℕ × ℕ) : ℕ := cdig (pp k) (yT2 k x.1 x.2) (lT2 k x.2)
def Gset (k : ℕ) : Finset ℕ :=
  (IS k).image (fS0 k) ∪ (IS k).image (fS1 k) ∪ (IT02 k).image (fT0 k) ∪ (IT1 k).image (fT1 k)
    ∪ (IT02 k).image (fT2 k)
structure Side (k : ℕ) : Prop where
  k12 : 12 ≤ k
  h4 : ¬ 4 ∣ k
  Fpos : gam k * 2 ^ (k - jj k) < pp k
  s2 : 2 ≤ ss k
  Vv : VV k ≤ v0 k
  vm : v0 k + v2 k + 2 * mm k ≤ pp k
  oE : EE k + 3 ≤ LL k
  cs : cstar k + ss k + 1 ≤ 2 ^ k
```

### C.2 `F6A.Arith` (17 statements, 14 with `sorry`)

```lean
theorem dig_of_approx {b Q N i Z : ℕ} (hb : 2 ≤ b) (hQ : 0 < Q) (hZ : ¬ Q ∣ b * Z)
    (h1 : Q * N < Z * b ^ (i + 1) + b ^ i) (h2 : Z * b ^ (i + 1) < Q * N + b ^ i) :
    Niceness.dig b N i = b * (Z % Q) / Q   -- PROVED
theorem pow_b_mod_sq (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m [MOD m ^ 2]   -- PROVED
theorem pow_b_mod_cube (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m + k.choose 2 * m ^ 2 [MOD m ^ 3]   -- PROVED
theorem cube_floor {p x l : ℕ} {y : ℤ} (hp : 2 ≤ p) (hx : x < p ^ 3) (hl : l < p ^ 2)
    (h : (x : ℤ) ≡ l + (p : ℤ) ^ 2 * y [ZMOD (p : ℤ) ^ 3]) :
    (p + 1) * x / p ^ 3 = cdig p y l   -- sorry
theorem sq_floor {p x l : ℕ} {y : ℤ} (hp : 2 ≤ p) (hx : x < p ^ 2) (hl : l < p)
    (h : (x : ℤ) ≡ l + (p : ℤ) * y [ZMOD (p : ℤ) ^ 2]) :
    (p + 1) * x / p ^ 2 = sdig p y l   -- sorry
theorem cdig_inj {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l : ℕ} (h : cdig p y l = cdig p y' l) :
    y ≡ y' [ZMOD p]   -- sorry
theorem sdig_inj {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l : ℕ} (h : sdig p y l = sdig p y' l) :
    y ≡ y' [ZMOD p]   -- sorry
theorem cdig_near {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l l' : ℕ} (h : cdig p y l = cdig p y' l') :
    y ≡ y' [ZMOD p] ∨ ((y % p).toNat = (y' % p).toNat + 1 ∧ cdig p y l = (y % p).toNat)
      ∨ ((y' % p).toNat = (y % p).toNat + 1 ∧ cdig p y' l' = (y' % p).toNat)   -- sorry
theorem cdig_nocarry {p : ℕ} {y : ℤ} {l : ℕ} (h : p ^ 2 * (y % p).toNat + (p + 1) * l < p ^ 3) :
    cdig p y l = (y % p).toNat   -- sorry
theorem cdig_lt {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) : cdig p y l ≤ p   -- sorry
theorem cdig_phase {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) :
    ∃ c : ℤ, 0 ≤ c ∧ c ≤ 1 ∧ 3 * (cdig p y l : ℤ) ≡ 3 * y + 3 * c [ZMOD p]   -- sorry
theorem sdig_phase {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) :
    ∃ c : ℤ, 0 ≤ c ∧ c ≤ 1 ∧ 3 * (sdig p y l : ℤ) ≡ 3 * y + 3 * c [ZMOD p]   -- sorry
theorem sdig_top {p : ℕ} (hp : 2 ≤ p) (y : ℤ) :
    sdig p y (p - 1) = (if (y % p).toNat = 0 then 0 else (y % p).toNat + 1)   -- sorry
theorem phase_sep {p : ℕ} {d d' : ℕ} {Φ Φ' : ℤ} (h : 3 * (d : ℤ) ≡ Φ [ZMOD p])
    (h' : 3 * (d' : ℤ) ≡ Φ' [ZMOD p]) (hlt : Φ < Φ') (hp : Φ' < Φ + p) : d ≠ d'   -- sorry
theorem card_phase_le {α : Type*} [DecidableEq α] {p : ℕ} (hp : 1 ≤ p) (S : Finset α) (y Φ : α → ℤ)
    (hinj : ∀ x ∈ S, ∀ x' ∈ S, y x ≡ y x' [ZMOD p] → x = x')
    (hΦ : ∀ x ∈ S, 3 * y x ≡ Φ x [ZMOD p]) (u : ℤ) (L : ℕ) :
    (S.filter (fun x => u ≤ Φ x ∧ Φ x < u + L)).card ≤ 3 * L   -- sorry
theorem split_sum {b : ℕ} (hb : 2 ≤ b) (n : ℕ) (c π : ℕ → ℕ) (Y w : ℕ)
    (hπ : ∀ ν < n, Y ≤ π ν ∨ π ν + w < Y) :
    ∃ R : ℕ, ∑ ν ∈ range n, c ν * b ^ π ν
        = b ^ Y * (∑ ν ∈ (range n).filter (fun ν => Y ≤ π ν), c ν * b ^ (π ν - Y)) + R
      ∧ R * b ^ (w + 1) ≤ b ^ Y * ∑ ν ∈ range n, c ν   -- sorry
theorem window {m r w : ℕ} (M π0 : ℕ) (hg : (r + π0) % m + w < m) (hM : r ≤ M * m) (j : ℕ) :
    M * m - r ≤ π0 + j * m ∨ π0 + j * m + w < M * m - r   -- sorry
```

### C.3 `F6A.Prefix` (13 statements, 13 with `sorry`)

```lean
def Hc (s : ℕ) (h z D : ℤ) (ι : ℕ) : ℤ :=
  if ι = 0 then h else if ι < s then D else if ι = s then z else 0
def Ac (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) (ι : ℕ) : ℤ :=
  (if ι = 0 then 1 else 0) - (if ι = s then 1 else 0) + p * Hc s h z D ι
    + (p : ℤ) ^ 2 * (if ι ≤ s then T ι else 0)
noncomputable def polyOf (s : ℕ) (c : ℕ → ℤ) : ℤ[X] := ∑ ι ∈ range (s + 1), C (c ι) * X ^ ι
def pre (f : ℤ[X]) (B : ℤ) (t : ℕ) : ℤ := ∑ ν ∈ range (t + 1), f.coeff ν * B ^ (t - ν)
structure Rel (p m s : ℕ) (h z D J κ0 κ2 v0 v2 a c β : ℤ) (T : ℕ → ℤ) (B : ℤ) : Prop where
  h3 : 3 * h = v0 + κ0 * p
  z3 : 3 * z = κ2 * p - v2 - m
  D3 : 3 * D = J * p - m
  T0 : (p : ℤ) ∣ 3 * T 0 - (a - κ0 - 3 * h ^ 2)
  Ts : (p : ℤ) ∣ 3 * T s - (1 - s - κ2 - m * v2 - β - c + 3 * z ^ 2)
  Ti : ∀ ι : ℕ, 0 < ι → ι < s →
    (p : ℤ) ∣ 3 * T ι - (-2 - m * v0 - β - J - 6 * h * D - 3 * ((ι : ℤ) - 1) * D ^ 2)
  Gm : (p : ℤ) ∣ m * (v0 - v2) + D * (2 * (v0 - v2) - s * m) + 3
  Bm : (p : ℤ) ^ 3 ∣ B - (1 + m * p + β * (p : ℤ) ^ 2)
theorem pre_zero (f : ℤ[X]) (B : ℤ) : pre f B 0 = f.coeff 0   -- sorry
theorem pre_succ (f : ℤ[X]) (B : ℤ) (t : ℕ) : pre f B (t + 1) = B * pre f B t + f.coeff (t + 1)   -- sorry
theorem coeff_polyOf (s : ℕ) (c : ℕ → ℤ) (ν : ℕ) :
    (polyOf s c).coeff ν = if ν ≤ s then c ν else 0   -- sorry
theorem natDegree_polyOf (s : ℕ) (c : ℕ → ℤ) : (polyOf s c).natDegree ≤ s   -- sorry
theorem rev_mul (f g : ℤ[X]) {N M : ℕ} (hf : f.natDegree ≤ N) (hg : g.natDegree ≤ M) (B : ℤ) :
    ∑ ν ∈ range (N + M + 1), (f * g).coeff ν * B ^ (N + M - ν)
      = (∑ ν ∈ range (N + 1), f.coeff ν * B ^ (N - ν)) * ∑ ν ∈ range (M + 1), g.coeff ν * B ^ (M - ν)   -- sorry
theorem coeff_H2 (s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (ν : ℕ) :
    ((polyOf s (Hc s h z D)) ^ 2).coeff ν
      = if ν = 0 then h ^ 2
        else if ν < s then 2 * h * D + ((ν : ℤ) - 1) * D ^ 2
        else if ν = s then 2 * h * z + ((s : ℤ) - 1) * D ^ 2
        else if ν < 2 * s then 2 * z * D + (2 * (s : ℤ) - 1 - ν) * D ^ 2
        else if ν = 2 * s then z ^ 2 else 0   -- sorry
theorem coeff_A3 (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) (ν : ℕ) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff ν
      ≡ ((if ν = 0 then 1 else 0) - (if ν = s then 3 else 0) + (if ν = 2 * s then 3 else 0)
            - (if ν = 3 * s then 1 else 0))
        + 3 * p * ((polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff ν
            - 2 * (if s ≤ ν then (polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff (ν - s) else 0)
            + (if 2 * s ≤ ν then (polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff (ν - 2 * s) else 0))
        + 3 * (p : ℤ) ^ 2 * (((polyOf s (Hc s h z D)) ^ 2).coeff ν
            - (if s ≤ ν then ((polyOf s (Hc s h z D)) ^ 2).coeff (ν - s) else 0))
        [ZMOD (p : ℤ) ^ 3]   -- sorry
theorem coeff_A2 (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) (ν : ℕ) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff ν
      ≡ ((if ν = 0 then 1 else 0) - (if ν = s then 2 else 0) + (if ν = 2 * s then 1 else 0))
        + 2 * p * ((polyOf s (Hc s h z D)).coeff ν
            - (if s ≤ ν then (polyOf s (Hc s h z D)).coeff (ν - s) else 0))
        [ZMOD (p : ℤ) ^ 2]   -- sorry
theorem cube_prefix0 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B i ≡ 1 + p * v0 + (p : ℤ) ^ 2 * (a - 2 * i)
      [ZMOD (p : ℤ) ^ 3]   -- sorry
theorem cube_prefix1 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B (s + i)
      ≡ -2 - p * (v0 + v2) + (p : ℤ) ^ 2
          * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2) + 1 + i)
      [ZMOD (p : ℤ) ^ 3]   -- sorry
theorem cube_prefix2 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B (2 * s + i) ≡ 1 + p * v2 + (p : ℤ) ^ 2 * (c + i)
      [ZMOD (p : ℤ) ^ 3]   -- sorry
theorem sq_prefix {p m s : ℕ} (h z D : ℤ) (T : ℕ → ℤ) {B : ℤ}
    (hB : (p : ℤ) ^ 2 ∣ B - (1 + m * p)) (hs : 1 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 2) B i ≡ 1 + p * (2 * h + i * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2]
    ∧ pre ((polyOf s (Ac p s h z D T)) ^ 2) B (s + i)
        ≡ -1 + p * (2 * z + ((s : ℤ) - 1) * (m + 2 * D) + m - i * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2]   -- sorry
theorem three_d {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) :
    (p : ℤ) ∣ 3 * (-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
      - (-3 * a - 3 * c + (v0 - v2) ^ 2 - 9 * s - 3)   -- sorry
```

### C.4 `F6A.Params` (19 statements, 17 with `sorry`)

```lean
def HeadOK (k : ℕ) : Prop :=
  if k % 4 = 1 then 2 ≤ cstar k ∧ (cstar k + 2) ^ 3 ≤ 2 ^ k
  else if k % 4 = 3 then
    (cstar k + 2) ^ 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6 ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)
  else
    2 ^ (5 * k) ≤ cstar k ^ 2 * pp k ^ 4 ∧ cstar k + 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6
      ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)
structure Big (k : ℕ) : Prop where
  m4 : 4 ∣ mm k
  e2nn : 0 ≤ e2 k
  e0lb : (ss k : ℤ) ≤ e0 k + 30
  e1lb : (ss k : ℤ) ≤ e1 k + 30
  e2lb : (ss k : ℤ) ≤ e2 k + 66
  sz : (mm k : ℤ) * (e0 k + 12 * mm k) + 24 * ss k < pp k
  szS : EE k + 3 * mm k < pp k
  /-- the chain of the eight bands (BLUEPRINT-F6A §6.3) and the absence of carries in third 0 -/
  c2 : bT1hi k < bS0lo k
  c3 : bS0hi k < bT0lo k 1
  c4 : bT0hi k 1 < bT2lo k 1
  c5 : cutA k ≤ bT1hi k
  c6 : cutBlo k ≤ cutBhi k + 3
  c7 : bT0hi k 2 < bT2lo k 2
  c8 : bT2hi k 2 < bS1lo k + pp k
  car : bT0hi k 2 + 3 * v0 k + 3 * mm k + 3 ≤ pp k
theorem two_le_pow {k : ℕ} (h : Side k) : 2 ≤ 2 ^ k   -- PROVED
theorem mem_rowsC_lt {k r : ℕ} (hr : r ∈ rowsC k) : r < mm k   -- PROVED
theorem pp_succ (k : ℕ) : pp k + 1 = 2 ^ k   -- sorry
theorem pp_mod {k : ℕ} (hk : 1 ≤ k) :
    pp k % 3 = (if k % 2 = 0 then 0 else 1) ∧ pp k % 2 = 1 ∧ (¬ 4 ∣ k → pp k % 5 ≠ 0)   -- sorry
theorem third_spec {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 = 0 ∨ p % 3 = 1) (y : ℤ)
    (hy : p % 3 = 0 → (3 : ℤ) ∣ y % p) :
    3 * (third p y : ℤ) ≡ y [ZMOD p] ∧ third p y < p   -- sorry
theorem F_eq {k : ℕ} (h : Side k) :
    mm k * (pp k - 5 * (EE k + VV k)) = 45 * 2 ^ k ∧ 5 * (EE k + VV k) ≤ pp k ∧ VV k < mm k   -- sorry
theorem m_dvd {k : ℕ} (h : Side k) : 4 ∣ mm k ∧ 40 ≤ mm k   -- sorry
theorem J_st {k : ℕ} (h : Side k) :
    (JJ k = 1 ∨ JJ k = 2) ∧ 3 * DD k + mm k = JJ k * pp k ∧ 3 * st k = mm k + 2 * JJ k * pp k   -- sorry
theorem e_facts {k : ℕ} (h : Side k) :
    e0 k % 2 = 1 ∧ e2 k = e0 k - 12 * VV k ∧ e1 k = e0 k - 6 * VV k
      ∧ (ss k : ℤ) + 6 * VV k - 30 ≤ e0 k ∧ (ss k : ℤ) + 12 * VV k - 66 ≤ e0 k
      ∧ e0 k ≤ ss k + 12 * VV k + 5   -- sorry
theorem a_bounds {k : ℕ} (h : Side k) :
    16 * pp k ≤ 360 * aa k + 180 ∧ 360 * aa k ≤ 16 * pp k + 900
      ∧ 28 * pp k ≤ 360 * cc k + 180 ∧ 360 * cc k ≤ 28 * pp k + 900   -- sorry
theorem coef_range {k : ℕ} (h : Side k) :
    hh k < pp k ∧ 1 ≤ zz k ∧ zz k < pp k ∧ DD k < pp k ∧ ∀ ι, TT k ι < pp k   -- sorry
theorem rel_of_side {k : ℕ} (h : Side k) :
    Rel (pp k) (mm k) (ss k) (hh k) (zz k) (DD k) (JJ k) (kap0 k) (kap2 k) (v0 k) (v2 k) (aa k) (cc k)
      (bet k) (fun ι => (TT k ι : ℤ)) ((2 : ℤ) ^ (k * mm k))   -- sorry
theorem dd_facts {k : ℕ} (h : Side k) :
    dd k = -(aa k : ℤ) - cc k + 2 - 3 * ss k + (mm k : ℤ) * ((v0 k : ℤ) - v2 k)
        + 3 * ((hh k : ℤ) + zz k) ^ 2 + 3 * ((ss k : ℤ) - 1) * (DD k : ℤ) ^ 2
      ∧ (pp k : ℤ) ∣ 3 * dd k - (-3 * (aa k : ℤ) - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3)   -- sorry
theorem side_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Side k   -- sorry
theorem m_class {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    (mm k ^ 3 ≤ 16 * 2 ^ k ∧ 15360 ≤ mm k) ∨ (mm k ^ 3 ≤ 8 * 2 ^ k ∧ 10240 ≤ mm k)   -- sorry
theorem big_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Big k   -- sorry
theorem head_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : HeadOK k   -- sorry
theorem Lam_le {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    2 * Lam k ≤ 25 * mm k ^ 2 + 44 * ss k + 16 * mm k + 140   -- sorry
theorem final_ineq {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    3 * 2 ^ k + 12 * Lam k + 564 * ss k ≤ 16 * (ss k * mm k)   -- sorry
```

### C.5 `F6A.Inj` (6 statements, 6 with `sorry`)

```lean
theorem inj_T0 {p m s v0 : ℕ} {e0 a : ℤ} (h12 : 12 * (v0 : ℤ) = p + e0) (hodd : e0 % 2 = 1)
    (hlb : (s : ℤ) ≤ e0 + 30) (he : 0 ≤ e0) (hsz : (m : ℤ) * (e0 + 12 * m) + 24 * s < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : a - 2 * i + r * v0 + r.choose 2 ≡ a - 2 * i' + r' * v0 + r'.choose 2 [ZMOD p]) :
    i = i' ∧ r = r'   -- sorry
theorem inj_T2 {p m s v2 : ℕ} {e2 c : ℤ} (l : ℕ → ℕ) (hp : 1 ≤ p) (h12 : 12 * (v2 : ℤ) = p + e2)
    (hlb : (s : ℤ) ≤ e2 + 66) (he : 0 ≤ e2) (hsz : (m : ℤ) * (e2 + 12 * m) + 12 * s + 12 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : cdig p (c + i + r * v2 + r.choose 2) (l r) = cdig p (c + i' + r' * v2 + r'.choose 2) (l r')) :
    i = i' ∧ r = r'   -- sorry
theorem inj_T1 {p m s w : ℕ} {e1 d : ℤ} (l : ℕ → ℕ) (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : cdig p (d + i - r * w - 2 * r.choose 2) (l r) = cdig p (d + i' - r' * w - 2 * r'.choose 2) (l r')) :
    i = i' ∧ r = r'   -- sorry
theorem inj_T1y {p m s w : ℕ} {e1 d : ℤ} (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : d + i - r * w - 2 * r.choose 2 ≡ d + i' - r' * w - 2 * r'.choose 2 [ZMOD p]) :
    i = i' ∧ r = r'   -- sorry
theorem inj_S0 {p m s st J : ℕ} {y0 : ℤ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : y0 + i * st + r ≡ y0 + i' * st + r' [ZMOD p]) : i = i' ∧ r = r'   -- sorry
theorem inj_S1 {p m s st J : ℕ} {y0 : ℤ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : y0 - i * st - r ≡ y0 - i' * st - r' [ZMOD p]) : i = i' ∧ r = r'   -- sorry
```

### C.6 `F6A.Expand` (16 statements, 5 with `sorry`)

```lean
def AN (k ι : ℕ) : ℕ :=
  (if ι = 0 then 1 else 0) + pp k * HH k ι + pp k ^ 2 * TT k ι - (if ι = ss k then 1 else 0)
def GG (k : ℕ) : ℕ := ∑ ι ∈ range (ss k + 1), AN k ι * 2 ^ (k * ((ss k - ι) * mm k))
noncomputable def Apoly (k : ℕ) : ℤ[X] :=
  polyOf (ss k) (Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)))
theorem AN_cast {k : ℕ} (h : Side k) {ι : ℕ} (hι : ι ≤ ss k) :
    (AN k ι : ℤ) = Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)) ι
      ∧ AN k ι < pp k ^ 3   -- sorry
theorem p_root {k : ℕ} (h : Side k) :
    pp k * root k = cstar k * pp k ^ 3 * 2 ^ (k * (LL k - 3)) + GG k   -- sorry
theorem GG_pow {k : ℕ} (h : Side k) (e : ℕ) :
    ((GG k : ℤ) ^ e = ∑ ν ∈ range (e * ss k + 1),
        (Apoly k ^ e).coeff ν * ((2 : ℤ) ^ (k * mm k)) ^ (e * ss k - ν))
      ∧ (∀ ν, 0 ≤ (Apoly k ^ e).coeff ν)
      ∧ ∑ ν ∈ range (e * ss k + 1), (Apoly k ^ e).coeff ν ≤ (((ss k + 1) * pp k ^ 3 : ℕ) : ℤ) ^ e   -- sorry
theorem cube_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 3 = Z * 2 ^ (k * ((3 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((3 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 3]   -- sorry
theorem sq_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 2 = Z * 2 ^ (k * ((2 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((2 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 2]   -- sorry
theorem nd3 {p W u A B : ℤ} (hW : W ≡ u + p * A + p ^ 2 * B [ZMOD p ^ 3]) (hu : ¬ p ∣ u) : ¬ p ∣ W   -- PROVED
theorem nd3' {p W u A B : ℤ} (hW : W ≡ u - p * A + p ^ 2 * B [ZMOD p ^ 3]) (hu : ¬ p ∣ u) : ¬ p ∣ W   -- PROVED
theorem nd2 {p W u A : ℤ} (hW : W ≡ u + p * A [ZMOD p ^ 2]) (hu : ¬ p ∣ u) : ¬ p ∣ W   -- PROVED
theorem pre_unit {k : ℕ} (h : Side k) {t : ℕ} :
    (t < 3 * ss k → ¬ (pp k : ℤ) ∣ pre (Apoly k ^ 3) (2 ^ (k * mm k)) t)
      ∧ (t < 2 * ss k → ¬ (pp k : ℤ) ∣ pre (Apoly k ^ 2) (2 ^ (k * mm k)) t)   -- PROVED
theorem cube_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) ((3 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3).toNat
          / pp k ^ 3   -- PROVED
theorem sq_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) ((2 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2).toNat
          / pp k ^ 2   -- PROVED
theorem dig_T0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 0 i r) = fT0 k (i, r)   -- PROVED
theorem dig_T1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 1 i r) = fT1 k (i, r)   -- PROVED
theorem dig_T2 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 2 i r) = fT2 k (i, r)   -- PROVED
theorem dig_S0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 0 i r) = fS0 k (i, r)   -- PROVED
theorem dig_S1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 1 i r) = fS1 k (i, r)   -- PROVED
```

### C.7 `F6A.Length` (6 statements, 6 with `sorry`)

```lean
theorem len_eq {b x ℓ : ℕ} (hb : 2 ≤ b) (h1 : b ^ ℓ ≤ b * x) (h2 : x < b ^ ℓ) :
    Niceness.len b x = ℓ   -- sorry
theorem mem_I {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    n ∈ Niceness.I b   -- sorry
theorem root_bounds {k : ℕ} (h : Side k) :
    cstar k * pp k ^ 2 * 2 ^ (k * (LL k - 3)) ≤ root k
      ∧ root k < (cstar k + 2) * pp k ^ 2 * 2 ^ (k * (LL k - 3))   -- sorry
theorem root_lens {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Niceness.len (2 ^ k) (root k ^ 2) = (if k % 4 = 2 then 2 * LL k else 2 * LL k - 1)
      ∧ Niceness.len (2 ^ k) (root k ^ 3) = (if k % 4 = 1 then 3 * LL k - 2 else 3 * LL k - 1)   -- sorry
theorem root_len {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k   -- sorry
theorem pos_lt {k : ℕ} (h : Side k) (hh : HeadOK k) {i r : ℕ} (hi : i < ss k) (hr : r < mm k) :
    (∀ a, a < 3 → posC k a i r < Niceness.len (2 ^ k) (root k ^ 3))
      ∧ ∀ a, a < 2 → posS k a i r < Niceness.len (2 ^ k) (root k ^ 2)   -- sorry
```

### C.8 `F6A.Count` (17 statements, 14 with `sorry`)

```lean
theorem injOn_S0 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fS0 k) (IS k)   -- sorry
theorem injOn_S1 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fS1 k) (IS k)   -- sorry
theorem injOn_T0 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT0 k) (IT02 k)   -- sorry
theorem injOn_T1 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT1 k) (IT1all k)   -- sorry
theorem injOn_T2 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT2 k) (IT02 k)   -- sorry
theorem ph_S0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IS k) :
    ∃ Φ : ℤ, 3 * (fS0 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS0lo k ≤ Φ ∧ Φ ≤ bS0hi k   -- sorry
theorem ph_S1 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IS k) :
    ∃ Φ : ℤ, 3 * (fS1 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k   -- sorry
theorem ph_T0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    fT0 k x = ((yT0 k x.1 x.2) % pp k).toNat ∧
    ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT0lo k 1 ≤ Φ ∧ Φ ≤ bT0hi k 1) ∨ (bT0lo k 2 ≤ Φ ∧ Φ ≤ bT0hi k 2))   -- sorry
theorem ph_T2 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    ∃ Φ : ℤ, 3 * (fT2 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT2lo k 1 ≤ Φ ∧ Φ ≤ bT2hi k 1) ∨ (bT2lo k 2 ≤ Φ ∧ Φ ≤ bT2hi k 2))   -- sorry
theorem ph_T1 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT1 k) :
    ∃ Φ : ℤ, 3 * (fT1 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((cutA k ≤ Φ ∧ Φ ≤ bT1hi k) ∨ (cutBlo k ≤ Φ ∧ Φ ≤ cutBhi k + 3))   -- sorry
theorem phT1_pre {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT1all k) :
    3 * yT1 k x.1 x.2 ≡ PhiT1 k x.1 x.2 [ZMOD pp k]
      ∧ lowT1 k (x.2 % 2) ≤ PhiT1 k x.1 x.2
      ∧ (x.2 % 2 = 0 → PhiT1 k x.1 x.2 ≤ (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6)   -- sorry
theorem band_order {k : ℕ} (h : Side k) (hb : Big k) :
    bS1lo k ≤ bS1hi k ∧ bS1hi k < cutA k ∧ cutA k ≤ bT1hi k ∧ bT1hi k < bS0lo k ∧ bS0lo k ≤ bS0hi k
      ∧ bS0hi k < bT0lo k 1 ∧ bT0lo k 1 ≤ bT0hi k 1 ∧ bT0hi k 1 < bT2lo k 1 ∧ bT2lo k 1 ≤ bT2hi k 1
      ∧ bT2hi k 1 < cutBlo k ∧ cutBlo k ≤ cutBhi k + 3 ∧ cutBhi k + 3 < bT0lo k 2 ∧ bT0lo k 2 ≤ bT0hi k 2
      ∧ bT0hi k 2 < bT2lo k 2 ∧ bT2lo k 2 ≤ bT2hi k 2 ∧ bT2hi k 2 < bS1lo k + pp k   -- sorry
theorem disj_of_ph {k : ℕ} {A B : Finset (ℕ × ℕ)} {f g : ℕ × ℕ → ℕ} (PA PB : ℤ → Prop)
    (hf : ∀ x ∈ A, ∃ Φ : ℤ, 3 * (f x : ℤ) ≡ Φ [ZMOD pp k] ∧ PA Φ)
    (hg : ∀ x ∈ B, ∃ Φ : ℤ, 3 * (g x : ℤ) ≡ Φ [ZMOD pp k] ∧ PB Φ)
    (hsep : ∀ Φ Φ' : ℤ, PA Φ → PB Φ' → (Φ < Φ' ∧ Φ' < Φ + pp k) ∨ (Φ' < Φ ∧ Φ < Φ' + pp k)) :
    Disjoint (A.image f) (B.image g)   -- PROVED
theorem Gset_card {k : ℕ} (h : Side k) (hb : Big k) :
    (Gset k).card = 2 * (IS k).card + 2 * (IT02 k).card + (IT1 k).card   -- PROVED
theorem card_IT1 {k : ℕ} (h : Side k) (hb : Big k) : (IT1all k).card ≤ (IT1 k).card + 3 * Lam k   -- sorry
theorem card_rows {k : ℕ} (h : Side k) :
    mm k ≤ (rowsS k).card + 16
      ∧ mm k ≤ 2 * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card + 72
      ∧ mm k ≤ ((rowsC k).filter (fun r => 1 ≤ r)).card + 37   -- sorry
theorem count_main {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : 3 * 2 ^ k ≤ 4 * (Gset k).card   -- PROVED
```

### C.9 `F6A.Main` (10 statements, 0 with `sorry`)

```lean
theorem digit_mem {b x i : ℕ} (hb : 2 ≤ b) (hi : i < Niceness.len b x) :
    Niceness.dig b x i ∈ Nat.digits b x   -- PROVED
theorem mem_IS {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IS k) : x.1 < ss k ∧ x.2 ∈ rowsS k ∧ x.2 < mm k   -- PROVED
theorem mem_IT02 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT02 k) : x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 < mm k   -- PROVED
theorem mem_IT1 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT1 k) : x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 < mm k   -- PROVED
theorem Gset_sub {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Gset k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset   -- PROVED
theorem theoremT {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k
      ∧ Gset k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset
      ∧ 3 * 2 ^ k ≤ 4 * (Gset k).card   -- PROVED
theorem conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)   -- PROVED
theorem family_root {b : ℕ} (hb : b ∈ Niceness.powTwoFamily) (hB : 2 ^ 36 ≤ b) :
    ∃ n ∈ Niceness.I b, 3 * b ≤ 4 * Niceness.distinctLetters b n   -- PROVED
theorem theta_ok : 1 - Real.exp (-1) < (3 / 4 : ℝ)   -- PROVED
theorem conj6_family : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n   -- PROVED
```

Total: 104 statements, 75 with `sorry`, 29 proved.

## Appendix D. Mathlib names used above (each checked with `#check` in `F6A/Probe.lean`, `F6A/Probe2.lean`, or used in a compiled proof)

`Nat.findGreatest_spec`, `Nat.findGreatest_is_greatest`, `Nat.findGreatest_eq_iff`, `Nat.getD_digits`,
`Nat.div_eq_of_lt_le`, `Nat.div_add_mod`, `Nat.pow_mod`, `Nat.pow_le_pow_right`, `Nat.geomSum_eq`, `Nat.geomSum_lt`,
`Nat.lt_of_mul_lt_mul_right`, `Nat.le_mul_of_pos_left`, `mul_geom_sum`;
`Int.natCast_modEq_iff`, `Int.modEq_iff_dvd`, `Int.ModEq.mul`, `Int.ModEq.mul_right`, `Int.ModEq.pow`,
`Int.ModEq.of_dvd`, `Int.ModEq.dvd_iff`, `Int.mod_modEq`, `Int.toNat_of_nonneg`, `Int.toNat_natCast`,
`Int.emod_nonneg`, `Int.emod_lt_of_pos`, `Int.natCast_dvd_natCast`, `Int.eq_zero_of_abs_lt_dvd`,
`Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`, `Int.le_of_dvd`;
`Finset.card_union_of_disjoint`, `Finset.card_image_of_injOn`, `Finset.card_le_card_of_injOn`,
`Finset.card_le_mul_card_image`, `Finset.card_product`, `Finset.card_le_card`, `Finset.disjoint_left`,
`Finset.disjoint_union_left`, `Finset.coe_subset`, `Finset.filter_subset`, `Finset.sum_range_succ`,
`Finset.sum_range_succ'`, `Finset.sum_filter_add_sum_filter_not`, `Finset.mul_sum`,
`Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk`, `Set.InjOn.mono`;
`Polynomial.reflect_mul`, `Polynomial.coeff_X_pow_mul'`, `Polynomial.eval_eq_sum_range'`, `Polynomial.coeff_mul`,
`Polynomial.coeff_C_mul_X_pow`; `List.mem_toFinset`, `List.mem_append`, `List.getD_eq_getElem`, `List.getElem_mem`;
`Real.exp_one_lt_d9`, `Real.exp_neg`, `lt_inv_comm₀`.
Not in this Mathlib: `Polynomial.finset_sum_coeff`; lemmas about `Nat.nthRoot` (only the definition exists);
`Polynomial.ext` is deprecated (use the `ext` tactic).
