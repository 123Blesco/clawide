from __future__ import annotations

import sys
from pathlib import Path

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_spectral_defect import (
    bareiss_determinant,
    certify_lifted_feature,
    cyclotomic_feature_resultant,
    cyclic_translate_matrix,
    necessary_source_zero_count,
    spectral_defect_tap_lower_bound,
    spectral_zero_count_prime_field,
)
from probe_translation_filter import (
    apply_cyclic_filter,
    element_of_order_r_in_prime_field,
)


def test_bareiss_determinant_and_circulant() -> None:
    assert bareiss_determinant(((1, 2), (3, 4))) == -2
    assert cyclic_translate_matrix((1, 2, 3)) == (
        (1, 2, 3),
        (2, 3, 1),
        (3, 1, 2),
    )


def test_nonconstant_feature_has_nonzero_cyclotomic_resultant() -> None:
    feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    certificate = certify_lifted_feature(feature)
    assert certificate.length == 11
    assert certificate.coefficient_sum == 78
    assert certificate.cyclotomic_resultant != 0
    assert cyclotomic_feature_resultant((1, -1, 0, 0, 0)) == 5


def test_good_prime_does_not_divide_sum_or_resultant() -> None:
    feature = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
    resultant = cyclotomic_feature_resultant(feature)
    assert sum(feature) % 23 != 0
    assert resultant % 23 != 0
    assert spectral_zero_count_prime_field(feature, 23) == 0


def test_defect_product_bounds() -> None:
    assert spectral_defect_tap_lower_bound(11, 0, 1) == 11
    assert spectral_defect_tap_lower_bound(11, 1, 1) == 6
    assert spectral_defect_tap_lower_bound(11, 3, 1) == 3
    assert spectral_defect_tap_lower_bound(11, 9, 1) == 2
    assert spectral_defect_tap_lower_bound(127, 0, 7) == 19
    assert necessary_source_zero_count(127, 4, 1) == 31
    assert necessary_source_zero_count(127, 4, 7) == 25


def test_two_tap_bound_is_sharp_for_two_frequency_feature() -> None:
    r = 11
    characteristic = 23
    root = element_of_order_r_in_prime_field(r, characteristic)
    feature = tuple((1 + pow(root, index, characteristic)) % characteristic
                    for index in range(r))
    assert spectral_zero_count_prime_field(feature, characteristic) == 9
    inverse = pow((1 - root) % characteristic, -1, characteristic)
    coefficients = [0] * r
    coefficients[0] = inverse
    coefficients[1] = -inverse % characteristic
    output = apply_cyclic_filter(
        feature, tuple(coefficients), characteristic
    )
    assert output == tuple(
        pow(root, index, characteristic) for index in range(r)
    )
