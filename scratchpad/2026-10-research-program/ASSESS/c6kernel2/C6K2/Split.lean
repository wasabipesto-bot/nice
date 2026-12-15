import C6K2.Core2
/-! C6-KERNEL2: the word computation split into checkable parts (core only).
`pre k l2 n` is the narrow word (digits of n² then n³ in fields of width k); `word2 k l2 n = spread k k (pre k l2 n)`
by definition. `spreadD k t u x` applies the u spread steps t+u−1, …, t. -/

namespace C6K2

def pre (k l2 n : Nat) : Nat := n * n + ((n * n * n) <<< (k * l2))

def spreadD (k t : Nat) : Nat → Nat → Nat
  | 0, x => x
  | u+1, x => spreadD k t u (x + (x &&& sprMask k (t+u)) * ((1 <<< 2^(t+u)) - 1))

theorem spread_split (k t : Nat) : ∀ u x, spread k (t + u) x = spread k t (spreadD k t u x)
  | 0, _ => rfl
  | u+1, x => by
    show spread k (t + u) (x + (x &&& sprMask k (t + u)) * ((1 <<< 2 ^ (t + u)) - 1)) = _
    rw [spread_split k t u]; rfl

/-- Glue: a checked part and the rest give the whole spread. -/
theorem spread_chunk {k t u s x y z : Nat} (htu : t + u = s) (h1 : spreadD k t u x = y) (h2 : spread k t y = z) :
    spread k s x = z := by
  subst htu; rw [spread_split, h1, h2]

theorem spread_zero (k x : Nat) : spread k 0 x = x := rfl

theorem word2_chain {k l2 n d c : Nat} (h1 : pre k l2 n = d) (h2 : spread k k d = c) : word2 k l2 n = c := by
  subst h1; exact h2

end C6K2
