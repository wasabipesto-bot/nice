#!/usr/bin/env python3
"""Round 14 design: writes the frozen stub modules of F12S/sketch/round14 (one module per leg, with exactly the
import list of the leg and every frozen statement with the body `sorry`).

usage: mkstubs.py outdir

A builder copies the stub of his leg to r14-work/src/ under the same name, keeps the import lines and the
statements as they are, and replaces each `sorry` by the proof (helpers go above the statement, with the leg's
prefix).  This serves the Lean package conj12s, a Lean check of the assembly of a written proof from named
hypotheses, NOT a Lean proof of conjecture 12.
"""
import os
import sys

OPEN = "open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13"
TST = "{i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}"
U = "‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖"
CINJ = """(hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X %s c₀ k / m) = digit m (Fq m X %s c₀ k' / m) → k = k')"""
M = "3 * 2 ^ i"

S = {}

S["R14A0T"] = (["R14Defs"], "A0", "TD §3: `T ≥ .04199m`", [
    ("""A0 `t41_ge` (TD §4.1, "using T ≥ .04199m"): `T = ⌊(E − 5)/2⌋ ≥ .042m − 3`. The hypothesis is sharp up to
rounding: the statement fails at `m = 299619` (`chain14.py`, B)""",
     """theorem t41_ge {m : ℕ} (hm : 300000 ≤ m) : (4199 / 100000 : ℝ) * (m : ℝ) ≤ (T41 m : ℝ)"""),
])

S["R14A2Cost"] = (["R14Defs"], "A2", "TD §4.1: the three costs", [
    ("""A2 `cost14` (TD §4.1, "the three costs"; exact rationals in `F12S/design14-work/chain14.py`, A): without
the two terms `−1/2` of the text the costs are `.49716`, `.47438`, `.49243` (the text, with them: `.476`, `.453`,
`.462`). The margin of the row `d = 1` is `.0028`: no slack may be given away. Sign conditions:
`m ≥ 3·2^23 > 0`, `T ≥ .04199·m > 0`""",
     """theorem cost14 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) {m T : ℝ} (hm : 3 * 2 ^ 23 ≤ m)
    (hT : 4199 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk14 (klst14 d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2"""),
])

S["R14A1U"] = (["R12C0Cube", "R12C4Even", "R14A0T", "R14A2Cost"], "A1", "TD §4.1: `|U| < u_k` for `r ≥ 2^k`", [
    ("""A1 `ubound_r14` (TD §4.1, "the bound `|U| < u_k` holds whenever `r ≥ 2^k`"): from round 12's `cube_bounds`
(first bound for `r ≤ T`, decreasing in `r` there; second bound and `r ≤ m/d` for `r ≥ T`). The smallest
relative margin of the squared first bound is `7.8·10⁻⁶` at `k = 14` (`chain14.py`, D)""",
     """theorem ubound_r14 %s
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst14 d ≤ k) (hk' : k ≤ klst14 d + 1) (hrk : 2 ^ k ≤ r) :
    %s < uk14 k""" % (TST, U)),
])

S["R14A1Red"] = (["R14Defs"], "A1c", "TD §4.1: the subgroups", [
    ("""A1c `sub_r14` (TD §4.1, "the frequencies with 2-part of `r` at most `2^k` are precisely the multiples of
`m/(K·2^k)`", the half that is used): outside the subgroup the denominator is at least `2^(k+1)`""",
     """theorem sub_r14 {i m d : ℕ} {Z : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 16)
    (hout : ¬ (m / (Kg14 d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r"""),
])

S["R14A4Claim"] = (["R13M5Cert", "R13A1Red", "R13A3Nest", "R14A1U", "R14A1Red"], "A4", "TD §4.1: the Claim", [
    ("""A4 `claim14` (TD §4.1, the Claim): some frequency `1 ≤ h < 2m` has `|U(h)| ≥ γ = u_{k₀}`. From round 13's
`seg_cert13` (M5), `red_exists` (A1b), `nest_sum` (A3) and A1, A1c, A2 with the subgroups
`S k = {h : m/(K·2^k) | h}`, `k₀ ≤ k ≤ last`; the body is in `R14Skel.lean` with its scalar conditions open""",
     """theorem claim14 %s
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk14 (kfst14 d) ≤ %s""" % (TST, U)),
])

S["R14A5Freq"] = (["R14A4Claim"], "A5", "TD §4.1: the frequency of the Claim", [
    ("""A5 `freq14` (TD §4.1, the table's last column): the frequency of the Claim with its reduced data
`h·d/m = N/r`: `r < 2^k₀` (`512`, `512`, `256`). From A4 and A1 at `k = kfst14 d`""",
     """theorem freq14 %s
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst14 d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk14 (kfst14 d) ≤ %s""" % (TST, U)),
])

