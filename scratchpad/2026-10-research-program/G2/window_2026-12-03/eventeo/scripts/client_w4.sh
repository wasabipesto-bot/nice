#!/bin/bash
# client_w4.sh (client.sh with the dd8d9188 binaries of bin/w4) NAME BIN RT CARD PORT USER [ARGS...]: one nice_client midout process, detached; PID in runs/NAME.pid.
#   BIN nice_client_cuda | nice_client_spv     RT cuda | vk     CARD nvidia-smi index (0 = GTX 1060, 1 = RTX 3060)
#   PORT: the local API or relay on 127.0.0.1 (the client is always given --api-base http://127.0.0.1:PORT).
. "$HOME/research/scripts/env.sh"
NAME=$1; BIN=$2; RT=$3; CARD=$4; PORT=$5; U=$6; shift 6
O=$R/w4prep/runs; X=$R/bin/w4/$BIN
case $RT in
  cuda) A="--gpu-backend cubecl-cuda --gpu-device $CARD" ;;
  vk) . "$R/scripts/env_vulkan.sh"; A="--gpu-backend cubecl --gpu-wgpu-device DiscreteGpu($CARD)" ;;
  *) exit 2 ;;
esac
export RUST_LOG=${RUST_LOG:-info} NICE_BUILD_SHA=dd8d9188
nvidia-smi -i $CARD --query-gpu=timestamp,utilization.gpu,power.draw,clocks.gr,clocks.mem,pstate,temperature.gpu,memory.used --format=csv,noheader,nounits -lms 1000 > $O/$NAME.gpu 2>&1 & MON=$!
echo "START $NAME $(date -u +%FT%T.%3N) bin=$BIN md5=$(md5sum $X | cut -c1-8) args=[midout --api-base http://127.0.0.1:$PORT --username $U $A $*]" > $O/$NAME.log
s0=$(date +%s%N)
$X midout --api-base http://127.0.0.1:$PORT --username $U $A "$@" >> $O/$NAME.log 2>&1 &
P=$!; echo $P > $O/$NAME.pid; wait $P; RC=$?
echo "END $NAME $(date -u +%FT%T.%3N) rc=$RC wall=$(( ($(date +%s%N) - s0) / 1000000 )) ms" >> $O/$NAME.log
kill $MON 2>/dev/null; echo "$(date -u +%T) $NAME rc=$RC" >> $O/rc.txt
