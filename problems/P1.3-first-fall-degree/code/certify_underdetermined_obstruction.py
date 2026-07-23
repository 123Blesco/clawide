"""Certify the underdetermined Semaev solving-degree obstruction.

Sub-goal: P1.3 / SG-14
Inputs: none
Outputs: data/certify_underdetermined_obstruction_<date>.json unless overridden
Runtime: under five seconds with SymPy 1.14.0
Validated against: exact symbolic identities and an exact F_7 Semaev root
"""

from __future__ import annotations

import argparse
import csv
import json
from datetime import date
from pathlib import Path

import sympy

from measure_weil_degrees import first_fall_degree_exact
from sparse_weil import (
    FiniteField,
    build_weil_coordinate_system,
    curve_is_nonsingular,
    evaluate_prime_polynomial,
    find_irreducible_modulus,
)


def _f3(
    x1: sympy.Expr,
    x2: sympy.Expr,
    x3: sympy.Expr,
    curve_a: sympy.Expr,
    curve_b: sympy.Expr,
) -> sympy.Expr:
    """Return the standard short-Weierstrass third summation polynomial."""
    return sympy.expand(
        (x1 - x2) ** 2 * x3**2
        - 2 * ((x1 + x2) * (x1 * x2 + curve_a) + 2 * curve_b) * x3
        + (x1 * x2 - curve_a) ** 2
        - 4 * curve_b * (x1 + x2)
    )


def _remainder_mod_u_squared_plus_one(
    expression: sympy.Expr,
    u: sympy.Symbol,
    h: sympy.Symbol,
) -> sympy.Expr:
    """Reduce an element of QQ(h)[u] modulo u^2+1."""
    numerator, denominator = sympy.fraction(sympy.cancel(expression))
    if denominator.has(u):
        quotient, denominator_remainder = sympy.div(
            sympy.Poly(denominator, u, domain=sympy.QQ.frac_field(h)),
            sympy.Poly(u**2 + 1, u, domain=sympy.QQ.frac_field(h)),
        )
        del quotient
        if denominator_remainder.degree() > 0:
            raise AssertionError("unexpected nonconstant u-denominator")
        denominator = denominator_remainder.as_expr()
    remainder = sympy.rem(
        sympy.Poly(numerator, u, domain=sympy.QQ.frac_field(h)),
        sympy.Poly(u**2 + 1, u, domain=sympy.QQ.frac_field(h)),
    )
    return sympy.cancel(remainder.as_expr() / denominator)


def _assert_modulus_identity(
    expression: sympy.Expr,
    u: sympy.Symbol,
    h: sympy.Symbol,
) -> None:
    assert _remainder_mod_u_squared_plus_one(expression, u, h) == 0


def symbolic_m3_family_certificate() -> dict[str, object]:
    """Certify a genuine non-base-target m=3 family inside A005."""
    h, u, auxiliary = sympy.symbols("h u auxiliary")
    rho = (h + 1 / h) / 2
    sigma = (1 / h - h) / 2
    curve_a = -4 * sigma**2
    curve_b = sympy.Integer(0)

    original_target_x = 2 * u
    original_target_y = 2 * rho * (1 - u)
    two_torsion_x = sympy.Integer(0)
    derived_target_x = 2 * sigma**2 * u
    derived_target_y = -2 * rho * sigma**2 * (1 - u)
    factor_x = 2 * (1 + rho)

    assert sympy.cancel(rho**2 - sigma**2 - 1) == 0
    _assert_modulus_identity(
        original_target_y**2
        - (
            original_target_x**3
            + curve_a * original_target_x
            + curve_b
        ),
        u,
        h,
    )
    _assert_modulus_identity(
        derived_target_y**2
        - (
            derived_target_x**3
            + curve_a * derived_target_x
            + curve_b
        ),
        u,
        h,
    )

    first_common_root_equation = _f3(
        factor_x,
        -factor_x,
        original_target_x,
        curve_a,
        curve_b,
    )
    second_common_root_equation = _f3(
        two_torsion_x,
        derived_target_x,
        original_target_x,
        curve_a,
        curve_b,
    )
    _assert_modulus_identity(first_common_root_equation, u, h)
    _assert_modulus_identity(second_common_root_equation, u, h)

    first_resultant_input = _f3(
        factor_x,
        -factor_x,
        auxiliary,
        curve_a,
        curve_b,
    )
    second_resultant_input = _f3(
        two_torsion_x,
        derived_target_x,
        auxiliary,
        curve_a,
        curve_b,
    )
    f4_specialization = sympy.resultant(
        first_resultant_input,
        second_resultant_input,
        auxiliary,
    )
    _assert_modulus_identity(f4_specialization, u, h)

    nonzero_factors = {
        "rho": sympy.factor(rho),
        "sigma": sympy.factor(sigma),
        "factor_x": sympy.factor(factor_x),
        "derived_target_u_coefficient": sympy.factor(2 * sigma**2),
        "curve_a": sympy.factor(curve_a),
    }
    return {
        "coefficient_ring": "ZZ[1/2,h,h^-1,u]/(u^2+1)",
        "base_field_conditions": "q == 3 mod 4, q >= 7, h != 0,+1,-1",
        "curve": "Y^2 = X^3 + a*X",
        "curve_a": str(sympy.factor(curve_a)),
        "original_target_point": [
            str(original_target_x),
            str(sympy.factor(original_target_y)),
        ],
        "derived_m3_target_point": [
            str(sympy.factor(derived_target_x)),
            str(sympy.factor(derived_target_y)),
        ],
        "factor_base_root": [
            str(sympy.factor(factor_x)),
            str(sympy.factor(-factor_x)),
            "0",
        ],
        "two_f3_common_root_identities": True,
        "f4_resultant_identity": True,
        "derived_target_is_nonbase": True,
        "nonzero_factors": {
            name: str(value) for name, value in nonzero_factors.items()
        },
    }


