"""
relation_rank.py - Exact affine relation ranks over a prime field.

Sub-goal: P2.2 / SG-13
Inputs:   verified affine relations among typed source-label logarithms
Outputs:  exact affine dimension and a parametric solution
Runtime:  polynomial in the transcript size and log of the prime modulus
Validated against: hand-computed chain, collision, and inconsistency fixtures
"""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Iterable, Mapping, Sequence


def _check_prime_field_modulus(modulus: int) -> None:
    if modulus < 2:
        raise ValueError("modulus must be at least 2")


def rref_mod(
    rows: Sequence[Sequence[int]],
    modulus: int,
) -> tuple[list[list[int]], tuple[int, ...]]:
    """Return reduced row-echelon form and pivot columns modulo ``modulus``."""

    _check_prime_field_modulus(modulus)
    matrix = [[value % modulus for value in row] for row in rows]
    if not matrix:
        return [], ()
    width = len(matrix[0])
    if any(len(row) != width for row in matrix):
        raise ValueError("all rows must have the same width")

    pivot_columns: list[int] = []
    pivot_row = 0
    for column in range(width):
        candidate = next(
            (index for index in range(pivot_row, len(matrix)) if matrix[index][column]),
            None,
        )
        if candidate is None:
            continue
        matrix[pivot_row], matrix[candidate] = matrix[candidate], matrix[pivot_row]
        inverse = pow(matrix[pivot_row][column], -1, modulus)
        matrix[pivot_row] = [
            value * inverse % modulus for value in matrix[pivot_row]
        ]
        for index, row in enumerate(matrix):
            if index == pivot_row or row[column] == 0:
                continue
            factor = row[column]
            matrix[index] = [
                (left - factor * right) % modulus
                for left, right in zip(row, matrix[pivot_row], strict=True)
            ]
        pivot_columns.append(column)
        pivot_row += 1
        if pivot_row == len(matrix):
            break
    return matrix, tuple(pivot_columns)


def rank_mod(rows: Sequence[Sequence[int]], modulus: int) -> int:
    """Return the row rank modulo ``modulus``."""

    _, pivots = rref_mod(rows, modulus)
    return len(pivots)


def affine_parametrization(
    variable_count: int,
    coefficient_rows: Sequence[Sequence[int]],
    right_hand_side: Sequence[int],
    modulus: int,
) -> tuple[list[int], list[list[int]]]:
    """Parametrize a consistent affine system ``A z = b`` over ``F_modulus``.

    The return value is ``(particular, basis)``. Every solution is the
    particular solution plus an arbitrary linear combination of the basis
    vectors.
    """

    _check_prime_field_modulus(modulus)
    if variable_count < 0:
        raise ValueError("variable_count must be nonnegative")
    if len(coefficient_rows) != len(right_hand_side):
        raise ValueError("coefficient row and right-hand-side counts differ")
    if any(len(row) != variable_count for row in coefficient_rows):
        raise ValueError("coefficient row width does not match variable_count")
    if not coefficient_rows:
        particular = [0] * variable_count
        basis = [
            [int(index == coordinate) for index in range(variable_count)]
            for coordinate in range(variable_count)
        ]
        return particular, basis

    augmented = [
        [*row, value]
        for row, value in zip(coefficient_rows, right_hand_side, strict=True)
    ]
    reduced, pivots = rref_mod(augmented, modulus)
    for row in reduced:
        if all(value == 0 for value in row[:variable_count]) and row[-1] != 0:
            raise ValueError("affine relation system is inconsistent")

    variable_pivots = tuple(column for column in pivots if column < variable_count)
    if len(variable_pivots) != len(pivots):
        raise ValueError("affine relation system is inconsistent")
    pivot_to_row = {column: index for index, column in enumerate(variable_pivots)}
    free_columns = [
        column for column in range(variable_count) if column not in pivot_to_row
    ]

    particular = [0] * variable_count
    for pivot, row_index in pivot_to_row.items():
        particular[pivot] = reduced[row_index][-1] % modulus

    basis: list[list[int]] = []
    for free in free_columns:
        vector = [0] * variable_count
        vector[free] = 1
        for pivot, row_index in pivot_to_row.items():
            vector[pivot] = -reduced[row_index][free] % modulus
        basis.append(vector)
    return particular, basis


def affine_dimension(
    variable_count: int,
    coefficient_rows: Sequence[Sequence[int]],
    right_hand_side: Sequence[int],
    modulus: int,
) -> int:
    """Return the dimension of a consistent affine solution space."""

    _, basis = affine_parametrization(
        variable_count,
        coefficient_rows,
        right_hand_side,
        modulus,
    )
    return len(basis)


@dataclass
class AffineRelationTrace:
    """A dense exact transcript model for relation-rank audit fixtures."""

    modulus: int
    coefficient_rows: list[list[int]] = field(default_factory=list)
    right_hand_side: list[int] = field(default_factory=list)
    labels: list[str] = field(default_factory=list)
    prefix_dimensions: list[int] = field(default_factory=list)

    def __post_init__(self) -> None:
        _check_prime_field_modulus(self.modulus)

    @property
    def variable_count(self) -> int:
        return len(self.labels)

    def _record_dimension(self) -> int:
        dimension = self.dimension()
        self.prefix_dimensions.append(dimension)
        return dimension

    def _append_label(self, name: str) -> int:
        if name in self.labels:
            raise ValueError(f"duplicate label name: {name}")
        self.labels.append(name)
        for row in self.coefficient_rows:
            row.append(0)
        return self.variable_count - 1

    def add_raw_label(self, name: str) -> int:
        output = self._append_label(name)
        self._record_dimension()
        return output

    def add_relation(
        self,
        coefficients: Mapping[int, int],
        right_hand_side: int = 0,
    ) -> int:
        row = [0] * self.variable_count
        for index, coefficient in coefficients.items():
            if not 0 <= index < self.variable_count:
                raise IndexError(f"label index outside transcript: {index}")
            row[index] = (row[index] + coefficient) % self.modulus
        candidate_rows = [*self.coefficient_rows, row]
        candidate_rhs = [*self.right_hand_side, right_hand_side % self.modulus]
        affine_parametrization(
            self.variable_count,
            candidate_rows,
            candidate_rhs,
            self.modulus,
        )
        self.coefficient_rows.append(row)
        self.right_hand_side.append(right_hand_side % self.modulus)
        return self._record_dimension()

    def add_generated_label(
        self,
        name: str,
        terms: Mapping[int, int],
        constant: int = 0,
    ) -> int:
        output = self._append_label(name)
        relation = {output: 1}
        for index, coefficient in terms.items():
            relation[index] = relation.get(index, 0) - coefficient
        self.add_relation(relation, constant)
        return output

    def dimension(self) -> int:
        return affine_dimension(
            self.variable_count,
            self.coefficient_rows,
            self.right_hand_side,
            self.modulus,
        )

    def parametrization(self) -> tuple[list[int], list[list[int]]]:
        return affine_parametrization(
            self.variable_count,
            self.coefficient_rows,
            self.right_hand_side,
            self.modulus,
        )

    def maximum_prefix_dimension(self) -> int:
        return max(self.prefix_dimensions, default=0)

    def evaluate_relations(self, logarithms: Iterable[int]) -> bool:
        values = [value % self.modulus for value in logarithms]
        if len(values) != self.variable_count:
            raise ValueError("logarithm vector width does not match transcript")
        return all(
            sum(coefficient * value for coefficient, value in zip(row, values, strict=True))
            % self.modulus
            == target
            for row, target in zip(
                self.coefficient_rows,
                self.right_hand_side,
                strict=True,
            )
        )
