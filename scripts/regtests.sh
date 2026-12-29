#!/bin/bash
# Regtests of a build made with build_otus.sh on an Otus login node, 2 MPI ranks x 2 threads.
# Usage: regtests_otus.sh <source tree> <run folder> <tag> <ncores> <folder list | all> [log name]
SRC=$(realpath "$1"); D=$(realpath "$2"); TAG=$3; NCORES=$4; NAME=${6:-regtests}
source /etc/profile >/dev/null 2>&1; module load chem CP2K/2026.2-foss-2025b-cpu >/dev/null 2>&1
export OMPI_MCA_pml=ob1 OMPI_MCA_btl=self,sm OPENBLAS_NUM_THREADS=1 LD_LIBRARY_PATH=$D/runtime_$TAG:/scratch/hpc-prf-metdyn/eprop2d1_Jan/54_Claude/gw_p43_rpa_rirs_small_cell_full_kp/0000_build_otus_forces/libint_install/lib:$LD_LIBRARY_PATH
dirs=(); [ "$5" = all ] || while read -r d; do dirs+=(--restrictdir "$d"); done < "$5"
W=/tmp/eprop2d1_regtests_$TAG/$NAME; mkdir -p "$W"; cd "$SRC"
nice -n 15 python3 tests/do_regtest.py --maxtasks "$NCORES" --mpiranks 2 --ompthreads 2 --maxerrors 500 --skip_unittests \
  --cp2kdatadir "$SRC/data" --workbasedir "$W" "${dirs[@]}" "$D/runtime_$TAG" psmp > "$D/${NAME}_$TAG.log" 2>&1
echo REGTESTS_DONE >> "$D/${NAME}_$TAG.log"
