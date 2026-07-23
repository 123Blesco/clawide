---
attempt: A042
status: theorem-proved-generic-characteristic-piecewise-polynomial-closed
---
# A042 - The piecewise polynomial character barrier

## 1. The branch exponent can improve in the forward-character model

A023 showed that the checked discrete-log interpolation machinery does not
improve the \(B^2\) branch loss for arbitrary rational-map branches. A041
adds a special structure absent there: every polynomial leaf outputs the
same **forward primitive character**, and the leaf's monomial evaluation
space is defined over \(\mathbb Q\).

That structure changes the answer. Galois conjugation supplies every
nontrivial Fourier column on the same branch. Chebotarev's nonvanishing-minor
theorem then forces the leaf evaluation code to be full on that branch.
The resulting tradeoff is linear in the number of branches.

## 2. Restricted evaluation spaces

Fix rational features
\[
  U=(u_1,\ldots,u_m),\qquad u_i\in\mathbb Q^r.
\]
For \(S\subseteq C_r\), let
\[
  \mathcal E_D(U;S)=
  \operatorname{span}_{\mathbb Q}
  \left\{
    \bigl(U(j)^\alpha\bigr)_{j\in S}:|\alpha|\le D
  \right\}\subseteq\mathbb Q^S. \tag{A042.1}
\]

### Theorem A042.1 - every character leaf has full restricted rank

Let \(\zeta\) be a primitive complex \(r\)-th root. If
\[
  F\in\mathbb Q(\zeta)[X_1,\ldots,X_m],
  \qquad\deg F\le D,
\]
satisfies
\[
  F(U(j))=\zeta^{aj}
  \qquad(j\in S),\qquad a\ne0, \tag{A042.2}
\]
then
\[
  \dim_{\mathbb Q}\mathcal E_D(U;S)=|S|. \tag{A042.3}
\]

**Proof.**
The scalar extension of \(\mathcal E_D(U;S)\) contains
\(c_a|_S\). It is Galois-stable, so it contains
\[
  c_{ab}|_S,\qquad b\in(\mathbb Z/r\mathbb Z)^\times. \tag{A042.4}
\]
If \(|S|\le r-1\), choose any \(|S|\) nonzero frequencies. Their restricted
Fourier matrix is a square minor of the prime-order Fourier matrix and is
nonzero by Chebotarev's theorem. Hence (A042.4) spans all of
\(\mathbb Q(\zeta)^S\).

If \(S=C_r\), the nontrivial characters span the codimension-one
nonconstant Fourier space, while the constant monomial belongs to
\(\mathcal E_D(U;S)\). Again the evaluation space is full. \(\square\)

## 3. Linear branch tradeoff

### Corollary A042.2 - piecewise degree/branch bound

Suppose
\[
  C_r=S_1\sqcup\cdots\sqcup S_B
\]
and branch \(i\) uses a total-degree-at-most-\(D\) polynomial in the same
\(m\) rational features to output \(\zeta^{aj}\) on \(S_i\). Then
\[
  B\binom{m+D}{m}\ge r. \tag{A042.5}
\]

If every leaf is written with \(s_i\) explicit monomials, then
\[
  \sum_i s_i\ge r \quad(B\ge2),\qquad
  s_1\ge r-1 \quad(B=1). \tag{A042.6}
\]

If a binary decision tree has predicate depth \(b\) and each leaf is a
division-free fan-in-two arithmetic circuit of multiplicative depth
\(\delta\), then
\[
  2^b\binom{m+2^\delta}{m}\ge r. \tag{A042.7}
\]
In particular
\[
  b+m\delta\ge\log_2r-m. \tag{A042.8}
\]

**Proof.**
Theorem A042.1 gives
\[
  |S_i|
  \le\dim\mathcal E_D(U;S_i)
  \le\binom{m+D}{m}.
\]
Summing over the partition gives (A042.5). On a proper branch, the restricted
nontrivial characters already have rank \(|S_i|\), so its explicit monomial
support has size at least \(|S_i|\). This gives (A042.6). Finally a
depth-\(b\) binary tree has at most \(2^b\) leaves, a
multiplicative-depth-\(\delta\) leaf has formal degree at most \(2^\delta\),
and
\[
  \binom{m+2^\delta}{m}
  \le(2^\delta+1)^m
  \le2^{m(\delta+1)}.
  \qquad\square
\]

