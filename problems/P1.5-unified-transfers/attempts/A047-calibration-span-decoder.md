---
attempt: A047
status: theorem-proved-unlabelled-cyclotomic-coset-calibration-decoder
---
# A047 - The calibration-span decoder

## 1. The public exponent labels can be removed

Let \(C=\langle P\rangle\) have prime order \(r\), let \(F\) be an explicit
target field, and let
\[
  \mu=\langle h\rangle\subset F^\times
  \tag{A047.1}
\]
have exact order \(r\). Suppose an evaluator computes exposed factor
registers
\[
  g_i:C\longrightarrow F^\times
  \qquad(1\le i\le k)
  \tag{A047.2}
\]
and public signs \(\varepsilon_i\in\{-1,1\}\) such that
\[
  \prod_{i=1}^k g_i(jP)^{\varepsilon_i}=h^j
  \qquad(j\in\mathbb F_r).
  \tag{A047.3}
\]

Assume only that each factor image
\[
  V_i=g_i(C)
  \tag{A047.4}
\]
is finite and contained in one, possibly unknown, cyclotomic coset
\[
  V_i\subseteq\gamma_i\mu
  \qquad(\gamma_i\in F^\times).
  \tag{A047.5}
\]
Neither the alphabets \(V_i\), the coset representatives \(\gamma_i\), nor
the exponent labels inside those cosets are supplied. Put
\[
  A=\sum_{i=1}^k|V_i|.
  \tag{A047.6}
\]

The subroutines \(g_i\) are otherwise arbitrary. They may inspect concrete
source coordinates, branch, compare, use carries, select exceptional target
primes, and perform algebraic or nested divisions. The theorem charges only
the number of distinct exposed factor values.

## 2. Hidden linear functional

Index one formal coordinate by every pair \((i,v)\) with \(v\in V_i\), and
define the signed incidence row
\[
  z(j)=
  \left(
    1,\
    \bigl(\varepsilon_i\,\mathbf1_{\{g_i(jP)=v\}}\bigr)_{(i,v)}
  \right)
  \in\mathbb F_r^{\,A+1}.
  \tag{A047.7}
\]

### Lemma A047.1 - factor products are a hidden linear functional

There is a vector \(\theta\in\mathbb F_r^{A+1}\) such that
\[
  z(j)\cdot\theta=j
  \qquad(j\in\mathbb F_r).
  \tag{A047.8}
\]

**Proof.**
For every \(v\in V_i\), choose \(u_{i,v}\in\mathbb F_r\) with
\[
  v=\gamma_i h^{u_{i,v}}.
  \tag{A047.9}
\]
Let \(\Gamma=\prod_i\gamma_i^{\varepsilon_i}\). Evaluating (A047.3) at
\(j=0\) shows that \(\Gamma\in\mu\), so write \(\Gamma=h^c\). Equation
(A047.3) now gives
\[
  c+\sum_i\varepsilon_i u_{i,g_i(jP)}=j\pmod r.
  \tag{A047.10}
\]
Take \(\theta=(c,(u_{i,v})_{(i,v)})\). \(\square\)

The decoder will never compute \(\theta\). It learns only enough of its
linear functional from evaluations at known source multiples.

## 3. Distribution-free calibration theorem

Choose independent uniform calibration scalars
\[
  T_1,\ldots,T_m\in\mathbb F_r,
  \tag{A047.11}
\]
compute \(T_sP\), run every factor subroutine, and record the rows
\[
  z(T_s)\quad\text{together with the known labels }T_s.
  \tag{A047.12}
\]
For a challenge row \(z(J)\), solve
\[
  z(J)=\sum_{s=1}^m\lambda_s z(T_s).
  \tag{A047.13}
\]
If this system is consistent, output
\[
  \widehat J=\sum_{s=1}^m\lambda_sT_s.
  \tag{A047.14}
\]

### Lemma A047.2 - distribution-free span sampling

Let \(X_1,\ldots,X_{m+1}\) be iid vectors whose support spans a
\(d\)-dimensional vector space over any field. Then
\[
  \Pr\!\left[
    X_{m+1}\notin\operatorname{span}(X_1,\ldots,X_m)
  \right]
  \le\frac d{m+1}.
  \tag{A047.15}
\]

**Proof.**
The indicator that \(X_s\) is outside the span of its predecessors is the
rank increment at step \(s\). There are at most \(d\) strict increments, so
the sum of their probabilities through step \(m+1\) is at most \(d\). Those
probabilities are nonincreasing because the previous span only grows.
Therefore the last is at most \(d/(m+1)\). \(\square\)

This lemma appears, with the same rank-increment proof, as Lemma 13 in
Shamir's distribution-specific learning paper. Its use below is
field-independent.

