---
attempt: A035
status: theorem-proved-natural-finite-local-bridges-closed-bit-circuits-open
---
# A035 - The cyclotomic character-torsor barrier

## 1. Question and model

A032 isolates a nonzero cross-characteristic character
\[
  \psi:C=\langle P\rangle\longrightarrow
  \mu_r(\mathbb F_{\ell^d}),\qquad
  \ell\ne p. \tag{A035.1}
\]
A033 excludes the standard lift-and-specialize implementations, and A034
excludes EDS-preserving and canonical coefficientwise rebasing. This attempt
asks whether a more general **finite/local algebraic bridge**, natural under
base change, can identify the source exponent with a root-of-unity exponent
without already choosing the missing character.

Fix an odd prime \(r\), put \(R=\mathbb Z[1/r]\), and write
\(\underline C_r=(\mathbb Z/r\mathbb Z)_R\) for the constant group scheme.
A parameter-free natural bridge means a group-scheme morphism
\[
  \underline C_r\longrightarrow\mu_{r,R}. \tag{A035.2}
\]
Equivalently, by Yoneda, it is a choice of homomorphism after every
\(R\)-algebra base change, compatible with every further base change.
Allowing a finite parameter algebra \(A/R\) means making the same choice
after \(\operatorname{Spec}A\to\operatorname{Spec}R\).

This model contains every algebraic recipe whose finite and local
specializations are fibers of one common construction. It does not contain
an arbitrary program that reads the binary encodings of one
\(\mathbb F_p\)-fiber and emits unrelated binary coordinates in an
\(\mathbb F_\ell\)-fiber.

## 2. The character torsor

Let
\[
  X_r=\operatorname{Spec}R[T]/(\Phi_r(T)), \tag{A035.3}
\]
where, because \(r\) is prime,
\(\Phi_r(T)=1+T+\cdots+T^{r-1}\).

### Theorem A035.1 - exact moduli of nonzero characters

The functor of fiberwise nonzero homomorphisms
\[
  \underline C_r\longrightarrow\mu_{r,R}
\]
is represented by \(X_r\). More precisely:

1. a homomorphism over an \(R\)-algebra \(A\) is determined by
   \(\zeta=\chi(1)\in\mu_r(A)\);
2. it is fiberwise nonzero exactly when
   \(\Phi_r(\zeta)=0\), equivalently when \(\zeta\) is primitive in every
   geometric fiber;
3. every such map is an isomorphism
   \(\underline C_{r,A}\simeq\mu_{r,A}\);
4. \(X_r/R\) is finite etale of degree \(r-1\) and is a torsor under
   the constant group \((\mathbb Z/r\mathbb Z)^\times\), acting by
   \(\zeta\mapsto\zeta^a\).

In particular, \(X_r(R)=\varnothing\). There is no parameter-free nonzero
base-change-natural bridge (A035.2).

**Proof.**
A homomorphism out of the constant cyclic group is determined by the image
\(\zeta\) of \(1\), and the relation \(r\cdot1=0\) is exactly
\(\zeta^r=1\). Since \(r\) is prime and invertible on \(R\), a nontrivial
geometric-fiber image has order \(r\), hence is primitive. The primitive
roots are precisely the roots of \(\Phi_r\), proving representability by
\(X_r\). Both source and target are finite etale of rank \(r\); a
fiberwise bijective homomorphism is therefore an isomorphism.

The derivative of \(T^r-1\) is \(rT^{r-1}\), which is invertible at every
root over \(R\), so \(X_r\) is finite etale. Its degree is
\(\deg\Phi_r=r-1\). Exponentiation by
\((\mathbb Z/r\mathbb Z)^\times\) acts freely and transitively on every
geometric fiber, giving the torsor statement.

Finally, the only finite-order units of \(\mathbb Z[1/r]\) are
\(\pm1\). For odd \(r\), neither is a primitive \(r\)-th root, so
\(X_r(R)\) is empty. \(\square\)

### Corollary A035.2 - naturality no-go

