---
attempt: A043
status: theorem-proved-generic-characteristic-schur-cut-and-bounded-denominator-orbit-closed
---
# A043 - The Galois--Schur cut and projective-denominator barrier

## 1. The first circuit statement that is independent of preprocessing

A042 expands fixed raw features into monomials. A factored evaluator can hide
that expansion. The right place to cut such a circuit is instead the interface
between **target-independent source preprocessing** and the first
target-oriented operation.

Fix a nonempty branch \(S\subseteq C_r\). Let
\[
  V\subseteq\mathbb Q^S,\qquad \mathbf1\in V,\qquad
  w=\dim_{\mathbb Q}V. \tag{A043.1}
\]
The vectors in \(V\) may be arbitrary rational-valued functions of the source
encoding. They may have been computed by factored arithmetic, divisions,
comparisons, bit extraction, carries, table lookups, or Boolean circuits.
A043 charges only their interface dimension \(w\).

For \(D\ge0\), let
\[
  V^{\langle D\rangle}
  =
  \operatorname{span}_{\mathbb Q}
  \{v_1\ast\cdots\ast v_D:v_i\in V\}
  \subseteq\mathbb Q^S, \tag{A043.2}
\]
where \(\ast\) is componentwise multiplication. Because
\(\mathbf1\in V\), this already contains every product of at most \(D\)
interface vectors. The symmetric-power map gives the standard bound
\[
  \dim V^{\langle D\rangle}
  \le
  {w+D-1\choose w-1}. \tag{A043.3}
\]

### Theorem A043.1 - the oriented Schur-cut theorem

Let \(K=\mathbb Q(\zeta_r)\). If
\[
  c_a|_S=(\zeta_r^{aj})_{j\in S}
  \in V^{\langle D\rangle}\otimes_{\mathbb Q}K,
  \qquad a\ne0, \tag{A043.4}
\]
then
\[
  \dim_{\mathbb Q}V^{\langle D\rangle}=|S|. \tag{A043.5}
\]
Consequently
\[
  {w+D-1\choose w-1}\ge |S|. \tag{A043.6}
\]

**Proof.**
The Schur power is a rational subspace. Galois conjugation therefore supplies
all nontrivial character columns on the same branch. Chebotarev's prime
Fourier-minor theorem makes them span \(K^S\) when \(S\ne C_r\). When
\(S=C_r\), the constant vector in the unital Schur power supplies the missing
Fourier direction. This is the proof of A042.1 with the raw monomial space
replaced by the arbitrary rational interface code. \(\square\)

If a division-free fan-in-two circuit starts from \(V_K\) and has
multiplicative depth \(\delta\), every gate at depth \(\delta\) lies in
\[
  V^{\langle 2^\delta\rangle}\otimes K. \tag{A043.7}
\]
Thus A043.1 applies without expanding the circuit. This is still a
width--depth theorem, not a general gate-count lower bound.

## 2. One final division and the correct denominator invariant

The coefficient field of a denominator is not intrinsic: multiplying
numerator and denominator by the same target scalar changes it. The invariant
must therefore be projective.

Let
\[
  A\subseteq\mathbb Q^S,\qquad p,q\in A_K,\qquad
  q_j\ne0\ (j\in S),\qquad p=c_a|_S\ast q. \tag{A043.8}
\]
Write \(G=\operatorname{Gal}(K/\mathbb Q)\). Define the **projective
denominator-orbit size**
\[
  e(q)=|G\cdot[q]|,\qquad [q]\in\mathbb P(K^S), \tag{A043.9}
\]
and put
\[
  h(q)=\frac{r-1}{e(q)}
  =
  |\operatorname{Stab}_G([q])|. \tag{A043.10}
\]
This treats every target-scalar multiple of a rational denominator as
\(e(q)=1\).

### Theorem A043.2 - projective-denominator orbit bound

Under (A043.8),
\[
  \dim_{\mathbb Q}A
  \ge
  \min\{|S|,\,h(q)+1\}
  =
  \min\left\{|S|,\,1+\frac{r-1}{e(q)}\right\}. \tag{A043.11}
\]

