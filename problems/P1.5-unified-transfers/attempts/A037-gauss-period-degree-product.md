---
attempt: A037
status: theorem-proved-trace-compression-closed-oriented-circuit-open
---
# A037 - The Gauss-period local/global degree product

## 1. The compression attempt left by A036

A036 proves that a nonzero SG-39 character needs target data with Frobenius
orbit divisible by
\[
  f=\operatorname{ord}_r(\ell).
\]
One possible escape is to replace an oriented primitive root by its
Frobenius trace. This removes the local basis choice and produces a Gaussian
period. The question is whether this period can live in a second succinct
global field that bridges the source and target encodings.

The answer is no in the standard explicit-degree model: the local and global
degrees have exact product \(r-1\).

## 2. Distinct prime Gauss periods

Let \(r\) be an odd prime, let
\[
  G=(\mathbb Z/r\mathbb Z)^\times,
\]
let \(H\le G\), and let \(\zeta\) be a primitive complex \(r\)-th root of
unity. For a coset \(aH\), put
\[
  \eta_{aH}=\sum_{h\in H}\zeta^{ah}. \tag{A037.1}
\]

### Theorem A037.1 - exact period stabilizer and degree

The periods \(\eta_{aH}\) for distinct cosets \(aH\in G/H\) are distinct.
Consequently
\[
  \operatorname{Stab}_G(\eta_H)=H,\qquad
  \mathbb Q(\eta_H)=\mathbb Q(\zeta)^H,\qquad
  [\mathbb Q(\eta_H):\mathbb Q]=\frac{r-1}{|H|}. \tag{A037.2}
\]

**Proof.**
Suppose \(\eta_{aH}=\eta_{bH}\). Then \(\zeta\) is a root of
\[
  A(X)=\sum_{u\in aH}X^u-\sum_{v\in bH}X^v\in\mathbb Z[X]. \tag{A037.3}
\]
The degree of \(A\) is at most \(r-1\). Since the minimal polynomial of
\(\zeta\) is
\[
  \Phi_r(X)=1+X+\cdots+X^{r-1},
\]
either \(A=0\) or \(A=c\Phi_r\) for a constant \(c\in\mathbb Q\).
The constant coefficient of \(A\) is zero, so the second possibility also
forces \(c=0\). Hence \(A=0\), its coefficient sets agree, and
\(aH=bH\).

The Galois group \(G\) sends \(\eta_H\) through exactly these
\((r-1)/|H|\) distinct periods. Its stabilizer is therefore \(H\), and the
Galois correspondence gives (A037.2). \(\square\)

This proof uses only the single rational linear relation among the
\(r\)-th roots of unity. It also shows why accidental equality of two
complex periods cannot improve the degree.

## 3. Exact local/global product

Let \(\ell\ne r\) be prime and put
\[
  f=\operatorname{ord}_r(\ell),\qquad H=\langle\ell\rangle\le G.
\]
For a primitive root
\(\bar\zeta\in\mu_r(\mathbb F_{\ell^f})\),
\[
  \operatorname{Tr}_{\mathbb F_{\ell^f}/\mathbb F_\ell}
     (\bar\zeta^a)
  =\sum_{j=0}^{f-1}\bar\zeta^{a\ell^j}. \tag{A037.4}
\]
This is the finite-field Gauss period with exponent coset \(aH\).

### Theorem A037.2 - local/global orientation-compression product

The smallest local extension containing an \(r\)-th root has degree \(f\).
The characteristic-zero Gauss period attached to its Frobenius orbit has
degree
\[
  m=\frac{r-1}{f}.
\]
Thus
\[
  f\,m=r-1. \tag{A037.5}
\]

If \(n=\lceil\log_2r\rceil\), the two degrees cannot both be
\(\operatorname{poly}(n)\). More precisely:

1. if the SG-39 target has
   \(d\log_2\ell=\operatorname{poly}(n)\), then \(f\mid d\), so
   \[
     m\ge\frac{r-1}{\operatorname{poly}(n)}
       =2^{n-O(\log n)};
   \]
2. if the global period field has \(m=\operatorname{poly}(n)\), then
   \[
     f\ge\frac{r-1}{\operatorname{poly}(n)}
       =2^{n-O(\log n)},
   \]
   and every local field containing \(\mu_r\) has exponential extension
   degree.

**Proof.**
The local degree statement is the definition of
\(\operatorname{ord}_r(\ell)\). Apply Theorem A037.1 to
\(H=\langle\ell\rangle\), whose order is \(f\), to obtain \(m\) and
(A037.5). Since \(f\mid d\) whenever
\(\mu_r\subset\mathbb F_{\ell^d}\), the two complexity consequences are
immediate. \(\square\)

## 4. What the theorem excludes

A037 closes the following compression route:

1. orient a local \(r\)-th root in a small extension;
2. remove the orientation by Frobenius trace or the corresponding Gaussian
   period;
3. realize that period in a polynomial-degree characteristic-zero field;
4. specialize it to connect source and target characteristics.

The exact product (A037.5) says that step 1 and step 3 cannot both have
polynomial explicit degree. This complements A036's multiplicative norm
collapse: norm loses the entire character, while trace retains a period only
by moving the missing size into the complementary global degree.

The theorem also applies to every symmetric linear sum over the full
Frobenius orbit. Further collisions after reduction modulo \(\ell\) can only
lose more orientation information; they cannot reduce the characteristic-zero
degree required to retain all \(G/H\) period labels.

## 5. Prior-art reconciliation

- [CITED] Prime Gauss periods, their cyclotomic fixed fields, and the degree
  \((r-1)/|H|\) are classical. Bernstein gives an explicit modern
  prime-conductor account and computational representation, including the
  trace formula.
- [CITED] Feisel--von zur Gathen--Shokrollahi develop general Gauss periods
  as finite-field normal-basis constructions. Their results explain when
  periods are especially useful field representations.
- [CITED] Kumallagov--Sizikov--Zarubin (2026) give an exact
  Frobenius-consistent orbit-seed decomposition for finite-field Fourier
  spectra and prove optimal base-field coordinate storage. A037 concerns the
  complementary characteristic-zero field degree of one trace period.
- [PROVED] A037's repository-original contribution is not the period theory.
  It is the exact SG-39 product (A037.5), its proof from the stabilizer
  calculation, and the conclusion that Frobenius-trace compression merely
  exchanges local extension degree for global bridge degree.
- [EMPIRICAL: bounded primary-source search through 2026-07-23] No checked
  source states this exact cross-characteristic representation-conversion
  consequence.

## 6. Computational certificate

`code/probe_gauss_period_product.py` enumerates \(G/H\), verifies that the
cosets are disjoint, checks \(|H|=\operatorname{ord}_r(\ell)\), and certifies
the exact product
\[
  |H|\,[G:H]=r-1
\]
for finite fixtures. This is a regression certificate, not the proof that
the complex period sums are distinct.

## 7. Honest boundary

A037 does not exclude an evaluator supplied the full primitive root and
working directly in its oriented polynomial basis. Such an evaluator does
not take a Frobenius trace and does not introduce a global period field.

Therefore A037 closes the last natural trace/Gaussian-period compression of
the orientation data, but the fully oriented Boolean/bit-circuit converter
from A036 remains open.
