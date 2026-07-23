from __future__ import annotations

import sys
from pathlib import Path

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_piecewise_polynomial_character import (
    agreement_profile_mod_prime,
    piecewise_monomial_capacity,
    subset_degree_obstruction_resultant,
)

X_FEATURE = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
Y_FEATURE = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
FEATURES = (X_FEATURE, Y_FEATURE)


def test_piecewise_capacity() -> None:
    assert piecewise_monomial_capacity(2, 0, 11) == 11
    assert piecewise_monomial_capacity(2, 1, 4) == 12
    assert piecewise_monomial_capacity(2, 2, 2) == 12


def test_nonexceptional_agreement_profile_is_monomial_count() -> None:
    assert agreement_profile_mod_prime(FEATURES, 3, 331) == (1, 3, 6, 10)


def test_exceptional_agreement_profile_can_exceed_count() -> None:
    assert agreement_profile_mod_prime(FEATURES, 3, 23) == (1, 4, 8, 11)


def test_oversized_branch_has_exceptional_resultant() -> None:
    annihilator, resultant = subset_degree_obstruction_resultant(
        FEATURES, 1, (0, 1, 4, 5)
    )
    assert sum(annihilator) == 0
    assert abs(resultant).bit_length() == 74
    assert resultant % 23 == 0
    assert resultant % 331 != 0
