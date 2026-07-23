---
attempt: A006
status: completed
---
# A006 - Test a constant-degree mutant theorem for \(n=3,m=2\)

## Idea

[PROVED] For quadratic Semaev systems obtained from any extension, a
non-base target permits a replacement family of degree at most four with
degree of regularity at most four. Consequently
\(\operatorname{sd}\le\max\{q,5\}\), independently of the extension degree.
The cubic case exposes the simple mechanism directly.

[CONJECTURE] For \(m>2\), an analogous replacement family may improve the
global A007 bound to a function substantially smaller than
\(\max\{m(q-1)+2,m2^{m-1}\}\). A concrete refutation is a family whose
necessary replacement degree grows at the global-bound scale.

[PROVED] In the cubic-extension specialization the three Weil coordinates
have a Gröbner basis and field-equation remainders whose degrees are bounded
independently of \(q\).

## Prior art

[CITED] Salizzoni (2023), Proposition 3.10, converts a bounded-degree
same-ideal replacement family with bounded degree of regularity into a
solving-degree bound. A004 applies this mechanism when \(n=m=2\).

[EMPIRICAL: \(q\in\{3,5,7,11\}\), one deterministic known target each]
The existing bounded check found core-basis degree at most three,
field-equation remainder degree at most two, and replacement solving degree
at most three. This evidence is recorded in `NOTES.md` but is not symbolic.

## Plan

1. Recover the generic cubic-extension coordinate equations for
   \(f_3(x,y,T)\) in symmetric variables \(s=x+y,p=xy\).
2. Compute a generic grevlex core basis over the coefficient fraction field
   and identify every denominator/minor needed for specialization.
3. Map those exceptional factors to the irreducible cubic modulus and
   non-base target hypotheses, or construct a valid specialization where one
   vanishes.
4. Bound or refute the field-equation remainders and the replacement-family
   regularity.
5. Validate every surviving symbolic claim against independent finite-field
   instances before promoting it.

## Execution log

[EMPIRICAL: local baseline on 2026-07-23] `env/check_env.py` completed and
the 89 shared and P1.3 tests passed before new experiments.

[PROVED] Write \(p=xy\), \(s=x+y\), and \(T=x(R)\). The published formula is

\[
f_3=p^2-2Tps+T^2s^2+(-2A-4T^2)p
 +(-2AT-4B)s+A^2-4BT.
\]

[PROVED] If \([\mathbb F_q(T):\mathbb F_q]\ge3\), the vectors
\(1,T,T^2\) are independent. Base-field row operations on the Weil
coordinates therefore produce three equations with top parts

\[
p^2,\qquad -2ps,\qquad x^2+\mu xy+y^2
\]

for some \(\mu\in\mathbb F_q\); all remaining coordinates have degree at
most two.

[PROVED] For \(\mu\ne1\), the top ideal has grevlex basis

\[
y^4,\quad xy^2+\frac{y^3}{\mu-1},\quad
x^2+\mu xy+y^2.
\]

For \(\mu=1\), it has basis
\(y^3,x^2+xy+y^2\). In both cases the degree of regularity is exactly four
and every standard monomial has degree at most three.

[CITED] Salizzoni (2023), Proposition 3.10, puts a core Gröbner basis in the
closed degree-five space. Division of \(x^q-x,y^q-y\) by that basis leaves
degree-at-most-three remainders. For \(q\ge5\), the normalized core and
remainders lie in the original degree-\(q\) closed space; applying the same
bound to the replacement family proves \(\operatorname{sd}\le q\).
Keeping the degree-three field equations instead gives
\(\operatorname{sd}\le5\) when \(q=3\).

[PROVED] If \([\mathbb F_q(T):\mathbb F_q]=2\), A004 applies to the two
coordinates on \(\operatorname{span}\{1,T\}\); all complementary coordinates
again have degree at most two and can only strengthen its top ideal. This
proves the same \(\max\{q,5\}\) bound for every non-base target in every
extension.

[EMPIRICAL: exact on-curve systems over \(q=3,5,7,11\)]
`code/certify_cubic_extension_family.py` records invertible
\((1,T,T^2)\) coordinate changes, the normalized top parts, core regularity
four, field remainders of degree at most two in the tested systems, and
original solving degree four.

## Outcome

[PROVED] The constant-degree mutant mechanism extends from \(n=m=2\) to
every extension degree when \(m=2\). The unresolved part of Q023 is now
strictly the \(m>2\) improvement problem, not the cubic-extension case.
