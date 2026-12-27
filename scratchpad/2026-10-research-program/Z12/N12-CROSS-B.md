# Cross-reading B of N12 (report as repaired, 391 lines): the clearing lemma, the bridge, the family

Marks [P] proved here by me, [L] read (declaration or record named), [C] computed (file named), [J] judgement. Files
`Z12/n12-refB/cross/` (`neargrid.py` → `neargrid.out`). I derived each item first and only then read
`Z12/N12-REFEREE-A.md` (§1–§4). No source text of the outside package is reproduced; the census and G1 are not
part of this reading.

## State

- 05:47 UTC (date -u): brief, ivory rules, N12 as repaired (§0, §1, §2.1, §3.2, §4) read.
- 05:48 UTC: `neargrid.py` under `timeout 20` with nice/ionice/ulimit (about a second) → `neargrid.out`. Read in the
  archive `make_rows` (AssembleCut), `choose_cut` (SparseCut), `bridge_at` (SparseAll, read earlier in N6); the
  leg-17 patch grepped in place for every call of the interface lemmas; N9 §2 (N9.3, N9.4).
- 05:49 UTC (date -u): report written. Nothing of mine runs. M4 and eventeo not used.

## Limits

Paper and text only; nothing compiled. The toy computation is at sizes where H⁴⁰ ≤ b^a fails; it tests the
mechanism "small ⇒ cleared ⇒ NearGrid", not the bridge's regime (height ≥ e^(10^8·b)).

## Verdicts

1. **N12.1 with E1, E2 as repaired: CONFIRMED.** One wording point (not an error) in §3.2, below.
2. **The bridge on F₃: CONFIRMED** (cleared frequencies need only N9.3; the family is read only through the four
   interface facts, E4 included; the N9.1-type witness cannot be built on F₃: its uncleared small set is empty).
3. **The family: CONFIRMED** (sources of the three conditions; infinite given the prime number theorem in progressions).
I differ from Referee A in no conclusion; two differences of route or emphasis are noted at the end.

## 1. Lemma N12.1, derived

