---
attempt: A008
status: superseded
---
# A008 - Relation-rank meta-reduction

## Self-audit correction

[PROVED] The affine parametrization and prefix-rank bookkeeping below are
valid, but the theorem statement leaves implicit how a meta-reduction over one
fixed representation obtains the native-label relation system. A009
supersedes the result with the explicit CAT-FBB monitor interface, a direct
left-kernel \(q\)-SDH simulator, the expected-PPT/strict-PPT distinction, and
corrected AGM and structured-label scope. Do not cite A008 as the final
separation theorem.

## Idea

[CONJECTURE] A006 overcounts a concrete representation by assigning one
independent coordinate to every unexplained native label. If the transcript
also exposes verifiable affine relations among the discrete logarithms of
those labels, the simulator should instead work in the quotient affine space.
The relevant resource is the maximum relation-aware trace dimension available
at a \(q\)-type oracle call, not the number or density of native labels.

## Prior art

[CITED] Lu--Zhandry's root-list simulator uses only the column-space dimension
of the matrix representing the \(q\) independent transcript functions; its
published fixed-size proof obtains the bound \(n+1\) by assigning one formal
coordinate to each challenger label and one to the public generator.
(Lu--Zhandry 2024, Lemma 5.1 and Theorem 5.2.)

[CITED] The structured generic-group model exposes a partial operation
\(\star\) that agrees with the hidden group operation wherever it is defined,
and its index-calculus algorithm explicitly records exponent vectors and
linear relations over a factor base. (Corrigan-Gibbs--Henzinger--Wu 2026,
Definitions 2.2--2.4 and 4.3, Theorem 4.2.)

[PROVED] A006 treats every native label without an observed generic group
operation as a fresh coordinate. A007 proves that structured-label density
does not bound this raw count and identifies public \(\star\)-relations as the
missing invariant.

## Model to test

[PROVED] Fix a concrete cyclic source group \(G_*=\langle g\rangle\) of known
prime order \(r\). At an execution prefix \(\tau\), enumerate the distinct
typed source labels as \(L_1,\ldots,L_m\), and write
\(z_i=\log_g L_i\). A **certified affine relation** is a public row
\[
  a_1z_1+\cdots+a_mz_m=b\pmod r
\]
whose coefficients are known and whose validity is checked by the group
identity
\[
  \prod_{i=1}^m L_i^{a_i}=g^b.
\]
The verified rows form a consistent system
\(A_\tau z=b_\tau\), because the actual logarithm vector is a solution.

[PROVED] Define the **prefix affine trace dimension**
\[
  d(\tau)=\dim_{\mathbb F_r}
  \{z\in\mathbb F_r^m:A_\tau z=b_\tau\}
  =m-\operatorname{rank}_{\mathbb F_r}(A_\tau).
\]
The execution-wise relation rank is the maximum of \(d(\tau)\) over prefixes
at which the simulator must answer a \(q\)-type call. Taking the maximum over
all prefixes is a safe, possibly looser, sufficient bound.

[PROVED] A new raw native label adds one variable and no row, increasing
\(d\) by one. A new output of a recorded group operation, known-scalar map, or
public structured operation adds one variable together with a row having a
nonzero coefficient in that new variable, so it does not increase \(d\).
A true equality or an output collision can only add a row and therefore can
only decrease \(d\). A false equality supplies a disequality and is ignored.

## Prediction

[PROVED] If every relevant execution prefix has
\(d(\tau)\le\kappa<q-1\), then a fully-black-box reduction from \(q\)-SDH to a
fixed-size assumption over \(G_*\) yields a PPT attack on that fixed-size
assumption with the same success probability against the selected perfect
\(q\)-SDH adversary.

[PROVED] If the fixed-assumption challenger supplies at most \(n\)
source labels and the representation introduces at most \(\rho\) additional
relation-independent native degrees of freedom, then
\(d(\tau)\le n+\rho\). The predicted concrete threshold is therefore
\[
  n+\rho<q-1,
\]
strictly strengthening A006 whenever many native labels are generated from a
small seed set through public affine relations.

## Lemma: online affine reparametrization

[PROVED] Let \(A_\tau z=b_\tau\) be the verified relation system at a
prefix with affine dimension \(d=d(\tau)\). Gaussian elimination over
\(\mathbb F_r\) computes, in polynomial time, a particular solution
\(z^{(0)}\) and a nullspace basis \(u^{(1)},\ldots,u^{(d)}\). Thus every
consistent logarithm vector has the form
\[
  z=z^{(0)}+\theta_1u^{(1)}+\cdots+\theta_du^{(d)}.
\]
In particular, every current label logarithm is an affine function of only
\(d\) formal variables \(\theta_1,\ldots,\theta_d\).

[PROVED] This parametrization is online. Adding a raw label appends a free
column; adding a certified relation appends a row; after either event the
simulator recomputes an affine presentation. Consistency follows from the
actual label logarithms. No individual basis logarithm is computed.
Snapshotting \(A_\tau,b_\tau\) together with the reduction state handles
rewinding branch by branch.

## The relation-rank separation theorem

**Theorem (fixed representation, bounded prefix relation rank).**
[PROVED] Fix a concrete prime-order representation \(G_*\), and let \(R\)
be a fully-black-box reduction from a fixed-size assumption \(\mathcal A\)
over \(G_*\) to \(q\)-SDH. Suppose that:

1. every source label given to or created by \(R\) is entered into an online
   typed trace;
2. every relation used to compress the trace is affine in source-label
   logarithms, efficiently available, and verified by a group identity; and
3. at each prefix where \(R\) invokes its \(q\)-SDH adversary, the affine
   trace dimension is at most \(\kappa<q-1\).

