# Code - P2.2

- `relation_rank.py` implements exact modular row reduction, affine
  parametrization, an execution-prefix relation trace, and the nonzero
  left-kernel polynomial used by the CAT power-ladder simulator. The executable
  audit accepts only deterministically certified prime moduli below `2^64` and
  includes toy exponent-model implementations of both the brute-force perfect
  solver and the CAT root-list simulator.
- `audit_relation_rank.py` produces the A009 certificate contrasting raw
  native labels with relation-generated labels, a late relation, a collision
  relation, and an independent-label control; it also records the direct
  power-ladder left-kernel/root-list check.
- `tests/test_relation_rank.py` checks modular rank, chain invariance,
  prefix-max accounting, affine parametrization, inconsistency rejection, and
  the complete certificate. It also checks that the moment-curve annihilator
  kills the query matrix, contains the hidden exponent in its toy root list,
  handles exponent zero, and rejects a full-row-rank matrix. It additionally
  checks composite-modulus rejection and exhaustively compares the CAT
  simulator with the perfect solver on small fields, including malformed
  queries, arbitrary nonidentity bases, repeated calls, and alternative
  certificates.
- `oblivious_rank.py` implements the A010 AGMOS/RO-AGM call-prefix audit. It
  substitutes earlier deterministic solver answers into the fixed-game and
  sampling basis, computes total and sampling coefficient ranks, and certifies
  the sharp `q - n` sampling-rank floor needed to evade the base-inclusive
  root-list simulator. It also implements A011's toy moment set and A012's
  exact affine-section maximum, refined incidence probability, conditional
  min-entropy leakage multiplier, and adaptive multi-call error bound.
- `tests/test_oblivious_rank.py` checks answer substitution, the exact
  full-row-rank boundary, the sampling-rank floor, malformed calls, and
  exhaustive agreement with the deterministic perfect solver over small prime
  fields. It also enumerates 36,928 binary matrices with redundant sampling
  columns and verifies every case below the rank floor.
- `tests/test_moment_incidence.py` checks sharp linear, nonlinear,
  affine-hyperplane, and full-space sections, the high-validity rank-one
  ruling, leakage and adaptive-union formulas, all 20,195 degree-two/two-
  sample affine images, and all 535,537 degree-three/two-sample affine images
  over $\mathbb F_2$ and $\mathbb F_3$.

Run the tests from the repository root:

```powershell
python -m unittest discover -s problems/P2.2-q-type-assumptions/code/tests -v
```

Run the sub-10-second smoke certificate:

```powershell
python problems/P2.2-q-type-assumptions/code/audit_relation_rank.py --smoke
```

Run the recorded A009 certificate:

```powershell
python problems/P2.2-q-type-assumptions/code/audit_relation_rank.py
```
