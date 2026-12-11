# Audit C9: independent rebuild and statement audit of `digitsum-crude`

Auditor: a fresh agent that did not write the package (no subagents). 2026-12-11, 19:04–19:15 UTC (`date -u` on
eventeo). Logs, `Audit.lean`, its output and the Python checks are in `audit/` next to this file.

## Verdict on the definition of done (`LEANC/README.md`, items 1–4)

| item | verdict |
|---|---|
| 1. Lake package with the main statements as in the blueprint | **met**: `crude_C` and `Dcr` are character-for-character BLUEPRINT Appendix B (checked by `diff`); `crude_C_tendsto` is the statement of BLUEPRINT §5.5 |
| 2. clean build, no forbidden construct, standard axioms | **met** |
| 3. independent rebuild and statement audit | **met** (this report): nothing vacuous, no weakening other than the ones designed into the blueprint's §5.1 |
| 4. README | **met**: accurate; one imprecision of framing (see §6) |

## 1. Rebuild

- Checkout: `eventeo:~/research/leanc/audit-c9/{digitsum-crude,weyl-top}` rsynced from the ivory mirrors
  (weyl-top without `audit/`, `AUDIT.md`); no `.lake`, no `.git` in either. Free on `/home` before: 33 GB.
- `lake exe cache get`: first attempt succeeded ("Decompressed 9116 already-cached file(s)", exit 0).
- `nice -n 10 lake build` (default jobs): **exit 0**, `Build completed successfully (18310 jobs).`, 19:08→19:10 UTC.
  No Mathlib file was compiled (only `WeylTop.*`, `DigitSumCore.*`, `DigitSumCrude.*` built). The only four
  warnings are "imports `Mathlib` … designed for use with the module system" on `WeylTop/Basic.lean`,
  `WeylTop/Expo.lean`. **No warning mentions `sorry`** (`grep -ci sorry build.log` = 0).
  Last lines:

```
✔ [18289/18310] Built DigitSumCore.Model (40s)
✔ [18291/18310] Built DigitSumCrude.MaxLip (34s)
✔ [18293/18310] Built DigitSumCrude.Moments (40s)
✔ [18295/18310] Built DigitSumCore.Compare (14s)
✔ [18297/18310] Built DigitSumCrude.Flat (16s)
✔ [18299/18310] Built DigitSumCore.Generic (14s)
✔ [18301/18310] Built DigitSumCore (5.4s)
✔ [18304/18310] Built DigitSumCrude.Params (33s)
✔ [18306/18310] Built DigitSumCrude.Main (30s)
✔ [18308/18310] Built DigitSumCrude (5.8s)
Build completed successfully (18310 jobs).
```

- Forbidden-construct search (my `grep -rnE` over every `.lean` file of `DigitSumCore/`, `DigitSumCrude/` and the
  two root files) for `sorry admit axiom native_decide unsafe implemented_by extern opaque partial @[simp]
  instance notation macro syntax elab set_option local attribute`: **no hit** except
  - `set_option linter.unusedVariables false` at the head of every module (harmless: a linter, no effect on checking);
    no other `set_option` at all (no `maxHeartbeats`, no `maxRecDepth`, no `autoImplicit`);
  - 23 `private theorem`/`private noncomputable def` helpers (Compare, Envelope, Generic, Phi, Transfer, Fourier);
    harmless: private names cannot redefine a name used by a main statement. (The `notation`-pattern hits were
    words inside comments.) No `@[...]` attribute anywhere in the two libraries.
- `Audit.lean` (in my checkout only), `lake env lean Audit.lean`: exit 0, no error; every `example` below compiled.
  `#print axioms` gives **`[propext, Classical.choice, Quot.sound]`** for each of `crude_C`, `crude_C_tendsto`,
  `core_main`, `core_B`, `core_rel`, `compare`, `inversion`, `transfer`, `U_flat`.

## 2. `crude_C` in ordinary mathematics, read from the Lean text alone

