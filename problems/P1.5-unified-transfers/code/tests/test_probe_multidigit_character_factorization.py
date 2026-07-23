from __future__ import annotations

import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_multidigit_character_factorization import (
    binary_radix_parameters,
    digit_class_counts,
    digit_factor_code_ranks,
    digit_factor_exponents,
    mixed_radix_digits,
    predicted_common_envelope_dimension,
    reconstruct_index,
)


@pytest.mark.parametrize(
    ("subgroup_order", "radices"),
    (
        (5, (2, 2, 2)),
        (7, (2, 2, 2)),
        (11, (3, 2, 2)),
        (13, (3, 3, 2)),
        (101, (7, 7, 7)),
    ),
)
def test_digit_factorization_and_exact_envelope(
    subgroup_order: int,
    radices: tuple[int, ...],
) -> None:
    factors = digit_factor_exponents(subgroup_order, radices)
    ranks, common_rank = digit_factor_code_ranks(subgroup_order, radices)
    counts = digit_class_counts(subgroup_order, radices)
    assert ranks == counts
    assert common_rank == predicted_common_envelope_dimension(
        subgroup_order, radices
    )
    assert all(
        sum(factor[index] for factor in factors) % subgroup_order == index
        for index in range(subgroup_order)
    )


def test_order_101_binary_radix_certificate() -> None:
    radices, predicted_rank = binary_radix_parameters(101)
    assert radices == (2, 2, 2, 2, 2, 2, 2)
    assert digit_class_counts(101, radices) == (2,) * 7
    assert digit_factor_code_ranks(101, radices) == ((2,) * 7, 8)
    assert predicted_rank == 8


@pytest.mark.parametrize("index", range(101))
def test_public_digit_decoding_reconstructs_the_scalar(index: int) -> None:
    radices = (2,) * 7
    digits = mixed_radix_digits(index, radices)
    assert reconstruct_index(digits, radices) == index


def test_rejects_insufficient_capacity() -> None:
    with pytest.raises(ValueError, match="must contain"):
        digit_factor_exponents(11, (2, 2, 2))