There is no rule assigning to every \(R\)-algebra \(A\) a fiberwise nonzero
homomorphism
\[
  \chi_A:\underline C_r(A)\longrightarrow\mu_r(A)
\]
that commutes with every \(R\)-algebra map \(A\to B\).

**Proof.**
Such a rule is a natural point of the represented functor \(X_r\). By
Yoneda it is an \(R\)-point of \(X_r\), contradicting
Theorem A035.1. \(\square\)

This is stronger than saying that no preferred generator is visually
apparent. It proves that a nonzero choice cannot exist as a
parameter-free base-change-natural algebraic operation.

## 3. Exact cost of a dense global character parameter

### Theorem A035.3 - dense cyclotomic bridge barrier

Let \(A\) be a nonzero finite locally free \(R\)-algebra. If
\(X_r(A)\ne\varnothing\), then
\[
  \operatorname{rank}_R A\ge r-1
  =2^{\Omega(\log r)}. \tag{A035.4}
\]
Consequently a bridge that materializes its parameter algebra or its
elements in dense coordinates cannot have polynomial size or dense
arithmetic cost in \(\log r\).

**Proof.**
An \(A\)-point of \(X_r\) supplies \(\zeta\in A\) with
\(\Phi_r(\zeta)=0\). Tensor with \(\mathbb Q\). The resulting unital map
\[
  \mathbb Q[T]/(\Phi_r(T))
  =\mathbb Q(\zeta_r)\longrightarrow A\otimes_R\mathbb Q \tag{A035.5}
\]
is injective because its source is a field. Hence
\[
  r-1=[\mathbb Q(\zeta_r):\mathbb Q]
  \le\dim_{\mathbb Q}(A\otimes_R\mathbb Q)
  =\operatorname{rank}_R A.
\]
This proves (A035.4). \(\square\)

The dense qualifier is essential. The equation
\(\Phi_r(T)=1+\cdots+T^{r-1}\) has a succinct straight-line description, so
the theorem does not exclude sparse symbolic or circuit representations of
the degree-\(r-1\) algebra. Such a representation still has to explain how
it evaluates the source exponent; merely naming \(T\) does not do so.

## 4. Why small local fibers do not evade the torsor

### Theorem A035.4 - local splitting and the missing transport

Let \(q\ne r\) be prime and put \(f_q=\operatorname{ord}_r(q)\). Then:

1. every irreducible factor of \(\Phi_r\) over \(\mathbb F_q\) has degree
   \(f_q\), and there are \((r-1)/f_q\) such factors;
2. \(X_r(\mathbb F_{q^e})\ne\varnothing\) exactly when \(f_q\mid e\);
3. if primitive roots
   \(\zeta_p\in\mathbb F_{p^k}\) and
   \(\zeta_\ell\in\mathbb F_{\ell^d}\) are chosen, the unique
   generator-preserving abstract transport is
   \[
     \zeta_p^x\longmapsto\zeta_\ell^x. \tag{A035.6}
   \]

For an oriented elliptic source \((C,P)\), choosing
\(\zeta_\ell\) similarly defines the unique mathematical character
\[
  xP\longmapsto\zeta_\ell^x. \tag{A035.7}
\]
Evaluating (A035.7) from the standard coordinates of \(xP\), without \(x\),
is exactly the SG-39 representation-conversion problem. Neither the local
factorization of \(\Phi_r\) nor the global torsor evaluates it.

**Proof.**
Arithmetic Frobenius sends a primitive root \(\zeta\) to \(\zeta^q\).
Its orbit length is the least positive \(f\) with \(q^f\equiv1\pmod r\),
namely \(f_q\). Frobenius orbits are the irreducible factors, proving (1)
and (2). Once two primitive roots are fixed, a generator-preserving
homomorphism must send the \(x\)-th power of the first to the \(x\)-th
power of the second, proving (3). The same cyclic-group argument with
\(P\) gives (A035.7). \(\square\)

