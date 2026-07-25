# Handoff -- P2.2 -- after session 4

## State in eight lines

[PROVED] The typed catalogue, loss-audited implication graph, and direct SXDH span obstruction are complete.
[CITED] Lu--Zhandry rule out GR-BB/TS-BB reductions at the published dimension thresholds.
[PROVED] A003 shows representation-uniform FBB implies GR-BB.
[PROVED] A004/A005 isolate why relabeling and finite-seed encodings do not cover one named representation.
[PROVED] A006 gives the raw fresh-label fixed-representation bound.
[PROVED] A007 shows structured-label density alone does not control a transcript.
[PROVED] A008 replaces label count by prefix affine relation rank and is now the main theorem.
[EMPIRICAL] Exact finite-field fixtures and six unit tests validate the new bookkeeping.

## Main theorem

[PROVED] Fix a concrete prime-order source group \(G_*=\langle g\rangle\).
At every prefix \(\tau\), enumerate typed source-label logarithms
\(z=(z_1,\ldots,z_m)\) and collect only efficiently available relations
\(A_\tau z=b_\tau\) whose group identities are verified.

[PROVED] The prefix affine trace dimension is
\[
d(\tau)=m-\operatorname{rank}_{\mathbb F_r}(A_\tau).
\]
Gaussian elimination computes a particular solution and nullspace basis, so
every label is a known affine function of \(d(\tau)\) unknown parameters.

[PROVED] If a PPT fully-black-box fixed-representation reduction to
\(q\)-SDH has \(d(\tau)\le\kappa<q-1\) at every adversary-call prefix, its
query matrix has at most \(\kappa+1<q\) columns. Lu--Zhandry's root-list
simulator then implements the selected perfect adversary in PPT, yielding an
attack on the fixed-size premise with no additional success loss.

[PROVED] The maximum is prefix-sensitive. A late relation can lower current
rank but cannot be applied to an earlier call. Equality branches, collisions,
multiple calls, and rewinding are handled by online reparametrization and
branch-local snapshots.

## Corollaries

[PROVED] A006 is the empty-relation corollary \(d\le n+s\).

[PROVED] If the challenge contributes \(n\) coordinates, the native interface
has \(k\) raw seeds, and every other source label has a certified affine
derivation row, then \(d\le n+k\) regardless of total label count. Available
factor-base exponent vectors give the same conditional structured-GGM bridge.

[PROVED] For target-valued bilinear games, the safe degree-two bound is
\(\binom{\kappa+2}{2}+\tau<q\). Typed source-valued \(q\)-SDH keeps
\(\kappa<q-1\).

## Validation

[EMPIRICAL: Python 3.13.4, NumPy 2.4.6, Windows, 2026-07-25] All 70 shared
library baseline tests passed. All six P2.2 relation-rank tests passed.

[EMPIRICAL] The full \(\mathbb F_{101}\) fixture has three challenge
coordinates, two native seeds, and 24 derived labels. Dimension stays 5,
a late raw label raises the prefix maximum to 6, its later relation restores
current dimension 5, a collision row lowers it to 4, and the independent
control has dimension 26.

[CITED] Primary proof bodies checked: Lu--Zhandry Lemmas 5.1/5.3 and Theorem
5.2; structured-GGM Definitions 2.2--2.4/4.3 and Theorem 4.2.

## Residual gap

[PROVED] A surviving fully-black-box reduction must have a \(q\)-SDH-call
prefix with \(d(\tau)\ge q-1\), exploit nonlinear/unavailable native
relations outside the certified affine trace, or leave the fully-black-box
class.

[PROVED] Density, raw label count, random relabeling, and finite-seed
substitution are not sufficient invariants.

[EMPIRICAL] A bounded primary-source search on 2026-07-25 found no paper
stating the prefix relation-rank theorem. Treat this as candidate novelty, not
an unconditional priority claim; a submission still needs a broader related-
work review and external cryptographic proof review.

## Next action

Pursue a bounded-degree nonlinear trace, a representation-specific upper bound
forcing prefix rank below \(q-1\), or an explicitly non-black-box construction.

## Invariants

- Do not call the scoped theorem an unrestricted black-box impossibility.
- Use only relations whose coefficients are efficiently available and whose
  group identities are verified.
- Never lower an earlier call rank with a later relation.
- Do not equate structured-label density with relation rank.
- Do not transport composite-order Déjà Q to prime order.

## Files that matter

`attempts/A008-relation-rank-meta-reduction.md`,
`code/relation_rank.py`, `code/audit_relation_rank.py`,
`data/audit_relation_rank_p101_g24_s2208_20260725.json`,
`NOTES.md`, and `papers/P2.2.typ`.
