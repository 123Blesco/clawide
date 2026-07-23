from __future__ import annotations

import sys
from itertools import combinations
from pathlib import Path

CODE_DIR = Path(__file__).parents[1]
sys.path.insert(0, str(CODE_DIR))

from probe_multifeature_galois_span import (
    galois_span_obstruction_resultant,
    prime_field_character_vector,
    primitive_integer_annihilator,
    rational_rank,
    solve_span_coefficients_mod_prime,
    span_contains_mod_prime,
    translated_feature_dictionary,
)

X_FEATURE = (0, 8, 4, 0, 13, 14, 14, 13, 0, 4, 8)
Y_FEATURE = (0, 18, 15, 12, 19, 13, 7, 1, 8, 5, 2)


def test_sparse_integer_annihilator() -> None:
    columns = (
        (1, 0, 1, 2, 3),
        (0, 1, 1, 3, 5),
    )
    annihilator = primitive_integer_annihilator(columns)
    assert sum(value != 0 for value in annihilator) <= 3
    assert all(
        sum(left * right for left, right in zip(annihilator, column))
        == 0
        for column in columns
    )


def test_toy_eight_probe_exception_is_resultant_divisor() -> None:
    dictionary = translated_feature_dictionary((X_FEATURE, Y_FEATURE))
    support = (0, 1, 2, 3, 8, 11, 15, 16)
    probes = tuple(dictionary[index] for index in support)
    target = prime_field_character_vector(11, 23)
    assert rational_rank(probes) == 8
    assert span_contains_mod_prime(probes, target, 23)
    coefficients = solve_span_coefficients_mod_prime(probes, target, 23)
    assert coefficients is not None
    assert all(coefficients)
    annihilator, resultant = galois_span_obstruction_resultant(probes)
    assert sum(value != 0 for value in annihilator) <= 9
    assert resultant != 0
    assert resultant % 23 == 0


def test_no_one_or_two_probe_toy_representation() -> None:
    dictionary = translated_feature_dictionary((X_FEATURE, Y_FEATURE))
    target = prime_field_character_vector(11, 23)
    for size in (1, 2):
        assert not any(
            span_contains_mod_prime(
                tuple(dictionary[index] for index in support),
                target,
                23,
            )
            for support in combinations(range(len(dictionary)), size)
        )
