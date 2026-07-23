from __future__ import annotations

import sys
from pathlib import Path

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_calibration_span_decoder import (
    binary_factor_tuples,
    decode_from_calibration_span,
    deterministic_binary_basis_certificate,
    distribution_free_failure_bound,
    incidence_rows,
    monte_carlo_binary_calibration,
)


def test_order_101_deterministic_binary_basis() -> None:
    assert deterministic_binary_basis_certificate(101) == (101, 8, 14)


def test_random_calibration_decodes_order_101_challenges() -> None:
    successes, trials = monte_carlo_binary_calibration(
        101,
        calibration_count=30,
        trial_count=200,
        seed=20260724,
    )
    assert successes == trials


def test_decoder_reports_a_challenge_outside_the_span() -> None:
    tuples = binary_factor_tuples(11)
    assert (
        decode_from_calibration_span(
            11,
            calibration_scalars=(0,),
            calibration_factors=(tuples[0],),
            challenge_factors=tuples[1],
            signs=(1,) * len(tuples[0]),
        )
        is None
    )


def test_incidence_rows_separate_equal_values_in_different_factors() -> None:
    rows = incidence_rows(
        (("same", "same"), ("same", "other")),
        (1, -1),
    )
    assert len(rows[0]) == 4
    assert rows[0] != rows[1]


def test_distribution_free_bound_is_exactly_d_over_m_plus_one() -> None:
    assert distribution_free_failure_bound(15, 30) == (15, 31)
