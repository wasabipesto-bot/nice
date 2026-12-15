import F6R.Spec

/-!
# F6R.Arith: the definitions of `F6A.Defs` in the operations of the machine (BLUEPRINT-F6R §7)
Truncated subtraction, division and remainder of natural numbers only: every conditional becomes arithmetic,
every integer a pair (positive part, negative part). Each statement holds for every `k ≥ 1` (no fact about the
parameters is used, except `1 ≤ ss k` where the three cases of `TT` are told apart) and is tested on exact data
(`TestsA.lean`).
-/

namespace F6R

open Niceness

/-- `(P - N) mod p` for the integer `P - N` -/
def emodN (p P N : ℕ) : ℕ := (P % p + p - N % p) % p

/-- the branch-free `third p (P - N)`, for `p % 3 ≤ 1` -/
def thirdN (p P N : ℕ) : ℕ :=
  (emodN p P N + (emodN p P N + emodN p P N) % 3 * (p % 3) * p) / 3

theorem emodN_eq {p : ℕ} (hp : 1 ≤ p) (P N : ℕ) : emodN p P N = (((P : ℤ) - N) % p).toNat := by
  sorry

theorem thirdN_eq {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 ≤ 1) (P N : ℕ) :
    thirdN p P N = F6A.third p ((P : ℤ) - N) := by
  sorry

theorem pp_mod3_le (k : ℕ) : F6A.pp k % 3 ≤ 1 := by
  sorry

theorem pp_pos {k : ℕ} (hk : 1 ≤ k) : 1 ≤ F6A.pp k := by
  sorry

/-! ### the parameters of `bBasic` -/

theorem mu_eq (k : ℕ) : F6A.mu k = 15 - k % 2 * 10 := by
  sorry

theorem gam_eq (k : ℕ) : F6A.gam k = 3 + k % 2 * 6 := by
  sorry

theorem jj_eq (k : ℕ) :
    F6A.jj k = 4 * (k / 12) - (2 - k % 4 % 2 - k % 4 % 2 * (k % 4 / 2)) := by
  sorry

theorem tnum_eq (k : ℕ) :
    F6A.tnum k = 2 - (k % 4 % 2 - k % 4 % 2 * (k % 4 / 2)) + (k % 4 / 2 - k % 4 % 2 * (k % 4 / 2)) := by
  sorry

/-! ### the parameters of `bParams` -/

theorem FF_eq (k : ℕ) : F6A.FF k = (F6A.pp k - F6A.gam k * (2 ^ k / 2 ^ F6A.jj k)) / 5 := by
  sorry

theorem JJ_eq (k : ℕ) : F6A.JJ k = ((F6A.pp k + 2 * F6A.mm k) % 3 + 1) / 2 + 1 := by
  sorry

/-- `w` of `v0` -/
def v0w (k : ℕ) : ℕ :=
  (F6A.pp k + F6A.ss k + 6 * F6A.VV k + (6 * F6A.VV k - 36) - 30 + 11) / 12

theorem v0_eq (k : ℕ) : F6A.v0 k = v0w k + (3 - v0w k % 3) % 3 * (1 - k % 2) := by
  sorry

theorem hh_eq {k : ℕ} (hk : 1 ≤ k) : F6A.hh k = thirdN (F6A.pp k) (F6A.v0 k) 0 := by
  sorry

theorem zz_eq {k : ℕ} (hk : 1 ≤ k) : F6A.zz k = thirdN (F6A.pp k) 0 (F6A.v2 k + F6A.mm k) := by
  sorry

/-- floor division of the integer `P - N` by `p ≥ 1`, as a pair -/
theorem ediv_pair {p : ℕ} (hp : 1 ≤ p) (P N : ℕ) :
    ((P : ℤ) - N) / p = ((P - N) / p : ℕ) - ((N - P + p - 1) / p : ℕ) := by
  sorry

theorem kap0_pair {k : ℕ} (hk : 1 ≤ k) : F6A.kap0 k = (kap0P k : ℤ) - kap0N k := by
  sorry

