"""Finite certificates for A042's piecewise polynomial character barrier."""

from __future__ import annotations

from itertools import combinations
from math import comb

from probe_multifeature_galois_span import (
    prime_field_character_vector,
    primitive_integer_annihilator,
    span_contains_mod_prime,
)
from probe_polynomial_feature_algebra import monomial_evaluation_columns
from probe_spectral_defect import cyclotomic_feature_resultant


def piecewise_monomial_capacity(
    variable_count: int, maximum_degree: int, branch_count: int
) -> int:
    """Return B * binomial(m + D, m), A042's characteristic-zero capacity."""

    if variable_count <= 0:
        raise ValueError("variable_count must be positive")
    if maximum_degree < 0:
        raise ValueError("maximum_degree must be nonnegative")
    if branch_count <= 0:
        raise ValueError("branch_count must be positive")
    return branch_count * comb(
        variable_count + maximum_degree, variable_count
    )


def subset_degree_obstruction_resultant(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
    subset: tuple[int, ...],
) -> tuple[tuple[int, ...], int]:
    """Return a full-length annihilator and resultant for one row subset."""

    if not subset:
        raise ValueError("subset must be nonempty")
    point_count = len(features[0])
    if any(index < 0 or index >= point_count for index in subset):
        raise ValueError("subset index is out of range")
    if len(set(subset)) != len(subset):
        raise ValueError("subset indices must be distinct")
    columns = monomial_evaluation_columns(features, maximum_degree)
    restricted = tuple(
        tuple(column[index] for index in subset) for column in columns
    )
    local_annihilator = primitive_integer_annihilator(restricted)
    full_annihilator = [0] * point_count
    for index, value in zip(subset, local_annihilator, strict=True):
        full_annihilator[index] = value
    result = tuple(full_annihilator)
    if sum(result):
        raise AssertionError("annihilator did not kill the constant monomial")
    resultant = cyclotomic_feature_resultant(result)
    if resultant == 0:
        raise AssertionError("subset annihilator had zero resultant")
    return result, resultant


def maximum_character_agreement_mod_prime(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
    characteristic: int,
    frequency: int = 1,
) -> tuple[int, tuple[int, ...]]:
    """Brute-force the largest subset fitted by a degree-bounded polynomial."""

    point_count = len(features[0])
    columns = monomial_evaluation_columns(features, maximum_degree)
    target = prime_field_character_vector(
        point_count, characteristic, frequency
    )
    for size in range(point_count, 0, -1):
        for subset in combinations(range(point_count), size):
            restricted_columns = tuple(
                tuple(column[index] for index in subset)
                for column in columns
            )
            restricted_target = tuple(target[index] for index in subset)
            if span_contains_mod_prime(
                restricted_columns,
                restricted_target,
                characteristic,
            ):
                return size, subset
    raise AssertionError("a one-point interpolation must always exist")


def agreement_profile_mod_prime(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
    characteristic: int,
) -> tuple[int, ...]:
    """Return maximum agreement sizes in degrees 0 through maximum_degree."""

    return tuple(
        maximum_character_agreement_mod_prime(
            features, degree, characteristic
        )[0]
        for degree in range(maximum_degree + 1)
    )


def main() -> None:
    x_feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    y_feature = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
    features = (x_feature, y_feature)
    witness = (0, 1, 4, 5)
    _, resultant = subset_degree_obstruction_resultant(features, 1, witness)
    print(
        f"profile_mod_23={agreement_profile_mod_prime(features, 3, 23)}, "
        f"profile_mod_331={agreement_profile_mod_prime(features, 3, 331)}, "
        f"degree_1_witness={witness}, "
        f"witness_resultant_bits={abs(resultant).bit_length()}, "
        f"23_divides={resultant % 23 == 0}, "
        f"331_divides={resultant % 331 == 0}"
    )


if __name__ == "__main__":
    main()
