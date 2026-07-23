from __future__ import annotations

import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_finite_module_factor_decoder import (
    crt_residues,
    decode_from_module_calibration,
    module_chain_failure_bound,
    raw_multicoset_module_certificate,
    solve_span_coefficients_squarefree,
    squarefree_prime_factors,
)


def test_raw_multicoset_values_decode_without_projection() -> None:
    assert raw_multicoset_module_certificate() == (11, 5, 10)


def test_squarefree_span_solver_handles_nonunit_coefficients() -> None:
    coefficients = solve_span_coefficients_squarefree(
        ((2, 0), (0, 11)),
        (4, 11),
        22,
    )
    assert coefficients is not None
    assert tuple(
        sum(coefficient * row[column] for coefficient, row in zip(
            coefficients, ((2, 0), (0, 11)), strict=True
        ))
        % 22
        for column in range(2)
    ) == (4, 11)


def test_decoder_reports_a_row_outside_the_module_span() -> None:
    assert (
        decode_from_module_calibration(
            11,
            22,
            calibration_scalars=(0,),
            calibration_factors=((1, 1),),
            challenge_factors=(2, 1),
            signs=(1, -1),
        )
        is None
    )


def test_crt_and_squarefree_factor_helpers() -> None:
    assert squarefree_prime_factors(22) == (2, 11)
    assert crt_residues((0, 1), (2, 11)) == 12
    with pytest.raises(ValueError):
        squarefree_prime_factors(12)


def test_module_chain_bound_uses_binary_encoding_length() -> None:
    assert module_chain_failure_bound(10, 22, 100) == (55, 101)
