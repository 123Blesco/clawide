---
attempt: A044
status: theorem-proved-monomial-denominator-envelope-sharp-square-root-scale
---
# A044 - The mixed-radix denominator escape

## 1. The rank--rank conjecture fails in the first target-mixed model

A043 ends with a precise question. If
\[
  p=c_1\ast q,\qquad q_j\ne0,
  \tag{A044.1}
\]
must the rational Galois envelopes of \(p\) and \(q\), or their common
envelope, have linear dimension in the branch size?

No. There is an explicit family with a maximally oriented denominator and
common rational-envelope dimension \(O(\sqrt r)\). This is not a source
evaluator: its definition uses the unknown source scalar \(j\). It is the
first exact algebraic escape from A043 and determines what a later
computational lower bound must distinguish.

## 2. Mixed-radix construction

Let \(r\) be an odd prime, let \(2\le t<r\), and put
\[
  N=\left\lceil\frac rt\right\rceil.
  \tag{A044.2}
\]
For \(0\le j<r\), write
\[
  j=t k(j)+a(j),\qquad
  0\le a(j)<t,\qquad
  0\le k(j)<N.
  \tag{A044.3}
\]
In \(K=\mathbb Q(\zeta_r)\), define
\[
  q_j=\zeta_r^{-a(j)},\qquad
  p_j=\zeta_r^{t k(j)}.
  \tag{A044.4}
\]
Then every coordinate is nonzero and
\[
  \frac{p_j}{q_j}=\zeta_r^j,
  \qquad\text{so}\qquad
  p=c_1\ast q.
  \tag{A044.5}
\]

### Theorem A044.1 - exact mixed-radix envelope

The individual rational Galois ranks and the smallest common rational code
containing \(p\) and \(q\) are
\[
  \rho(q)=t,\qquad
  \rho(p)=N,\qquad
  \dim_{\mathbb Q} A_{\min}=t+N-1.
  \tag{A044.6}
\]
Moreover the projective Galois orbit of the denominator is maximal:
\[
  e(q)=r-1.
  \tag{A044.7}
\]

**Proof.**
Every proper subset of the \(r\) prime-order roots is rationally independent:
the only rational relation among all \(r\) roots is a scalar multiple of
\(1+X+\cdots+X^{r-1}\). The \(q_j\) use exactly \(t\) distinct roots, and
the \(p_j\) use exactly \(N<r\), proving the first two ranks.

Let \(R_a\in\mathbb Q^{C_r}\) be the indicator of the remainder class
\(a(j)=a\), and let \(K_k\) be the indicator of the block \(k(j)=k\).
Then
\[
  q=\sum_{a=0}^{t-1}\zeta_r^{-a}R_a,\qquad
  p=\sum_{k=0}^{N-1}\zeta_r^{tk}K_k.
  \tag{A044.8}
\]
Hence the minimal common code is the span of all \(R_a\) and \(K_k\).
Their incidence graph has one edge for every \(j\). The first block meets
every remainder vertex, and every block meets remainder zero, so the graph
is connected. The vertex-indicator rank of a connected bipartite graph is
the number of vertices minus one, giving \(t+N-1\).

Finally, if \(\sigma_b(q)=\alpha q\), coordinate \(j=0\) gives
\(\alpha=1\), while coordinate \(j=1\) gives
\(\zeta_r^{-b}=\zeta_r^{-1}\). Thus \(b=1\), the projective stabilizer is
trivial, and (A044.7) follows. \(\square\)

Taking \(t=\lceil\sqrt r\rceil\) gives
\[
  \dim A_{\min}
  =
  t+\left\lceil\frac rt\right\rceil-1
  \le 2\lceil\sqrt r\rceil-1.
  \tag{A044.9}
\]
Thus no universal linear lower bound on
\(\rho(q)\), \(\rho(p)\), or their common rational envelope can close
target-mixed final division.

## 3. Matching lower bound for pure cyclotomic monomials

The construction is essentially optimal when numerator and denominator
coordinates themselves are pure powers of \(\zeta_r\).

Let \(S\subseteq C_r\), \(|S|=s\), and suppose
\[
  q_j=\zeta_r^{u_j},\qquad
  p_j=\zeta_r^{v_j},\qquad
  v_j-u_j\equiv aj\pmod r,\quad a\ne0.
  \tag{A044.10}
\]
Assume the exponent sets \(U=\{u_j\}\) and \(V=\{v_j\}\) are proper subsets
of \(C_r\); if either is all of \(C_r\), its rational rank is already
\(r-1\).

