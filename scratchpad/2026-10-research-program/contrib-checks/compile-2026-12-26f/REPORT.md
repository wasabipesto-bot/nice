# Lean compile of two contributed files: Match and Dual (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

**Result: `Match.lean` and `Dual.lean` both compile with exit 0 and no warnings. Our two check files also compile with
exit 0 and no warnings. All ten public theorems use only propext, Classical.choice and Quot.sound; `matchDigit` uses
only propext and Quot.sound. The scan found nothing that executes code or weakens a proof: there is no `decide`,
`sorry`, `axiom` or `set_option`, and the only hits are each file's own `#print axioms` lines. Both files state
elementary ingredients. `Match` has a carry-equation fact, three polynomial identities and one gcd-sum inequality over
ℕ. `Dual` has a polynomial identity, a rational identity, four derivative formulas and linear arithmetic on exponents.
Every link to bases, digits, exponential sums or the theorems of the notes is in the docstrings only; none is in a Lean
statement.**

Times are from `date -u` in the logs. eventeo ran four compiles:

| file | start (UTC) | end (UTC) |
|---|---|---|
| Match.lean | 19:25:01 | 19:25:04 |
| Dual.lean | 19:25:10 | 19:25:18 |
| CheckMatch.lean | 19:25:19 | 19:25:27 |
| CheckDual.lean | 19:25:28 | 19:25:33 |

The sources are a tar-stream copy (`git archive`) of `contrib/lumen/matched-digits/Match.lean` (76 lines) and
`contrib/lumen/dual-band/Dual.lean` (78 lines). They come from the public working copy at `origin/main` =
`1bdd4de4ee594a507add1b397fa0be5afaa918bc`, fetched before the copy. Neither file was edited. The contributed
`reproduce.sh` and `check.py` were not run. `NOTES.md` was read only for the statements and the sentences quoted below.

eventeo was already up at 19:24:37 UTC (up 4 minutes, load 1.43), so it was not woken. Our hold file
`~/research/keep-up.compile1226f` existed from 19:24:42 to 19:26:13 UTC. At 19:26:14, `off_if_idle.sh` printed that
eventeo stays up because of another job's hold file, and did nothing. That is expected. Nothing else on eventeo was
touched.

## sha256 (ivory = eventeo)

| file | sha256 |
|---|---|
| matched-digits/Match.lean (`git show origin/main:` on ivory; `src/` on eventeo; also in the log) | 7a8333d6d573a00046f844c078b302cdf3b6590507d4e1711a46c28f002cfb5e |
| dual-band/Dual.lean (same) | 200d6e69317dc7cbec9ff3c899dbca2ea64d610fe54632aca5d6690abcd0c2a1 |
| CheckMatch.lean (ours) | 225bf11dcae707ebec68a9da0aeab2069eef0a1bc846f01a3a9cddeb4dc84bd9 |
| CheckDual.lean (ours) | d106961d984295e704e52fc775baa28b517c60e599490525158c63387ca6c6ad |
| logs/Match.log | 5f38396d26b726883e795d08cff03af5326b0737b876f8f83757f9f14f9dbaac |
| logs/Dual.log | 732d4a40141cbfed218d4e894339ced146ff0d90e7bb3de435e6a76921d85cc0 |
| logs/CheckMatch.log | fc338510cec60e0d5c5ee16d934b1086f3c44d5bb7648977a98541289377859c |
| logs/CheckDual.log | 26d6c81f4d3d5de206bdd46a04415cd3b1beced60a7b68d0c643227b897050f8 |
| one.sh (same as in compile-2026-12-26e) | be37ad5ddacef17f3ec267ff5c2c452ff0dfa11cb67afd8166c2431c362dc919 |
| wrap.py (same as in compile-2026-12-26e) | f03671641413347f460a9ea7fe7940ec35ab172f74eaea6d1231493325871b8c |

## Set-up

