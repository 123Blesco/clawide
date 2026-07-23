"""Finite certificates for A041's polynomial feature-algebra barrier."""

from __future__ import annotations

from math import comb

from probe_multifeature_galois_span import (
    galois_span_obstruction_resultant,
    prime_field_character_vector,
    rational_rank,
    span_contains_mod_prime,
)


def total_degree_exponents(
    variable_count: int, maximum_degree: int
) -> tuple[tuple[int, ...], ...]:
    """Enumerate exponent vectors of total degree at most maximum_degree."""

    if variable_count < 0:
        raise ValueError("variable_count must be nonnegative")
    if maximum_degree < 0:
        raise ValueError("maximum_degree must be nonnegative")

    def extend(
        remaining_variables: int, remaining_degree: int
    ) -> tuple[tuple[int, ...], ...]:
        if remaining_variables == 0:
            return ((),)
        return tuple(
            (exponent,) + suffix
            for exponent in range(remaining_degree + 1)
            for suffix in extend(
                remaining_variables - 1,
                remaining_degree - exponent,
            )
        )

    exponents = extend(variable_count, maximum_degree)
    expected = comb(variable_count + maximum_degree, variable_count)
    if len(exponents) != expected:
        raise AssertionError("monomial enumeration count was incorrect")
    return exponents


def monomial_evaluation_columns(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
) -> tuple[tuple[int, ...], ...]:
    """Evaluate every total-degree-bounded monomial on integer features."""

    if not features:
        raise ValueError("at least one feature is required")
    point_count = len(features[0])
    if point_count == 0:
        raise ValueError("features must be nonempty")
    if any(len(feature) != point_count for feature in features):
        raise ValueError("features must have equal length")
    columns: list[tuple[int, ...]] = []
    for exponents in total_degree_exponents(
        len(features), maximum_degree
    ):
        columns.append(
            tuple(
                _monomial_value(features, exponents, point)
                for point in range(point_count)
            )
        )
    return tuple(columns)


def _monomial_value(
    features: tuple[tuple[int, ...], ...],
    exponents: tuple[int, ...],
    point: int,
) -> int:
    value = 1
    for feature, exponent in zip(features, exponents, strict=True):
        value *= feature[point] ** exponent
    return value


def evaluation_hilbert_rank(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
) -> int:
    """Return the rational dimension of the degree-bounded evaluation space."""

    return rational_rank(
        monomial_evaluation_columns(features, maximum_degree)
    )


def evaluation_hilbert_profile(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
) -> tuple[int, ...]:
    """Return evaluation-space ranks in degrees 0 through maximum_degree."""

    return tuple(
        evaluation_hilbert_rank(features, degree)
        for degree in range(maximum_degree + 1)
    )


def distinct_joint_feature_count(
    features: tuple[tuple[int, ...], ...],
) -> int:
    """Return the number of distinct joint feature tuples."""

    if not features:
        raise ValueError("at least one feature is required")
    point_count = len(features[0])
    if any(len(feature) != point_count for feature in features):
        raise ValueError("features must have equal length")
    return len(
        {
            tuple(feature[point] for feature in features)
            for point in range(point_count)
        }
    )


def minimum_dimension_degree(
    variable_count: int, point_count: int
) -> int:
    """Return the least D with binomial(variable_count + D, D) >= points."""

    if variable_count <= 0:
        raise ValueError("variable_count must be positive")
    if point_count <= 0:
        raise ValueError("point_count must be positive")
    degree = 0
    while comb(variable_count + degree, degree) < point_count:
        degree += 1
    return degree


def unital_degree_obstruction_resultant(
    features: tuple[tuple[int, ...], ...],
    maximum_degree: int,
) -> tuple[int, tuple[int, ...], int]:
    """Return Hilbert rank, a sum-zero annihilator, and its resultant."""

    columns = monomial_evaluation_columns(features, maximum_degree)
    rank = rational_rank(columns)
    point_count = len(columns[0])
    if rank >= point_count:
        raise ValueError("degree-bounded evaluation space is already full")
    annihilator, resultant = galois_span_obstruction_resultant(columns)
    if sum(annihilator):
        raise AssertionError("annihilator did not kill the constant column")
    return rank, annihilator, resultant


def minimum_character_degree_mod_prime(
    features: tuple[tuple[int, ...], ...],
    characteristic: int,
    maximum_degree: int,
    frequency: int = 1,
) -> int | None:
    """Return the first degree whose evaluation code contains a character."""

    point_count = len(features[0])
    target = prime_field_character_vector(
        point_count, characteristic, frequency
    )
    for degree in range(maximum_degree + 1):
        columns = monomial_evaluation_columns(features, degree)
        if span_contains_mod_prime(columns, target, characteristic):
            return degree
    return None


def main() -> None:
    x_feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    y_feature = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
    features = (x_feature, y_feature)
    profile = evaluation_hilbert_profile(features, 4)
    rank, annihilator, resultant = unital_degree_obstruction_resultant(
        features, 3
    )
    print(
        f"joint_tuples={distinct_joint_feature_count(features)}, "
        f"hilbert_profile={profile}, degree_3_rank={rank}, "
        f"support(lambda)={sum(value != 0 for value in annihilator)}, "
        f"sum(lambda)={sum(annihilator)}, "
        f"resultant_bits={abs(resultant).bit_length()}, "
        f"23_divides={resultant % 23 == 0}, "
        f"min_degree_mod_23={minimum_character_degree_mod_prime(features, 23, 4)}, "
        f"min_degree_mod_67={minimum_character_degree_mod_prime(features, 67, 4)}"
    )


if __name__ == "__main__":
    main()
