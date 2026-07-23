---
attempt: A040
status: theorem-proved-generic-characteristic-multifeature-linear-closed
---
# A040 - The multi-feature Galois-span barrier

## 1. The cancellation case left by A039

A039 treats any one scalar feature, even with many Fourier zeros. Several
features can behave differently: their filtered spectra may cancel outside
the target frequency. The order-\(11\) fixture already exhibits this
phenomenon, so a single-feature defect count cannot simply be summed over
channels.

A040 proves a different theorem. Over characteristic zero, no collection of
fewer than \(r-1\) rational-valued probes can span one primitive character,
regardless of translations or spectral cancellation. After reduction modulo
a target prime, every smaller fixed probe set can work only at divisors of
one explicit nonzero resultant. A finite probe dictionary therefore has a
finite exact exceptional set for every tap budget below \(r-1\).

## 2. Characteristic-zero Galois-span lower bound

Let
\[
  c_a=(\zeta^{aj})_{j\in\mathbb Z/r\mathbb Z}
  \in\mathbb Q(\zeta)^r,\qquad a\ne0.
\]

### Theorem A040.1 - rational probes need dimension \(r-1\)

Let \(v_1,\ldots,v_t\in\mathbb Q^r\). If
\[
  c_a\in
  \operatorname{span}_{\mathbb Q(\zeta)}
  \{v_1,\ldots,v_t\}, \tag{A040.1}
\]
then
\[
  \dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}
     \{v_1,\ldots,v_t\}\ge r-1. \tag{A040.2}
\]
In particular \(t\ge r-1\).

**Proof.**
Put \(W=\operatorname{span}_{\mathbb Q}\{v_i\}\). Because \(W\) is defined
over \(\mathbb Q\), the scalar extension
\(W_{\mathbb Q(\zeta)}\) is stable under
\(\operatorname{Gal}(\mathbb Q(\zeta)/\mathbb Q)\). If it contains
\(c_a\), it contains every conjugate
\[
  c_{ab},\qquad
  b\in(\mathbb Z/r\mathbb Z)^\times. \tag{A040.3}
\]
These \(r-1\) vectors are members of the Fourier basis and are linearly
independent over \(\mathbb Q(\zeta)\). Hence
\[
  \dim_{\mathbb Q}W
  =\dim_{\mathbb Q(\zeta)}W_{\mathbb Q(\zeta)}
  \ge r-1. \qquad\square
\]

This theorem allows arbitrary rational source features and arbitrary probe
locations. It is not restricted to translates, convolution, or one channel.

## 3. One fixed probe set has one explicit exceptional resultant

Let \(v_1,\ldots,v_t\in\mathbb Z^r\), put
\[
  d=\operatorname{rank}_{\mathbb Q}(v_1,\ldots,v_t),
  \qquad d<r-1.
\]

Choose an integral vector
\[
  \lambda=(\lambda_0,\ldots,\lambda_{r-1})
\]
that annihilates every \(v_i\), is primitive, and is supported on at most
\(d+1\) coordinates. Such a vector is obtained from the signed maximal
minors of any full-rank \((d+1)\times d\) row submatrix. Because
\(d+1<r\), it is not a constant vector. Put
\[
  \Lambda(X)=\sum_{j=0}^{r-1}\lambda_jX^j,\qquad
  R_\lambda=\operatorname{Res}(\Phi_r,\Lambda). \tag{A040.4}
\]
By A039.2, \(R_\lambda\ne0\).

### Theorem A040.2 - fixed-span exceptional-prime obstruction

Let \(\ell\ne r\) be prime and let
\(\bar\zeta\in\overline{\mathbb F}_\ell\) have order \(r\). If
\[
  (\bar\zeta^{aj})_{j\in C}
  \in
  \operatorname{span}_{\overline{\mathbb F}_\ell}
  \{\bar v_1,\ldots,\bar v_t\} \tag{A040.5}
\]
for some \(a\ne0\), then
\[
  \ell\mid R_\lambda. \tag{A040.6}
\]

**Proof.**
The integral identity \(\lambda^Tv_i=0\) survives reduction modulo
\(\ell\). Applying \(\lambda^T\) to (A040.5) gives
\[
  \Lambda(\bar\zeta^a)=0.
\]
Thus \(\Lambda\bmod\ell\) and \(\Phi_r\bmod\ell\) share a root, which is
equivalent to \(\ell\mid R_\lambda\). \(\square\)

