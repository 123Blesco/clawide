"""Certify the cubic-extension quadratic Semaev normalization.

Sub-goal: P1.3 / SG-12
Inputs:   --output <JSON path>
Outputs:  data/certify_cubic_extension_family_<date>.json by default
Runtime:  under ten seconds with SymPy 1.14.0
Validated against: the published f3 formula and exact finite-field Weil systems
"""

from __future__ import annotations

import argparse
import json
from datetime import date
from pathlib import Path
from typing import Sequence

import sympy

from measure_toy_degrees import polynomial_degree, top_homogeneous_part
from measure_weil_degrees import (
    degree_of_regularity_exact,
    field_equations,
    solving_degree_exact,
    sympy_groebner,
)
from sparse_weil import (
    FiniteField,
    PrimePolynomial,
    build_weil_coordinate_system,
    curve_is_nonsingular,
    evaluate_prime_polynomial,
    find_irreducible_modulus,
    known_decomposition,
)


def invert_matrix_mod(matrix: Sequence[Sequence[int]], prime: int) -> list[list[int]]:
    """Invert a square matrix over F_prime by exact row reduction."""
    size = len(matrix)
    if size == 0 or any(len(row) != size for row in matrix):
        raise ValueError("expected a nonempty square matrix")
    work = [
        [int(value) % prime for value in row]
        + [1 if row_index == column else 0 for column in range(size)]
        for row_index, row in enumerate(matrix)
    ]
    for column in range(size):
        pivot = next(
            (row for row in range(column, size) if work[row][column] % prime),
            None,
        )
        if pivot is None:
            raise ValueError("matrix is singular")
        work[column], work[pivot] = work[pivot], work[column]
        inverse = pow(work[column][column] % prime, -1, prime)
        work[column] = [(value * inverse) % prime for value in work[column]]
        for row in range(size):
            if row == column:
                continue
            scale = work[row][column] % prime
            if scale:
                work[row] = [
                    (value - scale * pivot_value) % prime
                    for value, pivot_value in zip(
                        work[row], work[column], strict=True
                    )
                ]
    return [row[size:] for row in work]


def combine_polynomials(
    coefficients: Sequence[int],
    polynomials: Sequence[PrimePolynomial],
    prime: int,
) -> PrimePolynomial:
    """Return a base-field linear combination of sparse polynomials."""
    result: PrimePolynomial = {}
    for coefficient, polynomial in zip(coefficients, polynomials, strict=True):
        for monomial, value in polynomial.items():
            result[monomial] = (
                result.get(monomial, 0) + int(coefficient) * int(value)
            ) % prime
            if result[monomial] == 0:
                del result[monomial]
    return result


def normalize_cubic_coordinates(
    field: FiniteField,
    target: Sequence[int],
    coordinates: Sequence[PrimePolynomial],
) -> tuple[list[PrimePolynomial], list[list[int]]]:
    """Change output coordinates from the polynomial basis to (1,T,T^2)."""
    if field.n != 3 or len(coordinates) != 3:
        raise ValueError("cubic normalization requires exactly three coordinates")
    target_element = field.element(target)
    target_squared = field.mul(target_element, target_element)
    columns = [field.one, target_element, target_squared]
    basis_matrix = [
        [columns[column][row] for column in range(3)] for row in range(3)
    ]
    inverse = invert_matrix_mod(basis_matrix, field.p)
    normalized = [
        combine_polynomials(row, coordinates, field.p) for row in inverse
    ]
    return normalized, inverse


def _to_sympy(polynomial: PrimePolynomial, variables: Sequence[sympy.Symbol]) -> sympy.Expr:
    return sympy.Add(
        *[
            coefficient
            * sympy.prod(
                variable**exponent
                for variable, exponent in zip(variables, monomial, strict=True)
            )
            for monomial, coefficient in polynomial.items()
        ]
    )


def _from_sympy(
    expression: sympy.Expr,
    variables: Sequence[sympy.Symbol],
    prime: int,
) -> PrimePolynomial:
    polynomial = sympy.Poly(expression, *variables, modulus=prime)
    return {
        tuple(int(exponent) for exponent in monomial): int(coefficient) % prime
        for monomial, coefficient in polynomial.terms()
        if int(coefficient) % prime
    }


