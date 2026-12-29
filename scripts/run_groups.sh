#!/bin/bash
# Test-only builds: the layout of the d_lP integration is set by D_LP_TEST_L_GROUPS and D_LP_TEST_GROUP_SIZE instead of the memory.
W=/scratch/hpc-prf-dyncrys/eprop2d1_Jan/97_dlp_redistribution_batches; cd $W
F=src/ri_rs/ri_rs_kp_compute_d_lP_numeric.F
source /etc/profile >/dev/null 2>&1; module load chem CP2K/2026.2-foss-2025b-cpu >/dev/null 2>&1
G=/opt/software/pc2/EB-SW/software/GCCcore/14.3.0/bin; B=/tmp/eprop2d1_build_after
export PATH=/opt/software/pc2/EB-SW/software/CMake/4.0.3-GCCcore-14.3.0/bin:$G:$PATH TMPDIR=$B/tmp
export PYTHONPATH=/opt/software/pc2/SPACK/spack/opt/spack/linux-zen4/py-fypp-3.2-4ekmxj62sneeumdl3mvuwewryxu7yony/lib/python3.13/site-packages
bld(){ # version tree with the source file of this version
  python3 patch_groups.py $W/groups_$1.F src_after/$F || return 1
  nice -n 15 cmake --build $B --target cp2k-bin -j 8 > groups_build_$1.txt 2>&1 || { grep -A6 "Error" groups_build_$1.txt | head -20; echo BUILD_FAIL $1; return 1; }
  mkdir -p runtime_groups_$1; cp $B/bin/cp2k.psmp $B/src/libcp2k.so.* runtime_groups_$1/; echo BUILD_OK $1; }
cp src_after/$F groups_after.F; cp src_before/$F groups_before.F
bld after; bld before; cp groups_after.F src_after/$F; git -C src_after diff | cmp - runtime_final/SOURCE.diff && echo SOURCE_RESTORED
unset PYTHONPATH
mkdir -p Si_groups
sed -e 's/TZV2P-MOLOPT-PBE0-GTH-q4/DZVP-MOLOPT-PBE0-GTH-q4/' -e 's/RI_AO_RATIO 3/RI_AO_RATIO 2/' -e 's/RS_AO_RATIO 10/RS_AO_RATIO 5/' -e 's/EPS_FILTER 1.0E-10/EPS_FILTER 1.0E-7/' Si/run.inp > Si_groups/run.inp
for g in "1 4" "2 2" "4 1" "1 1"; do set -- $g; export D_LP_TEST_L_GROUPS=$1 D_LP_TEST_GROUP_SIZE=$2
  for v in before after; do bash run.sh groups_$v Si_groups/${v}_$1x$2 ../run.inp 4 1 & done; wait; done
echo GROUPS_DONE >> runs.log; echo GROUPS_DONE
