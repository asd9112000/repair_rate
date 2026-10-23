#!/usr/bin/env python3
"""Plot signed matched six-case repair-rate differences for N=2/3/4."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[3]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from scripts.analysis.r3_group.common import SIXCASE_MATCHED_REPAIR_RATE_PAIRS
from scripts.plot.r3_group.common import (
    add_legend, apply_r3_plot_style, panel_label, read_csv, reserve_dense_legend_space,
    save_three_formats,
)
from scripts.paper_style import style_axis

PAIR_VISUALS = {
    "pair_RC_R_EARLY": ("EARLY", "#0072B2", "s", "-"),
    "pair_RC_R_GROUP": ("GROUP", "#D55E00", "X", "--"),
    "pair_G2X2_L1X4_EARLY": ("EARLY", "#009E73", "D", "-."),
    "pair_G2X2_L1X4_GROUP": ("GROUP", "#CC79A7", "P", "--"),
    "pair_EARLY_GROUP_G2X2_RC": ("G2X2 RC", "#0072B2", "s", "-"),
    "pair_EARLY_GROUP_G2X2_R": ("G2X2 R", "#D55E00", "X", "--"),
    "pair_EARLY_GROUP_L1X4_R": ("L1X4 R", "#009E73", "D", "-."),
}
VIEWS = (
    ("pair_RC_R_repair_rate_delta", ("pair_RC_R_EARLY", "pair_RC_R_GROUP"),
     r"$\Delta$ repair rate: G2X2 RC $-$ G2X2 R (pp)"),
    ("pair_G2X2_L1X4_repair_rate_delta", ("pair_G2X2_L1X4_EARLY", "pair_G2X2_L1X4_GROUP"),
     r"$\Delta$ repair rate: G2X2 R $-$ L1X4 R (pp)"),
    ("pair_EARLY_GROUP_repair_rate_delta",
     ("pair_EARLY_GROUP_G2X2_RC", "pair_EARLY_GROUP_G2X2_R", "pair_EARLY_GROUP_L1X4_R"),
     r"$\Delta$ repair rate: GROUP $-$ EARLY (pp)"),
)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path,
                        help="sixcase_static root containing n<N>/ analysis roots")
    parser.add_argument("--n-list", default="2,3,4")
    return parser.parse_args()


def load_rows(root: Path, n_values: tuple[int, ...]) -> list[dict[str, str]]:
    rows: list[dict[str, str]] = []
    for n in n_values:
        path = root / f"n{n}" / "data" / "matched_repair_rate_deltas.csv"
        if not path.is_file():
            raise RuntimeError(f"missing matched repair-rate data: {path}")
        rows.extend(read_csv(path))
    return rows


def draw_curves(axis, rows: list[dict[str, str]], pair_ids: tuple[str, ...], n: int) -> None:
    for pair_id in pair_ids:
        selected = sorted(
            (row for row in rows if int(row["RS"]) == n and row["pair_id"] == pair_id),
            key=lambda row: int(row["F_GROUP"]),
        )
        if not selected:
            continue
        label, color, marker, line = PAIR_VISUALS[pair_id]
        axis.plot([int(row["F_GROUP"]) for row in selected],
                  [float(row["delta_repair_rate_percentage_points"]) for row in selected],
                  label=label, color=color, marker=marker, linestyle=line)


def style_delta_axis(axis, n: int, f_groups: list[int], *, ylabel: str | None,
                     panel: str | None) -> None:
    style_axis(axis, grid=True, grid_axis="y")
    axis.axhline(0.0, color="#333333", linewidth=0.8, zorder=0)
    axis.set_xlabel("$F_{GROUP}$")
    if ylabel is not None:
        axis.set_ylabel(ylabel, labelpad=-1.0)
    axis.set_xticks(f_groups)
    axis.set_xlim(f_groups[0] - 1, f_groups[-1] + 1)
    if panel is not None:
        panel_label(axis, n, panel)


def draw_view(rows: list[dict[str, str]], n_values: tuple[int, ...], stem: str,
              pair_ids: tuple[str, ...], ylabel: str, output_root: Path) -> None:
    apply_r3_plot_style()
    figure, axes = plt.subplots(1, len(n_values), figsize=(7.10, 3.20), sharey=True,
                               squeeze=False)
    axes_flat = list(axes[0])
    figure.subplots_adjust(left=0.18, right=0.98, bottom=0.38, top=0.92,
                           wspace=0.18 if len(n_values) > 1 else 0.0)
    for index, (axis, n) in enumerate(zip(axes_flat, n_values)):
        draw_curves(axis, rows, pair_ids, n)
        f_groups = sorted({int(row["F_GROUP"]) for row in rows if int(row["RS"]) == n})
        style_delta_axis(axis, n, f_groups, ylabel=ylabel if index == 0 else None,
                         panel=f"({chr(97 + index)})")
    add_legend(figure, axes_flat[0], ncol=2, dense=True)
    save_three_formats(figure, output_root, stem)

    for n in n_values:
        panel_figure, panel_axis = plt.subplots(figsize=(3.45, 3.20))
        panel_figure.subplots_adjust(left=0.24, right=0.97)
        reserve_dense_legend_space(panel_figure)
        draw_curves(panel_axis, rows, pair_ids, n)
        f_groups = sorted({int(row["F_GROUP"]) for row in rows if int(row["RS"]) == n})
        style_delta_axis(panel_axis, n, f_groups, ylabel=ylabel, panel=None)
        add_legend(panel_figure, panel_axis, ncol=2, dense=True)
        save_three_formats(panel_figure, output_root, f"{stem}_rs{n}")


def main() -> int:
    args = parse_args()
    root = args.analysis_root.resolve()
    n_values = tuple(int(value) for value in args.n_list.split(","))
    if not n_values or any(n <= 0 for n in n_values) or len(set(n_values)) != len(n_values):
        raise ValueError("--n-list must contain unique positive N values")
    rows = load_rows(root, n_values)
    expected_ids = {pair[0] for pair in SIXCASE_MATCHED_REPAIR_RATE_PAIRS}
    observed_ids = {row["pair_id"] for row in rows}
    if not expected_ids <= observed_ids:
        raise RuntimeError(f"missing matched-pair IDs: {sorted(expected_ids - observed_ids)}")
    figure_root = root / "figures" / "matched_repair_rate_delta"
    for stem, pair_ids, ylabel in VIEWS:
        draw_view(rows, n_values, stem, pair_ids, ylabel, figure_root / stem)
    print(f"Wrote matched repair-rate delta figures to {figure_root}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