Notation from the definitions (`#print` output in `audit/audit_out.txt`): `gE d = 2·expE d + expF d` =: g (package
A's exponents; `expo` is the audited recursion of package A); `Dcr d b a' A = 2g(⌊log₂ b⌋ + 2)(a′ + A + 5)` (`Nat.log 2`
is the floor); `U b N x = #{f : Fin N → Fin b : Σ f(i) = x} / b^N` (x ∈ ℤ); `nu b P m₁ M s = #{t < M : P(m₁ + t) ≡ s
(mod b − 1)} / M`; `RP b P s = #{x ∈ {0, …, b − 2} : P(x) ≡ s (mod b − 1)}`; `Int.ModEq` in ℤ, `(b : ℤ) − 1` is an
integer subtraction (not truncated).

**crude_C.** Let d ≥ 2 and b a natural number with b ≥ 2^(2g(2⌈log₂ g⌉ + 3)) and b ≥ 2^(2a_d + c_d + 4). Let P ∈ ℤ[X]
with natDegree d, leading coefficient ℓ > 0, P(n) ≥ 0 for every natural n; a′ ∈ ℕ with ℓ ≤ b^a′; H ∈ ℕ, H ≥ 1, with
|coeff_i P| ≤ H for all i < d; m ∈ ℕ with m ≥ (dH)²; m₁ ∈ {0, 1}; w := the length of the base-b digit list of P(m)
(i.e. the number of base-b digits of P(m), 0 if P(m) = 0); D := Dcr(d, b, a′, max(1, ⌈log_b w⌉)) with `Nat.clog`
the ceiling; assume 10¹²D² ≤ w; and s ∈ ℤ with 25(2s − w(b − 1))² ≤ b²w, i.e. |s − w(b − 1)/2| ≤ b√w/10. Put
I := {m₁, …, m₁ + m − 1} and count := #{n ∈ I : (sum of the base-b digits of P(n)) = s}. Then

1. there is a real η with |η| ≤ (b − 1)/m and (b − 1)ν_I(s) = R_P(s)(1 + η);
2. R_P(s) = 0 ⟹ count = 0;
3. R_P(s) ≠ 0 ⟹ there is a real ϑ with |ϑ| ≤ 4·10⁵·D/√w and count = m(b − 1)ν_I(s)U_w(s)(1 + ϑ).

Literal readings checked: `toNat` is applied only to P(n), n ∈ ℕ, where `hpos` makes it the identity, so the digit
sum is s_b(P(n)) and w is the digit count of P(m) (P(m) ≥ ℓm^d/2 > 0, so w ≥ 1); `Nat.digits` in base b ≥ 2^220 has
the ordinary convention; `Ico m₁ (m₁ + m)` with m₁ ≤ 1 is {0, …, m − 1} or {1, …, m}; `nu b P (↑m₁) m s` averages
over exactly that I; `RP` ranges over {0, …, b − 2}, a complete residue system mod b − 1 (b − 1 ≥ 1); every cast in
the conclusion is ℕ → ℝ or ℤ → ℝ of a non-negative or exact quantity; `Real.sqrt w` with w ≥ 10¹²D² > 0 is positive.
`U b w s` for s outside [0, w(b − 1)] is 0 (checked: `U 3 2 5 = 0`, `U 3 2 (-1) = 0`), but the window lies inside the
support: b√w/10 ≤ w(b − 1)/2 ⟺ √w ≥ b/(5(b − 1)), true for w ≥ 1. Theorem A is **not** assumed: the core takes it
as the hypothesis `InvTop d a e c f`, and `crude_C`'s proof discharges it with package A's proved `invTop d`
(`Main.lean:259`); `crude_C` has no such hypothesis and its axioms are the three standard ones.

## 3. Comparison with BLUEPRINT §5.1 (clause by clause)

