# Notes of builder 4 (cubes and assembly), round 12

## State

(10:14 UTC) Second assignment started 09:20 UTC. L24 (V3) DONE at 10:13. Next: L23 (V2). Nothing of mine
running.

## L24 `R12V3Hit` (V3 `arc_hit`): DONE

- Modules: `src/R12V3Lem.lean` (579 lines, sha256 9580dbc9…, compile 18.9 s), `src/R12V3Hit.lean` (463 lines,
  sha256 38a3e6a1…, 35.7 s), check file `src/R12CheckL24.lean` (20 lines, d316e7d1…, 4.3 s). Same bytes on
  eventeo. Exit 0, no warning of mine beyond two unused-tactic linter notes in `R12V3Lem`.
- `#print axioms F12S.R12.arc_hit`: `[propext, Classical.choice, Quot.sound]`. The `example` of the check file is
  the sketch's statement (`R12Ends.lean` 117–122) verbatim; token comparison by script: identical.
- Imports: `R12Defs` only (with it `Lumen.Address`, `Labels`, `Windows`). `lemmaA` is not used: the labels are
  computed from `digit` directly (`v3_digit`, `v3_sq`, `v3_cube_hit`).
- Route (ND §5 as outlined below): `m = 294912·T = 3qn`, `n = 96qρ₄T`, `q²ρ₄ = 1024`; `x² = m·B + s`,
  `s = n·[Y]_{3q} + g`; phase `= z + D(k) + ε(k)` with `D` an integer (`v3_D`), `192 ∣ D`, and
  `D(j) − D(0) − Ψ(j) ≡ 0 (mod m)` (`v3_D_step`, checked by `ring` per `q` and `λ`). The walk is the text's
  (`k = κm + k₀ + 2λR + jλR`) but its length is not `⌊2√m/R⌋`: the first `j` with `σΨ(j) ≥ τ` (`v3_ivt`), whose
  size `R(j+3) ≤ m/(4000R)` follows from `σΨ(j) ≥ (R²/2)j²` (`v3_walk_bounds`, `v3_jbound`). Hit within `m/500`
  of the midpoint (the text: `.001`); margins `.003`. Lift: address `a = a₁ + β/g`, `a₁ = p₁ − λ`,
  `p₁ ∈ [2, 49]`, `p₁ ≡ p₀ (mod 48)` (`v3_lift`).
- Helpers (prefix `v3_`): `v3_al`, `v3_b0`, `v3_off`, `v3_cut`, `v3_z`, `v3_dl`, `v3_p0`, `v3_start`, `v3_lo`,
  `v3_hi` (the fields of `arcLen`, `v3_arcLen` by `rfl`), `v3_cert`, `v3_digit`, `v3_floor`, `v3_al_eq`,
  `v3_b0_eq`, `v3_square_data`, `v3_ph`, `v3_phase_eq`, `v3_split`, `v3_D`, `v3_D_eq`, `v3_Psi`, `v3_Q`,
  `v3_D_step`, `v3_D_dvd`, `v3_sq`, `v3_ivt`, `v3_walk_bounds`, `v3_jbound`, `v3_cube_hit`, `v3_lift`, `v3_sq4`,
  `v3_u_bound`, `v3_eps_bound`, `v3_cube_carry`, `v3_sq_carry`, `v3_beta_bounds`, `v3_zeta`, `v3_k_window`, `v3_E`.
