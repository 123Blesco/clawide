from __future__ import annotations

import sys
from math import comb
from pathlib import Path

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_polynomial_feature_algebra import (
    distinct_joint_feature_count,
    evaluation_hilbert_profile,
    minimum_character_degree_mod_prime,
    minimum_dimension_degree,
    total_degree_exponents,
    unital_degree_obstruction_resultant,
)

X_FEATURE = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
Y_FEATURE = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
FEATURES = (X_FEATURE, Y_FEATURE)


def test_total_degree_monomial_count() -> None:
    for variable_count in range(1, 5):
        for degree in range(6):
            assert len(
                total_degree_exponents(variable_count, degree)
            ) == comb(variable_count + degree, degree)


def test_joint_feature_algebra_and_hilbert_profile() -> None:
    assert distinct_joint_feature_count(FEATURES) == 11
    assert evaluation_hilbert_profile(FEATURES, 4) == (1, 3, 6, 10, 11)
    assert minimum_dimension_degree(2, 11) == 4


def test_degree_three_exceptional_resultant() -> None:
    rank, annihilator, resultant = unital_degree_obstruction_resultant(
        FEATURES, 3
    )
    assert rank == 10
    assert sum(annihilator) == 0
    assert sum(value != 0 for value in annihilator) == 10
    assert abs(resultant).bit_length() == 204
    assert resultant % 23 == 0


def test_exceptional_character_degree_drop() -> None:
    assert minimum_character_degree_mod_prime(FEATURES, 23, 4) == 3
    assert minimum_character_degree_mod_prime(FEATURES, 67, 4) == 4
