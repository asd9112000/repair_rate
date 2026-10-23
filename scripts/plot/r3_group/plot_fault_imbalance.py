#!/usr/bin/env python3
"""Plot pooled repair rate versus rank-quintile fault imbalance."""

from __future__ import annotations

import argparse
import sys
from collections import defaultdict
from pathlib import Path

import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[3]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from scripts.plot.r3_group.common import (STYLE, add_legend, apply_r3_plot_style,
                                          make_single_panel_figure, make_two_panel_figure,
                                          panel_label, read_csv, reserve_dense_legend_space,
                                          save_three_formats)
from scripts.paper_style import style_axis

BASELINE_RECAM = ("local_no_sharing",)
TOPOLOGY_2_2 = ("directional_m1_local_first", "directional_m1_early",
                 "directional_m1_global", "pairwise_row_m1_local_first",
                 "pairwise_row_m1_early", "pairwise_row_m1_global")
TOPOLOGY_1_4 = ("two_pairwise_m1_local_first", "two_pairwise_m1_early", "two_pairwise_m1_pair_global", "single_hop_m1_local_first", "single_hop_m1_early", "single_hop_m1_global")
POLICY_EARLY = ("directional_m1_early", "two_pairwise_m1_early", "single_hop_m1_early")
POLICY_GLOBAL = ("directional_m1_global", "two_pairwise_m1_pair_global", "single_hop_m1_global")
SIXCASE_VIEWS = (
    ("all_fault_imbalance", ("g2x2_rc_early", "g2x2_rc_group", "g2x2_r_early", "g2x2_r_group", "l1x4_r_early", "l1x4_r_group")),
    ("g2x2_rc_fault_imbalance", ("g2x2_rc_early", "g2x2_rc_group")),
    ("g2x2_r_fault_imbalance", ("g2x2_r_early", "g2x2_r_group")),
    ("l1x4_r_fault_imbalance", ("l1x4_r_early", "l1x4_r_group")),
    ("policy_early_fault_imbalance", ("g2x2_rc_early", "g2x2_r_early", "l1x4_r_early")),
    ("policy_group_fault_imbalance", ("g2x2_rc_group", "g2x2_r_group", "l1x4_r_group")),
)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path)
    parser.add_argument("--policy-set", choices=("legacy", "sixcase_static"), default="legacy")
    parser.add_argument("--n-list", help="comma-separated N values when analysis root contains n<N>/ roots")
    return parser.parse_args()


def pooled(rows):
    sums = defaultdict(lambda: [0, 0])
    for row in rows:
        key = (int(row["RS"]), row["policy"], int(row["imbalance_bin"]))
        sums[key][0] += int(row["successes"])
        sums[key][1] += int(row["groups"])
    return {key: success / groups for key, (success, groups) in sums.items()}


def draw_curves(axis, rates, policies, rs):
    for policy in policies:
        selected = [(bin_id, rate) for (row_rs, row_policy, bin_id), rate in rates.items()
                    if row_rs == rs and row_policy == policy]
        if not selected:
            continue
        selected.sort()
        text, color, marker, line = STYLE[policy]
        axis.plot([item[0] for item in selected], [100.0 * item[1] for item in selected],
                  label=text, color=color, marker=marker, linestyle=line)


def style_imbalance_axis(axis, *, ylabel: bool, panel: str | None = None, rs: int | None = None):
    style_axis(axis, grid=True, grid_axis="y")
    axis.set_xlabel("Fault-imbalance rank quintile")
    if ylabel:
        axis.set_ylabel("Repair rate (%)")
    axis.set_xticks((1, 2, 3, 4, 5))
    if panel is not None and rs is not None:
        panel_label(axis, rs, panel)


def draw(rates, policies, output, comparison):
    fig, axes = make_two_panel_figure()
    if comparison == "all":
        reserve_dense_legend_space(fig)
    for axis, rs, label in zip(axes, (2, 3), ("(a)", "(b)")):
        draw_curves(axis, rates, policies, rs)
        style_imbalance_axis(axis, ylabel=(rs == 2), panel=label, rs=rs)
    add_legend(fig, axes[0], dense=(comparison == "all"))
    save_three_formats(fig, output.parent, output.name)
    for rs in (2, 3):
        panel_fig, panel_axis = make_single_panel_figure()
        if comparison == "all":
            reserve_dense_legend_space(panel_fig)
        draw_curves(panel_axis, rates, policies, rs)
        style_imbalance_axis(panel_axis, ylabel=True)
        add_legend(panel_fig, panel_axis, dense=(comparison == "all"))
        save_three_formats(panel_fig, output.parent, f"{output.name}_rs{rs}")


def _load_rows(root: Path, n_list: str | None) -> tuple[list[dict[str, str]], tuple[int, ...], Path]:
    if (root / "data" / "imbalance_summary.csv").is_file():
        rows = read_csv(root / "data" / "imbalance_summary.csv")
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
        summary = child / "data" / "imbalance_summary.csv"
        if not summary.is_file():
            raise RuntimeError(f"missing imbalance summary: {summary}")
        rows.extend(read_csv(summary))
        n_values.append(n)
    if not rows:
        raise RuntimeError(f"no analysis roots found below: {root}")
    return rows, tuple(sorted(set(n_values))), root


