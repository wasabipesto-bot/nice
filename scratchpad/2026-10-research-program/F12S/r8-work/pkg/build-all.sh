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
# ROUND 6 (builder D; updated 2026-12-23 20:05 UTC for audit defect D2: + R6Link, F12S.Remaining12M3, R6CheckM3 and the
# check that its 24 axiom lines are standard). R6/*.lean = the 222-module import closure of R6M3 in the order of
# pkg/MANIFEST-R6.txt (unmodified copies of ~/research/f12s-r6/src/, incl. the generated rows), then R6CheckD69.
# Kernel-heavy files (R6Rows69*, R6Check69N4D_*, R6Lines69_*, R6Leaves69_*) take 40-90 s and up to 7.9 GB each.
#
# ROUND 7 (DRAFT, updated 2026-12-23 by builder F, legs F-AUD7 and the audit's D1/D2/D5; on D's round-6 script of 20:05 UTC):
# after R6CheckM3, R7/*.lean = the 44 modules of F12S/r7-work/pkg/MANIFEST-R7.txt in that order (unmodified copies of
# ~/research/f12s-r6/src/; R7M3 last, it needs R6M3), then F12S/Remaining13.lean (r7-work/pkg/F12S/). Kernel-heavy:
# R7Lines9_0 (83 s, 7.8 GB), R7Lines9_1 (42 s), R7Tabs9A/B (30-38 s), R7Data9 (55 s). Then R7Link (the link to the
# package's fields) and, after F12S.Remaining13, R7CheckAll (axioms, tested at the end). Copy step: all R7 sources
# from F12S/r7-work/src/ (the one source of record; R7Data9, R7Tables9 moved there 2026-12-23, sha256 unchanged).
#
# ROUND 8 (DRAFT, builder F, leg F-INT8): R8S/*.lean = the round-8 modules of F12S/r8-work/pkg/MANIFEST-R8.txt (FINAL section) in that order, plus R8SLink
# (unmodified copies of ~/research/f12s-r6/src/; track S, the field c12_55s), then F12S/Remaining14.lean
# (r8-work/pkg/F12S/); R8SLink after the modules, R8SCheckAll (axioms, tested) after F12S.Remaining14. Copy step:
# all R8S sources from F12S/r8-work/src/ (the one source of record). Provisional until legs S3, S8 (T2), S9 are DONE (R8SRanks, R8SExtract have no olean yet).
#
# Usage (in the package directory on eventeo, default ~/research/f12s-int; override with INTDIR=...):
#   ./build-all.sh            # deletes ./build and ./logs-all, then compiles everything
# Summary (one line per file with its exit code) goes to stdout and to ./build-all.log.
# Never lake update / cache get / lake build of Mathlib. The order is checked by int-tools/toposort.py --check.
export PATH=$HOME/.elan/bin:$PATH
cd "${INTDIR:-$HOME/research/f12s-int}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
MODS="Nine Wall Scaled Translate Integral Small Large Combine Short Hit F12S.Defs F12S.Inputs F12S.Units F12S.NonUnits F12S.Assembly F12S.Endpoints F12S.Probe F12S.Main F12S.PropV F12S.C70.Bridge F12S.C70.Shapes F12S.C70.Final F12S.C70.ProbeC70 F12S.Remaining F12S.Next.Defs F12S.Next.Fields F12S.Next.Shapes59 F12S.Next.Assembly59 F12S.Next.Assembly63 F12S.Remaining2 F12S.Next.C0 F12S.Next.C56 F12S.C57.Engines F12S.C57.Cases37 F12S.C57.Cases48 F12S.C57.Final F12S.C57.ProbeC57 F12S.Remaining3 F12S.C55.Defs F12S.C55.Smooth F12S.C55.Table F12S.C55.Assembly F12S.C55.C55n F12S.Remaining4 F12S.Remaining5 F12S.C43.Engines F12S.C43.ExclH F12S.C43.ExclI F12S.C43.StepsS1 F12S.C43.ClassesA F12S.C43.ClassesB F12S.C43.Final F12S.C43.ProbeC43 F12S.Remaining6 WeylTop.Basic WeylTop.Expo WeylTop.Vinogradov WeylTop.VanDerCorput WeylTop.Main WeylTop F12.Defs F12.Digits F12.Forms F12.Expsum Residues Quadratic Tent LemmaC Denominator Address Labels Windows Arc Block Kernel Physical Tail Cost Pairing Zero Upper Compare Grid Exclusion F12S.C65a F12S.Remaining7 F12S.C55.Assembly2 F12S.Remaining8 F12S.Smooth.Leaves F12S.Smooth.Big F12S.Remaining9 Pairs Roots Affine Six Classes DigitInputs DyadicRow SevenCheck Ledger CoverSeven SevenRow F12S.C37C58 F12S.Remaining10 MixedCheck CubeRoots MixedClasses Rotation SixPairs Gaps OddGap Sweep MixedLedger MixedRow UpperRow Boundary ShortStep BoundaryGaps OddCert FourThree Rectangle Placement FourPairs Shifts F12S.C38C45C46 F12S.Remaining11 R6Enc R6Check69 R6Base R6EncSound R6LayerDefs R6LedgerDefs R6Check69SoundA R6Check69SoundB R6Check69SoundC R6Trap R6Check69SoundD R6Check69SoundE R6Check69SoundF R6Check69SoundG R6Check69SoundH R6Check69SoundI R6Check69SoundJ R6Check69P R6Data69 R6Check69SoundP R6Check69SoundK R6Check69SoundL R6Check69N4 R6Check69N4D_1 R6Check69N4D_2 R6Check69N4D_3 R6Check69N4D_4 R6Check69N4D_5 R6Check69N4D_6 R6Check69N4D_7 R6Check69N4D_8 R6Check69N4D_9 R6Check69N4D_10 R6Check69N4D_11 R6Check69N4C R6Check69N4T R6Check69SoundN4a R6Check69SoundN4b R6Check69SoundN4 R6Arith R6Costs R6Zero R6Master R6Split R6Check69SoundT R6Check69SoundT2 R6Tables69 R6Tab69OK_0 R6Row69OK R6Tab69OK_1 R6Tab69OK_2 R6Rows69D_0 R6Rows69A_0_0 R6Rows69A_0_1 R6Rows69A_0_2 R6Rows69A_0_3 R6Rows69B4_0_0 R6Rows69B4_0_1 R6Rows69B4_0_2 R6Rows69B4_0_3 R6Rows69B4_0_4 R6Rows69B5_0_0 R6Rows69B5_0_1 R6Rows69OK_0 R6Rows69D_1 R6Rows69A_1_0 R6Rows69A_1_1 R6Rows69A_1_2 R6Rows69A_1_3 R6Rows69B4_1_0 R6Rows69B4_1_1 R6Rows69B4_1_2 R6Rows69B4_1_3 R6Rows69B4_1_4 R6Rows69B5_1_0 R6Rows69B5_1_1 R6Rows69OK_1 R6Rows69D_2 R6Rows69A_2_0 R6Rows69A_2_1 R6Rows69A_2_2 R6Rows69A_2_3 R6Rows69B4_2_0 R6Rows69B4_2_1 R6Rows69B4_2_2 R6Rows69B4_2_3 R6Rows69B4_2_4 R6Rows69B5_2_0 R6Rows69B5_2_1 R6Rows69OK_2 R6Rows69D_3 R6Rows69A_3_0 R6Rows69A_3_1 R6Rows69A_3_2 R6Rows69A_3_3 R6Rows69B4_3_0 R6Rows69B4_3_1 R6Rows69B4_3_2 R6Rows69B4_3_3 R6Rows69B4_3_4 R6Rows69B5_3_0 R6Rows69B5_3_1 R6Rows69OK_3 R6Rows69D_4 R6Rows69A_4_0 R6Rows69A_4_1 R6Rows69A_4_2 R6Rows69A_4_3 R6Rows69B4_4_0 R6Rows69B4_4_1 R6Rows69B4_4_2 R6Rows69B4_4_3 R6Rows69B4_4_4 R6Rows69B5_4_0 R6Rows69B5_4_1 R6Rows69OK_4 R6Rows69D_5 R6Rows69A_5_0 R6Rows69A_5_1 R6Rows69A_5_2 R6Rows69A_5_3 R6Rows69B4_5_0 R6Rows69B4_5_1 R6Rows69B4_5_2 R6Rows69B4_5_3 R6Rows69B4_5_4 R6Rows69B5_5_0 R6Rows69B5_5_1 R6Rows69OK_5 R6Rows69D_6 R6Rows69A_6_0 R6Rows69A_6_1 R6Rows69A_6_2 R6Rows69A_6_3 R6Rows69B4_6_0 R6Rows69B4_6_1 R6Rows69B4_6_2 R6Rows69B4_6_3 R6Rows69B4_6_4 R6Rows69B5_6_0 R6Rows69B5_6_1 R6Rows69OK_6 R6Rows69D_7 R6Rows69A_7_0 R6Rows69A_7_1 R6Rows69A_7_2 R6Rows69A_7_3 R6Rows69B4_7_0 R6Rows69B4_7_1 R6Rows69B4_7_2 R6Rows69B4_7_3 R6Rows69B4_7_4 R6Rows69B5_7_0 R6Rows69B5_7_1 R6Rows69OK_7 R6Rows69D_8 R6Rows69A_8_0 R6Rows69A_8_1 R6Rows69A_8_2 R6Rows69A_8_3 R6Rows69B4_8_0 R6Rows69B4_8_1 R6Rows69B4_8_2 R6Rows69B4_8_3 R6Rows69B4_8_4 R6Rows69B5_8_0 R6Rows69B5_8_1 R6Rows69OK_8 R6Rows69D_9 R6Rows69A_9_0 R6Rows69A_9_1 R6Rows69A_9_2 R6Rows69A_9_3 R6Rows69B4_9_0 R6Rows69B4_9_1 R6Rows69B4_9_2 R6Rows69B4_9_3 R6Rows69B4_9_4 R6Rows69B5_9_0 R6Rows69B5_9_1 R6Rows69OK_9 R6CheckLine R6CheckLineSound R6Lines69_0 R6Lines69_1 R6Lines69_2 R6Lines69_3 R6Lines69_4 R6Lines69_5 R6Lines69 R6LinesCover R6Rows69All R6Joint R6Row R6Line R6Diag R6DiagArith R6DiagId R6DiagSound R6Final R6Leaves69_D3 R6Leaves69_D4 R6Leaves69_1 R6Leaves69_D9 R6Leaves69_2 R6Leaves69_3 R6Leaves69_4 R6Leaves69_5 R6Leaves69_6 R6Leaves69_7 R6Leaves69_8 R6Leaves69_9 R6Leaves69_10 R6Leaves69_11 R6Leaves69_12 R6Leaves69_13 R6Leaves69_14 R6Leaves69_D R6Leaves69 R6Ledger R6Complete69 R6M3 R6CheckD69 F12S.Remaining12 R6Link F12S.Remaining12M3 R6CheckM3 R7Check69M9 R7Data9 R7Tables9 R7Rows9_1 R7Rows9_1_n4 R7Rows9_1_n56 R7Rows9_2 R7Rows9_2_n4 R7Rows9_2_n56 R7Rows9_3 R7Rows9_3_n4 R7Rows9_3_n56 R7Rows9_4 R7Rows9_4_n4 R7Rows9_4_n56 R7Rows9_5 R7Rows9_5_n4 R7Rows9_5_n56 R7Tabs9A R7Tabs9B R7Defs R7Check69M9SoundA R7Check69M9SoundB R7Check69M9SoundC R7Resid9 R7Check69M9SoundI R7Check69M9SoundT R7Check69M9SoundJ R7CheckLine9 R7CheckLine9Sound R7Lines9_0 R7Lines9_1 R7Lines9 R7Cover R7RowM R7Field69big R7LineM R7Assembly R7Final R7Ledger R7Data9Eq R7Rows9Ok R7M3H R7M3 R7Link F12S.Remaining13 R7CheckAll R8SCheck R8SData R8SDataOK R8STab_0 R8STab_1 R8STab_2 R8STab_3 R8STab_4 R8STab_5 R8STab_6 R8STab_7 R8STab_8 R8STab_9 R8SRows_0 R8SRows_0_z R8SRows_0_e R8SRows_1 R8SRows_1_z R8SRows_1_e R8SRows_2 R8SRows_2_z R8SRows_2_e R8SRows_3 R8SRows_3_z R8SRows_3_e R8SRows_4 R8SRows_4_z R8SRows_4_e R8SRows_5 R8SRows_5_z R8SRows_5_e R8SRows_6 R8SRows_6_z R8SRows_6_e R8SDefs R8SCheckSoundA R8SCheckSoundB R8SCheckSoundC R8SLedgerRows R8SDefs2 R8SFinal R8SVanish R8STest R8SRanks R8SFcut R8SExtractCore R8SExtract R8SPass R8SMiddle R8SPair R8SCross R8SCrossStage R8SM3H R8SM3 R8SCheckM3 R8SLink F12S.Remaining14 R8SCheckAll Check AxiomsY CheckV CheckC70 CheckNext CheckC0 CheckC56 CheckC57 CheckC55 CheckC55n CheckL0C CheckC43 CheckSmooth CheckAll"
LUMEN=" Nine Wall Scaled Translate Integral Small Large Combine Short Hit Residues Quadratic Tent LemmaC Denominator Address Labels Windows Arc Block Kernel Physical Tail Cost Pairing Zero Upper Compare Grid Exclusion Pairs Roots Affine Six Classes DigitInputs DyadicRow SevenCheck Ledger CoverSeven SevenRow MixedCheck CubeRoots MixedClasses Rotation SixPairs Gaps OddGap Sweep MixedRow UpperRow Boundary ShortStep BoundaryGaps FourThree Rectangle Placement FourPairs Shifts "
GENERATED=" MixedLedger OddCert "
R8S=" R8SCheck R8SData R8SDataOK R8STab_0 R8STab_1 R8STab_2 R8STab_3 R8STab_4 R8STab_5 R8STab_6 R8STab_7 R8STab_8 R8STab_9 R8SRows_0 R8SRows_0_z R8SRows_0_e R8SRows_1 R8SRows_1_z R8SRows_1_e R8SRows_2 R8SRows_2_z R8SRows_2_e R8SRows_3 R8SRows_3_z R8SRows_3_e R8SRows_4 R8SRows_4_z R8SRows_4_e R8SRows_5 R8SRows_5_z R8SRows_5_e R8SRows_6 R8SRows_6_z R8SRows_6_e R8SDefs R8SCheckSoundA R8SCheckSoundB R8SCheckSoundC R8SLedgerRows R8SDefs2 R8SFinal R8SVanish R8STest R8SRanks R8SFcut R8SExtractCore R8SExtract R8SPass R8SMiddle R8SPair R8SCross R8SCrossStage R8SM3H R8SM3 R8SCheckM3 R8SLink R8SCheckAll "
R7=" R7Check69M9 R7Data9 R7Tables9 R7Rows9_1 R7Rows9_1_n4 R7Rows9_1_n56 R7Rows9_2 R7Rows9_2_n4 R7Rows9_2_n56 R7Rows9_3 R7Rows9_3_n4 R7Rows9_3_n56 R7Rows9_4 R7Rows9_4_n4 R7Rows9_4_n56 R7Rows9_5 R7Rows9_5_n4 R7Rows9_5_n56 R7Tabs9A R7Tabs9B R7Defs R7Check69M9SoundA R7Check69M9SoundB R7Check69M9SoundC R7Resid9 R7Check69M9SoundI R7Check69M9SoundT R7Check69M9SoundJ R7CheckLine9 R7CheckLine9Sound R7Lines9_0 R7Lines9_1 R7Lines9 R7Cover R7RowM R7Field69big R7LineM R7Assembly R7Final R7Ledger R7Data9Eq R7Rows9Ok R7M3H R7M3 R7Link R7CheckAll "
R6=" R6Enc R6Check69 R6Base R6EncSound R6LayerDefs R6LedgerDefs R6Check69SoundA R6Check69SoundB R6Check69SoundC R6Trap R6Check69SoundD R6Check69SoundE R6Check69SoundF R6Check69SoundG R6Check69SoundH R6Check69SoundI R6Check69SoundJ R6Check69P R6Data69 R6Check69SoundP R6Check69SoundK R6Check69SoundL R6Check69N4 R6Check69N4D_1 R6Check69N4D_2 R6Check69N4D_3 R6Check69N4D_4 R6Check69N4D_5 R6Check69N4D_6 R6Check69N4D_7 R6Check69N4D_8 R6Check69N4D_9 R6Check69N4D_10 R6Check69N4D_11 R6Check69N4C R6Check69N4T R6Check69SoundN4a R6Check69SoundN4b R6Check69SoundN4 R6Arith R6Costs R6Zero R6Master R6Split R6Check69SoundT R6Check69SoundT2 R6Tables69 R6Tab69OK_0 R6Row69OK R6Tab69OK_1 R6Tab69OK_2 R6Rows69D_0 R6Rows69A_0_0 R6Rows69A_0_1 R6Rows69A_0_2 R6Rows69A_0_3 R6Rows69B4_0_0 R6Rows69B4_0_1 R6Rows69B4_0_2 R6Rows69B4_0_3 R6Rows69B4_0_4 R6Rows69B5_0_0 R6Rows69B5_0_1 R6Rows69OK_0 R6Rows69D_1 R6Rows69A_1_0 R6Rows69A_1_1 R6Rows69A_1_2 R6Rows69A_1_3 R6Rows69B4_1_0 R6Rows69B4_1_1 R6Rows69B4_1_2 R6Rows69B4_1_3 R6Rows69B4_1_4 R6Rows69B5_1_0 R6Rows69B5_1_1 R6Rows69OK_1 R6Rows69D_2 R6Rows69A_2_0 R6Rows69A_2_1 R6Rows69A_2_2 R6Rows69A_2_3 R6Rows69B4_2_0 R6Rows69B4_2_1 R6Rows69B4_2_2 R6Rows69B4_2_3 R6Rows69B4_2_4 R6Rows69B5_2_0 R6Rows69B5_2_1 R6Rows69OK_2 R6Rows69D_3 R6Rows69A_3_0 R6Rows69A_3_1 R6Rows69A_3_2 R6Rows69A_3_3 R6Rows69B4_3_0 R6Rows69B4_3_1 R6Rows69B4_3_2 R6Rows69B4_3_3 R6Rows69B4_3_4 R6Rows69B5_3_0 R6Rows69B5_3_1 R6Rows69OK_3 R6Rows69D_4 R6Rows69A_4_0 R6Rows69A_4_1 R6Rows69A_4_2 R6Rows69A_4_3 R6Rows69B4_4_0 R6Rows69B4_4_1 R6Rows69B4_4_2 R6Rows69B4_4_3 R6Rows69B4_4_4 R6Rows69B5_4_0 R6Rows69B5_4_1 R6Rows69OK_4 R6Rows69D_5 R6Rows69A_5_0 R6Rows69A_5_1 R6Rows69A_5_2 R6Rows69A_5_3 R6Rows69B4_5_0 R6Rows69B4_5_1 R6Rows69B4_5_2 R6Rows69B4_5_3 R6Rows69B4_5_4 R6Rows69B5_5_0 R6Rows69B5_5_1 R6Rows69OK_5 R6Rows69D_6 R6Rows69A_6_0 R6Rows69A_6_1 R6Rows69A_6_2 R6Rows69A_6_3 R6Rows69B4_6_0 R6Rows69B4_6_1 R6Rows69B4_6_2 R6Rows69B4_6_3 R6Rows69B4_6_4 R6Rows69B5_6_0 R6Rows69B5_6_1 R6Rows69OK_6 R6Rows69D_7 R6Rows69A_7_0 R6Rows69A_7_1 R6Rows69A_7_2 R6Rows69A_7_3 R6Rows69B4_7_0 R6Rows69B4_7_1 R6Rows69B4_7_2 R6Rows69B4_7_3 R6Rows69B4_7_4 R6Rows69B5_7_0 R6Rows69B5_7_1 R6Rows69OK_7 R6Rows69D_8 R6Rows69A_8_0 R6Rows69A_8_1 R6Rows69A_8_2 R6Rows69A_8_3 R6Rows69B4_8_0 R6Rows69B4_8_1 R6Rows69B4_8_2 R6Rows69B4_8_3 R6Rows69B4_8_4 R6Rows69B5_8_0 R6Rows69B5_8_1 R6Rows69OK_8 R6Rows69D_9 R6Rows69A_9_0 R6Rows69A_9_1 R6Rows69A_9_2 R6Rows69A_9_3 R6Rows69B4_9_0 R6Rows69B4_9_1 R6Rows69B4_9_2 R6Rows69B4_9_3 R6Rows69B4_9_4 R6Rows69B5_9_0 R6Rows69B5_9_1 R6Rows69OK_9 R6CheckLine R6CheckLineSound R6Lines69_0 R6Lines69_1 R6Lines69_2 R6Lines69_3 R6Lines69_4 R6Lines69_5 R6Lines69 R6LinesCover R6Rows69All R6Joint R6Row R6Line R6Diag R6DiagArith R6DiagId R6DiagSound R6Final R6Leaves69_D3 R6Leaves69_D4 R6Leaves69_1 R6Leaves69_D9 R6Leaves69_2 R6Leaves69_3 R6Leaves69_4 R6Leaves69_5 R6Leaves69_6 R6Leaves69_7 R6Leaves69_8 R6Leaves69_9 R6Leaves69_10 R6Leaves69_11 R6Leaves69_12 R6Leaves69_13 R6Leaves69_14 R6Leaves69_D R6Leaves69 R6Ledger R6Complete69 R6M3 R6CheckD69 R6Link R6CheckM3 "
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
    *) case "$R8S" in
    *" $m "*) src="R8S/$m.lean"; out="build/$m.olean" ;;
    *) if [ "$m" = AxiomsY ]; then src="probe-tools/AxiomsY.lean"; out="build/AxiomsY.olean"
       else src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"; fi ;;
  esac ;;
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
  echo "--- R6CheckM3 axioms (round 6, 24 results; each must be no axioms or a subset of the standard three):"
  grep "axioms" logs-all/R6CheckM3.log
  # D5: a line passes if it says "does not depend on any axioms" or lists a subset of the standard three
  r6all=$(grep -c "axioms" logs-all/R6CheckM3.log)
  r6bad=$(grep "depends on axioms" logs-all/R6CheckM3.log | sed 's/.*\[\(.*\)\]$/\1/' | tr ',' '\n' | sed 's/ //g' \
    | grep -v -E '^(propext|Classical\.choice|Quot\.sound)$' | wc -l)
  if [ "$r6all" != "24" ] || [ "$r6bad" != "0" ]; then
    echo "R6 AXIOMS CHECK FAILED ($r6all lines, $r6bad non-standard axioms)"; status=4; fi
  echo "--- CheckAll axioms:"
  grep "axioms" logs-all/CheckAll.log
  good=$(grep -c "depends on axioms: \[propext, Classical.choice, Quot.sound\]$" logs-all/CheckAll.log)
  all=$(grep -c "axioms" logs-all/CheckAll.log)
  echo "CheckAll: $good of $all axiom lines are exactly [propext, Classical.choice, Quot.sound] (expected 54 of 54)"
  [ "$good" -eq 54 ] && [ "$all" -eq 54 ] || status=4
