#!/bin/bash
# Compile EVERY .lean file of the package conj12s on eventeo, from an EMPTY ./build, one file at a time, in
# dependency order, under the shared Lean lock. Stops at the first non-zero exit and at the first
# "declaration uses 'sorry'". At the end checks that each `#print axioms` line of CheckAll is exactly
# [propext, Classical.choice, Quot.sound].
#
# Dan's package (NicenessConjectures.Statements, pinned rev in lakefile.toml/lake-manifest.json) and Mathlib are
# taken already built through leanpath.txt, as every earlier build script of this package does; nothing of
# theirs is recompiled. The contributed files in Lumen/ are compiled as top-level modules (build/<Name>.olean),
# as build-c70.sh/build-c57.sh do; probe-tools/AxiomsY.lean likewise as AxiomsY. Our own WeylTop/** and F12/**
# (copies of LEANC/weyl-top and F12/conj12p, hashes in DEPS-SHA256SUMS) compile under their own module names (INT7).
# Generated/*.lean (our generated files, hashes and generators in Generated/SHA256SUMS) compile as top-level modules
# (INT10). Each compile runs under int-tools/wrap.py, which appends wall time and peak RSS to the per-file log (INT10).
#
# ROUND 6 (DRAFT, leg 16 preparation): R6/*.lean (round 6, flat modules, unmodified copies of
# F12S/r6-work/src/) and F12S/Remaining12.lean are compiled after F12S.Remaining11.
#
# ROUND 7 (DRAFT, leg 10 preparation): R7/*.lean (round 7, flat modules, unmodified copies of
# F12S/r7-work/src/) and F12S/Remaining13.lean are compiled after F12S.Remaining12.
#
# Usage (in the package directory on eventeo, default ~/research/f12s-int; override with INTDIR=...):
#   ./build-all.sh            # deletes ./build and ./logs-all, then compiles everything
# Summary (one line per file with its exit code) goes to stdout and to ./build-all.log.
# Never lake update / cache get / lake build of Mathlib. The order is checked by int-tools/toposort.py --check.
export PATH=$HOME/.elan/bin:$PATH
cd "${INTDIR:-$HOME/research/f12s-int}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
MODS="Nine Wall Scaled Translate Integral Small Large Combine Short Hit F12S.Defs F12S.Inputs F12S.Units F12S.NonUnits F12S.Assembly F12S.Endpoints F12S.Probe F12S.Main F12S.PropV F12S.C70.Bridge F12S.C70.Shapes F12S.C70.Final F12S.C70.ProbeC70 F12S.Remaining F12S.Next.Defs F12S.Next.Fields F12S.Next.Shapes59 F12S.Next.Assembly59 F12S.Next.Assembly63 F12S.Remaining2 F12S.Next.C0 F12S.Next.C56 F12S.C57.Engines F12S.C57.Cases37 F12S.C57.Cases48 F12S.C57.Final F12S.C57.ProbeC57 F12S.Remaining3 F12S.C55.Defs F12S.C55.Smooth F12S.C55.Table F12S.C55.Assembly F12S.C55.C55n F12S.Remaining4 F12S.Remaining5 F12S.C43.Engines F12S.C43.ExclH F12S.C43.ExclI F12S.C43.StepsS1 F12S.C43.ClassesA F12S.C43.ClassesB F12S.C43.Final F12S.C43.ProbeC43 F12S.Remaining6 WeylTop.Basic WeylTop.Expo WeylTop.Vinogradov WeylTop.VanDerCorput WeylTop.Main WeylTop F12.Defs F12.Digits F12.Forms F12.Expsum Residues Quadratic Tent LemmaC Denominator Address Labels Windows Arc Block Kernel Physical Tail Cost Pairing Zero Upper Compare Grid Exclusion F12S.C65a F12S.Remaining7 F12S.C55.Assembly2 F12S.Remaining8 F12S.Smooth.Leaves F12S.Smooth.Big F12S.Remaining9 Pairs Roots Affine Six Classes DigitInputs DyadicRow SevenCheck Ledger CoverSeven SevenRow F12S.C37C58 F12S.Remaining10 MixedCheck CubeRoots MixedClasses Rotation SixPairs Gaps OddGap Sweep MixedLedger MixedRow UpperRow Boundary ShortStep BoundaryGaps OddCert FourThree Rectangle Placement FourPairs Shifts F12S.C38C45C46 F12S.Remaining11 R6Base R6Arith R6Enc R6Check69 R6EncSound R6LayerDefs R6LedgerDefs R6Check69SoundA R6Check69SoundB R6Check69SoundC R6Trap R6Check69SoundD R6Check69SoundE R6CheckArith R6Costs R6CheckCosts R6Diag R6CheckDiag R6DiagArith R6DiagId R6DiagSound R6CheckDiagSound R6CheckEnc R6Zero R6Master R6Split R6Line R6CheckFixedLine R6Joint R6CheckJoint R6CheckLine R6CheckLineSound R6Lines69_0 R6Lines69_1 R6Lines69_2 R6Lines69_3 R6Lines69_4 R6Lines69_5 R6Lines69 R6CheckLines69 R6LinesCover R6CheckLinesCover R6CheckMaster R6Row R6CheckRow R6CheckSplit R6CheckTrap R6CheckZero R6Final F12S.Remaining12 R7Defs R7Assembly R7CheckLine9 R7CheckLine9Sound R7Lines9_0 R7Lines9_1 R7Lines9 R7Cover R7AxiomsB R7Check69M9 R7Check69M9SoundA R7Check69M9SoundB R7CheckAssembly R7RowM R7Field69big R7CheckField69big R7LineM R7Final R7CheckFinal R7Ledger R7CheckLedger R7CheckLineM R7CheckRowM R7Rows9_1 R7Rows9_1_n4 R7Rows9_1_n56 R7Rows9_2 R7Rows9_2_n4 R7Rows9_2_n56 R7Rows9_3 R7Rows9_3_n4 R7Rows9_3_n56 R7Rows9_4 R7Rows9_4_n4 R7Rows9_4_n56 R7Rows9_5 R7Rows9_5_n4 R7Rows9_5_n56 F12S.Remaining13 Check AxiomsY CheckV CheckC70 CheckNext CheckC0 CheckC56 CheckC57 CheckC55 CheckC55n CheckL0C CheckC43 CheckSmooth CheckAll"
LUMEN=" Nine Wall Scaled Translate Integral Small Large Combine Short Hit Residues Quadratic Tent LemmaC Denominator Address Labels Windows Arc Block Kernel Physical Tail Cost Pairing Zero Upper Compare Grid Exclusion Pairs Roots Affine Six Classes DigitInputs DyadicRow SevenCheck Ledger CoverSeven SevenRow MixedCheck CubeRoots MixedClasses Rotation SixPairs Gaps OddGap Sweep MixedRow UpperRow Boundary ShortStep BoundaryGaps FourThree Rectangle Placement FourPairs Shifts "
GENERATED=" MixedLedger OddCert "
R7=" R7Defs R7Assembly R7CheckLine9 R7CheckLine9Sound R7Lines9_0 R7Lines9_1 R7Lines9 R7Cover R7AxiomsB R7Check69M9 R7Check69M9SoundA R7Check69M9SoundB R7CheckAssembly R7RowM R7Field69big R7CheckField69big R7LineM R7Final R7CheckFinal R7Ledger R7CheckLedger R7CheckLineM R7CheckRowM R7Rows9_1 R7Rows9_1_n4 R7Rows9_1_n56 R7Rows9_2 R7Rows9_2_n4 R7Rows9_2_n56 R7Rows9_3 R7Rows9_3_n4 R7Rows9_3_n56 R7Rows9_4 R7Rows9_4_n4 R7Rows9_4_n56 R7Rows9_5 R7Rows9_5_n4 R7Rows9_5_n56 "
R6=" R6Base R6Arith R6Enc R6Check69 R6EncSound R6LayerDefs R6LedgerDefs R6Check69SoundA R6Check69SoundB R6Check69SoundC R6Trap R6Check69SoundD R6Check69SoundE R6CheckArith R6Costs R6CheckCosts R6Diag R6CheckDiag R6DiagArith R6DiagId R6DiagSound R6CheckDiagSound R6CheckEnc R6Zero R6Master R6Split R6Line R6CheckFixedLine R6Joint R6CheckJoint R6CheckLine R6CheckLineSound R6Lines69_0 R6Lines69_1 R6Lines69_2 R6Lines69_3 R6Lines69_4 R6Lines69_5 R6Lines69 R6CheckLines69 R6LinesCover R6CheckLinesCover R6CheckMaster R6Row R6CheckRow R6CheckSplit R6CheckTrap R6CheckZero R6Final "
rm -rf build logs-all
mkdir -p build logs-all
exec > >(tee build-all.log) 2>&1
echo "build-all.sh start $(date -u +%Y-%m-%dT%H:%M:%SZ) in $PWD, lean $(lean --version | head -1)"
n=0; status=0
for m in $MODS; do
  case "$LUMEN" in
    *" $m "*) src="Lumen/$m.lean"; out="build/$m.olean" ;;
    *) case "$GENERATED" in
    *" $m "*) src="Generated/$m.lean"; out="build/$m.olean" ;;
    *) case "$R6" in
    *" $m "*) src="R6/$m.lean"; out="build/$m.olean" ;;
    *) case "$R7" in
    *" $m "*) src="R7/$m.lean"; out="build/$m.olean" ;;
    *) if [ "$m" = AxiomsY ]; then src="probe-tools/AxiomsY.lean"; out="build/AxiomsY.olean"
       else src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"; fi ;;
  esac ;;
  esac ;;
  esac ;;
  esac
  if [ ! -f "$src" ]; then echo "=== $m: source $src MISSING"; status=2; break; fi
  mkdir -p "$(dirname "$out")"
  t0=$(date -u +%H:%M:%S)
  flock ~/research/pr-lean.lock nice -n 10 python3 -I int-tools/wrap.py timeout 900 lean -o "$out" "$src" > "logs-all/$m.log" 2>&1
  e=$?
  n=$((n+1))
  echo "=== $m ($src, sha256 $(sha256sum "$src" | cut -c1-16)) exit $e $t0-$(date -u +%H:%M:%S) [$(tail -1 "logs-all/$m.log" | sed 's/^=== //')]"
  if [ $e -ne 0 ]; then echo "--- first error lines:"; grep -m5 -n "error" "logs-all/$m.log"; status=$e; break; fi
  if grep -qi "declaration uses .sorry" "logs-all/$m.log"; then echo "--- SORRY in $m:"; grep -i -m5 "sorry" "logs-all/$m.log"; status=3; break; fi
done
echo "files compiled: $n of $(echo $MODS | wc -w)"
if [ $status -eq 0 ]; then
  echo "--- CheckAll axioms:"
  grep "axioms" logs-all/CheckAll.log
  good=$(grep -c "depends on axioms: \[propext, Classical.choice, Quot.sound\]$" logs-all/CheckAll.log)
  all=$(grep -c "axioms" logs-all/CheckAll.log)
  echo "CheckAll: $good of $all axiom lines are exactly [propext, Classical.choice, Quot.sound] (expected 54 of 54)"
  [ "$good" -eq 54 ] && [ "$all" -eq 54 ] || status=4
fi
echo "build-all.sh end $(date -u +%Y-%m-%dT%H:%M:%SZ) status $status"
exit $status
