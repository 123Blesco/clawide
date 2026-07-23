from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

MODULE_PATH = Path(__file__).parents[1] / "probe_character_torsor.py"
sys.path.insert(0, str(MODULE_PATH.parent))
SPEC = importlib.util.spec_from_file_location("probe_character_torsor", MODULE_PATH)
assert SPEC is not None and SPEC.loader is not None
MODULE = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = MODULE
SPEC.loader.exec_module(MODULE)


@pytest.mark.parametrize("r", [3, 5, 7, 11, 13])
def test_nonzero_characters_form_a_simply_transitive_unit_torsor(r: int) -> None:
    slopes = MODULE.nonzero_character_slopes(r)
    assert len(slopes) == r - 1
    assert set(slopes) == set(range(1, r))
    for base in slopes:
        orbit = {MODULE.act_on_slope(r, base, unit) for unit in slopes}
        assert orbit == set(slopes)


@pytest.mark.parametrize("r", [3, 5, 7, 11, 13])
def test_prime_cyclotomic_degree_is_r_minus_one(r: int) -> None:
    assert MODULE.cyclotomic_degree_prime(r) == r - 1


@pytest.mark.parametrize(
    "r,q,degree,count",
    [
        (5, 11, 1, 4),
        (5, 2, 4, 1),
        (7, 29, 1, 6),
        (7, 2, 3, 2),
        (11, 23, 1, 10),
        (11, 2, 10, 1),
    ],
)
def test_local_factor_degrees_are_frobenius_orders(
    r: int, q: int, degree: int, count: int
) -> None:
    assert MODULE.local_residue_degree(r, q) == degree
    assert MODULE.local_factor_count(r, q) == count
    assert degree * count == r - 1


def test_oriented_transport_preserves_the_hidden_exponent() -> None:
    r = 11
    table = MODULE.exponent_transport_table(r, source_slope=3, target_slope=7)
    assert len(table) == r
    assert len({source for source, _ in table}) == r
    assert len({target for _, target in table}) == r
    for exponent, (source, target) in enumerate(table):
        assert source == 3 * exponent % r
        assert target == 7 * exponent % r


def test_certificate_separates_global_and_local_degrees() -> None:
    certificate = MODULE.certify_character_torsor(11, 23, 67)
    assert certificate.global_degree == 10
    assert certificate.source_local_degree == 1
    assert certificate.target_local_degree == 1
    assert certificate.source_factor_count == 10
    assert certificate.target_factor_count == 10


@pytest.mark.parametrize("bad_r", [1, 2, 4, 9, 15])
def test_invalid_r_is_rejected(bad_r: int) -> None:
    with pytest.raises(ValueError):
        MODULE.cyclotomic_degree_prime(bad_r)
