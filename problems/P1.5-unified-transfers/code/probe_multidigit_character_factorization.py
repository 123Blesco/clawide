"""Exact certificates for A045's multidigit character factorization."""

from __future__ import annotations

from math import ceil

from probe_mixed_denominator_grid import (
    coefficient_columns,
    cyclotomic_power_coefficients,
)
from probe_multifeature_galois_span import rational_rank


def radix_weights(radices: tuple[int, ...]) -> tuple[int, ...]:
    """Return the place values 1, m_0, m_0 m_1, ... ."""

    if not radices or any(radix < 2 for radix in radices):
        raise ValueError("radices must be a nonempty tuple of integers at least two")
    weights = [1]
    for radix in radices[:-1]:
        weights.append(weights[-1] * radix)
    return tuple(weights)


def mixed_radix_digits(
    index: int,
    radices: tuple[int, ...],
) -> tuple[int, ...]:
    """Return the unique mixed-radix digits of an in-range nonnegative index."""

    weights = radix_weights(radices)
    capacity = weights[-1] * radices[-1]
    if not 0 <= index < capacity:
        raise ValueError("index must lie in the mixed-radix range")
    remaining = index
    digits = []
    for radix in radices:
        remaining, digit = divmod(remaining, radix)
        digits.append(digit)
    return tuple(digits)


def reconstruct_index(
    digits: tuple[int, ...],
    radices: tuple[int, ...],
) -> int:
    """Reconstruct an integer from a valid mixed-radix digit tuple."""

    weights = radix_weights(radices)
    if len(digits) != len(radices):
        raise ValueError("digits and radices must have equal length")
    if any(not 0 <= digit < radix for digit, radix in zip(digits, radices)):
        raise ValueError("every digit must lie in its radix range")
    return sum(digit * weight for digit, weight in zip(digits, weights))


def digit_class_counts(
    subgroup_order: int,
    radices: tuple[int, ...],
) -> tuple[int, ...]:
    """Count the digit values occurring on the interval [0, r)."""

    if subgroup_order < 3:
        raise ValueError("subgroup_order must be at least three")
    weights = radix_weights(radices)
    if weights[-1] * radices[-1] < subgroup_order:
        raise ValueError("the mixed-radix range must contain [0, r)")
    if any(radix >= subgroup_order for radix in radices):
        raise ValueError("every radix must be smaller than the subgroup order")
    return tuple(
        min(radix, ceil(subgroup_order / weight))
        for radix, weight in zip(radices, weights)
    )


def digit_factor_exponents(
    subgroup_order: int,
    radices: tuple[int, ...],
) -> tuple[tuple[int, ...], ...]:
    """Return exponents R_i a_i(j) whose sum is j on 0 <= j < r."""

    digit_class_counts(subgroup_order, radices)
    weights = radix_weights(radices)
    factors = [[] for _ in radices]
    for index in range(subgroup_order):
        digits = mixed_radix_digits(index, radices)
        for factor, digit, weight in zip(factors, digits, weights):
            factor.append((digit * weight) % subgroup_order)
    return tuple(tuple(factor) for factor in factors)


def digit_factor_code_ranks(
    subgroup_order: int,
    radices: tuple[int, ...],
) -> tuple[tuple[int, ...], int]:
    """Return all individual Galois ranks and their common envelope rank."""

    factors = digit_factor_exponents(subgroup_order, radices)
    all_columns: list[tuple[int, ...]] = []
    individual_ranks = []
    for factor in factors:
        rows = tuple(
            cyclotomic_power_coefficients(subgroup_order, exponent)
            for exponent in factor
        )
        columns = coefficient_columns(rows)
        individual_ranks.append(rational_rank(columns))
        all_columns.extend(columns)
    return tuple(individual_ranks), rational_rank(tuple(all_columns))


def predicted_common_envelope_dimension(
    subgroup_order: int,
    radices: tuple[int, ...],
) -> int:
    """Return 1 + sum_i(d_i - 1) for the occurring digit classes."""

    return 1 + sum(
        count - 1 for count in digit_class_counts(subgroup_order, radices)
    )


def binary_radix_parameters(
    subgroup_order: int,
) -> tuple[tuple[int, ...], int]:
    """Use one binary radix for every bit needed to represent [0, r)."""

    if subgroup_order < 3:
        raise ValueError("subgroup_order must be at least three")
    radix_tuple = (2,) * (subgroup_order - 1).bit_length()
    return (
        radix_tuple,
        predicted_common_envelope_dimension(subgroup_order, radix_tuple),
    )


def main() -> None:
    subgroup_order = 101
    radices, predicted_rank = binary_radix_parameters(subgroup_order)
    factors = digit_factor_exponents(subgroup_order, radices)
    ranks, common_rank = digit_factor_code_ranks(subgroup_order, radices)
    product_is_character = all(
        sum(factor[index] for factor in factors) % subgroup_order == index
        for index in range(subgroup_order)
    )
    print(
        f"r={subgroup_order}, radices={radices}, "
        f"digit_counts={digit_class_counts(subgroup_order, radices)}, "
        f"ranks={ranks}, common_rank={common_rank}, "
        f"predicted_rank={predicted_rank}, "
        f"product_is_character={product_is_character}"
    )


if __name__ == "__main__":
    main()
