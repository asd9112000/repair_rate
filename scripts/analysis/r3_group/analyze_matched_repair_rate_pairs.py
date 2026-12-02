#!/usr/bin/env python3
"""Derive signed six-case matched repair-rate differences from summaries only."""

from __future__ import annotations

import argparse
import csv
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from scripts.analysis.r3_group.common import (
    POLICIES, SIXCASE_MATCHED_REPAIR_RATE_PAIRS, ensure_output_layout, write_csv,
)

POINT_FIELDS = ("RS", "CS", "F_GROUP", "seed", "corpus_id")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--analysis-root", required=True, type=Path,
                        help="Per-N sixcase_static derived-data root")
    return parser.parse_args()


def main() -> int:
    output_root = parse_args().analysis_root.resolve()
    summary_path = output_root / "data" / "repair_rate_summary.csv"
    if not summary_path.is_file():
        raise RuntimeError(f"missing repair-rate summary: {summary_path}")
    ensure_output_layout(output_root)
    with summary_path.open(newline="", encoding="utf-8") as source:
        summary_rows = list(csv.DictReader(source))

    by_point: dict[tuple[str, ...], dict[str, dict[str, str]]] = defaultdict(dict)
    for row in summary_rows:
        point = tuple(row[field] for field in POINT_FIELDS)
        if row["policy"] in by_point[point]:
            raise RuntimeError(f"duplicate policy {row['policy']} at point {point}")
        by_point[point][row["policy"]] = row

    rows: list[dict[str, object]] = []
    for point in sorted(by_point, key=lambda key: (int(key[0]), int(key[1]), int(key[2]), int(key[3]), key[4])):
        policies = by_point[point]
        for pair_id, pair_class, left_policy, right_policy, expression in SIXCASE_MATCHED_REPAIR_RATE_PAIRS:
            missing = [policy for policy in (left_policy, right_policy) if policy not in policies]
            if missing:
                raise RuntimeError(f"missing matched policy {missing} at point {point}")
            left, right = policies[left_policy], policies[right_policy]
            if left["groups"] != right["groups"] or left["dataset_class"] != right["dataset_class"]:
                raise RuntimeError(f"incompatible matched summaries for {pair_id} at point {point}")
            delta = float(left["repair_rate"]) - float(right["repair_rate"])
            rows.append({
                "dataset_class": left["dataset_class"], "RS": left["RS"], "CS": left["CS"],
                "F_GROUP": left["F_GROUP"], "seed": left["seed"], "corpus_id": left["corpus_id"],
                "pair_id": pair_id, "pair_class": pair_class, "delta_expression": expression,
                "left_policy": left_policy, "left_policy_label": POLICIES[left_policy]["label"],
                "right_policy": right_policy, "right_policy_label": POLICIES[right_policy]["label"],
                "groups": left["groups"], "left_successes": left["successes"],
                "right_successes": right["successes"], "left_repair_rate": left["repair_rate"],
                "right_repair_rate": right["repair_rate"], "delta_repair_rate": delta,
                "delta_repair_rate_percentage_points": 100.0 * delta,
                "comparison_scope": "MATCHED_SIXCASE_GROUP_ONLY",
            })

    fields = [
        "dataset_class", "RS", "CS", "F_GROUP", "seed", "corpus_id", "pair_id", "pair_class",
        "delta_expression", "left_policy", "left_policy_label", "right_policy", "right_policy_label",
        "groups", "left_successes", "right_successes", "left_repair_rate", "right_repair_rate",
        "delta_repair_rate", "delta_repair_rate_percentage_points", "comparison_scope",
    ]
    write_csv(output_root / "data" / "matched_repair_rate_deltas.csv", rows, fields)
    write_csv(output_root / "tables" / "matched_repair_rate_delta_table.csv", rows, fields)
    print(f"Wrote {len(rows)} matched repair-rate deltas to {output_root}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

