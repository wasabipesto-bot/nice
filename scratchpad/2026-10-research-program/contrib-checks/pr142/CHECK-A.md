# PR 142 (`contrib/lumen/unit-pairs/`, issue 141): referee A

Working copy `d6fdf73`. Working files: `contrib-checks/pr142/A/` (FIRST.md, Check142.lean, consts.py + consts.out,
compile.sh, logs/). Lean on eventeo in `~/research/pr142-a/`. Times are from `date -u` on eventeo or ivory in the
same calls (05:17:40 UTC at the start, 05:24:05 UTC after the last run).

## Verdict

**PROVED AS STATED (in Lean).** `wide`, `no_long` and `c12_65b` compile against our full package unmodified,
without warnings, with axioms exactly `[propext, Classical.choice, Quot.sound]`. `Lumen.UnitPairs.c12_65b h` has
syntactically the same type as the field `F12S.Remaining10.c12_65b`, and the field implies `Ordinary` by a one-line
proof, so replacing the field by `Ordinary` only weakens the hypothesis set. The number of fields is unchanged.

## Recordable statement

For every m ≥ 16,000,000, 1 ≤ x < m with gcd(x, m) = 1 and Z ∈ {±1, ±2} with m | x³ − Z³, and H = m/gcd(m, x − Z):
if 65 ≤ H ≤ 231 (|Z| = 1) or 65 ≤ H ≤ 159 (|Z| = 2), then neither end of x in base m + 1 is long (`¬ Long (m+1) x`).
There is no upper bound on m, and no use of C12.62, C12.64 or any `Remaining*` field. Consequence (Lean):
`Ordinary → Remaining10.c12_65b`, where `Ordinary` is the field with its two cube-congruence disjuncts (caps 231
and 159) deleted. Nothing else is changed: same quantifiers, the same `16000000 ≤ m`, `1 ≤ x`, `x < m`, coprimality,
`Z ∈ [1,-1,2,-2]`, and disjuncts (|Z| = 1 ∧ H ≤ 100) ∨ (|Z| = 2 ∧ H ≤ 64), with the same conclusion.

`no_long` (more general): m = D·H (integers), H odd, Range H u (65 ≤ H and (u = 1, H ≤ 231) or (u = 8, H ≤ 159)),
x³ = mA + v with v = ±u, plus the same conditions on m and x: no long end.

## Lean

- Files read in full: `Rectangle`, `Placement`, `FourPairs`, `Shifts`. Scan for `#eval run_cmd IO unsafe initialize
  implemented_by extern elab macro syntax native_decide sorry admit axiom opaque`: the only hits are the four
  `#print axioms` lines (FourPairs:65, Shifts:84–86). Clean.
- Package: the 118 `.lean` sources of `F12S/conj12s/` are hash-identical with `~/research/f12s-int/` (the program
  directory also holds `int-tools/CheckInt8.lean` and `CheckInt9.lean`, which are not package modules). That build
  ended with status 0 at 2026-12-20T18:40:31Z. Its `build/` contents (118 oleans) were copied into
  `~/research/pr142-a/build/`. The links in `.lake/packages` point to the same targets, and `LEAN_PATH` comes from
  its `leanpath.txt`. Each file was compiled once with `flock ~/research/pr-lean.lock systemd-run --user --scope
  (MemoryMax=7500M, MemorySwapMax=0) nice -n 10 timeout 900 lean -o build/F.olean src/F.lean`. There was no
  `lake update`, no `lake exe cache get` and no `lake build`.
- Exit codes: Rectangle 0, Placement 0, FourPairs 0, Shifts 0, Check142 0. (A first Check142 attempt exited 1
  because of a syntax error of mine, a doc comment before `run_meta`, and was fixed.) No warnings in any log.
- `#print axioms`: `no_long`, `factor`, `wide`, `c12_65b`, and my `check142_replace`, `check142_exact` and
  `check142_ordinary` each give `[propext, Classical.choice, Quot.sound]`.
- Type checks (`A/Check142.lean`):
  1. A `run_meta` takes the type of the projection `F12S.Remaining10.c12_65b` (∀ self, T) and the type of
     `Lumen.UnitPairs.c12_65b` (∀ h, T′). It checks that neither body mentions its bound variable and that
     T == T′ as `Expr`. Output: "field type and theorem conclusion are syntactically identical Exprs".
  2. `{ R with c12_65b := Lumen.UnitPairs.c12_65b h } : Remaining10` elaborates, and
     `(type_of% R.c12_65b) := c12_65b h` elaborates.
  3. `check142_ordinary (R : Remaining10) : Ordinary` is proved by
     `R.c12_65b … (ha.elim Or.inl (fun h => Or.inr (Or.inr (Or.inl h))))`.
