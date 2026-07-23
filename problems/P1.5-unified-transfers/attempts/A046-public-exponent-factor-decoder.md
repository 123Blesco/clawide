---
attempt: A046
status: theorem-proved-coordinate-independent-public-factor-decoder
---
# A046 - The public-exponent factor decoder

## 1. Model

Let \(C=\langle P\rangle\) have prime order \(r\), and let an explicit target
field contain a public root \(\zeta\) of exact order \(r\). Fix public data
\[
  a\in\mathbb F_r^\times,\qquad b\in\mathbb F_r,\qquad
  \varepsilon_i\in\{-1,1\},
  \tag{A046.1}
\]
and public exponent alphabets
\[
  U_i\subseteq\mathbb F_r\qquad(1\le i\le k).
  \tag{A046.2}
\]
Suppose arbitrary evaluator subroutines return factors
\[
  g_i(jP)\in\{\zeta^u:u\in U_i\}
  \tag{A046.3}
\]
and satisfy the exact signed product identity
\[
  \prod_{i=1}^k g_i(jP)^{\varepsilon_i}
  =\zeta^{aj+b}
  \qquad(0\le j<r).
  \tag{A046.4}
\]

There is no rational-map, degree, branch, source-coordinate, or
characteristic restriction on the subroutines. They may use adaptive
coordinate arithmetic, comparisons, carries, exceptional target primes,
algebraic denominators, or nested divisions. The substantive hypotheses are
only that the factors themselves are exposed, their values lie in public
cyclotomic alphabets, and their exponent labels are supplied.

Put
\[
  A=\sum_{i=1}^k|U_i|.
  \tag{A046.5}
\]

## 2. Decoder theorem

### Theorem A046.1 - public-exponent factors reveal the source logarithm

Given the returned factors in (A046.3), one can recover \(j\) using
\[
  O(A)
  \tag{A046.6}
\]
target exponentiations and equality tests, plus polynomially many integer
operations per table entry. Explicitly, if
\[
  g_i(jP)=\zeta^{u_i},
  \tag{A046.7}
\]
then
\[
  j
  =
  a^{-1}
  \left(
    \sum_{i=1}^k\varepsilon_i u_i-b
  \right)
  \pmod r.
  \tag{A046.8}
\]

Consequently, if \(A=(\log r)^{O(1)}\), joint evaluation of the exposed
factors is at least as hard as ECDLP under a deterministic polynomial-time
many-one reduction. This conclusion is independent of how the source
coordinates are represented or how the factor subroutines are implemented.

**Proof.**
For every \(i\), construct the public table
\[
  \{(\zeta^u,u):u\in U_i\}.
  \tag{A046.9}
\]
The powers are distinct because \(\zeta\) has order \(r\). Compare the
returned factor with the table entries to recover its unique \(u_i\).
Taking exponents in the *known equality* (A046.4), rather than solving a
target DLP, gives
\[
  \sum_i\varepsilon_i u_i\equiv aj+b\pmod r.
  \tag{A046.10}
\]
Since \(a\ne0\), inversion gives (A046.8). The table has \(A\) entries. All
exponents have \(O(\log r)\) bits, proving the complexity claim.
\(\square\)

If the factors are named intermediate registers of a published evaluator,
the reduction instruments that program to return the registers. A direct
circuit whose only observable register is the final product is outside the
theorem.

### Corollary A046.2 - generic-source query consequence

If the joint factor evaluator succeeds with fixed probability in Shoup's
random-encoding source model and \(A=(\log r)^{O(1)}\), it makes
\(\Omega(\sqrt r)\) source-group queries.

**Proof.**
Compose it with Theorem A046.1 and apply the generic DLP lower bound exactly
as in A007. \(\square\)

## 3. Exact relation to A044 and A045

For A044,
\[
  g_1(jP)=p_j,\qquad g_2(jP)=q_j,\qquad
  \varepsilon=(1,-1),
  \tag{A046.11}
\]
and
\[
  A=t+\left\lceil\frac rt\right\rceil.
  \tag{A046.12}
\]
The balanced construction therefore has a decoder of
\(\Theta(\sqrt r)\) table size. This explains precisely why A044 is an
algebraic counterexample but does not by itself make ECDLP polynomial.

For A045's binary factors,
\[
  U_i=\{0,2^i\},\qquad
  A=2\lceil\log_2r\rceil.
  \tag{A046.13}
\]
Theorem A046.1 recovers every scalar in polynomial time. Thus A045.2 is the
sharp binary instance of the general public-alphabet decoder.

The exact certificates are:

- order \(11\), A044 block size \(3\): all \(11\) scalars decode from two
  alphabets of total size \(7\);
- order \(101\), A045 binary factors: all \(101\) scalars decode from seven
  alphabets of total size \(14\).

## 4. Prior art and honest boundary

- [CITED] Shoup supplies the generic lower bound in Corollary A046.2.
  Koblitz--Menezes supply the warning that this does not exclude arbitrary
  concrete coordinate algorithms.
- [CITED] Verheul and Moody are conceptual predecessors for deriving a hard
  source problem from an exposed cross-representation homomorphism. Their
  pairing/distortion arguments are different; A046 uses public exponent
  alphabets and no pairing.
- [CITED] De Bruijn's classical number-system construction explains the
  A044--A045 alphabets but is not needed for Theorem A046.1.
- [PROVED] The repository-original synthesis is the evaluator-independent
  public-exponent decoder and its exact application to the target-mixed
  factor registers. A bounded primary-source search on 2026-07-24 found the
  generic and mixed-radix ingredients but no checked statement of this
  combination. This is not a publication-level priority claim.

A046 rules out a strictly broader proposed mechanism than A045: *any*
coordinate-aware implementation of polynomial-total-size, publicly labelled
cyclotomic factor alphabets is ECDLP-complete, regardless of its internal
arithmetic.

A047 subsequently removes both the public-label and public-alphabet
hypotheses for polynomial-total-size factor images contained in unknown
cyclotomic cosets, using calibration on known source multiples.

Outside A046--A047 remain:

1. a factor with a superpolynomial public exponent alphabet;
2. a factor image meeting several cyclotomic cosets;
3. a direct circuit that never exposes the factors; or
4. an unrestricted cross-characteristic converter with only its final
   character value visible.

SG-39 remains open at those boundaries.
