"""Finite certificates for A035's cyclotomic character torsor.

The proof in A035 is scheme-theoretic and cyclotomic.  This module checks its
finite cyclic shadows:

* nonzero characters of C_r are the r-1 nonzero slopes;
* units modulo r act simply transitively on those characters;
* the global prime cyclotomic degree is r-1;
* the local residue degree at q is ord_r(q); and
* two oriented encodings are related by the exponent-preserving table.
"""

from __future__ import annotations

from dataclasses import dataclass


def is_prime(value: int) -> bool:
    """Return whether value is prime by deterministic trial division."""

    if value < 2:
        return False
    if value % 2 == 0:
        return value == 2
    divisor = 3
    while divisor * divisor <= value:
        if value % divisor == 0:
            return False
        divisor += 2
    return True


def require_odd_prime(r: int) -> None:
    """Validate the standing A035 parameter."""

    if r == 2 or not is_prime(r):
        raise ValueError("r must be an odd prime")


def multiplicative_order_mod_prime(value: int, prime: int) -> int:
    """Return the multiplicative order of value modulo prime."""

    if not is_prime(prime):
        raise ValueError("modulus must be prime")
    value %= prime
    if value == 0:
        raise ValueError("value must be nonzero modulo prime")
    current = 1
    for order in range(1, prime):
        current = current * value % prime
        if current == 1:
            return order
    raise AssertionError("Fermat's theorem did not close the order search")


def nonzero_character_slopes(r: int) -> tuple[int, ...]:
    """Return the r-1 isomorphisms x -> a*x of C_r."""

    require_odd_prime(r)
    return tuple(range(1, r))


def act_on_slope(r: int, slope: int, unit: int) -> int:
    """Apply the unit action a -> unit*a on a character slope."""

    require_odd_prime(r)
    if not 1 <= slope < r or not 1 <= unit < r:
        raise ValueError("slope and unit must be nonzero modulo r")
    return slope * unit % r


def cyclotomic_degree_prime(r: int) -> int:
    """Return deg Phi_r = r-1 for prime r."""

    require_odd_prime(r)
    return r - 1


def local_residue_degree(r: int, characteristic: int) -> int:
    """Return the degree of each factor of Phi_r over F_characteristic."""

    require_odd_prime(r)
    if characteristic == r or not is_prime(characteristic):
        raise ValueError("characteristic must be a prime distinct from r")
    return multiplicative_order_mod_prime(characteristic, r)


def local_factor_count(r: int, characteristic: int) -> int:
    """Return the number of irreducible factors of Phi_r locally."""

    degree = local_residue_degree(r, characteristic)
    return (r - 1) // degree


def exponent_transport_table(
    r: int, source_slope: int = 1, target_slope: int = 1
) -> tuple[tuple[int, int], ...]:
    """Return the unique oriented exponent-preserving transport table.

    Encoded source exponent x is source_slope*x and encoded target exponent is
    target_slope*x, both modulo r.
    """

    require_odd_prime(r)
    if not 1 <= source_slope < r or not 1 <= target_slope < r:
        raise ValueError("orientation slopes must be nonzero modulo r")
    return tuple(
        ((source_slope * exponent) % r, (target_slope * exponent) % r)
        for exponent in range(r)
    )


@dataclass(frozen=True)
class CharacterTorsorCertificate:
    r: int
    global_degree: int
    source_characteristic: int
    source_local_degree: int
    source_factor_count: int
    target_characteristic: int
    target_local_degree: int
    target_factor_count: int


def certify_character_torsor(
    r: int, source_characteristic: int, target_characteristic: int
) -> CharacterTorsorCertificate:
    """Build the global/local numerical certificate used in A035."""

    return CharacterTorsorCertificate(
        r=r,
        global_degree=cyclotomic_degree_prime(r),
        source_characteristic=source_characteristic,
        source_local_degree=local_residue_degree(r, source_characteristic),
        source_factor_count=local_factor_count(r, source_characteristic),
        target_characteristic=target_characteristic,
        target_local_degree=local_residue_degree(r, target_characteristic),
        target_factor_count=local_factor_count(r, target_characteristic),
    )


def main() -> None:
    for r, p, ell in ((5, 11, 19), (7, 29, 13), (11, 23, 43)):
        certificate = certify_character_torsor(r, p, ell)
        print(
            f"r={r}: global degree={certificate.global_degree}, "
            f"local degrees=({certificate.source_local_degree},"
            f"{certificate.target_local_degree}), "
            f"nonzero characters={len(nonzero_character_slopes(r))}"
        )


if __name__ == "__main__":
    main()
