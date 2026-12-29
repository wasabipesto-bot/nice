# PR 234, referee B: statement before reading the proofs (written 2026-12-29, after 05:51 UTC)

Source: O = `offset-words/NOTES.md` §3.4, §4, §5.1 (read in full); the claim as summarised in the assignments.

**Objects (record).** p, R coprime, b = pR. A word of length n is w in [0, b^n), letters
d_j(w) = floor(w / b^j) mod b, j = 0 (units) first, zeros included. Offset of a letter = letter mod R; each offset
bin has p letters. Ordinary class: w ≡ a mod R^n (p^n words, exactly: b^n / R^n). Narrow class: w ≡ a mod R^(n+1)
(p^n / R + O(1) words; may be empty when p^n < R). A target C mod R^(n+1) for an (n+1)-letter word: the first n
letters w lie in the ordinary class C mod R^n; the last letter has offset c iff w ≡ C − b^n c mod R^(n+1) (O (3));
proportion of each c is R^(−1)(1 + O(R/p^n)).

**Steps the contribution says it formalises, with quantifiers.**
1. Counts: for all a, #{w < b^n : w ≡ a mod R^n D} within D of p^n / D (D = 1 exact, D = R narrow).
2. Offset (O (3)): for all C, all w in the ordinary class C mod R^n, exactly one s < R makes w + b^n s ≡ C mod
   R^(n+1); the next letters allowed are s + R i, i < p; the event {offset = s} is the narrow class C − b^n s; its
   probability Pr(s) satisfies |R Pr(s) − 1| < R / p^n, for all C and s (empty narrow classes included).
3. Fibres (§5.1 "prescribe the last offset; this gives one independent narrow word"): for every predicate P on
   the n-letter prefix, the number of (n+1)-letter words with last offset s and prefix in P is p times the number
   of narrow words in P. So the prefix law given the offset is uniform on the narrow class.
4. §4 elementary estimates: for every class (ordinary or narrow), every position j < n, every value z (0 included),
   Pr(d_j = z) ≤ C/p; for every pair i < j < n, Pr(d_i = d_j) ≤ C/p; with explicit C (1 ordinary, 4 narrow), under
   explicit window conditions on (p, R, n) that must hold at the recorded block length n = 800, R ≤ p^7 (and the
   later range R ≤ p^(15/2) / R^2 ≤ p^15), and on the growing range of C4.37 (n = 1129 at A = 9).
5. §5.1 loss: for words X (narrow) and Y (ordinary), the proportion of pairs that share a letter or meet a fixed
   set F (|F| ≤ n) is O(1/p), here ≤ (D n^2 + (C + D) n |F|)/p, measured against #X #Y (not against the subset).

**What would refute it.** A class/target C and offset s with |R Pr(s) − 1| ≥ R/p^n; a predicate (e.g. one
depending on a carry) where the fibre count is not p times; a narrow class with a letter at a position of
frequency > 4/p (or a repeat > 4/p) inside the windows; a window instance violating the inequalities at
(800, 8, 80), R = p^8; an empty narrow class making a bound vacuous where the record needs it to be non-vacuous.

**Small exact cases.** p in {2,3,5,7}, R in {2,3,4,5,6,9} coprime, R > p included, n ≤ 4 or so: enumerate all
w < b^(n+1) (sizes bounded by assertion), every C mod R^(n+1), every s; every position/value/pair for the atom and
collision ratios; product loss on small subsets.

**Where I expect a formal statement to fall short.** (i) Digit convention (units first) and the offset defined as
digit mod R vs. the record's "offset of the last letter"; (ii) `residue` by natural subtraction C − b^n s
(truncated at 0 when b^n s > C: is the class still right modulo R^(n+1)?); (iii) `Tests` counting subsets of
the event against the whole class: fine for a probability bound, but vacuous if the class is empty or if the
hypothesis `Windows` is never met on the recorded range; (iv) the window inequalities: R ≤ p^8 with n = 800 needs
b^(n−t) large; the record uses R ≤ p^7; whether p ≥ 2 suffices or "sufficiently large p" is silently assumed;
(v) the record's "top 80 digits dominated by 3 × uniform" (a density bound) is stronger than the atom/collision
bounds: if a later step uses the domination itself, the Lean statement does not replace it; (vi) the product loss
with arbitrary subsets X′, Y′: correct only with denominator #X #Y.
