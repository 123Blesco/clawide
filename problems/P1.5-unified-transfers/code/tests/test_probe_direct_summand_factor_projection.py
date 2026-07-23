from __future__ import annotations

import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_direct_summand_factor_projection import (
    cyclic_retraction_exponents,
    direct_summand_projection_certificate,
    multi_coset_binary_fixture,
    project_finite_field_value,
    retraction_exponent,
)


def test_retraction_exponent_is_identity_on_order_11_subgroup() -> None:
    exponent = retraction_exponent(22, 11)
    assert exponent == 12
    assert exponent * exponent % 22 == exponent
    h = pow(5, 2, 23)
    assert project_finite_field_value(h, 23, 11) == h


def test_multi_coset_projection_decodes_every_scalar() -> None:
    assert direct_summand_projection_certificate() == (11, 2, 10)


def test_projected_values_are_in_the_order_11_subgroup() -> None:
    _, projected, _, _ = multi_coset_binary_fixture()
    assert all(
        pow(value, 11, 23) == 1
        for values in projected
        for value in values
    )


def test_retraction_exists_exactly_for_coprime_cofactor() -> None:
    assert cyclic_retraction_exponents(22, 11) == (12,)
    assert cyclic_retraction_exponents(18, 3) == ()


def test_retraction_rejects_repeated_subgroup_prime() -> None:
    with pytest.raises(ValueError):
        retraction_exponent(18, 3)
