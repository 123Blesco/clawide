"""Finite certificates for A036's Frobenius-orientation barrier."""

from __future__ import annotations

from dataclasses import dataclass

from probe_character_torsor import (
    is_prime,
    local_residue_degree,
    require_odd_prime,
)


def frobenius_orbit_exponents(r: int, characteristic: int) -> tuple[int, ...]:
    """Return the orbit of a primitive root under z -> z^characteristic."""

    require_odd_prime(r)
    if characteristic == r or not is_prime(characteristic):
        raise ValueError("characteristic must be a prime distinct from r")
    orbit: list[int] = []
    exponent = 1
    while exponent not in orbit:
        orbit.append(exponent)
        exponent = exponent * characteristic % r
    if exponent != 1:
        raise AssertionError("the Frobenius orbit did not return to one")
    return tuple(orbit)


def orientation_orbit_admissible(
    r: int, characteristic: int, public_orbit_size: int
) -> bool:
    """Test the necessary divisibility f | |Orbit(D)| from A036.1."""

    if public_orbit_size < 1:
        raise ValueError("public orbit size must be positive")
    return public_orbit_size % local_residue_degree(r, characteristic) == 0


def norm_exponent_mod_r(r: int, characteristic: int) -> int:
    """Return 1 + ell + ... + ell^(f-1) modulo r."""

    f = local_residue_degree(r, characteristic)
    return sum(pow(characteristic, index, r) for index in range(f)) % r


@dataclass(frozen=True)
class FrobeniusOrientationCertificate:
    r: int
    characteristic: int
    required_orbit_size: int
    orbit_exponents: tuple[int, ...]
    norm_exponent: int
    basis_free_admissible: bool


def certify_frobenius_orientation(
    r: int, characteristic: int
) -> FrobeniusOrientationCertificate:
    """Build the finite certificate for A036."""

    orbit = frobenius_orbit_exponents(r, characteristic)
    required = local_residue_degree(r, characteristic)
    if len(orbit) != required:
        raise AssertionError("orbit size did not equal multiplicative order")
    return FrobeniusOrientationCertificate(
        r=r,
        characteristic=characteristic,
        required_orbit_size=required,
        orbit_exponents=orbit,
        norm_exponent=norm_exponent_mod_r(r, characteristic),
        basis_free_admissible=orientation_orbit_admissible(
            r, characteristic, 1
        ),
    )


def main() -> None:
    for r, ell in ((5, 2), (7, 2), (11, 2), (11, 43), (13, 3)):
        certificate = certify_frobenius_orientation(r, ell)
        print(
            f"r={r}, ell={ell}: required orbit="
            f"{certificate.required_orbit_size}, "
            f"norm exponent={certificate.norm_exponent}, "
            f"basis-free={certificate.basis_free_admissible}"
        )


if __name__ == "__main__":
    main()
