#!/usr/bin/env python3
"""Round 15 design: write the frozen stub modules of round 15 (one per leg) into the sketch folder.

usage: mkstubs15.py SKETCHDIR

Each stub has the leg's import list (always with R15Defs: audit note N1 of round 14), a header that names the
model module of an adapted leg, and the frozen statements with a placeholder as proof.  The header does not
contain the placeholder's keyword.  Part of the tools of a Lean check of the assembly of a written proof from
named hypotheses (the package conj12s), which is NOT a Lean proof of conjecture 12.
"""
import sys
HEAD = '''{imports}

/-!
# Round 15, leg {leg} (`{mod}`): {title}

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. {model}
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14
'''
B = '3 * 2 ^ i'
END = '(hend : JGe (3 * 2 ^ i + 1) x ({E} (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x ({E} (3 * 2 ^ i)))'
TST = '{i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}\n    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi)'
SEGH = '''{i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v)'''
RELH = '''(hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t)'''
STUBS = [
 ('S1', 'R15S1Seg', ['R12S1Seg', 'R15Defs'], 'TD §1: the interior segment of `X₁`',
  'Model module: `R12S1Seg` (its `s1_form` is stated for every `m`; adapt `seg_x1` with `m = 3·2^i`, `E41`).',
  [('''/-- S1 `seg_x1_41` (TD §1 with XII8 §0 and Lemma 3: the segment of `X₁ = 3ac² − 2c³ = 27C²(3A − 2C)` at the
positions `v + 4 … v + min(u, v) − 1`, `η = −1`, linear coefficient divisible by 27). Round 12's `seg_x1` with
`m = 3·2^i` and `E41` -/''',
    'seg_x1_41', SEGH, '''∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1)''')]),
 ('S2', 'R15S2Seg', ['R12S2Seg', 'R15Defs'], 'TD §1: the interior segment of `X₇`',
  'Model module: `R12S2Seg` (its `s2_form` is stated for every `m`; adapt `seg_x7` with `m = 3·2^i`, `E41`).',
  [('''/-- S2 `seg_x7_41` (the segment of `X₇ = 3a²c − 2a³ = 27A²(3C − 2A)` at the positions
`max(2L, L + 2v) + 4 … 2L + v − 1`, `L = u + v`). Round 12's `seg_x7` with `m = 3·2^i` and `E41` -/''',
    'seg_x7_41', SEGH, '''∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀)
        (((u + v + v + max u v : ℕ) : ℤ) + 4) (((2 * (u + v) + v : ℕ) : ℤ) - 1)''')]),
 ('R2', 'R15R2Half', ['R12R2Half', 'R15Defs'], 'TD §2: the half-integer test for `d = 8`',
  'Model module: `R12R2Half` (`refl_half`; here `M = m/24`, the centre `z` with `2^(i−3) | t·z + H` and\n`L = 3(tz + H)/2^(i−3)` in the contributed `Lumen.NineDyadic.half`, `D = 9`, `τ = 8t`, `ζ = 8H`).',
  [('''/-- R2 `refl_half41` (TD §2, half-integer test for the end with `d = 8`, through `R12Half`'s `half`): odd
`q ≤ 47` and odd `|t| ≤ 200` make a cube digit repeat. End phase only (`c₁ = 0`, `η = 1`, constant `X/m²`).
Round 12's `refl_half` with `m = 3·2^i`, `q ≤ 47`, `|t| ≤ 200` -/''',
    'refl_half41', '''{i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 3 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq47 : q ≤ 47) (ht : Odd t) (ht200 : |t| ≤ 200) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)''', 'False')]),
 ('C4', 'R15C4Even', ['R12C4Even', 'R12C0Cube', 'R14R1Int', 'R14A0T', 'R15Defs'], 'TD §5, "Even r"',
  'Model module: `R12C4Even` (constants `.0012`, `700 000`, `5 500 000`, `11 000 000`; the integer test is\nround 14\'s `refl_int41`, the bound of `T` is round 14\'s `t41_ge`).',
  [('''/-- C4 `even_small41` (TD §5, "Even r"): off the grid `h = j·m/K` the cube average is below `.0012` (from
round 12's `cube_bounds`, the inversion to `2NZ = mH + t`, `|t| < 11 000 000`, `N < 2d·700 000`, and round 14's
`refl_int41`). Round 12's `even_small` with the constants of TD -/''',
    'even_small41', TST + ''' (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kg14 d) ∣ h)''', '‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ h‖ < 12 / 10000')]),
 ('C4b', 'R15C4bGrid', ['R12C4bGrid', 'R12C1Cert', 'R15C4Even', 'R15Defs'], 'TD (3) split into the grid and the rest',
  'Model module: `R12C4bGrid` (round 12\'s `seg_cert` is stated for every `m`).',
  [('''/-- C4b `grid_cert41` (TD (3) split into the grid and the rest): for some centre `k₀`,
`1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0012·(2b/T) + 8/b³`, `h_j = j·m/K` (from round 12's `seg_cert` and
C4). Round 12's `grid_cert` with `.0012` -/''',
    'grid_cert41', TST, '''∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
        2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖
      + 12 / 10000 * (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3''')]),
 ('C5', 'R15C5Odd', ['R12C5Odd', 'R12C0Cube', 'R14A0T', 'R15C4bGrid', 'R15Defs'], 'TD §5, "Odd r", first half',
  'Model module: `R12C5Odd` (constants `.009`, `47`, `200`; at most 47 grid indices, `r ≤ 3`).',
  [('''/-- C5 `odd_rel41` (TD §5, "Odd r", first half): one grid index has `|U| ≥ .009`, hence `qZ = mH + t` with
`gcd(q, H) = 1`, `1 ≤ q ≤ 47`, `|t| ≤ 200` (from C4b and round 12's `cube_bounds`). Round 12's `odd_rel` with the
constants of TD -/''',
    'odd_rel41', TST, '∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 47 ∧ |t| ≤ 200 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t')]),
 ('N1a', 'R15N1aW', ['R12N1aCore', 'R12N1aSin', 'R15Defs'], 'the numeric interface of TD (7)',
  'Model modules: `R12N1aCore`, `R12N1aSin`, `R12N1aTabA` (47 entries instead of 143; the arguments `j/24`).',
  [('''/-- N1a `w24_le` (the numeric interface of (7)): the table bounds `min(1, 2f(j/24) + 2/m₁)`, `m₁ = 3·2^58`.
Round 12's `w72_le` for the table `w24` -/''',
    'w24_le', '{j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 47)', 'min 1 (2 * Fmin ((j : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 j : ℚ) : ℝ)')]),
 ('C6', 'R15C6Seven', ['R12C6Five', 'R12C0Cube', 'R14A0T', 'R15C4bGrid', 'R15N1aW', 'R15Defs'], 'TD (7), with the rational table',
  'Model module: `R12C6Five` (constants `7.59`, `.06`, `r ≤ 3`, `q ≤ 47`, `|t| ≤ 200`).',
  [('''/-- C6 `seven41` (TD (7), with the rational table): a relation `qZ = mH + t`, `gcd(q, H) = 1`, `q ≤ 47`,
`0 < |t| ≤ 200` of a tested phase gives `.44 ≤ S7q d q |t|` (from C4b, round 12's `cube_bounds`, N1a). Round
12's `five` with the constants of TD -/''',
    'seven41', TST + ''' {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 47) (ht0 : t ≠ 0)
    (ht : |t| ≤ 200) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)''', '(44 / 100 : ℚ) ≤ S7q d q t.natAbs')]),
 ('C7', 'R15C7Pairs', ['R12C7Pairs', 'R14R1Int', 'R15C5Odd', 'R15R2Half', 'R15N1bTab', 'R15C6Seven', 'R15Defs'], 'TD §5, summary: the necessary table',
  'Model module: `R12C7Pairs` (the arithmetic of `Adm41`: `gcd(q, 3·2^i) = gcd(q, 96)`, the 2-part `gcd(q, 32)`).',
  [('''/-- C7 `pairs41` (TD §5, summary): a tested phase has a relation `qZ = mH + t`, `gcd(q, H) = 1`, with
`(q, |t|)` in the list of its row. For `d = 8` the phase must be the end phase (R2). From C5, the arithmetic of
`Adm41`, round 14's `refl_int41` (`q ≡ 2 (mod 4)`), R2 (`d = 8`, odd `q`), C6 and N1b. Round 12's `pairs` -/''',
    'pairs41', TST + '''
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2)''',
    '∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab41 d')]),
 ('K3', 'R15K3Mass', ['R12K3Mass', 'R15Defs'], 'TD §6.3: the bound `M > .003`',
  'Model module: `R12K3Mass` (its `k3_mass_gen` with `201` replaced by `3001`, i.e. `161604` by `36024004`;\nthe scalar step `R²S²/P − P²(R + S)/36024004 ≥ .003·S²R` for `P ≥ 2^20`).',
  [('''/-- K3 `mass41` (TD §6.3, the bound `M > .003`): over `P = 2^k`, `S = ⌊.04P⌋`, `R = ⌊.004P⌋`, for odd `s`
whose multiples `v₁·s`, `1 ≤ |v₁| ≤ 3000`, stay farther than `3000` from the multiples of `P`. Round 12's `mass2`
with `R = ⌊.004P⌋`, the separation `3000` and `.003` -/''',
    'mass41', '''{k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 → 3000 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ)''',
    '''(3 / 1000 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn41 (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn41 (2 ^ k)) z₀ (u₀ + h * s)''')]),
 ('K4', 'R15K4Sep', ['R12K4Sep', 'R15Defs'], 'TD §6.3: the separation for the noncube ratios',
  'Model module: `R12K4Sep` (the pairs of `NonCube41`, the step `w·y²`, the bound `3000`:\n`q²ρ₀²ν³ ≡ w³t²v₁³ (mod P)` is an equality of integers below `2^55` and fails at a prime of `t` or at `3`).',
  [('''/-- K4 `sep_noncube41` (TD §6.3, second paragraph): for a pair with `|t|/(ρ₀q)` not a rational cube,
`v₁·w·y²` stays farther than `3000` from the multiples of `P` for `1 ≤ |v₁| ≤ 3000`. Round 12's `sep_noncube`
with the step `w·y²` (`w = 3` for `d = 3`) and `3000` -/''',
    'sep_noncube41', '''{i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 3) (hy : Odd y)
    ''' + RELH + ''' (hmem : (q, t.natAbs) ∈ NonCube41 d)''',
    '''∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 →
      3000 < |v₁ * ((wrow d : ℤ) * (y : ℤ) ^ 2) - n * 2 ^ kcnt d i|''')]),
 ('K5a', 'R15K5aSetup', ['R12K5aSetup', 'R15Defs'], 'TD §6.1: the common interval of square coordinates',
  'Model modules: `R12K5aLem`, `R12K5aScal`, `R12K5aSetup`. NOT a change of constants only: round 12\'s\n`k5a_core` has `x² = g·y²` and the constants `.69`, `.0071`, `.29`, `.08` in its hypotheses; here the square step\nis `w·y²` (`x² = g·w·y²`), the end has length `E₀`, and the constants are those of TD §6.1 per row\n(`F12S/DESIGN-ROUND15.md` Part 5.3; `F12S/design15-work/chain15.py`, block E).',
  [('''/-- K5a `count_setup41` (TD §6.1 with the parities of §6.2): for an end of length `E₀` of the row `d` and a
pair of `NonCube41 d` there are the window of that end, a cube position `k₀`, a square address `p₀`, a quadratic
`U·C(j,2) + V·j + c` (`U` odd, or `V` odd and the 2-part of `U` between `4` and `1024`) and `u₀`, `z₀` such that
every solution `(j, h)`, `|j| < H₀`, `|h − (S + 1)| < S`, of `U·C(j,2) + V·j + c ≡ u₀ + h·w·y² (mod P)` whose
coordinate `u₀ + h·w·y²` lies within `R` of `z₀` modulo `P` gives a cube label equal to a square label, both
inside the window (the rounding rule (8), the choice of `k₀` and `C`, the arc (9)). Round 12's `count_setup` with
the step `w·y²`, the length `E₀` and `R = ⌊.004P⌋` -/''',
    'count_setup41', '''{i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    ''' + RELH + ''' (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d)''',
    '''∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (3 * 2 ^ i) x (E0c d (3 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) %
            ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2)) →
        lo ≤ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr41 d : ℤ) * h ∧ p₀ + (lstr41 d : ℤ) * h ≤ A + (E0c d (3 * 2 ^ i) : ℤ) - 5 ∧
        digit (3 * 2 ^ i) (phase (3 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc41 d : ℤ) * j) / ((3 * 2 ^ i : ℕ) : ℝ)) =
          square (3 * 2 ^ i) x ε (p₀ + (lstr41 d : ℤ) * h)''')]),
 ('K5', 'R15K5End', ['R12K5End', 'R15K5aSetup', 'R15K3Mass', 'R15K4Sep', 'R15Defs'], 'TD §6, conclusion',
  'Model module: `R12K5End` (round 12\'s `count2\'` and `quad2` are used as they are; the positivity is\n`(H₀/P)(S/P)·.003·√P > 1` at `P ≥ 2^55`; the step `s = w·y²` is odd).',
  [('''/-- K5 `count_end41` (TD §6, conclusion): an end of length `E₀` in the row `d` has no relation with
`(q, |t|)` in `NonCube41 d` (from K5a, round 12's `count2'` with `Bq = H₀√P` from `quad2`, K3 with K4: the count
is positive, and a solution contradicts `Window.disjoint`). Round 12's `count_end` -/''',
    'count_end41', '''{i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    ''' + RELH + ''' (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d)''', 'False')]),
 ('V1', 'R15V1Shape', ['R12V1Shape', 'R15Defs'], 'TD §7.1, first paragraph: the shapes',
  'Model module: `R12V1Shape` (`v1_mod2`, `v1_mod3`, `v1_core`; here `α = h|e|/q`, no factor three, 16 shapes).',
  [('''/-- V1 `cube_shape41` (TD §7.1, first paragraph): `|t| = q` in a row prime to three gives `x = αm + e`,
`α = h|e|/q`, in one of the 16 shapes. Round 12's `cube_shape` without the factor three -/''',
    'cube_shape41', '''{i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    ''' + RELH + ''' (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab41 d)''',
    '''∃ (h : ℕ) (e : ℤ), Shape41 q h e ∧
      (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e''')]),
 ('V2', 'R15V2Arc', ['R12V2Per', 'R15V2T58', 'R15Defs'], 'TD §7.1, "Table": the 32 certificates and their period one',
  'Model modules: `R12V2Per` (`v2_period`, `v2_step`, `v2_shape_mem`, `v2_pick`) and `R12V2Arc`; the 32 cases at\n`i = 58` are the theorems `v2_T58p`, `v2_T58n` of the generated module `R15V2T58` (with `v2_P58p`, `v2_P58n`,\n`v2_shape_dec41`); the period is ONE (`ArcOK41` at `3·2^(i+1)` equals `ArcOK41` at `3·2^i`: `g·l⁴ | m`).',
  [('''/-- V2 `arc_all41` (TD §7.1, "Table"): every shape has a certificate on both sides, for every `i ≥ 58` (the
32 cases at `i = 58` by evaluation, and the period one of `ArcOK41` in `i`). Round 12's `arc_all` -/''',
    'arc_all41', '{i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape41 q h e) (hside : side = 1 ∨ side = -1)',
    '∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv')]),
 ('V3', 'R15V3Hit', ['R12V3Hit', 'R15Defs'], 'TD §7.1, "Hitting the interval"',
  'Model modules: `R12V3Lem`, `R12V3Hit` (here `l = 8`, `R = 512`, `α = h|e|/q`, `κ = 0`, the width `.084`,\n`J = ⌊2√m/R⌋`, increments below `32R√m < .001m`).',
  [('''/-- V3 `arc_hit41` (TD §7.1, "Hitting the interval"): a certificate on a side excludes an end of length `E`
of `x = αm + e` on that side (a tested cube label equals a tested square label). Round 12's `arc_hit` -/''',
    'arc_hit41', '''{i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape41 q h e)
    (hx : (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i) (hok : ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))))''', 'False')]),
 ('W0', 'R15W0Digits', ['R12V1Shape', 'R15Defs'], 'TD §7.2: the digits of the rational cube in the third row',
  'NEW (no model module; `R12V1Shape`\'s `v1_mod2` is the cube-root step modulo a power of two):\n`9y³ = mH ± 9` gives `2^i | y³ ∓ 1`, so `y ≡ ±1 (mod 2^i)` and `y ∈ {1, 2^i − 1}`.',
  [('''/-- W0 `cube3_digits41` (TD §7.2, first sentences): in the third row the relation with `q = 1`, `|t| = 9`
leaves the digits `3` and `m − 3`. NEW in round 15 -/''',
    'cube3_digits41', '''{i x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i) (hrel : (q : ℤ) * Zrow41 3 y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hq : q = 1)
    (ht : t.natAbs = 9)''', 'x = 3 ∨ x = 3 * 2 ^ i - 3')]),
 ('W1', 'R15W1Three', ['R15Defs'], 'TD §7.2: the digit 3',
  'NEW (no model module): `Lumen.Address.high`/`low` give the window of the end; its field `disjoint` is\ncontradicted by the labels `27` (high: cube position `k = 2`, square address `3`) and `81` (low: `k = −2`, address `9`).',
  [('''/-- W1 `three_end41` (TD §7.2, "For x = 3 the low labels D(−2) = y₈ = 81 and high labels D(2) = y₄ = 27 give
collisions"): the digit `3` has no end of length `E ≥ 11`, for every `m ≥ 100`. NEW in round 15 -/''',
    'three_end41', '{m E : ℕ} (hm : 100 ≤ m) (hE : 11 ≤ E)', '¬ KGe (m + 1) 3 E ∧ ¬ JGe (m + 1) 3 E')]),
 ('W2', 'R15W2MThree', ['R15Defs'], 'TD §7.2: the digit m − 3',
  'NEW (no model module): the explicit labels of TD §7.2, second and third paragraphs\n(`F12S/DESIGN-ROUND15.md` Part 5.2 gives the route in the package\'s addresses; `new15.py`, block W2).',
  [('''/-- W2 `mthree_end41` (TD §7.2, "At x = m − 3 …"): the digit `m − 3` has no end of length `E`: for
`W = hm + P(±j)` with `m/4 ≤ W ≤ m/2` the cube label at `k = ±j` is `W`, and so is the square label at the
address `(W + 6)/9` (high) or `(W − 6)/9` (low). NEW in round 15 -/''',
    'mthree_end41', '{i : ℕ} (hi58 : 58 ≤ i)',
    '''¬ KGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) ∧
      ¬ JGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i))''')]),
 ('F1b', 'R15F1Tested', ['R12F1Rows', 'R12G1Seg', 'R14N1Rows', 'R15Defs'], 'TD §1 for ends: an end is a tested phase',
  'Model module: `R12F1Rows` (`end_tested`; round 12\'s `phase_Fq`, `seg_high`, `seg_low` are stated for every `m`).',
  [('''/-- F1b `end_tested41` (TD §1 for ends): an end of length `E` in the row `d` is a `Tested41` object with the
end phase (`X = x³ = d·Zrow41 d y`, `c₁ = 0`, `η = 1`, constant `x³/m²`). Round 12's `end_tested` -/''',
    'end_tested41', '''{i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    ''' + END.format(E='E41'),
    '''∃ (ε A lo hi : ℤ), Tested41 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi''')]),
]
def main():
    dst = sys.argv[1]
    for leg, mod, imps, title, model, thms in STUBS:
        out = HEAD.format(imports='\n'.join('import ' + m for m in imps), leg=leg, mod=mod, title=title, model=model)
        for doc, name, binders, concl in thms:
            out += '\n%s\ntheorem %s %s :\n    %s := by\n  sorry\n' % (doc, name, binders, concl)
        out += '\nend F12S.R15\n'
        assert out.count('sorry') == len(thms), mod
        assert 'import R15Defs' in out
        open('%s/%s.lean' % (dst, mod), 'w', encoding='utf-8').write(out)
    print('stub modules', len(STUBS), 'statements', sum(len(s[5]) for s in STUBS))
    open('%s/../../design15-work/stubs15.txt' % dst, 'w').write(''.join('%s %s %s\n' % (s[0], s[1], ' '.join(t[1] for t in s[5])) for s in STUBS))
main()
