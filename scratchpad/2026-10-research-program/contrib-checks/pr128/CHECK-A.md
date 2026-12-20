# PR 128 (`contrib/lumen/square-address/`, issue 127): referee A

Working copy `cf0fa5f`. Working files: `contrib-checks/pr128/A/` (FIRST.md, build1.sh, CheckPR128.lean, logs/,
the two sha lists of the package sources); on eventeo `~/research/contrib-check-pr128-a/` (src/, build/, logs/).
Compiles ran 2026-12-20 14:19:53–14:24:02 UTC.

## Verdict

**PROVED IN LEAN, WITH REMARKS.** The four files (`Address`, `Labels`, `Windows`, `Arc`) compile on eventeo,
unmodified, with warnings as errors, against the FULL package `F12S/conj12s/` (a copy of the complete
`build-all.sh` build of 05:01 UTC, status 0, whose sources are byte-identical to the program directory's: 67 files,
sha256 lists in `A/`), every exit code 0. They do not import `LEANC/weyl-top/`. Every theorem depends only on
`propext`, `Classical.choice`, `Quot.sound`. The statements are XII15 Lemma A (stronger), Corollary A (stronger),
Lemma B (a)–(d) (exact, except that `long` states the cube window only up to existence), on the package's own
`F12S.Long`, `JGe`, `KGe`, `LowOK`, `HighOK`, `fracDig`, `Niceness.dig`. The remarks concern use, not correctness:
`Window.forbidden` alone does NOT give test (1) of the chain; `lemmaA` with `Window.disjoint` does, and I derived it
in Lean (below).

## Scan

All four files read in full. Search for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`,
`attribute`, `instance`, `private`: no hit (one `by decide` for `2 ≠ 0` in `Labels.lean:132`, kernel-checked,
harmless; the `#print axioms` lines). Imports: `F12S.C70.Bridge` (Address) → Labels → Windows → Arc; nothing else.
New declarations, all in `Lumen.Address`: defs `digit`, `square`, `shifted`, `M`, `phase`, `Inside`, structure
`Window`; theorems listed in `NOTES.md`. No declaration named `Long`, `JGe`, `KGe` or any `F12S.*`: a local copy
of a package name would in any case fail to compile against the full package ("already declared").

## Compile (eventeo, full package, unmodified)

Directory `~/research/contrib-check-pr128-a/`: `build/` = copy of `~/research/f12s-int/build` (all package
`.olean`s), `leanpath.txt` and `lean-toolchain` (v4.36.0) copied from there, `LEAN_PATH = leanpath:build`. The
contributed files copied by tar stream from the working copy, sha256 equal on both sides (Address `70e0602c…`,
Labels `ce64611c…`, Windows `c6169ed1…`, Arc `2d696b72…`). Each file alone as
`flock ~/research/pr-lean.lock systemd-run --user --scope -p MemoryMax=7500M -p MemorySwapMax=0 nice -n 15
timeout 540 lean [-DwarningAsError=true] -o build/<F>.olean src/<F>.lean`, 14 GB available each time.
No `lake` command of any kind.

| file | options | exit | wall |
|---|---|---|---|
| Address | warnings as errors | 0 | 23 s |
| Labels | warnings as errors | 0 | 33 s |
| Windows | warnings as errors | 0 | 36 s |
| Arc | warnings as errors | 0 | 48 s |
| CheckPR128 (mine) | default | 0 | 31 s |

