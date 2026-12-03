# The Vulkan client's exit status 139 (runner 5, ADDENDUM-V2-4 Job C, 2026-12-03)

**Classification: not this series' defect.** The crash is in the NVIDIA 550.163.01 driver's own teardown at process
exit (an exit handler of `libEGL_nvidia.so.0` unloads `libnvidia-eglcore` while a driver thread still runs in it).
`main`'s client (`origin/main` `4c4432fa`) hits the same crash at the same code address on a normal exit (1 of 10).
Per the addendum's step 2 the investigation stops there; no fix is proposed. One difference that does come from the
series is recorded below for decision: the midout mode's SIGTERM handler ends the process through `exit()`, so on
Vulkan a stop crashes every time (10 of 10), where `main`'s client, which has no handler, ends 143.

## What ran

eventeo, RTX 3060 (CUDA index 1 / wgpu `DiscreteGpu(1)`), driver 550.163.01, Debian 13.8; Vulkan through the
hand-unpacked `libEGL_nvidia` that `~/research/scripts/env_vulkan.sh` points glvnd at (this box has no
`libegl-nvidia0` package; see that file's header). Script `~/research/prs3/jobc.sh p5x 10`, logs
`~/research/prs3/runs/p5x/` (`rc.txt` = one line per run; one directory per run with `log.txt`). Card runs
06:03:47–06:57:00 UTC, alone on the card (after Job A's device chain, `card.lock`).

- **Series client:** `prs3/midout-20-audit-extras` (`56b2fc87`, tree `33a99604` = `dev/mo-server` `f5a82640`),
  `cargo build --release -p nice_client --features gpu,cubecl-spirv` (LTO off), one binary for both runtimes.
  `nice_client midout --api-base http://127.0.0.1:18695` against `nice_api` of the same tree (own PostgreSQL 17 in
  container `p5c-pg` on 127.0.0.1:55439 from that tree's `schema.sql`; base 64 inserted by its own insertion script,
  262,144 fields). CUDA: `--gpu-backend cubecl-cuda --gpu-device 1`; Vulkan: `--gpu-backend cubecl
  --gpu-wgpu-device DiscreteGpu(1)`. **Normal end** = one real base-64 field, searched, submitted, recorded, then
  the process ends by itself (the mode has no stop variable; a whole field is ~62 s Vulkan, ~67 s CUDA). **SIGTERM**
  = `kill -TERM` 30 s after start (mid-field). The server recorded 20 of 20 normal-end fields (10 per runtime); the
  stopped runs submit nothing, as designed.
- **`main`'s client:** `4c4432fa`, same features, its offline benchmark: `nice_client niceonly --benchmark
  --benchmark-secs 40 --gpu --api-base http://127.0.0.1:9` (closed port; non-interactive, so it does not upload),
  same two runtime flag sets. Normal end = the sweep finishes (35–51 s). SIGTERM 20 s after start.
- Core dumps on (`ulimit -c unlimited`; `core_pattern` = `core`, `core_uses_pid` = 1). Every run with status 139 left
  a core, no other run did. Backtraces with gdb 16.3, unpacked without root (`apt-get download gdb`, `dpkg-deb -x`
  into `~/research/dbg/root`). Three cores kept (`series_vulkan_normal_7`, `series_vulkan_term_1`,
  `main_vulkan_normal_4`, ~470 MB each); the other ten deleted.

## Exit statuses (10 runs per cell)

| client | runtime | normal end | stopped by SIGTERM mid-field |
|---|---|---|---|
| series (`midout`) | Vulkan | **8 × 0, 2 × 139** (runs 7, 10) | **10 × 139** |
| series (`midout`) | CUDA | 10 × 0 | 10 × 143 |
| `main` (`niceonly --benchmark`) | Vulkan | **9 × 0, 1 × 139** (run 4) | 10 × 143 |
| `main` (`niceonly --benchmark`) | CUDA | 10 × 0 | 10 × 143 |

Every 139 came after the run's last log line: for the series' normal ends "middle-out: 1 field(s) searched and
recorded", for its stops "middle-out: no submission in flight; exiting", for `main` "Not uploading
(non-interactive …)". The CUDA runtime never crashed (not checked whether a CUDA-only process loads the EGL libraries at all).

## Where it crashes (backtraces from the cores; the driver has no symbols)

**Normal end, series** (`series_vulkan_normal_7`) and **`main`** (`main_vulkan_normal_4`): the main thread is in
`__libc_start_main` → libc `exit()` → an exit handler of `libEGL_nvidia.so.0` → `dlclose` → ld.so unmapping. The
thread that faults is a thread of the driver itself, at `libnvidia-eglcore.so.550.163.01` + the same offset in both
clients (`…bf1bc0`, called from `…f26f54`; in `main`'s core the library is already unmapped, so gdb shows the bare
address). CubeCL's threads are idle: the wgpu poll thread is parked, the device thread waits. So: the driver's exit
handler tears the driver down while one of the driver's own threads still runs in it; which thread wins is timing,
hence 1–2 in 10.

**SIGTERM, series** (`series_vulkan_term_1`): a tokio worker runs `stop_on_signal`'s task →
`std::process::exit(143)` → libc `exit()` → the same `libEGL_nvidia` exit handler (in `munmap`). The thread that
faults is CubeCL's device thread in the middle of a launch: `WgpuServer::launch` → `WgpuStream::flush` →
`wgpu::Queue::submit` → `wgpu_core::Device::maintain` → `wgpu_hal::vulkan::Device::get_fence_value` → into
`libnvidia-eglcore`. A device call is always in flight mid-field, so this crashes every time.

`main` cannot show the SIGTERM case: it installs no handler, the kernel ends it on the signal (status 143), and no
exit handler runs. The series' mode installs a handler (so that a stop finishes the submission in flight) and then
leaves through `exit()`, which runs the driver's exit handler while the search thread is still on the device.

## Proposed fix

None, by the addendum's rule (the crash is the driver's, and `main` shows it). For the decision on the SIGTERM case
only (not built, not tested): `stop_on_signal` could end the process the way an unhandled SIGTERM does, after its
gate has closed: put the signal's default action back and raise it again (`signal(sig, SIG_DFL)`; `raise(sig)`),
instead of `std::process::exit(128 + sig)`. No exit handler would run, the shell would see 143 as from `main`'s
client, and nothing would change for CUDA. It needs `libc` (or `signal-hook`'s `emulate_default_handler`) as a new
dependency of the client and a change to the doc comment ("then exit with 128 + the signal"); it would not touch
the 1–2 in 10 crashes at a normal end, which belong to the driver.

## What the descriptions should say

- **13 (client mode):** one sentence under "How it was tested": on this machine (NVIDIA 550.163.01, Vulkan through
  the EGL loader) the Vulkan client can end with status 139 after its field is recorded: 2 of 10 normal ends, and
  every one of 10 stops by SIGTERM (CUDA: 0 and 143); `main`'s client shows the same crash at a normal end (1 of 10);
  the crash is in the driver's exit handler, nothing is lost, and the server records every field. (Optionally, if
  the SIGTERM change above is not made: "a supervisor that stops a Vulkan client with SIGTERM sees 139, not 143".)
- **14 (insertion script):** keep its sentence about `p3r14`'s Vulkan client, ending: "… it makes the exit status
  non-zero; `main`'s client shows the same crash on this driver (see 13)."
- **18 (wide fields, base 65):** no change needed for its own runs (`p3r18`: both clients exited 0); if a sentence
  is wanted, the same as 13 in one line, since base 65 uses the same client and the same exit path.
