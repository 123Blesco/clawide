# Code - P2.2

- `relation_rank.py` implements exact modular row reduction, affine
  parametrization, and an execution-prefix relation trace.
- `audit_relation_rank.py` produces the SG-13 certificate contrasting raw
  native labels with relation-generated labels, a late relation, a collision
  relation, and an independent-label control.
- `tests/test_relation_rank.py` checks modular rank, chain invariance,
  prefix-max accounting, affine parametrization, inconsistency rejection, and
  the complete certificate.

Run the tests from the repository root:

```powershell
python -m unittest discover -s problems/P2.2-q-type-assumptions/code/tests -v
```

Run the sub-10-second smoke certificate:

```powershell
python problems/P2.2-q-type-assumptions/code/audit_relation_rank.py --smoke
```

Run the recorded SG-13 certificate:

```powershell
python problems/P2.2-q-type-assumptions/code/audit_relation_rank.py
```
