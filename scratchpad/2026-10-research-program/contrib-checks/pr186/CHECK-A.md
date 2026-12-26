# Pull request 186 (issue 185, `contrib/lumen/lean-windows/`): referee A

Read at the public repository's `b285da11` (written 2026-12-26 21:26 UTC by `date -u`). Lean not compiled by me (a
separate agent compiles). My files: `contrib-checks/pr186/A/` (`FIRST.md`, `check_a.py`, `out_check_a.txt`; the
script ran once on the M4, one niced foreground process, exit 0).

## Verdicts (differences, vacuous hypotheses and counterexamples first)

**No difference between a Lean statement and the notes; no vacuous or too-strong hypothesis; no hypothesis that
assumes a counting or geometric step; no counterexample.** Two limits of content (not defects), reported first:

1. **Empty where the trivial count already wins.** mn ≤ (b − 1)·B² always. Exact thresholds (`out_check_a.txt`):
   the covered part (m ≤ 100H or n ≥ 11H) says nothing beyond the trivial count at s = 0 (any b), at s = 1 for
   b ≤ 1000, at s = 2 for b ≤ 15, at b = 2 for s ≤ 10, at b = 3 for s ≤ 5. **In the strip b ≥ 210, 1 ≤ s ≤ 7 the
   covered part has content at s = 2..7 for every b ≥ 210, and at s = 1 only for b ≥ 1001**; at s = 1,
   210 ≤ b ≤ 1000 all the content of the size bound lies in the uncovered range.
2. **The uncovered range m > 100H, n < 11H is non-empty** (has rectangle sizes above the bound) from s = 1 at
   b ≥ 64, s = 2 at b ≥ 14, s = 3 at b ≥ 8, …, b = 2 from s = 14: it is exactly the few-columns, many-prefixes case.

| Statement | Lean says what the notes say? | Argument |
|---|---|---|
| `windows` | Yes, and more: any integer B ≥ b, X ⊂ [0, bB) (no lower bound), Y ⊂ [0, B), m⁶ ≤ 10¹²·b·B³ (= m ≤ 100H), ⇒ (mn)³ ≤ 10⁹·b·B³ | sound (re-derived) |
| `rectangle` | Yes: B = b^s, s ≥ 0, X ⊂ [b^s, b·b^s); s = 0 done directly (n ≤ 1, m³ ≤ 10⁹·b) | sound |
| `extended` | Yes: `Covered (b·B³) m n` ⟺ m ≤ 100H ∨ n ≥ 11H ∨ m ≤ 9n exactly (sixth powers of naturals, H⁶ = bB³) | sound |
| `lists` | Yes: Nodup lists, `block` = s digits from position 2s+1; block equality ⇒ window equality (the needed direction) | sound |
| `oddLength` | Yes: matches pinned `rootLen`, `dig`, `joinWindow`, `JoinInput` by my reading (below); hypothesis L odd | sound |
| "Result" | Yes; "m ≤ 9n" is redundant as the notes say (m > 100H, n < 11H ⇒ 9n < 99H < m) | sound |

## (a) The statement against the record

- Quantifiers: ∀ b ≥ 2, s ≥ 0, finite X ⊂ [B, bB), Y ⊂ [0, B); hypothesis ∀ x, u ∈ X, ∀ y ∈ Y: W(x, y) = W(u, y)
  with W(x, y) = ⌊(xB + y)³/(bB²)⌋ mod B. This is (W\*) at e = 1 exactly as `W3/C4-PROVE.md` §1 defines it
  (W = ⌊n³/b^L⌋ mod B, n = xB + y, b^L = b·B² when L = 2s + 1) and as C4.23 states it (same floor, modulus, ranges);
  C4.23 adds |Y| ≥ 2, this has no lower bound on n.
- Against the record: consistent with C4.23 (b ≤ 209, every s ≥ 1, 1000: stronger than this there), C4.25 (b ≥ 210,
  s ≥ 8, 1000: stronger), C4.26/C4.27 (strip, K = 2^(2^96035), 1000 under condition (A)): **new in the strip
  b ≥ 210, 1 ≤ s ≤ 7 only for the covered sizes at bases without condition (A)**, i.e. constant 1000 there instead of
  K; the uncovered sizes keep K. Nothing contradicts the record.

## (b) The Lean statements, read one by one

- `window b B x y := (x*B+y)^3 / (b*B^2) % B` (ℕ): W, no truncated subtraction; floor division as in the record.
- `Edge`, `Point` (ℤ structures): Point = (y, z) with −q ≤ Ay² + Ly + C − qBz ≤ q; Edge = (h > 0, 9h ≤ B, a, r)
  with |qBr − ha| ≤ 2q. `Same` = h·r′ = h′·r (equal rational slopes). `flip`, `trans`, `tilt`, `lock`,
  `betweenEdges`, `productBound`: the determinant test and its two consequences as in the guide.