### Theorem A047.3 - unlabelled factor calibration

For independent uniform \(J,T_1,\ldots,T_m\in\mathbb F_r\), the calibration
decoder returns \(J\) with probability at least
\[
  1-\frac{A+1}{m+1}.
  \tag{A047.16}
\]
It uses \(m+1\) joint factor evaluations, equality tests on explicit field
elements, and linear algebra over \(\mathbb F_r\). It does not use a target
discrete logarithm.

**Proof.**
The random rows \(z(T_1),\ldots,z(T_m),z(J)\) are iid and lie in a space of
dimension at most \(A+1\). Lemma A047.2 proves that (A047.13) is consistent
except with probability at most \((A+1)/(m+1)\).

When it is consistent, Lemma A047.1 gives
\[
  J
  =z(J)\cdot\theta
  =\sum_s\lambda_s z(T_s)\cdot\theta
  =\sum_s\lambda_sT_s
  =\widehat J.
  \tag{A047.17}
\]
The rows require only equality-based symbol identification: a newly observed
factor value creates a new formal column. No exponent label or coset
representative is computed. \(\square\)

### Corollary A047.4 - polynomial alphabets collapse to source ECDLP

If
\[
  A=(\log r)^{O(1)},
  \tag{A047.18}
\]
then joint evaluation of the factors in (A047.2)--(A047.5) gives a randomized
polynomial-time ECDLP algorithm on \(C\).

**Proof.**
Take \(m=4(A+1)\), so one calibration run succeeds on an independent uniform
challenge with probability greater than \(3/4\). For an arbitrary challenge
\(Q=jP\), choose uniform \(S\in\mathbb F_r\), apply the decoder to
\[
  Q'=Q+SP=(j+S)P,
  \tag{A047.19}
\]
and subtract \(S\). This random self-reduction makes the decoded logarithm
uniform. Independent repetition amplifies success. All row dimensions,
evaluation counts, and field operations are polynomial in \(\log r\).
\(\square\)

Thus an exposed polynomial-alphabet cyclotomic-coset factorization is not a
structurally new transfer: it already places the source in A032's
polynomial-source-solver branch.

## 4. Certificates

For A045's order-\(101\) binary factorization:

- the seven factor alphabets have total size \(A=14\);
- the deterministic calibration set
  \[
    \{0,1,2,4,8,16,32,64\}
    \tag{A047.20}
  \]
  spans every incidence row and decodes all \(101\) scalars without using
  exponent labels;
- \(1000\) seeded trials with \(m=30\) random calibration points decode all
  \(1000\) random challenges;
- the distribution-free theorem, deliberately much more general than this
  fixture, gives the conservative failure bound \(15/31\).

The deterministic eight-row result is a fixture-specific strengthening, not
part of the distribution-free theorem.

## 5. Prior-art reconciliation and exact boundary

- [CITED] Shamir proves the distribution-free span-sampling estimate
  (A047.15) for real vectors. Its proof is purely rank-theoretic and works
  over \(\mathbb F_r\).
- [CITED] De Bruijn supplies only the classical mixed-radix source of the
  A045 fixture. Shoup supplies the generic-source lower bound, which A047
  does not need.
- [CITED] Verheul/Moody are conceptual predecessors for turning an exposed
  cross-representation mechanism into a source hard-problem consequence.
  Their pairing/distortion construction is different.
- [PROVED] The repository-original synthesis is Lemma A047.1's hidden
  exponent functional, calibration on known elliptic-curve multiples,
  Theorem A047.3's decoder, and its source-ECDLP corollary. A bounded
  primary-source search on 2026-07-24 found the span lemma but no checked
  source applying it to factor alphabets or discrete-log transfers. This is
  not a publication-level priority claim.

A047 strictly strengthens A046: the alphabets, their exponent labels, and
their cyclotomic-coset representatives may all be unknown.

It does **not** cover:

1. total exposed factor alphabet \(A\) superpolynomial in \(\log r\);
2. a factor image meeting several cosets of \(\mu\);
3. a direct circuit exposing only its final character value;
4. additions or general algebraic intermediates that do not admit the signed
   multiplicative factorization (A047.3); or
5. randomized factor interfaces whose support changes with hidden coins.

Those are the remaining factor/circuit boundaries inside SG-39.

A048 removes item 2 when the target order-\(r\) subgroup is a direct
summand. A049 subsequently removes item 2 without any direct-summand,
cyclicity, or coset assumption by working over the finite coefficient module
\(\mathbb Z/N\mathbb Z\). Thus A047 remains the sharper field-valued bound,
while A049 is the authoritative general factor theorem.
