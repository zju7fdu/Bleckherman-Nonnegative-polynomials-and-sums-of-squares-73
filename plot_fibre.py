"""Plot the sample projective fibre, using x=1 in both panels."""
from math import sqrt
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

phi = (1 + sqrt(5)) / 2
a, b = sqrt(3 * (phi + 2) / 5), sqrt(3 * (3 - phi) / 5)
real_points = [(0, 0), (0, sqrt(3 * phi)), (0, -sqrt(3 * phi))]
real_points += [(s * a, t * b) for s in (-1, 1) for t in (-1, 1)]
imaginary = sqrt(3 / phi)

fig, panels = plt.subplots(1, 2, figsize=(8.7, 4.3), layout="constrained")
fig.suptitle("Nine points above [1 : 0 : 0]", weight="bold")
for ax in panels:
    ax.set_aspect("equal", adjustable="box")
    ax.axhline(0, color="#a3aeb4", linewidth=0.8, zorder=0)
    ax.axvline(0, color="#a3aeb4", linewidth=0.8, zorder=0)
    ax.set_xlim(-2.7, 2.7)
    ax.set_ylim(-2.7, 2.7)
    ax.set_xticks(range(-2, 3))
    ax.set_yticks(range(-2, 3))
    ax.spines[["right", "top"]].set_visible(False)
panels[0].set_title("Seven real points in the chart x = 1")
panels[0].set(xlabel="y", ylabel="z")
panels[0].scatter(*zip(*real_points), s=50, color="#1a6981")
panels[1].set_title("Two nonreal points with x = 1, z = 0")
panels[1].set(xlabel="Re(y)", ylabel="Im(y)")
panels[1].scatter([0, 0], [imaginary, -imaginary], s=65, color="#af4c32", marker="D")
fig.savefig(Path(__file__).with_name("sample_fibre.png"), dpi=180)
