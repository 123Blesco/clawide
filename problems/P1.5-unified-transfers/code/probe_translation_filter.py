"""Finite certificates for A038's translation-filter spectral barrier."""

from __future__ import annotations

from dataclasses import dataclass
from math import ceil

from probe_character_torsor import (
    local_residue_degree,
    require_odd_prime,
)


def frobenius_frequency_orbit(
    r: int, characteristic: int, frequency: int = 1
) -> tuple[int, ...]:
    """Return the target frequency's Frobenius orbit modulo r."""

    require_odd_prime(r)
    frequency %= r
    if frequency == 0:
        raise ValueError("frequency must be nonzero modulo r")
    orbit: list[int] = []
    value = frequency
    while value not in orbit:
        orbit.append(value)
        value = value * characteristic % r
    if value != frequency:
        raise AssertionError("Frobenius orbit did not return to its seed")
    return tuple(orbit)


def longest_missing_cyclic_run(r: int, orbit: tuple[int, ...]) -> int:
    """Return the longest consecutive cyclic run outside an orbit."""

    require_odd_prime(r)
    residues = sorted(set(value % r for value in orbit))
    if not residues or 0 in residues:
        raise ValueError("orbit must be a nonempty set of nonzero residues")
    gaps = [
        (residues[(index + 1) % len(residues)] - residues[index] - 1) % r
        for index in range(len(residues))
    ]
    return max(gaps)


def coordinate_filter_lower_bound(
    r: int, characteristic: int, frequency: int = 1
) -> int:
    """Return g(O_a)+1 from A038.2."""

    orbit = frobenius_frequency_orbit(r, characteristic, frequency)
    return longest_missing_cyclic_run(r, orbit) + 1


def coarse_coordinate_filter_lower_bound(r: int, characteristic: int) -> int:
    """Return ceil((r-f)/f)+1 from A038.13."""

    f = local_residue_degree(r, characteristic)
    return ceil((r - f) / f) + 1


def element_of_order_r_in_prime_field(r: int, characteristic: int) -> int:
    """Find the least element of exact order r when r divides ell-1."""

    require_odd_prime(r)
    if (characteristic - 1) % r:
        raise ValueError("r must divide characteristic - 1")
    for candidate in range(2, characteristic):
        root = pow(candidate, (characteristic - 1) // r, characteristic)
        if root != 1 and pow(root, r, characteristic) == 1:
            return root
    raise AssertionError("no element of order r found")


def identity_indicator_filter(
    r: int, characteristic: int, frequency: int = 1
) -> tuple[int, ...]:
    """Return the unique dense filter producing zeta^(frequency*j)."""

    root = element_of_order_r_in_prime_field(r, characteristic)
    frequency %= r
    if frequency == 0:
        raise ValueError("frequency must be nonzero modulo r")
    return tuple(
        pow(root, (-frequency * shift) % r, characteristic)
        for shift in range(r)
    )


def prime_field_fourier_spectrum(
    feature: tuple[int, ...], characteristic: int
) -> tuple[int, ...]:
    """Compute the DFT when the target primitive root is in the prime field."""

    r = len(feature)
    root = element_of_order_r_in_prime_field(r, characteristic)
    return tuple(
        sum(
            feature[index]
            * pow(root, (-frequency * index) % r, characteristic)
            for index in range(r)
        )
        % characteristic
        for frequency in range(r)
    )


def is_spectrally_full_in_prime_field(
    feature: tuple[int, ...], characteristic: int
) -> bool:
    """Return whether every prime-field Fourier coefficient is nonzero."""

    return all(prime_field_fourier_spectrum(feature, characteristic))


def apply_cyclic_filter(
    feature: tuple[int, ...],
    coefficients: tuple[int, ...],
    characteristic: int,
) -> tuple[int, ...]:
    """Apply sum_k A_k u(j+k) over a prime field."""

    if len(feature) != len(coefficients):
        raise ValueError("feature and filter must have the same length")
    r = len(feature)
    return tuple(
        sum(
            coefficients[shift] * feature[(index + shift) % r]
            for shift in range(r)
        )
        % characteristic
        for index in range(r)
    )


@dataclass(frozen=True)
class TranslationFilterCertificate:
    r: int
    characteristic: int
    residue_degree: int
    orbit: tuple[int, ...]
    longest_missing_run: int
    exact_coordinate_lower_bound: int
    coarse_coordinate_lower_bound: int


def certify_translation_filter(
    r: int, characteristic: int, frequency: int = 1
) -> TranslationFilterCertificate:
    """Build the finite combinatorial certificate for A038."""

    orbit = frobenius_frequency_orbit(r, characteristic, frequency)
    residue_degree = local_residue_degree(r, characteristic)
    if len(orbit) != residue_degree:
        raise AssertionError("orbit size did not equal the residue degree")
    longest_run = longest_missing_cyclic_run(r, orbit)
    exact_bound = longest_run + 1
    coarse_bound = coarse_coordinate_filter_lower_bound(r, characteristic)
    if exact_bound < coarse_bound:
        raise AssertionError("exact gap bound was weaker than averaging")
    return TranslationFilterCertificate(
        r=r,
        characteristic=characteristic,
        residue_degree=residue_degree,
        orbit=orbit,
        longest_missing_run=longest_run,
        exact_coordinate_lower_bound=exact_bound,
        coarse_coordinate_lower_bound=coarse_bound,
    )


def main() -> None:
    for r, ell in ((7, 2), (13, 3), (31, 2), (127, 2), (11, 23)):
        certificate = certify_translation_filter(r, ell)
        print(
            f"r={r}, ell={ell}: f={certificate.residue_degree}, "
            f"orbit={certificate.orbit}, "
            f"coordinate probes>={certificate.exact_coordinate_lower_bound}"
        )


if __name__ == "__main__":
    main()
