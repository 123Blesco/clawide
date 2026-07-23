---
attempt: A039
status: theorem-proved-near-full-spectrum-and-generic-lifted-features-closed
---
# A039 - The spectral-defect and cyclotomic-resultant barrier

## 1. Why A038's full-spectrum hypothesis must be weakened

A038 proves an exponential lower bound when one translated source feature
has no cyclic Fourier zeros. The remaining single-feature escape is to
choose a feature with a sparse spectrum tailored to the target orbit.

A039 quantifies exactly how sparse it must be and shows that a nonconstant
integer-lifted natural feature has such a spectral defect only in target
characteristics dividing one explicit nonzero cyclotomic resultant.

## 2. Spectral-defect product theorem

Let \(C=\mathbb Z/r\mathbb Z\), where \(r\ne\ell\) is prime, let
\(L\) contain a primitive \(r\)-th root \(\zeta\), and define
\[
  \widehat u(s)=\sum_{j\in C}u(j)\zeta^{-sj}.
\]
Write
\[
  Z(u)=\{s:\widehat u(s)=0\},\qquad z=|Z(u)|.
\]
Let \(v:C\to L\) be a desired output with Fourier support
\[
  T=\operatorname{supp}\widehat v,\qquad h=|T|.
\]

### Theorem A039.1 - defect/tap product

Suppose fixed coefficients \(A_k\in L\) satisfy
\[
  \sum_{k\in C}A_k u(j+k)=v(j) \qquad(j\in C), \tag{A039.1}
\]
and put \(t=|\{k:A_k\ne0\}|\). Then:

1. \(T\cap Z(u)=\varnothing\); otherwise (A039.1) is impossible.
2. Every possible filter satisfies
   \[
     t\,(z+h)\ge r. \tag{A039.2}
   \]

Consequently an oriented character \(v(j)=\zeta^{aj}\) requires
\[
  t\ge\left\lceil\frac r{z+1}\right\rceil, \tag{A039.3}
\]
and one trace coordinate, for which \(h=f=\operatorname{ord}_r(\ell)\),
requires
\[
  t\ge\left\lceil\frac r{z+f}\right\rceil. \tag{A039.4}
\]
In reverse form, a \(t\)-tap character filter requires
\[
  z\ge\left\lceil\frac rt\right\rceil-1. \tag{A039.5}
\]
Thus polynomially many taps can work only if the feature has exponentially
many spectral zeros. A polynomial-sized Frobenius orbit does not change
that conclusion for one target coordinate.

**Proof.**
Put
\[
  B(s)=\sum_k A_k\zeta^{sk}.
\]
Fourier transformation of (A039.1) gives
\[
  \widehat u(s)B(s)=\widehat v(s). \tag{A039.6}
\]
If \(s\in T\cap Z(u)\), the left side is zero and the right side is not,
proving impossibility. If \(s\notin T\cup Z(u)\), then
\(\widehat u(s)\ne0\) and \(\widehat v(s)=0\), hence \(B(s)=0\).
Therefore
\[
  \operatorname{supp}B\subseteq T\cup Z(u),\qquad
  |\operatorname{supp}B|\le h+z. \tag{A039.7}
\]

It remains to use only the finite-field-safe product uncertainty bound.
If \(B\) has \(w\) nonzero frequencies, its complement has \(r-w\)
positions split into \(w\) cyclic gaps. One gap has length at least
\(\lceil(r-w)/w\rceil\). A coefficient vector with \(t\) nonzero entries
cannot have \(t\) consecutive Fourier zeros: the corresponding
\(t\times t\) matrix is Vandermonde on distinct powers of \(\zeta\).
Thus
\[
  t\ge
  \left\lceil\frac{r-w}{w}\right\rceil+1
  =\left\lceil\frac rw\right\rceil,
  \qquad tw\ge r.
\]
Combining this with \(w\le h+z\) proves (A039.2). \(\square\)

Theorem A039.1 strictly extends the coarse part of A038. Full spectrum is
the case \(z=0\), giving \(t=r\) for a character. A038.2 retains the sharper
orbit-gap bound when the actual positions of the trace orbit are used.

## 3. Integer-lifted features are generically spectrally full

Let
\[
  w=(w_0,\ldots,w_{r-1})\in\mathbb Z^r,\qquad
  U(X)=\sum_{j=0}^{r-1}w_jX^j,
\]
and assume the \(w_j\) are not all equal. Define
\[
  R_w=\operatorname{Res}(\Phi_r,U)
      =\prod_{s=1}^{r-1}U(\zeta_{\mathbb C}^s). \tag{A039.8}
\]

