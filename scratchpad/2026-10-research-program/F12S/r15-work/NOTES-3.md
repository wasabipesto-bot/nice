# Notes of builder 3, round 15 of `conj12s` (a Lean check of the assembly of a written proof from hypotheses, not a Lean proof of conjecture 12)

## Evidence of the final chain (written 2026-12-25 01:31:49 UTC)

**Result:** the chain ended with `CHAIN_DONE 01:25:28Z`. All 36 modules compiled with `EXIT 0`, and the chain checks below
pass. `c12_41b_R15 : Half41b` and `c12_41_R15 : Field41` depend on the three standard axioms only.

- **Chain log** (copied here): `chain15-b3.log` and `chain15-b3.log.pids`. The log has 36 `DONE <Module> EXIT 0` lines and
  `CHAIN_DONE 01:25:28Z`. The PID file has 37 `PID` lines (1 chain, 36 compiles) and 37 `GONE` lines, so nothing still runs.
  On eventeo: `~/research/f12s-r15-b3/`.
- **Per-module output** (`chain15-b3.log.<M>.out` and the full `logs/<M>.log`, both read): no `error`, no `sorry`.
  The warnings are linter or deprecation warnings only:
  - C4Even (3): unused `hR0`, `if_pos`
  - C5Odd (3): unused `hR0`, `if_neg`
  - N1aW (1): `if_pos`
  - C6Seven (8): `if_pos`/`if_neg`, unused `<;>`
  - K3Mass (5): `if_pos`/`if_neg`, "Try this", an unused simp argument
  - K4Sep (4): unused `hy`, unused simp arguments
  - K5aScal (2): unused `try`
  - K5aLem (8): unused `<;> ring`, `if_pos`/`if_neg`
  - K5aSetup (7): unused `hR1`, unused `<;>`/`ring`
  - K5End (4): `push_neg` deprecated, unused `(field_simp; ring)`
  - V2Arc (4): `if_pos`/`if_neg`
  - V3Lem (3): unused `hy0`, unused `try`
  - F8Half (3): `if_pos`/`if_neg`
  - Every other module: none.
- **Chain list:** `final-chain15-b3.txt` has 36 modules. It differs from `design15-work/final-chain15.txt` by exactly three
  insertions: `R15K5aScal` and `R15K5aLem` before `R15K5aSetup`, and `R15V3Lem` before `R15V3Hit`. `chk_chain15.py`
  passed: OK, 36 modules.

**The six checks of Part 8:**
1. The 13 copied files in `src/` pass `sha256sum -c` against `design15-work/SHA256SUMS` (all OK). Their copies on eventeo are
   equal to them (table below).
2. The placeholder keyword appears in the 36 sources exactly once: `R15F9Field.lean` line 7, a comment (grep over `src/`).
3. `R15Axioms`' log (copied here as `R15Axioms-b3.log`), verbatim:
   `'F12S.R14.c12_41_R15' depends on axioms: [propext, Classical.choice, Quot.sound]`
   `'F12S.R14.c12_41b_R15' depends on axioms: [propext, Classical.choice, Quot.sound]`
4. The 29 `TYPE` lines of `R15Dump`'s log (full log copied as `R15Dump-b3.log`; the lines as `R15Dump-types-b3.txt`) are
   equal to `design15-work/types15.txt`: `diff` prints nothing and `cmp` reports no difference.
5. `R15Check` compiled with `EXIT 0` (01:25:19Z).
6. `R15F9Field` (01:25:14Z) was compiled after the new `R15F9Half` (01:25:09Z, sha256 d43d4033…, the round-15 file).

**Freshness:** every `build/R15*.olean` of the chain is newer than its `src/*.lean`, and newer than the `.olean` of each of
its imports: 36 modules, 110 import edges, 0 violations. The imports were read from the `import` lines of each source in
`~/research/f12s-r6/src/`, which are equal to the sources of record. Each import was resolved to the first `.olean` along
`leanpath.txt` followed by `build/`, and the mtimes were compared with Python on eventeo.