def symbolic_cubic_top_certificate() -> dict[str, object]:
    """Check the universal normalized top ideal and its exact regularity."""
    x, y, target, curve_a, curve_b = sympy.symbols("x y T A B")
    symmetric_sum = x + y
    symmetric_product = x * y
    published = (
        (symmetric_sum**2 - 4 * symmetric_product) * target**2
        - 2
        * (
            symmetric_sum * (symmetric_product + curve_a) + 2 * curve_b
        )
        * target
        + (symmetric_product - curve_a) ** 2
        - 4 * curve_b * symmetric_sum
    )
    coefficient_form = (
        symmetric_product**2
        - 2 * target * symmetric_product * symmetric_sum
        + target**2 * symmetric_sum**2
        + (-2 * curve_a - 4 * target**2) * symmetric_product
        + (-2 * curve_a * target - 4 * curve_b) * symmetric_sum
        + curve_a**2
        - 4 * curve_b * target
    )
    assert sympy.expand(published - coefficient_form) == 0

    quadratic_parameter = sympy.symbols("mu")
    top_generators = [
        symmetric_product**2,
        symmetric_product * symmetric_sum,
        x**2 + quadratic_parameter * x * y + y**2,
    ]
    top_basis = sympy.groebner(
        top_generators,
        x,
        y,
        order="grevlex",
        domain=sympy.QQ.frac_field(quadratic_parameter),
    )
    generic_expected_basis = [
        y**4,
        x * y**2 + y**3 / (quadratic_parameter - 1),
        x**2 + quadratic_parameter * x * y + y**2,
    ]
    assert all(
        sympy.cancel(actual.as_expr() - expected) == 0
        for actual, expected in zip(
            top_basis.polys, generic_expected_basis, strict=True
        )
    )
    exceptional_basis = sympy.groebner(
        [
            symmetric_product**2,
            symmetric_product * symmetric_sum,
            x**2 + x * y + y**2,
        ],
        x,
        y,
        order="grevlex",
        domain=sympy.QQ,
    )
    exceptional_expected_basis = [y**3, x**2 + x * y + y**2]
    assert [
        item.as_expr() for item in exceptional_basis.polys
    ] == exceptional_expected_basis

    degree_remainders: dict[str, dict[str, list[str]]] = {}
    for branch, basis in (
        ("generic_mu_ne_1", top_basis),
        ("exceptional_mu_eq_1", exceptional_basis),
    ):
        degree_remainders[branch] = {}
        for degree in range(5):
            degree_remainders[branch][str(degree)] = [
                str(sympy.cancel(basis.reduce(x**a * y ** (degree - a))[1]))
                for a in range(degree + 1)
            ]
        assert any(
            item != "0" for item in degree_remainders[branch]["3"]
        )
        assert all(
            item == "0" for item in degree_remainders[branch]["4"]
        )

    return {
        "symmetric_f3_coefficient_identity": True,
        "coefficient_basis": ["1", "T", "T^2"],
        "normalized_top_parts": [
            "(xy)^2",
            "-2xy(x+y)",
            "x^2+mu*xy+y^2",
        ],
        "generic_top_ideal_groebner_basis": [
            str(item) for item in generic_expected_basis
        ],
        "generic_top_ideal_leading_monomials": [
            str(item.LM(order="grevlex")) for item in top_basis.polys
        ],
        "exceptional_mu": "1",
        "exceptional_top_ideal_groebner_basis": [
            str(item) for item in exceptional_expected_basis
        ],
        "generic_top_ideal_standard_monomials": [
            "1",
            "y",
            "y^2",
            "y^3",
            "x",
            "xy",
        ],
        "exceptional_top_ideal_standard_monomials": [
            "1",
            "y",
            "y^2",
            "x",
            "xy",
            "xy^2",
        ],
        "top_ideal_quotient_dimension": 6,
        "top_ideal_degree_of_regularity": 4,
        "degree_remainders": degree_remainders,
        "salizzoni_core_solving_bound": 5,
    }


