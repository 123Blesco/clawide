---
attempt: A036
status: theorem-proved-basis-free-bitmix-closed-oriented-bitmix-open
---
# A036 - The Frobenius-orientation barrier

## 1. Why A035 is not the last symmetry statement

A035 classifies algebraic characters natural over the common base
\(\mathbb Z[1/r]\). Its final residual is an arbitrary program tied to a
particular extension-field encoding. This attempt removes algebraicity
entirely and asks the narrower but sharper question:

> Can an arbitrary Boolean/bit algorithm output a nonzero SG-39 character
> while remaining canonical under the automorphisms of its public target
> presentation?

The answer is no unless the public presentation data itself carries the full
Frobenius orbit needed to orient an \(r\)-th root of unity.

## 2. Presentation-covariant evaluators

Let
\[
  K=\mathbb F_{\ell^d},\qquad
  \Gamma=\operatorname{Gal}(K/\mathbb F_\ell)
  =\langle F:z\mapsto z^\ell\rangle. \tag{A036.1}
\]
Let \(D\) denote all public target-orientation data used by an evaluator:
field elements, a basis generator, distinguished roots, or any finite tuple
on which \(\Gamma\) acts. Put
\[
  \Gamma_D=\{\sigma\in\Gamma:\sigma D=D\}. \tag{A036.2}
\]

Let \(C=\langle P\rangle\) have prime order \(r\ne\ell\). The source is
independent of the target presentation, so \(\Gamma\) acts trivially on
\(C\). Call a map
\[
  \psi_D:C\longrightarrow K^\times \tag{A036.3}
\]
**\(D\)-canonical** if every automorphism preserving all its public target
data also preserves its output:
\[
  \sigma(\psi_D(Q))=\psi_D(Q)
  \quad
  (\sigma\in\Gamma_D,\ Q\in C). \tag{A036.4}
\]

Condition (A036.4) does not assume that the evaluator is rational,
algebraic, straight-line, or branch-free. It applies to an arbitrary bit
program whenever that program is invariant under re-presentations fixing its
declared public data. A coordinate program can evade it only by including
the relevant coordinate orientation in \(D\).

## 3. Exact Frobenius-orbit obstruction

Put
\[
  f=\operatorname{ord}_r(\ell). \tag{A036.5}
\]

### Theorem A036.1 - orientation-orbit divisibility

Suppose a \(D\)-canonical map
\[
  \psi_D:C\longrightarrow\mu_r(K) \tag{A036.6}
\]
is a nonzero group homomorphism. Then
\[
  f\mid |\Gamma\cdot D|. \tag{A036.7}
\]
Equivalently, if
\[
  s=[K^{\Gamma_D}:\mathbb F_\ell]
     =[\Gamma:\Gamma_D],
\]
then \(f\mid s\), and the image of \(\psi_D\) already lies in
\(\mathbb F_{\ell^s}\).

In particular:

1. if all public target data are \(\mathbb F_\ell\)-rational, then a
   nonzero map requires \(r\mid\ell-1\);
2. if \(\ell<r\), no basis-free \(D\)-canonical nonzero character exists;
3. more generally, target data with Frobenius orbit smaller than \(f\)
   cannot orient an SG-39 character.

**Proof.**
Since \(\psi_D\) is nonzero and \(C\) has prime order, the element
\[
  g=\psi_D(P)
\]
has exact order \(r\). Equation (A036.4) says that every element of
\(\Gamma_D\) fixes \(g\), so
\[
  g\in K^{\Gamma_D}=\mathbb F_{\ell^s}.
\]
An element of order \(r\) in this field forces
\[
  r\mid\ell^s-1,
\]
which is equivalent to \(f\mid s\). The orbit--stabilizer theorem gives
\[
  s=[\Gamma:\Gamma_D]=|\Gamma\cdot D|,
\]
proving (A036.7).

If \(D\) is rational over \(\mathbb F_\ell\), then \(s=1\), so \(f=1\) and
\(r\mid\ell-1\). If \(\ell<r\), this divisibility is impossible.
\(\square\)

The theorem is sharp as a symmetry statement. If a primitive root
\(\zeta\in\mu_r(\mathbb F_{\ell^f})\) is included in \(D\), then its
Frobenius orbit has exactly \(f\) elements, and the mathematical character
\(xP\mapsto\zeta^x\) is \(D\)-canonical. The theorem deliberately does not
claim that this character can be evaluated from \(xP\).

## 4. Symmetric multiplicative postprocessing collapses

### Corollary A036.2 - norm collapse

