#!/bin/bash
# off_if_idle.sh [--dry-run]: power eventeo off if nothing needs it (the owner's policy: off when unused).
# Stays up, and says why, when: the owner (or anyone but claude) is logged in; a nice client, a build, a test
# binary or a container is running; or a file ~/research/keep-up or ~/research/keep-up.<job> exists (touch one per
# job to hold the machine up; each job removes its own).
. "$(dirname "$(readlink -f "$0")")/env.sh"
why=""
for f in "$R"/keep-up*; do [ -e "$f" ] && why="$why keep-up file $(basename "$f");"; done   # one file per holder: keep-up, keep-up.<job>
others=$(who | awk '$1 != "claude" {print $1}' | sort -u | tr '\n' ' ')
[ -n "$others" ] && why="$why logged in: $others;"
# (dpkg, apt, unattended upgrades and DKMS builds too: a power-off in the middle of a package or module build is
# to be avoided; deployed 2026-12-01)
for p in nice_client t_box midout_bench midout_wide_ben midout_fields cargo rustc dpkg apt-get apt dkms depmod update-initramf; do  # names as the kernel keeps them (15 characters)
  pgrep -x "$p" > /dev/null && why="$why $p running;"
done
# An unattended upgrade in progress, but not the service that only waits for shutdown: both run under the same
# 15-character name, and `unattended-upgrade-shutdown --wait-for-signal` is there from boot (found 2026-12-01:
# with it counted, the machine never powered off).
for pid in $(pgrep -x unattended-upgr); do
  if ! tr '\0' ' ' < "/proc/$pid/cmdline" 2>/dev/null | grep -q 'unattended-upgrade-shutdown'; then why="$why unattended upgrade running;"; fi
done
[ -n "$(podman ps -q 2>/dev/null)" ] && why="$why containers running;"
if [ -n "$why" ]; then echo "eventeo stays up:$why"; exit 1; fi
if [ "$1" = "--dry-run" ]; then echo "eventeo would power off now"; exit 0; fi
echo "eventeo powering off $(date -u +%FT%T)"; sync; systemctl poweroff
