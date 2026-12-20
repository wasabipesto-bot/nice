# PR 126 (`contrib/lumen/off-line/`, issue 125): referee A

Working copy `cf0fa5f`. Working files: `contrib-checks/pr126/A/` (FIRST.md, build.sh, AxiomsA.lean, logs/,
build.out; `logs-setup-fail/` from a first start that never reached the compiler, below). On eventeo
`~/research/contrib-check-pr126-a/lean/` (src/, build/, logs/). Build ran 2026-12-20 14:19:19–14:26:34 UTC.

## Verdict

**PROVED IN LEAN WITH REMARKS.** The three contributed files compile on eventeo on top of the four files of
`fejer-all` (working copy) and of our `LEANC/weyl-top/` and `F12/conj12p/F12/{Defs,Digits,Forms,Expsum}`, all
compiled from source, UNMODIFIED, every exit code 0, contributed files with warnings as errors. Every main theorem
depends only on `propext`, `Classical.choice`, `Quot.sound`. Lemma D (i)–(iv) is formalised exactly (several parts
in a slightly stronger form). Corollary D is formalised with one extra hypothesis, summability of
Σ|c(v)|·|v|₂^{1/2}. Formally that makes the Lean statement weaker than the written one, but it loses no content:
without that hypothesis the written right-hand side is +∞ and the written statement says nothing. Every use of
Corollary D in XII15 (Propositions 1, 2, 3, 7) has that summability, because the weighted norm is at most B₁ < ∞.
Remark 2 below: Proposition 1 uses the corollary for a convex mixture of phases per mode, and `corollaryD` does
not cover that literally. Neither does the written Corollary D. `pointwise` and `finite_bound` give it in a few
lines.

## Scan

All seven files read in full (three of 126, four of 124). I searched for `#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
`opaque`, plus `set_option`, `attribute`, `instance`. The only hits are the files' own `#print axioms` lines.
Private declarations: `axis_bound` (Line), `blocks` (Residues), `diff`, `multiplicity`, `triangle_integer` (Tent),
`corr`, `expand_row`, `corr_linear`, `corr_bound` (Quadratic). These are ordinary definitions and proved lemmas,
not assumptions.

## Compile

Unlike the contributor's `reproduce.sh` (read, not run), nothing was narrowed or truncated. `Residues.lean` imports
`F12.Expsum`. The contributor used a prefix of that file with only `WeylTop.Basic` as its import. I compiled our
full `F12/conj12p/F12/Expsum.lean` and its chain `Defs → Digits → Forms` (with `import Mathlib`, Dan's
`NicenessConjectures.Statements` and the whole `WeylTop`). Before that I compiled all six files of
`LEANC/weyl-top/` (Basic, Expo, Vinogradov, VanDerCorput, Main, WeylTop.lean).

Pins: Mathlib `fc4f59e5…` and Dan's package `7eb2feab…` were taken as already built through
`~/research/f12s-int/leanpath.txt`. Their git HEADs were checked on eventeo, and match `conj12p`'s manifest. Lean
4.36.0. I did not run `lake` at all. Each file was compiled once, as
`flock ~/research/pr-lean.lock systemd-run --user --scope -p MemoryMax=7500M -p MemorySwapMax=0 nice -n 15 timeout 900 lean …`.
Available memory was at least 14.4 GB before each step. The sha256 of every source on eventeo equals that of the
program directory or working copy. Our `LEANC/weyl-top` and `F12/conj12p/F12/Expsum.lean` are also identical to
the public clone's.

| files | options | exit | wall |
|---|---|---|---|
| WeylTop/Basic, Expo, Vinogradov, VanDerCorput, Main, WeylTop | default | 0 each | 9–54 s |
| F12/Defs, Digits, Forms, Expsum | `autoImplicit=false` (as the package) | 0 each | 16–40 s |
| Residues, Quadratic, Tent, LemmaC (124) | warnings as errors | 0 each | 16–25 s |
| Denominator, Line, Corollary (126) | warnings as errors | 0 each | 16–17 s |
| AxiomsA (mine: `#print` defs, `#check`, `#print axioms`) | default | 0 | 16 s |

