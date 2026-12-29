# Run time and peak memory per MPI rank of TiO2 anatase (PBE0, 6x6x3 k-points), current CP2K master and pull request.
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import MultipleLocator
plt.rcParams.update({"font.family": "Liberation Sans", "font.size": 9, "svg.fonttype": "none"})
kB = 1024/1e9
# run time (s) from the CP2K timing report, peak memory (kB) = largest VmHWM of the MPI processes
time_min = {"before": [2725.5/60, None], "after": [2698.7/60, 5909.2/60]}
memory_GB = {"before": [25169104*kB, None], "after": [19178832*kB, 73183076*kB]}
label = {"before": "current CP2K master", "after": "this pull request"}
color = {"before": "#f47230", "after": "#257de0"}
fig, axes = plt.subplots(1, 2, figsize=(6.3, 3.2))
for ax, data, ylabel, top, major, panel in (
        (axes[0], time_min, "Total wall time (min)", 140, 20, "(a)"),
        (axes[1], memory_GB, "Largest peak memory\nof an MPI rank (GB)", 110, 20, "(b)")):
    for shift, version in ((-0.2, "before"), (0.2, "after")):
        for x, value in enumerate(data[version]):
            if value is not None:
                ax.bar(x + shift, value, 0.36, color=color[version], label=label[version] if x == 0 else None, zorder=3)
    ax.text(0.8, 0.02*top, "stops with an error", rotation=90, ha="center", va="bottom", color="black", zorder=4,
            bbox=dict(facecolor="white", edgecolor="none", pad=1))
    ax.set_xticks([0, 1], ["4 MPI ranks\n× 4 threads", "1 MPI rank\n× 32 threads"]); ax.set_xlim(-0.6, 1.6)
    ax.set_ylim(0, top); ax.yaxis.set_major_locator(MultipleLocator(major)); ax.yaxis.set_minor_locator(MultipleLocator(10))
    ax.set_ylabel(ylabel); ax.set_axisbelow(True)
    ax.grid(True, color="0.85", linewidth=0.5); ax.grid(True, axis="y", which="minor", color="0.93", linewidth=0.4)
    ax.text(0.02, 0.97, panel, transform=ax.transAxes, va="top", ha="left", fontweight="bold")
    ax.legend(loc="upper right", frameon=True, fancybox=False, edgecolor="black", facecolor="white", framealpha=1, fontsize=8)
fig.suptitle("TiO$_2$ (anatase, 12 atoms), PBE0, 6x6x3 k-points", fontsize=9, y=0.97)
fig.tight_layout(); fig.savefig("run_time_and_memory.png", dpi=250)