| clause | §5.1 | Lean | classification |
|---|---|---|---|
| d, exponents, g | d ≥ 2, g = 2e + f | `2 ≤ d`, `gE` | equivalent |
| thresholds | b ≥ 2^(2g(2⌈log₂g⌉+3)), b ≥ 2^(2a+c+4) | `hb1`, `hb2` (`Nat.clog 2` = ⌈log₂⌉) | equivalent |
| P | degree d, ℓ ≥ 1, P(n) ≥ 0 for n ≥ 0 | `natDegree = d`, `0 < leadingCoeff`, `hpos` | equivalent |
| a′, H, m | ℓ ≤ b^a′; H ≥ 1, \|γ_i\| ≤ H (i < d); m ≥ (dH)² | same | equivalent |
| w, A, D | digits of P(m); A = max(1, ⌈log_b w⌉); D = 2g(L₂+1)(a′+A+5), L₂ = ⌊log₂b⌋+1 | `hw`, `hD` | equivalent |
| range | w ≥ 10¹²D² | `hwD` | equivalent |
| window | \|s − w(b−1)/2\| ≤ b√w/10 | `25(2s − w(b−1))² ≤ b²w` in ℤ | equivalent (both sides ≥ 0; square and multiply by 100) |
| I | {0..m−1} and {1..m} | `Ico m₁ (m₁+m)`, `m₁ ≤ 1` | equivalent |
| conclusions | bracket with \|η\| ≤ (b−1)/m; zero case; relative form with 4·10⁵D/√w | same, η, ϑ existential | equivalent |

No difference from §5.1 at all; the Lean text is verbatim Appendix B.

## 4. Comparison with the written Theorem C (PROOF §0.4)

| # | difference | classification |
|---|---|---|
| W1 | window b√w/10 instead of C·b·√w, 0 ≤ C ≤ 0.33√(ln w) | **weaker, by design** (fewer s) |
| W2 | b ≥ 2^(2g(2⌈log₂g⌉+3)) and ≥ 2^(2a+c+4) instead of b ≥ B₀(d): 2^220 / 2^1380 / 2^8284 / 2^51500 / 2^277588 against 2^218.39 / 2^1365.11 / 2^8152.27 / 2^46253.22 / 2^249858.16 for d = 2..6 (my bisection for x₀) | **weaker, by design** (larger b) |
| W3 | range hypothesis w ≥ 10¹²·D_cr² instead of (α) w ≥ b or (β) W_low(1) ≤ w < b with (C+1)D(1)/√w ≤ 10⁻³ | **weaker, by design** for w < b (larger D, factor 10¹² instead of 10⁶(C+1)²). For w ≥ b and a′ ≤ log₂ b (the written hypothesis) the crude condition is implied: I checked at the thresholds for d = 2..6, A = 1..199 (log-margin ≥ 97 at d = 2; the margin grows with b), `audit/alpha.py` |
| W4 | D_cr = 2g(⌊log₂b⌋+2)(a′+A+5) with A = max(1, ⌈log_b w⌉) instead of the written D(A), A = max(1, log_b w) real | **different constant, by design** |
| W5 | error 4·10⁵·D_cr/√w instead of 25(C+1)D/√w + 0.43w^(−1/3) + 1.48b^(−1/2)w^(−0.0465) | **not comparable, by design**: larger for moderate w, but O(log w/√w) beats the written w^(−1/3) term for very large w (d = 2, b = 2^220, A = 1: crude < 0.43w^(−1/3) once w > 2.3·10⁶²) |
| W6 | no hypothesis a′ ≤ log₂ b | **stronger** (by design; the written Remark gives the same with w ≥ max(b, 2^a′)) |
| W7 | any H ≥ 1 bounding \|γ_i\| (i < d), not H := max(1, \|γ_i\|) | **equivalent** (instantiate H at the max; a larger H only restricts m) |
| W8 | "the same holds for {1..m}" is m₁ ∈ {0, 1} | equivalent |
| W9 | no Gaussian form of U_w(s) (the paragraph after Theorem C, Lemma 8.1) | **not proved, by design** (D6 replaces §8) |
| W10 | the limit sentence is a separate theorem (§5) | by design; see §5 |

No weakening that is **not** by design. Nothing vacuous (§5).

## 5. Non-vacuity, toy checks, the limit

