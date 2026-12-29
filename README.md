# RI-RS with k-points in CP2K: redistribution of d_lP in batches of lattice cells

Benchmark of a CP2K pull request. RI-RS (real-space resolution of the identity, `&HF%RI_RS`) with k-points can compute the coefficients d_lP^R by numerical integration (`D_LP_COMPUTATION NUMERIC`); l is a real-space point of RI-RS, P an RI function and R a lattice cell. After the integration, every MPI rank sends its integrals to the ranks that store the points l. The current CP2K master sends all cells in one MPI call and stops with "d_lP redistribution exceeds the MPI count range" when a rank sends or receives more than 2³¹ numbers (17 GB). The pull request sends the cells in batches.

![Wall time and peak memory](figure/run_time_and_memory.png)

TiO₂ (anatase, 12 atoms, 6x6x3 k-points, PBE0). Peak memory: largest resident memory (VmHWM) of an MPI process, read every 10 s.

## Calculations

All results are in `results.csv`.

- `TiO2/`: anatase, TZV2P-MOLOPT-PBE0-GTH basis sets, GTH-PBE0 pseudopotentials, two SCF steps from converged PBE orbitals (`start.inp`, not part of the measured time). The integrals of one rank take 24.6 GB with 1 rank and 6.1 GB with 4 ranks. With 1 rank the current CP2K master stops after the integration (5669 s). With 4 ranks the calculation with the current CP2K master was run twice: `before_4_ranks` at the same time as `after_4_ranks` on a second node of the same type (used in the figure), and `before_4_ranks_first_run` earlier (2542 s instead of 2726 s, which shows how much the load of the node changes the wall time).
- `Si/`: silicon, 2 atoms, 4x4x4 k-points, TZV2P-MOLOPT-PBE0-GTH, small enough for the current CP2K master also with 1 rank. It compares before and after for the same number of ranks.
- `Si_groups/` and `Si_groups_batches/`: exchange between different ranks. CP2K lets groups of ranks divide the cells R only when the memory is small; in the calculations above every rank sends its integrals to itself. For this test the layout was set by hand (`scripts/patch_groups.py`, used only here, not part of the pull request). The folder names are "number of groups of points l" x "ranks per group that divide the cells R", always with 4 ranks. In `Si_groups/` the integrals of a rank fit into one batch, in `Si_groups_batches/` (117 MB per rank) they need several.

The total energies before and after agree in all printed digits or differ by at most 4E-14 Hartree (rounding). Energies with 1 rank and with 4 ranks differ slightly (0.7 meV for the 12 atoms of TiO₂, 0.009 meV for silicon), before and after the pull request, because the optimised positions of the points l depend on the number of ranks through rounding errors.

## Files

- `pull_request.patch`: the code change; before = CP2K commit cf68433d5, after = the same commit with this change.
- `scripts/`: how the calculations and the regtests were started, and the measurement of the peak memory. AMD EPYC nodes with 192 cores (login nodes, shared with other users).
- `figure/plot.py`: the figure.