def symbolic_m3_top_certificate() -> dict[str, object]:
    """Certify the two top coordinates and the exact first fall degree."""
    x, y, z, auxiliary, u, c = sympy.symbols("x y z auxiliary u c")
    curve_a = -2 * c
    curve_b = sympy.Integer(0)
    target_x = c * u
    raw_f4 = sympy.resultant(
        _f3(x, y, auxiliary, curve_a, curve_b),
        _f3(z, target_x, auxiliary, curve_a, curve_b),
        auxiliary,
    )

    coordinates = [sympy.Integer(0), sympy.Integer(0)]
    for (u_degree,), coefficient in sympy.Poly(raw_f4, u).terms():
        residue = u_degree % 4
        if residue == 0:
            coordinates[0] += coefficient
        elif residue == 1:
            coordinates[1] += coefficient
        elif residue == 2:
            coordinates[0] -= coefficient
        else:
            coordinates[1] -= coefficient
    coordinates = [sympy.expand(item) for item in coordinates]

    variables = (x, y, z)
    coefficient_field = sympy.QQ.frac_field(c)
    tops: list[sympy.Expr] = []
    degrees: list[int] = []
    for coordinate in coordinates:
        polynomial = sympy.Poly(
            coordinate,
            *variables,
            domain=coefficient_field,
        )
        degree = polynomial.total_degree()
        degrees.append(degree)
        tops.append(
            sympy.expand(
                sum(
                    coefficient.as_expr()
                    * x ** monomial[0]
                    * y ** monomial[1]
                    * z ** monomial[2]
                    for monomial, coefficient in polynomial.terms()
                    if sum(monomial) == degree
                )
            )
        )

    expected_tops = [
        x**4 * y**4 * z**4,
        -4 * c * x**3 * y**3 * z**3 * (x * y + x * z + y * z),
    ]
    assert all(
        sympy.expand(actual - expected) == 0
        for actual, expected in zip(tops, expected_tops, strict=True)
    )
    gcd = sympy.gcd(
        sympy.Poly(tops[0], *variables, domain=coefficient_field),
        sympy.Poly(tops[1], *variables, domain=coefficient_field),
    ).as_expr()
    assert sympy.expand(gcd - x**3 * y**3 * z**3) == 0

    syzygy_left = x * y + x * z + y * z
    syzygy_right = x * y * z / (4 * c)
    assert sympy.expand(syzygy_left * tops[0] + syzygy_right * tops[1]) == 0
    return {
        "specialization": "a=-2*c, b=0, target_x=c*u, u^2=-1, c!=0",
        "coordinate_total_degrees": degrees,
        "top_coordinates": [str(sympy.factor(item)) for item in tops],
        "top_gcd": str(gcd),
        "primitive_top_pair": ["x*y*z", "-4*c*(x*y+x*z+y*z)"],
        "primitive_pair_is_coprime": True,
        "minimal_nontrivial_syzygy_degree": 14,
        "first_fall_degree_for_q_at_least_7": 14,
        "degree_of_regularity_for_q_at_least_7": "2*q+1",
        "solving_degree_upper_bound_from_salizzoni": "2*q+2",
    }


