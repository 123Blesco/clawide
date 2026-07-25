# Faonio--Fiore--Russo -- AGMOS and q-SDH in KZG analysis

Antonio Faonio, Dario Fiore, and Federico Russo, “Real-world Universal
zkSNARKs are non-malleable,” IACR ePrint 2024/721.

Primary text: <https://eprint.iacr.org/2024/721.pdf>

## Scope checked

[CITED] The paper studies simulation extractability of KZG-based SNARKs and
uses algebraic explanations that may depend on simulated commitments and
proofs. It gives $q$-SDH-based results for a semi-adaptive policy and a
one-more-SDH-style assumption for a fully adaptive policy.

[CITED] Its algebraic-consistency systems explicitly include coefficients for
earlier oracle-provided group elements. This is a positive protocol analysis,
not a lower bound on fully-black-box reductions from $q$-SDH to a fixed-size
assumption.

## Relevance to P2.2

[PROVED] The paper shows that combining algebraic/oblivious-oracle models with
$q$-SDH is operationally relevant. A010 asks a different question: how much
call-local coefficient rank those external group elements must contribute if
a fully-black-box reduction is to evade the Lu--Zhandry root-list simulator.

[EMPIRICAL] A search of the primary text found no $q-n$ oracle-coefficient
rank lower bound. This is comparison evidence only and does not prove novelty
or priority.
