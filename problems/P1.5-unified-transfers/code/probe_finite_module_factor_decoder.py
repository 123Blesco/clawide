"""Certificates for A049's finite-module factor decoder."""

from __future__ import annotations

from math import prod

from probe_calibration_span_decoder import incidence_rows
from probe_direct_summand_factor_projection import (
    multi_coset_binary_fixture,
)
from probe_multifeature_galois_span import (
    solve_span_coefficients_mod_prime,
)


def squarefree_prime_factors(modulus: int) -> tuple[int, ...]:
    """Factor a small squarefree certificate modulus by trial division."""

    if modulus <= 1:
        raise ValueError("modulus must exceed one")
    factors = []
    remaining = modulus
    divisor = 2
    while divisor * divisor <= remaining:
        if remaining % divisor:
            divisor += 1
            continue
        factors.append(divisor)
        remaining //= divisor
        if remaining % divisor == 0:
            raise ValueError("certificate solver requires squarefree modulus")
        while remaining % divisor == 0:
            remaining //= divisor
        divisor += 1
    if remaining > 1:
        factors.append(remaining)
    if prod(factors) != modulus:
        raise ValueError("certificate solver requires squarefree modulus")
    return tuple(factors)


def crt_residues(residues: tuple[int, ...], moduli: tuple[int, ...]) -> int:
    """Combine residues for pairwise-coprime moduli."""

    if len(residues) != len(moduli) or not residues:
        raise ValueError("residues and moduli must be nonempty and align")
    modulus = prod(moduli)
    value = 0
    for residue, factor in zip(residues, moduli, strict=True):
        partial = modulus // factor
        value += residue * partial * pow(partial, -1, factor)
    return value % modulus


def solve_span_coefficients_squarefree(
    source_rows: tuple[tuple[int, ...], ...],
    target_row: tuple[int, ...],
    modulus: int,
) -> tuple[int, ...] | None:
    """Solve one module-span instance for a small squarefree modulus."""

    factors = squarefree_prime_factors(modulus)
    modular_solutions = []
    for factor in factors:
        solution = solve_span_coefficients_mod_prime(
            tuple(
                tuple(entry % factor for entry in row)
                for row in source_rows
            ),
            tuple(entry % factor for entry in target_row),
            factor,
        )
        if solution is None:
            return None
        modular_solutions.append(solution)
    return tuple(
        crt_residues(
            tuple(solution[index] for solution in modular_solutions),
            factors,
        )
        for index in range(len(source_rows))
    )


def decode_from_module_calibration(
    subgroup_order: int,
    target_annihilator: int,
    calibration_scalars: tuple[int, ...],
    calibration_factors: tuple[tuple[int, ...], ...],
    challenge_factors: tuple[int, ...],
    signs: tuple[int, ...],
    frequency: int = 1,
    offset: int = 0,
) -> int | None:
    """Decode through a formal Z/N-module relation among factor symbols."""

    if target_annihilator % subgroup_order:
        raise ValueError("the target annihilator must be divisible by r")
    if len(calibration_scalars) != len(calibration_factors):
        raise ValueError("calibration scalars and factors must align")
    rows = incidence_rows(
        calibration_factors + (challenge_factors,),
        signs,
        include_constant=True,
    )
    coefficients = solve_span_coefficients_squarefree(
        rows[:-1], rows[-1], target_annihilator
    )
    if coefficients is None:
        return None
    challenge_output_exponent = sum(
        coefficient * (frequency * scalar + offset)
        for coefficient, scalar in zip(
            coefficients, calibration_scalars, strict=True
        )
    ) % subgroup_order
    return (
        (challenge_output_exponent - offset)
        * pow(frequency, -1, subgroup_order)
    ) % subgroup_order


def module_chain_failure_bound(
    total_alphabet: int,
    target_annihilator: int,
    calibration_count: int,
) -> tuple[int, int]:
    """Return (A+1) ceil(log_2 N)/(m+1)."""

    if (
        total_alphabet <= 0
        or target_annihilator <= 1
        or calibration_count < 0
    ):
        raise ValueError("invalid alphabet, annihilator, or sample count")
    log_bound = (target_annihilator - 1).bit_length()
    return (total_alphabet + 1) * log_bound, calibration_count + 1


def raw_multicoset_module_certificate() -> tuple[int, int, int]:
    """Decode A048's raw multi-coset values without any projection."""

    subgroup_order = 11
    target_annihilator = 22
    raw, _, signs, _ = multi_coset_binary_fixture()
    calibration_scalars = (0, 1, 2, 4, 8)
    calibration_factors = tuple(
        raw[scalar] for scalar in calibration_scalars
    )
    decoded = sum(
        decode_from_module_calibration(
            subgroup_order,
            target_annihilator,
            calibration_scalars,
            calibration_factors,
            raw[scalar],
            signs,
        )
        == scalar
        for scalar in range(subgroup_order)
    )
    total_alphabet = sum(
        len({values[index] for values in raw})
        for index in range(len(signs))
    )
    return decoded, len(calibration_scalars), total_alphabet


def main() -> None:
    decoded, calibration_count, alphabet = (
        raw_multicoset_module_certificate()
    )
    bound = module_chain_failure_bound(alphabet, 22, 100)
    print(
        "r=11, target_annihilator=22, "
        f"decoded={decoded}/11, calibration={calibration_count}, "
        f"raw_alphabet={alphabet}, "
        f"distribution_free_failure_bound={bound[0]}/{bound[1]}"
    )


if __name__ == "__main__":
    main()
