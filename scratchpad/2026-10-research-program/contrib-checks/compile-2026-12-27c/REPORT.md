# Lean compile of pull requests 194, 196, 198 and 200 (2026-12-27)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own
write of this file. The text below is the agent's report, unchanged except for this note.*

**Result:**
- All ten files compile, unmodified, with `-DwarningAsError=true`. Each gives exit 0, 0 warnings, 0 errors and no `sorry`.
- Our check file `CheckC.lean` also compiles with exit 0.
- Our versions are the ones named.
- Every public theorem depends only on a subset of propext, Classical.choice and Quot.sound.
- This report judges no mathematics.

All clock times below come from `date -u` in the same call.
- **Wake:** 11:49:24 to 11:50:17 UTC ("up after 45 s").
- **Hold file:** `~/research/keep-up.compile1227c` existed from 11:50:26 to 11:51:54 UTC. No other hold file was present.
- **Compiles:**
  - the 15-file chain ran 11:50:36 to 11:51:20 UTC;
  - the check file ran 11:51:33 to 11:51:35 UTC;
  - every compile got the lock at once.
- **Power-off:** at 11:51:54 UTC `off_if_idle.sh` printed `eventeo powering off 2026-12-27T11:51:54` (exit 0). The ssh probe right after it timed out.

## Source
- **Working copy:** `~/projects/niceness-conjectures`, branch main, equal to `origin/main` at `10ee76f0d8a94955dbbdfb44f08e7d2fb4a9afe4`. Files under `contrib/lumen/` had no local changes (`git status`). Nothing there was changed.
- **Transfer:** tar stream to `src/` on eventeo. sha256 is equal on both machines.
- **Not run:** `reproduce.sh` (all four) was read, not run. `check.py` was neither read nor run. In `NOTES.md` only the parts that describe the Lean files were read.

| file | lines | sha256 |
|---|---|---|
| Shifts.lean | 103 | 4edf0c8db5f9d5e74dcfbd5d1400605b7502181847b21f965e91814564847836 |
| Rank.lean | 115 | f717899d714728c7d49ce5005d5ea9206837798bc6ab7994581a47dd18e9b42d |
| Digit.lean | 121 | f17a9777beb28df58cf269fcfa72f5768dd7d827131bf63abb8c628c24212664 |
| Retention.lean | 120 | de41f89a3ad7d3aa0658dda7fb2dd8acef35954ee26d844fe052bf0da4575395 |
| Selection.lean | 100 | bbad50f62908598590f9d9a8a7bc8b14d5bab24fdbdc3cdc91193ce736c13467 |
| Pool.lean | 68 | 15c350559382f54347780b9c42e4eba6e8502c47d6e2000a7ab8fa8ec502a051 |
| Low.lean | 66 | d2559a5efaceb899a59dd5047adc7138d716db40653fbd4de711eb33c9efecec |
| Separate.lean | 85 | a610e5dcc749603b89594378153772b7f130ff9256886bbfbc5c6faabf232c44 |
| Band.lean | 63 | b17a30beda9f17bb1c192f6d9270e7d4438e4d27b035cdca114f46443682bc53 |
| Slack.lean | 36 | c1fd2c627612537adc61043fd36dd43ca0731a693e676e989118538f3f442934 |

The five lean-windows files are identical to those of the 12-26g compile (9a0dbd16…, 7793dd72…, 8d3e7ae1…, b620b60d…, 4ad14541…).

## Scan (rule 5)

**Coverage:**
- All 877 lines were read.
- They were searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque.
- They were also searched for set_option, notation, attribute, instance and decide.

**Absent:** none of #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque, notation or attribute appears.

**Hits:**
- **`set_option maxRecDepth`:**
  - `set_option maxRecDepth 4096 in` (Pool, line 23, scoped to `clear_selection`);
  - `set_option maxRecDepth 6000` for the whole file (Separate line 11, Band line 6).
  - This only raises an elaboration recursion limit. It does not weaken any check.
