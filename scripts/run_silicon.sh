#!/bin/bash
# silicon, 2 atoms: before and after with 1 rank x 4 threads and 4 ranks x 1 thread, four runs at the same time
cd /scratch/hpc-prf-dyncrys/eprop2d1_Jan/97_dlp_redistribution_batches
for v in before after; do for r in 1 4; do bash ./run.sh $v Si/${v}_${r} ../run.inp $r $((4/r)) & done; done; wait
echo SI_DONE >> runs.log
