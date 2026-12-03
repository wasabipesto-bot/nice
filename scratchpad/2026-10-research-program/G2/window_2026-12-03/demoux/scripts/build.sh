#!/bin/sh
# build.sh: window 4, step 0. Clone the bundle (dev/mo-server dd8d9188), three builds one after another with the
# pinned toolchain, -j 10, CARGO_HOME inside the workspace: (1) nice_common's test binary with
# cubecl-spirv,midout-box-tests (t_mo); (2) the examples midout_bench, midout_wide_bench with cubecl-spirv,midout-bench;
# (3) nice_client with cubecl-spirv. Binaries copied to bin/ with md5.
W=$HOME/claude-exp-2026-12-03-w4; cd $W
export PATH=$HOME/.cargo/bin:$PATH CARGO_HOME=$W/cargo CARGO_TARGET_DIR=$W/target
echo "BUILD START $(date -u +%T)"
git clone -q w4.bundle src && cd src && git checkout -q dev/mo-server 2>/dev/null || git checkout -q -b dev/mo-server origin/dev/mo-server
echo "head=$(git rev-parse HEAD) rustc=$(rustc -V)"
B1=$(date +%s)
cargo test --release -p nice_common --features cubecl-spirv,midout-box-tests --lib --no-run -j 10 > $W/out/build1.log 2>&1; R1=$?
T=$(grep -o 'target/release/deps/nice_common-[0-9a-f]*' $W/out/build1.log | tail -1)
[ -n "$T" ] && cp $W/$T $W/bin/t_mo
echo "build1 rc=$R1 $(( $(date +%s) - B1 )) s $(date -u +%T)"
B2=$(date +%s)
cargo build --release -p nice_common --features cubecl-spirv,midout-bench --example midout_bench --example midout_wide_bench -j 10 > $W/out/build2.log 2>&1; R2=$?
cp $W/target/release/examples/midout_bench $W/bin/mo_bench; cp $W/target/release/examples/midout_wide_bench $W/bin/mo_wide_bench
echo "build2 rc=$R2 $(( $(date +%s) - B2 )) s $(date -u +%T)"
B3=$(date +%s)
cargo build --release -p nice_client --features cubecl-spirv -j 10 > $W/out/build3.log 2>&1; R3=$?
cp $W/target/release/nice_client $W/bin/client
echo "build3 rc=$R3 $(( $(date +%s) - B3 )) s $(date -u +%T)"
md5sum $W/bin/*
echo "BUILD DONE $(date -u +%T)"