fi
# audit defect D2 of round 7: the axioms of the rounds' results (R7Link 4 lines, R7CheckAll 48 lines), each a
# subset of [propext, Classical.choice, Quot.sound]; never Lean.ofReduceBool or Lean.trustCompiler
# R8SCheckAll count 60 and R8SM3H R8SM3 R8SCheckM3: builder A after audit defect D2 of round 8
AXCHECKS="R7Link:4 R7CheckAll:48 R8SLink:2 R8SCheckAll:60"
if [ $status -eq 0 ]; then
  for pc in $AXCHECKS; do
    f=${pc%%:*}; want=${pc##*:}
    n=$(grep -c "axioms" "logs-all/$f.log")
    ok=$(grep -cE 'depends on axioms: \[(propext|Classical\.choice|Quot\.sound)(, (propext|Classical\.choice|Quot\.sound))*\]$|does not depend on any axioms' "logs-all/$f.log")
    echo "--- $f axioms: $ok of $n lines standard (expected $want of $want)"
    grep "axioms" "logs-all/$f.log"
    [ "$ok" -eq "$want" ] && [ "$n" -eq "$want" ] || status=5
  done
fi
echo "build-all.sh end $(date -u +%Y-%m-%dT%H:%M:%SZ) status $status"
exit $status
