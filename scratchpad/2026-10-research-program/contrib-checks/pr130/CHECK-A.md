# PR 130 (`contrib/lumen/finite-square/`), referee A

Written 2026-12-20, finished 14:31 UTC. Working files are in `contrib-checks/pr130/A/`; the compile ran on eventeo in
`~/research/contrib-check-pr130-a/`.

## Verdict

**PROVED IN LEAN, AND `c12_65a` FILLS THE FIELD IN THE FULL PACKAGE.**

- `Lumen.FiniteSquare.c12_65a` compiles against OUR sources, all unmodified: `LEANC/weyl-top/`, `F12/conj12p/`
  (Defs → Expsum), the full `F12S/conj12s/` build, and upstream PRs 124, 126 (`Denominator.lean`) and 128.
- My own check file accepts `{ R with c12_65a := Lumen.FiniteSquare.c12_65a }` for `R : F12S.Remaining6`.
- The two types are equal by `rfl`. They are also identical when printed: the same constants `F12S.t0` and
  `F12S.Long` in each.
- Axioms: exactly `[propext, Classical.choice, Quot.sound]`.

`PROOF.md` is correct as mathematics. Each step has a formal counterpart that the kernel checked. Below are one gap
of one line and some slips. None of them affects the theorem.

## Recordable statement

**(i) `small_square`.** Take m ≥ 16,000,000 and 1 ≤ x < m with gcd(x, m) = 1. Let d be an integer with
1 ≤ |d| ≤ 10 and x² ≡ d (mod m), and let t₀ = min(x³ mod m, m − x³ mod m) ≥ 20. Then in base m + 1 neither end of
x is long (`¬ F12S.Long (m+1) x`). In other words, J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉, with the package's
conventions for J and K.

**(ii) `c12_65a`.** This is the case |d| ≤ 5, t₀ ≥ 21. Its type is exactly that of `F12S.Remaining6.c12_65a` in our
package. The hypothesis can therefore be discharged, which leaves 26 of 27 once the package is rebuilt with it.

## 1. The decisive step: compile against the full package

**Setup.**
- Directory: `~/research/contrib-check-pr130-a/` on eventeo.
- `build/` is a copy of the contents of `~/research/f12s-int/build`. That build is the `build-all.sh` run of
  05:01 UTC today, with status 0 and 18/18 axiom lines.
- I compared the sha256 of all 55 F12S, Lumen and probe-tools sources on eventeo against the program directory.
  They are identical (`A/f12s-src.sha256`, `A/f12s-eventeo.sha256`).
- The other sources were copied to `src/` from the program directory and from the working copy at `cf0fa5f`. Their
  hashes are identical on both machines (`A/ivory-src.sha256`, `A/eventeo-src.sha256`).

**How each file was compiled.**
- One file at a time, with `flock ~/research/pr-lean.lock`.
- In a systemd scope with `MemoryMax` at most 7.5 GB and `MemorySwapMax=0`, under `nice -n 15 timeout 900 lean -o`.
- No `lake` command of any kind.
- Log: `A/run.out`. Per-file logs: `A/logs/`.

**Exit codes, in order.** Every file exited 0. There was no `sorry`.
- `WeylTop.Basic`, `Expo`, `Vinogradov`, `VanDerCorput`, `Main`, `WeylTop`.
- `F12.Defs`, `F12.Digits` (6 linter warnings, our own file), `F12.Forms`, `F12.Expsum`.
- PR 124: `Residues`, `Quadratic`, `Tent`, `LemmaC`.
- PR 126: `Denominator`.
- PR 128: `Address`, `Labels`, `Windows`, `Arc`.
- PR 130: `Block`, `Kernel`, `Physical`, `Tail`, `Cost`, `Pairing`, `Zero`, `Upper`, `Compare`, `Grid`, `Exclusion`.
- My `CheckA130` (one unused-variable warning, in my own file).

The whole run took 14:18:09–14:27:40 UTC. A first launch stopped at once because the directory had no
`lean-toolchain` file. I copied the file from `f12s-int` and launched again.

**The contribution has 11 Lean files, not twelve.** The assignment and the claim say twelve. The twelfth is
probably the generated `Audit129.lean` of `reproduce.sh`. This is a slip of description only.

