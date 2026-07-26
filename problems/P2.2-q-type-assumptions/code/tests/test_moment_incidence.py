"""Exact small-field checks for the A011 rank-or-rarity incidence lemma."""

from __future__ import annotations

import sys
import unittest
from fractions import Fraction
from itertools import product
from pathlib import Path

CODE_DIR = Path(__file__).resolve().parents[1]
if str(CODE_DIR) not in sys.path:
    sys.path.insert(0, str(CODE_DIR))

from oblivious_rank import (  # noqa: E402
    adaptive_full_rank_error_bound,
    affine_image_points,
    moment_curve_affine_section_bound,
    moment_curve_incidence_bound,
    moment_curve_incidence_fraction,
    moment_curve_leakage_incidence_bound,
    moment_curve_points,
    moment_curve_refined_incidence_bound,
    offset_in_sample_image,
    sample_coefficient_rank,
)


class MomentIncidenceTests(unittest.TestCase):
    def test_full_space_attains_the_cardinality_bound(self) -> None:
        for modulus in (2, 3, 5, 7):
            identity = [
                [int(row == column) for column in range(3)]
                for row in range(3)
            ]
            self.assertEqual(
                moment_curve_incidence_fraction([0, 0, 0], identity, modulus),
                Fraction(modulus - 1, modulus**2),
            )
            self.assertEqual(
                moment_curve_incidence_bound(3, modulus),
                Fraction(modulus - 1, modulus**2),
            )
            self.assertEqual(
                len(moment_curve_points(2, modulus)),
                modulus * (modulus - 1),
            )

    def test_one_dimensional_moment_line_is_frequently_valid(self) -> None:
        for modulus in (2, 3, 5, 7):
            hidden = 1 % modulus
            rows = [
                [pow(hidden, degree, modulus)]
                for degree in range(3)
            ]
            self.assertEqual(
                moment_curve_incidence_fraction([0, 0, 0], rows, modulus),
                Fraction(modulus - 1, modulus),
            )

    def test_every_small_affine_image_obeys_the_incidence_bound(self) -> None:
        for modulus in (2, 3):
            row_count = 3
            sample_width = 2
            for entries in product(
                range(modulus),
                repeat=row_count * sample_width,
            ):
                rows = [
                    [
                        entries[row * sample_width + column]
                        for column in range(sample_width)
                    ]
                    for row in range(row_count)
                ]
                sample_rank = sample_coefficient_rank(
                    rows,
                    initial_width=0,
                    modulus=modulus,
                )
                bound = moment_curve_incidence_bound(sample_rank, modulus)
                linear_image = affine_image_points(
                    [0] * row_count,
                    rows,
                    modulus,
                )
                valid = moment_curve_points(row_count - 1, modulus)
                for offset in product(range(modulus), repeat=row_count):
                    fraction = moment_curve_incidence_fraction(
                        offset,
                        rows,
                        modulus,
                    )
                    self.assertLessEqual(fraction, bound)
                    self.assertLessEqual(
                        fraction,
                        moment_curve_refined_incidence_bound(
                            offset,
                            rows,
                            modulus,
                        ),
                    )
                    affine_image = affine_image_points(offset, rows, modulus)
                    self.assertLessEqual(
                        len(affine_image & valid),
                        moment_curve_affine_section_bound(
                            offset,
                            rows,
                            modulus,
                        ),
                    )
                    self.assertEqual(
                        offset_in_sample_image(offset, rows, modulus),
                        tuple(offset) in linear_image,
                    )

    def test_exact_linear_and_nonlinear_sections(self) -> None:
        modulus = 5
        ladder_degree = 3

        moment_zero = [1, 0, 0, 0]
        moment_one = [1, 1, 1, 1]
        linear_rows = [
            [moment_zero[row], moment_one[row]]
            for row in range(ladder_degree + 1)
        ]
        self.assertEqual(
            moment_curve_affine_section_bound(
                [0] * (ladder_degree + 1),
                linear_rows,
                modulus,
            ),
            2 * (modulus - 1),
        )
        self.assertEqual(
            moment_curve_incidence_fraction(
                [0] * (ladder_degree + 1),
                linear_rows,
                modulus,
            ),
            Fraction(2 * (modulus - 1), modulus**2),
        )

        affine_direction = [
            [(moment_one[row] - moment_zero[row]) % modulus]
            for row in range(ladder_degree + 1)
        ]
        self.assertEqual(
            moment_curve_affine_section_bound(
                moment_zero,
                affine_direction,
                modulus,
            ),
            2,
        )
        self.assertEqual(
            moment_curve_incidence_fraction(
                moment_zero,
                affine_direction,
                modulus,
            ),
            Fraction(2, modulus),
        )

        affine_hyperplane_rows = [
            [int(row == column + 1) for column in range(ladder_degree)]
            for row in range(ladder_degree + 1)
        ]
        self.assertEqual(
            moment_curve_affine_section_bound(
                moment_zero,
                affine_hyperplane_rows,
                modulus,
            ),
            modulus,
        )
        self.assertEqual(
            moment_curve_incidence_fraction(
                moment_zero,
                affine_hyperplane_rows,
                modulus,
            ),
            Fraction(1, modulus ** (ladder_degree - 1)),
        )

    def test_every_degree_three_two_sample_section(self) -> None:
        for modulus in (2, 3):
            ladder_degree = 3
            row_count = ladder_degree + 1
            sample_width = 2
            valid = moment_curve_points(ladder_degree, modulus)
            for entries in product(
                range(modulus),
                repeat=row_count * sample_width,
            ):
                rows = [
                    [
                        entries[row * sample_width + column]
                        for column in range(sample_width)
                    ]
                    for row in range(row_count)
                ]
                for offset in product(range(modulus), repeat=row_count):
                    affine_image = affine_image_points(offset, rows, modulus)
                    self.assertLessEqual(
                        len(affine_image & valid),
                        moment_curve_affine_section_bound(
                            offset,
                            rows,
                            modulus,
                        ),
                    )

    def test_conditional_leakage_and_adaptive_union_bound(self) -> None:
        modulus = 5
        offset = [1, 0, 0, 0]
        direction = [[0], [1], [1], [1]]
        self.assertEqual(
            moment_curve_leakage_incidence_bound(
                offset,
                direction,
                modulus,
                leakage_factor=2,
            ),
            Fraction(4, 5),
        )

        self.assertEqual(
            adaptive_full_rank_error_bound(
                ladder_degree=5,
                initial_nonbase_count=3,
                call_bound=10,
                modulus=101,
            ),
            Fraction(2000, 10201),
        )
        self.assertEqual(
            adaptive_full_rank_error_bound(
                ladder_degree=4,
                initial_nonbase_count=3,
                call_bound=1,
                modulus=101,
            ),
            Fraction(100, 101),
        )


if __name__ == "__main__":
    unittest.main()