- What Lean proves: the whole of `wide`/`no_long`, down to the package's own `F12S.Long`. The link from the cube
  labels to `Long` goes through `Lumen.Dyadic.Blocked.short` (Pairs, #134, already in the package). Nothing is
  left in writing. The contributed `reproduce.sh` builds a narrow slice by `sed` extraction. Nothing here depends
  on it: I compiled against the full files, and I did not run it.

## Constants recomputed (own code, `A/consts.py`, exact integers and fractions, eventeo `nice -n 15`)

- W = uH²: 65H ≤ W ≤ 202,248 over all of Range. The maximum is at (u, H) = (8, 159) and the minimum is 4,225.
- Drift: 625·4(m+1)m·8D ≤ 154·2m³ given 65D ≤ m. This reduces to 20000(m+1) ≤ 20020m, i.e. m ≥ 1,000. The actual
  maximum of |Δ|/T at m = 16·10⁶ is 0.2461539, at (8, 65), against the bound 154/625 = 0.2464.
- Placement: WJ ∈ ((m−W)/2, (m+W)/2], so 493m ≤ 1000WJ ≤ 507m follows from 500W ≤ 7m, which holds for
  m ≥ 14,446,286 at W = 202,248. This is the binding requirement on m, and it sits below 16·10⁶. I checked it
  exhaustively over one full period of m mod 2W from 16·10⁶ for every (u, H): WJ/m ∈ [0.493827, 0.506173], and
  100JH ≤ m holds throughout.
- Positions: q = k + (J+1)H + 2D with k ≤ H+1 gives 10(q+5) ≤ m for m ≥ 7,902 (generic). The largest observed
  value of 10(q+5)/m is 0.385. Also 2 ≤ k ≤ H+1.
- Rectangle (the binding uniform constant): failures force |w| ≤ 2·154/625·T = 2464/5000·T, while the half-turn
  gives |w| ≥ 2465/5000·T. **The margin is 1/5000·T.** It holds because the drift bound and the placement bound are
  both slack: the actual combined margin, min WJ/m − 2|Δ|/T at m = 16·10⁶, is 0.00664 at (u, H) = (8, 65) (H = 65,
  u = 8 is the binding case, as the assignment guessed). For H that can actually occur (prime factors 3 (once) or
  p ≡ 1 mod 3, the smallest being 67), the binding case is (8, 67) with margin 0.0213.
- Identities, on random big integers: Δ = 4(m+1)mlDv modulo (m+1)T whenever H | X(l(2k+2D)−1)+2A, and
  k ∈ [2, H+1] solves it. The mixed second difference equals 2m²vJH² + T(X+A)JH² exactly.
- Factor lemma (H | x²+xZ+Z², H odd): all 28,742 cases with m < 3,000 and Z = ±1, ±2 pass.

## Coverage of C12.65 (b)

The written C12.65 (b) (`unit-residuals/NOTES.md`) covers Z = ±1 with h ≤ 100, or h ≤ 231 if x³ ≡ Z³, and Z = ±2
with h ≤ 64, or h ≤ 159 if x³ ≡ Z³. The "enlarged denominator ranges" are the two cube-congruence caps 231 and
159. The proof of `c12_65b` splits the cases as follows:

- H ≤ 64 is handled by `Ordinary` (it satisfies both small caps).
- Otherwise each of the four disjuncts goes to `Ordinary` or to `wide`.
- At |Z| = 1 with 65 ≤ H ≤ 100 and the congruence, both apply. The overlap is harmless.
- The disjunct (|Z| = 2, H ≤ 64) with H ≥ 65 is vacuous.

So `Ordinary` and `wide` together cover everything the field states, and Lean checks this. As before, the field
has no upper bound on m: the written proof covers m < 10⁹ with the certificate, and above that relies on C12.62.
`wide` itself needs no bound.

## Not checked

- The "Size of the part removed" table (row and bit counts from `verify.cpp` loops) is labelled "for scale only"
  and plays no part in the proof. Not recomputed.
- `controls.py` and `reproduce.sh` were not run (rule).
- No real-modulus digit controls (assigned to B).

## Rule breaches of my own

None. On ivory I only read files, hashed sources and made two tiny text edits to my own files. Nothing was written
under `/tmp`. I did not write to the plan file, as the assignment overrides the brief there. Nothing of mine is
running on ivory or eventeo (checked 05:24:05 UTC).
