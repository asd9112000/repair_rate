#!/usr/bin/env python3
"""Plot repair-rate gains in percentage points relative to LOCAL."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[3]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from scripts.plot.r3_group.common import (STYLE, add_legend, apply_r3_plot_style,
                                          make_single_panel_figure, make_two_panel_figure,
                                          panel_label, read_csv, reserve_dense_legend_space,
                                          save_three_formats, style_panels,
                                          style_single_panel)
from scripts.paper_style import style_axis

TOPOLOGY_2_2 = ("directional_m1_local_first", "directional_m1_early",
                 "directional_m1_global", "pairwise_row_m1_local_first",
                 "pairwise_row_m1_early", "pairwise_row_m1_global")
TOPOLOGY_1_4 = ("two_pairwise_m1_local_first", "two_pairwise_m1_early", "two_pairwise_m1_pair_global",
                "single_hop_m1_local_first", "single_hop_m1_early", "single_hop_m1_global")
POLICY_EARLY = ("directional_m1_early", "two_pairwise_m1_early", "single_hop_m1_early")
POLICY_GLOBAL = ("directional_m1_global", "two_pairwise_m1_pair_global", "single_hop_m1_global")
COMPARISONS = (
    ("all", TOPOLOGY_2_2 + TOPOLOGY_1_4, "all_repair_rate_gain", "fig_r3_repair_rate_gain"),
    ("topology_2_2", TOPOLOGY_2_2, "topology_2_2_repair_rate_gain", "topology_2_2_repair_rate_gain"),
    ("topology_1_4", TOPOLOGY_1_4, "topology_1_4_repair_rate_gain", "topology_1_4_repair_rate_gain"),
    ("policy_early", POLICY_EARLY, "policy_early_repair_rate_gain", "policy_early_repair_rate_gain"),
    ("policy_global", POLICY_GLOBAL, "policy_global_repair_rate_gain", "policy_global_repair_rate_gain"),
)
SIXCASE_VIEWS = (
    ("all_repair_rate_gain", ("g2x2_rc_early", "g2x2_rc_group", "g2x2_r_early", "g2x2_r_group", "l1x4_r_early", "l1x4_r_group")),
    ("g2x2_rc_repair_rate_gain", ("g2x2_rc_early", "g2x2_rc_group")),
    ("g2x2_r_repair_rate_gain", ("g2x2_r_early", "g2x2_r_group")),
    ("l1x4_r_repair_rate_gain", ("l1x4_r_early", "l1x4_r_group")),
    ("policy_early_repair_rate_gain", ("g2x2_rc_early", "g2x2_r_early", "l1x4_r_early")),
    ("policy_group_repair_rate_gain", ("g2x2_rc_group", "g2x2_r_group", "l1x4_r_group")),
)
GAIN_METRIC = "gain_vs_local_percentage_points"
GAIN_YLABEL = "Repair-rate gain vs LOCAL (pp)"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path)
    parser.add_argument("--policy-set", choices=("legacy", "sixcase_static"), default="legacy")
    parser.add_argument("--n-list", help="comma-separated N values when analysis root contains n<N>/ roots")
    return parser.parse_args()


def draw_curves(axis, rows, policies, rs: int) -> None:
    for policy in policies:
        selected = sorted((row for row in rows if int(row["RS"]) == rs and row["policy"] == policy),
                          key=lambda row: int(row["F_GROUP"]))
        if not selected:
            continue
        label, color, marker, line = STYLE[policy]
        axis.plot([int(row["F_GROUP"]) for row in selected],
                  [float(row[GAIN_METRIC]) for row in selected],
                  label=label, color=color, marker=marker, linestyle=line)
    axis.axhline(0.0, color="#777777", linewidth=1.0, linestyle=":", zorder=0)


def draw(rows, comparison: str, policies, output: Path) -> None:
    fig, axes = make_two_panel_figure()
    reserve_dense_legend_space(fig)
    for axis, rs in zip(axes, (2, 3)):
        draw_curves(axis, rows, policies, rs)
    style_panels(axes, GAIN_YLABEL)
    add_legend(fig, axes[0], dense=True)
    save_three_formats(fig, output.parent, output.name)
    for rs in (2, 3):
        panel_fig, panel_axis = make_single_panel_figure()
        reserve_dense_legend_space(panel_fig)
        draw_curves(panel_axis, rows, policies, rs)
        style_single_panel(panel_axis, GAIN_YLABEL)
        add_legend(panel_fig, panel_axis, dense=True)
        save_three_formats(panel_fig, output.parent, f"{output.name}_rs{rs}")


def _load_rows(root: Path, n_list: str | None) -> tuple[list[dict[str, str]], tuple[int, ...], Path]:
    if (root / "data" / "repair_rate_summary.csv").is_file():
        rows = read_csv(root / "data" / "repair_rate_summary.csv")
        return rows, tuple(sorted({int(row["RS"]) for row in rows})), root
    requested = tuple(int(value) for value in n_list.split(",")) if n_list else ()
    rows: list[dict[str, str]] = []
    n_values: list[int] = []
    for child in sorted(path for path in root.glob("n*") if path.is_dir()):
        try:
            n = int(child.name[1:])
        except ValueError:
            continue
        if requested and n not in requested:
            continue
        summary = child / "data" / "repair_rate_summary.csv"
        if not summary.is_file():
            raise RuntimeError(f"missing analysis summary: {summary}")
        rows.extend(read_csv(summary))
        n_values.append(n)
    if not rows:
        raise RuntimeError(f"no analysis roots found below: {root}")
    return rows, tuple(sorted(set(n_values))), root


def _style_axis(axis, n: int, *, ylabel: bool, panel: str | None, f_groups: list[int]) -> None:
    style_axis(axis, grid=True, grid_axis="y")
    axis.set_xlabel("$F_{GROUP}$")
    if ylabel:
        axis.set_ylabel(GAIN_YLABEL)
    axis.set_xticks(f_groups)
    axis.set_xlim(f_groups[0] - 1, f_groups[-1] + 1)
    if panel is not None:
        panel_label(axis, n, panel)


def _draw_sixcase_view(rows, n_values: tuple[int, ...], policies, output: Path) -> None:
    apply_r3_plot_style()
    figure, axes = plt.subplots(1, len(n_values), figsize=(7.10, 3.20), sharey=True, squeeze=False)
    axes_flat = list(axes[0])
    figure.subplots_adjust(left=0.10, right=0.98, bottom=0.38, top=0.92,
                           wspace=0.18 if len(n_values) > 1 else 0.0)
    for index, (axis, n) in enumerate(zip(axes_flat, n_values)):
        draw_curves(axis, rows, policies, n)
        f_groups = sorted({int(row["F_GROUP"]) for row in rows if int(row["RS"]) == n})
        _style_axis(axis, n, ylabel=(index == 0), panel=f"({chr(97 + index)})", f_groups=f_groups)
    add_legend(figure, axes_flat[0], dense=True)
    save_three_formats(figure, output.parent, output.name)
    for n in n_values:
        panel_figure, panel_axis = make_single_panel_figure()
        reserve_dense_legend_space(panel_figure)
        draw_curves(panel_axis, rows, policies, n)
        f_groups = sorted({int(row["F_GROUP"]) for row in rows if int(row["RS"]) == n})
        _style_axis(panel_axis, n, ylabel=True, panel=None, f_groups=f_groups)
        add_legend(panel_figure, panel_axis, dense=True)
        save_three_formats(panel_figure, output.parent, f"{output.name}_rs{n}")


def main() -> int:
    args = parse_args()
    root = args.analysis_root.resolve()
    if args.policy_set == "sixcase_static":
        rows, n_values, figure_root = _load_rows(root, args.n_list)
        for view_name, policies in SIXCASE_VIEWS:
            _draw_sixcase_view(rows, n_values, policies,
                               figure_root / "figures" / "repair_rate_gain" / view_name / view_name)
        print(f"Wrote six-case repair-rate-gain views to {figure_root / 'figures' / 'repair_rate_gain'}")
        return 0
    rows = read_csv(root / "data" / "repair_rate_summary.csv")
    figures = root / "figures" / "repair_rate_gain_vs_local"
    for comparison, policies, directory, stem in COMPARISONS:
        draw(rows, comparison, policies, figures / directory / stem)
    print(f"Wrote repair-rate-gain figures to {figures}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