- `shortEdge`, `exclude` (two short triples, a sparse middle triple ⇒ False), `gap` (an integer averaging lemma),
  `rank`/`rankMem`/`rankGap` (sorted ranks via `orderEmbOfFin`, rank gap ≥ index gap), `pair`, `pack`, `sizes`,
  `scales`, `curvature`, `smallSpan`, `pointExists` (the strip from equal windows, both remainders), `countY`.
  Every hypothesis of these is either a structural fact or a numerical inequality proved by `scales`; none is
  supplied from outside by the main theorems except the window equality and the size condition.
- Main theorems: as in the table. Naturals: the only subtractions are `k-1` inside `reduce` (k > 100) and
  `L-s-1`, `L-s` in `oddLength` (rewritten to s, s+1 under L = 2s+1); no hypothesis is weakened by them. Divisions:
  only in `window` (intended floor), in `t`, `p` (intended floors) and `(b+3)/5`, `L/2` (pinned).
- `Covered` vs "m ≤ 100H or n ≥ 11H": m⁶ ≤ 100⁶R ⟺ m ≤ 100H and 11⁶R ≤ n⁶ ⟺ n ≥ 11H for naturals, R = H⁶. Exact.
- Pinned definitions (read in `Z12/src-df752ab/.../Basic.lean`, `Statements.lean`): `dig b x i = x / b^i % b`,
  `rootLen b = (b+3)/5`, `joinWindow b x y = (range s).map (dig b ((x*b^s+y)^3) (rootLen b + i))` with
  s = rootLen b / 2, `JoinInput` = both Nodup, b^(L−s−1) ≤ x < b^(L−s), y < b^s. `oddLength`'s hypotheses are these
  with the definitions unfolded, word for word. The window hypothesis is satisfiable non-trivially (m = 1, any Y;
  n = 1 and a fibre of x ↦ W(x, y) of size ≥ b − 1 by pigeonhole); large rectangles are referee B's data question.
- L = ⌊(b+3)/5⌋ is odd **exactly when b mod 10 ∈ {2, 3, 4, 5, 6}** (checked for 2 ≤ b < 10⁵): half the bases;
  b = 2..6 give s = 0 (vacuous). The other half (e = 0) is outside the theorem, as the notes say.
- **Scan (rule 5)** of all six files: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
  `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`. Hits only: `by decide`
  five times on small closed facts (kernel-checked), `#print axioms` (five times), `private` theorems. Imports:
  Mathlib only plus the contributed files in the stated order.
- `reproduce.sh` read, not run: builds the six files with warnings as errors into a temporary directory and the
  `PinAudit.check` file from the pinned commit (extracts the four definitions with `sed` up to a blank line). It
  runs `lake exe cache get` under GET_CACHE=1; our compile must not use that path.

## (c) The proof guide: every numerical inequality re-derived (exact, `out_check_a.txt`)

| Line | Claimed | Mine | Lean carrier |
|---|---|---|---|
| determinant | (1/2 + 4/9)qB < qB | 17/18 < 1 (uses 9h, 9k ≤ B) | `Edge.oneSide`, `lock` |
| consequence 1 | c − a = A(h+k); equal ⇒ Ahk ≤ 2q; Aδ³ ≤ 2qB, 4hk ≤ δ² ⇒ lock; Ah² ≤ 2q | 2hk·Aδ ≤ Aδ³/2 ≤ qB ✓ | `productBound`, `shortEdge` |
| consequence 2 | j(c−a) ≤ 4q; 2jl(c−a) ≤ 8qB/9 | jk(c−a) ≤ 2q(j+k) ≤ 4q·max ✓ | `betweenEdges` |
| outer triples | Ahk ≤ 2q, c − a ≤ 2A·span ⇒ 8qB/9 | AM–GM on Ah², Ak² ≤ 2q ✓ | `exclude` |
| m > 1100 | from n ≤ B, b ≥ 2 | m³ > 2·10⁹ ⇒ m ≥ 1260 ✓ | `sizes` |
| m ≤ 10n, n > 108 | | m⁶ ≤ 10¹²bB³ < (10mn)³ ⇒ m < 10n; n > 110 ✓ | `sizes` |
| m² ≤ 10⁴q, mn² ≥ 10⁴q | | b ≤ b³; m³ ≤ 10⁶B² and b ≤ B ✓ | `sizes` |
| t < m | | t ≥ m ⇒ 10mn² ≤ 48400q < 10⁵q ✓ | `scales` |
| t·m² ≤ 450000q | 4400q(m/n)² + m² | 440000q + 10000q ✓ | `scales` |
| 54p < n ≤ 81p, p ≥ 2 | | n ≥ 109; 54p + 54 ≤ 81p iff p ≥ 2 ✓ | `scales` |
| t ≤ d ≤ 2tq/m | averaging over ⌊(m−1)/t⌋ gaps | m ≤ 2t⌊(m−1)/t⌋, span ≤ q ✓ | `pair`, `gap` |
| Ap² > 2q | 3·4400 > 2·81² | 13200 > 13122 ✓ | `curvature` |
| 9pδ ≤ B, nδ ≤ 9B | nine gaps of 6p ranks | ✓ (Y ⊂ [0, B)) | `pack` |
| 2187tB² ≤ mn³ | 2187·450000 < 1000³ | 984,150,000 < 10⁹ ✓ | `smallSpan` |
| Aδ³ ≤ 2qB | (6tq/m)(9B/n)³ | 6·729 = 2·2187 ✓ | `smallSpan` |
| k > 100H, k > 100 | | k⁶ > 10¹²·R, R ≥ 2 ✓ | `reduce` |
| kn ≤ 1100H² | 10k ≤ 11(k−1) | iff k ≥ 11 ✓; 1100³ | `reduce` |
| m ≤ 9n branch | | 729·1100³ = 9.70·10¹¹ < 10¹² ✓ | `reduce` |