Let p^e ∥ b with p^(40e) ≥ b and H⁴⁰ ≤ b^a. For 0 < q ≤ H: p^(v_p(q)) ≤ H ≤ b^(a/40) ≤ p^(ea), so v_p(q) ≤ ea = v_p(b^a);
hence the b-part q₁ of q divides b^a and r·b^a/q = r(b^a/q₁)/d with gcd(d, b) = 1, d ≤ H. Reducing mod d gives θ = j/d
in the coprime spectrum. ∎ [P] On F₃ the hypothesis is q ≤ p³⁹ (p^40 ≥ pq), implied by q < p⁹. The slack is large:
height ≤ b^(a/40) < p^(a/4) ≤ p^(a+1), so not one small frequency is near the boundary of Prop N6.1 [P].
**Is H⁴⁰ ≤ b^a available?** [L] `make_rows` takes it as a hypothesis of its statement ("height p b ^ 40 ≤ b^a", named
`hu`) and only then weakens it to "height ≤ b^a" for `pack` at the same a. `bridge_at` discharges `hu` from
`choose_length`'s "height⁴⁰ ≤ b^ℓ" and ℓ ≤ a, where a = guard − w and w comes from `choose_cut` with "w < W",
W = guard/2 + 1 (`choose_guard`'s third conjunct sets the cut window), so a ≥ guard/2 ≥ ℓ by `choose_guard`'s
"2ℓ ≤ guard". So the restatement "pass `hu` down to `pack`, `restore_coeff`, `small_near`, `clear_dyadic`" uses only
what the declarations' statements already hold. CONFIRMED.
**E1 [P].** The masks f_i(d) = e(−d·b^i/p^F) on the block of positions w … w + 2a + m − 1 give the block word the frequency
b^w/p^F = q^w/p^(F−w): its p-part is p^(F−w). E1 is right.
**E2 [L, Referee A's toy].** I did not re-derive the size of the band average; it is not load-bearing, since the
repaired report rests `BridgeInput` on §2.1 alone. Accepted as stated.
**Wording point (not an error) [P].** §3.2's second branch says that for F − w > a "the frequency is not small".
What is true: the frequency b^w/p^F itself has denominator > height; but a grid point k near it can still be "small"
through ANOTHER rational z/q with q ≤ height (when p^(F−w) is large against A/height). Such k are then cleared by
N12.1 like every small k. So the branch should read "not small, or small through a rational with q ≤ height and
then cleared"; Referee A's E2 says the same ("either not small, or close to 0"). Nothing changes.

## 2. The bridge on F₃

- **Cleared frequencies need only N9.3 [P, L].** N9.3's proof uses exactly: the reduced denominator of r·b^a/q
  divides the b-coprime part q₂, the error bound |k/A − z/q|·b^a·b^m ≤ H/(q·b^a), and `restore` with spacing only at
  position 0 (`echo_off`). None of it uses the form of b; at b = pq it holds verbatim. The spectrum is unchanged
  (denominators coprime to b), so `spaced_sub`, `sample_l1` → `large_sieve` (positions 0 and ℓ), `decode_inj` are
  untouched; N6.2′ does not arise because no θ near a p-adic point is required (no uncleared small k).
- **How the bridge reads the family (E4) [C, grep of the leg-17 patch, in place].** In the port the family is opened
  only through the interface lemmas (N5 log [L]). Their call sites: `family_primePow` at four places (ClearDyadic,
  LowComplete, MiddleBand, UpperComplete); `family_two_le` (Bands, SparseAll, LowComplete, WeylMasked, PermBands, …);
  `family_mod_five`/`family_mod_four` only as the arguments of `full_sieve` (WeylMasked, LowSieve, ManyTail,
  MiddleRate, UpperNormalize, SievePos). In the bridge's cone these are SparseAll (`legal_bands`), WeylMasked
  (`full_sieve`, reached through `apply_rows`), ClearDyadic. All but `family_primePow` are true on F₃ (2 ≤ b;
  b % 5 ≠ 1; b % 4 = 1). This is a stronger form of E4: whatever the exact cone, nothing on it can read more than
  these four facts. CONFIRMED.
- **The N9.1-type witness, p in place of 2 (levels f ≤ a) [P].** A small k with f := v_p(q) ≤ a·v_p(b) is cleared;
  the model's projection contains its θ and `restore` gives |Ŵ(k) − P̂(k)| ≤ loss ≤ H^(−28) (N9.3): the main term is
  right there, up to the bridge's own error. N9.1's witness needs small k with f > a, which on F₃ do not exist
  (§1: height < p^(a/4)). So the obstruction of Z12.13 has no analogue on F₃. CONFIRMED.
- **My witness attempt (a route different from Referee A's band averages) [C, `neargrid.out`].** I tested the
  chain itself at toy sizes: for b = 65, 77, 33, a = m = 1, every k < b³ that is small in `high`'s sense was checked
  for NearGrid with the coprime spectrum of height H (exact fractions).
  - Where clearing holds (H < p^(a+1): b = 65 at H ≤ 24, b = 77 at H ≤ 48, b = 33 at H ≤ 8): 0 failures among 23 to
    2805 small k.
  - At the boundary H = p^(a+1) (b = 65, H = 25; b = 33, H = 9): 60 and 18 failures, exactly as N6.1/N6.2 predict.
  - Above it (b = 65 at H = 40, 64; b = 77 at H = 49, 70; b = 33 at H = 30) no failures: at toy sizes the spectrum is
    dense enough (spacing ≥ 1/H² against tolerance H/b^(a+m), with b^(a+m) < H³) to pass by accident. In the
    bridge's regime (b^m ≥ H⁴⁰) this cannot happen (N6.2's argument).
  - What it shows: the mechanism is exactly "small and cleared ⇒ NearGrid", and the boundary is where N6.1 puts it.
    What it cannot show: anything at height ≥ e^(10^8·b), or about the compiled raw bounds.
  No witness against `BridgeInput` on F₃ found; I see no route to one that does not pass through an uncleared small
  frequency, and there are none [J].

## 3. The family

- **q < p⁹** (p > b^(1/10)): from Lemma N12.5 (each component must exceed b^(1/10) so that v_p(r) < 10g for
  |r| ≤ b^g); paper only, no Lean source. N12.1 needs only q ≤ p³⁹, N12.3 only p ≥ 2^200 [P].
- **pq ≡ 1 (mod 4)**: the port's `family_mod_four` ("Even b ∨ b % 4 = 1"), consumed by `full_sieve` and
  `digit_class_of`; for odd b the digit-sum class is non-empty iff b ≡ 1 mod 4 (N6.0) [L, P]. ⟺ p ≡ q (mod 4).
- **pq ≢ 1 (mod 5)**: `family_mod_five`, consumed by `full_sieve`; b ≡ 1 mod 5 empties I_b (N2 Lemma 2.2) [L, P].
- **Infinite** [P given the prime number theorem in progressions, L]: p, q ≡ 13 (mod 20) with p < q < 2p give
  pq ≡ 169 ≡ 9 (mod 20) (≡ 1 mod 4, ≡ 4 mod 5) and q < 2p < p⁹; for every large x there are primes ≡ 13 mod 20 in
  (x, 2x). Example: 53·73 = 3869 (both ≡ 13 mod 20, 73 < 106): ≡ 1 (mod 4), ≡ 4 (mod 5).
- Also used and true on F₃: 3 ∤ b and p, q ≥ 5 (N12.2), b ≥ 512 and b ≥ 4·10^8 (sizes).

## Where I differ from Referee A

- No difference in any conclusion (N12.1, availability of height⁴⁰ ≤ b^a, N9.3 sufficiency, E1, E4, the family).
- Route: A tested band averages of the p-adic witness; I tested "small ⇒ NearGrid" directly, which locates the
  boundary exactly at H = p^(a+1) and shows the toy's false passes above it.
- E4: A found the missed reader by reading the chain; my grep of every interface call shows the bridge can read no
  fact beyond the four, a slightly stronger form.
- The wording point of §1 (the "not small" branch) is A's E2 remark seen from the k side.

## Unread, slips

- Unread: the compiled raw bounds for non-small k (`boundAL`, `projected_boundAL`) beyond their statements; E2's
  size computation; the census and G1 (not part of this).
- Slips: none. One Python run under `timeout 20` (about a second); nothing under /tmp; nothing edited but my files.
