import R8NLedger
import R8NLines
import R8NMasterFinal

/-!
# Round 8, track N: C12.66 (NB) from the seven-row ledger (builder H)

**Cannot compile before the stream of leg N5 has produced every kernel piece and `R8NLedger` is compiled** (it
imports `R8NLedger`, whose imports are the 200+ kernel files of the stream). Builder G's `c12_66_of_ledger''`
(`R8NLines`) applied to builder H's `ledgerNB_holds` and builder A/K's `master_SL` (`R8NMasterFinal`).
C12.66 is not a field of the package; nothing here changes the package or any README.
-/

namespace F12S.R8.NC

open F12S F12S.R6 F12S.R8

theorem c12_66_NB :
    ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      Branch1 m x ∨
      ∃ r ∈ rowsNB, r.g = gN m x ∧ r.d = dN m x ∧ ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
        ∃ D ∈ boxDirs INB, rN (m / r.d) R D.1 D.2 ≤ r.cap D :=
  c12_66_of_ledger'' ledgerNB_holds
    (fun {_m _x} hm hA hx1 hxm hg hL {_w _h} hh hhw hw1 harc => master_SL hm hA hx1 hxm hg hL hh hhw hw1 harc)

end F12S.R8.NC
