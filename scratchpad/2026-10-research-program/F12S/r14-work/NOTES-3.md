# Notes of builder 3, round 14 of `conj12s` (`F12S`)

The package `F12S/conj12s/` is a Lean check of the assembly of the written proof of conjecture 12 from named
hypotheses; it is not a Lean proof of conjecture 12. Round 14 closes on `c12_41a_R14 : Half41a` alone.

- Started 2026-12-24T23:11Z (date -u). Hold file on eventeo: `~/research/keep-up.f12s-r14-b3` (created at the start).
- Background PID file (if any chain is detached): `~/research/f12s-r6/b3chain.pids` (none yet).
- set_option lines in my files: none so far.
- Added imports: `import R14Defs` in `R14S0Eq` (audit N1).

## Final chain: DONE. Evidence of brief rule 5 and audit note N2 (written 23:40Z, date -u)

Round 14 closes on `c12_41a_R14 : Half41a` (bases 3·2^i + 1, 23 ≤ i ≤ 57) alone; `c12_41_R15` keeps `sorryAx`
through `R15F9Half` until round 15. The package stays a Lean check of the assembly of a written proof from named
hypotheses, not a Lean proof of conjecture 12.

- **The chain:** `~/research/f12s-r14-b3/chain-b3.sh`, started detached 23:22:40 UTC, last line
  `CHAIN END status=OK modules=59 2026-12-24T23:28:55Z`. Log copied to `r14-work/chain-b3.log` (read in full):
  59 sections, 59 lines `EXIT 0`, no other EXIT. PID file: 60 `PID` lines (the chain shell and 59 `compile.sh`),
  60 `GONE` lines; no process of mine left (checked with `ps` at 23:40:44 UTC, when my hold file `~/research/keep-up.f12s-r14-b3` was removed).
- **Warnings in the chain's logs** (linter only, none from my modules): `R14A1Red` 35:51 unused variable `ha`;
  `R14A6Odd` 69:15, 116:39, 119:10 deprecated `if_neg`, 114:38 deprecated `if_pos`; `R14A7Even` 47:64 unused
  variable `hh1`. Builders 1 and 2 reported empty logs; these lines are in the chain's log (builder 1's modules).
  No error, no `sorry` warning. Longest compiles: `R14A6Odd` 32.5 s, `R14A7Even` 28.8 s (under two minutes).
- **Axioms (from `R14Axioms`, the last module of the chain), verbatim:**
  `'F12S.R14.c12_41a_R14' depends on axioms: [propext, Classical.choice, Quot.sound]`
- **`R14Dump`:** compiled in the chain with exit 0; its 27 `TYPE` lines (`r14-work/dump-b3.txt`, copied from
  `~/research/f12s-r14-b3/dump.txt`) are identical to `design14-work/types14.txt`: `diff` empty, `cmp` equal.
- **`R14Check`** compiled in the chain with exit 0 (after `R14F1Field`, before `R14Dump`).
- **`R14Axioms.lean`** (`r14-work/src/`, sha256 d9f809df82c313fdab22ad508f58f1697a22f1b756756874c34f6d27f5a4e72b,
  same in `f12s-r6/src/`): added by me for leg F; **it is no part of the frozen design** (no statement, no
  declaration; it imports `R14F1Field` and does `#print axioms F12S.R14.c12_41a_R14`).
- **No `sorry`:** a grep for a `sorry` term (`^\s*sorry`, `by sorry`, `:= sorry`, `sorry` at a line end) over all
  114 files of `r14-work/src/` finds nothing. The word occurs only in comments: 18 times the stubs' header line
  "each `sorry` by the proof without touching the statement", once each in the docstrings of `R14F1Field`,
  `R14Defs`, `R14Chk` ("no `sorry`").
- **Sources, ivory against eventeo (after the chain):** one `sha256sum` over the 114 files of `r14-work/src/` on
  ivory and over the same names on eventeo (`f12s-r6/src/` for the 61 non-run sources incl. `R14Axioms`;
  `design14/runs/` for the 51 run modules, `runs.txt`, `order.txt`, where they were compiled): identical.
