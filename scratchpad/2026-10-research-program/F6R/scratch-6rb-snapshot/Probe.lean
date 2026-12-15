import F6R.Width
namespace F6R
def segBound (k i : ℕ) : ℕ := kap i * (2 ^ k * U k) + i % 2
theorem K0_eq : K0 = 5181 := by decide +kernel
theorem kap_0 : kap 0 = 82 := by decide +kernel
theorem kap_1 : kap 1 = 22 := by decide +kernel
theorem kap_2 : kap 2 = 174 := by decide +kernel
theorem kap_3 : kap 3 = 26 := by decide +kernel
theorem kap_4 : kap 4 = 1841 := by decide +kernel
theorem kap_5 : kap 5 = 21 := by decide +kernel
theorem kap_6 : kap 6 = 92 := by decide +kernel
theorem kap_7 : kap 7 = 134 := by decide +kernel
theorem kap_8 : kap 8 = 16 := by decide +kernel
theorem kap_9 : kap 9 = 27 := by decide +kernel
theorem kap_10 : kap 10 = 13 := by decide +kernel
theorem kap_11 : kap 11 = 18 := by decide +kernel
theorem kap_12 : kap 12 = 8 := by decide +kernel
theorem kap_13 : kap 13 = 15 := by decide +kernel
theorem kap_14 : kap 14 = 1427 := by decide +kernel
theorem kap_15 : kap 15 = 242 := by decide +kernel
theorem kap_16 : kap 16 = 1015 := by decide +kernel

set_option maxHeartbeats 20000 in
theorem csA (k : ℕ) (hk : 1 ≤ k) {c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 : ℕ}
    (b1 : c1 ≤ segBound k 0) (b2 : c2 ≤ segBound k 1) (b3 : c3 ≤ segBound k 2) (b4 : c4 ≤ segBound k 3)
    (b5 : c5 ≤ segBound k 4) (b6 : c6 ≤ segBound k 5) (b7 : c7 ≤ segBound k 6) (b8 : c8 ≤ segBound k 7)
    (b9 : c9 ≤ segBound k 8) (b10 : c10 ≤ segBound k 9) (b11 : c11 ≤ segBound k 10)
    (b12 : c12 ≤ segBound k 11) (b13 : c13 ≤ segBound k 12) (b14 : c14 ≤ segBound k 13)
    (b15 : c15 ≤ segBound k 14) (b16 : c16 ≤ segBound k 15) (b17 : c17 ≤ segBound k 16) :
    c1 + (c2 + (c3 + (c4 + (c5 + (c6 + (c7 + (c8 + (c9 + (c10 + (c11 + (c12 + (c13 + (c14 + (c15
        + (c16 + (c17 + 0)))))))))))))))) ≤ K0 * (2 ^ k) ^ 3 := by
  sorry

set_option maxHeartbeats 20000 in
theorem csB (k : ℕ) (hk : 1 ≤ k) {c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 : ℕ}
    (b1 : c1 ≤ segBound k 0) (b2 : c2 ≤ segBound k 1) (b3 : c3 ≤ segBound k 2) (b4 : c4 ≤ segBound k 3)
    (b5 : c5 ≤ segBound k 4) (b6 : c6 ≤ segBound k 5) (b7 : c7 ≤ segBound k 6) (b8 : c8 ≤ segBound k 7)
    (b9 : c9 ≤ segBound k 8) (b10 : c10 ≤ segBound k 9) (b11 : c11 ≤ segBound k 10)
    (b12 : c12 ≤ segBound k 11) (b13 : c13 ≤ segBound k 12) (b14 : c14 ≤ segBound k 13)
    (b15 : c15 ≤ segBound k 14) (b16 : c16 ≤ segBound k 15) (b17 : c17 ≤ segBound k 16) :
    c1 + (c2 + (c3 + (c4 + (c5 + (c6 + (c7 + (c8 + (c9 + (c10 + (c11 + (c12 + (c13 + (c14 + (c15
        + (c16 + (c17 + 0)))))))))))))))) ≤ K0 * (2 ^ k) ^ 3 := by
  rw [segBound, kap_0] at b1
  rw [segBound, kap_1] at b2
  rw [segBound, kap_2] at b3
  rw [segBound, kap_3] at b4
  rw [segBound, kap_4] at b5
  rw [segBound, kap_5] at b6
  rw [segBound, kap_6] at b7
  rw [segBound, kap_7] at b8
  rw [segBound, kap_8] at b9
  rw [segBound, kap_9] at b10
  rw [segBound, kap_10] at b11
  rw [segBound, kap_11] at b12
  rw [segBound, kap_12] at b13
  rw [segBound, kap_13] at b14
  rw [segBound, kap_14] at b15
  rw [segBound, kap_15] at b16
  rw [segBound, kap_16] at b17
  sorry