def _draw_sixcase_view(rates, n_values: tuple[int, ...], policies, output: Path) -> None:
    apply_r3_plot_style()
    figure, axes = plt.subplots(1, len(n_values), figsize=(7.10, 3.20), sharey=True, squeeze=False)
    axes_flat = list(axes[0])
    figure.subplots_adjust(left=0.10, right=0.98, bottom=0.38, top=0.92,
                           wspace=0.18 if len(n_values) > 1 else 0.0)
    for index, (axis, n) in enumerate(zip(axes_flat, n_values)):
        draw_curves(axis, rates, policies, n)
        style_imbalance_axis(axis, ylabel=(index == 0), panel=f"({chr(97 + index)})", rs=n)
    add_legend(figure, axes_flat[0], dense=True)
    save_three_formats(figure, output.parent, output.name)
    for n in n_values:
        panel_figure, panel_axis = make_single_panel_figure()
        reserve_dense_legend_space(panel_figure)
        draw_curves(panel_axis, rates, policies, n)
        style_imbalance_axis(panel_axis, ylabel=True)
        add_legend(panel_figure, panel_axis, dense=True)
        save_three_formats(panel_figure, output.parent, f"{output.name}_rs{n}")


def pooled_gains(rows):
    """Return pooled percentage-point gain over LOCAL for each rank quintile."""
    rates = pooled(rows)
    gains = {}
    for (rs, policy, bin_id), rate in rates.items():
        if policy == "local_no_sharing":
            continue
        local = rates.get((rs, "local_no_sharing", bin_id))
        if local is None:
            raise RuntimeError(f"missing LOCAL baseline for Rs={rs}, imbalance_bin={bin_id}")
        gains[(rs, policy, bin_id)] = 100.0 * (rate - local)
    return gains


def draw_gain_curves(axis, gains, policies, rs):
    for policy in policies:
        selected = [(bin_id, gain) for (row_rs, row_policy, bin_id), gain in gains.items()
                    if row_rs == rs and row_policy == policy]
        if not selected:
            continue
        selected.sort()
        text, color, marker, line = STYLE[policy]
        axis.plot([item[0] for item in selected], [item[1] for item in selected],
                  label=text, color=color, marker=marker, linestyle=line)
    axis.axhline(0.0, color="#777777", linewidth=1.0, linestyle=":", zorder=0)


def style_imbalance_gain_axis(axis, *, ylabel: bool, panel: str | None = None, rs: int | None = None):
    style_axis(axis, grid=True, grid_axis="y")
    axis.set_xlabel("Fault-imbalance rank quintile")
    if ylabel:
        axis.set_ylabel("Repair-rate gain vs LOCAL (pp)")
    axis.set_xticks((1, 2, 3, 4, 5))
    if panel is not None and rs is not None:
        panel_label(axis, rs, panel)


def _draw_sixcase_gain_view(gains, n_values: tuple[int, ...], policies, output: Path) -> None:
    apply_r3_plot_style()
    figure, axes = plt.subplots(1, len(n_values), figsize=(7.10, 3.20), sharey=True, squeeze=False)
    axes_flat = list(axes[0])
    figure.subplots_adjust(left=0.10, right=0.98, bottom=0.38, top=0.92,
                           wspace=0.18 if len(n_values) > 1 else 0.0)
    for index, (axis, n) in enumerate(zip(axes_flat, n_values)):
        draw_gain_curves(axis, gains, policies, n)
        style_imbalance_gain_axis(axis, ylabel=(index == 0), panel=f"({chr(97 + index)})", rs=n)
    add_legend(figure, axes_flat[0], dense=True)
    save_three_formats(figure, output.parent, output.name)
    for n in n_values:
        panel_figure, panel_axis = make_single_panel_figure()
        reserve_dense_legend_space(panel_figure)
        draw_gain_curves(panel_axis, gains, policies, n)
        style_imbalance_gain_axis(panel_axis, ylabel=True)
        add_legend(panel_figure, panel_axis, dense=True)
        save_three_formats(panel_figure, output.parent, f"{output.name}_rs{n}")


def main() -> int:
    args = parse_args()
    root = args.analysis_root.resolve()
    if args.policy_set == "sixcase_static":
        rows, n_values, figure_root = _load_rows(root, args.n_list)
        rates = pooled(rows)
        gains = pooled_gains(rows)
        for view_name, policies in SIXCASE_VIEWS:
            _draw_sixcase_view(rates, n_values, BASELINE_RECAM + policies,
                               figure_root / "figures" / "fault_imbalance" / view_name / view_name)
            gain_view = view_name.replace("fault_imbalance", "fault_imbalance_gain")
            _draw_sixcase_gain_view(gains, n_values, policies,
                                    figure_root / "figures" / "fault_imbalance_gain" / gain_view / gain_view)
        print(f"Wrote six-case fault-imbalance views to {figure_root / 'figures' / 'fault_imbalance'}")
        print(f"Wrote six-case fault-imbalance-gain views to {figure_root / 'figures' / 'fault_imbalance_gain'}")
        return 0

    rates = pooled(read_csv(root / "data" / "imbalance_summary.csv"))
    figures = root / "figures"
    draw(rates, BASELINE_RECAM + TOPOLOGY_2_2 + TOPOLOGY_1_4, figures / "imbalance" / "all_imbalance" / "fig_r3_imbalance", "all")
    draw(rates, BASELINE_RECAM + TOPOLOGY_2_2, figures / "imbalance" / "topology_2_2_imbalance" / "topology_2_2_imbalance", "topology_2_2")
    draw(rates, BASELINE_RECAM + TOPOLOGY_1_4, figures / "imbalance" / "topology_1_4_imbalance" / "topology_1_4_imbalance", "topology_1_4")
    draw(rates, BASELINE_RECAM + POLICY_EARLY, figures / "imbalance" / "policy_early_imbalance" / "policy_early_imbalance", "policy_early")
    draw(rates, BASELINE_RECAM + POLICY_GLOBAL, figures / "imbalance" / "policy_global_imbalance" / "policy_global_imbalance", "policy_global")
    print(f"Wrote fault-imbalance figures to {figures}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
