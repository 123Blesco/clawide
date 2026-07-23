---
attempt: A045
status: theorem-proved-logarithmic-envelope-and-source-completeness
---
# A045 - Binary character factorization and source completeness

## 1. The square-root escape iterates all the way to logarithmic dimension

A044 splits the exponent \(j\) into two mixed-radix pieces. Iterating the
same idea does substantially more: the full primitive character has a
factorization through a rational evaluation code of logarithmic dimension.
This is an exact algebraic construction, not an asymptotic capacity count.

Let \(r\) be an odd prime, \(K=\mathbb Q(\zeta_r)\), and choose radices
\[
  m_0,\ldots,m_{k-1}\ge2,\qquad
  R_0=1,\quad R_i=\prod_{h<i}m_h,\quad
  \prod_{i=0}^{k-1}m_i\ge r,
  \tag{A045.1}
\]
with every \(m_i<r\). For \(0\le j<r\), write the unique mixed-radix
expansion
\[
  j=\sum_{i=0}^{k-1}R_i a_i(j),
  \qquad 0\le a_i(j)<m_i.
  \tag{A045.2}
\]
Define the \(i\)-th target-oriented digit factor
\[
  f_i(j)=\zeta_r^{R_i a_i(j)}.
  \tag{A045.3}
\]
Then
\[
  \prod_{i=0}^{k-1}f_i(j)=\zeta_r^j.
  \tag{A045.4}
\]

Put
\[
  d_i=\left|\{a_i(j):0\le j<r\}\right|
      =\min\left\{m_i,\left\lceil\frac r{R_i}\right\rceil\right\}.
  \tag{A045.5}
\]
Let \(A_{\min}\subseteq\mathbb Q^{C_r}\) be the smallest rational evaluation
code such that every \(f_i\) belongs to \(A_{\min}\otimes_{\mathbb Q}K\).

### Theorem A045.1 - exact multidigit envelope

The individual rational Galois ranks and the exact common envelope dimension
are
\[
  \rho(f_i)=d_i,\qquad
  \dim_{\mathbb Q}A_{\min}
    =1+\sum_{i=0}^{k-1}(d_i-1).
  \tag{A045.6}
\]
Every nonconstant digit factor also has maximal projective cyclotomic orbit:
\[
  e(f_i)=r-1.
  \tag{A045.7}
\]

**Proof.**
Let \(D_{i,a}\) be the indicator vector of the digit class \(a_i(j)=a\).
Equation (A045.3) gives
\[
  f_i=\sum_{a=0}^{d_i-1}\zeta_r^{R_i a}D_{i,a}.
  \tag{A045.8}
\]
The displayed roots are a proper subset of the prime-order roots and hence
are rationally independent. Therefore the minimal rational coefficient code
of \(f_i\) is exactly
\(\operatorname{span}_{\mathbb Q}\{D_{i,a}:0\le a<d_i\}\), of dimension
\(d_i\).

All digit partitions have the same sum:
\[
  \sum_aD_{i,a}=\mathbf1.
  \tag{A045.9}
\]
Consequently their joint span has dimension at most the right side of
(A045.6). For the reverse inequality, use the candidate basis
\[
  \mathbf1,\qquad D_{i,a}\quad(0\le i<k,\ 1\le a<d_i).
  \tag{A045.10}
\]
In a linear relation among these vectors, evaluation at \(j=0\) kills the
coefficient of \(\mathbf1\). Evaluation at \(j=aR_i<r\) then isolates the
coefficient of \(D_{i,a}\), because that integer has digit \(a\) in place
\(i\) and zero in every other place. Thus (A045.10) is independent and
(A045.6) follows.

Finally, for a nonconstant \(f_i\), suppose
\(\sigma_b(f_i)=\alpha f_i\). Coordinate \(j=0\) gives \(\alpha=1\);
coordinate \(j=R_i\) gives
\(\zeta_r^{bR_i}=\zeta_r^{R_i}\). Since \(r\nmid R_i\), this forces
\(b=1\). The projective stabilizer is trivial, proving (A045.7).
\(\square\)

## 2. Sharp binary corollary