S["R14A6Theta"] = (["R14Defs", "R12C5Odd"], "A6a", "TD §3, the inversion: the scalar step", [
    ("""A6a `theta14` (TD §3, "Inversion", the scalar step): `sin(πθ) ≥ 2θ` gives `θ ≤ .001`, then
`sin(πθ) ≥ 3.14θ`. Sign conditions: `γ ≥ .0442 > 0`, `0 < θ ≤ 1/2`, `0 ≤ R`, `T ≥ .04199·M > 0`""",
     """theorem theta14 {U θ T M R γ : ℝ} (hγ : 442 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 384) (hT : 4199 / 100000 * M ≤ T) (hM : 3 * 2 ^ 23 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4199 / 100000) * (M * θ)) ^ 2 ≤ R * √R"""),
])

INV = """(hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)"""

S["R14A6Odd"] = (["R14Defs", "R12C0Cube", "R14A0T", "R14A6Theta"], "A6", "TD (5): odd `r`", [
    ("""A6 `inv_odd14` (TD (5)): for odd `r` the frequency is `h = j·m/K`, `N = j/gcd(j, K/d)`, and `|N·Z|ₘ ≤ 83`
(`d = 1, 8`), `≤ 31` (`d = 3`). From `cube_bounds` (third bound, `θ = ‖NZ/m‖`; `t = 0` when `θ = 0`) and A6a
with `R = r ≤ 3`""",
     """theorem inv_odd14 %s
    %s
    (hr1 : 1 ≤ r) (hodd : r %% 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ %s) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kg14 d ∧ |t| ≤ Bodd14 d ∧ (m : ℤ) ∣ (Ng14 d j : ℤ) * Z - t"""
     % (TST, INV, U)),
])

S["R14A7Even"] = (["R14Defs", "R12C0Cube", "R12C4Even", "R14A0T", "R14A6Theta"], "A7", "TD §4.1: even `r`", [
    ("""A7 `inv_even14` (TD §3 and the last lines of §4.1): for even `r` (`r ≤ 384`, resp. `128`), `q = 2N < 4dr`,
`qZ = mH + t`, `H` odd, `t ≡ 2 (mod 4)`, `|t| < 6300` (`d = 1, 8`), `< 2310` (`d = 3`). From `cube_bounds` (third
bound, `θ = ‖NZ/m + 1/2‖ > 0`) and A6a with `R = r ≤ Rev14 d`""",
     """theorem inv_even14 %s
    %s
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst14 d) (heven : r %% 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ %s) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev14 d ∧ Odd H ∧ t %% 4 = 2 ∧ |t| < Beven14 d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t""" % (TST, INV, U)),
])

REL = """(hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)"""

S["R14R1Int"] = (["R12R1Int", "R14Defs"], "R1", "TD §2: the integer reflection test", [
    ("""R1 `refl_int41` (TD §2, the integer test): round 12's `refl_int` for `m = 3·2^i` with `D = 12, 3, 2`
(`m = 4·d·D·2^k` with `k = i − 4, i − 5, i − 3`; its proof uses the exponent only through this and `m ≥ 10`).
Stated for every `i ≥ 5`, any linear coefficient `c₁` with `d | c₁` and `η = ±1`: round 15 uses it too.
`hsize` is `7.1·d·|t|·q·D² ≤ m`, `hroom` is `M/4 + 4qD ≤ E − 6`""",
     """theorem refl_int41 {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 3 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 3) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    %s
    %s
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint14 d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint14 d) + 4 * q * Dint14 d + 6 ≤ E41 m) : False""" % (CINJ % ("c₁ η", "c₁ η"), REL)),
])

S["R14R2Three"] = (["R14R1Int", "R13R2Three"], "R2", "TD §4.2: three centres", [
    ("""R2 `three_centres14` (TD §4.2, "At d = 1, 8"): three centres `z`, `z + P`, `z + 2P` (`P = m/(4dD)`) with
their pairs at `±qD`; without a collision the second difference of the three left phases is within `2ε` of an
integer, `ε = 2·b·d·D·|t|/m²`, while `X·P²/m = Z·m/(16dD²)` has exact denominator three. `hsize` is `2ε < 1/3`;
`hroom` is `3P + 2qD ≤ E − 6`""",
     """theorem three_centres14 {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i)
    (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    %s
    %s
    (hsize : 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (4 * d * Dint14 d)) + 2 * q * Dint14 d + 6 ≤ E41 m) : False"""
     % (CINJ % ("0 1", "0 1"), REL)),
])

