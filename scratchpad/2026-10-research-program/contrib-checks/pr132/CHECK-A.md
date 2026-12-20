# PR 132 (`cube-pair`), referee A

Written 2026-12-20, 17:50 UTC (`date -u`). Working files: `contrib-checks/pr132/A/`. Compiled on eventeo in
`~/research/pr132-a/`. Contribution read in the working copy at `2a800da` (read-only).

## Verdict

**PROVED AS STATED** (in Lean, against our full package, unmodified).

It does **not** change what the package needs. Its moduli never meet the four shapes that
`F12S.c12_55f_of_shapes` leaves open. I proved this disjointness in Lean (`checkA132_disjoint`).

## Recordable statement

**`Lumen.CubePair.no_long`.** Let m, x, t be naturals, A an integer and e = ±1. Assume:
- 1 ≤ x < m and x³ = 2mA + 8e;
- t is odd, t ≥ 7, 2t ∣ m;
- m ≥ 16,000,000 and m ≥ 10⁶·t².

Then ¬`F12S.Long (m+1) x`: neither end reaches ⌈m/10⌉. There is no condition on A, Adm m or gcd(x², m). The bound
m ≥ 16,000,000 is redundant, since 10⁶·t² ≥ 4.9·10⁷.

**`fours`.** Assume m ≥ 9·10¹², 1 ≤ x < m, `Rel m x 4 2 A τ` (2x³ = 4mA + τ), |τ| = 16, and an odd t with
7 ≤ t ≤ 3000 and 2t ∣ m. Then x is not long.
- With τ = 16e, this is x³ = 2mA + 8e. Both signs are handled.
- The size bound is exact at the cutoff: 10⁶·3000² = 9·10¹².

**`shape`.** Assume the hypotheses of `fours` without t, and m = 4RP with R odd, R ≤ 3000, R ≠ 5, and
(R = 3 ⟹ 3 ∣ P). Then a long end forces R = 1. It uses t = R for R ≥ 7 and t = 9 for R = 3.

These match the claim in `NOTES.md` and the assignment word for word. "2t ∣ m" is what Lean states; it is the same
as "t ∣ m/2".

**Relation to the field `c12_55f`** (`Remaining7`: m ≥ 9·10¹², Adm m, gN = 4, Rel m x 4 2 A τ, |τ| = 16, A odd).
`fours` proves the field for exactly those m that have an odd divisor 7 ≤ t ≤ 3000 with 2t ∣ m. This is my
`checkA132_field_part`, which has the field's statement plus that extra hypothesis, proved by `fours`. It proves
nothing at the other moduli.

## What 132 changes for the package: nothing

`checkA132_disjoint` (Lean) shows that for m ≥ 9·10¹² no such t exists at any of m = 4P, 8P, 2^i or 3·2^i
(P prime):
- At 4P and 8P, t would have to be P, and then m ≤ 24,000.
- At 2^i, t = 1.
- At 3·2^i, t ≤ 3.