- **`instance`:** `instance (R x : ℕ) : Decidable (keep R x) := by unfold keep; infer_instance` (Retention, line 16). It is an ordinary decidability instance built from Mathlib's, with no code override.
- **`by decide` on small numeral facts:**
  - Shifts, line 94 (`Nat.Prime 3`);
  - Retention, line 116;
  - Selection, lines 83, 85 (`6 ≤ 4^10`) and 88;
  - Pool, line 34;
  - Separate, lines 18 (`730 ≤ 28*27`), 38 and 75;
  - Slack, line 10 (`4·7 ≤ 2^6`).
- **The files' own `#print axioms` lines:** Shifts and Rank only.

**Imports:** Mathlib modules, plus `LumenWindows` (Shifts), `Retention` (Selection), `Selection` (Pool) and `Separate` (Band). Nothing else.

**`reproduce.sh` (all four):** an optional `GET_CACHE=1` branch runs `lake exe cache get`; each also uses `mktemp -d` and runs `check.py`. None was run.

## Versions
- **Lean:** 4.36.0 named; ours prints `Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117b…, Release)`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` named; ours is the same, read with a read-only `git rev-parse`.

## Set-up and compiles

**Set-up:**
- `~/research/compile1227c/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py` from `compile1227b/`. `cmp` found them identical.
- The ten `.lake/packages` links were copied with `cp -P` and have the same targets.
- No `lake update`, no cache get, no `lake build`, and nothing was pushed.

**Command:**
- `flock ~/research/pr-lean.lock nice -n 10 timeout 900 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`.
- `build/` was first on `LEAN_PATH`.
- Each call had an outer `timeout 120`, which never fired.

**Results** (every file: exit 0, 0 warnings):

| file | wall |
|---|---|
| LumenEdges | 9.8 s |
| LumenPacking | 3.1 s |
| LumenRanks | 3.5 s |
| LumenScales | 3.0 s |
| LumenWindows | 2.2 s |
| Shifts | 2.3 s |
| Rank | 2.5 s |
| Digit | 2.3 s |
| Retention | 1.9 s |
| Selection | 1.8 s |
| Pool | 2.3 s |
| Low | 2.2 s |
| Separate | 1.9 s |
| Band | 1.8 s |
| Slack | 2.2 s |
| CheckC (ours) | 1.7 s |

- **Memory:** peak RSS was 1.68–1.81 GiB.
- **Log check:** `grep` for warning, error and sorry gives 0 in all 16 logs (header excluded). No run without the flag was needed.

## Axioms
From `logs/CheckC.log`. The check file imports Shifts, Rank, Digit, Pool, Low, Band and Slack, which also brings in Retention, Selection, Separate and the lean-windows files. It runs `#check` and `#print axioms` on all 45 public theorems.

- **propext only:** `Missing.phase`.
- **propext, Quot.sound:**
  - `Shifts.volume`, `Shifts.minor`;
  - `Missing.slope`, `Missing.schedule`;
  - `Retention.kernel`;
  - `Band.compare_at`, `Band.log_bound`.
- **propext, Classical.choice, Quot.sound:**
  - Shifts: shift, lift, content, angle, rays, align, total;
  - Missing: block, covariance, lift, absorb, correlation, fibers, projection;
  - Retention: no_small, tau, cover_card, mem_cover, shift_count, strip_card, discard_count, clear_selection, pooled, small_rate, third, start, tv_slack, transfer_slack;
  - Band: lift, large, short, separate, scale_power, both, band_separate, tv_slack, step_slack.

The files' own lines (Shifts and Rank) print the same. Private theorems (`Retention.tau_mul`, `Selection.identify`, `Pool.clear_aux`, `Slack.small`) are included through the theorems that use them.

## Statements