**The contributor's narrow rebuild is not needed.** `reproduce.sh` builds a truncated `F12S/Defs.lean`, an extracted
`F12S/C70/Bridge.lean` and a truncated `F12/Expsum.lean`. None of these was used here. Every contributed file compiles
against the real modules: `F12S.C70.Bridge` of the full package, and the full `F12.Expsum`. In a single environment
that holds the whole package (up to `F12S.Remaining6` and `conj12_of_remaining6`) and all 19 contributed modules,
there are no clashes of names or modules.

**Check file `CheckA130.lean`** (imports `Exclusion` and `F12S.Remaining6`).
- `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for each of `small_square`, `c12_65a`, my
  `checkA130_fill` and my `checkA130_verbatim`. It gives the same for `F12S.conj12_of_remaining6`.
- `example (R : F12S.Remaining6) : F12S.Remaining6 := { R with c12_65a := Lumen.FiniteSquare.c12_65a }` typechecks.
- `(type_of% R.c12_65a) = (type_of% @Lumen.FiniteSquare.c12_65a) := rfl` typechecks.
- The field's type, written out verbatim with `F12S.t0` and `F12S.Long`, typechecks with the contributed constant as
  its proof. The two `#check` outputs are character-identical:
  `∀ m x d, 16000000 ≤ m → 1 ≤ x → x < m → x.Coprime m → 1 ≤ |d| → |d| ≤ 5 → ↑m ∣ ↑x^2 − d → 21 ≤ F12S.t0 m x → ¬F12S.Long (m+1) x`.

**Scan** of the 11 files of PR 130 and the 9 upstream files of PRs 124, 126 and 128:
- None of these appear: `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`, `extern`,
  `initialize`, `run_cmd`, `#eval`, `elab`, `macro`, `syntax`, `set_option`, `maxHeartbeats`, `IO`.
- The only two `decide`s prove `1 < 2` and `2 ≠ 0` (`Labels.lean:132`, `Denominator.lean:125`).
- Apart from those, the only hits are `#print axioms` lines.

## 2. `PROOF.md` as mathematics, with its Lean counterpart

**§1 (`Block`).**
- Floor before reduction: since x² = d + mp, square(a) = (⌊bεx²/m² + ad/m⌋ + ad) mod b, because
  b·ad/m = ad + ad/m. This is right.
- The window: |s| = L and |i| < L, so |(s+i)d|/m ≤ (2L−1)·10/m < 1/2. Moving c toward the far side of its half-unit
  therefore keeps ⌊c⌋ fixed. The labels Y + di (mod b) are exactly the squares at addresses B+s+i ∈ [A, A+4L−2].
- Both signs of d are handled by the sign of s. Both ends come from 128's `long`, through ε and A.
- Sizes, recomputed exactly at m = 16,000,000 and 16,000,039: 4L ≤ E−4 and 2T ≤ E−5, so |k−z| < T fits in the E−6
  cube positions. Here x² ≡ d enters only through the step ad. In Lean, `block` gives the statement for every
  |d| ≤ 10.
- I did not audit 128's `long` against the paper; that belongs to PR 128's referees. Its conclusion is a theorem
  about our `F12S.Long`, and the kernel checked it.

**§2 (`Grid`, `Kernel`, `Physical`).**
- V(k)/N = F(k)/m − (Y+½)/b. Suppose N | V − Di − j. Then bF/m = Y + di + bq + ½ + j/(2K) with |j/(2K)| < ½, so the
  cube digit is (Y+di) mod b. Hence the test vanishes on the window (`hit`, `miss`).
- The test is exact on ℤ/N because it is a finite sum over residues (`F12.sum_ee_full_period`).
- W_N(h) = J_L(·)J_K(·)/N ≥ 0, since each J_H is |Σ e(au)|²/H (`kernel`, `W_nonneg`).
- G_N(0) = 1, because |D|(L−1) + K − 1 < N and 2K ≤ |D|. In Lean, `normalized` checks this from |D| = 2m³|d| and
  20L + 1 ≤ 2(m+1).
- The multiples of m give exactly G_P/m (`project`).

**§3 (`Pairing`, `Zero`).**
- P/K = 2(m+1)/m, so f ≥ 1 − 2‖u‖ − 1/m.
- The three-point inequality gives f_i + f_{i+h} ≥ 2(‖hβ‖ − 1/m), and counting each f at most twice gives
  mean ≥ (1 − h/T)(‖hβ‖ − 1/m).
