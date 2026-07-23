---
attempt: A033
status: theorem-proved-sg39-still-open
---
# A033 - The cross-characteristic lift barrier

## 1. Question

A032 leaves one ordinary-class endpoint:
\[
  \psi:C=\langle P\rangle\longrightarrow
  \mu_r(\mathbb F_{\ell^d}),\qquad
  \ell\ne p,\quad d\log\ell=(\log r)^{O(1)}. \tag{A033.1}
\]
The most natural positive route is to lift the source point group away from
characteristic \(p\), then specialize the lifted \(r\)-torsion at a second
prime. This attempt determines exactly where that route fails.

There are three distinct operations that must not be conflated:

1. lifting prime-to-\(p\) torsion through a nilpotent \(p\)-adic thickening;
2. selecting a section after a second characteristic with \(r\)-torsion has
   been attached; and
3. materializing one common torsion point over an explicit number field so
   that it can be reduced at two primes.

The first is canonical and easy. The second is exactly the missing converter.
The third has exponential explicit degree in the two standard global-lift
families.

## 2. Unique same-prime torsion lift

### Theorem A033.1 - prime-to-characteristic Hensel uniqueness

Let \(R\) be a local Artinian ring with residue field \(k\) of characteristic
\(p\), let its maximal ideal be nilpotent, and let
\(\mathcal E/R\) be an elliptic curve. If \(r\ne p\) is prime, reduction
induces an isomorphism
\[
  \mathcal E(R)[r]\mathbin{\longrightarrow}^{\sim}
  E(k)[r]. \tag{A033.2}
\]
Consequently every \(Q\in E(k)[r]\) has a unique \(r\)-torsion lift, and the
lifting map is automatically a group homomorphism.

**Proof.**
Smoothness lifts \(Q\) to some \(\widetilde Q\in\mathcal E(R)\). The kernel
\[
  K=\ker\bigl(\mathcal E(R)\to E(k)\bigr)
\]
has a finite filtration whose successive quotients are additive groups of
\(k\)-vector spaces. Multiplication by \(r\) is an automorphism on every
quotient and hence, by induction through the filtration, on \(K\).

Now \([r]\widetilde Q\in K\). There is a unique \(U\in K\) with
\([r]U=[r]\widetilde Q\), and
\[
  \widehat Q=\widetilde Q-U
\]
is an \(r\)-torsion lift of \(Q\). Two such lifts differ by an element of
\(K[r]=0\), proving uniqueness. The sum of the unique lifts of \(Q_1,Q_2\)
is an \(r\)-torsion lift of \(Q_1+Q_2\), so uniqueness proves homomorphy.
\(\square\)

This explains why canonical or Teichmuller lifting of the source subgroup is
not itself difficult. It also explains why it gives no logarithm: it merely
re-encodes the same cyclic group inside a \(p\)-adic elliptic group.

## 3. The second-prime ambiguity

### Theorem A033.2 - sections are converters

Let \(C\) and \(T\) be cyclic groups of prime order \(r\), and let
\[
  \pi:C\times T\longrightarrow C
\]
be projection. The group-homomorphic sections of \(\pi\) are precisely
\[
  s_\chi(Q)=(Q,\chi(Q)),
  \qquad \chi\in\operatorname{Hom}(C,T). \tag{A033.3}
\]
There are exactly \(r\) such sections. One has zero target component; the
other \(r-1\) have an injective target component.

Moreover, the shears
\[
  \tau_\eta(Q,t)=(Q,t+\eta(Q)),
  \qquad \eta\in\operatorname{Hom}(C,T), \tag{A033.4}
\]
fix \(\pi\) and act simply transitively on the set of sections. Therefore no
section is distinguished by the source projection and product-group
structure alone.

**Proof.**
If \(s\) is a section, write \(s(Q)=(Q,\chi(Q))\). The map \(s\) is a
homomorphism exactly when \(\chi\) is. Conversely every \(\chi\) gives a
section. Since \(C\simeq T\simeq\mathbb Z/r\mathbb Z\),
\(\operatorname{Hom}(C,T)\simeq\mathbb F_r\), proving the count and the
zero/nonzero alternatives. Equation (A033.4) sends \(s_\chi\) to
\(s_{\chi+\eta}\), which is a simply transitive action. \(\square\)

Apply this after Chinese remaindering an elliptic model at primes over
\(p\) and \(\ell\). If \(T\) is an order-\(r\) subgroup of the
\(\ell\)-fiber, selecting a homomorphic lift of \(C\) with nonzero
\(\ell\)-component is not a Hensel operation: by (A033.3), it is exactly the
selection and evaluation of a nonzero homomorphism \(C\to T\). If
\(T=\mu_r(\mathbb F_{\ell^d})\), this is exactly (A033.1).

Thus the uniqueness in Theorem A033.1 disappears for the precise reason the
second fiber is useful: the reduction kernel now contains \(r\)-torsion.
CRT does not construct the converter; it packages the converter as a choice
of section.

## 4. Explicit global torsion has exponential degree

The alternative is to select a common algebraic torsion point over a number
field and reduce it at both primes. The following theorem excludes this route
in the two standard explicit-lift settings.

