---
attempt: A012
status: completed
---
# A012 - Exact affine sections and leakage-stable adaptive simulation

## Target and outcome

[PROVED] A011 used only the global cardinality
\(|\mathcal M_q|=r(r-1)\). That loses almost a factor of \(r\) for every
proper affine subspace and leaves adaptive coefficient dependence untreated.
A012 replaces it with the exact affine-section geometry of the moment cone
and charges all dependence to a conditional min-entropy leakage factor.

[PROVED] The resulting simulator is adaptive and multi-call. It does not
assume that a later coefficient matrix is independent of earlier sample
logs. If conditioning on the coefficient view increases the largest sample-log
point mass by at most a factor \(\kappa\), then \(T\) adaptive calls add error
at most
\[
  T\kappa\frac{m(r-1)}{r^m},
  \qquad m=q-n\ge2,
\]
for odd prime \(r\). Thus a polynomial leakage factor is harmless even at the
new sharp gap \(q\ge n+2\). The remaining standard-AGMOS question is no
longer an unspecified feedback problem: it is whether its coefficient view
has polynomial conditional leakage, or whether FPR/TOFR can replace that
property.

## 1. Exact geometry of the moment cone

Let
\[
  v(x)=(1,x,\ldots,x^q),\qquad
  \mathcal M_q=\{w v(x):w\in\mathbb F_r^*,\ x\in\mathbb F_r\}.
\]
For each \(x\), the nonzero points on
\(L_x=\operatorname{span}\{v(x)\}\) form one ruling of the cone.

**Theorem 1 (exact affine-section maxima).** Let
\(A=u+V\subseteq\mathbb F_r^{q+1}\), where
\(\dim V=\sigma\).

1. If \(A\) is linear, equivalently \(u\in V\), then
   \[
     |A\cap\mathcal M_q|
     \le \min\{\sigma,r\}(r-1)
     \quad(0\le\sigma\le q).
   \]
   For \(\sigma=q+1\), \(A\) is the ambient space and the intersection has
   size \(r(r-1)\).
2. If \(A\) is not linear, equivalently \(u\notin V\), then
   \[
     |A\cap\mathcal M_q|
     \le \min\{\sigma+1,r\}
     \quad(0\le\sigma\le q-1),
   \]
   while an affine hyperplane \((\sigma=q)\) has at most \(r\) moment
   points.

Every displayed maximum is attained for suitable \(A\).

**Proof.** Any \(k\le q+1\) vectors \(v(x_1),\ldots,v(x_k)\) with distinct
\(x_i\)'s are linearly independent: their first \(k\) coordinates form a
Vandermonde matrix.

If \(A=V\) is linear and contains one nonzero point of \(L_x\), it contains
all \(r-1\) nonzero points of that ruling. A \(\sigma\)-dimensional space can
contain at most \(\sigma\) distinct ruling directions, and there are only
\(r\) directions available. This proves the first bound.

If \(u\notin V\), then \(A\) cannot contain two points on the same ruling.
Indeed, their difference would put \(v(x)\) in \(V\); either point would then
also lie in \(V\), forcing \(u\in V\). Thus all points in
\(A\cap\mathcal M_q\) have distinct \(x\)-coordinates. When
\(\sigma\le q-1\), any \(\sigma+2\) such points would be linearly, hence
affinely, independent, contradicting \(\dim A=\sigma\). For
\(\sigma=q\), there is at most one point for each of the \(r\) rulings.

Sharpness is explicit. A span of \(\sigma\) ruling directions attains the
linear bound when \(\sigma\le r\); if \(r<\sigma\), extend the span of all
\(r\) directions. The affine hull of \(\sigma+1\) distinct moment points is
nonlinear and attains the second bound; when \(r<\sigma+1\), extend the affine
hull of all \(r\) points inside a hyperplane avoiding zero. Finally,
\(y_0=1\) is an affine \(q\)-plane containing exactly the \(r\) points
\(v(x)\). \(\square\)

## 2. Uniform and leakage-dependent incidence

**Corollary 2 (refined uniform rank-or-rarity).** Let
\(Q\) be uniform in \(\mathbb F_r^s\), let
\(D\in\mathbb F_r^{(q+1)\times s}\) have rank \(\sigma\), and put
\(A=u+\operatorname{im}D\). Then
\[
  \Pr[u+DQ\in\mathcal M_q]
  \le \frac{I(A)}{r^\sigma},
\]
where \(I(A)\) is the appropriate bound from Theorem 1. In particular, for
\(\sigma\le q\) and odd \(r\), the orientation-free bound is
\[
  \Pr[u+DQ\in\mathcal M_q]
  \le \frac{\sigma(r-1)}{r^\sigma}.
\]

[PROVED] This strictly improves A011's
\(r(r-1)/r^\sigma\) bound on every proper linear section. At
\(\sigma=2\), it is about \(2/r\), whereas the old bound is vacuous.

**Theorem 3 (conditional min-entropy incidence).** Let \(Z\) be a coefficient
view that determines whether the adaptive call occurs, its full explanation
matrix, and hence its offset \(u\) and sample matrix \(D\). It may include the
prior coefficient and solver-outcome transcript, but need not include raw
sample encodings or sampling seeds beyond what is compressed into these
choices. For a fixed realization \(Z=z\),
write
\[
  \kappa(z)
  =r^s\max_{a\in\mathbb F_r^s}\Pr[Q=a\mid Z=z].
\]
The pair \((u,D)\) may be an arbitrary function of \(Z\) and hence may be
correlated with \(Q\). Conditional on \(Z=z\),
\[
  \Pr[u+DQ\in\mathcal M_q\mid Z=z]
  \le
  \min\left\{1,\frac{\kappa(z) I(A)}{r^\sigma}\right\}.
\]

