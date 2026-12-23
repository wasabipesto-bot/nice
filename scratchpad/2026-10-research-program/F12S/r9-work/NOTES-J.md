# NOTES-J (builder J, round 9)

## L12 `R9D4Small`, `R9E1Final` (D4, E1) — DONE against explicit hypotheses (21:52 UTC); `R9E1Ledger` NOT STARTED

**No change to a frozen statement.** Text checks before proving: D4's ±1 branch needs, for 2 ≤ H ≤ 24, the form
x = Z + aN with N = gcd(m, x − Z), a = (x − Z)/N: 1 ≤ a < H holds because x − Z ∉ {0, m} when H ≥ 2 (else
gcd = m, H = 1), gcd(a, H) = 1 by `Int.gcd_div_gcd_div_gcd`, size 2048·578² = 684,204,032 ≤ 10⁹ ≤ m; H = 1 gives
x ∈ {1, m − 1} (Lemma T, m ≥ 71); H = 0 is impossible. E1: the chain of design §2.4 closes with the ledger's
fields as frozen (1 ≤ r from C7 makes the cap ≥ 1, so the direction is found by `find?` and lies in `dirs`).

| file | lines | sha256 | compile (UTC, in lock) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| `src/R9D4Small.lean` | 119 | `1736ed69ce829e41ba9f5172f375f5daf93917b290bc744c197e60f37d9f7ded` | 21:46:32–21:46:48 | 0 | 15.6 s | 6,584 MB |
| `src/R9E1Final.lean` | 77 | `43c421e9810c42f6da98eff37d94dacc6e69fc2c918770b35f6aa7af5c1913f7` | 21:49:26–21:49:43 | 0 | 17.5 s | 6,554 MB |
| `src/R9CheckL12.lean` | 49 | `1d036596b7d4b634e80409e2f54c9f328d61771696de77e2e1a18a652e8072fa` | 21:52:05–21:52:10 | 0 | 4.9 s | 6,537 MB |

Axioms of `l12_unit_case`, `l12_small4_not_long`, `l12_c12_62_of_ledger`: `[propext, Classical.choice, Quot.sound]`.
No `sorry`. Compiled suppliers used: `lemmaT`, `u0_coprime` (L4, `R9C2Alg`), `unit_arcs` (L5), `Case62` (layer I).

**Open hypotheses (rule 3), each a `def … : Prop` equal to the frozen type of `R9Layer`:**
- `l12_TwoShift` = D3 `two_shift` — leg L10 (builder I);
- `l12_ShortLine` = B4 `short_line` — leg L8 (builder B);
- `l12_PhaseMain` = C6 `phase_main` — leg L11 (builder A/L, after L1).
`R9CheckL12.lean` proves, from the frozen binders copied verbatim as hypotheses, both frozen types (D4 and E1)
by the one-liners below, so the last step is mechanical:
- `theorem small4_not_long … := l12_small4_not_long (@fun progs hok hall => @two_shift progs hok hall) hok hall hm hx1 hxm hco hS`
- `theorem c12_62_of_ledger … (hL) : Field62 := l12_c12_62_of_ledger (@fun progs hok hall => @two_shift progs hok hall) (@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl) (@fun m x hm hx1 hxm hco hL hS => @phase_main m x hm hx1 hxm hco hL hS) hL`
(Implicit binders in the middle need the `@fun` form; plain `fun` binds the wrong argument — tested.)

`R9E1Ledger` (the decide fields `first`, `link`, `nonempty`, `cover`, `final_dirs`, `progs_all` on the generated
lists) is not started: it needs the generated rounds (L9), cases (L6) and progression rows (L10), none handed in.

Lock note: compiles of the check file waited up to ~9 min on the lock (other legs); once my local ssh timeout
expired while the job was still queued remotely; it then ran (5.5 s) and exited; nothing duplicated.


## L5 `R9D2Arcs` (D2 `unit_arcs`, C12.60) — DONE (21:17 UTC, `date -u` in the compile call)

**No change to the frozen statement.** `F12S.R9.unit_arcs` is proved with exactly the type of
`sketch/round9/R9Layer.lean` (checked by an `example` in `R9CheckL5.lean`).

| file | lines | sha256 | compile (UTC, in lock) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| `src/R9D2Arcs.lean` | 997 | `b93acd05ddd9fa542837bfb63344174cfc1671da0d674fe45b039e4bc1be9f82` | 21:16:37–21:17:26 | 0 | 49.7 s | 6,945 MB |
| `src/R9CheckL5.lean` | 11 | `e79752da35cf9829eeb51f16b30f7f49d296586dbf35fdaa163907ca5f230651` | 21:17:57–21:18:02 | 0 | 5.2 s | 6,515 MB |

Axioms (`#print axioms`): `unit_arcs`, `l5_select`, `l5_period`: `[propext, Classical.choice, Quot.sound]`.
No `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`. No warnings.
`build/R9D2Arcs.olean` is in the shared build on eventeo. Imports: `Arc` only (no `R9Defs`).