Form the bipartite graph \(G\) with vertex sets \(U,V\) and the edge
\((u_j,v_j)\) for each \(j\in S\). The edge labels
\(v_j-u_j=aj\) are distinct, so \(G\) is simple and has \(s\) edges. If its
connected components have sides of sizes \(u_i,v_i\), put
\[
  M_i=u_i+v_i-1.
  \tag{A044.11}
\]
The same coefficient-indicator argument as above gives
\[
  M:=\dim_{\mathbb Q}A_{\min}
  =\sum_i M_i.
  \tag{A044.12}
\]

### Theorem A044.2 - monomial-envelope lower bound

Every pair (A044.10) satisfies
\[
  s
  \le
  \left\lfloor\frac{(M+1)^2}{4}\right\rfloor,
  \qquad
  M\ge\left\lceil2\sqrt s-1\right\rceil.
  \tag{A044.13}
\]
Individually,
\[
  s\le |U||V|,\qquad
  \max\{\rho(q),\rho(p)\}\ge\lceil\sqrt s\rceil.
  \tag{A044.14}
\]

**Proof.**
In component \(i\), simplicity gives at most
\[
  u_iv_i
  \le
  \left\lfloor\frac{(M_i+1)^2}{4}\right\rfloor
  \tag{A044.15}
\]
edges. The integer function
\[
  F(m)=\left\lfloor\frac{(m+1)^2}{4}\right\rfloor
  \tag{A044.16}
\]
is superadditive on positive integers. Summing (A044.15) therefore gives
\[
  s\le\sum_iF(M_i)\le F\!\left(\sum_iM_i\right)=F(M).
  \tag{A044.17}
\]
This is equivalent to the first lower bound in (A044.13). The map
\(j\mapsto(u_j,v_j)\) is injective, so \(s\le|U||V|\), proving
(A044.14). \(\square\)

For \(r=11,t=3\), the certificate is
\[
  (\rho(q),\rho(p),\dim A_{\min},e(q))=(3,4,6,10).
  \tag{A044.18}
\]
The lower bound in (A044.13) is also \(6\), so the common-envelope result is
exact in this fixture.

## 4. Computational meaning

The construction uses
\[
  a(j)=j\bmod t,\qquad k(j)=\lfloor j/t\rfloor.
  \tag{A044.19}
\]
Evaluating either coordinate from an encoded source point \(jP\) therefore
requires precisely the kind of scalar information that SG-39 is trying to
obtain. The construction is not circular as an algebraic counterexample,
but it is circular as a polynomial-time transfer.

It nevertheless changes the research boundary:

1. the projective-orbit parameter \(e(q)\) can be maximal while the common
   rational envelope is only square-root size;
2. a general rank--rank theorem cannot be linear;
3. pure-root target mixing has an exact graph invariant and a sharp
   square-root obstruction;
4. the next lower bound must charge the computation of the mixed-radix
   labels, not merely the algebraic size of the final numerator and
   denominator code.

A045 carries this conclusion to its endpoint for exposed digit factors:
iterating the split gives logarithmic common dimension, while evaluating the
named binary factors is exactly ECDLP-complete. Thus the remaining question
is not whether the A044 labels can be compressed algebraically, but whether a
character can be computed without exposing a publicly decodable label tuple.

## 5. Prior-art position and honest status

- [CITED] Banakh--Gavrylkiv survey square-root difference bases in cyclic
  groups and trace the interval construction to Rédei--Rényi and Leech.
  The proof here also uses only the prime cyclotomic relation and the
  elementary extremal edge bound for a bipartite graph. The difference-cover
  and mixed-radix devices are therefore not new.
- [PROVED] The repository-original synthesis is the translation of that
  device into the A043 target-mixed denominator problem, the exact common
  rational-envelope formula, and the matching monomial-code lower bound.
- [EMPIRICAL] The exact coefficient-rank and projective-orbit certificates
  are checked for order \(11\), and the balanced family is checked at
  \(r=5,7,11,13,101\).
- [RESOLVED BY A045] No polynomial-time coordinate evaluator for these
  exposed digit factors is supplied. A045 proves that the binary iteration is
  polynomial-time equivalent to ECDLP.
- [OPEN] Arbitrary algebraic denominator coordinates can be more general
  than pure cyclotomic monomials; (A044.13) is not asserted for them.

A044 is therefore a rigorous falsification and a sharp scoped replacement,
not a solution of the unrestricted cross-characteristic converter.
