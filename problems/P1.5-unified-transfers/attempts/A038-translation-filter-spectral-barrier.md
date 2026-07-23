---
attempt: A038
status: theorem-proved-single-feature-translation-filter-closed-multifeature-nonlinear-open
---
# A038 - The translation-filter spectral barrier

## 1. A fully oriented mechanism that remains testable

A036 permits an evaluator supplied a primitive target root. A037 excludes
discarding that orientation through a Gaussian period. A natural remaining
finite/local mechanism is to evaluate one source feature at translated
points and use a linear filter:
\[
  Q\longmapsto
  \sum_{k\in S} A_k\,u(Q+kP). \tag{A038.1}
\]
Here \(u:C\to\mathbb F_\ell\) may be an arbitrary coordinate bit,
valuation bit, equality test, or local scalar feature. The coefficients
\(A_k\) may use the full oriented target field.

This attempt proves an exponential lower bound for (A038.1) whenever the
source feature has full cyclic Fourier support.

## 2. Fourier notation

Let \(C=\langle P\rangle\) have prime order \(r\ne\ell\), put
\[
  f=\operatorname{ord}_r(\ell),
\]
and choose
\(\zeta\in\mu_r(L)\), where \(L=\mathbb F_{\ell^f}\).
For \(u:\mathbb Z/r\mathbb Z\to\mathbb F_\ell\), define
\[
  \widehat u(s)=
  \sum_{j=0}^{r-1}u(j)\zeta^{-sj}. \tag{A038.2}
\]
Call \(u\) **spectrally full** when
\[
  \widehat u(s)\ne0\qquad(0\le s<r). \tag{A038.3}
\]

This condition is exact and finitely testable. For example, the identity
indicator \(u(j)=1\) for \(j=0\) and zero otherwise is spectrally full.

## 3. Full target-field filtering costs \(r\) translations

### Theorem A038.1 - dense translation filter

Let \(u\) be spectrally full. Suppose coefficients \(A_k\in L\), independent
of \(j\), satisfy
\[
  \sum_{k=0}^{r-1} A_k u(j+k)=\zeta^{aj}
  \qquad(0\le j<r) \tag{A038.4}
\]
for some \(a\not\equiv0\pmod r\). Then
\[
  A_k\ne0\qquad(0\le k<r). \tag{A038.5}
\]
In particular, every evaluator of the form (A038.1) needs exactly \(r\)
translated feature probes in the worst case.

**Proof.**
Put
\[
  B(s)=\sum_{k=0}^{r-1}A_k\zeta^{sk}. \tag{A038.6}
\]
The Fourier transform of the left side of (A038.4) is
\[
  \widehat u(s)B(s). \tag{A038.7}
\]
The transform of \(j\mapsto\zeta^{aj}\) is \(r\) at \(s=a\) and zero at
every other frequency. Since \(\widehat u(s)\) is never zero,
\[
  B(s)=
  \begin{cases}
    r/\widehat u(a),&s=a,\\
    0,&s\ne a.
  \end{cases} \tag{A038.8}
\]
Fourier inversion now gives
\[
  A_k=\widehat u(a)^{-1}\zeta^{-ak}, \tag{A038.9}
\]
which is nonzero for every \(k\). \(\square\)

The lower bound is \(r=2^{\Theta(\log r)}\), not merely linear in the input
length. Public scalar multiplication can compute one translate \(Q+kP\) in
polynomial time, but it cannot evaluate \(r\) distinct translated probes in
polynomial total time.

### Corollary A038.1a - translated equality tables

Take \(u(Q)=1\) when \(Q=O\) and \(u(Q)=0\) otherwise. Any linear
combination of translated identity tests that equals a nonzero oriented
character uses all \(r\) tests. Thus an exact translated lookup table cannot
be made succinct by target-field Fourier coefficients.

## 4. Even one base-field coordinate needs exponentially many probes

Every nonzero \(\mathbb F_\ell\)-linear functional on \(L\) has the form
\[
  \lambda_b(x)=
  \operatorname{Tr}_{L/\mathbb F_\ell}(bx),
  \qquad b\ne0. \tag{A038.10}
\]
The Fourier support of
\[
  j\longmapsto\lambda_b(\zeta^{aj})
\]
is exactly the Frobenius orbit
\[
  \mathcal O_a=\{a,a\ell,\ldots,a\ell^{f-1}\}
  \subset\mathbb Z/r\mathbb Z. \tag{A038.11}
\]

Let \(g(\mathcal O_a)\) be the longest cyclic run of consecutive residues
outside \(\mathcal O_a\).

### Theorem A038.2 - coordinate filter bound

