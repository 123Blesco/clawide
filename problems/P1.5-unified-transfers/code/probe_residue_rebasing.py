"""Finite certificates for A034's canonical-residue rebasing barrier.

The main theorem is elementary: the least positive representatives of a
nontrivial subgroup of ``F_p^*`` cannot retain their labelled multiplication
table modulo a distinct prime while remaining nontrivial.  The proof uses the
sum of the subgroup elements.  This module provides small exhaustive checks,
the exact multiplicative-defect criterion, and the Ward-recurrence witness
used in A034.
"""

from __future__ import annotations

from dataclasses import dataclass
from math import gcd


@dataclass(frozen=True)
class RebaseCertificate:
    source_prime: int
    subgroup_order: int
    target_prime: int
    residue_sum: int
    source_divides_sum: bool
    target_divides_sum: bool
    target_generator_order: int
    homomorphic: bool


def is_prime(value: int) -> bool:
    """Return whether ``value`` is prime, for the small audit fixtures."""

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


def multiplicative_order_mod_prime(value: int, prime: int) -> int:
    """Return the multiplicative order of ``value`` modulo ``prime``."""

    if not is_prime(prime):
        raise ValueError("modulus must be prime")
    value %= prime
    if value == 0:
        return 0
    current = 1
    for order in range(1, prime):
        current = current * value % prime
        if current == 1:
            return order
    raise AssertionError("Fermat's theorem did not close the orbit")


def subgroup_residues(p: int, r: int, generator: int) -> tuple[int, ...]:
    """Return the labelled least positive residues ``generator**j mod p``."""

    if not is_prime(p):
        raise ValueError("p must be prime")
    if r < 2 or (p - 1) % r:
        raise ValueError("r must be a nontrivial divisor of p-1")
    generator %= p
    if multiplicative_order_mod_prime(generator, p) != r:
        raise ValueError("generator does not have exact order r")
    return tuple(pow(generator, exponent, p) for exponent in range(r))


def canonical_rebase_certificate(
    p: int, r: int, generator: int, ell: int
) -> RebaseCertificate:
    """Check whether the same integer labels define a homomorphism modulo ell."""

    if not is_prime(ell) or ell == p:
        raise ValueError("ell must be a prime distinct from p")
    residues = subgroup_residues(p, r, generator)
    target_generator = residues[1] % ell
    target_order = multiplicative_order_mod_prime(target_generator, ell)
    homomorphic = all(
        residue % ell == pow(target_generator, exponent, ell)
        for exponent, residue in enumerate(residues)
    )
    residue_sum = sum(residues)
    return RebaseCertificate(
        source_prime=p,
        subgroup_order=r,
        target_prime=ell,
        residue_sum=residue_sum,
        source_divides_sum=residue_sum % p == 0,
        target_divides_sum=homomorphic and residue_sum % ell == 0,
        target_generator_order=target_order,
        homomorphic=homomorphic,
    )


def multiplicative_defect_gcd(labels: tuple[int, ...]) -> int:
    """Return the exact gcd criterion for scalar reduction to be homomorphic.

    ``labels[j]`` is the integer label attached to the element ``j`` of a
    cyclic group.  The label of the identity must be one.
    """

    if len(labels) < 2 or labels[0] != 1:
        raise ValueError("labels must include identity label one")
    order = len(labels)
    defect_gcd = 0
    for left in range(order):
        for right in range(order):
            defect = labels[(left + right) % order] - labels[left] * labels[right]
            defect_gcd = gcd(defect_gcd, abs(defect))
    return defect_gcd


def ward_character_residual(value: int, prime: int) -> int:
    """Evaluate the m=2,n=3 Ward residual on the character value**j.

    Ward's EDS recurrence would make this residual zero.  A multiplicative
    character makes it ``value**4``, which is nonzero for a target unit.
    """

    if not is_prime(prime) or value % prime == 0:
        raise ValueError("value must be a unit modulo a prime")

    def character(exponent: int) -> int:
        return pow(value, exponent, prime)

    m = 2
    n = 3
    return (
        character(m + n) * character(m - n)
        - character(m + 1) * character(m - 1) * character(n) ** 2
        + character(n + 1) * character(n - 1) * character(m) ** 2
    ) % prime


def main() -> None:
    fixtures = (
        (7, 3, 2),
        (13, 3, 3),
        (23, 11, 4),
        (31, 5, 2),
    )
    target_primes = (2, 3, 5, 7, 11, 13, 17, 19, 29, 31, 41, 67)
    for p, r, generator in fixtures:
        residues = subgroup_residues(p, r, generator)
        nontrivial_rebases = []
        for ell in target_primes:
            if ell == p:
                continue
            certificate = canonical_rebase_certificate(p, r, generator, ell)
            if certificate.homomorphic and certificate.target_generator_order == r:
                nontrivial_rebases.append(ell)
        print(
            f"p={p}, r={r}, sum={sum(residues)}, "
            f"nontrivial canonical rebases={nontrivial_rebases}"
        )


if __name__ == "__main__":
    main()