- t₀ ≥ 20 enters only here: δ = ‖x³/m‖ ≥ 20/m bounds h = ⌈0.4/δ⌉ ≤ m/50 + 1 ≤ 0.401T. The 0.401T step needs
  m ≥ 52,080.
- |d| ≤ 10 does not enter §3.
- My exact case values at m = 16,000,000 are 0.2999996 (h=1), 0.3999989 (h=2) and 0.2399989 (h=⌈·⌉). All are
  ≥ 0.239.
- The pairing constant itself is 0.24 − O(1/m), so 0.239 has slack of about 10⁻³.

**§4 (`Physical.translate`, `Tail`, `Cost`, `Upper`, `Compare`).**
- Translation: 1 − G_N(Pdj) ≤ j/L + 2|d|j/m. This holds because P − 2K = 2m², so the inner offset over K is
  2|d|j/m. Then j/L ≤ 41j/m because m ≤ 41L, which holds from m ≥ 4,879. Finally 2|d| ≤ 20, giving 61j/m.
  |d| ≤ 10 enters here and in §1.
- The restriction to m ∤ h is valid because each term is nonnegative.
- Tail: H = ⌈m/B⌉. The bound ‖Σ e(αj)‖ ≤ 1/(2‖α‖) ≤ H/2 gives mass ≤ 61(H−1)/m < 61/B.
- r‖α_h‖ ≥ 1 holds. Lemma C gives the cases √m/T and √n_h/4000 + 1/(4√T). Also √n ≤ 18 + #{j : (18+j)² ≤ n}, and
  Σ_j 61/(18+j)² < 61/17 by telescoping.
- Compare: the vanishing test gives (multiples part) = −(others). This is an identity of reals (`opposite_row`,
  `exchange`).

**Gap (one line, filled).** §4 line 120: "m does not divide hd" needs gcd(d, m) = 1. That follows from
d ≡ x² (mod m) and gcd(x, m) = 1. The text does not say so; Lean proves it (`Upper.denominator`, via m | x²h).

**Slips (none affects the theorem).**
- The letter B is used three times: for the address A + 2L − 1, for the tent B_H, and for the scaled distance in §4.
- §4 says "T ≥ 799996". The actual T at m ≥ 16·10⁶ is ≥ 799,997; 799,996 is what m ≤ 20T + 80 yields. This is
  harmless.
- §3 does not write out L ≥ (m − 120)/40, which is used in "0.239L/m > 0.0059".
- "Twelve Lean files": there are 11 (see §1 above).

## 2'. The two margins around 59/10000, in exact arithmetic

Script `A/margins.py` (Fractions, integer square roots), output `A/margins.out`, `A/gap.out`.

**Lower side (multiples of m), with the proof's constant 0.239.**
- Over all m ≥ 16·10⁶, L/m = (⌊m/40⌋ − 2)/m is smallest at m = 16,000,039, where it equals 399998/16000039.
  Within each block of 40, (k−2)/(40k+39) increases in k.
- So 0.239·L/m ≥ **47799761/8000019500 ≈ 0.0059749556**.
- **Margin: 11992919/160000390000 ≈ 7.4956·10⁻⁵** above 59/10000.
- With the true pairing constant (≈ 0.23999867) the lower side is ≈ 0.0059999 and the margin is ≈ 1.0·10⁻⁴.

**Upper side (other frequencies).**
- The proof's bound is 5001/10⁶ + 61/(17·4000) = **100267/17000000 ≈ 0.0058980588**.
- **Margin: 33/17000000 ≈ 1.94·10⁻⁶** below 59/10000.
- The small margin is an artefact of the rounded constant 0.005001. The two cases it must dominate are:
  - √m/T ≤ 0.0050000218, at its maximum m = 16,000,019;
  - 18/4000 + 1/(4√T) ≤ 0.0047795.
- With the sharper constant the upper side is ≤ 0.0058971, with a margin of 2.92·10⁻⁶.
- The tail series is 61·Σ 1/(18+j)² ≈ 3.4848, against 61/17 ≈ 3.5882.

**The two sides are separated by 20915963587/272000663000000 ≈ 7.69·10⁻⁵.** "Meeting at 59/10000" is only the
choice of a separating number. Both inequalities are strict, and both are exact theorems in Lean.