**Notation.** Variables are in ℕ unless marked ℤ or ℝ. **ℕ subtraction is truncated**, and ℕ `/` is floor division.

### 194, Shifts.lean (namespace `Lumen.Shifts`)

**Definitions:**
- `window b B x y = ⌊(xB+y)³/(bB²)⌋ mod B` (from LumenWindows).
- `det(i,x,y,j,u,v,k,r,s) = i(us−rv) + j(ry−xs) + k(xv−uy)`, over ℤ.
- `err(T,i,r,z,w) = 3iz² + 6Tirz + T²w`, over ℤ.

**`shift`**
- **Hypotheses:** T > 0, g > 0, and window(gT, gT, x, gz) = window(gT, gT, x+gTj, gz).
- **Conclusion:** there are integers E and w with g·|E| ≤ T and E = 3jz² + 6Tjxz + T²w.

**`volume`**
- **Hypotheses:** none; all variables are in ℤ.
- **Conclusion:** T³ divides det(i, err(T,i,r,z,a), err(T,i,r,t,b), j, err(T,j,u,z,c), err(T,j,u,t,d), k, err(T,k,v,z,e), err(T,k,v,t,f)).

**`minor`**
- **Hypotheses:** none; all variables are in ℤ.
- **Conclusion:** there is w with a·err(dq,b,s,z,v) − b·err(dq,a,r,z,u) = dq·w and q ∣ w − 6ab(s−r)z.

**`lift`**
- **Variables:** T, q, k, h in ℕ; z, r, U in ℤ.
- **Hypotheses:** T > 0; q ∣ T; gcd(q,k) = 1; T ∣ U − 3hz²; T² ∣ (T/q)·(kU − 3khz² − 6Tkhrz). T/q is ℕ division, exact since q ∣ T.
- **Conclusion:** Tq ∣ U − 3h(z+Tr)².

**`content`**
- **Hypotheses:** Q ∣ T and gcd(Q,h) = 1.
- **Conclusion:** gcd(3h, TQ) = gcd(3h, T).

### 194, Rank.lean

**`angle`** (in ℝ)
- **Hypotheses:** x > 0, u > 0, x+|y| ≤ 2, u+|v| ≤ 2, (x+|y|)s = y, (u+|v|)t = v, and xv − uy > 0.
- **Conclusion:** xv − uy ≤ 4(t−s).

**`rays`**
- **Variables:** M, P : ℕ → ℝ; q, n in ℝ; J in ℕ.
- **Hypotheses:** q > 0; n > 0; J ≥ 1; P(0) ≥ −1; P(J) ≤ 1; M(i) ≥ 1 for all i ≤ J; n·M(i)·M(i+1) ≤ 12q(P(i+1) − P(i)) for all i < J.
- **Conclusion:** n·Σ_{i=0}^{J} M(i) ≤ 48q.

**`align`** (in ℤ)
- **Hypotheses:** T > 0; g > 0; T ∣ hV − kU; 4h² < Tg²; 4k² < Tg²; 4g²U² < T; 4g²V² < T.
- **Conclusion:** hV = kU.

**`total`** (in ℝ)
- **Hypotheses:** b, B, T, n > 0; g ≥ 1; n ≤ 10B; n ≤ 2l; m = m0+m1+m2+m3; m0 ≤ b; m1·n ≤ 48·6·b·4B; m2 ≤ 48b; m3·l ≤ 2T·1800B; b = gT; m3 ≥ 0.
- **Conclusion:** mn ≤ 10000·b·B.

### 196, Digit.lean (namespace `Lumen.Missing`)

**`block`**
- **Hypotheses:** none; n, a, b in ℕ.
- **Conclusion:** n mod (ab) = (n mod a) + a·(⌊n/a⌋ mod b).

**`phase`**
- **Hypotheses:** x = r + FHj and dH = Ct; all variables in ℕ.
- **Conclusion:** (xB+dz)³ = (rB+dz)³ + B²FC·jt·3(x+r)z + B³FHj(x²+xr+r²) + 3FHjB(dz)².

