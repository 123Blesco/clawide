"""
oblivious_rank.py - Exact call-local rank accounting for AGMOS/RO-AGM traces.

Sub-goal: P2.2 / SG-20, SG-24
Inputs:   algebraic explanations of H, X_1, ..., X_q relative to fixed-game
          inputs, group-valued oracle answers, and earlier solver responses
Outputs:  normalized coefficient matrices and the oblivious-sampling rank
Runtime:  polynomial in the matrix dimensions and log of a certified < 2^64
          prime modulus

The module is a finite-field audit for the rank-bounded AGMOS separation. It
does not model or assume discrete logarithms in an implementation. Toy
exponent vectors are used only by the tests to check the exact identities.
"""

from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from itertools import product
from typing import Sequence

from relation_rank import (
    _check_prime_field_modulus,
    moment_curve_annihilator,
    moment_curve_candidates_bruteforce,
    rank_mod,
    toy_cat_solver_response,
)


def _rectangular_matrix(
    rows: Sequence[Sequence[int]],
    *,
    name: str,
) -> tuple[list[list[int]], int]:
    matrix = [list(row) for row in rows]
    if not matrix:
        return matrix, 0
    width = len(matrix[0])
    if any(len(row) != width for row in matrix):
        raise ValueError(f"{name} must be rectangular")
    return matrix, width


def normalize_solver_answer_columns(
    coefficient_rows: Sequence[Sequence[int]],
    base_width: int,
    answer_representations: Sequence[Sequence[int]],
    modulus: int,
) -> list[list[int]]:
    """Substitute earlier deterministic solver answers into a current query.

    The first ``base_width`` columns are fixed-game inputs and group-valued
    sampling/RO answers. Every remaining column is an earlier solver response.
    ``answer_representations[i]`` expresses that response in the first block.
    The simulator knows these representations because its deterministic perfect
    solver returned ``H^a`` for a recovered scalar ``a``.
    """

    _check_prime_field_modulus(modulus)
    if base_width < 0:
        raise ValueError("base_width must be nonnegative")
    matrix, width = _rectangular_matrix(
        coefficient_rows,
        name="coefficient_rows",
    )
    answers, answer_width = _rectangular_matrix(
        answer_representations,
        name="answer_representations",
    )
    if answers and answer_width != base_width:
        raise ValueError("solver-answer representations have the wrong width")
    if width != base_width + len(answers):
        raise ValueError("coefficient width does not match base and answer columns")

    normalized: list[list[int]] = []
    for row in matrix:
        output = [value % modulus for value in row[:base_width]]
        for coefficient, representation in zip(
            row[base_width:],
            answers,
            strict=True,
        ):
            for index, value in enumerate(representation):
                output[index] = (
                    output[index] + coefficient * value
                ) % modulus
        normalized.append(output)
    return normalized


def sample_coefficient_rank(
    coefficient_rows: Sequence[Sequence[int]],
    initial_width: int,
    modulus: int,
) -> int:
    """Return the row rank contributed by sampling/RO coefficient columns."""

    _check_prime_field_modulus(modulus)
    matrix, width = _rectangular_matrix(
        coefficient_rows,
        name="coefficient_rows",
    )
    if not 0 <= initial_width <= width:
        raise ValueError("initial_width lies outside the coefficient matrix")
    sample_block = [row[initial_width:] for row in matrix]
    return rank_mod(sample_block, modulus) if sample_block else 0


