#!/usr/bin/env python3
"""Plot representative six-case F50 transition boundaries versus N."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from scripts.analysis.r3_group.common import SIXCASE_REPRESENTATIVE_POLICIES
from scripts.plot.r3_group.common import (
    STYLE, add_legend, make_single_panel_figure, read_csv, save_three_formats,
)
from scripts.paper_style import style_axis


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path,
                        help="sixcase_static root containing n<N>/ analysis roots")
    parser.add_argument("--n-list", default="2,3,4")
    return parser.parse_args()


def load_rows(root: Path, n_values: tuple[int, ...]) -> list[dict[str, str]]:
    rows: list[dict[str, str]] = []
    for n in n_values:
        path = root / f"n{n}" / "data" / "transition_boundary_summary.csv"
        if not path.is_file():
            raise RuntimeError(f"missing transition-boundary data: {path}")
        rows.extend(read_csv(path))
    return rows


def draw(axis, rows: list[dict[str, str]], n_values: tuple[int, ...]) -> None:
    for policy in SIXCASE_REPRESENTATIVE_POLICIES:
        selected = sorted((row for row in rows if row["policy"] == policy),
                          key=lambda row: int(row["RS"]))
        if len(selected) != len(n_values):
            raise RuntimeError(f"incomplete F50 series for {policy}")
        label, color, marker, line = STYLE[policy]
        x = [int(row["RS"]) for row in selected]
        y = [float(row["f50_fault_count"]) for row in selected]
        axis.plot(x, y, label=label, color=color, marker=marker, linestyle=line)
        for row, x_value, y_value in zip(selected, x, y):
            if row["f50_status"] == "RIGHT_CENSORED_LOWER_BOUND":
                axis.plot(x_value, y_value, marker="^", color=color, markersize=7,
                          linestyle="None", zorder=4)
                axis.annotate(r"$\geq$", (x_value, y_value), xytext=(2, 5),
                              textcoords="offset points", color=color, ha="left")


def main() -> int:
    args = parse_args()
    root = args.analysis_root.resolve()
    n_values = tuple(int(value) for value in args.n_list.split(","))
    if n_values != tuple(sorted(set(n_values))) or any(n <= 0 for n in n_values):
        raise ValueError("--n-list must contain unique, ascending positive N values")
    rows = load_rows(root, n_values)
    figure, axis = make_single_panel_figure()
    draw(axis, rows, n_values)
    style_axis(axis, grid=True, grid_axis="y")
    axis.set_xlabel("$N$ ($R_s=C_s$)")
    axis.set_ylabel(r"$F_{50}$ / lower bound ($F_{GROUP}$)")
    axis.set_xticks(n_values)
    axis.set_xlim(n_values[0] - 0.2, n_values[-1] + 0.2)
    add_legend(figure, axis, ncol=1)
    output = root / "figures" / "transition_boundary" / "f50_vs_n" / "f50_vs_n"
    save_three_formats(figure, output.parent, output.name)
    print(f"Wrote F50 transition-boundary figure to {output.parent}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