This is the requested improvement from branch exponent \(2\) to \(1\), but
only in this forward-character polynomial feature model. It does not improve
Theorem 4.1 for arbitrary piecewise rational maps into arbitrary affine
groups.

## 4. Uniform generic-characteristic theorem over all partitions

Assume now that the features are integral. Put
\[
  M=\binom{m+D}{m}<r.
\]
For every \(T\subset C_r\) with \(|T|=M+1\), choose a primitive integral
annihilator \(\lambda_T\) of \(\mathcal E_D(U;T)\), extend it by zero outside
\(T\), and put
\[
  R_T=
  \operatorname{Res}\!\left(
    \Phi_r,\sum_j(\lambda_T)_jX^j
  \right). \tag{A042.9}
\]
Because the constant monomial is present,
\[
  \sum_j(\lambda_T)_j=0.
\]
Thus \(\lambda_T\) is nonconstant, including when \(T=C_r\), and
\(R_T\ne0\). Define the explicit nonzero integer
\[
  \Delta_{U,D}=
  \prod_{\substack{T\subset C_r\\|T|=M+1}}R_T. \tag{A042.10}
\]

### Theorem A042.3 - partition-uniform modular branch barrier

For every prime
\[
  \ell\nmid r\Delta_{U,D}, \tag{A042.11}
\]
a degree-\(D\) polynomial over any extension of \(\mathbb F_\ell\) can agree
with a primitive order-\(r\) character on at most \(M\) subgroup elements.
Consequently every partition into \(B\) degree-\(D\) polynomial leaves obeys
\[
  B\binom{m+D}{m}\ge r. \tag{A042.12}
\]

This conclusion is uniform over **all** branch partitions and all
extension-field coefficients; the partition need not be fixed before the
target prime. Only the integer feature tuple and degree bound are fixed.

**Proof.**
If one leaf agreed on \(M+1\) points, restrict to such a subset \(T\).
Applying \(\lambda_T\) to the modular character gives a common root of
\(\Phi_r\) and the annihilator polynomial, hence
\(\ell\mid R_T\mid\Delta_{U,D}\), a contradiction. Every branch therefore
has at most \(M\) points, and summing gives (A042.12). \(\square\)

## 5. Exact order-11 certificate

For the lifted order-\(11\) \(x/y\) features, the tested prime
\(\ell=331\) has maximum primitive-character agreement
\[
  (1,3,6,10)
\]
in degrees \(0,1,2,3\), exactly the monomial counts. At the exceptional prime
\(\ell=23\), the profile is
\[
  (1,4,8,11).
\]
The degree-one oversized branch
\[
  T=\{0,1,4,5\}
\]
has annihilator
\[
  (31,-97,0,0,148,-82,0,0,0,0,0)
\]
and a nonzero 74-bit resultant divisible by \(23\) but not \(331\). Thus the
finite exceptional set is not an artifact, and the subset resultant detects
the exact oversized branch.

## 6. Prior art and honest boundary

- [CITED] Chebotarev's theorem that every square minor of the prime-order
  complex Fourier matrix is nonzero is the central classical ingredient;
  Tao gives the checked modern proof and uncertainty formulation.
- [CITED] Emmrich--Kunis show why the all-minors statement does not survive
  automatically in finite characteristic. A042 therefore replaces it by the
  explicit product of subset resultants.
- [CITED] Coppersmith--Shparlinski and the A023 interpolation line recover a
  \(B^2\) tradeoff from arbitrary-subset overlap for inverse discrete-log
  polynomials. They do not use the full Galois orbit of one forward
  character on every leaf.
- [PROVED] The repository-original synthesis is the exact
  Galois/Chebotarev full-leaf-rank theorem, the linear-\(B\)
  piecewise-feature tradeoff, and the partition-uniform modular resultant
  barrier.

A bounded web and primary-source search on 2026-07-23 found no checked source
stating this combination. That is an audited repository claim, not a
publication-level priority claim.

A042 still does not prove a superpolynomial gate lower bound. It leaves:

1. polynomial-size factored leaves with the required exponential expanded
   degree and support;
2. feature tuples or instruction sets chosen as functions of \(\ell\);
3. target primes dividing \(\Delta_{U,D}\);
4. divisions, comparisons, bit extraction, carries, and arbitrary Boolean
   leaf circuits.

It nevertheless closes ordinary low-degree or explicitly sparse branching:
outside the explicit exceptional set, branch count can trade only linearly
against monomial capacity.
