---
attempt: A008
status: completed
---
# A008 - Resolve the strong \(m=3\) bound by improvement or obstruction

## Idea

[PROVED] A007 gives a literal all-parameter bound but not a
first-fall-scale cryptanalytic theorem. The strong target can be closed in
either direction: construct a useful parameter-uniform replacement family for
\(m=3\), or prove that no \(q\)-independent universal solving-degree bound can
hold on an infinite genuine-Semaev family.

## Prior art

[CITED] Salizzoni (2023), Proposition 3.10, converts a regularity bound into
an unconditional solving-degree bound for degree-compatible orders.

[PROVED] A004 and A006 show that a bounded-degree core basis can reduce field
equations to bounded remainders, but A004 also shows that a nonredundant
degree-\(q\) field equation can force solving degree \(q\).

## Plan

1. Separate the strong target into square/overdetermined cores
   (\(n\ge m\)) and underdetermined cores (\(n<m\)).
2. Compute and factor exact \(m=3\) top/core data at the smallest symbolic or
   finite-field specializations, validating against the existing pipeline.
3. Try to prove a dimension-based nonredundancy lemma for \(n<m\), then make
   its degree consequence quantitative in the closed-space definition.
4. If the obstruction is not universal, isolate the square-core branch and
   construct a bounded same-ideal replacement family there.
5. Produce a dated exact certificate and adversarially test the theorem or
   no-go statement before promotion.

## Acceptance boundary

**Positive:** an explicit asymptotic improvement over A007 for a stated
\(m=3\) regime, not merely lower degrees in sampled cases.

**Negative:** a proved infinite eligible Semaev family whose solving degree
grows with \(q\), not merely a nonredundant field equation or a regularity
lower bound without a closed-space argument.

## Execution log

[EMPIRICAL: local baseline on 2026-07-23] `env/check_env.py` completed and all
93 shared and P1.3 tests passed before new algebra experiments. Python 3.13.4,
NumPy 2.4.6, and the existing exact Python/SymPy pipeline are available;
Sage, Singular, and msolve remain unavailable.

[PROVED] Let

\[
R=\mathbb F_q[x_1,\ldots,x_m],\qquad
C=(G_1,\ldots,G_r),\quad r\le n<m,
\]

where \(C\) is a proper Weil core ideal. If every field equation
\(x_i^q-x_i\) belonged to \(C\), then \(R/C\) would be a quotient of the
finite-dimensional algebra
\(R/(x_1^q-x_1,\ldots,x_m^q-x_m)\). Hence \(C\) would have height \(m\).
Krull's height theorem gives \(\operatorname{ht}(C)\le r\le n<m\), a
contradiction. Thus the field equations strictly enlarge every proper
underdetermined core.

[PROVED] Put

\[
F=\{G_1,\ldots,G_r,x_1^q-x_1,\ldots,x_m^q-x_m\}.
\]

For \(d<q\), no field equation enters the closed space \(V_{F,d}\), so
\(V_{F,d}\subseteq C\). A Groebner basis of \((F)\supsetneq C\) cannot be
contained in \(C\), since it generates \((F)\). Therefore, for every
degree-compatible order,

\[
\operatorname{sd}_\sigma(F)\ge q.
\]

This theorem needs only properness, which is automatic when the core has a
verified factor-base root.

### Infinite genuine \(m=3\) family

[PROVED] Let \(q\equiv3\pmod4\), \(q\ge7\), write
\(\mathbb F_{q^2}=\mathbb F_q[u]/(u^2+1)\), and choose
\(h\in\mathbb F_q^\times\setminus\{1,-1\}\). Define

\[
\rho=\frac{h+h^{-1}}2,\qquad
\sigma=\frac{h^{-1}-h}2,\qquad
a=-4\sigma^2,\qquad c=2\sigma^2.
\]

Then \(\rho^2-\sigma^2=1\), while \(\rho,\sigma,c,a\) are nonzero. On

\[
E:Y^2=X^3+aX
\]

the point

\[
R'=\bigl(cu,-2\rho\sigma^2(1-u)\bigr)
\]

is on the curve and has non-base \(x\)-coordinate. Put
\(z=2(1+\rho)\). Exact substitution into the two \(f_3\) resultants gives

\[
f_3(z,-z,2u)=0,\qquad f_3(0,cu,2u)=0.
\]

The common auxiliary root \(2u\) therefore gives

