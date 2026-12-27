# N13 leg B0: reading of the transfer chain against Lemma N12.3 (design §6 item 4)

Labels: **[R]** read in the port's sources (snapshot `~/research/nice1-fam/base/tree/`, commit `4b7358e`); **[J]**
judgement; one number computed by a 20-second arithmetic check on ivory is marked [J, arithmetic]. Nothing compiled.

## Limits (first)

- A reading, not a compile: a use hidden behind a tactic (`omega`, `nlinarith`, `positivity`) that needs "b = p^A"
  would show only at compile. I looked at every hypothesis of the named declarations and every line of their bodies
  that names `p₀`, `p`, `A`, `he`, `hpp`, `hA`, `ha` [R]; bodies of helpers in other modules were read by statement only.
- `LowFourier` was read whole except the analysis block (lines about 1510–2090: Chord, Fejér, Kernel, Smoothing,
  Pad, Far), read by statement and checked by search for any prime, power or divisor hypothesis (none).
- The quantitative claims (saving exponent, minimal size) are judgement on the paper's (c′)/(d′) and the Lean
  constants, not proved.

## Verdict

**Confirmed, with one refinement [R, J].** No use of kind (iii). The chain `fejer_majorants`, `energyCap`, `padError`,
`low_pair_bound`, `weighted_line`, `block_mix`, `block_step`, `adjacent`, `transfer` contains the whole of the TV
argument in base-free form (moduli `P`, `B`, `M` arbitrary naturals; τ(P) kept symbolic as `(divisorsOf P).card`
inside `energyCap`). The prime enters at exactly the three channels named, **but the second channel has two faces**:
(a) the count inequality (`pp_active_count`), and (b) the *size* of the saving, which the package identifies with
the scale X = b^u of the moduli and of the τ bound (`p^(A*u) = X` in `block_mix`, carried as `ha : p^a = X` by
`cost_square`, `rate_step`). For a composite base the saving S is not X; separating S from X changes
`mixCost`, `cost_square`, `rate_step` (not in design §3's row) and adds a size condition (below). This is the rate
that coordinator decision 2 already makes a parameter; it is served on paper, so kind (ii).

## Uses of "b is a power of one prime", by declaration [R]; kind (i)/(ii)/(iii)

`LowFourier` (namespace `C3`), the eight statements with `p₀`:

| declaration | use | kind |
|---|---|---|
| `mode_energy` | moduli `p₀^e`, fibre `p₀^k`; positivity `pow_pos hp₀.pos`; calls `pp_active_count hp₀ ha` (`ha : 2*a+1 ≤ k`); saving written `(p₀:ℝ)^a` | (i) moduli, (i) count |
| `low_grid_mixing` | moduli; positivity of `p₀^e`; Parseval at modulus `p₀^e`; calls `mode_energy` | (i) moduli |
| `uniform_energy` | moduli; `0 < (p₀:ℝ)` for `field_simp`; saving `2/(p₀:ℝ)^a` | (i) moduli, count |
| `actual_mixing` | moduli; `hd : p₀^e ∣ P`; casts `(p₀:ℝ)^e` | (i) moduli |
| `weighted_mixing`, `reduced_low_mixing`, `dyadic_transfer_bound`, `low_pair_bound` | pass the above; `pow_pos hp₀.pos e` for `smoothed_tv`, `rectangle_energy`, `fejer_majorants` | (i) |

Every one of these uses p₀ only as: the top modulus B = p₀^e (and its positivity and real cast), the fibre modulus
K = p₀^k, and the saving p₀^a with the count from `pp_active_count`. `coarse_zero`, `fiberZero`, `actual_line`,
`offset_replacement`, `smoothed_tv`, `rectangle_energy`, `fejer_majorants`, `fejer_tv`, `energyCap`, `padError`,
`cap_rate`, `pad_rate` are already over arbitrary B, K, P [R].

Further down `LowFourier` and in `LowMix` … `LowComplete`:

| declaration | use | kind |
|---|---|---|
| `mixCost` | last term `P*(2/(p:ℝ)^a)`: the saving | (i) count (size face) |
| `cost_square`, `rate_step` | `ha : p^a = X`: the saving equals the moduli/τ scale X; conclusion `C²·X ≤ 111P²`; rate condition `111·20^(4d)·b^6 ≤ X` | (ii): N12.3 "Sizes"; contributed §4 last display |
| `pp_block_divisors` | `pp_divisors`: τ(p^(Ar)) = Ar + 1 | (i) τ |
| `weighted_line` | `he : b^(k+1) = p₀^e`, `hj : b^k = p₀^j` (rewrite `center_zero`'s moduli), `ha : 2*a+1 ≤ j`; `hp₀` to `low_pair_bound` | (i) moduli, count |
| `block_mix` | `he : b = p^A`, `hA`: (1) `ht` τ(b^r) ≤ b^u by `pp_block_divisors`; (2) `p^(A*u) = X`; (3) b^(k+1), b^k as powers of p; (4) `2*(A*u)+1 ≤ A*k` by `nlinarith` | (i) τ, (i) moduli, (i) count; (2) is (ii) as above |
| `block_step` (derives `1 ≤ A` from `he`, `2^s ≤ b`), `adjacent`, `transfer`, `high_first` | pass `hpp`, `he` | bookkeeping |
| `independent_bound` | passes to `high_first` and to `inventory_start`; `hT` uses the scale 2^(s/3) | low start (design row "2 low start"; N12.2, contributed §3) |
| `exterior`, `exterior_bound` | pass `hpp`, `he`; `hf` to `decouple_relative`, `high_law` (both open the family only by `family_two_le`, `family_mod_four`, `family_mod_five`) | bookkeeping; tier-0 fields |
| `eventual_exterior` | `family_primePow` | site 2 (design) |
| `low_failures` (`LowStart`); `mean_start`, `inventory_start` (`LowInit`) pass to it | three branches on p: p = 3 (`ppScale_three`, `pp_low`), p ∉ {2,3} (`pp_scale_le`, `ppScale_of`, `pp_low`), p = 2 (`clean_bound`, q = 2^(s/3), q³ ∣ b); scale 2^(s/3) | low start: (ii) N12.2, contributed §3 |
| `inventory_low` (`LowInit`) | passes to `transfer`, `inventory_start` | leaf (only `#print axioms`): may stay prime-power |

Kind (iii): **none**.

## The count for a composite base: what serves it [R, J]

- `pp_active_count` is compiled for **every** prime, with constant 2, including p₀ = 2 (`active_count`) and p₀ = 3
  (`three_primitive_modes`). So no constant 7 (contributed §4) and no exclusion of 2, 3 (N12.3 (d′)) is needed.
- Composite count = per-component reduction + `pp_active_count` unchanged: for a mode with not (b ∣ u₀ and b ∣ v₀) some
  q^e ∥ b has q^e ∤ u₀ or q^e ∤ v₀ (N12.3 (c′); contributed §4 "Surviving modes", second sentence); B ∣ speed implies
  q^(e(k+1)) ∣ speed, and the count over range B is (B/q^(e(k+1))) times the count over range q^(e(k+1)) by
  periodicity; then `pp_active_count` at e' = e(k+1), k' = ek, a = ⌊(ek−1)/2⌋. This is `comp_active_count` (B3a).
- The saving: S = min over components of q^⌊(e_q k − 1)/2⌋ ≥ c^((k−2)/2) ≥ b^((16u−3)/20) when every component exceeds
  b^(1/10) (F3, F16) [J]. Cap S at X = b^u (the count hypothesis is monotone in S).
- **Size [J, arithmetic].** The rate condition `111·20^(4(r+k+1))·b^6 ≤ S` with S = b^((16u−3)/20), r+k+1 ≤ 192u holds
  for every u ≥ 12 iff s ≥ 11,548 (with 2^s ≤ b); at s = 8192 it fails for u = 12 … 15. The chain's hypothesis
  `8192 ≤ s` must become 120000 ≤ s (available: `exterior_bound` has it) or the rate condition itself. Design §6.2's
  "above b^(1/10) the present statements hold as they are" is right for the conclusions (1/b³, 1/b²), not for the size
  hypothesis.
- τ: `cap_rate` already takes "τ(P) ≤ X" as a hypothesis; only `block_mix` proves it (`pp_block_divisors`). Composite:
  τ(b^r) = ∏(r·e_q + 1) ≤ (r·s + 1)^ω (N12.3 (d′) "(r+1)^ω"; contributed §4 "(1+rs)^9"). `comp_block_divisors` (B3a).

## What legs B3b and B4 should assume [J]

**B3b (`LowFourier`), 230 lines: grows to about 290.** Add `cost_square` and `rate_step` (and `mixCost`) to the
restated set: about +60 lines. Hypotheses in words:
- the eight statements: a top modulus B > 0 and a fibre modulus K > 0 (B ∣ P where the old statement had
  `p₀^e ∣ P`), f fibre-zero for (B, K), a saving S > 0, and the count hypothesis "for every frequency pair p with not
  (B ∣ p.1·K and B ∣ p.2·K), S · #{x < B : B ∣ speed p x} ≤ 2·B"; conclusions with (B:ℝ) for `(p₀:ℝ)^e` and 2/S for
  `2/(p₀:ℝ)^a`. Old statements as instances: B = p₀^e, K = p₀^k, S = p₀^a, count from `pp_active_count` with 2a+1 ≤ k.
- `mixCost` over S; `cost_square` with 1 ≤ S ≤ X in place of p^a = X (conclusion C²·S ≤ 111P²); `rate_step` with
  `111·20^(4d)·b^6 ≤ S`. The τ hypothesis of `cap_rate` (τ(P) ≤ X) is unchanged.

**B4 (`LowMix` … `LowComplete`), 270 lines: grows to about 310.** Also `exterior_bound` (not in design §3's row);
`inventory_low` may stay prime-power. Hypotheses in words, replacing "p prime, b = p^A" in `weighted_line`,
`block_mix` and everything above them up to `exterior_bound`:
- (T1) for every u ≥ 12 and r ≤ 192u: τ(b^r) ≤ b^u;
- (T2) for every k: a saving S with S ≤ b^((k+1)/16) and the count hypothesis above at B = b^(k+1), K = b^k;
- (T3) the rate: `111·20^(4(r+k+1))·b^6 ≤ S` for the depths used, or simply 120000 ≤ s with every component above
  b^(1/10) — better stated as (T3) itself so that F3' (leg D2, components above b^(1/40)) changes only (T3) and the
  rate of decision 2.
Bundle (T1)–(T3) as one predicate on b; prime powers: (T1) `pp_block_divisors`, (T2) `pp_active_count` with
S = b^u, (T3) `absorb_ge` (needs only 8192 ≤ s). F3, F16: `comp_block_divisors`, `comp_active_count`, (T3) from
120000 ≤ s. The low-start inputs of `independent_bound` (scale Λ for 2^(s/3)) come from leg B2.

**Effect on leg G2 [J].** `pp_active_count` covers 2 and 3, so B3a can prove `comp_active_count` and `comp_block_divisors`
for any components; most of G2's transfer-side 200 lines fall away. G1 (low start at 2 and 3) is untouched.

## What was read, what was not

- Read [R]: `TOOLS/IVORY-RULES.md`; design whole; brief's decisions and rules; N12 §2.2 (N12.2, N12.3, consequence,
  the false uniform lemma); Cross-A §2; Referee A's lines on N12.3; contributed NOTES §4. Lean: `LowFourier` whole
  (analysis block by statement, see Limits); `LowMix`, `LowTransfer`, `LowInit`, `LowStart` whole; `LowExterior` lines
  60–180; `LowComplete` lines 1–25, 100–211 and the uses of `hf` in 26–100.
- Not read: bodies of `pp_low`, `ppScale_of`, `ppScale_three`, `pp_scale_le` (`LowArithmetic`), `decouple_relative`
  (`LowSieve`; uses of the family checked by search), `LowExterior` lines 1–59, `AuxNice3` (a separate dyadic copy of
  the same chain, consumed by none of the declarations above; not checked whether anything on the target path uses it).
- Aside: `family_not_three` (`LowComplete`), `family_not_five` (`Bands`) open `ppFamily`; neither has a user.

## Slips

- The analysis block of `LowFourier` was read by statements and search, not line by line, against the brief's "whole".