Assume \(f>1\), put \(K_0=\mathbb F_{\ell^f}\), and let
\(\zeta\in\mu_r(K_0)\). Then
\[
  N_{K_0/\mathbb F_\ell}(\zeta)=1. \tag{A036.8}
\]
Consequently every Frobenius-symmetric multiplicative combination of the
conjugates that is a monomial, equivalently every invariant algebraic
character of the restriction-of-scalars torus, is trivial on \(C\).

**Proof.**
The norm is
\[
  \zeta^{1+\ell+\cdots+\ell^{f-1}}
  =\zeta^{(\ell^f-1)/(\ell-1)}.
\]
Because \(f>1\), one has \(\ell\not\equiv1\pmod r\), while
\(\ell^f\equiv1\pmod r\). Thus
\[
  r\mid\frac{\ell^f-1}{\ell-1},
\]
and (A036.8) follows. A Frobenius-invariant algebraic character of the
restriction-of-scalars torus has a constant exponent on the conjugate
coordinates, hence is a power of the norm and is trivial on
\(\mu_r\). \(\square\)

The first sentence is elementary finite-field theory. The useful SG-39
content is that trace/norm or any symmetric conjugate aggregation cannot
remove the target-basis choice while retaining the character.

## 5. Reconciliation with the closest representation literature

- [CITED] Lange--Winterhof prove degree and sparsity lower bounds for Boolean
  functions computing a bit or residue of the finite-field discrete
  logarithm. Those are inverse-exponent functions on one finite-field
  representation. They do not lower-bound the forward change
  \(xP\mapsto\zeta^x\).
- [CITED] Satoh proves that the univariate polynomial interpolating the
  reverse same-characteristic Verheul map is full-degree and, for a positive
  proportion of level structures, dense. Satoh explicitly does not promote
  polynomial density to computational hardness. The direction, source
  representation, and characteristic all differ from SG-39.
- [CITED] Maurer--Raub reduce black-box extension-field representation to
  prime-field extraction and exclude field-homomorphic one-way
  permutations in small characteristic. An SG-39 map is only
  group-homomorphic on one order-\(r\) subgroup and supplies no target-field
  addition on the elliptic encoding, so their inversion does not apply.
- [CITED] Ganz's standard/logarithmic representation framework remains the
  closest general circuit-complexity comparison. A036 adds an exact
  automorphism-stabilizer obstruction independent of circuit internals.
- [CITED] Kumallagov--Sizikov--Zarubin (2026) characterize finite-field
  Fourier spectra by Frobenius consistency and native cyclotomic-orbit
  subfields. This is direct prior art for the orbit-coordinate viewpoint,
  but it does not consider a character evaluator from an independently
  encoded elliptic source or state the public-data stabilizer condition
  (A036.7).
- [EMPIRICAL: bounded primary-source search through 2026-07-23] No checked
  source states the exact SG-39 conclusion (A036.7) for arbitrary
  presentation-covariant evaluators. The ingredients--finite-field
  Frobenius, fixed fields, and orbit--stabilizer--are classical. The
  repository contribution is the exact representation boundary and its
  synthesis with the interpolation/black-box-field literature.

## 6. Computational certificate

`code/probe_frobenius_orientation.py` checks:

- the Frobenius orbit of a primitive \(r\)-th root in exponent notation;
- its exact size \(f=\operatorname{ord}_r(\ell)\);
- the divisibility criterion \(f\mid s\) for proposed public-data orbit
  sizes; and
- the norm exponent
  \(1+\ell+\cdots+\ell^{f-1}\equiv0\pmod r\) when \(f>1\).

## 7. Honest SG-39 boundary

A036 closes every **basis-free or insufficiently oriented** bit-mixing
evaluator, even if its internal computation is an arbitrary Boolean circuit.
Together with A035 it shows that a surviving evaluator must:

1. be tied to explicit target presentation data with Frobenius orbit
   divisible by \(f=\operatorname{ord}_r(\ell)\);
2. select a nonsymmetric conjugate orientation rather than using trace,
   norm, or another invariant aggregation; and
3. compute \(xP\mapsto\zeta^x\) from the source coordinates without first
   being supplied \(x\).

This still permits the standard polynomial-basis encoding: a basis generator
may have orbit \(d\), and SG-39 already assumes \(f\mid d\). Thus A036 does
not solve the final oriented Boolean circuit case. It proves that the
remaining representation dependence is mathematically necessary, not merely
an artifact of the proof models. A037 subsequently shows that replacing this
orientation by a Frobenius trace only trades local degree \(f\) for global
Gaussian-period degree \((r-1)/f\); a circuit retaining the full primitive
root remains outside both theorems.