Then the Lu--Zhandry selected perfect \(q\)-SDH adversary can be implemented
in polynomial time inside the meta-reduction, so \(R\) yields a PPT attack on
\(\mathcal A\) with the same success probability. Consequently, under
hardness of \(\mathcal A\), no such \(R\) exists.

**Proof.** [PROVED] At a relevant prefix, apply the lemma and represent every
source label by its coefficient vector in
\(\mathbb F_r^{d+1}\), where the extra coordinate is the affine constant.
The \(q\) requested power functions therefore form a matrix with at most
\(d+1\le\kappa+1<q\) columns. Lu--Zhandry's root-list construction depends
only on the column space of this query matrix: Lemma 5.1 supplies a root
outside the finite bad list, and Lemma 5.3 makes the resulting response
consistent with a perfect \(q\)-SDH adversary. The affine coefficients are
known even though the parameters \(\theta_i\) and discrete logarithms are
not. Recompute the presentation after each new certified relation and use
the presentation at the actual call prefix; a later relation is never
applied retroactively. This implements the same selected perfect adversary
used in Lu--Zhandry Theorem 5.2 and preserves the reduction's success
probability. \(\square\)

[PROVED] The theorem strictly subsumes A006. Giving every unexplained native
label an independent coordinate corresponds to the empty relation matrix,
so \(d=n+s\) and the old condition \(n+s<q-1\) is recovered.

## Structured-operation corollaries

**Corollary (derivation DAG).** [PROVED] Suppose the challenger supplies
\(n\) source labels and the native interface supplies \(k\) raw source
seeds. If every other native label is produced by a recorded group operation,
known-scalar map, or public operation whose source exponent is an affine
combination of earlier exponents, then every prefix has
\[
  d(\tau)\le n+k,
\]
independently of the total number of derived labels. Hence the separation
holds whenever \(n+k<q-1\).

[PROVED] Each derived label adds one variable together with a verified row
whose coefficient on that new variable is nonzero. It therefore increases
both the variable count and relation rank by one, leaving \(d\) unchanged.
Unique factorization is unnecessary when the derivation row itself is
available.

**Corollary (factor-base presentation).** [PROVED] If a structured
representation exposes a factor base of size \(k\) and an efficiently
available exponent vector for every source label relative to that base, then
\(d(\tau)\le n+k\). This is the precise positive bridge suggested but not
proved by A007. [CITED] Corrigan-Gibbs--Henzinger--Wu use such exponent vectors
and collect linear relations in their structured-GGM index-calculus
algorithm; their density hypothesis alone does not imply this corollary.

**Corollary (bilinear safe bound).** [PROVED] If the total relation-aware
source dimension is \(\kappa\), pairings span at most the degree-at-most-two
monomial space of dimension
\(\binom{\kappa+2}{2}\). With \(\tau\) relation-independent native target
coordinates, the safe target-valued threshold is
\[
  \binom{\kappa+2}{2}+\tau<q.
\]
For source-valued \(q\)-SDH, the sharper linear condition
\(\kappa<q-1\) applies because target coordinates do not enter the source
answer.

## Boundary and adversarial audit

[PROVED] The invariant is prefix-sensitive rather than final-state
sensitive. A relation learned after a \(q\)-type call can lower the final
dimension but cannot lower the dimension that governed the earlier call.

[PROVED] Equality branches do not invalidate the model. A true equality
adds a homogeneous affine row; a false equality is only a disequality and is
not used for compression. Output collisions are handled in the same way.

[PROVED] Nonlinear native relations, such as
\(z_{\mathrm{out}}=z_{\mathrm{in}}^2\), lie outside the linear theorem. They
must either be left as fresh degrees of freedom or lifted to an explicitly
bounded monomial space. An unverified claim of a relation is likewise
ignored. These are scope boundaries, not silent assumptions.

[EMPIRICAL] `code/audit_relation_rank.py` and six unit tests implement exact
modular Gaussian elimination and the adversarial fixtures. Over
\(\mathbb F_{101}\), three challenge coordinates and two native seeds retain
dimension \(5\) after 24 relation-generated labels; a late raw label raises
the prefix maximum to \(6\); its later relation returns the current dimension
to \(5\); and a collision row lowers it to \(4\). The independent-label
control has dimension \(26\). The full certificate is
`data/audit_relation_rank_p101_g24_s2208_20260725.json`.

[EMPIRICAL] A bounded primary-source search completed on 2026-07-25 found
Lu--Zhandry's column-space root-list proof and the structured-GGM
factor-base relation machinery, but no paper stating this prefix
relation-rank meta-reduction. This supports treating the theorem as a
candidate contribution, not as an unconditional priority claim.

## Refuting tests

[PROVED] The prediction is refuted if any of the following occurs:

1. an adaptive equality branch forces the simulator to preserve a nonlinear
   constraint in order to maintain the actual transcript;
2. a label collision forces the simulator to recover an unknown discrete
   logarithm rather than recompute a parametric affine presentation;
3. a relation added after a \(q\)-type call is silently used to lower the
   dimension of that earlier call;
4. computing an affine parametrization of the verified relation system is not
   polynomial in the transcript size and \(\log r\); or
5. the Lu--Zhandry root list requires the individual basis logarithms rather
   than only the column space of the query matrix.

## Verdict

[PROVED] The relation-rank theorem survives all listed refuting tests under
its explicit affine-certification hypothesis. It replaces A006's raw
native-label count by a strictly sharper online quotient dimension, gives a
conditional bridge to structured representations, and isolates nonlinear or
unavailable native relations as the remaining representation-specific
obstruction.
