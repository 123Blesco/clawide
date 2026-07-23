---
attempt: A034
status: theorem-proved-sg39-extension-bitmix-open
---
# A034 - Canonical-residue and EDS rebasing barriers

## 1. Question

A033 excludes algebraic lift-and-specialize bridges but deliberately leaves
bit-level programs. The closest concrete positive candidate is:

1. compute a same-characteristic multiplicative label, such as an EDS,
   division-polynomial, Tate, or MOV value;
2. choose its least positive integer representative; and
3. reduce that integer modulo a different prime \(\ell\).

This attempt proves that the direct recipe cannot produce a nonzero
cross-characteristic character. It also proves that preserving the EDS
recurrence in the target characteristic is incompatible with being a
multiplicative character.

## 2. Least-residue rebasing is impossible

### Theorem A034.1 - canonical prime-field rebasing barrier

Let \(p\) and \(\ell\) be distinct primes, let \(r>1\) be prime, and let
\[
  H=\langle a\rangle\subset\mathbb F_p^\times
\]
have order \(r\). For \(0\le j<r\), let \(z_j\in\{1,\ldots,p-1\}\) be the
least positive integer representing \(a^j\). Then
\[
  a^j\longmapsto z_j\bmod\ell \tag{A034.1}
\]
cannot be a nonzero group homomorphism \(H\to\mathbb F_\ell^\times\).

The same conclusion holds for a proposed target
\(\mu_r(\mathbb F_{\ell^d})\) when every output is obtained by placing
\(z_j\bmod\ell\) in the prime subfield.

**Proof.**
Assume (A034.1) is nonzero. Since \(H\) has prime order, it is injective and
its image is the order-\(r\) subgroup of \(\mathbb F_\ell^\times\). Hence
\(r\mid\ell-1\), so
\[
  \ell\ge r+1. \tag{A034.2}
\]

Put \(S=\sum_{j=0}^{r-1}z_j\). The elements of a nontrivial multiplicative
subgroup are the roots of \(X^r-1\), whose \(X^{r-1}\)-coefficient is zero.
Therefore their sum is zero in both fields:
\[
  p\mid S,\qquad \ell\mid S. \tag{A034.3}
\]
Because \(p\ne\ell\), (A034.3) gives \(p\ell\mid S\). But positivity and the
least-residue bound give
\[
  0<S\le r(p-1)<rp<p\ell, \tag{A034.4}
\]
where the last inequality uses (A034.2). This contradicts
\(p\ell\mid S\).

If the residues are embedded in \(\mathbb F_{\ell^d}\), their image remains
inside its prime subfield. A nonzero order-\(r\) image would therefore still
force \(r\mid\ell-1\), and the same proof applies. \(\square\)

### Scope

The theorem is not a generic-group bound and does not assume that discrete
logarithms are hard. It excludes a concrete cross-characteristic operation
on the actual canonical integer encoding. It applies to every
same-characteristic prime-field character, regardless of how that character
was computed.

It does not cover a program that emits several extension-field coordinates
and mixes bits or carries nonlinearly before reduction.

### Theorem A034.1b - coordinatewise extension rebasing forces
\(\ell<r\)

