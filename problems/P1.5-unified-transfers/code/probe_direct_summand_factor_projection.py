"""Certificates for A048's direct-summand factor projection."""

from __future__ import annotations

from math import gcd

from probe_calibration_span_decoder import decode_from_calibration_span


def retraction_exponent(group_order: int, subgroup_order: int) -> int:
    """Return the exponent of the identity-preserving subgroup projector."""

    if group_order <= 0 or subgroup_order <= 1:
        raise ValueError("group and subgroup orders must be positive")
    if group_order % subgroup_order:
        raise ValueError("subgroup order must divide the group order")
    cofactor = group_order // subgroup_order
    if gcd(cofactor, subgroup_order) != 1:
        raise ValueError("the subgroup is not a direct primary summand")
    return cofactor * pow(cofactor, -1, subgroup_order)


def cyclic_retraction_exponents(
    group_order: int, subgroup_order: int
) -> tuple[int, ...]:
    """Enumerate power maps that retract a cyclic group onto its subgroup."""

    if group_order % subgroup_order:
        return ()
    return tuple(
        exponent
        for exponent in range(group_order)
        if exponent % subgroup_order == 1
        and (exponent * subgroup_order) % group_order == 0
    )


def project_finite_field_value(
    value: int, field_order: int, subgroup_order: int
) -> int:
    """Project a nonzero prime-field value onto the order-r subgroup."""

    if not 0 < value < field_order:
        raise ValueError("value must be a nonzero canonical field element")
    exponent = retraction_exponent(field_order - 1, subgroup_order)
    return pow(value, exponent, field_order)


def multi_coset_binary_fixture(
    subgroup_order: int = 11,
    field_order: int = 23,
    primitive_root: int = 5,
) -> tuple[
    tuple[tuple[int, ...], ...],
    tuple[tuple[int, ...], ...],
    tuple[int, ...],
    int,
]:
    """Build a signed factor tuple whose first image meets two mu-cosets."""

    if pow(primitive_root, field_order - 1, field_order) != 1:
        raise ValueError("primitive root is not a nonzero field element")
    if cyclic_retraction_exponents(
        field_order - 1, subgroup_order
    ) == ():
        raise ValueError("fixture requires a direct-summand subgroup")

    cofactor = (field_order - 1) // subgroup_order
    h = pow(primitive_root, cofactor, field_order)
    bit_count = (subgroup_order - 1).bit_length()
    signs = (1,) * bit_count + (-1,)
    raw_tuples = []
    projected_tuples = []
    for scalar in range(subgroup_order):
        mask = primitive_root if scalar & 1 else 1
        factors = [
            pow(
                h,
                (1 << bit) * ((scalar >> bit) & 1),
                field_order,
            )
            for bit in range(bit_count)
        ]
        factors[0] = factors[0] * mask % field_order
        raw = tuple(factors) + (mask,)
        projected = tuple(
            project_finite_field_value(
                value, field_order, subgroup_order
            )
            for value in raw
        )
        raw_tuples.append(raw)
        projected_tuples.append(projected)
    return tuple(raw_tuples), tuple(projected_tuples), signs, h


def signed_product(
    values: tuple[int, ...],
    signs: tuple[int, ...],
    modulus: int,
) -> int:
    """Evaluate a signed product in a prime field."""

    result = 1
    for value, sign in zip(values, signs, strict=True):
        term = value if sign == 1 else pow(value, -1, modulus)
        result = result * term % modulus
    return result


def direct_summand_projection_certificate() -> tuple[int, int, int]:
    """Project the multi-coset fixture and decode every source scalar."""

    subgroup_order = 11
    field_order = 23
    raw, projected, signs, h = multi_coset_binary_fixture(
        subgroup_order, field_order
    )
    for scalar, (raw_values, projected_values) in enumerate(
        zip(raw, projected, strict=True)
    ):
        expected = pow(h, scalar, field_order)
        assert signed_product(raw_values, signs, field_order) == expected
        assert (
            signed_product(projected_values, signs, field_order)
            == expected
        )

    calibration_scalars = (0, 1, 2, 4, 8)
    calibration_factors = tuple(
        projected[scalar] for scalar in calibration_scalars
    )
    decoded = sum(
        decode_from_calibration_span(
            subgroup_order,
            calibration_scalars,
            calibration_factors,
            projected[scalar],
            signs,
        )
        == scalar
        for scalar in range(subgroup_order)
    )
    raw_first_cosets = {
        pow(values[0], subgroup_order, field_order) for values in raw
    }
    projected_alphabet = sum(
        len({values[index] for values in projected})
        for index in range(len(signs))
    )
    return decoded, len(raw_first_cosets), projected_alphabet


def main() -> None:
    decoded, first_factor_cosets, alphabet = (
        direct_summand_projection_certificate()
    )
    exponent = retraction_exponent(22, 11)
    obstructed = cyclic_retraction_exponents(18, 3)
    print(
        "r=11, F_23^x order=22, "
        f"retraction_exponent={exponent}, "
        f"decoded={decoded}/11, "
        f"first_factor_cosets={first_factor_cosets}, "
        f"projected_alphabet={alphabet}; "
        f"order18_r3_retractions={len(obstructed)}"
    )


if __name__ == "__main__":
    main()
