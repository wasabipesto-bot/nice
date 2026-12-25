# NOTES-X (role X: package owner, legs 1–2 without the probes)

Defs and Inputs compiled 2026-12-20 02:41 UTC (eventeo ~/research/f12s, exit 0 both; build/F12S/Defs.olean, build/F12S/Inputs.olean).

## Layout
- Source of record: this directory. eventeo mirror: `~/research/f12s/` (same relative paths; `.lake/packages` links and `leanpath.txt` copied from `~/research/f12s-design/`).
- Compile: `cd ~/research/f12s && ./build.sh F12S.Defs F12S.Inputs ...` (plain `lean -o build/...` under `flock ~/research/pr-lean.lock`, LEAN_PATH = leanpath.txt + build/). Importers of our files need `build/` on LEAN_PATH, which build.sh sets.
- `Endpoints : Prop` (DESIGN §4) is defined in `F12S/Defs.lean` so that role Y can import it.

## Proposed / applied changes to frozen statements
(none: every definition and every field of `Inputs` is as in `F12S/sketch/Design.lean`, byte for byte in the statements; only doc comments added.)

## Log
- 02:44 UTC: Units.lean (8 joints of the sketch + `unit_not_long` = C12.65 (c)), NonUnits.lean (`family_of_exc70`, `nonunit_in_classes`), Assembly.lean (`small_bases`, `family_bases`, `long_in_classes`, `large_bases`, `conj12_of_inputs_E`) all compile, exit 0, first attempt; no sorry.
  Check.lean: `conj12_of_inputs_E : Inputs → Endpoints → Niceness.conj12` depends on [propext, Classical.choice, Quot.sound].
- Deviations from the design: (1) the 8 joint lemmas live at the top of Units.lean (no separate file); (2) `Endpoints` is defined in Defs.lean; (3) compiles use plain `lean -o` with LEAN_PATH from leanpath.txt (as in ~/research/f12s-design), not `lake env`.
- 02:55 UTC: role Y's Endpoints.lean (`endpoints : Endpoints`) compiled in my tree; Main.lean (`conj12_of_inputs I := conj12_of_inputs_E I endpoints`) and Check.lean compile. No kill criterion, no 20th field.
- 02:58 UTC: full `./build.sh` on eventeo (Defs, Inputs, Units, NonUnits, Assembly, Endpoints, Probe, Main, Check), every file exit 0, log `~/research/f12s/logs/full.log`. Axioms of `conj12_of_inputs_E`, `conj12_of_inputs`, `endpoints`: [propext, Classical.choice, Quot.sound]. No sorry/admit/axiom/native_decide/opaque/implemented_by/unsafe in any file (grep). Lines: Defs 148, Inputs 93, Units 98, NonUnits 66, Assembly 82, Endpoints 108 (Y), Probe 467 (Y), Main 17, Check 10.
- Left for X: nothing. Left for the program: role Z's audit of the statements; nothing of mine is running.
