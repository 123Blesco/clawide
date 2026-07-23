"""Exact certificates for A046's public-exponent factor decoder."""

from __future__ import annotations

from probe_mixed_denominator_grid import (
    cyclotomic_power_coefficients,
    mixed_radix_exponent_pair,
)
from probe_multidigit_character_factorization import (
    binary_radix_parameters,
    digit_factor_exponents,
)


def public_exponent_table(
    subgroup_order: int,
    exponent_alphabet: tuple[int, ...],
) -> dict[tuple[int, ...], int]:
    """Map public cyclotomic values to their exponent labels."""

    if not exponent_alphabet:
        raise ValueError("every exponent alphabet must be nonempty")
    table: dict[tuple[int, ...], int] = {}
    for exponent in exponent_alphabet:
        normalized = exponent % subgroup_order
        value = cyclotomic_power_coefficients(subgroup_order, normalized)
        if value in table and table[value] != normalized:
            raise ValueError("the exponent alphabet contains duplicate values")
        table[value] = normalized
    return table


def decode_scalar_from_public_factor_values(
    subgroup_order: int,
    factor_values: tuple[tuple[int, ...], ...],
    exponent_alphabets: tuple[tuple[int, ...], ...],
    signs: tuple[int, ...],
    frequency: int = 1,
    offset: int = 0,
) -> int:
    """Decode j when the signed factor exponents sum to frequency*j+offset."""

    if not (
        len(factor_values) == len(exponent_alphabets) == len(signs)
    ):
        raise ValueError("factor values, alphabets, and signs must align")
    if not factor_values:
        raise ValueError("at least one factor is required")
    if any(sign not in (-1, 1) for sign in signs):
        raise ValueError("every factor sign must be plus or minus one")
    frequency %= subgroup_order
    if not frequency:
        raise ValueError("frequency must be nonzero modulo the subgroup order")

    exponent_sum = 0
    for value, alphabet, sign in zip(
        factor_values, exponent_alphabets, signs, strict=True
    ):
        table = public_exponent_table(subgroup_order, alphabet)
        if value not in table:
            raise ValueError("a factor value is outside its public alphabet")
        exponent_sum += sign * table[value]
    return (
        (exponent_sum - offset)
        * pow(frequency, -1, subgroup_order)
    ) % subgroup_order


def a044_decoder_certificate(
    subgroup_order: int,
    block_size: int,
) -> tuple[int, int]:
    """Return decoded point count and total public alphabet size for A044."""

    denominator, numerator = mixed_radix_exponent_pair(
        subgroup_order, block_size
    )
    alphabets = (
        tuple(sorted(set(numerator))),
        tuple(sorted(set(denominator))),
    )
    decoded = 0
    for index in range(subgroup_order):
        values = (
            cyclotomic_power_coefficients(
                subgroup_order, numerator[index]
            ),
            cyclotomic_power_coefficients(
                subgroup_order, denominator[index]
            ),
        )
        if decode_scalar_from_public_factor_values(
            subgroup_order,
            values,
            alphabets,
            (1, -1),
        ) == index:
            decoded += 1
    return decoded, sum(map(len, alphabets))


def a045_binary_decoder_certificate(
    subgroup_order: int,
) -> tuple[int, int]:
    """Return decoded point count and total alphabet size for binary factors."""

    radices, _ = binary_radix_parameters(subgroup_order)
    factors = digit_factor_exponents(subgroup_order, radices)
    alphabets = tuple(
        tuple(sorted(set(factor))) for factor in factors
    )
    decoded = 0
    for index in range(subgroup_order):
        values = tuple(
            cyclotomic_power_coefficients(
                subgroup_order, factor[index]
            )
            for factor in factors
        )
        if decode_scalar_from_public_factor_values(
            subgroup_order,
            values,
            alphabets,
            (1,) * len(factors),
        ) == index:
            decoded += 1
    return decoded, sum(map(len, alphabets))


def main() -> None:
    a044_points, a044_alphabet = a044_decoder_certificate(11, 3)
    a045_points, a045_alphabet = a045_binary_decoder_certificate(101)
    print(
        f"A044_order11=(decoded={a044_points}, alphabet={a044_alphabet}), "
        f"A045_order101=(decoded={a045_points}, alphabet={a045_alphabet})"
    )


if __name__ == "__main__":
    main()
