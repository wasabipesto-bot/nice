# Notes of builder I, round 9 (newest leg first)

## L10: DONE (22:38 UTC) — D3 `two_shift` (`R9D3Shift`), `progs_ok`/`progs_all` (`R9D3Progs`)

**No change to any frozen statement** (`two_shift` checked verbatim against the sketch by script). No open
hypothesis. Axioms (`R9CheckL10`, exit 0, 5.3 s): `two_shift`, `progs_ok`, `progs_all` each
`[propext, Classical.choice, Quot.sound]`; no `Lean.ofReduceBool`.

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| R9D3Master (private copies, see below) | 281 | ba34a19709d8de83 | 0 | 31.5 s | 6,675 MB |
| R9D3Shift (`two_shift`) | 603 | 402c8aa2ed334b3e | 0 | 66.6 s | 6,759 MB |
| R9CheckL10 | 6 | f189585090cc91c4 | 0 | 5.3 s | 6,561 MB |

Deviation (not a statement change): `R9D3Master` holds private copies (rule 3) of round 6's `SideOK`,
`lift_bound`, `window_trim`, `master_gen` with 16·10⁶ → 10⁹ and without `master_gen`'s unused `hA : Adm m`
(names `l10_SideOK9`, `l10_lift_bound`, `l10_window_trim`, `l10_master_gen9`, namespace `F12S.R6`). Round 6's
originals could not be used: `Adm m` is not available for general m, and `SideOK` at 16·10⁶ is not implied by
`Prog62.OK` (whose plateau is at 10⁹). `two_shift` sets `maxHeartbeats 10⁶` (one theorem).
Exported helpers (`F12S.R9`): `l10_arith`, `l10_HR`, `l10_off_dvd`, `l10_rN_dvd`, `l10_coef_compl`,
`l10_sqrtT_mono`, `l10_sideOK`, `l10_sqrt_four`, `l10_mode_bound`.
Side conditions checked against TL §4: Q ∣ H (so Q ≤ 8), u = QZ³ with |u| = 8Q, R x² ≡ 1, m ∣ H(4R − 1);
off-line m ∣ r·X·(4i+j) with X = H (Q = 1) or H² (Q > 1, via Q ∣ H — TL's claim checked, it holds); α > 0 and
ρ < 1/20 are derived from `Prog62.OK` (its cost field forces p < 4w); ⌈4(w + h)⌉ = 1.

### Earlier state of L10 (kept for the record)

### `progs_ok` / `progs_all`: DONE (namespace `F12S.R9.P62`)
`progs62 : List Prog62` (the eight tests of TL §4, decoded from `progs62c`), `progs_ok : ∀ t ∈ progs62, t.OK`,
`progs_all : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs62, t.Q = Q` (file `R9D3Progs`). For L12: use `progs62`,
`F12S.R9.P62.progs_ok`, `F12S.R9.P62.progs_all`.

Chain: `R9D3Check` (Mathlib-free checker `checkProg62`, imports `R8SCheck` only: round 8's tables `Tab55`,
`normU`, `normU1`, sq55); `gen/genprog62.py` (ours; run on eventeo in `~/research/f12s-r6/r9I-gen/`, 2 s; its
coefficient code is round 8's gen55.py unchanged) writes `R9D3Data` (4 tables, 8 rows, `progs62c`),
`R9D3Tab_0…3` (`tab55OK` by `decide +kernel`), `R9D3Rows` (`checkProg62` of all eight by `decide +kernel`);
`R9D3CheckSound` (`prog62_ok_of_check`: check ⇒ `(decode62 r).OK`); `R9D3Progs`.
Constants in the checker: √M ≥ 31622, √8 ≤ 2.8285, sQ = ⌈√(M/Q)⌉ certificate `Q·sQ² ≥ M`.
Probe (exact rationals, generator output): plateau margins ≈ 1.0e-5 for all Q; cost .022961 < .029496 (Q = 1),
≤ .027370 < .042996 (Q = 2…8), as TL's table.

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| R9D3Check | 92 | 4cf881aa25b0ee99 | 0 | 0.5 s | 473 MB |
| R9D3Data | 155 | 50fd5aca74b10d9d | 0 | 10.2 s | 799 MB |
| R9D3Tab_0…3 | 13 each | 02bf00f8…, 8062a2d4…, 873bfc37…, 35975aef… | 0 | 2.6–4.1 s | ≤ 773 MB |
| R9D3Rows | 13 | b071b3caf64db4b4 | 0 | 4.4 s | 773 MB |
| R9D3CheckSound | 246 | a3708924e0a7d873 | 0 | 36.7 s | ≈ 6.6 GB |
| R9D3Progs | 49 | 12c43a80cd95c2ff | 0 | 5.0 s | 6,564 MB |

### D3 `two_shift`: plan (no change to the frozen statement expected)
Round 6's `master_gen` (R6Line) is exactly the vanishing + Fourier step, but it carries an unused hypothesis
`Adm m` and its `SideOK` has M = 16·10⁶ (Prog62.OK's plateau is at M = 10⁹ and does not imply it). So a private
copy `l10_master_gen9` (no `Adm`, M = 10⁹, `l10_SideOK9`) goes into `R9D3Shift`, with private copies of
`lift_bound`/`window_trim` at 10⁹. SideOK9 for `P = (w, h, 1 − p, c₀, ρ/Q)` follows from `Prog62.OK` (α > 0 and
ρ < 1/20 are derived: the cost field forces p < 4w < .4). Then projection on (1, −4) (`line_hasSum`,
`proj_lower`, ⌈4(w+h)⌉ = 1), off-line modes: m | r·X·(4i+j) with X = H (Q = 1) or H² (Q | H), r ≤ m/Q.

## L4: DONE (20:57 UTC, from date -u) — `R9C2Alg.lean`: C2 `elim9`, C3 `zero9`, C4 `recover`, C7 `u0_coprime`, D1 `lemmaT`

**No change to any frozen statement** (all five checked verbatim against `sketch/round9/R9Layer.lean` by script).
No hypothesis open; imports `R9Defs` only (not `Windows`: Lemma T is proved directly from `JGe`/`KGe`/`LowOK`/`HighOK`).

| file | lines | sha256 | compile (UTC) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| src/R9C2Alg.lean | 313 | 202cfc6bcbe15ea93f9c761b52a4370d71785839a3e2c1c04af8f1e0acff5d4d | 20:56:43–20:56:59 | 0 | 16.6 s | 6,636 MB |
| src/R9CheckL4.lean (axioms) | 7 | 7990d0771efe1c9fc55a4ee326c27e87ed4ec0b6f819e7927c02038e25b7bdfc | 20:57:18–20:57:24 | 0 | 5.6 s | 6,518 MB |

Axioms of all five: `[propext, Classical.choice, Quot.sound]`. No `sorry`/`admit`/`native_decide`. Two earlier
compiles of R9C2Alg (20:55, 20:56) exited 1 (cast `↑1` after `interval_cases`, nlinarith hints); fixed.

**Tests before proving** (`gen/l4_tests.py`, ivory, niced, < 1 min, 0 failures): `zero9` exhaustively for
L ≤ 5, |n| ≤ 40, |y| ≤ 12, |t| ≤ 300 (only L ≤ 2 instances violate nothing; L = 4 counterexamples as the design
says); `elim9`, `recover` 200,000 random instances (incl. r = 0, y = 0); `u0_coprime` 100,000 random (incl. L + nR = 0);
Lemma T's digit facts for every m in 9..400.

Side conditions against the texts: `elim9` = TL (9) (pure algebra, identity r·y²(Lx²+n)(L²x⁴−Lx²n+n²) +
rL³(t−yx³)(t+yx³)); `zero9` = TL "Zero in (9)" (proof: n < 0; L = 1: k·(ky)² = t² so k is a square (via ℚ,
`Rat.isSquare_intCast_iff`); L = 2: 2k·(ky)² = (4t)² makes 2k a square, so k even, against gcd(2, n) = 1);
`recover` = TL `recover` (x²(x−Z) = (x³−Z³) − Z(x²−Z²), cancel the unit x²; r = 0 or y = 0 trivial);
`u0_coprime`: `Int.gcd_div_gcd_div_gcd` + `Int.gcd_emod`; `lemmaT` = XII15 Lemma T at m ≥ 71 (bar ≥ 8):
x = 1: low digit 0 of y and z both 1 (mod b), high square digit 2 = cube digit 3 = 1; x = m − 1: low y ≡ 4 + 4b
(mod b²) so digits 0, 1 both 4 (J ≤ 1, as the text), high square digit 1 = cube digit 1 = m − 2.

Exported helpers (prefix `l4_`): `l4_isSquare_of_mul_sq`, `l4_not_nodup_append`, `l4_bar`, `l4_J1`, `l4_K1`,
`l4_Jm`, `l4_Km`.

## L0: DONE (20:46 UTC, from date -u)

Shared definitions and layer-I copies, compiled into `~/research/f12s-r6/build/` (eventeo) through the lock.
Before copying: checked in one call that none of `LayerSin`, `Base`, `C62Check`, `Row62`, `R9Defs` existed in
`build/` or `src/` there (none did). No change to any file: all five are byte-identical copies
(R9Defs = `sketch/round9/R9Defs.lean`; the four layer-I files = `sketch/layerI/`, and also identical to
`~/research/f12s-layeri/src/` on eventeo). Same leanpath.txt in both directories.

| file | lines | sha256 | compile (UTC) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| LayerSin.lean | 186 | 6dc6ae9b91797d5d92a438077f0df094d40595fcfdf8ffd18b41ca8f23102cad | 20:42:26–20:42:53 | 0 | 26.5 s | 6,589 MB |
| Base.lean | 158 | c421ff9b5bc0bf65838f574d56987b2a8d9d4c9b3a37397d15343f5d057ce2d1 | 20:43:27–20:43:37 | 0 | 9.8 s | 6,550 MB |
| C62Check.lean | 84 | 4f34848e3a81961948f68287cb389548bc9fc7b280f0a146a9cf435efa9fb3aa | 20:43:58–20:44:05 | 0 | 6.6 s | 6,519 MB |
| Row62.lean | 570 | 42bbb85b9718cea3ce7dcdff6deab0ebdb586b76406da25b8df4951ef382c920 | 20:44:26–20:45:41 | 0 | 75.1 s | 8,025 MB |
| R9Defs.lean | 178 | 1f2105c42ff0726c6bbdaebc41c5b7f45c0aea9e654f43ad5dcd40cd74ab6411 | 20:46:43–20:46:49 | 0 | 6.4 s | 6,555 MB |

Logs: only deprecation warnings (`if_neg`, `if_pos`, `push_neg`), no error. R9Defs has no theorem; its one
"sorry" is in the header comment. Imports available to every leg: `R9Defs` (brings `R8Defs`, `R8SDefs`, `Row62`).