If \(|(v_i)_j|\le M\), the cofactor construction can be chosen with
\[
  |\lambda_j|\le d!M^d,\qquad
  0<|R_\lambda|
    \le\bigl((d+1)d!M^d\bigr)^{r-1}. \tag{A040.7}
\]
The bound is not polynomial in \(\log r\); its role is to make the
exceptional set finite and explicit.

## 4. Finite-dictionary theorem

Let
\[
  \mathcal V=\{v_1,\ldots,v_N\}\subset\mathbb Z^r
\]
be any fixed finite probe dictionary and let \(t\le r-2\). For every subset
\(S\subseteq\mathcal V\) with \(|S|\le t\), choose the resultant \(R_S\ne0\)
from Theorem A040.2 and define
\[
  \Delta_{\mathcal V,t}
    =\prod_{\substack{S\subseteq\mathcal V\\|S|\le t}}R_S
    \ne0. \tag{A040.8}
\]

### Corollary A040.3 - generic-characteristic multi-feature barrier

For every prime
\[
  \ell\nmid r\Delta_{\mathcal V,t}, \tag{A040.9}
\]
no primitive order-\(r\) character vector lies in the target-field span of
any \(t\) probes from \(\mathcal V\), even when the coefficients lie in an
arbitrary extension of \(\mathbb F_\ell\).

This applies in particular to every translate of finitely many fixed
integer-lifted coordinate, bit, equality, or valuation features. It permits
arbitrary cross-channel cancellation and is therefore strictly broader than
A038--A039.

## 5. The exceptional-prime phenomenon is real

For the order-\(11\) subgroup of
\[
  y^2=x^3+x/\mathbb F_{43},
\]
take all translates of the lifted \(x\)- and \(y\)-coordinate vectors. In
characteristic \(23\), the eight probes
\[
  x_j,\ x_{j+1},\ x_{j+2},\ x_{j+3},\ x_{j+8},\
  y_j,\ y_{j+4},\ y_{j+5}
\]
span the character \(j\mapsto\zeta^j\). One exact coefficient vector is
\[
  (17,8,10,17,12,20,2,21)\pmod{23}. \tag{A040.10}
\]

Over \(\mathbb Q\), these eight probes have rank eight. The cofactor
construction produces a primitive nine-supported annihilator whose
cyclotomic resultant is a nonzero 317-bit integer divisible by \(23\).
Thus the toy cancellation does not contradict A040.1; it is an exact
instance of A040.2's exceptional reduction.

This fixture also proves why no characteristic-uniform \(r-1\) lower bound
can hold after reduction. The generic-prime qualifier is essential.

## 6. Prior-art reconciliation

- [CITED] The decomposition
  \[
    \mathbb Q[C_r]\simeq\mathbb Q\oplus\mathbb Q(\zeta_r)
  \]
  and the \(r-1\)-dimensional nontrivial rational constituent are classical
  rational representation theory; Serre is the checked reference.
- [CITED] Tao's cyclotomic Galois/minimal-polynomial argument and
  Emmrich--Kunis's finite-field minor analysis are direct neighboring
  Fourier precedents.
- [CITED] Kumallagov--Sizikov--Zarubin describe the finite-field Frobenius
  orbit decomposition. A040's exceptional reduction is compatible with
  their framework.
- [PROVED] The repository-original claim is limited to the exact SG-39
  theorem that an arbitrary finite multi-feature probe dictionary needs
  \(r-1\) probes in characteristic zero and outside the explicitly defined
  resultant-prime set after modular reduction.

## 7. Honest boundary

A040 closes multi-feature **linear** cancellation for every fixed finite
integer-valued probe dictionary outside an explicit finite set of target
characteristics.

It does not cover:

1. a converter deliberately choosing one of the exceptional primes;
2. a feature dictionary itself constructed as a function of \(\ell\);
3. nonlinear multiplication or branching between probes; or
4. an unrestricted Boolean circuit on the raw source encoding.

Those cases remain SG-39. The toy eight-probe exception shows they cannot be
discarded as empty technicalities.