theorem kap2_nat (k : ℕ) : F6A.kap2 k = (kap2N k : ℤ) := by
  sorry

theorem bet_eq (k : ℕ) : F6A.bet k = F6A.mm k * (F6A.mm k - 1) / 2 := by
  sorry

theorem aa_eq {k : ℕ} (hk : 1 ≤ k) :
    F6A.aa k = (4 * F6A.pp k + 45) / 90
      + (kap0P k % 3 + 3 - (kap0N k + (4 * F6A.pp k + 45) / 90) % 3) % 3 * (1 - k % 2) := by
  sorry

theorem cc_eq {k : ℕ} (hk : 1 ≤ k) :
    F6A.cc k = (7 * F6A.pp k + 45) / 90
      + (1 + 3 - (F6A.ss k + kap2N k + (7 * F6A.pp k + 45) / 90) % 3) % 3 * (1 - k % 2) := by
  sorry

/-! ### CSTAR -/

/-- the upward scan stops exactly at `cstar k` -/
theorem cstar_scan (k : ℕ) : (∀ c < F6A.cstar k, flagV k c ≠ 0) ∧ flagV k (F6A.cstar k) = 0 := by
  sorry

/-! ### the Horner terms -/

theorem TT0_eq {k : ℕ} (hk : 1 ≤ k) :
    F6A.TT k 0 = thirdN (F6A.pp k) (F6A.aa k + kap0N k) (kap0P k + 3 * (F6A.hh k * F6A.hh k)) := by
  sorry

theorem TTmid_eq {k ι : ℕ} (hk : 1 ≤ k) (h1 : 1 ≤ ι) (h2 : ι < F6A.ss k) :
    F6A.TT k ι = thirdN (F6A.pp k) 0 (N1 k + (ι - 1) * (3 * F6A.DD k ^ 2)) := by
  sorry

theorem TTlast_eq {k : ℕ} (hk : 1 ≤ k) (hs : 1 ≤ F6A.ss k) :
    F6A.TT k (F6A.ss k) = thirdN (F6A.pp k) (1 + 3 * (F6A.zz k * F6A.zz k))
      (F6A.ss k + kap2N k + F6A.mm k * F6A.v2 k + F6A.bet k + F6A.cc k) := by
  sorry

theorem hsum_zero (k : ℕ) : hsum k 0 = F6A.hh k + F6A.pp k * F6A.TT k 0 := by
  sorry

theorem hsum_succ (k j : ℕ) :
    hsum k (j + 1) = hsum k j * 2 ^ (k * F6A.mm k) + (F6A.HH k (j + 1) + F6A.pp k * F6A.TT k (j + 1)) := by
  sorry

/-- the root in the form the program computes -/
theorem root_eq_hsum {k : ℕ} (hs : 1 ≤ F6A.ss k) :
    F6A.root k = F6A.cstar k * F6A.pp k ^ 2 * 2 ^ (k * (F6A.LL k - 3)) + (2 ^ (k * F6A.EE k) - 1) / F6A.pp k
      + hsum k (F6A.ss k) := by
  sorry

/-! ### sizes (for the accumulators) -/

/-- a Horner coefficient is below `b²` -/
theorem coef_lt {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) (ι : ℕ) :
    F6A.HH k ι + F6A.pp k * F6A.TT k ι < 2 ^ (2 * k) := by
  sorry

theorem hsum_lt {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) (j : ℕ) :
    hsum k j < 2 ^ (k * (F6A.mm k * j + 2)) := by
  sorry

/-- everything the accumulators hold fits in the unit: `m (s - 1) + 2 ≤ E + 2 < 2^k`, `m < 2^k`, `L < 2^k` -/
theorem size_facts {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    F6A.mm k < 2 ^ k ∧ F6A.LL k < 2 ^ k ∧ F6A.EE k + 3 ≤ F6A.LL k ∧ 2 ≤ F6A.ss k ∧ 2 ≤ F6A.mm k
      ∧ N1 k + F6A.ss k * (3 * F6A.DD k ^ 2) < 2 ^ (4 * k) := by
  sorry

end F6R
