from pathlib import Path
import csv, statistics
import matplotlib.pyplot as plt
p = Path(__file__).parent
with (p / "results.csv").open() as f:
    rows = list(csv.DictReader(f))
orders = ["sorted", "random", "reverse"]
ns = [8, 50, 200, 500]
for order in orders:
    medians = [statistics.median(int(r["time_us"]) for r in rows if int(r["n"]) == n and r["order"] == order) for n in ns]
    plt.plot(ns, medians, marker="o", label=order)
plt.xlabel("Elemszám"); plt.ylabel("Medián futásidő (µs)"); plt.legend(); plt.tight_layout(); plt.savefig(p / "median.png", dpi=180); plt.close()
for order in orders:
    times = [int(r["time_us"]) for r in rows if int(r["n"]) == 500 and r["order"] == order]
    plt.hist(times, bins=10, alpha=.5, label=order)
plt.xlabel("Futásidő (µs), n=500"); plt.ylabel("Gyakoriság"); plt.legend(); plt.tight_layout(); plt.savefig(p / "histogram.png", dpi=180); plt.close()
for n in ns:
    for order in orders:
        group = [r for r in rows if int(r["n"]) == n and r["order"] == order]
        t = [int(r["time_us"]) for r in group]
        print(n, order, "median", statistics.median(t), "min", min(t), "max", max(t), "comparisons mean", statistics.mean(int(r["comparisons"]) for r in group))
