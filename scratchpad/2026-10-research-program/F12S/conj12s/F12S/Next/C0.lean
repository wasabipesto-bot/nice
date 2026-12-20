import F12S.PropV

/-!
# F12S.Next.C0: the reduction [C12] (C12.0), the field `c12_0` discharged

Written source: `PUSH24/XII2/PROOF.md` §0. Let `n = [a]^u [c]^v` (digits, high run first) be nice in base `b ≥ 3`,
`m = b − 1`, `L = u + v`, `B = b^L`, `V = b^v`. Then `m·n = a·B − D` with `D = (a − c)·V + c`, `|D| ≤ m·V`.

* **Length.** `n` has `L` digits, so `n²` has `2L − 1` or `2L` and `n³` has `3L − 2 … 3L`; their total is `b`
  (`PropV.nice_len`), so `5L − 3 ≤ b ≤ 5L` and `L = ⌈b/5⌉`.
* **Low end.** `m·n + c = V·(a·b^u − (a − c))`, so `y = n² mod V` and `z = n³ mod V` satisfy
  `V ∣ y·m² − c²` and `V ∣ z·m³ + c³`; their low `v` digits are digits of `n²`, `n³`, hence distinct.
* **High end** (`u ≥ 8`, else `K ≥ 7` by convention). With `W = b^(2L−j)`, `m²·n² = a²B² − E`,
  `E = 2aBD − D²`, `|E| ≤ 3m²BV < b³BV ≤ W` for `j ≤ u − 3`; and `m² ∤ b^j a²` (`a < m`), so
  `⌊n²/W⌋ = ⌊b^j a²/m²⌋` (`floor_key`): digit `2L − j` of `n²` is digit `j` after the point of `(a/m)²`.
  Likewise for cubes with `W = b^(3L−j)`, `|E| ≤ 7m³B²V < b⁴B²V` for `j ≤ u − 4`. For `a = m` the top two digits of
  `n²` are both `m` (`floor_key0`), so `n` is not nice.
-/

namespace F12S.Next
open F12S Niceness

/-! ## 1. Generic facts -/

/-- `n % k ≡ n (mod k)` in ℤ -/
theorem c0_dvd_mod_sub (n k : ℕ) : (k : ℤ) ∣ ((n % k : ℕ) : ℤ) - (n : ℤ) := by
  have h := Nat.mod_add_div n k
  have h' : ((n % k : ℕ) : ℤ) + (k : ℤ) * ((n / k : ℕ) : ℤ) = (n : ℤ) := by exact_mod_cast h
  exact ⟨-((n / k : ℕ) : ℤ), by linear_combination h'⟩

/-- `(b − 1)·ofDigits(replicate k d) = d·(b^k − 1)` -/
theorem ofDigits_replicate_mul (b d k : ℕ) :
    ((Nat.ofDigits b (List.replicate k d) : ℕ) : ℤ) * ((b : ℤ) - 1) = d * ((b : ℤ) ^ k - 1) := by
  induction k with
  | zero => simp [Nat.ofDigits]
  | succ k ih =>
    rw [List.replicate_succ, Nat.ofDigits_cons]
    push_cast
    rw [pow_succ]
    linear_combination (b : ℤ) * ih