**Proof.** Every point in the affine image of a rank-\(\sigma\) map has
exactly \(r^{s-\sigma}\) preimages. The valid event therefore contains at
most \(I(A)r^{s-\sigma}\) sample vectors. Each has conditional probability at
most \(\kappa(z)/r^s\). Multiplication proves the claim. \(\square\)

[PROVED] Independence is exactly the special case \(\kappa=1\). Arbitrary
solver-feedback or encoding dependence compressed into the coefficient view
is permitted; it is not hidden, but paid for by \(\kappa\). If that view
determines all sample logs, then \(\kappa=r^s\) and the theorem correctly
becomes vacuous.

## 3. Adaptive multi-call meta-reduction

**Theorem 4 (leakage-stable adaptive separation).** Let \(R\) be an A010
call-algebraic fully-black-box reduction from \(q\)-SDH to a single-stage game
\(F\) contributing at most \(n\) non-base source elements. Suppose \(R\)
makes at most \(T\) solver calls. At every call, after conditioning on the
fixed-game logarithms and all coefficient-view data \(Z_\tau\), assume the
relevant sample-log vector satisfies
\(\kappa(Z_\tau)\le\kappa\). Put \(m=q-n\ge2\).

There is a Las Vegas expected-PPT simulator whose transcript has statistical
distance at most
\[
  \epsilon_{\rm ext}
  +T\kappa\frac{J_m}{r^m},
  \qquad
  J_m=\max\{m(r-1),m+1\},
\]
from the deterministic perfect solver transcript. For odd prime \(r\),
\(J_m=m(r-1)\). Under the quantitative reduction guarantee, the resulting
attack on \(F\) has advantage at least
\[
  \frac1p-\nu-\epsilon_{\rm ext}
  -T\kappa\frac{m(r-1)}{r^m}.
\]
A strict-PPT attack subtracts the A009 root-compiler distance as well.

**Proof.** Normalize each call as in A010. If its full query matrix has rank at
most \(q\), use the exact root-list simulator. If it has rank \(q+1\), return
\(\bot\). The latter response differs from the perfect solver only when that
full-rank query is valid.

At a full-rank call, the A010 rank budget forces sample rank
\(\sigma\ge m\). Theorem 3 bounds its conditional validity probability by
\(\kappa I(A)/r^\sigma\). For \(\sigma\le q\), Theorem 1 gives
\(I(A)\le\max\{\sigma(r-1),\sigma+1\}\); the resulting ratio is nonincreasing
for \(\sigma\ge1\). The full ambient case \(\sigma=q+1\) is smaller still.
Thus every unsimulatable call differs with probability at most
\(\kappa J_m/r^m\). Sum over the at most \(T\) adaptive calls and add the
joint extractor failure probability. The reduction guarantee then gives the
advantage bound. \(\square\)

**Corollary 5 (new endpoint).** If \(r\) is exponential in the security
parameter while \(T,\kappa,q,n,p\) are polynomially bounded and
\(q\ge n+2\), the simulation error is negligible. Hence no reduction in this
conditional-leakage class can base \(q\)-SDH on a game hard for expected-PPT
attacks.

## 4. Sharp boundary and unresolved standard-model step

[PROVED] The gap \(m=2\) is the first one killed by incidence. At \(m=1\), a
rank-one linear section equal to a ruling has validity
\((r-1)/r\). Thus neither Theorem 1 nor any argument depending only on
conditional point mass and affine dimension can make the one-direction case
negligible.

[CITED] AGMOS Definition 1 supplies algebraic explanations relative to raw
oblivious-sampling answers, and its sampling oracle returns both the encoded
group element and its encoding seed. Coefficients may depend on all answers
seen so far. Consequently, conditioning on the entire raw standard-model view
would normally determine the hidden group element information-theoretically
and make a statistical leakage factor vacuous, even when recovering the
discrete logarithm is computationally hard. AGMOS does not by definition
assert a polynomial bound for the smaller coefficient view used in Theorem 4.
FPR and TOFR constrain different algebraic relations. Therefore Theorem 4 is
not an unconditional AGMOS impossibility theorem.

[PROVED] This corrects A011's overly narrow diagnosis. Solver feedback is one
source of coefficient/log dependence, not the only one. The precise remaining
question is now:

> Does the target RO-AGM/AGMOS execution guarantee polynomial conditional
> coefficient-view leakage, or can its FPR/TOFR or discrete-log hypotheses
> imply an equivalent *computational* incidence bound even when the raw
> transcript has maximal statistical leakage?

## 5. Executable adversarial audit

[EMPIRICAL] `code/oblivious_rank.py` implements the exact piecewise section
bound, the conditional-leakage multiplier, and the adaptive union bound.
`code/tests/test_moment_incidence.py` checks sharp linear, nonlinear, affine-
hyperplane, and full-space examples.

[EMPIRICAL] Exhaustive enumeration found no counterexample among all 20,195
degree-two/two-sample affine images and all 535,537 degree-three/two-sample
affine images over \(\mathbb F_2\) and \(\mathbb F_3\), for a total of
555,732 affine sections. The P2.2 suite now contains 26 tests.

## Verdict

[PROVED] A012 is strictly stronger than A011. It improves the useful threshold
from \(q\ge n+3\) to \(q\ge n+2\), survives arbitrary adaptive dependence up
to an explicit conditional leakage factor, and turns the remaining AGMOS gap
into one model property that can be proved or falsified.