\[
f_4(z,-z,0,cu)=0.
\]

Thus \((z,-z,0)\in\mathbb F_q^3\) is a factor-base root of the \(n=2,m=3\)
Weil core. The curve is nonsingular because \(a\ne0\), and the target is the
sum of the A005 target with the rational two-torsion point \((0,0)\).

### Exact first fall and regularity

[PROVED] The two Weil coordinates of
\(f_4(x,y,z,cu)\), with \(a=-2c,b=0,u^2=-1\), have degrees \(12,11\) and
top parts

\[
H_0=x^4y^4z^4,\qquad
H_1=-4c\,x^3y^3z^3(xy+xz+yz).
\]

Their greatest common divisor is \(x^3y^3z^3\), and the primitive pair
\(xyz,\ xy+xz+yz\) is coprime. Hence the syzygy module over the polynomial
ring is generated first by

\[
(xy+xz+yz)H_0+\frac{xyz}{4c}H_1=0
\]

in degree \(14\). Below degree \(14\), products of \(H_0,H_1\) have every
variable exponent at most \(6\). For \(q\ge7\), reduction modulo
\((x^q,y^q,z^q)\) therefore creates no earlier relation. The displayed
relation is below both the degree-23 Koszul relation and every
function-ring trivial relation. Consequently

\[
d_{\mathrm{ff}}=14.
\]

[PROVED] For the full top ideal

\[
J=(H_0,H_1,x^q,y^q,z^q),
\]

the monomial \(x^2y^{q-1}z^{q-1}\) survives in degree \(2q\), so
\(d_{\mathrm{reg}}\ge2q+1\). At degree \(2q+1\), a monomial not already
divisible by a field monomial or by \(H_0\) must be one of

\[
x^3y^{q-1}z^{q-1},\quad
x^{q-1}y^3z^{q-1},\quad
x^{q-1}y^{q-1}z^3.
\]

For the first, multiply \(H_1\) by \(y^{q-5}z^{q-5}\); its other two terms
are divisible by \(H_0\). The other boundary monomials follow by symmetry.
Thus \(J_{2q+1}=R_{2q+1}\) and

\[
d_{\mathrm{reg}}=2q+1.
\]

[CITED] Salizzoni (2023), Proposition 3.10, now gives

\[
\operatorname{sd}_\sigma(F)\le2q+2
\]

for every degree-compatible order, because the maximum input degree is
\(\max\{q,12\}\le2q+2\).

### Adversarial checks

[EMPIRICAL: exact specializations \(q=7,11,19\)]
`code/certify_underdetermined_obstruction.py` independently rebuilds the
Semaev coordinates, verifies the target and factor-base root, obtains
\(d_{\mathrm{ff}}=14\), and finds nonzero field-equation normal forms.

[EMPIRICAL: four stored solvable underdetermined rows]
The same certificate audits every completed stored known-root row with
\(n<m\); all satisfy the new lower bound.

[PROVED] The symbolic certificate checks both \(f_3\) common-root identities,
the specialized \(f_4\) resultant, the exact top-coordinate formulas, the
primitive syzygy, and the \(q=7\) top parts in the independent executable
pipeline.

## Outcome

[PROVED] For every \(q\equiv3\pmod4\), \(q\ge7\), the family above satisfies

\[
d_{\mathrm{ff}}=14,\qquad
q\le\operatorname{sd}_\sigma(F)\le2q+2
\]

for every degree-compatible order. Since the sequence
\(q=3^{2r+1}\) is unbounded, the first-fall/solving-degree gap is unbounded
inside genuine nonsingular \(m=3\) Semaev systems with non-base targets.

[PROVED] More generally, every solvable underdetermined system \(n<m\) has
\(\operatorname{sd}_\sigma\ge q\). In the regime \(n\asymp\log q\), taking
\(m=n+1\) therefore makes the degree lower bound exponential in \(n\).
An explicit valid parameter sequence is obtained for even \(n\ge4\) by
taking \(q=3^{n-1}\), embedding the quadratic family above in
\(\mathbb F_{q^n}\), and appending \(n-2\) copies of the two-torsion
\(x\)-coordinate \(0\); their total is zero because \(n-2\) is even.

[REFUTED] A \(q\)-independent, first-fall-scale universal bound for \(m>2\)
cannot hold under the explicit-field-equation convention. A007's linear
\(q\)-dependence is asymptotically necessary, not merely an artifact of its
pigeonhole proof.