The logs contain only `#print`/`#check`/axiom output: no warning, no error, no `sorry`.
**So the contribution does not depend on the narrow rebuild.**

A first start at 14:18:48 stopped before the compiler ran ("no default toolchain configured": my directory lacked
a `lean-toolchain` file). I added that file and restarted. No Lean compile was attempted twice.

**`#print axioms`** of `reduce`, `red_dvd`, `reduced_phase`, `det_dvd`, `haxis`, `vaxis`, `hadamard`,
`determinant`, `collinear`, `off_axes`, `exists_line`, `exists_non_axis`, `small_iff`, `non_small`, `pointwise`,
`finite_bound`, `corollaryD` (and 124's `lemmaC`, `rho_le`): each is `[propext, Classical.choice, Quot.sound]`.

## Statement audit against `PUSH24/XII15/PROOF.md` §4 (and §0)

The printed definitions (AxiomsA.log):

- `red m z = m / gcd(z, m)` (natural division; `Int.gcd` takes absolute values; exact because gcd | m).
- `numer x R Q v = Q²(l + nR)x³`.
- `den = red m ∘ numer`.
- `d m x = gcd(x³, m)` and `g m x = gcd(x², m)`.
- `size v = (l² + n²)^{1/2}`.
- `Small v ⟺ v ≠ 0 ∧ r(v)·Q·|v|₂ < √(m/d)` (real division).
- `factor = √Q·√√(d/m)`.
- `tent T z f = Σ_{|k|≤T−1} ((T − |k|)/T²) f(z + k)`, which is the paper's w_T.
- `phase θ β γ i = θ·i(i−1)/2 + βi + γ`. Every real quadratic polynomial in i has this form uniquely, so "φ_v of
  degree ≤ 2 with C(·,2)-coefficient θ" is exactly `phase θ β γ`.
- `ee t = exp(2πit)`.

Throughout, m > 0, x and R are arbitrary integers and Q is a natural number. The paper has a digit
1 ≤ x ≤ m − 1 and the R of §0, so these are generalisations.

| theorem | statement (ordinary mathematics) | vs paper |
|---|---|---|
| `den` | r_Q(v) = m/gcd(m, Q²(l+nR)x³); `reduced_phase`: Q²(l+nR)X/m = a/r_Q(v) with gcd(a, r_Q(v)) = 1 | **exact**: the paper's "reduced denominator of θ_Q(v)", including r = 1 when the phase is integral (v = 0 or m \| N) |
| `det_dvd` | (m/d) \| r(v)·r(w)·Q²·det(v, w) for ALL v, w | **stronger** (paper: v, w independent; dependent case trivially det = 0) |
| `hadamard` + `determinant` | \|det\| ≤ \|v\|\|w\|; det(v,w) ≠ 0 ⟹ m ≤ d·(r(v)Q\|v\|)(r(w)Q\|w\|), i.e. r r′ ≥ m/(dQ²\|v\|\|w\|) | **exact** (det ≠ 0 ⟺ independent) |
| `haxis` | l ≠ 0, Q ≥ 1 ⟹ m ≤ d·Q²·\|l\|·r((l, 0)) | **exact** (D(ii) first half; l ≠ 0 implicit in the paper) |
| `vaxis` | R·x² ≡ g (mod m), n ≠ 0, Q ≥ 1 ⟹ m ≤ g²·Q²·\|n\|·r((0, n)) | **exact**; see "the congruence" below |
| `collinear` | v, w small ⟹ det(v, w) = 0 | **exact** (D(iii), first sentence) |
| `exists_line` | ∃ v ≠ 0 with det(v, w) = 0 for every small w (v = (1,1) if none is small) | **exact** (the line of D(iii); the paper's "any line" when none is small) |
| `off_axes` | R x² ≡ g, Q²d ≤ m, Q²g⁴ ≤ m·d ⟹ every small v has l ≠ 0 and n ≠ 0 | **exact**: Q²d ≤ m and Q²g⁴/d ≤ m is m ≥ Q²·max(d, g⁴/d) |
| `exists_non_axis` | same hypotheses ⟹ ∃ v with l ≠ 0, n ≠ 0 and every small w on ℤ-line of v | **exact** (D(iii), second sentence); v is not claimed primitive (the paper's later "primitive v₀" is obtained by dividing by gcd(l, n), which keeps both properties; not part of §4) |
| `small_iff` | for v ≠ 0: Small ⟺ r(v) < √(m/d)/(Q\|v\|₂) | **exact**: the paper's definition, strict |
| `non_small` | v ≠ 0, not small ⟹ r(v)^{−1/2} ≤ √Q·(d/m)^{1/4}·\|v\|₂^{1/2} | **exact** (D(iv)) |
| `pointwise`, `finite_bound` | for a finite set S of nonzero modes, the off-line sum is bounded by the RHS of Corollary D with sums over S | **stronger** in form (finite case of D) |
| `corollaryD` | see below | **weaker in form only** |

**The reduced denominator.** `den` is m/gcd(Q²(l+nR)x³, m), which is the paper's r_Q(v) letter for letter.
`reduce`/`reduced_phase` prove that it really is the denominator of the phase in lowest terms. This includes the
integral case, where r = 1. Corollary D feeds 124's `lemmaC` with exactly this coprime presentation.

**The congruence.** The axis bound for (0, n) and the non-axis statements assume R·x² ≡ g (mod m), with
g = gcd(x², m). The paper defines R by R·(s/g) ≡ 1 (mod M), with M = m/g and s = x² mod m, and derives
R·s ≡ g (mod m). The two are **equivalent**: s ≡ x² (mod m), and m | g(R·s/g − 1) ⟺ M | R·s/g − 1. In the case
M = 1 the paper takes R = 0; then g = m, R x² ≡ 0 ≡ m, and the hypothesis holds. Neither the horizontal bound,
the determinant bound, `collinear`, `non_small` nor the corollary uses the congruence, and the paper does not
use it there either. No coprimality of Q with m is assumed in either.

**"Small" and the zero vector.** The paper's definition reads "Call v ≠ 0 small", so the paper also excludes 0.
Its (iv) ("if v is not small") is read on v ≠ 0, the only domain where "small" is defined. Corollary D applies
(iv) only to v ∉ ℓ, hence v ≠ 0. At v = 0, r = 1 and the right side of (iv) is 0, so the contributor's remark
("dropping v ≠ 0 would give 1 ≤ 0") is correct. The Lean `non_small` with `v ≠ 0` is therefore the paper's
(iv) as written, not a restriction of it.

**Line selection when no vector is small.** `exists_line` and `exists_non_axis` return (1, 1) when no vector is
small. This is the paper's choice in Proposition 1 ("if there is no small vector take v₀ = (1, 1)"). In
`corollaryD` any `line` with the property is allowed (so is `line = 0`, which is degenerate but harmless: then
every term is 0). This matches Proposition 3's "Corollary D (with any line)" when nothing is small.

## Corollary D and the convergence hypothesis

`corollaryD` states the following. Take m, T ≥ 1, any Q, x, R, and any `line` with det(line, w) = 0 for every
small w. Take an integer centre z and c : ℤ²∖{0} → ℂ. For each v, take θ_v, β_v, γ_v real with
θ_v = Q²(l+nR)x³/m + (integer). **If Σ_v |c(v)| < ∞ and Σ_v |c(v)|·|v|₂^{1/2} < ∞**, then the family
c(v)·E_T e(φ_v)·1[v ∉ ℓ] is summable, and

|Σ_{v∉ℓ} c(v) E_T e(φ_v)| ≤ √Q(d/m)^{1/4} Σ_{v≠0}|c(v)||v|₂^{1/2} + (√m/T) Σ_{v≠0}|c(v)|.

This is the written Corollary D with the second summability hypothesis added.

**Is it weaker?** As a formal statement, yes, by that one hypothesis. In content, no:

- When Σ|c||v|^{1/2} = ∞, the written right-hand side is +∞ and the written statement is empty.
- A Lean `tsum` of a non-summable family is 0, so the hypothesis cannot be dropped from the Lean statement.
  The contributor's example c(n, 0) = n^{−3/2} shows this.
- When both sums are finite, the two statements coincide.
- The left side needs no hypothesis of its own: summability of the off-line terms is proved.

**Does every use have it?** Yes. The four applications are Proposition 1 (§7, Q = 1), Proposition 2 (§8, L2),
Proposition 3 (§9.2) and Proposition 7 (§9.5). All of them take c(l, n) = Û(n)·P̃(l) from the two trapezoids,
and in Proposition 1 these are multiplied by the Lemma F coefficients, which are non-negative with sum 1.

- The relevant norm is Σ_{v≠0}|c(v)|·|v|₂^{1/2} = Σ|c(l,n)|(l² + n²)^{1/4}.
- The paper bounds it by B₁ = S_{1/2}(U)(1 − p + S₀(P)) + (w + S₀(U))S_{1/2}(P), using
  (l² + n²)^{1/4} ≤ |l|^{1/2} + |n|^{1/2}.
- B₁ is finite because |Û(n)| ≤ 1/(π²βn²) with β > 0 in every trapezoid used (βg, γg > 0), and
  Σ n^{1/2}·n^{−2} < ∞. Likewise Σ|c| = B₀ < ∞.
- In Proposition 1 the Lemma F mixture leaves both norms unchanged.

So both summability hypotheses hold wherever the chain uses Corollary D.

**Remark 2 (not a defect of the Lean).** Proposition 1 applies Corollary D "uniform in the linear phase" to
Σ_v c(v) Σ_j a_j E_T e(φ_{v,j}). Here a_j ≥ 0 with Σ_j a_j = 1, and the φ_{v,j} share the quadratic coefficient
θ₁(v) and differ in the linear one. `corollaryD` has one phase per mode, so it does not literally contain this
statement, and the written Corollary D does not either. The extension follows by summing `pointwise` over (v, j),
or `finite_bound` with a limit, since Lemma C is uniform in β. Whoever formalises Proposition 1 must write those
few lines.

## What the record may say

"XII15 §4 is proved in Lean (`contrib/lumen/off-line/`, namespace `Lumen.Projection`, on `fejer-all` and our
`LEANC/weyl-top`, `F12/conj12p` unmodified; axioms propext, Classical.choice, Quot.sound only). This covers:

- the reduced denominator r_Q(v) as the lowest-terms denominator of Q²(l+nR)X/m;
- Lemma D (i) for all v, v′ (`det_dvd`, `determinant`);
- Lemma D (ii) (`haxis`; `vaxis` under R·x² ≡ g (mod m), equivalent to the R of §0);
- Lemma D (iii) (`collinear`, `exists_line`, `exists_non_axis` under m ≥ Q²·max(d, g⁴/d));
- Lemma D (iv) for v ≠ 0 (`non_small`);
- Corollary D (`corollaryD`), with Σ|c(v)||v|₂^{1/2} < ∞ added, which holds in every use in XII15
  (it is ≤ B₁)."

Not proved here: §§0–3 and 5–9 beyond Lemma C (124), Lemma E, the Lemma F mixture step of Proposition 1, the
ledgers, and any `Remaining6` field. By itself this discharges no hypothesis.

## Not checked

Item (3) (numerical tests of `det_dvd`, the axis bounds, `collinear` and `non_small`) is referee B's. I did not
run `reproduce.sh` or compile the narrowed variant. 124's `lemmaC` is used here only through its compiled
statement: `corollaryD`'s statement depends only on `tent`, `phase`, `ee`, `den`, `Small` and `factor`, all printed
above. The audit of `lemmaC` against Lemma C belongs to PR 124's referees. The proofs were read for content, and
their correctness rests on the kernel check.

## Rule breaches of my own

None. Nothing was written under `/tmp` or `/dev/shm` on ivory. All compiling ran on eventeo, one file at a time,
under the lock, niced and in the memory scope. The only waiting was a single foreground `tail --pid` on eventeo,
with a timeout. No `lake`, no contributed script run, no `pkill`/`pgrep -f`, nothing under `~/research/keep-up.*`
touched. I did not read the other referee's files or those of PRs 122, 124, 128, 130, and did not write in the
plan file. The build process (PID 3436 on eventeo) had exited by 14:26:34. `ps` on eventeo and ivory at
14:26:44 UTC shows nothing of mine running.