- One slow compile (10:04, 362 s wall, under compile.sh's own 900 s limit): `nlinarith` inside the main proof's
  large context. Repaired by moving every nonlinear step into small lemmas.

## V3 outline against ArcOK

Read in full: ND §5 (`contrib/lumen/nine-dyadic/PROOF.md` lines 340 to 428, with §1 for the square formulas),
`R12Defs.lean` 186 to 224, the frozen V2/V3/V4 in `R12Ends.lean` 109 to 137, `Lumen/Address.lean`,
`Lumen/Windows.lean`, `Lumen/Labels.lean` (`phase`, `square_eq`, `cube_eq`), `design12-work/arc.py`, the audit's
V3 section. Notation: λ = `side`, l = 48, R = 18432, s = x² mod m, ND position p, package address a.

Each line: the item, then the step of ND §5 "Hitting the interval" (or its set-up, the "Table" paragraph and the
two displays before it, which that step quotes as "the midpoint found above") that consumes it.

- `κ16 = 0 ∨ κ16 = side`: "These are tested positions in §1": κ = 0 or λ/16 keeps the walk
  k = κm + k₀ + 2λR + jλR, 0 ≤ j ≤ J, inside the cube range of the end's window (high 2 ≤ k ≤ E − 5, low
  −E ≤ k ≤ −1, as `Window.high`/`Window.low` give it); κ = −λ/16 would put it on the wrong side. κm is a multiple
  of R (m/16 = 9·2^(i−4), R = 2^11·9), so k ≡ k₀ (mod R) along the walk.
- `k₀ < 18432`: the same window step (k > 0 at high, k < 0 at low), and "λ(k − κm) ≥ R" (at low
  λ(k − κm) = 2R + jR − k₀ > R needs k₀ < R), which gives the increments their sign; also |k − κm| ≤ 3R + 2√m,
  hence |ε(k)| < .0001.
- α and g = e²: the shape x = αm + e; g = gcd(s, m) = e² (s = m·r₀ + g); X ≡ e³ (mod gl); `3αg` in the
  increments and in ε(k).