### Theorem A033.3 - dense explicit global-lift barrier

Put \(n=\lceil\log_2 r\rceil\). Consider a global torsion bridge that
materializes an elliptic curve \(\widetilde E/F\) and a point
\(\widetilde P\in\widetilde E(F)\) of exact order \(r\), in a dense explicit
number-field representation. Then:

1. if \(\widetilde E\) has complex multiplication, then for all sufficiently
   large prime \(r\),
   \[
     [F:\mathbb Q]\ge {r-1\over3}; \tag{A033.5}
   \]
2. if \(\widetilde E\) is defined over \(\mathbb Q\), then for
   \(r\ge11\), \(r\notin\{13,37\}\),
   \[
     [F:\mathbb Q]\ge {r-1\over2}. \tag{A033.6}
   \]

In either case the explicit field degree is
\[
  [F:\mathbb Q]=2^{\Omega(n)}, \tag{A033.7}
\]
so the bridge cannot have a \((\log r)^{O(1)}\)-bit dense field
representation or polynomial-cost dense field arithmetic.

**Proof.**
For the CM case, \((\widetilde E,\widetilde P)\) is a CM point on
\(X_1(r)\). Clark--Cook--Stankewicz prove that the least degree of a CM point
on \(X_1(r)\) is at least \((r-1)/3\) for all sufficiently large prime \(r\);
their sharper results describe the splitting-dependent degree. This gives
(A033.5).

For a curve defined over \(\mathbb Q\), Lozano-Robledo proves that if a
degree-\(d\) number field makes a point of prime order \(r\) rational, then
\(r\le2d+1\) for \(r\ge11\), apart from \(r=13,37\). This rearranges to
(A033.6).

Finally \(r>2^{n-1}\), so either linear lower bound in \(r\) is exponential
in \(n\). A dense representation of a degree-\(d\) number field has at least
\(\Omega(d)\) coordinate or structure data, and one field element has
\(\Omega(d)\) base-field coordinates. This proves (A033.7) and the encoding
claim. \(\square\)

The CM branch covers the canonical/Deuring lift of an ordinary elliptic
curve, which is a CM elliptic curve. The rational branch covers arbitrary
global torsion lifts on a curve defined over \(\mathbb Q\). The theorem does
not exclude succinct algebraic circuits or oracles that manipulate a
degree-\(\Omega(r)\) point without expanding it; such an interface would need
its own arithmetic and specialization proof.

## 5. Reconciliation with lifting and global-duality prior art

- [CITED] Silverman separates local/global and torsion/nontorsion lifting and
  records that none of the four routes gives a general ECDLP algorithm. A033
  does not claim the general failure of lifting as new.
- [CITED] Borger--Gurney give the functorial canonical lift of ordinary
  elliptic curves over Witt vectors. Theorem A033.1 is the elementary
  prime-to-characteristic torsion consequence, not a new canonical-lift
  construction.
- [CITED] Clark--Cook--Stankewicz and Lozano-Robledo supply the degree bounds
  used verbatim in Theorem A033.3.
- [CITED] Huang--Raskind study global lifting and duality directly. They show
  randomized polynomial-time equivalence between computing their elliptic
  signatures and the corresponding DLP; a global signature is not a free
  cross-characteristic label.
- [EMPIRICAL: bounded primary-source search through 2026-07-23] No checked
  source packages the exact SG-39 trichotomy
  “unique nilpotent lift / \(r\)-fold second-prime section ambiguity /
  exponential dense global field degree.” The repository contribution is
  this synthesis and its exact converter interpretation, not any cited
  ingredient.

## 6. What is ruled out

- [PROVED] A same-prime canonical, Teichmuller, or Hensel lift cannot by
  itself create a new endpoint; it is the unique re-encoding of \(C\).
- [PROVED] A CRT product with an order-\(r\) second fiber has no canonical
  nonzero section. Choosing one is exactly choosing the missing converter.
- [PROVED] A canonical/Deuring CM torsion lift cannot be materialized in a
  polynomial-degree explicit number field.
- [PROVED] A torsion lift on a rational elliptic curve cannot be
  materialized in a polynomial-degree explicit number field, outside the two
  stated small exceptional primes.

These statements cover the standard local, CRT, canonical, Deuring, and
dense global-torsion bridge templates. They are independent of the rational
degree of a point-coordinate formula on the source subgroup.

## 7. What remains open

A033 does **not** exclude an arbitrary bit-level polynomial-time evaluator
that reads the canonical integers representing \(x(Q),y(Q)\) and directly
emits an element of \(\mathbb F_{\ell^d}\). Such an evaluator need not
materialize a global torsion point and need not be natural under the shears
in (A033.4).

Nor can the section ambiguity be turned into a lower bound by declaration:
once a nonzero \(\chi\) is supplied, (A033.3) is a perfectly valid section.
The computational problem is evaluating that \(\chi\) on the concrete source
encoding.

Therefore SG-39 remains open, but its most natural algebraic-lifting route is
now closed. The remaining object must be a genuinely representation-dependent
bit-level converter, not a canonical lift, a CRT section, or a polynomial-
degree explicit global torsion point.
