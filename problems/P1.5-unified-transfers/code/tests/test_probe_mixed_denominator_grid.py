from __future__ import annotations

import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_mixed_denominator_grid import (
    balanced_mixed_radix_parameters,
    mixed_radix_code_ranks,
    mixed_radix_exponent_pair,
    monomial_envelope_lower_bound,
    monomial_graph_envelope_dimension,
    projective_denominator_orbit_size,
)


def test_exact_order_11_mixed_radix_certificate() -> None:
    denominator, numerator = mixed_radix_exponent_pair(11, 3)
    assert all(
        (right - left) % 11 == index
        for index, (left, right) in enumerate(
            zip(denominator, numerator, strict=True)
        )
    )
    assert mixed_radix_code_ranks(11, 3) == (3, 4, 6)
    assert monomial_graph_envelope_dimension(
        11, denominator, numerator
    ) == 6
    assert projective_denominator_orbit_size(11, denominator) == 10
    assert monomial_envelope_lower_bound(11) == 6


@pytest.mark.parametrize("subgroup_order", (5, 7, 11, 13, 101))
def test_balanced_construction_meets_square_root_scale(
    subgroup_order: int,
) -> None:
    block_size, predicted_rank = balanced_mixed_radix_parameters(
        subgroup_order
    )
    denominator, numerator = mixed_radix_exponent_pair(
        subgroup_order, block_size
    )
    assert mixed_radix_code_ranks(
        subgroup_order, block_size
    )[2] == predicted_rank
    assert monomial_graph_envelope_dimension(
        subgroup_order, denominator, numerator
    ) == predicted_rank
    assert predicted_rank >= monomial_envelope_lower_bound(subgroup_order)
    assert predicted_rank <= 2 * block_size - 1


def test_four_point_rank_three_counterexample() -> None:
    denominator = (0, 0, 3, 3)
    numerator = (0, 1, 0, 1)
    assert monomial_graph_envelope_dimension(
        5, denominator, numerator
    ) == 3
    assert monomial_envelope_lower_bound(4) == 3


def test_rejects_a_noncharacter_quotient() -> None:
    with pytest.raises(ValueError, match="do not form a character"):
        monomial_graph_envelope_dimension(
            11,
            (0, 0, 0),
            (0, 1, 3),
        )
