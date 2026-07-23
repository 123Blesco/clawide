from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))
MODULE_PATH = CODE_DIR / "probe_frobenius_orientation.py"
SPEC = importlib.util.spec_from_file_location(
    "probe_frobenius_orientation", MODULE_PATH
)
assert SPEC is not None and SPEC.loader is not None
MODULE = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = MODULE
SPEC.loader.exec_module(MODULE)


@pytest.mark.parametrize(
    "r,ell,orbit",
    [
        (5, 2, (1, 2, 4, 3)),
        (7, 2, (1, 2, 4)),
        (11, 2, (1, 2, 4, 8, 5, 10, 9, 7, 3, 6)),
        (11, 43, (1, 10)),
        (13, 3, (1, 3, 9)),
    ],
)
def test_frobenius_orbit_has_exact_multiplicative_order(
    r: int, ell: int, orbit: tuple[int, ...]
) -> None:
    assert MODULE.frobenius_orbit_exponents(r, ell) == orbit


@pytest.mark.parametrize("r,ell", [(5, 2), (7, 2), (11, 2), (11, 43), (13, 3)])
def test_norm_collapses_when_residue_degree_is_nontrivial(
    r: int, ell: int
) -> None:
    certificate = MODULE.certify_frobenius_orientation(r, ell)
    assert certificate.required_orbit_size > 1
    assert certificate.norm_exponent == 0
    assert not certificate.basis_free_admissible


def test_orientation_orbit_must_be_a_multiple_of_residue_degree() -> None:
    r, ell = 11, 2
    for size in range(1, 31):
        assert MODULE.orientation_orbit_admissible(r, ell, size) == (
            size % 10 == 0
        )


def test_prime_field_root_is_the_sharp_basis_free_exception() -> None:
    certificate = MODULE.certify_frobenius_orientation(11, 23)
    assert certificate.required_orbit_size == 1
    assert certificate.orbit_exponents == (1,)
    assert certificate.norm_exponent == 1
    assert certificate.basis_free_admissible


@pytest.mark.parametrize("bad_size", [0, -1, -7])
def test_invalid_public_orbit_size_is_rejected(bad_size: int) -> None:
    with pytest.raises(ValueError):
        MODULE.orientation_orbit_admissible(11, 2, bad_size)
