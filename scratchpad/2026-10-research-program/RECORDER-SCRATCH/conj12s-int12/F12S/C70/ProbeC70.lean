import F12S.C70.Bridge
import F12S.Probe

/-!
# F12S.C70.ProbeC70: data tests of the bridge lemmas (DESIGN-DISCHARGE.md §1(b), "Data tests before any proof")

`#guard`s only (evaluated by the elaborator; nothing added to the trusted base). Each guard tests one bridge
statement of `F12S.C70.Bridge` on data, at the six small bases b = 31, 50, 97, 128, 201, 343 (m = b − 1), using
the twins `zLow`, `highList`, `jEnd`, `kEnd`, `endsSmall` of `F12S.Probe`. B6 is generic and is tested on all
small (b, Q, R, v).
-/

namespace F12S.C70
open F12S Niceness

/-- the moduli m = b − 1 of the six small bases -/
def ms : List ℕ := [30, 49, 96, 127, 200, 342]

/-- sample x (1 ≤ x < m) for a modulus -/
def xs (m : ℕ) : List ℕ := ([1, 2, 3, 5, 7, m / 3, m / 2, m - 2, m - 1] ++ (List.range 6).map (fun i => 11 + 13 * i)).filter
  (fun x => 1 ≤ x ∧ x < m)

/-- the integers −50 … 50 -/
def ks : List ℤ := (List.range 101).map (fun i => (i : ℤ) - 50)

/-! ## B1 `lab_eq_rho` -/
#guard ms.all fun m => (xs m).all fun x => ks.all fun k =>
  lab m ((x : ℤ) ^ 3) k == ((m : ℤ) + 1) * rho m ((x : ℤ) ^ 3) k / (m : ℤ) ^ 3

/-! ## B2 `rho_pow`, B3 `rho_neg`, B4 `rho_pos` -/
#guard ms.all fun m => (xs m).all fun x => (List.range 51).all fun n =>
  (rho m ((x : ℤ) ^ 3) n - ((m : ℤ) + 1) ^ n * (x : ℤ) ^ 3) % (m : ℤ) ^ 3 == 0
#guard ms.all fun m => (xs m).all fun x => (List.range 51).all fun n =>
  (rho m ((x : ℤ) ^ 3) (-(n : ℤ)) * ((m : ℤ) + 1) ^ n - (x : ℤ) ^ 3) % (m : ℤ) ^ 3 == 0
#guard ms.all fun m => (xs m).all fun x => ks.all fun k => decide (0 < rho m ((x : ℤ) ^ 3) k)

/-! ## B5 `fracDig_eq_lab` (j = 1 … 60) -/
#guard ms.all fun m => (xs m).all fun x => (List.range' 1 60).all fun j =>
  (fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) j : ℤ) == lab m ((x : ℤ) ^ 3) ((j : ℤ) - 1)

/-! ## B6 `badic_digit`, generic: every b ≤ 7 or b = 10, Q ≤ 20 prime to b, 0 < R < Q, v ≤ 3, j < v -/
/-- false when some (b, Q, R, v, j) contradicts B6 (or a residue the lemma presupposes is not found) -/
def b6ok (b Q R v : ℕ) : Bool :=
  match (List.range (b ^ v)).find? (fun z => ((z * Q + R) % b ^ v == 0)) with
  | none => false
  | some z => (List.range v).all fun j =>
      match (List.range' 1 (Q - 1)).find? (fun ρ => (((ρ : ℤ) * (b : ℤ) ^ (j + 1) - R) % Q == 0)) with
      | none => false
      | some ρ => dig b z j == b * ρ / Q
#guard ([2, 3, 4, 5, 6, 7, 10] : List ℕ).all fun b => (List.range' 2 19).all fun Q =>
  !(Nat.Coprime b Q) || (List.range' 1 (Q - 1)).all fun R => (List.range' 1 3).all fun v => b6ok b Q R v

/-! ## B7 `dig_low_eq_lab` with the twin `zLow` (V = 40, j < 40) -/
#guard ms.all fun m => (xs m).all fun x => (List.range 40).all fun j =>
  (dig (m + 1) (zLow (m + 1) x 40) j : ℤ) == lab m ((x : ℤ) ^ 3) (-(j : ℤ) - 1)

/-! ## B8, B9 on referee C's 838 rows: labels distinct on [−J, −1], and on [z₃, K − 5] when `HighOK` at K -/
/-- the labels at a..c (inclusive) -/
def labs (m : ℕ) (x : ℕ) (a c : ℤ) : List ℤ :=
  (List.range (c - a + 1).toNat).map fun i => lab m ((x : ℤ) ^ 3) (a + i)

#guard endsSmall.all fun r => (labs r.1 r.2.1 (-(r.2.2.1 : ℤ)) (-1)).Nodup
#guard endsSmall.all fun r => !(highOKb (r.1 + 1) r.2.1 r.2.2.2) ||
  (labs r.1 r.2.1 (lead0 (r.1 + 1) (r.2.1 ^ 3) ((r.1 + 1 - 1) ^ 3)) ((r.2.2.2 : ℤ) - 5)).Nodup
-- the high guard is not vacuous: rows where `HighOK` holds at K
#eval (endsSmall.filter fun r => highOKb (r.1 + 1) r.2.1 r.2.2.2).length
#guard (endsSmall.filter fun r => highOKb (r.1 + 1) r.2.1 r.2.2.2).length == 708

end F12S.C70
