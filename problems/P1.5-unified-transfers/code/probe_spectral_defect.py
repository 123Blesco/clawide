"""Finite certificates for A039's spectral-defect product barrier."""

from __future__ import annotations

from dataclasses import dataclass
from math import ceil

from probe_translation_filter import prime_field_fourier_spectrum


def bareiss_determinant(matrix: tuple[tuple[int, ...], ...]) -> int:
    """Return an exact integer determinant by fraction-free elimination."""

    size = len(matrix)
    if any(len(row) != size for row in matrix):
        raise ValueError("matrix must be square")
    if size == 0:
        return 1
    work = [list(row) for row in matrix]
    sign = 1
    previous_pivot = 1
    for column in range(size - 1):
        pivot_row = next(
            (row for row in range(column, size) if work[row][column]),
            None,
        )
        if pivot_row is None:
            return 0
        if pivot_row != column:
            work[column], work[pivot_row] = work[pivot_row], work[column]
            sign = -sign
        pivot = work[column][column]
        for row in range(column + 1, size):
            for inner_column in range(column + 1, size):
                numerator = (
                    work[row][inner_column] * pivot
                    - work[row][column] * work[column][inner_column]
                )
                if numerator % previous_pivot:
                    raise AssertionError("Bareiss division was not exact")
                work[row][inner_column] = numerator // previous_pivot
            work[row][column] = 0
        previous_pivot = pivot
    return sign * work[-1][-1]


def cyclic_translate_matrix(
    feature: tuple[int, ...],
) -> tuple[tuple[int, ...], ...]:
    """Return the circulant matrix with columns given by cyclic translates."""

    size = len(feature)
    if size == 0:
        raise ValueError("feature must be nonempty")
    return tuple(
        tuple(feature[(row + shift) % size] for shift in range(size))
        for row in range(size)
    )


def cyclotomic_feature_resultant(feature: tuple[int, ...]) -> int:
    """Return Res(Phi_r, sum_j feature[j] X^j) for prime-length data."""

    r = len(feature)
    if r < 2:
        raise ValueError("feature must have length at least two")
    multiplication_columns: list[tuple[int, ...]] = []
    for shift in range(r - 1):
        residues = [0] * r
        for exponent, coefficient in enumerate(feature):
            residues[(exponent + shift) % r] += coefficient
        top = residues[r - 1]
        multiplication_columns.append(
            tuple(residues[index] - top for index in range(r - 1))
        )
    multiplication_matrix = tuple(
        tuple(
            multiplication_columns[column][row]
            for column in range(r - 1)
        )
        for row in range(r - 1)
    )
    resultant = bareiss_determinant(multiplication_matrix)
    total = sum(feature)
    if total:
        circulant_determinant = bareiss_determinant(
            cyclic_translate_matrix(feature)
        )
        if abs(circulant_determinant) != abs(total * resultant):
            raise AssertionError("circulant determinant identity failed")
    return resultant


def spectral_zero_count_prime_field(
    feature: tuple[int, ...], characteristic: int
) -> int:
    """Count DFT zeros when the r-th roots lie in the prime field."""

    return sum(
        coefficient == 0
        for coefficient in prime_field_fourier_spectrum(
            feature, characteristic
        )
    )


def spectral_defect_tap_lower_bound(
    r: int, source_zero_count: int, target_support_size: int
) -> int:
    """Return ceil(r / (z + h)) from A039.1."""

    if r <= 0:
        raise ValueError("r must be positive")
    if source_zero_count < 0:
        raise ValueError("source_zero_count must be nonnegative")
    if target_support_size <= 0:
        raise ValueError("target_support_size must be positive")
    denominator = source_zero_count + target_support_size
    if denominator > r:
        return 1
    return ceil(r / denominator)


def necessary_source_zero_count(
    r: int, tap_budget: int, target_support_size: int
) -> int:
    """Return the spectral defect necessary for a stated tap budget."""

    if tap_budget <= 0:
        raise ValueError("tap_budget must be positive")
    if target_support_size <= 0:
        raise ValueError("target_support_size must be positive")
    return max(0, ceil(r / tap_budget) - target_support_size)


@dataclass(frozen=True)
class LiftedFeatureCertificate:
    length: int
    coefficient_bound: int
    coefficient_sum: int
    cyclotomic_resultant: int
    resultant_bit_length: int


def certify_lifted_feature(
    feature: tuple[int, ...],
) -> LiftedFeatureCertificate:
    """Build A039.2's exact resultant certificate."""

    if len(set(feature)) == 1:
        raise ValueError("feature must be nonconstant")
    resultant = cyclotomic_feature_resultant(feature)
    if resultant == 0:
        raise AssertionError("nonconstant prime-length feature had zero resultant")
    return LiftedFeatureCertificate(
        length=len(feature),
        coefficient_bound=max(abs(value) for value in feature),
        coefficient_sum=sum(feature),
        cyclotomic_resultant=resultant,
        resultant_bit_length=abs(resultant).bit_length(),
    )


def main() -> None:
    x_feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    certificate = certify_lifted_feature(x_feature)
    zeros = spectral_zero_count_prime_field(x_feature, 23)
    print(
        f"r={certificate.length}, sum={certificate.coefficient_sum}, "
        f"resultant_bits={certificate.resultant_bit_length}, "
        f"zeros_mod_23={zeros}"
    )
    for zeros in (0, 1, 3, 9):
        bound = spectral_defect_tap_lower_bound(11, zeros, 1)
        print(f"r=11, spectral_zeros={zeros}: character taps>={bound}")


if __name__ == "__main__":
    main()
