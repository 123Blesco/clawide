---
attempt: A031
status: theorem-proved
---
# A031 - Same-characteristic affine endpoints are anomalous or MOV

## 1. Scope

Let \(p\ge5\) be prime, let \(E/\mathbb F_p\), and let
\(C=\langle P\rangle\subset E(\mathbb F_p)\) have prime order \(r\).
Let \(H/\mathbb F_{p^e}\) be any affine algebraic group, possibly disconnected
and noncommutative, with an explicit faithful representation
\[
\rho:H\hookrightarrow\operatorname{GL}_m,\qquad
e\,m=(\log r)^{O(1)}. \tag{A031.1}
\]
The representation and matrix operations have polynomial-size encodings and
polynomial bit cost.

No rational extension \(E\dashrightarrow H\) is assumed. The evaluator
\[
\psi:C\longrightarrow H(\mathbb F_{p^e}) \tag{A031.2}
\]
may inspect arbitrary point coordinates and use arbitrary branches, lifts,
or other instructions. It is treated only as a black-box nonzero
homomorphism.

## 2. Endpoint theorem

### Theorem A031.1 - arbitrary-evaluator affine collapse

Under the preceding hypotheses, exactly one of the following holds.

1. \(r=p\), the curve has trace one, and one evaluator call followed by
   polynomial-time matrix linear algebra recovers the source scalar.
2. \(r\ne p\), the embedding degree
   \[
   k=\operatorname{ord}_r(p)
   \]
   satisfies \(k\le em\). Hence the source is already in the
   MOV/Frey--Rück regime.

In particular, no polynomial-dimensional same-characteristic affine
algebraic target can be a structurally different transfer endpoint,
regardless of the evaluator implementation or rational degree.

**Proof.**

Put
\[
M=\rho(\psi(P)).
\]
Faithfulness and nonzeroness give \(M\ne I\), while \(M^r=I\).

First suppose \(r\ne p\). The polynomial \(X^r-1\) is separable in
characteristic \(p\), so \(M\) is semisimple. Since \(M\ne I\), its
characteristic polynomial has an eigenvalue
\[
\zeta\ne1,\qquad \zeta^r=1.
\]
As \(r\) is prime, \(\zeta\) has exact order \(r\). Its minimal polynomial
over \(\mathbb F_{p^e}\) divides the degree-\(m\) characteristic polynomial of
\(M\). Therefore
\[
\zeta\in\mathbb F_{p^{es}}
\quad\text{for some }s\le m. \tag{A031.3}
\]
It follows that \(r\mid p^{es}-1\), so
\[
k=\operatorname{ord}_r(p)\mid es\le em. \tag{A031.4}
\]
The same bound has an independent order-formula proof: Lagrange and
\[
\#\operatorname{GL}_m(\mathbb F_{p^e})
=p^{e m(m-1)/2}\prod_{j=1}^m(p^{ej}-1)
\]
force \(r\mid p^{ej}-1\) for some \(j\le m\).
The standard MOV/Frey--Rück pairing reduction therefore embeds the source
DLP into the multiplicative group of \(\mathbb F_{p^k}\), an extension of
polynomial degree.

Now suppose \(r=p\). Since
\[
X^p-1=(X-1)^p
\]
in characteristic \(p\), write
\[
M=I+N
\]
with \(N\ne0\) nilpotent. If the nilpotency index is \(d\), then
\[
I,N,\ldots,N^{d-1}
\]
are linearly independent. Polynomial-time matrix linear algebra constructs a
linear functional \(\lambda\) on
\(\operatorname{Mat}_m(\mathbb F_{p^e})\) such
that
\[
\lambda(N)=1,\qquad
\lambda(N^j)=0\quad(2\le j<d). \tag{A031.5}
\]
For a challenge \(Q=xP\), homomorphy gives
\[
\rho(\psi(Q))
=M^x
=I+xN+\binom{x}{2}N^2+\cdots+\binom{x}{d-1}N^{d-1}. \tag{A031.6}
\]
Applying \(\lambda\) yields the source logarithm directly:
\[
x=\lambda(\rho(\psi(Q))-I)\in\mathbb F_p. \tag{A031.7}
\]

Finally,
\[
p\mid\#E(\mathbb F_p)=p+1-t
\]
implies \(t\equiv1\pmod p\). Hasse gives
\(|t|\le2\sqrt p<p\) for \(p\ge5\), hence \(t=1\). Thus the source is an
anomalous prime-field curve independently of the target. \(\square\)

