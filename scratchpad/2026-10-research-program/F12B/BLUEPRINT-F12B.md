# BLUEPRINT-F12B: conjecture 12 for every base b ≥ 10^(10⁹) + 1, in Lean (package `conj12b`, library `F12B`)

Written 2026-12-14 21:43–23:03 UTC by one designer, alone. The mathematics is the contribution `c12-effective` of
the contributor **Lumen** (`PROOF.md`, `NOTES.md`, `Chain.lean`, `Lift.lean`; "PROOF" below), together with the
three referee reports `contrib-checks/pr4/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md` ("A", "B", "C"), which are treated
as part of the proof. Checks behind this file: `F12B/blueprint_check.py` (output `F12B/blueprint_check.out`, cited
as [c X name], X the group letter) and the scratch Lake package `eventeo:~/research/leanc/scratch-12b/` (library
`F12B`; sources and logs copied to `F12B/scratch-12b-snapshot/`). **Every Lean statement of this file compiles
there** (Lean 4 v4.36.0, Mathlib v4.36.0; builds `logs/b06.log`, `b07.log`, `b08.log`, every module exit 0;
`logs/check-02.log`), **and every statement that has a small case was tested on exact data** (0 failures in 45
groups; the statements that have niceness as a hypothesis have no instance to test, §0.3). Difficulty marks: ★
routine, ★★ needs care, ★★★ long or risky.

Notation: b the base, **m = b − 1**, n = [a]^u[c]^v (v copies of c at the bottom, u copies of a at the top),
L = u + v, w = min(u, v), e(t) = exp(2πit) (`WeylTop.ee`), ‖t‖ the distance to ℤ (`WeylTop.distInt`),
dig(N, i) = ⌊N/bⁱ⌋ mod b (`Niceness.dig`), len(N) (`Niceness.len`), **Λ = Λ(m) = ⌊log₂ m⌋ + 1** (`LL m`),
**T = Λ⁴** (`Tsc m`).

## 0. Verdict

**The bridge holds, and it is already proved in Lean.** The written theorem, restated as Theorem T (`core`: no
number with the value and the length of a two-run number has b pairwise different digits in its square and cube
together), implies

```lean
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

through his definitions; the implication is `F12B/Main.lean` (55 lines, compiled), which uses the proved lemmas
`F12.tworun_val`, `tworun_bounds`, `nice_len`, `nice_cross`, `nice_sq_inj`, `nice_cu_inj` of the finished package
`conj12p`. The two halves of the bridge (`twoRun_of_digits`, `niceDig_of_nice`) show the three standard axioms
only. `Check.lean` type-ascribes `conj12_large` to the target statement verbatim, and `conj12_above` is the
corollary in the literal shape of `Niceness.conj12` with the extra hypothesis on b. **The threshold is the one
asked for, 10^(10⁹) + 1 ≤ b; it is not raised.**

**No kill criterion is met.**

- *The bridge* holds (§4).
- *No lemma of the written proof or of a referee's closing argument was found false when stated formally.* Every
  identity, digit formula and structural lemma was tested with exactly its hypotheses (§0.3).
- *The formal proof needs about twelve legs* (≈ 7,700 proved lines in 16 modules, §9), plus contingency: under
  twenty. No split into two packages is needed; the natural one (analytic lemmas / digit side) is given in §10.3
  anyway, because each half stands on its own.

**What the design changes** (each departure is proved in full in §4–§6 and listed in §7):

1. **The scale is T = Λ⁴** with Λ the number of binary digits of m, in place of T = 10^t with
   10^(10⁷t) ≤ m. Every logarithmic loss is then a power of Λ and is absorbed by "Λ ≥ 3·10⁹"; the only facts
   about the numeral are `LL_large_gen`, `dyadic_pow`, `big_of_pow` (§3).
2. **A zero phase forces m | X** (one line, §4.3). So quadratic blocks and the anchor have no zero phase, the
   written "(s − 8)/3" three-way cut disappears, and the zero phases of the linear blocks (at most two positions
   in all) are an error term of the ℓ¹ norm.
3. **The Frequency lemma with smaller exponents** (§5.5): the order threshold is A² (written: A³), the bin cut-off
   A³ (written: A⁸), and the logarithm goes into the hypothesis (48·Λ·b ≤ A·|sum|). No reduced fractions:
   the lift is r·ν = p·m with r = gcd(X, m)·d.
4. **The linear estimate without bounded variation** (§5.3): the cut is a second bin coefficient, both are
   geometric sums.
5. **The exponent ledger is re-derived** (§6.5): H = T^4630 in the long case, and everything follows from
   T^(2·10⁶) ≤ m (the written proof needs T^(8.5·10⁶) with a larger T).

**Size: about 7,700 proved lines** (statements now: 1,275 lines; 132 statements, 123 with `sorry`, 9 proved),
**twelve proving legs** of 450–800 lines after the skeleton (which exists: the scratch package), two at a time:
six rounds, then the audit.

### 0.1 A by-product, not claimed

With the constants of this design the argument needs only Λ ≥ 2²⁸ (the dyadic inequality (j+1)·8·10⁶ ≤ 2ʲ − 1
holds from j = 28), i.e. about **b ≥ 2^(2²⁸) ≈ 10^(8.1·10⁷)**, an exponent twelve times smaller than the
statement. This is a consequence of departures 1–3, which only this designer has checked (§10.1, risk 1). The
target statement is kept at 10^(10⁹); lowering it is one numeral in `Scale` and `Main` (§10.2).

### 0.2 Observations on the written proof (beyond the three reports; none is an error)

1. **PROOF §2, "remove the zero phases … It contains a remaining consecutive block of length at least
   (s − 8)/3".** A zero phase at k means m^p | X + m(…), hence m | X. In every block the proof keeps as quadratic
   (gcd(X, m) < m) and in the anchor (gcd(x², m) ≤ 40 < m) there is none, so the division by 3 and the counts
   "seven square and eleven cube intervals" are not needed (5 and 9 suffice). [c J `sLab_zero_phase`: 20,000.]
2. **PROOF §2, "Thus N ≤ M = m/gcd(s, m) by distinctness"** is used for retained blocks after the zero phases are
   removed; stated for a whole interval it is N ≤ M + 2 (two positions may carry 0 and m). The linear estimate
   holds for N·gcd(s, m) ≤ 3m with the same proof (§5.3), which is how it is designed here.
3. **PROOF §5.2, "A zero remainder allows splitting into at most |D| linear blocks":** when also m | X the
   classes may contain the (at most two) zero phases; the labels 0 or m there are not the linear label. This is
   inside the written count only through the "11 retained intervals"; here it is an explicit error term (§6.2).
4. **PROOF §3, (2):** the lift need not be in lowest terms anywhere (the drift estimate, (3), the uniqueness
   and the additivity all work for any representation r·ν = p·m with the size bounds). The design never reduces
   a fraction.
5. **PROOF §4** is stated with K = H¹³; nothing in §5 needs more than K = H⁷ here (short case: q ≤ T⁶).
6. **The hypothesis a ≠ c is never used** (as in the prime case), nor is a ≠ 0 beyond the digit list.

### 0.3 What was tested, and what cannot be

Tested on exact data (integers, fractions) or in floating point with room [output `blueprint_check.out`]: the
scale lemmas; the finite Fourier identities; the bin expansion on every bin for m ≤ 7 (p = 1, 2, 3) and the
block expansion for m ≤ 6; the envelope and the sum of the bin coefficients; **the linear estimate** (174 blocks,
m ≤ 360, including three periods and step 0: largest ratio 0.018); **the shift bound** (2,733 cases, ratio ≤ 0.69;
it fails without the order hypothesis); the spaced sum; the four divisibility lemmas of the bins (563,630);
**the drift bound** (2,500, ratio ≤ 0.71); the junction algebra; **the digit lemmas `sq_dig`, `cube_dig` on
116,478 positions of 3,268 real two-run numbers** (b from 3 to 10⁵; a = c, c = 0, a or c = m, u or v = 1, digits
sharing factors with m; 12,114 zero phases), and `dig_of_junctions` on 91,778; the ten values of X on 401,997
positions; the cubic forms; the two linear-structure lemmas with explicit witnesses (10,000); the partition by
junctions; the block lengths; the algebra of the long case; both ledgers in exact arithmetic.

**Not testable:** `freq_lemma`, `lift_fine`, `lift_coarse`, `lifts_exist`, `binary_obstruction` (their
hypotheses need m ≥ 4·48⁷ and sums over m³ bins; only their ingredients and the inequalities of their proofs
were tested, [c H freq_lemma], [c I ledger]); and the thirteen statements that assume `NiceDig` (`nice_sum`,
`nice_extreme`, `anchor_gcd`, `block_relation`, `nice_decomp`, `long_end_gcd`, `short_relation`, `short_case`,
`long_gcd`, `long_ends`, `long_common`, `long_case`, `core`): the only nice two-run number is (10, 69), where every
block is empty. They are type-checked, derived on paper below from tested statements, and two compositions are
proved in Lean (`force_relation` from `forcing` and `freq_lemma`; `core` from the two cases).

### 0.4 The contributor's revised text (received 22:55 UTC, not yet reviewed here)

`pr9/contrib/lumen/c12-revisions/effective/PROOF.md` (with `audit.py`; its `NOTES.md` is one directory up) was
read against the original and the three reports, passage by passage (the whole difference is 23 passages).
Statements, exponents and the threshold are unchanged. **No place was found where the revision and a report
disagree on an argument.** It writes out: the sign of the tail and the zero phase (A GAP 3; the same as §4.3
here); the linear estimate with variation π + 4 and the two harmonic sums (A GAP 1, B S1, C S2); the polynomial
extension, N ≤ m and the boundary H(H − 1) in the shift bound (A GAP 2, B G2, C G2, S3); the class count and the
per-class tail (C G3); r | g·d_j (C G4); p ≠ 0 from ν ≠ 0 **and** gcd(r, b) = 1 (it gives both the argument of
C and that of B G1, which C had called unnecessary: no conflict); the binomial identity of the drift (C G5);
|c_j| ≤ 1 and the weaker constants of (2) (C G6, S4, B S2); 0 ∈ S and the error term in the choice of a block
(C G7, G9, B G5); the two-cutoff comparison 4H⁴⁵⁹ < b (C G8, B (ii)); the mean in the two regimes and "no
splitting" in §5.1 (A GAP 4, SLIP 4); the separation of the groups (B G3); c = 0 and a digit m in §5.2 (B G4);
(27² − 8²)U = 0 (B S3). Constants differ from the reports only inside the stated bounds (envelope sum
1 + 12(1 + ln m) against A's 1 + 12(1 + ln(m/2)); Σ|c_j| ≤ 1 + 4(1 + ln M) against C's 2 + 4 ln(M/2 + 1)); each
was recomputed. **Left as in the original** (none is an error): §4 still asks m ≥ H⁸⁵⁰ where 8H⁸²⁴ < b is used
(A SLIP 1); K and r are still reused in §5.2 (C S1); "d_j is the denominator of (h + j)/n_*" still uses
b ≡ 1 (mod n_*) silently (B, "least secure step"). The repaired `audit.py` compares fractional gaps exactly
(A SLIP 2); it was read, not run. The revision changes nothing in this blueprint: where it agrees with the
reports it can be read in place of PROOF; the pointers below are to the original numbering, which it keeps.

## 1. The final statements (compiled)

```lean
-- Main (proved)
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
    a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
theorem conj12_above : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
    a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69
-- Theorem T (proved from `short_case`, `long_case`)
theorem core {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False
-- the analytic theorems (`sorry`); full statements in Appendix C
theorem linear_estimate {m : ℕ} (hm : 2 ≤ m) (B s y₀ N : ℕ) (hN : N * Nat.gcd s m ≤ 3 * m) :
    ∑ h ∈ sres (m + 1), ‖esum (m + 1) N (linLab m B s y₀) h‖ ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1)
theorem freq_lemma {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m) (h : ℤ) (h0 : h ≠ 0)
    (hh : 2 * |h| ≤ m + 1) (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, |j| ≤ A ^ 3 ∧ 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ → 5 * K * G * A ^ 5 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1)
theorem binary_obstruction {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι} {X U α β : ι → ℤ}
    {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) : False
