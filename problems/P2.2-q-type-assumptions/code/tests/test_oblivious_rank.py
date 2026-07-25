"""Known-answer and exhaustive tests for the AGMOS/RO-AGM rank barrier."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

CODE_DIR = Path(__file__).resolve().parents[1]
if str(CODE_DIR) not in sys.path:
    sys.path.insert(0, str(CODE_DIR))

from oblivious_rank import (  # noqa: E402
    certify_oblivious_rank,
    evaluate_rows,
    normalize_solver_answer_columns,
    required_sample_rank,
    sample_coefficient_rank,
    toy_agmos_solver_response,
    trace_rank,
)
from relation_rank import toy_perfect_solver_response  # noqa: E402


class ObliviousRankTests(unittest.TestCase):
    def test_prior_solver_answers_are_substituted_without_new_debt(self) -> None:
        modulus = 101
        base = [1, 17, 29, 41]
        answers = [
            [3, 5, 7, 11],
            [13, 17, 19, 23],
        ]
        rows_with_answers = [
            [2, 3, 5, 7, 11, 13],
            [17, 19, 23, 29, 31, 37],
            [41, 43, 47, 53, 59, 61],
        ]
        normalized = normalize_solver_answer_columns(
            rows_with_answers,
            len(base),
            answers,
            modulus,
        )
        answer_exponents = evaluate_rows(answers, base, modulus)
        direct = evaluate_rows(
            rows_with_answers,
            [*base, *answer_exponents],
            modulus,
        )
        self.assertEqual(evaluate_rows(normalized, base, modulus), direct)

    def test_sample_rank_floor_is_sharp_for_full_row_rank(self) -> None:
        modulus = 101
        q = 5
        n = 1
        identity = [
            [int(row == column) for column in range(q + 1)]
            for row in range(q + 1)
        ]
        self.assertEqual(trace_rank(identity, modulus), q + 1)
        self.assertEqual(required_sample_rank(q, n), q - n)
        self.assertEqual(sample_coefficient_rank(identity, n + 1, modulus), q - n)

        too_narrow = [row[:-1] for row in identity]
        self.assertLessEqual(trace_rank(too_narrow, modulus), q)
        self.assertEqual(
            sample_coefficient_rank(too_narrow, n + 1, modulus),
            q - n - 1,
        )

    def test_full_rank_is_exact_boundary_of_root_list_certificate(self) -> None:
        modulus = 101
        q = 4
        identity = [
            [int(row == column) for column in range(q + 1)]
            for row in range(q + 1)
        ]
        full = certify_oblivious_rank(identity, initial_width=2, modulus=modulus)
        self.assertFalse(full.root_list_available)
        self.assertEqual(full.trace_rank, q + 1)

        deficient = certify_oblivious_rank(
            [row[:-1] for row in identity],
            initial_width=2,
            modulus=modulus,
        )
        self.assertTrue(deficient.root_list_available)
        self.assertEqual(deficient.trace_rank, q)
        self.assertLessEqual(len(deficient.toy_root_list or ()), q)

    def test_redundant_sample_columns_cannot_cross_the_rank_floor(self) -> None:
        modulus = 2
        for q in range(1, 3):
            row_count = q + 1
            sample_width = q + 1
            for nonbase_count in range(q):
                initial_width = nonbase_count + 1
                initial_entries = row_count * initial_width
                sample_entries = row_count * sample_width
                for initial_encoding in range(1 << initial_entries):
                    initial_rows = [
                        [
                            (
                                initial_encoding
                                >> (row * initial_width + column)
                            )
                            & 1
                            for column in range(initial_width)
                        ]
                        for row in range(row_count)
                    ]
                    for sample_encoding in range(1 << sample_entries):
                        sample_rows = [
                            [
                                (
                                    sample_encoding
                                    >> (row * sample_width + column)
                                )
                                & 1
                                for column in range(sample_width)
                            ]
                            for row in range(row_count)
                        ]
                        rows = [
                            [*initial_row, *sample_row]
                            for initial_row, sample_row in zip(
                                initial_rows,
                                sample_rows,
                                strict=True,
                            )
                        ]
                        if sample_coefficient_rank(
                            rows,
                            initial_width,
                            modulus,
                        ) < required_sample_rank(q, nonbase_count):
                            self.assertLessEqual(trace_rank(rows, modulus), q)

    def test_rank_deficient_simulator_matches_perfect_solver_exhaustively(self) -> None:
        for modulus in (2, 3, 5, 7):
            for q in range(1, 4):
                width = q
                for hidden in range(modulus):
                    for base_exponent in range(1, modulus):
                        basis = [
                            (index + 1) % modulus
                            for index in range(width)
                        ]
                        nonzero_coordinate = next(
                            index for index, value in enumerate(basis) if value
                        )
                        rows = []
                        for degree in range(q + 1):
                            row = [0] * width
                            target = (
                                base_exponent
                                * pow(hidden, degree, modulus)
                                % modulus
                            )
                            row[nonzero_coordinate] = (
                                target
                                * pow(basis[nonzero_coordinate], -1, modulus)
                                % modulus
                            )
                            rows.append(row)
                        query = evaluate_rows(rows, basis, modulus)
                        self.assertEqual(
                            toy_agmos_solver_response(rows, basis, modulus),
                            toy_perfect_solver_response(query, modulus),
                        )

    def test_malformed_rank_deficient_calls_return_bottom(self) -> None:
        modulus = 11
        rows = [
            [1, 0],
            [0, 1],
            [1, 1],
            [2, 1],
        ]
        basis = [1, 3]
        query = evaluate_rows(rows, basis, modulus)
        self.assertIsNone(toy_perfect_solver_response(query, modulus))
        self.assertIsNone(toy_agmos_solver_response(rows, basis, modulus))

    def test_invalid_column_layouts_are_rejected(self) -> None:
        with self.assertRaisesRegex(ValueError, "wrong width"):
            normalize_solver_answer_columns(
                [[1, 2, 3]],
                base_width=2,
                answer_representations=[[1]],
                modulus=7,
            )
        with self.assertRaisesRegex(ValueError, "outside"):
            sample_coefficient_rank([[1, 2]], initial_width=3, modulus=7)


if __name__ == "__main__":
    unittest.main()