Logs: only the files' own `#print axioms` lines; no warning, no error. **So nothing depends on the contributor's
narrow rebuild.** (Its extraction copies the bodies of `F12S/Defs.lean` from `cdiv` to `gN` and of `C70/Bridge.lean`
from `rho` to `lowOK_inj`; I did not run it. The public clone's `Defs.lean`, `Bridge.lean`, `Wall.lean`,
`Integral.lean`, `Small.lean` are byte-identical to the program directory's.) Two first attempts of MY file failed
on my own tactic slips (fixed); the contributed files compiled at the first attempt.

`#print axioms` (my file and the files' own): `shift`, `lemmaA`, `corollaryA`, `inverse`, `transfer`, `cube_eq`,
`square_high`, `square_low`, `square_period`, `high`, `low`, `Window.period`, `Window.ten`, `Window.length`,
`Window.forbidden`, `lift`, `long`, and my `test_ii`, `unit_inside`, `test_one`: each `[propext, Classical.choice,
Quot.sound]`.

`#print` in my file confirms that `F12S.Long b x = JGe b x (bar (b−1)) ∨ KGe b x (bar (b−1))`, `JGe`, `KGe`,
`LowOK`, `HighOK`, `bar`, `gN`, `Niceness.dig` are the package's definitions as in `F12S/Defs.lean` (and
`Niceness.dig b x i = x / b^i % b`, Dan's).

## The main theorems (as printed by `#check`), against XII15 §§0–2

Notation: b = m + 1, {·} = `Int.fract`, D(F) := `digit m (F/m)` = ⌊b·{F/m}⌋, sq(ε, a) := `square m x ε a` =
⌊b·{x²(ε + m·a)/m²}⌋, u := `shifted m x ε F` = {{F/m} + εx²/m}, g = gcd(m, x²), M = m/g,
`phase m x k` = x³·k(k−1)/2 + x³k/m + x³/m² (real) = XII15's F(k).

1. `lemmaA`: m > 0, integers ε, a, j, reals F, t, m | a·x² − g·j, F − εx²/m = t + g·j, −u ≤ t < 1 − u,
   1/b ≤ u < 1 − 1/b ⟹ D(F) = sq(ε, a). **Stronger than Lemma A**: any real F, any integer ε; the congruence
   a ≡ R·j′ (mod M) replaced by m | a·x² − g·j, which is equivalent to it (`transfer` gives ⇐; conversely divide by
   g). u is the paper's z′ (x² ≡ s mod m, ε integral). Hypotheses (i), (ii) exactly as written.
2. Identification of sq with the actual digits (needed to read 1 as the paper's statement):
   `square_high`: sq(1, a) = digit a + 1 after the point of x²/m² (`fracDig`), every a ≥ 0 — the paper's j = a + 1;
   `square_low`: if y < b^v, b^v | y·m² − x², 1 ≤ x < m, 2 ≤ κ < v, then `dig b y κ` = sq(−1, κ + 1) — the
   paper's κ + 1 ≡ R·j′, for κ ≥ 2 exactly as XII15 uses [X5.1](a); `cube_eq`: D(phase k) = the package's
   label `C70.lab m x³ k`. **Exact.**
3. `corollaryA`: same address hypothesis, D(F) ≠ sq(ε, a) ⟹ ∃ integer i, |u + t/2 − i| ≤ |t|/2 + 1/b, i.e.
   ‖z′ + t/2‖ ≤ |t|/2 + 1/b. **Stronger** (no −1 < t < 1).
4. `high`: 2 ≤ m, 1 ≤ x < m, E ≥ 8, `KGe (m+1) x E` ⟹ `Window m x E 1 1 2 (E−5)`; `low`: same without E ≥ 8,
   `JGe (m+1) x E` ⟹ `Window m x E (−1) 3 (−E) (−1)`. `Window ε A lo hi` = (disjoint) D(phase k) ≠ sq(ε, a) for all
   a ∈ [A, A + E − 5], k ∈ [lo, hi], and (inj) sq(ε, ·) injective on [A, A + E − 5]. With A = 1: addresses
   {1, …, E − 4}, cube k ∈ [2, E − 5]; A = 3: {3, …, E − 2}, k ∈ [−E, −1]. **Lemma B (a), (b) exactly** (plus the
   injectivity the proof of (c) uses).
5. `Window.period`, `g_bound`, `ten`: E − 4 ≤ M, g(E − 4) ≤ m; for E = ⌈m/10⌉ and m > 440, g ≤ 10. **B(c) exact.**
   I recomputed: g ≥ 11 gives 11(⌈m/10⌉ − 4) ≤ m, so 11m/10 − 44 ≤ m, m ≤ 440; at m = 440, g = 11 is not excluded
   (11·40 = 440), so 440 is the exact threshold of this argument, as written in XII15.
6. `Window.length` (E ≥ 8, ⌈m/10⌉ ≤ E): arc length (E − 5)/M < 1 and ≥ g(1/10 − 5/m); `lift`: an interior point
   r/M (mod 1) of the open arc (A/M, (A + E − 5)/M) has r ≡ a (mod M) with A < a < A + E − 5. **B(d)**, with
   E ≥ ⌈m/10⌉ in place of E = ⌈m/10⌉ (stronger).
7. `Window.forbidden`: Window, R·x² ≡ g (mod m), k ∈ [lo, hi], R·j/M interior to the arc, t with
   phase(k) − εx²/m = t + g·j ⟹ ‖u + t/2‖ ≤ |t|/2 + 1/b. Corollary A at a forbidden address; no bound on t.
8. `long`: m > 440, 1 ≤ x < m, `F12S.Long (m+1) x` ⟹ g ≤ 10 and ∃ ε, A, lo, hi with (ε, A) = (1, 1) or (−1, 3),
   hi − lo + 1 ≥ ⌈m/10⌉ − 6 and `Window m x ⌈m/10⌉ ε A lo hi`. **Weaker than B(a) in one respect:** the cube
   window [lo, hi] is existential (its proof takes [2, E − 5] resp. [−E, −1], but the statement does not say so).
   A user who needs the exact window takes `high`/`low` (item 4) after unfolding `Long`. Nothing in the chain use I
   checked needs more than the existential form.

## The low-end square formula (item 2 of the assignment)

`square_low` does not use [X5.1](a). It reads y − 1 as the b-adic expansion of −(m² − x²)/m², applies the package's
`badic_digit` (Bridge) with Q = m², R = m² − x² (ρ > 0 because 0 < x² < m²; `low_residue` checks
ρ·b^(κ+1) ≡ m² − x² mod m² by b^n ≡ 1 + nm mod m²), and passes back from y − 1 to y by `carry`: b^κ | y with
κ ≥ 2 would give b^κ | x² (since b^v | y·m² − x², κ < v), hence b² | x², impossible for 0 < x < b. This is the
same digit (digit κ of the b-adic x²/m², the y of `LowOK`) at the paper's address convention κ + 1 ≡ R·j′, on the
same range κ ≥ 2 that XII15 uses; the paper's exception "y₁ when b | x²" is exactly the κ = 1 the Lean leaves out.
So it is not a new convention: it is the paper's, proved by another route, and the Lean statement makes Lemma A's
low end independent of [X5.1](a).

## The chain's use: test (1) of `contrib/lumen/unit-residuals/PROOF.md`

The text: g = 1, ε = 1 at high, −1 at low, R inverse to x² mod m, z = {F/m + εx²/m}, t = F − εx²/m − j; for k in the
cube window a long end precludes (1): 1/b < z < 1 − 1/b, 0 < z + t < 1, 7/m ≤ {Rj/m} ≤ .1 − 7/m. It justifies this
by "Lemma A gives a square–cube collision forbidden by Lemma B(b)" — Lemma A, not Corollary A.

- **`forbidden` alone does not deliver (1).** Corollary A's conclusion is only necessary for a collision: with
  0 < t < 1, z = 1 − t − δ, 0 < δ < 1/b (and 1/b < z < 1 − 1/b), (1)'s first two conditions hold and
  |z + t/2 − 1| = t/2 + δ ≤ t/2 + 1/b, so `forbidden`'s conclusion is satisfied and no contradiction follows. (The
  same holds of XII15's Corollary A as written; the chain rightly cites Lemma A.)
- **`long` + `lift` + `transfer` + `lemmaA` + `Window.disjoint` deliver it.** My file proves, against the full
  package: `test_ii` (in the window given by `long`, at any j with R·j/M interior to the arc, (i) and (ii) of
  Lemma A cannot both hold) and `test_one`: for m > 440, 1 ≤ x < m, g = 1, `F12S.Long (m+1) x`, there are ε, A, lo,
  hi as in `long` such that for every k ∈ [lo, hi], every R with R·x² ≡ 1 (mod m) and every integer j, (1) as
  written (with z = {F/m + εx²/m}, t = F − εx²/m − j, strict inequalities) fails. `unit_inside` shows the address
  interval [7/m, .1 − 7/m] is interior to both arcs (A = 1, 3). Axioms as above. The window is the existential one
  of `long` (see 8); for the exact [2, E − 5] / [−E, −1] use `high`/`low`.

## What the record may say

"XII15 §2 (Lemma A, Corollary A, Lemma B (a)–(d), with g ≤ 10 for m > 440) is proved in Lean
(`contrib/lumen/square-address/`, namespace `Lumen.Address`) on the definitions of `F12S/conj12s/` (`F12S.Long`,
`JGe`, `KGe`), compiled against the full package unmodified; axioms propext, Classical.choice, Quot.sound only.
Lemma A and Corollary A in stronger forms (any real phase, no bound on t); the low square digits for κ ≥ 2 proved
directly, without XII15's [X5.1](a). The address test (1) of `unit-residuals` follows in Lean from `lemmaA` and
the windows (`contrib-checks/pr128/A/CheckPR128.lean`)." It discharges no `Remaining6` field; XII15 §§3–13
(Fourier, ledgers) are not touched.

## Not checked

Item (3) (exact numerical tests) is referee B's. I did not run `reproduce.sh` or the narrow rebuild. The Lean proofs
were read for content; their correctness rests on the kernel check above.

## Rule breaches of my own

None. Nothing written under `/tmp` or `/dev/shm` on ivory; all compiling on eventeo, one file at a time, under the
lock and the memory scope; no `lake`; no contributed script run; nothing under `F12S/` edited; no other referee's
files read. Nothing of mine left running on ivory or eventeo (`ps` checked on eventeo at 14:24 UTC: no lean
process; the `run.sh`/`build.sh` processes there are not mine).
