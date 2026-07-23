"""Finite-matrix probes for A031's same-characteristic endpoint theorem.

The proof itself is exact linear algebra.  This module exercises its two
constructive branches:

* a prime-to-characteristic matrix of order r has an r-th-root eigenvalue in
  extension degree at most the matrix dimension; and
* a characteristic-p unipotent image M = I + N exposes the scalar in M**x
  through a dual functional killing N**2, N**3, ...
"""

from __future__ import annotations

from dataclasses import dataclass

Matrix = tuple[tuple[int, ...], ...]


def identity(size: int) -> Matrix:
    return tuple(
        tuple(1 if row == column else 0 for column in range(size))
        for row in range(size)
    )


def matrix_add(left: Matrix, right: Matrix, prime: int) -> Matrix:
    return tuple(
        tuple((a + b) % prime for a, b in zip(left_row, right_row))
        for left_row, right_row in zip(left, right)
    )


def matrix_subtract(left: Matrix, right: Matrix, prime: int) -> Matrix:
    return tuple(
        tuple((a - b) % prime for a, b in zip(left_row, right_row))
        for left_row, right_row in zip(left, right)
    )


def matrix_multiply(left: Matrix, right: Matrix, prime: int) -> Matrix:
    size = len(left)
    return tuple(
        tuple(
            sum(left[row][index] * right[index][column] for index in range(size))
            % prime
            for column in range(size)
        )
        for row in range(size)
    )


def matrix_power(value: Matrix, exponent: int, prime: int) -> Matrix:
    if exponent < 0:
        raise ValueError("exponent must be nonnegative")
    result = identity(len(value))
    base = value
    while exponent:
        if exponent & 1:
            result = matrix_multiply(result, base, prime)
        base = matrix_multiply(base, base, prime)
        exponent >>= 1
    return result


def matrix_inverse(value: Matrix, prime: int) -> Matrix:
    size = len(value)
    rows = [
        [entry % prime for entry in value[row]]
        + [1 if row == column else 0 for column in range(size)]
        for row in range(size)
    ]
    for column in range(size):
        pivot = next(
            (row for row in range(column, size) if rows[row][column] % prime),
            None,
        )
        if pivot is None:
            raise ValueError("matrix is singular")
        rows[column], rows[pivot] = rows[pivot], rows[column]
        scale = pow(rows[column][column], -1, prime)
        rows[column] = [(scale * entry) % prime for entry in rows[column]]
        for row in range(size):
            if row == column:
                continue
            factor = rows[row][column]
            rows[row] = [
                (entry - factor * pivot_entry) % prime
                for entry, pivot_entry in zip(rows[row], rows[column])
            ]
    return tuple(tuple(row[size:]) for row in rows)


def flatten(value: Matrix) -> tuple[int, ...]:
    return tuple(entry for row in value for entry in row)


def solve_underdetermined(
    coefficients: list[list[int]], target: list[int], prime: int
) -> tuple[int, ...]:
    """Return one solution of a consistent underdetermined linear system."""
    if not coefficients or len(coefficients) != len(target):
        raise ValueError("expected a nonempty compatible system")
    rows = [
        [entry % prime for entry in row] + [rhs % prime]
        for row, rhs in zip(coefficients, target)
    ]
    variable_count = len(coefficients[0])
    pivot_columns: list[int] = []
    pivot_row = 0
    for column in range(variable_count):
        pivot = next(
            (row for row in range(pivot_row, len(rows)) if rows[row][column]),
            None,
        )
        if pivot is None:
            continue
        rows[pivot_row], rows[pivot] = rows[pivot], rows[pivot_row]
        scale = pow(rows[pivot_row][column], -1, prime)
        rows[pivot_row] = [
            (scale * entry) % prime for entry in rows[pivot_row]
        ]
        for row in range(len(rows)):
            if row == pivot_row:
                continue
            factor = rows[row][column]
            rows[row] = [
                (entry - factor * pivot_entry) % prime
                for entry, pivot_entry in zip(rows[row], rows[pivot_row])
            ]
        pivot_columns.append(column)
        pivot_row += 1
        if pivot_row == len(rows):
            break
    for row in rows:
        if not any(row[:variable_count]) and row[-1]:
            raise ValueError("linear system is inconsistent")
    solution = [0] * variable_count
    for row, column in enumerate(pivot_columns):
        solution[column] = rows[row][-1]
    return tuple(solution)


def nilpotent_dual(generator: Matrix, prime: int) -> tuple[int, ...]:
    """Construct lambda with lambda(N)=1 and lambda(N**j)=0 for j >= 2."""
    size = len(generator)
    nilpotent = matrix_subtract(generator, identity(size), prime)
    powers: list[Matrix] = []
    current = nilpotent
    while current != tuple(tuple(0 for _ in range(size)) for _ in range(size)):
        powers.append(current)
        current = matrix_multiply(current, nilpotent, prime)
        if len(powers) > size:
            raise ArithmeticError("M-I is not nilpotent")
    if not powers:
        raise ValueError("generator is the identity")
    coefficients = [list(flatten(power)) for power in powers]
    target = [1] + [0] * (len(powers) - 1)
    return solve_underdetermined(coefficients, target, prime)


def apply_functional(functional: tuple[int, ...], value: Matrix, prime: int) -> int:
    return sum(a * b for a, b in zip(functional, flatten(value))) % prime


def extract_unipotent_scalar(
    generator: Matrix, value: Matrix, prime: int
) -> int:
    functional = nilpotent_dual(generator, prime)
    delta = matrix_subtract(value, identity(len(value)), prime)
    return apply_functional(functional, delta, prime)


def companion(coefficients: tuple[int, ...], prime: int) -> Matrix:
    """Companion matrix for x**n + coefficients[n-1] x**(n-1) + ... ."""
    size = len(coefficients)
    rows = [[0] * size for _ in range(size)]
    for row in range(1, size):
        rows[row][row - 1] = 1
    for row, coefficient in enumerate(coefficients):
        rows[row][size - 1] = (-coefficient) % prime
    return tuple(tuple(row) for row in rows)


def multiplicative_order(base: int, modulus: int) -> int:
    if modulus < 2 or base % modulus == 0:
        raise ValueError("expected a unit modulo a positive modulus")
    value = 1
    for order in range(1, modulus + 1):
        value = value * base % modulus
        if value == 1:
            return order
    raise ArithmeticError("order search failed")


@dataclass(frozen=True)
class SemisimpleFixture:
    characteristic: int
    order: int
    matrix: Matrix

    @property
    def dimension(self) -> int:
        return len(self.matrix)


SEMISIMPLE_FIXTURES = (
    # x^2 + x + 1 is Phi_3 and irreducible over F_5.
    SemisimpleFixture(5, 3, companion((1, 1), 5)),
    # x^4 + x^3 + x^2 + x + 1 is Phi_5 and irreducible over F_7.
    SemisimpleFixture(7, 5, companion((1, 1, 1, 1), 7)),
)


def conjugated_unipotent_fixture(prime: int = 5) -> Matrix:
    jordan = (
        (1, 1, 0),
        (0, 1, 1),
        (0, 0, 1),
    )
    change = (
        (1, 1, 0),
        (0, 1, 1),
        (1, 0, 1),
    )
    inverse = matrix_inverse(change, prime)
    return matrix_multiply(matrix_multiply(change, jordan, prime), inverse, prime)