/-- the two-run identity `m·n = a·b^L − ((a − c)·b^v + c)` -/
theorem two_run_eq {b n u v a c : ℕ} (h : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - (((a : ℤ) - c) * (b : ℤ) ^ v + c) := by
  have hn : n = Nat.ofDigits b (Nat.digits b n) := (Nat.ofDigits_digits b n).symm
  rw [h, Nat.ofDigits_append, List.length_replicate] at hn
  have h1 := ofDigits_replicate_mul b c v
  have h2 := ofDigits_replicate_mul b a u
  have hn' : (n : ℤ) = (Nat.ofDigits b (List.replicate v c) : ℕ) +
      (b : ℤ) ^ v * (Nat.ofDigits b (List.replicate u a) : ℕ) := by
    conv_lhs => rw [hn]
    push_cast; ring
  rw [hn', pow_add]
  linear_combination h1 + (b : ℤ) ^ v * h2

/-- digits of a nice number: positions inside each power are told apart by their digit, and no digit of `n²`
equals a digit of `n³` -/
theorem word_inj {b n : ℕ} (hb : 2 ≤ b) (h : Nice b n) :
    (∀ i j, i < len b (n ^ 2) → j < len b (n ^ 2) → dig b (n ^ 2) i = dig b (n ^ 2) j → i = j) ∧
    (∀ i j, i < len b (n ^ 3) → j < len b (n ^ 3) → dig b (n ^ 3) i = dig b (n ^ 3) j → i = j) ∧
    (∀ i j, i < len b (n ^ 2) → j < len b (n ^ 3) → dig b (n ^ 2) i ≠ dig b (n ^ 3) j) := by
  have hnd : (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Nodup := by
    have : (word b 2 3 n).Nodup := (List.Perm.nodup_iff h).mpr List.nodup_range
    exact this
  have h2 := hnd.of_append_left
  have h3 := hnd.of_append_right
  have hdis := List.disjoint_of_nodup_append hnd
  have key : ∀ N i (hi : i < len b N), dig b N i = (Nat.digits b N)[i]'hi := by
    intro N i hi
    rw [show dig b N i = N / b ^ i % b from rfl, ← Nat.getD_digits N i hb, List.getD_eq_getElem]
  refine ⟨?_, ?_, ?_⟩
  · intro i j hi hj he
    rw [key _ i hi, key _ j hj] at he
    exact h2.getElem_inj_iff.mp he
  · intro i j hi hj he
    rw [key _ i hi, key _ j hj] at he
    exact h3.getElem_inj_iff.mp he
  · intro i j hi hj he
    rw [key _ i hi, key _ j hj] at he
    exact hdis (List.getElem_mem hi) (he ▸ List.getElem_mem hj)

/-- two mapped lists with injective maps and disjoint images -/
theorem nodup_map_app {l1 l2 : List ℕ} {f g : ℕ → ℕ} (h1 : l1.Nodup) (h2 : l2.Nodup)
    (hf : ∀ i ∈ l1, ∀ j ∈ l1, f i = f j → i = j) (hg : ∀ i ∈ l2, ∀ j ∈ l2, g i = g j → i = j)
    (hfg : ∀ i ∈ l1, ∀ j ∈ l2, f i ≠ g j) : (l1.map f ++ l2.map g).Nodup := by
  refine List.Nodup.append (List.Nodup.map_on hf h1) (List.Nodup.map_on hg h2) ?_
  intro x hx hy
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
  obtain ⟨j, hj, hji⟩ := List.mem_map.mp hy
  exact hfg i hi j hj hji.symm

/-- the low digits of `N mod b^v` are those of `N` -/
theorem dig_mod {b N v i : ℕ} (hi : i < v) : dig b (N % b ^ v) i = dig b N i := by
  unfold dig
  rw [show b ^ v = b ^ i * b ^ (v - i) by rw [← pow_add]; congr 1; omega,
    Nat.mod_mul_right_div_self]
  exact Nat.mod_mod_of_dvd _ (dvd_pow_self b (by omega))

/-! ## 2. The length: `u + v = L` -/

theorem lw_eq {b n L : ℕ} (hb : 2 ≤ b) (hL1 : 1 ≤ L) (hlen : len b n = L) (hN : Nice b n) : L = Lw b := by
  have h1 : b ^ (L - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change L - 1 < len b n
    omega
  have h2 : n < b ^ L := by
    rw [← Nat.digits_length_le_iff (by omega)]
    change len b n ≤ L
    omega
  have hl := PropV.nice_len hN
  have a1 := PropV.len_sq_ge hb hL1 h1
  have a2 := PropV.len_sq_le hb h2
  have a3 := PropV.len_cu_ge hb hL1 h1
  have a4 := PropV.len_cu_le hb h2
  unfold Lw cdiv
  omega

/-! ## 3. The low end -/

theorem low_end {b n u v a c : ℕ} (hb : 3 ≤ b) (hv : 1 ≤ v)
    (hD : ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - (((a : ℤ) - c) * (b : ℤ) ^ v + c))
    (h2 : v ≤ len b (n ^ 2)) (h3 : v ≤ len b (n ^ 3)) (hN : Nice b n) : LowOK b c v := by
  have hbv : 0 < b ^ v := by positivity
  have hK : ((b : ℤ) - 1) * n + c = (b : ℤ) ^ v * ((a : ℤ) * (b : ℤ) ^ u - ((a : ℤ) - c)) := by
    rw [hD, pow_add]; ring
  have hY := c0_dvd_mod_sub (n ^ 2) (b ^ v)
  have hZ := c0_dvd_mod_sub (n ^ 3) (b ^ v)
  push_cast at hY hZ
  refine ⟨n ^ 2 % b ^ v, n ^ 3 % b ^ v, Nat.mod_lt _ hbv, Nat.mod_lt _ hbv, ?_, ?_, ?_⟩
  · have hE : ((n ^ 2 % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 2 - (c : ℤ) ^ 2
        = (((n ^ 2 % b ^ v : ℕ) : ℤ) - (n : ℤ) ^ 2) * ((b : ℤ) - 1) ^ 2
          + (((b : ℤ) - 1) * n - c) * (((b : ℤ) - 1) * n + c) := by ring
    rw [hE, hK]
    exact dvd_add (dvd_mul_of_dvd_left hY _) (Dvd.intro_left _ (by ring))
  · have hE : ((n ^ 3 % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 3 + (c : ℤ) ^ 3
        = (((n ^ 3 % b ^ v : ℕ) : ℤ) - (n : ℤ) ^ 3) * ((b : ℤ) - 1) ^ 3
          + (((b : ℤ) - 1) * n + c) * ((((b : ℤ) - 1) * n) ^ 2 - ((b : ℤ) - 1) * n * c + (c : ℤ) ^ 2) := by
      ring
    rw [hE, hK]
    exact dvd_add (dvd_mul_of_dvd_left hZ _) (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  · obtain ⟨i2, i3, i23⟩ := word_inj (by omega) hN
    apply nodup_map_app List.nodup_range List.nodup_range
    · intro i hi j hj he
      rw [List.mem_range] at hi hj
      rw [dig_mod hi, dig_mod hj] at he
      exact i2 i j (by omega) (by omega) he
    · intro i hi j hj he
      rw [List.mem_range] at hi hj
      rw [dig_mod hi, dig_mod hj] at he
      exact i3 i j (by omega) (by omega) he
    · intro i hi j hj he
      rw [List.mem_range] at hi hj
      rw [dig_mod hi, dig_mod hj] at he
      exact i23 i j (by omega) (by omega) he

/-! ## 4. The high end: the carry bound -/

/-- **the floor lemma**: `Q·N = P·W − E`, `|E| < W`, `Q ∤ P` ⇒ `⌊N/W⌋ = ⌊P/Q⌋` -/
theorem floor_key {N W P Q : ℕ} {E : ℤ} (hQ : 0 < Q) (h : (Q : ℤ) * N = P * W - E)
    (hE : |E| < W) (hr : ¬ Q ∣ P) : N / W = P / Q := by
  have hP := Nat.div_add_mod P Q
  have hr1 : 0 < P % Q := Nat.pos_of_ne_zero (fun h0 => hr (Nat.dvd_of_mod_eq_zero h0))
  have hr2 : P % Q < Q := Nat.mod_lt _ hQ
  have hE1 := abs_lt.mp hE
  have hPz : (P : ℤ) = Q * (P / Q : ℕ) + (P % Q : ℕ) := by exact_mod_cast hP.symm
  have hr1' : (1 : ℤ) ≤ (P % Q : ℕ) := by exact_mod_cast hr1
  have hr2' : ((P % Q : ℕ) : ℤ) + 1 ≤ Q := by exact_mod_cast hr2
  have hW0 : (0 : ℤ) ≤ W := by positivity
  have hQ' : (0 : ℤ) < Q := by exact_mod_cast hQ
  apply Nat.div_eq_of_lt_le
  · have : (Q : ℤ) * ((P / Q : ℕ) * W) < Q * N := by
      rw [h, hPz]; nlinarith
    have := lt_of_mul_lt_mul_left this hQ'.le
    exact_mod_cast this.le
  · have : (Q : ℤ) * N < Q * (((P / Q : ℕ) + 1) * W) := by
      rw [h, hPz]; nlinarith
    have := lt_of_mul_lt_mul_left this hQ'.le
    exact_mod_cast this

/-- the floor lemma at a multiple: `Q·N = Q·k·W − E`, `0 < E ≤ W` ⇒ `⌊N/W⌋ = k − 1` -/
theorem floor_key0 {N W k Q : ℕ} {E : ℤ} (hQ : 0 < Q) (hk : 1 ≤ k) (h : (Q : ℤ) * N = Q * k * W - E)
    (hE0 : 0 < E) (hE : E ≤ W) : N / W = k - 1 := by
  have hQ' : (0 : ℤ) < Q := by exact_mod_cast hQ
  have hQ1 : (1 : ℤ) ≤ Q := by exact_mod_cast hQ
  have hW0 : (0 : ℤ) ≤ W := by positivity
  apply Nat.div_eq_of_lt_le
  · have : (Q : ℤ) * (((k - 1 : ℕ) : ℤ) * W) ≤ Q * N := by
      rw [h]; push_cast [Nat.cast_sub hk]; nlinarith
    have := le_of_mul_le_mul_left this hQ'
    exact_mod_cast this
  · have : (Q : ℤ) * N < Q * ((((k - 1 : ℕ) : ℤ) + 1) * W) := by
      rw [h]; push_cast [Nat.cast_sub hk]; nlinarith
    have := lt_of_mul_lt_mul_left this hQ'.le
    exact_mod_cast this

/-- `|D| ≤ m·V` -/
theorem D_bound {M V a c : ℤ} (ha : 0 ≤ a) (haM : a ≤ M) (hc : 0 ≤ c) (hcM : c ≤ M) (hV : 1 ≤ V) :
    |(a - c) * V + c| ≤ M * V := by
  rw [abs_le]; constructor
  · nlinarith [mul_nonneg ha (by linarith : (0 : ℤ) ≤ V), mul_le_mul_of_nonneg_right hcM (by linarith : (0 : ℤ) ≤ V)]
  · nlinarith [mul_le_mul_of_nonneg_right haM (by linarith : (0 : ℤ) ≤ V),
      mul_nonneg hc (by linarith : (0 : ℤ) ≤ V - 1)]

/-- the square error: `|2aBD − D²| ≤ 3m²BV < b³BV ≤ W` -/
theorem sq_err {M B V W a D bb : ℤ} (ha : 0 ≤ a) (haM : a ≤ M) (hV : 0 < V) (hVB : V ≤ B)
    (hDb : |D| ≤ M * V) (h3 : 3 * M ^ 2 < bb ^ 3) (hW : bb ^ 3 * B * V ≤ W) :
    |2 * a * B * D - D ^ 2| < W := by
  have hd0 := abs_nonneg D
  have hB : 0 < B := lt_of_lt_of_le hV hVB
  have hM : 0 ≤ M := le_trans ha haM
  have hMV : 0 ≤ M * V := le_trans hd0 hDb
  have e1 : |2 * a * B * D - D ^ 2| ≤ 2 * a * B * |D| + |D| ^ 2 := by
    calc |2 * a * B * D - D ^ 2| ≤ |2 * a * B * D| + |D ^ 2| := abs_sub _ _
      _ = 2 * a * B * |D| + |D| ^ 2 := by
        rw [abs_mul, abs_pow, abs_of_nonneg (by positivity : (0 : ℤ) ≤ 2 * a * B)]
  have e2 : 2 * a * B * |D| ≤ 2 * M * B * (M * V) := by gcongr
  have e3 : |D| ^ 2 ≤ (M * V) ^ 2 := by gcongr
  have e4 : (M * V) ^ 2 ≤ M ^ 2 * V * B := by
    have : M ^ 2 * V * V ≤ M ^ 2 * V * B := by gcongr
    nlinarith
  have e5 : 3 * M ^ 2 * (B * V) < bb ^ 3 * (B * V) := by
    exact mul_lt_mul_of_pos_right h3 (by positivity)
  nlinarith

/-- the cube error: `|3a²B²D − 3aBD² + D³| ≤ 7m³B²V < b⁴B²V ≤ W` -/
theorem cu_err {M B V W a D bb : ℤ} (ha : 0 ≤ a) (haM : a ≤ M) (hV : 0 < V) (hVB : V ≤ B)
    (hDb : |D| ≤ M * V) (h4 : 7 * M ^ 3 < bb ^ 4) (hW : bb ^ 4 * B ^ 2 * V ≤ W) :
    |3 * a ^ 2 * B ^ 2 * D - 3 * a * B * D ^ 2 + D ^ 3| < W := by
  have hd0 := abs_nonneg D
  have hB : 0 < B := lt_of_lt_of_le hV hVB
  have hM : 0 ≤ M := le_trans ha haM
  have e1 : |3 * a ^ 2 * B ^ 2 * D - 3 * a * B * D ^ 2 + D ^ 3|
      ≤ 3 * a ^ 2 * B ^ 2 * |D| + 3 * a * B * |D| ^ 2 + |D| ^ 3 := by
    calc |3 * a ^ 2 * B ^ 2 * D - 3 * a * B * D ^ 2 + D ^ 3|
        ≤ |3 * a ^ 2 * B ^ 2 * D - 3 * a * B * D ^ 2| + |D ^ 3| := abs_add_le _ _
      _ ≤ |3 * a ^ 2 * B ^ 2 * D| + |3 * a * B * D ^ 2| + |D ^ 3| := by
        gcongr; exact abs_sub _ _
      _ = 3 * a ^ 2 * B ^ 2 * |D| + 3 * a * B * |D| ^ 2 + |D| ^ 3 := by
        rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_of_nonneg (by positivity : (0 : ℤ) ≤ 3 * a ^ 2 * B ^ 2),
          abs_of_nonneg (by positivity : (0 : ℤ) ≤ 3 * a * B)]
  have e2 : 3 * a ^ 2 * B ^ 2 * |D| ≤ 3 * M ^ 2 * B ^ 2 * (M * V) := by gcongr
  have e3 : 3 * a * B * |D| ^ 2 ≤ 3 * M * B * (M * V) ^ 2 := by gcongr
  have e4 : |D| ^ 3 ≤ (M * V) ^ 3 := by gcongr
  have f1 : 3 * M * B * (M * V) ^ 2 ≤ 3 * M ^ 3 * B ^ 2 * V := by
    have : 3 * M ^ 3 * B * V * V ≤ 3 * M ^ 3 * B * V * B := by gcongr
    nlinarith
  have f2 : (M * V) ^ 3 ≤ M ^ 3 * B ^ 2 * V := by
    have : M ^ 3 * V * (V * V) ≤ M ^ 3 * V * (B * B) := by gcongr
    nlinarith
  have e5 : 7 * M ^ 3 * (B ^ 2 * V) < bb ^ 4 * (B ^ 2 * V) := by
    exact mul_lt_mul_of_pos_right h4 (by positivity)
  nlinarith

/-- `m^e ∤ b^j·a^e` for `0 < a < m` -/
theorem not_dvd_top {b a j e : ℕ} (he : e ≠ 0) (ha0 : a ≠ 0) (ha : a < b - 1) :
    ¬ (b - 1) ^ e ∣ b ^ j * a ^ e := by
  intro h
  have hcop0 : Nat.Coprime (b - 1) b := by
    rw [← Nat.isCoprime_iff_coprime]
    refine ⟨-1, 1, ?_⟩
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)]
    ring
  have hcop : Nat.Coprime ((b - 1) ^ e) (b ^ j) := Nat.Coprime.pow e j hcop0
  have h2 : (b - 1) ^ e ∣ a ^ e := hcop.dvd_of_dvd_mul_left h
  have h3 : b - 1 ∣ a := (Nat.pow_dvd_pow_iff he).mp h2
  have := Nat.le_of_dvd (by omega) h3
  omega

/-- **the square at the high end**: digit `2L − j` of `n²` is digit `j` after the point of `(a/m)²` -/
theorem sq_key {b n L v a c j : ℕ} (hb : 3 ≤ b) (ha0 : a ≠ 0) (ha : a < b - 1) (hc : c < b) (hv : v ≤ L)
    (hD : ((b : ℤ) - 1) * n = a * (b : ℤ) ^ L - (((a : ℤ) - c) * (b : ℤ) ^ v + c)) (hj : v + j + 3 ≤ L) :
    n ^ 2 / b ^ (2 * L - j) = b ^ j * a ^ 2 / (b - 1) ^ 2 := by
  have hb1 : (1 : ℤ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hW : (b : ℤ) ^ 3 * (b : ℤ) ^ L * (b : ℤ) ^ v ≤ (b : ℤ) ^ (2 * L - j) := by
    rw [← pow_add, ← pow_add]; exact pow_le_pow_right₀ hb1 (by omega)
  have hP : (b : ℤ) ^ j * (b : ℤ) ^ (2 * L - j) = ((b : ℤ) ^ L) ^ 2 := by
    rw [← pow_add, ← pow_mul]; congr 1; omega
  have hb3 : (3 : ℤ) ≤ b := by exact_mod_cast hb
  have haM : (a : ℤ) ≤ (b : ℤ) - 1 := by
    have : a ≤ b - 1 := by omega
    have : ((a : ℕ) : ℤ) ≤ ((b - 1 : ℕ) : ℤ) := by exact_mod_cast this
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at this; exact this
  have hcM : (c : ℤ) ≤ (b : ℤ) - 1 := by
    have : ((c : ℕ) : ℤ) < (b : ℤ) := by exact_mod_cast hc
    linarith
  have hV1 : (1 : ℤ) ≤ (b : ℤ) ^ v := one_le_pow₀ hb1
  have hVB : (b : ℤ) ^ v ≤ (b : ℤ) ^ L := pow_le_pow_right₀ hb1 hv
  have hDb := D_bound (a := (a : ℤ)) (c := (c : ℤ)) (by positivity) haM (by positivity) hcM hV1
  apply floor_key (E := 2 * a * (b : ℤ) ^ L * (((a : ℤ) - c) * (b : ℤ) ^ v + c)
      - (((a : ℤ) - c) * (b : ℤ) ^ v + c) ^ 2)
  · have : 0 < b - 1 := by omega
    positivity
  · push_cast [Nat.cast_sub (by omega : 1 ≤ b)]
    linear_combination (((b : ℤ) - 1) * n + a * (b : ℤ) ^ L - (((a : ℤ) - c) * (b : ℤ) ^ v + c)) * hD
      - (a : ℤ) ^ 2 * hP
  · push_cast
    refine sq_err (by positivity) haM (by positivity) hVB hDb (bb := (b : ℤ)) (by nlinarith) ?_
    linarith [hW]
  · exact not_dvd_top (by norm_num) ha0 ha

/-- **the cube at the high end**: digit `3L − j` of `n³` is digit `j` after the point of `(a/m)³` -/
theorem cu_key {b n L v a c j : ℕ} (hb : 3 ≤ b) (ha0 : a ≠ 0) (ha : a < b - 1) (hc : c < b) (hv : v ≤ L)
    (hD : ((b : ℤ) - 1) * n = a * (b : ℤ) ^ L - (((a : ℤ) - c) * (b : ℤ) ^ v + c)) (hj : v + j + 4 ≤ L) :
    n ^ 3 / b ^ (3 * L - j) = b ^ j * a ^ 3 / (b - 1) ^ 3 := by
  have hb1 : (1 : ℤ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hW : (b : ℤ) ^ 4 * ((b : ℤ) ^ L) ^ 2 * (b : ℤ) ^ v ≤ (b : ℤ) ^ (3 * L - j) := by
    rw [← pow_mul, ← pow_add, ← pow_add]; exact pow_le_pow_right₀ hb1 (by omega)
  have hP : (b : ℤ) ^ j * (b : ℤ) ^ (3 * L - j) = ((b : ℤ) ^ L) ^ 3 := by
    rw [← pow_add, ← pow_mul]; congr 1; omega
  have hb3 : (3 : ℤ) ≤ b := by exact_mod_cast hb
  have haM : (a : ℤ) ≤ (b : ℤ) - 1 := by
    have : a ≤ b - 1 := by omega
    have : ((a : ℕ) : ℤ) ≤ ((b - 1 : ℕ) : ℤ) := by exact_mod_cast this
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at this; exact this
  have hcM : (c : ℤ) ≤ (b : ℤ) - 1 := by
    have : ((c : ℕ) : ℤ) < (b : ℤ) := by exact_mod_cast hc
    linarith
  have hV1 : (1 : ℤ) ≤ (b : ℤ) ^ v := one_le_pow₀ hb1
  have hVB : (b : ℤ) ^ v ≤ (b : ℤ) ^ L := pow_le_pow_right₀ hb1 hv
  have hDb := D_bound (a := (a : ℤ)) (c := (c : ℤ)) (by positivity) haM (by positivity) hcM hV1
  apply floor_key (E := 3 * (a : ℤ) ^ 2 * ((b : ℤ) ^ L) ^ 2 * (((a : ℤ) - c) * (b : ℤ) ^ v + c)
      - 3 * a * (b : ℤ) ^ L * (((a : ℤ) - c) * (b : ℤ) ^ v + c) ^ 2 + (((a : ℤ) - c) * (b : ℤ) ^ v + c) ^ 3)
  · have : 0 < b - 1 := by omega
    positivity
  · push_cast [Nat.cast_sub (by omega : 1 ≤ b)]
    have hD3 : (((b : ℤ) - 1) * n) ^ 3 = (a * (b : ℤ) ^ L - (((a : ℤ) - c) * (b : ℤ) ^ v + c)) ^ 3 := by
      rw [hD]
    linear_combination hD3 - (a : ℤ) ^ 3 * hP
  · push_cast
    refine cu_err (by positivity) haM (by positivity) hVB hDb (bb := (b : ℤ)) (by nlinarith) ?_
    linarith [hW]
  · exact not_dvd_top (by norm_num) ha0 ha

end F12S.Next