### Theorem A039.2 - resultant exceptional-prime criterion

The integer \(R_w\) is nonzero. For every prime \(\ell\ne r\), the reduction
\(u(j)=w_j\bmod\ell\) has a nonzero-frequency Fourier zero over
\(\overline{\mathbb F}_\ell\) if and only if
\[
  \ell\mid R_w. \tag{A039.9}
\]
Its zero-frequency coefficient vanishes if and only if
\[
  \ell\mid S_w,\qquad S_w=\sum_jw_j. \tag{A039.10}
\]
Hence, when \(S_w\ne0\), the reduced feature is spectrally full for every
target characteristic
\[
  \ell\nmid rR_wS_w. \tag{A039.11}
\]
If \(M=\max_j|w_j|\), then
\[
  0<|R_w|\le(rM)^{r-1}. \tag{A039.12}
\]

**Proof.**
If \(U(\zeta_{\mathbb C}^s)=0\) for one \(s\ne0\), the primitive root
\(\zeta_{\mathbb C}^s\) has minimal polynomial
\(\Phi_r=1+X+\cdots+X^{r-1}\). Since \(\deg U\le r-1\), it follows that
\(U=c\Phi_r\), so all \(w_j=c\), contrary to the hypothesis. Thus every
factor in (A039.8) is nonzero and \(R_w\ne0\).

Modulo \(\ell\ne r\), the polynomial \(\Phi_r\) is separable and its roots
are exactly the nontrivial \(r\)-th roots of unity. It shares a root with
\(U\bmod\ell\) exactly when their resultant vanishes modulo \(\ell\),
proving (A039.9). Equation (A039.10) is \(U(1)=S_w\). Finally every complex
conjugate in (A039.8) has absolute value at most
\(\sum_j|w_j|\le rM\), proving (A039.12). \(\square\)

The criterion is exact but not uniform exclusion: a converter may
deliberately choose a prime divisor of \(R_wS_w\). It proves that this is an
arithmetic exceptional-prime strategy, not a generic consequence of
coordinate lifting.

## 4. Finite certificate

The circulant matrix whose columns are the translates of \(w\) has
determinant
\[
  \det C_w=\pm U(1)R_w, \tag{A039.13}
\]
`code/probe_spectral_defect.py` computes this determinant by Bareiss
elimination and certifies \(R_w\). For the lifted order-\(11\)
\(x\)-coordinate fixture
\[
  (0,8,4,0,13,14,14,13,0,4,8),
\]
it finds \(S_w=78\), a nonzero 35-bit resultant, and verifies that \(23\)
divides neither integer; the reduction modulo \(23\) has zero spectral
defect.

The code also gives a sharp defect example over \(\mathbb F_{23}\):
\[
  u(j)=1+\zeta^j
\]
has nine Fourier zeros for \(r=11\), and the two-tap filter
\[
  \frac{u(j)-u(j+1)}{1-\zeta}=\zeta^j
\]
attains (A039.3).

## 5. Prior-art reconciliation

- [CITED] The product support uncertainty principle and the
  consecutive-zero/BCH argument are classical.
- [CITED] Tao proves the stronger sharp support-sum inequality over
  \(\mathbb C\) for a prime cyclic group and records the cyclotomic
  minimal-polynomial lemma used in A039.2.
- [CITED] Emmrich--Kunis show why that stronger all-minors statement cannot
  be imported into arbitrary small finite characteristic without additional
  hypotheses; primitive order alone has counterexamples.
- [CITED] Kumallagov--Sizikov--Zarubin characterize the Frobenius-consistent
  finite-field spectra and residual coding problem.
- [PROVED] The repository-original contribution is the exact SG-39
  deconvolution theorem (A039.2)--(A039.5), its application to character and
  trace-coordinate filters, and the explicit cyclotomic-resultant
  exceptional-prime criterion for canonical lifted source features.

## 6. Honest boundary

A039 closes every single-feature linear translated filter whose spectral
defect is subexponential, and it proves that nonconstant integer-lifted
features have zero defect outside an explicit finite exceptional set of
target characteristics.

It still does not cover:

1. a target prime deliberately selected from the resultant divisors and
   yielding exponentially many spectral zeros;
2. several source features whose filtered spectra cancel one another; or
3. nonlinear multiplication or branching between translated probes.

Those cases, especially multi-feature nonlinear circuits, remain SG-39.
