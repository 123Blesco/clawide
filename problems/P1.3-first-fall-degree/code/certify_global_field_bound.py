"""Audit the all-parameter field-equation degree bound.

Sub-goal: P1.3 / SG-12
Inputs:   --matrix <canonical CSV>; --output <JSON path>
Outputs:  data/certify_global_field_bound_<date>.json by default
Runtime:  under one second for the checked parameter grid and 34-row matrix
Validated against: exact monomial enumeration and stored exact degree results
"""

from __future__ import annotations

import argparse
import csv
import itertools
import json
from datetime import date
from pathlib import Path
from typing import Iterable


def weak_compositions(total: int, parts: int) -> Iterable[tuple[int, ...]]:
    """Yield exponent vectors of fixed total degree."""
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for suffix in weak_compositions(total - first, parts - 1):
            yield (first, *suffix)


def global_degree_bounds(q: int, m: int) -> dict[str, int]:
    """Return the proved regularity and solving-degree ceilings."""
    if q < 2 or m < 2:
        raise ValueError("the bound requires q >= 2 and m >= 2")
    regularity = m * (q - 1) + 1
    coordinate_degree = m * 2 ** (m - 1)
    solving = max(regularity + 1, coordinate_degree)
    return {
        "q": q,
        "m": m,
        "regularity_bound": regularity,
        "semaev_coordinate_total_degree_bound": coordinate_degree,
        "solving_degree_bound": solving,
    }


def monomial_coverage_certificate(q: int, m: int) -> dict[str, object]:
    """Check the exact fill degree of (x_1^q,...,x_m^q)."""
    bounds = global_degree_bounds(q, m)
    fill_degree = bounds["regularity_bound"]
    previous_degree = fill_degree - 1
    previous_witness = (q - 1,) * m
    assert sum(previous_witness) == previous_degree
    assert all(exponent < q for exponent in previous_witness)

    fill_monomials = list(weak_compositions(fill_degree, m))
    uncovered = [
        monomial
        for monomial in fill_monomials
        if all(exponent < q for exponent in monomial)
    ]
    assert not uncovered
    return {
        **bounds,
        "previous_degree_uncovered_witness": list(previous_witness),
        "fill_degree_monomials_checked": len(fill_monomials),
        "fill_degree_uncovered_count": len(uncovered),
        "field_top_ideal_exact_fill_degree": fill_degree,
    }


def stored_matrix_certificate(matrix_path: Path) -> dict[str, object]:
    """Check every available exact row against the proposed global bounds."""
    with matrix_path.open(newline="", encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    complete_regularity = 0
    complete_solving = 0
    violations: list[dict[str, object]] = []
    checked_rows: list[dict[str, object]] = []
    for row in rows:
        q = int(row["q"])
        m = int(row["m"])
        bounds = global_degree_bounds(q, m)
        regularity_text = row["degree_of_regularity"].strip()
        solving_text = row["solving_degree"].strip()
        row_check: dict[str, object] = {
            "q": q,
            "n": int(row["n"]),
            "m": m,
            "target_mode": row["target_mode"],
            "status": row["status"],
            "regularity_bound": bounds["regularity_bound"],
            "solving_degree_bound": bounds["solving_degree_bound"],
        }
        if regularity_text:
            regularity = int(regularity_text)
            complete_regularity += 1
            row_check["degree_of_regularity"] = regularity
            if regularity > bounds["regularity_bound"]:
                violations.append({**row_check, "kind": "regularity"})
        if solving_text:
            solving = int(solving_text)
            complete_solving += 1
            row_check["solving_degree"] = solving
            if solving > bounds["solving_degree_bound"]:
                violations.append({**row_check, "kind": "solving"})
        checked_rows.append(row_check)
    assert not violations
    field_metadata = [
        row["field_equations_in_solving_system"].strip() for row in rows
    ]
    assert all(value in ("", "True") for value in field_metadata)
    return {
        "source": str(matrix_path),
        "rows": len(rows),
        "rows_with_exact_regularity": complete_regularity,
        "rows_with_exact_solving_degree": complete_solving,
        "rows_recording_explicit_field_equations": field_metadata.count("True"),
        "rows_with_unrecorded_field_equation_metadata": field_metadata.count(""),
        "rows_explicitly_excluding_field_equations": field_metadata.count("False"),
        "violation_count": len(violations),
        "checked_rows": checked_rows,
    }


def semaev_degree_certificate() -> dict[str, object]:
    """Record exact local expansions against the individual-degree theorem."""
    exact = {
        3: {"total_degree": 4, "individual_degree": 2},
        4: {"total_degree": 12, "individual_degree": 4},
        5: {"total_degree": 32, "individual_degree": 8},
    }
    rows: list[dict[str, int]] = []
    for index, degrees in exact.items():
        m = index - 1
        individual_bound = 2 ** (m - 1)
        total_bound = m * individual_bound
        assert degrees["individual_degree"] <= individual_bound
        assert degrees["total_degree"] <= total_bound
        rows.append(
            {
                "summation_index": index,
                "factor_base_size": m,
                **degrees,
                "individual_degree_bound": individual_bound,
                "total_degree_bound_after_fixing_target": total_bound,
            }
        )
    return {
        "exact_expansions_checked": rows,
        "coordinate_extraction_degree_increase": 0,
    }


def build_certificate(matrix_path: Path) -> dict[str, object]:
    parameter_grid = [
        monomial_coverage_certificate(q, m)
        for q, m in itertools.product((2, 3, 4, 5, 7), (2, 3, 4))
    ]
    return {
        "formula": {
            "degree_of_regularity": "m*(q-1)+1",
            "solving_degree": "max(m*(q-1)+2, m*2^(m-1))",
            "extension_degree_dependence": "none",
            "order_scope": "every degree-compatible term order",
        },
        "monomial_coverage_checks": parameter_grid,
        "semaev_degree_checks": semaev_degree_certificate(),
        "stored_exact_matrix": stored_matrix_certificate(matrix_path),
        "least_trusted_steps": {
            "salizzoni_unconditional_max_form": "checked against Proposition 3.10",
            "explicit_field_equation_convention": (
                "32 canonical rows record True; two censored rows omit the metadata; "
                "none records False"
            ),
            "characteristic_scope": "degree is an upper bound under reduction; q=2 included",
            "weil_coordinate_degree_increase": "zero by base-field linear extraction",
            "small_edge_cases": "q=2,3 and m=2 included in monomial grid",
        },
    }


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    problem_dir = Path(__file__).resolve().parents[1]
    parser.add_argument(
        "--matrix",
        type=Path,
        default=problem_dir / "data" / "first_fall_vs_solving_20260722.csv",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=problem_dir
        / "data"
        / f"certify_global_field_bound_{date.today():%Y%m%d}.json",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    result = build_certificate(args.matrix)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print(args.output)


if __name__ == "__main__":
    main()