```

Definitions: `F12B/Defs.lean` (Appendix C.1). Nothing is defined in the namespaces `Niceness`, `F12`, `Lumen`.

## 2. How the formal proof is shaped (the representation decisions)

1. **Niceness and the digit list enter through two propositions** (`Defs`): `TwoRun b n u v a c` (the value
   m·n = a·b^L − (a − c)·b^v − c and b^(L−1) ≤ n < b^L) and `NiceDig b n` (len(n²) + len(n³) = b; no letter twice:
   across, within the square, within the cube). Everything below `Main` uses only these; `Nat.digits` and
   `Niceness.Nice` occur in `Main` alone.
2. **Positions are natural numbers, labels are natural numbers below b, blocks are intervals of positions.**
   There is no type of "blocks of labels" and no indicator function on the alphabet for a block: a family of
   labels `lab : ℕ → ℕ` on `range N` is represented by its exponential sums
   `esum b N lab h = Σ_{i<N} e(h·lab(i)/b)` (h ∈ ℤ), a set of labels `S : Finset ℕ` by `fsum b S h`. Only the
   complement f of the linear parts is a set: **`Sf : Finset ℕ`**, so "f is 0/1-valued" is true by
   construction, and "f = Σ quadratic blocks + error" is the identity of exponential sums `BinData.hdec`
   (equivalent by Fourier inversion, never used as a pointwise statement).
3. **Fourier coefficients are explicit sums of `WeylTop.ee`, frequencies are integers, and a complete residue
   system is the set of signed residues** `sres M = [−⌊M/2⌋, M − ⌊M/2⌋) ⊂ ℤ` (2|j| ≤ M for j in it). Sums are
   unnormalised (no division by b until the last step of §5.7): the ℓ¹ norm is `Σ_{h ∈ sres b} ‖esum …‖ ≤ W·b`.
   Mathlib's `ZMod` characters, `ZMod.dft` and `AddChar` are **not used**: the proof needs the integer
   representative of a frequency (ν = h + j·b, |h| ≤ b/2) at every step. For the one place where functions on the
   alphabet are multiplied (the chain rule, §5.7) the functions are `Fin b → ℂ`, the characters
   `chi b h : Fin b → ℂ`, the coefficient functional `coef b h : (Fin b → ℂ) →ₗ[ℂ] ℂ` (defined without proof
   obligations as a sum of projections), so that `Lumen.Chain.chain` applies with Ω = `Fin b`, I = ℤ.
4. **A linear block** is `linLab m B s y₀ i = N + [y₀ ≤ N]`, N = (B + s·i) mod m: a progression modulo m with
   one cut. Square blocks are linear with s = −X mod m (`sLab_linear`); a cube block with m | q·X is linear
   along each class modulo q (`qLab_linear`). **A quadratic block** is `qLab b X U α β k = ⌊b·(Y mod m³)/m³⌋`
   with `qY m X U α β k = X + m(U − (k+1)X) + m²(α + βk + X·C(k, 2))` on N consecutive positions from k₁
   (`qsum`). The four integers are the junction sums `X3, U3, A3, B3` of §4.2.
5. **"A rational frequency of small height attached to a mode h"** is a pair of integers (p, r), 1 ≤ r ≤ R,
   |p| ≤ P, with `Lumen.Lift.Rep m h p r` (r·h ≡ −p mod b); the frequency is z = p/r ∈ ℚ. It is produced as
   r·(h + j·b) = p·m (`freq_lemma`) and turned into `Rep` by `Lumen.Lift.binFrequency`. Never in lowest terms.
   `lifts_exist` packages the lifts of all significant modes as one function `z : ℤ → ℚ` with z(0) = 0, exact
   additivity on relations of length ≤ 3 ending at h₀ (`Rep.triple`, `Rep.unique`), and |z(h₀)| ≥ H⁻⁷.
6. **The chain rule** is `Lumen.Chain.chain` verbatim, specialised in `chain_fourier` to
   P = Σ_{h∈S} a_h·χ_h, D = Σ_{h∈S} z_h·a_h·χ_h and L = `coef b h₀`: z_{h₀}·(3L(P²) − 2L(P³)) = 6·L(D·(P − P²)).
   The polynomial 3x² − 2x³ is never a function: only L(P²) and L(P³) occur. "f is 0/1-valued" enters as
   (P − P²) = (P − f)(1 − P − f) pointwise on `Fin b` with f the indicator of `Sf` (`smooth_idem`). The scalar
   contradiction is `Lumen.Chain.obstruction` verbatim (H ≥ 100 real; the exponents 7, 2, 3, 10 fit, §5.7).
7. **The hierarchy of huge constants.** T = `Tsc m` = Λ⁴ is a definition; H is T or T^4630; every other
   constant is a power of T with an explicit exponent ≤ 2·10⁶. The size of the base enters through
   `Big b := 3·10⁹ ≤ LL (b − 1) ∧ Tsc (b − 1) ^ 2000000 ≤ b − 1` only, and inequalities between powers are
   proved by `pow_le_pow_right₀`/`Nat.pow_le_pow_right` (exponent monotone, T ≥ 1), `pow_add`, `pow_mul`,
   `Big.pow_le` (T^k ≤ m for k ≤ 2·10⁶) and absorption of numerical factors by one power of T (T ≥ 10³⁶).
   **Nothing is evaluated** (§3).
8. **Junction intervals are not enumerated.** The exponents of (m·n)^p are `je2 u v : Fin 6 → ℕ`,
   `je3 u v : Fin 10 → ℕ` with coefficients `jz2`, `jz3`; the sums over the junctions above a position are
   `JX`, `JU`, `JA`; the block of a junction value ε is `blk e q len ε` (positions k < len with ε + q ≤ k and no
   junction in (ε, k]); the generic lemmas `blk_interval`, `blk_disjoint`, `blk_cover`, `blk_const` replace the
   order of the junctions, which depends on u against v, 2v, v/2.

## 3. The scale and the numeral 10^(10⁹)

**Definitions.** Λ = `LL m` = `Nat.log 2 m + 1`, so 2^(Λ−1) ≤ m < 2^Λ (m ≥ 1). T = `Tsc m` = Λ⁴.

**Lemma 3.1 (`harm_le`).** Σ_{j=1}^{n} 1/j ≤ Λ(n). *Proof.* Induction on the dyadic block: Σ over
2ⁱ ≤ j < 2^(i+1) is ≤ 1, and n < 2^(Λ(n)). ∎ [c A: n ≤ 6000, exact.] Mathlib's `harmonic_le_one_add_log` is not
used (it would bring `Real.log`).

**Lemma 3.2 (`LL_large_gen`).** If 10^e ≤ m then 3e ≤ Λ(m). *Proof.* 2^(3e) = 8^e ≤ 10^e ≤ m
(`pow_mul`, `Nat.pow_le_pow_left`), so 3e ≤ `Nat.log 2 m` (`Nat.le_log_of_pow_le`). ∎

**Lemma 3.3 (`dyadic_pow`).** For x ≥ 3·10⁹: x^(8·10⁶) ≤ 2^(x−1). *Proof.* Let j = `Nat.log 2 x` ≥ 31, so
2ʲ ≤ x < 2^(j+1) and x^K < 2^((j+1)K), K = 8·10⁶. It suffices that (j + 1)K ≤ x − 1. For j = 31:
32K = 2.56·10⁸ ≤ 3·10⁹ − 1. For j ≥ 32 by induction (j + 1)K ≤ 2ʲ − 1 ≤ x − 1: 33K = 2.64·10⁸ ≤ 2³² − 1, and
(j + 2)K ≤ 2(j + 1)K ≤ 2^(j+1) − 2. ∎ [c A: the numbers; an exact small-scale twin of the argument.]

**Lemma 3.4 (`big_of_pow`).** If e ≥ 10⁹ and 10^e + 1 ≤ b then `Big b`. *Proof.* m = b − 1 ≥ 10^e, so
Λ ≥ 3e ≥ 3·10⁹ (3.2); T^(2·10⁶) = Λ^(8·10⁶) ≤ 2^(Λ−1) ≤ m (3.3). ∎ Consequences (`Big.T_large`, `Big.large`,
`Big.pow_le`): T ≥ (3·10⁹)⁴ ≥ 10³⁶; 400,000·Λ³ ≤ Λ⁴ = T; b ≥ 10³⁶; T^k ≤ T^(2·10⁶) ≤ m for k ≤ 2·10⁶.

**The numeral.** `big_of_numeral` is `big_of_pow (10 ^ 9) le_rfl hb`, a term. **The kernel refuses to evaluate
`10 ^ (10 ^ 9)`** ("the kernel refused to evaluate `Nat.pow` because the result would exceed the maximum numeral
size"), and it tries to whenever a definitional check has to unfold the power, for instance when a lemma about
`^` with another instance path (`Nat.one_le_pow`) is applied to the literal; `omega` evaluates the power in the
elaborator (a minute) and then fails in the kernel (met in the scratch package, Appendix A.1). Hence the rules:
**(i)** every fact about a power of ten is proved for a variable exponent e and used at e = 10⁹ by application;
**(ii)** no module other than `Scale` and `Main` mentions the numeral: the legs receive `hB : Big b`;
**(iii)** in `Main` the hypothesis `hb` is only passed on (`two_le_of_pow (10 ^ 9) hb`, `big_of_numeral hb`).
The powers T^k with k up to 4630·401 have a variable base and are never evaluated by any tactic; exponents are
compared by `norm_num` on small numerals.

**What raising the threshold would buy: nothing.** The margin is already a factor 12 in the exponent (§0.1).

## 4. The bridge, on paper, in full (digit side; D-1, D-2)

Throughout b ≥ 3, m = b − 1 ≥ 2, gcd(b, m) = 1; `TwoRun b n u v a c` with u, v ≥ 1, a, c < b. No niceness in
§4.1–4.6.

### 4.1 From `Nat.digits` and `Nice` (`twoRun_of_digits`, `niceDig_of_nice`; proved in Lean)

`Nat.digits b n = replicate v c ++ replicate u a` gives the value (`F12.tworun_val`) and b^(L−1) ≤ n < b^L
(`F12.tworun_bounds`, which needs u ≥ 1 only: `Nat.digits` has no leading zero, so the list hypothesis itself
forces a ≠ 0). `Nice b n` gives `NiceDig b n` (`F12.nice_len`, `nice_cross`, `nice_sq_inj`, `nice_cu_inj`).
Lengths (`tworun_len`, proved): 2L − 1 ≤ len(n²) ≤ 2L, 3L − 2 ≤ len(n³) ≤ 3L. With `NiceDig`: b = len(n²) + len(n³),
so **5L − 3 ≤ b ≤ 5L**.

**Edge cases, all inside the general argument.** c = 0, a = m, c = m: the digit lemma 4.3 has no restriction on
the digits; such an end, if long, has gcd(x², m) = m and is excluded by the period bound (§6.1); if short, it
lies in the error term. a = c: nothing changes (X₁ = c³, X₇ = a³). u = 1 or v = 1: the short case. The lengths
of n², n³: only the four inequalities above; positions are always `k < len`. Natural subtraction: `b - 1` (b ≥ 3),
`e t - k - 1` under `k < e t`, `(e t - 1).choose 2` under `k < e t` (so e t ≥ 1), `2*(u+v)+v - min u v`.

### 4.2 The expansion and the junction sums (`tworun_exp2`, `tworun_exp3`, `jz2_abs`, `jz3_abs`, `split_hi_lo`, `Zlo_bound`, `Zhi_mod_sq`, `Zhi_mod_cube`, `J_const`; PROOF §2 (1))

(m·n)^p = (a·b^L + (c − a)·b^v − c)^p = Σ_t z_t·b^(e_t), with the 6 (p = 2) or 10 (p = 3) exponents iL + jv,
i + j ≤ p, and the multinomial coefficients (`je2`, `jz2`, `je3`, `jz3`; identities by `ring` after
`Fin.sum_univ_succ`). Σ_t |z_t| = (a + |c − a| + c)^p ≤ (2m)^p. For a position k:

  Z⁺(k) := Σ_{e_t > k} z_t·b^(e_t − k − 1) (`Zhi`), Z⁻(k) := Σ_{e_t ≤ k} z_t·b^(e_t) (`Zlo`),
  **m^p·n^p = Z⁺(k)·b^(k+1) + Z⁻(k).**

If every junction e_t ≤ k has e_t + p + 1 ≤ k, then |Z⁻(k)| ≤ (2m)^p·b^(k−p−1) < b^k (4m² < b³, 8m³ < b⁴).
With X = `JX` = Σ_{e>k} z, U = `JU` = Σ_{e>k} e·z, 𝔄 = `JA` = Σ_{e>k} z·C(e − 1, 2), and
b^j ≡ 1 + jm + C(j, 2)m² (mod m³) (`F12.pow_b_mod_sq`, `F12.pow_b_mod_cube`):

  Z⁺(k) ≡ X + m(U − (k + 1)X) (mod m²) = `sY m X U k`;
  Z⁺(k) ≡ X + m(U − (k + 1)X) + m²·(𝔄 − (U − 2X)k + X·C(k, 2)) (mod m³) = `qY m X U 𝔄 (−(U − 2X)) k`,

because C(e − k − 1, 2) = C(e − 1, 2) − k(e − 2) + C(k, 2) for e > k (an identity of integers; for e = 1, k = 0
both sides are 0). This is formula (1) of PROOF with P(k) = 𝔄 − (U − 2X)k + X·C(k, 2). [c J: 3,000 random
junction systems, b ≤ 30.] Between junctions the three sums do not change (`J_const`).

### 4.3 The digit (`dig_of_junctions`, `sq_dig`, `cube_dig`, `bdig_congr`, `bdig_zero`, `sLab_zero_phase`, `qLab_zero_phase`; PROOF §2; A GAP 3)

**Lemma.** Let k be p + 1 above every junction e_t ≤ k. (i) If m^p ∤ Z⁺(k) then
dig(n^p, k) = ⌊b·(Z⁺(k) mod m^p)/m^p⌋ = `bdig b p (Zhi …)`. (ii) If m^p | Z⁺(k) then dig(n^p, k) ∈ {0, b − 1}.
*Proof.* Z⁺(k) ≥ 0 (otherwise m^p n^p ≤ −b^(k+1) + b^k < 0). (i) is `F12.dig_of_approx` with Q = m^p, N = n^p,
i = k, Z = Z⁺(k): Q ∤ b·Z because b is a unit modulo m^p. (ii) Z⁺ = m^p·z, so n^p = z·b^(k+1) + Z⁻/m^p with
|Z⁻/m^p| < b^k: ⌊n^p/b^k⌋ is z·b (digit 0) if Z⁻ ≥ 0 and z·b − 1 (digit b − 1) if Z⁻ < 0. ∎

**Zero phase forces m | X** (D-2): `sY`, `qY` ≡ X (mod m). So with the labels `sLab b X U k = bdig b 2 (sY …)`,
`qLab b X U α β k = bdig b 3 (qY …)` (which are 0 at a zero phase, `bdig_zero`):

  **dig(n^p, k) = label, or (dig(n^p, k) = b − 1 and label = 0 and m | X).** (`sq_dig`, `cube_dig`)

[c J: 48,716 square and 67,762 cube positions of real two-run numbers, 0 failures; 12,114 zero phases; control:
within p + 1 of a junction the label is wrong in 20,055 of 80,830 positions, so the trimming is needed.]

### 4.4 Linear structure (`sLab_linear`, `gcd_step`, `qLab_linear`, `linLab_lt`, `linLab_period`, `linLab_card`; PROOF §2 "A linear block …"; B "Linear blocks")

**Squares.** `sY` mod m² = m·N + ρ with ρ = X mod m, N = (⌊X/m⌋ + U − (k + 1)X) mod m, and
(m + 1)(mN + ρ) = m²N + (mN + (m + 1)ρ) with mN + (m + 1)ρ < 2m²: label = N + [mN + (m + 1)ρ ≥ m²] = N + [N ≥ m − ρ]
(for ρ = 0 never). So on k = k₁ + i: **`sLab` = `linLab m B s y₀ i`, B = (⌊X/m⌋ + U − (k₁ + 1)X) mod m,
s = (−X) mod m, y₀ = m − ρ**, and gcd(s, m) = gcd(X, m). [c K: 4,000, including m | X.]

**Cubes along a class.** Let m | q·X and k = k₀ + q·i. `qY`(k₀ + q(i + 1)) − `qY`(k₀ + qi) =
m²·[P(k + q) − P(k) − qX/m], a multiple of m²; so ρ₀ = `qY` mod m² is constant on the class, N₂ = ⌊(`qY` mod m³)/m²⌋
is the progression B + s·i mod m with B = N₂(k₀), s = qβ + X·q·k₀ + X·C(q, 2) − qX/m (mod m) (the term X·q²·i
vanishes mod m), and label = N₂ + [m²N₂ + (m + 1)ρ₀ ≥ m³] = N₂ + [N₂ ≥ y₀], y₀ = ⌊(m³ + m² − 1 − (m + 1)ρ₀)/m²⌋.
[c K: 6,000 with these witnesses.] The statements are existential in B, s, y₀ (only the shape is used).

**Period.** `linLab` has period m/gcd(s, m) in i, is < b, and is injective in N. If the labels are pairwise
different outside at most two indices, then N ≤ m/gcd(s, m) + 2 (three disjoint pairs (i, i + period) would
otherwise exist, one of them free of exceptions), hence N·gcd(s, m) ≤ 3m. [c D.]

### 4.5 The partition by junctions (`blk`, `jvals`, `blk_const`, `blk_free`, `blk_interval`, `blk_disjoint`, `blk_cover`)

For a junction value ε, `blk e q len ε` = {k < len : ε + q ≤ k, every junction ≤ k is ≤ ε}. It is convex, hence
an interval `Ico k₁ (k₁ + N)`; blocks of different junction values are disjoint (if k is in both, ε ≤ ε′ and
ε′ ≤ ε); a position in no block lies in [ε, ε + q) for ε the largest junction ≤ k (0 is a junction), so at most
q·n positions are in no block (≤ 18 for squares, ≤ 40 for cubes); on a block the junction sums are those at ε;
every position of a block satisfies the hypothesis of 4.3 when q = p + 1. [c K: 2,500 random systems.]

### 4.6 The values of X and the lengths of the named blocks (`X2_top` … `X3_gap_lo2`, `X3_form`, `end_hi`, `end_lo`, `mid_blocks`, `short_blocks_hi`, `short_blocks_lo`; PROOF §5)

Σ_t z_t = (a + (c − a) − c)^p = 0, so X(k) = −Σ_{e ≤ k} z. With w = min(u, v):

| positions | X | block (junction value) | length ≥ |
|---|---|---|---|
| squares, [L + v, 2L) | a² | `blk2 (L + v)` | u − 4 |
| squares, [0, v) | −c² | `blk2 0` | v − 3 |
| cubes, [2L + v, 3L) | a³ | `blk3 (2L + v)` | u − 6 |
| cubes, [0, v) | c³ | `blk3 0` | v − 4 |
| cubes, [v, v + w) | X₁ = c²(3a − 2c) | `blk3 v` | w − 4 |
| cubes, [2L + v − w, 2L + v) | X₇ = a²(3c − 2a) | `blk3 (2L + v − w)` | w − 4 |
| cubes, [3v, L) (when 2v < u) | a³ | `blk3 (3v)` | |
| cubes, [L + 2v, 2L) | −2a³ | `blk3 (L + 2v)` | |
| cubes, [v + u, 2v) (when 2u < v) | −2c³ | `blk3 (v + u)` | |
| cubes, [2L, 3v) | c³ | `blk3 (2L)` | |

(`blk2` = `blk (je2 u v) 3 (len n²)`, `blk3` = `blk (je3 u v) 4 (len n³)`.) For 2v < u the three cube blocks
at 3v, L + 2v, 2L + v cover all but 6v + 14 of the positions below 3L; for 2u < v those at 0, v + u, 2L cover all
but 6u + 14 (B G3: the groups are disjoint in order exactly under these inequalities). Every X of a cube is
x₀a³ + x₁a²c + x₂ac² + x₃c³ with |x₀| + |x₁| + |x₂| + |x₃| ≤ 64 (the ten coefficients are cubic forms of absolute
sums 1, 6, 12, 8, 3, 12, 12, 3, 6, 1). [c J: 401,997 positions; c K: 540 words; c J `X3_form`.]

## 5. The analytic core, on paper

### 5.1 Finite Fourier analysis (`Fourier`)

Orthogonality on signed residues: Σ_{j ∈ sres M} e(n·j/M) = M·[M | n] (`orth_sres`; from
`F12.sum_ee_full_period` by `sum_sres_eq_range`: an M-periodic function has the same sum over any M consecutive
integers). Consequences, all by expanding and exchanging finite sums: `cross_count` (Σ_h E₁(h)·conj E₂(h) =
b·#coincidences), **`forcing`** (no coincidence ⇒ N₁N₂ ≤ Σ_{h ≠ 0} |E₁(h)||E₂(h)|: the h = 0 term is N₁N₂),
`parseval_fsum`, `inversion_fsum`, `coef_chi` (coef b h (χ_{h′}) = [b | h′ − h]), `chi_mul`, `l2_of_coeffs`,
Cauchy–Schwarz for one coefficient (`coef_norm_sq_le`, `coef_mul_norm_sq_le`). [c B.]

### 5.2 Bins (`Bins`; PROOF §3.1 "Binning"; C §1(b), G1)

`binc M y₀ θ` := M⁻¹·Σ_{y₀ ≤ y < M} e(−θy/M). It is a geometric sum: |binc| ≤ 1 and |binc|·2M‖θ/M‖ ≤ 1
(`WeylTop.linear_sum_bound`). For a signed residue j ≠ 0 and |κ| ≤ ½: ‖(j + κ)/M‖ ≥ (|j| − ½)/M (if
|j + κ| ≤ M/2 it is |j + κ|/M; otherwise |j| = M/2 and it is 1 − |j + κ|/M ≥ (M − 1)/(2M)), so
**|binc M y₀ (j + κ)| ≤ 1/(2|j| − 1)** and Σ_{j ∈ sres M} |binc| ≤ 1 + 2·Σ_{j ≤ M/2} 1/j ≤ 2Λ(M) − 1
(`sum_binc_le`; [c C]: largest sum/(2Λ) = 0.42). Expansion (`bin_expand`, by `orth_sres`): for y < M,
Σ_j binc M y₀ (j + θ)·e(jy/M) = e(−θy/M)·[y₀ ≤ y].

**The digit** (`bdig_expand`): d = ⌊b·Y′/M⌋ with Y′ = Y mod M, M = m^p, y := b·Y′ mod M; d = (bY′ − y)/M, so
e(hd/b) = e(hY′/M)·e(−(h/b)·y/M) = Σ_j binc M 0 (j + h/b)·e((h + jb)·Y/M) (e(jy/M) = e(jbY/M) as j is an
integer). Exact for every integer Y and h. [c C: every bin, m ≤ 7.]

**The linear label** (`linLab_expand`): d = N + [y₀ ≤ N], N = (B + si) mod m, κ = h/b:
e(hd/b) = e(hN/m)·e(−κN/m)·(1 + (e(κ) − 1)[y₀ ≤ N]) = Σ_{j ∈ sres m} (binc m 0 (j + κ) + (e(κ) − 1)·binc m y₀ (j + κ))
·e((h + j)(B + si)/m). [c C: 300.]

### 5.3 The linear estimate (`Linear`; PROOF §2 "Linear estimate"; A GAP 1; D-4)

**Theorem (`linear_estimate`).** If N·gcd(s, m) ≤ 3m then Σ_{h ∈ sres b} |Σ_{i<N} e(h·`linLab`(i)/b)| ≤ 64Λ²·b.
*Proof.* By `linLab_expand`, |E(h)| ≤ Σ_{j ∈ sres m} env(j)·|G_{h+j}| with G_l = Σ_{i<N} e(l(B + si)/m) and
env(0) = 3, env(j) = 3/(2|j| − 1) (|e(κ) − 1| ≤ 2, 5.2, uniformly in h ∈ sres b); Σ_j env(j) ≤ 6Λ. For fixed j,
h + j runs over b = m + 1 consecutive integers and |G_l| depends on l mod m:
Σ_h |G_{h+j}| ≤ Σ_{l<m} |G_l| + N. **`sum_geom_full`:** Σ_{l<m} |G_l| ≤ N·g + m·Λ, g = gcd(s, m): the map
l ↦ l·s mod m takes each multiple of g exactly g times; with M_s = m/g the sum is
g·Σ_{l′<M_s} |Σ_{i<N} e(l′i/M_s)| ≤ g·(N + Σ_{l′=1}^{M_s−1} 1/(2‖l′/M_s‖)) ≤ g·(N + M_s·Λ) (`sum_inv_distInt`:
1/min(l, M − l) ≤ 1/l + 1/(M − l)). With N·g ≤ 3m and N ≤ 3m: Σ_h |G_{h+j}| ≤ 7mΛ, total ≤ 42Λ²m. ∎
[c D: 174 blocks, largest ratio 0.018; `sum_geom_full` ratio ≤ 0.96, `sum_inv_distInt` ≤ 0.68.]
The written route (bounded variation of w_h, summation by parts) is not used.

### 5.4 The shift bound (`Shift`; PROOF §3.1; A GAP 2, B G2, C §1(a))

**Theorem (`shift_bound`).** Let Q(k) = t·C(k, 2)/m + βk + γ (t ∈ ℤ, β, γ ∈ ℝ), 1 ≤ H, m ∤ t·d for 0 < |d| < H,
N ≤ m. Then H·|Σ_{k<N} e(Q(k₁ + k))| ≤ √(N·m·H) + H². *Proof.* As in C §2: H·S = Σ_{i<H} Σ_{k<N} e(Q(k₁ + k + i)) + E,
|E| ≤ Σ_{i<H} 2i ≤ H²; Cauchy–Schwarz over the N positions, enlarged to the m positions k < m (N ≤ m, terms
≥ 0); for i ≠ i′ the cross sum over a full period vanishes (`shift_orth`): Q(k + i) − Q(k + i′) is linear in k
with slope t(i − i′)/m, and m ∤ t(i − i′). So Σ_{k<m} |Σ_{i<H} e(Q(k₁ + k + i))|² = m·H. ∎ [c E: 2,733 cases.]
The proof of `F12.gauss_fejer` contains the same orthogonality for a Fejér weight; its statement does not fit
(double sum), so `shift_orth` is new, 25 lines by the same route (`F12.sum_ee_full_period`).

### 5.5 The Frequency lemma (`Tail`, `Drift`, `Freq`; PROOF §3 (2), (3); C §1(c)–(f); D-3)

**Data.** m ≥ 2, b = m + 1, M = m³; a quadratic block (X, U, α, β; N ≤ m positions from k₁); g = gcd(X, m) ≤ G;
A ≥ 1 with **4G²A⁷ ≤ m**; h ≠ 0, 2|h| ≤ b; E(h) = `qsum`; **hypothesis 48·Λ·b ≤ A·|E(h)|** (so A ≥ 48Λ, as
|E| ≤ N < b).

*Step 0 (`qsum_expand`).* E(h) = Σ_{j ∈ sres M} c_j·S_j, c_j = binc M 0 (j + h/b),
S_j = Σ_{i<N} e(ν_j·`qY`(k₁ + i)/m³), ν_j = h + j·b (5.2). Σ_j |c_j| ≤ 2Λ(m³) ≤ 6Λ (`LL_cube`).

*Step 1, bins of large order (`bin_weyl`).* If m ∤ d·ν_j·X for all 0 < |d| < A², then |S_j| ≤ m/A + A²:
ν·`qY`(k)/m³ = (νX)·C(k, 2)/m + (linear in k), so 5.4 applies with t = νX, H = A²: |S_j| ≤ √(N·m/A²) + A².
Total over these j: ≤ 6Λ·(m/A + A²). [c H: 1,500.]

*Step 2, bins of small order far out.* Bad_d := {j : m | d·ν_j·X} for 1 ≤ d < A². If j, j′ ∈ Bad_d then
m | g·d·(j − j′) (`bad_spacing_same`: m | dXb(j − j′), b is a unit, and m | q·X ⇒ m | g·q, `dvd_mul_gcd`), so
distinct elements are at least D₁ := ⌊m/(G·A²)⌋ ≥ 1 apart, and 1/D₁ ≤ 2GA²/m. By `spaced_sum` (the elements
above J with gaps ≥ D: Σ 1/j ≤ 1/J + Λ(M)/D, by the injection j ↦ ⌊j/D⌋) on both sides, with |c_j| ≤ 1/(2|j| − 1)
≤ 1/|j|: Σ_{j ∈ Bad_d, |j| > A³} |c_j| ≤ 2·(1/A³ + 3Λ·2GA²/m). With |S_j| ≤ N ≤ m and fewer than A² values of d:
total ≤ 2m/A + 12Λ·G·A⁴. [c F: `spaced_sum` 4,000 exact; the divisibility lemmas 563,630.]

*Step 3, at most one bin of small order with |j| ≤ A³.* If j ∈ Bad_d, j′ ∈ Bad_{d′}: m | g·d·d′·(j − j′)
(`bad_spacing`), and |g·d·d′·(j − j′)| < G·A⁴·2A³ ≤ m. So j = j′.

*Step 4.* Steps 1–2 total ≤ (6Λ + 2)·m/A + 6Λ·A² + 12Λ·G·A⁴ ≤ 8Λ·m/A + 18Λ·G·A⁴ ≤ 24Λ·m/A < 24Λ·b/A
(18GA⁵ ≤ 16m). So a bin j₀ of Step 3 exists, **|c_{j₀}|·|S_{j₀}| ≥ 24Λ·b/A and |E(h)| ≤ 2·|c_{j₀}|·|S_{j₀}|**.
[c H `freq_lemma`: these inequalities in exact arithmetic for 20,000 random (Λ, G, A, m).]

*Step 5, the lift.* ν := h + j₀·b ≠ 0 (0 < |h| < b). m | d₀·ν·X for some 1 ≤ d₀ < A², hence m | g·d₀·ν
(`bad_den`): **r := g·d₀ ≤ G·A², p := r·ν/m ≠ 0, r·ν = p·m**, |p| ≤ G·A²·(A³ + ½)·b/m ≤ 2GA⁵. m ∤ 2pX
(else m | g·2p, but 0 < 2g|p| ≤ 4G²A⁵ < m). e₀ := 2pX − m·round(2pX/m): 0 < 2|e₀| ≤ m.

*Step 6, drift (`sum_range_classes`, `qY_class`, `drift_bound`).* On a class k = k₀ + 2r·i:
`qY`(k₀ + 2ri) = `qY`(k₀) − m·2riX + m²·r·w with w ∈ ℤ (P(k₀ + 2ri) − P(k₀) = r·[2iβ + X(2ik₀ + i(2ri − 1))]), so
ν·`qY`/m³ = (p/(r·m²))·`qY` moves by −2pX·i/m + p·w: a geometric sum of ratio e(−e₀/m), of modulus
≤ 1/(2‖e₀/m‖) = m/(2|e₀|) (`WeylTop.linear_sum_bound`). 2r classes: **|S_{j₀}|·|e₀| ≤ r·m.** [c G: 2,500, ratio
≤ 0.71; `qY_class` 20,000 exact.] Hence |e₀| ≤ r·m·A/(24Λb) ≤ r·A ≤ G·A³. This is (2):
**q := 2|p| ≤ 4GA⁵, τ := ±e₀, 0 < |τ| ≤ GA³, q·X ≡ τ (mod m)** (`force_relation`, proved in Lean from
`forcing` and `freq_lemma`).

*Step 7, (3).* If q′X ≡ τ′ with 1 ≤ q′ ≤ K, 1 ≤ |τ′| ≤ K and 5KGA⁵ < m: q′e₀ ≡ 2pτ′ (mod m) and
|q′e₀ − 2pτ′| ≤ K·GA³ + 4GA⁵·K < m, so q′e₀ = 2pτ′ (`Lumen.Lift.align`) and |e₀| ≥ 2|p|/K. Then
|E(h)| ≤ 2|c_{j₀}|·r·m/|e₀| ≤ |c_{j₀}|·r·m·K/|p|, and |c_{j₀}| ≤ 1/(2|θ|) with θ = j₀ + h/b = ν/b = p·m/(r·b)
(|θ| ≤ A³ + ½ ≤ M/2, `distInt_small`): **2p²·|E(h)| ≤ r²·K·b**, i.e. z²·|E(h)|/b ≤ K/2 for z = p/r. ∎

Against PROOF: thresholds A² and A³ instead of A³ and A⁸; r = g·d₀ instead of the reduced denominator; outputs
r ≤ GA², |p| ≤ 2GA⁵, q ≤ 4GA⁵, |τ| ≤ GA³ instead of GA³, GA¹¹, GA¹², GA⁵; size condition 4G²A⁷ ≤ m instead of
G²A¹⁶ ≤ m; hypothesis 48Λb ≤ A|E| instead of |Ĉ(h)| ≥ 1/A with A ≥ T.

### 5.6 The lifts of the binary obstruction (`Binary`: `big_mode`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist`; PROOF §4 (4), (5); B G5; C G7–G9)