**Toy checks (all compiled in `Audit.lean`):** `(Nat.digits 10 4761).sum = 18` (`norm_num`), `dsum 10 4 4761 = 18` and
`dsum 10 7 4761 = 18` (padding), `(Nat.digits 2 13).sum = 3`; crude_C's `count` at b = 10, P = X², I = [0, 10),
s = 9 is 3 (n = 3, 6, 9); `U 2 2 1 = 1/2`, `U 2 2 0 = 1/4`, `U 3 2 2 = 1/3`, `U 3 2 5 = 0`, `U 3 2 (−1) = 0`;
`RP 4 X² 1 = 2`, `RP 4 X² 2 = 0`, `RP 4 X² 4 = 2`, `RP 4 X² (−2) = 2` (depends on s mod b − 1 only, negative s
fine), `RP 11 X² 4 = 2`, `RP 11 X² 3 = 0`; `nu 4 X² 0 3 1 = 2/3` (n = 0, 1, 2), `nu 4 X² 1 3 0 = 1/3` (n = 1, 2, 3).
So `dsum`/`Nat.digits` sum is the ordinary digit sum, `U` is the digit-string count over b^N, `RP` is R_P and `nu` is
ν_I as in PROOF §0.1.

**Thresholds** (`audit/thresholds.py`, the recursion of PROOF §0.2 from scratch): the table for d ≤ 6 matches §0.2;
the exponents of `hb1` are 220, 1380, 8284 (51500, 277588 for d = 5, 6) and of `hb2` 32, 140, 665; the binding one is
`hb1`: 2^220, 2^1380, 2^8284, as the blueprint says. Also proved by `decide` in `Audit.lean` from the Lean definitions.

**Instance with content:** d = 2, P = X², b = 2^220, a′ = 0, H = 1 (|γ₀|=|γ₁|=0), so m ≥ 4. `gE 2 = 10`;
both thresholds hold (2^220 ≥ 2^220, 2^220 ≥ 2^32). For w ≤ b, A = max(1, ⌈log_b w⌉) = 1 (proved in `Audit.lean`), and
`Dcr 2 (2^220) 0 1 = 26640` (proved). So hwD needs w ≥ 10¹²·26640² ≈ 7.10·10²⁰ (< b, so A = 1 is consistent). Take
m = b^k: P(m) = b^(2k) has w = 2k + 1 digits; k = 4·10²⁰ gives w = 8·10²⁰ + 1 (log₂ m ≈ 8.8·10²²; it cannot be
enumerated, but every hypothesis is a closed condition on these numbers). The error bound is 4·10⁵·26640/√w ≈ 0.38 < 1
(→ 0.4 at the least admissible w), so the conclusion says count ∈ [0.6, 1.4]·m(b−1)ν U_w(s), not a triviality; the
window has half-width b√w/10 ≈ 2.8·10⁹·b > b − 1, so it contains every residue class mod b − 1, in particular s ≡ 0 =
P(0), where R_P(s) ≥ 1; there the main term is positive (U_w(s) > 0 inside [0, w(b − 1)], and (b−1)ν ≥ R_P(1 − (b−1)/m)
> 0), so neither side is forced to 0. Any larger k (larger w, still A = 1 while w ≤ b) works too.

**`crude_C_tendsto`.** For fixed d ≥ 2, b ≥ 2, P (natDegree d, ℓ > 0), a′, and every ε > 0, there is m₀ such that for
every m ≥ m₀, with w the digit count of P(m) and D = Dcr(d, b, a′, max(1, ⌈log_b w⌉)) (the same D as `crude_C`):
10¹²D² ≤ w, 4·10⁵D/√w ≤ ε and (b − 1)/m ≤ ε. **Sufficient:** for fixed d, b above both thresholds, P with `hpos`, a′
with ℓ ≤ b^a′ and H fixed, take m ≥ max(m₀, (dH)²); then every hypothesis of `crude_C` holds for every s in the
window and both m₁, and |η|, |ϑ| ≤ ε with bounds independent of s, so the relative error of the count against
m·R_P(s)·U_w(s) (product (1+η)(1+ϑ)) tends to 0 uniformly in the window. Nothing is missing except the trivial
combination step (there is no single Lean theorem stating the combined limit; this is the designed form O5/§5.5).

