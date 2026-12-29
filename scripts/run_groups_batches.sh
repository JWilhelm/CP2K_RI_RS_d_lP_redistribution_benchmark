#!/bin/bash
cd /scratch/hpc-prf-dyncrys/eprop2d1_Jan/97_dlp_redistribution_batches
for g in "1 4" "2 2"; do set -- $g; export D_LP_TEST_L_GROUPS=$1 D_LP_TEST_GROUP_SIZE=$2
  for v in before after; do bash run.sh groups_$v Si_groups_batches/${v}_$1x$2 ../run.inp 4 1 & done; wait; done
echo GROUPS2_DONE >> runs.log
