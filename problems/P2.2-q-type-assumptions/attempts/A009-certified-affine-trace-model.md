---
attempt: A009
status: completed
---
# A009 - Certified affine-trace reductions

## Repair target

[PROVED] A008's affine linear algebra is correct, but its reduction class does
not specify how a fixed-representation meta-reduction obtains native-label
relations, and its proof compresses several Lu--Zhandry simulation steps into
a column-count assertion.  A009 must make the relation interface explicit and
give a direct \(q\)-SDH solver simulation.

## Proposed model

[PROVED] A certified affine-trace fully-black-box reduction is a pair
\((R,T)\).  The oracle reduction \(R\) may inspect and compute on the concrete
encodings of a named prime-order group family.  The PPT monitor \(T\), before
each \(q\)-SDH solver call, outputs:

1. a polynomial-size list of typed source labels containing every query label;
2. a total index map for the query labels, checked by concrete group equality;
3. a matrix and vector \(A_\tau,b_\tau\); and
4. the group identities certifying every row.

The monitor receives the public transcript, query, and a read-only snapshot of
the joint reduction/monitor state. Every output on every execution must pass
type, dimension, index-equality, and row verification. Rewinding restores the
monitor state together with the reduction state. The meta-reduction uses only
the supplied system; the model does not assume that every true relation is
found.

## Direct simulator target

[PROVED] Let \(d\) be the affine solution-space dimension at a call.
After parametrization, let
\(\widetilde M\in\mathbb F_r^{(q+1)\times(d+1)}\) contain the coefficient
rows of \(H,X_1,\ldots,X_q\).  If \(d<q\), compute
\(0\ne\lambda\in\ker(\widetilde M^\mathsf T)\) and
\[
  f_\lambda(Z)=\sum_{j=0}^{q}\lambda_jZ^j.
\]
For every valid query \(X_j=H^{x^j}\) with \(H\ne1\), the vector
\((1,x,\ldots,x^q)\) lies in \(\operatorname{col}(\widetilde M)\), so
\(f_\lambda(x)=0\).  The polynomial is nonzero and has at most \(q\) roots.
Finite-field root finding followed by real-group verification should recover
the unique \(x\).

## Novelty discipline

[CITED] Lu--Zhandry §1.1 already gives the specialized
\((q+1)\times(n+1)\) power-ladder matrix, the condition \(q>n\), finite-field
root finding, real-group candidate checks, and the same-input/output simulator.
Section 1.4 also covers AGM reductions that explain every output from prior
inputs. A009 therefore claims none of the root-list, base-row off-by-one, or
exact-response mechanism as new. The candidate contribution is only the
explicit fixed-representation certificate interface allowing raw native labels
plus a public call-local quotient. AGMOS and RO-AGM are the closest prior
models for raw group labels and must be compared; no strict extension or
publication-level priority claim is made.

## Formal model

[PROVED] Let
\(\mathcal G_*=\{(G_\lambda,r_\lambda,g_\lambda,\mathrm{Enc}_\lambda)\}\)
be a named family of efficiently operated cyclic groups of known prime order.
The encoding and every native operation are fixed parts of the family.

[PROVED] The \(q\)-SDH solver interface accepts
\[
  Q=(H,X_1,\ldots,X_q).
\]
The query is valid when \(H\ne1\) and there exists
\(x\in\mathbb F_r\) such that \(X_j=H^{x^j}\) for every \(j\).  A valid answer
is \((c,Y)\) with \(c\ne-x\) and \(Y=H^{(x+c)^{-1}}\).

[PROVED] Define the deterministic, possibly inefficient perfect solver
\(S_\star\) as follows.  It brute-forces the unique \(x\) for a valid query,
returns \(\bot\) for an invalid query, and otherwise chooses
\[
  c_\star(x)=
  \begin{cases}
    0,&x\ne0,\\
    1,&x=0,
  \end{cases}
\]
and returns \((c_\star(x),H^{(x+c_\star(x))^{-1}})\).

[PROVED] A **CAT-FBB reduction** is a pair \((R,T)\):

1. \(R\) is a PPT oracle reduction over the fixed representation family.  It
   may inspect encodings and use arbitrary native PPT code.
2. For every possibly inefficient solver \(S\), non-negligible \(q\)-SDH
   success implies non-negligible advantage for \(R^S\). The quantitative
   subtype additionally has a polynomial \(p\) and negligible function
   \(\nu\) such that every \(S\) satisfies
   \[
     \operatorname{Adv}_F(R^S)\ge
     \operatorname{Succ}_{q\text{-SDH}}(S)/p(\lambda)-\nu(\lambda).
   \]
   Thus the guarantee includes \(S_\star\).