`BinData m H Sf R Q X U α β k₁ N` (Appendix C.10): 1536Λ ≤ H; **H⁴⁰¹ ≤ m**; Sf, R ⊆ [0, b); b/20 ≤ |Sf| ≤ 19b/20;
Σ_{h ∈ sres b} |F(h)| ≤ H·b, F = `fsum b Sf`; 2|R|·H³⁵ ≤ b; at most 16 blocks, each with N ≤ m, gcd(X, m) ≤ H and a
relation q·X ≡ τ, 1 ≤ q ≤ H⁷, 0 < |τ| ≤ H⁷; F(h) = Σ_blocks E_i(h) + `fsum b R h` for every h.

- `big_mode`: Σ_{h ≠ 0} |F(h)|² = b|Sf| − |Sf|² ≥ 19b²/400 and ≤ max_{h≠0}|F|·H·b, so some h₀ ≠ 0 in sres b has
  b ≤ 32·H·|F(h₀)|. [c I: 400 sets.]
- `block_of_mode`: if b ≤ H³⁵·|F(h)| then |R| ≤ b/(2H³⁵) ≤ |F(h)|/2, so Σ_i |E_i(h)| ≥ |F(h)|/2 and one of ≤ 16
  blocks has |F(h)| ≤ 32·|E_i(h)|.
- `lift_fine` (cut-off H⁻³⁵): `freq_lemma` with G = H, **A = H³⁶** (48Λb ≤ H³⁶·b/(32H³⁵) ⇐ 1536Λ ≤ H;
  4H²·H²⁵² ≤ m), K = H⁷ (5H⁷·H·H¹⁸⁰ < m): r ≤ H⁷³, |p| ≤ 2H¹⁸¹, `Rep m h p r` (`binFrequency`), and
  p²·|F(h)| ≤ 32p²|E_i| ≤ 16H⁷·r²·b.
- `lift_coarse` (cut-off 1/(32H)): b ≤ 32H|F| ≤ 1024H|E_i|; `freq_lemma` with G = H, **A = H³**
  (48·1024·Λ ≤ H²): r ≤ H⁷, |p| ≤ 2H¹⁶, p ≠ 0.
- `lifts_exist`: S = {h ∈ sres b : b ≤ H³⁵|F(h)|} ∋ 0 (|F(0)| = |Sf| ≥ b/20), h₀ ∈ S. z(0) := 0 (p = 0, r = 1),
  z(h) := p_h/r_h from `lift_fine`. Additivity for i + j + k ≡ h₀: `Rep.triple`, the integer is bounded by
  4·2H¹⁸¹·(H⁷³)³ = **8H⁴⁰⁰ < b**; pairs with k = 0. The coarse lift (p′, r′) of h₀ equals z(h₀) by `Rep.unique`
  (|p′r − pr′| ≤ 2H¹⁶·H⁷³ + 2H¹⁸¹·H⁷ ≤ 4H¹⁸⁸ < b), so |z(h₀)| = |p′|/r′ ≥ H⁻⁷. [c I ledger.]

### 5.7 The binary obstruction (`chain_fourier`, `smooth_idem`, `binary_obstruction`; PROOF §4, (6))

a_h := conj(F(h))/b, so that [d ∈ Sf] = Σ_{h ∈ sres b} a_h·χ_h(d) (`inversion_fsum`) and Σ_h |a_h| ≤ H.
P := Σ_{h∈S} a_h·χ_h, D := Σ_{h∈S} z_h·a_h·χ_h, L := `coef b h₀`, ‖g‖² := b⁻¹Σ_d |g(d)|².

- `smooth_idem`: |P(d)| ≤ Σ|a_h| ≤ H; ‖P − f‖² = Σ_{h ∉ S} |a_h|² < H⁻³⁵·H (`l2_of_coeffs`); P − P² =
  (P − f)(1 − P − f) since f² = f, |1 − P − f| ≤ H + 2; so ‖P − P²‖² ≤ (H + 2)²·H⁻³⁴ ≤ H⁻³¹. [c I: 200.]
- ‖D‖² = Σ_S z_h²|a_h|² ≤ max_S(z_h²|a_h|)·Σ|a_h| ≤ 16H⁷·H (5.6).
- `chain_fourier` (from `Lumen.Chain.chain`, u_h = a_h·χ_h; L(u_iu_j) = a_ia_j·[b | i + j − h₀] by `chi_mul`,
  `coef_chi`): z_{h₀}·(3L(P²) − 2L(P³)) = 6L(D(P − P²)). [c I: 120 synthetic systems; the wrapped example b = 5
  of NOTES violates the additivity hypothesis, as it must.]
- Scalar step, `Lumen.Chain.obstruction` with a = z_{h₀}, p = L(P) = a_{h₀}, g = 3L(P²) − 2L(P³),
  e = L(D(P − P²)): H⁷|a| ≥ 1 (5.6); H²|p| ≥ 1 (|a_{h₀}| ≥ 1/(32H), H ≥ 32); p − g = L((1 − 2P)(P − P²)), so
  |p − g|² ≤ (1 + 2H)²·H⁻³¹ and H³|p − g| ≤ 1; |e|² ≤ ‖D‖²·‖P − P²‖² ≤ 16H⁸·H⁻³¹ and H¹⁰|e| ≤ 1
  (`coef_mul_norm_sq_le`). `obstruction` gives `False`. [c I ledger: the four inequalities at H = 1536, 10⁴, 10⁹.]

## 6. The assembly, on paper (`Decomp`, `Short`, `Long`; PROOF §5; A GAP 4, SLIP 4; B G3, G4, S3)