**Every `set_option` in the 36 sources** (grep over `src/`):
| file | line | option and value | why |
|---|---|---|---|
| R15C6Seven | 81 | `maxHeartbeats 1000000 in` | the model's limit |
| R15K4Sep | 105 | `maxHeartbeats 400000 in` | the model's limit |
| R15K5End | 58 | `maxHeartbeats 1000000 in` | the model's limit |
| R15K5aLem | 160 | `maxHeartbeats 1000000 in` | the model's limit |
| R15K5aSetup | 24 | `maxHeartbeats 1000000 in` | the model's limit |
| R15K5aSetup | 246 | `maxHeartbeats 1000000 in` | the model's limit |
| R15V3Hit | 21 | `maxHeartbeats 4000000 in` | the model's limit |
| R15Local | 13 | `maxRecDepth 10000` | the contributor's, unchanged |
| R15Local | 14 | `maxHeartbeats 10000000` | the contributor's, unchanged |
| R15Check | 13 | `linter.unusedVariables false` | the designer's frozen generated file; not listed in design 6.5 |

None of these is in my own legs.

**Sources and compiled files** (sha256 of the source on ivory, equal to the one on eventeo for all 36; sha256 of the
`.olean` on eventeo; mtime of the `.olean`, UTC on 2026-12-25):