Every modulus that 132 covers is therefore already covered by the bypass inside `c12_55f_of_shapes`
(`c12_57_holds`, under the field's hypotheses). The open remainder of `c12_55f` is untouched: the four shapes. The
main theorem does not use the field anyway (`Remaining8`/`Remaining9`).

The claimed "conditional" use, the shape reduction of `divisor-ranks` §5.2, is not proved here, and the notes say
so. The case R = 1 (m = 4P) is not proved either, and it is exactly the shape left open.

## Compile (the decisive step)

**Setup.**
- `build/` is a copy of the contents of `~/research/f12s-int/build`: the 105-file build of 16:38–16:53 UTC, status 0,
  CheckAll 32/32.
- I compared the sha256 of the package sources on ivory with those in `f12s-int` on eventeo: 92 `.lean` files,
  identical (`A/pkg-ivory.sha256`, `A/pkg-eventeo.sha256`).
- The four contributed files were copied unmodified (hashes in `A/run.out` match the working copy).
- Their bare imports `Block`, `LemmaC`, `Denominator` resolve to the package's own copies in `Lumen/`, which are
  compiled as top-level modules. The contributor's narrow `reproduce.sh` slice was not used, and nothing depends
  on it.

**How each file was compiled.** One file at a time, with `flock ~/research/pr-lean.lock`, in a systemd scope
(MemoryMax ≤ 7.5 GB, no swap), under `nice -n 15 timeout 900 lean -o`. No `lake` command.

**Exit codes (`A/run.out`).** 17:44:14–17:45:21 UTC (`date -u` inside the script):

| file | exit | warnings |
|---|---|---|
| `ArcPair` | 0 | 0 |
| `Gap` | 0 | 0 |
| `Exhaust` | 0 | 0 |
| `Apply` | 0 | 0 |
| my `CheckA132` | 0 | linter only, in my own `first` alternatives |

There was no sorry.

**Axioms.** Every line is exactly `[propext, Classical.choice, Quot.sound]`, for:
- `carry_arc`, `mean`, `force`, `no_long`, `fours`, `shape`;
- my `checkA132_field_part` and `checkA132_disjoint`;
- `F12S.c12_55f_of_shapes` and `F12S.conj12_of_remaining9`, in the same environment (no clash of names).

The `#check` output of the three statements is in `A/logs/CheckA132.log`.

**Scan** (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`). The only hits are the six `#print axioms` lines.

## Constants in exact arithmetic

My own script, `A/constants.py`, ran on eventeo under `nice -n 15`. Output: `A/constants.out`.

**δ = 8(m+1)g/m² ≤ 7/12.**
- Lean uses only 14g ≤ m, which holds iff m ≥ 48.
- The worst case is t = 7 at the smallest admissible m = 4.9·10⁷: δ = 0.571428583, a margin of 0.0119.
- δ decreases in t, so t = 7 is the worst t.

**Arc 7/24 around c = 1/2 ± 5/24.**
- At δ = 7/12 both ends are at distance exactly 7/24. This is equality, and non-strict use is enough.
- cos(7π/12) = −(√6−√2)/4 ≥ −1/3 holds exactly (3·81 ≥ 14²).
- Lean's route, π/12 ≤ 1/3 from π ≤ 4, is also an equality at the bound, and also non-strict.
- The detect identity (2/3)y − (2y²−1)/2 = 1/6 + (1−y)(y+1/3) is exact. Its true minimum on the arc is 0.2605; Lean
  uses 1/6.

**Reduced denominator.** m ≤ 16t²·r, r ≤ m, and r ≥ 62500 were checked at every odd t in [7, 3000], at five m
each, including 9·10¹². r = 62500 is attained (t = 7, m = 4.9·10⁷, j = 2).

**T = ⌊m/(100t)⌋ ≥ 9√m.**
- It holds from m ≥ 8.1·10⁵·t², against the hypothesis 10⁶·t².
- The smallest T²/m in the sample is 99.9996, where 81 is needed.

**Window.**
- t − 1 + 2tT + g ≤ ⌈m/10⌉ − 7 holds everywhere tested. The smallest slack is 0.00857·m.
- tn ≤ m/50, g ≤ m/14 and n ≥ 1 hold.
- Low end: lo = −E, top index −7 ≤ −1. High end: lo = 2 ≥ lead0, top index E − 5 ≤ u − 5.

**Margins.**
- **1/100 + 1/9 = 109/900 < 1/8, margin 7/1800. This is the binding strict inequality (3.1 % relative).**
- (2/3 + 1/2)/8 = 7/48 < 1/6, margin 1/48.
- The true rigorous tent bound is at most 0.1002 (t = 7, m = 4.9·10⁷).

**Small exact instances.**
- The displacement identity U(k+g) − U(k) − eδ ∈ (m+1)ℤ held on 12,288 exact cases: t = 7, 9, 15, 21, m = 2ts ≤ 1638,
  every x with x³ ≡ ±8 (mod 2m).
- On the same cases the label equals ⌊U⌋ mod b.
- The carry arc held at all 4,504 pairs with distinct labels.
- p in `start` is unique in each window.

## Not checked, and deviations

- I did not test `no_long` on real large moduli. That is referee B's part.
- I did not re-read Lemma C (124), Denominator (126) or Block (130). They were checked earlier and are compiled
  here as the package's copies.
- **Rule deviation:** I read `NOTES.md` (which contains the proof sketch) and the Lean files before writing
  `A/FIRST.md`. The brief asks for FIRST.md before the proof.
- Nothing of mine is running on ivory or eventeo. The compile process (PID 38723) ended with ALLDONE. Nothing was
  written under `/tmp`.