set_option maxHeartbeats 20000 in
theorem csC (k : ℕ) (hk : 1 ≤ k) {c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 : ℕ}
    (b1 : c1 ≤ segBound k 0) (b2 : c2 ≤ segBound k 1) (b3 : c3 ≤ segBound k 2) (b4 : c4 ≤ segBound k 3)
    (b5 : c5 ≤ segBound k 4) (b6 : c6 ≤ segBound k 5) (b7 : c7 ≤ segBound k 6) (b8 : c8 ≤ segBound k 7)
    (b9 : c9 ≤ segBound k 8) (b10 : c10 ≤ segBound k 9) (b11 : c11 ≤ segBound k 10)
    (b12 : c12 ≤ segBound k 11) (b13 : c13 ≤ segBound k 12) (b14 : c14 ≤ segBound k 13)
    (b15 : c15 ≤ segBound k 14) (b16 : c16 ≤ segBound k 15) (b17 : c17 ≤ segBound k 16) :
    c1 + (c2 + (c3 + (c4 + (c5 + (c6 + (c7 + (c8 + (c9 + (c10 + (c11 + (c12 + (c13 + (c14 + (c15
        + (c16 + (c17 + 0)))))))))))))))) ≤ K0 * (2 ^ k) ^ 3 := by
  rw [segBound, kap_0] at b1
  rw [segBound, kap_1] at b2
  rw [segBound, kap_2] at b3
  rw [segBound, kap_3] at b4
  rw [segBound, kap_4] at b5
  rw [segBound, kap_5] at b6
  rw [segBound, kap_6] at b7
  rw [segBound, kap_7] at b8
  rw [segBound, kap_8] at b9
  rw [segBound, kap_9] at b10
  rw [segBound, kap_10] at b11
  rw [segBound, kap_11] at b12
  rw [segBound, kap_12] at b13
  rw [segBound, kap_13] at b14
  rw [segBound, kap_14] at b15
  rw [segBound, kap_15] at b16
  rw [segBound, kap_16] at b17
  rw [K0_eq]
  sorry

set_option maxHeartbeats 20000 in
theorem csD (k : ℕ) (hk : 1 ≤ k) {c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 : ℕ}
    (b1 : c1 ≤ segBound k 0) (b2 : c2 ≤ segBound k 1) (b3 : c3 ≤ segBound k 2) (b4 : c4 ≤ segBound k 3)
    (b5 : c5 ≤ segBound k 4) (b6 : c6 ≤ segBound k 5) (b7 : c7 ≤ segBound k 6) (b8 : c8 ≤ segBound k 7)
    (b9 : c9 ≤ segBound k 8) (b10 : c10 ≤ segBound k 9) (b11 : c11 ≤ segBound k 10)
    (b12 : c12 ≤ segBound k 11) (b13 : c13 ≤ segBound k 12) (b14 : c14 ≤ segBound k 13)
    (b15 : c15 ≤ segBound k 14) (b16 : c16 ≤ segBound k 15) (b17 : c17 ≤ segBound k 16) :
    c1 + (c2 + (c3 + (c4 + (c5 + (c6 + (c7 + (c8 + (c9 + (c10 + (c11 + (c12 + (c13 + (c14 + (c15
        + (c16 + (c17 + 0)))))))))))))))) ≤ K0 * (2 ^ k) ^ 3 := by
  rw [segBound, kap_0] at b1
  rw [segBound, kap_1] at b2
  rw [segBound, kap_2] at b3
  rw [segBound, kap_3] at b4
  rw [segBound, kap_4] at b5
  rw [segBound, kap_5] at b6
  rw [segBound, kap_6] at b7
  rw [segBound, kap_7] at b8
  rw [segBound, kap_8] at b9
  rw [segBound, kap_9] at b10
  rw [segBound, kap_10] at b11
  rw [segBound, kap_11] at b12
  rw [segBound, kap_12] at b13
  rw [segBound, kap_13] at b14
  rw [segBound, kap_14] at b15
  rw [segBound, kap_15] at b16
  rw [segBound, kap_16] at b17
  rw [K0_eq]
  generalize 2 ^ k * U k = X at *
  generalize (2 ^ k) ^ 3 = Y at *
  sorry

end F6R
