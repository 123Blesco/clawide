---
attempt: A049
status: theorem-proved-arbitrary-finite-abelian-factor-decoder
---
# A049 - Finite-module calibration removes all factor coset hypotheses

## 1. Model

Let \(C=\langle P\rangle\) have prime order \(r\). Let \(T\) be an explicit
finite abelian target group, let \(N\) be a public annihilator of \(T\), and
let
\[
  h\in T,\qquad |h|=r,\qquad r\mid N.
  \tag{A049.1}
\]
Suppose arbitrary coordinate-aware subroutines expose finite factor images
\[
  V_i=g_i(C)\subset T
  \tag{A049.2}
\]
and public signs \(\varepsilon_i\in\{-1,1\}\) such that
\[
  \prod_i g_i(jP)^{\varepsilon_i}=h^{aj+b}
  \qquad(j\in\mathbb F_r),
  \tag{A049.3}
\]
where \(a\ne0\) and \(b\) are public. Put
\[
  A=\sum_i|V_i|,\qquad
  R=\mathbb Z/N\mathbb Z.
  \tag{A049.4}
\]

There is no cyclotomic-coset condition, no target exponent labeling, and no
cyclicity assumption on \(T\). A factor image may meet arbitrarily many
cosets of \(\langle h\rangle\), including when \(r^2\mid N\).

Index one formal coordinate by a constant and by every pair \((i,v)\) with
\(v\in V_i\). Define the signed incidence row
\[
  z(j)=
  \left(
    1,\
    \bigl(\varepsilon_i\mathbf1_{\{g_i(jP)=v\}}\bigr)_{(i,v)}
  \right)
  \in R^{A+1}.
  \tag{A049.5}
\]

## 2. Finite-module span sampling

### Lemma A049.1 - distribution-free finite-module span bound

Let \(X_1,\ldots,X_{m+1}\) be iid random elements of a finite
\(R\)-module \(M\). Then
\[
  \Pr\!\left[
    X_{m+1}\notin
    \langle X_1,\ldots,X_m\rangle_R
  \right]
  \le
  \frac{\log_2|M|}{m+1}.
  \tag{A049.6}
\]
In particular, for \(M\subseteq R^n\),
\[
  \Pr[\text{failure}]
  \le
  \frac{n\lceil\log_2N\rceil}{m+1}.
  \tag{A049.7}
\]

**Proof.**
Let \(M_s=\langle X_1,\ldots,X_s\rangle_R\) and let \(I_s\) indicate the
strict inclusion \(M_{s-1}\subsetneq M_s\). Every strict inclusion of finite
modules has index at least \(2\). Hence along every sample sequence,
\[
  \sum_s I_s\le\log_2|M|.
  \tag{A049.8}
\]
Put \(p_s=\Pr[I_s=1]\). Since \(X_s\) is independent of \(M_{s-1}\),
\[
  p_s=\mathbb E[1-\nu(M_{s-1})],
  \tag{A049.9}
\]
where \(\nu\) is the common distribution. The modules \(M_s\) only grow, so
\(p_s\) is nonincreasing. Taking expectations in (A049.8) gives
\[
  (m+1)p_{m+1}
  \le\sum_{s=1}^{m+1}p_s
  \le\log_2|M|.
  \tag{A049.10}
\]
This is (A049.6); \(|M|\le N^n\) gives (A049.7). \(\square\)

This is the finite-module analogue of Shamir's vector-space span lemma. The
proof needs neither a field nor a rank function.

## 3. The decoder

Choose independent uniform known calibration scalars
\[
  T_1,\ldots,T_m\in\mathbb F_r.
  \tag{A049.11}
\]
Evaluate their factor tuples and record \(z(T_s)\). Given a challenge row
\(z(J)\), solve the linear congruence system
\[
  z(J)=\sum_{s=1}^m\lambda_sz(T_s)
  \qquad(\lambda_s\in R).
  \tag{A049.12}
\]
If it is consistent, output
\[
  \widehat J
  =
  a^{-1}
  \left(
    \sum_s(\lambda_s\bmod r)(aT_s+b)-b
  \right)
  \pmod r.
  \tag{A049.13}
\]

### Theorem A049.2 - arbitrary finite-abelian factor calibration

For independent uniform \(J,T_1,\ldots,T_m\), the decoder returns \(J\) with
probability at least
\[
  1-
  \frac{(A+1)\lceil\log_2N\rceil}{m+1}.
  \tag{A049.14}
\]
It uses \(m+1\) joint factor evaluations, equality tests in \(T\), and linear
congruence solving over \(R\). It does not compute a target discrete
logarithm.

