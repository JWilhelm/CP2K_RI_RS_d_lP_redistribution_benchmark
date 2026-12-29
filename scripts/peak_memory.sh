#!/bin/bash
# writes the peak resident memory (VmHWM, kB) of every process of these runs; ends when none is left
W=/scratch/hpc-prf-dyncrys/eprop2d1_Jan/97_dlp_redistribution_batches; declare -A m
while p=$(pgrep -u eprop2d1 -x cp2k.psmp) && [ -n "$p" ]; do for i in $p; do d=$(readlink /proc/$i/cwd); case $d in $W/*) h=$(awk '/VmHWM/{print $2}' /proc/$i/status 2>/dev/null); [ -n "$h" ] && m["$d $i"]=$h;; esac; done
for k in "${!m[@]}"; do echo "$k ${m[$k]}"; done | sort > $W/peak_$(hostname).txt; sleep 10; done