- **Copied files:** `~/research/compile1226f/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`
  (v4.36.0), `leanpath.txt`, `one.sh` and `wrap.py` from `~/research/compile1226e/`. `cmp` found all six identical.
- **Package links:** the `.lake/packages` links were copied with `cp -P`. All ten point to the same targets as those of
  `compile1226e` (checked with `readlink`).
- **Memory:** 15 GB total, 14 GB available (logs).
- **Compile command:** each compile ran in its own tool call as `one.sh <dir> <F> [mine]`, that is `flock
  ~/research/pr-lean.lock nice -n 10 timeout 900 python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean` with
  `LEAN_PATH=<dir>/build:$(cat leanpath.txt)`. The ssh call around `one.sh` also had an outer `timeout 570`. It did
  not fire.
- **Lock:** no call timed out waiting for the lock. For Dual, the log spans 8 s against a wall time of 3.3 s, so that
  call may have waited a few seconds for the lock.
- **No builds:** no `lake update`, no cache get, no `lake build`.
- **Warnings:** `-DwarningAsError` was not passed, but no log contains "warning", "error" or "sorry" (`grep -ci` gives
  0 in all four).
- **Imports:** every import resolved in our Mathlib, including `Mathlib.Basic.Real.Basic` in Match.

| file | exit | warnings | wall (wrap.py) | peak RSS |
|---|---|---|---|---|
| Match.lean | 0 | 0 | 1.7 s | 1.80 GiB |
| Dual.lean | 0 | 0 | 3.3 s | 2.52 GiB |
| CheckMatch.lean (ours) | 0 | 0 | 1.4 s | 1.77 GiB |
| CheckDual.lean (ours) | 0 | 0 | 1.9 s | 2.47 GiB |

The logs were copied to `logs/` by tar stream, with sha256 equal on both sides. Our check files are in `eventeo/mine/`,
and `one.sh` and `wrap.py` are in `eventeo/` (tar stream, sha256 equal).

## Scan (rule 5 of BRIEF-CHECK)

- All 76 + 78 lines were read and searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab,
  macro, syntax, native_decide, sorry, admit, axiom, opaque, set_option and decide.
- The only hits are the files' own `#print axioms` lines: Match 71–75 and Dual 73–77.
- There are no attributes, no definitions, no `decide` and no `set_option`.
- Match has one `private theorem`, `countMultiples` (lines 31–43). Only `averaged` uses it.
- The tactics are `ring`, `field_simp`, `linarith`, `nlinarith`, `omega`, `simp` and term proofs. `↓reduceIte` (Match
  line 54) is a simp procedure for `if True then … else …`, not `decide`.

## Axioms (`#print axioms`; identical in the compile and check logs)

- `matchDigit`: propext, Quot.sound.
- `centered`, `translate`, `slope`, `averaged` (Match) and `stationary`, `tails`, `chain`, `shifts`, `cutoff` (Dual):
  propext, Classical.choice, Quot.sound.
- The private `countMultiples` cannot be named from another module. Its axioms are included in those of `averaged`.

## What Match states (as `#check` prints it, namespace `Lumen.Match`)

- **`matchDigit`:** ∀ {b x y c k : ℕ}, 2 ≤ b → y < b → c ≤ 1 → k ≤ 1 → x + y + c = x + b * k → y = 0 ∨ y = b − 1. If
  y + c = b·k with y < b and c, k ∈ {0, 1}, then y is 0 or b − 1. Here − is truncated subtraction, but b ≥ 2, so b − 1
  is the ordinary value.
- **`centered`:** ∀ n s : ℝ, (n+s)³ − n³ = 3s((n + s/2)² + s²/12). This is a ring identity.
- **`translate`:** ∀ n s d r : ℝ, (n+s+dr)³ − (n+s)³ − 3dn²r = 3dr(2ns + s²) + 3(n+s)(dr)² + (dr)³. This is a ring
  identity.
