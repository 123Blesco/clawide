"""Finite certificates for A040's multi-feature Galois-span barrier."""

from __future__ import annotations

from fractions import Fraction
from itertools import combinations
from math import gcd

from probe_spectral_defect import (
    bareiss_determinant,
    cyclotomic_feature_resultant,
)
from probe_translation_filter import element_of_order_r_in_prime_field


def rational_rank(columns: tuple[tuple[int, ...], ...]) -> int:
    """Return the rank over Q of equally sized integer columns."""

    if not columns:
        return 0
    row_count = len(columns[0])
    if any(len(column) != row_count for column in columns):
        raise ValueError("columns must have equal length")
    matrix = [
        [Fraction(column[row]) for column in columns]
        for row in range(row_count)
    ]
    rank = 0
    for column_index in range(len(columns)):
        pivot = next(
            (
                row
                for row in range(rank, row_count)
                if matrix[row][column_index]
            ),
            None,
        )
        if pivot is None:
            continue
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        pivot_value = matrix[rank][column_index]
        matrix[rank] = [value / pivot_value for value in matrix[rank]]
        for row in range(row_count):
            if row == rank or not matrix[row][column_index]:
                continue
            factor = matrix[row][column_index]
            matrix[row] = [
                matrix[row][inner] - factor * matrix[rank][inner]
                for inner in range(len(columns))
            ]
        rank += 1
    return rank


def modular_rank(
    columns: tuple[tuple[int, ...], ...], characteristic: int
) -> int:
    """Return the rank over a prime field."""

    if not columns:
        return 0
    row_count = len(columns[0])
    if any(len(column) != row_count for column in columns):
        raise ValueError("columns must have equal length")
    matrix = [
        [column[row] % characteristic for column in columns]
        for row in range(row_count)
    ]
    rank = 0
    for column_index in range(len(columns)):
        pivot = next(
            (
                row
                for row in range(rank, row_count)
                if matrix[row][column_index]
            ),
            None,
        )
        if pivot is None:
            continue
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        inverse = pow(matrix[rank][column_index], -1, characteristic)
        matrix[rank] = [
            value * inverse % characteristic for value in matrix[rank]
        ]
        for row in range(row_count):
            if row == rank or not matrix[row][column_index]:
                continue
            factor = matrix[row][column_index]
            matrix[row] = [
                (
                    matrix[row][inner]
                    - factor * matrix[rank][inner]
                )
                % characteristic
                for inner in range(len(columns))
            ]
        rank += 1
    return rank


def span_contains_mod_prime(
    columns: tuple[tuple[int, ...], ...],
    target: tuple[int, ...],
    characteristic: int,
) -> bool:
    """Return whether target is in the prime-field span of columns."""

    if columns and any(len(column) != len(target) for column in columns):
        raise ValueError("target and columns must have equal length")
    return modular_rank(columns + (target,), characteristic) == modular_rank(
        columns, characteristic
    )


def solve_span_coefficients_mod_prime(
    columns: tuple[tuple[int, ...], ...],
    target: tuple[int, ...],
    characteristic: int,
) -> tuple[int, ...] | None:
    """Return one coefficient vector for target, or None if none exists."""

    if not columns:
        return () if not any(value % characteristic for value in target) else None
    if any(len(column) != len(target) for column in columns):
        raise ValueError("target and columns must have equal length")
    variable_count = len(columns)
    matrix = [
        [
            *(column[row] % characteristic for column in columns),
            target[row] % characteristic,
        ]
        for row in range(len(target))
    ]
    pivot_row = 0
    pivot_columns: list[int] = []
    for column_index in range(variable_count):
        pivot = next(
            (
                row
                for row in range(pivot_row, len(matrix))
                if matrix[row][column_index]
            ),
            None,
        )
        if pivot is None:
            continue
        matrix[pivot_row], matrix[pivot] = matrix[pivot], matrix[pivot_row]
        inverse = pow(matrix[pivot_row][column_index], -1, characteristic)
        matrix[pivot_row] = [
            value * inverse % characteristic
            for value in matrix[pivot_row]
        ]
        for row in range(len(matrix)):
            if row == pivot_row or not matrix[row][column_index]:
                continue
            factor = matrix[row][column_index]
            matrix[row] = [
                (
                    matrix[row][inner]
                    - factor * matrix[pivot_row][inner]
                )
                % characteristic
                for inner in range(variable_count + 1)
            ]
        pivot_columns.append(column_index)
        pivot_row += 1
    if any(
        not any(row[:variable_count]) and row[variable_count]
        for row in matrix
    ):
        return None
    solution = [0] * variable_count
    for row, column_index in enumerate(pivot_columns):
        solution[column_index] = matrix[row][variable_count]
    result = tuple(solution)
    if any(
        sum(
            coefficient * column[row]
            for coefficient, column in zip(result, columns, strict=True)
        )
        % characteristic
        != target[row] % characteristic
        for row in range(len(target))
    ):
        raise AssertionError("modular span solution did not verify")
    return result


