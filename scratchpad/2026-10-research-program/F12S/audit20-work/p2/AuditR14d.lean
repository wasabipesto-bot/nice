import AuditR14

/-! Audit 20, round 14 phase 2: the constants inside every power instance (`HPow.hPow`'s instance argument) of
the 23 frozen statements, of the S0 lemmas and of the consumers: `Monoid.Pow` (the library's) or `instPowNat`
(core's). Not a Lean proof of conjecture 12. -/

open Lean Elab Command Meta

run_cmd liftTermElabM do
  let env ← getEnv
  let mut core : Array Name := #[]
  let mut lib : Array Name := #[]
  for n in [`t41_ge, `ubound_r14, `sub_r14, `cost14, `claim14, `freq14, `theta14, `inv_odd14, `inv_even14,
      `refl_int41, `three_centres14, `two_centres14, `end_rows41, `end_tested14, `nec_even14, `ends_sound14,
      `ret_prod14, `chkCT_sound14, `chkT_sound14, `chkJ_sound14, `chkU_sound14, `fin_of_runs14, `fin14,
      `s0_chkCT14, `s0_chkT14_succ, `s0_chkU14_succ, `ends41, `m_big14, `c12_41a_R14] do
    let b := (env.find? (`F12S.R14 ++ n)).get!
    let insts := powInsts b.type
    let cs := insts.foldl (fun acc i => acc ++ i.getUsedConstants) #[]
    let hasCore := cs.contains ``instPowNat
    let hasLib := cs.contains `Monoid.npow || cs.contains `Monoid.Pow
    if hasCore then core := core.push n
    if hasLib then lib := lib.push n
    logInfo m!"POWC {n}: {insts.size} instance(s); instPowNat {hasCore}; library monoid power {hasLib}; consts {cs.toList.eraseDups}"
  logInfo m!"POWSUM with core instPowNat: {core}; with Monoid.Pow: {lib}"
