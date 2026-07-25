---
attempt: A010
status: completed
---
# A010 - The oblivious-rank barrier for q-SDH reductions

## Research target

[PROVED] A009 leaves two legitimate objections. First, CAT is a new monitored
class, so its certificate may look tailored to the root-list theorem. Second,
the paper does not turn its comparison with RO-AGM and AGMOS into a theorem.
A010 removes both objections for the established algebraic models: their own
output explanations provide the matrix needed by the meta-reduction.

The resulting statement is a resource lower bound. A fully-black-box
RO-AGM/AGMOS reduction that bases \(q\)-SDH on a game supplying at most \(n\)
non-base source elements must, with nonnegligible probability, use at least
\(q-n\) independent *sampling coefficient directions in one solver call*.
For a true fixed-size premise, this is an \(\Omega(q)\) call-local algebraic-debt
requirement.

## Primary-source boundary

[CITED] In the AGM, every output group element has a linear explanation in
the group elements received so far. In RO-AGM, group-valued random-oracle
answers are added to that input list. Fuchsbauer--Kiltz--Loss use this model in
their AGM+ROM treatment; Lipmaa--Parisella--Siim call the extension RO-AGM.

[CITED] AGMOS adds adversarially initiated oblivious-sampling answers as raw
group inputs. Definition 1 of Lipmaa--Parisella--Siim extracts later outputs
as linear combinations of the original inputs and those oracle answers, and
explicitly forbids dependence on future answers. Their proof theory uses FPR
and TOFR for other purposes; the rank barrier below does not.

[CITED] Lu--Zhandry Section 1.1 proves the base-row/root-list simulation when
the only source coordinates are the generator and the fixed-game inputs.
Section 1.4 observes that AGM explanations supply the same information. Their
paper does not state the oblivious-sampling or group-valued-RO extension below.

[CITED] Faonio--Fiore--Russo use AGMOS together with \(q\)-SDH and one-more
\(q\)-SDH in a positive zkSNARK analysis. This confirms that the joint model is
operationally relevant, but their result is not a reduction lower bound and
does not state the sampling-rank threshold below.

[EMPIRICAL] A bounded primary-source search on 2026-07-26 found the AGM,
RO-AGM, AGMOS, Lu--Zhandry, and AGMOS+\(q\)-SDH ingredients, but no theorem
combining them into this call-local rank lower bound. This is evidence for a
candidate contribution, not a priority claim.

## Call-algebraic interface

[PROVED] Work in a prime-order source group \(G=\langle g\rangle\) of order
\(r\). Let \(F\) be a single-stage game. Along any execution, its challenger
provides the reduction with at most \(n=n(\lambda)\) non-base source elements
\(B_1,\ldots,B_{n_\tau}\), where \(n_\tau\le n\) at prefix \(\tau\). The
canonical generator contributes one further initial coordinate.

[PROVED] The reduction may also receive source elements
\(Q_1,\ldots,Q_{s_\tau}\) from either:

1. a group-valued random oracle, as in RO-AGM; or
2. an AGMOS oblivious-sampling oracle.

The distribution of the \(Q_i\)'s is unrestricted for the theorem. They may be
adaptive, correlated, or encoding-dependent. Entropy, FPR, and TOFR are not
assumptions of the meta-reduction.

[PROVED] The reduction is *call algebraic* if every group element it sends as
part of a solver query carries, syntactically or through the model extractor,
a linear explanation in all source elements received before that output. This
is the ordinary AGM requirement applied to group-valued oracle messages. In an
extractor formulation, let \(\epsilon_{\rm ext}(\lambda)\) bound the joint
probability that any explanation used in the polynomially bounded execution is
incorrect. Every row is checked by a concrete group equality before use.

## Removing earlier solver answers

[PROVED] A later algebraic explanation may use group elements returned by
earlier \(q\)-SDH solver calls. They do not create permanent raw coordinates
for the meta-reduction.

**Lemma 1 (solver-answer substitution).** Suppose the simulator has already
answered a valid call with \((c,Y)\). It recovered the unique hidden value \(x\)
and returned
\[
  Y=H^a,\qquad a=(x+c)^{-1}.
\]
If the explanation of \(H\) in the current base is the row \(h\), then the
simulator records \(a h\) as an explanation of \(Y\). Any later explanation
that uses \(Y\) can substitute this row. New challenger or sampling inputs
that arrive later merely append zero coordinates to the stored row.

**Proof.** The scalar \(a\) is known after candidate verification, and the
group identity \(Y=H^a\) is exactly the response the deterministic perfect
solver returns. Linear substitution preserves every represented group
element. Malformed calls return \(\bot\) and introduce no source element.
Copies and rewinds restore the corresponding explanation list together with
the transcript. \(\square\)

