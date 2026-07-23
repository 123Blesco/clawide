from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

MODULE_PATH = Path(__file__).parents[1] / "probe_lift_section_ambiguity.py"
sys.path.insert(0, str(MODULE_PATH.parent))
SPEC = importlib.util.spec_from_file_location(
    "probe_lift_section_ambiguity", MODULE_PATH
)
assert SPEC is not None and SPEC.loader is not None
MODULE = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = MODULE
SPEC.loader.exec_module(MODULE)


@pytest.mark.parametrize("r,p,e", [(3, 2, 4), (5, 3, 3), (7, 2, 8), (11, 5, 2)])
def test_coprime_p_primary_kernel_has_unique_section(r: int, p: int, e: int) -> None:
    certificate = MODULE.certify_nilpotent_kernel(r, p, e)
    assert certificate.hom_count == 1


@pytest.mark.parametrize("r", [3, 5, 7, 11])
def test_order_r_second_fiber_has_r_sections(r: int) -> None:
    certificate = MODULE.certify_cross_prime_sections(r)
    assert certificate.hom_count == r
    assert certificate.slopes == tuple(range(r))


def test_shear_adds_slopes() -> None:
    r = 11
    assert MODULE.shear_section(
        r, MODULE.section_values(r, 3), 7
    ) == MODULE.section_values(r, 10)
    assert MODULE.hom_count_cyclic(r, r) == r