Now `Big b`, `TwoRun`, `NiceDig`. Λ ≥ 3·10⁹, T = Λ⁴ ≥ 10³⁶, 400,000Λ³ ≤ T, T^k ≤ m for k ≤ 2·10⁶.

### 6.1 The period of a square block and the forcing (`nice_extreme`, `anchor_gcd`, `block_relation`, `long_end_gcd`)

At most two positions of the word carry 0 or b − 1 (`nice_extreme`). On a square block `blk2 ε` = `Ico k₁ (k₁+N)`
the labels `sLab` are `linLab` with gcd(s, m) = gcd(X2 ε, m) (4.4), and the digits equal the labels except at
zero phases (4.3), which carry 0 or b − 1: at most two indices. Digits are pairwise different, so by
`linLab_card`: **N ≤ m/gcd(X, m) + 2** (`anchor_gcd`). For the longer run (length ≥ L/2 ≥ b/10) the end square
block has N ≥ b/10 − 4 (4.6), so **gcd(x², m) ≤ 11 and gcd(x³, m) ≤ gcd(x², m)² ≤ 121** (`long_end_gcd`,
`gcd_cube_le`; x = a if v ≤ u, x = c if u ≤ v). In particular a long end has x ≠ 0, x ≠ m.

`block_relation`: let m ∤ X2(ε₂). The square block ε₂ has no zero phase, its N₂ digits are the linear labels,
`linear_estimate` gives W ≤ 64Λ²b; the cube block ε₃ with gcd(X3, m) ≤ G and 4G²A⁷ ≤ m has m ∤ X3, so its N₃
digits are `qLab`; N₃ ≤ m (len(n³) = b − len(n²) ≤ m); squares and cubes share no digit. `force_relation` with
48Λb·64Λ²b ≤ A·N₂N₃ gives **q·X3(ε₃) ≡ τ, 1 ≤ q ≤ 4GA⁵, 0 < |τ| ≤ GA³.**

### 6.2 The decomposition of the alphabet (`nice_sum`, `nice_decomp`, `blk_sum_eq_qsum`)

Choose disjoint sets QS, LS of cube junction values with m ∤ X3(ε) on QS and m | q·X3(ε) on LS. *Linear
positions:* every square block, and the cube blocks of LS, each split into the q classes modulo q of 4.4; their
labels are `linLab` families, each with N·gcd(s, m) ≤ 3m as in 6.1, at most 6 + 10q families. **Sf** := the
digits of all other positions together with the digits at the zero phases of linear positions; by `nice_sum`
(the word is a bijection onto [0, b)) Sf is the complement of the digits at linear positions without zero phase.
Then:
(a) for b ∤ h: `fsum b Sf h` = −Σ_{linear families} E(h) + #{zero phases in them} (the label there is 0), so
Σ_{h ∈ sres b} |fsum| ≤ b + (6 + 10q)·64Λ²b + 2b;
(b) `fsum b Sf h` = Σ_{ε ∈ QS} Σ_{k ∈ blk3 ε} e(h·`qLab`/b) + `fsum b R h`, R the digits of the remaining positions:
cube blocks of junction values outside QS ∪ LS, ≤ 40 cube and ≤ 18 square positions in no block, ≤ 2 zero phases;
(c) |Sf| ≥ Σ_{QS} |blk3 ε|, and |Sf| + |blk2 ε₂| ≤ b + 2 for every square block.
`blk_sum_eq_qsum` turns a block sum into `qsum` (4.5). The only instance, (b, n) = (10, 69), has every block
empty and satisfies the statement trivially.

### 6.3 The short case, w·T³⁷ ≤ m (`short_relation`, `short_case`; PROOF §5.1)

Let v ≤ u (so w = v, x = a; the case u < v is the mirror with x = c and the blocks of 4.6). 2v < u because
u ≥ b/10 and v ≤ m/T³⁷. *Relation:* `block_relation` with the end square block (N₂ ≥ b/10 − 4), the end cube
block (N₃ ≥ b/10 − 6, X = a³), G = 121, A = T (48·64·121·Λ³ ≤ T; 4·121²·T⁷ ≤ m): **q·a³ ≡ τ, q ≤ 484T⁵ ≤ T⁶,
2|τ| ≤ 242T³ ≤ T⁶** (`short_relation`; it does not use the hypothesis on w). *Blocks:* QS = {3v, L + 2v, 2L + v}
(distinct junction values), X = a³, −2a³, a³, gcd ≤ 242 ≤ T, relations (q, τ), (q, −2τ), (q, τ) at height
T⁶ ≤ T⁷; LS = ∅, q = 1. *`BinData` with H = T:* W ≤ (3 + 64Λ²·16)b ≤ T·b; |R| ≤ 6v + 14 + 60 (4.6: the blocks
outside QS lie in the complement of the three), 2(6v + 74)T³⁵ ≤ 12m/T² + 148T³⁵ ≤ b; |Sf| ≥ |blk3 (2L + v)| ≥ b/20;
|Sf| ≤ b + 2 − (b/10 − 4) ≤ 19b/20; N_i ≤ |Sf| ≤ m; T⁴⁰¹ ≤ m. `binary_obstruction`. ∎

### 6.4 The long case, m < w·T³⁷ (`long_gcd`, `long_ends`, `mixed_gcd`, `mixed_ne`, `long_common`, `form_relation`, `long_case`; PROOF §5.2)

Both runs exceed m/T³⁷, so the four end blocks have length ≥ m/(2T³⁷).
1. `long_gcd`: by 6.1 gcd(a², m), gcd(c², m) ≤ 2T³⁷ (so m ∤ a², m ∤ c²: this excludes c = 0 and a digit m, B G4),
   and gcd(a³, m), gcd(c³, m) ≤ 4T⁷⁴ =: G₂.
2. `long_ends`: `block_relation` with the square block of the longer end as anchor (N₂ ≥ b/11) against each cube
   end (N₃ ≥ m/(2T³⁷)), G = G₂, A₂ = T³⁸ (48·64·11·3·2·Λ³ ≤ T; 4G₂²A₂⁷ = 64T⁴¹⁴ ≤ m): q₁a³ ≡ τ₁, q₂c³ ≡ τ₂,
   q_i ≤ 16T²⁶⁴ ≤ T²⁶⁵, |τ_i| ≤ 4T¹⁸⁸ ≤ T¹⁸⁹. q := q₁q₂ ≤ T⁵³⁰, U := q₂τ₁, V := q₁τ₂: **q·a³ ≡ U, q·c³ ≡ V,
   0 < |U|, |V| ≤ T⁴⁵⁴.**
3. `mixed_gcd`: gcd(X₁, m) | V²(27U − 8V) (X₁ = c²(3a − 2c) divides c⁶(27a³ − 8c³), and
   q³c⁶(27a³ − 8c³) ≡ V²(27U − 8V)); the mirror (exchange (a, U) and (c, V)) for X₇. `mixed_ne`: not both zero
   (27U = 8V and 27V = 8U give 665U = 0). Say the first: gcd(X₁, m) ≤ 35T¹³⁶² ≤ T¹³⁶³ =: G₃. [c L: 40,000.]
4. `block_relation` on `blk3 v` (X₁; N₃ ≥ w − 4), G = G₃, A₂ (4G₃²A₂⁷ ≤ T²⁹⁹³ ≤ m): r₃X₁ ≡ K₃, r₃ ≤ T¹⁵⁵⁴,
   0 < |K₃| ≤ T¹⁴⁷⁷. `Lumen.Lift.allFour`: with B = 3qr₃, C = qK₃ + 2r₃V, D = B²V, Z = 3r₃BV:
   D·(a³, a²c, ac², c³) ≡ (ZU, qC², BVC, ZV). |B| ≤ T²⁰⁸⁵, |C| ≤ T²⁰¹⁰, **0 < |D| ≤ T⁴⁶²⁴**, entries ≤ T⁴⁵⁵⁰.
   In the mirror case `allFour` is applied to (c, a, q, V, U, r₃, K₃) and the four congruences are read in the
   other order. `long_common` states the result with D ≥ 1 (replace D and the remainders by their negatives).
5. `form_relation`: for every cube position, D·X3(k) ≡ E with |E| ≤ 64T⁴⁵⁵⁰ ≤ T⁴⁵⁵¹ (4.6). [c L: 6,000.]
6. `long_case`: QS := junction values with m ∤ D·X3(ε), LS := those with m | D·X3(ε), q := D. On QS: E ≠ 0,
   gcd(X3, m) | E, so gcd ≤ T⁴⁵⁵¹, and the relation (D, E). The cube end of the longer run is in QS (else
   m | gcd(x³, m)·D by `dvd_mul_gcd`, but 0 < 121·T⁴⁶²⁴ < m). **H := T⁴⁶³⁰:** W ≤ (3 + 64Λ²(6 + 10T⁴⁶²⁴))b ≤ H·b;
   |R| ≤ 60 and 120·H³⁵ ≤ b; mean as in 6.3; gcd ≤ H; relations at height ≤ H ≤ H⁷; **H⁴⁰¹ = T^1,856,630 ≤
   T^(2·10⁶) ≤ m.** `binary_obstruction`. ∎

### 6.5 The ledger (exponents of T; [c L ledger], exact)

| quantity | G₂ | A₂ | q_i | τ_i | q | U, V | G₃ | r₃ | K₃ | B | C | D | Z | entries | E | H | H⁴⁰¹ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| here | 74 | 38 | 265 | 189 | 530 | 454 | 1363 | 1554 | 1477 | 2085 | 2010 | 4624 | 4094 | 4550 | 4551 | 4630 | 1,856,630 |
| PROOF | 87 | 44 | 615 | 307 | 1230 | 922 | 2767 | 3295 | 2987 | 4526 | 4218 | 9974 | 8744 | 9666 | 9667 | 10000 | 8.5·10⁶ (H⁸⁵⁰) |

Size conditions used: T⁸ (short forcing), T⁴¹⁵, T²⁹⁹³ (long forcings), T⁴⁶⁹⁹ (end blocks), T^1,856,630 (binary).
Numerical factors: 4·121², 484, 242, 64, 35, 16, 9, 3 are each absorbed by one power of T ≥ 10³⁶.

## 7. The departures, in one list (each is proved in full above)

| | departure | replaces | where |
|---|---|---|---|
| D-1 | `TwoRun`, `NiceDig`; one generic digit lemma over junction systems; blocks by junction value, no enumeration of intervals | PROOF §2 (formula (1), "five square and nine cube intervals") | §4.2–4.5 |
| D-2 | a zero phase forces m \| X: no three-way cut; zero phases of linear blocks as an error of the ℓ¹ norm; N ≤ period + 2 | PROOF §2 "Remove these positions", "(s − 8)/3", "N ≤ M" | §4.3, 4.4, 6.1, 6.2 |
| D-3 | Frequency lemma with thresholds A², A³, logarithm in the hypothesis, r = gcd·d (no reduced fractions) | PROOF §3.1–3.2, (2), (3) | §5.5 |
| D-4 | linear estimate through two bin coefficients, constant 64Λ², valid for three periods | PROOF §2 "Linear estimate" (variation, 6/(1 + \|j\|)) | §5.3 |
| D-5 | Λ = ⌊log₂ m⌋ + 1, T = Λ⁴, dyadic harmonic bound, `Big b` | PROOF §1 (t, T = 10^t, L₀ = 10 + log₂ b, 10⁶L₀² ≤ T^(1/3)) | §3 |
| D-6 | signed residues, unnormalised sums, `Sf` a set, decomposition as an identity of exponential sums | PROOF §1 conventions, §4 hypotheses 1–2 | §2, 5.1, 5.6 |
| D-7 | cut-off H⁻³⁵, K = H⁷, coarse cut-off with A = H³, m ≥ H⁴⁰¹ | PROOF §4 (H⁻⁴⁰, H¹³, A = H², H⁸⁵⁰) | §5.6, 5.7 |
| D-8 | case split at w·T³⁷ ≤ m; H = T and H = T⁴⁶³⁰; the ledger | PROOF §5.1, §5.2 (T⁴³, T¹⁰⁰⁰⁰) | §6.3–6.5 |
| D-9 | classification of the cube blocks by "m ∣ D·X" with one multiplier for both the split and the relation | PROOF §5.2 "A zero remainder … Otherwise" | §6.4 |

## 8. Architecture

### 8.0 The package

`~/research/leanc/conj12b/` (make it from `scratch-12b`: the sources of the snapshot, names unchanged except the
package name; drop `Probe.lean`): `lakefile.toml` package `conj12b`, `defaultTargets = ["F12B"]`, requires mathlib
`v4.36.0`, `niceness-conjectures` (git, rev `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`,
`subDir = "conjectures/lean"`), `WeylTop` (`path = "../weyl-top"`), **`conj12p` (`path = "../conj12p"`)**;
`[[lean_lib]] name = "F12B"`, `leanOptions = {autoImplicit = false}`. `.lake/packages`: a real directory of
absolute links, one per entry of `conj5f/.lake/packages`; `lake-manifest.json` = `conj12p`'s with the path entry
`conj12p` added before `WeylTop` and `"name": "conj12b"` (the scratch manifest is exactly this). Never
`lake update`, never `lake exe cache get`. Build one module at a time (`build.sh` of the snapshot; 20–27 s per
module with `sorry`). `Check.lean` ascribes `conj12_large` to the target statement and prints axioms.

### 8.1 Modules (lines: now = statements; est. = after proofs)

| module | content (written proof) | statements (`sorry`) | now | est. |
|---|---|---|---|---|
| `Defs` | all definitions (§2) | — | 157 | 157 |
| `LumenChain`, `LumenLift` | the contributor's two files, verbatim, with credit | 9 (0) | 187 | 187 |
| `Scale` | Λ, harmonic sum, dyadic inequality, `Big` (§3; PROOF §1) | 11 (10) | 58 | 260 |
| `Fourier` | signed residues, orthogonality, Parseval, forcing, `chi`, `coef` (§5.1) | 19 (19) | 98 | 540 |
| `Bins` | bin coefficients and the two expansions (§5.2; PROOF §3.1) | 9 (9) | 63 | 430 |
| `Linear` | period of a linear block, linear estimate (§4.4, 5.3; PROOF §2) | 6 (6) | 45 | 480 |
| `Shift` | shift bound (§5.4; PROOF §3.1) | 2 (2) | 32 | 260 |
| `Tail` | spaced sums, divisibility of the bins (§5.5 steps 2, 3, 5) | 5 (5) | 42 | 220 |
| `Drift` | classes, drift bound (§5.5 step 6; PROOF §3.2) | 3 (3) | 31 | 300 |
| `Freq` | block expansion, Frequency lemma, forcing of a relation (§5.5; PROOF §3) | 5 (4) | 114 | 620 |
| `Binary` | lifts, chain rule, binary obstruction (§5.6, 5.7; PROOF §4) | 8 (8) | 109 | 900 |
| `Junctions` | generic junction algebra, digit lemma (§4.2, 4.3; PROOF §2 (1)) | 8 (8) | 62 | 430 |
| `TwoRun` | expansions, `sq_dig`, `cube_dig`, values of X (§4.2, 4.3, 4.6) | 20 (19) | 118 | 640 |
| `Blocks` | linear structure, partition, lengths, niceness as a sum (§4.4–4.6) | 15 (15) | 110 | 720 |
| `Decomp` | period, forcing on blocks, decomposition (§6.1, 6.2) | 4 (4) | 69 | 800 |
| `Short` | the short case (§6.3; PROOF §5.1) | 4 (4) | 41 | 450 |
| `Long` | the long case (§6.4; PROOF §5.2) | 7 (7) | 71 | 800 |
| `Main` | bridge, `core`, `conj12_large`, `conj12_above` (§4.1) | 6 (0) | 55 | 55 |
| **total** | | **132 (123) + 9** | **1,462** | **≈ 8,250** |

### 8.2 Dependency graph (imports)

`Defs` → {`Scale`, `Fourier`, `Junctions`}; {`Scale`, `Fourier`} → `Bins` → `Linear`; `Fourier` → {`Shift`,
`Drift`}; `Scale` → `Tail`; {`Bins`, `Linear`, `Shift`, `Tail`, `Drift`} → `Freq` → `Binary` (+ the two `Lumen`
files); `Junctions` → `TwoRun` → `Blocks` (+ `Linear`) → `Decomp` (+ `Freq`) → {`Short`, `Long`} (+ `Binary`) →
`Main`. Every statement compiles with `sorry`, so **all legs are independent**.

### 8.3 Reuse, decided lemma by lemma

**From `conj12p` (library `F12`, path dependency; all proved, three standard axioms):**

