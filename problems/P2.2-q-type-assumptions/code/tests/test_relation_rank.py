"""Known-answer tests for the P2.2 relation-rank audit."""

from __future__ import annotations

import sys
import unittest
from itertools import product
from pathlib import Path

CODE_DIR = Path(__file__).resolve().parents[1]
if str(CODE_DIR) not in sys.path:
    sys.path.insert(0, str(CODE_DIR))

from audit_relation_rank import run_audit
from relation_rank import (
    AffineRelationTrace,
    affine_parametrization,
    moment_curve_annihilator,
    moment_curve_candidates_bruteforce,
    rank_mod,
    toy_cat_solver_response,
    toy_perfect_solver_response,
)


class RelationRankTests(unittest.TestCase):
    def test_modular_rank_known_matrix(self) -> None:
        self.assertEqual(rank_mod([[1, 2, 3], [2, 4, 6], [0, 1, 1]], 101), 2)

    def test_relation_generated_chain_preserves_dimension(self) -> None:
        trace = AffineRelationTrace(101)
        left = trace.add_raw_label("left")
        right = trace.add_raw_label("right")
        self.assertEqual(trace.dimension(), 2)
        for index in range(12):
            left = trace.add_generated_label(
                f"generated_{index}",
                {left: 1, right: index + 1},
            )
            self.assertEqual(trace.dimension(), 2)
        self.assertEqual(trace.maximum_prefix_dimension(), 2)

    def test_late_relation_does_not_erase_prefix_maximum(self) -> None:
        trace = AffineRelationTrace(101)
        first = trace.add_raw_label("first")
        second = trace.add_raw_label("second")
        self.assertEqual(trace.maximum_prefix_dimension(), 2)
        trace.add_relation({second: 1, first: -3})
        self.assertEqual(trace.dimension(), 1)
        self.assertEqual(trace.maximum_prefix_dimension(), 2)

    def test_affine_parametrization_satisfies_rows(self) -> None:
        particular, basis = affine_parametrization(
            3,
            [[1, 1, 0], [0, 1, -1]],
            [7, 0],
            101,
        )
        self.assertEqual(len(basis), 1)
        for row, target in zip([[1, 1, 0], [0, 1, -1]], [7, 0], strict=True):
            self.assertEqual(
                sum(value * coefficient for value, coefficient in zip(particular, row, strict=True))
                % 101,
                target,
            )
            self.assertEqual(
                sum(value * coefficient for value, coefficient in zip(basis[0], row, strict=True))
                % 101,
                0,
            )

    def test_inconsistent_relation_is_rejected(self) -> None:
        trace = AffineRelationTrace(101)
        label = trace.add_raw_label("label")
        trace.add_relation({label: 1}, 3)
        with self.assertRaisesRegex(ValueError, "inconsistent"):
            trace.add_relation({label: 1}, 4)

    def test_full_audit_certificate(self) -> None:
        certificate = run_audit(101, 8, 2208)
        self.assertEqual(certificate["initial_dimension"], 5)
        self.assertEqual(
            certificate["dimension_after_relation_generated_labels"],
            5,
        )
        self.assertEqual(certificate["final_affine_dimension"], 4)
        self.assertEqual(certificate["independent_control_dimension"], 10)
        self.assertTrue(certificate["hidden_exponent_in_root_list"])
        self.assertLessEqual(
            certificate["root_list_size"],
            certificate["power_ladder_degree"],
        )

    def test_moment_curve_annihilator_contains_hidden_exponent(self) -> None:
        modulus = 101
        hidden = 17
        scale = 9
        matrix = [
            [
                scale * pow(hidden, degree, modulus) % modulus,
                degree,
                degree * degree,
            ]
            for degree in range(8)
        ]
        annihilator = moment_curve_annihilator(matrix, modulus)
        for column in range(3):
            self.assertEqual(
                sum(
                    annihilator[row] * matrix[row][column]
                    for row in range(8)
                )
                % modulus,
                0,
            )
        candidates = moment_curve_candidates_bruteforce(matrix, modulus)
        self.assertIn(hidden, candidates)
        self.assertLessEqual(len(candidates), 7)

    def test_full_row_rank_has_no_annihilator(self) -> None:
        with self.assertRaisesRegex(ValueError, "full row rank"):
            moment_curve_annihilator(
                [[1, 0, 0], [0, 1, 0], [0, 0, 1]],
                101,
            )

    def test_zero_hidden_exponent_is_listed(self) -> None:
        scale = 9
        matrix = [
            [
                scale * pow(0, degree, 101) % 101,
                degree + 1,
            ]
            for degree in range(6)
        ]
        self.assertIn(0, moment_curve_candidates_bruteforce(matrix, 101))

    def test_composite_moduli_are_rejected(self) -> None:
        for composite in (4, 15, 341, 561):
            with self.subTest(composite=composite):
                with self.assertRaisesRegex(ValueError, "prime"):
                    rank_mod([[1]], composite)
                with self.assertRaisesRegex(ValueError, "prime"):
                    AffineRelationTrace(composite)

    def test_toy_cat_simulator_matches_perfect_solver_exhaustively(self) -> None:
        for modulus in (2, 3, 5, 7):
            for degree in range(1, 4):
                for query in product(range(modulus), repeat=degree + 1):
                    with self.subTest(
                        modulus=modulus,
                        degree=degree,
                        query=query,
                    ):
                        exact_trace = [[value] for value in query]
                        self.assertEqual(
                            toy_cat_solver_response(exact_trace, query, modulus),
                            toy_perfect_solver_response(query, modulus),
                        )

    def test_alternative_certificates_and_repeated_calls_are_stateless(self) -> None:
        modulus = 101
        hidden = 17
        base = 23
        degree = 5
        query = [
            base * pow(hidden, power, modulus) % modulus
            for power in range(degree + 1)
        ]
        exact_trace = [[value] for value in query]
        wider_trace = [
            [value, row + 1, (row + 1) * (row + 1) % modulus]
            for row, value in enumerate(query)
        ]
        expected = toy_perfect_solver_response(query, modulus)
        self.assertEqual(toy_cat_solver_response(exact_trace, query, modulus), expected)
        self.assertEqual(toy_cat_solver_response(wider_trace, query, modulus), expected)
        self.assertEqual(toy_cat_solver_response(wider_trace, query, modulus), expected)

    def test_malformed_query_returns_bottom_after_group_checks(self) -> None:
        modulus = 101
        query = [9, 18, 37, 72]
        exact_trace = [[value] for value in query]
        self.assertIsNone(toy_perfect_solver_response(query, modulus))
        self.assertIsNone(toy_cat_solver_response(exact_trace, query, modulus))


if __name__ == "__main__":
    unittest.main()
