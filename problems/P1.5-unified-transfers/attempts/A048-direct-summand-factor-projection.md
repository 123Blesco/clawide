---
attempt: A048
status: theorem-proved-multicoset-direct-summand-projection
---
# A048 - Direct-summand projection removes multi-coset factors

## 1. The exact public retraction

Let \(G=\langle g\rangle\) be cyclic of order
\[
  N=rs,
  \tag{A048.1}
\]
where \(r\) is prime, and let
\[
  \mu=\langle h\rangle,\qquad |h|=r
  \tag{A048.2}
\]
be its unique order-\(r\) subgroup.

### Lemma A048.1 - exact cyclic retraction criterion

There is a group homomorphism
\[
  \pi:G\longrightarrow\mu
  \tag{A048.3}
\]
whose restriction to \(\mu\) is the identity if and only if
\[
  \gcd(r,s)=1.
  \tag{A048.4}
\]
When (A048.4) holds, put
\[
  t=s^{-1}\pmod r,\qquad e=st.
  \tag{A048.5}
\]
Then the public power map
\[
  \pi(x)=x^e
  \tag{A048.6}
\]
is such a retraction.

**Proof.**
Because \(e\equiv0\pmod s\) and \(e\equiv1\pmod r\), one has
\[
  e^2\equiv e\pmod{rs}.
  \tag{A048.7}
\]
Also \((x^e)^r=x^{str}=1\), so \(x^e\in\mu\), while
\(\pi(h)=h^e=h\). Thus (A048.6) is an identity-preserving projector.

Conversely, suppose \(\gcd(r,s)\ne1\). Since \(r\) is prime and \(r\mid s\),
write \(h=g^s\) after possibly replacing \(h\) by another generator of
\(\mu\). Every homomorphism \(G\to\mu\) sends \(g\) to \(h^a\), and hence
\[
  \pi(h)=\pi(g^s)=h^{as}=1.
  \tag{A048.8}
\]
It cannot be the identity on \(\mu\). \(\square\)

For \(G=\mathbb F_q^\times\), condition (A048.4) is exactly
\[
  r\parallel(q-1).
  \tag{A048.9}
\]
The power map costs \(O(\log q)\) field multiplications.

## 2. Multi-coset factor theorem

Let \(C=\langle P\rangle\) have order \(r\). Suppose arbitrary
coordinate-aware subroutines expose finite factor images
\[
  V_i=g_i(C)\subset G
  \tag{A048.10}
\]
and public signs \(\varepsilon_i\in\{-1,1\}\) satisfying
\[
  \prod_i g_i(jP)^{\varepsilon_i}=h^j.
  \tag{A048.11}
\]
No single-coset hypothesis is imposed: one \(V_i\) may meet arbitrarily many
\(\mu\)-cosets. Put
\[
  A_\pi=\sum_i|\pi(V_i)|.
  \tag{A048.12}
\]

### Theorem A048.2 - projected-factor calibration

If \(\gcd(r,s)=1\), then independent uniform calibration at \(m\) known
source multiples decodes an independent uniform source logarithm with
probability at least
\[
  1-\frac{A_\pi+1}{m+1}.
  \tag{A048.13}
\]
If \(A_\pi=(\log r)^{O(1)}\), joint evaluation of the original factors gives
a randomized polynomial-time ECDLP algorithm on \(C\).

**Proof.**
Apply the public retraction to every exposed value:
\[
  \widetilde g_i=\pi\circ g_i:C\longrightarrow\mu.
  \tag{A048.14}
\]
Since \(\pi\) is a homomorphism and fixes \(\mu\),
\[
  \prod_i\widetilde g_i(jP)^{\varepsilon_i}
  =\pi(h^j)=h^j.
  \tag{A048.15}
\]
Every projected image lies in the single coset \(\mu\), so A047 applies with
total alphabet \(A_\pi\). Its calibration theorem proves (A048.13), and its
random-self-reduction corollary proves the ECDLP consequence. \(\square\)

This theorem is independent of how the factor subroutines use source
coordinates, branching, comparisons, carries, exceptional primes,
denominators, or nested divisions. The only charged interface is the number
of distinct *projected* exposed values, which can be smaller than the raw
alphabet.

## 3. Exact obstruction and residual

Lemma A048.1 is also a sharp warning. When
\[
  r^2\mid |G|,
  \tag{A048.16}
\]
no group-homomorphic projector \(G\to\mu\) can fix the target character.
Ordinary cofactor clearing still maps into \(\mu\), but it kills \(\mu\)
instead of preserving it. Therefore A048 does not claim to settle the
repeated-\(r\) ambient case.

For a finite-field target, an exposed polynomial-projected-alphabet
factorization can now evade the A047/A048 decoder only by using a field with
\(r^2\mid(q-1)\), or by moving outside the factor interface entirely.

## 4. Certificate

In \(\mathbb F_{23}^{\times}\), take \(r=11\), primitive root \(5\), and
\(h=5^2\). Here \(s=2\), \(s^{-1}=6\bmod11\), and
\[
  \pi(x)=x^{12}.
  \tag{A048.17}
\]
Start with A045's four binary factors. Multiply the first by the two-valued
mask \(m(j)=5^{j\bmod2}\), and append \(m(j)\) with sign \(-1\). The signed
product remains \(h^j\), while the first raw factor meets both
\(\mu\)-cosets. Projection preserves the product and gives total alphabet
\(A_\pi=10\). Calibration at
\[
  \{0,1,2,4,8\}
  \tag{A048.18}
\]
decodes all \(11\) source scalars.

As a negative control, a cyclic group of order \(18\) has no retraction onto
its order-\(3\) subgroup; exhaustive enumeration of all power endomorphisms
confirms the obstruction.

## 5. Prior-art reconciliation

- [CITED] Cofactor clearing is standard; RFC 9380, Section 7, explicitly
  records public scalar maps from an ambient group to its prime-order
  subgroup.
- [PROVED] Clearing is not automatically a retraction. Lemma A048.1 gives
  the exact identity-preserving exponent and proves that repeated
  \(r\)-torsion is the obstruction.
- [PROVED] The repository-original synthesis is the composition of that
  projector with A047's unlabelled incidence calibration, yielding the
  multi-coset factor theorem and its exact \(r\parallel(q-1)\) boundary. A
  bounded primary-source search on 2026-07-24 found the standard cofactor
  operation but no checked source stating this factor-decoder application.
  This is not a publication-level priority claim.

A048 leaves:

1. \(r^2\mid(q-1)\), where no identity-preserving group projector exists;
2. superpolynomial projected alphabet \(A_\pi\);
3. a final-only circuit with no exposed factor registers;
4. general additive/algebraic intermediates without a signed multiplicative
   factorization; and
5. randomized hidden-coin factor interfaces whose support changes between
   calibration and challenge.

A049 supersedes the first item and the retraction hypothesis entirely:
formal incidence rows over \(\mathbb Z/N\mathbb Z\) decode arbitrary finite
abelian factor values, including when \(r^2\mid N\). A048 remains useful as
the sharper elementary projector in the direct-summand case.