3. Before each solver call, \(T\) receives the public transcript, query, and a
   read-only state snapshot, and outputs a polynomial-size ordered label list,
   a total index map for \(H,X_1,\ldots,X_q\), and a system
   \(A_\tau z=b_\tau\).
4. The verifier checks every mapped label by concrete group equality and every
   row through \(\prod_iL_i^{A_{ji}}=g^{b_j}\). Failure on any execution means
   the pair is not CAT-FBB. Rewinding restores \(T\)'s state with \(R\)'s. The
   meta-reduction uses no unprovided relation and does not assume that the
   certificate is complete.
5. The call-prefix dimension
   \(d(\tau)=m-\operatorname{rank}(A_\tau)\) is bounded on every execution.

[PROVED] This is an instrumented reduction class, not a theorem about an
arbitrary fixed-representation machine.  “Efficiently available” now means
that \(T\) actually outputs the data before the corresponding call.

## Lemma 1: call-local affine coefficients

[PROVED] Given a valid CAT certificate, Gaussian elimination computes
\[
  z=z^{(0)}+U\theta
\]
with \(\theta\in\mathbb F_r^d\).  Associate to \(L_i\) the row
\[
  v_i=(z_i^{(0)},U_{i,1},\ldots,U_{i,d})\in\mathbb F_r^{d+1}.
\]
For the actual parameter vector \(\eta=(1,\theta)\),
\(\log_gL_i=v_i\eta^\mathsf T\).  This calculation uses only
\(A_\tau,b_\tau\).

## Lemma 2: direct root list and the specialized off-by-one gain

[PROVED] Let
\(\widetilde M\in\mathbb F_r^{(q+1)\times(d+1)}\) have row zero equal to the
coefficient vector of \(H\) and row \(j\) equal to that of \(X_j\). If
\(d<q\), Gaussian elimination gives
\(0\ne\lambda\in\ker(\widetilde M^\mathsf T)\). Define
\[
  f_\lambda(Z)=\sum_{j=0}^q\lambda_jZ^j.
\]
The monomials \(1,Z,\ldots,Z^q\) are linearly independent, so
\(\lambda\ne0\) implies \(f_\lambda\ne0\).  Consequently it has at most \(q\)
roots in \(\mathbb F_r\), and all roots are enumerable in randomized
expected polynomial time by Las Vegas finite-field polynomial factorization.

[PROVED] If the query is valid, write \(H=g^w\), where \(w\ne0\).  Its actual
coefficient evaluation gives
\[
  \widetilde M\eta^\mathsf T
  =w(1,x,x^2,\ldots,x^q)^\mathsf T.
\]
Hence the moment vector lies in \(\operatorname{col}(\widetilde M)\), and
\[
  f_\lambda(x)
  =\lambda^\mathsf T(1,x,\ldots,x^q)^\mathsf T
  =0.
\]
Thus the hidden exponent is always in the computed root list.

[PROVED] Including \(H\) is a specialized \(q\)-SDH improvement over the
earlier A008 sketch, which used only \(X_1,\ldots,X_q\). It changes the
condition from \(d+1<q\) to \(d+1<q+1\), equivalently \(d<q\). The published
general \(q\)-type theorem retains its own \(n<q-1\) convention and is not
being restated.

## Lemma 3: perfect-solver simulation

[PROVED] The Las Vegas expected-PPT simulator rejects \(H=1\), computes the
root list above, and checks every candidate \(a\) by testing
\[
  X_j\stackrel?=H^{a^j}\qquad(1\le j\le q)
\]
in the real group.  If a candidate passes, it is unique because
\(X_1=H^a\) and every nonidentity element generates a prime-order group.  The
simulator then uses the same \(c_\star(a)\) rule as \(S_\star\).  If no
candidate passes, it returns \(\bot\).

[PROVED] The output depends only on the solver query, not on which valid CAT
presentation found it.  Therefore repeated calls, alternative certificates,
and rewinding receive exactly the response of the same stateless deterministic
solver \(S_\star\).

[PROVED] Let \(P(q,\log r)\) bound the expected runtime of the chosen Las Vegas
factorization algorithm. By Markov, a trial capped at \(2P\) succeeds with
probability at least \(1/2\). Deterministic multiplication and irreducibility
tests verify a returned complete factorization. Repeating \(\lambda\) fresh
capped trials gives failure at most \(2^{-\lambda}\) per call. If \(R\) makes
at most \(N_R(\lambda)\) calls, coupling and a union bound give statistical
distance at most \(N_R(\lambda)2^{-\lambda}\) for the full execution.

## Theorem: CAT-FBB separation

