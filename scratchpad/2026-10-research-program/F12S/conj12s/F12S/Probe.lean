import F12S.Defs

/-!
# F12S.Probe: computable twins of the ends J and K, their equivalence with the definitions, and the data probes

* `jEnd b x`, `kEnd b x`: J(x) and K(x) of [C12] (XII2 §0), computed as referee C's `pr104/C/brute.py` does
  (low digits read from n = x·(b^V − 1)/m, V = L − 1; high digits by long division; K ≥ 7).
* `jGe_iff`, `kGe_iff`: `JGe b x E ↔ E ≤ jEnd b x` (for b ≥ 2, any x) and `KGe b x E ↔ E ≤ kEnd b x` (any b, x).
* Probes (`#guard`, evaluated by the elaborator; no kernel reduction, nothing added to the trusted base): the 838 (J, K) pairs of
  `contrib-checks/pr104/C/ends_small.out`, K at m = 1857, x = 1431 (= 244, C12.15), the kill test of C12.15 at
  M = 619 (fails) and M = 631 (holds), and the table counts 267 and 175.
-/

namespace F12S
open Niceness

/-! ## Upward search for the largest length of a downward-closed property -/

/-- `climb p k v`: from `v`, step up while `p` holds, at most `k` steps. -/
def climb (p : ℕ → Bool) : ℕ → ℕ → ℕ
  | 0, v => v
  | k + 1, v => if p (v + 1) then climb p k (v + 1) else v

theorem climb_spec (p : ℕ → Bool) (hmono : ∀ a c, a ≤ c → p c = true → p a = true) :
    ∀ k v E, p v = true → ((∃ w, E ≤ w ∧ w ≤ v + k ∧ p w = true) ↔ E ≤ climb p k v) := by
  intro k
  induction k with
  | zero =>
    intro v E hv
    simp only [climb, Nat.add_zero]
    constructor
    · rintro ⟨w, h1, h2, -⟩; omega
    · intro h; exact ⟨v, h, le_refl _, hv⟩
  | succ k ih =>
    intro v E hv
    by_cases hp : p (v + 1) = true
    · rw [climb, if_pos hp, ← ih (v + 1) E hp]
      constructor <;> rintro ⟨w, h1, h2, h3⟩ <;> exact ⟨w, h1, by omega, h3⟩
    · rw [climb, if_neg hp]
      constructor
      · rintro ⟨w, h1, h2, h3⟩
        by_contra hc
        exact hp (hmono (v + 1) w (by omega) h3)
      · intro h; exact ⟨v, h, by omega, hv⟩

/-! ## The low end -/

/-- R_V = (b^V − 1)/(b − 1); m·R_V = b^V − 1 ≡ −1, so x·R_V ≡ −x/m (mod b^V) -/
def rep (b V : ℕ) : ℕ := (b ^ V - 1) / (b - 1)
/-- the low V digits of x²/m² -/
def yLow (b x V : ℕ) : ℕ := (x * rep b V) ^ 2 % b ^ V
/-- the low V digits of −x³/m³ -/
def zLow (b x V : ℕ) : ℕ := (x * rep b V) ^ 3 % b ^ V
/-- the first v of those digits (v ≤ V) are 2v distinct values -/
def lowOKb (b x V v : ℕ) : Bool :=
  decide (((List.range v).map (dig b (yLow b x V)) ++ (List.range v).map (dig b (zLow b x V))).Nodup)
/-- J(x) -/
def jEnd (b x : ℕ) : ℕ := climb (lowOKb b x (Lw b - 1)) (Lw b - 1) 0

theorem rep_mul (b V : ℕ) (hb : 2 ≤ b) : ((b : ℤ) - 1) * (rep b V : ℤ) = (b : ℤ) ^ V - 1 := by
  have h1 : (b - 1) ∣ b ^ V - 1 := Nat.sub_one_dvd_pow_sub_one b V
  have h2 : (b - 1) * rep b V = b ^ V - 1 := Nat.mul_div_cancel' h1
  have h3 : 1 ≤ b ^ V := Nat.one_le_pow _ _ (by omega)
  have h4 : (((b - 1) * rep b V : ℕ) : ℤ) = ((b ^ V - 1 : ℕ) : ℤ) := by rw [h2]
  push_cast [Nat.cast_sub (by omega : 1 ≤ b), Nat.cast_sub h3] at h4
  exact h4

/-- `n % k ≡ n (mod k)` in ℤ -/
theorem dvd_mod_sub (n k : ℕ) : (k : ℤ) ∣ ((n % k : ℕ) : ℤ) - (n : ℤ) := by
  have h := Nat.mod_add_div n k
  have h' : ((n % k : ℕ) : ℤ) + (k : ℤ) * ((n / k : ℕ) : ℤ) = (n : ℤ) := by exact_mod_cast h
  exact ⟨-((n / k : ℕ) : ℤ), by linear_combination h'⟩

theorem coprime_b (b v e : ℕ) : IsCoprime ((b : ℤ) ^ v) (((b : ℤ) - 1) ^ e) := by
  have : IsCoprime (b : ℤ) ((b : ℤ) - 1) := ⟨1, -1, by ring⟩
  exact this.pow

