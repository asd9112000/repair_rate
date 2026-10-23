#!/usr/bin/env python3
"""Plot R3 repair/failure rates from derived analysis CSVs only."""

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

BASELINE_RECAM = ("local_no_sharing",)
DIRECTIONAL_V2 = ("directional_m1_local_first", "directional_m1_early",
                  "directional_m1_global")
TOPOLOGY_2_2 = DIRECTIONAL_V2 + ("pairwise_row_m1_local_first", "pairwise_row_m1_early", "pairwise_row_m1_global")
TOPOLOGY_1_4 = ("two_pairwise_m1_local_first", "two_pairwise_m1_early", "two_pairwise_m1_pair_global", "single_hop_m1_local_first", "single_hop_m1_early", "single_hop_m1_global")
POLICY_EARLY = ("directional_m1_early", "two_pairwise_m1_early", "single_hop_m1_early")
POLICY_GLOBAL = ("directional_m1_global", "two_pairwise_m1_pair_global", "single_hop_m1_global")
SIXCASE_POLICIES = ("g2x2_rc_early", "g2x2_rc_group", "g2x2_r_early",
                    "g2x2_r_group", "l1x4_r_early", "l1x4_r_group")
SIXCASE_VIEWS = (
    ("all_repair_rate", SIXCASE_POLICIES),
    ("representative_group_repair_rate", ("g2x2_r_group", "g2x2_rc_group")),
    ("g2x2_rc_repair_rate", ("g2x2_rc_early", "g2x2_rc_group")),
    ("g2x2_r_repair_rate", ("g2x2_r_early", "g2x2_r_group")),
    ("l1x4_r_repair_rate", ("l1x4_r_early", "l1x4_r_group")),
    ("policy_early_repair_rate", ("g2x2_rc_early", "g2x2_r_early", "l1x4_r_early")),
    ("policy_group_repair_rate", ("g2x2_rc_group", "g2x2_r_group", "l1x4_r_group")),
)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path,
                        help="One analysis root, or a policy-set root containing n<N>/ analysis roots")
    parser.add_argument("--show-ci", action="store_true")
    parser.add_argument("--policy-set", choices=("legacy", "sixcase_static"), default="legacy")
    parser.add_argument("--policies", help="comma-separated policy IDs for the single six-case view")
    parser.add_argument("--include-local", action="store_true")
    parser.add_argument("--n", type=int, help="render one RS=CS panel for a single analysis root")
    parser.add_argument("--n-list", help="comma-separated N values when --analysis-root contains n<N>/ roots")
    return parser.parse_args()


def draw_curves(axis, rows, policies, metric, rs, show_ci):
    for policy in policies:
        selected = sorted((row for row in rows if int(row["RS"]) == rs and row["policy"] == policy),
                          key=lambda row: int(row["F_GROUP"]))
        if not selected:
            continue
        label, color, marker, line = STYLE[policy]
        x = [int(row["F_GROUP"]) for row in selected]
        y = [100.0 * float(row[metric]) for row in selected]
        axis.plot(x, y, label=label, color=color, marker=marker, linestyle=line)
        if show_ci and metric == "repair_rate":
            low = [100.0 * float(row["wilson95_low"]) for row in selected]
            high = [100.0 * float(row["wilson95_high"]) for row in selected]
            axis.fill_between(x, low, high, color=color, alpha=0.13)


def draw(rows, policies, metric, ylabel, output, show_ci, comparison):
    fig, axes = make_two_panel_figure()
    if comparison == "all":
        reserve_dense_legend_space(fig)
    for axis, rs in zip(axes, (2, 3)):
        draw_curves(axis, rows, policies, metric, rs, show_ci)
    style_panels(axes, ylabel)
    add_legend(fig, axes[0], dense=(comparison == "all"))
    save_three_formats(fig, output.parent, output.name)
    for rs in (2, 3):
        panel_fig, panel_axis = make_single_panel_figure()
        if comparison == "all":
            reserve_dense_legend_space(panel_fig)
        draw_curves(panel_axis, rows, policies, metric, rs, show_ci)
        style_single_panel(panel_axis, ylabel)
        add_legend(panel_fig, panel_axis, dense=(comparison == "all"))
        save_three_formats(panel_fig, output.parent, f"{output.name}_rs{rs}")


def _load_sixcase_rows(root: Path, n_list: str | None) -> tuple[list[dict[str, str]], tuple[int, ...], Path]:
    """Load either one N root or a policy-set root containing n<N>/ roots."""
    if (root / "data" / "repair_rate_summary.csv").is_file():
        rows = read_csv(root / "data" / "repair_rate_summary.csv")
        available = tuple(sorted({int(row["RS"]) for row in rows}))
        return rows, available, root
    requested = tuple(int(value) for value in n_list.split(",")) if n_list else ()
    children = sorted(path for path in root.glob("n*") if path.is_dir())
    rows: list[dict[str, str]] = []
    available: list[int] = []
    for child in children:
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
        available.append(n)
    if not rows:
        raise RuntimeError(f"no six-case analysis roots found below: {root}")
    return rows, tuple(sorted(set(available))), root