Thus two locally small residue degrees do not create a common character.
They create two local trivializations of the same \(r-1\)-sheeted choice
torsor. Relating their standard encodings is the computation being sought,
not a consequence of the torsor's existence.

## 5. Reconciliation with prior art

- [CITED] The anti-equivalence between finitely generated abelian character
  groups and diagonalizable groups, including
  \(D(\mathbb Z/r\mathbb Z)=\mu_r\), is classical and is presented in
  Milne's algebraic-group notes. Theorem A035.1 is an explicit unwrapping
  for the SG-39 source/target pair, not a new diagonalizable-group theorem.
- [CITED] The irreducibility and degree
  \([\mathbb Q(\zeta_r):\mathbb Q]=\varphi(r)=r-1\), and the Frobenius-orbit
  description over finite fields, are classical cyclotomic facts. Theorem
  A035.3 applies them to rule out a dense shared-character parameter.
- [CITED] Ganz studies standard and logarithmic finite-field
  representations and relates the Boolean complexity of Zech logarithms to
  finite-field DLP. This is the closest checked representation-complexity
  predecessor. It does not construct or exclude the cross-characteristic
  elliptic-source map (A035.7).
- [CITED] Lange--Winterhof prove Boolean degree and sparsity lower bounds for
  bits or residues of the inverse finite-field discrete logarithm. Satoh
  proves full degree and generic coefficient density for polynomial
  interpolation of the reverse same-characteristic Verheul map, while
  explicitly separating density from computational hardness. Neither result
  evaluates or lower-bounds the forward cross-characteristic map (A035.7).
- [CITED] Maurer--Raub's black-box extension-field inversion uses
  field-homomorphic structure. The SG-39 map is only group-homomorphic on one
  order-\(r\) subgroup and exposes no compatible target-field addition, so
  their theorem does not apply.
- [CITED] Verheul and Moody show that efficiently computable homomorphisms in
  the reverse XTR/supersingular direction have Diffie--Hellman
  consequences. Their same-characteristic pairing/distortion arguments do
  not supply a global cyclotomic section or a lower bound for (A035.7).
- [EMPIRICAL: bounded primary-source search through 2026-07-23] No checked
  source states the exact package: the nonzero-character functor is the
  primitive-root torsor, it has no integral section, every finite locally
  free parameter algebra has rank at least \(r-1\), and its two local
  trivializations leave precisely SG-39. The repository contribution is
  this exact synthesis and boundary, not the classical ingredients.

## 6. Computational certificate

`code/probe_character_torsor.py` checks, for prime \(r\):

- the \(r-1\) nonzero slopes and their simply transitive
  \((\mathbb Z/r\mathbb Z)^\times\)-action;
- the global cyclotomic degree \(r-1\);
- the local degrees \(\operatorname{ord}_r(q)\); and
- the exact exponent-preserving transport table between two oriented cyclic
  encodings.

The certificate illustrates the theorem but does not replace its
scheme-theoretic or cyclotomic proof.

## 7. Exact SG-39 boundary

A035 closes every parameter-free, base-change-natural finite/local algebraic
bridge, and every dense finite locally free global character parameter of
polynomial rank. Together with A033 and A034, this rules out:

1. same-prime Hensel/canonical lifting;
2. CRT section selection;
3. dense global elliptic-torsion bridges;
4. EDS-preserving specialization;
5. scalar or coordinatewise canonical rebasing in A034's range; and
6. every common-base natural character construction, whether or not it is
   presented as a lift.

It does **not** prove that no polynomial-size Boolean circuit computes
(A035.7). Such a circuit is deliberately non-natural: it may branch on the
chosen integer encodings, mix carries, and have no meaning after arbitrary
base change. Excluding it unconditionally would be a genuine lower bound for
a concrete representation-conversion function; constructing it would give
the new transfer.

Therefore the natural finite/local algebraic mechanism is completely
classified, but unrestricted SG-39 remains open only as a bit-complexity
problem. This is a real narrowing theorem, not a claim that ECDLP itself has
been solved.
