from __future__ import annotations

import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_mixed_denominator_grid import cyclotomic_power_coefficients
from probe_public_exponent_factor_decoder import (
    a044_decoder_certificate,
    a045_binary_decoder_certificate,
    decode_scalar_from_public_factor_values,
)


def test_a044_order_11_decoder_certificate() -> None:
    assert a044_decoder_certificate(11, 3) == (11, 7)


def test_a045_order_101_decoder_certificate() -> None:
    assert a045_binary_decoder_certificate(101) == (101, 14)


def test_signed_frequency_and_offset_decoder() -> None:
    subgroup_order = 11
    frequency = 3
    offset = 4
    left_alphabet = (0, 2, 5)
    right_alphabet = tuple(range(subgroup_order))
    for scalar in range(subgroup_order):
        left = left_alphabet[scalar % len(left_alphabet)]
        right = (left - frequency * scalar - offset) % subgroup_order
        values = (
            cyclotomic_power_coefficients(subgroup_order, left),
            cyclotomic_power_coefficients(subgroup_order, right),
        )
        assert (
            decode_scalar_from_public_factor_values(
                subgroup_order,
                values,
                (left_alphabet, right_alphabet),
                (1, -1),
                frequency=frequency,
                offset=offset,
            )
            == scalar
        )


def test_rejects_value_outside_public_alphabet() -> None:
    with pytest.raises(ValueError, match="outside"):
        decode_scalar_from_public_factor_values(
            11,
            (cyclotomic_power_coefficients(11, 7),),
            ((0, 1),),
            (1,),
        )