**`slope`** (in ℤ)
- **Hypotheses:** z² − u² = Hw.
- **Conclusion:** H((dz)² − (du)²) = (dH)²w.

**`covariance`** (in ℝ)
- **Hypotheses:** none.
- **Conclusion:** 4(M(Mc²+2ch+h) − (Mc+h)²) ≤ M².

**`lift`**
- **Hypotheses:** V ≤ W ≤ E. Set a := E+V−2W, which is truncated in ℕ.
- **Conclusion:** W+a ≤ E and E+V ≤ 2(W+a).

**`schedule`**
- **Hypotheses:** e+1 ≤ s and k ≤ s.
- **Conclusion:** s − min(s−(e+1), ⌊(s+k)/2⌋) = max(e+1, ⌊(s−k+1)/2⌋). All subtractions are in ℕ.

**`absorb`** (in ℝ)
- **Hypotheses:** n, b, T > 0 and 4mn² ≤ 27b³·T·n·18b².
- **Conclusion:** mn ≤ 122b⁵T.

**`correlation`**
- **Variables:** a, c : ℕ → ℝ over a finite set I.
- **Hypotheses:** Σc_i² = Σa_i².
- **Conclusion:** Σa_i·c_i ≤ Σa_i².

**`fibers`**
- **Variables:** finite sets I, J; a, c : ℕ → ℕ.
- **Hypotheses:** |I|·|J| ≤ AT, and a_i·c_j ≤ L for all i ∈ I and j ∈ J.
- **Conclusion:** (Σ_I a_i)(Σ_J c_j) ≤ ATL.

**`projection`**
- **Variables:** finite sets I, R, Z; c(j,z,u) and w(z,u) real; b real.
- **Hypotheses:**
  - b > 0; I ⊆ R; |R| > 0; |Z| > 0;
  - for every j ∈ I, |Z|² ≤ 27b³·Σ_{z,u∈Z} c(j,z,u);
  - for every j ∈ R, Σ_{z,u∈Z} c(j,z,u) ≥ 0;
  - for every z, u ∈ Z, 4·Σ_{j∈R} c(j,z,u) ≤ |R|·w(z,u);
  - for every z ∈ Z, Σ_{u∈Z} w(z,u) ≤ 18b².
- **Conclusion:** |I|·|Z| ≤ 122b⁵|R|.

### 198 (namespace `Lumen.Retention`)

**Definitions:**
- `keep R x` means R ∤ x and gcd(R¹⁵, x) < R⁵.
- `cover R k = {Rt : t ≤ R^(k+4)} ∪ {d·t : d ∣ R¹⁵, t ≤ R^k}`.

**Retention theorems:**

- **`no_small`**
  - **Hypotheses:** R ≥ 4; R¹⁵ ∣ G; 0 < q ≤ R²; 0 < j ≤ R²; keep R m; keep R d.
  - **Conclusion:** G ∤ q·3·j·m·d.
- **`tau`**
  - **Hypotheses:** R > 0.
  - **Conclusion:** the number of divisors of R¹⁵ is at most R⁴.
- **`cover_card`**
  - **Hypotheses:** R > 0.
  - **Conclusion:** |cover R k| ≤ 4R^(k+4).
- **`mem_cover`**
  - **Hypotheses:** R > 0; x ≤ R^(k+5); not keep R x.
  - **Conclusion:** x ∈ cover R k.
- **`shift_count`**
  - **Hypotheses:** R > 0.
  - **Conclusion:** #{d < R²⁵ : d < R²⁰ or not keep R d} ≤ 5R²⁴.

**Selection theorems:**

- **`strip_card`**
  - **Hypotheses:** 0 < c ≤ E < N; S is a finite set and z : ℕ → ℕ; for every a ∈ S, a < N and |ca − z(a)N| ≤ E. The last condition is written as two ℕ inequalities.
  - **Conclusion:** |S| ≤ 6E.