- b₀, r₀, B: x²/m = b₀ + g/m, so B = ⌊b₀⌋ = ⌊x²/m⌋ (ND §1's B) and s = m·r₀ + g ("Indeed s = m r₀ + g"); r₀ feeds
  `cut` and `start`, B feeds `off`.
- `off`: the class of the target: N_p ≡ off + g·p (mod gl) (high B + (p − 1)g, low (p + 1)g − B − 1, since
  m·r₀ ≡ 0 (mod gl)); consumed by "the target N_p = w + c₀ − a₀ lies … in the correct class".
- `cut`: the square carry, "with carry a₀": the label is N + [N ≥ s] (low) or N + [N ≥ m − s] (high), i.e.
  N/m above r₀ + g/m or above 1 − r₀ − g/m; `cut` is that threshold up to g/m.
- z, ⌊z⌋, {z}: "F(k) = A(k) + {z} + ε(k), A(k) ≡ ⌊z⌋ (mod gl)"; ⌊z⌋ fixes the class of w = [A(k)]_m (gl | m);
  {z} gives "w + {z} + ε(k) lies in [0, m) and its digit after scaling by β is w + c₀". The z of `arcLen` is the
  text's z with κ = κ16/16, term by term.
- δ and g ∣ δ: the class condition off + g·p₀ + a₀ ≡ ⌊z⌋ + c₀ (mod gl) is "g ∣ δ and p₀ ≡ δ/g (mod 48)";
  ArcOK excludes the value −1, so g ∣ δ holds. Consumed by "in the correct class".
- p₀ = (δ/g) mod 48: the residue class of the tested ND positions p ≡ p₀ (mod 48); Lean's `/` and `%` on ℤ are
  exact and in [0, 48) here since g > 0 divides δ.
- `start`: N_p/m ≡ start + g·p/m + O(10/m) (mod 1) for p ≡ p₀ (48·r₀ ∈ ℤ, |B − α²m| ≤ 5); consumed by "lies on the
  certified square arc".
- `mv`: the wrap: the class points of the tested squares run over [start, start + .0888g] in ℝ, which may pass 1;
  mv = 1 takes the part above 1 shifted by −1 (".0888·g ≤ .3552 < 1", one shift suffices). Consumed in the lift
  (last item).
- `a₀`: the square carry bit, "with carry a₀"; bit one means N/m above `cut` (interval side [cut, 1]).
- `c₀`: the cube carry bit, "its digit after scaling by β is w + c₀"; bit one means w/m above 1 − {z}.
- `lo`, `hi` with .0888·g: the four-sided interval (with [0, 1]): [0, 1] keeps w + {z} + ε and N in [0, m); the
  a₀ side of `cut`, the c₀ side of 1 − {z}, and the tested-square arc [start, start + .0888g] − mv. The arc's
  real coverage is from start + g·p_first/m to start + g·p_last/m, p_first ≤ 49, p_last ≥ E − 3 − 47 ≥ .0888m − 51,
  a loss of < 60g/m against the inset .001.
- length > 1/100: "w/m within .001 of the midpoint" leaves > .005 − .001 = .004 to each side; the perturbations
  (ε(k) < 10⁻⁴, g/m in the carry threshold, 10/m in the coordinate, 1/m between N and w, the inset .001) leave
  > .0029, "margins … exceed .003". The walk (increments < 32R√m < .001m, one sign, span R²J(J − 1)/2 > m) needs
  i ≥ 58 (from `hi58`), not ArcOK.
- Offset p ↔ address: the package label `square m x ε a` = N + carry with N = [B + a·s]_m at high (ε = 1) and
  N = [a·s − B − 1]_m at low (ε = −1) (from `square_eq`); ND has [B + (p − 1)s]_m and [(p + 1)s − B − 1]_m. So
  **a = p − λ**: high a = p − 1, low a = p + 1. The tested positions 2 ≤ p ≤ E − 3 are exactly the addresses
  A ≤ a ≤ A + E − 5 of `Window.high` (A = 1) and `Window.low` (A = 3). The class in address terms is
  a ≡ p₀ − λ (mod 48). `start` = {r₀(p₀ − λ) + λα²} is already written in the address (r₀·a₀ form), so nothing
  in `arcLen` changes.
- Lift into the window: the target lies in [lo, hi] ⊂ [0, 1]; its lift v = N/m + mv lies in
  [start + .004 − O(1/m), start + .0888g − .004] ⊂ ℝ (mv = 1: [0, start + .0888g − 1] + 1 ⊂ [1, start + .0888g],
  as start < 1). Along p ≡ p₀ (mod 48), 2 ≤ p ≤ E − 3, N_p advances by exactly gl modulo m (48·s ≡ 48g, 48·r₀ ∈ ℤ),
  so the tested N_p are every integer of the class from N_{p_first} to N_{p_last}, and the target is one of them:
  p = p_first + 48·(((N − N_{p_first}) mod m)/(gl)), address a = p − λ ∈ [A, A + E − 5]. The cube position k is
  in [lo_k, hi_k] of the same window (first item). `Window.disjoint` then gives False.

Fields no step uses: none. Every field of `arcLen` is consumed; `B` only through `off`.

Remark for L24 (not a mismatch): the exact integer label formulas `square_eq` and `cube_eq` (`Lumen/Labels.lean`)
give both labels as integer floors, which may be simpler than `lemmaA` for V3.

Numerical test (09:14 UTC, ivory, wrapper of `TOOLS/IVORY-RULES.md`, load 0.18, one process, 30 s, no file
written: a heredoc to `python3 -I -`): nine certificates of `design12-work/arc.json` at i = 58 (both sides, e = ±1,
±2, a₀, c₀, mv set and unset, the one κ16 ≠ 0 case of that residue). For each: B = ⌊x²/m⌋ and s = m·r₀ + g; the
package square label (`square_eq`) equals ND's y_p at a = p − λ for 400 positions; N_p ≡ off + g·p (mod gl);
|N_p/m − start − g·p/m| ≤ 5/m on the class; A(k) integral, ≡ ⌊z⌋ (mod gl), |ε(k)| < 10⁻⁴; the text's walk reaches
w/m within .001 of the midpoint (steps 18,834 to 110,973 of J = 174,762); there the package cube digit
(`cube_eq` scale) equals w + c₀, the target's address a = p − λ lies in [A, A + E − 5], k in the window, and the
two labels are equal. 9 of 9.

ArcOK: sufficient