def _style_sixcase_axis(axis, rs: int, *, ylabel: bool, panel: str | None, f_groups: list[int]) -> None:
    style_axis(axis, grid=True, grid_axis="y")
    axis.set_xlabel("$F_{GROUP}$")
    if ylabel:
        axis.set_ylabel("Repair rate (%)")
    axis.set_xticks(f_groups)
    axis.set_xlim(f_groups[0] - 1, f_groups[-1] + 1)
    if panel is not None:
        panel_label(axis, rs, panel)


def _draw_sixcase_view(rows, n_values: tuple[int, ...], policies, output: Path, show_ci: bool) -> None:
    """Write one multi-N view plus one PNG/PDF/SVG export per N."""
    apply_r3_plot_style()
    figure, axes = plt.subplots(1, len(n_values), figsize=(7.10, 3.20), sharey=True, squeeze=False)
    axes_flat = list(axes[0])
    figure.subplots_adjust(left=0.10, right=0.98, bottom=0.38, top=0.92,
                           wspace=0.18 if len(n_values) > 1 else 0.0)
    for index, (axis, n) in enumerate(zip(axes_flat, n_values)):
        draw_curves(axis, rows, policies, "repair_rate", n, show_ci)
        f_groups = sorted({int(row["F_GROUP"]) for row in rows if int(row["RS"]) == n})
        _style_sixcase_axis(axis, n, ylabel=(index == 0), panel=f"({chr(97 + index)})", f_groups=f_groups)
    add_legend(figure, axes_flat[0], dense=True)
    save_three_formats(figure, output.parent, output.name)

    for n in n_values:
        panel_figure, panel_axis = make_single_panel_figure()
        reserve_dense_legend_space(panel_figure)
        draw_curves(panel_axis, rows, policies, "repair_rate", n, show_ci)
        f_groups = sorted({int(row["F_GROUP"]) for row in rows if int(row["RS"]) == n})
        _style_sixcase_axis(panel_axis, n, ylabel=True, panel=None, f_groups=f_groups)
        add_legend(panel_figure, panel_axis, dense=True)
        save_three_formats(panel_figure, output.parent, f"{output.name}_rs{n}")


def draw_sixcase_views(root: Path, args: argparse.Namespace) -> None:
    rows, n_values, figure_root = _load_sixcase_rows(root, args.n_list)
    views = SIXCASE_VIEWS
    if args.policies:
        views = (("selected_repair_rate", tuple(args.policies.split(","))),)
    for view_name, policies in views:
        # Every six-case repair-rate view includes the same LOCAL/NoSharing RECAM baseline.
        policies = BASELINE_RECAM + policies
        _draw_sixcase_view(rows, n_values, policies,
                           figure_root / "figures" / "repair_rate" / view_name / view_name,
                           args.show_ci)
    print(f"Wrote six-case repair-rate views to {figure_root / 'figures' / 'repair_rate'}")


def main() -> int:
    args = parse_args()
    root = args.analysis_root.resolve()
    if args.policy_set == "sixcase_static":
        draw_sixcase_views(root, args)
        return 0

    rows = read_csv(root / "data" / "repair_rate_summary.csv")
    figures = root / "figures"
    draw(rows, BASELINE_RECAM + TOPOLOGY_2_2 + TOPOLOGY_1_4, "repair_rate", "Repair rate (%)", figures / "repair_rate" / "all_repair_rate" / "fig_r3_repair_rate", args.show_ci, "all")
    draw(rows, BASELINE_RECAM + TOPOLOGY_2_2, "repair_rate", "Repair rate (%)", figures / "repair_rate" / "topology_2_2_repair_rate" / "topology_2_2_repair_rate", args.show_ci, "topology_2_2")
    draw(rows, BASELINE_RECAM + TOPOLOGY_1_4, "repair_rate", "Repair rate (%)", figures / "repair_rate" / "topology_1_4_repair_rate" / "topology_1_4_repair_rate", args.show_ci, "topology_1_4")
    draw(rows, BASELINE_RECAM + POLICY_EARLY, "repair_rate", "Repair rate (%)", figures / "repair_rate" / "policy_early_repair_rate" / "policy_early_repair_rate", args.show_ci, "policy_early")
    draw(rows, BASELINE_RECAM + POLICY_GLOBAL, "repair_rate", "Repair rate (%)", figures / "repair_rate" / "policy_global_repair_rate" / "policy_global_repair_rate", args.show_ci, "policy_global")
    print(f"Wrote repair/failure figures to {figures}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
