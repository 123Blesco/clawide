"""Known-answer tests for the P2.2 relation-rank audit."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

CODE_DIR = Path(__file__).resolve().parents[1]
if str(CODE_DIR) not in sys.path:
    sys.path.insert(0, str(CODE_DIR))

from audit_relation_rank import run_audit
from relation_rank import (
    AffineRelationTrace,
    affine_parametrization,
    rank_mod,
)


class RelationRankTests(unittest.TestCase):
    def test_modular_rank_known_matrix(self) -> None:
        self.assertEqual(rank_mod([[1, 2, 3], [2, 4, 6], [0, 1, 1]], 101), 2)

    def test_relation_generated_chain_preserves_dimension(self) -> None:
        trace = AffineRelationTrace(101)
        left = trace.add_raw_label("left")
        right = trace.add_raw_label("right")
        self.assertEqual(trace.dimension(), 2)
        for index in range(12):
            left = trace.add_generated_label(
                f"generated_{index}",
                {left: 1, right: index + 1},
            )
            self.assertEqual(trace.dimension(), 2)
        self.assertEqual(trace.maximum_prefix_dimension(), 2)

    def test_late_relation_does_not_erase_prefix_maximum(self) -> None:
        trace = AffineRelationTrace(101)
        first = trace.add_raw_label("first")
        second = trace.add_raw_label("second")
        self.assertEqual(trace.maximum_prefix_dimension(), 2)
        trace.add_relation({second: 1, first: -3})
        self.assertEqual(trace.dimension(), 1)
        self.assertEqual(trace.maximum_prefix_dimension(), 2)

    def test_affine_parametrization_satisfies_rows(self) -> None:
        particular, basis = affine_parametrization(
            3,
            [[1, 1, 0], [0, 1, -1]],
            [7, 0],
            101,
        )
        self.assertEqual(len(basis), 1)
        for row, target in zip([[1, 1, 0], [0, 1, -1]], [7, 0], strict=True):
            self.assertEqual(
                sum(value * coefficient for value, coefficient in zip(particular, row, strict=True))
                % 101,
                target,
            )
            self.assertEqual(
                sum(value * coefficient for value, coefficient in zip(basis[0], row, strict=True))
                % 101,
                0,
            )

    def test_inconsistent_relation_is_rejected(self) -> None:
        trace = AffineRelationTrace(101)
        label = trace.add_raw_label("label")
        trace.add_relation({label: 1}, 3)
        with self.assertRaisesRegex(ValueError, "inconsistent"):
            trace.add_relation({label: 1}, 4)

    def test_full_audit_certificate(self) -> None:
        certificate = run_audit(101, 8, 2208)
        self.assertEqual(certificate["initial_dimension"], 5)
        self.assertEqual(
            certificate["dimension_after_relation_generated_labels"],
            5,
        )
        self.assertEqual(certificate["final_affine_dimension"], 4)
        self.assertEqual(certificate["independent_control_dimension"], 10)


if __name__ == "__main__":
    unittest.main()
