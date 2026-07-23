---
attempt: A032
status: theorem-proved-cross-characteristic-residual-open
---
# A032 - The ordinary-class endpoint trichotomy

## 1. Result

Let \(p\ge5\) be prime, let
\[
C=\langle P\rangle\subset E(\mathbb F_p)
\]
have prime order \(r\), and suppose a polynomial-time nonzero homomorphism
\[
\phi:C\longrightarrow\operatorname{Pic}(\mathcal O_f) \tag{A032.1}
\]
is given for an explicit imaginary-quadratic order satisfying A028's target
interface. Then, under A028's standing GRH convention only for uniform
maximal-branch separator setup, at least one of the following holds.

1. **Polynomial source solver.** ECDLP on \(C\) is solvable in polynomial
   time by one call to \(\phi\), one target-side post-character, and linear
   arithmetic over \(\mathbb F_r\).
2. **Known pairing regime.** The source embedding degree
   \(k=\operatorname{ord}_r(p)\) is polynomial in \(\log r\), so the standard
   MOV/Frey--Rück reduction applies.
3. **Cross-characteristic converter.** There is a polynomial-time nonzero
   homomorphism
   \[
   C\longrightarrow\mu_r(\mathbb F_{\ell^d}),
   \qquad \ell\ne p,\quad
   d\log\ell=(\log r)^{O(1)}. \tag{A032.2}
   \]

Consequently, an ordinary imaginary-quadratic class group cannot hide any
fourth endpoint type. A genuinely new evaluator in this category would have
to solve ECDLP outright or realize the explicit cross-characteristic
representation-conversion problem (A032.2).

## 2. Proof

Let \(h=\phi(P)\). A028 supplies a target-side homomorphism
\(\Lambda_h\), nonzero on \(h\), into one of:

- a split finite-field multiplicative group;
- an inert norm-one torus;
- a wild additive \(\mathbb F_r\)-line; or
- a maximal Kummer group \(\mu_r(\mathbb F_q)\).

Put
\[
\psi=\Lambda_h\circ\phi. \tag{A032.3}
\]
It is a nonzero homomorphism on the prime-order group \(C\).

If the endpoint is additive, write
\[
u=\psi(P)\ne0,\qquad \psi(xP)=xu.
\]
Then
\[
x=\psi(xP)/u\pmod r, \tag{A032.4}
\]
which is branch 1.

Suppose the endpoint is multiplicative of characteristic \(p\). A split
finite field \(\mathbb F_{p^d}^{\times}\) is a one-dimensional affine target
over \(\mathbb F_{p^d}\). A norm-one torus over
\(\mathbb F_{p^2}/\mathbb F_p\) has a faithful two-dimensional
\(\mathbb F_p\)-representation. The maximal Kummer endpoint is again a
finite-field multiplicative group. In every case A031 applies to the
arbitrary evaluator \(\psi\), and forces
\[
\operatorname{ord}_r(p)\le(\log r)^{O(1)}. \tag{A032.5}
\]
This is branch 2.

The only remaining case is a multiplicative endpoint of characteristic
\(\ell\ne p\). Its order-\(r\) image lies in roots of unity over a finite
extension of \(\mathbb F_\ell\), giving (A032.2). The target-size condition
follows from A028's polynomial target-side setup. This is branch 3.
\(\square\)

## 3. Strength over A028

A028 deliberately stopped at “finite/local residue character” and did not
claim that every resulting character was pairing-derived. A031 now resolves
that caveat for every same-characteristic affine endpoint, without inspecting
the evaluator:

- additive endpoints reveal the scalar;
- multiplicative characteristic-\(p\) endpoints force small embedding degree;
- only multiplicative characteristic \(\ell\ne p\) remains.

Thus the word “finite/local” no longer conceals several unrelated mechanisms.
There is one sharply specified residual interface.

## 4. Why the residual is a genuine hard problem

The map (A032.2) is an efficiently computable isomorphism between two
prime-order cyclic groups with unrelated concrete representations. Its
forward direction immediately transfers ECDLP to a finite-field DLP, but
abstract cyclic-group theory does not compute it: specifying the images of
generators defines the map mathematically, while evaluating it on an encoded
point is precisely the representation problem.

- [CITED] Shoup and Maurer--Wolf give generic lower bounds for such source
  representation conversion.
- [CITED] Koblitz--Menezes stress that those bounds do not cover algorithms
  exploiting concrete coordinates.
- [CITED] Verheul and Moody show that efficient homomorphisms in the reverse
  pairing/XTR direction have strong Diffie--Hellman consequences, but their
  proofs use a same-characteristic pairing and distortion structure and do
  not rule out (A032.2).
- [PROVED] A scheme-theoretic morphism cannot directly bridge
  \(\mathbb F_p\) and \(\mathbb F_\ell\) when \(p\ne\ell\); any evaluator for
  (A032.2) must use the bit-level encodings rather than a common-base
  algebraic-group morphism.

An unconditional exclusion of every coordinate algorithm for (A032.2) would
be a concrete computational lower bound beyond the generic and rational
models. A construction would be a genuinely new ECDLP transfer.

## 5. Relation to A029--A031

- A029 gives the uniform target.
- A030 proves that an evaluator into A029's unique \(r\)-line is
  polynomial-time ECDLP-complete.
- A031 closes every polynomial-dimensional same-characteristic affine
  endpoint as anomalous or MOV, for arbitrary evaluators.
- A032 combines A028 and A031 and isolates the sole ordinary-class residual
  as cross-characteristic representation conversion.

## 6. Honest status

- [PROVED] The trichotomy is complete under the stated A028 target interface.
- [PROVED] Branches 1 and 2 are not new transfer mechanisms.
- [OPEN] No polynomial-time construction of branch 3 is known here.
- [OPEN] No unconditional coordinate-aware lower bound excluding branch 3 is
  proved here.

Therefore A032 is a substantive narrowing theorem, not a claim that the
unrestricted ECDLP transfer problem has been solved.
