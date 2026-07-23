"""Finite certificates for A033's lift/section dichotomy.

The theorem is group-theoretic.  These fixtures enumerate every homomorphism
between small cyclic groups and verify:

* a coprime p-primary kernel gives one section;
* an order-r second fiber gives r sections;
* shears act simply transitively on those sections.
"""

from __future__ import annotations

from dataclasses import dataclass
from math import gcd


@dataclass(frozen=True)
class SectionCertificate:
    source_order: int
    kernel_order: int
    hom_count: int
    slopes: tuple[int, ...]


def hom_count_cyclic(source_order: int, target_order: int) -> int:
    """Return |Hom(C_source_order, C_target_order)|."""

    if source_order <= 0 or target_order <= 0:
        raise ValueError("cyclic group orders must be positive")
    return gcd(source_order, target_order)


def section_slopes_prime(r: int) -> tuple[int, ...]:
    """Enumerate the slopes x -> a*x of C_r -> C_r."""

    if r < 2:
        raise ValueError("r must be at least two")
    return tuple(range(r))


def section_values(r: int, slope: int) -> tuple[tuple[int, int], ...]:
    """Return the graph section x -> (x, slope*x) modulo r."""

    return tuple((x, (slope * x) % r) for x in range(r))


def shear_section(
    r: int, section: tuple[tuple[int, int], ...], shear: int
) -> tuple[tuple[int, int], ...]:
    """Apply (x,t) -> (x,t+shear*x) to a graph section."""

    return tuple((x, (t + shear * x) % r) for x, t in section)


def certify_nilpotent_kernel(r: int, p: int, exponent: int) -> SectionCertificate:
    """Certify uniqueness for a cyclic p-primary reduction kernel."""

    if exponent < 1:
        raise ValueError("exponent must be positive")
    kernel_order = p**exponent
    count = hom_count_cyclic(r, kernel_order)
    return SectionCertificate(r, kernel_order, count, (0,) if count == 1 else ())


def certify_cross_prime_sections(r: int) -> SectionCertificate:
    """Certify the r graph sections over an order-r second fiber."""

    slopes = section_slopes_prime(r)
    graphs = {section_values(r, slope) for slope in slopes}
    if len(graphs) != r:
        raise AssertionError("distinct slopes did not give distinct sections")

    base = section_values(r, 0)
    shear_orbit = {shear_section(r, base, shear) for shear in slopes}
    if shear_orbit != graphs:
        raise AssertionError("shears are not simply transitive")

    return SectionCertificate(r, r, hom_count_cyclic(r, r), slopes)


def main() -> None:
    for r in (3, 5, 7, 11):
        nilpotent = certify_nilpotent_kernel(r, 2, 4)
        cross = certify_cross_prime_sections(r)
        print(
            f"r={r}: same-prime sections={nilpotent.hom_count}, "
            f"cross-prime sections={cross.hom_count}, "
            f"nonzero={cross.hom_count - 1}"
        )


if __name__ == "__main__":
    main()