- **`slope`:** ∀ n d u : ℝ, (n+du)³ − n³ = u(3dn² + 3d²un + d³u²). This is a ring identity.
- **`averaged`:** ∀ D H m : ℕ, 0 < m → 0 < D → ∑_{h ∈ [1, H]} gcd(D·h, m) ≤ D·(τ(m)·H), where τ(m) =
  `m.divisors.card`.
- **`countMultiples`** (private): for e > 0, #{h ∈ [1, H] : e ∣ h}·e ≤ H.

## What Match does not state

The notes (§7) say: "Match.lean proves the necessary digit condition given the carry equation, the centered cube
difference, the common-slope expansion and its correction, and the averaged gcd inequality with the number of divisors
for any common positive integer frequency." Each ingredient in turn:

- **Digit condition (`matchDigit`).**
  - Hypotheses: the carry equation x + y + c = x + b·k, with y < b, c ≤ 1, k ≤ 1 and b ≥ 2.
  - Derived: y ∈ {0, b − 1}. The x on both sides cancels, so this is the statement y + c ∈ {0, b}.
  - Not in Lean: no digit function (`Nat.digits`, or d_i of the notes), no addition of numbers, no position. The
    statement does not derive the carry equation from a digit that "has not changed"; it assumes it.
- **Centered cube difference (`centered`).**
  - This is an identity only. The docstring's "before taking the positive square root" is the scope: no square root,
    branch or inverse occurs.
- **Common-slope expansion and correction (`translate`, `slope`).**
  - These are identities only. The docstring of `slope` says "gives the slope up to the indicated error", but no
    inequality or error bound is stated.
  - "One common slope" means only that the same d appears in both terms. Nothing makes n, s, d, r, u integers or ties
    them to samples or shifts.
- **Averaged gcd inequality (`averaged`).**
  - Hypotheses: m > 0 and D > 0, both natural numbers.
  - Derived: the sum bound above. The proof uses gcd(Dh, m) ∣ D·gcd(h, m) ≤ D·Σ_{e∣m, e∣h} e, then counts multiples.
  - "Common positive integer frequency" is the reading of m > 0, with D·h as a linear shift. As the notes themselves
    say, a shift-dependent frequency and m = 0 are not covered.
  - No exponential sum, Gauss sum or frequency occurs.
- **In sum:** nothing ties b to an admissible base or to L, N or the cube. No digit, word, exponential sum, probability
  or the matched-digits theorem appears.

## What Dual states (as `#check` prints it, namespace `Lumen.Dual`)

- **`stationary`:** ∀ v y h : ℝ, v(y+h)³ − 3vy²(y+h) = −2vy³ + vh²(3y + h). This is a ring identity.
- **`tails`:** ∀ {x j : ℝ}, x + j ≠ 0 → x − j ≠ 0 → 1/(x+j) + 1/(x−j) = 2x/((x+j)(x−j)).
- **`chain`:** ∀ c β t a x : ℝ, β < x → the following four HasDerivAt statements at x, writing √ for `Real.sqrt`:
  - d/dy [c·((y−β)√(y−β)) + ty + a] = (3c/2)√(x−β) + t;
  - d/dy [(3c/2)√(y−β) + t] = (3c/4)(√(x−β))⁻¹;
  - d/dy [(3c/4)(√(y−β))⁻¹] = (−3c/8)((√(x−β))³)⁻¹;
  - d/dy [(−3c/8)((√(y−β))³)⁻¹] = (9c/16)((√(x−β))⁵)⁻¹.
- **`shifts`:** ∀ {x : ℝ}, 1/3 ≤ x → x ≤ 2/3 → with l := 1 − 3x, i := −l/7 and j := −2l/7:
  - 0 ≤ i, i ≤ j and j ≤ x;
  - −2i = 2l/7, −j = 2l/7 and (l+i+j)/2 = 2l/7;
  - −x − (l+i+j)/2 ≤ 2l/7;
  - (x−1)/2 + l/14 = −3/7 + 2x/7.