S["R14R3Two"] = (["R14R2Three", "R13R3Two"], "R3", "TD §4.2: two centres, TD (6)", [
    ("""R3 `two_centres14` (TD §4.2, "At d = 3", TD (6)): two centres `z`, `z + P` (`P = m/24`) with their pairs
at `±2q` (`D = 2`); without a collision `2Z = mH′ + t′`, `H′` odd, `t′ ≡ 2 (mod 4)`,
`|t′| < 16mε = 192·b·|t|/m`. `hroom` is `2P + 2qD ≤ E − 6`""",
     """theorem two_centres14 {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i)
    (hX : X = 3 * Z) (hZ : Odd Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    %s
    %s
    (hroom : 2 * (m / 24) + 4 * q + 6 ≤ E41 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' %% 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 192 * ((m : ℤ) + 1) * |t|""" % (CINJ % ("0 1", "0 1"), REL)),
])

S["R14N2Nec"] = (["R14R3Two"], "N2", "TD §4.2, assembled", [
    ("""N2 `nec_even14` (TD §4.2, assembled): the even alternative is impossible for `d = 1, 8` (R2), and for
`d = 3` it gives TD (6), which is impossible for `i ≥ 25` (R1 with `q = 2`, `D = 2`). The scalar conditions of R1,
R2, R3 at `m ≥ 3·2^23` are in `chain14.py` (F); the body is in `R14Skel.lean` with them open""",
     """theorem nec_even14 %s
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev14 d)
    (hH : Odd H) (ht : t %% 4 = 2) (htb : |t| < Beven14 d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 3 ∧ i ≤ 24 ∧ ∃ t' : ℤ, t' %% 4 = 2 ∧ |t'| < 444000 ∧ (m : ℤ) ∣ 2 * Z - t'""" % TST),
])

END = """(hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))"""

S["R14N1Rows"] = (["R12F1Rows", "R14Defs"], "N1", "TD §1: the rows for ends", [
    ("""N1 `end_rows41` (TD §1, the table of rows): an end of length `E` is a window, so `g·(E − 4) ≤ m`; since
`12·(E − 4) > m`, neither `16` nor `12` divides `g = gcd(m, x²)`, i.e. neither `4` nor `6` divides `x`. Stated
for every `i ≥ 23`: round 15 uses it too""",
     """theorem end_rows41 {i x : ℕ} (hi23 : 23 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    %s :
    ∃ d y, Row41 d x y""" % END),
    ("""N1b `end_tested14` (TD §1 for ends): an end of length `E` in the row `d` is a `Tst14` object with the end
phase (`X = x³ = d·Zrow41 d y`, constant `x³/m²`) and `gcd(m, x²) = g`""",
     """theorem end_tested14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    %s :
    ∃ (ε A lo hi : ℤ), Tst14 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi""" % END),
])

S["R14S2Ends"] = (["R13S2Ends", "R14S0Eq", "R14Defs"], "S2", "TD §4.3: the labels, the retained ends", [
    ("""S2 `ends_sound14` (TD §4.3, "Verifying the labels"): for a digit that passes `R14K.endsOK`, each end is
shorter than `E`, or it is retained and shorter than `E′`. From round 13's label statements and `s2_findHi`,
`s2_findLo`, `s2_excOK_hi`, `s2_excOK_lo` (all general in the window length) and round 12's `seg_high`,
`seg_low` at `E` and at `E′`. `8 ≤ E` is needed (the positions are `2 + · % (E − 6)`)""",
     """theorem ends_sound14 {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E41 m)
    (hEE : E41 m ≤ E41' m) (h : R14K.endsOK i m x = true) :
    (¬ KGe (m + 1) x (E41 m) ∨ (Ret14 i x 1 ∧ ¬ KGe (m + 1) x (E41' m))) ∧
      (¬ JGe (m + 1) x (E41 m) ∨ (Ret14 i x 0 ∧ ¬ JGe (m + 1) x (E41' m)))"""),
    ("""S2b `ret_prod14` (TD §4.3, the Cartesian product): a retained high end and a retained low end of one
exponent belong to the same digit (the 18 entries of `R14K.ret`; both sides occur only at `i = 25, 31, 36`)""",
     """theorem ret_prod14 {i a c : ℕ} (ha : Ret14 i a 1) (hc : Ret14 i c 0) : a = c"""),
])

