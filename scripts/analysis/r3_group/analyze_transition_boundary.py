#!/usr/bin/env python3
"""Derive representative six-case F50 transition boundaries from repair-rate curves."""

from __future__ import annotations

import argparse
import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from scripts.analysis.r3_group.common import (
    POLICIES, SIXCASE_REPRESENTATIVE_POLICIES, ensure_output_layout, write_csv,
)

TARGET_REPAIR_RATE = 0.50


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path,
                        help="Per-N sixcase_static derived-data root")
    return parser.parse_args()


def estimate_f50(curve: list[tuple[int, float]]) -> tuple[float, str, int, int]:
    """Return F50 or an observed sweep-bound without extrapolating."""
    if not curve:
        raise ValueError("empty repair-rate curve")
    if curve[0][1] <= TARGET_REPAIR_RATE:
        return float(curve[0][0]), "LEFT_CENSORED_UPPER_BOUND", curve[0][0], curve[0][0]
    for (f_low, rate_low), (f_high, rate_high) in zip(curve, curve[1:]):
        if rate_low == TARGET_REPAIR_RATE:
            return float(f_low), "OBSERVED_EXACT", f_low, f_low
        if rate_low > TARGET_REPAIR_RATE >= rate_high:
            if rate_high == TARGET_REPAIR_RATE:
                return float(f_high), "OBSERVED_EXACT", f_high, f_high
            fraction = (rate_low - TARGET_REPAIR_RATE) / (rate_low - rate_high)
            return f_low + fraction * (f_high - f_low), "LINEAR_INTERPOLATED", f_low, f_high
    if curve[-1][1] > TARGET_REPAIR_RATE:
        return float(curve[-1][0]), "RIGHT_CENSORED_LOWER_BOUND", curve[-1][0], curve[-1][0]
    raise ValueError("repair-rate curve has no identifiable F50 boundary")


def main() -> int:
    output_root = parse_args().analysis_root.resolve()
    summary_path = output_root / "data" / "repair_rate_summary.csv"
    if not summary_path.is_file():
        raise RuntimeError(f"missing repair-rate summary: {summary_path}")
    ensure_output_layout(output_root)
    with summary_path.open(newline="", encoding="utf-8") as source:
        rows = list(csv.DictReader(source))

    output_rows: list[dict[str, object]] = []
    for policy in SIXCASE_REPRESENTATIVE_POLICIES:
        selected = sorted((row for row in rows if row["policy"] == policy),
                          key=lambda row: int(row["F_GROUP"]))
        if not selected:
            raise RuntimeError(f"missing representative policy: {policy}")
        first = selected[0]
        if any(row["RS"] != first["RS"] or row["CS"] != first["CS"] for row in selected):
            raise RuntimeError(f"mixed N values in per-N summary for {policy}")
        curve = [(int(row["F_GROUP"]), float(row["repair_rate"])) for row in selected]
        f50, status, f_low, f_high = estimate_f50(curve)
        output_rows.append({
            "dataset_class": first["dataset_class"], "RS": first["RS"], "CS": first["CS"],
            "policy": policy, "policy_label": POLICIES[policy]["label"],
            "groups": first["groups"], "curve_points": len(curve),
            "f50_repair_rate_target": TARGET_REPAIR_RATE, "f50_fault_count": f50,
            "f50_status": status, "crossing_f_group_low": f_low,
            "crossing_f_group_high": f_high, "sweep_f_group_min": curve[0][0],
            "sweep_f_group_max": curve[-1][0],
            "interpretation": (
                "interpolated between adjacent sampled repair-rate points"
                if status == "LINEAR_INTERPOLATED"
                else ("exact sampled 50-percent repair-rate point"
                      if status == "OBSERVED_EXACT"
                      else "right-censored lower bound; F50 is beyond the sampled sweep")),
            "comparison_scope": "REPRESENTATIVE_SIXCASE_GROUP_ONLY",
        })

    fields = [
        "dataset_class", "RS", "CS", "policy", "policy_label", "groups", "curve_points",
        "f50_repair_rate_target", "f50_fault_count", "f50_status", "crossing_f_group_low",
        "crossing_f_group_high", "sweep_f_group_min", "sweep_f_group_max", "interpretation",
        "comparison_scope",
    ]
    write_csv(output_root / "data" / "transition_boundary_summary.csv", output_rows, fields)
    write_csv(output_root / "tables" / "transition_boundary_table.csv", output_rows, fields)
    print(f"Wrote {len(output_rows)} representative F50 boundaries to {output_root}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