Take
\[
  n=\lceil\log_2r\rceil,\qquad m_0=\cdots=m_{n-1}=2.
  \tag{A045.11}
\]
Every binary digit occurs, so \(d_i=2\). Theorem A045.1 becomes
\[
  \rho(f_i)=2,\qquad
  \dim_{\mathbb Q}A_{\min}=n+1.
  \tag{A045.12}
\]
Thus a primitive order-\(r\) character is a product of \(n\) vectors, each
having rational Galois rank two and maximal projective orbit, while all of
them lie in one \((n+1)\)-dimensional rational code. A balanced product has
target multiplication depth \(\lceil\log_2n\rceil\).

This proves that no lower bound based only on individual Galois rank, common
rational-envelope dimension, factor count, or balanced multiplication depth
can exclude fully target-mixed factorizations: all four quantities are
polynomial in \(\log r\) in (A045.11). The factors are maximally rather than
weakly oriented, so the projective-orbit bound from A043 is vacuous on them.

For \(r=101\), the exact certificate is
\[
  k=7,\qquad
  (\rho(f_0),\ldots,\rho(f_6))=(2,2,2,2,2,2,2),\qquad
  \dim A_{\min}=8.
  \tag{A045.13}
\]

## 3. Why this still does not construct a source evaluator

The algebraic compression is exact because it stores the missing information
in the source preprocessing functions. Indeed,
\[
  f_i(j)\in\{1,\zeta_r^{2^i}\},
  \tag{A045.14}
\]
and equality with the two public values reveals the \(i\)-th bit of \(j\).

### Theorem A045.2 - exposed binary factors are ECDLP-complete

Fix a concrete prime-order source subgroup \(C=\langle P\rangle\). The
following tasks are deterministically polynomial-time equivalent:

1. given \(Q=jP\), recover \(j\);
2. given \(Q=jP\), evaluate every binary factor
   \[
     f_i(Q)=\zeta_r^{2^i a_i(j)}
     \qquad(0\le i<n)
     \tag{A045.15}
   \]
   in an explicit target field containing \(\zeta_r\).

The equivalence remains true if the factors are named intermediate registers
of a larger evaluator: the same program can be instrumented to return those
registers.

**Proof.**
Task 1 computes the binary digits and hence every value (A045.15). Conversely,
compare each returned value with \(1\) and \(\zeta_r^{2^i}\). This recovers
all bits \(a_i(j)\), after which
\[
  j=\sum_{i=0}^{n-1}2^ia_i(j).
  \tag{A045.16}
\]
There are \(n=O(\log r)\) target comparisons and integer operations.
\(\square\)

In the random-encoding generic-source model, composing any evaluator of the
factors with this decoder recovers the full logarithm. Shoup's lower bound
therefore forces \(\Omega(\sqrt r)\) source-group queries for constant
success, exactly as in A007. Theorem A045.2 is stronger in a different
direction: it is representation-independent and applies to any
coordinate-aware implementation of these *particular exposed factors*.

## 4. Prior-art reconciliation and boundary

- [CITED] De Bruijn's number-system work is classical prior art for the
  unique mixed-radix expansion (A045.2). Neither binary decomposition nor
  its iteration is claimed as new.
- [CITED] Shoup supplies the generic-group lower bound used in the generic
  corollary. A045 does not extend that lower bound to arbitrary concrete
  elliptic-curve coordinates.
- [CITED] The interpolation papers reconciled in A023 bound polynomial or
  rational formulas agreeing with discrete-log-related functions. They do
  not compute the exact rational coefficient envelope of the discontinuous
  digit-factor family (A045.3), nor do they state the exposed-factor
  equivalence A045.2.
- [PROVED] The repository-original synthesis is Theorem A045.1's exact
  cyclotomic code dimension and projective orbit, together with the sharp
  binary compression and Theorem A045.2's source-computation interpretation.
  A bounded primary-source search on 2026-07-24 found the classical
  number-system and generic-group ingredients but no checked source stating
  this combination. This is not a publication-level priority claim.

A045 closes the explicit iterated mixed-radix escape as a new evaluator
route: separately producing its factors is exactly ECDLP. A046 subsequently
removes the need for a tuple-specific decoder whenever the exposed factors
have public cyclotomic exponent alphabets of polynomial total size. A047
removes the alphabets, their exponent labels, and their coset representatives
when every finite factor image lies in one unknown cyclotomic coset. What
remains outside these theorems is a circuit that computes the final character
without exposing factors, a superpolynomial total alphabet, a factor image
meeting several cyclotomic cosets, arbitrary additive/algebraic
intermediates without signed multiplicative factorization, or unrestricted
coordinate/Boolean programs. SG-39 therefore remains open.
