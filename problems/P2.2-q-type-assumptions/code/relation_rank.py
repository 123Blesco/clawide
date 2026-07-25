"""
relation_rank.py - Exact affine relation ranks over a prime field.

Sub-goal: P2.2 / SG-15 and SG-17
Inputs:   verified affine relations among typed source-label logarithms
Outputs:  exact affine dimension and a parametric solution
Runtime:  polynomial in the transcript size and log of a certified < 2^64
          prime modulus (the executable fixtures use toy fields)
Validated against: hand-computed chain, collision, and inconsistency fixtures

Every accepted modulus is proved prime by deterministic Miller--Rabin with the
complete 64-bit witness set. Larger moduli are rejected rather than silently
treated as fields; the asymptotic paper proof is independent of this toy audit
implementation.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Iterable, Mapping, Sequence


def _check_prime_field_modulus(modulus: int) -> None:
    if isinstance(modulus, bool) or not isinstance(modulus, int):
        raise TypeError("modulus must be an integer")
    if modulus < 2:
        raise ValueError("modulus must be a prime at least 2")
    if modulus >= 1 << 64:
        raise ValueError("modulus must be a certified prime smaller than 2^64")

    small_primes = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)
    if modulus in small_primes:
        return
    if any(modulus % prime == 0 for prime in small_primes):
        raise ValueError("modulus must be prime")

    odd_part = modulus - 1
    power_of_two = 0
    while odd_part % 2 == 0:
        odd_part //= 2
        power_of_two += 1

    # Complete deterministic Miller--Rabin witness set for n < 2^64.
    for witness in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        base = witness % modulus
        if base == 0:
            continue
        value = pow(base, odd_part, modulus)
        if value in (1, modulus - 1):
            continue
        for _ in range(power_of_two - 1):
            value = value * value % modulus
            if value == modulus - 1:
                break
        else:
            raise ValueError("modulus must be prime")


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


def moment_curve_annihilator(
    coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> list[int]:
    """Return a nonzero annihilator of a low-dimensional power-ladder trace.

    ``coefficient_rows`` is a matrix ``M`` with one row for each of
    ``H, X_1, ..., X_q``.  The result is a nonzero vector ``lambda``
    satisfying ``lambda^T M = 0``.  Such a vector exists exactly when the row
    count is larger than the rank of ``M``.
    """

    _check_prime_field_modulus(modulus)
    if not coefficient_rows:
        raise ValueError("the power-ladder matrix must have at least one row")
    width = len(coefficient_rows[0])
    if any(len(row) != width for row in coefficient_rows):
        raise ValueError("all power-ladder rows must have the same width")
    transpose = [
        [row[column] for row in coefficient_rows]
        for column in range(width)
    ]
    _, basis = affine_parametrization(
        len(coefficient_rows),
        transpose,
        [0] * width,
        modulus,
    )
    if not basis:
        raise ValueError("the power-ladder matrix has full row rank")
    annihilator = basis[0]
    if not any(annihilator):
        raise AssertionError("nullspace basis unexpectedly contains zero")
    return annihilator


def moment_curve_candidates_bruteforce(
    coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> list[int]:
    """Enumerate toy roots of the CAT power-ladder annihilator.

    This is a validation helper, not the asymptotic root-finding algorithm
    used in the proof.  Its runtime is ``O(modulus * q)`` and it is therefore
    intentionally restricted to toy prime fields.
    """

    annihilator = moment_curve_annihilator(coefficient_rows, modulus)
    return [
        candidate
        for candidate in range(modulus)
        if sum(
            coefficient * pow(candidate, degree, modulus)
            for degree, coefficient in enumerate(annihilator)
        )
        % modulus
        == 0
    ]


def toy_perfect_solver_response(
    query_exponents: Sequence[int],
    modulus: int,
) -> tuple[int, int] | None:
    """Evaluate the deterministic perfect solver in a toy exponent model.

    Group elements are represented by their discrete logarithms to a fixed
    generator. This validation helper deliberately brute-forces the hidden
    exponent and must not be confused with an implementable group algorithm.
    """

    _check_prime_field_modulus(modulus)
    if len(query_exponents) < 2:
        raise ValueError("a q-SDH query must contain H and at least X_1")
    query = [value % modulus for value in query_exponents]
    base = query[0]
    if base == 0:
        return None
    candidates = [
        candidate
        for candidate in range(modulus)
        if all(
            query[degree] == base * pow(candidate, degree, modulus) % modulus
            for degree in range(1, len(query))
        )
    ]
    if not candidates:
        return None
    if len(candidates) != 1:
        raise AssertionError("a nonidentity base produced multiple hidden exponents")
    hidden = candidates[0]
    offset = 0 if hidden else 1
    response_exponent = base * pow(hidden + offset, -1, modulus) % modulus
    return offset, response_exponent


def toy_cat_solver_response(
    coefficient_rows: Sequence[Sequence[int]],
    query_exponents: Sequence[int],
    modulus: int,
) -> tuple[int, int] | None:
    """Evaluate the CAT root-list simulator in the same toy exponent model.

    For a valid certified trace, the actual query-log vector lies in the column
    span of ``coefficient_rows``. The helper obtains candidates only from the
    annihilator and then performs the exact group-equation checks from the
    proof. Its output is therefore certificate-independent whenever the trace
    premise holds.
    """

    _check_prime_field_modulus(modulus)
    if len(query_exponents) < 2:
        raise ValueError("a q-SDH query must contain H and at least X_1")
    if len(coefficient_rows) != len(query_exponents):
        raise ValueError("coefficient rows must match H, X_1, ..., X_q")
    query = [value % modulus for value in query_exponents]
    base = query[0]
    if base == 0:
        return None
    passing = [
        candidate
        for candidate in moment_curve_candidates_bruteforce(
            coefficient_rows,
            modulus,
        )
        if all(
            query[degree] == base * pow(candidate, degree, modulus) % modulus
            for degree in range(1, len(query))
        )
    ]
    if not passing:
        return None
    if len(passing) != 1:
        raise AssertionError("group verification accepted multiple candidates")
    hidden = passing[0]
    offset = 0 if hidden else 1
    response_exponent = base * pow(hidden + offset, -1, modulus) % modulus
    return offset, response_exponent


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