| module | source sha256 (ivory = eventeo) | .olean sha256 | .olean time |
|---|---|---|---|
| R15Defs | df56d5ea973527a3de82e336a2df3c195424017dcb573da042e09ddfb5582391 | a661c91111760d2edddd4bd68648abebbfe31f09abebaaa2b470512ffae71d40 | 01:19:07 |
| R15Local | 80c493391d9947f0f564726b337f1e67ba2f2a1bbf603760c51296efcac71df2 | ffa77589aafaf4d2e9624c76622fbdab9ddd1d5c4c42471b78cf855f88ada408 | 01:19:10 |
| R15N1bCore | 883e9d80a732b1dabb7302e0c267a5bd50ae54f1c4add939018e3ed83ca8f85f | 4d75de6ce03d7296556c8cc6ded79b9dbd3a4de4812b09734a47729cb45792bc | 01:19:14 |
| R15N1bTab | 1540ceb866d110b455f4bd1c3314238180f723ca6b732326f5b581a78544aa38 | 8d4b01185131319a6a791353df53f38973b57b567a642936184cc90c66098edc | 01:19:25 |
| R15V2T58 | 3af2c479c0a3fa7ff24838d64c737905deb0fe54b31a026a7cfec213bf89ca4c | 2150866e9407a11bafea96ef9dec29061e0f4868b5a9d43aab8cb93ee8c6ccc3 | 01:19:31 |
| R15S1Seg | 1c45af937bbb41fcf24fc602224478098a69ce22830d9fbf38e6e68f92131018 | 8f62ca8f7bd2883fad3ed5b6aa8718c0de780bf1ecb558acdce4dee114c13d37 | 01:19:37 |
| R15S2Seg | 72514ee358244cb49ca8cbb846f7ca44a7b7cb901cb322fe2b5b2140256af2db | c3945cc3c2f945bd097169da4df5a181afa4a54c1cc59f9b1f7389567cb5284f | 01:19:44 |
| R15R2Half | 8f11ca53b95890225270d0f152c82b95888a191855adea422141a93e9e93aca9 | 6be140c7e4b21905a33d0c472dbf6585676e6d11c5838de0aa12cb4e5a7c4e39 | 01:19:52 |
| R15C4Even | aea771ade28332391feb1f065f70530a4ab4de59053933fa515497ef2ae42a08 | fd95ebd2792c8608bca701423c0e22ea80364b6c59a7ccf3009af1db31433b6d | 01:20:15 |
| R15C4bGrid | 21d9573069466e38b9e5c1833ec0fa346ac581f6e5b0c0d9d6b7eb69ca5480d6 | efc79573bdf18b577aaa329839ff516185e6eccd04d2a44b484145bce3f3f9c7 | 01:20:23 |
| R15C5Odd | df6fc0b6e41cdb8173aa3796362351fcdb3954b85a13c91f5194869d2e33b4ce | 2958287d2967be3764ae527d28037d07cb8e75601c6b11562d4b2e9376fb9fd2 | 01:20:38 |
| R15N1aW | b70d17b5a0ac9ae0f366c8e621821232afedc284424c5734f205ef47aab15635 | e8e9ab9b7a453fcf631275cc919ede4286e08e2be9fbc01307bc20bc6eb831e7 | 01:20:50 |
| R15C6Seven | 06ccf800587cf73f4c0e058a1b2b98124473aada23420b13a5493d25837d344f | 8dfc0bf3b4c95bef4caffd5722335f6696708eb0d6ddb5b0215cd41132f1286b | 01:21:10 |
| R15C7Pairs | 7ceb41d5f08b14a97c84b405f44025247e958e595ff28be641050b0778c9600e | e18ff675e27537ba0f781791c73257df566c45306c7937ec703543fd96a31c28 | 01:21:17 |
| R15K3Mass | 901342c7dc00a1753849cc767bca66ff172b3335613c90eebb04a35a860b1472 | 2385b816dcf0834de3bd42a236867962c2e215854df1e6ecab57c82ad320a993 | 01:21:27 |
| R15K4Sep | 24c295a77a1fbb44183f838df82b70722ada4c4d974fa80fb6a1948cf01a609d | 38b4980d9ba23a83e8af6c388854b4b83ebaf5dd0a0d63afd23c430bbae32b8c | 01:21:35 |
| R15K5aScal | 6b84964f938e69422ad39bf726ab60f4995cf002caa9063baed9d2dec027c0e6 | fc644d64560bb4ed322deac54c4457b460594752473790f9a97819a3c47286df | 01:21:54 |
| R15K5aLem | 6f56255c3bb8e283c6ef0e887d94e1c3c9361ae30ce6ae092e1d7921ca307763 | 4350b3ad0ccb0acead466a6d796def4b9514919f78b19008776abba64ffc356d | 01:22:05 |
| R15K5aSetup | a429a495d8599d3e63ff024c2e66d5c53a57445c4eb05057db41b50edaf8c7d2 | 6dd3dfe4ae2fe8d5a28b23bdfce40192e6d607a82009a23fb1aa1a648e9ab1bc | 01:22:35 |
| R15K5End | b9e681e4bb582c9d4f1c70fbe7f636f90cbd3ca67ee8f3392190cd5688746997 | 500d8e39112b4e89046c218eec81e1eff6c3fe3863ccbdbf4d87d982c02b2da4 | 01:22:46 |
| R15V1Shape | 4ccbee25e07048c902e0c4ac7652893ec1a27fb387fd5995b31ad0a9111953af | 5d63f4748e3f0cc254bbbfdf147329076ced39440ba4f7bb89a63ee4ff6bc30d | 01:23:12 |
| R15V2Arc | db5ba6b06abbfca3a8dc1e71f2a2628fda1fed5d95978ea92dbb472c37446b0e | 337074da941a430dc2109b0ff2fb085716e0e7d1433c859113755ac4036519d9 | 01:23:19 |
| R15V3Lem | d25a3f5ea728b00e4beb5d8a284a1ad1dfe6cdd591bbacf6f7fa84bcf36d9e3f | 10a8b29c47cc89e125e5d8b1457615bb5664f37ecbc095d986b7333a8071f79d | 01:23:33 |
| R15V3Hit | f910537d996a11a124b65ea7f63cb10b83a77161dc1e3e11f4710c5700d82426 | da172c674cab9a332a24b0aa26081065b6182740cea8bbc5b9a6e32a22221171 | 01:24:09 |
| R15W0Digits | eaa1cd5ccc51d4a1690f7af152173661923452c9b2378e359305856b6de886ca | a2913f80540057ab86a21d7ca6ec1918d923834ab00768430002a154dc3643c3 | 01:24:23 |
| R15W1Three | 429bcf7d3a35cbd60874ab4bb0939b07a00e4f6b359ad3315a06ee851ddb8b18 | 3ab4d91c490a377892dc10b47610f3308e66bb6ce587da243ea3da657f850235 | 01:24:33 |
| R15W2MThree | 1f5f5f1a4461c221b413089e68f87dd85da31b9d80d9a876d2ea9d2301d87002 | a1fef1e171b01f536f0d3ce184c99bfef465e5e846dd00a3547ce0319212a761 | 01:24:43 |
| R15F1Tested | d94d39f3b618d5180d29a3dd8cf5348d8110c5af213455010e4a13884e7de60c | a23444827f784d09dcf25bbe91217d036e43ce6436a747a62d1f1e7f53532a8c | 01:24:48 |
| R15F3Short | 91b402a9297208184aa04c80435e91aee76ca165a036d93b436a773c993bcbe4 | 0f18228f1b4a4395463215cd59efc9212d297e15db3d27215e052268fd24315a | 01:24:53 |
| R15F4Int | 8c7c839ee8e5a6dccc3656ee31333ba93514d7e94e3744e3def3f057e831318f | d1a0b618ba1f2e4a329b59abd0ff7524aa5eda06bf8ddb2120b6daa521bd7f86 | 01:24:58 |
| R15F8Half | 102f41d04363c69ade3c1ef9bb6e9a8fcb32e8b08a74ccb1e22d1fb5b4ee916e | 4f1f2ee4b6e96ef274e55635a76b28635b94d68c65b7681fe870afe2134ad1ec | 01:25:04 |
| R15F9Half | d43d4033d83b35fcf788dccae7b93e36d3c95b04d29a67cff578f12948ca8434 | f07f15014c6bb1fa6fb4d3b1bb1a4f57383bad871cf9496cd84c8887afeb39a2 | 01:25:09 |
| R15F9Field | aa0e8d39078d0dcb0721560388a07fbfe3425e42b1c209951d2e7ed001515e5a | 3789729d8e789bdd756043d6944d46c8ad8884dc920375ecf0eb63f75b66e098 | 01:25:13 |
| R15Check | ec411281fcc9a326f58e6eceb98a28be2efffc3c25bae6c7fe9249d798af0e20 | 8ad2043148ff5e423960381485ae32532a28005eae1d7dd7e15a3fd1974711dc | 01:25:19 |
| R15Dump | b7673066c43b513e78323bfbb1205fccdf64d52f2c367ef811ac19b758bb07ff | 1e84d49f8d188ac775bc6c5deffaa0d924edbbd9b7c0dad6a8c59a0b48f8985e | 01:25:23 |
| R15Axioms | 1518a600636c2a5660d9e1484d16c6604a6c9efa00587010206c268f860f92be | c80d67c9f1a79cbf4a26626dc6094aff1f7ac16f4e944ce704c04b1c8db1fde8 | 01:25:28 |

