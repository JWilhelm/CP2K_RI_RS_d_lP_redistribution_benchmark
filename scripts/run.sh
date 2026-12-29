#!/bin/bash
# run.sh <before|after> <folder> <input> <ranks> <threads>
. /scratch/hpc-prf-dyncrys/eprop2d1_Jan/97_dlp_redistribution_batches/env.sh
export LD_LIBRARY_PATH=$W/runtime_$1:$LL:$LD_LIBRARY_PATH OMP_NUM_THREADS=$5
mkdir -p $W/$2; cd $W/$2
nice -n 10 mpirun --bind-to none -n $4 $W/runtime_$1/cp2k.psmp -i $3 -o run.out > run.err 2>&1; echo "$2 exit $?" >> $W/runs.log