| lemma | decision |
|---|---|
| `tworun_val`, `tworun_bounds`, `nice_len`, `nice_cross`, `nice_sq_inj`, `nice_cu_inj` | **reused as they are**, in `Main` (the bridge) |
| `len_sq_ge`, `len_sq_le`, `len_cu_ge`, `len_cu_le` | **reused** (`tworun_len`, proved) |
| `dig_of_approx` | **reused** in `dig_of_junctions` (Q = m^p, Z = Z⁺(k)) |
| `pow_b_mod_sq`, `pow_b_mod_cube` | **reused** in `Zhi_mod_sq`, `Zhi_mod_cube` |
| `choose_two_mul_two`, `two_mul_choose_int` | **reused** for C(k, 2) identities |
| `sum_ee_full_period`, `ee_eq_one_iff`, `ee_nat_mul`, `ee_zero` (`Expsum`) | **reused** in `orth_sres`, `shift_orth`, `sum_geom_full` |
| `norm_ee_sub_one`, `norm_sum_ee_range` | available; the geometric bounds use `WeylTop.linear_sum_bound` instead |
| `nice_five` | not needed (b ≤ 5L is one line from `tworun_len`) |
| `tworun_mod`, `tworun_mod_sq`, `inv_pow_sq`, `inv_pow_cube`, `lt_len_of_dig_ne_zero` | **not used** (no special digits, no b-adic low end) |
| `Forms` (`sqHi_form`, `sqLo_form`, `cubeDig_eq_floor`, `phase_eq`, …), `Bridge` (`sq_hi`, `cu_hi`, `sq_lo`, `cu_lo`, special digits) | **not used**: they are the two ends only, with 1 ≤ x ≤ m − 2; `sq_dig`, `cube_dig` are the general position. `sLab_linear` is the general form of `sqHi_form`/`sqLo_form` (same computation) |
| `gauss_fejer`, `Us_gauss`, `Us_res` | **not used** (Fejér-weighted; its proof is the model for `shift_bound`) |
| `Split` (`median_split`, `half_sample`, `ap_sum`), `Trig`, `Cert`, `Endgame` | **not used** |
| `distInt_ge` | available for `sum_inv_distInt`; not required |

**From the contributor's Lean files (copied verbatim as `F12B.LumenChain`, `F12B.LumenLift`, with credit):**

| lemma | decision |
|---|---|
| `Lumen.Chain.product`, `chain` | **reused as it is** (`chain_fourier`) |
| `Lumen.Chain.obstruction` | **reused as it is**: the exponents 7, 2, 3, 10 are met with the cut-off H⁻³⁵ (§5.7) |
| `Lumen.Lift.Rep`, `binFrequency`, `Rep.plus`, `Rep.unique`, `Rep.triple` | **reused as they are** (`lift_fine`, `lift_coarse`, `lifts_exist`) |
| `Lumen.Lift.align` | **reused as it is** (`freq_lemma`, step 7) |
| `Lumen.Lift.allFour` | **reused as it is** (`long_common`), also with a and c exchanged |

**From `WeylTop`:** `ee`, `distInt`, `norm_ee`, `ee_add`, `ee_mul_conj`, `ee_intCast`, `distInt_le_half`,
`distInt_add_int`, `linear_sum_bound` (every geometric bound of the proof). **From Mathlib** (names checked in
`Probe.lean`): `Finset.sum_range_add`, `Finset.exists_max_image`, `Finset.sum_fiberwise_of_maps_to`,
`Finset.sum_image`, `Finset.card_image_of_injOn`, `Finset.sum_Ico_eq_sum_range`, `Fin.sum_univ_eq_sum_range`,
`sq_sum_le_card_mul_sum_sq`, `Finset.sum_mul_sq_le_sq_mul_sq`, `Nat.le_log_of_pow_le`, `Nat.lt_pow_succ_log_self`,
`Nat.pow_log_le_self`, `Nat.log_mono_right`, `Nat.pow_le_pow_left`, `Nat.getD_digits`, `Int.emod_emod_of_dvd`,
`Int.gcd_dvd_left`, `IsCoprime.dvd_of_dvd_mul_left`, `ZMod.unitOfCoprime`, `Real.sqrt_le_left`,
`abs_le_of_sq_le_sq`, `LinearMap.proj`, `LinearMap.sum_apply`, `LinearMap.proj_apply`, `pow_le_pow_right₀`,
`Nat.pow_le_pow_right`, `Int.card_Ico`, `Nat.choose_two_right`, `Finset.dvd_sum`, `Int.gcd_eq_gcd_ab` (`Probe2.lean`).
Not in this Mathlib: `Complex.abs_apply`, `inner_mul_le_norm_mul_norm`
(use the `Finset` Cauchy–Schwarz above).

## 9. Every lemma, by module, with marks and routes (statements: Appendix C), and the legs

- **`Scale`** (§3): `LL_spec` ★ (`Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`), `LL_mono` ★, `LL_cube` ★,
  `harm_le` ★★ (strong induction on n through n ↦ ⌊n/2⌋, or dyadic blocks), `LL_large_gen` ★, `dyadic_pow` ★★
  (§3.3; induction on j; keep 8000000 as a numeral, never unfold x^K), `big_of_pow` ★, `Big.*` ★.
- **`Fourier`** (§5.1): `sres_*` ★ (`Finset.mem_Ico`, `omega`; `Int.card_Ico`), `sum_sres_eq_range` ★★
  (induction on the left end, or `Finset.sum_bij` with x ↦ x mod M), `orth_sres` ★★, `cross_count` ★★ (expand,
  `Finset.sum_comm`, `orth_sres` with |lab₁ − lab₂| < b), `forcing` ★★, `parseval_fsum` ★★, `inversion_fsum` ★★,
  `coef_apply` ★ (`LinearMap.sum_apply`, `LinearMap.smul_apply`, `LinearMap.proj_apply`), `coef_chi` ★★,
  `chi_mul` ★, `coef_norm_sq_le`, `coef_mul_norm_sq_le` ★★, `l2_of_coeffs` ★★★ (double sum, `sres_inj`).
- **`Bins`** (§5.2): `binc_norm_le_one` ★, `binc_norm_le` ★★ (reindex `Ico y₀ M` to `range`, `linear_sum_bound`),
  `distInt_small` ★★ (`round` of a number in [−½, ½]), `distInt_bin` ★★, `binc_env` ★, `sum_binc_le` ★★★ (split
  `sres M` at 0 into two `Icc`'s; `harm_le`; LL(M/2) = LL M − 1), `bin_expand` ★★, `bdig_expand` ★★★ (natural
  division `b * Y' / M`, the residue y; casts), `linLab_expand` ★★.
- **`Linear`** (§4.4, 5.3): `linLab_lt`, `linLab_period` ★, `linLab_card` ★★, `sum_inv_distInt` ★★,
  `sum_geom_full` ★★★ (the g-to-1 map: `Finset.sum_range_add` by induction on g, then the unit s/g through
  `ZMod.unitOfCoprime` or a `Finset.sum_bij`), `linear_estimate` ★★★ (§5.3; exchange Σ_h Σ_j).
- **`Shift`** (§5.4): `shift_orth` ★★, `shift_bound` ★★★ (model: the proof of `F12.gauss_fejer`).
- **`Tail`**: `spaced_sum` ★★ (`Finset.sum_image` along j ↦ j / D), four divisibility lemmas ★ (`Int.gcd_eq_gcd_ab`
  or `IsCoprime`; b ≡ 1 mod m).
- **`Drift`**: `sum_range_classes` ★★ (`Finset.sum_fiberwise_of_maps_to` with k ↦ k % q, then a bijection),
  `qY_class` ★ (`Nat.choose_two_right`, `ring`), `drift_bound` ★★★.
- **`Freq`**: `bdig_lt` ★, `qsum_expand` ★ (from `bdig_expand`, p = 3), `bin_weyl` ★★ (`shift_bound`, H = A²,
  `Real.sqrt_le_left`), `freq_lemma` ★★★ (§5.5 steps 1–7; **the riskiest lemma of the package**; split the
  signed residues into three `Finset.filter`s; give each step its own `have`), `force_relation` **proved**.
- **`Binary`**: `big_mode` ★★, `block_of_mode` ★★, `lift_fine`, `lift_coarse` ★★ (instantiate `freq_lemma`;
  powers of H by `pow_mul`, `pow_add`), `lifts_exist` ★★★ (choice of the lifts; `Rep.triple` with casts ℤ → ℚ),
  `chain_fourier` ★★, `smooth_idem` ★★★, `binary_obstruction` ★★★ (§5.7).
- **`Junctions`**: `split_hi_lo` ★, `Zlo_bound` ★★, `Zhi_mod_sq`, `Zhi_mod_cube` ★★ (termwise, `Finset.dvd_sum`),
  `J_const` ★, `dig_of_junctions` ★★★ (ℤ → ℕ for `F12.dig_of_approx`; the two strict inequalities), `bdig_congr`,
  `bdig_zero` ★.
- **`TwoRun`**: `tworun_len` **proved**; `tworun_exp2/3` ★ (`simp [Fin.sum_univ_succ, je3, jz3]`, `ring`),
  `jz2_abs`, `jz3_abs` ★★, `sq_dig`, `cube_dig` ★★, zero-phase lemmas ★, ten X-value lemmas ★ each (unfold to ten
  `if`s, `omega` for each comparison, `ring`), `X3_form` ★★.
- **`Blocks`**: `sLab_linear` ★★★, `qLab_linear` ★★★ (§4.4 with the stated witnesses), `gcd_step` ★, `blk_*` ★★,
  `nice_sum` ★★ (injective family of b labels below b), `nice_extreme` ★★, `end_*`, `mid_blocks`,
  `short_blocks_*` ★★ (`tworun_len`, explicit `Ico` ⊆ `blk`).
- **`Decomp`**: `anchor_gcd` ★★, `block_relation` ★★, `nice_decomp` ★★★ (**the riskiest bookkeeping**),
  `blk_sum_eq_qsum` ★.
- **`Short`**, **`Long`**: §6.3, 6.4; `mixed_gcd`, `mixed_ne`, `form_relation`, `gcd_cube_le` ★ to ★★; the two
  case theorems ★★★ (ledger: one `have` per row of §6.5).

**Milestones.** S0 (skeleton, one runner, 15 min): the package from the snapshot as §8.0, full build exit 0.
**Legs** (two at a time, each in its own clone; riskiest first):