[PROVED] Iterating Lemma 1 normalizes every solver-call explanation to the
current basis
\[
  \mathcal B_\tau=(g,B_1,\ldots,B_{n_\tau},Q_1,\ldots,Q_{s_\tau}),
\]
with no columns for previous solver replies.

## The rank invariant

[PROVED] For a normalized solver query
\[
  (H,X_1,\ldots,X_q),
\]
write its explanation matrix as
\[
  C_\tau=[\,C_{\tau,I}\mid C_{\tau,Q}\,]
  \in\mathbb F_r^{(q+1)\times(1+n_\tau+s_\tau)}.
\]
The first block refers to \(g,B_1,\ldots,B_{n_\tau}\), and the second to the
sampling/RO answers. Define
\[
  h_\tau=\operatorname{rank} C_\tau,\qquad
  \sigma_\tau=\operatorname{rank} C_{\tau,Q}.
\]
The quantity \(\sigma_\tau\) is the *oracle coefficient rank*. In AGMOS it is
the oblivious-sampling coefficient rank; in RO-AGM it is the group-valued-RO
coefficient rank. We also call it the call-local algebraic debt.

**Lemma 2 (rank budget).**
\[
  h_\tau\le n_\tau+1+\sigma_\tau.
\]

**Proof.** Subadditivity of rank for a horizontal concatenation gives
\(\operatorname{rank}[C_{\tau,I}\mid C_{\tau,Q}]\le
\operatorname{rank}C_{\tau,I}+\operatorname{rank}C_{\tau,Q}\), and the
initial block has \(n_\tau+1\) columns. \(\square\)

## Root-list simulation

**Lemma 3 (rank-deficient call simulation).** If \(h_\tau<q+1\), the
deterministic perfect \(q\)-SDH solver can be simulated exactly on that call by
a Las Vegas expected-polynomial-time algorithm, conditional on correct
explanations.

**Proof.** Compute
\[
  0\ne\lambda=(\lambda_0,\ldots,\lambda_q)
  \in\ker(C_\tau^{\mathsf T})
\]
and \(f_\lambda(Z)=\sum_{j=0}^q\lambda_jZ^j\). The coefficient vector is
nonzero, so this is a nonzero degree-at-most-\(q\) polynomial.

For a valid query, let \(\beta_\tau\) be the unknown logarithm vector of
\(\mathcal B_\tau\), and write \(H=g^w\). Since \(H\ne1\), \(w\ne0\), and
\[
  C_\tau\beta_\tau
  =w(1,x,\ldots,x^q)^{\mathsf T}.
\]
Multiplication by \(\lambda^{\mathsf T}\) gives
\(w f_\lambda(x)=0\), hence \(f_\lambda(x)=0\). Enumerate the at most \(q\)
roots and retain a candidate \(a\) only when every concrete equality
\(X_j=H^{a^j}\) holds. The check has one passing value exactly when the query
is valid, because \(X_1=H^a\) makes it unique. The simulator then applies the
same \(c=0\) for \(a\ne0\), \(c=1\) for \(a=0\) rule as the deterministic
perfect solver. If no candidate passes, both return \(\bot\). \(\square\)

[PROVED] The root enumeration is exact Las Vegas expected PPT. The verified
Markov-cutoff compiler from A009 gives a strict-PPT implementation at
negligible statistical distance. In extractor formulations, the total distance
also includes \(\epsilon_{\rm ext}\); in the original syntactic AGM it does not.

## Main theorem

**Theorem 4 (oblivious-rank separation).** Let \(R\) be a call-algebraic,
fully-black-box reduction that bases \(q\)-SDH on a single-stage game \(F\). The
fully-black-box guarantee must include the deterministic possibly inefficient
perfect solver \(S_\star\). Suppose that, on every solver-call prefix in every
execution with \(S_\star\),
\[
  n_\tau+\sigma_\tau<q. \tag{1}
\]
Then \(R\) yields an expected-PPT attack on \(F\). For the quantitative
guarantee
\[
  \operatorname{Adv}_F(R^S)\ge
  \operatorname{Succ}_{q\text{-SDH}}(S)/p-\nu,
\]
the expected-PPT attack has advantage at least
\[
  1/p-\nu-\epsilon_{\rm ext}.
\]
A strict-PPT attack has the same bound minus the negligible root-compiler
distance.

**Proof.** Lemma 2 and (1) give \(h_\tau\le q\) at every call. Simulate
\(S_\star\) by Lemma 3 and record every successful response through Lemma 1.
Induction over the joint transcript makes every reply identical to
\(S_\star\)'s reply on the good extractor event. Thus the full expected-PPT
execution is identical to \(R^{S_\star}\) there. Since \(S_\star\) succeeds on
an honest \(q\)-SDH challenge with probability one, the fully-black-box
guarantee gives the stated attack. Coupling loses at most the joint extractor
failure probability, and the strict compiler adds only its negligible
statistical distance. \(\square\)