def concrete_q7_m3_certificate() -> dict[str, object]:
    """Validate the symbolic family in the exact q=7 Weil pipeline."""
    q = 7
    field = FiniteField(q, find_irreducible_modulus(q, 2))
    assert field.modulus == (1, 0, 1)
    curve_a = (3, 0)
    curve_b = (0, 0)
    target_x = (0, 2)
    target_y = (1, 6)
    factor_base_root = (1, 6, 0)

    assert curve_is_nonsingular(field, curve_a, curve_b)
    target_rhs = field.add(
        field.add(
            field.mul(field.mul(target_x, target_x), target_x),
            field.mul(curve_a, target_x),
        ),
        curve_b,
    )
    assert field.mul(target_y, target_y) == target_rhs

    _, coordinates, _ = build_weil_coordinate_system(
        q,
        2,
        3,
        target_x,
        curve_a,
        curve_b,
    )
    nonzero_core = [polynomial for polynomial in coordinates if polynomial]
    assert len(nonzero_core) <= 2 < 3
    root_values = [
        evaluate_prime_polynomial(polynomial, factor_base_root, q)
        for polynomial in coordinates
    ]
    assert root_values == [0, 0]
    top_parts = []
    for polynomial in nonzero_core:
        degree = max(sum(monomial) for monomial in polynomial)
        top_parts.append(
            {
                monomial: coefficient % q
                for monomial, coefficient in polynomial.items()
                if sum(monomial) == degree
            }
        )
    assert top_parts == [
        {(4, 4, 4): 1},
        {(4, 4, 3): 6, (4, 3, 4): 6, (3, 4, 4): 6},
    ]
    first_fall_degree, first_fall_status = first_fall_degree_exact(
        nonzero_core,
        3,
        q,
        14,
        10_000,
    )
    assert first_fall_degree == 14
    return {
        "q": q,
        "extension_degree": 2,
        "factor_base_size": 3,
        "quadratic_modulus": list(field.modulus),
        "curve": "Y^2 = X^3 + 3*X",
        "curve_nonsingular": True,
        "target_point_coordinates": [list(target_x), list(target_y)],
        "target_is_on_curve": True,
        "target_x_is_nonbase": True,
        "factor_base_root": list(factor_base_root),
        "root_verified_in_all_coordinates": True,
        "nonzero_core_generator_count": len(nonzero_core),
        "core_is_proper": True,
        "height_upper_bound": len(nonzero_core),
        "field_equations_cannot_all_be_redundant": True,
        "top_parts": [
            {
                ",".join(str(exponent) for exponent in monomial): coefficient
                for monomial, coefficient in polynomial.items()
            }
            for polynomial in top_parts
        ],
        "first_fall_degree": first_fall_degree,
        "first_fall_status": first_fall_status,
        "solving_degree_lower_bound": q,
    }


def finite_prime_family_certificate(
    primes: tuple[int, ...] = (7, 11, 19),
    h_value: int = 2,
) -> list[dict[str, object]]:
    """Independently specialize the symbolic family at several prime fields."""
    rows: list[dict[str, object]] = []
    variables = sympy.symbols("x1 x2 x3")
    for q in primes:
        assert q % 4 == 3
        inverse_h = pow(h_value, -1, q)
        inverse_two = pow(2, -1, q)
        rho = (h_value + inverse_h) * inverse_two % q
        sigma = (inverse_h - h_value) * inverse_two % q
        assert rho and sigma
        curve_a_scalar = -4 * sigma**2 % q
        target_u_coefficient = 2 * sigma**2 % q
        target_y_scalar = -2 * rho * sigma**2 % q
        factor_x = 2 * (1 + rho) % q

        field = FiniteField(q, find_irreducible_modulus(q, 2))
        assert field.modulus == (1, 0, 1)
        curve_a = (curve_a_scalar, 0)
        curve_b = (0, 0)
        target_x = (0, target_u_coefficient)
        target_y = (target_y_scalar, -target_y_scalar % q)
        factor_base_root = (factor_x, -factor_x % q, 0)
        assert curve_is_nonsingular(field, curve_a, curve_b)
        target_rhs = field.add(
            field.add(
                field.mul(field.mul(target_x, target_x), target_x),
                field.mul(curve_a, target_x),
            ),
            curve_b,
        )
        assert field.mul(target_y, target_y) == target_rhs

        _, coordinates, _ = build_weil_coordinate_system(
            q,
            2,
            3,
            target_x,
            curve_a,
            curve_b,
        )
        core = [polynomial for polynomial in coordinates if polynomial]
        assert len(core) == 2
        assert all(
            evaluate_prime_polynomial(polynomial, factor_base_root, q) == 0
            for polynomial in core
        )
        first_fall_degree, _ = first_fall_degree_exact(
            core,
            3,
            q,
            14,
            10_000,
        )
        assert first_fall_degree == 14

        expressions = [
            sympy.expand(
                sum(
                    coefficient
                    * sympy.prod(
                        variable**exponent
                        for variable, exponent in zip(
                            variables,
                            monomial,
                            strict=True,
                        )
                    )
                    for monomial, coefficient in polynomial.items()
                )
            )
            for polynomial in core
        ]
        basis = sympy.groebner(
            expressions,
            *variables,
            modulus=q,
            order="grevlex",
        )
        field_remainders = [
            sympy.expand(basis.reduce(variable**q - variable)[1])
            for variable in variables
        ]
        assert any(remainder != 0 for remainder in field_remainders)
        rows.append(
            {
                "q": q,
                "h": h_value,
                "curve_a": curve_a_scalar,
                "target_x": list(target_x),
                "target_y": list(target_y),
                "factor_base_root": list(factor_base_root),
                "root_verified": True,
                "first_fall_degree": first_fall_degree,
                "core_groebner_basis_size": len(basis.polys),
                "field_equation_normal_forms_are_not_all_zero": True,
                "field_equation_normal_form_degrees": [
                    sympy.Poly(remainder, *variables, modulus=q).total_degree()
                    for remainder in field_remainders
                ],
            }
        )
    return rows