Let \(u\) be spectrally full. Even allowing \(A_k\in L\), suppose
\[
  \sum_k A_k u(j+k)
  =\operatorname{Tr}_{L/\mathbb F_\ell}(b\zeta^{aj}),
  \qquad b\ne0, \tag{A038.12}
\]
then
\[
  |\{k:A_k\ne0\}|
  \ge g(\mathcal O_a)+1
  \ge
  \left\lceil\frac{r-f}{f}\right\rceil+1. \tag{A038.13}
\]
Consequently, if \(f=\operatorname{poly}(\log r)\), even one nonzero
base-field output coordinate, computed with arbitrary fully oriented
target-field coefficients, needs
\[
  \frac{r}{\operatorname{poly}(\log r)}
  =2^{\Omega(\log r)}
\]
translated probes.

**Proof.**
As in (A038.7), full spectral support implies that the Fourier transform of
the coefficient vector \(A=(A_k)\) vanishes outside
\(\mathcal O_a\). Suppose \(A\) has \(t\) nonzero entries at distinct
positions \(k_1,\ldots,k_t\). If the complement of \(\mathcal O_a\)
contains \(t\) consecutive frequencies
\[
  s_0,s_0+1,\ldots,s_0+t-1,
\]
then the zero equations are
\[
  \sum_{i=1}^t A_{k_i}
     \zeta^{(s_0+j)k_i}=0,
  \qquad 0\le j<t. \tag{A038.14}
\]
After removing the nonzero factors \(\zeta^{s_0k_i}\), the coefficient
matrix is the Vandermonde matrix on the distinct elements
\(\zeta^{k_i}\). It is invertible, forcing every \(A_{k_i}=0\), a
contradiction. Hence \(t>g(\mathcal O_a)\).

The \(f\) orbit points cut the \(r-f\) missing residues into \(f\) cyclic
runs. One run has length at least
\(\lceil(r-f)/f\rceil\), proving (A038.13). \(\square\)

This is the elementary BCH consecutive-zero argument written directly for
the SG-39 filter.

## 5. Exact scope

The theorem allows:

- a fully public primitive root and target-field orientation;
- arbitrary preprocessing of the fixed coefficients \(A_k\), which may lie
  in the full oriented target field;
- arbitrary source features \(u\), including concrete coordinate or
  valuation functions; and
- public shifts \(k\) of any size.

It assumes:

1. one fixed scalar source feature \(u\);
2. linear postprocessing of translated values; and
3. full Fourier support of \(u\).

It does not cover a circuit combining several features, multiplying feature
values, branching on them, or using a spectrally sparse feature tailored to
the desired orbit.

## 6. Prior-art reconciliation

- [CITED] Irreducible cyclic codes, trace representations, and the BCH
  consecutive-zero/Vandermonde bound are classical coding theory. A038.2 is
  an explicit transfer-language specialization, not a new BCH theorem.
- [CITED] Kumallagov--Sizikov--Zarubin (2026) give the closest checked
  formulation: finite-field Fourier spectra of base-field-valued functions
  are exactly Frobenius-consistent, decompose into cyclotomic-orbit subfield
  seeds, and have optimal base-field coordinate cost.
- [PROVED] Their paper does not state A038.1's dense-filter conclusion or
  A038.2's translated elliptic-source feature lower bound. The
  repository-original content is the exact SG-39 reduction from a translated
  feature evaluator to the Fourier filter and the resulting exponential
  probe bound.
- [EMPIRICAL: bounded primary-source search through 2026-07-23] No checked
  source applies this filter bound to cross-characteristic elliptic-source
  characters.

## 7. Computational certificate

`code/probe_translation_filter.py` computes Frobenius frequency orbits,
their longest missing cyclic run, and the exact lower bound in (A038.13).
For prime-field targets it also constructs the unique inverse-Fourier filter
for the identity indicator and verifies that all \(r\) coefficients are
nonzero. On the order-\(11\) subgroup of
\(y^2=x^3+x/\mathbb F_{43}\), it verifies that the canonical \(x\)- and
\(y\)-coordinate features reduced modulo \(23\) both have full spectrum, so
Theorem A038.1 forces all \(11\) translations in that fixture.

## 8. Honest boundary

A038 proves a genuine exponential lower bound with the full target
orientation public. It closes every single-feature translation-linear
finite/local mechanism satisfying (A038.3), including translated equality
tables.

The fully arbitrary oriented Boolean circuit remains open because it may
combine many source features nonlinearly. The next exact task is to determine
whether a polynomial-size feature algebra can contain the target's
irreducible cyclotomic module without already computing the character.