## The new resource lower bound

**Corollary 5 (linear algebraic debt).** Assume \(q>n\), and that \(F\) is hard
against expected-PPT attacks and supplies at most \(n\) non-base source
elements. Any call-algebraic RO-AGM or AGMOS fully-black-box reduction basing
\(q\)-SDH on \(F\), with a standard nonnegligible qualitative guarantee or the
quantitative guarantee of Theorem 4, must with nonnegligible probability in
its execution with \(S_\star\) reach a solver-call prefix with
\[
  \sigma_\tau\ge q-n. \tag{2}
\]
If \(n=O(1)\), one call must therefore carry \(\Omega(q)\) independent
sampling coefficient directions.

**Proof.** Let \(\delta\) be the probability of the high-rank event in (2).
Run the simulation of Theorem 4 and abort exactly when that efficiently
detectable event first occurs. Outside that event, all calls satisfy (1), so
the truncated execution equals \(R^{S_\star}\) on the good extractor event.
It is therefore within statistical distance at most
\(\delta+\epsilon_{\rm ext}\) of that execution.

More explicitly, if \(\mu\) upper-bounds the advantage of every expected-PPT
attack on \(F\), then the quantitative guarantee implies
\[
  \delta\ge 1/p-\nu-\epsilon_{\rm ext}-\mu.
\]
For strict-PPT hardness, subtract the negligible root-compiler distance as
well. Thus a nonnegligible promised advantage forces a nonnegligible
high-rank probability. \(\square\)

[PROVED] Standard AGM is the case \(\sigma_\tau=0\), recovering Lu--Zhandry's
specialized base-inclusive \((q+1)\)-row versus \((n+1)\)-coordinate count in
the present convention, where \(n\) excludes the canonical generator. RO-AGM
counts the rank of group-valued random-
oracle columns. AGMOS counts the rank of adversarially initiated oblivious-
sampling columns. Pairing outputs in \(G_T\) add no source coordinate in the
ordinary typed bilinear interface; a map back into the source would require a
separate algebraic explanation and is outside this corollary.

## Sharpness and what the theorem does not say

[PROVED] The threshold is exact for any argument that sees only the
coefficient matrix. Take \(C=I_{q+1}\), split its first \(n+1\) columns into the
initial block and its remaining \(q-n\) columns into the sampling block. Then
\(h=q+1\), \(\sigma=q-n\), and no nonzero left-kernel vector exists. For every
\(w\ne0,x\), the hypothetical basis-log vector
\(w(1,x,\ldots,x^q)\) makes the query valid. Thus no coefficient-only root
list can improve (2).

[PROVED] This identity-matrix witness is not a positive reduction and need not
arise from independent well-spread AGMOS samples. It proves only sharpness of
the linear-information argument. Reaching rank \(q-n\) is necessary, not
sufficient, for reducing \(q\)-SDH to a static assumption.

[PROVED] The lower bound is on coefficient rank, not merely the number of
sampling calls. Arbitrarily many oracle answers confined to a lower-rank
coefficient block do not help. Conversely, the theorem does not rule out a
reduction that genuinely injects \(q-n\) sample directions into one call, uses
non-algebraic source outputs, or uses the solver's code non-black-box.

## Executable audit

[EMPIRICAL] code/oblivious_rank.py implements exact normalization, total rank,
sampling rank, the \(q-n\) floor, and toy root-list certificates.
code/tests/test_oblivious_rank.py adds seven tests. Together with A009, the
A010 subsystem accounts for twenty P2.2 tests; A011 later adds three incidence
tests.

[EMPIRICAL] The tests substitute two earlier solver answers and verify the
same evaluated query logs before and after normalization; exhibit the exact
identity-matrix boundary; reject a one-column-short matrix; check malformed
queries; enumerate 36,928 binary matrices with \(q\le2\) and \(q+1\) possibly
redundant sampling columns, retaining every case below the sampling-rank
floor; and exhaustively compare the rank-bounded simulator with the perfect
solver for every \(x\), every nonidentity base, \(r\in\{2,3,5,7\}\), and
\(q\in\{1,2,3\}\).

## Verdict

[PROVED] A010 closes the most defensible model-comparison branch left by A009.
The root-list mechanism remains Lu--Zhandry's. The potentially new theorem is
the extension to established RO-AGM/AGMOS reductions and its sharp call-local
\(q-n\) oblivious-rank lower bound. It replaces “CAT may be a new model” with a
concrete impossibility/resource statement inside models already used in the
literature.

[EMPIRICAL] Publication novelty is plausible but not certified by negative
search. The next external task is expert priority review of Theorem 4 and
Corollary 5, especially against unpublished or very recent AGMOS reduction
work.