- **`discard_count`**
  - **Hypotheses:** R ≥ 4; m, z : ℕ → ℕ; for all a < R²¹⁰, 0 < m(a) ≤ R¹⁰⁰ and |6m(a)a − z(a)R²¹⁰| ≤ R¹¹⁰ (as two ℕ inequalities).
  - **Conclusion:** #{a < R²¹⁰ : not keep R (m(a))} ≤ 24R²⁰⁹.

**Pool theorems:**

- **`clear_selection`**
  - **Variables:** R, W, a, m in ℕ; z in ℤ.
  - **Hypotheses:** R ≥ 4; W > 0; |6m(Wa)/(W·R²¹⁰) − z| ≤ 1/R¹⁰⁰ in ℝ.
  - **Conclusion:** 6ma ≤ z⁺R²¹⁰ + R¹¹⁰ and z⁺R²¹⁰ ≤ 6ma + R¹¹⁰, where z⁺ = `toNat z` (0 if z < 0). The proof shows z ≥ 0.
- **`pooled`**
  - **Hypotheses:** R ≥ 4; W > 0; m : ℕ → ℕ and z : ℕ → ℤ with, for all a < R²¹⁰, 0 < m(a) ≤ R¹⁰⁰ and |6m(a)·Wa/(W·R²¹⁰) − z(a)| ≤ 1/R¹⁰⁰ (in ℝ).
  - **Conclusion:** with B = #{a < R²¹⁰ : not keep R m(a)} and D = #{d < R²⁵ : d < R²⁰ or not keep R d}, 2WB/(W·R²¹⁰) + 2D/R²⁵ ≤ 58/R (in ℝ).
- **`small_rate`** (in ℝ)
  - **Hypotheses:** 1/R ≤ y⁴ and y² ≤ 1. There is no sign hypothesis on R, and 1/0 = 0 in Lean.
  - **Conclusion:** 4(32/R + 128(3y² + 58/R)) ≤ (1000y)².

**Low estimates:**

- **`third`**
  - **Hypotheses:** a > 0 and j = ⌊(a+2)/3⌋.
  - **Conclusion:** 0 < j ≤ a ≤ 3j, 3(j−1) < a, and 2(j−1) ≤ a−j (ℕ subtraction).
- **`start`**
  - **Variables:** f : ℕ → ℕ; q, b, t in ℕ.
  - **Hypotheses:** q·f(1) ≤ b(3+7t), and for every k ≥ 1, q·f(k+1) ≤ b·q·f(k) + b^(k+1)·(5(2k+t)+1).
  - **Conclusion:** for every k ≥ 1, q·f(k) ≤ b^k·3(2k²+k+(2k+3)t).
- **`kernel`**
  - **Hypotheses:** gcd(L, gcd(u,v)) = 1 and gcd(L,3v) ∣ 2u.
  - **Conclusion:** gcd(L,3v) ∣ 6.
- **`tv_slack`**
  - **Hypotheses:** s ≥ 120000 and m ≥ 192.
  - **Conclusion:** 16·9(3+s+m) ≤ sm.
- **`transfer_slack`**
  - **Hypotheses:** s ≥ 120000, m ≥ 192 and ⌊i/6⌋ = m.
  - **Conclusion:** 1000(4i+7) ≤ sm; 40(4000+m) ≤ 1000(m−1); 32(4000+m) ≤ 1000m.

### 200, `Lumen.Band.band_separate`

**Definition:** `scale R W start width = ⌊(R⁴²W)²/(start·width)⌋` in ℕ.

**Variables:** b, g, w, s, l, u, R, U, V, W in ℕ; Q, C, r, j in ℤ.