## 3. Constructive content

The proof is not merely existential.

- [PROVED] In the prime-to-\(p\) case, randomized polynomial-time finite-field
  factorization of the characteristic polynomial finds an eigenvalue field
  of degree at most \(m\). The embedding-degree conclusion itself is
  deterministic and does not require factoring that polynomial.
- [PROVED] In the \(r=p\) case, the powers of \(N=M-I\) and the dual
  functional \(\lambda\) are obtained by Gaussian elimination in dimension
  at most \(m^2\). Once \(\psi(P)\) is preprocessed, every source logarithm
  requires one evaluator call and polynomially many field operations.
- [PROVED] No decomposition of \(H\) into reductive, toric, or unipotent
  pieces is needed.

## 4. Cartier-dual interpretation

In the case \(r\ne p\), the nontrivial eigenvalue defines a multiplicative
character of the cyclic image after the extension (A031.3). Let
\(\pi:E\to E/C\) be the quotient isogeny. The dual exact sequence gives
\[
\ker(\pi^\vee)=C^D=\operatorname{Hom}(C,\mathbb G_m). \tag{A031.8}
\]
Thus every resulting order-\(r\) multiplicative character is a point of the
Cartier-dual kernel; after the standard principal polarizations it is a
Weil-pairing character. Computationally, (A031.4) already suffices: a
  standard pairing attack exists over degree \(k\le em\), without reconstructing
the particular dual point encoded by \(\psi\).

## 5. What this closes

- [PROVED] The theorem covers every same-characteristic affine algebraic
  target with a polynomial-dimensional faithful representation.
- [PROVED] It permits disconnected and noncommutative targets.
- [PROVED] It is evaluator-independent and strictly broader in evaluator
  access than A008--A013: it never assumes that \(\psi\) is a rational map
  on \(E\), piecewise or otherwise.
- [PROVED] Prime-to-characteristic images force a polynomial embedding degree;
  characteristic-\(p\) images force the anomalous case and expose the scalar
  linearly.

## 6. What remains

The theorem does not cover:

1. targets whose underlying arithmetic has characteristic
   \(\ell\ne p\);
2. proper algebraic targets;
3. affine targets whose every faithful representation has superpolynomial
   dimension or encoding cost; or
4. arbitrary bitstring groups with no polynomial-size faithful algebraic
   representation.

After A028, item 1 is the central residue. A direct ordinary-class evaluator
may post-compose to a finite-field character in a characteristic unrelated to
the source. Such a cross-characteristic representation converter cannot be
analyzed through eigenvalues over \(\mathbb F_p\).

## 7. Prior art and novelty verdict

- [CITED] Faithful linearity of affine algebraic groups and the semisimplicity
  of finite-order prime-to-characteristic matrices are standard.
- [CITED] The dual exact sequence and Cartier-dual kernel identification are
  standard; Milne's *Abelian Varieties*, Theorem 9.1, gives (A031.8).
- [CITED] MOV and Frey--Rück give the pairing reduction once
  \(k=\operatorname{ord}_r(p)\) is small.
- [CITED] The trace-one conclusion is the standard anomalous-curve condition.
- [PROVED] None of these ingredients is claimed new.
- [EMPIRICAL: bounded primary-source audit through 2026-07-23] No checked
  source in this pass states the exact arbitrary-evaluator matrix endpoint
  theorem above. The repository-original contribution is the synthesis:
  apply the order-\(r\) relation only to the evaluator's generator image,
  use one eigenvalue or one nilpotent coefficient, and conclude anomalous or
  MOV without any rational-map hypothesis.

## 8. Falsifiers

The theorem would be false if:

1. a nonidentity matrix of order \(r\ne p\) in characteristic \(p\) had no
   eigenvalue of exact order \(r\);
2. an eigenvalue of an \(m\times m\) matrix required degree greater than
   \(m\) over the coefficient field;
3. the powers \(I,N,\ldots,N^{d-1}\) below the nilpotency index were linearly
   dependent;
4. the functional in (A031.5) failed to extract \(x\) from (A031.6); or
5. a prime-field curve with \(p\mid\#E(\mathbb F_p)\), \(p\ge5\), could have
   trace other than one.

Each item is ruled out directly in the proof.
