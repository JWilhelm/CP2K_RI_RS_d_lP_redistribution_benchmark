W=/scratch/hpc-prf-dyncrys/eprop2d1_Jan/97_dlp_redistribution_batches
source /etc/profile >/dev/null 2>&1; module load chem CP2K/2026.2-foss-2025b-cpu >/dev/null 2>&1
export OMPI_MCA_pml=ob1 OMPI_MCA_btl=self,sm OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 OMP_STACKSIZE=256M CP2K_DATA_DIR=$W/src_before/data; ulimit -s unlimited
LL=/scratch/hpc-prf-metdyn/eprop2d1_Jan/54_Claude/gw_p43_rpa_rirs_small_cell_full_kp/0000_build_otus_forces/libint_install/lib