| round | leg | modules / lemmas | est. proved lines | riskiest | stands alone? |
|---|---|---|---|---|---|
| 1 | FREQ | `Freq` (4) | 520 | `freq_lemma` | with BINS, SHIFT, LINEAR: the Frequency lemma of PROOF §3 in Lean |
| 1 | DECOMP | `Decomp` (4) | 730 | `nice_decomp` | with the digit legs: the structure of a nice two-run word |
| 2 | BINARY-A | `Binary`: `big_mode`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist` | 420 | `lifts_exist` | |
| 2 | LONG | `Long` (7) | 730 | `long_case` | |
| 3 | BINARY-B | `Binary`: `chain_fourier`, `smooth_idem`, `binary_obstruction` | 400 | `smooth_idem` | with BINARY-A: **PROOF §4 in Lean** |
| 3 | SHORT | `Short` (4), `Scale` (10) | 610 | `short_case` | |
| 4 | DIGITS | `Junctions` (8), `TwoRun`: expansions, `jz*_abs`, `sq_dig`, `cube_dig`, zero phases | 720 | `dig_of_junctions` | yes: the digits of n², n³ at every position |
| 4 | LINEAR | `Linear` (6), `Drift` (3) | 700 | `linear_estimate` | yes |
| 5 | FOURIER | `Fourier` (19), `Tail` (5) | 620 | `l2_of_coeffs` | yes |
| 5 | BINS | `Bins` (9), `Shift` (2) | 590 | `bdig_expand` | yes |
| 6 | XVALS | `TwoRun`: ten X-values, `X3_form`; `Blocks`: `blk_*`, lengths | 560 | `blk_cover` | yes |
| 6 | LINFORM | `Blocks`: `sLab_linear`, `qLab_linear`, `gcd_step`, `nice_sum`, `nice_extreme` | 420 | `qLab_linear` | yes |

**Estimate: 12 legs ≈ 7,000 proved lines, plus 2 contingency legs** (a statement of an untestable group needing
a hypothesis; the split of an over-long leg, most likely DECOMP or LONG), **six or seven rounds of under an hour
at the measured rate (14–35 min per leg), then the audit** by an agent that did not write the proofs (axioms,
`sorry`, the statement against his at the pinned commit, that the numeral occurs in `Scale` and `Main` only).
No human and no hardware dependency beyond eventeo.

## 10. Risks and open choices

### 10.1 Risks, most serious first

1. **The departures D-2, D-3, D-7, D-8 have one reader.** The written proof was read three times; the Frequency
   lemma with the thresholds A², A³, the zero-phase simplification and the new ledger were derived by this
   designer alone, and cannot be tested at scale (§0.3). What was done: every ingredient is a tested statement;
   the inequalities of §5.5 step 4 and both ledgers are checked in exact arithmetic; `force_relation` is proved
   in Lean from `freq_lemma`. What remains: an error in §5.5–§5.7 or §6 would surface as an unprovable `have`
   in FREQ, BINARY or the case legs. **Suggested: one referee pass on §5.5–§6 of this file before round 1**
   (an hour), or accept the contingency legs. The fall-back is always available: the written constants (thresholds A³ and A⁸, A ≥ T,
   K = H¹³, H = T¹⁰⁰⁰⁰, m ≥ T^(8.5·10⁶)) fit the same statements with other exponents, with **T = Λ⁹** (so that
   10⁶L₀² ≤ T^(1/3)): Λ^(7.65·10⁷) ≤ 2^(Λ−1) still holds for Λ ≥ 3·10⁹ (32·7.65·10⁷ = 2.45·10⁹ ≤ 3·10⁹ − 1), so
   the statement at 10^(10⁹) survives even if every exponent of this design had to be given up.
2. **Statements with niceness as a hypothesis cannot be tested** (13 statements, `nice_decomp` the largest).
   Rule for legs, as before: add the missing hypothesis, prove it at the use site, record it; never weaken a
   conclusion. The uses are all written out in §6.
3. **`freq_lemma`**: three-way split of a sum over m³ signed residues with casts ℕ/ℤ/ℝ. Mitigation: steps 1–3
   are separate tested lemmas; the split is by two `Finset.filter`s.
4. **`nice_decomp`**: long bookkeeping over positions (two words, blocks, classes, zero phases). Mitigation:
   the generic `blk_*` lemmas; define the set of linear positions once, as a `Finset (Bool × ℕ)` or two
   `Finset ℕ`, and prove (a), (b), (c) of §6.2 separately. If it exceeds a leg, split off the square side.
5. **The numeral.** One careless `omega`, `simp` or `norm_num` with `10 ^ (10 ^ 9)` in the context costs a
   minute and fails in the kernel. Mitigation: `Big`; the numeral is confined to two modules (Appendix A.1).
6. **Exponent bookkeeping in `Long`** (T^4624 and the like): never `norm_num` a goal with T^k unfolded into
   products; state each row of §6.5 as `x ≤ T ^ k` and combine with `pow_add`, `pow_mul`,
   `Nat.pow_le_pow_right`; numerical factors by `Big.T_large`.
7. **`lifts_exist`**: a function chosen with `Classical.choice`, rationals against integers. Mitigation:
   `Lumen.Lift.Rep.triple`/`unique` are stated over ℤ; convert z = p/r only in the last line.

### 10.2 Open choices (the director's)

- **Threshold.** Kept at 10^(10⁹) + 1. With this design the same proof gives b ≥ 10^e + 1 for every
  e ≥ 9·10⁷ (replace `3 * 10 ^ 9` in `Big` by `2 ^ 28` and redo `dyadic_pow` at j ≥ 28), **if** risk 1 is
  cleared; the public statement of the contributor is 10^(10⁹).
- **The contributor's files** are copied verbatim (two modules, with a credit line). Alternative: restate the
  seven lemmas in the package's own namespace (≈ 120 lines, no dependency on the copies).
- **`a ≠ c`, `a ≠ 0`** are unused hypotheses of `conj12_large` (kept to match the target).
- **Dependency on `conj12p`** (twelve lemmas): keep the path dependency (decided here), or copy `F12.Digits`
  and four lemmas of `F12.Expsum` (≈ 350 lines) to make the package depend on Mathlib, his package and
  `WeylTop` only.

### 10.3 What would change the architecture; the natural split

- A cut-off other than 16 blocks, or another K: `Binary` only.
- The split into two packages, if wanted: **(A) analytic** (`Scale`, `Fourier`, `Bins`, `Linear`, `Shift`,
  `Tail`, `Drift`, `Freq`, `Binary`; no digits, no niceness; ≈ 4,000 lines; it stands for: the linear estimate,
  the Frequency lemma and the binary obstruction of the written proof, for every modulus m), and **(B) digits**
  (`Junctions`, `TwoRun`, `Blocks`, `Decomp`, `Short`, `Long`, `Main`; ≈ 3,900 lines; it stands for: the digit
  formulas of n² and n³ at every position of a two-run number, and conjecture 12 for large b given (A)).

## Appendix A. Pitfalls met in the scratch package

1. **`10 ^ (10 ^ 9)`.** `omega` with the numeral in the context evaluates the power (about a minute) and the
   kernel then rejects the proof ("refused a `Nat` numeral"); `Nat.one_le_pow _ _ _ : 1 ≤ 10 ^ (10 ^ 9)` is
   rejected too ("refused to evaluate `Nat.pow`"), because the instance path of `^` in the lemma differs from the
   elaborated one and the kernel unfolds both. What works: lemmas for a variable exponent, applied at `10 ^ 9`
   (`two_le_of_pow (10 ^ 9) hb`, `big_of_pow (10 ^ 9) le_rfl hb`): both compile.
2. `((m + 1 : ℕ) : ℝ)` (in `esum (m + 1) …`) and `(m : ℝ) + 1` (in hypotheses) both occur; `push_cast` or
   `exact_mod_cast` joins them (as in the proof of `force_relation`).
3. `qsum` is a definition over `esum`; `exact` unifies them, `rw` does not: `unfold qsum` first.
4. A hypothesis `2 * |h| ≤ ((m + 1 : ℕ) : ℤ)` from `sres_abs` against `2 * |h| ≤ m + 1`: `exact_mod_cast`.
5. `push_neg`, `if_pos`, `dif_pos` are deprecated in this Lean (use `not_lt.mp`, `if_pos` replacements as in
   `LEAN7/NOTES.md`); Lake 5.0.0 has no `-j`: build module by module.
6. `structure BinData … {ι : Type}`: the index type is in `Type` (use `ι := ℕ`, the junction values).

## Appendix B. What compiles with proofs

Proved (no `sorry` in the proof): `twoRun_of_digits`, `niceDig_of_nice` (three standard axioms: the bridge);
`core`, `two_le_of_pow`, **`conj12_large`**, `conj12_above` (`Main`; `sorryAx` through the case theorems and
`big_of_pow`); `force_relation` (from `forcing`, `freq_lemma`, `bdig_lt`, `sres_abs`); `tworun_len` (three
standard axioms); `big_of_numeral` (from `big_of_pow`); and the contributor's nine lemmas. Everything else is
stated with `sorry`. Logs: `scratch-12b-snapshot/logs/`.

## Appendix C. Every definition and statement (extracted from `F12B/scratch-12b-snapshot/F12B/*.lean` by `F12B/extract_statements.py`; proofs omitted)

### C.1 `F12B.Defs` (0 statements, 0 with `sorry`)

```lean
/-- `Λ(m) = ⌊log₂ m⌋ + 1`, the number of binary digits of `m`; every harmonic sum of the proof is
at most a multiple of it. -/
def LL (m : ℕ) : ℕ := Nat.log 2 m + 1

/-- the scale `T = Λ(m)^4` -/
def Tsc (m : ℕ) : ℕ := LL m ^ 4

/-- **the only form in which the size of the base enters the proof**: the logarithmic scale is at
least `3·10^9` and `T^(2·10^6) ≤ m`.  The numeral `10^(10^9)` occurs in `F12B.Scale`
(`big_of_numeral`) and in `F12B.Main` only; no other module may mention it (BLUEPRINT §3). -/
def Big (b : ℕ) : Prop := 3 * 10 ^ 9 ≤ LL (b - 1) ∧ Tsc (b - 1) ^ 2000000 ≤ b - 1

/-- signed residues modulo `M`: the integers `-⌊M/2⌋ ≤ j < M - ⌊M/2⌋` -/
def sres (M : ℕ) : Finset ℤ := Finset.Ico (-((M / 2 : ℕ) : ℤ)) ((M : ℤ) - ((M / 2 : ℕ) : ℤ))

/-- exponential sum of the labels `lab 0, …, lab (N-1)` at the frequency `h` of `ℤ/b` -/
noncomputable def esum (b N : ℕ) (lab : ℕ → ℕ) (h : ℤ) : ℂ :=
  ∑ i ∈ range N, ee ((h : ℝ) * (lab i : ℝ) / b)

/-- exponential sum of a set of labels -/
noncomputable def fsum (b : ℕ) (S : Finset ℕ) (h : ℤ) : ℂ :=
  ∑ d ∈ S, ee ((h : ℝ) * (d : ℝ) / b)

/-- partial bin coefficient: the mean over `y < M` of `e(-θ y / M)` restricted to `y₀ ≤ y` -/
noncomputable def binc (M y₀ : ℕ) (θ : ℝ) : ℂ :=
  (1 / (M : ℂ)) * ∑ y ∈ Ico y₀ M, ee (-(θ * y / M))

/-- the character `d ↦ e(h d / b)` on `Fin b` -/
noncomputable def chi (b : ℕ) (h : ℤ) : Fin b → ℂ := fun d => ee ((h : ℝ) * ((d : ℕ) : ℝ) / b)

/-- the coefficient functional `g ↦ b⁻¹ Σ_d g(d) conj(χ_h(d))` -/
noncomputable def coef (b : ℕ) (h : ℤ) : (Fin b → ℂ) →ₗ[ℂ] ℂ :=
  ∑ d : Fin b, ((1 / (b : ℂ)) * (starRingEnd ℂ) (chi b h d)) • (LinearMap.proj d : (Fin b → ℂ) →ₗ[ℂ] ℂ)

/-- label of a linear block: `N + [y₀ ≤ N]` with `N = (B + s i) mod m` -/
def linLab (m B s y₀ i : ℕ) : ℕ := (B + s * i) % m + (if y₀ ≤ (B + s * i) % m then 1 else 0)

/-- the digit `⌊b · (Y mod m^p) / m^p⌋` of a phase numerator `Y` -/
def bdig (b p : ℕ) (Y : ℤ) : ℕ := b * (Y % (((b - 1 : ℕ) : ℤ)) ^ p).toNat / (b - 1) ^ p

/-- square phase numerator: `X + m (U - (k+1) X)` -/
def sY (m : ℕ) (X U : ℤ) (k : ℕ) : ℤ := X + (m : ℤ) * (U - ((k : ℤ) + 1) * X)

/-- cube phase numerator: `X + m (U - (k+1) X) + m² (α + β k + X C(k,2))` -/
def qY (m : ℕ) (X U α β : ℤ) (k : ℕ) : ℤ :=
  X + (m : ℤ) * (U - ((k : ℤ) + 1) * X) + (m : ℤ) ^ 2 * (α + β * k + X * ((k.choose 2 : ℕ) : ℤ))

/-- label of a square block at position `k` -/
def sLab (b : ℕ) (X U : ℤ) (k : ℕ) : ℕ := bdig b 2 (sY (b - 1) X U k)

/-- label of a quadratic (cube) block at position `k` -/
def qLab (b : ℕ) (X U α β : ℤ) (k : ℕ) : ℕ := bdig b 3 (qY (b - 1) X U α β k)

/-- exponential sum of the quadratic block on the `N` positions from `k₁` -/
noncomputable def qsum (b : ℕ) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) : ℂ :=
  esum b N (fun i => qLab b X U α β (k₁ + i)) h

/-- exponents of `(m n)²` -/
def je2 (u v : ℕ) : Fin 6 → ℕ := ![2 * (u + v), (u + v) + v, 2 * v, u + v, v, 0]

/-- coefficients of `(m n)²` -/
def jz2 (a c : ℤ) : Fin 6 → ℤ :=
  ![a ^ 2, 2 * a * (c - a), (c - a) ^ 2, -(2 * a * c), -(2 * (c - a) * c), c ^ 2]

/-- exponents of `(m n)³` -/
def je3 (u v : ℕ) : Fin 10 → ℕ :=
  ![3 * (u + v), 2 * (u + v) + v, (u + v) + 2 * v, 3 * v, 2 * (u + v), (u + v) + v, 2 * v, u + v, v, 0]

/-- coefficients of `(m n)³` -/
def jz3 (a c : ℤ) : Fin 10 → ℤ :=
  ![a ^ 3, 3 * a ^ 2 * (c - a), 3 * a * (c - a) ^ 2, (c - a) ^ 3, -(3 * a ^ 2 * c),
    -(6 * a * (c - a) * c), -(3 * (c - a) ^ 2 * c), 3 * a * c ^ 2, 3 * (c - a) * c ^ 2, -c ^ 3]

/-- `X(k) = Σ_{e > k} z_e` -/
def JX (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ := ∑ t, if k < e t then z t else 0

/-- `U(k) = Σ_{e > k} e z_e` -/
def JU (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ := ∑ t, if k < e t then (e t : ℤ) * z t else 0

/-- `Σ_{e > k} z_e C(e - 1, 2)` -/
def JA (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ :=
  ∑ t, if k < e t then z t * (((e t - 1).choose 2 : ℕ) : ℤ) else 0

/-- the part of `Σ z_e b^e` above position `k`, divided by `b^(k+1)` -/
def Zhi (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ :=
  ∑ t, if k < e t then z t * (b : ℤ) ^ (e t - k - 1) else 0

/-- the part of `Σ z_e b^e` at or below position `k` -/
def Zlo (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ :=
  ∑ t, if e t ≤ k then z t * (b : ℤ) ^ e t else 0

/-- the trimmed block of the junction value `ε`: the positions `k < len` with `ε + q ≤ k` and no
junction in `(ε, k]` -/
def blk (e : Fin n → ℕ) (q len ε : ℕ) : Finset ℕ :=
  (range len).filter (fun k => ε + q ≤ k ∧ ∀ t, e t ≤ k → e t ≤ ε)

/-- the junction values -/
def jvals (e : Fin n → ℕ) : Finset ℕ := Finset.image e univ

/-- square parameters of the two-run number at position `k` -/
def X2 (u v a c k : ℕ) : ℤ := JX (je2 u v) (jz2 a c) k
def U2 (u v a c k : ℕ) : ℤ := JU (je2 u v) (jz2 a c) k

/-- cube parameters of the two-run number at position `k` -/
def X3 (u v a c k : ℕ) : ℤ := JX (je3 u v) (jz3 a c) k
def U3 (u v a c k : ℕ) : ℤ := JU (je3 u v) (jz3 a c) k
def A3 (u v a c k : ℕ) : ℤ := JA (je3 u v) (jz3 a c) k
def B3 (u v a c k : ℕ) : ℤ := -(U3 u v a c k - 2 * X3 u v a c k)

/-- `n` has the value and the length of the two-run number `[a]^u [c]^v` -/
def TwoRun (b n u v a c : ℕ) : Prop :=
  ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - ((a : ℤ) - c) * (b : ℤ) ^ v - c ∧
    b ^ (u + v - 1) ≤ n ∧ n < b ^ (u + v)

/-- niceness as it is used: `b` digits in all, no letter twice -/
def NiceDig (b n : ℕ) : Prop :=
  Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b ∧
  (∀ i < Niceness.len b (n ^ 2), ∀ j < Niceness.len b (n ^ 3),
      Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 3) j) ∧
  (∀ i < Niceness.len b (n ^ 2), ∀ j < Niceness.len b (n ^ 2), i ≠ j →
      Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 2) j) ∧
  (∀ i < Niceness.len b (n ^ 3), ∀ j < Niceness.len b (n ^ 3), i ≠ j →
      Niceness.dig b (n ^ 3) i ≠ Niceness.dig b (n ^ 3) j)
```

### C.2 `F12B.Scale` (11 statements, 10 with `sorry`)

```lean
/-- `2^(Λ-1) ≤ m < 2^Λ` -/
theorem LL_spec {m : ℕ} (hm : 1 ≤ m) : 2 ^ (LL m - 1) ≤ m ∧ m < 2 ^ LL m

theorem LL_mono {m m' : ℕ} (h : m ≤ m') : LL m ≤ LL m'

theorem LL_cube (m : ℕ) : LL (m ^ 3) ≤ 3 * LL m

/-- the harmonic sum: `Σ_{j=1}^{n} 1/j ≤ ⌊log₂ n⌋ + 1` -/
theorem harm_le (n : ℕ) : ∑ j ∈ Icc 1 n, (1 : ℝ) / j ≤ LL n

/-- from a power of ten to the scale, **for a variable exponent**: `10^e ≥ 8^e = 2^(3e)` -/
theorem LL_large_gen (e : ℕ) {m : ℕ} (h : 10 ^ e ≤ m) : 3 * e ≤ LL m

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 3·10^9`, `K = 8·10^6` -/
theorem dyadic_pow {x : ℕ} (hx : 3 * 10 ^ 9 ≤ x) : x ^ 8000000 ≤ 2 ^ (x - 1)

/-- **the scale**, for a variable exponent `e ≥ 10^9` -/
theorem big_of_pow (e : ℕ) (he : 10 ^ 9 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Big b

/-- **the numeral enters here**, by instantiation only: the kernel refuses to evaluate
`10 ^ (10 ^ 9)`, so no tactic may rewrite, simplify or decide a goal that contains it -/
theorem big_of_numeral {b : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) : Big b
  -- proved in the scratch package

/-- every logarithmic factor of the proof is below `T` -/
theorem Big.T_large {b : ℕ} (h : Big b) :
    10 ^ 36 ≤ Tsc (b - 1) ∧ 400000 * LL (b - 1) ^ 3 ≤ Tsc (b - 1)

theorem Big.large {b : ℕ} (h : Big b) : 10 ^ 36 ≤ b

/-- powers of the scale up to `2·10^6` are below `m` -/
theorem Big.pow_le {b : ℕ} (h : Big b) {k : ℕ} (hk : k ≤ 2000000) : Tsc (b - 1) ^ k ≤ b - 1
```

### C.3 `F12B.Fourier` (19 statements, 19 with `sorry`)

```lean
theorem sres_card (M : ℕ) : (sres M).card = M

theorem sres_abs {M : ℕ} {j : ℤ} (hj : j ∈ sres M) : 2 * |j| ≤ M

theorem zero_mem_sres {M : ℕ} (hM : 0 < M) : (0 : ℤ) ∈ sres M

/-- two signed residues congruent modulo `M` are equal -/
theorem sres_inj {M : ℕ} {i j : ℤ} (hi : i ∈ sres M) (hj : j ∈ sres M) (h : (M : ℤ) ∣ i - j) :
    i = j

/-- a sum of an `M`-periodic function over the signed residues is the sum over `0, …, M-1` -/
theorem sum_sres_eq_range {M : ℕ} (hM : 0 < M) (F : ℤ → ℂ) (hF : ∀ x, F (x + M) = F x) :
    ∑ j ∈ sres M, F j = ∑ k ∈ range M, F (k : ℤ)

/-- orthogonality over the signed residues -/
theorem orth_sres {M : ℕ} (hM : 0 < M) (n : ℤ) :
    ∑ j ∈ sres M, ee ((n : ℝ) * j / M) = if (M : ℤ) ∣ n then (M : ℂ) else 0

theorem esum_add_period {b : ℕ} (hb : 0 < b) (N : ℕ) (lab : ℕ → ℕ) (h : ℤ) :
    esum b N lab (h + b) = esum b N lab h

theorem norm_esum_le (b N : ℕ) (lab : ℕ → ℕ) (h : ℤ) : ‖esum b N lab h‖ ≤ N

theorem norm_fsum_le (b : ℕ) (S : Finset ℕ) (h : ℤ) : ‖fsum b S h‖ ≤ S.card

/-- Parseval for two families of labels: the number of coincidences -/
theorem cross_count {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b) :
    ∑ h ∈ sres b, esum b N₁ lab₁ h * (starRingEnd ℂ) (esum b N₂ lab₂ h)
      = (b : ℂ) * (((range N₁ ×ˢ range N₂).filter (fun p => lab₁ p.1 = lab₂ p.2)).card : ℂ)

/-- **Forcing** (PROOF §3, "Forcing a small remainder"): two families without a common label -/
theorem forcing {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b)
    (hdisj : ∀ i < N₁, ∀ i' < N₂, lab₁ i ≠ lab₂ i') :
    (N₁ : ℝ) * N₂ ≤ ∑ h ∈ (sres b).erase 0, ‖esum b N₁ lab₁ h‖ * ‖esum b N₂ lab₂ h‖

/-- Parseval for a set of labels -/
theorem parseval_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) :
    ∑ h ∈ sres b, ‖fsum b S h‖ ^ 2 = (b : ℝ) * S.card

/-- Fourier inversion for the indicator of a set of labels -/
theorem inversion_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) (d : Fin b) :
    ∑ h ∈ sres b, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b S h)) * chi b h d
      = if (d : ℕ) ∈ S then 1 else 0

theorem chi_mul (b : ℕ) (h h' : ℤ) : chi b h * chi b h' = chi b (h + h')

theorem coef_apply (b : ℕ) (h : ℤ) (g : Fin b → ℂ) :
    coef b h g = (1 / (b : ℂ)) * ∑ d : Fin b, g d * (starRingEnd ℂ) (chi b h d)

theorem coef_chi {b : ℕ} (hb : 0 < b) (h h' : ℤ) :
    coef b h (chi b h') = if (b : ℤ) ∣ h' - h then 1 else 0

/-- Cauchy–Schwarz for one coefficient -/
theorem coef_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g : Fin b → ℂ) :
    ‖coef b h g‖ ^ 2 ≤ (1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2

/-- Cauchy–Schwarz for the coefficient of a product -/
theorem coef_mul_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g g' : Fin b → ℂ) :
    ‖coef b h (g * g')‖ ^ 2
      ≤ ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g' d‖ ^ 2)

/-- Parseval for a trigonometric polynomial with frequencies in distinct classes -/
theorem l2_of_coeffs {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : S ⊆ sres b) (a : ℤ → ℂ) :
    (1 / (b : ℝ)) * ∑ d : Fin b, ‖(∑ h ∈ S, a h • chi b h) d‖ ^ 2 = ∑ h ∈ S, ‖a h‖ ^ 2
```

### C.4 `F12B.Bins` (9 statements, 9 with `sorry`)

```lean
theorem binc_norm_le_one {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) : ‖binc M y₀ θ‖ ≤ 1

/-- the geometric bound: `|c| ≤ 1 / (2 M ‖θ/M‖)` -/
theorem binc_norm_le {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) :
    ‖binc M y₀ θ‖ * (2 * M * distInt (θ / M)) ≤ 1

theorem distInt_small {M : ℕ} (hM : 0 < M) {θ : ℝ} (hθ : 2 * |θ| ≤ M) :
    distInt (θ / M) = |θ| / M

/-- the distance of `(j + κ)/M` to the integers for a signed residue `j ≠ 0` and `|κ| ≤ 1/2` -/
theorem distInt_bin {M : ℕ} (hM : 2 ≤ M) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : (|(j : ℝ)| - 1 / 2) / M ≤ distInt (((j : ℝ) + κ) / M)

/-- the envelope: `|c_j| ≤ 1/(2|j| - 1)` -/
theorem binc_env {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : ‖binc M y₀ ((j : ℝ) + κ)‖ * (2 * |(j : ℝ)| - 1) ≤ 1

/-- the absolute sum of the bin coefficients -/
theorem sum_binc_le {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {κ : ℝ} (hκ : |κ| ≤ 1 / 2) :
    ∑ j ∈ sres M, ‖binc M y₀ ((j : ℝ) + κ)‖ ≤ 2 * LL M

/-- the finite Fourier expansion of `y ↦ e(-θ y / M) [y₀ ≤ y]` on `0 ≤ y < M` -/
theorem bin_expand {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) (y : ℕ) (hy : y < M) :
    ∑ j ∈ sres M, binc M y₀ ((j : ℝ) + θ) * ee ((j : ℝ) * y / M)
      = if y₀ ≤ y then ee (-(θ * y / M)) else 0

/-- **the exact expansion of a digit** (PROOF §3.1, first display): for every integer `Y` and
frequency `h`, `e(h ⌊b (Y mod m^p)/m^p⌋ / b) = Σ_j c_j e((h + j b) Y / m^p)`, `b = m + 1` -/
theorem bdig_expand {m : ℕ} (hm : 2 ≤ m) (p : ℕ) (hp : 1 ≤ p) (h Y : ℤ) :
    ee ((h : ℝ) * (bdig (m + 1) p Y : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres (m ^ p), binc (m ^ p) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ee (((h : ℝ) + j * ((m : ℝ) + 1)) * Y / ((m ^ p : ℕ) : ℝ))

/-- the expansion of the label of a linear block (PROOF §2 "Linear estimate", first display, with
the cut written as a second bin coefficient) -/
theorem linLab_expand {m : ℕ} (hm : 2 ≤ m) (B s y₀ : ℕ) (h : ℤ) (i : ℕ) :
    ee ((h : ℝ) * (linLab m B s y₀ i : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres m, (binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
            + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1)))
          * ee (((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m)
```

### C.5 `F12B.Linear` (6 statements, 6 with `sorry`)

```lean
theorem linLab_lt {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) : linLab m B s y₀ i < m + 1

/-- the labels of a linear block have the period `m / gcd(s, m)` -/
theorem linLab_period {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) :
    linLab m B s y₀ (i + m / Nat.gcd s m) = linLab m B s y₀ i

/-- distinct labels outside at most two exceptional indices bound the length by the period + 2 -/
theorem linLab_card {m : ℕ} (hm : 1 ≤ m) (B s y₀ N : ℕ) (Z : Finset ℕ) (hZ : Z.card ≤ 2)
    (hinj : ∀ i < N, ∀ i' < N, i ∉ Z → i' ∉ Z → i ≠ i' →
      linLab m B s y₀ i ≠ linLab m B s y₀ i') :
    N ≤ m / Nat.gcd s m + 2

/-- `Σ_{l=1}^{M-1} 1/(2‖l/M‖) ≤ M Λ(M)` -/
theorem sum_inv_distInt {M : ℕ} (hM : 1 ≤ M) :
    ∑ l ∈ Icc 1 (M - 1), 1 / (2 * distInt ((l : ℝ) / M)) ≤ M * LL M

/-- the geometric sums of a progression of step `s`, summed over all frequencies of `ℤ/m` -/
theorem sum_geom_full {m : ℕ} (hm : 1 ≤ m) (s N : ℕ) (γ : ℕ → ℝ) :
    ∑ l ∈ range m, ‖∑ i ∈ range N, ee (γ l + (l : ℝ) * s * i / m)‖
      ≤ N * Nat.gcd s m + m * LL m

/-- **the linear estimate**: the unnormalised ℓ¹ norm of the Fourier transform of a linear block
whose length is at most three periods is at most `64 Λ² b` -/
theorem linear_estimate {m : ℕ} (hm : 2 ≤ m) (B s y₀ N : ℕ) (hN : N * Nat.gcd s m ≤ 3 * m) :
    ∑ h ∈ sres (m + 1), ‖esum (m + 1) N (linLab m B s y₀) h‖
      ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1)
```

### C.6 `F12B.Shift` (2 statements, 2 with `sorry`)

```lean
/-- orthogonality of two shifts over a full period -/
theorem shift_orth {m : ℕ} (hm : 0 < m) (t : ℤ) (β γ : ℝ) (k₁ i i' : ℕ)
    (hd : ¬ (m : ℤ) ∣ t * ((i : ℤ) - i')) :
    ∑ k ∈ range m,
        ee ((t : ℝ) * (((k₁ + k + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i : ℕ) : ℝ) + γ)
          * (starRingEnd ℂ)
            (ee ((t : ℝ) * (((k₁ + k + i').choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i' : ℕ) : ℝ) + γ))
      = 0

/-- **the shift bound**: if `e(t/m)` has order at least `H` and `N ≤ m`, then
`H |Σ_{k<N} e(t C(k₁+k, 2)/m + β (k₁+k) + γ)| ≤ √(N m H) + H²` -/
theorem shift_bound {m : ℕ} (hm : 0 < m) (t : ℤ) (H N : ℕ) (hH : 1 ≤ H) (hN : N ≤ m)
    (hord : ∀ d : ℤ, 0 < |d| → |d| < H → ¬ (m : ℤ) ∣ t * d) (β γ : ℝ) (k₁ : ℕ) :
    (H : ℝ) * ‖∑ i ∈ range N,
        ee ((t : ℝ) * (((k₁ + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + i : ℕ) : ℝ) + γ)‖
      ≤ Real.sqrt (N * m * H) + (H : ℝ) ^ 2
```

### C.7 `F12B.Tail` (5 statements, 5 with `sorry`)

```lean
/-- a set of naturals above `J` with gaps at least `D`: `Σ 1/j ≤ 1/J + Λ(M)/D` -/
theorem spaced_sum {S : Finset ℕ} {D J M : ℕ} (hD : 1 ≤ D) (hJ : 1 ≤ J)
    (hS : ∀ j ∈ S, J < j ∧ j ≤ M) (hsp : ∀ j ∈ S, ∀ j' ∈ S, j < j' → j + D ≤ j') :
    ∑ j ∈ S, (1 : ℝ) / j ≤ 1 / J + (LL M : ℝ) / D

/-- two bins of the same small order `d` are far apart -/
theorem bad_spacing_same {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * (j - j'))

/-- two bins of small orders `d`, `d'` -/
theorem bad_spacing {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d d' : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d' * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * d' * (j - j'))

/-- a bin of small order has a lifted frequency with a small denominator -/
theorem bad_den {m : ℕ} (hm : 2 ≤ m) {X ν : ℤ} {d : ℕ} (h1 : (m : ℤ) ∣ d * ν * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * d * ν

/-- a multiple of `X` that vanishes modulo `m` has a large multiplier -/
theorem dvd_mul_gcd {m : ℕ} (hm : 2 ≤ m) {X q : ℤ} (h1 : (m : ℤ) ∣ q * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * q
```

### C.8 `F12B.Drift` (3 statements, 3 with `sorry`)

```lean
/-- a sum over `0 ≤ k < N` split into the residue classes modulo `q` -/
theorem sum_range_classes (q N : ℕ) (hq : 1 ≤ q) (F : ℕ → ℂ) :
    ∑ k ∈ range N, F k = ∑ ρ ∈ range q, ∑ i ∈ range ((N + q - 1 - ρ) / q), F (ρ + q * i)

/-- along a class modulo `2r` the cube phase numerator moves by `-2 r i X m` up to `m² r ℤ` -/
theorem qY_class (m : ℕ) (X U α β : ℤ) (r k₀ i : ℕ) :
    ∃ w : ℤ, qY m X U α β (k₀ + 2 * r * i)
      = qY m X U α β k₀ - (m : ℤ) * (2 * r * i * X) + (m : ℤ) ^ 2 * (r * w)

/-- **the drift bound**: if `r ν = p m` and `e₀ ≡ 2 p X (mod m)`, `0 < 2|e₀| ≤ m`, then
`|Σ_k e(ν Y(k)/m³)| ≤ r m / |e₀|` -/
theorem drift_bound {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (ν r p e₀ : ℤ) (hr : 1 ≤ r)
    (hrep : r * ν = p * m) (he : (m : ℤ) ∣ 2 * p * X - e₀) (he0 : e₀ ≠ 0) (he1 : 2 * |e₀| ≤ m) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖ * |(e₀ : ℝ)|
      ≤ r * m
```

### C.9 `F12B.Freq` (5 statements, 4 with `sorry`)

```lean
theorem bdig_lt {b p : ℕ} (hb : 2 ≤ b) (hp : 1 ≤ p) (Y : ℤ) : bdig b p Y < b

/-- the exponential sum of a quadratic block as a sum over the bins -/
theorem qsum_expand {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) :
    qsum (m + 1) X U α β k₁ N h
      = ∑ j ∈ sres (m ^ 3), binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ∑ i ∈ range N,
              ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)

/-- a bin whose second difference has order at least `A²` is small -/
theorem bin_weyl {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (A : ℕ) (hA : 1 ≤ A)
    (ν : ℤ) (hord : ∀ d : ℤ, 0 < |d| → |d| < A ^ 2 → ¬ (m : ℤ) ∣ d * ν * X) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖
      ≤ (m : ℝ) / A + (A : ℝ) ^ 2

/-- **Frequency lemma** (PROOF §3, (2) and (3), with the constants of the blueprint) -/
theorem freq_lemma {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, |j| ≤ A ^ 3 ∧ 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        5 * K * G * A ^ 5 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1)

/-- **Forcing a relation** (PROOF §3, last paragraph): a family of labels of small ℓ¹ norm that
avoids the labels of a quadratic block gives `q X ≡ τ (mod m)` with small `q`, `τ ≠ 0` -/
theorem force_relation {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (hpos : 0 < NB * N)
    (hforce : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ
  -- proved in the scratch package
```

### C.10 `F12B.Binary` (8 statements, 8 with `sorry`)

```lean
/-- the hypotheses of the binary obstruction (PROOF §4, conditions 1–3), at height `H` -/
structure BinData (m H : ℕ) (Sf R : Finset ℕ) {ι : Type} (Q : Finset ι)
    (X U α β : ι → ℤ) (k₁ N : ι → ℕ) : Prop where
  hm : 2 ≤ m
  hH : 1536 * LL m ≤ H
  hHm : H ^ 401 ≤ m
  hSf : Sf ⊆ range (m + 1)
  hR : R ⊆ range (m + 1)
  hmean : m + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (m + 1)
  hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (H : ℝ) * (m + 1)
  hRc : 2 * R.card * H ^ 35 ≤ m + 1
  hQ : Q.card ≤ 16
  hN : ∀ i ∈ Q, N i ≤ m
  hG : ∀ i ∈ Q, Int.gcd (X i) m ≤ H
  hrel : ∀ i ∈ Q, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ H ^ 7 ∧ τ ≠ 0 ∧ |τ| ≤ H ^ 7 ∧ (m : ℤ) ∣ q * X i - τ
  hdec : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ i ∈ Q, qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h + fsum (m + 1) R h

/-- Parseval gives a large non-constant mode (PROOF §4, "There is h₀ ≠ 0 …") -/
theorem big_mode {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 1 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hmean : b ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b) :
    ∃ h₀ ∈ sres b, h₀ ≠ 0 ∧ (b : ℝ) ≤ 32 * H * ‖fsum b Sf h₀‖

/-- a significant mode is carried by one block (CHECK-B G5, CHECK-C G9) -/
theorem block_of_mode {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖

/-- the lift of a significant mode, at the fine cutoff `H^(-35)` (PROOF (4)) -/
theorem lift_fine {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 73 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 181 ∧ Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (r : ℝ) ^ 2 * (m + 1)

/-- the lift of a large mode, at the coarse cutoff `1/(32H)` (PROOF (5)) -/
theorem lift_coarse {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 7 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 16 ∧ Lumen.Lift.Rep m h p r

/-- the lifts as one function: a rational `z h` for every significant mode, zero at `0`, additive
on every relation of length at most three that ends at a significant mode, of small height at `h₀`
(PROOF §4, (4), (5) and "For a relation i + j + k = h …") -/
theorem lifts_exist {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (H : ℝ) ^ 7 * |((z h₀ : ℚ) : ℝ)|

/-- the chain rule at one coefficient, for a trigonometric polynomial on `ℤ/b`
(PROOF (6); from `Lumen.Chain.chain`) -/
theorem chain_fourier {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (a z : ℤ → ℂ) (h₀ : ℤ)
    (hadd2 : ∀ i ∈ S, ∀ j ∈ S, (b : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j)
    (hadd3 : ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, (b : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) :
    z h₀ * (3 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 2)
        - 2 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 3))
      = 6 * coef b h₀ ((∑ h ∈ S, (z h * a h) • chi b h)
          * ((∑ h ∈ S, a h • chi b h) - (∑ h ∈ S, a h • chi b h) ^ 2))

/-- the smoothed function is almost idempotent (PROOF §4, "Since f² = f …") -/
theorem smooth_idem {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 4 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (H : ℝ) ^ 35 * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ H) ∧
      (H : ℝ) ^ 31 * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ 1

/-- **The binary obstruction** (PROOF §4, Lemma) -/
theorem binary_obstruction {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) : False
```

### C.11 `F12B.Junctions` (8 statements, 8 with `sorry`)

```lean
theorem split_hi_lo (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    ∑ t, z t * (b : ℤ) ^ e t = Zhi b e z k * (b : ℤ) ^ (k + 1) + Zlo b e z k

/-- the part below `k` is small when the junctions at or below `k` are at least `q` below -/
theorem Zlo_bound {b : ℕ} (hb : 1 ≤ b) (e : Fin n → ℕ) (z : Fin n → ℤ) (k q : ℕ)
    (hfree : ∀ t, e t ≤ k → e t + q ≤ k) :
    |Zlo b e z k| ≤ (∑ t, |z t|) * (b : ℤ) ^ (k - q)

/-- the part above `k` modulo `m²` (`b = m + 1`) -/
theorem Zhi_mod_sq (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 2 ∣ Zhi (m + 1) e z k - sY m (JX e z k) (JU e z k) k

/-- the part above `k` modulo `m³` (`b = m + 1`): formula (1) of the written proof -/
theorem Zhi_mod_cube (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 3 ∣ Zhi (m + 1) e z k
      - qY m (JX e z k) (JU e z k) (JA e z k) (-(JU e z k - 2 * JX e z k)) k

/-- between junctions the three sums do not change -/
theorem J_const (e : Fin n → ℕ) (z : Fin n → ℤ) {k₁ k : ℕ} (hk : k₁ ≤ k)
    (hfree : ∀ t, e t ≤ k₁ ∨ k < e t) :
    JX e z k = JX e z k₁ ∧ JU e z k = JU e z k₁ ∧ JA e z k = JA e z k₁

/-- **the digit at a position `p + 1` above the last junction**: `⌊b {Z/m^p}⌋` when the phase is
not zero, and `0` or `b - 1` when it is -/
theorem dig_of_junctions {b N p k : ℕ} (hb : 3 ≤ b) (hp : p = 2 ∨ p = 3)
    (e : Fin n → ℕ) (z : Fin n → ℤ)
    (hexp : ((b : ℤ) - 1) ^ p * (N : ℤ) = ∑ t, z t * (b : ℤ) ^ e t)
    (hz : ∑ t, |z t| ≤ (2 * ((b : ℤ) - 1)) ^ p)
    (hfree : ∀ t, e t ≤ k → e t + p + 1 ≤ k) :
    (¬ ((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = bdig b p (Zhi b e z k)) ∧
    (((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = 0 ∨ Niceness.dig b N k = b - 1)

/-- `bdig` depends on the phase numerator modulo `m^p` only -/
theorem bdig_congr {b p : ℕ} {Y Y' : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y - Y') :
    bdig b p Y = bdig b p Y'

/-- a vanishing phase numerator gives the digit `0` -/
theorem bdig_zero {b p : ℕ} {Y : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y) : bdig b p Y = 0
```

### C.12 `F12B.TwoRun` (20 statements, 19 with `sorry`)

```lean
/-- the lengths of `n²` and `n³` -/
theorem tworun_len {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    2 * (u + v) - 1 ≤ Niceness.len b (n ^ 2) ∧ Niceness.len b (n ^ 2) ≤ 2 * (u + v) ∧
    3 * (u + v) - 2 ≤ Niceness.len b (n ^ 3) ∧ Niceness.len b (n ^ 3) ≤ 3 * (u + v)
  -- proved in the scratch package

theorem tworun_exp2 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 2 * ((n ^ 2 : ℕ) : ℤ) = ∑ t, jz2 a c t * (b : ℤ) ^ je2 u v t

theorem tworun_exp3 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = ∑ t, jz3 a c t * (b : ℤ) ^ je3 u v t

theorem jz2_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz2 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 2

theorem jz3_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz3 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 3

/-- **the square digit at a position 3 above the last junction** is the label `sLab`, or the
phase vanishes (then `m ∣ X`, the label is `0` and the digit is `0` or `b - 1`) -/
theorem sq_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je2 u v t ≤ k → je2 u v t + 3 ≤ k) :
    Niceness.dig b (n ^ 2) k = sLab b (X2 u v a c k) (U2 u v a c k) k ∨
      (Niceness.dig b (n ^ 2) k = b - 1 ∧ sLab b (X2 u v a c k) (U2 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c k)

/-- **the cube digit at a position 4 above the last junction** is the label `qLab`, or the phase
vanishes -/
theorem cube_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je3 u v t ≤ k → je3 u v t + 4 ≤ k) :
    Niceness.dig b (n ^ 3) k
        = qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k ∨
      (Niceness.dig b (n ^ 3) k = b - 1 ∧
        qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c k)

/-- a vanishing phase forces `m ∣ X` (so blocks with `m ∤ X` have no zero phase) -/
theorem sLab_zero_phase {b : ℕ} (X U : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 2 ∣ sY (b - 1) X U k) : ((b - 1 : ℕ) : ℤ) ∣ X

theorem qLab_zero_phase {b : ℕ} (X U α β : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 3 ∣ qY (b - 1) X U α β k) : ((b - 1 : ℕ) : ℤ) ∣ X

theorem X2_top {u v a c k : ℕ} (h1 : (u + v) + v ≤ k) (h2 : k < 2 * (u + v)) :
    X2 u v a c k = (a : ℤ) ^ 2

theorem X2_bot {u v a c k : ℕ} (h : k < v) : X2 u v a c k = -(c : ℤ) ^ 2

theorem X3_top {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k) (h2 : k < 3 * (u + v)) :
    X3 u v a c k = (a : ℤ) ^ 3

theorem X3_bot {u v a c k : ℕ} (h : k < v) : X3 u v a c k = (c : ℤ) ^ 3

/-- `X₁ = c²(3a - 2c)` on `[v, v + min u v)` -/
theorem X3_mid_lo {u v a c k : ℕ} (h1 : v ≤ k) (h2 : k < v + min u v) :
    X3 u v a c k = (c : ℤ) ^ 2 * (3 * a - 2 * c)

/-- `X₇ = a²(3c - 2a)` on `[2L + v - min u v, 2L + v)` -/
theorem X3_mid_hi {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k + min u v)
    (h2 : k < 2 * (u + v) + v) : X3 u v a c k = (a : ℤ) ^ 2 * (3 * c - 2 * a)

/-- short low run (`3v < L`): the gap `[3v, L)` -/
theorem X3_gap_hi1 {u v a c k : ℕ} (h1 : 3 * v ≤ k) (h2 : k < u + v) :
    X3 u v a c k = (a : ℤ) ^ 3

/-- short low run: the gap `[L + 2v, 2L)` -/
theorem X3_gap_hi2 {u v a c k : ℕ} (h1 : (u + v) + 2 * v ≤ k) (h2 : k < 2 * (u + v)) :
    X3 u v a c k = -(2 * (a : ℤ) ^ 3)

/-- short high run (`2u < v`): the gap `[v + u, 2v)` -/
theorem X3_gap_lo1 {u v a c k : ℕ} (h1 : v + u ≤ k) (h2 : k < 2 * v) :
    X3 u v a c k = -(2 * (c : ℤ) ^ 3)

/-- short high run: the gap `[2L, 3v)` -/
theorem X3_gap_lo2 {u v a c k : ℕ} (h1 : 2 * (u + v) ≤ k) (h2 : k < 3 * v) :
    X3 u v a c k = (c : ℤ) ^ 3

/-- every cube coefficient is a cubic form in `a`, `c` with absolute coefficient sum at most 64 -/
theorem X3_form (u v a c k : ℕ) :
    ∃ x₀ x₁ x₂ x₃ : ℤ, X3 u v a c k
        = x₀ * (a : ℤ) ^ 3 + x₁ * ((a : ℤ) ^ 2 * c) + x₂ * ((a : ℤ) * (c : ℤ) ^ 2) + x₃ * (c : ℤ) ^ 3 ∧
      |x₀| + |x₁| + |x₂| + |x₃| ≤ 64
```

### C.13 `F12B.Blocks` (15 statements, 15 with `sorry`)

```lean
/-- **square labels form a linear block**: step `-X mod m`, one cut -/
theorem sLab_linear {m : ℕ} (hm : 2 ≤ m) (X U : ℤ) (k₁ : ℕ) :
    ∃ B y₀ : ℕ, ∀ i, sLab (m + 1) X U (k₁ + i) = linLab m B ((-X) % (m : ℤ)).toNat y₀ i

/-- **cube labels along a class modulo `q` with `m ∣ q X` form a linear block** -/
theorem qLab_linear {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (q k₀ : ℕ) (hq : 1 ≤ q)
    (hdiv : (m : ℤ) ∣ q * X) :
    ∃ B s y₀ : ℕ, ∀ i, qLab (m + 1) X U α β (k₀ + q * i) = linLab m B s y₀ i

/-- the step of a square block has the same gcd with `m` as `X` -/
theorem gcd_step {m : ℕ} (hm : 1 ≤ m) (X : ℤ) :
    Nat.gcd ((-X) % (m : ℤ)).toNat m = Int.gcd X m

/-- on the block of `ε` the sums over the junctions are those at `ε` -/
theorem blk_const (e : Fin n → ℕ) (z : Fin n → ℤ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    JX e z k = JX e z ε ∧ JU e z k = JU e z ε ∧ JA e z k = JA e z ε

/-- every position of a block is `q` above the last junction -/
theorem blk_free (e : Fin n → ℕ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    ∀ t, e t ≤ k → e t + q ≤ k

/-- a block is an interval of positions -/
theorem blk_interval (e : Fin n → ℕ) (q len ε : ℕ) :
    ∃ k₁ N : ℕ, blk e q len ε = Finset.Ico k₁ (k₁ + N)

/-- blocks of different junction values are disjoint -/
theorem blk_disjoint (e : Fin n → ℕ) (q len : ℕ) {ε ε' : ℕ} (hε : ε ∈ jvals e)
    (hε' : ε' ∈ jvals e) (hne : ε ≠ ε') : Disjoint (blk e q len ε) (blk e q len ε')

/-- at most `q` positions per junction are in no block -/
theorem blk_cover (e : Fin n → ℕ) (q len : ℕ) (h0 : ∃ t, e t = 0) :
    ((range len).filter (fun k => ∀ ε ∈ jvals e, k ∉ blk e q len ε)).card ≤ q * n

/-- niceness as a sum over the positions -/
theorem nice_sum {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) (F : ℕ → ℂ) :
    ∑ k ∈ range (Niceness.len b (n ^ 2)), F (Niceness.dig b (n ^ 2) k)
        + ∑ k ∈ range (Niceness.len b (n ^ 3)), F (Niceness.dig b (n ^ 3) k)
      = ∑ d ∈ range b, F d

/-- at most two positions of a nice number carry a digit `0` or `b - 1` -/
theorem nice_extreme {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) :
    ((range (Niceness.len b (n ^ 2))).filter
        (fun k => Niceness.dig b (n ^ 2) k = 0 ∨ Niceness.dig b (n ^ 2) k = b - 1)).card
      + ((range (Niceness.len b (n ^ 3))).filter
        (fun k => Niceness.dig b (n ^ 3) k = 0 ∨ Niceness.dig b (n ^ 3) k = b - 1)).card ≤ 2

/-- the end blocks of the high run -/
theorem end_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    u ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ((u + v) + v)).card + 4 ∧
    u ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6

/-- the end blocks of the low run -/
theorem end_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    v ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) 0).card + 3 ∧
    v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card + 4

/-- the middle blocks `[v, v + w)` and `[2L + v - w, 2L + v)`, `w = min u v` -/
theorem mid_blocks {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hT : TwoRun b n u v a c) :
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) v).card + 4 ∧
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)).card + 4

/-- short low run: the three gaps cover all but `6v + 14` positions of the cube -/
theorem short_blocks_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * v < u) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (3 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ((u + v) + 2 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 * v + 14

/-- short high run: the three gaps cover all but `6u + 14` positions of the cube -/
theorem short_blocks_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * u < v) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (v + u)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v))).card + 6 * u + 14
```

### C.14 `F12B.Decomp` (4 statements, 4 with `sorry`)

```lean
/-- **the period of a square block**: its length is at most `m / gcd(X, m) + 2` -/
theorem anchor_gcd {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (ε : ℕ) (hε : ε ∈ jvals (je2 u v)) :
    ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε).card - 2)
        * Int.gcd (X2 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ b - 1

/-- **a square block forces a relation on a cube block** (PROOF §3 "Forcing", §5 "the anchor") -/
theorem block_relation {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hbig : 4 * G ^ 2 * A ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : 48 * LL (b - 1) * b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ

/-- **the decomposition of the alphabet of a nice two-run number.**  `QS`: junction values whose
cube blocks are kept as quadratic blocks (`m ∤ X`); `LS`: junction values whose cube blocks are
split into `q` linear classes (`m ∣ q X`); all square blocks are linear.  `Sf` is the set of labels
outside the linear blocks, `R` the labels of `Sf` outside the quadratic blocks. -/
theorem nice_decomp {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (QS LS : Finset ℕ) (hQS : QS ⊆ jvals (je3 u v)) (hLS : LS ⊆ jvals (je3 u v))
    (hdisj : Disjoint QS LS)
    (hQ : ∀ ε ∈ QS, ¬ ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c ε)
    (q : ℕ) (hq : 1 ≤ q) (hL : ∀ ε ∈ LS, ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε) :
    ∃ Sf R : Finset ℕ, Sf ⊆ range b ∧ R ⊆ range b ∧
      (∀ h : ℤ, fsum b Sf h
        = ∑ ε ∈ QS, ∑ k ∈ blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε,
            ee ((h : ℝ) * (qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k : ℝ) / b)
          + fsum b R h) ∧
      R.card ≤ ∑ ε ∈ jvals (je3 u v) \ (QS ∪ LS),
          (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card + 60 ∧
      ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (3 + 64 * (LL (b - 1) : ℝ) ^ 2 * (6 + 10 * q)) * b ∧
      ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ≤ Sf.card ∧
      ∀ ε₂ ∈ jvals (je2 u v),
        Sf.card + (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card ≤ b + 2

/-- a sum over a block of positions as a block sum from its first position -/
theorem blk_sum_eq_qsum {b : ℕ} {n : ℕ} (e : Fin n → ℕ) (len ε : ℕ) (X U α β : ℤ) :
    ∃ k₁ N : ℕ, N = (blk e 4 len ε).card ∧ ∀ h : ℤ,
      ∑ k ∈ blk e 4 len ε, ee ((h : ℝ) * (qLab b X U α β k : ℝ) / b) = qsum b X U α β k₁ N h
```

### C.15 `F12B.Short` (4 statements, 4 with `sorry`)

```lean
/-- the longer end: its square block is long, so `gcd(x², m) ≤ 11`, and `gcd(x³, m) ≤ 121` -/
theorem long_end_gcd {b n u v a c : ℕ} (hb : 10 ^ 6 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → Int.gcd ((a : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121) ∧
    (u ≤ v → Int.gcd ((c : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)

/-- `gcd(x³, m)` divides `gcd(x², m)²` -/
theorem gcd_cube_le (x : ℤ) (m : ℕ) : Int.gcd (x ^ 3) m ≤ Int.gcd (x ^ 2) m ^ 2

/-- the relation on the cube of the long digit (PROOF §5.1, first paragraph) -/
theorem short_relation {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ)

/-- **the short case** -/
theorem short_case {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * Tsc (b - 1) ^ 37 ≤ b - 1) : False
```

### C.16 `F12B.Long` (7 statements, 7 with `sorry`)

```lean
/-- the mixed coefficient: `gcd(c²(3a - 2c), m)` divides `V²(27U - 8V)` (PROOF §5.2, "the
difference of cubes") -/
theorem mixed_gcd {m : ℕ} {a c q U V : ℤ} (ha : (m : ℤ) ∣ q * a ^ 3 - U)
    (hc : (m : ℤ) ∣ q * c ^ 3 - V) :
    (Int.gcd (c ^ 2 * (3 * a - 2 * c)) m : ℤ) ∣ V ^ 2 * (27 * U - 8 * V)

/-- the two mixed remainders do not both vanish (CHECK-B S3) -/
theorem mixed_ne {U V : ℤ} (hU : U ≠ 0) :
    V ^ 2 * (27 * U - 8 * V) ≠ 0 ∨ U ^ 2 * (27 * V - 8 * U) ≠ 0

/-- from the four monomials to every cube coefficient (PROOF §5.2, "Since the sum of absolute
coefficients … is at most 64") -/
theorem form_relation {m : ℕ} {u v a c : ℕ} {D r₀ r₁ r₂ r₃ : ℤ} {Rb : ℕ}
    (h₀ : (m : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀) (h₁ : (m : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁)
    (h₂ : (m : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂) (h₃ : (m : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃)
    (b₀ : |r₀| ≤ Rb) (b₁ : |r₁| ≤ Rb) (b₂ : |r₂| ≤ Rb) (b₃ : |r₃| ≤ Rb) (k : ℕ) :
    ∃ E : ℤ, |E| ≤ 64 * Rb ∧ (m : ℤ) ∣ D * X3 u v a c k - E

/-- both runs long: `gcd(a³, m), gcd(c³, m) ≤ 4 T^74` and neither `a²` nor `c²` vanishes mod `m` -/
theorem long_gcd {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2

/-- both runs long: the two end relations with a common multiplier (PROOF §5.2, first display) -/
theorem long_ends {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 530 ∧ U ≠ 0 ∧ |U| ≤ Tsc (b - 1) ^ 454 ∧
      V ≠ 0 ∧ |V| ≤ Tsc (b - 1) ^ 454 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V

/-- both runs long: one multiplier for the four monomials (PROOF §5.2, `Lift.allFour` and the
ledger) -/
theorem long_common {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ Tsc (b - 1) ^ 4624 ∧
      |r₀| ≤ Tsc (b - 1) ^ 4550 ∧ |r₁| ≤ Tsc (b - 1) ^ 4550 ∧
      |r₂| ≤ Tsc (b - 1) ^ 4550 ∧ |r₃| ≤ Tsc (b - 1) ^ 4550 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃

/-- **the long case** -/
theorem long_case {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) : False
```

### C.17 `F12B.Main` (6 statements, 0 with `sorry`)

```lean
/-- the bridge, first half: a number with the two-run digit list has the two-run value and length -/
theorem twoRun_of_digits {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : TwoRun b n u v a c
  -- proved in the scratch package

/-- the bridge, second half: niceness as it is used -/
theorem niceDig_of_nice {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n) : NiceDig b n
  -- proved in the scratch package

/-- **Theorem T**: no number with the value and the length of a two-run number has `b` pairwise
different digits in its square and cube together, for a base that is `Big` (in particular for
`b ≥ 10^(10^9) + 1`). -/
theorem core {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False
  -- proved in the scratch package

/-- the base is at least 2; stated for a variable exponent so that the numeral is never touched -/
theorem two_le_of_pow (e : ℕ) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : 2 ≤ b
  -- proved in the scratch package

/-- **Conjecture 12 for every base `b ≥ 10^(10^9) + 1`.** -/
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
  -- proved in the scratch package

/-- the same in the literal shape of `Niceness.conj12`, with the extra hypothesis on `b` -/
theorem conj12_above : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69
  -- proved in the scratch package
```