**Hypotheses, in order:**
1. b ≥ 2.
2. g ≥ 1.
3. R = b^g.
4. U = b^u.
5. W = b^w.
6. V = scale(R, W, b^s, b^l).
7. b^s·b^l ∣ (R⁴²W)² (in ℕ).
8. Q > 0.
9. R⁴²W = UQ (in ℤ).
10. R⁷³⁰ ∣ Q.
11. 0 < C < R⁷⁰⁰.
12. |r| ≤ R.
13. |j| ≤ R.
14. rU + jV ≠ 0.
15. V ≤ U·R¹⁰ (in ℕ) or r ≠ 0.

**Conclusion:** R⁴²W ∤ C(rU + jV), in ℤ.

**What it takes from the other two files:**
- From Band.lean, `both` gives "V ≤ U·R²⁸ or U·R²⁸ ∣ V". It rests on:
  - `scale_power`: under hypothesis 7, scale(b^g, b^w, b^s, b^l) = b^((42g+w)·2 − (s+l)), an exact ℕ division with the ℕ subtraction justified by 7;
  - `compare_at`: for any exponents, b^v ≤ b^u·(b^g)^k or b^u·(b^g)^k ∣ b^v.
- From Separate.lean, `separate`, which is the same conclusion for integers R, U, V, Q, W, C, r, j under these hypotheses:
  - 2 ≤ R; U > 0; V ≥ 0; Q > 0;
  - R⁴²W = UQ; R⁷³⁰ ∣ Q;
  - 0 < C < R⁷⁰⁰; |r|, |j| ≤ R;
  - rU + jV ≠ 0;
  - V ≤ UR¹⁰ or r ≠ 0;
  - V ≤ UR²⁸ or UR²⁸ ∣ V.
- `separate` in turn uses:
  - `short`: |rU+jV| ≤ UR³⁰ when V ≤ UR²⁸;
  - `large`: R⁷³⁰ ∤ C(r−t) when R²⁸ ∣ t, r ≠ 0 and 0 < C < R⁷⁰⁰;
  - `lift` (Separate's own): R²⁸ ∣ t and R⁷³⁰ ∣ C(r−t) imply R⁷³⁰ ∣ Cr²⁷.
- Hypothesis 2 (g ≥ 1) gives R ≥ 2.
- Slack.lean is not used by `band_separate`. Its theorems:
  - `log_bound`: s ≥ 120000 implies s ≤ 2^⌊s/4⌋;
  - `tv_slack`: 16·40(3+⌊s/4⌋+m) ≤ sm for s ≥ 120000 and m ≥ 192;
  - `step_slack`: the 3000/3300 analogue of `transfer_slack`.

## Compared with the notes
- **194:** "all nine new theorems use only subsets of propext, Classical.choice, Quot.sound". This is confirmed: there are nine, and volume and minor use no Classical.choice.
- **196:** "no end-to-end Lean theorem". This is consistent: the file has ten supporting lemmas only.
- **198:** the files "do not compile an existence proof". This is consistent. The formal results named are `pooled` and `small_rate`, as stated.
- **200:**
  - "no dependency on other submissions": confirmed, since Separate imports only Mathlib.
  - `band_separate` holds the producer formula and the signed separation in one theorem: confirmed.
  - "for every integer base b ≥ 2": the theorem also needs g ≥ 1, which the notes' "any g ≥ 1" covers.
- I found no discrepancy between the notes and the Lean statements.

## Files (`contrib-checks/compile-2026-12-27c/`)
- **Logs:** `logs/`, 16 logs.
- **Our check file:** `eventeo/mine/CheckC.lean` (sha256 `84946f5d…`).
- **Scripts:** `eventeo/onew.sh` and `eventeo/wrap.py`, both unchanged.
- **Transfer:** copied by tar stream. Hashes are equal on both machines (compared as a whole listing). No binaries were copied.

## Unusual
- None.
- Nothing of ours is left running on ivory or on eventeo, and eventeo is off.
- `~/research/compile1227c/` stays on eventeo.