Let \(K/\mathbb F_p\) have degree \(e\) and a fixed basis. For each \(h\) in
an order-\(r\) subgroup \(H\subset K^\times\), let
\[
  \widetilde h=(z_1(h),\ldots,z_e(h)),
  \qquad 0\le z_i(h)<p,
\]
be its canonical coefficient vector. Let \(K'/\mathbb F_\ell\) be any field
with an \(e\)-element basis. If reinterpreting the same coefficient vectors
in \(K'\) gives a nonzero homomorphism \(H\to K'^\times\), then
\[
  \ell<r. \tag{A034.5}
\]
Consequently it also forces
\(\operatorname{ord}_r(\ell)\le e\).

**Proof.**
Put \(S_i=\sum_{h\in H}z_i(h)\). The sum of the nontrivial subgroup \(H\)
is zero in \(K\), so \(p\mid S_i\) for every coordinate. If the reinterpreted
vectors form a nonzero image, they form an order-\(r\) subgroup of \(K'^\times\);
their sum is zero in \(K'\), so \(\ell\mid S_i\) for every coordinate.

At least one \(S_i\) is positive because the coefficient vector of the
identity is nonzero. For that coordinate,
\[
  0<S_i\le r(p-1)<rp,\qquad p\ell\mid S_i.
\]
Thus \(\ell<r\). An order-\(r\) element of \(K'\) gives
\(r\mid\ell^e-1\), hence
\(\operatorname{ord}_r(\ell)\le e\). \(\square\)

This extension is deliberately coordinatewise. A bit program may replace,
combine, or branch on the coefficients before emitting the target vector;
then the same coordinate sums need not be preserved.

## 3. An EDS cannot itself be a character

### Theorem A034.2 - Ward-recurrence incompatibility

Let \(K\) be a field, let \(r\ge7\) be prime, and suppose values
\(W_j\in K^\times\), \(j\in\mathbb Z/r\mathbb Z\setminus\{0\}\), satisfy
the Ward EDS recurrence whenever all displayed indices are nonzero:
\[
  W_{m+n}W_{m-n}
  =W_{m+1}W_{m-1}W_n^2-W_{n+1}W_{n-1}W_m^2. \tag{A034.6}
\]
Then the assignment \(j\mapsto W_j\) cannot be the restriction of a group
homomorphism \(\mathbb Z/r\mathbb Z\to K^\times\).

**Proof.**
If it were a character, write \(W_j=u^j\) with \(u\in K^\times\). Use
\((m,n)=(2,3)\) in (A034.6); all indices
\(-1,1,2,3,4,5\) are nonzero modulo \(r\). The left side is
\[
  u^5u^{-1}=u^4,
\]
whereas the right side is
\[
  u^3u^1u^6-u^4u^2u^4=u^{10}-u^{10}=0.
\]
This contradicts \(u^4\ne0\). \(\square\)

Thus a division-polynomial or perfectly periodic EDS construction cannot be
specialized into the target while retaining its defining recurrence. A
successful use of canonical source-field values in another characteristic
would have to exploit the integer carry defects that destroy (A034.6), not
the EDS algebra itself.

## 4. Exact defect-prime criterion

The remaining scalar carry possibility has a simple exact falsifier. Let
\(C=\langle P\rangle\) have order \(r\), let \(L:C\to\mathbb Z\) be any
integer label with \(L(O)=1\), and assume \(\ell\nmid L(Q)\) for every
\(Q\). Define
\[
  G_L=\gcd_{Q,R\in C}
  \left|L(Q+R)-L(Q)L(R)\right|. \tag{A034.7}
\]

### Proposition A034.3 - defect-prime criterion

Reduction \(Q\mapsto L(Q)\bmod\ell\) is a homomorphism
\(C\to\mathbb F_\ell^\times\) if and only if
\[
  \ell\mid G_L. \tag{A034.8}
\]
If it is nonzero, then \(r\mid\ell-1\). For any explicit proposed label, the
same necessary condition can be falsified without ECDLP by taking the gcd of
defects on any collection of known multiples of \(P\); if that partial gcd
is one, no target prime exists.

**Proof.**
The homomorphism equations are exactly the congruences
\[
  L(Q+R)-L(Q)L(R)\equiv0\pmod\ell
\]
for all \(Q,R\), which are equivalent to (A034.8). A nonzero homomorphism
from a prime-order group is injective, so its image has order \(r\) in
\(\mathbb F_\ell^\times\), proving \(r\mid\ell-1\). Restricting the gcd to
known pairs only weakens the divisibility condition and therefore gives a
valid falsifier. \(\square\)

The criterion is exact but not a uniform lower bound: evaluating the full
gcd may require \(r\) inputs, and an adversarial bit-level program could
arrange for its defects to share a target prime.

## 5. Reconciliation with EDS prior art

- [CITED] Lauter--Stange prove that a perfectly periodic EDS term can be
  computed from \(Q=[n]P\) without knowing \(n\). They do not claim that this
  point-dependent term is a group homomorphism. Their hard EDS problems are
  subexponential-time equivalent to ECDLP, and their finite-field DLP
  equations agree with Tate/MOV/Frey--Ruck in the applicable cases.
- [CITED] Shipsey--Swart obtain a genuine same-characteristic homomorphism
  from division-polynomial symmetry when
  \(\#E(\mathbb F_q)=q-1\). They identify it as an alternative form of MOV
  and explain why their small-field value does not extend to the other MOV
  cases.
- [PROVED] Theorem A034.2 separates a point-computable EDS label from a
  character. Theorem A034.1 then excludes canonical integer rebasing even
  when the starting label really is a same-characteristic character.
- [EMPIRICAL: bounded primary-source search through 2026-07-23] The checked
  sources do not state the least-residue sum obstruction A034.1. Its proof is
  elementary; the novelty claim is limited to this exact SG-39 application
  and synthesis.

## 6. Computational certificate

`code/probe_residue_rebasing.py`:

- enumerates labelled source subgroups and candidate target primes;
- checks the sum certificate in Theorem A034.1;
- computes the exact defect gcd in Proposition A034.3; and
- verifies that the \((2,3)\) Ward residual of a character is \(u^4\ne0\).

The Shipsey--Swart order-\(11\) subgroup of
\(\mathbb F_{23}^{\times}\), generated by \(4\), is included as a regression
fixture.

## 7. Honest SG-39 boundary

A034 closes two tempting direct routes:

1. preserve an EDS/division-polynomial recurrence across characteristics;
2. compute a prime-field character and reduce its canonical integer output
   modulo another prime.

SG-39 is still open for a program that directly maps elliptic-curve
coordinate bits to a genuinely extension-field output, especially when it
uses \(\ell<r\), several coordinates, and nonlinear carry mixing. Excluding
that entire class would still be a concrete circuit lower bound; constructing
one would still give a new ECDLP transfer.