**Proof.**
Let \(H=\operatorname{Stab}_G([q])\). For
\(\sigma_b\in H\), there is an \(\alpha_b\in K^\times\) with
\(\sigma_b(q)=\alpha_bq\). Since \(A_K\) is Galois-stable,
\[
  \sigma_b(p)
  =
  \alpha_b(c_{ab}|_S\ast q)\in A_K. \tag{A043.12}
\]
Hence \(A_K\) contains \(q\ast c_{ab}|_S\) for every \(\sigma_b\in H\),
and it also contains \(q=q\ast c_0|_S\). Componentwise multiplication by the
full-support vector \(q\) is invertible. The resulting restricted Fourier
columns have rank
\(\min\{|S|,|H|+1\}\) by Chebotarev's theorem. \(\square\)

The rational-denominator case is exact and particularly important:
\[
  e(q)=1
  \quad\Longrightarrow\quad
  \dim_{\mathbb Q}A=|S|. \tag{A043.13}
\]
Thus an orientation-free denominator does not weaken A042 at all.

## 3. Piecewise factored rational circuits

Suppose \(C_r=S_1\sqcup\cdots\sqcup S_B\). On leaf \(i\), let the rational
preprocessing interface have width at most \(w\), let the numerator and
denominator belong to the \(D\)-th Schur power, and assume
\[
  e(q_i)\le e.
\]
Put
\[
  M={w+D-1\choose w-1}. \tag{A043.14}
\]
The largest branch has at least \(\lceil r/B\rceil\) points, so A043.2 gives
\[
  M\ge
  \min\left\{
    \left\lceil\frac rB\right\rceil,\,
    1+\frac{r-1}{e}
  \right\}. \tag{A043.15}
\]
In particular,
\[
  M\max\{B,e\}\ge r-1. \tag{A043.16}
\]
For orientation-free denominators \(e=1\), the sharper bound is
\[
  BM\ge r. \tag{A043.17}
\]

For a final quotient of two division-free circuits of multiplicative depth
\(\delta\), take \(D=2^\delta\):
\[
  M={w+2^\delta-1\choose w-1}. \tag{A043.18}
\]
The elementary estimates
\[
  M\le
  \min\left\{
    w^{2^\delta},
    (2^\delta+1)^{w-1}
  \right\} \tag{A043.19}
\]
give the explicit cut inequality
\[
  \log_2(r-1)
  \le
  \log_2\max\{B,e\}
  +
  \min\left\{
    2^\delta\log_2w,\,
    (w-1)\log_2(2^\delta+1)
  \right\}. \tag{A043.20}
\]

This is strictly broader than A042 in its preprocessing model. The interface
vectors themselves may be arbitrary succinct rational functions or Boolean
features. What remains restricted is the target-oriented suffix: additions
and multiplications followed by one quotient.

## 4. A partition-uniform fixed-denominator resultant

There is also a finite-characteristic theorem for every fixed integral
orientation-free denominator.

Let \(A\subseteq\mathbb Q^{C_r}\) be generated by integral columns, contain an
integral full-support vector \(q\), and have dimension at most \(M<r\). For
every \(T\subset C_r\) of size \(M+1\), choose a primitive integral
annihilator \(\lambda_T\) of \(A|_T\), extended by zero, and put
\[
  L_{T,q}(X)
  =
  \sum_j(\lambda_T)_jq_jX^j. \tag{A043.21}
\]
Because \(q\in A\),
\[
  L_{T,q}(1)=0. \tag{A043.22}
\]
The polynomial is nonzero because \(q\) has full support. If it were a
multiple of the degree-\((r-1)\) polynomial \(\Phi_r\), (A043.22) and
\(\Phi_r(1)=r\) would force that multiple to vanish. Hence
\[
  R_{T,q}=\operatorname{Res}(\Phi_r,L_{T,q})\ne0. \tag{A043.23}
\]
Define
\[
  \Delta_{A,q}
  =
  \prod_{\substack{T\subset C_r\\|T|=M+1}}R_{T,q}\ne0. \tag{A043.24}
\]

### Theorem A043.3 - fixed-denominator modular branch barrier

For every prime
\[
  \ell\nmid r\Delta_{A,q} \tag{A043.25}
\]
at which \(q\) remains nonzero on every coordinate, no quotient \(p/q\) with
\(p\in A\otimes\overline{\mathbb F}_\ell\) can agree with a primitive
order-\(r\) character on more than \(M\) points. The statement is uniform
over every branch partition.