def independent_rational_columns(
    columns: tuple[tuple[int, ...], ...],
) -> tuple[tuple[int, ...], ...]:
    """Select a rational basis from a list of integer columns."""

    basis: list[tuple[int, ...]] = []
    current_rank = 0
    for column in columns:
        candidate = tuple(basis) + (column,)
        candidate_rank = rational_rank(candidate)
        if candidate_rank > current_rank:
            basis.append(column)
            current_rank = candidate_rank
    return tuple(basis)


def primitive_integer_annihilator(
    columns: tuple[tuple[int, ...], ...],
) -> tuple[int, ...]:
    """Construct a sparse primitive integer vector annihilating columns."""

    if not columns:
        return (1,)
    row_count = len(columns[0])
    if any(len(column) != row_count for column in columns):
        raise ValueError("columns must have equal length")
    basis = independent_rational_columns(columns)
    dimension = len(basis)
    if dimension >= row_count:
        raise ValueError("rational span must be a proper subspace")
    if dimension == 0:
        return (1,) + (0,) * (row_count - 1)

    pivot_rows: tuple[int, ...] | None = None
    for rows in combinations(range(row_count), dimension):
        minor = tuple(
            tuple(basis[column][row] for column in range(dimension))
            for row in rows
        )
        if bareiss_determinant(minor):
            pivot_rows = rows
            break
    if pivot_rows is None:
        raise AssertionError("no full-rank row minor found")
    extra_row = next(row for row in range(row_count) if row not in pivot_rows)
    support_rows = pivot_rows + (extra_row,)
    values: list[int] = []
    for omitted in range(dimension + 1):
        minor_rows = tuple(
            support_rows[index]
            for index in range(dimension + 1)
            if index != omitted
        )
        minor = tuple(
            tuple(basis[column][row] for column in range(dimension))
            for row in minor_rows
        )
        values.append(((-1) ** omitted) * bareiss_determinant(minor))
    common = 0
    for value in values:
        common = gcd(common, abs(value))
    if common == 0:
        raise AssertionError("cofactor annihilator vanished")
    values = [value // common for value in values]
    first_nonzero = next(value for value in values if value)
    if first_nonzero < 0:
        values = [-value for value in values]
    annihilator = [0] * row_count
    for row, value in zip(support_rows, values, strict=True):
        annihilator[row] = value
    result = tuple(annihilator)
    for column in columns:
        if sum(left * right for left, right in zip(result, column, strict=True)):
            raise AssertionError("constructed vector did not annihilate a column")
    if len(set(result)) == 1:
        raise AssertionError("annihilator was constant")
    return result


def galois_span_obstruction_resultant(
    columns: tuple[tuple[int, ...], ...],
) -> tuple[tuple[int, ...], int]:
    """Return an annihilator and its nonzero cyclotomic resultant."""

    annihilator = primitive_integer_annihilator(columns)
    resultant = cyclotomic_feature_resultant(annihilator)
    if resultant == 0:
        raise AssertionError("nonconstant annihilator had zero resultant")
    return annihilator, resultant


def translated_feature_dictionary(
    features: tuple[tuple[int, ...], ...],
) -> tuple[tuple[int, ...], ...]:
    """Return every cyclic translate of every feature."""

    if not features:
        return ()
    r = len(features[0])
    if any(len(feature) != r for feature in features):
        raise ValueError("features must have equal length")
    return tuple(
        tuple(feature[(index + shift) % r] for index in range(r))
        for feature in features
        for shift in range(r)
    )


def prime_field_character_vector(
    r: int, characteristic: int, frequency: int = 1
) -> tuple[int, ...]:
    """Return (zeta^(frequency*j))_j in a prime-field target."""

    root = element_of_order_r_in_prime_field(r, characteristic)
    return tuple(
        pow(root, frequency * index % r, characteristic)
        for index in range(r)
    )


def main() -> None:
    x_feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    y_feature = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)
    dictionary = translated_feature_dictionary((x_feature, y_feature))
    support = (0, 1, 2, 3, 8, 11, 15, 16)
    probes = tuple(dictionary[index] for index in support)
    target = prime_field_character_vector(11, 23)
    coefficients = solve_span_coefficients_mod_prime(probes, target, 23)
    annihilator, resultant = galois_span_obstruction_resultant(probes)
    print(
        f"probes={len(probes)}, rank_Q={rational_rank(probes)}, "
        f"support(lambda)={sum(value != 0 for value in annihilator)}, "
        f"resultant_bits={abs(resultant).bit_length()}, "
        f"23_divides={resultant % 23 == 0}, "
        f"coefficients_mod_23={coefficients}"
    )


if __name__ == "__main__":
    main()
