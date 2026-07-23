from __future__ import annotations

import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_galois_schur_denominator import (
    maximum_fixed_denominator_agreement_mod_prime,
    projective_denominator_rank_bound,
    schur_power_capacity,
    uniform_piecewise_schur_bound,
    weighted_subset_obstruction_resultant,
)

X_FEATURE = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
Y_FEATURE = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
FEATURES = (X_FEATURE, Y_FEATURE)
DENOMINATOR = tuple(1 + value for value in X_FEATURE)


def test_schur_power_capacity() -> None:
    assert schur_power_capacity(1, 100) == 1
    assert schur_power_capacity(3, 1) == 3
    assert schur_power_capacity(3, 4) == 15


def test_projective_denominator_orbit_bound() -> None:
    assert projective_denominator_rank_bound(11, 5, 1) == 5
    assert projective_denominator_rank_bound(11, 11, 1) == 11
    assert projective_denominator_rank_bound(11, 11, 5) == 3
    assert uniform_piecewise_schur_bound(11, 3, 1) == 4
    assert uniform_piecewise_schur_bound(11, 1, 5) == 3


def test_fixed_denominator_exception_is_real() -> None:
    assert maximum_fixed_denominator_agreement_mod_prime(
        FEATURES, 1, DENOMINATOR, 23
    ) == (5, (0, 2, 3, 6, 7))


def test_fixed_denominator_nonexceptional_prime_meets_capacity() -> None:
    assert maximum_fixed_denominator_agreement_mod_prime(
        FEATURES, 1, DENOMINATOR, 353
    )[0] == 3


def test_weighted_subset_resultant_detects_exception() -> None:
    weighted, resultant = weighted_subset_obstruction_resultant(
        FEATURES, 1, DENOMINATOR, (0, 2, 3, 6, 7)
    )
    assert weighted == (31, 0, 420, -91, 0, 0, -360, 0, 0, 0, 0)
    assert sum(weighted) == 0
    assert abs(resultant).bit_length() == 91
    assert resultant % 23 == 0
    assert resultant % 353 != 0


def test_fixed_denominator_must_belong_to_the_rational_code() -> None:
    outside_code = tuple(range(1, 12))
    with pytest.raises(ValueError, match="must belong"):
        maximum_fixed_denominator_agreement_mod_prime(
            FEATURES, 1, outside_code, 353
        )