def finite_cubic_certificate(primes: Sequence[int] = (3, 5, 7, 11)) -> list[dict[str, object]]:
    """Validate the normalization and mutant bounds on exact on-curve systems."""
    rows: list[dict[str, object]] = []
    x, y = sympy.symbols("x y")
    variables = (x, y)
    for prime in primes:
        field = FiniteField(prime, find_irreducible_modulus(prime, 3))
        curve_a = (0, 1, 0)
        curve_b = field.one
        assert curve_is_nonsingular(field, curve_a, curve_b)
        factor_values, target = known_decomposition(
            field,
            2,
            curve_a,
            curve_b,
            require_nonbase_target=True,
        )
        _, coordinates, extension_polynomial = build_weil_coordinate_system(
            prime,
            3,
            2,
            target,
            curve_a,
            curve_b,
        )
        assert extension_polynomial.evaluate(
            [field.element(value) for value in factor_values]
        ) == field.zero
        normalized, inverse = normalize_cubic_coordinates(
            field, target, coordinates
        )
        actual_tops = [
            top_homogeneous_part(polynomial) for polynomial in normalized
        ]
        assert actual_tops[0] == {(2, 2): 1 % prime}
        assert actual_tops[1] == {
            (2, 1): (-2) % prime,
            (1, 2): (-2) % prime,
        }
        assert actual_tops[2].get((2, 0)) == 1
        assert actual_tops[2].get((0, 2)) == 1
        assert set(actual_tops[2]).issubset({(2, 0), (1, 1), (0, 2)})
        assert all(
            evaluate_prime_polynomial(polynomial, factor_values, prime) == 0
            for polynomial in normalized
        )

        core_regularity, _ = degree_of_regularity_exact(
            normalized, 2, prime, 4, 10_000, 10_000
        )
        assert core_regularity == 4
        core_target_basis, _ = sympy_groebner(normalized, 2, prime)
        core_solving, _, _, _ = solving_degree_exact(
            normalized,
            core_target_basis,
            2,
            prime,
            5,
            50_000,
            50_000,
        )
        assert core_solving <= 5

        symbolic_basis = sympy.groebner(
            [_to_sympy(item, variables) for item in normalized],
            x,
            y,
            order="grevlex",
            modulus=prime,
        )
        remainder_expressions = [
            sympy.expand(symbolic_basis.reduce(variable**prime - variable)[1])
            for variable in variables
        ]
        remainder_polynomials = [
            _from_sympy(item, variables, prime)
            for item in remainder_expressions
            if item != 0
        ]
        maximum_remainder_degree = max(
            (polynomial_degree(item) for item in remainder_polynomials),
            default=-1,
        )
        assert maximum_remainder_degree <= 3

        mutant_family = [*normalized, *remainder_polynomials]
        mutant_regularity, _ = degree_of_regularity_exact(
            mutant_family, 2, prime, 4, 20_000, 20_000
        )
        mutant_target_basis, _ = sympy_groebner(mutant_family, 2, prime)
        mutant_solving, _, _, _ = solving_degree_exact(
            mutant_family,
            mutant_target_basis,
            2,
            prime,
            5,
            100_000,
            100_000,
        )
        assert mutant_regularity <= 4
        assert mutant_solving <= 5

        full_family = [*coordinates, *field_equations(2, prime)]
        full_target_basis, _ = sympy_groebner(full_family, 2, prime)
        full_ceiling = max(prime, 5)
        full_solving, _, _, _ = solving_degree_exact(
            full_family,
            full_target_basis,
            2,
            prime,
            full_ceiling,
            200_000,
            200_000,
        )
        assert full_solving <= full_ceiling

        target_squared = field.mul(target, target)
        target_basis_matrix = [
            [field.one[row], target[row], target_squared[row]]
            for row in range(3)
        ]
        rows.append(
            {
                "q": prime,
                "modulus": list(field.modulus),
                "curve_a": list(curve_a),
                "curve_b": list(curve_b),
                "factor_base_root": factor_values,
                "target_x": list(target),
                "target_basis_determinant": int(
                    sympy.Matrix(target_basis_matrix).det() % prime
                ),
                "coordinate_change_inverse": inverse,
                "normalized_top_parts_verified": True,
                "normalized_quadratic_mu": actual_tops[2].get((1, 1), 0),
                "core_degree_of_regularity": core_regularity,
                "core_solving_degree": core_solving,
                "core_groebner_max_degree": max(
                    item.total_degree() for item in symbolic_basis.polys
                ),
                "field_equation_remainders": [
                    str(item) for item in remainder_expressions
                ],
                "field_remainder_max_degree": maximum_remainder_degree,
                "mutant_degree_of_regularity": mutant_regularity,
                "mutant_solving_degree": mutant_solving,
                "full_solving_degree": full_solving,
                "proved_ceiling": full_ceiling,
                "known_root_verified": True,
            }
        )
    return rows


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    default = (
        Path(__file__).resolve().parents[1]
        / "data"
        / f"certify_cubic_extension_family_{date.today():%Y%m%d}.json"
    )
    parser.add_argument("--output", type=Path, default=default)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    result = {
        "symbolic": symbolic_cubic_top_certificate(),
        "finite_field_checks": finite_cubic_certificate(),
        "scope": {
            "extension_degree": 3,
            "factor_base_size": 2,
            "characteristic": "odd",
            "claim_use": "finite checks validate, symbolic top calculation proves",
        },
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print(args.output)


if __name__ == "__main__":
    main()