Exported helpers (all `F12S.R9.l5_*`): port of `Arcs.lean` (`l5_fits`, `l5_fits_iff`, `l5_shared`, `l5_orbit`,
`l5_tri`, `l5_index`, `l5_cut`, `l5_loc`, `l5_twice`, `l5_shift`, `l5_select`, `l5_phase`, `l5_period`);
`l5_ivt`, `l5_hit` (a walk from 0 past M with steps ≤ S meets every residue window of width S);
`l5_fract_div`, `l5_tri_real`; `l5_collide` (XII15 Lemma A + Window at g = 1, integer form);
`l5_T_eq` (`F − εx²/m = J₀ + τ + σ`, ×m²), `l5_addr_eq` (equation (2), ×60Wm³); `l5_sweep` ((3) via `period`);
`l5_kappa` (step constant bounds); `l5_sizes` (n = ⌊√(2m)⌋/W + 2: W²C(n) ≥ m and the 1/30 budget);
`l5_c_even`, `l5_u` (the even representative u); `l5_final` (placement inequalities); `l5_core`.

How the proof follows the text: a long end gives `Window` (high: ε = 1, A = 1, k ∈ [2, E−5]; low: ε = −1, A = 3,
k ∈ [−E, −1]); §1 builds c, B, ψ, e, X = x³, s = 1 + cN, an even u with h | us + c, R = 1 + uN (R·x² ≡ 1);
§2 `l5_select` gives k and i with a 1/30 interval; k₀ is its representative in [2, W+1] / [−W, −1]; §3 sweeps
k = k₀ + εWλ, λ ≤ n, and `l5_hit` (units 60Wm³) lands z′ in the interval shortened by (K + 12)/m, K = W(n+1)+1;
then `l5_final` gives 1/m ≤ z′ ≤ 1 − 1/m, 0 < z′ + t < 1 and the address (Rj mod m) ∈ [7, m/10 − 7], and
`l5_collide` contradicts the window. The two algebraic identities and the sweep congruence were checked
numerically (random instances, Python, on ivory, < 1 s) before the Lean proofs.

Deviation from the text (none mathematical): the text's n = ⌈√(2m)/W⌉ + 1 and K* = √(2m) + 3W + 1 are replaced by
the integers n = ⌊⌊√(2m)⌋/W⌋ + 2 and K = W(n + 1) + 1 ≤ ⌊√(2m)⌋ + 3W + 1; the same inequalities (W²C(n) ≥ m and
30(W²(n+2) + 2(K+12)) ≤ m) are proved from m ≥ 2048(W+2)².

### Earlier log of L5 (kept)
## L5 `R9D2Arcs` (D2 `unit_arcs`, C12.60) — IN PROGRESS (started 2026-12-23 ~20:45 UTC)

Frozen statement checked against `contrib/lumen/unit-arcs/NOTES.md` (Theorem and §§1–3): hypotheses match the
text one for one (h ≥ 2, m = hN ≥ 2048(h²+2)², 1 ≤ a < h, gcd(a,h)=1, Z = ±1, x = Z + aN, gcd(x,m)=1; x < m given).
Degenerate instances: h = 2 gives m ≥ 73,728 (so `bar m ≥ 8`, both windows of `Windows` apply, `Arc.long` needs
m > 440); N ≥ 2048·36/h > 2, so x = Z + aN ≥ N − 1 ≥ 1 (x = 0 impossible); a = 1, Z = −1: x = N − 1 fine. No
vacuous hypothesis found. No change to the statement so far.

Imports: only `Arc` (shared `build/Arc.olean`, which brings `Windows`, `Labels`, `Address`). Contributed
declarations USED from compiled modules: `Lumen.Address.lemmaA` (build/Address.olean), `Lumen.Address.Window`,
`Lumen.Address.high`, `Lumen.Address.low` (build/Windows.olean), `Lumen.Address.phase`, `Lumen.Address.shifted`
(Labels/Address). NOT compiled anywhere in build/: the contributed `Arcs.lean` (`Lumen.UnitArcs`): ported verbatim
into R9D2Arcs.lean as `l5_fits`, `l5_fits_iff`, `l5_shared`, `l5_orbit`, `l5_tri`, `l5_index`, `l5_cut`, `l5_loc`,
`l5_twice`, `l5_shift`, `l5_select`, `l5_phase`, `l5_period` (proofs unchanged up to names). R9Defs is not imported
(the statement needs only `F12S.Long`).

Plan (helpers `l5_*`): `l5_hit` (discrete sweep), `l5_collide` (Lemma A + window, integer form), `l5_T_eq` and
`l5_addr_eq` (the text's §1 identities, checked numerically first), `l5_sweep` (§3 (3) via `l5_period`),
`l5_kappa`, `l5_sizes`, `l5_c_even`, `l5_u`, `l5_final` (placement inequalities), `l5_core`, `unit_arcs`.
Compiled so far (20:53 UTC): port + `l5_ivt`, `l5_hit`, `l5_fract_div`, `l5_tri_real`, `l5_collide` (exit 0).

SLIP (logged 21:12 UTC): my compile of the full file at 21:06 UTC ran over two minutes under the lock
(cause: `nlinarith`/`linarith` over the whole ~80-hypothesis context of `l5_core`); my local ssh timeout fired
at 300 s and I killed my own lean process by PID (78488) at 21:11 UTC. Fix: every arithmetic call in `l5_core`
is now `linarith only [...]`, and my declarations run under `maxHeartbeats 400000`.
