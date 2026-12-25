# Brief for leg 15 of the line `W3/C4-M*.md` (conjecture 4, e = 1, prime bases: a pair count in y by second differences; (MF) for small X and for the middle range; how much of (MF) for long blocks can be assembled)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 14 is refereed (no finding) and is being recorded as entry C4.17. Read first, whole: the final
`W3/C4-M14-REFEREE.md` (its range table for Theorem L; its §6 opinions: it holds that the pair count "needs
stationary phase, which the line's tools lack": the sketch below is my answer to that, unchecked).

**Your report for this leg: `W3/C4-M15.md`; your files: `W3/c4m15/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M14.md` (at most two processes of yours on the M4, the busy count read first in a call of its
own and no start at five or more; PIDs of the programs themselves recorded at the start; runs detached with a
marker and a due time; one look when due; no waiting call; nothing computed on ivory; nothing under `/tmp` or
`/dev/shm` on ivory, drafts included; every tool call under ten minutes with an explicit timeout; times only
from `date -u` in the same call).

## The aim

Theorem L gives (MF) for |X| ≥ T₀ ≈ 18·(pB)^(3/4). **Aim of this leg: (MF) at prime bases for every |X| below
T₀ as well, for long blocks (s ≥ s₀(p), with s₀ explicit), or as much of it as can be proved, with the exact
ranges of |X| that are left.** Everything below is my sketch; I checked none of the constants. Verify,
correct, or discard with the reason.

## The sketch

**1. A pair count in y (elementary; no exponential sums).** For two prefixes x, x + d the function
G(y)/B = θ₂y² + θ₁y + θ₀ with θ₂ = 3d/(pB²) is a quadratic, and a common column has ‖G(y)/B‖ < 1/B (Lemma 1).
This is "integer points close to a curve" with constant second derivative. The second-derivative test (the
case k = 2 of the Huxley–Sargos / Swinnerton-Dyer / Filaseta–Trifonov lemma; its proof is by second divided
differences, i.e. your Identity 1) says: for f with f″ = λ on N consecutive integers,
#{y : ‖f(y)‖ < δ} ≤ C·(N·λ^(1/3) + N·δ + (δ/λ)^(1/2) + 1), C absolute. With N = B, δ = 1/B, λ = 6d/(pB²):
**(PC): two prefixes with difference d share at most C₁·((d/p)^(1/3)·B^(1/3) + √(pB/d) + 1) columns.**
A crude form is immediate from Identity 1: in a window of length H with θ₂H³ and H/B small, any three
solutions have gap product below 2pB/(3d), so they lie in two clusters; that gives the PRODUCT of the two
terms, not the sum. The sum needs the usual refinement (solutions in a short window lie on a line of
rational slope; count the windows by the denominator). **Prove (PC) for this quadratic with an explicit C₁**,
by whatever route is shortest; a proof for quadratics only is enough. If only a weaker form comes out
(product form, or with a logarithm), state exactly that form and carry it through the rest.
**(PC′), the same in a coset:** if the columns are known to lie in y₀ + p^μ·ℤ, the count is at most
C₁·((d/p)^(1/3)·B^(1/3)·p^(−μ/3) + √(pB/d)·p^(−μ) + 1) (apply the lemma in z, y = y₀ + p^μ·z).

**2. Small X.** Let m = |X|, target τ = C·B·p^(1/3)/m for |Y|. By (PC), a pair with
m²·p^(1/3)/(C²B) ≲ d ≲ C³·p²·B²/m³ gives |Y| ≤ τ. Half of the consecutive gaps of X are at most 2pB/m, which is
below the upper limit as long as m ≲ C^(3/2)·√(pB). If one of them is above the lower limit g₀, done. If not,
X has three consecutive elements with both gaps below g₀ (tiny), and Proposition A2 bounds |Y| by about
8g₀ + 6g₀³/p + 3p, which is below τ once B is a large enough power of p. **Expected: (MF) for
m ≤ c·√(pB), s ≥ s₁(p).**

**3. The middle range.** For m ≥ (π²/2)·A₀ ≈ π²·√(pB·(9 + 6 ln(pB))), Corollary I puts Y in one class modulo
p^μ ≥ m²/(p·c_p·B). Then (PC′) for a pair with a consecutive gap d ≤ 2pB/m: the first term is at most
about (c_p·d)^(1/3)·B^(2/3)/m^(2/3) ≤ τ when d ≲ C³·pB/(c_p·m), true for a small consecutive gap; the second
term is below τ when d ≳ c_p²·p^(7/3)·B/(C²·m²), which is at most a constant times p^(4/3); gaps below that are
tiny again and go to Proposition A2. **Expected: (MF) for (π²/2)·A₀ ≤ m ≤ T₀, s ≥ s₂(p).**

**4. The window between c·√(pB) and (π²/2)·A₀** (a factor of order √(ln(pB))). There my sketch loses a factor
(ln(pB))^(1/3) (at the pinned parameters that is a power of b). Either close it (a form of Theorem S2
without the logarithm: a smoother majorant in the Fejér step? or a better choice of pair), or state the
bound with the loss, exactly.

**5. Assemble.** State the theorem that results: for prime p and s ≥ s₀(p), every (W\*) rectangle at e = 1
with |X| outside [a stated window] has |X||Y| ≤ C·b^(s+1/3), and inside the window ≤ C·(…)·b^(s+1/3). Give
s₀(p) honestly (a table for p up to 101, and the pinned prime bases with e = 1 that it covers). Do not call
it (MF) unless there is no window, no loss and no restriction beyond s ≥ s₀(p).

## What I ask

1. **[P] (PC) and (PC′) with explicit constants**, every base where the proof allows (say where primality
   enters: I think nowhere in (PC)). **[C] Test (PC) on exact data**: for every pair of prefixes at small
   sets (prime and composite; s = 1, 2, 3), the true number of common columns against the bound, by d; the
   largest ratio and where; a mutant that fails (for instance the first term dropped).
2. **[P] Steps 2, 3, 5** with every constant and every threshold in s, or the exact point where a step
   fails. If step 2 or 3 holds only for s above some s₁, s₂: say what happens below (which |X| are then
   left).
3. **[P]/[J] Step 4**: what can be proved in the window.
4. **[C] A sanity check of the assembled statement against the profile of leg 14** (it will be far from
   sharp; say the numbers) and against the composite-base families of C4.13 where a statement holds at every
   base.

If the sum form of (PC) does not come out in this leg, hand back what is proved with the product form and
say what it gives in steps 2 and 3; that alone is a result. Start any run early and write while it runs.

## Standards

As in `W3/BRIEF-C4M14.md`. Label [P], [C], [J] strictly; test with the constants you prove; every mutant
strong enough to fail somewhere, or the plain statement that none is in reach. A claimed proof goes to the
referee before it is recorded. Do not claim (MF) or anything about conjecture 4 itself. No model names,
login names or home paths in the report or the files. **A failure of a proved statement on exact data, or a
rectangle above 30·B·b^(1/3) at a prime base: report it first.**
