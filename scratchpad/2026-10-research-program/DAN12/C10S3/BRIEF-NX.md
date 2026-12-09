# Brief: the local limit theorem for the digit sum of n³ over all n ≤ x

You are a prover (analytic number theory). Work alone: spawn no subagents. Write only your deliverables
(`PROOF-NX.md`, `check_nx.py`, `check_nx_out.txt`, `NOTES-NX.md`) inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/`; do not edit any other file there; no
scratch files anywhere else. Edit files with the file-editing tool, not with shell commands. Python
(`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**; exact integer roots by Newton
iteration) for numerical checks only. Touch no git repository, push nothing, contact no website. Take times from
`date -u` at the moment you write them. **If the harness declines a tool call, stop that step and say so in your
hand-back; do not do the same thing by another tool.**

## Read first (same directory)

`PROOF.md` ("S3": Theorem S₃ for b = 2ᵏ, n uniform on 𝓘_w, the integers whose cube has exactly w digits) and
`PROOF-PRIMES.md` (Theorem S₃ᵖ for prime-power bases b = pʲ ≥ B₀, and Corollary F: with A = max(1, log_b w) it is a
local limit theorem in a fixed base). Both have been read by three readers. `../C10/PROOF.md` and
`../C10S/PROOF.md` as far as they are cited.

## What to prove

The problem in the literature (Drmota, Mauduit and Rivat 2011, their Problem 2) counts n ≤ x, not n with cubes of
a given length. Prove the theorem in that form.

**Theorem S₃ˣ (aim).** Let b = pʲ ≥ B₀ be a prime power, m ≥ 1 an integer, w := the number of base-b digits of m³,
A := max(1, log_b w), n uniform on {1, …, m} (or {0, …, m − 1}: choose and say), s₃(n) the sum of the base-b digits
of n³, ν_m(s) := P_{n≤m}(n³ ≡ s mod b − 1). Under explicit conditions on w (of the kind of Corollary F: w ≥ b, or
w ≥ W′_low with (C + 1)D′/√w ≤ 10⁻³), for 0 ≤ C ≤ 0.33√(ln w) and |s − w(b − 1)/2| ≤ C·b·√w:

  #{n ≤ m : s₃(n) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ),  |ϑ| ≤ an explicit bound that tends to 0 as m → ∞ with b fixed,

for s a cube residue modulo b − 1, and 0 otherwise.

**The suggested route (from the outside referee of `PROOF-PRIMES.md`; verify every step, do not trust it):** pad
every n³ with leading zeros to w digits; the digit sum is unchanged, and the product formula (C10 Lemma 2.1)
applies to the w-digit strings. The interval is now [1, m] with m³ ≥ b^(w−1), so in the transfer lemma (S3 Lemma 4.6)
M⁻³ ≤ b^(1−w): the width V_T gains a factor at most b (and constants), the denominator bound Q_T is unchanged.
That costs at most one unit in K₂ and in the suffix length s₀, hence one factor G in each arc-mass bound; check
that the displayed D (kernel separation D ≥ K₁ + K₂ + 2, the telescoping (i), (τ): D ≥ K₂ + 4) and the exponents of
E_small and E_big have that slack, or change the parameters and say how. The top D digits now have a different
law (including leading zeros): Lemma 8.2 allows any law of the edge sum on [0, 2D(b − 1)]. The count of n in a
residue class modulo b − 1 is m/(b − 1) up to 1. The interval may also be taken as a sub-interval [m₁, m₂) with
m₂ − m₁ ≥ m₂/b: say what your proof gives.

Things to watch: (1) the model and the exact inversion (S3 §2) for the padded strings: is anything used about the
top digit being non-zero? (2) Lemma 4.6's lower bound on the length of the interval against b^(w/3), with the exact
constants. (3) ν_m against R(s)/(b − 1), and the lower bound for the main term used for the additive error. (4) The
centre: w(b − 1)/2 with w the number of digits of m³; compare with the literature's 3·(b − 1)/2·log_b x (they differ
by at most (b − 1)/2, negligible against b√w: say so precisely, since the window |s − c_w| ≤ C·b·√w is what the
theorem covers). (5) Small m: what is the least m (or w) covered.

## Rules of the proof

- **Complete, or a precise gap.** Do not weaken the statement silently.
- Cite S3, `PROOF-PRIMES.md`, C10 and C10S by lemma where used unchanged, with one line on why the hypotheses
  hold; prove in full everything that changes.
- Write every inequality in the form you use, check it at its extreme points, compute every derivative you
  quote, and round every constant in the safe direction, saying which direction that is.
- `check_nx.py`: numerical checks of every changed inequality at extreme parameters; the padded-string product
  formula and inversion identity exactly at toy size; a sampling or exact sanity check of the statement at small
  bases with n ≤ m for several m that are not at a length boundary (for example b = 7, 8, 67: the total-variation
  distance between the law of s₃ on [1, m] and (b − 1)ν_m(s)U_w(s), decreasing as m grows); all under `timeout`.

## Deliver

`PROOF-NX.md`, `check_nx.py` with `check_nx_out.txt`, `NOTES-NX.md` (at most 200 words: what is proved; what
changed against the suggested route; doubtful points, most doubtful first). Hand back at most 200 words: proved
or gap, the statement exactly as proved, the doubtful points.