/-- uniqueness of the b-adic residue: m is a unit mod b^v -/
theorem resid_unique (b v e : ℕ) (y y' : ℕ) (T : ℤ) (hy : y < b ^ v) (hy' : y' < b ^ v)
    (h : (b : ℤ) ^ v ∣ (y : ℤ) * ((b : ℤ) - 1) ^ e - T)
    (h' : (b : ℤ) ^ v ∣ (y' : ℤ) * ((b : ℤ) - 1) ^ e - T) : y = y' := by
  have hd : (b : ℤ) ^ v ∣ ((y : ℤ) - y') * ((b : ℤ) - 1) ^ e := by
    have := dvd_sub h h'
    rw [show (y : ℤ) * ((b : ℤ) - 1) ^ e - T - ((y' : ℤ) * ((b : ℤ) - 1) ^ e - T)
        = ((y : ℤ) - y') * ((b : ℤ) - 1) ^ e by ring] at this
    exact this
  have hd2 := (coprime_b b v e).dvd_of_dvd_mul_right hd
  have hB : ((b ^ v : ℕ) : ℤ) = (b : ℤ) ^ v := by push_cast; ring
  have hy1 : (y : ℤ) < (b : ℤ) ^ v := by rw [← hB]; exact_mod_cast hy
  have hy2 : (y' : ℤ) < (b : ℤ) ^ v := by rw [← hB]; exact_mod_cast hy'
  have habs : |(y : ℤ) - y'| < (b : ℤ) ^ v := by
    rw [abs_sub_lt_iff]; constructor <;> omega
  have := Int.eq_zero_of_abs_lt_dvd hd2 habs
  omega

theorem yLow_spec (b x V : ℕ) (hb : 2 ≤ b) :
    (b : ℤ) ^ V ∣ (yLow b x V : ℤ) * ((b : ℤ) - 1) ^ 2 - (x : ℤ) ^ 2 := by
  have hR := rep_mul b V hb
  have hY : (b : ℤ) ^ V ∣ (yLow b x V : ℤ) - ((x : ℤ) * (rep b V : ℤ)) ^ 2 := by
    have := dvd_mod_sub ((x * rep b V) ^ 2) (b ^ V)
    push_cast at this
    exact this
  have hE : (yLow b x V : ℤ) * ((b : ℤ) - 1) ^ 2 - (x : ℤ) ^ 2
      = ((yLow b x V : ℤ) - ((x : ℤ) * (rep b V : ℤ)) ^ 2) * ((b : ℤ) - 1) ^ 2
        + (x : ℤ) ^ 2 * (b : ℤ) ^ V * ((b : ℤ) ^ V - 2) := by
    linear_combination ((x : ℤ) ^ 2 * (((b : ℤ) - 1) * (rep b V : ℤ) + (b : ℤ) ^ V - 1)) * hR
  rw [hE]
  exact dvd_add (dvd_mul_of_dvd_left hY _) (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)

theorem zLow_spec (b x V : ℕ) (hb : 2 ≤ b) :
    (b : ℤ) ^ V ∣ (zLow b x V : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 := by
  have hR := rep_mul b V hb
  have hZ : (b : ℤ) ^ V ∣ (zLow b x V : ℤ) - ((x : ℤ) * (rep b V : ℤ)) ^ 3 := by
    have := dvd_mod_sub ((x * rep b V) ^ 3) (b ^ V)
    push_cast at this
    exact this
  have hE : (zLow b x V : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3
      = ((zLow b x V : ℤ) - ((x : ℤ) * (rep b V : ℤ)) ^ 3) * ((b : ℤ) - 1) ^ 3
        + (x : ℤ) ^ 3 * (b : ℤ) ^ V * ((b : ℤ) ^ (2 * V) - 3 * (b : ℤ) ^ V + 3) := by
    have hc : ((b : ℤ) - 1) * (rep b V : ℤ) = (b : ℤ) ^ V - 1 := hR
    have hp : (b : ℤ) ^ (2 * V) = ((b : ℤ) ^ V) ^ 2 := by rw [pow_mul']
    rw [hp]
    linear_combination ((x : ℤ) ^ 3 * ((((b : ℤ) - 1) * (rep b V : ℤ)) ^ 2
      + (((b : ℤ) - 1) * (rep b V : ℤ)) * ((b : ℤ) ^ V - 1) + ((b : ℤ) ^ V - 1) ^ 2)) * hc
  rw [hE]
  exact dvd_add (dvd_mul_of_dvd_left hZ _) (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)

/-- descend a residue condition from b^V to b^v, v ≤ V -/
theorem descend (b v V w : ℕ) (T : ℤ) (e : ℕ) (hv : v ≤ V)
    (h : (b : ℤ) ^ V ∣ (w : ℤ) * ((b : ℤ) - 1) ^ e - T) :
    (b : ℤ) ^ v ∣ ((w % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ e - T := by
  have h1 : (b : ℤ) ^ v ∣ (b : ℤ) ^ V := pow_dvd_pow _ hv
  have h2 : (b : ℤ) ^ v ∣ ((w % b ^ v : ℕ) : ℤ) - (w : ℤ) := by
    have := dvd_mod_sub w (b ^ v); push_cast at this; exact this
  have hE : ((w % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ e - T
      = (((w % b ^ v : ℕ) : ℤ) - (w : ℤ)) * ((b : ℤ) - 1) ^ e + ((w : ℤ) * ((b : ℤ) - 1) ^ e - T) := by ring
  rw [hE]
  exact dvd_add (dvd_mul_of_dvd_left h2 _) (h1.trans h)

theorem dig_mod (b w v k : ℕ) (hk : k < v) : dig b (w % b ^ v) k = dig b w k := by
  unfold dig
  have hv : b ^ v = b ^ k * b ^ (v - k) := by rw [← pow_add]; congr 1; omega
  rw [hv, Nat.mod_mul_right_div_self]
  exact Nat.mod_mod_of_dvd _ (dvd_pow_self b (by omega))

theorem lowOK_iff (b x V v : ℕ) (hb : 2 ≤ b) (hv : v ≤ V) :
    LowOK b x v ↔ lowOKb b x V v = true := by
  have hpos : 0 < b ^ v := pow_pos (by omega) _
  have hY := descend b v V (yLow b x V) ((x : ℤ) ^ 2) 2 hv (yLow_spec b x V hb)
  have hZ := descend b v V (zLow b x V) (-(x : ℤ) ^ 3) 3 hv (by
    have := zLow_spec b x V hb
    rw [show (zLow b x V : ℤ) * ((b : ℤ) - 1) ^ 3 - -(x : ℤ) ^ 3
      = (zLow b x V : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 by ring]
    exact this)
  have hlist : ∀ (w : ℕ), (List.range v).map (dig b (w % b ^ v)) = (List.range v).map (dig b w) := by
    intro w
    apply List.map_congr_left
    intro k hk
    exact dig_mod b w v k (List.mem_range.mp hk)
  unfold LowOK lowOKb
  rw [decide_eq_true_iff]
  constructor
  · rintro ⟨y, z, hy, hz, h2, h3, hnd⟩
    have ey : y = yLow b x V % b ^ v :=
      resid_unique b v 2 y _ ((x : ℤ) ^ 2) hy (Nat.mod_lt _ hpos) h2 hY
    have ez : z = zLow b x V % b ^ v := by
      refine resid_unique b v 3 z _ (-(x : ℤ) ^ 3) hz (Nat.mod_lt _ hpos) ?_ hZ
      rw [show (z : ℤ) * ((b : ℤ) - 1) ^ 3 - -(x : ℤ) ^ 3
        = (z : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 by ring]
      exact h3
    rw [ey, ez, hlist, hlist] at hnd
    exact hnd
  · intro hnd
    refine ⟨yLow b x V % b ^ v, zLow b x V % b ^ v, Nat.mod_lt _ hpos, Nat.mod_lt _ hpos, hY, ?_, ?_⟩
    · have := hZ
      rw [show ((zLow b x V % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 3 - -(x : ℤ) ^ 3
        = ((zLow b x V % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 by ring] at this
      exact this
    · rw [hlist, hlist]; exact hnd

theorem lowOKb_mono (b x V : ℕ) : ∀ a c, a ≤ c → lowOKb b x V c = true → lowOKb b x V a = true := by
  intro a c hac h
  unfold lowOKb at *
  rw [decide_eq_true_iff] at *
  have hs : List.Sublist (List.range a) (List.range c) := List.range_sublist.mpr hac
  exact h.sublist ((hs.map _).append (hs.map _))

/-- **The twin of J:** for b ≥ 2 and every x, J(x) ≥ E iff E ≤ `jEnd b x`. -/
theorem jGe_iff (b x E : ℕ) (hb : 2 ≤ b) : JGe b x E ↔ E ≤ jEnd b x := by
  unfold JGe jEnd
  have h0 : lowOKb b x (Lw b - 1) 0 = true := by simp [lowOKb]
  rw [← climb_spec _ (lowOKb_mono b x (Lw b - 1)) (Lw b - 1) 0 E h0]
  constructor
  · rintro ⟨v, h1, h2, h3⟩
    exact ⟨v, h1, by omega, (lowOK_iff b x _ v hb h2).mp h3⟩
  · rintro ⟨v, h1, h2, h3⟩
    exact ⟨v, h1, by omega, (lowOK_iff b x _ v hb (by omega)).mpr h3⟩

/-! ## The high end -/

/-- the list whose `Nodup` is `HighOK` -/
def highList (b x u : ℕ) : List ℕ :=
  (List.Ico (lead0 b (x ^ 2) ((b - 1) ^ 2) + 1) (u - 2)).map (fracDig b (x ^ 2) ((b - 1) ^ 2)) ++
   (List.Ico (lead0 b (x ^ 3) ((b - 1) ^ 3) + 1) (u - 3)).map (fracDig b (x ^ 3) ((b - 1) ^ 3))
def highOKb (b x u : ℕ) : Bool := decide (highList b x u).Nodup
/-- K(x), with K ≥ 7 -/
def kEnd (b x : ℕ) : ℕ := max 7 (climb (highOKb b x) (Lw b - 1) 0)

theorem highOK_iff (b x u : ℕ) : HighOK b x u ↔ highOKb b x u = true := by
  unfold HighOK highOKb highList; rw [decide_eq_true_iff]

theorem ico_prefix (s a c : ℕ) (h : a ≤ c) : List.Sublist (List.Ico s a) (List.Ico s c) := by
  rcases Nat.lt_or_ge a s with hs | hs
  · rw [List.Ico.eq_nil_of_le (by omega)]; exact List.nil_sublist _
  · rw [← List.Ico.append_consecutive hs h]; exact List.sublist_append_left _ _

theorem highOKb_mono (b x : ℕ) : ∀ a c, a ≤ c → highOKb b x c = true → highOKb b x a = true := by
  intro a c hac h
  unfold highOKb highList at *
  rw [decide_eq_true_iff] at *
  exact h.sublist (((ico_prefix _ _ _ (by omega)).map _).append ((ico_prefix _ _ _ (by omega)).map _))

/-- **The twin of K:** for every b and x, K(x) ≥ E iff E ≤ `kEnd b x`. -/
theorem kGe_iff (b x E : ℕ) : KGe b x E ↔ E ≤ kEnd b x := by
  unfold KGe kEnd
  have h0 : highOKb b x 0 = true := by
    unfold highOKb highList
    rw [decide_eq_true_iff, List.Ico.eq_nil_of_le (by omega), List.Ico.eq_nil_of_le (by omega)]
    simp
  rw [le_max_iff, ← climb_spec _ (highOKb_mono b x) (Lw b - 1) 0 E h0]
  apply or_congr Iff.rfl
  constructor
  · rintro ⟨u, h1, h2, h3⟩
    exact ⟨u, h1, by omega, (highOK_iff b x u).mp h3⟩
  · rintro ⟨u, h1, h2, h3⟩
    exact ⟨u, h1, by omega, (highOK_iff b x u).mpr h3⟩

/-- the forms the assembly uses -/
theorem jLe_iff (b x N : ℕ) (hb : 2 ≤ b) : JLe b x N ↔ jEnd b x ≤ N := by
  unfold JLe; rw [jGe_iff b x _ hb]; omega
theorem kLe_iff (b x N : ℕ) : KLe b x N ↔ kEnd b x ≤ N := by
  unfold KLe; rw [kGe_iff]; omega
theorem long_iff (b x : ℕ) (hb : 2 ≤ b) :
    Long b x ↔ bar (b - 1) ≤ jEnd b x ∨ bar (b - 1) ≤ kEnd b x := by
  unfold Long; rw [jGe_iff b x _ hb, kGe_iff]

/-! ## Probes -/

-- C12.15: K at m = 1857 (M = 619), x = 3·477 = 1431 is 244 ≥ U = ⌈13m/100⌉ = 242
#eval (jEnd 1858 1431, kEnd 1858 1431)
#guard kEnd 1858 1431 == 244

/-- the class 𝒦₃(3P) as a list -/
def k3List (P : ℕ) : List ℕ :=
  ((List.range P).filter fun x' => 0 < x' && (3 * x' ^ 3 % P == 1 || 3 * x' ^ 3 % P == P - 1)).map (3 * ·)

theorem k3List_iff (P x : ℕ) (hP : 2 ≤ P) : x ∈ k3List P ↔ K3 P x := by
  unfold k3List K3
  simp only [List.mem_map, List.mem_filter, List.mem_range, Bool.and_eq_true, decide_eq_true_eq,
    Bool.or_eq_true, beq_iff_eq]
  constructor
  · rintro ⟨x', ⟨hx'P, hx'0, hc⟩, rfl⟩
    refine ⟨x', rfl, hx'0, hx'P, ?_⟩
    rcases hc with hc | hc
    · left
      have := Nat.mod_add_div (3 * x' ^ 3) P
      rw [hc] at this
      obtain ⟨q, hq⟩ : ∃ q, 1 + P * q = 3 * x' ^ 3 := ⟨_, this⟩
      have hq' : (1 : ℤ) + (P : ℤ) * (q : ℤ) = 3 * (x' : ℤ) ^ 3 := by exact_mod_cast hq
      exact ⟨(q : ℤ), by linear_combination (-1 : ℤ) * hq'⟩
    · right
      have := Nat.mod_add_div (3 * x' ^ 3) P
      rw [hc] at this
      obtain ⟨q, hq⟩ : ∃ q, P - 1 + P * q = 3 * x' ^ 3 := ⟨_, this⟩
      have hq' : ((P - 1 : ℕ) : ℤ) + (P : ℤ) * (q : ℤ) = 3 * (x' : ℤ) ^ 3 := by exact_mod_cast hq
      rw [Nat.cast_sub (by omega : 1 ≤ P), Nat.cast_one] at hq'
      exact ⟨(q : ℤ) + 1, by linear_combination (-1 : ℤ) * hq'⟩
  · rintro ⟨x', rfl, hx'0, hx'P, hc⟩
    refine ⟨x', ⟨hx'P, hx'0, ?_⟩, rfl⟩
    rcases hc with hc | hc
    · left
      have h1 : ((3 * x' ^ 3 : ℕ) : ℤ) % (P : ℤ) = ((1 : ℕ) : ℤ) % (P : ℤ) := by
        push_cast
        exact (Int.modEq_iff_dvd.mpr hc).symm
      have h2 : (3 * x' ^ 3) % P = 1 % P := by exact_mod_cast h1
      rw [h2, Nat.mod_eq_of_lt (by omega)]
    · right
      have h1 : ((3 * x' ^ 3 : ℕ) : ℤ) % (P : ℤ) = ((P - 1 : ℕ) : ℤ) % (P : ℤ) := by
        push_cast [Nat.cast_sub (by omega : 1 ≤ P)]
        refine (Int.modEq_iff_dvd.mpr ?_).symm
        rw [show 3 * (x' : ℤ) ^ 3 - ((P : ℤ) - 1) = (3 * (x' : ℤ) ^ 3 + 1) - (P : ℤ) by ring]
        exact dvd_sub hc (dvd_refl _)
      have h2 : (3 * x' ^ 3) % P = (P - 1) % P := by exact_mod_cast h1
      rw [h2, Nat.mod_eq_of_lt (by omega)]

/-- the class digits of 3P with an end ≥ U = ⌈13m/100⌉: (x, J, K) -/
def killList (P : ℕ) : List (ℕ × ℕ × ℕ) :=
  ((k3List P).map fun x => (x, jEnd (3 * P + 1) x, kEnd (3 * P + 1) x)).filter
    fun e => cdiv (13 * (3 * P)) 100 ≤ e.2.1 || cdiv (13 * (3 * P)) 100 ≤ e.2.2

-- every class digit of 3P with its ends
#eval (k3List 619).map fun x => (x, jEnd 1858 x, kEnd 1858 x)
#eval (k3List 631).map fun x => (x, jEnd 1894 x, kEnd 1894 x)
-- C12.15's kill test: Theorem E fails at M = 619 and holds at M = 631
#eval (killList 619, killList 631)
#guard killList 619 == [(1431, (jEnd 1858 1431), 244)]
#guard killList 631 == []

/-- trial division, for the probe ranges only -/
def isPrimeB (P : ℕ) : Bool := 2 ≤ P && (List.range' 2 (P - 2)).all fun d => P % d != 0

/-- the digit-ends ≥ U of the class digits, over primes lo ≤ P < hi: (P, x, which end, value) -/
def killRange (lo hi : ℕ) : List (ℕ × ℕ × ℕ × ℕ) :=
  ((List.range' lo (hi - lo)).filter isPrimeB).flatMap fun P =>
    (k3List P).flatMap fun x =>
      let U := cdiv (13 * (3 * P)) 100
      let j := jEnd (3 * P + 1) x
      let k := kEnd (3 * P + 1) x
      (if U ≤ j then [(P, x, 0, j)] else []) ++ (if U ≤ k then [(P, x, 1, k)] else [])

-- C12.15's check: 10 genuine violations at 101 ≤ M ≤ 619 (CHECK.md); none from 631 (here up to 1000)
#eval killRange 101 620
#guard (killRange 101 620).length == 10
#guard (killRange 101 620).getLast? == some (619, 1431, 1, 244)
#guard killRange 620 1000 == []
-- 𝒦₃(3·631) is empty (1/3 is not a cube mod 631), so M = 631 alone is a vacuous test; the class digits
-- tested in 620 ≤ M < 1000:
#eval (((List.range' 620 380).filter isPrimeB).map fun P => (P, (k3List P).length)).filter (·.2 != 0)
#guard (k3List 631).length == 0
#guard ((((List.range' 620 380).filter isPrimeB).map fun P => (k3List P).length).sum) > 0

/-- a Boolean twin of `InTable`, for the count check (names distinct from Defs/Joints) -/
def inTableProbe (g d Q t : ℕ) : Bool :=
  (g == 4 && (d == 4 || d == 8) && Q == 6 && t == 12) ||
  (match rowTbl g d with
   | some (s, bs) => decide (1 ≤ Q ∧ Q ≤ bs.length ∧ 0 < t ∧ t % s = 0 ∧ t ≤ bs.getD (Q - 1) 0)
   | none => false)

def quadsProbe : List (ℕ × ℕ × ℕ × ℕ) :=
  (List.range 10).flatMap fun g => (List.range 28).flatMap fun d => (List.range 12).flatMap fun Q =>
    ((List.range 43).filter fun t => inTableProbe g d Q t).map fun t => (g, d, Q, t)

#guard quadsProbe.length == 267
#guard (quadsProbe.map fun q => (q.1, q.2.2.1, q.2.2.2)).dedup.length == 175

/-! ## Referee C's 838 exact pairs (`contrib-checks/pr104/C/ends_small.out`, rows m x J K) -/

-- ENDS_SMALL_DATA
/-- the rows of `ends_small.out` (m, x, J, K), 838 rows -/
def endsSmall : List (ℕ × ℕ × ℕ × ℕ) := [
  (30,1,0,7), (30,2,1,7), (30,3,2,7), (30,4,2,7), (30,5,4,7), (30,6,5,7), (30,7,3,7), (30,8,1,7),
  (30,9,1,7), (30,10,4,7), (30,11,1,7), (30,12,6,7), (30,13,1,7), (30,14,4,7), (30,15,2,7), (30,16,3,7),
  (30,17,2,7), (30,18,1,7), (30,19,1,7), (30,20,4,7), (30,21,5,7), (30,22,2,7), (30,23,2,7), (30,24,2,7),
  (30,25,4,7), (30,26,6,7), (30,27,6,7), (30,28,5,7), (30,29,1,7), (49,1,0,7), (49,2,1,7), (49,3,2,9),
  (49,4,3,7), (49,5,0,7), (49,6,2,7), (49,7,2,7), (49,8,8,8), (49,9,3,8), (49,10,0,8), (49,11,3,9),
  (49,12,5,9), (49,13,3,8), (49,14,2,7), (49,15,0,7), (49,16,3,7), (49,17,4,8), (49,18,5,9), (49,19,6,9),
  (49,20,0,8), (49,21,2,7), (49,22,7,9), (49,23,3,7), (49,24,4,7), (49,25,0,7), (49,26,0,7), (49,27,4,9),
  (49,28,2,7), (49,29,6,8), (49,30,0,7), (49,31,1,7), (49,32,1,7), (49,33,4,9), (49,34,5,9), (49,35,0,7),
  (49,36,7,7), (49,37,3,9), (49,38,3,7), (49,39,7,7), (49,40,0,7), (49,41,4,8), (49,42,2,7), (49,43,4,7),
  (49,44,2,8), (49,45,0,9), (49,46,7,8), (49,47,9,9), (49,48,1,7), (96,1,0,7), (96,2,1,7), (96,3,2,7),
  (96,4,3,8), (96,5,5,11), (96,6,9,12), (96,7,7,10), (96,8,4,7), (96,9,2,10), (96,10,1,15), (96,11,4,10),
  (96,12,3,7), (96,13,15,16), (96,14,9,14), (96,15,7,7), (96,16,4,7), (96,17,1,13), (96,18,4,7), (96,19,4,14),
  (96,20,7,8), (96,21,10,7), (96,22,8,11), (96,23,4,9), (96,24,2,7), (96,25,8,13), (96,26,6,11), (96,27,9,13),
  (96,28,7,9), (96,29,6,7), (96,30,9,11), (96,31,1,16), (96,32,4,7), (96,33,12,9), (96,34,5,18), (96,35,7,9),
  (96,36,2,7), (96,37,2,8), (96,38,2,12), (96,39,5,7), (96,40,4,7), (96,41,7,8), (96,42,7,11), (96,43,10,7),
  (96,44,3,9), (96,45,6,7), (96,46,19,10), (96,47,1,7), (96,48,1,7), (96,49,1,8), (96,50,15,7), (96,51,4,14),
  (96,52,6,9), (96,53,6,10), (96,54,9,8), (96,55,11,7), (96,56,4,7), (96,57,11,19), (96,58,6,8), (96,59,5,12),
  (96,60,3,7), (96,61,5,9), (96,62,3,11), (96,63,7,16), (96,64,4,7), (96,65,1,14), (96,66,8,7), (96,67,3,8),
  (96,68,7,9), (96,69,4,16), (96,70,8,8), (96,71,10,11), (96,72,2,7), (96,73,15,8), (96,74,3,9), (96,75,10,10),
  (96,76,5,7), (96,77,5,11), (96,78,5,7), (96,79,1,19), (96,80,4,7), (96,81,3,9), (96,82,4,13), (96,83,12,8),
  (96,84,2,7), (96,85,9,13), (96,86,1,12), (96,87,8,7), (96,88,1,7), (96,89,3,19), (96,90,1,7), (96,91,4,13),
  (96,92,4,9), (96,93,2,14), (96,94,4,11), (96,95,1,7), (127,1,0,7), (127,2,1,7), (127,3,2,7), (127,4,1,15),
  (127,5,4,13), (127,6,8,12), (127,7,4,13), (127,8,1,11), (127,9,5,9), (127,10,3,23), (127,11,8,9), (127,12,8,7),
  (127,13,10,8), (127,14,5,13), (127,15,12,14), (127,16,0,18), (127,17,5,7), (127,18,5,9), (127,19,10,7), (127,20,14,15),
  (127,21,3,16), (127,22,3,13), (127,23,12,12), (127,24,17,7), (127,25,13,16), (127,26,7,7), (127,27,9,11), (127,28,8,11),
  (127,29,8,8), (127,30,20,11), (127,31,8,11), (127,32,0,10), (127,33,12,15), (127,34,2,14), (127,35,5,10), (127,36,18,18),
  (127,37,9,8), (127,38,10,7), (127,39,13,19), (127,40,6,10), (127,41,13,22), (127,42,6,8), (127,43,8,15), (127,44,10,8),
  (127,45,11,10), (127,46,4,11), (127,47,7,18), (127,48,0,17), (127,49,3,7), (127,50,3,16), (127,51,6,13), (127,52,11,10),
  (127,53,9,13), (127,54,8,17), (127,55,9,14), (127,56,13,19), (127,57,9,15), (127,58,12,12), (127,59,9,14), (127,60,6,10),
  (127,61,5,10), (127,62,9,7), (127,63,4,7), (127,64,0,7), (127,65,11,10), (127,66,9,12), (127,67,12,8), (127,68,10,10),
  (127,69,1,8), (127,70,7,18), (127,71,1,15), (127,72,5,7), (127,73,2,12), (127,74,10,18), (127,75,9,7), (127,76,11,11),
  (127,77,9,14), (127,78,13,13), (127,79,10,7), (127,80,0,7), (127,81,7,7), (127,82,18,12), (127,83,7,8), (127,84,13,14),
  (127,85,2,8), (127,86,6,9), (127,87,9,13), (127,88,9,17), (127,89,6,13), (127,90,7,10), (127,91,7,13), (127,92,9,19),
  (127,93,11,11), (127,94,9,17), (127,95,3,12), (127,96,0,7), (127,97,6,8), (127,98,3,12), (127,99,6,8), (127,100,18,7),
  (127,101,7,7), (127,102,6,9), (127,103,3,13), (127,104,1,12), (127,105,7,10), (127,106,7,7), (127,107,9,8), (127,108,3,13),
  (127,109,18,14), (127,110,15,13), (127,111,12,18), (127,112,0,7), (127,113,9,13), (127,114,10,7), (127,115,9,18), (127,116,12,7),
  (127,117,15,8), (127,118,5,7), (127,119,2,11), (127,120,4,10), (127,121,4,9), (127,122,10,17), (127,123,8,11), (127,124,6,19),
  (127,125,6,13), (127,126,1,7), (200,1,0,7), (200,2,1,7), (200,3,2,7), (200,4,3,7), (200,5,4,12), (200,6,5,11),
  (200,7,7,7), (200,8,2,17), (200,9,14,14), (200,10,3,7), (200,11,3,27), (200,12,13,10), (200,13,1,11), (200,14,9,21),
  (200,15,6,10), (200,16,10,9), (200,17,9,10), (200,18,3,15), (200,19,20,10), (200,20,2,7), (200,21,7,22), (200,22,7,12),
  (200,23,20,24), (200,24,9,13), (200,25,8,7), (200,26,9,12), (200,27,21,14), (200,28,4,7), (200,29,7,16), (200,30,2,7),
  (200,31,19,12), (200,32,11,18), (200,33,2,16), (200,34,12,10), (200,35,3,11), (200,36,5,12), (200,37,9,19), (200,38,11,16),
  (200,39,11,17), (200,40,2,7), (200,41,4,12), (200,42,18,7), (200,43,9,11), (200,44,16,8), (200,45,9,11), (200,46,9,15),
  (200,47,16,7), (200,48,6,12), (200,49,1,19), (200,50,3,7), (200,51,1,17), (200,52,14,10), (200,53,13,9), (200,54,5,24),
  (200,55,9,11), (200,56,7,11), (200,57,6,12), (200,58,12,7), (200,59,12,8), (200,60,2,7), (200,61,17,32), (200,62,13,16),
  (200,63,11,19), (200,64,14,7), (200,65,9,11), (200,66,13,7), (200,67,0,7), (200,68,14,19), (200,69,13,17), (200,70,3,7),
  (200,71,8,11), (200,72,10,7), (200,73,6,13), (200,74,10,17), (200,75,9,11), (200,76,11,20), (200,77,9,17), (200,78,7,12),
  (200,79,14,9), (200,80,2,7), (200,81,13,17), (200,82,24,13), (200,83,9,20), (200,84,20,12), (200,85,9,7), (200,86,4,13),
  (200,87,9,9), (200,88,16,20), (200,89,7,21), (200,90,3,7), (200,91,7,20), (200,92,11,17), (200,93,22,7), (200,94,16,19),
  (200,95,9,11), (200,96,8,7), (200,97,2,7), (200,98,8,26), (200,99,1,7), (200,100,1,7), (200,101,1,13), (200,102,12,12),
  (200,103,11,17), (200,104,5,10), (200,105,9,10), (200,106,19,10), (200,107,11,7), (200,108,10,13), (200,109,16,11), (200,110,3,7),
  (200,111,7,16), (200,112,2,9), (200,113,6,7), (200,114,19,10), (200,115,6,11), (200,116,13,14), (200,117,7,12), (200,118,15,7),
  (200,119,9,14), (200,120,2,7), (200,121,6,13), (200,122,5,17), (200,123,6,16), (200,124,6,7), (200,125,9,11), (200,126,3,7),
  (200,127,11,8), (200,128,7,9), (200,129,3,16), (200,130,3,7), (200,131,21,9), (200,132,3,19), (200,133,9,7), (200,134,3,9),
  (200,135,0,11), (200,136,8,21), (200,137,6,7), (200,138,11,21), (200,139,11,26), (200,140,2,7), (200,141,14,11), (200,142,10,7),
  (200,143,2,11), (200,144,7,19), (200,145,9,10), (200,146,9,19), (200,147,13,9), (200,148,13,18), (200,149,1,7), (200,150,3,7),
  (200,151,1,27), (200,152,6,16), (200,153,3,7), (200,154,9,13), (200,155,9,8), (200,156,15,17), (200,157,18,12), (200,158,11,7),
  (200,159,15,12), (200,160,2,7), (200,161,13,10), (200,162,6,7), (200,163,10,12), (200,164,16,12), (200,165,9,11), (200,166,7,11),
  (200,167,9,17), (200,168,7,19), (200,169,7,22), (200,170,3,7), (200,171,17,19), (200,172,13,17), (200,173,12,15), (200,174,20,8),
  (200,175,9,9), (200,176,7,12), (200,177,7,24), (200,178,2,19), (200,179,4,11), (200,180,2,7), (200,181,6,12), (200,182,16,14),
  (200,183,9,15), (200,184,5,8), (200,185,9,11), (200,186,10,7), (200,187,4,15), (200,188,12,13), (200,189,1,10), (200,190,3,7),
  (200,191,8,20), (200,192,17,7), (200,193,5,7), (200,194,8,13), (200,195,9,11), (200,196,5,12), (200,197,11,11), (200,198,17,26),
  (200,199,1,7), (342,1,0,7), (342,2,1,7), (342,3,2,7), (342,4,3,7), (342,5,4,20), (342,6,5,23), (342,7,6,10),
  (342,8,12,28), (342,9,12,19), (342,10,5,11), (342,11,10,7), (342,12,20,23), (342,13,28,24), (342,14,22,17), (342,15,17,25),
  (342,16,22,20), (342,17,5,22), (342,18,17,22), (342,19,18,7), (342,20,20,12), (342,21,11,16), (342,22,9,12), (342,23,5,14),
  (342,24,18,22), (342,25,6,16), (342,26,3,21), (342,27,27,19), (342,28,4,14), (342,29,9,22), (342,30,15,7), (342,31,22,11),
  (342,32,13,12), (342,33,8,19), (342,34,18,25), (342,35,8,26), (342,36,8,13), (342,37,1,22), (342,38,5,11), (342,39,2,24),
  (342,40,12,9), (342,41,6,8), (342,42,10,20), (342,43,9,29), (342,44,11,29), (342,45,9,11), (342,46,5,21), (342,47,25,7),
  (342,48,7,16), (342,49,0,9), (342,50,11,8), (342,51,9,32), (342,52,7,18), (342,53,4,12), (342,54,3,22), (342,55,14,18),
  (342,56,2,28), (342,57,3,7), (342,58,14,9), (342,59,9,15), (342,60,7,20), (342,61,10,39), (342,62,26,21), (342,63,23,17),
  (342,64,13,23), (342,65,20,11), (342,66,13,14), (342,67,11,24), (342,68,8,30), (342,69,18,13), (342,70,11,9), (342,71,14,10),
  (342,72,18,13), (342,73,34,19), (342,74,9,8), (342,75,15,16), (342,76,10,7), (342,77,12,7), (342,78,20,13), (342,79,9,17),
  (342,80,13,21), (342,81,5,11), (342,82,15,18), (342,83,7,9), (342,84,20,22), (342,85,7,15), (342,86,2,24), (342,87,14,12),
  (342,88,2,23), (342,89,4,10), (342,90,20,11), (342,91,14,21), (342,92,7,20), (342,93,10,18), (342,94,7,8), (342,95,15,8),
  (342,96,10,11), (342,97,8,23), (342,98,0,9), (342,99,6,14), (342,100,5,23), (342,101,12,26), (342,102,15,7), (342,103,22,9),
  (342,104,9,22), (342,105,19,30), (342,106,4,13), (342,107,14,19), (342,108,16,14), (342,109,4,17), (342,110,33,25), (342,111,13,19),
  (342,112,26,19), (342,113,13,7), (342,114,2,7), (342,115,24,11), (342,116,12,10), (342,117,13,26), (342,118,2,17), (342,119,9,26),
  (342,120,20,9), (342,121,13,17), (342,122,17,8), (342,123,10,15), (342,124,12,13), (342,125,11,7), (342,126,10,19), (342,127,9,19),
  (342,128,11,8), (342,129,7,11), (342,130,3,11), (342,131,12,7), (342,132,7,20), (342,133,13,16), (342,134,11,21), (342,135,27,14),
  (342,136,18,12), (342,137,10,9), (342,138,6,17), (342,139,17,10), (342,140,6,18), (342,141,12,19), (342,142,16,35), (342,143,20,7),
  (342,144,18,22), (342,145,13,10), (342,146,30,21), (342,147,0,8), (342,148,7,18), (342,149,29,17), (342,150,7,22), (342,151,14,17),
  (342,152,6,12), (342,153,4,11), (342,154,10,13), (342,155,22,16), (342,156,20,14), (342,157,9,21), (342,158,9,23), (342,159,11,13),
  (342,160,2,10), (342,161,6,13), (342,162,1,22), (342,163,8,23), (342,164,20,25), (342,165,13,21), (342,166,11,21), (342,167,11,11),
  (342,168,19,22), (342,169,12,14), (342,170,27,7), (342,171,2,7), (342,172,10,20), (342,173,12,16), (342,174,20,22), (342,175,19,14),
  (342,176,28,16), (342,177,12,19), (342,178,21,17), (342,179,13,13), (342,180,10,19), (342,181,11,17), (342,182,9,13), (342,183,27,20),
  (342,184,15,21), (342,185,10,28), (342,186,11,22), (342,187,3,25), (342,188,6,11), (342,189,15,9), (342,190,10,12), (342,191,7,18),
  (342,192,14,19), (342,193,17,15), (342,194,18,34), (342,195,32,10), (342,196,0,22), (342,197,13,9), (342,198,20,17), (342,199,4,15),
  (342,200,19,12), (342,201,13,19), (342,202,12,27), (342,203,6,24), (342,204,8,12), (342,205,24,13), (342,206,18,11), (342,207,19,23),
  (342,208,8,32), (342,209,19,11), (342,210,11,19), (342,211,24,18), (342,212,7,13), (342,213,6,22), (342,214,8,15), (342,215,13,12),
  (342,216,11,19), (342,217,19,7), (342,218,15,18), (342,219,19,13), (342,220,4,17), (342,221,6,9), (342,222,3,14), (342,223,24,13),
  (342,224,23,7), (342,225,12,12), (342,226,19,7), (342,227,15,7), (342,228,2,7), (342,229,22,17), (342,230,17,16), (342,231,2,18),
  (342,232,19,15), (342,233,14,10), (342,234,18,17), (342,235,13,20), (342,236,9,20), (342,237,8,9), (342,238,6,26), (342,239,2,12),
  (342,240,9,15), (342,241,11,17), (342,242,13,13), (342,243,17,10), (342,244,14,14), (342,245,0,21), (342,246,20,19), (342,247,1,15),
  (342,248,7,8), (342,249,17,12), (342,250,14,16), (342,251,9,22), (342,252,15,19), (342,253,20,11), (342,254,2,18), (342,255,24,35),
  (342,256,16,8), (342,257,14,21), (342,258,20,16), (342,259,4,9), (342,260,13,11), (342,261,7,22), (342,262,6,16), (342,263,16,11),
  (342,264,16,22), (342,265,14,21), (342,266,8,7), (342,267,12,19), (342,268,15,20), (342,269,22,12), (342,270,16,8), (342,271,6,21),
  (342,272,27,10), (342,273,8,22), (342,274,18,22), (342,275,23,22), (342,276,17,12), (342,277,4,19), (342,278,14,15), (342,279,12,31),
  (342,280,14,25), (342,281,12,7), (342,282,14,22), (342,283,11,23), (342,284,12,12), (342,285,3,7), (342,286,1,23), (342,287,15,7),
  (342,288,9,22), (342,289,12,22), (342,290,10,18), (342,291,11,14), (342,292,14,22), (342,293,4,10), (342,294,0,11), (342,295,4,18),
  (342,296,2,24), (342,297,14,23), (342,298,3,11), (342,299,17,15), (342,300,4,10), (342,301,4,22), (342,302,19,10), (342,303,19,10),
  (342,304,6,12), (342,305,1,12), (342,306,7,20), (342,307,10,19), (342,308,6,15), (342,309,18,8), (342,310,17,13), (342,311,16,13),
  (342,312,14,21), (342,313,19,22), (342,314,6,15), (342,315,10,27), (342,316,2,14), (342,317,7,22), (342,318,6,20), (342,319,20,18),
  (342,320,11,12), (342,321,2,9), (342,322,6,19), (342,323,13,21), (342,324,17,21), (342,325,19,20), (342,326,8,9), (342,327,2,9),
  (342,328,12,15), (342,329,23,8), (342,330,5,22), (342,331,19,14), (342,332,15,18), (342,333,18,24), (342,334,17,23), (342,335,7,15),
  (342,336,8,15), (342,337,26,21), (342,338,12,15), (342,339,9,41), (342,340,6,20), (342,341,1,7)
]

/-- rows where the twins disagree with referee C -/
def endsMismatch : List (ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) :=
  (endsSmall.filter fun r => jEnd (r.1 + 1) r.2.1 != r.2.2.1 || kEnd (r.1 + 1) r.2.1 != r.2.2.2).map
    fun r => (r.1, r.2.1, r.2.2.1, r.2.2.2, jEnd (r.1 + 1) r.2.1, kEnd (r.1 + 1) r.2.1)

#eval (endsSmall.length, endsMismatch.length)
#guard endsSmall.length == 838
#guard endsMismatch == []

end F12S