**Proof.**
Agreement on an \((M+1)\)-point set \(T\) gives
\[
  0=\lambda_T^Tp
   =\sum_j(\lambda_T)_jq_j\bar\zeta^{aj}
   =L_{T,q}(\bar\zeta^a).
\]
Thus \(\ell\mid R_{T,q}\), contrary to (A043.25). \(\square\)

A finite dictionary of fixed denominators is handled by multiplying the
corresponding nonzero \(\Delta_{A,q}\).

## 5. Exact order-11 certificate

For the lifted order-\(11\) \(x/y\) features, take the degree-one code
\[
  A=\operatorname{span}_{\mathbb Q}\{\mathbf1,x,y\},
  \qquad q=\mathbf1+x.
\]
It has \(M=3\), and \(q\) has full support over the integers.

Modulo \(353\), the largest set on which \(p/q\) with \(p\in A\) matches the
primitive character has size exactly three. Modulo the exceptional prime
\(23\), it has size five, with witness
\[
  T=\{0,2,3,6,7\}. \tag{A043.26}
\]
One annihilator produces the weighted coefficient vector
\[
  (31,0,420,-91,0,0,-360,0,0,0,0). \tag{A043.27}
\]
Its coordinates sum to zero, and its nonzero 91-bit cyclotomic resultant is
divisible by \(23\) but not \(353\). This verifies both the rational
denominator theorem and the necessity of the exceptional-prime qualifier.

## 6. Prior art and exact remaining gap

- [CITED] Randriambololona develops products and powers of linear codes under
  componentwise multiplication, their symmetric-algebra interpretation, and
  their stabilization. That is the standard Schur-power framework used in
  (A043.2)--(A043.3).
- [CITED] Tao's Chebotarev/uncertainty theorem supplies the prime Fourier
  minors. Emmrich--Kunis again explains why the modular statement must use
  resultants instead of importing all-minor nonvanishing.
- [CITED] The discrete-log interpolation papers audited in A023 concern
  polynomial or rational functions computing inverse logarithm information.
  They do not state a theorem for an arbitrary rational preprocessing cut,
  the forward character, or the projective Galois orbit of a denominator
  shape.
- [PROVED] The repository-original synthesis is A043.1--A043.3: the
  preprocessing-independent Galois--Schur cut, the projective-denominator
  orbit bound, and the weighted partition-uniform resultant.

A bounded primary-source search on 2026-07-24 found the Schur-power
framework but no checked source stating this combination. This is an audited
repository claim, not a publication-level priority claim.

A043 does **not** close unrestricted factored or division circuits. It proves
that every escape must do at least one of the following:

1. expose a sufficiently large rational preprocessing interface;
2. use sufficient target-oriented multiplication depth;
3. place a denominator shape in a large projective cyclotomic Galois orbit;
4. choose an exceptional target prime or adapt the interface to that prime;
5. use target-dependent nested divisions, comparisons, or unrestricted
   Boolean/carry computation beyond the cut model.

For \(v\in K^S\), let
\[
  \rho(v)=
  \dim_K\operatorname{span}_K\{\sigma(v):\sigma\in G\}. \tag{A043.28}
\]
Every rational code \(A\) containing \(p,q\) also satisfies
\[
  \dim A\ge\max\{\rho(p),\rho(q)\}. \tag{A043.29}
\]
At the A043 stage, the exact next problem was a **rank--rank modulation
theorem** for \(p=c_a\ast q\): prove a large lower bound on the simultaneous
orbit ranks of a full-support \(q\) and its modulation, or construct a
low-rank pair. A044 resolves that alternative in the second direction. Its
mixed-radix pair has ranks \(t\) and \(\lceil r/t\rceil\), common rational
envelope dimension \(t+\lceil r/t\rceil-1\), and maximal projective
denominator orbit. Thus no linear rank--rank continuation of A043.2 exists.
The surviving problem is computational: produce the mixed-radix labels (or a
coordinate-computable replacement) from the source encoding, or prove that
this is impossible in a source model broader than the already closed generic
and finite/local algebraic models.