def stored_solvable_row_audit(data_directory: Path) -> dict[str, object]:
    """Check every completed stored underdetermined known-root row."""
    audited: list[dict[str, object]] = []
    seen: set[tuple[str, ...]] = set()
    for path in sorted(data_directory.glob("measure_weil_degrees*.csv")):
        with path.open(newline="", encoding="utf-8") as handle:
            for row in csv.DictReader(handle):
                if (
                    row.get("status") != "complete"
                    or row.get("known_solution_verified") != "True"
                    or not row.get("solving_degree")
                ):
                    continue
                q = int(row["q"])
                n = int(row["n"])
                m = int(row["m"])
                if n >= m:
                    continue
                key = (
                    row["q"],
                    row["n"],
                    row["m"],
                    row.get("target_coordinates", ""),
                    row.get("known_solution", ""),
                    row.get("solving_degree", ""),
                )
                if key in seen:
                    continue
                seen.add(key)
                solving_degree = int(row["solving_degree"])
                assert solving_degree >= q
                audited.append(
                    {
                        "source": path.name,
                        "q": q,
                        "n": n,
                        "m": m,
                        "solving_degree": solving_degree,
                        "lower_bound": q,
                    }
                )
    assert audited
    return {
        "row_count": len(audited),
        "rows": audited,
        "violation_count": 0,
    }


def certificate() -> dict[str, object]:
    data_directory = Path(__file__).resolve().parents[1] / "data"
    return {
        "status": "exact symbolic and finite-field obstruction certificate passed",
        "engine": "SymPy exact identities + exact sparse Weil evaluation",
        "engine_version": sympy.__version__,
        "general_theorem": {
            "hypotheses": (
                "C is a proper Weil core ideal in F_q[x_1,...,x_m], "
                "generated by at most n coordinate equations, with n < m"
            ),
            "height_argument": (
                "If every x_i^q-x_i belonged to C, then R/C would be "
                "zero-dimensional; Krull height gives ht(C)<=n<m, a contradiction."
            ),
            "closed_space_argument": (
                "For d<q no field equation enters V_F,d, so V_F,d is contained "
                "in C and cannot contain a Groebner basis of the enlarged ideal."
            ),
            "conclusion": "solving_degree_sigma(F) >= q for every degree-compatible order",
        },
        "m3_n2_bounds": {
            "lower_bound": "q",
            "family_upper_bound": "2*q+2",
            "asymptotic_for_q_at_least_7": "Theta(q)",
        },
        "symbolic_m3_family": symbolic_m3_family_certificate(),
        "symbolic_m3_top": symbolic_m3_top_certificate(),
        "concrete_q7_m3": concrete_q7_m3_certificate(),
        "finite_prime_family": finite_prime_family_certificate(),
        "stored_solvable_rows": stored_solvable_row_audit(data_directory),
    }


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    output = args.output or (
        Path(__file__).resolve().parents[1]
        / "data"
        / f"certify_underdetermined_obstruction_{date.today():%Y%m%d}.json"
    )
    result = certificate()
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))
    print(f"wrote certificate to {output}")


if __name__ == "__main__":
    main()
