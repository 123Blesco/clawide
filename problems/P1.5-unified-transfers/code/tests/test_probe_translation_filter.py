from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))
MODULE_PATH = CODE_DIR / "probe_translation_filter.py"
SPEC = importlib.util.spec_from_file_location(
    "probe_translation_filter", MODULE_PATH
)
assert SPEC is not None and SPEC.loader is not None
MODULE = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = MODULE
SPEC.loader.exec_module(MODULE)


@pytest.mark.parametrize(
    "r,ell,orbit,longest_run,bound",
    [
        (7, 2, (1, 2, 4), 3, 4),
        (13, 3, (1, 3, 9), 5, 6),
        (31, 2, (1, 2, 4, 8, 16), 15, 16),
        (127, 2, (1, 2, 4, 8, 16, 32, 64), 63, 64),
        (11, 23, (1,), 10, 11),
    ],
)
def test_exact_consecutive_zero_bound(
    r: int,
    ell: int,
    orbit: tuple[int, ...],
    longest_run: int,
    bound: int,
) -> None:
    certificate = MODULE.certify_translation_filter(r, ell)
    assert certificate.orbit == orbit
    assert certificate.longest_missing_run == longest_run
    assert certificate.exact_coordinate_lower_bound == bound


def test_prime_field_identity_filter_is_dense_and_exact() -> None:
    r, ell = 11, 23
    coefficients = MODULE.identity_indicator_filter(r, ell)
    feature = (1,) + (0,) * (r - 1)
    root = MODULE.element_of_order_r_in_prime_field(r, ell)
    expected = tuple(pow(root, index, ell) for index in range(r))
    assert len(coefficients) == r
    assert all(coefficient != 0 for coefficient in coefficients)
    assert MODULE.apply_cyclic_filter(feature, coefficients, ell) == expected


def test_toy_elliptic_coordinate_features_have_full_spectrum() -> None:
    # Multiples of P=(31,18) on y^2=x^3+x over F_43, reduced modulo 23.
    x_feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    y_feature = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
    assert MODULE.prime_field_fourier_spectrum(x_feature, 23) == (
        9,
        6,
        8,
        4,
        2,
        10,
        10,
        2,
        4,
        8,
        6,
    )
    assert MODULE.is_spectrally_full_in_prime_field(x_feature, 23)
    assert MODULE.is_spectrally_full_in_prime_field(y_feature, 23)


@pytest.mark.parametrize("frequency", [0, 11, 22])
def test_zero_frequency_is_rejected(frequency: int) -> None:
    with pytest.raises(ValueError):
        MODULE.frobenius_frequency_orbit(11, 2, frequency)


def test_exact_gap_bound_dominates_averaging_bound() -> None:
    for r, ell in ((7, 2), (13, 3), (31, 2), (127, 2), (11, 23)):
        certificate = MODULE.certify_translation_filter(r, ell)
        assert (
            certificate.exact_coordinate_lower_bound
            >= certificate.coarse_coordinate_lower_bound
        )
