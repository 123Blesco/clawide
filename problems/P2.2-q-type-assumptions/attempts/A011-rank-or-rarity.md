---
attempt: A011
status: superseded
---
# A011 - Rank or rarity for coefficient-oblivious samples

[PROVED] Superseded by A012, which proves the exact affine-section maximum,
improves the useful gap from \(q-n\ge3\) to \(q-n\ge2\), and replaces
independence by an explicit conditional min-entropy leakage factor.

## Target

[PROVED] A010 shows that a solver call not covered by the root-list simulator
must have oracle coefficient rank at least \(q-n\). That condition alone is not
an impossibility: an AGMOS adversary can request many oblivious samples. A011
asks whether high rank itself makes a valid power ladder unlikely.

[PROVED] The answer is yes for a call whose coefficient matrix is independent
of uniform sample logarithms. The result is an exact finite-field incidence
bound, not a theorem for unrestricted concrete AGMOS or for arbitrary adaptive
multi-call reductions.

## Moment cone

[PROVED] In logarithm coordinates over \(\mathbb F_r\), the valid nonidentity-
base \(q\)-SDH queries are
\[
  \mathcal M_q
  =\{w(1,x,\ldots,x^q):w\in\mathbb F_r^\ast,\ x\in\mathbb F_r\}.
\]
The parametrization is injective: the first coordinate recovers \(w\), and the
ratio of the second to the first recovers \(x\). Therefore
\[
  |\mathcal M_q|=r(r-1).
\]

## Incidence theorem

**Theorem 1 (rank-or-rarity).** Let \(Q\) be uniform in
\(\mathbb F_r^s\). Fix an offset \(u\in\mathbb F_r^{q+1}\) and a matrix
\(D\in\mathbb F_r^{(q+1)\times s}\), independently of \(Q\), and write
\(\sigma=\operatorname{rank}D\). Then
\[
 \Pr[u+DQ\in\mathcal M_q]
 \le
 \min\left\{1,\frac{r(r-1)}{r^\sigma}\right\}. \tag{1}
\]

**Proof.** The linear image of uniform \(Q\) is uniform on
\(\operatorname{im}D\), because every image point has the same number of
preimages. Hence \(u+DQ\) is uniform on the affine space
\(u+\operatorname{im}D\), which has \(r^\sigma\) points. Its intersection with
\(\mathcal M_q\) has at most \(|\mathcal M_q|=r(r-1)\) points. Dividing by
\(r^\sigma\), and capping a probability at one, proves (1). \(\square\)

## Combination with A010

**Corollary 2 (full-rank first-call rarity).** Suppose a fixed game contributes
at most \(n\) non-base source elements, and condition on their logarithms. At a
solver call satisfying Theorem 1's independence premise, if the full
\((q+1)\)-row explanation matrix has rank \(q+1\), then its uniform-sample
block has rank \(\sigma\ge q-n\). Consequently,
\[
  \Pr[\text{the call is valid}]
  \le
  \min\left\{1,\frac{r-1}{r^{q-n-1}}\right\}. \tag{2}
\]
For \(q\ge n+3\), this is less than \(1/r\).

**Proof.** The A010 rank budget gives
\(q+1\le n+1+\sigma\), hence \(\sigma\ge q-n\). Substitute this lower bound in
(1). \(\square\)

[PROVED] Thus a coefficient-oblivious first call has an exact dichotomy:
rank-deficient calls are simulatable by the root list, while full-rank calls
are valid only with the probability in (2). For a true fixed-size premise and
growing \(q\), the unsimulatable-valid branch is negligible.

## Sharpness and edge cases

[PROVED] The cardinality bound is attained when \(D=I_{q+1}\) and \(u=0\):
the affine image is the whole ambient space, so the probability is exactly
\[
  \frac{r(r-1)}{r^{q+1}}=\frac{r-1}{r^q}.
\]

[PROVED] Low rank need not be rare. If \(D\) has one column
\((1,x,\ldots,x^q)^\mathsf T\) and \(u=0\), every nonzero sample value gives a
valid ladder with known exponent \(x\). The validity probability is
\((r-1)/r\). This is consistent with A010 because the same call is
rank-deficient and root-list simulatable.

## Why this does not yet close adaptive AGMOS

[CITED] Lipmaa--Parisella--Siim's TOFR assumption prevents a nonzero linear
relation in the vector consisting of \(1\), the two source-group sample-log
vectors, and their cross tensor. Their FPR assumption instead handles a
nonzero polynomial that vanishes at fixed input trapdoors.

[PROVED] Neither can be inserted mechanically into Theorem 1. A source-group
power ladder first imposes same-source relations such as
\[
  Y_0Y_2-Y_1^2=0,
\]
and higher ladder coordinates give higher-degree relations. Standard type-3
TOFR exposes cross-group tensors, not all same-source powers needed here.

[PROVED] More importantly, after a valid low-rank solver call the simulator
substitutes a reply coefficient \((x+c)^{-1}\). The recovered \(x\) can depend
on earlier sample logarithms, so a later normalized matrix need not be
independent of those logarithms. Theorem 1 therefore applies directly to the
first call, or to any later call for which coefficient/log independence is
proved separately, but not automatically to an adaptive multi-call transcript.

[PROVED] A012 corrects the claim that solver feedback alone is the precise
remaining obstacle. Encoding-dependent coefficient selection can already
create coefficient/log dependence before solver feedback. A complete
standard-AGMOS separation needs either:

1. a same-source bounded-degree oracle-relation assumption or generic-model
   theorem stable under solver feedback; or
2. a new normalization invariant showing that the feedback-dependent
   coefficients preserve a usable incidence bound.

## Executable audit

[EMPIRICAL] code/oblivious_rank.py implements the exact moment set, affine
image, incidence fraction, and bound for toy fields.
code/tests/test_moment_incidence.py adds three tests. The tests verify the
full-space equality case for \(r\in\{2,3,5,7\}\), the high-probability rank-one
moment line, and every three-row, two-sample matrix and every affine offset over
\(\mathbb F_2\) and \(\mathbb F_3\).

## Verdict

[PROVED] A011 advances the high-rank branch without pretending to finish it.
It proves a sharp rank-or-rarity law for coefficient-oblivious uniform samples
and identifies solver-feedback dependence, rather than sample count or entropy,
as the obstruction to an adaptive AGMOS separation.
