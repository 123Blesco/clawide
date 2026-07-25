"""
audit_relation_rank.py - Exact certificates for the P2.2 relation-rank model.

Sub-goal: P2.2 / SG-15 and SG-17
Inputs:   --prime <prime> --generated <int> --seed <int>
Outputs:  data/audit_relation_rank_<params>_<date>.json
Runtime:  under one second for the default and smoke fixtures
Validated against: code/tests/test_relation_rank.py
"""

from __future__ import annotations

import argparse
import json
import random
from datetime import date
from pathlib import Path

from relation_rank import (
    AffineRelationTrace,
    moment_curve_annihilator,
    moment_curve_candidates_bruteforce,
)


def run_audit(prime: int, generated: int, seed: int) -> dict[str, object]:
    rng = random.Random(seed)
    trace = AffineRelationTrace(prime)

    challenge = [trace.add_raw_label(f"challenge_{index}") for index in range(3)]
    native_seeds = [trace.add_raw_label(f"native_seed_{index}") for index in range(2)]
    initial_dimension = trace.dimension()

    previous = native_seeds[0]
    generated_indices: list[int] = []
    for index in range(generated):
        coefficient = rng.randrange(1, prime)
        previous = trace.add_generated_label(
            f"structured_{index}",
            {previous: 1, native_seeds[1]: coefficient},
        )
        generated_indices.append(previous)
    generated_dimension = trace.dimension()

    raw_late = trace.add_raw_label("late_raw")
    before_late_relation = trace.dimension()
    trace.add_relation(
        {
            raw_late: 1,
            native_seeds[0]: -1,
            native_seeds[1]: -1,
        }
    )
    after_late_relation = trace.dimension()

    trace.add_relation(
        {
            native_seeds[1]: 1,
            native_seeds[0]: -2,
        }
    )
    after_collision_relation = trace.dimension()

    independent = AffineRelationTrace(prime)
    for index in range(generated + 2):
        independent.add_raw_label(f"independent_{index}")

    particular, basis = trace.parametrization()

    hidden_exponent = 17 % prime
    ladder_scale = 9 % prime
    ladder_degree = 7
    power_column = [
        ladder_scale * pow(hidden_exponent, degree, prime) % prime
        for degree in range(ladder_degree + 1)
    ]
    power_matrix = [
        [value, rng.randrange(prime), rng.randrange(prime)]
        for value in power_column
    ]
    annihilator = moment_curve_annihilator(power_matrix, prime)
    root_candidates = moment_curve_candidates_bruteforce(power_matrix, prime)

    certificate = {
        "prime": prime,
        "seed": seed,
        "challenge_labels": len(challenge),
        "native_seed_labels": len(native_seeds),
        "generated_labels": len(generated_indices),
        "initial_dimension": initial_dimension,
        "dimension_after_relation_generated_labels": generated_dimension,
        "dimension_before_late_relation": before_late_relation,
        "dimension_after_late_relation": after_late_relation,
        "dimension_after_collision_relation": after_collision_relation,
        "maximum_prefix_dimension": trace.maximum_prefix_dimension(),
        "final_variable_count": trace.variable_count,
        "final_relation_count": len(trace.coefficient_rows),
        "final_affine_dimension": len(basis),
        "independent_control_dimension": independent.dimension(),
        "particular_solution_satisfies_relations": trace.evaluate_relations(particular),
        "power_ladder_degree": ladder_degree,
        "power_ladder_rows": ladder_degree + 1,
        "power_ladder_columns": len(power_matrix[0]),
        "annihilator_is_nonzero": any(annihilator),
        "annihilator_kills_matrix": all(
            sum(
                annihilator[row] * power_matrix[row][column]
                for row in range(ladder_degree + 1)
            )
            % prime
            == 0
            for column in range(len(power_matrix[0]))
        ),
        "hidden_exponent_in_root_list": hidden_exponent in root_candidates,
        "root_list_size": len(root_candidates),
    }
    expected = {
        "initial_dimension": 5,
        "dimension_after_relation_generated_labels": 5,
        "dimension_before_late_relation": 6,
        "dimension_after_late_relation": 5,
        "dimension_after_collision_relation": 4,
        "final_affine_dimension": 4,
        "independent_control_dimension": generated + 2,
        "particular_solution_satisfies_relations": True,
        "annihilator_is_nonzero": True,
        "annihilator_kills_matrix": True,
        "hidden_exponent_in_root_list": True,
    }
    for key, value in expected.items():
        if certificate[key] != value:
            raise AssertionError(
                f"relation-rank certificate mismatch for {key}: "
                f"{certificate[key]} != {value}"
            )
    if certificate["root_list_size"] > ladder_degree:
        raise AssertionError("power-ladder root list exceeds polynomial degree")
    return certificate


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--prime", type=int, default=101)
    parser.add_argument("--generated", type=int, default=24)
    parser.add_argument("--seed", type=int, default=2208)
    parser.add_argument("--smoke", action="store_true")
    parser.add_argument("--output", type=Path)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    generated = min(args.generated, 6) if args.smoke else args.generated
    certificate = run_audit(args.prime, generated, args.seed)
    output = args.output
    if output is None:
        project = Path(__file__).resolve().parents[1]
        output = (
            project
            / "data"
            / (
                f"audit_relation_rank_p{args.prime}_g{generated}_s{args.seed}_"
                f"{date.today():%Y%m%d}.json"
            )
        )
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(
        json.dumps(certificate, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print(output)
    print(json.dumps(certificate, sort_keys=True))


if __name__ == "__main__":
    main()
