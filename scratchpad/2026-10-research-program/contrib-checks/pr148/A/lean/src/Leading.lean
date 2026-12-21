import Root

/- Contributor: Lumen, model GPT-6. Leading pair indices and power gaps. -/
open Niceness
namespace Lumen.Leading

def Same (b cut x y : ℕ) : Prop :=
  ∀ i : ℕ, cut ≤ i → dig b x i / 2 = dig b y i / 2

theorem atMostOne {b c x y i : ℕ} (h : Same b c x y) (hi : c ≤ i) :
    let u := x / b^i
    let v := y / b^i
    u % b ≤ v % b + 1 ∧ v % b ≤ u % b + 1 := by
  have a := h i hi
  unfold dig at a
  dsimp
  omega

theorem first {b c x y : ℕ} (hb : 16 ≤ b) (big : x + 2*b^c < y)
    (h : Same b c x y) :
    ∃ k : ℕ, c ≤ k ∧ y / b^(k+1) = x / b^(k+1) + 1 := by
  have bp : 1 < b := by omega
  have hn : ∃ i : ℕ, x / b^i = y / b^i := by
    refine ⟨len b y, ?_⟩
    have lt : y < b ^ len b y := Nat.lt_base_pow_length_digits bp
    rw [Nat.div_eq_of_lt lt, Nat.div_eq_of_lt (show x < b ^ len b y by omega)]
  let m := Nat.find hn
  have heq : x / b^m = y / b^m := Nat.find_spec hn
  have base : x / b^(c+1) ≠ y / b^(c+1) := by
    intro eq
    rw [pow_succ, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul] at eq
    have em := Nat.mod_add_div (x / b^c) b
    rw [eq] at em
    have hle : y / b^c ≤ x / b^c + 1 := by
      have := (atMostOne h le_rfl).2
      have := Nat.mod_add_div (y / b^c) b
      omega
    have hl := Nat.mul_le_mul_left (b^c) hle
    rw [mul_add, mul_one] at hl
    have := Nat.mod_add_div x (b^c)
    have := Nat.mod_add_div y (b^c)
    have h0 := Nat.zero_le (x % b^c)
    have := Nat.mod_lt y (by positivity : 0 < b^c)
    omega
  have lower : c+1 < m := by
    by_contra! lm
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le lm
    apply base
    rw [hd, pow_add, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul, heq]
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show 2 ≤ m by omega)
  have hm : m = k+1+1 := by omega
  have ne : x / b^(k+1) ≠ y / b^(k+1) := Nat.find_min hn (show k+1 < m by omega)
  rw [hm, pow_succ b (k+1), ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul] at heq
  have em := Nat.mod_add_div (x / b^(k+1)) b
  rw [heq] at em
  have := Nat.mod_add_div (y / b^(k+1)) b
  have := (atMostOne h (show c ≤ k+1 by omega)).2
  have := Nat.div_le_div_right (show x ≤ y by omega) (c := b^(k+1))
  exact ⟨k,by omega,by omega⟩

theorem gap {b c x y : ℕ} (hb : 16 ≤ b) (big : x + 2*b^c < y)
    (h : Same b c x y) :
    ∃ j : ℕ, 7*b^j + 8*x ≤ 8*y ∧ 8*y ≤ 9*b^j + 8*x := by
  obtain ⟨k,hk,he⟩ := first hb big h
  rw [pow_succ, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul] at he
  have em := Nat.mod_add_div (y / b^k) b
  rw [he, mul_add, mul_one] at em
  have close := atMostOne h hk
  have := Nat.mod_add_div (x / b^k) b
  have lo : b + x / b^k ≤ y / b^k + 1 := by omega
  have hi : y / b^k ≤ b + x / b^k + 1 := by omega
  have h1 := Nat.mul_le_mul_left (b^k) lo
  have h2 := Nat.mul_le_mul_left (b^k) hi
  simp only [mul_add, mul_one] at h1 h2
  have := Nat.mod_add_div x (b^k)
  have := Nat.mod_add_div y (b^k)
  have := Nat.mod_lt x (by positivity : 0 < b^k)
  have := Nat.mod_lt y (by positivity : 0 < b^k)
  have hx := Nat.zero_le (x % b^k)
  have hy := Nat.zero_le (y % b^k)
  have h3 := Nat.mul_le_mul_left (b^k) hb
  refine ⟨k+1, ?_⟩
  rw [pow_succ]
  omega

end Lumen.Leading