S["R14S3Chk"] = (["R13S3Chk", "R14S0Eq", "R14Defs"], "S3", "TD §4.3: generating the candidates", [
    ("""S3 `chkCT_sound14` (TD §4.3, "Generating the candidates"): if `R14K.chkCT i h c T` holds, every odd `y` with
`h·y < m`, `c·y³ ≡ T (mod m)` (and `3 ∤ y` unless `h = 3`) gives a digit that passes `R14K.endsOK`. From round
13's `cube_root_unique` and `s3_twoPart`. `c < 2^16 ≤ 2^(i−1)` makes the 2-part `f` of `c` a proper divisor of
`2^i`; the lifts are `j ≤ ⌊3f/h⌋`""",
     """theorem chkCT_sound14 {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R14K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 3 * 2 ^ i)
    (hcong : c * y ^ 3 % (3 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    R14K.endsOK i (3 * 2 ^ i) (h * y) = true"""),
])

S["R14S4Loops"] = (["R14S0Eq", "R14Defs"], "S4", "TD §4.3: the three loops", [
    ("""S4 `chkT_sound14`: the loop over `τ`""",
     """theorem chkT_sound14 {i h c B fuel τ₀ : ℕ} (hchk : R14K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R14K.chkCT i h c ((3 * 2 ^ i + τ - B) % (3 * 2 ^ i)) = true"""),
    ("""S4 `chkJ_sound14`: the loop over the grid indices""",
     """theorem chkJ_sound14 {i h fuel j₀ : ℕ} (hchk : R14K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R14K.chkT i 3 (9 * j) 31 63 0 else R14K.chkT i h (j / Nat.gcd j 3) 83 167 0) = true"""),
    ("""S4 `chkU_sound14`: the loop over `u` (TD (6), `t′ = 12u − 443994`)""",
     """theorem chkU_sound14 {i fuel u₀ : ℕ} (hchk : R14K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true"""),
])

S["R14S5Fin"] = (["R14S3Chk", "R14S4Loops"], "S5", "TD §4.3: the cover", [
    ("""S5 `fin_of_runs14` (TD §4.3, the cover): the kernel runs of one exponent (TD (5) for every grid index of
the three rows, TD (6) for every `u` when `i ≤ 24`) decide every digit of the necessary list. The statement does
not depend on how the runs are cut into blocks""",
     """theorem fin_of_runs14 {i : ℕ} (hi23 : 23 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 1 (j / Nat.gcd j 3) 83 167 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 47 → R14K.chkT i 2 (j / Nat.gcd j 3) 83 167 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 3 (9 * j) 31 63 0 = true)
    (h6 : i ≤ 24 → ∀ u, u < 74000 →
      R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i) (hn : Nec14 i d (Zrow41 d y)) :
    R14K.endsOK i (3 * 2 ^ i) x = true"""),
])

S["R14Fin"] = (["R14S5Fin"], "S6", "TD §4.3: the 35 exponents (stub of the generated module)", [
    ("""S6 `fin14` (TD §4.3): the 35 exponents; from S5, S4 and the kernel-run theorems of the modules `R14Run*`.
THIS STUB stands for the generated module `R14Fin.lean` of `mkruns14.py`, which imports the 35 glue modules
`R14Glue_<i>` (each imports `R14S5Fin` and the run modules of its exponent) instead of `R14S5Fin`""",
     """theorem fin14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hi57 : i ≤ 57) (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i)
    (hn : Nec14 i d (Zrow41 d y)) : R14K.endsOK i (3 * 2 ^ i) x = true"""),
])

S["R15F9Half"] = (["R14Defs"], "round 15", "the half of round 15 (stub: its import list is set by round 15's design)", [
    ("""the final theorem of ROUND 15 (TD §§5–8): no nice two-run number in base `3·2^i + 1` for `i ≥ 58`""",
     """theorem c12_41b_R15 : Half41b"""),
])


def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    n = 0
    for name, (imports, leg, title, stmts) in S.items():
        L = ["import %s" % i for i in imports]
        L += ["", "/-!", "# Round 14, leg %s (`%s`): %s" % (leg, name, title), "",
              "FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the",
              "builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces",
              "each `sorry` by the proof without touching the statement. Written proof:",
              "`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from",
              "named hypotheses, not a Lean proof of conjecture 12.", "-/", "",
              "namespace F12S.R14", "", OPEN, ""]
        for doc, st in stmts:
            L += ["/-- %s -/" % doc, st + " := by", "  sorry", ""]
            n += 1
        L += ["end F12S.R14"]
        open(os.path.join(out, name + ".lean"), "w").write("\n".join(L) + "\n")
    print("stub modules", len(S), "frozen statements", n)


if __name__ == "__main__":
    main()
