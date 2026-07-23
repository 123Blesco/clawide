"""Certificates for A047's distribution-free calibration-span decoder."""

from __future__ import annotations

from random import Random
from typing import Hashable

from probe_mixed_denominator_grid import cyclotomic_power_coefficients
from probe_multidigit_character_factorization import (
    binary_radix_parameters,
    digit_factor_exponents,
)
from probe_multifeature_galois_span import (
    solve_span_coefficients_mod_prime,
)


FactorValue = Hashable
FactorTuple = tuple[FactorValue, ...]


def incidence_rows(
    factor_tuples: tuple[FactorTuple, ...],
    signs: tuple[int, ...],
    include_constant: bool = True,
) -> tuple[tuple[int, ...], ...]:
    """Encode factor tuples by signed one-hot symbol-incidence rows."""

    if not factor_tuples:
        return ()
    if not signs or any(sign not in (-1, 1) for sign in signs):
        raise ValueError("signs must be a nonempty tuple of plus or minus one")
    if any(len(values) != len(signs) for values in factor_tuples):
        raise ValueError("every factor tuple must align with the signs")

    column: dict[tuple[int, FactorValue], int] = {}
    for values in factor_tuples:
        for factor_index, value in enumerate(values):
            key = (factor_index, value)
            if key not in column:
                column[key] = len(column)
    offset = int(include_constant)
    rows = []
    for values in factor_tuples:
        row = [0] * (len(column) + offset)
        if include_constant:
            row[0] = 1
        for factor_index, (value, sign) in enumerate(
            zip(values, signs, strict=True)
        ):
            row[offset + column[(factor_index, value)]] = sign
        rows.append(tuple(row))
    return tuple(rows)


def decode_from_calibration_span(
    subgroup_order: int,
    calibration_scalars: tuple[int, ...],
    calibration_factors: tuple[FactorTuple, ...],
    challenge_factors: FactorTuple,
    signs: tuple[int, ...],
    frequency: int = 1,
    offset: int = 0,
) -> int | None:
    """Decode a challenge if its incidence row lies in the calibration span."""

    if len(calibration_scalars) != len(calibration_factors):
        raise ValueError("calibration scalars and factor tuples must align")
    all_rows = incidence_rows(
        calibration_factors + (challenge_factors,),
        signs,
        include_constant=True,
    )
    calibration_rows = all_rows[:-1]
    challenge_row = all_rows[-1]
    coefficients = solve_span_coefficients_mod_prime(
        calibration_rows,
        challenge_row,
        subgroup_order,
    )
    if coefficients is None:
        return None
    challenge_exponent = sum(
        coefficient * (frequency * scalar + offset)
        for coefficient, scalar in zip(
            coefficients, calibration_scalars, strict=True
        )
    ) % subgroup_order
    return (
        (challenge_exponent - offset)
        * pow(frequency, -1, subgroup_order)
    ) % subgroup_order


def binary_factor_tuples(subgroup_order: int) -> tuple[FactorTuple, ...]:
    """Return unlabelled explicit field values for A045's binary factors."""

    radices, _ = binary_radix_parameters(subgroup_order)
    factors = digit_factor_exponents(subgroup_order, radices)
    return tuple(
        tuple(
            cyclotomic_power_coefficients(
                subgroup_order, factor[index]
            )
            for factor in factors
        )
        for index in range(subgroup_order)
    )


def deterministic_binary_basis_certificate(
    subgroup_order: int,
) -> tuple[int, int, int]:
    """Decode every scalar using zero and the binary place values."""

    tuples = binary_factor_tuples(subgroup_order)
    bit_count = (subgroup_order - 1).bit_length()
    calibration_scalars = (0,) + tuple(
        1 << index for index in range(bit_count)
    )
    calibration_factors = tuple(
        tuples[scalar] for scalar in calibration_scalars
    )
    decoded = 0
    for scalar, factors in enumerate(tuples):
        if decode_from_calibration_span(
            subgroup_order,
            calibration_scalars,
            calibration_factors,
            factors,
            (1,) * bit_count,
        ) == scalar:
            decoded += 1
    total_alphabet = 2 * bit_count
    return decoded, len(calibration_scalars), total_alphabet


def monte_carlo_binary_calibration(
    subgroup_order: int,
    calibration_count: int,
    trial_count: int,
    seed: int,
) -> tuple[int, int]:
    """Count successes of random calibration on random scalar challenges."""

    if calibration_count <= 0 or trial_count <= 0:
        raise ValueError("calibration_count and trial_count must be positive")
    tuples = binary_factor_tuples(subgroup_order)
    signs = (1,) * len(tuples[0])
    rng = Random(seed)
    successes = 0
    for _ in range(trial_count):
        calibration_scalars = tuple(
            rng.randrange(subgroup_order)
            for _ in range(calibration_count)
        )
        calibration_factors = tuple(
            tuples[scalar] for scalar in calibration_scalars
        )
        challenge = rng.randrange(subgroup_order)
        decoded = decode_from_calibration_span(
            subgroup_order,
            calibration_scalars,
            calibration_factors,
            tuples[challenge],
            signs,
        )
        successes += decoded == challenge
    return successes, trial_count


def distribution_free_failure_bound(
    ambient_dimension: int,
    calibration_count: int,
) -> tuple[int, int]:
    """Return the exact numerator and denominator d/(m+1)."""

    if ambient_dimension <= 0 or calibration_count < 0:
        raise ValueError("dimension must be positive and count nonnegative")
    return ambient_dimension, calibration_count + 1


def main() -> None:
    subgroup_order = 101
    decoded, basis_size, alphabet_size = (
        deterministic_binary_basis_certificate(subgroup_order)
    )
    calibration_count = 2 * (alphabet_size + 1)
    successes, trials = monte_carlo_binary_calibration(
        subgroup_order,
        calibration_count,
        1000,
        seed=20260724,
    )
    bound = distribution_free_failure_bound(
        alphabet_size + 1, calibration_count
    )
    print(
        f"r={subgroup_order}, deterministic="
        f"(decoded={decoded}, calibration={basis_size}, "
        f"alphabet={alphabet_size}), random="
        f"(successes={successes}/{trials}, calibration={calibration_count}), "
        f"failure_bound={bound[0]}/{bound[1]}"
    )


if __name__ == "__main__":
    main()