Also tested (exact, my own code): the rounding chain of `scales` (t, p and all eight consequences) on 24,414
random admissible (b, B, m, n) with b ∈ {2, 3, 10, 210, 1000}, s ≤ 29: 0 violations. The strip lemma (equal windows
⇒ some z with |Ay² + Ly + C − qBz| ≤ q) on every pair x < u in [0, bB) and every y with equal windows at 14 small
(b, s) (up to (20, 1), (3, 3), (2, 4); 114,137 cases): 0 failures; the mutant bound q/4 fails in every case set, so
the test can fail. The notes' closing remark (the method needs mn⁵ > 2187·4400·qB²) is consistent with the two
constraints on t.

## (d) Kill rules of issue 185

Actual floor-and-mod window ✓; Finsets in the stated intervals ✓; final inequality with the absolute constant 1000
(as (mn)³ ≤ 1000³·b·B³) ✓; no hypothesis assumes a counting or geometric step (the only extra hypothesis is the size
condition `Covered`, stated as a range) ✓; growing range with both cardinalities unbounded and a genuine saving:
yes for m = n (m ≤ √1000·H against m ≤ B), once B > 1000·b^(1/3) ✓; scaling by b^(1/3) ✓; endpoints X ⊂ [B, bB)
✓; sparse triples by ranks with arbitrary holes ✓; exact verified range: every b ≥ 2, s ≥ 0, covered sizes only.

## What the record may state

"For every base b ≥ 2 and block length s ≥ 0, with B = b^s and H = b^(1/6)·√B: every pair of finite sets
X ⊂ [B, bB), Y ⊂ [0, B) whose e = 1 window ⌊(xB + y)³/(bB²)⌋ mod B does not depend on x ∈ X for each y ∈ Y has
|X|·|Y| ≤ 1000·b^(1/3)·B, provided |X| ≤ 100H or |Y| ≥ 11H (in particular when |X| ≤ 9|Y|); proved in Lean (kernel
result: the separate compile report); the same for the pinned `JoinInput`/`joinWindow` at bases with
⌊(b+3)/5⌋ odd. The range |X| > 100H, |Y| < 11H is not covered." It answers item 2(ii) (a Lean proof of the size
bound in a range) and part of item 2(i): constant 1000 in the strip b ≥ 210, 1 ≤ s ≤ 7 for the covered sizes
(with content at s = 1 only for b ≥ 1001); the uncovered sizes keep C4.27's K. It must not state anything on listing
or on conjecture 4's status (open).

## What I re-derived and what I only read

Re-derived: every numerical inequality of the guide (table), the vacuity thresholds, the parity of L, the
translation of every statement; tested the strip lemma and the `scales` rounding. Only read: the Lean tactic proofs
(their correctness is the kernel's; I followed each proof's plan and found it matches the guide), and the
`PinAudit` defeq claim (the compile decides).

## Rule notes

- The local clone lacked the contribution (its `origin/main` was at `972691be`); I ran `git fetch origin main`
  (read-only network fetch; it moved the clone's remote-tracking ref to `b285da11`, no working-tree change). Nothing
  sent, posted or pushed. No file of referee B read. No plan file written.
- Computation: one foreground process on the M4 (busy count 0 before the start), in my own folder; nothing left
  running there or on ivory. Nothing written under `/tmp` or `/dev/shm`.