## 6. The generic core, in one paragraph

`core_main`: given Theorem A as a hypothesis `InvTop d a e c f` for abstract exponents, d ≥ 1, the inequalities
`CoreHyp` (b ≥ 10, 2D ≤ w, G ≥ ln b + 4, the level/arc conditions Q_T₀ ≤ b^K₁, V_T₀ ≤ b^K₂, K₁ + K₂ + 2 ≤ D, a
stabilisation index Λ ≤ D, p_T₀, s_T₀ ≤ D, strictly increasing levels T with T(0) = T₀ ≥ 1, and the shell sums ≤
E_small) and `PolyData` (degree d, 0 < ℓ ≤ b^a′, 0 ≤ P(n) < b^w on I, b^w ≤ 2ℓM^d b^κ₀), it bounds
|Pr_{n∈I}(s_P(n) = s) − (b − 1)·E_{n∈I}[1{P(n) ≡ s} U_{w−2D}(s − s_edge(n))]| by E_small + E_big (explicit).
`core_B` adds a flatness pair Lo ≤ U_{w−2D}(s − v) ≤ Hi on 0 ≤ v ≤ 2D(b − 1) and bounds |Pr − (b−1)ν_I(s)U_w(s)| by
(Hi − Lo)/Lo·(main term) + E_small + E_big; `core_rel` turns that into Pr = main·(1 + ϑ), |ϑ| ≤ (Hi−Lo)/Lo + E_add/mlow,
given mlow ≤ main and E_small + E_big ≤ E_add. `compare` is the raw Prop. 7.5 (‖χ(θ) − Σ_J χ_J(θ)‖ ≤ E_small + E_big),
`inversion` the Fourier inversion of it (needs only 2D ≤ w, b ≥ 3, the range of P), `transfer` Lemma 5.1 (|Z(h)| ≥
1/T ⟹ h/b^w within V_T/b^w of a rational of denominator ≤ Q_T), `U_flat` the crude flatness (b ≥ 10, ⌊√N⌋ ≥ 3,
8bN ≤ 2^⌊N/2⌋, window 4|2(s−v) − N(b−1)| ≤ b⌊√N⌋ ⟹ a pair with Lo ≥ 1/(48b⌊√N⌋), (Hi−Lo)/Lo ≤ 292032D/⌊√N⌋).
These are honest conditional statements; `crude_coreHyp`/`crude_Eadd` discharge `CoreHyp` and the error budget for
the crude constants, and package A's `invTop` discharges `InvTop`.

## 7. The package's README and NOTES (read after the above)

The README's statement of `crude_C` and `crude_C_tendsto` in ordinary mathematics matches my reading exactly;
its Lean block is the compiled statement; the outline and the departures D1–D9 are consistent with the
blueprint; the list "What the crude theorem does NOT give" names W1, W2, W3, W4/W5 and W6. One imprecision of framing:
it lists the error term under "Larger constants", but 4·10⁵D/√w is not uniformly larger than the written error
(W5: for very large w it is smaller, since the written bound carries 0.43w^(−1/3)); it would be exact to say "not
comparable". It also does not say in that list that no Gaussian form of U_w(s) is given, but says it in the window
bullet ("no Gaussian form of U_w(s)"). Its estimate "written D ≈ 67.6A + 190 at d = 3" agrees with my rough
recomputation for prime-power b, a′ = 0 (≈ 67.6A + 190). NOTES.md (8,600 words) records no deviation in meaning
of a final statement; consistent with what I found.

## 8. What I could not check

- I did not read the 5,200 lines of proofs (not needed: Lean checks them; the axioms are standard).
- The instance of §5 cannot be evaluated in Lean (m has ≈ 10²³ bits); its hypotheses are checked by the arithmetic
  above and the parts `Dcr = 26640`, A = 1, the w-bounds are proved in `Audit.lean`.
- W3's claim "(α) with a′ ≤ log₂ b implies the crude range condition" is checked numerically at the thresholds
  (d ≤ 6, A < 200), not proved for all b.
- Weyl-top was not re-audited (done in A4); I only used that `invTop` is its proved theorem.