**Uniformity.** Both margins hold for EVERY m ≥ 16,000,000, every 1 ≤ |d| ≤ 10 and every t₀ ≥ 20, not only at
sample values:
- On the lower side, the worst case is the start of the range, by the monotonicity above. t₀ ≥ 20 enters only
  through δ ≥ 20/m, and that case gives the minimum 0.2396 > 0.239 at every m ≥ 52,080.
- On the upper side, every constant is bounded uniformly through T ≥ 799,996, m ≥ 16·10⁶ and |d| ≤ 10.
- In Lean the hypotheses used are exactly `16000000 ≤ m`, `m ≤ 20T+80`, `m ≤ 40L+120`, `m ≤ 41L`,
  `|d| ≤ 10` and `20 ≤ m·‖x³/m‖`, for all parameters (`choose_step`, `gap`, `price`, `off_row`).
- No sample value is a hypothesis anywhere.

## 3. Relation to the recorded C12.65 (a)

The recorded C12.65 (a) is from `contrib/lumen/unit-residuals/` and `contrib-checks/pr94/CHECK-A.md`: for
m ≥ 16,000,000, a unit x with x² ≡ d (mod m), 1 ≤ |d| ≤ 5 and m‖x³/m‖ ≥ 21 has J(x), K(x) < ⌈m/10⌉.

- `c12_65a` is that statement, through the package's `Long`/`t0` encoding, which the field already fixes.
- `small_square` is strictly stronger: |d| ≤ 10 and t₀ ≥ 20.
- This is consistent with PR 94 referee A's finding that the old argument already worked from t₀ ≥ 16 at m = M.
- The proof is new. It works on a finite cyclic group of order 2(m+1)m³ with finite Fejér kernels. It has no
  periodization on the plane, no sinc weights and no continuous ledger, so it does not use XII15's layer (I) at all.
  From layer (F) it uses only Lemma C (PR 124), the reduced denominator (PR 126) and the windows (PR 128).

## 5. What the record may say

**May say:**
- C12.65 (a) is proved in Lean: `Lumen.FiniteSquare.c12_65a`, PR 130, on PRs 124, 126 (`Denominator.lean` only) and
  128, compiled against the full `F12S/conj12s/` package and its upstream, all unmodified.
- The axioms are propext, Classical.choice and Quot.sound.
- Its type is exactly that of `Remaining6.c12_65a`, so the field can be filled. After that, 26 hypotheses remain.
- The stronger form `small_square` holds: |d| ≤ 10 and t₀ ≥ 20.

**May not say:**
- That conjecture 12 is proved in Lean.
- Anything about C12.65 (b). Its 68,027,880-row certificate, Lemma T, C12.60 and C12.62 are untouched.
- That the field is already discharged in the package. That needs a rebuild that adds four groups of modules to
  `build-all.sh`:
  - WeylTop: 6 modules;
  - F12.Defs through F12.Expsum: 4 modules;
  - the 9 upstream contributed files;
  - the 11 files of PR 130.

  The rebuild is the director's call; I edited nothing under `F12S/`.
- That Lean proves the definitions are faithful. As always, Lean proves the statement about `F12S.Long`; that this
  definition matches "J or K ≥ ⌈m/10⌉" is the package's existing audit, not new here.

The contributed module names are generic top-level ones (`Block`, `Grid`, `Tail`, `Cost`, `Zero`, …). They do not
clash today, but they could clash in a future integration.

## Not checked

- PR 128's `long`/`Window` against XII15 §§0–2. That belongs to PR 128's referees; here it is kernel-checked as a
  statement about our `Long`.
- PR 124's and 126's statements against the paper.
- The contributed `check.py` and `reproduce.sh`, which I read but did not run, as the rules require.
- No numerical test on real (m, x); that is referee B's task.

## Rule breaches of my own

One, minor and corrected at once. I first wrote a sha256 listing (`pr130-shacheck.tmp`) directly in
`contrib-checks/`, then moved it into `A/` within the same minute. Nothing was written under `/tmp` or `/dev/shm`.
The heavy work ran on eventeo: Lean one file at a time under the lock, and at most one process of mine at a time.
I did not touch `keep-up.*`. I did not read B's files or the A/B files of PRs 122–128.

At 14:30:31 UTC nothing of mine was running on ivory or eventeo: `run.sh` had finished (PID 2517) and no lean or
python process of mine was left.
