"""Regression tests for the A031 matrix endpoint theorem."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

MODULE_PATH = Path(__file__).parents[1] / "probe_affine_endpoint_collapse.py"
sys.path.insert(0, str(MODULE_PATH.parent))
SPEC = importlib.util.spec_from_file_location(
    "probe_affine_endpoint_collapse", MODULE_PATH
)
assert SPEC is not None and SPEC.loader is not None
MODULE = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = MODULE
SPEC.loader.exec_module(MODULE)


def test_semisimple_fixtures_have_order_and_degree_bound() -> None:
    for fixture in MODULE.SEMISIMPLE_FIXTURES:
        assert MODULE.matrix_power(
            fixture.matrix, fixture.order, fixture.characteristic
        ) == MODULE.identity(fixture.dimension)
        assert fixture.matrix != MODULE.identity(fixture.dimension)
        assert (
            MODULE.multiplicative_order(
                fixture.characteristic, fixture.order
            )
            <= fixture.dimension
        )


def test_nilpotent_dual_extracts_every_scalar_after_conjugation() -> None:
    prime = 5
    generator = MODULE.conjugated_unipotent_fixture(prime)
    assert MODULE.matrix_power(generator, prime, prime) == MODULE.identity(3)
    for scalar in range(prime):
        value = MODULE.matrix_power(generator, scalar, prime)
        assert (
            MODULE.extract_unipotent_scalar(generator, value, prime)
            == scalar
        )


def test_nilpotent_dual_rejects_identity() -> None:
    try:
        MODULE.nilpotent_dual(MODULE.identity(2), 5)
    except ValueError:
        pass
    else:
        raise AssertionError("identity matrix was accepted as a generator")
