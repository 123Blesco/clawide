"""Finite certificates for A043's Galois--Schur denominator barrier."""

from __future__ import annotations

from itertools import combinations
from math import comb

from probe_multifeature_galois_span import (
    prime_field_character_vector,
    primitive_integer_annihilator,
    rational_rank,
    span_contains_mod_prime,
)
from probe_polynomial_feature_algebra import monomial_evaluation_columns
from probe_spectral_defect import cyclotomic_feature_resultant


def schur_power_capacity(interface_width: int, schur_degree: int) -> int:
    """Return dim Sym^D(Q^w), the universal D-th Schur-power cap."""

    if interface_width <= 0:
        raise ValueError("interface_width must be positive")
    if schur_degree < 0:
        raise ValueError("schur_degree must be nonnegative")
    return comb(interface_width + schur_degree - 1, interface_width - 1)


def projective_denominator_rank_bound(
    subgroup_order: int,
    branch_size: int,
    projective_orbit_size: int,
) -> int:
    """Return min(|S|, 1 + (r - 1)/e), A043's exact orbit bound."""

    if subgroup_order < 3:
        raise ValueError("subgroup_order must be at least three")
    if branch_size <= 0 or branch_size > subgroup_order:
        raise ValueError("branch_size must lie between one and subgroup_order")
    if projective_orbit_size <= 0:
        raise ValueError("projective_orbit_size must be positive")
    if (subgroup_order - 1) % projective_orbit_size:
        raise ValueError("projective_orbit_size must divide r - 1")
    stabilizer_size = (subgroup_order - 1) // projective_orbit_size
    return min(branch_size, stabilizer_size + 1)


def uniform_piecewise_schur_bound(
    subgroup_order: int,
    branch_count: int,
    projective_orbit_size: int,
) -> int:
    """Return the minimum uniform Schur-code dimension forced by A043."""

    if branch_count <= 0 or branch_count > subgroup_order:
        raise ValueError("branch_count must lie between one and subgroup_order")
    largest_branch = (subgroup_order + branch_count - 1) // branch_count
    return projective_denominator_rank_bound(
        subgroup_order,
        largest_branch,
        projective_orbit_size,
    )


def weighted_subset_obstruction_resultant(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
    denominator: tuple[int, ...],
    subset: tuple[int, ...],
) -> tuple[tuple[int, ...], int]:
    """Return the weighted annihilator and resultant for a fixed denominator."""

    if not features:
        raise ValueError("features must be nonempty")
    point_count = len(features[0])
    if len(denominator) != point_count:
        raise ValueError("denominator and features must have equal length")
    if any(value == 0 for value in denominator):
        raise ValueError("denominator must have full support over the integers")
    if not subset:
        raise ValueError("subset must be nonempty")
    if len(set(subset)) != len(subset):
        raise ValueError("subset indices must be distinct")
    if any(index < 0 or index >= point_count for index in subset):
        raise ValueError("subset index is out of range")

    columns = monomial_evaluation_columns(features, maximum_degree)
    if rational_rank(columns + (denominator,)) != rational_rank(columns):
        raise ValueError("denominator must belong to the evaluation code")
    restricted = tuple(
        tuple(column[index] for index in subset) for column in columns
    )
    local_annihilator = primitive_integer_annihilator(restricted)
    full_annihilator = [0] * point_count
    for index, value in zip(subset, local_annihilator, strict=True):
        full_annihilator[index] = value
    weighted = tuple(
        coefficient * value
        for coefficient, value in zip(
            full_annihilator, denominator, strict=True
        )
    )
    if not any(weighted):
        raise AssertionError("weighted annihilator vanished")
    if sum(weighted):
        raise AssertionError("annihilator did not kill the denominator")
    resultant = cyclotomic_feature_resultant(weighted)
    if resultant == 0:
        raise AssertionError("weighted annihilator had zero resultant")
    return weighted, resultant


def maximum_fixed_denominator_agreement_mod_prime(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
    denominator: tuple[int, ...],
    characteristic: int,
    frequency: int = 1,
) -> tuple[int, tuple[int, ...]]:
    """Return the largest subset fitted by P/Q with one fixed Q."""

    point_count = len(features[0])
    if len(denominator) != point_count:
        raise ValueError("denominator and features must have equal length")
    reduced_denominator = tuple(
        value % characteristic for value in denominator
    )
    if any(value == 0 for value in reduced_denominator):
        raise ValueError("denominator vanishes in the target characteristic")
    columns = monomial_evaluation_columns(features, maximum_degree)
    if rational_rank(columns + (denominator,)) != rational_rank(columns):
        raise ValueError("denominator must belong to the evaluation code")
    target = prime_field_character_vector(
        point_count, characteristic, frequency
    )
    weighted_target = tuple(
        left * right % characteristic
        for left, right in zip(
            reduced_denominator, target, strict=True
        )
    )
    for size in range(point_count, 0, -1):
        for subset in combinations(range(point_count), size):
            restricted_columns = tuple(
                tuple(column[index] for index in subset)
                for column in columns
            )
            restricted_target = tuple(
                weighted_target[index] for index in subset
            )
            if span_contains_mod_prime(
                restricted_columns,
                restricted_target,
                characteristic,
            ):
                return size, subset
    raise AssertionError("a one-point rational interpolation must exist")


def main() -> None:
    x_feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    y_feature = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
    features = (x_feature, y_feature)
    denominator = tuple(1 + value for value in x_feature)
    exceptional = maximum_fixed_denominator_agreement_mod_prime(
        features, 1, denominator, 23
    )
    nonexceptional = maximum_fixed_denominator_agreement_mod_prime(
        features, 1, denominator, 353
    )
    weighted, resultant = weighted_subset_obstruction_resultant(
        features, 1, denominator, exceptional[1]
    )
    print(
        f"schur_capacity_w3_D1={schur_power_capacity(3, 1)}, "
        f"orbit_bound_r11_s5_e1="
        f"{projective_denominator_rank_bound(11, 5, 1)}, "
        f"agreement_mod_23={exceptional}, "
        f"agreement_mod_353={nonexceptional}, "
        f"weighted_support={sum(value != 0 for value in weighted)}, "
        f"resultant_bits={abs(resultant).bit_length()}, "
        f"23_divides={resultant % 23 == 0}, "
        f"353_divides={resultant % 353 == 0}"
    )


if __name__ == "__main__":
    main()