- **`.olean` files:** every `R14*`/`R15*` `.olean` of `f12s-r6/build/` (116) with sha256 and mtime (UTC), checked by
  a script on eventeo: the source's mtime and, for each `import` line of the source whose `.olean` is in
  `build/`, that import's mtime, against the module's `.olean` mtime. Result: every module of the round is newer
  than its source and than each of its imports in `build/` (the imports outside `build/` are Mathlib's), except:
  - `R14Chk`: the copy in `build/` carries the same mtime as `src/R14Chk.lean` (both copied at 22:21:48); it is
    byte-equal to `design14/runs/R14Chk.olean`, which is newer than its source (22:21:29 against 22:21:28). One
    `R14Chk.olean` throughout; not recompiled (N6).
  - Outside the round (the designer's sketch files, not recompiled, not mine): `R14Skel` (22:24:49) is older than
    its imports `R14N2Nec`, `R14A4Claim`, `R14A2Cost`; `R15F9Field` (22:42:02) older than `R14F1Field`; so
    `R14Probe` (22:42:08) also stands on the old build. They are stale against the chain and must be recompiled
    by whoever uses them (the integration or the audit).
  - The 51 run modules (22:21 to 22:38) and `R15F9Half` are older than the chain by design and newer than their
    sources and imports.

Compile times in the chain (wall s): R14A0T 4.8, R14A2Cost 7.7, R14A1U 10.7, R14A1Red 5.1, R14A4Claim 5.9, R14A5Freq 4.9, R14A6Theta 7.7, R14A6Odd 32.5, R14A7Even 28.8, R14R1Int 11.8, R14R2Three 10.3, R14R3Two 13.1, R14N2Nec 8.6, R14N1Rows 5.6, R14S0Eq 4.4, R14S2Ends 5.4, R14S3Chk 5.3, R14S4Loops 4.5, R14S5Fin 5.6, R14Glue_23 8.7, R14Glue_24 8.6, R14Glue_25 4.4, R14Glue_26 4.4, R14Glue_27 4.4, R14Glue_28 4.5, R14Glue_29 4.5, R14Glue_30 4.4, R14Glue_31 4.5, R14Glue_32 4.5, R14Glue_33 4.4, R14Glue_34 4.5, R14Glue_35 4.4, R14Glue_36 4.4, R14Glue_37 4.4, R14Glue_38 4.5, R14Glue_39 4.5, R14Glue_40 4.4, R14Glue_41 4.4, R14Glue_42 4.4, R14Glue_43 4.4, R14Glue_44 4.5, R14Glue_45 4.5, R14Glue_46 4.5, R14Glue_47 4.5, R14Glue_48 4.5, R14Glue_49 4.5, R14Glue_50 4.5, R14Glue_51 4.5, R14Glue_52 4.4, R14Glue_53 4.5, R14Glue_54 4.5, R14Glue_55 4.4, R14Glue_56 4.5, R14Glue_57 4.4, R14Fin 4.5, R14F1Field 5.6, R14Check 5.0, R14Dump 4.5, R14Axioms 4.3.

Sources (sha256, identical on ivory and eventeo):
```
fdd88ba9127ab11fef16c3fc5a0062fe6b365985c222e8a9b3faf342084a8bd1  R14A0T.lean
687b236931108be0cc73182bc59dc87137e7832edc826250cb4d51faf6c6f545  R14A1Red.lean
4201002703b1795605303e5a26cb28128831dc100581d36dfe9d82945b64f8ea  R14A1U.lean
cfb8c977345e9faaf0772a57236b0e372888797414f7d9afd6c7c78b1147e236  R14A2Cost.lean
402738cea4328ced32a6e1dbda9783e837c64ca2f685910dc33594aedeeb3444  R14A4Claim.lean
7c354d902ca137ea88340aec0d783ee1fd47261b72992d800d5af63cee4efad8  R14A5Freq.lean
a7cfe62be249dcb0484007706e6de9ac61c12c2b62a41434634f33862313c311  R14A6Odd.lean
eba3ea17d8960bf9066125f8b311ebc719feed1b513e5b70408fdc55a290430d  R14A6Theta.lean
52c51400556439a14cab238416503b03464aca748926c12ae1b6a4eeafc2b671  R14A7Even.lean
d9f809df82c313fdab22ad508f58f1697a22f1b756756874c34f6d27f5a4e72b  R14Axioms.lean
5b95d6c51328dbcb67d3571a58238aeaf88c71d45360da067af0fef4d4fbdd43  R14Check.lean
67ec31315510fb0e65ff9192567e06ec7ffdac2b73ad41e7280285f9552e5787  R14Chk.lean
024952dfe67f68cbaf10b4603aef9da87da1a97e271f6ea01e3ce036b05545ca  R14Defs.lean
3240ca48ed52e799ea8a2ba0ffcf6e26e3f71ea0433761dbce7f8fa90ad7cb45  R14Dump.lean
9a9ec2cd6684a4913862792c2055bf241aa026ade71437bdac8c5508da64adde  R14F1Field.lean
451085947b63e4f02909ebf3e643a1a0194b16c43a1eff43a5ff6222a6b0c94a  R14Fin.lean
e9be83ad927bef07d323df9be9aca753a78b861b2dbbc8b5831fe762c1167299  R14Glue_23.lean
b31e07ddb73139e20d1fbf0277624f948b93f1709d1aa23b0ebd7182af692b54  R14Glue_24.lean
20eddc68b19d47c29c1560c0def802f1b09130e2bf4d73088a1706e09b7ac3c3  R14Glue_25.lean
90801ac34a1cf865b16de36600ca2de99353adb3d1dda37e7fa0730e4ecd5f7d  R14Glue_26.lean
4c2cc8e02eb494ae8fe8b3b8901c9c6db196d802c6e974eaa5659ae0632111cd  R14Glue_27.lean
f7f93b8385e79c7e26600221ef8b94bb73712130285a72c62a23c72035caeed3  R14Glue_28.lean
dc3b8567933923fb4ba581143868673a38d26683d457c69f9b7a9a394d9388ba  R14Glue_29.lean
6d28d81ed1a77771e6e66de6dce928213ac84cac19c5b18ec2e0d3c9cafcb61a  R14Glue_30.lean
450cfe851104d55b2ce2a09d294d3cc39d2e3f2fad2146479325e830c418fb86  R14Glue_31.lean
808554fd73a38bbe733e3c5bac928f273f1c69c466077676b6a70aaf38f1d4c0  R14Glue_32.lean
964c8c62d141d45ca950d05cafb575eca57061a2a2bfa4e2ac8ca0c35da86ad0  R14Glue_33.lean
505282acb79e89b12b04e2ad8ba53356f43c9ede7355a656018ae29de1f907f5  R14Glue_34.lean
acef700df6f9dce0955c654a4fa1e7a6a379ea45780844de7533904ad93d68b0  R14Glue_35.lean
17dbf1224d2a0eb526ddcaadd3273ed23b355e9590fff6fdbf6f70e7b1ea0f11  R14Glue_36.lean
d40faa14bc4279410ec09ce1beb0818165535acba846d6764a48ed5751276ba4  R14Glue_37.lean
1e9c7c6b6d78949664e1556fd1e603bcff01eacf483130257e0e163f2b78c43a  R14Glue_38.lean
a8d8020550c2fc18fa531155a7d679c3166533e29b2df753c0eb2ee0ae25ec12  R14Glue_39.lean
9f2120413b8858a1dc7a2d11979da28039e5cba4e0d2a70478906232fe5ac713  R14Glue_40.lean
9f3ecab2551f82af4d6b9ba6aca8188e11baae917fb278ff088c1e459453f34a  R14Glue_41.lean
2f33b1ee5a1d41ca945ab63ff04fa0e2927fbcf14843a228b1996971ba6ed2ee  R14Glue_42.lean
a80b7bc4ffcb49b698ad5e80b1fe072c66fc0382dabaa456e2e88bf8916f0a8f  R14Glue_43.lean
43fee38d549e24cbc92db1d559204354ea502504f90f9f5b93e23d7b9d7c6b16  R14Glue_44.lean
cafd6a9e150992df9aae895f67dd0549070d43598472974917886225bafa2433  R14Glue_45.lean
f6514022d6bb5b8ef4c25b1206438b31576ccc46abd937a71caf556cc3aa5873  R14Glue_46.lean
be477f5b57879bf2fbcdfd5b120e14bc1f64d019b063b6e76b73d6349d208eae  R14Glue_47.lean
1d7890aafdf976af0d9fa990d62169fe56f20a4b817324afd099fad94a4ebd94  R14Glue_48.lean
d74e4398c67276e88e68ccda1eb2917e51f13fee9fd49d26d25bfc1f26c41342  R14Glue_49.lean
708e1dd8140631afb424a579288945a8094503420e96b1591066ea7abd19eb3c  R14Glue_50.lean
75201d12bf8fac3df1c34a96599376b6bfed591de3806f2c8eebfecd71b202c3  R14Glue_51.lean
a0a5bdae1ad97a48cb3f69b9086cbf5b7f66450128911601280470dd8bf5d2ee  R14Glue_52.lean
c65f12d34d28a0c3d1000db2ab79d914343c394663699a00baed4de457633217  R14Glue_53.lean
7c26c1e5656a9697ac87c143ddfca8a4988e7da9c5c9f211e54c9b799d1fed57  R14Glue_54.lean
3e4544a0acba4b6e780506cfc9eaf4340d11d05f1934b674f23de40bdaea54c5  R14Glue_55.lean
176b1bb13b2496970609e5cdeaf9b9147fe2a9fb6d1b8808f157f3ba664e375f  R14Glue_56.lean
0ca2cabb49c454caac9c540bd7d3d4ef1f0e78ae46e9d1e739ea99d816b3bd8f  R14Glue_57.lean
0bcdd628bc35bc45b02b29158fd9df95b522376c754b85468ba24801c14cdb48  R14N1Rows.lean
1e79b9206a7640a69828727418bf72fcbd4bf42be815d7ab542ce888ec8bb944  R14N2Nec.lean
f36b60889b9b92bf5e3d3545bf4c2b3f7abe85fa481e70c466a485e7e4027158  R14R1Int.lean
1e74f08c6d7392c1a3da0a32c615c7af69ddf745c7b25add1ec23cce96a16653  R14R2Three.lean
e068b9085b661fb60a0553c084a82a29c2fa6a32d7c8e508735d877a07c2a124  R14R3Two.lean
8bd14fef41bf2a896f6fd9d61ed7a5cb0adf4fc0791a02554007d3e8086f1069  R14S0Eq.lean
eb83579d65133fbf8e112b6afe8d32cf06e6cf1cffd3e782152a8bffc07a3f3a  R14S2Ends.lean
bbcaa9303f508dabb58ef1f1a8092558ecd5016124a415a7ebe0a443fb85224d  R14S3Chk.lean
8b2aa8eb5b7df2cc2cddf36caed8ba06bd542a692de5e924ebfb36127254a0d2  R14S4Loops.lean
0fc7952be167db5fa7fa6e1954269cb12ec926a9317e7eb2d75600193c1c6044  R14S5Fin.lean
38c83038163b8aba5f9e07da7643cba5c00fe50db5df553640e438ea77d2cf77  R14Run5_23.lean
6ca75746145c9776c027b38edac94d81a0dd8301de8fa208d4b607932e170807  R14Run5_24.lean
d60cdfff5cf97a8c3f5b32696f63007df3b68bfb97460297f35d061735df7e18  R14Run5_25.lean
ab631054b6ecfb7b7721a7bbe4b5d5c3248b0bdc16b33f1c65e33094e129053b  R14Run5_26.lean
068b690cbf86249e06af89bbacbd58194a783137b132d2be7e17fc1ca1edc570  R14Run5_27.lean
712fea2bc6624ad85c322903eb410b9074f46c25fda415dd4d53f4d5f5371501  R14Run5_28.lean
a6afe2617044489c62989d9bcd95b14e981b3a815695d7a0b5f44c70612eb35d  R14Run5_29.lean
b5670d55b57d80483c293e76766d50c589679c58ef99cd03a61722145e2c9bb0  R14Run5_30.lean
d97d3f018c50ea52dc43da1bfb8a93a32d381d3d85f281654a3e0183616eeb15  R14Run5_31.lean
b17ddc834321be8c08b3203bca228d7b0e976ffbbf294fc8e8f9f9a6e8e4fbd8  R14Run5_32.lean
e9f58777c0f30b0cf18b962f1dd528684c6ac08c0196f5ac3b8d99cd2dca3893  R14Run5_33.lean
942e25b0747f774d56b9a28dc6573121bcf2c354d557624dc44d31325244faf9  R14Run5_34.lean
58c269f81b6b2fc2a48dd471af14dda7f7de4cd23ad1697650c95f8c615c9811  R14Run5_35.lean
ee481d7c59966fb989a89ed10e2b26cd633ebdfa80ca5a127cf3e88371acba61  R14Run5_36.lean
a2cf67eb4b3aa7a91839977a90a4cc8a6d2baf2e67f4ddda32ee5b3712fe04ee  R14Run5_37.lean
106b2191104bdae2ecdde6c9bb924848742edcfa9cf73f8542c442bb62717fcb  R14Run5_38.lean
bada4aae6270b18ad4a7394f441586583b0f766c8621e9b1d2bf55a6cb3698b1  R14Run5_39.lean
96e50aa0082139b8159110f49fd562dddf74d3086277f5affeaebae3a577564a  R14Run5_40.lean
65396cc75ec8b32bcfde4a33d74791c84c79a2ab738919e6ff394ce18aff420c  R14Run5_41.lean
75239e23ea7d8885ceaec64c1f47b7d979cc6d2ef0862cef75a261c52c38ad94  R14Run5_42.lean
76ff0e2891fcc9d5070f0180312a9b337b5c8be94f487ac5b7a3395503693f18  R14Run5_43.lean
0cd65fe04330220f259bb5a422c855962645b35d44d089975e33e3c79f536438  R14Run5_44.lean
0c5ae254dfde3983bcd198350b362f9a6b73d25988691d899dd770860a920bb0  R14Run5_45.lean
a70c3b164a8859b0ee7c27d14654a576d33588fa5a1a5f44ad85dfe4df9673b6  R14Run5_46.lean
e504d2e23131a60357b8702d04421fc36cb7b23fd345959449aeb71b3675925b  R14Run5_47.lean
2c5c82d9cd95db2b785ef49adbf3d2bf6548c2b08b75bc93f4bbccddd1131b90  R14Run5_48.lean
abd974597d6b24a82b974edf49c495ff78695bcaf47a6143f7481472ab844921  R14Run5_49.lean
1b03a2d84a750afb801fbd6df558af4e22e74eaf21407230a169f2916f93c628  R14Run5_50.lean
a8f088ce420c5245df187424b205daddd00ccbc98a734f3b7027762a3ed21525  R14Run5_51.lean
640808ba611f8b402540dfc888cdfbef98a8f34ac54aa714d39e9f38fd06b7b9  R14Run5_52.lean
0eba3832e73f9bd66c54430a2e5fde6430dd1f737d74c2f07c3f63f11ec68776  R14Run5_53.lean
e588c3a79f91b8c15734efee15de6fc939040fed50c504c1df0b0eba605254b6  R14Run5_54.lean
70ef2d8be42632f054d522d1245f1384fbe3a11875aa87a1a06fac1ed5ebefd8  R14Run5_55.lean
cc21a746c8ce8a4a2b9f10214e1c75fdd1b9989ede9a5acabc76d32596444955  R14Run5_56.lean
37b52caac5eb486c6266032276ad6b23677c4c9508ca74eb88c2a7743133a730  R14Run5_57.lean
b55a2ca7c6d9b1ddac72e3501e4ede6286ac05ec66d7ecb06d659b666805f92b  R14Run6_23_0.lean
e3a4c9e45e665c6d162cff6aebfdd37586c3d720e88df51b6767159fb618e29e  R14Run6_23_1.lean
9adaa9c927d5e95ade01e5a519faa8f0d8702e8125b0168b53537e7b43bcbce9  R14Run6_23_2.lean
be26ac6b2c273c65805917f4a1dec20506b80545b3d0602e5c1fe740cf013d1f  R14Run6_23_3.lean
49229766ac892edfd44399f92b11bf04f42d8280339b1f2fcc4ac056b8c7d5de  R14Run6_23_4.lean
6cd4760bd1636752f2f4fcf14fd234335bd595f7614fb02741f82f16ce242e1d  R14Run6_23_5.lean
24b688b87fe96c0ccd00074c804968ff7566daed2610f9db4ca8a7bc3c836d1c  R14Run6_23_6.lean
92723ac35ef36c5ded780c8e2084a83125e88467a03a25308bc49d89afcd7f19  R14Run6_23_7.lean
657ffca6ff9aedd510f4aa72c07a9ed69f3cc1146e3423368dec664394a438b8  R14Run6_24_0.lean
2c2e8080a0d1ef3f0276bb68e6ce6987864fed8fee5970ce167d97e39ec52c6d  R14Run6_24_1.lean
8cfeacb1209312398175692f312ef873576c7238125d7281e3b17852dacbc5bc  R14Run6_24_2.lean
a6821a91ce5901971b04e439515b8f1e88e9e26e9927932540ee71bbef57dd10  R14Run6_24_3.lean
754eec00dd504de5cba19e940f1012b29f482887bb834fdf93867e325185b55d  R14Run6_24_4.lean
4249c9ae02f912e75b1d939ec90a2195ebf49e1986e217b31cf4f1901579ead7  R14Run6_24_5.lean
f4aa7dfa27a16e05a0381cabdc3f4634dcdc0141bdb68f11972de1e8eee17a7c  R14Run6_24_6.lean
ac4de3cbb264887da4c9480f118edd0805288ece0d2de19262adcb4e0fe2e0ee  R14Run6_24_7.lean
3b08ed0c46a5aac9d005ca1345d4197534dd41981c3b2130eb736943ee341e78  runs.txt
aa9b4e4f855f39e79f71535799acc70a0ddbf7e907d8db6f55c44944a79e59dd  order.txt
```

`.olean` files in `f12s-r6/build/` (name, sha256, mtime UTC 24 Dec, source, imports found in build/):
```
R14A0T a9a1dc018824eca89cab63ee58ed54463e0cd84b881390fc0e28ec8689def003 23:22:45.26 src=src/R14A0T.lean imports_in_build=1/1
R14A1Red 5535d0d789d9101e25b287c0902eaddc10ab131c2a2e0cf0dc6acee57f9086b4 23:23:08.96 src=src/R14A1Red.lean imports_in_build=1/1
R14A1U ecbf496991374203d5fdf15c53e13ad6592e035a1749751e2bd2d785c3226b2c 23:23:03.80 src=src/R14A1U.lean imports_in_build=4/4
R14A2Cost 58fdfe8d72c9658c021fc149aa9ae75aac9ad9e5ef3f9d881c0aee6d0fe85881 23:22:53.02 src=src/R14A2Cost.lean imports_in_build=1/1
R14A4Claim 9bc8ab6e39a28bfb384ac5f6eae26f5d5f9611e6c09f023466037553c5525e2a 23:23:14.89 src=src/R14A4Claim.lean imports_in_build=5/5
R14A5Freq ce2e15918dbe8a2ea616a8e3cc0d16ba43e5f13f212a4b244d7031335ae55003 23:23:19.80 src=src/R14A5Freq.lean imports_in_build=1/1
R14A6Odd f364a04c3bc9eb684d5b925b90a261a6368c219df393b85d9b83bc3563e489d4 23:24:00.14 src=src/R14A6Odd.lean imports_in_build=4/4
R14A6Theta 74cd531af8e5bbe8b33f180535ddc5244966690f8a357d7392a764b1fab875e0 23:23:27.54 src=src/R14A6Theta.lean imports_in_build=2/2
R14A7Even 603e448a7c84ed178156add2396dfc0fbd3e5668389933ba74296d95c7eb17ae 23:24:29.05 src=src/R14A7Even.lean imports_in_build=5/5
R14Axioms c4f8e0dbd454668508c0b80440d75b07db110f8ac1f304028ac28c96d8ca771b 23:28:54.97 src=src/R14Axioms.lean imports_in_build=1/1
R14Check 86e1a6ed0b7e8c14f28a0b8d027edad76640d6b5fdcf923b67510291e5332ab9 23:28:46.01 src=src/R14Check.lean imports_in_build=1/1
R14Chk 39948f1d7ac3e5d125b478fda989f9ae147125033b1ac63670d132d0c8f7a328 22:21:48.81 src=src/R14Chk.lean imports_in_build=1/1
R14Defs 76445cfc60eb56341853f6c589eec8c337bb15e38e5e82cdba461f9b263c1b8d 22:21:53.21 src=src/R14Defs.lean imports_in_build=2/2
R14Dump 3af6480336f393d30d77e2d8a313b40f8fb7bb54c782f25a9abb46bd7f61c539 23:28:50.58 src=src/R14Dump.lean imports_in_build=1/1
R14F1Field 041293a40f38e8589a63fdcd577aa3201297cf61a880000c812b6ef966cfcff4 23:28:40.93 src=src/R14F1Field.lean imports_in_build=8/8
R14Fin d7eb78f53d8873ca674be08ed19cbe417988d1ad8a0b06cdef38b0c5b0a5e618 23:28:35.30 src=src/R14Fin.lean imports_in_build=35/35
R14Glue_23 3011eb68fbb74c2e484f5cc0b8b323eb25f5f6d4a58f2f57acb6b5b0c1082bf2 23:25:52.99 src=src/R14Glue_23.lean imports_in_build=10/10
R14Glue_24 b63a9fa54a5565d68f29e43a62a4aa2f5d04656178afe107742af0996848b03e 23:26:01.67 src=src/R14Glue_24.lean imports_in_build=10/10
R14Glue_25 9e938a52e50aae14006e1636415e358fa3c0e812bc4dea314e689168f02f0084 23:26:06.20 src=src/R14Glue_25.lean imports_in_build=2/2
R14Glue_26 91543d0106368604459edfd67acaf7237960d677d552dae3596a42677275a8ef 23:26:10.73 src=src/R14Glue_26.lean imports_in_build=2/2
R14Glue_27 1d23c2268e0235f07c10df2ee46a26aa7323ee22093a0a50e24bd7bad9b62f0b 23:26:15.20 src=src/R14Glue_27.lean imports_in_build=2/2
R14Glue_28 4e27f333409831b32f5d86582cb8de459bb4ad416be000027de8b351f90ac600 23:26:19.72 src=src/R14Glue_28.lean imports_in_build=2/2
R14Glue_29 59dc4a41f4b09a0c0c17cf356168cd8ec988dfb027c95f9beccc57776e56fc45 23:26:24.29 src=src/R14Glue_29.lean imports_in_build=2/2
R14Glue_30 c63e1b919f321f6db2d37793b8986fa6acf58c902666c2cd958ad6e43bd4b004 23:26:28.78 src=src/R14Glue_30.lean imports_in_build=2/2
R14Glue_31 22493902bb2b6f6cff640076e11265283cc594acb7362373c50e0ecfc28d53a3 23:26:33.31 src=src/R14Glue_31.lean imports_in_build=2/2
R14Glue_32 102dd4fe316d2f75b68904715887c716a347077e5aebaa1ecbdafa86cf761549 23:26:37.82 src=src/R14Glue_32.lean imports_in_build=2/2
R14Glue_33 b16e557a27518279c0b797d7bcd9fea48df6feddf9984988bc4ec730cfc7b1ce 23:26:42.32 src=src/R14Glue_33.lean imports_in_build=2/2
R14Glue_34 7a6d420bced60b85d631f30a7c16934ca47b7912d9ccd6cc844d5af7de4bb244 23:26:46.83 src=src/R14Glue_34.lean imports_in_build=2/2
R14Glue_35 5119061a6ad5c682fc0de29484e789b5e9861e68f30c694f83bb55393961bda0 23:26:51.32 src=src/R14Glue_35.lean imports_in_build=2/2
R14Glue_36 acff121fb484d46586f260a77e869a49de23bdb79714f6eaf32f0ce02406730b 23:26:55.83 src=src/R14Glue_36.lean imports_in_build=2/2
R14Glue_37 c7b853e0a7a097cc074b1a4eb095b48e286c50a8f7b75e39b1bb93c66cf673e0 23:27:00.33 src=src/R14Glue_37.lean imports_in_build=2/2
R14Glue_38 3fa77404b875af518976bc048fe5a0823b2e3f622fc40a30822a55ae2c743802 23:27:04.88 src=src/R14Glue_38.lean imports_in_build=2/2
R14Glue_39 987a52c69ef23f30aaa6a6b011e082993abf91bc313de31c4a017c9fd315d5e5 23:27:09.39 src=src/R14Glue_39.lean imports_in_build=2/2
R14Glue_40 892a613d051f2e28bbaffba501cb06903c2058c50438eabb2652b8e37138716a 23:27:13.90 src=src/R14Glue_40.lean imports_in_build=2/2
R14Glue_41 eafa1fabe713df2e6ea766c5287fcc6a2430c209fed3988f5ca8322699899aec 23:27:18.40 src=src/R14Glue_41.lean imports_in_build=2/2
R14Glue_42 8e58e82a0d044b06e3f4cae2dd06dcc8f3b8d1e20a683f6b0cc2d2ee89359fe0 23:27:22.87 src=src/R14Glue_42.lean imports_in_build=2/2
R14Glue_43 018ec2be5b59857a815b668bcb8340f201353b1f1caaffb0978139dc069b5cb9 23:27:27.37 src=src/R14Glue_43.lean imports_in_build=2/2
R14Glue_44 e9e36e412e0a5b7555c9bc79e7d668f12a4b241cde82b3c85e88df0eadc4442f 23:27:31.89 src=src/R14Glue_44.lean imports_in_build=2/2
R14Glue_45 aabca4a6553f826bb30db1fa15bbd125f3bafd40522367e1f4ee08ed67ccb454 23:27:36.41 src=src/R14Glue_45.lean imports_in_build=2/2
R14Glue_46 a31896b3305e117eb9e293141c54c00a454a1241a011184ee94a6cb1eb04af6e 23:27:40.94 src=src/R14Glue_46.lean imports_in_build=2/2
R14Glue_47 e1082ec395a6080cb6e4ecff1f72dd3edf279c0ae1afefd253b3a03ee30c99a3 23:27:45.46 src=src/R14Glue_47.lean imports_in_build=2/2
R14Glue_48 dc40781b952613d75cd30100546381aedd35c9d4aa8fe0babd82fb5254ba8296 23:27:50.01 src=src/R14Glue_48.lean imports_in_build=2/2
R14Glue_49 d7b736b2ddfd98f5f7516bba4044f8eeb1bb18f7e46ced1e15fcbf7432bfaa12 23:27:54.57 src=src/R14Glue_49.lean imports_in_build=2/2
R14Glue_50 f0df8d158f4264250d59a588b090ae04d9df1ec45fd3a701a06ea40b1e5c536f 23:27:59.09 src=src/R14Glue_50.lean imports_in_build=2/2
R14Glue_51 3711d3533d226def1fa1164fced758eb3f9bfaabad96d44cd2bf80dd029703d6 23:28:03.63 src=src/R14Glue_51.lean imports_in_build=2/2
R14Glue_52 1a2b49a4e60cf805ffbda4c7f0fbfd9917ad3a2bbbe18f139edc8790aa78f40e 23:28:08.16 src=src/R14Glue_52.lean imports_in_build=2/2
R14Glue_53 a21fce47263a694856effa8882e388e8bd76679dd56a74a13e5128f6da24fe25 23:28:12.68 src=src/R14Glue_53.lean imports_in_build=2/2
R14Glue_54 84549af720d232140578d2eb928f44153bcba783bf89fc23556f724f57ec55ac 23:28:17.21 src=src/R14Glue_54.lean imports_in_build=2/2
R14Glue_55 6c47336fff6ac2a2694131ba43cf2954868a485180eac46b92df15182ea89c73 23:28:21.72 src=src/R14Glue_55.lean imports_in_build=2/2
R14Glue_56 777bd14f276fa0e972adbab2f54251e0d1deaf61c9185591f2feb1ce476aac6a 23:28:26.24 src=src/R14Glue_56.lean imports_in_build=2/2
R14Glue_57 7192dcde82fbec2cd32ce7182766eec0eb7cbdb5cff5c9a18eb9fe586a876782 23:28:30.74 src=src/R14Glue_57.lean imports_in_build=2/2
R14N1Rows 18f077072319aa488f464af6742253c550711913fa79725a9e543d1bc41fad51 23:25:18.78 src=src/R14N1Rows.lean imports_in_build=2/2
R14N2Nec 9fb30be3273326cfcda2bf8923f8be32cd5bc6e2ca28d9bc03e2b624834d8afe 23:25:13.10 src=src/R14N2Nec.lean imports_in_build=1/1
R14Probe 87e29e32b9332d0227bdea353f0ce80c659197d46223f9d14aa520f1d3e6e4ef 22:42:08.20 src=src/R14Probe.lean imports_in_build=1/2
R14R1Int 58a9855ecf5383e161bfc20aeb30248093f4bdd00c3966665bd88ff287c679ba 23:24:40.89 src=src/R14R1Int.lean imports_in_build=2/2
R14R2Three 876c48fa5ca2544a52d4c13081713fdae5cb215ca377e373499535492745321e 23:24:51.27 src=src/R14R2Three.lean imports_in_build=2/2
R14R3Two 0f84bc6ef31a3c7dade2f15e1ed724dd7e0661d1472ff2d8c2cb13416b28518f 23:25:04.37 src=src/R14R3Two.lean imports_in_build=2/2
R14Run5_23 8630e0133f58d5673548494bb4aa91a577bdab4751a4b98a2929ce57f22f2891 22:24:23.74 src=../design14/runs/R14Run5_23.lean imports_in_build=1/1
R14Run5_24 68ca74e1df8f33b181dff709fd4fa0bbfe5eed51cffc972d379e3834287d2cd1 22:22:56.52 src=../design14/runs/R14Run5_24.lean imports_in_build=1/1
R14Run5_25 f33a87d238220bf828d40e0dcc3afb277e232a4944265cb0a5f11b894dbf3083 22:24:49.43 src=../design14/runs/R14Run5_25.lean imports_in_build=1/1
R14Run5_26 33ca87888b5b59cc5013da1e7f3045eb599fcd2d74e124a0fad93eb1a6bf4e8f 22:23:17.77 src=../design14/runs/R14Run5_26.lean imports_in_build=1/1
R14Run5_27 e826e2d643ed1955f75dfe6bbeabd3139542add772190687c643e897ae98dbaf 22:23:43.72 src=../design14/runs/R14Run5_27.lean imports_in_build=1/1
R14Run5_28 366735754adebb7ce3e1f7e7729598f0ed744e915e3583e8176da23beb4ca06e 22:24:10.36 src=../design14/runs/R14Run5_28.lean imports_in_build=1/1
R14Run5_29 9946ca3936f1f5e8ec250f39e499ab92c557cb4330c5ffcf04b6358a3110d2f2 22:24:36.23 src=../design14/runs/R14Run5_29.lean imports_in_build=1/1
R14Run5_30 7feb8f1986a2243c7f8366fbe49e48218b408f9c757fc566a2622f13f16fc4b8 22:25:01.51 src=../design14/runs/R14Run5_30.lean imports_in_build=1/1
R14Run5_31 121a9b5df7335fe7f5b7847fd4c340cee646c01cd200916b25b2b783ffd865da 22:25:25.78 src=../design14/runs/R14Run5_31.lean imports_in_build=1/1
R14Run5_32 8793edae0697126a8daafbea560eaaff8caec86b08635c0acf04123502b9dab5 22:25:50.73 src=../design14/runs/R14Run5_32.lean imports_in_build=1/1
R14Run5_33 1b7b6114323eed7a08c14c00ba21450656d58a1be03f301a2fe9580a9a9d26bb 22:26:14.55 src=../design14/runs/R14Run5_33.lean imports_in_build=1/1
R14Run5_34 de44d07a7c9ce5b98474d1d9c687705b36ee4dbb2a72881e7f44eb14c8b13daf 22:26:37.95 src=../design14/runs/R14Run5_34.lean imports_in_build=1/1
R14Run5_35 9a4235276d00d20672a790f45c5376bb294367251593926ce8051c745c4c13ee 22:27:00.77 src=../design14/runs/R14Run5_35.lean imports_in_build=1/1
R14Run5_36 f81c492e7e4255764581dbf5e68993a33a051f1a65b5e144e2bb627952be3ad5 22:27:25.66 src=../design14/runs/R14Run5_36.lean imports_in_build=1/1
R14Run5_37 1649eb6969de43df9cec821c490101f00698939b6d905c3fe529493934578974 22:27:49.85 src=../design14/runs/R14Run5_37.lean imports_in_build=1/1
R14Run5_38 c625eb28b39ad4660331132244dc96d06e1d5a02991e547e8656b32d6d24c136 22:28:15.55 src=../design14/runs/R14Run5_38.lean imports_in_build=1/1
R14Run5_39 d5b2b586bd89e6556c2a628f1b629bf717ab75ba1e70d09bd21264eaca043ab7 22:28:40.29 src=../design14/runs/R14Run5_39.lean imports_in_build=1/1
R14Run5_40 e211a20b2e0054ce3aa91e800ac6248d3378f015630dc9bb60bd7ac33d8c1224 22:29:04.49 src=../design14/runs/R14Run5_40.lean imports_in_build=1/1
R14Run5_41 f1f42bc717c3ec7d9dabebd5e44b7540eb316a6ac563a037da296e52f1b3af6e 22:29:30.12 src=../design14/runs/R14Run5_41.lean imports_in_build=1/1
R14Run5_42 9fe7b8a0238e0a925bac313a5d6f54187e1b6fa404ceec5f62f8c0dc5ec2197d 22:29:54.01 src=../design14/runs/R14Run5_42.lean imports_in_build=1/1
R14Run5_43 17a2d8720480be6b2ace57a6f7db365acb2b06bb61e3c29f58f9bdd0210eecf6 22:30:19.58 src=../design14/runs/R14Run5_43.lean imports_in_build=1/1
R14Run5_44 05f7501c94c4e8aa43057fb1bee7ea29b05c769f48f9e6f02368869079b1cd5c 22:30:45.41 src=../design14/runs/R14Run5_44.lean imports_in_build=1/1
R14Run5_45 a92ee0cf58d9fbe34f1a7dadb8e8dd5eac2ed9bd0d1c252703a20d7a83132a40 22:31:11.19 src=../design14/runs/R14Run5_45.lean imports_in_build=1/1
R14Run5_46 d75c2aea95516b88c9a3708eca933cb80900fa5460db2f4f6fcb1d4436e305a9 22:31:37.49 src=../design14/runs/R14Run5_46.lean imports_in_build=1/1
R14Run5_47 ea3236d0b246f6953979160e2bc08a483bb36a76fff91c98d2ddcfc0bae20950 22:32:04.13 src=../design14/runs/R14Run5_47.lean imports_in_build=1/1
R14Run5_48 d524e930d5460dd6d0111ac95a4bcbfffbf9ce9c92df9e0d7653de06742a0164 22:32:29.77 src=../design14/runs/R14Run5_48.lean imports_in_build=1/1
R14Run5_49 53a7b1d5f21f21250b38ae132d987957610b94c19f0796f5e542cf12ce3149bc 22:32:53.81 src=../design14/runs/R14Run5_49.lean imports_in_build=1/1
R14Run5_50 072bd9a09476fdce488666f29e9f4e994787a37f41c43855c4f04f2325c510c1 22:33:17.45 src=../design14/runs/R14Run5_50.lean imports_in_build=1/1
R14Run5_51 b8111b0a3199a14e533f029ef2e0a26779563b7634416f9121bf8754dbd05e81 22:33:41.12 src=../design14/runs/R14Run5_51.lean imports_in_build=1/1
R14Run5_52 4b3bba1d224ca80b3ba0685e8ea2fd4dd598b280ed8780b1afb90b400ebc1f5e 22:34:05.90 src=../design14/runs/R14Run5_52.lean imports_in_build=1/1
R14Run5_53 7b27db5bff4e666549c6667eeb5f7ad74aa57a1821053e81a6a82e666f8f3afc 22:34:30.72 src=../design14/runs/R14Run5_53.lean imports_in_build=1/1
R14Run5_54 a785605086afa27c730d36f0572cd980e5c510355cb6090f18b771cbaba36d2c 22:34:55.39 src=../design14/runs/R14Run5_54.lean imports_in_build=1/1
R14Run5_55 e603bc5d9efee016aa52a776828786fe840bd91acaf4315566ab34c92ffc0f1d 22:35:21.13 src=../design14/runs/R14Run5_55.lean imports_in_build=1/1
R14Run5_56 b4d654c553bb58317ff5c54f12bb41131b341240d1c72ea051a527854f6fe34c 22:35:46.08 src=../design14/runs/R14Run5_56.lean imports_in_build=1/1
R14Run5_57 5e6085d2143ba42d44e40287db61ccfa41fc53bbd619d7d069835f1ddbfd6b3b 22:22:14.30 src=../design14/runs/R14Run5_57.lean imports_in_build=1/1
R14Run6_23_0 e11d7b62c252420d9a60a68fac07ad4f5fc51cd433ca01853bc1ae1f8b4e1b42 22:24:00.32 src=../design14/runs/R14Run6_23_0.lean imports_in_build=1/1
R14Run6_23_1 9f909f8c0786e7bfda6c5e079aa81873304aa6f8199e35a582412fc26e23817b 22:24:27.33 src=../design14/runs/R14Run6_23_1.lean imports_in_build=1/1
R14Run6_23_2 6c6cf12c2c1b5d782e2c82ffab524c083afa0c92a03e2324768d249d4ad54262 22:26:18.47 src=../design14/runs/R14Run6_23_2.lean imports_in_build=1/1
R14Run6_23_3 db9c24d540afa3555b61cd66b910204d32142d25cfd80fd1d5f6be1110158119 22:28:02.12 src=../design14/runs/R14Run6_23_3.lean imports_in_build=1/1
R14Run6_23_4 24739a70c01ca4f391d4bd8d9472072a0954f6543d2dbc607a738701617a7c33 22:29:49.36 src=../design14/runs/R14Run6_23_4.lean imports_in_build=1/1
R14Run6_23_5 f55a5d21d8ae100dbb02368ea8c486b18f0aa0ceceb04fd4e94ee79f61d1618c 22:31:36.28 src=../design14/runs/R14Run6_23_5.lean imports_in_build=1/1
R14Run6_23_6 f4b10362f36f01f0990d86d38e6ae3956c98c968fd815a6585296ae5bcb15390 22:33:18.52 src=../design14/runs/R14Run6_23_6.lean imports_in_build=1/1
R14Run6_23_7 123e762ae72eb761e41eed9667f97ed92bcf8e691e5b5e7b0b5355dc4359de4d 22:33:56.39 src=../design14/runs/R14Run6_23_7.lean imports_in_build=1/1
R14Run6_24_0 5c0e7840992cd476e3adf7217895b0e9d959939c111afc113c72cca0c29e5400 22:35:33.97 src=../design14/runs/R14Run6_24_0.lean imports_in_build=1/1
R14Run6_24_1 f35346e8e391c79ad4667f10c8c72d1d6df6f19a51b8e35c7e2601d1eb0b0cc1 22:37:08.29 src=../design14/runs/R14Run6_24_1.lean imports_in_build=1/1
R14Run6_24_2 e00967c348c531aa7a6077fe72e5708e19040367ac94b94778730746b7495cec 22:38:43.01 src=../design14/runs/R14Run6_24_2.lean imports_in_build=1/1
R14Run6_24_3 baea0e8402272583340827f78a06dc114a006070ca046ef56f021b898e24a4ba 22:32:16.84 src=../design14/runs/R14Run6_24_3.lean imports_in_build=1/1
R14Run6_24_4 6d90b1d472b8fd21b3fe3a895769675a354e5f1d93facbfd0d1684eced229352 22:30:29.93 src=../design14/runs/R14Run6_24_4.lean imports_in_build=1/1
R14Run6_24_5 a95c11f33386b7cb0b772d9924494a5cdb19e4d160fd9bfa3ee17ae7874b3fdf 22:28:44.06 src=../design14/runs/R14Run6_24_5.lean imports_in_build=1/1
R14Run6_24_6 12673051eefc5bf7fd240779139aa9b9988ab5437ea78b58882f6df9c78fc878 22:26:58.57 src=../design14/runs/R14Run6_24_6.lean imports_in_build=1/1
R14Run6_24_7 10e42833831b29bb5963202da3868e8da441bd2bc5dcf6a1edd9e6766e9964dc 22:25:14.75 src=../design14/runs/R14Run6_24_7.lean imports_in_build=1/1
R14S0Eq 2af2c079e6490fb286086caad48f09da0fef3b50885d6f563bb11121565fe3b4 23:25:23.28 src=src/R14S0Eq.lean imports_in_build=3/4
R14S2Ends 8a00fa67dadb1b9e185c7ed85d032c6017043409ec3c848d62bd1ea5f31176c0 23:25:28.68 src=src/R14S2Ends.lean imports_in_build=3/3
R14S3Chk 50104cd74f95bf44be84a402d4d1500b0da0cb83bfd78d0a653410f7b228ffa7 23:25:34.03 src=src/R14S3Chk.lean imports_in_build=3/3
R14S4Loops 4f5b10849def4d6f375cc95ae6c91953c5eec668c9d07bad2ee88ede5efefebc 23:25:38.60 src=src/R14S4Loops.lean imports_in_build=2/2
R14S5Fin cb96f876fccebb1295a51201648e9fb62d6d56f20d25aa8d0634d77ba5400ace 23:25:44.25 src=src/R14S5Fin.lean imports_in_build=2/2
R14Skel b5b0fe4b6d7135fb28cc0229e9324cc05fad9cd5bf93c482b7eea60782a2a1fe 22:24:49.59 src=src/R14Skel.lean imports_in_build=3/3
R15F9Field 3eebd256589af2cebd15efc3f8c99004b7e8975ef291791fb7dcf4db05dc8738 22:42:02.21 src=src/R15F9Field.lean imports_in_build=2/2
R15F9Half f13a2dbe4d3eb77266192d8e391574811cbbb642b5998432ccd065839b830b3d 22:24:28.11 src=src/R15F9Half.lean imports_in_build=1/1
```

### Earlier state (kept for the record of the hand-overs)

#### At 23:22Z: final chain started (detached), resumed by the director at 23:21 UTC

- Hold file `~/research/keep-up.f12s-r14-b3` created again at 23:21:18 UTC.
- **Before the chain (23:21 to 23:22 UTC):** one `sha256sum` over the 60 non-run sources of `r14-work/src/`
  (19 leg modules, `R14Chk`, `R14Defs`, the 35 glue, `R14Fin`, `R14F1Field`, `R14Check`, `R14Dump`) on ivory and
  in `~/research/f12s-r6/src/`: identical lists; the 51 run sources against `~/research/design14/runs/`: identical.
  `R14F1Field`, `R14Check`, `R14Dump`, `R14Defs` were copied into `r14-work/src/` with `scp` from
  `f12s-r6/src/` (sha256 equal to `SHA256SUMS`: 9a9ec2cd…, 5b95d6c5…, 3240ca48…, 024952df…). `sorry` occurs in
  no source except in comments: the stubs' header line "each `sorry` by the proof…" and the docstrings of
  `R14F1Field`, `R14Defs`, `R14Chk` ("no `sorry`"). The only `set_option` is the frozen
  `set_option linter.unusedVariables false` of the generated `R14Check.lean` (line 13).
- **Added for leg F: `R14Axioms.lean`** (in `r14-work/src/` and `f12s-r6/src/`, sha256 d9f809df…), a check file
  that imports `R14F1Field` and only does `#print axioms F12S.R14.c12_41a_R14`; no declaration; it is compiled
  last so that the axioms line comes from the chain itself without recompiling the designer's `R14Probe`.
- **The chain:** `~/research/f12s-r14-b3/chain-b3.sh` (sha256 116137a7…), started detached at 23:22:40 UTC;
  59 compiles through `compile.sh` in the order of design 6.2 (A0, A2, A1, A1c, A4, A5, A6a, A6, A7, R1, R2,
  R3, N2, N1, S0, S2, S3, S4, S5, `R14Glue_23` … `R14Glue_57`, `R14Fin`, `R14F1Field`, `R14Check`, `R14Dump`,
  then `R14Axioms`); it stops at the first compile whose `EXIT` is not 0. PID file
  `~/research/f12s-r14-b3/chain.pids` (the chain shell, then each `compile.sh` before it works, each with a
  `GONE` line); log `~/research/f12s-r14-b3/chain.log`, last line `CHAIN END status=OK modules=59 <time>` or
  `CHAIN END status=FAIL module=<M> <time>`; the dump's TYPE lines go to `~/research/f12s-r14-b3/dump.txt`.
- **(a) The 52nd `END … exit 0` line of `krun.log`** is `R14Chk`: the runs folder compiles the checker itself
  with the Mathlib-free runner before the 51 run modules; that `R14Chk.olean` is the one copied to `build/`
  (byte-equal, checked in leg K). The 51 run modules are the other 51 lines, each named once.
- **(b) Line counts:** the files have 167 (`R14S2Ends`), 68 (`R14S4Loops`), 128 (`R14S5Fin`) and 110
  (`R14S0Eq`) lines by `wc -l`; those are right and are what the leg entries below say. The 206, 87 and
  "about 160" of my first hand-back were wrong numbers written from memory, not from `wc` (a slip of the
  hand-back). The compiled files are the ivory files: sha256 on both machines eb83579d… (S2), 8b2aa8eb… (S4),
  0fc7952b… (S5), 8bd14fef… (S0), and the pre-chain comparison above.
- Slip: the launching ssh call contained a `sleep 0` (no wait; written out of habit after the `&`).

## Legs (newest first)

### S6: DONE as a copy 23:19Z (`R14Glue_23` … `R14Glue_57`, `R14Fin`: `fin14`); recompiled in the final chain

- The 35 glue sources and the generated `R14Fin.lean` copied with `scp` from `~/research/f12s-r6/src/` (the folder
  in which the designer compiled them) into `r14-work/src/`: 3,953 lines. All 36 match the runs section of
  `design14-work/SHA256SUMS` (`sha256sum -c`: 36 OK); no `sorry` in any. One `sha256sum` over the 36 files on both
  machines: identical lists (below).
- Compiled by the designer over the stub of S5 (design 4.1); they are recompiled over the proved S5 in the final
  chain. set_option: none (generated files; none contains one).

```
e9be83ad927bef07d323df9be9aca753a78b861b2dbbc8b5831fe762c1167299  R14Glue_23.lean
b31e07ddb73139e20d1fbf0277624f948b93f1709d1aa23b0ebd7182af692b54  R14Glue_24.lean
20eddc68b19d47c29c1560c0def802f1b09130e2bf4d73088a1706e09b7ac3c3  R14Glue_25.lean
90801ac34a1cf865b16de36600ca2de99353adb3d1dda37e7fa0730e4ecd5f7d  R14Glue_26.lean
4c2cc8e02eb494ae8fe8b3b8901c9c6db196d802c6e974eaa5659ae0632111cd  R14Glue_27.lean
f7f93b8385e79c7e26600221ef8b94bb73712130285a72c62a23c72035caeed3  R14Glue_28.lean
dc3b8567933923fb4ba581143868673a38d26683d457c69f9b7a9a394d9388ba  R14Glue_29.lean
6d28d81ed1a77771e6e66de6dce928213ac84cac19c5b18ec2e0d3c9cafcb61a  R14Glue_30.lean
450cfe851104d55b2ce2a09d294d3cc39d2e3f2fad2146479325e830c418fb86  R14Glue_31.lean
808554fd73a38bbe733e3c5bac928f273f1c69c466077676b6a70aaf38f1d4c0  R14Glue_32.lean
964c8c62d141d45ca950d05cafb575eca57061a2a2bfa4e2ac8ca0c35da86ad0  R14Glue_33.lean
505282acb79e89b12b04e2ad8ba53356f43c9ede7355a656018ae29de1f907f5  R14Glue_34.lean
acef700df6f9dce0955c654a4fa1e7a6a379ea45780844de7533904ad93d68b0  R14Glue_35.lean
17dbf1224d2a0eb526ddcaadd3273ed23b355e9590fff6fdbf6f70e7b1ea0f11  R14Glue_36.lean
d40faa14bc4279410ec09ce1beb0818165535acba846d6764a48ed5751276ba4  R14Glue_37.lean
1e9c7c6b6d78949664e1556fd1e603bcff01eacf483130257e0e163f2b78c43a  R14Glue_38.lean
a8d8020550c2fc18fa531155a7d679c3166533e29b2df753c0eb2ee0ae25ec12  R14Glue_39.lean
9f2120413b8858a1dc7a2d11979da28039e5cba4e0d2a70478906232fe5ac713  R14Glue_40.lean
9f3ecab2551f82af4d6b9ba6aca8188e11baae917fb278ff088c1e459453f34a  R14Glue_41.lean
2f33b1ee5a1d41ca945ab63ff04fa0e2927fbcf14843a228b1996971ba6ed2ee  R14Glue_42.lean
a80b7bc4ffcb49b698ad5e80b1fe072c66fc0382dabaa456e2e88bf8916f0a8f  R14Glue_43.lean
43fee38d549e24cbc92db1d559204354ea502504f90f9f5b93e23d7b9d7c6b16  R14Glue_44.lean
cafd6a9e150992df9aae895f67dd0549070d43598472974917886225bafa2433  R14Glue_45.lean
f6514022d6bb5b8ef4c25b1206438b31576ccc46abd937a71caf556cc3aa5873  R14Glue_46.lean
be477f5b57879bf2fbcdfd5b120e14bc1f64d019b063b6e76b73d6349d208eae  R14Glue_47.lean
1d7890aafdf976af0d9fa990d62169fe56f20a4b817324afd099fad94a4ebd94  R14Glue_48.lean
d74e4398c67276e88e68ccda1eb2917e51f13fee9fd49d26d25bfc1f26c41342  R14Glue_49.lean
708e1dd8140631afb424a579288945a8094503420e96b1591066ea7abd19eb3c  R14Glue_50.lean
75201d12bf8fac3df1c34a96599376b6bfed591de3806f2c8eebfecd71b202c3  R14Glue_51.lean
a0a5bdae1ad97a48cb3f69b9086cbf5b7f66450128911601280470dd8bf5d2ee  R14Glue_52.lean
c65f12d34d28a0c3d1000db2ab79d914343c394663699a00baed4de457633217  R14Glue_53.lean
7c26c1e5656a9697ac87c143ddfca8a4988e7da9c5c9f211e54c9b799d1fed57  R14Glue_54.lean
3e4544a0acba4b6e780506cfc9eaf4340d11d05f1934b674f23de40bdaea54c5  R14Glue_55.lean
176b1bb13b2496970609e5cdeaf9b9147fe2a9fb6d1b8808f157f3ba664e375f  R14Glue_56.lean
0ca2cabb49c454caac9c540bd7d3d4ef1f0e78ae46e9d1e739ea99d816b3bd8f  R14Glue_57.lean
451085947b63e4f02909ebf3e643a1a0194b16c43a1eff43a5ff6222a6b0c94a  R14Fin.lean
```

### S5: DONE 23:19Z (`R14S5Fin`: `fin_of_runs14`)

- File `r14-work/src/R14S5Fin.lean`, 128 lines; compiled through `compile.sh` 23:18:40 to 23:18:46 UTC, exit 0,
  5.6 s, empty log. sha256 `0fc7952be167db5fa7fa6e1954269cb12ec926a9317e7eb2d75600193c1c6044` on ivory and in
  `~/research/f12s-r6/src/`. Statement, imports, namespace, `open` line equal the stub's (script).
- Proof: round 13's `R13S5Fin` with TD's constants: helpers `s5_cong14`, `s5_big14` (3·2^23 ≤ m), `s5_row14`
  (rows d = 1, 8: c = j/gcd(j, 3) ≤ 47, τ = t + 83 < 167); d = 3: c = 9j, τ = t + 31 < 63; TD (6): 3 | t, then
  u = (t + 443994)/12 < 74000. Uses S4 (mine) and S3's statement `chkCT_sound14` (builder 2): compiled against
  whatever `R14S3Chk.olean` was in `build/` at 23:18 UTC (the stub, if builder 2 had not compiled S3 yet), so
  `#print axioms` of S5 may show `sorryAx` from S3 until the final chain (supplier: builder 2, S3).
- `R14Check` compiled over it: 23:18:52 to 23:18:57 UTC, exit 0.
- set_option: none. Added imports: none.

### S4: DONE 23:17Z (`R14S4Loops`: `chkT_sound14`, `chkJ_sound14`, `chkU_sound14`)

- File `r14-work/src/R14S4Loops.lean`, 68 lines; compiled through `compile.sh` 23:17:15 to 23:17:20 UTC, exit 0,
  4.5 s, empty log. sha256 `8b2aa8eb5b7df2cc2cddf36caed8ba06bd542a692de5e924ebfb36127254a0d2` on ivory and in
  `~/research/f12s-r6/src/`. The three statements, imports, namespace and `open` line equal the stub's (script).
- Proof: round 13's `R13S4Loops` with the S0 lemmas `s0_chkT14_succ`, `s0_chkJ14_succ`, `s0_chkU14_succ` (`rw`
  matched); helper `s4_cond14` (named with the suffix so that it cannot clash with round 13's `s4_cond` where
  both namespaces are open).
- `R14Check` compiled over it afterwards: exit 0, 23:17:33 to 23:17:38 UTC.
- set_option: none. Added imports: none.

### S2: DONE 23:16Z (`R14S2Ends`: `ends_sound14`, `ret_prod14`)

- File `r14-work/src/R14S2Ends.lean`, 167 lines; compiled through `compile.sh` 23:16:06 to 23:16:12 UTC, exit 0,
  5.4 s, empty log (no warning). sha256 `eb83579d65133fbf8e112b6afe8d32cf06e6cf1cffd3e782152a8bffc07a3f3a` on
  ivory and in `~/research/f12s-r6/src/`. Both frozen statements, the imports, the namespace and the `open` line
  are character for character the stub's (checked by a script that extracts them from both files).
- Proof: helpers `s2_E14`, `s2_E14'` (the checker's lengths are `E41`, `E41'`), `s2_sqOK_hi14`, `s2_sqOK_lo14`
  (an accepted `sqOK` entry is a list entry `(i, x, side, p, a)` with the package's window ranges and equal
  labels), `s2_hi_sq14`, `s2_hi_cc14`, `s2_lo_sq14`, `s2_lo_cc14` (round 13's `ends_sound` argument for a window
  of any length `E ≥ 8`: `seg_high`/`seg_low` with `Seg.disjoint`, `Seg.cinj`, and round 13's label lemmas).
  For each end: `findHi`/`findLo`, `excOK` on `exc i`, `sqOK` on `exs` give "shorter than E"; `sqOK` on `ret`
  at `E'` gives `Ret14` (the list entry) and "shorter than E′" (window `E41' m ≥ E41 m ≥ 8`). `ret_prod14`: the
  designer's test proof (`tests/R14T1.lean`) copied. The test of the statement is the proof itself; the
  semantics of the windows were tested by the audit's B2 (phase 1).
- `R14Check` compiled over it: 23:16:18 to 23:16:23 UTC, exit 0. Uses S0's `s0_endsOK14`, `s0_sqOK_*`,
  `s0_E14`, `s0_E14'` by `rw`: they matched (audit N1 resolved by the import).
- set_option: none. Added imports: none.

### S0: DONE 23:14Z (`R14S0Eq`)

- File `r14-work/src/R14S0Eq.lean`, 110 lines; compiled through `compile.sh` 23:13:34 to 23:13:39 UTC, exit 0,
  4.5 s, empty log. sha256 `8bd14fef41bf2a896f6fd9d61ed7a5cb0adf4fc0791a02554007d3e8086f1069`, the same on ivory
  and in `~/research/f12s-r6/src/` on eventeo.
- The 14 named `rfl` lemmas of the stub (`s0_E14`, `s0_E14'`, `s0_sqOK_nil`, `s0_sqOK_cons`, `s0_endsOK14`,
  `s0_lifts14_zero/succ`, `s0_chkCT14`, `s0_chkT14_zero/succ`, `s0_chkJ14_zero/succ`, `s0_chkU14_zero/succ`) and
  `s0_exc14 : R14K.exc 58 = []`; namespace `F12S.R14` (the stub had no namespace line; round 13's S0 used
  `F12S.R13`). For S3, S4, S5: the names are `F12S.R14.s0_…`.
- **Added import: `import R14Defs`** (audit note N1, ordered by the brief): the lemmas then write `3 * 2 ^ i`,
  `/`, `%` with the library's instances, as S3, S4, S5 do. The stub's text is otherwise kept (a second `/-! -/`
  block holds this note).
- `R14Check` compiled over it: 23:14:21 to 23:14:26 UTC, exit 0, 5.0 s.
- set_option: none.

### K: DONE 23:12Z (check and copy; nothing run)

- sha256 of `R14Chk.lean`, `R14Defs.lean` in `~/research/f12s-r6/src/` equal `design14-work/SHA256SUMS`
  (67ec3131…, 024952df…).
- `~/research/design14/runs/`: all 90 files of the runs section of `SHA256SUMS` check (`sha256sum -c`: OK).
- `krun.log` read once: 52 lines `END … exit 0` (R14Chk and the 51 run modules, each named once), none other;
  4 `BATCH_DONE`. `pids.log`: 160 `PID`, 160 `GONE`.
- Every one of the 52 `.olean` there is newer than its source and byte-equal to its copy in `~/research/f12s-r6/build/`.
- Copied with `scp` from the runs folder into `r14-work/src/`: `R14Chk.lean`, the 51 `R14Run*.lean`, `runs.txt`,
  `order.txt`; no `sorry` in any. One `sha256sum` over these 54 files on both machines: identical lists:
```
67ec31315510fb0e65ff9192567e06ec7ffdac2b73ad41e7280285f9552e5787  R14Chk.lean
38c83038163b8aba5f9e07da7643cba5c00fe50db5df553640e438ea77d2cf77  R14Run5_23.lean
6ca75746145c9776c027b38edac94d81a0dd8301de8fa208d4b607932e170807  R14Run5_24.lean
d60cdfff5cf97a8c3f5b32696f63007df3b68bfb97460297f35d061735df7e18  R14Run5_25.lean
ab631054b6ecfb7b7721a7bbe4b5d5c3248b0bdc16b33f1c65e33094e129053b  R14Run5_26.lean
068b690cbf86249e06af89bbacbd58194a783137b132d2be7e17fc1ca1edc570  R14Run5_27.lean
712fea2bc6624ad85c322903eb410b9074f46c25fda415dd4d53f4d5f5371501  R14Run5_28.lean
a6afe2617044489c62989d9bcd95b14e981b3a815695d7a0b5f44c70612eb35d  R14Run5_29.lean
b5670d55b57d80483c293e76766d50c589679c58ef99cd03a61722145e2c9bb0  R14Run5_30.lean
d97d3f018c50ea52dc43da1bfb8a93a32d381d3d85f281654a3e0183616eeb15  R14Run5_31.lean
b17ddc834321be8c08b3203bca228d7b0e976ffbbf294fc8e8f9f9a6e8e4fbd8  R14Run5_32.lean
e9f58777c0f30b0cf18b962f1dd528684c6ac08c0196f5ac3b8d99cd2dca3893  R14Run5_33.lean
942e25b0747f774d56b9a28dc6573121bcf2c354d557624dc44d31325244faf9  R14Run5_34.lean
58c269f81b6b2fc2a48dd471af14dda7f7de4cd23ad1697650c95f8c615c9811  R14Run5_35.lean
ee481d7c59966fb989a89ed10e2b26cd633ebdfa80ca5a127cf3e88371acba61  R14Run5_36.lean
a2cf67eb4b3aa7a91839977a90a4cc8a6d2baf2e67f4ddda32ee5b3712fe04ee  R14Run5_37.lean
106b2191104bdae2ecdde6c9bb924848742edcfa9cf73f8542c442bb62717fcb  R14Run5_38.lean
bada4aae6270b18ad4a7394f441586583b0f766c8621e9b1d2bf55a6cb3698b1  R14Run5_39.lean
96e50aa0082139b8159110f49fd562dddf74d3086277f5affeaebae3a577564a  R14Run5_40.lean
65396cc75ec8b32bcfde4a33d74791c84c79a2ab738919e6ff394ce18aff420c  R14Run5_41.lean
75239e23ea7d8885ceaec64c1f47b7d979cc6d2ef0862cef75a261c52c38ad94  R14Run5_42.lean
76ff0e2891fcc9d5070f0180312a9b337b5c8be94f487ac5b7a3395503693f18  R14Run5_43.lean
0cd65fe04330220f259bb5a422c855962645b35d44d089975e33e3c79f536438  R14Run5_44.lean
0c5ae254dfde3983bcd198350b362f9a6b73d25988691d899dd770860a920bb0  R14Run5_45.lean
a70c3b164a8859b0ee7c27d14654a576d33588fa5a1a5f44ad85dfe4df9673b6  R14Run5_46.lean
e504d2e23131a60357b8702d04421fc36cb7b23fd345959449aeb71b3675925b  R14Run5_47.lean
2c5c82d9cd95db2b785ef49adbf3d2bf6548c2b08b75bc93f4bbccddd1131b90  R14Run5_48.lean
abd974597d6b24a82b974edf49c495ff78695bcaf47a6143f7481472ab844921  R14Run5_49.lean
1b03a2d84a750afb801fbd6df558af4e22e74eaf21407230a169f2916f93c628  R14Run5_50.lean
a8f088ce420c5245df187424b205daddd00ccbc98a734f3b7027762a3ed21525  R14Run5_51.lean
640808ba611f8b402540dfc888cdfbef98a8f34ac54aa714d39e9f38fd06b7b9  R14Run5_52.lean
0eba3832e73f9bd66c54430a2e5fde6430dd1f737d74c2f07c3f63f11ec68776  R14Run5_53.lean
e588c3a79f91b8c15734efee15de6fc939040fed50c504c1df0b0eba605254b6  R14Run5_54.lean
70ef2d8be42632f054d522d1245f1384fbe3a11875aa87a1a06fac1ed5ebefd8  R14Run5_55.lean
cc21a746c8ce8a4a2b9f10214e1c75fdd1b9989ede9a5acabc76d32596444955  R14Run5_56.lean
37b52caac5eb486c6266032276ad6b23677c4c9508ca74eb88c2a7743133a730  R14Run5_57.lean
b55a2ca7c6d9b1ddac72e3501e4ede6286ac05ec66d7ecb06d659b666805f92b  R14Run6_23_0.lean
e3a4c9e45e665c6d162cff6aebfdd37586c3d720e88df51b6767159fb618e29e  R14Run6_23_1.lean
9adaa9c927d5e95ade01e5a519faa8f0d8702e8125b0168b53537e7b43bcbce9  R14Run6_23_2.lean
be26ac6b2c273c65805917f4a1dec20506b80545b3d0602e5c1fe740cf013d1f  R14Run6_23_3.lean
49229766ac892edfd44399f92b11bf04f42d8280339b1f2fcc4ac056b8c7d5de  R14Run6_23_4.lean
6cd4760bd1636752f2f4fcf14fd234335bd595f7614fb02741f82f16ce242e1d  R14Run6_23_5.lean
24b688b87fe96c0ccd00074c804968ff7566daed2610f9db4ca8a7bc3c836d1c  R14Run6_23_6.lean
92723ac35ef36c5ded780c8e2084a83125e88467a03a25308bc49d89afcd7f19  R14Run6_23_7.lean
657ffca6ff9aedd510f4aa72c07a9ed69f3cc1146e3423368dec664394a438b8  R14Run6_24_0.lean
2c2e8080a0d1ef3f0276bb68e6ce6987864fed8fee5970ce167d97e39ec52c6d  R14Run6_24_1.lean
8cfeacb1209312398175692f312ef873576c7238125d7281e3b17852dacbc5bc  R14Run6_24_2.lean
a6821a91ce5901971b04e439515b8f1e88e9e26e9927932540ee71bbef57dd10  R14Run6_24_3.lean
754eec00dd504de5cba19e940f1012b29f482887bb834fdf93867e325185b55d  R14Run6_24_4.lean
4249c9ae02f912e75b1d939ec90a2195ebf49e1986e217b31cf4f1901579ead7  R14Run6_24_5.lean
f4aa7dfa27a16e05a0381cabdc3f4634dcdc0141bdb68f11972de1e8eee17a7c  R14Run6_24_6.lean
ac4de3cbb264887da4c9480f118edd0805288ece0d2de19262adcb4e0fe2e0ee  R14Run6_24_7.lean
3b08ed0c46a5aac9d005ca1345d4197534dd41981c3b2130eb736943ee341e78  runs.txt
aa9b4e4f855f39e79f71535799acc70a0ddbf7e907d8db6f55c44944a79e59dd  order.txt
```