**Proof.**
Let \(F=R^{A+1}\), and define an \(R\)-module homomorphism
\[
  \Phi:F\longrightarrow T
  \tag{A049.15}
\]
by sending the constant basis vector to the identity and the basis vector
\((i,v)\) to \(v\). This is well defined because \(N\) annihilates \(T\).
Equation (A049.3) says
\[
  \Phi(z(j))=h^{aj+b}.
  \tag{A049.16}
\]

If (A049.12) holds, its constant coordinate gives
\[
  \sum_s\lambda_s=1\pmod N.
  \tag{A049.17}
\]
Applying \(\Phi\) gives
\[
  h^{aJ+b}
  =
  h^{\sum_s\lambda_s(aT_s+b)}.
  \tag{A049.18}
\]
Since \(h\) has exact order \(r\), (A049.17)--(A049.18) imply exactly
\(J=\widehat J\). Lemma A049.1 applied to the support span of the incidence
rows proves (A049.14). \(\square\)

### Corollary A049.3 - polynomial factor alphabets collapse to ECDLP

If
\[
  A=(\log r)^{O(1)}
  \quad\text{and}\quad
  \log N=(\log r)^{O(1)},
  \tag{A049.19}
\]
then joint factor evaluation gives a randomized polynomial-time ECDLP
algorithm on \(C\).

**Proof.**
Take
\[
  m=4(A+1)\lceil\log_2N\rceil.
  \tag{A049.20}
\]
Theorem A049.2 gives success greater than \(3/4\) on a uniform challenge.
For arbitrary \(Q=jP\), randomize it to \(Q+SP\), decode \(j+S\), and
subtract the known uniform \(S\). Repetition amplifies success.

Linear congruence systems modulo composite \(N\) reduce to integer Smith or
Hermite normal form and are solvable in deterministic polynomial bit
complexity without factoring \(N\). \(\square\)

## 4. Consequences

A049 strictly subsumes the decoding conclusions of A046--A048:

- public exponent tables are unnecessary;
- factor alphabets and exponent labels may be unknown;
- factor images need not lie in one cyclotomic coset;
- the target need not be cyclic;
- \(r^2\mid N\) is allowed; and
- no public retraction or cofactor projection is needed.

The proof sees factor values only as equality-comparable symbols and uses
the target operation only to justify the formal homomorphism \(\Phi\).
Arbitrary coordinates, branching, comparisons, carries, exceptional target
parameters, denominators, and nested divisions inside the exposed factor
subroutines are therefore permitted.

## 5. Certificate

The A048 order-\(11\) fixture has target
\(\mathbb F_{23}^{\times}\), annihilator \(N=22\), five signed factors, and
raw total alphabet \(A=10\). Its first factor meets both
\(\langle h\rangle\)-cosets. Without projecting any value, module calibration
over \(\mathbb Z/22\mathbb Z\) at
\[
  \{0,1,2,4,8\}
  \tag{A049.21}
\]
decodes all \(11\) source scalars. The certificate solves the congruence
system modulo \(2\) and \(11\) and combines the coefficients by CRT.

## 6. Prior-art reconciliation and exact residual

- [CITED] Shamir's Lemma 13 is the vector-space predecessor of Lemma A049.1.
  A049 replaces dimension by the logarithmic length of a strict finite-module
  subgroup chain.
- [CITED] Kannan--Bachem prove polynomial bit-complexity algorithms for
  integer Smith and Hermite normal form, supplying the standard exact
  implementation of (A049.12) over arbitrary composite \(N\).
- [CITED] RFC 9380 records standard cofactor clearing, but A049 shows that no
  projection is needed.
- [PROVED] The finite-module span lemma, formal factor homomorphism, and
  calibration/DLP consequence are the repository-original synthesis. A
  bounded primary-source search on 2026-07-24 found the vector-space sampling
  lemma and standard module-solving algorithms but no checked source stating
  this decoder. This is not a publication-level priority claim.

A049 closes every exposed signed-product factorization with polynomial total
finite alphabet and polynomial target encoding length. It does **not** close:

1. a superpolynomial total factor alphabet;
2. a final-only circuit whose sole exposed output has \(r\) values;
3. general additive or nonseparable algebraic intermediates not presented as
   a signed product;
4. randomized hidden-coin interfaces whose support changes between
   calibration and challenge; or
5. infinite targets without a public polynomial-bit annihilator.

Those are now the exact computational boundaries of the factor route in
SG-39.