- **`cutoff`:** ∀ a : ℝ, a + 2(−3/7 + 2a/7) < 0 ↔ a < 6/11.

## What Dual does not state

The notes (§6) say: "Dual.lean checks the polynomial identity for the stationary substitution, cancellation of the
paired reciprocals, the full chain of four derivatives of c(x−β)√(x−β)+tx+a₀ on x>β, all terms of the exponent
calculation for (6), and the strict 6/11 comparison." Each ingredient in turn:

- **Stationary substitution (`stationary`).**
  - This is an identity in three reals. No stationary point, phase or sum occurs.
- **Paired reciprocals (`tails`).**
  - Hypotheses: x ± j ≠ 0. Derived: the identity.
  - The docstring's "integer endpoints" are not in Lean; x and j are reals. No sum of tails and no cancellation
    estimate is stated.
- **Four derivatives (`chain`).**
  - Hypothesis: β < x. Derived: the four HasDerivAt formulas, which are correct for (x−β)^{3/2} differentiated four
    times.
  - c is an arbitrary real. The docstring's c = −2N/(3√(3v)) is not in Lean.
  - Not in Lean: the notes' sign and size statement for Φ⁽⁴⁾ (between a multiple of Λ and O(b⁵Λ) on the interval of
    (5)), any bound on any derivative, and the second-derivative test or van der Corput step that uses these
    derivatives.
- **Exponent calculation for (6) (`shifts`).**
  - Read with v = N^x, Λ = N^l, H₁ = N^i and H₂ = N^j, the conjuncts are the exponent comparisons of §4:
    - 1 ≤ H₁ ≤ H₂ ≤ v;
    - H₁⁻² = H₂⁻¹ = (ΛH₁H₂)^{1/2} = Λ^{2/7};
    - v⁻¹(ΛH₁H₂)^{−1/2} ≤ Λ^{2/7};
    - the summation-by-parts exponent √(v/N)·Λ^{1/14} = N^{−3/7+2x/7}.
  - All of this is linear arithmetic in one real x ∈ [1/3, 2/3]. No N, power, floor, N^{o(1)} factor or sum occurs.
  - Two terms of that calculation are not among the conjuncts, so "all terms" is not literally so:
    - the bare v⁻¹ term (−x ≤ 2l/7, which is true for x ≥ −2);
    - the comparison of 1/√(Nv) with N^{−3/7}v^{2/7} (−(1+x)/2 ≤ −3/7 + 2x/7, which is true for x ≥ −1/11).

    Both are trivially true on the range, so nothing false is claimed. They are simply not in Lean.
  - The Weyl–van der Corput differencing inequality behind (6), and (6) itself, are not stated.
- **6/11 comparison (`cutoff`).**
  - This is a linear equivalence. Its left side is (11a − 6)/7 < 0, the large-frequency exponent of §5 ("Location of
    the cutoff").
  - That this exponent governs the total-variation bound is not in Lean.
- **In sum:** nothing ties v, y, x, j, c, β, t, a or l to bases, digits, N = b^L, an exponential sum or the
  total-variation theorem of the notes. The file is the calculus and exponent bookkeeping of the written argument, not
  its analysis.

## Anything unusual

- Nothing in the compiles.
- `matchDigit` uses no Classical.choice, because its proof is `omega` over ℕ. This is a subset of the usual three
  axioms, not a concern.
- `Dual.lean` names its exponent variable x in `shifts`, as in v = N^x. In `chain`, x is the point of differentiation
  instead. The two are unrelated in Lean.
- eventeo had been up for 4 minutes when this job began, with another job's hold file present and another job's `lean`
  running under the shared lock at the end. That job is not ours and was not examined.
- No processes of ours are left on ivory or eventeo. `~/research/compile1226f/` stays on eventeo.
- The harness declined the agent's write of this report; it was returned as text.
