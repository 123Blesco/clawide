---
attempt: A007
status: completed
---
# A007 - Global explicit bound from the field equations

## Idea

[PROVED] Use the monomial complete intersection supplied by the top
parts of the field equations, then apply Salizzoni's unconditional
degree-of-regularity bound. This may resolve the literal all-parameter
question even though the resulting bound is too large to justify a
subexponential ECDLP claim.

## Prior art

[CITED] Salizzoni (2023), Proposition 3.10, bounds mutant solving degree by
the maximum of degree of regularity plus one and maximum input degree.

[CITED] Semaev (2004), Theorem 1, gives individual degree
\(2^{r-2}\) for the \(r\)-th summation polynomial in the standard
odd-characteristic model. Kousidis and Wiemers (2019) record the
characteristic-two analogue used in binary Weil descent.

## Plan

1. Recheck the exact statement and hypotheses of Salizzoni's proposition.
2. Audit the repository convention for explicit field equations.
3. Prove the monomial coverage and coordinate-degree bounds.
4. Build an exact certificate that attacks small and stored cases.
5. Search edge cases and scope failures before promoting `CLAIM.md`.

## Execution log

[PROVED] The candidate argument and its five least-trusted steps are isolated
in `CLAIM.md` before any downstream use.

[CITED] The arXiv statement and the locally checked TeX source confirm that
Salizzoni (2023), Proposition 3.10, has no hypothesis
\(\max\deg f_i\le d_{\mathrm{reg}}\); that hypothesis belongs only to the
sharper Theorem 1.1.

[PROVED] The regularity argument is exact at the level of the field-top
subideal. The monomial \(x_1^{q-1}\cdots x_m^{q-1}\) survives in degree
\(m(q-1)\), while every monomial one degree higher is divisible by some
\(x_i^q\). Adding Semaev top parts can only lower the fill degree.

[CITED] Semaev (2004), Theorem 1, gives individual degree
\(2^{m-1}\) for \(f_{m+1}\). Kousidis--Wiemers (2019) use the same
individual-degree formula for the characteristic-two summation polynomial.
Thus fixing the target gives total degree at most \(m2^{m-1}\), and Weil
coordinate extraction cannot increase it.

[EMPIRICAL: exact checked grid and canonical matrix]
`code/certify_global_field_bound.py` checks the monomial boundary at
\(q\in\{2,3,4,5,7\}\), \(m\in\{2,3,4\}\), the exact local
\(f_3,f_4,f_5\) expansions, and all 34 canonical rows. No stored exact
regularity or solving degree exceeds the theorem.

## Outcome

[PROVED] For the full finite-field system \(F\),

\[
d_{\mathrm{reg}}(F)\le m(q-1)+1,\qquad
\operatorname{sd}_\sigma(F)\le
\max\{m(q-1)+2,m2^{m-1}\}
\]

for every degree-compatible order. The bound is independent of the extension
degree \(n\), is unconditional, and resolves the literal all-parameter
question. It is deliberately not advertised as a cryptanalytic complexity
improvement: in the binary regime it is exponential in \(m\) and therefore
does not validate the first-fall heuristic.
