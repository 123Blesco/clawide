from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))
MODULE_PATH = CODE_DIR / "probe_gauss_period_product.py"
SPEC = importlib.util.spec_from_file_location(
    "probe_gauss_period_product", MODULE_PATH
)
assert SPEC is not None and SPEC.loader is not None
MODULE = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = MODULE
SPEC.loader.exec_module(MODULE)


@pytest.mark.parametrize(
    "r,ell,local_degree,global_degree",
    [
        (5, 2, 4, 1),
        (7, 2, 3, 2),
        (11, 2, 10, 1),
        (11, 43, 2, 5),
        (13, 3, 3, 4),
        (17, 2, 8, 2),
    ],
)
def test_exact_local_global_degree_product(
    r: int, ell: int, local_degree: int, global_degree: int
) -> None:
    certificate = MODULE.certify_gauss_period_product(r, ell)
    assert certificate.local_degree == local_degree
    assert certificate.global_period_degree == global_degree
    assert certificate.product == r - 1


def test_frobenius_cosets_partition_all_nonzero_exponents() -> None:
    certificate = MODULE.certify_gauss_period_product(13, 3)
    flattened = [
        exponent
        for coset in certificate.exponent_cosets
        for exponent in coset
    ]
    assert sorted(flattened) == list(range(1, 13))
    assert len(flattened) == len(set(flattened))


def test_cosets_are_the_expected_period_exponent_sets() -> None:
    certificate = MODULE.certify_gauss_period_product(13, 3)
    assert certificate.frobenius_subgroup == (1, 3, 9)
    assert certificate.exponent_cosets == (
        (1, 3, 9),
        (2, 5, 6),
        (4, 10, 12),
        (7, 8, 11),
    )


@pytest.mark.parametrize("bad_generator", [0, 11, 22])
def test_zero_residue_generator_is_rejected(bad_generator: int) -> None:
    with pytest.raises(ValueError):
        MODULE.subgroup_generated_mod_prime(11, bad_generator)