def trace_rank(
    coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> int:
    """Return the rank of the complete H, X_1, ..., X_q explanation matrix."""

    matrix, _ = _rectangular_matrix(
        coefficient_rows,
        name="coefficient_rows",
    )
    return rank_mod(matrix, modulus) if matrix else 0


def required_sample_rank(ladder_degree: int, initial_nonbase_count: int) -> int:
    """Return the sampling-rank floor needed to evade the root-list barrier.

    There are ``initial_nonbase_count + 1`` initial source coordinates after
    including the canonical generator. Full row rank for the ``q + 1`` query
    rows therefore requires sampling rank at least ``q - n``.
    """

    if ladder_degree < 1:
        raise ValueError("ladder_degree must be positive")
    if initial_nonbase_count < 0:
        raise ValueError("initial_nonbase_count must be nonnegative")
    return max(0, ladder_degree - initial_nonbase_count)


@dataclass(frozen=True)
class ObliviousRankCertificate:
    """Exact rank and annihilator data for one algebraic solver-call prefix."""

    ladder_degree: int
    initial_width: int
    sample_width: int
    trace_rank: int
    sample_rank: int
    annihilator: tuple[int, ...] | None
    toy_root_list: tuple[int, ...] | None

    @property
    def root_list_available(self) -> bool:
        return self.annihilator is not None


def certify_oblivious_rank(
    coefficient_rows: Sequence[Sequence[int]],
    initial_width: int,
    modulus: int,
) -> ObliviousRankCertificate:
    """Produce the exact call-local rank certificate used by the theorem.

    Root enumeration is deliberately brute-force and therefore only a toy
    audit. The theorem uses a Las Vegas polynomial-time finite-field factoring
    algorithm instead.
    """

    _check_prime_field_modulus(modulus)
    matrix, width = _rectangular_matrix(
        coefficient_rows,
        name="coefficient_rows",
    )
    if len(matrix) < 2:
        raise ValueError("a q-SDH call needs H and at least X_1")
    if not 0 <= initial_width <= width:
        raise ValueError("initial_width lies outside the coefficient matrix")
    ladder_degree = len(matrix) - 1
    matrix_rank = trace_rank(matrix, modulus)
    sampling_rank = sample_coefficient_rank(matrix, initial_width, modulus)
    if matrix_rank == len(matrix):
        annihilator = None
        roots = None
    else:
        annihilator = tuple(moment_curve_annihilator(matrix, modulus))
        roots = tuple(moment_curve_candidates_bruteforce(matrix, modulus))
    return ObliviousRankCertificate(
        ladder_degree=ladder_degree,
        initial_width=initial_width,
        sample_width=width - initial_width,
        trace_rank=matrix_rank,
        sample_rank=sampling_rank,
        annihilator=annihilator,
        toy_root_list=roots,
    )


def evaluate_rows(
    coefficient_rows: Sequence[Sequence[int]],
    basis_exponents: Sequence[int],
    modulus: int,
) -> list[int]:
    """Evaluate algebraic explanations in the toy discrete-log model."""

    _check_prime_field_modulus(modulus)
    matrix, width = _rectangular_matrix(
        coefficient_rows,
        name="coefficient_rows",
    )
    if width != len(basis_exponents):
        raise ValueError("basis exponent width does not match coefficients")
    return [
        sum(
            coefficient * exponent
            for coefficient, exponent in zip(row, basis_exponents, strict=True)
        )
        % modulus
        for row in matrix
    ]


def toy_agmos_solver_response(
    coefficient_rows: Sequence[Sequence[int]],
    basis_exponents: Sequence[int],
    modulus: int,
) -> tuple[int, int] | None:
    """Run the rank-bounded AGMOS simulator in the toy exponent model."""

    query_exponents = evaluate_rows(
        coefficient_rows,
        basis_exponents,
        modulus,
    )
    return toy_cat_solver_response(
        coefficient_rows,
        query_exponents,
        modulus,
    )


def moment_curve_points(
    ladder_degree: int,
    modulus: int,
) -> frozenset[tuple[int, ...]]:
    """Return all valid nonidentity-base power ladders in the toy log model."""

    _check_prime_field_modulus(modulus)
    if ladder_degree < 1:
        raise ValueError("ladder_degree must be positive")
    return frozenset(
        tuple(
            base_exponent * pow(hidden, degree, modulus) % modulus
            for degree in range(ladder_degree + 1)
        )
        for base_exponent in range(1, modulus)
        for hidden in range(modulus)
    )


def affine_image_points(
    offset: Sequence[int],
    sample_coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> frozenset[tuple[int, ...]]:
    """Enumerate a toy affine image of uniform sample exponents exactly.

    This helper is exponential in the sample width and is intended only for
    exhaustive small-field validation of the A011 incidence lemma.
    """

    _check_prime_field_modulus(modulus)
    matrix, width = _rectangular_matrix(
        sample_coefficient_rows,
        name="sample_coefficient_rows",
    )
    if len(offset) != len(matrix):
        raise ValueError("offset height does not match sample coefficient rows")
    return frozenset(
        tuple(
            (
                offset[row]
                + sum(
                    matrix[row][column] * sample[column]
                    for column in range(width)
                )
            )
            % modulus
            for row in range(len(matrix))
        )
        for sample in product(range(modulus), repeat=width)
    )


def moment_curve_incidence_fraction(
    offset: Sequence[int],
    sample_coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> Fraction:
    """Return the exact toy probability that the affine query is a ladder."""

    matrix, _ = _rectangular_matrix(
        sample_coefficient_rows,
        name="sample_coefficient_rows",
    )
    if len(matrix) < 2:
        raise ValueError("a power ladder needs a base and at least one power")
    image = affine_image_points(offset, matrix, modulus)
    valid = moment_curve_points(len(matrix) - 1, modulus)
    return Fraction(len(image & valid), len(image))


def moment_curve_incidence_bound(
    sample_rank: int,
    modulus: int,
) -> Fraction:
    """Return min(1, |M_q| / r^sigma) for the A011 incidence lemma."""

    _check_prime_field_modulus(modulus)
    if sample_rank < 0:
        raise ValueError("sample_rank must be nonnegative")
    return min(
        Fraction(1, 1),
        Fraction(modulus * (modulus - 1), modulus**sample_rank),
    )


def offset_in_sample_image(
    offset: Sequence[int],
    sample_coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> bool:
    """Return whether the affine image is a linear subspace.

    For ``A = u + im(D)``, this is equivalent to ``u in im(D)``.  Appending
    ``u`` as one more column changes no rank exactly in that case.
    """

    _check_prime_field_modulus(modulus)
    matrix, _ = _rectangular_matrix(
        sample_coefficient_rows,
        name="sample_coefficient_rows",
    )
    if len(offset) != len(matrix):
        raise ValueError("offset height does not match sample coefficient rows")
    base_rank = rank_mod(matrix, modulus) if matrix else 0
    augmented = [
        [*row, value % modulus]
        for row, value in zip(matrix, offset, strict=True)
    ]
    return rank_mod(augmented, modulus) == base_rank


def moment_curve_affine_section_bound(
    offset: Sequence[int],
    sample_coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> int:
    """Return the exact worst-case size of a matching affine section.

    Let ``A = u + im(D)`` have dimension ``sigma`` in ``F_r^(q+1)``.  The
    moment cone consists of the nonzero points on the ``r`` ruling lines
    spanned by ``(1, x, ..., x^q)``.  Distinct ruling directions are in
    Vandermonde general position.  Consequently:

    * a linear ``A`` of dimension at most ``q`` meets at most
      ``min(sigma, r)`` rulings;
    * a non-linear affine ``A`` of dimension below ``q`` contains at most
      ``min(sigma + 1, r)`` moment points;
    * a non-linear affine hyperplane contains at most one point per ruling;
    * the full ambient space contains the whole cone.

    Each bound is attainable for suitable ``A``.
    """

    _check_prime_field_modulus(modulus)
    matrix, _ = _rectangular_matrix(
        sample_coefficient_rows,
        name="sample_coefficient_rows",
    )
    if len(matrix) < 2:
        raise ValueError("a power ladder needs a base and at least one power")
    if len(offset) != len(matrix):
        raise ValueError("offset height does not match sample coefficient rows")
    ladder_degree = len(matrix) - 1
    sample_rank = rank_mod(matrix, modulus)
    if sample_rank == ladder_degree + 1:
        return modulus * (modulus - 1)
    if offset_in_sample_image(offset, matrix, modulus):
        return min(sample_rank, modulus) * (modulus - 1)
    if sample_rank < ladder_degree:
        return min(sample_rank + 1, modulus)
    return modulus


def moment_curve_refined_incidence_bound(
    offset: Sequence[int],
    sample_coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
) -> Fraction:
    """Return the A012 uniform-sample bound using the affine orientation."""

    matrix, _ = _rectangular_matrix(
        sample_coefficient_rows,
        name="sample_coefficient_rows",
    )
    sample_rank = rank_mod(matrix, modulus)
    section_bound = moment_curve_affine_section_bound(
        offset,
        matrix,
        modulus,
    )
    return min(
        Fraction(1, 1),
        Fraction(section_bound, modulus**sample_rank),
    )


def moment_curve_leakage_incidence_bound(
    offset: Sequence[int],
    sample_coefficient_rows: Sequence[Sequence[int]],
    modulus: int,
    leakage_factor: Fraction | int,
) -> Fraction:
    """Return the conditional min-entropy version of the A012 bound.

    ``leakage_factor`` is ``r^s`` times the largest conditional point mass of
    the ``s`` sample logarithms after the transcript, offset, and coefficient
    matrix are fixed.  It equals one for independent uniform samples.  The
    bound remains valid when the affine data depend on the samples; all such
    dependence is charged to this factor.
    """

    factor = Fraction(leakage_factor)
    if factor < 1:
        raise ValueError("leakage_factor must be at least one")
    matrix, _ = _rectangular_matrix(
        sample_coefficient_rows,
        name="sample_coefficient_rows",
    )
    sample_rank = rank_mod(matrix, modulus)
    section_bound = moment_curve_affine_section_bound(
        offset,
        matrix,
        modulus,
    )
    return min(
        Fraction(1, 1),
        factor * Fraction(section_bound, modulus**sample_rank),
    )


def adaptive_full_rank_error_bound(
    ladder_degree: int,
    initial_nonbase_count: int,
    call_bound: int,
    modulus: int,
    leakage_factor: Fraction | int = 1,
) -> Fraction:
    """Bound all unsimulatable valid calls in a leakage-stable execution.

    A full-row-rank call has sample rank at least ``m = q - n``.  For
    ``m >= 2``, the exact affine-section theorem and a union bound over at most
    ``call_bound`` calls give

        T * kappa * max(m * (r - 1), m + 1) / r^m.

    For odd prime-order cryptographic groups the maximum is ``m * (r - 1)``.
    The more general expression also covers the tiny field ``F_2`` used by
    exhaustive tests.
    """

    _check_prime_field_modulus(modulus)
    if call_bound < 0:
        raise ValueError("call_bound must be nonnegative")
    factor = Fraction(leakage_factor)
    if factor < 1:
        raise ValueError("leakage_factor must be at least one")
    minimum_rank = required_sample_rank(
        ladder_degree,
        initial_nonbase_count,
    )
    if minimum_rank == 0:
        return Fraction(1, 1) if call_bound else Fraction(0, 1)
    worst_section = max(
        minimum_rank * (modulus - 1),
        minimum_rank + 1,
    )
    return min(
        Fraction(1, 1),
        call_bound
        * factor
        * Fraction(worst_section, modulus**minimum_rank),
    )