Hold file `~/research/keep-up.f12s-r15-b3` removed at 2026-12-25 01:31:51 UTC. Nothing of mine runs on eventeo (ps checked).

Hold file on eventeo: `~/research/keep-up.f12s-r15-b3` (created 2026-12-25 00:51 UTC).

## Final chain (launched 2026-12-25 01:19:01 UTC; this entry written 2026-12-25 01:19:42 UTC)

- Chain list: `F12S/r15-work/final-chain15-b3.txt`, 36 modules. It differs from the design's
  `design15-work/final-chain15.txt` by exactly three insertions: `R15K5aScal`, `R15K5aLem` before `R15K5aSetup`, and
  `R15V3Lem` before `R15V3Hit`. `chk_chain15.py final-chain15-b3.txt r15-work/src` printed: "OK: 36 modules, every R15
  import stands earlier, every R15 source is listed".
- Checks before the launch: the 13 copied files pass `sha256sum -c` against `design15-work/SHA256SUMS` in `src/`. The
  placeholder keyword appears in `src/` only at line 7 of `R15F9Field.lean`. Comparing the 36 sources with
  `~/research/f12s-r6/src/` showed one difference: `R15F9Half` (round 14's stub ff4ecbf4… on eventeo). I copied the new file
  d43d4033… and then all 36 hashes were equal (`src-b3.sha` = `eventeo-post.sha`, both in `r15-work/`).
- Launcher: the designer's `skchain15.sh` (sha256 67c2d0c6…, equal to SHA256SUMS), copied with the list to
  `~/research/f12s-r15-b3/` on eventeo. It ran as ONE detached `setsid nohup` script. Log:
  `~/research/f12s-r15-b3/chain15-b3.log`; PID file `chain15-b3.log.pids` (chain PID 166917); per-module output
  `chain15-b3.log.<Module>.out`.
- Slip: I read the PID file once, about 30 s after the launch, to confirm that the PIDs were recorded. That read is a look
  at a running chain.
- Hold file `~/research/keep-up.f12s-r15-b3` stayed until the evidence was written; removed at 01:31:51 UTC.

## New legs W0, W1 (written 2026-12-25 01:00 UTC; both DONE)

Same checks as below (diff against the stub removes only header lines and the placeholder line; no added import,
no `set_option`, no forbidden keyword, no placeholder keyword; `EXIT 0`, empty log; sha256 equal on ivory and eventeo).

| leg | file | lines (wc -l) | compile wall | sha256 | route |
|---|---|---|---|---|---|
| W1 | R15W1Three.lean | 75 | 10.1 s | 429bcf7d3a35cbd60874ab4bb0939b07a00e4f6b359ad3315a06ee851ddb8b18 | DONE (started 00:57, done 01:00 UTC). Design 5.2: `Lumen.Address.high` (E ≥ 8) / `low` give the window; labels by `rat_digit`, `square_eq` and the helper `w1_lab`: high cube `k = 2` and square `a = 3` both 27 (remainders 81m² + 81m + 27, 36m + 9 below m³, m²), low cube `k = −2` and square `a = 9` both 81 (remainders 27m² − 27m + 27, 72m − 9); `a = 9 ≤ E − 2` uses `E ≥ 11`; bounds from `100 ≤ m` (100m ≤ m², 100m² ≤ m³) |
| W0 | R15W0Digits.lean | 83 | 14.9 s | eaa1cd5ccc51d4a1690f7af152173661923452c9b2378e359305856b6de886ca | DONE (00:57 to 00:59 UTC). Design 5.2: `t = 9ε`, `3(y³ − ε) = 2^i H`, coprime to 3, `v1_mod2`, then `y − ε = 2^i k` with `1 ≤ y < 2^i` gives `k = 0` (y = 1) or `k = 1` (y = 2^i − 1) |

## Adapted legs (written 2026-12-25 00:57 UTC; all five DONE)

Each file: the stub's header replaced by a "PROVED leg" header, the placeholder replaced by the proof, helper
lemmas above the statement; `diff` against `sketch/round15/` removes only the header lines and the placeholder
line (statement, imports, namespace and `open` lines untouched). No added import, no `set_option`, none of
admit/axiom/native_decide/opaque/implemented_by/extern/unsafe; the placeholder's keyword occurs nowhere. Compiled
through `compile.sh` with `EXIT 0`; source on ivory and on eventeo have the same sha256 (checked after the compiles).

| leg | file | lines (wc -l) | compile wall (compile.sh) | sha256 | note |
|---|---|---|---|---|---|
| V2 | R15V2Arc.lean | 224 | 6.7 s | db5ba6b06abbfca3a8dc1e71f2a2628fda1fed5d95978ea92dbb472c37446b0e | DONE; period one with `m = 3·2^24·T`; helpers `v2_*41`; 4 deprecation warnings (`if_pos`/`if_neg`, as in the model) |
| V1 | R15V1Shape.lean | 168 | 26.4 s | 4ccbee25e07048c902e0c4ac7652893ec1a27fb387fd5995b31ad0a9111953af | DONE; helpers `v1b_mod3`, `v1b_core` |
| F1b | R15F1Tested.lean | 86 | 4.7 s | d94d39f3b618d5180d29a3dd8cf5348d8110c5af213455010e4a13884e7de60c | DONE; helpers `f1b_E`, `f1b_mbig`, `f1b_row` |
| S2 | R15S2Seg.lean | 85 | 6.4 s | 72514ee358244cb49ca8cbb846f7ca44a7b7cb901cb322fe2b5b2140256af2db | DONE; no helper |
| S1 | R15S1Seg.lean | 91 | 6.6 s | 1c45af937bbb41fcf24fc602224478098a69ce22830d9fbf38e6e68f92131018 | DONE; no helper |

## Copies (2026-12-25 00:51 UTC)

All 33 `runs/` and `sketch/round15/` entries of `design15-work/SHA256SUMS` checked OK with `sha256sum -c`; copied (cp -p) into `src/`:
R15N1bCore, R15N1bTab, R15V2T58 (from design15-work/runs/); R15Defs, R15Local (byte for byte, first line kept), R15F3Short, R15F4Int,
R15F8Half, R15F9Half, R15F9Field, R15Check, R15Dump, R15Axioms (from sketch/round15/); also my stubs R15S1Seg, R15S2Seg, R15F1Tested,
R15V1Shape, R15V2Arc, R15W0Digits, R15W1Three. Not compiled.