[PROVED] If every solver-call prefix and every accepted alternative
certificate of a CAT-FBB reduction satisfies
\[
  d(\tau)\le\kappa<q,
\]
then the reduction yields an expected-PPT attack with exactly the
\(R^{S_\star}\) output distribution and a strict-PPT attack at negligible
statistical distance. The theorem itself does not use fixed size; fixed-size
premises are its intended application.

[PROVED] The meta-reduction runs \(R\) against the real fixed-assumption
challenger, verifies each total index map and monitor certificate, and replaces every call to
\(S_\star\) with the simulator of Lemma 3.  The threshold gives
\(d+1<q+1\), so each call is expected polynomial time.  For every fixing of all
random coins and challenger messages, the Las Vegas execution is identical
to \(R^{S_\star}\).  Hence their success probabilities are equal.  Since the
fully-black-box premise covers the successful possibly inefficient solver
\(S_\star\), the resulting expected-PPT machine has non-negligible advantage.
For the quantitative subtype it has advantage at least
\(1/p(\lambda)-\nu(\lambda)\). Under strict PPT, the same conclusion loses
only the negligible coupling term above.

## Relation to existing models

[CITED] Lu--Zhandry §1.1 already gives the specialized power-ladder simulation.
Their Theorem 5.2 proves the broader generic-representation separation, and
Section 1.4 explicitly includes AGM reductions whose every output comes with a
linear explanation from prior inputs. Their Lemma 5.1 is the general
polynomial/subspace intersection lemma, Lemma 5.3 bounds the candidate set,
Lemma 5.4 proves simulator efficiency, and Lemma 5.5 with the subsequent
hybrids transfers the transcript and success probability.

[PROVED] CAT-FBB recovers these cases but does not supersede them. AGMOS and
RO-AGM already model raw oracle or group-hash labels by adding them to the
representation basis. CAT's only potentially separate feature is that public
late affine relations may quotient initially unexplained labels at the call.
It is not a knowledge extractor and no strict inclusion with AGMOS is claimed.
An \(s\)-fresh execution is CAT with the challenge and fresh labels as a free
basis.  CAT can be strictly sharper than the execution-wise fresh count when
relations become available after first use but before the solver call.

## Typed bilinear boundary

[PROVED] If all source logs are affine in \(\kappa\) parameters, substituting
them into pairing outputs produces degree-at-most-two polynomials in those
parameters.  The full monomial lift has dimension
\(\binom{\kappa+2}{2}\).  If every target label used by a target-valued
\(q\)-type call is either certified in that lift or one of \(\tau\) raw target
coordinates, then its call matrix has at most
\(\binom{\kappa+2}{2}+\tau\) columns.

[PROVED] This is a typed trace-dimension lemma.  A separation for a general
target-valued \(q\)-type game additionally requires its explicit breaking
algorithm and the Lu--Zhandry \(q\)-type interface.  It must not be stated as
an unconditional \(q\)-SDH theorem.  Source-valued \(q\)-SDH needs only the
linear CAT theorem because pairings have no target-to-source output.

## Structured-label boundary

[CITED] In the structured GGM, a successful factorization
\(\ell=\pi_{i_1}\star\cdots\star\pi_{i_t}\) supplies an exponent vector and
therefore a linear relation.  The model does not expose such a factorization
for every label; Theorem 4.2 charges a separate factorization cost.

[PROVED] CAT therefore gives a conditional transfer only for the labels whose
star derivations or factorizations are actually available before the solver
call.  Density alone remains unrelated to call-prefix affine dimension.

## Validation

[EMPIRICAL] Thirteen unit tests and the deterministic
\(\mathbb F_{101}\) audit cover the affine trace, direct root list, and toy
solver-response semantics. In the recorded eight-row, three-column
\((H,X_1,\ldots,X_7)\) fixture, the computed
annihilator is nonzero, kills every matrix column, contains the hidden
exponent in a root list of size at most seven, handles exponent zero, and
rejects a full-row-rank matrix. An exhaustive check over every query for
\(r\in\{2,3,5,7\}\) and \(1\le q\le3\) matches the CAT simulator with
\(S_\star\), including malformed queries. Other tests cover arbitrary bases,
alternative certificates, repeated calls, and composite-modulus rejection.
This validates exact bookkeeping and response semantics, not hardness or
novelty.

## Verdict

[PROVED] The revised theorem is a self-contained specialization of the
Lu--Zhandry solver simulation to an explicit verified quotient interface. It
is exact in expected polynomial time and negligible-distance in strict PPT.
Its publication value depends entirely on a future model-comparison theorem
and a natural class whose late public affine relations add scope beyond the
established models; no priority beyond the interface formulation is recorded.
